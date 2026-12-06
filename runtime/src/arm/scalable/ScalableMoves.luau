--!strict
const ScalableCode = require("./ScalableCode")
const ScalableState = require("./ScalableState")
const ArmState = require("@lasm/arm/ArmState")
const ArmUnit = require("@lasm/arm/ArmUnit")

type Operand = ScalableCode.Operand
type Lane = ScalableState.Lane

type Step = ArmState.Step

const ONES = 0xFFFFFFFF

const add, mul, shl = ArmState.add, ArmState.mul, ArmState.shl

export function new(state: ScalableState.State)
	const r, vector = state.r, state.vector
	const lanes, slot = state.lanes, state.slot
	const BITS = 8 * state.size

	const function moved(name: string, ops: { Operand }): Step?
		const own, p = ScalableState.governed(ops)
		const d, n = own[1], own[2]
		if name == "sel" then
			const a, b, on =
				lanes(n, d.bits, false),
				lanes(own[3], d.bits, false),
				slot(p :: Operand)
			return state.lanesInto(d, nil, d.bits, function(k)
				return (if state.isOn(on, d.bits, k) then a else b)(k)
			end)
		elseif #own ~= 2 then
			return nil
		end
		const bits = if d.bits == 0 then 64 else d.bits
		if bits == 128 then
			local from, index = slot(n), if n.kind == "f" then 0 else n.index
			const to = slot(d)
			from += (index or 0) * ScalableState.PART
			const keeps = (index or 0) * 128 < BITS
			return function()
				for k, w in state.words do
					r[to + w] = if keeps then r[from + (k - 1) % 4] else 0
				end
				return nil
			end
		elseif n.index and n.index * bits >= BITS then
			return state.lanesInto(d, p, bits, function()
				return 0, 0
			end)
		elseif name == "fmov" and n.kind == "imm" then
			const lo, hi = ArmUnit.float(n.value, bits)
			return state.lanesInto(d, p, bits, function()
				return lo, hi
			end)
		end
		return state.lanesInto(d, p, bits, lanes(n, bits, false, true))
	end

	const function arranged(name: string, ops: { Operand }): Step?
		const d, n, m = ops[1], ops[2], ops[3]
		const bits = d.bits
		const size, count = bits // 8, BITS // bits
		const kind, second = string.match(name, "^(%a+)([12])$")
		if kind == "zip" or kind == "uzp" or kind == "trn" then
			const part = math.min(bits, 64)
			const each, more = bits // part, if second == "2" then 1 else 0
			const a, b, half = lanes(n, part, false), lanes(m, part, false), count // 2
			return state.lanesInto(d, nil, part, function(i)
				const k, from = i // each, i % each
				if kind == "uzp" then
					return (if k < half then a else b)((k % half * 2 + more) * each + from)
				end
				const lane = if kind == "trn" then k - k % 2 + more else k // 2 + more * half
				return (if k % 2 == 0 then a else b)(lane * each + from)
			end)
		elseif name == "rev" then
			const a = lanes(n, bits, false)
			return state.lanesInto(d, nil, bits, function(k)
				return a(count - 1 - k)
			end)
		elseif name == "revd" then
			const to, on, from = slot(d), slot(n), slot(m)
			return function()
				if r[on] % 2 == 1 then
					const a, b, c, e = r[from], r[from + 1], r[from + 2], r[from + 3]
					r[to], r[to + 1], r[to + 2], r[to + 3] = c, e, a, b
				end
				return nil
			end
		elseif name == "index" then
			const start, step = lanes(n, bits, false), lanes(m, bits, false)
			return state.lanesInto(d, nil, bits, function(k)
				const lo, hi = start(0)
				local by, high = step(0)
				by, high = mul(by, high, k, 0)
				return add(lo, hi, by, high)
			end)
		elseif name == "insr" then
			const old, value = lanes(d, bits, false), lanes(n, bits, false)
			return state.lanesInto(d, nil, bits, function(k)
				if k == 0 then
					return value(0)
				end
				return old(k - 1)
			end)
		elseif name == "ext" then
			local by = ops[#ops].value
			const first, other =
				slot(n),
				if #ops == 4 then slot(m) else ScalableState.after(slot(n))
			by = if by < state.size then by else 0
			if state.size == 16 then
				return vector.extract(16, true, slot(d), first, other, by)
			end
			const a, b = state.lane(first, 8, false), state.lane(other, 8, false)
			return state.lanesInto(d, nil, 8, function(k)
				k += by
				if k < state.size then
					return a(k)
				end
				return b(k - state.size)
			end)
		elseif name == "tbl" or name == "tbx" then
			const tables: { Lane } = {}
			local at = slot(n)
			for _ = 1, n.count do
				table.insert(tables, state.lane(at, bits, false))
				at = ScalableState.after(at)
			end
			const index, old = lanes(m, bits, false), lanes(d, bits, false)
			return state.lanesInto(d, nil, bits, function(k)
				const i, high = index(k)
				const from = if high == 0 then tables[i // count + 1] else nil
				if from then
					return from(i % count)
				elseif name == "tbx" then
					return old(k)
				end
				return 0, 0
			end)
		elseif name == "adr" then
			const base, index =
				lanes(n.base :: Operand, bits, false),
				lanes(n.offset :: Operand, bits, false)
			const extends = n.how == "sxtw" or n.how == "uxtw"
			return state.lanesInto(d, nil, bits, function(k)
				const lo, hi = base(k)
				local by, high = index(k)
				if extends then
					high = if n.how == "sxtw" then bit32.arshift(by, 31) else 0
				end
				by, high = shl(by, high, n.shift)
				return add(lo, hi, by, high)
			end)
		elseif name == "splice" then
			const on, a = slot(n), slot(m)
			const b = if #ops == 4 then slot(ops[4]) else ScalableState.after(a)
			const first, rest = state.lane(a, bits, false), state.lane(b, bits, false)
			local from, some, mask = 0, 0, state.read(on, bits)
			const step = state.lanesInto(d, nil, bits, function(k)
				if k < some then
					return first(from + k)
				end
				return rest(k - some)
			end)
			return function()
				const low, high = state.ends(mask)
				from, some = 0, 0
				if low then
					from = low // size
					some = high // size - from + 1
				end
				return step()
			end
		elseif name == "compact" then
			const on, a = slot(n), lanes(m, bits, false)
			return state.lanesInto(d, nil, bits, function(k)
				local left = k
				for i = 0, count - 1 do
					if state.isOn(on, bits, i) then
						if left == 0 then
							return a(i)
						end
						left -= 1
					end
				end
				return 0, 0
			end)
		elseif name == "histcnt" then
			const on, a, b = slot(n), lanes(m, bits, false), lanes(ops[4], bits, false)
			return state.lanesInto(d, n, bits, function(k)
				const lo, hi = a(k)
				local sum = 0
				for i = 0, k do
					const blo, bhi = b(i)
					if state.isOn(on, bits, i) and blo == lo and bhi == hi then
						sum += 1
					end
				end
				return sum, 0
			end)
		elseif name == "histseg" then
			const a, b = lanes(n, 8, false), lanes(m, 8, false)
			return state.lanesInto(d, nil, 8, function(k)
				local x, sum = a(k), 0
				for i = 0, 15 do
					if b(i) == x then
						sum += 1
					end
				end
				return sum, 0
			end)
		end
		return nil
	end

	const function last(name: string, ops: { Operand }): Step
		-- `lastb` takes the last lane that is on, `lasta` the one after it.
		const d, p, n = ops[1], ops[2], ops[#ops]
		const bits = n.bits
		const a, count, on = lanes(n, bits, false), BITS // bits, state.read(slot(p), bits)
		const keeps, next = string.sub(name, 1, 1) == "c", string.sub(name, -1) == "a"
		const old = if d.kind == "z" then nil else lanes(d, bits, false)
		return function()
			const low, high = state.ends(on)
			const k = if low then high // (bits // 8) else -1
			local lo, hi
			if not low and keeps then
				if not old then
					return nil
				end
				lo, hi = old(0)
				if d.kind == "r" and bits < 64 then
					lo, hi = lo % 2 ^ bits, 0
				end
			else
				lo, hi = a(if next then (k + 1) % count elseif k < 0 then count - 1 else k)
			end
			if d.kind == "z" then
				for i = 0, count - 1 do
					state.insert(slot(d), bits, i, lo, hi)
				end
			elseif d.kind == "r" then
				const to = state.target(d)
				r[to], r[to + 1] = lo, hi
			else
				state.single(slot(d), bits, lo, hi)
			end
			return nil
		end
	end

	const function reduced(name: string, ops: { Operand }): Step?
		const kind, each = string.match(name, "^(%a-)(q?)v$")
		const d, p, n = ops[1], ops[2], ops[3]
		if not kind or d.kind ~= "f" and d.kind ~= "v" or not n then
			return nil
		end
		const signed, how = string.match(kind, "^([su]?)(%a%a%a?)$")
		const bits, on = n.bits, slot(p)
		const a, to = lanes(n, bits, signed == "s"), slot(d)
		const none: { [string]: { number } } = {
			["and"] = { ONES, ONES },
			["or"] = { 0, 0 },
			eor = { 0, 0 },
			add = { 0, 0 },
			max = { 0, 0 },
			min = { ONES, ONES },
		}
		local start = none[how or ""]
		if not start then
			return nil
		elseif signed == "s" and how ~= "add" then
			local low, high = shl(1, 0, bits - 1)
			low, high = ArmState.sub(0, 0, low, high)
			start = if how == "max" then { low, high } else { bit32.bnot(low), bit32.bnot(high) }
		end

		const function reduce(first: number, step: number): (number, number)
			local lo, hi = start[1], start[2]
			for k = first, BITS // bits - 1, step do
				if state.isOn(on, bits, k) then
					const blo, bhi = a(k)
					if how == "add" then
						lo, hi = add(lo, hi, blo, bhi)
					elseif how == "and" then
						lo, hi = bit32.band(lo, blo), bit32.band(hi, bhi)
					elseif how == "or" then
						lo, hi = bit32.bor(lo, blo), bit32.bor(hi, bhi)
					elseif how == "eor" then
						lo, hi = bit32.bxor(lo, blo), bit32.bxor(hi, bhi)
					elseif
						(if signed == "s" then ArmState.less else ArmState.below)(lo, hi, blo, bhi)
						== (how == "max")
					then
						lo, hi = blo, bhi
					end
				end
			end
			return lo, hi
		end

		if each == "q" then
			-- Each lane is a reduction of its own.
			const count = 128 // bits
			return function()
				const out = {}
				for k = 0, count - 1 do
					out[k + 1] = { reduce(k, count) }
				end
				for k, words in out do
					vector.insert(to, bits, k - 1, words[1], words[2])
				end
				state.clearUpper(to)
				return nil
			end
		end
		return function()
			state.single(to, d.bits, reduce(0, 1))
			return nil
		end
	end

	const MOVES = {
		mov = true,
		fmov = true,
		dup = true,
		dupm = true,
		cpy = true,
		movprfx = true,
		sel = true
	}

	return function(name: string, ops: { Operand }): Step?
		if #ops < 2 then
			return nil
		elseif string.find(name, "^c?last[ab]$") then
			return last(name, ops)
		elseif ops[1].kind ~= "z" then
			return reduced(name, ops)
		elseif MOVES[name] then
			return moved(name, ops)
		end
		return arranged(name, ops)
	end
end
