--!strict
local TWO_32 = 4294967296
local SIGN = 0x80000000

local Float = {}

local function decode64(lo: number, hi: number): number
	local exp = bit32.extract(hi, 20, 11)
	local mant = bit32.band(hi, 0xFFFFF) * TWO_32 + lo
	local x: number
	if exp == 0x7FF then
		x = if mant == 0 then math.huge else 0 / 0
	elseif exp == 0 then
		x = math.ldexp(mant, -1074)
	else
		x = math.ldexp(mant + 2 ^ 52, exp - 1075)
	end
	return if hi >= SIGN then -x else x
end

local function decode32(w: number): number
	local exp = bit32.extract(w, 23, 8)
	local mant = bit32.band(w, 0x7FFFFF)
	local x: number
	if exp == 0xFF then
		x = if mant == 0 then math.huge else 0 / 0
	elseif exp == 0 then
		x = math.ldexp(mant, -149)
	else
		x = math.ldexp(mant + 2 ^ 23, exp - 150)
	end
	return if w >= SIGN then -x else x
end

local function negative(x: number): boolean
	return x < 0 or (x == 0 and 1 / x < 0)
end

local function encode64(x: number): (number, number)
	if x ~= x then
		return 0, 0xFFF80000
	end
	local sign = if negative(x) then SIGN else 0
	local a = math.abs(x)
	if a == math.huge then
		return 0, sign + 0x7FF00000
	elseif a == 0 then
		return 0, sign
	end
	local m, e = math.frexp(a)
	local exp, mant = e + 1022, 0
	if exp >= 1 then
		mant = (m * 2 - 1) * 2 ^ 52
	else
		exp, mant = 0, math.ldexp(a, 1074)
	end
	return mant % TWO_32, sign + exp * 0x100000 + mant // TWO_32
end

local function roundEven(v: number): number
	local f = math.floor(v)
	local d = v - f
	if d > 0.5 or (d == 0.5 and f % 2 == 1) then
		return f + 1
	end
	return f
end

local function encode32(x: number): number
	if x ~= x then
		return 0xFFC00000
	end
	local sign = if negative(x) then SIGN else 0
	local a = math.abs(x)
	if a == 0 then
		return sign
	elseif a == math.huge then
		return sign + 0x7F800000
	end
	local m, e = math.frexp(a)
	local exp = e + 126
	if exp < 1 then
		-- A subnormal that rounds up to 2^23 lands exactly on the smallest normal's encoding.
		return sign + roundEven(math.ldexp(a, 149))
	end
	local q = roundEven(m * 2 ^ 24)
	if q == 2 ^ 24 then
		q, exp = 2 ^ 23, exp + 1
	end
	if exp >= 0xFF then
		return sign + 0x7F800000
	end
	return sign + exp * 0x800000 + q - 2 ^ 23
end

local function binary(f: (number, number) -> number)
	return function(alo: number, ahi: number, blo: number, bhi: number): (number, number)
		return encode64(f(decode64(alo, ahi), decode64(blo, bhi)))
	end, function(a: number, b: number): number
		return encode32(f(decode32(a), decode32(b)))
	end
end

--- IEEE add, subtract, multiply and divide. The 64-bit forms take and return two words, low
--- first; the 32-bit forms one. f32 results come from the double result rounded once, which
--- is exact for these operations. Any NaN result is the default NaN.
Float.add64, Float.add32 = binary(function(a, b)
	return a + b
end)
Float.sub64, Float.sub32 = binary(function(a, b)
	return a - b
end)
Float.mul64, Float.mul32 = binary(function(a, b)
	return a * b
end)
Float.div64, Float.div32 = binary(function(a, b)
	return a / b
end)

--- `a < b ? a : b`, returning the chosen operand's bits unchanged.
function Float.min64(alo: number, ahi: number, blo: number, bhi: number): (number, number)
	if decode64(alo, ahi) < decode64(blo, bhi) then
		return alo, ahi
	end
	return blo, bhi
end

function Float.min32(a: number, b: number): number
	return if decode32(a) < decode32(b) then a else b
end

--- `a > b ? a : b`, returning the chosen operand's bits unchanged.
function Float.max64(alo: number, ahi: number, blo: number, bhi: number): (number, number)
	if decode64(alo, ahi) > decode64(blo, bhi) then
		return alo, ahi
	end
	return blo, bhi
end

function Float.max32(a: number, b: number): number
	return if decode32(a) > decode32(b) then a else b
end

function Float.sqrt64(lo: number, hi: number): (number, number)
	return encode64(math.sqrt(decode64(lo, hi)))
end

function Float.sqrt32(w: number): number
	return encode32(math.sqrt(decode32(w)))
end

local function compare(a: number, b: number): number
	if a ~= a or b ~= b then
		return 3
	elseif a < b then
		return 1
	elseif a == b then
		return 2
	end
	return 0
end

--- 0 when a > b, 1 when a < b, 2 when equal, 3 when unordered.
function Float.compare64(alo: number, ahi: number, blo: number, bhi: number): number
	return compare(decode64(alo, ahi), decode64(blo, bhi))
end

function Float.compare32(a: number, b: number): number
	return compare(decode32(a), decode32(b))
end

local function magnitude(lo: number, hi: number, bits: number): (boolean, number, number)
	if bits == 32 then
		hi = if lo >= SIGN then 0xFFFFFFFF else 0
	end
	if hi < SIGN then
		return false, lo, hi
	end
	local nlo = (TWO_32 - lo) % TWO_32
	return true, nlo, (TWO_32 - hi - (if lo ~= 0 then 1 else 0)) % TWO_32
end

--- Converts the signed integer `[lo, hi]` of width `bits` (32 or 64) to a float.
function Float.fromInt64(lo: number, hi: number, bits: number): (number, number)
	local neg, mlo, mhi = magnitude(lo, hi, bits)
	-- Two exact doubles added round once, so this is the correctly rounded value.
	local x = mhi * TWO_32 + mlo
	return encode64(if neg then -x else x)
end

function Float.fromInt32(lo: number, hi: number, bits: number): number
	local neg, mlo, mhi = magnitude(lo, hi, bits)
	local x = mhi * TWO_32 + mlo
	if x >= 2 ^ 53 then
		-- Keep bits 12 and up exactly plus a sticky bit, so rounding to f32 happens once.
		local sticky = if mlo % 4096 ~= 0 then 1 else 0
		x = ((mhi * 2 ^ 20 + mlo // 4096) * 2 + sticky) * 2 ^ 11
	end
	return encode32(if neg then -x else x)
end

local function toInt(t: number, bits: number): (number, number)
	local limit = 2 ^ (bits - 1)
	if t ~= t or t < -limit or t >= limit then
		return if bits == 64 then 0 else SIGN, if bits == 64 then SIGN else 0
	end
	local a = math.abs(t)
	local lo, hi = a % TWO_32, a // TWO_32
	if t < 0 then
		lo, hi = (TWO_32 - lo) % TWO_32, (TWO_32 - hi - (if lo ~= 0 then 1 else 0)) % TWO_32
	end
	if bits == 32 then
		return lo, 0
	end
	return lo, hi
end

local function trunc(x: number): number
	return if x < 0 then math.ceil(x) else math.floor(x)
end

--- Converts to a signed integer of width `bits`, toward zero or to nearest even. Returns two
--- words, zero-extended from that width; NaN or out of range gives the width's minimum.
function Float.truncate64(lo: number, hi: number, bits: number): (number, number)
	return toInt(trunc(decode64(lo, hi)), bits)
end

function Float.truncate32(w: number, bits: number): (number, number)
	return toInt(trunc(decode32(w)), bits)
end

function Float.round64(lo: number, hi: number, bits: number): (number, number)
	return toInt(roundEven(decode64(lo, hi)), bits)
end

function Float.round32(w: number, bits: number): (number, number)
	return toInt(roundEven(decode32(w)), bits)
end

function Float.widen32(w: number): (number, number)
	return encode64(decode32(w))
end

function Float.narrow64(lo: number, hi: number): number
	return encode32(decode64(lo, hi))
end

return Float
