--!strict
local TWO_32 = 4294967296
local SIGN = 0x80000000
local NEG_ZERO = -1 / math.huge

local ADD, SUB, MUL, DIV = 1, 2, 3, 4
local IE, DE, ZE, OE, UE, PE = 1, 2, 4, 8, 16, 32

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

local function quiet64(lo: number, hi: number): (number, number)
	return lo, bit32.bor(hi, 0x80000)
end

local function quiet32(w: number): number
	return bit32.bor(w, 0x400000)
end

local function signOf(x: number): number
	return if x > 0 then 1 elseif x < 0 then -1 else 0
end

local function split(x: number): (number, number)
	local c = 134217729 * x
	local hi = c - (c - x)
	return hi, x - hi
end

-- Dekker's product: a * b == p + e exactly.
local function twoProduct(a: number, b: number): (number, number)
	local p = a * b
	local ah, al = split(a)
	local bh, bl = split(b)
	return p, ((ah * bh - p) + ah * bl + al * bh) + al * bl
end

local function arithmetic(kind: number, a: number, b: number): number
	return if kind == ADD
		then a + b
		elseif kind == SUB then a - b
		elseif kind == MUL then a * b
		else a / b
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

-- Exact arithmetic for programs that touch MXCSR: integers up to 144 bits in six 24-bit limbs,
-- low limb first, rounded once under the control word.
local LIMB = 16777216
local LIMBS = 6

type Format = { bits: number, p: number, emin: number, emax: number }
local F64: Format = { bits = 64, p = 53, emin = -1074, emax = 971 }
local F32: Format = { bits = 32, p = 24, emin = -149, emax = 104 }

type Control = {
	mode: number,
	ftz: boolean,
	daz: boolean,
	signaling: boolean,
	exact: boolean,
	unmasked: number,
	flags: number,
}

local function control(word: number): Control
	return {
		mode = bit32.band(word, 3),
		ftz = bit32.btest(word, 4),
		daz = bit32.btest(word, 8),
		signaling = bit32.btest(word, 16),
		exact = bit32.btest(word, 32),
		unmasked = bit32.extract(word, 8, 6),
		flags = 0,
	}
end

local function raise(c: Control, flags: number)
	c.flags = bit32.bor(c.flags, flags)
end

-- The exceptions an op raised, after stopping the program if one of them is unmasked.
local function raised(c: Control): number
	local flags = c.flags
	if bit32.btest(flags, IE + ZE) then
		flags = bit32.band(flags, bit32.bnot(DE))
	end
	if bit32.btest(flags, c.unmasked) then
		error("lasm: floating-point exception", 0)
	end
	return flags
end

-- An operand worth `m * 2^e` after denormals-are-zero, with its words `lo, hi` (one word in
-- `lo` for f32).
type Num = {
	neg: boolean,
	m: number,
	e: number,
	inf: boolean,
	nan: boolean,
	snan: boolean,
	denormal: boolean,
	lo: number,
	hi: number,
}

local function decode(f: Format, lo: number, hi: number, daz: boolean): Num
	local wide = f.bits == 64
	local top = if wide then hi else lo
	local field = if wide then bit32.extract(hi, 20, 11) else bit32.extract(lo, 23, 8)
	local frac = if wide then bit32.band(hi, 0xFFFFF) * TWO_32 + lo else bit32.band(lo, 0x7FFFFF)
	local special = field == f.emax - f.emin + 2
	local subnormal = field == 0 and frac ~= 0
	if subnormal and daz then
		frac = 0
		if wide then
			lo, hi = 0, bit32.band(hi, SIGN)
		else
			lo = bit32.band(lo, SIGN)
		end
	end
	return {
		neg = top >= SIGN,
		m = if field == 0 then frac else frac + 2 ^ (f.p - 1),
		e = f.emin + math.max(field, 1) - 1,
		inf = special and frac == 0,
		nan = special and frac ~= 0,
		snan = special
			and frac ~= 0
			and not bit32.btest(top, 2 ^ (f.p - 2 + (if wide then -32 else 0))),
		denormal = subnormal and not daz,
		lo = lo,
		hi = hi,
	}
end

-- The encoding `field * 2^(p - 1) + q`, so a `q` with its leading bit carries into `field`.
local function pack(f: Format, neg: boolean, field: number, q: number): (number, number)
	if f.bits == 32 then
		local w = field * 0x800000 + q
		return if neg then w + SIGN else w, 0
	end
	local hi = field * 0x100000 + q // TWO_32
	return q % TWO_32, if neg then hi + SIGN else hi
end

local function infinity(f: Format, neg: boolean): (number, number)
	return pack(f, neg, f.emax - f.emin + 2, 0)
end

local function defaultNan(f: Format): (number, number)
	if f.bits == 32 then
		return 0xFFC00000, 0
	end
	return 0, 0xFFF80000
end

local function quieted(f: Format, n: Num): (number, number)
	if f.bits == 32 then
		return quiet32(n.lo), 0
	end
	return quiet64(n.lo, n.hi)
end

local function limbs(m: number): { number }
	local a = table.create(LIMBS, 0)
	a[1] = m % LIMB
	a[2] = math.floor(m / LIMB) % LIMB
	a[3] = math.floor(m / LIMB ^ 2)
	return a
end

local function multiply(a: { number }, b: { number }): { number }
	local c = table.create(LIMBS, 0)
	for i = 1, 3 do
		for j = 1, 3 do
			c[i + j - 1] += a[i] * b[j]
		end
	end
	local carry = 0
	for i = 1, LIMBS do
		local v = c[i] + carry
		c[i] = v % LIMB
		carry = math.floor(v / LIMB)
	end
	return c
end

local function bitLength(a: { number }): number
	for i = LIMBS, 1, -1 do
		if a[i] ~= 0 then
			return (i - 1) * 24 + 32 - bit32.countlz(a[i])
		end
	end
	return 0
end

-- `a` shifted left by `d` bits, or right by `-d` and whether any bit fell off.
local function shifted(a: { number }, d: number): ({ number }, boolean)
	local out = table.create(LIMBS, 0)
	if d >= 0 then
		local k, r = d // 24, d % 24
		for i = LIMBS, k + 1, -1 do
			local hi = (a[i - k] * 2 ^ r) % LIMB
			local lo = if i - k > 1 then math.floor(a[i - k - 1] / 2 ^ (24 - r)) else 0
			out[i] = hi + lo
		end
		return out, false
	end
	local k, r = -d // 24, -d % 24
	local sticky = false
	for i = 1, math.min(k, LIMBS) do
		sticky = sticky or a[i] ~= 0
	end
	if k < LIMBS then
		sticky = sticky or a[k + 1] % 2 ^ r ~= 0
		for i = 1, LIMBS - k do
			local above = if i + k < LIMBS then (a[i + k + 1] % 2 ^ r) * 2 ^ (24 - r) else 0
			out[i] = math.floor(a[i + k] / 2 ^ r) + above
		end
	end
	return out, sticky
end

local function aligned(a: { number }, d: number): { number }
	local out, sticky = shifted(a, d)
	if sticky then
		out[1] = bit32.bor(out[1], 1)
	end
	return out
end

local function compareLimbs(a: { number }, b: { number }): number
	for i = LIMBS, 1, -1 do
		if a[i] ~= b[i] then
			return if a[i] > b[i] then 1 else -1
		end
	end
	return 0
end

local function combine(a: { number }, b: { number }, sign: number): { number }
	local out = table.create(LIMBS, 0)
	local carry = 0
	for i = 1, LIMBS do
		local v = a[i] + sign * b[i] + carry
		out[i] = v % LIMB
		carry = math.floor(v / LIMB)
	end
	return out
end

local function bitAt(a: { number }, i: number): boolean
	return i >= 0 and i < LIMBS * 24 and bit32.extract(a[i // 24 + 1], i % 24) == 1
end

local function anyBelow(a: { number }, i: number): boolean
	local _, sticky = shifted(a, -math.max(i, 0))
	return sticky
end

local function toNumber(a: { number }): number
	return a[1] + a[2] * LIMB + a[3] * LIMB ^ 2
end

-- `sum >> shift`, whether the dropped bits reach half a unit, and whether any lie below that.
local function cut(sum: { number }, shift: number): (number, boolean, boolean)
	if shift <= 0 then
		return toNumber((shifted(sum, -shift))), false, false
	end
	local q = toNumber((shifted(sum, -math.min(shift, LIMBS * 24))))
	return q, bitAt(sum, shift - 1), anyBelow(sum, shift - 1)
end

local function roundsUp(mode: number, neg: boolean, q: number, half: boolean, low: boolean): boolean
	local inexact = half or low
	return if mode == 1
		then inexact and neg
		elseif mode == 2 then inexact and not neg
		elseif mode == 3 then false
		else half and (low or q % 2 == 1)
end

-- Rounds `sum * 2^base` (nonzero) into `f`, raising overflow, underflow and inexact.
local function round(
	f: Format,
	neg: boolean,
	sum: { number },
	base: number,
	c: Control
): (number, number)
	local p = f.p
	local top = base + bitLength(sum) - p
	local tiny = false
	if top < f.emin then
		local q, half, low = cut(sum, top - base)
		tiny = not (top == f.emin - 1 and roundsUp(c.mode, neg, q, half, low) and q + 1 == 2 ^ p)
	end
	local qe = math.max(top, f.emin)
	local q, half, low = cut(sum, qe - base)
	local inexact = half or low
	if roundsUp(c.mode, neg, q, half, low) then
		q += 1
		if q == 2 ^ p then
			q /= 2
			qe += 1
		end
	end
	if qe > f.emax then
		raise(c, OE + PE)
		local mode = c.mode
		if mode == 0 or (mode == 1 and neg) or (mode == 2 and not neg) then
			return infinity(f, neg)
		end
		return pack(f, neg, f.emax - f.emin, 2 ^ p - 1)
	end
	if tiny then
		local trapped = bit32.btest(c.unmasked, UE)
		if c.ftz and not trapped then
			raise(c, UE + PE)
			return pack(f, neg, 0, 0)
		end
		if inexact or trapped then
			raise(c, UE)
		end
	end
	if inexact then
		raise(c, PE)
	end
	return pack(f, neg, qe - f.emin, q)
end

-- `r * 4` plus the sign of `exact - r` as limbs and their exponent, for a nearest double `r`
-- of an exact value `r * 2^e`: rounding it to 53 bits or fewer gives what the exact value does.
local function nearest(r: number, err: number, e: number): ({ number }, number)
	local fr, ex = math.frexp(r)
	local sum = shifted(limbs(fr * 2 ^ 53), 2)
	if err > 0 then
		sum[1] += 1
	elseif err < 0 then
		sum = combine(sum, limbs(1), -1)
	end
	return sum, ex - 55 + e
end

-- The quieted first NaN, raising invalid if any operand is signaling.
local function nanOf(f: Format, ops: { Num }, c: Control): (number?, number)
	local first: Num? = nil
	for _, n in ops do
		if n.snan then
			raise(c, IE)
		end
		if n.nan and not first then
			first = n
		end
	end
	if first then
		return quieted(f, first)
	end
	return nil, 0
end

local function denormals(ops: { Num }, c: Control)
	for _, n in ops do
		if n.denormal then
			raise(c, DE)
		end
	end
end

-- Rounds `x * y + z` once; bit 0 of `neg` negates the product and bit 1 negates `z`.
local function fused(f: Format, x: Num, y: Num, z: Num, neg: number, c: Control): (number, number)
	local sp = (x.neg ~= y.neg) ~= bit32.btest(neg, 1)
	local sz = z.neg ~= bit32.btest(neg, 2)
	if x.inf or y.inf then
		if (not x.inf and x.m == 0) or (not y.inf and y.m == 0) or (z.inf and sz ~= sp) then
			raise(c, IE)
			return defaultNan(f)
		end
		return infinity(f, sp)
	elseif z.inf then
		return infinity(f, sz)
	elseif x.m == 0 or y.m == 0 then
		if z.m ~= 0 then
			return round(f, sz, limbs(z.m), z.e, c)
		end
		return pack(f, if sp == sz then sp else c.mode == 1, 0, 0)
	end
	local product = multiply(limbs(x.m), limbs(y.m))
	local ep, addend = x.e + y.e, limbs(z.m)
	local top = bitLength(product) + ep
	if z.m ~= 0 then
		top = math.max(top, bitLength(addend) + z.e)
	end
	local base = top - 116
	local a, b = aligned(product, ep - base), aligned(addend, z.e - base)
	local sum, minus
	if sp == sz then
		sum, minus = combine(a, b, 1), sp
	elseif compareLimbs(a, b) >= 0 then
		sum, minus = combine(a, b, -1), sp
	else
		sum, minus = combine(b, a, -1), sz
	end
	if bitLength(sum) == 0 then
		return pack(f, c.mode == 1, 0, 0)
	end
	return round(f, minus, sum, base, c)
end

local function divide(f: Format, a: Num, b: Num, c: Control): (number, number)
	local neg = a.neg ~= b.neg
	local za, zb = a.m == 0 and not a.inf, b.m == 0 and not b.inf
	if (a.inf and b.inf) or (za and zb) then
		raise(c, IE)
		return defaultNan(f)
	elseif a.inf or zb then
		if not a.inf then
			raise(c, ZE)
		end
		return infinity(f, neg)
	elseif b.inf or za then
		return pack(f, neg, 0, 0)
	end
	local r = a.m / b.m
	local p, e = twoProduct(r, b.m)
	local sum, base = nearest(r, signOf((a.m - p) - e), a.e - b.e)
	return round(f, neg, sum, base, c)
end

local function squareRoot(f: Format, a: Num, c: Control): (number, number)
	if a.m == 0 and not a.inf then
		return pack(f, a.neg, 0, 0)
	elseif a.neg then
		raise(c, IE)
		return defaultNan(f)
	elseif a.inf then
		return infinity(f, false)
	end
	local m, e = a.m, a.e
	if e % 2 ~= 0 then
		m, e = m * 2, e - 1
	end
	local r = math.sqrt(m)
	local p, err = twoProduct(r, r)
	local sum, base = nearest(r, signOf((m - p) - err), e // 2)
	return round(f, false, sum, base, c)
end

-- `n` rounded to an integer by `mode`: its magnitude and whether that was inexact.
local function integer(n: Num, mode: number): (number, boolean)
	if n.e >= 0 then
		return math.ldexp(n.m, n.e), false
	end
	local q, half, low
	if n.e < -60 then
		q, half, low = 0, false, n.m ~= 0
	else
		local unit = 2 ^ -n.e
		q = n.m // unit
		local rem = n.m - q * unit
		half, low = rem >= unit / 2, rem % (unit / 2) ~= 0
	end
	if roundsUp(mode, n.neg, q, half, low) then
		q += 1
	end
	return q, half or low
end

local function value(n: Num): number
	local v = if n.inf then math.huge else math.ldexp(n.m, n.e)
	return if n.neg then -v else v
end

local function constant(neg: boolean, m: number, e: number): Num
	return {
		neg = neg,
		m = m,
		e = e,
		inf = false,
		nan = false,
		snan = false,
		denormal = false,
		lo = 0,
		hi = 0,
	}
end

local function arith(kind: number, f: Format, x: Num, y: Num, c: Control): (number, number)
	local nlo, nhi = nanOf(f, { x, y }, c)
	if nlo then
		return nlo, nhi
	end
	denormals({ x, y }, c)
	if kind == DIV then
		return divide(f, x, y, c)
	elseif kind == MUL then
		return fused(f, x, y, constant(x.neg ~= y.neg, 0, f.emin), 0, c)
	end
	return fused(f, x, constant(false, 2 ^ (f.p - 1), 1 - f.p), y, if kind == SUB then 2 else 0, c)
end

local function pick(x: Num, y: Num, c: Control, less: boolean): (number, number)
	if x.nan or y.nan then
		raise(c, IE)
	else
		denormals({ x, y }, c)
		if (value(x) < value(y)) == less and value(x) ~= value(y) then
			return x.lo, x.hi
		end
	end
	return y.lo, y.hi
end

local function compareExact(x: Num, y: Num, c: Control): number
	if x.nan or y.nan then
		if x.snan or y.snan or c.signaling then
			raise(c, IE)
		end
		return 3
	end
	denormals({ x, y }, c)
	return compare(value(x), value(y))
end

local function fromInt(
	f: Format,
	lo: number,
	hi: number,
	bits: number,
	c: Control
): (number, number)
	local neg, mlo, mhi = magnitude(lo, hi, bits)
	if mlo == 0 and mhi == 0 then
		return pack(f, false, 0, 0)
	end
	local sum = table.create(LIMBS, 0)
	sum[1] = mlo % LIMB
	sum[2] = mlo // LIMB + (mhi % 2 ^ 16) * 256
	sum[3] = mhi // 2 ^ 16
	return round(f, neg, sum, 0, c)
end

local function toInteger(n: Num, bits: number, mode: number, c: Control): (number, number)
	local q, inexact = integer(n, mode)
	local limit = 2 ^ (bits - 1)
	if n.nan or n.inf or q > limit or (q == limit and not n.neg) then
		raise(c, IE)
		return toInt(0 / 0, bits)
	end
	if inexact then
		raise(c, PE)
	end
	return toInt(if n.neg then -q else q, bits)
end

local function integralExact(f: Format, n: Num, c: Control): (number, number)
	if n.nan then
		if n.snan then
			raise(c, IE)
		end
		return quieted(f, n)
	elseif n.inf or n.m == 0 or n.e >= 0 then
		return n.lo, n.hi
	end
	local q, inexact = integer(n, c.mode)
	if inexact and not c.exact then
		raise(c, PE)
	end
	if q == 0 then
		return pack(f, n.neg, 0, 0)
	end
	return round(f, n.neg, limbs(q), 0, c)
end

local function convert(from: Format, to: Format, n: Num, c: Control): (number, number)
	if n.nan then
		if n.snan then
			raise(c, IE)
		end
		local payload = n.m - 2 ^ (from.p - 1)
		if payload < 2 ^ (from.p - 2) then
			payload += 2 ^ (from.p - 2)
		end
		payload = math.floor(math.ldexp(payload, to.p - from.p))
		return pack(to, n.neg, to.emax - to.emin + 2, payload)
	elseif n.inf then
		return infinity(to, n.neg)
	elseif n.m == 0 then
		return pack(to, n.neg, 0, 0)
	end
	denormals({ n }, c)
	return round(to, n.neg, limbs(n.m), n.e, c)
end

local function binary(kind: number)
	return function(
		alo: number,
		ahi: number,
		blo: number,
		bhi: number,
		word: number?
	): (number, number, number)
		if word then
			local c = control(word)
			local lo, hi =
				arith(kind, F64, decode(F64, alo, ahi, c.daz), decode(F64, blo, bhi, c.daz), c)
			return lo, hi, raised(c)
		elseif isNan64(alo, ahi) then
			return alo, bit32.bor(ahi, 0x80000), 0
		elseif isNan64(blo, bhi) then
			return blo, bit32.bor(bhi, 0x80000), 0
		end
		local lo, hi = encode64(arithmetic(kind, decode64(alo, ahi), decode64(blo, bhi)))
		return lo, hi, 0
	end, function(a: number, b: number, word: number?): (number, number)
		if word then
			local c = control(word)
			local w = arith(kind, F32, decode(F32, a, 0, c.daz), decode(F32, b, 0, c.daz), c)
			return w, raised(c)
		elseif isNan32(a) then
			return quiet32(a), 0
		elseif isNan32(b) then
			return quiet32(b), 0
		end
		-- Rounding to double first is exact enough: 53 bits is over twice 24 plus two.
		return encode32(arithmetic(kind, decode32(a), decode32(b))), 0
	end
end

--- IEEE add, subtract, multiply and divide. The 64-bit forms take and return two words, low
--- first; the 32-bit forms one. Each function here takes an optional control word last, and
--- returns the exceptions it raised after its result: 0 without a control word, which rounds
--- to nearest with every exception masked. A NaN operand comes back quieted, the first one if
--- both are NaN; an invalid operation gives the default NaN.
Float.add64, Float.add32 = binary(ADD)
Float.sub64, Float.sub32 = binary(SUB)
Float.mul64, Float.mul32 = binary(MUL)
Float.div64, Float.div32 = binary(DIV)

--- `a < b ? a : b`, returning the chosen operand's bits unchanged.
function Float.min64(
	alo: number,
	ahi: number,
	blo: number,
	bhi: number,
	word: number?
): (number, number, number)
	if word then
		local c = control(word)
		local lo, hi = pick(decode(F64, alo, ahi, c.daz), decode(F64, blo, bhi, c.daz), c, true)
		return lo, hi, raised(c)
	elseif decode64(alo, ahi) < decode64(blo, bhi) then
		return alo, ahi, 0
	end
	return blo, bhi, 0
end

function Float.min32(a: number, b: number, word: number?): (number, number)
	if word then
		local c = control(word)
		local w = pick(decode(F32, a, 0, c.daz), decode(F32, b, 0, c.daz), c, true)
		return w, raised(c)
	end
	return if decode32(a) < decode32(b) then a else b, 0
end

--- `a > b ? a : b`, returning the chosen operand's bits unchanged.
function Float.max64(
	alo: number,
	ahi: number,
	blo: number,
	bhi: number,
	word: number?
): (number, number, number)
	if word then
		local c = control(word)
		local lo, hi = pick(decode(F64, alo, ahi, c.daz), decode(F64, blo, bhi, c.daz), c, false)
		return lo, hi, raised(c)
	elseif decode64(alo, ahi) > decode64(blo, bhi) then
		return alo, ahi, 0
	end
	return blo, bhi, 0
end

function Float.max32(a: number, b: number, word: number?): (number, number)
	if word then
		local c = control(word)
		local w = pick(decode(F32, a, 0, c.daz), decode(F32, b, 0, c.daz), c, false)
		return w, raised(c)
	end
	return if decode32(a) > decode32(b) then a else b, 0
end

function Float.sqrt64(lo: number, hi: number, word: number?): (number, number, number)
	if word then
		local c = control(word)
		local n = decode(F64, lo, hi, c.daz)
		local nlo, nhi = nanOf(F64, { n }, c)
		if nlo then
			return nlo, nhi, raised(c)
		end
		denormals({ n }, c)
		local rlo, rhi = squareRoot(F64, n, c)
		return rlo, rhi, raised(c)
	elseif isNan64(lo, hi) then
		return lo, bit32.bor(hi, 0x80000), 0
	end
	local rlo, rhi = encode64(math.sqrt(decode64(lo, hi)))
	return rlo, rhi, 0
end

function Float.sqrt32(w: number, word: number?): (number, number)
	if word then
		local c = control(word)
		local n = decode(F32, w, 0, c.daz)
		local nan = nanOf(F32, { n }, c)
		if nan then
			return nan, raised(c)
		end
		denormals({ n }, c)
		return (squareRoot(F32, n, c)), raised(c)
	elseif isNan32(w) then
		return quiet32(w), 0
	end
	return encode32(math.sqrt(decode32(w))), 0
end

local function approximate(w: number, root: boolean): number
	local sign, e, m = bit32.band(w, 0x80000000), bit32.extract(w, 23, 8), bit32.band(w, 0x7FFFFF)
	if e == 0xFF then
		if m ~= 0 then
			return bit32.bor(w, 0x400000)
		end
		return if root and sign ~= 0 then 0xFFC00000 else sign
	elseif e == 0 then
		return sign + 0x7F800000
	end
	local q, biased
	if root then
		if sign ~= 0 then
			return 0xFFC00000
		end
		local p = e - 127
		local scale = if p % 2 == 1 then 2 else 1
		local t = 1 / math.sqrt(scale * (1 + (bit32.rshift(m, 13) + 0.5) / 1024))
		q, biased = math.floor(t * 8192 + 0.5), 126 - p // 2
	else
		local d = 4097 + 2 * bit32.rshift(m, 12)
		q, biased = (2 ^ 26 + d) // (2 * d), 253 - e
	end
	if q == 8192 then
		q, biased = 4096, biased + 1
	end
	if biased <= 0 then
		return sign
	end
	return sign + biased * 0x800000 + (q - 4096) * 0x800
end

--- `rcpss`: ignores the control word and raises nothing.
function Float.rcp32(w: number, _word: number?): (number, number)
	return approximate(w, false), 0
end

--- `rsqrtss`: ignores the control word and raises nothing.
function Float.rsqrt32(w: number, _word: number?): (number, number)
	return approximate(w, true), 0
end

--- 0 when a > b, 1 when a < b, 2 when equal, 3 when unordered. Bit 4 of the control word makes
--- a quiet NaN raise invalid too.
function Float.compare64(
	alo: number,
	ahi: number,
	blo: number,
	bhi: number,
	word: number?
): (number, number)
	if word then
		local c = control(word)
		local r = compareExact(decode(F64, alo, ahi, c.daz), decode(F64, blo, bhi, c.daz), c)
		return r, raised(c)
	end
	return compare(decode64(alo, ahi), decode64(blo, bhi)), 0
end

function Float.compare32(a: number, b: number, word: number?): (number, number)
	if word then
		local c = control(word)
		return compareExact(decode(F32, a, 0, c.daz), decode(F32, b, 0, c.daz), c), raised(c)
	end
	return compare(decode32(a), decode32(b)), 0
end

--- Converts the signed integer `[lo, hi]` of width `bits` (32 or 64) to a float.
function Float.fromInt64(
	lo: number,
	hi: number,
	bits: number,
	word: number?
): (number, number, number)
	if word then
		local c = control(word)
		local rlo, rhi = fromInt(F64, lo, hi, bits, c)
		return rlo, rhi, raised(c)
	end
	local neg, mlo, mhi = magnitude(lo, hi, bits)
	-- Two exact doubles added round once, so this is the correctly rounded value.
	local x = mhi * TWO_32 + mlo
	local rlo, rhi = encode64(if neg then -x else x)
	return rlo, rhi, 0
end

function Float.fromInt32(lo: number, hi: number, bits: number, word: number?): (number, number)
	if word then
		local c = control(word)
		return (fromInt(F32, lo, hi, bits, c)), raised(c)
	end
	local neg, mlo, mhi = magnitude(lo, hi, bits)
	local x = mhi * TWO_32 + mlo
	if x >= 2 ^ 53 then
		-- Keep bits 12 and up exactly plus a sticky bit, so rounding to f32 happens once.
		local sticky = if mlo % 4096 ~= 0 then 1 else 0
		x = ((mhi * 2 ^ 20 + mlo // 4096) * 2 + sticky) * 2 ^ 11
	end
	return encode32(if neg then -x else x), 0
end

--- Converts to a signed integer of width `bits`, toward zero, or by the control word's rounding
--- (nearest even without one). Returns two words, zero-extended from that width, then the
--- exceptions; NaN or out of range gives the width's minimum.
function Float.truncate64(
	lo: number,
	hi: number,
	bits: number,
	word: number?
): (number, number, number)
	if word then
		local c = control(word)
		local rlo, rhi = toInteger(decode(F64, lo, hi, c.daz), bits, 3, c)
		return rlo, rhi, raised(c)
	end
	local rlo, rhi = toInt(integral(decode64(lo, hi), 3), bits)
	return rlo, rhi, 0
end

function Float.truncate32(w: number, bits: number, word: number?): (number, number, number)
	if word then
		local c = control(word)
		local rlo, rhi = toInteger(decode(F32, w, 0, c.daz), bits, 3, c)
		return rlo, rhi, raised(c)
	end
	local rlo, rhi = toInt(integral(decode32(w), 3), bits)
	return rlo, rhi, 0
end

function Float.round64(
	lo: number,
	hi: number,
	bits: number,
	word: number?
): (number, number, number)
	if word then
		local c = control(word)
		local rlo, rhi = toInteger(decode(F64, lo, hi, c.daz), bits, c.mode, c)
		return rlo, rhi, raised(c)
	end
	local rlo, rhi = toInt(integral(decode64(lo, hi), 0), bits)
	return rlo, rhi, 0
end

function Float.round32(w: number, bits: number, word: number?): (number, number, number)
	if word then
		local c = control(word)
		local rlo, rhi = toInteger(decode(F32, w, 0, c.daz), bits, c.mode, c)
		return rlo, rhi, raised(c)
	end
	local rlo, rhi = toInt(integral(decode32(w), 0), bits)
	return rlo, rhi, 0
end

--- Rounds to an integral float by the control word's rounding, keeping the sign of zero; bit 5
--- of the word keeps it from raising inexact.
function Float.integral64(lo: number, hi: number, word: number): (number, number, number)
	local c = control(word)
	local rlo, rhi = integralExact(F64, decode(F64, lo, hi, c.daz), c)
	return rlo, rhi, raised(c)
end

function Float.integral32(w: number, word: number): (number, number)
	local c = control(word)
	return (integralExact(F32, decode(F32, w, 0, c.daz), c)), raised(c)
end

--- Converts between widths. A NaN keeps its sign and the top of its payload, quieted.
function Float.widen32(w: number, word: number?): (number, number, number)
	if word then
		local c = control(word)
		local lo, hi = convert(F32, F64, decode(F32, w, 0, c.daz), c)
		return lo, hi, raised(c)
	elseif isNan32(w) then
		local mant = bit32.band(quiet32(w), 0x7FFFFF)
		return bit32.band(mant, 7) * 2 ^ 29,
			bit32.band(w, SIGN) + 0x7FF00000 + bit32.rshift(mant, 3),
			0
	end
	local lo, hi = encode64(decode32(w))
	return lo, hi, 0
end

function Float.narrow64(lo: number, hi: number, word: number?): (number, number)
	if word then
		local c = control(word)
		return (convert(F64, F32, decode(F64, lo, hi, c.daz), c)), raised(c)
	elseif isNan64(lo, hi) then
		local mant = bit32.lshift(bit32.band(hi, 0xFFFFF), 3) + bit32.rshift(lo, 29)
		return bit32.band(hi, SIGN) + 0x7F800000 + bit32.bor(mant, 0x400000), 0
	end
	return encode32(decode64(lo, hi)), 0
end

local function fma(f: Format, x: Num, y: Num, z: Num, neg: number, c: Control): (number, number)
	local nlo, nhi = nanOf(f, { x, y, z }, c)
	if nlo then
		return nlo, nhi
	end
	denormals({ x, y, z }, c)
	return fused(f, x, y, z, neg, c)
end

--- Rounds `a * b + c` once; bit 0 of `neg` negates the product and bit 1 negates `c`.
function Float.fma64(
	alo: number,
	ahi: number,
	blo: number,
	bhi: number,
	clo: number,
	chi: number,
	neg: number,
	word: number?
): (number, number, number)
	local c = control(word or 0)
	local x, y = decode(F64, alo, ahi, c.daz), decode(F64, blo, bhi, c.daz)
	local lo, hi = fma(F64, x, y, decode(F64, clo, chi, c.daz), neg, c)
	return lo, hi, raised(c)
end

function Float.fma32(a: number, b: number, z: number, neg: number, word: number?): (number, number)
	local c = control(word or 0)
	local x, y = decode(F32, a, 0, c.daz), decode(F32, b, 0, c.daz)
	return (fma(F32, x, y, decode(F32, z, 0, c.daz), neg, c)), raised(c)
end

return Float
