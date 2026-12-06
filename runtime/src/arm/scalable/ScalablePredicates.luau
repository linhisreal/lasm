--!strict
const ScalableCode = require("./ScalableCode")
const ScalableState = require("./ScalableState")
const ArmState = require("@lasm/arm/ArmState")

type Operand = ScalableCode.Operand

type Step = ArmState.Step

const TWO_32 = 4294967296
const SIGN, ONES = 0x80000000, 0xFFFFFFFF
const FFR, PART = ScalableState.FFR, ScalableState.PART

const add, sub, below, less = ArmState.add, ArmState.sub, ArmState.below, ArmState.less

const LOGIC: { [string]: (number, number) -> number } = {
	["and"] = bit32.band,
	bic = function(a, b)
		return bit32.band(a, bit32.bnot(b))
	end,
	orr = bit32.bor,
	orn = function(a, b)
		return bit32.bor(a, bit32.bnot(b))
	end,
	eor = bit32.bxor,
	nand = function(a, b)
		return bit32.bnot(bit32.band(a, b))
	end,
	nor = function(a, b)
		return bit32.bnot(bit32.bor(a, b))
	end,
	["not"] = function(a)
		return bit32.bnot(a)
	end,
	mov = function(a)
		return a
	end,
}

const function pattern(op: Operand?, lanes: number): number
	const n = if op then op.value else 31
	if n == 0 or n == 31 then
		return lanes
	elseif n == 29 or n == 30 then
		return lanes - lanes % (if n == 29 then 4 else 3)
	elseif n > 13 then
		return 0
	end
	const wants = if n <= 8 then n else 2 ^ (n - 5)
	return if wants <= lanes then wants else 0
end

export function new(state: ScalableState.State)
	const r, slot, vector = state.r, state.slot, state.vector
	const mask, bitsOf, ends = state.mask, state.read, state.ends
	const SIZE, ALL, EVERY = state.size, state.all, state.every

	const function all(): number
		return ALL
	end

	const function tests(name: string, ops: { Operand }): Step?
		const d, p, n = ops[1], ops[2], ops[3]
		if name == "ptrue" or name == "ptrues" then
			const bits = d.bits
			const some = pattern(p, 8 * SIZE // bits) * bits // 8
			const function value(w: number): number
				return bit32.band(state.lowest(some, w), EVERY[bits])
			end

			return mask(slot(d), value, if name == "ptrues" then value else nil)
		elseif name == "pfalse" then
			return mask(slot(d), function()
				return 0
			end)
		elseif name == "setffr" then
			return mask(FFR, all)
		elseif name == "wrffr" then
			return mask(FFR, bitsOf(slot(d)))
		elseif name == "rdffr" or name == "rdffrs" then
			const on = if p then bitsOf(slot(p)) else all
			return mask(slot(d), function(w)
				return bit32.band(r[FFR + w], on(w))
			end, if name == "rdffrs" then on else nil)
		elseif name == "ptest" then
			const on, from = bitsOf(slot(d)), bitsOf(slot(p))
			return function()
				state.test(on, from)
				return nil
			end
		elseif name == "cntp" then
			const to, on, from = state.target(d), slot(p), bitsOf(slot(n), n.bits)
			return function()
				r[to], r[to + 1] =
					state.count(function(w)
						return bit32.band(r[on + w], from(w))
					end),
					0
				return nil
			end
		elseif name == "ctermeq" or name == "ctermne" then
			const a, b, wide = slot(d), slot(p), d.bits == 64
			return function()
				const same = r[a] == r[b] and (not wide or r[a + 1] == r[b + 1])
				const z = ArmState.NZCV
				const met = same == (name == "ctermeq")
				r[z] = if met then 1 else 0
				r[z + 3] = if met or r[z + 2] == 1 then 0 else 1
				return nil
			end
		end
		return nil
	end

	const function breaks(name: string, sets: boolean, ops: { Operand }): Step
		-- `brka` keeps the lane it stops at, `brkb` doesn't.
		const to, p, n = slot(ops[1]), slot(ops[2]), slot(ops[3])
		const m = if ops[4] then slot(ops[4]) else n
		const kind, zeroes = string.sub(name, 4, 4), ops[2].how == "z"
		const after = string.sub(name, -1) == "a"
		const on = bitsOf(p)
		const function lastIsOn(): boolean
			const first, last = ends(on)
			return first ~= nil and state.isOn(n, 8, last)
		end

		local keeps, found = false, false
		return mask(to, function(w)
			if w == 0 then
				keeps, found = (kind == "a" or kind == "b") or lastIsOn(), false
			end
			if kind == "n" then
				return if keeps then r[m + w] else 0
			end
			const here = on(w)
			const hits = bit32.band(r[m + w], here)
			const first = bit32.band(hits, -hits)
			local before = if found then
					0
				else
					bit32.band(if first == 0 then ONES else first - 1, ONES)
			if after and not found then
				before = bit32.bor(before, first)
			end
			found = found or first ~= 0
			const value = bit32.band(before, here)
			if kind == "p" then
				return if keeps then value else 0
			elseif not zeroes then
				return bit32.bor(value, bit32.band(r[to + w], bit32.bxor(here, ALL)))
			end
			return value
		end, if not sets then nil elseif kind == "n" then all else on)
	end

	const function arranged(d: Operand, bits: number, f: (number) -> (number, number)): Step
		const size = bits // 8
		return mask(slot(d), function(w)
			local value, first = 0, w // 8 // size
			for k = 0, math.min(32, SIZE) // size - 1 do
				const from, i = f(first + k)
				const at = i * size
				value += bit32.extract(r[from + at // 32 * PART], at % 32, size) * 2 ^ (k * size)
			end
			return value
		end)
	end

	const function between(name: string, ops: { Operand }): Step?
		const d, p, n = ops[1], ops[2], ops[3]
		const plain = string.match(name, "^(%a+)s$")
		const sets = plain ~= nil and (LOGIC[plain] ~= nil or string.sub(name, 1, 3) == "brk")
		const base = if sets then plain :: string else name
		if string.sub(base, 1, 3) == "brk" then
			return breaks(base, sets, ops)
		end
		const logic = LOGIC[base]
		const to = slot(d)
		if logic then
			if #ops == 2 then
				const from = bitsOf(slot(p))
				return mask(to, from, if sets then from else nil)
			end
			const on, a, b = bitsOf(slot(p)), slot(n), slot(ops[4] or n)
			const merges = p.how == "m"
			return mask(to, function(w)
				const here = on(w)
				local value = bit32.band(logic(r[a + w], r[b + w]), here)
				if merges then
					value = bit32.bor(value, bit32.band(r[to + w], bit32.bnot(here)))
				end
				return value
			end, if sets then on else nil)
		elseif base == "sel" then
			const on, a, b = slot(p), slot(n), slot(ops[4])
			return mask(to, function(w)
				const here = r[on + w]
				return bit32.bor(bit32.band(r[a + w], here), bit32.band(r[b + w], bit32.bnot(here)))
			end)
		elseif base == "pfirst" then
			const on, a = bitsOf(slot(p)), slot(n)
			local first: number? = nil
			return mask(to, function(w)
				if w == 0 then
					first = ends(on)
				end
				local value = r[a + w]
				if first and first // 32 == w // PART then
					value = bit32.bor(value, 2 ^ (first % 32))
				end
				return value
			end, on)
		elseif base == "pnext" then
			const on, old = bitsOf(slot(p), d.bits), bitsOf(slot(n), d.bits)
			local past, found = 0, false
			return mask(to, function(w)
				if w == 0 then
					const first, last = ends(old)
					past, found = if first then last + 1 else 0, false
				end
				const left = if found then
						0
					else
						bit32.band(on(w), bit32.bnot(state.lowest(past, w)))
				found = found or left ~= 0
				return bit32.band(left, -left)
			end, on)
		elseif base == "psel" then
			const a, b, by = slot(p), slot(n), 2 * (n.by :: number)
			const size, at = n.bits // 8, n.index :: number
			return mask(to, function(w)
				const k = (r[by] + at) % (SIZE // size)
				return if state.isOn(b, n.bits, k) then r[a + w] else 0
			end)
		elseif base == "rev" then
			const a, last = slot(p), 8 * SIZE // d.bits - 1
			return arranged(d, d.bits, function(k)
				return a, last - k
			end)
		elseif base == "punpklo" or base == "punpkhi" then
			const a, some = slot(p), SIZE // 2
			const from = if base == "punpkhi" then some else 0
			return mask(to, function(w)
				local value, first = 0, from + w // 16
				for k = 0, math.min(some, 16) - 1 do
					if state.isOn(a, 8, first + k) then
						value += 4 ^ k
					end
				end
				return value
			end)
		end
		const kind, second = string.match(base, "^(%a+)([12])$")
		if not kind then
			return nil
		end
		const a, b, odd = slot(p), slot(n), if second == "2" then 1 else 0
		const half = 4 * SIZE // d.bits
		return arranged(d, d.bits, function(k)
			if kind == "uzp" then
				return if k < half then a else b, k % half * 2 + odd
			elseif kind == "zip" then
				return if k % 2 == 0 then a else b, odd * half + k // 2
			end
			return if k % 2 == 0 then a else b, k - k % 2 + odd
		end)
	end

	const function steps(how: string, ops: { Operand }, lanes: number): (() -> number, boolean)
		-- One for each step the counter has left, and whether those are the last ones.
		const a, b, wide, size = slot(ops[2]), slot(ops[3]), ops[2].bits == 64, ops[1].bits // 8
		const signed = how == "lt" or how == "le" or how == "gt" or how == "ge"
		const down = how == "gt" or how == "ge" or how == "hi" or how == "hs"
		const equal = how == "le" or how == "ls" or how == "ge" or how == "hs"
		const function read(at: number): (number, number)
			const lo = r[at]
			return lo, if wide then r[at + 1] elseif signed and lo >= SIGN then ONES else 0
		end

		return function()
			local alo, ahi = read(a)
			local blo, bhi = read(b)
			local some
			if how == "wr" or how == "rw" then
				local lo, hi = 0, 0
				if below(alo, ahi, blo, bhi) then
					lo, hi = sub(blo, bhi, alo, ahi)
				elseif how == "rw" then
					lo, hi = sub(alo, ahi, blo, bhi)
				end
				some = if hi > 0 then lanes else math.min(lo // size, lanes)
				if some == 0 and hi == 0 then
					some = lanes
				end
			else
				if down then
					alo, ahi, blo, bhi = blo, bhi, alo, ahi
				end
				const before = if signed then less else below
				const lo, hi = sub(blo, bhi, alo, ahi)
				if equal then
					-- Counting past the last number wraps, and the loop never ends.
					const top = if down then
							(if signed then SIGN else 0)
						else
							(if signed then SIGN - 1 else ONES)
					const limit = r[b]
					const forever = if wide then
							r[b + 1] == top and limit == (if down then 0 else ONES)
						else
							limit == top
					if forever then
						some = lanes
					elseif before(blo, bhi, alo, ahi) then
						some = 0
					else
						some = if hi > 0 then lanes else math.min(lo + 1, lanes)
					end
				elseif before(alo, ahi, blo, bhi) then
					some = if hi > 0 then lanes else math.min(lo, lanes)
				else
					some = 0
				end
			end
			return some
		end, down
	end

	const function counting(how: string, ops: { Operand }): Step
		const to, size, every = slot(ops[1]), ops[1].bits // 8, EVERY[ops[1].bits]
		const left, down = steps(how, ops, SIZE // size)
		local some = 0
		return mask(to, function(w)
			if w == 0 then
				some = left()
			end
			if down then
				const off = state.lowest(SIZE - some * size, w)
				return bit32.band(bit32.bnot(off), every)
			end
			return bit32.band(state.lowest(some * size, w), every)
		end, function()
			return every
		end)
	end

	const function compared(how: string, ops: { Operand }): Step?
		const d, p, n, m = ops[1], ops[2], ops[3], ops[4]
		const bits = d.bits
		const signed = how == "eq" or how == "ne" or string.find(how, "^[gl][et]$") ~= nil
		const before = if signed then less else below
		const a = state.lanes(n, bits, signed)
		local b = state.lanes(m, if m.kind == "z" then m.bits else bits, signed)
		if m.kind == "z" and m.bits > bits then
			const get, per = b, m.bits // bits
			b = function(k: number)
				return get(k // per)
			end
		end
		return state.flagged(d, p, bits, true, function(k)
			const alo, ahi = a(k)
			const blo, bhi = b(k)
			if how == "eq" or how == "ne" then
				return (alo == blo and ahi == bhi) == (how == "eq")
			elseif how == "gt" or how == "hi" then
				return before(blo, bhi, alo, ahi)
			elseif how == "lt" or how == "lo" then
				return before(alo, ahi, blo, bhi)
			elseif how == "ge" or how == "hs" then
				return not before(alo, ahi, blo, bhi)
			end
			return not before(blo, bhi, alo, ahi)
		end)
	end

	const function matched(ops: { Operand }, wants: boolean): Step
		const bits = ops[1].bits
		const a, b = state.lanes(ops[3], bits, false), state.lanes(ops[4], bits, false)
		return state.flagged(ops[1], ops[2], bits, true, function(k)
			-- Each 128 bits look at their own.
			const x, part = a(k), 128 // bits
			for i = k - k % part, k - k % part + part - 1 do
				if b(i) == x then
					return wants
				end
			end
			return not wants
		end)
	end

	const function counted(name: string, ops: { Operand }): Step?
		const d, n = ops[1], ops[2]
		const size = string.match(name, "([vp]l)$")
		if size then
			const by = ops[#ops].value * (if size == "vl" then SIZE else SIZE // 8)
			const reads = string.sub(name, 1, 2) == "rd"
			const to, from =
				if reads then state.target(d) else slot(d, true),
				if reads then ArmState.ZERO else slot(n, true)
			return function()
				r[to], r[to + 1] = add(
					r[from],
					r[from + 1],
					by % TWO_32,
					if by < 0 then ONES else 0
				)
				return nil
			end
		end
		const kind, last = string.match(name, "^(%a+)([bhwdp])$")
		const bits = ({ b = 8, h = 16, w = 32, d = 64 })[last or ""]
		const how, way = string.match(kind or "", "^([su]?q?)([id][ne]c)$")
		if kind ~= "cnt" and not how then
			return nil
		end
		local by: () -> number
		if last == "p" then
			const from = bitsOf(slot(n), n.bits)
			by = function()
				return state.count(from)
			end
		else
			local at = 2
			if ops[at] and ops[at].kind == "r" then
				at += 1
			end
			const times = if ops[at + 1] then ops[at + 1].value else 1
			const fixed = pattern(ops[at], 8 * SIZE // (bits :: number)) * times
			by = function()
				return fixed
			end
		end
		const to = if d.kind == "r" then state.target(d) else 0
		if kind == "cnt" then
			return function()
				r[to], r[to + 1] = by(), 0
				return nil
			end
		end
		const signed, minus = how == "sq", way == "dec"
		const function changed(lo: number, hi: number, width: number): (number, number)
			if how ~= "" then
				return vector.saturatingAdd(lo, hi, by(), 0, width, signed, minus)
			end
			return (if minus then sub else add)(lo, hi, by(), 0)
		end

		if d.kind == "z" then
			const get = state.lanes(d, d.bits, signed)
			return state.quietly(state.lanesInto(d, nil, d.bits, function(k)
				const lo, hi = get(k)
				return changed(lo, hi, d.bits)
			end))
		end
		-- `sqincb x0, w0` counts in 32 bits and extends the result.
		const other = ops[if last == "p" then 3 else 2]
		const narrow = d.bits == 32 or other ~= nil and other.kind == "r" and other.bits == 32
		const from = slot(d)
		return state.quietly(function()
			local lo, hi = r[from], r[from + 1]
			if narrow then
				hi = if signed and lo >= SIGN then ONES else 0
			end
			r[to], r[to + 1] = changed(lo, hi, if narrow then 32 else 64)
			return nil
		end)
	end

	const function decode(name: string, ops: { Operand }): Step?
		const step = tests(name, ops) or counted(name, ops)
		const d, last = ops[1], ops[#ops]
		if step or not d or d.kind ~= "p" then
			return step
		elseif last.kind == "p" then
			return between(name, ops)
		end
		const counts = string.match(name, "^while(%a%a)$")
		if counts then
			return counting(counts, ops)
		elseif name == "match" or name == "nmatch" then
			return matched(ops, name == "match")
		end
		const how = string.match(name, "^cmp(%a%a)$")
		return if how then compared(how, ops) else nil
	end

	return decode, steps
end
