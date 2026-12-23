--!strict
-- Integer operations on single elements of the RISC-V vector unit. An element is unsigned; one of
-- 64 bits is two words, low first.
local Int32 = require("./Int32")
local Int64 = require("./Int64")

local TWO_32 = 4294967296
local TWO_31 = 2147483648
local MAX = 0xFFFFFFFF

local band, bor, bxor = bit32.band, bit32.bor, bit32.bxor
local lshift, rshift, arshift = bit32.lshift, bit32.rshift, bit32.arshift

--- `f(a, b, 2^bits, bits, rounding mode)` for up to 32 bits; the second result is true if it
--- saturated.
export type Narrow = (number, number, number, number, number) -> ...any
--- `f(a low, a high, b low, b high, rounding mode)`.
export type Wide = (number, number, number, number, number) -> ...any

local function signed(x: number, m: number): number
	return if x >= m / 2 then x - m else x
end

local function clamp(x: number, m: number): (number, boolean?)
	if x >= m / 2 then
		return m / 2 - 1, true
	elseif x < -m / 2 then
		return m / 2, true
	end
	return x % m, nil
end

-- What a right shift adds: `half` is the last bit shifted out, `rest` whether any below it is set.
local function increment(mode: number, odd: boolean, half: boolean, rest: boolean): number
	local up
	if mode == 0 then
		up = half
	elseif mode == 1 then
		up = half and (rest or odd)
	elseif mode == 2 then
		up = false
	else
		up = not odd and (half or rest)
	end
	return if up then 1 else 0
end

-- `x` is exact, so it may be negative.
local function rounded(x: number, by: number, mode: number): number
	if by == 0 then
		return x
	end
	local scale = 2 ^ by
	local down = x // scale
	local out = x - down * scale
	return down + increment(mode, down % 2 == 1, out >= scale / 2, out % (scale / 2) ~= 0)
end

local function add(al: number, ah: number, bl: number, bh: number): (number, number)
	local lo = al + bl
	return lo % TWO_32, (ah + bh + lo // TWO_32) % TWO_32
end

local function sub(al: number, ah: number, bl: number, bh: number): (number, number)
	local lo = al - bl
	return lo % TWO_32, (ah - bh + lo // TWO_32) % TWO_32
end

local function below(al: number, ah: number, bl: number, bh: number): boolean
	return ah < bh or (ah == bh and al < bl)
end

local function less(al: number, ah: number, bl: number, bh: number): boolean
	return below(al, (ah + TWO_31) % TWO_32, bl, (bh + TWO_31) % TWO_32)
end

local function shl(lo: number, hi: number, n: number): (number, number)
	if n == 0 then
		return lo, hi
	elseif n >= 32 then
		return 0, lshift(lo, n - 32)
	end
	return lshift(lo, n), bor(lshift(hi, n), rshift(lo, 32 - n))
end

local function shr(lo: number, hi: number, n: number): (number, number)
	if n == 0 then
		return lo, hi
	elseif n >= 32 then
		return rshift(hi, n - 32), 0
	end
	return bor(rshift(lo, n), lshift(hi, 32 - n)), rshift(hi, n)
end

local function sar(lo: number, hi: number, n: number): (number, number)
	if n == 0 then
		return lo, hi
	elseif n >= 32 then
		return arshift(hi, n - 32), arshift(hi, 31)
	end
	return bor(rshift(lo, n), lshift(hi, 32 - n)), arshift(hi, n)
end

local function carried(lo: number, hi: number, by: number): (number, number)
	return if by == 0 then lo else (lo + 1) % TWO_32,
		if by == 1 and lo == MAX then (hi + 1) % TWO_32 else hi
end

-- What rounding adds after shifting `n` bits out of the pair.
local function lost(lo: number, hi: number, n: number, mode: number): number
	if n == 0 then
		return 0
	end
	local outLo, outHi = shl(lo, hi, 64 - n)
	local keptLo = shr(lo, hi, n)
	return increment(
		mode,
		if n == 64 then false else keptLo % 2 == 1,
		outHi >= TWO_31,
		outLo ~= 0 or outHi % TWO_31 ~= 0
	)
end

local function divu(al: number, ah: number, bl: number, bh: number): ...number
	return Int64.divu(al, ah, 0, 0, bl, bh, 64)
end

local function divs(al: number, ah: number, bl: number, bh: number): ...number
	if ah == TWO_31 and al == 0 and bl == MAX and bh == MAX then
		return 0, TWO_31, 0, 0
	end
	local sign = if ah >= TWO_31 then MAX else 0
	return Int64.divs(al, ah, sign, sign, bl, bh, 64)
end

local function reverse(x: number): number
	x = bor(rshift(band(x, 0xAAAAAAAA), 1), lshift(band(x, 0x55555555), 1))
	x = bor(rshift(band(x, 0xCCCCCCCC), 2), lshift(band(x, 0x33333333), 2))
	return bor(rshift(band(x, 0xF0F0F0F0), 4), lshift(band(x, 0x0F0F0F0F), 4))
end

local function ones(x: number): number
	x -= band(rshift(x, 1), 0x55555555)
	x = band(x, 0x33333333) + band(rshift(x, 2), 0x33333333)
	x = band(x + rshift(x, 4), 0x0F0F0F0F)
	return (x * 0x01010101 // 0x1000000) % 256
end

local function clmul(al: number, ah: number, bl: number, bh: number): ...number
	local r0, r1, r2, r3 = 0, 0, 0, 0
	for i = 0, 63 do
		if bit32.btest(if i < 32 then bl else bh, lshift(1, i % 32)) then
			local l0, l1 = shl(al, ah, i)
			r0 = bxor(r0, l0)
			r1 = bxor(r1, l1)
			if i > 0 then
				local h0, h1 = shr(al, ah, 64 - i)
				r2 = bxor(r2, h0)
				r3 = bxor(r3, h1)
			end
		end
	end
	return r0, r1, r2, r3
end

local narrow: { [string]: Narrow } = {
	add = function(a, b, m)
		return (a + b) % m
	end,
	sub = function(a, b, m)
		return (a - b) % m
	end,
	rsub = function(a, b, m)
		return (b - a) % m
	end,
	["and"] = function(a, b)
		return band(a, b)
	end,
	["or"] = function(a, b)
		return bor(a, b)
	end,
	xor = function(a, b)
		return bxor(a, b)
	end,
	andn = function(a, b)
		return a - band(a, b)
	end,
	sll = function(a, b, m, n)
		return lshift(a, b % n) % m
	end,
	srl = function(a, b, _, n)
		return rshift(a, b % n)
	end,
	sra = function(a, b, m, n)
		return signed(a, m) // 2 ^ (b % n) % m
	end,
	rol = function(a, b, m, n)
		local by = b % n
		return lshift(a, by) % m + (if by == 0 then 0 else rshift(a, n - by))
	end,
	ror = function(a, b, m, n)
		local by = b % n
		return rshift(a, by) + (if by == 0 then 0 else lshift(a, n - by) % m)
	end,
	minu = function(a, b)
		return if b < a then b else a
	end,
	maxu = function(a, b)
		return if b > a then b else a
	end,
	min = function(a, b, m)
		return if signed(b, m) < signed(a, m) then b else a
	end,
	max = function(a, b, m)
		return if signed(b, m) > signed(a, m) then b else a
	end,
	mul = function(a, b, m, n)
		return if n == 32 then Int32.mul(a, b) else a * b % m
	end,
	mulhu = function(a, b, m, n)
		return if n == 32 then Int32.mulhu(a, b) else a * b // m
	end,
	mulh = function(a, b, m, n)
		return if n == 32 then Int32.mulh(a, b) else signed(a, m) * signed(b, m) // m % m
	end,
	mulhsu = function(a, b, m, n)
		return if n == 32 then Int32.mulhsu(a, b) else signed(a, m) * b // m % m
	end,
	divu = function(a, b, m)
		return if b == 0 then m - 1 else a // b
	end,
	remu = function(a, b)
		return if b == 0 then a else a % b
	end,
	div = function(a, b, m)
		if b == 0 then
			return m - 1
		end
		local x, y = signed(a, m), signed(b, m)
		return (x - math.fmod(x, y)) / y % m
	end,
	rem = function(a, b, m)
		return if b == 0 then a else math.fmod(signed(a, m), signed(b, m)) % m
	end,
	saddu = function(a, b, m)
		local r = a + b
		if r >= m then
			return m - 1, true
		end
		return r
	end,
	sadd = function(a, b, m)
		return clamp(signed(a, m) + signed(b, m), m)
	end,
	ssubu = function(a, b)
		if a < b then
			return 0, true
		end
		return a - b
	end,
	ssub = function(a, b, m)
		return clamp(signed(a, m) - signed(b, m), m)
	end,
	aaddu = function(a, b, m, _, mode)
		return rounded(a + b, 1, mode) % m
	end,
	aadd = function(a, b, m, _, mode)
		return rounded(signed(a, m) + signed(b, m), 1, mode) % m
	end,
	asubu = function(a, b, m, _, mode)
		return rounded(a - b, 1, mode) % m
	end,
	asub = function(a, b, m, _, mode)
		return rounded(signed(a, m) - signed(b, m), 1, mode) % m
	end,
	smul = function(a, b, m, n, mode)
		if n < 32 then
			return clamp(rounded(signed(a, m) * signed(b, m), n - 1, mode), m)
		elseif a == TWO_31 and b == TWO_31 then
			return TWO_31 - 1, true
		end
		local lo, hi = Int32.mul(a, b), Int32.mulh(a, b)
		local r = shr(lo, hi, 31)
		return (r + lost(lo, hi, 31, mode)) % TWO_32
	end,
	ssrl = function(a, b, _, n, mode)
		return rounded(a, b % n, mode)
	end,
	ssra = function(a, b, m, n, mode)
		return rounded(signed(a, m), b % n, mode) % m
	end,
	clipu = function(a, b, m, n, mode)
		local r = rounded(a, b % n, mode)
		local top = math.sqrt(m) - 1
		if r > top then
			return top, true
		end
		return r
	end,
	clip = function(a, b, m, n, mode)
		return clamp(rounded(signed(a, m), b % n, mode), math.sqrt(m))
	end,
	brev8 = function(a)
		return reverse(a)
	end,
	rev8 = function(a, _, _, n)
		return rshift(bit32.byteswap(a), 32 - n)
	end,
	brev = function(a, _, _, n)
		return rshift(bit32.byteswap(reverse(a)), 32 - n)
	end,
	clz = function(a, _, _, n)
		return bit32.countlz(a) - 32 + n
	end,
	ctz = function(a, _, _, n)
		return math.min(bit32.countrz(a), n)
	end,
	cpop = function(a)
		return ones(a)
	end,
}

local wide: { [string]: Wide } = {
	add = add,
	sub = sub,
	rsub = function(al, ah, bl, bh)
		return sub(bl, bh, al, ah)
	end,
	["and"] = function(al, ah, bl, bh)
		return band(al, bl), band(ah, bh)
	end,
	["or"] = function(al, ah, bl, bh)
		return bor(al, bl), bor(ah, bh)
	end,
	xor = function(al, ah, bl, bh)
		return bxor(al, bl), bxor(ah, bh)
	end,
	andn = function(al, ah, bl, bh)
		return al - band(al, bl), ah - band(ah, bh)
	end,
	sll = function(al, ah, bl)
		return shl(al, ah, bl % 64)
	end,
	srl = function(al, ah, bl)
		return shr(al, ah, bl % 64)
	end,
	sra = function(al, ah, bl)
		return sar(al, ah, bl % 64)
	end,
	rol = function(al, ah, bl)
		return Int64.rol(al, ah, bl, 64)
	end,
	ror = function(al, ah, bl)
		return Int64.ror(al, ah, bl, 64)
	end,
	minu = function(al, ah, bl, bh)
		if below(bl, bh, al, ah) then
			return bl, bh
		end
		return al, ah
	end,
	maxu = function(al, ah, bl, bh)
		if below(al, ah, bl, bh) then
			return bl, bh
		end
		return al, ah
	end,
	min = function(al, ah, bl, bh)
		if less(bl, bh, al, ah) then
			return bl, bh
		end
		return al, ah
	end,
	max = function(al, ah, bl, bh)
		if less(al, ah, bl, bh) then
			return bl, bh
		end
		return al, ah
	end,
	mul = function(al, ah, bl, bh)
		local lo, hi = Int32.mul(al, bl), Int32.mulhu(al, bl)
		return lo, (hi + Int32.mul(al, bh) + Int32.mul(ah, bl)) % TWO_32
	end,
	mulhu = function(al, ah, bl, bh)
		local _, _, lo, hi = Int64.mulu(al, ah, bl, bh)
		return lo, hi
	end,
	mulh = function(al, ah, bl, bh)
		local _, _, lo, hi = Int64.muls(al, ah, bl, bh)
		return lo, hi
	end,
	mulhsu = function(al, ah, bl, bh)
		local _, _, lo, hi = Int64.mulu(al, ah, bl, bh)
		if ah >= TWO_31 then
			return sub(lo, hi, bl, bh)
		end
		return lo, hi
	end,
	divu = function(al, ah, bl, bh)
		if bl == 0 and bh == 0 then
			return MAX, MAX
		end
		local lo, hi = divu(al, ah, bl, bh)
		return lo, hi
	end,
	remu = function(al, ah, bl, bh)
		if bl == 0 and bh == 0 then
			return al, ah
		end
		local _, _, lo, hi = divu(al, ah, bl, bh)
		return lo, hi
	end,
	div = function(al, ah, bl, bh)
		if bl == 0 and bh == 0 then
			return MAX, MAX
		end
		local lo, hi = divs(al, ah, bl, bh)
		return lo, hi
	end,
	rem = function(al, ah, bl, bh)
		if bl == 0 and bh == 0 then
			return al, ah
		end
		local _, _, lo, hi = divs(al, ah, bl, bh)
		return lo, hi
	end,
	saddu = function(al, ah, bl, bh)
		local lo, hi = add(al, ah, bl, bh)
		if below(lo, hi, al, ah) then
			return MAX, MAX, true
		end
		return lo, hi
	end,
	sadd = function(al, ah, bl, bh)
		local lo, hi = add(al, ah, bl, bh)
		if (ah >= TWO_31) == (bh >= TWO_31) and (hi >= TWO_31) ~= (ah >= TWO_31) then
			return if ah >= TWO_31 then 0 else MAX,
				if ah >= TWO_31 then TWO_31 else TWO_31 - 1,
				true
		end
		return lo, hi
	end,
	ssubu = function(al, ah, bl, bh)
		if below(al, ah, bl, bh) then
			return 0, 0, true
		end
		return sub(al, ah, bl, bh)
	end,
	ssub = function(al, ah, bl, bh)
		local lo, hi = sub(al, ah, bl, bh)
		if (ah >= TWO_31) ~= (bh >= TWO_31) and (hi >= TWO_31) ~= (ah >= TWO_31) then
			return if ah >= TWO_31 then 0 else MAX,
				if ah >= TWO_31 then TWO_31 else TWO_31 - 1,
				true
		end
		return lo, hi
	end,
	aaddu = function(al, ah, bl, bh, mode)
		local lo, hi = add(al, ah, bl, bh)
		local up = increment(mode, lo // 2 % 2 == 1, lo % 2 == 1, false)
		local rlo, rhi = shr(lo, hi, 1)
		if below(lo, hi, al, ah) then
			rhi += TWO_31
		end
		return carried(rlo, rhi, up)
	end,
	aadd = function(al, ah, bl, bh, mode)
		local lo, hi = add(al, ah, bl, bh)
		local up = increment(mode, lo // 2 % 2 == 1, lo % 2 == 1, false)
		local rlo, rhi = shr(lo, hi, 1)
		-- The sum's sign as a 65-bit number.
		if ah >= TWO_31 and bh >= TWO_31 or (ah >= TWO_31) ~= (bh >= TWO_31) and hi >= TWO_31 then
			rhi += TWO_31
		end
		return carried(rlo, rhi, up)
	end,
	asubu = function(al, ah, bl, bh, mode)
		local lo, hi = sub(al, ah, bl, bh)
		local up = increment(mode, lo // 2 % 2 == 1, lo % 2 == 1, false)
		local rlo, rhi = shr(lo, hi, 1)
		if below(al, ah, bl, bh) then
			rhi += TWO_31
		end
		return carried(rlo, rhi, up)
	end,
	asub = function(al, ah, bl, bh, mode)
		local lo, hi = sub(al, ah, bl, bh)
		local up = increment(mode, lo // 2 % 2 == 1, lo % 2 == 1, false)
		local rlo, rhi = shr(lo, hi, 1)
		if less(al, ah, bl, bh) then
			rhi += TWO_31
		end
		return carried(rlo, rhi, up)
	end,
	smul = function(al, ah, bl, bh, mode)
		if al == 0 and ah == TWO_31 and bl == 0 and bh == TWO_31 then
			return MAX, TWO_31 - 1, true
		end
		local w0, w1, w2, w3 = Int64.muls(al, ah, bl, bh)
		local lo, hi = shl(w2, w3, 1)
		lo += rshift(w1, 31)
		local up = increment(
			mode,
			lo % 2 == 1,
			bit32.btest(w1, 0x40000000),
			w0 ~= 0 or w1 % 0x40000000 ~= 0
		)
		return carried(lo, hi, up)
	end,
	ssrl = function(al, ah, bl, _, mode)
		local n = bl % 64
		local lo, hi = shr(al, ah, n)
		return carried(lo, hi, lost(al, ah, n, mode))
	end,
	ssra = function(al, ah, bl, _, mode)
		local n = bl % 64
		local lo, hi = sar(al, ah, n)
		return carried(lo, hi, lost(al, ah, n, mode))
	end,
	clipu = function(al, ah, bl, _, mode)
		local n = bl % 64
		local lo, hi = shr(al, ah, n)
		lo, hi = carried(lo, hi, lost(al, ah, n, mode))
		if hi ~= 0 then
			return MAX, 0, true
		end
		return lo, 0
	end,
	clip = function(al, ah, bl, _, mode)
		local n = bl % 64
		local lo, hi = sar(al, ah, n)
		lo, hi = carried(lo, hi, lost(al, ah, n, mode))
		if hi ~= (if lo >= TWO_31 then MAX else 0) then
			return if hi >= TWO_31 then TWO_31 else TWO_31 - 1, 0, true
		end
		return lo, 0
	end,
	clmul = function(al, ah, bl, bh)
		local lo, hi = clmul(al, ah, bl, bh)
		return lo, hi
	end,
	clmulh = function(al, ah, bl, bh)
		local _, _, lo, hi = clmul(al, ah, bl, bh)
		return lo, hi
	end,
	brev8 = function(al, ah)
		return reverse(al), reverse(ah)
	end,
	rev8 = function(al, ah)
		return bit32.byteswap(ah), bit32.byteswap(al)
	end,
	brev = function(al, ah)
		return bit32.byteswap(reverse(ah)), bit32.byteswap(reverse(al))
	end,
	clz = function(al, ah)
		return if ah == 0 then 32 + bit32.countlz(al) else bit32.countlz(ah), 0
	end,
	ctz = function(al, ah)
		return if al == 0 then 32 + bit32.countrz(ah) else bit32.countrz(al), 0
	end,
	cpop = function(al, ah)
		return ones(al) + ones(ah), 0
	end,
}

type NarrowTest = (number, number, number) -> boolean
type WideTest = (number, number, number, number) -> boolean

local narrowTests: { [string]: NarrowTest } = {
	seq = function(a, b)
		return a == b
	end,
	sne = function(a, b)
		return a ~= b
	end,
	sltu = function(a, b)
		return a < b
	end,
	sleu = function(a, b)
		return a <= b
	end,
	sgtu = function(a, b)
		return a > b
	end,
	slt = function(a, b, m)
		return signed(a, m) < signed(b, m)
	end,
	sle = function(a, b, m)
		return signed(a, m) <= signed(b, m)
	end,
	sgt = function(a, b, m)
		return signed(a, m) > signed(b, m)
	end,
	sgeu = function(a, b)
		return a >= b
	end,
	sge = function(a, b, m)
		return signed(a, m) >= signed(b, m)
	end,
}

local wideTests: { [string]: WideTest } = {
	seq = function(al, ah, bl, bh)
		return al == bl and ah == bh
	end,
	sne = function(al, ah, bl, bh)
		return al ~= bl or ah ~= bh
	end,
	sltu = below,
	sleu = function(al, ah, bl, bh)
		return not below(bl, bh, al, ah)
	end,
	sgtu = function(al, ah, bl, bh)
		return below(bl, bh, al, ah)
	end,
	slt = less,
	sle = function(al, ah, bl, bh)
		return not less(bl, bh, al, ah)
	end,
	sgt = function(al, ah, bl, bh)
		return less(bl, bh, al, ah)
	end,
	sgeu = function(al, ah, bl, bh)
		return not below(al, ah, bl, bh)
	end,
	sge = function(al, ah, bl, bh)
		return not less(al, ah, bl, bh)
	end,
}

return {
	narrow = narrow,
	wide = wide,
	narrowTests = narrowTests,
	wideTests = wideTests,
	add = add,
	sub = sub,
	below = below,
}
