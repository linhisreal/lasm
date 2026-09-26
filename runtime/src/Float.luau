--!strict
local TWO_32 = 4294967296
local SIGN = 0x80000000
local NEG_ZERO = -1 / math.huge

local ADD, SUB, MUL, DIV = 1, 2, 3, 4
local IE, DE, ZE, OE, UE, PE = 1, 2, 4, 8, 16, 32

local Float = {}

-- Holds a value only within one encode or decode, which never yields, so it carries no state.
local scratch = buffer.create(8)

local function decode64(lo: number, hi: number): number
	buffer.writeu32(scratch, 0, lo)
	buffer.writeu32(scratch, 4, hi)
	return buffer.readf64(scratch, 0)
end

local function decode32(w: number): number
	buffer.writeu32(scratch, 0, w)
	return buffer.readf32(scratch, 0)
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
	buffer.writef64(scratch, 0, x)
	return buffer.readu32(scratch, 0), buffer.readu32(scratch, 4)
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
	buffer.writef32(scratch, 0, x)
	return buffer.readu32(scratch, 0)
end

local function decode16(w: number): number
	local field, frac = bit32.extract(w, 10, 5), bit32.band(w, 0x3FF)
	local x = if field == 0
		then frac * 2 ^ -24
		elseif field < 31 then (1024 + frac) * 2 ^ (field - 25)
		else if frac == 0 then math.huge else 0 / 0
	return if w >= 0x8000 then -x else x
end

-- Rounds once to 11 bits, ties to even.
local function encode16(x: number): number
	if x ~= x then
		return 0xFE00
	end
	local a = math.abs(x)
	local w
	if a >= 65520 then
		w = 0x7C00
	elseif a < 2 ^ -14 then
		w = roundEven(a * 2 ^ 24)
	else
		local m, e = math.frexp(a)
		w = (e + 13) * 1024 + roundEven(m * 2048)
	end
	return if negative(x) then w + 0x8000 else w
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

-- MXCSR programs round once from exact values: up to 144 bits in six 24-bit limbs, low first.
local LIMB = 16777216
local LIMBS = 6

export type Format = { bits: number, p: number, emin: number, emax: number }
local F64: Format = { bits = 64, p = 53, emin = -1074, emax = 971 }
local F32: Format = { bits = 32, p = 24, emin = -149, emax = 104 }
local F16: Format = { bits = 16, p = 11, emin = -24, emax = 5 }
-- ARM's alternative half has numbers where IEEE's has infinities and NaNs.
local ALTERNATIVE: Format = { bits = 16, p = 11, emin = -24, emax = 6 }

export type Control = {
	mode: number,
	ftz: boolean,
	daz: boolean,
	signaling: boolean,
	exact: boolean,
	before: boolean,
	unmasked: number,
	flags: number,
}

local function control(word: number): Control
	return {
		mode = if bit32.btest(word, 128) then 4 else bit32.band(word, 3),
		ftz = bit32.btest(word, 4),
		daz = bit32.btest(word, 8),
		signaling = bit32.btest(word, 16),
		exact = bit32.btest(word, 32),
		before = bit32.btest(word, 0x4000),
		unmasked = bit32.extract(word, 8, 6),
		flags = 0,
	}
end

local function raise(c: Control, flags: number)
	c.flags = bit32.bor(c.flags, flags)
end

local function raised(c: Control): number
	local flags = c.flags
	if bit32.btest(flags, IE + ZE) then
		flags = bit32.band(flags, bit32.bnot(DE))
	end
	if bit32.btest(flags, c.unmasked) then
		local names = {}
		for bit, name in { "IE", "DE", "ZE", "OE", "UE", "PE" } do
			if bit32.btest(flags, c.unmasked, 2 ^ (bit - 1)) then
				table.insert(names, name)
			end
		end
		error(`lasm: floating-point exception: {table.concat(names, " ")}`, 0)
	end
	return flags
end

-- Worth `m * 2^e` after denormals-are-zero; an f32 has one word, in `lo`.
export type Num = {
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
	local top, field, frac = lo, 0, 0
	if f.bits == 64 then
		top, field, frac = hi, bit32.extract(hi, 20, 11), bit32.band(hi, 0xFFFFF) * TWO_32 + lo
	elseif f.bits == 32 then
		field, frac = bit32.extract(lo, 23, 8), bit32.band(lo, 0x7FFFFF)
	else
		field, frac = bit32.extract(lo, 10, 5), bit32.band(lo, 0x3FF)
	end
	local sign = if f.bits == 16 then 0x8000 else SIGN
	local special = field == f.emax - f.emin + 2
	local subnormal = field == 0 and frac ~= 0
	if subnormal and daz then
		frac = 0
		if f.bits == 64 then
			lo, hi = 0, bit32.band(hi, SIGN)
		else
			lo = bit32.band(lo, sign)
		end
	end
	return {
		neg = top >= sign,
		m = if field == 0 then frac else frac + 2 ^ (f.p - 1),
		e = f.emin + math.max(field, 1) - 1,
		inf = special and frac == 0,
		nan = special and frac ~= 0,
		snan = special
			and frac ~= 0
			and not bit32.btest(top, 2 ^ (f.p - 2 + (if f.bits == 64 then -32 else 0))),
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
	elseif f.bits == 16 then
		local w = field * 0x400 + q
		return if neg then w + 0x8000 else w, 0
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
	elseif f.bits == 16 then
		return 0xFE00, 0
	end
	return 0, 0xFFF80000
end

local function quieted(f: Format, n: Num): (number, number)
	if f.bits == 32 then
		return quiet32(n.lo), 0
	elseif f.bits == 16 then
		return bit32.bor(n.lo, 0x200), 0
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
		elseif mode == 4 then half
		else half and (low or q % 2 == 1)
end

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
		tiny = c.before
			or not (top == f.emin - 1 and roundsUp(c.mode, neg, q, half, low) and q + 1 == 2 ^ p)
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
		if mode == 0 or mode == 4 or (mode == 1 and neg) or (mode == 2 and not neg) then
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

-- Limbs of `r * 4` plus the sign of the error: rounds to 53 bits or fewer as the exact value does.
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

-- Whether a control word asks for rounding to nearest with nothing flushed or unmasked, which
-- doubles do by themselves for ordinary numbers.
local function plain(word: number): boolean
	return bit32.band(word, 0x3FAF) == 0
end

local function ordinary(x: number, least: number): boolean
	return x == 0 or math.abs(x) >= least and math.abs(x) <= 1e299
end

-- The exact error of `a + b == s`.
local function sumError(a: number, b: number, s: number): number
	local bb = s - a
	return (a - (s - bb)) + (b - bb)
end

-- A result and the exceptions it raises, or -1 for those if it takes the exact way.
local function quick64(kind: number, a: number, b: number): (number, number)
	if not (ordinary(a, 1e-290) and ordinary(b, 1e-290)) then
		return 0, -1
	end
	local z = arithmetic(kind, a, b)
	if kind <= SUB then
		return z, if sumError(a, if kind == SUB then -b else b, z) == 0 then 0 else PE
	elseif a == 0 or b == 0 then
		return z, if kind == DIV and b == 0 then -1 else 0
	elseif not (math.abs(z) >= 1e-250 and math.abs(z) <= 1e299) then
		return 0, -1
	elseif kind == MUL then
		local _, err = twoProduct(a, b)
		return z, if err == 0 then 0 else PE
	elseif math.abs(a) < 1e-250 then
		return 0, -1
	end
	local p, err = twoProduct(z, b)
	return z, if p == a and err == 0 then 0 else PE
end

local LEAST32 = 2 ^ -126

local function quick32(kind: number, a: number, b: number): (number, number)
	if not (ordinary(a, LEAST32) and ordinary(b, LEAST32)) then
		return 0, -1
	end
	local z = arithmetic(kind, a, b)
	buffer.writef32(scratch, 0, z)
	local w = buffer.readf32(scratch, 0)
	local word = buffer.readu32(scratch, 0)
	if z == 0 then
		return word, 0
	elseif not (math.abs(z) >= LEAST32 and math.abs(w) < math.huge) then
		return 0, -1
	elseif w ~= z then
		return word, PE
	elseif kind <= SUB then
		return word, if sumError(a, if kind == SUB then -b else b, z) == 0 then 0 else PE
	end
	return word, if kind == MUL or w * b == a then 0 else PE
end

-- Whether an f16 is zero or a normal number.
local function ordinary16(w: number): boolean
	local size = w % 0x8000
	return size == 0 or size >= 0x400 and size < 0x7C00
end

-- The f16 nearest to `x`, and its exceptions or -1 as above.
local function quickRound16(x: number): (number, number)
	local size = math.abs(x)
	if x ~= 0 and not (size >= 2 ^ -14 and size < 65520) then
		return 0, -1
	end
	local w = encode16(x)
	return w, if decode16(w) == x then 0 else PE
end

local function quickRound32(x: number): (number, number)
	buffer.writef32(scratch, 0, x)
	local w = buffer.readf32(scratch, 0)
	if x ~= 0 and not (math.abs(x) >= LEAST32 and math.abs(w) < math.huge) then
		return 0, -1
	end
	return buffer.readu32(scratch, 0), if w == x then 0 else PE
end

-- `x`, an ordinary number, as a whole one, and whether nothing unmasked keeps it from being used.
local function quickIntegral(
	x: number,
	least: number,
	word: number,
	mode: number
): (number, boolean)
	if bit32.btest(word, 0x3F00) or not ordinary(x, least) then
		return 0, false
	elseif mode < 4 then
		return integral(x, mode), true
	end
	local size = math.abs(x)
	local whole = math.floor(size)
	if size - whole >= 0.5 then
		whole += 1
	end
	return if negative(x) then -whole else whole, true
end

local function modeOf(word: number): number
	return if bit32.btest(word, 128) then 4 else word % 4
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
			if plain(word) then
				local z, flags = quick64(kind, decode64(alo, ahi), decode64(blo, bhi))
				if flags >= 0 then
					local lo, hi = encode64(z)
					return lo, hi, flags
				end
			end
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
			if plain(word) then
				local w, flags = quick32(kind, decode32(a), decode32(b))
				if flags >= 0 then
					return w, flags
				end
			end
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
		local x = decode64(lo, hi)
		if plain(word) and x >= 1e-250 and x <= 1e299 then
			local z = math.sqrt(x)
			local p, err = twoProduct(z, z)
			local rlo, rhi = encode64(z)
			return rlo, rhi, if p == x and err == 0 then 0 else PE
		end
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
		local x = decode32(w)
		if plain(word) and x >= LEAST32 and x < math.huge then
			buffer.writef32(scratch, 0, math.sqrt(x))
			local z = buffer.readf32(scratch, 0)
			return buffer.readu32(scratch, 0), if z * z == x then 0 else PE
		end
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
		local x, y = decode64(alo, ahi), decode64(blo, bhi)
		if ordinary(x, 1e-290) and ordinary(y, 1e-290) then
			return compare(x, y), 0
		end
		local c = control(word)
		local r = compareExact(decode(F64, alo, ahi, c.daz), decode(F64, blo, bhi, c.daz), c)
		return r, raised(c)
	end
	return compare(decode64(alo, ahi), decode64(blo, bhi)), 0
end

function Float.compare32(a: number, b: number, word: number?): (number, number)
	if word then
		local x, y = decode32(a), decode32(b)
		if ordinary(x, LEAST32) and ordinary(y, LEAST32) then
			return compare(x, y), 0
		end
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
	local neg, mlo, mhi = magnitude(lo, hi, bits)
	if word and mhi >= 0x200000 then
		local c = control(word)
		local rlo, rhi = fromInt(F64, lo, hi, bits, c)
		return rlo, rhi, raised(c)
	end
	-- Two exact doubles added round once, so this is the correctly rounded value.
	local x = mhi * TWO_32 + mlo
	local rlo, rhi = encode64(if neg then -x else x)
	return rlo, rhi, 0
end

function Float.fromInt32(lo: number, hi: number, bits: number, word: number?): (number, number)
	local neg, mlo, mhi = magnitude(lo, hi, bits)
	local x = mhi * TWO_32 + mlo
	if word then
		if mhi < 0x200000 and plain(word) then
			return quickRound32(if neg then -x else x)
		end
		local c = control(word)
		return (fromInt(F32, lo, hi, bits, c)), raised(c)
	end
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
		local x = decode64(lo, hi)
		local q, quick = quickIntegral(x, 1e-290, word, 3)
		if quick and math.abs(q) < 2 ^ (bits - 1) then
			local rlo, rhi = toInt(q, bits)
			return rlo, rhi, if q == x then 0 else PE
		end
		local c = control(word)
		local rlo, rhi = toInteger(decode(F64, lo, hi, c.daz), bits, 3, c)
		return rlo, rhi, raised(c)
	end
	local rlo, rhi = toInt(integral(decode64(lo, hi), 3), bits)
	return rlo, rhi, 0
end

function Float.truncate32(w: number, bits: number, word: number?): (number, number, number)
	if word then
		local x = decode32(w)
		local q, quick = quickIntegral(x, LEAST32, word, 3)
		if quick and math.abs(q) < 2 ^ (bits - 1) then
			local rlo, rhi = toInt(q, bits)
			return rlo, rhi, if q == x then 0 else PE
		end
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
		local x = decode64(lo, hi)
		local q, quick = quickIntegral(x, 1e-290, word, modeOf(word))
		if quick and math.abs(q) < 2 ^ (bits - 1) then
			local rlo, rhi = toInt(q, bits)
			return rlo, rhi, if q == x then 0 else PE
		end
		local c = control(word)
		local rlo, rhi = toInteger(decode(F64, lo, hi, c.daz), bits, c.mode, c)
		return rlo, rhi, raised(c)
	end
	local rlo, rhi = toInt(integral(decode64(lo, hi), 0), bits)
	return rlo, rhi, 0
end

function Float.round32(w: number, bits: number, word: number?): (number, number, number)
	if word then
		local x = decode32(w)
		local q, quick = quickIntegral(x, LEAST32, word, modeOf(word))
		if quick and math.abs(q) < 2 ^ (bits - 1) then
			local rlo, rhi = toInt(q, bits)
			return rlo, rhi, if q == x then 0 else PE
		end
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
	local x = decode64(lo, hi)
	local q, quick = quickIntegral(x, 1e-290, word, modeOf(word))
	if quick then
		local rlo, rhi = encode64(q)
		return rlo, rhi, if q == x or bit32.btest(word, 32) then 0 else PE
	end
	local c = control(word)
	local rlo, rhi = integralExact(F64, decode(F64, lo, hi, c.daz), c)
	return rlo, rhi, raised(c)
end

function Float.integral32(w: number, word: number): (number, number)
	local x = decode32(w)
	local q, quick = quickIntegral(x, LEAST32, word, modeOf(word))
	if quick then
		return encode32(q), if q == x or bit32.btest(word, 32) then 0 else PE
	end
	local c = control(word)
	return (integralExact(F32, decode(F32, w, 0, c.daz), c)), raised(c)
end

--- An f16 is an exact f32. A NaN keeps its sign and payload, quieted.
function Float.widen16(w: number, word: number?): (number, number)
	local size = bit32.band(w, 0x7FFF)
	local sign = (w - size) * 0x10000
	if size > 0x7C00 then
		local c = control(word or 0)
		if size < 0x7E00 then
			raise(c, IE)
		end
		return sign + 0x7FC00000 + (size % 0x200) * 0x2000, raised(c)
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

--- Converts between widths. A NaN keeps its sign and the top of its payload, quieted.
function Float.widen32(w: number, word: number?): (number, number, number)
	if word then
		local x = decode32(w)
		if ordinary(x, LEAST32) then
			local lo, hi = encode64(x)
			return lo, hi, 0
		end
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
		if plain(word) then
			local w, flags = quickRound32(decode64(lo, hi))
			if flags >= 0 then
				return w, flags
			end
		end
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

-- `a * b + c` rounded once and the exceptions it raises, or -1 for those.
local function quickFused64(a: number, b: number, c: number): (number, number)
	local p = a * b
	if
		(a == 0 or b == 0)
		and ordinary(a, 1e-290)
		and ordinary(b, 1e-290)
		and ordinary(c, 1e-290)
	then
		return p + c, 0
	elseif
		not (
			math.abs(p) >= 1e-250
			and math.abs(p) <= 1e299
			and math.abs(a) <= 1e299
			and math.abs(b) <= 1e299
			and math.abs(a) >= 1e-290
			and math.abs(b) >= 1e-290
			and ordinary(c, 1e-250)
		)
	then
		return 0, -1
	end
	local _, low = twoProduct(a, b)
	local s = c + low
	local t = sumError(c, low, s)
	local high = p + s
	local rest = sumError(p, s, high)
	-- What is left is rounded to odd, so that the last sum rounds as the exact one would.
	local u = rest + t
	local err = sumError(rest, t, u)
	if err ~= 0 then
		if math.abs(u) < 1e-290 then
			return 0, -1
		end
		buffer.writef64(scratch, 0, u)
		local word = buffer.readu32(scratch, 0)
		if word % 2 == 0 then
			if (err > 0) == (u > 0) then
				buffer.writeu32(scratch, 0, word + 1)
			elseif word > 0 then
				buffer.writeu32(scratch, 0, word - 1)
			else
				return 0, -1
			end
			u = buffer.readf64(scratch, 0)
		end
	end
	local z = high + u
	if not (z == 0 and u == 0 or math.abs(z) >= 1e-250 and math.abs(z) <= 1e299) then
		return 0, -1
	end
	return z, if err == 0 and sumError(high, u, z) == 0 then 0 else PE
end

local function quickFused32(a: number, b: number, c: number): (number, number)
	if not (ordinary(a, LEAST32) and ordinary(b, LEAST32) and ordinary(c, LEAST32)) then
		return 0, -1
	end
	local p = a * b
	local s = p + c
	buffer.writef64(scratch, 0, s)
	local tail = buffer.readu32(scratch, 0) % 0x20000000
	local err = sumError(p, c, s)
	-- A sum just off the middle of two floats could round to it first, and then the wrong way.
	if tail == 0x10000000 and err ~= 0 or s ~= 0 and math.abs(s) <= LEAST32 then
		return 0, -1
	end
	buffer.writef32(scratch, 0, s)
	if not (math.abs(buffer.readf32(scratch, 0)) < math.huge) then
		return 0, -1
	end
	return buffer.readu32(scratch, 0), if err == 0 and tail == 0 then 0 else PE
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
	if not word or plain(word) then
		local a, z = decode64(alo, ahi), decode64(clo, chi)
		local r, flags = quickFused64(
			if neg % 2 == 1 then -a else a,
			decode64(blo, bhi),
			if neg >= 2 then -z else z
		)
		if flags >= 0 then
			local lo, hi = encode64(r)
			return lo, hi, flags
		end
	end
	local c = control(word or 0)
	local x, y = decode(F64, alo, ahi, c.daz), decode(F64, blo, bhi, c.daz)
	local lo, hi = fma(F64, x, y, decode(F64, clo, chi, c.daz), neg, c)
	return lo, hi, raised(c)
end

function Float.fma32(a: number, b: number, z: number, neg: number, word: number?): (number, number)
	if not word or plain(word) then
		local x, y = decode32(a), decode32(z)
		local w, flags =
			quickFused32(if neg % 2 == 1 then -x else x, decode32(b), if neg >= 2 then -y else y)
		if flags >= 0 then
			return w, flags
		end
	end
	local c = control(word or 0)
	local x, y = decode(F32, a, 0, c.daz), decode(F32, b, 0, c.daz)
	return (fma(F32, x, y, decode(F32, z, 0, c.daz), neg, c)), raised(c)
end

--- Arithmetic on f16, held in the low half of a word. A double keeps every sum, product, quotient
--- and root exact enough to round once.
local function binary16(kind: number)
	return function(a: number, b: number, word: number?): (number, number)
		if word and plain(word) and ordinary16(a) and ordinary16(b) then
			local y = decode16(b)
			if y ~= 0 or kind ~= DIV then
				local w, flags = quickRound16(arithmetic(kind, decode16(a), y))
				if flags >= 0 then
					return w, flags
				end
			end
		end
		local c = control(word or 0)
		if not word then
			local r = arithmetic(kind, decode16(a), decode16(b))
			if r == r then
				return encode16(r), 0
			end
		end
		return (arith(kind, F16, decode(F16, a, 0, c.daz), decode(F16, b, 0, c.daz), c)), raised(c)
	end
end

Float.add16 = binary16(ADD)
Float.sub16 = binary16(SUB)
Float.mul16 = binary16(MUL)
Float.div16 = binary16(DIV)

function Float.sqrt16(w: number, word: number?): (number, number)
	local r = math.sqrt(decode16(w))
	if word and plain(word) and ordinary16(w) and r == r then
		return quickRound16(r)
	end
	if not word and r == r then
		return encode16(r), 0
	end
	local c = control(word or 0)
	local x = decode(F16, w, 0, c.daz)
	local nan = nanOf(F16, { x }, c)
	if nan then
		return nan, raised(c)
	end
	denormals({ x }, c)
	return (squareRoot(F16, x, c)), raised(c)
end

function Float.fma16(a: number, b: number, z: number, neg: number, word: number?): (number, number)
	local quick = word and plain(word) and ordinary16(a) and ordinary16(b) and ordinary16(z)
	if not word or quick then
		local p, q = decode16(a) * decode16(b), decode16(z)
		p = if bit32.btest(neg, 1) then -p else p
		q = if bit32.btest(neg, 2) then -q else q
		local r = p + q
		-- The product is exact; the sum is too unless the two are far apart.
		if r - p == q and r - q == p then
			if not word then
				return encode16(r), 0
			end
			local w, flags = quickRound16(r)
			if flags >= 0 then
				return w, flags
			end
		end
	end
	local c = control(word or 0)
	local x, y = decode(F16, a, 0, c.daz), decode(F16, b, 0, c.daz)
	return (fma(F16, x, y, decode(F16, z, 0, c.daz), neg, c)), raised(c)
end

--- `bits` also holds 256 times the number of fraction bits, as one rounding has to do both.
function Float.fromInt16(lo: number, hi: number, bits: number, word: number?): (number, number)
	local neg, mlo, mhi = magnitude(lo, hi, bits % 256)
	if mlo == 0 and mhi == 0 then
		return 0, 0
	elseif mhi < 0x200000 and (not word or plain(word)) then
		local x = (mhi * TWO_32 + mlo) * 2 ^ -(bits // 256)
		local w, flags = quickRound16(if neg then -x else x)
		if flags >= 0 then
			return w, flags
		end
	end
	local c = control(word or 0)
	local sum = table.create(LIMBS, 0)
	sum[1] = mlo % LIMB
	sum[2] = mlo // LIMB + (mhi % 2 ^ 16) * 256
	sum[3] = mhi // 2 ^ 16
	return (round(F16, neg, sum, -(bits // 256), c)), raised(c)
end

-- With bit 15 of the word the result is ARM's alternative half, where what doesn't fit is invalid.
local function halve(from: Format, n: Num, c: Control, alternative: boolean): number
	if not alternative then
		return (convert(from, F16, n, c))
	end
	local top = if n.neg then 0x8000 else 0
	if n.nan or n.inf then
		raise(c, IE)
		return if n.nan then top else top + 0x7FFF
	end
	local w = convert(from, ALTERNATIVE, n, c)
	if bit32.btest(c.flags, OE) then
		c.flags = IE
		return top + 0x7FFF
	end
	return w
end

--- Converts an f32 or f64 to f16.
function Float.halve32(w: number, word: number?): (number, number)
	if not word and not isNan32(w) then
		return encode16(decode32(w)), 0
	end
	if word and plain(word) then
		local r, flags = quickRound16(decode32(w))
		if flags >= 0 then
			return r, flags
		end
	end
	local c = control(word or 0)
	return halve(F32, decode(F32, w, 0, c.daz), c, bit32.btest(word or 0, 0x8000)), raised(c)
end

function Float.halve64(lo: number, hi: number, word: number?): (number, number)
	if not word and not isNan64(lo, hi) then
		return encode16(decode64(lo, hi)), 0
	end
	if word and plain(word) then
		local r, flags = quickRound16(decode64(lo, hi))
		if flags >= 0 then
			return r, flags
		end
	end
	local c = control(word or 0)
	return halve(F64, decode(F64, lo, hi, c.daz), c, bit32.btest(word or 0, 0x8000)), raised(c)
end

--- The parts of exact arithmetic, for the files that build other operations from them.
Float.exact = {
	control = control,
	raise = raise,
	raised = raised,
	decode = decode,
	round = round,
	limbs = limbs,
	quieted = quieted,
	nanOf = nanOf,
	denormals = denormals,
	defaultNan = defaultNan,
	infinity = infinity,
	pack = pack,
	fused = fused,
	integer = integer,
	value = value,
	constant = constant,
	F64 = F64,
	F32 = F32,
	F16 = F16,
}

return Float
