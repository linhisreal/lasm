--!strict
-- RISC-V gives the canonical NaN, and min and max return the other operand for one NaN with -0 below +0.
local Float = require("./Float")

local IE, OE, UE, PE = 1, 8, 16, 32
local QUIET64, QUIET32, QUIET16 = 0x7FF80000, 0x7FC00000, 0x7E00

local function isNan64(lo: number, hi: number): boolean
	local top = bit32.band(hi, 0x7FFFFFFF)
	return top > 0x7FF00000 or (top == 0x7FF00000 and lo ~= 0)
end

local function isNan32(w: number): boolean
	return bit32.band(w, 0x7FFFFFFF) > 0x7F800000
end

local function wide<A...>(f: (A...) -> (number, number, number)): (A...) -> (number, number, number)
	return function(...: A...): (number, number, number)
		local lo, hi, flags = f(...)
		if isNan64(lo, hi) then
			return 0, QUIET64, flags
		end
		return lo, hi, flags
	end
end

local function narrow<A...>(f: (A...) -> (number, number)): (A...) -> (number, number)
	return function(...: A...): (number, number)
		local w, flags = f(...)
		if isNan32(w) then
			return QUIET32, flags
		end
		return w, flags
	end
end

local function short<A...>(f: (A...) -> (number, number)): (A...) -> (number, number)
	return function(...: A...): (number, number)
		local w, flags = f(...)
		if bit32.band(w, 0x7FFF) > 0x7C00 then
			return QUIET16, flags
		end
		return w, flags
	end
end

local function pick64(less: boolean)
	return function(
		alo: number,
		ahi: number,
		blo: number,
		bhi: number,
		word: number?
	): (number, number, number)
		local order, flags = Float.compare64(alo, ahi, blo, bhi, word)
		local first
		if order == 3 then
			if isNan64(alo, ahi) and isNan64(blo, bhi) then
				return 0, QUIET64, flags
			end
			first = not isNan64(alo, ahi)
		elseif order == 2 then
			first = (ahi >= 0x80000000) == less
		else
			first = (order == 1) == less
		end
		if first then
			return alo, ahi, flags
		end
		return blo, bhi, flags
	end
end

local function pick32(less: boolean)
	return function(a: number, b: number, word: number?): (number, number)
		local order, flags = Float.compare32(a, b, word)
		if order == 3 then
			if isNan32(a) and isNan32(b) then
				return QUIET32, flags
			end
			return if isNan32(a) then b else a, flags
		elseif order == 2 then
			return if (a >= 0x80000000) == less then a else b, flags
		end
		return if (order == 1) == less then a else b, flags
	end
end

-- Infinity times zero is invalid even when a quiet NaN is added to it.
local function product(flags: number, of: number): number
	return bit32.bor(flags, bit32.band(of, IE))
end

local function fma64(
	alo: number,
	ahi: number,
	blo: number,
	bhi: number,
	clo: number,
	chi: number,
	neg: number,
	word: number?
): (number, number, number)
	local lo, hi, flags = Float.fma64(alo, ahi, blo, bhi, clo, chi, neg, word)
	if not isNan64(lo, hi) then
		return lo, hi, flags
	elseif word then
		flags = product(flags, (select(3, Float.mul64(alo, ahi, blo, bhi, word))))
	end
	return 0, QUIET64, flags
end

local function fma32(a: number, b: number, c: number, neg: number, word: number?): (number, number)
	local w, flags = Float.fma32(a, b, c, neg, word)
	if not isNan32(w) then
		return w, flags
	end
	return QUIET32, if word then product(flags, (select(2, Float.mul32(a, b, word)))) else flags
end

local function fma16(a: number, b: number, c: number, neg: number, word: number?): (number, number)
	local w, flags = Float.fma16(a, b, c, neg, word)
	if bit32.band(w, 0x7FFF) <= 0x7C00 then
		return w, flags
	end
	return QUIET16, if word then product(flags, (select(2, Float.mul16(a, b, word)))) else flags
end

-- An f16 is an exact f32.
local function widen16(w: number, word: number?): (number, number)
	local size = bit32.band(w, 0x7FFF)
	local sign = (w - size) * 0x10000
	if size > 0x7C00 then
		return QUIET32, if word and not bit32.btest(w, 0x200) then IE else 0
	elseif size == 0x7C00 then
		return sign + 0x7F800000, 0
	elseif size >= 0x400 then
		return sign + (size + 0x1C000) * 0x2000, 0
	elseif size == 0 then
		return sign, 0
	end
	local top = 31 - bit32.countlz(size)
	return sign + (top + 103) * 0x800000 + (size - 2 ^ top) * 2 ^ (23 - top), 0
end

-- f32 to bf16, the top half of an f32. Underflow is judged after rounding.
local function brain32(w: number, given: number?): (number, number)
	local size, word = bit32.band(w, 0x7FFFFFFF), given or 0
	if size > 0x7F800000 then
		return 0x7FC0, if given and not bit32.btest(w, 0x400000) then IE else 0
	end
	local rest, top = w % 0x10000, w // 0x10000
	if rest == 0 then
		return top, 0
	end
	local mode, neg = word % 4, w >= 0x80000000
	local away = mode == (if neg then 1 else 2)
	local up = away
	if bit32.btest(word, 128) then
		up = rest >= 0x8000
	elseif mode == 0 then
		up = rest + top % 2 > 0x8000
	end
	local r = if up then top + 1 else top
	if not given then
		return r, 0
	elseif r % 0x8000 == 0x7F80 then
		return r, OE + PE
	end
	-- From here on, eight bits without a lower limit on the exponent reach the smallest normal.
	local normal = if away
		then size > 0x7F8000
		else (mode == 0 and size >= 0x7FC000) or size >= 0x800000
	return r, if normal then PE else UE + PE
end

local RiscvFloat = table.clone(Float) :: typeof(Float) & {
	widen16: (number, number?) -> (number, number),
	brain32: (number, number?) -> (number, number),
}
RiscvFloat.add64, RiscvFloat.add32 = wide(Float.add64), narrow(Float.add32)
RiscvFloat.sub64, RiscvFloat.sub32 = wide(Float.sub64), narrow(Float.sub32)
RiscvFloat.mul64, RiscvFloat.mul32 = wide(Float.mul64), narrow(Float.mul32)
RiscvFloat.div64, RiscvFloat.div32 = wide(Float.div64), narrow(Float.div32)
RiscvFloat.sqrt64, RiscvFloat.sqrt32 = wide(Float.sqrt64), narrow(Float.sqrt32)
RiscvFloat.fma64, RiscvFloat.fma32, RiscvFloat.fma16 = fma64, fma32, fma16
RiscvFloat.widen32, RiscvFloat.narrow64 = wide(Float.widen32), narrow(Float.narrow64)
RiscvFloat.integral64, RiscvFloat.integral32 = wide(Float.integral64), narrow(Float.integral32)
RiscvFloat.add16, RiscvFloat.sub16 = short(Float.add16), short(Float.sub16)
RiscvFloat.mul16, RiscvFloat.div16 = short(Float.mul16), short(Float.div16)
RiscvFloat.sqrt16 = short(Float.sqrt16)
RiscvFloat.halve32, RiscvFloat.halve64 = short(Float.halve32), short(Float.halve64)
RiscvFloat.widen16, RiscvFloat.brain32 = widen16, brain32
RiscvFloat.min64, RiscvFloat.max64 = pick64(true), pick64(false)
RiscvFloat.min32, RiscvFloat.max32 = pick32(true), pick32(false)

return RiscvFloat
