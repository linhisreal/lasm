--!strict
local TWO_32 = 4294967296
local SIGN = 0x80000000
local NEG_ZERO = -1 / math.huge

local ADD, SUB, MUL, DIV = 1, 2, 3, 4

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

local function isNan64(lo: number, hi: number): boolean
	return bit32.band(hi, 0x7FF00000) == 0x7FF00000 and (bit32.band(hi, 0xFFFFF) ~= 0 or lo ~= 0)
end

local function isNan32(w: number): boolean
	return bit32.band(w, 0x7F800000) == 0x7F800000 and bit32.band(w, 0x7FFFFF) ~= 0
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

local function trunc(x: number): number
	return if x < 0 then math.ceil(x) else math.floor(x)
end

-- How a magnitude rounds under a mode: 0 to nearest even, 1 down, 2 up.
local function direction(mode: number, neg: boolean): number
	if mode == 1 then
		return if neg then 2 else 1
	elseif mode == 2 then
		return if neg then 1 else 2
	elseif mode == 3 then
		return 1
	end
	return 0
end

local function roundMagnitude(v: number, how: number): number
	if how == 1 then
		return math.floor(v)
	elseif how == 2 then
		return math.ceil(v)
	end
	return roundEven(v)
end

local function encode32(x: number, mode: number?): number
	if x ~= x then
		return 0xFFC00000
	end
	local neg = negative(x)
	local sign = if neg then SIGN else 0
	local a = math.abs(x)
	if a == 0 then
		return sign
	elseif a == math.huge then
		return sign + 0x7F800000
	end
	local how = direction(mode or 0, neg)
	local m, e = math.frexp(a)
	local exp = e + 126
	if exp < 1 then
		-- A subnormal that rounds up to 2^23 lands exactly on the smallest normal's encoding.
		return sign + roundMagnitude(math.ldexp(a, 149), how)
	end
	local q = roundMagnitude(m * 2 ^ 24, how)
	if q == 2 ^ 24 then
		q, exp = 2 ^ 23, exp + 1
	end
	if exp >= 0xFF then
		return sign + if how == 1 then 0x7F7FFFFF else 0x7F800000
	end
	return sign + exp * 0x800000 + q - 2 ^ 23
end

local function quiet64(lo: number, hi: number): (number, number)
	return lo, bit32.bor(hi, 0x80000)
end

local function quiet32(w: number): number
	return bit32.bor(w, 0x400000)
end

-- The neighbouring double above (`up`) or below `x`.
local function step(x: number, up: boolean): number
	if x == 0 then
		local tiny = math.ldexp(1, -1074)
		return if up then tiny else -tiny
	end
	local lo, hi = encode64(x)
	if (x > 0) == up then
		lo += 1
		if lo == TWO_32 then
			lo, hi = 0, hi + 1
		end
	elseif lo == 0 then
		lo, hi = TWO_32 - 1, hi - 1
	else
		lo -= 1
	end
	return decode64(lo, hi)
end

-- Moves the nearest result `r` to the mode's result, given the sign of `exact - r`.
local function directed(r: number, err: number, mode: number): number
	if err == 0 or mode == 0 then
		return r
	elseif mode == 1 then
		return if err < 0 then step(r, false) else r
	elseif mode == 2 then
		return if err > 0 then step(r, true) else r
	elseif r > 0 and err < 0 then
		return step(r, false)
	elseif r < 0 and err > 0 then
		return step(r, true)
	end
	return r
end

local function signOf(x: number): number
	return if x > 0 then 1 elseif x < 0 then -1 else 0
end

local function split(x: number): (number, number)
	local c = 134217729 * x
	local hi = c - (c - x)
	return hi, x - hi
end

-- Dekker's product: a * b == p + e exactly, for operands near 1.
local function twoProduct(a: number, b: number): (number, number)
	local p = a * b
	local ah, al = split(a)
	local bh, bl = split(b)
	return p, ((ah * bh - p) + ah * bl + al * bh) + al * bl
end

-- Each error function returns the sign of `exact - r` for a nearest result `r`. Operands are
-- scaled to near 1 first, so the error terms never underflow.
local function sumError(a: number, b: number, s: number): number
	local bb = s - a
	return signOf((a - (s - bb)) + (b - bb))
end

local function productError(a: number, b: number, r: number): number
	local ma, ea = math.frexp(a)
	local mb, eb = math.frexp(b)
	local p, e = twoProduct(ma, mb)
	return signOf((p - math.ldexp(r, -(ea + eb))) + e)
end

local function quotientError(a: number, b: number, r: number): number
	local ma, ea = math.frexp(a)
	local mb, eb = math.frexp(b)
	local p, e = twoProduct(math.ldexp(r, eb - ea), mb)
	return signOf((ma - p) - e) * signOf(mb)
end

local function rootError(a: number, r: number): number
	local m, e = math.frexp(a)
	if e % 2 == 1 then
		m, e = m * 2, e - 1
	end
	local rr = math.ldexp(r, -e // 2)
	local p, err = twoProduct(rr, rr)
	return signOf((m - p) - err)
end

local function arithmetic(kind: number, a: number, b: number, mode: number): number
	local r = if kind == ADD
		then a + b
		elseif kind == SUB then a - b
		elseif kind == MUL then a * b
		else a / b
	if mode == 0 or r ~= r then
		return r
	end
	if math.abs(a) == math.huge or math.abs(b) == math.huge or a == 0 or b == 0 then
		local b2 = if kind == SUB then -b else b
		if r == 0 and kind <= SUB and mode == 1 and negative(a) ~= negative(b2) then
			return NEG_ZERO
		end
		return r
	end
	local err: number
	if math.abs(r) == math.huge then
		err = -signOf(r)
	elseif kind == ADD then
		err = sumError(a, b, r)
	elseif kind == SUB then
		err = sumError(a, -b, r)
	elseif kind == MUL then
		err = productError(a, b, r)
	else
		err = quotientError(a, b, r)
	end
	if r == 0 and err == 0 and mode == 1 then
		return NEG_ZERO
	end
	return directed(r, err, mode)
end

local function binary(kind: number)
	return function(
		alo: number,
		ahi: number,
		blo: number,
		bhi: number,
		mode: number?
	): (number, number)
		if isNan64(alo, ahi) then
			return quiet64(alo, ahi)
		elseif isNan64(blo, bhi) then
			return quiet64(blo, bhi)
		end
		return encode64(arithmetic(kind, decode64(alo, ahi), decode64(blo, bhi), mode or 0))
	end, function(a: number, b: number, mode: number?): number
		if isNan32(a) then
			return quiet32(a)
		elseif isNan32(b) then
			return quiet32(b)
		end
		-- Directed roundings compose, so rounding to double and then to float is exact.
		return encode32(arithmetic(kind, decode32(a), decode32(b), mode or 0), mode)
	end
end

--- IEEE add, subtract, multiply and divide. The 64-bit forms take and return two words, low
--- first; the 32-bit forms one. `mode` is the MXCSR rounding field: 0 to nearest even (the
--- default), 1 down, 2 up, 3 toward zero. A NaN operand comes back quieted, the first one if
--- both are NaN; an invalid operation gives the default NaN.
Float.add64, Float.add32 = binary(ADD)
Float.sub64, Float.sub32 = binary(SUB)
Float.mul64, Float.mul32 = binary(MUL)
Float.div64, Float.div32 = binary(DIV)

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

local function sqrt(a: number, mode: number): number
	local r = math.sqrt(a)
	if mode == 0 or r ~= r or a == 0 or a == math.huge then
		return r
	end
	return directed(r, rootError(a, r), mode)
end

function Float.sqrt64(lo: number, hi: number, mode: number?): (number, number)
	if isNan64(lo, hi) then
		return quiet64(lo, hi)
	end
	return encode64(sqrt(decode64(lo, hi), mode or 0))
end

function Float.sqrt32(w: number, mode: number?): number
	if isNan32(w) then
		return quiet32(w)
	end
	return encode32(sqrt(decode32(w), mode or 0), mode)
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
function Float.fromInt64(lo: number, hi: number, bits: number, mode: number?): (number, number)
	local neg, mlo, mhi = magnitude(lo, hi, bits)
	-- Two exact doubles added round once, so this is the correctly rounded value.
	local big = mhi * TWO_32
	local x = big + mlo
	local err = if mode then sumError(big, mlo, x) else 0
	if neg then
		x, err = -x, -err
	end
	return encode64(directed(x, err, mode or 0))
end

function Float.fromInt32(lo: number, hi: number, bits: number, mode: number?): number
	local neg, mlo, mhi = magnitude(lo, hi, bits)
	local x = mhi * TWO_32 + mlo
	if x >= 2 ^ 53 then
		-- Keep bits 12 and up exactly plus a sticky bit, so rounding to f32 happens once.
		local sticky = if mlo % 4096 ~= 0 then 1 else 0
		x = ((mhi * 2 ^ 20 + mlo // 4096) * 2 + sticky) * 2 ^ 11
	end
	return encode32(if neg then -x else x, mode)
end

local function integral(x: number, mode: number): number
	if x ~= x or math.abs(x) == math.huge then
		return x
	end
	local r = if mode == 1
		then math.floor(x)
		elseif mode == 2 then math.ceil(x)
		elseif mode == 3 then trunc(x)
		else roundEven(x)
	if r == 0 and negative(x) then
		return NEG_ZERO
	end
	return r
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

--- Converts to a signed integer of width `bits`, toward zero, or by `mode` (default nearest
--- even). Returns two words, zero-extended from that width; NaN or out of range gives the
--- width's minimum.
function Float.truncate64(lo: number, hi: number, bits: number): (number, number)
	return toInt(integral(decode64(lo, hi), 3), bits)
end

function Float.truncate32(w: number, bits: number): (number, number)
	return toInt(integral(decode32(w), 3), bits)
end

function Float.round64(lo: number, hi: number, bits: number, mode: number?): (number, number)
	return toInt(integral(decode64(lo, hi), mode or 0), bits)
end

function Float.round32(w: number, bits: number, mode: number?): (number, number)
	return toInt(integral(decode32(w), mode or 0), bits)
end

--- Rounds to an integral float by `mode`, keeping the sign of zero.
function Float.integral64(lo: number, hi: number, mode: number): (number, number)
	if isNan64(lo, hi) then
		return quiet64(lo, hi)
	end
	return encode64(integral(decode64(lo, hi), mode))
end

function Float.integral32(w: number, mode: number): number
	if isNan32(w) then
		return quiet32(w)
	end
	return encode32(integral(decode32(w), mode))
end

--- Converts between widths. A NaN keeps its sign and the top of its payload, quieted.
function Float.widen32(w: number): (number, number)
	if isNan32(w) then
		local mant = bit32.band(quiet32(w), 0x7FFFFF)
		return bit32.band(mant, 7) * 2 ^ 29,
			bit32.band(w, SIGN) + 0x7FF00000 + bit32.rshift(mant, 3)
	end
	return encode64(decode32(w))
end

function Float.narrow64(lo: number, hi: number, mode: number?): number
	if isNan64(lo, hi) then
		local mant = bit32.lshift(bit32.band(hi, 0xFFFFF), 3) + bit32.rshift(lo, 29)
		return bit32.band(hi, SIGN) + 0x7F800000 + bit32.bor(mant, 0x400000)
	end
	return encode32(decode64(lo, hi), mode)
end

return Float
