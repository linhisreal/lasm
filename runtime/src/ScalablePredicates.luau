--!strict
-- SVE's interpreted instructions that make, combine, test and count predicates.
local ArmState = require("./ArmState")
local ScalableCode = require("./ScalableCode")
local ScalableState = require("./ScalableState")

type Step = ArmState.Step
type Operand = ScalableCode.Operand

local TWO_32 = 4294967296
local SIGN, ONES = 0x80000000, 0xFFFFFFFF
local FFR, PART = ScalableState.FFR, ScalableState.PART

local add, sub, below, less = ArmState.add, ArmState.sub, ArmState.below, ArmState.less

local LOGIC: { [string]: (number, number) -> number } = {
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

local ScalablePredicates = {}

--- How many of `lanes` a pattern takes.
local function pattern(op: Operand?, lanes: number): number
	local n = if op then op.value else 31
	if n == 0 or n == 31 then
		return lanes
	elseif n == 29 or n == 30 then
		return lanes - lanes % (if n == 29 then 4 else 3)
	elseif n > 13 then
		return 0
	end
	local wants = if n <= 8 then n else 2 ^ (n - 5)
	return if wants <= lanes then wants else 0
end

function ScalablePredicates.new(state: ScalableState.State)
	local r, slot, vector = state.r, state.slot, state.vector
	local mask, bitsOf, ends = state.mask, state.read, state.ends
	local SIZE, ALL, EVERY = state.size, state.all, state.every

	local function all(): number
		return ALL
	end

	local function tests(name: string, ops: { Operand }): Step?
		local d, p, n = ops[1], ops[2], ops[3]
		if name == "ptrue" or name == "ptrues" then
			local bits = d.bits
			local some = pattern(p, 8 * SIZE // bits) * bits // 8
			local function value(w: number): number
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
			local on = if p then bitsOf(slot(p)) else all
			return mask(slot(d), function(w)
				return bit32.band(r[FFR + w], on(w))
			end, if name == "rdffrs" then on else nil)
		elseif name == "ptest" then
			local on, from = bitsOf(slot(d)), bitsOf(slot(p))
			return function()
				state.test(on, from)
				return nil
			end
		elseif name == "cntp" then
			local to, on, from = state.target(d), slot(p), bitsOf(slot(n), n.bits)
			return function()
				r[to], r[to + 1] =
					state.count(function(w)
						return bit32.band(r[on + w], from(w))
					end), 0
				return nil
			end
		elseif name == "ctermeq" or name == "ctermne" then
			local a, b, wide = slot(d), slot(p), d.bits == 64
			return function()
				local same = r[a] == r[b] and (not wide or r[a + 1] == r[b + 1])
				local z = ArmState.NZCV
				local met = same == (name == "ctermeq")
				r[z] = if met then 1 else 0
				r[z + 3] = if met or r[z + 2] == 1 then 0 else 1
				return nil
			end
		end
		return nil
	end

	-- `brka` keeps the lanes up to the first that is on, `brkb` those before it.
	local function breaks(name: string, sets: boolean, ops: { Operand }): Step
		local to, p, n = slot(ops[1]), slot(ops[2]), slot(ops[3])
		local m = if ops[4] then slot(ops[4]) else n
		local kind, zeroes = string.sub(name, 4, 4), ops[2].how == "z"
		local after = string.sub(name, -1) == "a"
		local on = bitsOf(p)
		local function lastIsOn(): boolean
			local first, last = ends(on)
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
			local here = on(w)
			local hits = bit32.band(r[m + w], here)
			local first = bit32.band(hits, -hits)
			local before = if found
				then 0
				else bit32.band(if first == 0 then ONES else first - 1, ONES)
			if after and not found then
				before = bit32.bor(before, first)
			end
			found = found or first ~= 0
			local value = bit32.band(before, here)
			if kind == "p" then
				return if keeps then value else 0
			elseif not zeroes then
				return bit32.bor(value, bit32.band(r[to + w], bit32.bxor(here, ALL)))
			end
			return value
		end, if not sets then nil elseif kind == "n" then all else on)
	end

	-- `f` picks the lane each lane comes from and the register.
	local function arranged(d: Operand, bits: number, f: (number) -> (number, number)): Step
		local size = bits // 8
		return mask(slot(d), function(w)
			local value, first = 0, w // 8 // size
			for k = 0, math.min(32, SIZE) // size - 1 do
				local from, i = f(first + k)
				local at = i * size
				value += bit32.extract(r[from + at // 32 * PART], at % 32, size) * 2 ^ (k * size)
			end
			return value
		end)
	end

	local function between(name: string, ops: { Operand }): Step?
		local d, p, n = ops[1], ops[2], ops[3]
		local plain = string.match(name, "^(%a+)s$")
		local sets = plain ~= nil and (LOGIC[plain] ~= nil or string.sub(name, 1, 3) == "brk")
		local base = if sets then plain :: string else name
		if string.sub(base, 1, 3) == "brk" then
			return breaks(base, sets, ops)
		end
		local logic = LOGIC[base]
		local to = slot(d)
		if logic then
			if #ops == 2 then
				local from = bitsOf(slot(p))
				return mask(to, from, if sets then from else nil)
			end
			local on, a, b = bitsOf(slot(p)), slot(n), slot(ops[4] or n)
			local merges = p.how == "m"
			return mask(to, function(w)
				local here = on(w)
				local value = bit32.band(logic(r[a + w], r[b + w]), here)
				if merges then
					value = bit32.bor(value, bit32.band(r[to + w], bit32.bnot(here)))
				end
				return value
			end, if sets then on else nil)
		elseif base == "sel" then
			local on, a, b = slot(p), slot(n), slot(ops[4])
			return mask(to, function(w)
				local here = r[on + w]
				return bit32.bor(bit32.band(r[a + w], here), bit32.band(r[b + w], bit32.bnot(here)))
			end)
		elseif base == "pfirst" then
			local on, a = bitsOf(slot(p)), slot(n)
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
			local on, old = bitsOf(slot(p), d.bits), bitsOf(slot(n), d.bits)
			local past, found = 0, false
			return mask(to, function(w)
				if w == 0 then
					local first, last = ends(old)
					past, found = if first then last + 1 else 0, false
				end
				local left = if found
					then 0
					else bit32.band(on(w), bit32.bnot(state.lowest(past, w)))
				found = found or left ~= 0
				return bit32.band(left, -left)
			end, on)
		elseif base == "psel" then
			local a, b, by = slot(p), slot(n), 2 * (n.by :: number)
			local size, at = n.bits // 8, n.index :: number
			return mask(to, function(w)
				local k = (r[by] + at) % (SIZE // size)
				return if state.isOn(b, n.bits, k) then r[a + w] else 0
			end)
		elseif base == "rev" then
			local a, last = slot(p), 8 * SIZE // d.bits - 1
			return arranged(d, d.bits, function(k)
				return a, last - k
			end)
		elseif base == "punpklo" or base == "punpkhi" then
			local a, some = slot(p), SIZE // 2
			local from = if base == "punpkhi" then some else 0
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
		local kind, second = string.match(base, "^(%a+)([12])$")
		if not kind then
			return nil
		end
		local a, b, odd = slot(p), slot(n), if second == "2" then 1 else 0
		local half = 4 * SIZE // d.bits
		return arranged(d, d.bits, function(k)
			if kind == "uzp" then
				return if k < half then a else b, k % half * 2 + odd
			elseif kind == "zip" then
				return if k % 2 == 0 then a else b, odd * half + k // 2
			end
			return if k % 2 == 0 then a else b, k - k % 2 + odd
		end)
	end

	-- How many of `lanes` lanes a `while` instruction turns on, one for each step the counter has
	-- left, and whether those are the last ones.
	local function steps(how: string, ops: { Operand }, lanes: number): (() -> number, boolean)
		local a, b, wide, size = slot(ops[2]), slot(ops[3]), ops[2].bits == 64, ops[1].bits // 8
		local signed = how == "lt" or how == "le" or how == "gt" or how == "ge"
		local down = how == "gt" or how == "ge" or how == "hi" or how == "hs"
		local equal = how == "le" or how == "ls" or how == "ge" or how == "hs"
		local function read(at: number): (number, number)
			local lo = r[at]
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
				local before = if signed then less else below
				local lo, hi = sub(blo, bhi, alo, ahi)
				if equal then
					-- Counting past the last number wraps, and the loop never ends.
					local top = if down
						then (if signed then SIGN else 0)
						else (if signed then SIGN - 1 else ONES)
					local limit = r[b]
					local forever = if wide
						then r[b + 1] == top and limit == (if down then 0 else ONES)
						else limit == top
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
		end,
			down
	end

	local function counting(how: string, ops: { Operand }): Step
		local to, size, every = slot(ops[1]), ops[1].bits // 8, EVERY[ops[1].bits]
		local left, down = steps(how, ops, SIZE // size)
		local some = 0
		return mask(to, function(w)
			if w == 0 then
				some = left()
			end
			if down then
				local off = state.lowest(SIZE - some * size, w)
				return bit32.band(bit32.bnot(off), every)
			end
			return bit32.band(state.lowest(some * size, w), every)
		end, function()
			return every
		end)
	end

	local function compared(how: string, ops: { Operand }): Step?
		local d, p, n, m = ops[1], ops[2], ops[3], ops[4]
		local bits = d.bits
		local signed = how == "eq" or how == "ne" or string.find(how, "^[gl][et]$") ~= nil
		local before = if signed then less else below
		local a = state.lanes(n, bits, signed)
		local b = state.lanes(m, if m.kind == "z" then m.bits else bits, signed)
		if m.kind == "z" and m.bits > bits then
			local get, per = b, m.bits // bits
			b = function(k: number)
				return get(k // per)
			end
		end
		return state.flagged(d, p, bits, true, function(k)
			local alo, ahi = a(k)
			local blo, bhi = b(k)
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

	-- Lanes equal to any lane of the other register, or to none.
	local function matched(ops: { Operand }, wants: boolean): Step
		local bits = ops[1].bits
		local a, b = state.lanes(ops[3], bits, false), state.lanes(ops[4], bits, false)
		return state.flagged(ops[1], ops[2], bits, true, function(k)
			-- Each 128 bits look at their own.
			local x, part = a(k), 128 // bits
			for i = k - k % part, k - k % part + part - 1 do
				if b(i) == x then
					return wants
				end
			end
			return not wants
		end)
	end

	-- `cntb`, `incd`, `sqdecp` and `addvl`.
	local function counted(name: string, ops: { Operand }): Step?
		local d, n = ops[1], ops[2]
		local size = string.match(name, "([vp]l)$")
		if size then
			local by = ops[#ops].value * (if size == "vl" then SIZE else SIZE // 8)
			local reads = string.sub(name, 1, 2) == "rd"
			local to, from =
				if reads then state.target(d) else slot(d, true),
				if reads then ArmState.ZERO else slot(n, true)
			return function()
				r[to], r[to + 1] =
					add(r[from], r[from + 1], by % TWO_32, if by < 0 then ONES else 0)
				return nil
			end
		end
		local kind, last = string.match(name, "^(%a+)([bhwdp])$")
		local bits = ({ b = 8, h = 16, w = 32, d = 64 })[last or ""]
		local how, way = string.match(kind or "", "^([su]?q?)([id][ne]c)$")
		if kind ~= "cnt" and not how then
			return nil
		end
		local by: () -> number
		if last == "p" then
			local from = bitsOf(slot(n), n.bits)
			by = function()
				return state.count(from)
			end
		else
			local at = 2
			if ops[at] and ops[at].kind == "r" then
				at += 1
			end
			local times = if ops[at + 1] then ops[at + 1].value else 1
			local fixed = pattern(ops[at], 8 * SIZE // (bits :: number)) * times
			by = function()
				return fixed
			end
		end
		local to = if d.kind == "r" then state.target(d) else 0
		if kind == "cnt" then
			return function()
				r[to], r[to + 1] = by(), 0
				return nil
			end
		end
		local signed, minus = how == "sq", way == "dec"
		local function changed(lo: number, hi: number, width: number): (number, number)
			if how ~= "" then
				return vector.saturatingAdd(lo, hi, by(), 0, width, signed, minus)
			end
			return (if minus then sub else add)(lo, hi, by(), 0)
		end
		if d.kind == "z" then
			local get = state.lanes(d, d.bits, signed)
			return state.quietly(state.lanesInto(d, nil, d.bits, function(k)
				local lo, hi = get(k)
				return changed(lo, hi, d.bits)
			end))
		end
		-- `sqincb x0, w0` counts in 32 bits and extends the result.
		local other = ops[if last == "p" then 3 else 2]
		local narrow = d.bits == 32 or other ~= nil and other.kind == "r" and other.bits == 32
		local from = slot(d)
		return state.quietly(function()
			local lo, hi = r[from], r[from + 1]
			if narrow then
				hi = if signed and lo >= SIGN then ONES else 0
			end
			r[to], r[to + 1] = changed(lo, hi, if narrow then 32 else 64)
			return nil
		end)
	end

	-- The step for an instruction about predicates or counts, if it is one.
	local function decode(name: string, ops: { Operand }): Step?
		local step = tests(name, ops) or counted(name, ops)
		local d, last = ops[1], ops[#ops]
		if step or not d or d.kind ~= "p" then
			return step
		elseif last.kind == "p" then
			return between(name, ops)
		end
		local counts = string.match(name, "^while(%a%a)$")
		if counts then
			return counting(counts, ops)
		elseif name == "match" or name == "nmatch" then
			return matched(ops, name == "match")
		end
		local how = string.match(name, "^cmp(%a%a)$")
		return if how then compared(how, ops) else nil
	end

	return decode, steps
end

return ScalablePredicates
