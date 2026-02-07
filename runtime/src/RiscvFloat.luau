--!strict
-- `Float` with RISC-V's rules: NaN results are the canonical NaN, and min and max return the
-- other operand for one NaN and order -0 below +0.
local Float = require("./Float")

local QUIET64, QUIET32 = 0x7FF80000, 0x7FC00000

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

local RiscvFloat = table.clone(Float)
RiscvFloat.add64, RiscvFloat.add32 = wide(Float.add64), narrow(Float.add32)
RiscvFloat.sub64, RiscvFloat.sub32 = wide(Float.sub64), narrow(Float.sub32)
RiscvFloat.mul64, RiscvFloat.mul32 = wide(Float.mul64), narrow(Float.mul32)
RiscvFloat.div64, RiscvFloat.div32 = wide(Float.div64), narrow(Float.div32)
RiscvFloat.sqrt64, RiscvFloat.sqrt32 = wide(Float.sqrt64), narrow(Float.sqrt32)
RiscvFloat.fma64, RiscvFloat.fma32 = wide(Float.fma64), narrow(Float.fma32)
RiscvFloat.widen32, RiscvFloat.narrow64 = wide(Float.widen32), narrow(Float.narrow64)
RiscvFloat.integral64, RiscvFloat.integral32 = wide(Float.integral64), narrow(Float.integral32)
RiscvFloat.min64, RiscvFloat.max64 = pick64(true), pick64(false)
RiscvFloat.min32, RiscvFloat.max32 = pick32(true), pick32(false)

return RiscvFloat
