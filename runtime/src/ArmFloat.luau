--!strict
-- AArch64 with FPCR.DN clear: a NaN result takes the first signaling NaN operand, quieted, else
-- the first quiet one, and an invalid operation gives the positive default NaN. min and max
-- return a NaN operand with -0 below +0; bit 6 of the control word lets a number beat a quiet
-- NaN (fminnm, fmaxnm).
local Float = require("./Float")

local SIGN = 0x80000000
local QUIET64, QUIET32 = 0x80000, 0x400000

local function isNan64(lo: number, hi: number): boolean
	local top = bit32.band(hi, 0x7FFFFFFF)
	return top > 0x7FF00000 or (top == 0x7FF00000 and lo ~= 0)
end

local function isNan32(w: number): boolean
	return bit32.band(w, 0x7FFFFFFF) > 0x7F800000
end

-- The NaN AArch64 returns for operands given in its priority order, low word first.
local function chosen64(pairs: { number }): (number, number)
	local qlo, qhi
	for i = 1, #pairs, 2 do
		local lo, hi = pairs[i], pairs[i + 1]
		if isNan64(lo, hi) then
			if not bit32.btest(hi, QUIET64) then
				return lo, bit32.bor(hi, QUIET64)
			end
			if not qlo then
				qlo, qhi = lo, hi
			end
		end
	end
	if qlo then
		return qlo, qhi :: number
	end
	return 0, 0x7FF80000
end

local function chosen32(ws: { number }): number
	local q
	for _, w in ws do
		if isNan32(w) then
			if not bit32.btest(w, QUIET32) then
				return bit32.bor(w, QUIET32)
			end
			q = q or w
		end
	end
	return q or 0x7FC00000
end

local function binary64(
	f: (number, number, number, number, number?) -> (number, number, number)
): (number, number, number, number, number?) -> (number, number, number)
	return function(alo, ahi, blo, bhi, word)
		local lo, hi, flags = f(alo, ahi, blo, bhi, word)
		if isNan64(lo, hi) then
			lo, hi = chosen64({ alo, ahi, blo, bhi })
		end
		return lo, hi, flags
	end
end

local function binary32(
	f: (number, number, number?) -> (number, number)
): (number, number, number?) -> (number, number)
	return function(a, b, word)
		local w, flags = f(a, b, word)
		if isNan32(w) then
			w = chosen32({ a, b })
		end
		return w, flags
	end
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
	if isNan64(lo, hi) then
		local na = if bit32.btest(neg, 1) then bit32.bxor(ahi, SIGN) else ahi
		local nc = if bit32.btest(neg, 2) then bit32.bxor(chi, SIGN) else chi
		lo, hi = chosen64({ clo, nc, alo, na, blo, bhi })
	end
	return lo, hi, flags
end

local function fma32(a: number, b: number, c: number, neg: number, word: number?): (number, number)
	local w, flags = Float.fma32(a, b, c, neg, word)
	if isNan32(w) then
		local na = if bit32.btest(neg, 1) then bit32.bxor(a, SIGN) else a
		local nc = if bit32.btest(neg, 2) then bit32.bxor(c, SIGN) else c
		w = chosen32({ nc, na, b })
	end
	return w, flags
end

local function sqrt64(lo: number, hi: number, word: number?): (number, number, number)
	local rlo, rhi, flags = Float.sqrt64(lo, hi, word)
	if isNan64(rlo, rhi) then
		rlo, rhi = chosen64({ lo, hi })
	end
	return rlo, rhi, flags
end

local function sqrt32(w: number, word: number?): (number, number)
	local r, flags = Float.sqrt32(w, word)
	if isNan32(r) then
		r = chosen32({ w })
	end
	return r, flags
end

local function pick64(less: boolean)
	return function(
		alo: number,
		ahi: number,
		blo: number,
		bhi: number,
		word: number?
	): (number, number, number)
		local w = word or 0
		local order, flags = Float.compare64(alo, ahi, blo, bhi, bit32.band(w, 0xFFFFFFBF))
		if order == 3 then
			if bit32.btest(w, 64) then
				local aNan, bNan = isNan64(alo, ahi), isNan64(blo, bhi)
				if aNan and not bNan and bit32.btest(ahi, QUIET64) then
					return blo, bhi, flags
				elseif bNan and not aNan and bit32.btest(bhi, QUIET64) then
					return alo, ahi, flags
				end
			end
			local lo, hi = chosen64({ alo, ahi, blo, bhi })
			return lo, hi, flags
		end
		local first
		if order == 2 then
			first = (ahi >= SIGN) == less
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
		local w = word or 0
		local order, flags = Float.compare32(a, b, bit32.band(w, 0xFFFFFFBF))
		if order == 3 then
			if bit32.btest(w, 64) then
				local aNan, bNan = isNan32(a), isNan32(b)
				if aNan and not bNan and bit32.btest(a, QUIET32) then
					return b, flags
				elseif bNan and not aNan and bit32.btest(b, QUIET32) then
					return a, flags
				end
			end
			return chosen32({ a, b }), flags
		elseif order == 2 then
			return if (a >= SIGN) == less then a else b, flags
		end
		return if (order == 1) == less then a else b, flags
	end
end

local ArmFloat = table.clone(Float)
ArmFloat.add64, ArmFloat.add32 = binary64(Float.add64), binary32(Float.add32)
ArmFloat.sub64, ArmFloat.sub32 = binary64(Float.sub64), binary32(Float.sub32)
ArmFloat.mul64, ArmFloat.mul32 = binary64(Float.mul64), binary32(Float.mul32)
ArmFloat.div64, ArmFloat.div32 = binary64(Float.div64), binary32(Float.div32)
ArmFloat.sqrt64, ArmFloat.sqrt32 = sqrt64, sqrt32
ArmFloat.fma64, ArmFloat.fma32 = fma64, fma32
ArmFloat.min64, ArmFloat.max64 = pick64(true), pick64(false)
ArmFloat.min32, ArmFloat.max32 = pick32(true), pick32(false)

return ArmFloat
