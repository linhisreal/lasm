--!strict
-- The commonest SVE instructions on long vectors, done to all of a vector in one loop: the general
-- way calls several functions for each lane.
local ArmFloat = require("./ArmFloat")
local ArmState = require("./ArmState")
local ArmUnit = require("./ArmUnit")
local Int32 = require("./Int32")
local ScalableCode = require("./ScalableCode")
local ScalableMemory = require("./ScalableMemory")
local ScalableState = require("./ScalableState")

type Step = ArmState.Step
type Operand = ScalableCode.Operand
type Word = (a: number, b: number, c: number) -> number
type Pair = (number, number, number, number, number, number) -> (number, number)

local TWO_32 = 4294967296
local SIGN, ONES = 0x80000000, 0xFFFFFFFF
local PART = ScalableState.PART
local FPCR, FPSR = ArmState.FPCR, ArmState.FPSR
local band, bor, bxor, bnot = bit32.band, bit32.bor, bit32.bxor, bit32.bnot
local extract = bit32.extract
-- Exceptions are tracked.
local TRACKED = 0x20000
local INEXACT, INVALID = 32, 1
-- The smallest normal `float`.
local LEAST = 2 ^ -126

-- What each word becomes, whatever the lanes are.
local BITWISE: { [string]: Word } = {
	["and"] = function(a, b)
		return band(a, b)
	end,
	bic = function(a, b)
		return band(a, bnot(b))
	end,
	orr = function(a, b)
		return bor(a, b)
	end,
	eor = function(a, b)
		return bxor(a, b)
	end,
}

local MASKS: { [number]: { [number]: number } } = { [8] = {}, [16] = {} }
for bits, masks in MASKS do
	for on = 0, 15 do
		local mask = 0
		for byte = 0, 3 do
			if extract(on, byte - byte % (bits // 8)) == 1 then
				mask += 255 * 256 ^ byte
			end
		end
		masks[on] = mask
	end
end

-- Lanes of 8 and 16 bits: the top bit of each is added by itself, so no carry leaves a lane.
local function narrow(bits: number): { [string]: Word }
	local tops = if bits == 8 then 0x80808080 else 0x80008000
	local rest, ones, size = bnot(tops), tops // 2 ^ (bits - 1), 2 ^ bits
	local function add(a: number, b: number): number
		return bxor(band(a, rest) + band(b, rest), band(bxor(a, b), tops))
	end
	local function sub(a: number, b: number): number
		return bxor(bor(a, tops) - band(b, rest), band(bnot(bxor(a, b)), tops))
	end
	local function mul(a: number, b: number): number
		local out = 0
		for at = 0, 31, bits do
			out += extract(a, at, bits) * extract(b, at, bits) % size * 2 ^ at
		end
		return out
	end
	return {
		add = add,
		sub = sub,
		mul = mul,
		mla = function(a, b, c)
			return add(c, mul(a, b))
		end,
		mls = function(a, b, c)
			return sub(c, mul(a, b))
		end,
		mad = function(a, b, c)
			return add(b, mul(c, a))
		end,
		msb = function(a, b, c)
			return sub(b, mul(c, a))
		end,
		-- By one number for all lanes.
		lsl = function(a, b)
			local by = b % size
			return if by < bits then band(bit32.lshift(a, by), ones * (size - 2 ^ by)) else 0
		end,
		lsr = function(a, b)
			local by = b % size
			return if by < bits then band(bit32.rshift(a, by), ones * (2 ^ (bits - by) - 1)) else 0
		end,
	}
end

local NARROW = { [8] = narrow(8), [16] = narrow(16) }

local mul = Int32.mul

local WORDS: { [string]: Word } = {
	add = function(a, b)
		return (a + b) % TWO_32
	end,
	sub = function(a, b)
		return (a - b) % TWO_32
	end,
	mul = function(a, b)
		return mul(a, b)
	end,
	mla = function(a, b, c)
		return (c + mul(a, b)) % TWO_32
	end,
	mls = function(a, b, c)
		return (c - mul(a, b)) % TWO_32
	end,
	mad = function(a, b, c)
		return (b + mul(c, a)) % TWO_32
	end,
	msb = function(a, b, c)
		return (b - mul(c, a)) % TWO_32
	end,
	smax = function(a, b)
		return if bxor(a, SIGN) > bxor(b, SIGN) then a else b
	end,
	smin = function(a, b)
		return if bxor(a, SIGN) < bxor(b, SIGN) then a else b
	end,
	umax = function(a, b)
		return math.max(a, b)
	end,
	umin = function(a, b)
		return math.min(a, b)
	end,
	lsl = function(a, b)
		return if b < 32 then bit32.lshift(a, b) else 0
	end,
	lsr = function(a, b)
		return if b < 32 then bit32.rshift(a, b) else 0
	end,
	asr = function(a, b)
		return bit32.arshift(a, math.min(b, 31))
	end,
}

local PAIRS: { [string]: Pair } = {
	add = ArmState.add,
	sub = ArmState.sub,
	mul = ArmState.mul,
	mla = function(alo, ahi, blo, bhi, clo, chi)
		local lo, hi = ArmState.mul(alo, ahi, blo, bhi)
		return ArmState.add(clo, chi, lo, hi)
	end,
	mls = function(alo, ahi, blo, bhi, clo, chi)
		local lo, hi = ArmState.mul(alo, ahi, blo, bhi)
		return ArmState.sub(clo, chi, lo, hi)
	end,
	mad = function(alo, ahi, blo, bhi, clo, chi)
		local lo, hi = ArmState.mul(clo, chi, alo, ahi)
		return ArmState.add(blo, bhi, lo, hi)
	end,
	msb = function(alo, ahi, blo, bhi, clo, chi)
		local lo, hi = ArmState.mul(clo, chi, alo, ahi)
		return ArmState.sub(blo, bhi, lo, hi)
	end,
}

-- Those that take their operands the other way round.
local REVERSED: { [string]: string } =
	{ subr = "sub", lslr = "lsl", lsrr = "lsr", asrr = "asr", fsubr = "fsub", fdivr = "fdiv" }

local FLOATS: { [string]: string } =
	{ fadd = "add", fsub = "sub", fmul = "mul", fdiv = "div", fmax = "max", fmin = "min" }
-- Whether the first register is what is added, and what negates the product (1) and that (2).
local FUSED: { [string]: { own: boolean, neg: number } } = {
	fmla = { own = true, neg = 0 },
	fmls = { own = true, neg = 1 },
	fnmla = { own = true, neg = 3 },
	fnmls = { own = true, neg = 2 },
	fmad = { own = false, neg = 0 },
	fmsb = { own = false, neg = 1 },
	fnmad = { own = false, neg = 3 },
	fnmsb = { own = false, neg = 2 },
}

-- Whether a comparison's operands swap, whether the lanes are signed, and whether equal ones match.
local ORDERS: { [string]: { swaps: boolean, signed: boolean, equal: boolean } } = {
	gt = { swaps = true, signed = true, equal = false },
	ge = { swaps = true, signed = true, equal = true },
	lt = { swaps = false, signed = true, equal = false },
	le = { swaps = false, signed = true, equal = true },
	hi = { swaps = true, signed = false, equal = false },
	hs = { swaps = true, signed = false, equal = true },
	lo = { swaps = false, signed = false, equal = false },
	ls = { swaps = false, signed = false, equal = true },
}

local ScalableWhole = {}

--- Gives the quick step for an instruction, or `general`, which does the same, if it has none.
function ScalableWhole.new(
	state: ScalableState.State,
	memory: ScalableMemory.Memory
): (name: string, ops: { Operand }, general: Step) -> Step
	local r, cpu, words = state.r, state.cpu, state.words
	local m, slot, SIZE = cpu.m, state.slot, state.size
	local fp = ArmFloat :: any
	local count = #words
	-- Where a predicate keeps the bit of each word's lane.
	local place: { [number]: { slots: { number }, bits: { number } } } = {}
	for _, bits in { 32, 64 } do
		local slots, at = {}, {}
		for i = 0, count - 1 do
			local byte = 4 * i - 4 * i % (bits // 8)
			table.insert(slots, byte // 32 * PART)
			table.insert(at, byte % 32)
		end
		place[bits] = { slots = slots, bits = at }
	end

	-- Whether every lane is on in the predicate at slot `p`.
	local function full(p: number, bits: number): boolean
		local every = state.every[bits]
		for w = 0, state.past, PART do
			local all = if SIZE - w // 8 >= 32 then every else band(every, state.lowest(SIZE, w))
			if band(r[p + w], all) ~= all then
				return false
			end
		end
		return true
	end

	-- An operand's words are those of a table from a slot on: the registers, or a number's own.
	local function source(
		op: Operand,
		bits: number,
		float: boolean?
	): ({ [number]: number }?, number)
		if op.kind == "z" and not op.index and (op.bits == bits or op.bits == 0) then
			return r, slot(op)
		elseif op.kind == "imm" then
			local own = {}
			local lo, hi = op.lo, op.hi
			if float then
				lo, hi = ArmUnit.float(op.value, bits)
			end
			if bits == 8 then
				lo = lo % 0x100 * 0x01010101
			elseif bits == 16 then
				lo = lo % 0x10000 * 0x00010001
			end
			for k, w in words do
				own[w] = if bits == 64 and k % 2 == 0 then hi else lo
			end
			return own, 0
		end
		return nil, 0
	end

	-- `d = f(a, b, c)` in each word, where `c` is what was there.
	local function each(
		f: Word,
		d: number,
		p: number?,
		zeroes: boolean,
		bits: number,
		x: { [number]: number },
		a: number,
		y: { [number]: number },
		b: number
	): Step
		local where, masks = place[math.max(bits, 32)], MASKS[bits]
		local slots, at = where.slots, where.bits
		return function()
			if not p or full(p, bits) then
				for _, w in words do
					local to = d + w
					r[to] = f(x[a + w], y[b + w], r[to])
				end
			elseif masks then
				for i, w in words do
					local to, mask = d + w, masks[extract(r[p + slots[i]], at[i], 4)]
					local old = r[to]
					r[to] = bor(
						band(f(x[a + w], y[b + w], old), mask),
						if zeroes then 0 else band(old, bnot(mask))
					)
				end
			else
				for i, w in words do
					local to = d + w
					if extract(r[p + slots[i]], at[i]) == 1 then
						r[to] = f(x[a + w], y[b + w], r[to])
					elseif zeroes then
						r[to] = 0
					end
				end
			end
			return nil
		end
	end

	-- The same for lanes of 64 bits.
	local function pairs64(
		f: Pair,
		d: number,
		p: number?,
		zeroes: boolean,
		x: { [number]: number },
		a: number,
		y: { [number]: number },
		b: number
	): Step
		local where = place[64]
		local slots, at = where.slots, where.bits
		return function()
			local all = not p or full(p, 64)
			for i = 1, count, 2 do
				local w = words[i]
				local to = d + w
				if all or extract(r[(p :: number) + slots[i]], at[i]) == 1 then
					local i1, i2 = a + w, b + w
					r[to], r[to + 1] = f(x[i1], x[i1 + 1], y[i2], y[i2 + 1], r[to], r[to + 1])
				elseif zeroes then
					r[to], r[to + 1] = 0, 0
				end
			end
			return nil
		end
	end

	local scratch = buffer.create(8)

	local function float32(op: string): Word
		local run = fp[op .. "32"]
		local function whole(a: number, b: number): number
			local w, flags = run(a, b, TRACKED)
			if flags ~= 0 then
				r[FPSR] = bor(r[FPSR], flags)
			end
			return w
		end
		if op ~= "add" and op ~= "sub" and op ~= "mul" then
			return whole
		end
		local product, turn = op == "mul", if op == "sub" then SIGN else 0
		-- A normal result is right as doubles give it, once it is known whether it was rounded.
		return function(a, b)
			buffer.writeu32(scratch, 0, a)
			buffer.writeu32(scratch, 4, bxor(b, turn))
			local x, y = buffer.readf32(scratch, 0), buffer.readf32(scratch, 4)
			local z = if product then x * y else x + y
			buffer.writef32(scratch, 0, z)
			local w = buffer.readf32(scratch, 0)
			local size = math.abs(w)
			if
				size > LEAST
				and size < math.huge
				and (
					band(r[FPSR], INEXACT) ~= 0
					or z == w and (product or z - x == y and z - y == x)
				)
			then
				return buffer.readu32(scratch, 0)
			end
			return whole(a, b)
		end
	end

	local function fused32(own: boolean, neg: number): Word
		local run = fp.fma32
		return function(a, b, c)
			if not own then
				a, b, c = c, a, b
			end
			local w, flags = run(a, b, c, neg, TRACKED)
			if flags ~= 0 then
				r[FPSR] = bor(r[FPSR], flags)
			end
			return w
		end
	end

	local function float64(op: string): Pair
		local run = fp[op .. "64"]
		return function(alo, ahi, blo, bhi)
			local lo, hi, flags = run(alo, ahi, blo, bhi, TRACKED)
			if flags ~= 0 then
				r[FPSR] = bor(r[FPSR], flags)
			end
			return lo, hi
		end
	end

	local function fused64(own: boolean, neg: number): Pair
		local run = fp.fma64
		return function(alo, ahi, blo, bhi, clo, chi)
			if not own then
				alo, ahi, blo, bhi, clo, chi = clo, chi, alo, ahi, blo, bhi
			end
			local lo, hi, flags = run(alo, ahi, blo, bhi, clo, chi, neg, TRACKED)
			if flags ~= 0 then
				r[FPSR] = bor(r[FPSR], flags)
			end
			return lo, hi
		end
	end

	local function lanes(name: string, ops: { Operand }, general: Step): Step?
		local own, p = ScalableState.governed(ops)
		local d, n, k = own[1], own[2], own[3]
		if #own ~= 3 or d.bits < 8 or d.bits > 64 then
			return nil
		end
		local bits = d.bits
		local on, zeroes = if p then slot(p) else nil, p ~= nil and p.how == "z"
		local plain = REVERSED[name]
		if plain then
			name, n, k = plain, k, n
		end
		local op, fused = FLOATS[name], FUSED[name]
		local float = op ~= nil or fused ~= nil
		local x, a = source(n, bits, float)
		local y, b = source(k, bits, float)
		if not x or not y or float and bits < 32 then
			return nil
		elseif bits < 32 and string.sub(name, 1, 2) == "ls" and k.kind ~= "imm" then
			return nil
		end
		local to = slot(d)
		if float then
			local step: Step
			if bits == 32 then
				local f = if op then float32(op) else fused32(fused.own, fused.neg)
				step = each(f, to, on, zeroes, bits, x, a, y, b)
			else
				local f = if op then float64(op) else fused64(fused.own, fused.neg)
				step = pairs64(f, to, on, zeroes, x, a, y, b)
			end
			return function()
				return if r[FPCR] == 0 then step() else general()
			end
		end
		local bitwise = BITWISE[name]
		if bitwise then
			return each(bitwise, to, on, zeroes, bits, x, a, y, b)
		elseif bits == 64 then
			local f = PAIRS[name]
			return if f then pairs64(f, to, on, zeroes, x, a, y, b) else nil
		end
		local f = (if bits == 32 then WORDS else NARROW[bits])[name]
		return if f then each(f, to, on, zeroes, bits, x, a, y, b) else nil
	end

	-- Conversions of numbers with 32 bits on one side at least, and square roots.
	local function single(name: string, ops: { Operand }, general: Step): Step?
		local own, p = ScalableState.governed(ops)
		local d, n = own[1], own[2]
		if #own ~= 2 or n.kind ~= "z" or n.index then
			return nil
		end
		local from, to = n.bits, d.bits
		if from ~= 32 and from ~= 64 or to ~= 32 and to ~= 64 then
			return nil
		end
		local signed = string.sub(name, -1) == "s" or name == "scvtf"
		local f: ((number, number) -> (number, number))? = nil
		if name == "fsqrt" then
			local root = fp["sqrt" .. to]
			f = function(lo, hi)
				local rlo: number, rhi: number, flags: number
				if to == 64 then
					rlo, rhi, flags = root(lo, hi, TRACKED)
				else
					rlo, flags = root(lo, TRACKED)
					rhi = 0
				end
				r[FPSR] = bor(r[FPSR], flags)
				return rlo, rhi
			end
		end
		if name == "scvtf" or name == "ucvtf" then
			if from == 64 then
				return nil
			end
			f = function(lo, _)
				local x = if signed and lo >= SIGN then lo - TWO_32 else lo
				if to == 64 then
					buffer.writef64(scratch, 0, x)
					return buffer.readu32(scratch, 0), buffer.readu32(scratch, 4)
				end
				buffer.writef32(scratch, 0, x)
				if buffer.readf32(scratch, 0) ~= x then
					r[FPSR] = bor(r[FPSR], INEXACT)
				end
				return buffer.readu32(scratch, 0), 0
			end
		elseif name == "fcvtzs" or name == "fcvtzu" then
			if to == 64 then
				return nil
			end
			local least, most = if signed then -SIGN else 0, if signed then SIGN - 1 else ONES
			f = function(lo, hi)
				buffer.writeu32(scratch, 0, lo)
				buffer.writeu32(scratch, 4, hi)
				local x = if from == 64
					then buffer.readf64(scratch, 0)
					else buffer.readf32(scratch, 0)
				if x ~= x then
					r[FPSR] = bor(r[FPSR], INVALID)
					return 0, 0
				end
				local whole = if x < 0 then math.ceil(x) else math.floor(x)
				if whole < least or whole > most then
					whole = math.clamp(whole, least, most)
					r[FPSR] = bor(r[FPSR], INVALID)
				elseif whole ~= x then
					r[FPSR] = bor(r[FPSR], INEXACT)
				end
				return whole % TWO_32, if whole < 0 then ONES else 0
			end
		end
		if not f then
			return nil
		end
		local run = f
		local at: number, a: number = slot(d), slot(n)
		local on, zeroes = if p then slot(p) else nil, p ~= nil and p.how == "z"
		local bits = math.max(from, to)
		local slots, places, per = place[bits].slots, place[bits].bits, bits // 32
		return function()
			if r[FPCR] ~= 0 then
				return general()
			end
			for i = 1, count, per do
				local w = words[i]
				local target = at + w
				if not on or extract(r[(on :: number) + slots[i]], places[i]) == 1 then
					local lo, hi = run(r[a + w], if from == 64 then r[a + w + 1] else 0)
					r[target] = lo
					if per == 2 then
						r[target + 1] = hi
					end
				elseif zeroes then
					r[target] = 0
					if per == 2 then
						r[target + 1] = 0
					end
				end
			end
			return nil
		end
	end

	-- Comparisons of floats; a NaN takes the general way.
	local function ordered(name: string, ops: { Operand }, general: Step): Step?
		local how = string.match(name, "^fcm(%a%a)$")
		local p, n, k = ops[2], ops[3], ops[4]
		if not how or not k or how == "uo" or n.bits ~= 32 and n.bits ~= 64 then
			return nil
		end
		local bits = n.bits
		local x, a = source(n, bits, true)
		local y, b = source(k, bits, true)
		if not x or not y then
			return nil
		end
		if how == "lt" or how == "le" then
			x, a, y, b = y, b, x, a
			how = if how == "lt" then "gt" else "ge"
		end
		local left, right = x :: { [number]: number }, y :: { [number]: number }
		local equal, more = how == "eq" or how == "ge", how == "gt" or how == "ge"
		local on = slot(p)
		local slots, at, wide = place[bits].slots, place[bits].bits, bits == 64
		local found: { [number]: number } = {}
		local set = state.mask(slot(ops[1]), function(w)
			return found[w]
		end)
		return function()
			if r[FPCR] ~= 0 then
				return general()
			end
			for w = 0, state.past, PART do
				found[w] = 0
			end
			for i = 1, count, bits // 32 do
				if extract(r[on + slots[i]], at[i]) == 1 then
					local w = words[i]
					buffer.writeu32(scratch, 0, left[a + w])
					buffer.writeu32(scratch, 4, right[b + w])
					local s, t = buffer.readf32(scratch, 0), buffer.readf32(scratch, 4)
					if wide then
						buffer.writeu32(scratch, 4, left[a + w + 1])
						s = buffer.readf64(scratch, 0)
						buffer.writeu32(scratch, 0, right[b + w])
						buffer.writeu32(scratch, 4, right[b + w + 1])
						t = buffer.readf64(scratch, 0)
					end
					if s ~= s or t ~= t then
						return general()
					end
					local met = if s == t then equal elseif more then s > t else how == "ne"
					if met then
						found[slots[i]] += 2 ^ at[i]
					end
				end
			end
			return set()
		end
	end

	-- Integer comparisons of lanes of 32 and 64 bits.
	local function comparison(name: string, ops: { Operand }): Step?
		local how = string.match(name, "^cmp(%a%a)$")
		local p, n, k = ops[2], ops[3], ops[4]
		if not how or not k or n.bits ~= 32 and n.bits ~= 64 then
			return nil
		end
		local bits = n.bits
		local x, a = source(n, bits)
		local y, b = source(k, bits)
		if not x or not y then
			return nil
		end
		local order = ORDERS[how]
		if order and order.swaps then
			x, a, y, b = y, b, x, a
		end
		local left, right = x :: { [number]: number }, y :: { [number]: number }
		local flip = if order and order.signed then SIGN else 0
		local high, wants = bits // 32 - 1, if order then order.equal else how == "eq"
		local on = state.read(slot(p), bits)
		local slots, at = place[bits].slots, place[bits].bits
		local found: { [number]: number } = {}
		local function result(w: number): number
			return found[w]
		end
		local mask = state.mask(slot(ops[1]), function(w)
			return band(result(w), on(w))
		end, on)
		return function()
			for w = 0, state.past, PART do
				found[w] = 0
			end
			for i = 1, count, high + 1 do
				local w = words[i]
				local s, t = left[a + w + high], right[b + w + high]
				local met
				if s == t and (high == 0 or left[a + w] == right[b + w]) then
					met = wants
				elseif not order then
					met = not wants
				elseif s ~= t then
					met = bxor(s, flip) < bxor(t, flip)
				else
					met = left[a + w] < right[b + w]
				end
				if met then
					found[slots[i]] += 2 ^ at[i]
				end
			end
			return mask()
		end
	end

	-- Loads and stores of lanes in a row, as wide in memory as in the register or narrower.
	local function row(name: string, ops: { Operand }, general: Step): Step?
		local way, sign, letter = string.match(name, "^([ls][dt])1(s?)([bhwd])$")
		local reg, mem = ops[1], ops[3]
		if not way or cpu.signed or cpu.expect or #ops ~= 3 or reg.count ~= 1 or reg.bits > 64 then
			return nil
		end
		local base, offset = mem.base :: Operand, mem.offset
		if base.kind ~= "r" or offset and offset.kind == "z" then
			return nil
		end
		local size = ({ b = 1, h = 2, w = 4, d = 8 })[letter :: string]
		local bits, loads = reg.bits, way == "ld"
		-- A store that isn't to plain memory may stop at any lane, or change code.
		local free: (number, number, number) -> boolean = cpu.span
		if not loads then
			local stores = cpu.stores
			if not stores then
				return nil
			end
			free = stores
		end
		local bytes = SIZE // (bits // 8) * size
		local spot = memory.place(mem, bits, size, bytes).spot
		local d, on = slot(reg), slot(ops[2])
		if 8 * size == bits then
			local where, masks = place[math.max(bits, 32)], MASKS[bits]
			local slots, at = where.slots, where.bits
			return function()
				local from = spot(0)
				local all = full(on, bits)
				if not free(from, 0, bytes) then
					return general()
				end
				if masks and not all then
					for i, w in words do
						local addr = from + 4 * i - 4
						local mask = masks[extract(r[on + slots[i]], at[i], 4)]
						local there = buffer.readu32(m, addr)
						if loads then
							r[d + w] = band(there, mask)
						elseif mask ~= 0 then
							there = bor(band(there, bnot(mask)), band(r[d + w], mask))
							buffer.writeu32(m, addr, there)
						end
					end
					return nil
				end
				for i, w in words do
					local addr = from + 4 * i - 4
					if all or extract(r[on + slots[i]], at[i]) == 1 then
						if loads then
							r[d + w] = buffer.readu32(m, addr)
						else
							buffer.writeu32(m, addr, r[d + w])
						end
					elseif loads then
						r[d + w] = 0
					end
				end
				return nil
			end
		end
		local signs = sign == "s"
		local read: (buffer, number) -> number = if size == 1
			then (if signs then buffer.readi8 else buffer.readu8)
			elseif size == 2 then (if signs then buffer.readi16 else buffer.readu16)
			elseif signs then buffer.readi32
			else buffer.readu32
		local write: (buffer, number, number) -> () = if size == 1
			then buffer.writeu8
			elseif size == 2 then buffer.writeu16
			else buffer.writeu32
		if bits == 16 then
			local slots, at = place[32].slots, place[32].bits
			return function()
				local addr = spot(0)
				if not free(addr, 0, bytes) then
					return general()
				end
				for i, w in words do
					local to, lanesOn = d + w, extract(r[on + slots[i]], at[i], 4)
					local first, second = lanesOn % 2 == 1, lanesOn // 4 % 2 == 1
					if loads then
						r[to] = (if first then read(m, addr) % 65536 else 0)
							+ (if second then read(m, addr + 1) % 65536 * 65536 else 0)
					else
						local value = r[to]
						if first then
							buffer.writeu8(m, addr, value % 256)
						end
						if second then
							buffer.writeu8(m, addr + 1, extract(value, 16, 8))
						end
					end
					addr += 2
				end
				return nil
			end
		end
		local slots, at = place[bits].slots, place[bits].bits
		local per, reach = bits // 32, 2 ^ (8 * size)
		return function()
			local addr = spot(0)
			if not free(addr, 0, bytes) then
				return general()
			end
			for i = 1, count, per do
				local to = d + words[i]
				if extract(r[on + slots[i]], at[i]) == 1 then
					if loads then
						local value = read(m, addr)
						r[to] = value % TWO_32
						if per == 2 then
							r[to + 1] = if value < 0 then ONES else 0
						end
					else
						write(m, addr, r[to] % reach)
					end
				elseif loads then
					r[to] = 0
					if per == 2 then
						r[to + 1] = 0
					end
				end
				addr += size
			end
			return nil
		end
	end

	-- One value in every lane.
	local function filled(name: string, ops: { Operand }): Step?
		local d, n = ops[1], ops[2]
		local whole = name == "movprfx" and d.bits == 0
		if #ops ~= 2 or not whole and name ~= "mov" and name ~= "dup" then
			return nil
		elseif not whole and (d.bits == 0 or d.bits > 64) then
			return nil
		end
		local to, bits = slot(d), d.bits
		if n.kind == "imm" or n.kind == "z" and not n.index then
			local x, a = source(n, bits)
			if not x then
				return nil
			end
			local from = x
			return function()
				for _, w in words do
					r[to + w] = from[a + w]
				end
				return nil
			end
		elseif n.kind ~= "r" then
			return nil
		end
		local a = slot(n, true)
		return function()
			local lo = r[a]
			local hi = if bits == 64 then r[a + 1] else lo
			if bits == 8 then
				lo = lo % 0x100 * 0x01010101
				hi = lo
			elseif bits == 16 then
				lo = lo % 0x10000 * 0x00010001
				hi = lo
			end
			for i = 1, count, 2 do
				local w = to + words[i]
				r[w], r[w + 1] = lo, hi
			end
			return nil
		end
	end

	local function chosen(name: string, ops: { Operand }): Step?
		if name ~= "sel" then
			return nil
		end
		local d, p, n, k = ops[1], slot(ops[2]), ops[3], ops[4]
		if d.kind ~= "z" or n.kind ~= "z" or k.kind ~= "z" or d.bits < 32 or d.bits > 64 then
			return nil
		end
		local to, a, b = slot(d), slot(n), slot(k)
		local slots, at = place[d.bits].slots, place[d.bits].bits
		return function()
			for i, w in words do
				r[to + w] = r[(if extract(r[p + slots[i]], at[i]) == 1 then a else b) + w]
			end
			return nil
		end
	end

	return function(name, ops, general)
		local d = ops[1]
		if #ops < 2 or d.count > 1 then
			return general
		elseif d.kind == "p" then
			return comparison(name, ops) or ordered(name, ops, general) or general
		elseif d.kind ~= "z" then
			return general
		end
		return row(name, ops, general)
			or filled(name, ops)
			or chosen(name, ops)
			or lanes(name, ops, general)
			or single(name, ops, general)
			or general
	end
end

return ScalableWhole
