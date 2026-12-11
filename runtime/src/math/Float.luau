--!strict
const TWO_32 = 4294967296
const SIGN = 0x80000000
const NEG_ZERO = -1 / math.huge

const ADD, SUB, MUL, DIV = 1, 2, 3, 4
const IE, DE, ZE, OE, UE, PE = 1, 2, 4, 8, 16, 32

-- Holds a value only within one encode or decode, which never yields, so it carries no state.
const scratch = buffer.create(8)

const function decode64(lo: number, hi: number): number
	buffer.writeu32(scratch, 0, lo)
	buffer.writeu32(scratch, 4, hi)
	return buffer.readf64(scratch, 0)
end

const function decode32(w: number): number
	buffer.writeu32(scratch, 0, w)
	return buffer.readf32(scratch, 0)
end

const function isNan64(lo: number, hi: number): boolean
	return bit32.band(hi, 0x7FF00000) == 0x7FF00000 and (bit32.band(hi, 0xFFFFF) ~= 0 or lo ~= 0)
end

const function isNan32(w: number): boolean
	return bit32.band(w, 0x7F800000) == 0x7F800000 and bit32.band(w, 0x7FFFFF) ~= 0
end

const function negative(x: number): boolean
	return x < 0 or (x == 0 and 1 / x < 0)
end

const function encode64(x: number): (number, number)
	if x ~= x then
		return 0, 0xFFF80000
	end
	buffer.writef64(scratch, 0, x)
	return buffer.readu32(scratch, 0), buffer.readu32(scratch, 4)
end

const function roundEven(v: number): number
	const f = math.floor(v)
	const d = v - f
	if d > 0.5 or (d == 0.5 and f % 2 == 1) then
		return f + 1
	end
	return f
end

const function trunc(x: number): number
	return if x < 0 then math.ceil(x) else math.floor(x)
end

const function encode32(x: number): number
	if x ~= x then
		return 0xFFC00000
	end
	const size = math.abs(x)
	if size < 2 ^ -126 then
		-- Roblox's servers make a subnormal result 0, so its bits are worked out here.
		return roundEven(size * 2 ^ 149) + (if negative(x) then SIGN else 0)
	end
	buffer.writef32(scratch, 0, x)
	return buffer.readu32(scratch, 0)
end

const function decode16(w: number): number
	const field, frac = bit32.extract(w, 10, 5), bit32.band(w, 0x3FF)
	const x = if field == 0 then
			frac * 2 ^ -24
		elseif field < 31 then
			(1024 + frac) * 2 ^ (field - 25)
		else
			if frac == 0 then math.huge else 0 / 0
	return if w >= 0x8000 then -x else x
end

const function encode16(x: number): number
	if x ~= x then
		return 0xFE00
	end
	const a = math.abs(x)
	local w
	if a >= 65520 then
		w = 0x7C00
	elseif a < 2 ^ -14 then
		w = roundEven(a * 2 ^ 24)
	else
		const m, e = math.frexp(a)
		w = (e + 13) * 1024 + roundEven(m * 2048)
	end
	return if negative(x) then w + 0x8000 else w
end

const function quiet64(lo: number, hi: number): (number, number)
	return lo, bit32.bor(hi, 0x80000)
end

const function quiet32(w: number): number
	return bit32.bor(w, 0x400000)
end

const function signOf(x: number): number
	return if x > 0 then 1 elseif x < 0 then -1 else 0
end

const function split(x: number): (number, number)
	const c = 134217729 * x
	const hi = c - (c - x)
	return hi, x - hi
end

const function twoProduct(a: number, b: number): (number, number)
	-- Dekker's product: a * b == p + e exactly.
	const p = a * b
	const ah, al = split(a)
	const bh, bl = split(b)
	return p, ((ah * bh - p) + ah * bl + al * bh) + al * bl
end

const function arithmetic(kind: number, a: number, b: number): number
	return if kind == ADD then
			a + b
		elseif kind == SUB then
			a - b
		elseif kind == MUL then
			a * b
		else
			a / b
end

const function vanished(kind: number, a: number, b: number, z: number): boolean
	-- Roblox's servers make a subnormal result 0.
	if z ~= 0 then
		return false
	elseif kind == ADD then
		return a ~= -b
	elseif kind == SUB then
		return a ~= b
	end
	return a ~= 0 and (kind == DIV or b ~= 0)
end

const function compare(a: number, b: number): number
	if a ~= a or b ~= b then
		return 3
	elseif a < b then
		return 1
	elseif a == b then
		return 2
	end
	return 0
end

const function magnitude(lo: number, hi: number, bits: number): (boolean, number, number)
	if bits == 32 then
		hi = if lo >= SIGN then 0xFFFFFFFF else 0
	end
	if hi < SIGN then
		return false, lo, hi
	end
	const nlo = (TWO_32 - lo) % TWO_32
	return true, nlo, (TWO_32 - hi - (if lo ~= 0 then 1 else 0)) % TWO_32
end

const function integral(x: number, mode: number): number
	if x ~= x or math.abs(x) == math.huge then
		return x
	end
	const r = if mode == 1 then
			math.floor(x)
		elseif mode == 2 then
			math.ceil(x)
		elseif mode == 3 then
			trunc(x)
		else
			roundEven(x)
	if r == 0 and negative(x) then
		return NEG_ZERO
	end
	return r
end

const function toInt(t: number, bits: number): (number, number)
	const limit = 2 ^ (bits - 1)
	if t ~= t or t < -limit or t >= limit then
		return if bits == 64 then 0 else SIGN, if bits == 64 then SIGN else 0
	end
	const a = math.abs(t)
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
const LIMB = 16777216
const LIMBS = 6

export type Format = { bits: number, p: number, emin: number, emax: number }
const F64: Format = { bits = 64, p = 53, emin = -1074, emax = 971 }
const F32: Format = { bits = 32, p = 24, emin = -149, emax = 104 }
const F16: Format = { bits = 16, p = 11, emin = -24, emax = 5 }
-- ARM's alternative half has numbers where IEEE's has infinities and NaNs.
const ALTERNATIVE: Format = { bits = 16, p = 11, emin = -24, emax = 6 }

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

const function control(word: number): Control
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

const function raise(c: Control, flags: number)
	c.flags = bit32.bor(c.flags, flags)
end

const function raised(c: Control): number
	local flags = c.flags
	if bit32.btest(flags, IE + ZE) then
		flags = bit32.band(flags, bit32.bnot(DE))
	end
	if bit32.btest(flags, c.unmasked) then
		const names = {}
		for bit, name in { "IE", "DE", "ZE", "OE", "UE", "PE" } do
			if bit32.btest(flags, c.unmasked, 2 ^ (bit - 1)) then
				table.insert(names, name)
			end
		end
		error(`lasm: floating-point exception: {table.concat(names, " ")}`, 0)
	end
	return flags
end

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

const function decode(f: Format, lo: number, hi: number, daz: boolean): Num
	local top, field, frac = lo, 0, 0
	if f.bits == 64 then
		top, field, frac = hi, bit32.extract(hi, 20, 11), bit32.band(hi, 0xFFFFF) * TWO_32 + lo
	elseif f.bits == 32 then
		field, frac = bit32.extract(lo, 23, 8), bit32.band(lo, 0x7FFFFF)
	else
		field, frac = bit32.extract(lo, 10, 5), bit32.band(lo, 0x3FF)
	end
	const sign = if f.bits == 16 then 0x8000 else SIGN
	const special = field == f.emax - f.emin + 2
	const subnormal = field == 0 and frac ~= 0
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

const function pack(f: Format, neg: boolean, field: number, q: number): (number, number)
	if f.bits == 32 then
		const w = field * 0x800000 + q
		return if neg then w + SIGN else w, 0
	elseif f.bits == 16 then
		const w = field * 0x400 + q
		return if neg then w + 0x8000 else w, 0
	end
	const hi = field * 0x100000 + q // TWO_32
	return q % TWO_32, if neg then hi + SIGN else hi
end

const function infinity(f: Format, neg: boolean): (number, number)
	return pack(f, neg, f.emax - f.emin + 2, 0)
end

const function defaultNan(f: Format): (number, number)
	if f.bits == 32 then
		return 0xFFC00000, 0
	elseif f.bits == 16 then
		return 0xFE00, 0
	end
	return 0, 0xFFF80000
end

const function quieted(f: Format, n: Num): (number, number)
	if f.bits == 32 then
		return quiet32(n.lo), 0
	elseif f.bits == 16 then
		return bit32.bor(n.lo, 0x200), 0
	end
	return quiet64(n.lo, n.hi)
end

const function limbs(m: number): { number }
	const a = table.create(LIMBS, 0)
	a[1] = m % LIMB
	a[2] = math.floor(m / LIMB) % LIMB
	a[3] = math.floor(m / LIMB ^ 2)
	return a
end

const function multiply(a: { number }, b: { number }): { number }
	const c = table.create(LIMBS, 0)
	for i = 1, 3 do
		for j = 1, 3 do
			c[i + j - 1] += a[i] * b[j]
		end
	end
	local carry = 0
	for i = 1, LIMBS do
		const v = c[i] + carry
		c[i] = v % LIMB
		carry = math.floor(v / LIMB)
	end
	return c
end

const function bitLength(a: { number }): number
	for i = LIMBS, 1, -1 do
		if a[i] ~= 0 then
			return (i - 1) * 24 + 32 - bit32.countlz(a[i])
		end
	end
	return 0
end

const function shifted(a: { number }, d: number): ({ number }, boolean)
	const out = table.create(LIMBS, 0)
	if d >= 0 then
		const k, r = d // 24, d % 24
		for i = LIMBS, k + 1, -1 do
			const hi = (a[i - k] * 2 ^ r) % LIMB
			const lo = if i - k > 1 then math.floor(a[i - k - 1] / 2 ^ (24 - r)) else 0
			out[i] = hi + lo
		end
		return out, false
	end
	const k, r = -d // 24, -d % 24
	local sticky = false
	for i = 1, math.min(k, LIMBS) do
		sticky = sticky or a[i] ~= 0
	end
	if k < LIMBS then
		sticky = sticky or a[k + 1] % 2 ^ r ~= 0
		for i = 1, LIMBS - k do
			const above = if i + k < LIMBS then (a[i + k + 1] % 2 ^ r) * 2 ^ (24 - r) else 0
			out[i] = math.floor(a[i + k] / 2 ^ r) + above
		end
	end
	return out, sticky
end

const function aligned(a: { number }, d: number): { number }
	const out, sticky = shifted(a, d)
	if sticky then
		out[1] = bit32.bor(out[1], 1)
	end
	return out
end

const function compareLimbs(a: { number }, b: { number }): number
	for i = LIMBS, 1, -1 do
		if a[i] ~= b[i] then
			return if a[i] > b[i] then 1 else -1
		end
	end
	return 0
end

const function combine(a: { number }, b: { number }, sign: number): { number }
	const out = table.create(LIMBS, 0)
	local carry = 0
	for i = 1, LIMBS do
		const v = a[i] + sign * b[i] + carry
		out[i] = v % LIMB
		carry = math.floor(v / LIMB)
	end
	return out
end

const function bitAt(a: { number }, i: number): boolean
	return i >= 0 and i < LIMBS * 24 and bit32.extract(a[i // 24 + 1], i % 24) == 1
end

const function anyBelow(a: { number }, i: number): boolean
	const _, sticky = shifted(a, -math.max(i, 0))
	return sticky
end

const function toNumber(a: { number }): number
	return a[1] + a[2] * LIMB + a[3] * LIMB ^ 2
end

const function cut(sum: { number }, shift: number): (number, boolean, boolean)
	if shift <= 0 then
		return toNumber((shifted(sum, -shift))), false, false
	end
	const q = toNumber((shifted(sum, -math.min(shift, LIMBS * 24))))
	return q, bitAt(sum, shift - 1), anyBelow(sum, shift - 1)
end

const function roundsUp(mode: number, neg: boolean, q: number, half: boolean, low: boolean): boolean
	const inexact = half or low
	return if mode == 1 then
			inexact and neg
		elseif mode == 2 then
			inexact and not neg
		elseif mode == 3 then
			false
		elseif mode == 4 then
			half
		else
			half and (low or q % 2 == 1)
end

const function round(
	f: Format,
	neg: boolean,
	sum: { number },
	base: number,
	c: Control
): (number, number)
	const p = f.p
	const top = base + bitLength(sum) - p
	local tiny = false
	if top < f.emin then
		const q, half, low = cut(sum, top - base)
		tiny = c.before
			or not (top == f.emin - 1 and roundsUp(c.mode, neg, q, half, low) and q + 1 == 2 ^ p)
	end
	local qe = math.max(top, f.emin)
	local q, half, low = cut(sum, qe - base)
	const inexact = half or low
	if roundsUp(c.mode, neg, q, half, low) then
		q += 1
		if q == 2 ^ p then
			q /= 2
			qe += 1
		end
	end
	if qe > f.emax then
		raise(c, OE + PE)
		const mode = c.mode
		if mode == 0 or mode == 4 or (mode == 1 and neg) or (mode == 2 and not neg) then
			return infinity(f, neg)
		end
		return pack(f, neg, f.emax - f.emin, 2 ^ p - 1)
	end
	if tiny then
		const trapped = bit32.btest(c.unmasked, UE)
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

const function nearest(r: number, err: number, e: number): ({ number }, number)
	-- Limbs of `r * 4` plus the error's sign round to 53 bits or fewer as the exact value does.
	const fr, ex = math.frexp(r)
	local sum = shifted(limbs(fr * 2 ^ 53), 2)
	if err > 0 then
		sum[1] += 1
	elseif err < 0 then
		sum = combine(sum, limbs(1), -1)
	end
	return sum, ex - 55 + e
end

const function nanOf(f: Format, ops: { Num }, c: Control): (number?, number)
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

const function denormals(ops: { Num }, c: Control)
	for _, n in ops do
		if n.denormal then
			raise(c, DE)
		end
	end
end

const function fused(f: Format, x: Num, y: Num, z: Num, neg: number, c: Control): (number, number)
	-- Bit 0 of `neg` negates the product and bit 1 `z`.
	const sp = (x.neg ~= y.neg) ~= bit32.btest(neg, 1)
	const sz = z.neg ~= bit32.btest(neg, 2)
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
	const product = multiply(limbs(x.m), limbs(y.m))
	const ep, addend = x.e + y.e, limbs(z.m)
	local top = bitLength(product) + ep
	if z.m ~= 0 then
		top = math.max(top, bitLength(addend) + z.e)
	end
	const base = top - 116
	const a, b = aligned(product, ep - base), aligned(addend, z.e - base)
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

const function divide(f: Format, a: Num, b: Num, c: Control): (number, number)
	const neg = a.neg ~= b.neg
	const za, zb = a.m == 0 and not a.inf, b.m == 0 and not b.inf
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
	const r = a.m / b.m
	const p, e = twoProduct(r, b.m)
	const sum, base = nearest(r, signOf((a.m - p) - e), a.e - b.e)
	return round(f, neg, sum, base, c)
end

const function squareRoot(f: Format, a: Num, c: Control): (number, number)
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
	const r = math.sqrt(m)
	const p, err = twoProduct(r, r)
	const sum, base = nearest(r, signOf((m - p) - err), e // 2)
	return round(f, false, sum, base, c)
end

const function integer(n: Num, mode: number): (number, boolean)
	if n.e >= 0 then
		return math.ldexp(n.m, n.e), false
	end
	local q, half, low
	if n.e < -60 then
		q, half, low = 0, false, n.m ~= 0
	else
		const unit = 2 ^ -n.e
		q = n.m // unit
		const rem = n.m - q * unit
		half, low = rem >= unit / 2, rem % (unit / 2) ~= 0
	end
	if roundsUp(mode, n.neg, q, half, low) then
		q += 1
	end
	return q, half or low
end

const function value(n: Num): number
	const v = if n.inf then
			math.huge
		-- The bits of a double this small are `m` itself, and arithmetic would make it 0.
		elseif n.e == -1074 then
			decode64(n.m % TWO_32, n.m // TWO_32)
		else
			math.ldexp(n.m, n.e)
	return if n.neg then -v else v
end

const function constant(neg: boolean, m: number, e: number): Num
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

const function arith(kind: number, f: Format, x: Num, y: Num, c: Control): (number, number)
	const nlo, nhi = nanOf(f, { x, y }, c)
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

const function pick(x: Num, y: Num, c: Control, less: boolean): (number, number)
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

const function compareExact(x: Num, y: Num, c: Control): number
	if x.nan or y.nan then
		if x.snan or y.snan or c.signaling then
			raise(c, IE)
		end
		return 3
	end
	denormals({ x, y }, c)
	return compare(value(x), value(y))
end

const function fromInt(
	f: Format,
	lo: number,
	hi: number,
	bits: number,
	c: Control
): (number, number)
	const neg, mlo, mhi = magnitude(lo, hi, bits)
	if mlo == 0 and mhi == 0 then
		return pack(f, false, 0, 0)
	end
	const sum = table.create(LIMBS, 0)
	sum[1] = mlo % LIMB
	sum[2] = mlo // LIMB + (mhi % 2 ^ 16) * 256
	sum[3] = mhi // 2 ^ 16
	return round(f, neg, sum, 0, c)
end

const function toInteger(n: Num, bits: number, mode: number, c: Control): (number, number)
	const q, inexact = integer(n, mode)
	const limit = 2 ^ (bits - 1)
	if n.nan or n.inf or q > limit or (q == limit and not n.neg) then
		raise(c, IE)
		return toInt(0 / 0, bits)
	end
	if inexact then
		raise(c, PE)
	end
	return toInt(if n.neg then -q else q, bits)
end

const function integralExact(f: Format, n: Num, c: Control): (number, number)
	if n.nan then
		if n.snan then
			raise(c, IE)
		end
		return quieted(f, n)
	elseif n.inf or n.m == 0 or n.e >= 0 then
		return n.lo, n.hi
	end
	const q, inexact = integer(n, c.mode)
	if inexact and not c.exact then
		raise(c, PE)
	end
	if q == 0 then
		return pack(f, n.neg, 0, 0)
	end
	return round(f, n.neg, limbs(q), 0, c)
end

const function convert(from: Format, to: Format, n: Num, c: Control): (number, number)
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

const function plain(word: number): boolean
	-- Doubles round like this by themselves for ordinary numbers.
	return bit32.band(word, 0x3FAF) == 0
end

const function ordinary(x: number, least: number): boolean
	return x == 0 or math.abs(x) >= least and math.abs(x) <= 1e299
end

const function sumError(a: number, b: number, s: number): number
	const bb = s - a
	return (a - (s - bb)) + (b - bb)
end

const function quick64(kind: number, a: number, b: number): (number, number)
	-- The exceptions are -1 if it has to take the exact way.
	if not (ordinary(a, 1e-290) and ordinary(b, 1e-290)) then
		return 0, -1
	end
	const z = arithmetic(kind, a, b)
	if kind <= SUB then
		return z, if sumError(a, if kind == SUB then -b else b, z) == 0 then 0 else PE
	elseif a == 0 or b == 0 then
		return z, if kind == DIV and b == 0 then -1 else 0
	elseif not (math.abs(z) >= 1e-250 and math.abs(z) <= 1e299) then
		return 0, -1
	elseif kind == MUL then
		const _, err = twoProduct(a, b)
		return z, if err == 0 then 0 else PE
	elseif math.abs(a) < 1e-250 then
		return 0, -1
	end
	const p, err = twoProduct(z, b)
	return z, if p == a and err == 0 then 0 else PE
end

const LEAST32 = 2 ^ -126

const function quick32(kind: number, a: number, b: number): (number, number)
	if not (ordinary(a, LEAST32) and ordinary(b, LEAST32)) then
		return 0, -1
	end
	const z = arithmetic(kind, a, b)
	buffer.writef32(scratch, 0, z)
	const w = buffer.readf32(scratch, 0)
	const word = buffer.readu32(scratch, 0)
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

const function ordinary16(w: number): boolean
	const size = w % 0x8000
	return size == 0 or size >= 0x400 and size < 0x7C00
end

const function quickRound16(x: number): (number, number)
	const size = math.abs(x)
	if x ~= 0 and not (size >= 2 ^ -14 and size < 65520) then
		return 0, -1
	end
	const w = encode16(x)
	return w, if decode16(w) == x then 0 else PE
end

const function quickRound32(x: number): (number, number)
	buffer.writef32(scratch, 0, x)
	const w = buffer.readf32(scratch, 0)
	if x ~= 0 and not (math.abs(x) >= LEAST32 and math.abs(w) < math.huge) then
		return 0, -1
	end
	return buffer.readu32(scratch, 0), if w == x then 0 else PE
end

const function quickIntegral(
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
	const size = math.abs(x)
	local whole = math.floor(size)
	if size - whole >= 0.5 then
		whole += 1
	end
	return if negative(x) then -whole else whole, true
end

const function modeOf(word: number): number
	return if bit32.btest(word, 128) then 4 else word % 4
end

const function binary(kind: number)
	return function(
		alo: number,
		ahi: number,
		blo: number,
		bhi: number,
		word: number?
	): (number, number, number)
		if word then
			if plain(word) then
				const z, flags = quick64(kind, decode64(alo, ahi), decode64(blo, bhi))
				if flags >= 0 then
					const lo, hi = encode64(z)
					return lo, hi, flags
				end
			end
			const c = control(word)
			const lo, hi = arith(
				kind,
				F64,
				decode(F64, alo, ahi, c.daz),
				decode(F64, blo, bhi, c.daz),
				c
			)
			return lo, hi, raised(c)
		elseif isNan64(alo, ahi) then
			return alo, bit32.bor(ahi, 0x80000), 0
		elseif isNan64(blo, bhi) then
			return blo, bit32.bor(bhi, 0x80000), 0
		end
		const a, b = decode64(alo, ahi), decode64(blo, bhi)
		const z = arithmetic(kind, a, b)
		if vanished(kind, a, b, z) then
			const c = control(0)
			const lo, hi = arith(
				kind,
				F64,
				decode(F64, alo, ahi, false),
				decode(F64, blo, bhi, false),
				c
			)
			return lo, hi, 0
		end
		const lo, hi = encode64(z)
		return lo, hi, 0
	end,
		function(a: number, b: number, word: number?): (number, number)
			if word then
				if plain(word) then
					const w, flags = quick32(kind, decode32(a), decode32(b))
					if flags >= 0 then
						return w, flags
					end
				end
				const c = control(word)
				const w = arith(kind, F32, decode(F32, a, 0, c.daz), decode(F32, b, 0, c.daz), c)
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

-- Results come low word first, then the exceptions raised, 0 without a control word.
export const add64, add32 = binary(ADD)
export const sub64, sub32 = binary(SUB)
export const mul64, mul32 = binary(MUL)
export const div64, div32 = binary(DIV)

export function min64(
	alo: number,
	ahi: number,
	blo: number,
	bhi: number,
	word: number?
): (number, number, number)
	-- The chosen operand's bits come back unchanged.
	if word then
		const c = control(word)
		const lo, hi = pick(decode(F64, alo, ahi, c.daz), decode(F64, blo, bhi, c.daz), c, true)
		return lo, hi, raised(c)
	elseif decode64(alo, ahi) < decode64(blo, bhi) then
		return alo, ahi, 0
	end
	return blo, bhi, 0
end

export function min32(a: number, b: number, word: number?): (number, number)
	if word then
		const c = control(word)
		const w = pick(decode(F32, a, 0, c.daz), decode(F32, b, 0, c.daz), c, true)
		return w, raised(c)
	end
	return if decode32(a) < decode32(b) then a else b, 0
end

export function max64(
	alo: number,
	ahi: number,
	blo: number,
	bhi: number,
	word: number?
): (number, number, number)
	-- The chosen operand's bits come back unchanged.
	if word then
		const c = control(word)
		const lo, hi = pick(decode(F64, alo, ahi, c.daz), decode(F64, blo, bhi, c.daz), c, false)
		return lo, hi, raised(c)
	elseif decode64(alo, ahi) > decode64(blo, bhi) then
		return alo, ahi, 0
	end
	return blo, bhi, 0
end

export function max32(a: number, b: number, word: number?): (number, number)
	if word then
		const c = control(word)
		const w = pick(decode(F32, a, 0, c.daz), decode(F32, b, 0, c.daz), c, false)
		return w, raised(c)
	end
	return if decode32(a) > decode32(b) then a else b, 0
end

export function sqrt64(lo: number, hi: number, word: number?): (number, number, number)
	if word then
		const x = decode64(lo, hi)
		if plain(word) and x >= 1e-250 and x <= 1e299 then
			const z = math.sqrt(x)
			const p, err = twoProduct(z, z)
			const rlo, rhi = encode64(z)
			return rlo, rhi, if p == x and err == 0 then 0 else PE
		end
		const c = control(word)
		const n = decode(F64, lo, hi, c.daz)
		const nlo, nhi = nanOf(F64, { n }, c)
		if nlo then
			return nlo, nhi, raised(c)
		end
		denormals({ n }, c)
		const rlo, rhi = squareRoot(F64, n, c)
		return rlo, rhi, raised(c)
	elseif isNan64(lo, hi) then
		return lo, bit32.bor(hi, 0x80000), 0
	end
	const rlo, rhi = encode64(math.sqrt(decode64(lo, hi)))
	return rlo, rhi, 0
end

export function sqrt32(w: number, word: number?): (number, number)
	if word then
		const x = decode32(w)
		if plain(word) and x >= LEAST32 and x < math.huge then
			buffer.writef32(scratch, 0, math.sqrt(x))
			const z = buffer.readf32(scratch, 0)
			return buffer.readu32(scratch, 0), if z * z == x then 0 else PE
		end
		const c = control(word)
		const n = decode(F32, w, 0, c.daz)
		const nan = nanOf(F32, { n }, c)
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

const function approximate(w: number, root: boolean): number
	const sign, e, m = bit32.band(w, SIGN), bit32.extract(w, 23, 8), bit32.band(w, 0x7FFFFF)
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
		const p = e - 127
		const scale = if p % 2 == 1 then 2 else 1
		const t = 1 / math.sqrt(scale * (1 + (bit32.rshift(m, 13) + 0.5) / 1024))
		q, biased = math.floor(t * 8192 + 0.5), 126 - p // 2
	else
		const d = 4097 + 2 * bit32.rshift(m, 12)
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

export function rcp32(w: number, _word: number?): (number, number)
	-- Ignores the control word and raises nothing.
	return approximate(w, false), 0
end

export function rsqrt32(w: number, _word: number?): (number, number)
	-- Ignores the control word and raises nothing.
	return approximate(w, true), 0
end

export function compare64(
	alo: number,
	ahi: number,
	blo: number,
	bhi: number,
	word: number?
): (number, number)
	-- 0 greater, 1 less, 2 equal, 3 unordered; bit 4 makes a quiet NaN raise invalid too.
	if word then
		const x, y = decode64(alo, ahi), decode64(blo, bhi)
		if ordinary(x, 1e-290) and ordinary(y, 1e-290) then
			return compare(x, y), 0
		end
		const c = control(word)
		const r = compareExact(decode(F64, alo, ahi, c.daz), decode(F64, blo, bhi, c.daz), c)
		return r, raised(c)
	end
	return compare(decode64(alo, ahi), decode64(blo, bhi)), 0
end

export function compare32(a: number, b: number, word: number?): (number, number)
	if word then
		const x, y = decode32(a), decode32(b)
		if ordinary(x, LEAST32) and ordinary(y, LEAST32) then
			return compare(x, y), 0
		end
		const c = control(word)
		return compareExact(decode(F32, a, 0, c.daz), decode(F32, b, 0, c.daz), c), raised(c)
	end
	return compare(decode32(a), decode32(b)), 0
end

export function fromInt64(
	lo: number,
	hi: number,
	bits: number,
	word: number?
): (number, number, number)
	const neg, mlo, mhi = magnitude(lo, hi, bits)
	if word and mhi >= 0x200000 then
		const c = control(word)
		const rlo, rhi = fromInt(F64, lo, hi, bits, c)
		return rlo, rhi, raised(c)
	end
	-- Two exact doubles added round once, so this is the correctly rounded value.
	const x = mhi * TWO_32 + mlo
	const rlo, rhi = encode64(if neg then -x else x)
	return rlo, rhi, 0
end

export function fromInt32(lo: number, hi: number, bits: number, word: number?): (number, number)
	const neg, mlo, mhi = magnitude(lo, hi, bits)
	local x = mhi * TWO_32 + mlo
	if word then
		if mhi < 0x200000 and plain(word) then
			return quickRound32(if neg then -x else x)
		end
		const c = control(word)
		return (fromInt(F32, lo, hi, bits, c)), raised(c)
	end
	if x >= 2 ^ 53 then
		-- Keep bits 12 and up exactly plus a sticky bit, so rounding to f32 happens once.
		const sticky = if mlo % 4096 ~= 0 then 1 else 0
		x = ((mhi * 2 ^ 20 + mlo // 4096) * 2 + sticky) * 2 ^ 11
	end
	return encode32(if neg then -x else x), 0
end

export function truncate64(
	lo: number,
	hi: number,
	bits: number,
	word: number?
): (number, number, number)
	-- NaN or out of range gives the width's minimum.
	if word then
		const x = decode64(lo, hi)
		const q, quick = quickIntegral(x, 1e-290, word, 3)
		if quick and math.abs(q) < 2 ^ (bits - 1) then
			const rlo, rhi = toInt(q, bits)
			return rlo, rhi, if q == x then 0 else PE
		end
		const c = control(word)
		const rlo, rhi = toInteger(decode(F64, lo, hi, c.daz), bits, 3, c)
		return rlo, rhi, raised(c)
	end
	const rlo, rhi = toInt(integral(decode64(lo, hi), 3), bits)
	return rlo, rhi, 0
end

export function truncate32(w: number, bits: number, word: number?): (number, number, number)
	if word then
		const x = decode32(w)
		const q, quick = quickIntegral(x, LEAST32, word, 3)
		if quick and math.abs(q) < 2 ^ (bits - 1) then
			const rlo, rhi = toInt(q, bits)
			return rlo, rhi, if q == x then 0 else PE
		end
		const c = control(word)
		const rlo, rhi = toInteger(decode(F32, w, 0, c.daz), bits, 3, c)
		return rlo, rhi, raised(c)
	end
	const rlo, rhi = toInt(integral(decode32(w), 3), bits)
	return rlo, rhi, 0
end

export function round64(
	lo: number,
	hi: number,
	bits: number,
	word: number?
): (number, number, number)
	if word then
		const x = decode64(lo, hi)
		const q, quick = quickIntegral(x, 1e-290, word, modeOf(word))
		if quick and math.abs(q) < 2 ^ (bits - 1) then
			const rlo, rhi = toInt(q, bits)
			return rlo, rhi, if q == x then 0 else PE
		end
		const c = control(word)
		const rlo, rhi = toInteger(decode(F64, lo, hi, c.daz), bits, c.mode, c)
		return rlo, rhi, raised(c)
	end
	const rlo, rhi = toInt(integral(decode64(lo, hi), 0), bits)
	return rlo, rhi, 0
end

export function round32(w: number, bits: number, word: number?): (number, number, number)
	if word then
		const x = decode32(w)
		const q, quick = quickIntegral(x, LEAST32, word, modeOf(word))
		if quick and math.abs(q) < 2 ^ (bits - 1) then
			const rlo, rhi = toInt(q, bits)
			return rlo, rhi, if q == x then 0 else PE
		end
		const c = control(word)
		const rlo, rhi = toInteger(decode(F32, w, 0, c.daz), bits, c.mode, c)
		return rlo, rhi, raised(c)
	end
	const rlo, rhi = toInt(integral(decode32(w), 0), bits)
	return rlo, rhi, 0
end

export function integral64(lo: number, hi: number, word: number): (number, number, number)
	-- Bit 5 of the control word keeps it from raising inexact.
	const x = decode64(lo, hi)
	const q, quick = quickIntegral(x, 1e-290, word, modeOf(word))
	if quick then
		const rlo, rhi = encode64(q)
		return rlo, rhi, if q == x or bit32.btest(word, 32) then 0 else PE
	end
	const c = control(word)
	const rlo, rhi = integralExact(F64, decode(F64, lo, hi, c.daz), c)
	return rlo, rhi, raised(c)
end

export function integral32(w: number, word: number): (number, number)
	const x = decode32(w)
	const q, quick = quickIntegral(x, LEAST32, word, modeOf(word))
	if quick then
		return encode32(q), if q == x or bit32.btest(word, 32) then 0 else PE
	end
	const c = control(word)
	return (integralExact(F32, decode(F32, w, 0, c.daz), c)), raised(c)
end

export function widen16(w: number, word: number?): (number, number)
	-- A NaN keeps its sign and payload, quieted.
	const size = bit32.band(w, 0x7FFF)
	const sign = (w - size) * 0x10000
	if size > 0x7C00 then
		const c = control(word or 0)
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
	const top = 31 - bit32.countlz(size)
	return sign + (top + 103) * 0x800000 + (size - 2 ^ top) * 2 ^ (23 - top), 0
end

export function widen32(w: number, word: number?): (number, number, number)
	-- A NaN keeps its sign and the top of its payload, quieted.
	if word then
		const x = decode32(w)
		if ordinary(x, LEAST32) then
			const lo, hi = encode64(x)
			return lo, hi, 0
		end
		const c = control(word)
		const lo, hi = convert(F32, F64, decode(F32, w, 0, c.daz), c)
		return lo, hi, raised(c)
	elseif isNan32(w) then
		const mant = bit32.band(quiet32(w), 0x7FFFFF)
		return bit32.band(mant, 7) * 2 ^ 29,
			bit32.band(w, SIGN) + 0x7FF00000 + bit32.rshift(mant, 3),
			0
	end
	const lo, hi = encode64(decode32(w))
	return lo, hi, 0
end

export function narrow64(lo: number, hi: number, word: number?): (number, number)
	if word then
		if plain(word) then
			const w, flags = quickRound32(decode64(lo, hi))
			if flags >= 0 then
				return w, flags
			end
		end
		const c = control(word)
		return (convert(F64, F32, decode(F64, lo, hi, c.daz), c)), raised(c)
	elseif isNan64(lo, hi) then
		const mant = bit32.lshift(bit32.band(hi, 0xFFFFF), 3) + bit32.rshift(lo, 29)
		return bit32.band(hi, SIGN) + 0x7F800000 + bit32.bor(mant, 0x400000), 0
	end
	return encode32(decode64(lo, hi)), 0
end

const function fma(f: Format, x: Num, y: Num, z: Num, neg: number, c: Control): (number, number)
	const nlo, nhi = nanOf(f, { x, y, z }, c)
	if nlo then
		return nlo, nhi
	end
	denormals({ x, y, z }, c)
	return fused(f, x, y, z, neg, c)
end

const function quickFused64(a: number, b: number, c: number): (number, number)
	const p = a * b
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
	const _, low = twoProduct(a, b)
	const s = c + low
	const t = sumError(c, low, s)
	const high = p + s
	const rest = sumError(p, s, high)
	-- What is left is rounded to odd, so that the last sum rounds as the exact one would.
	local u = rest + t
	const err = sumError(rest, t, u)
	if err ~= 0 then
		if math.abs(u) < 1e-290 then
			return 0, -1
		end
		buffer.writef64(scratch, 0, u)
		const word = buffer.readu32(scratch, 0)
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
	const z = high + u
	if not (z == 0 and u == 0 or math.abs(z) >= 1e-250 and math.abs(z) <= 1e299) then
		return 0, -1
	end
	return z, if err == 0 and sumError(high, u, z) == 0 then 0 else PE
end

const function quickFused32(a: number, b: number, c: number): (number, number)
	if not (ordinary(a, LEAST32) and ordinary(b, LEAST32) and ordinary(c, LEAST32)) then
		return 0, -1
	end
	const p = a * b
	const s = p + c
	buffer.writef64(scratch, 0, s)
	const tail = buffer.readu32(scratch, 0) % 0x20000000
	const err = sumError(p, c, s)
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

export function fma64(
	alo: number,
	ahi: number,
	blo: number,
	bhi: number,
	clo: number,
	chi: number,
	neg: number,
	word: number?
): (number, number, number)
	-- Bit 0 of `neg` negates the product and bit 1 `c`.
	if not word or plain(word) then
		const a, z = decode64(alo, ahi), decode64(clo, chi)
		const r, flags = quickFused64(
			if neg % 2 == 1 then -a else a,
			decode64(blo, bhi),
			if neg >= 2 then -z else z
		)
		if flags >= 0 then
			const lo, hi = encode64(r)
			return lo, hi, flags
		end
	end
	const c = control(word or 0)
	const x, y = decode(F64, alo, ahi, c.daz), decode(F64, blo, bhi, c.daz)
	const lo, hi = fma(F64, x, y, decode(F64, clo, chi, c.daz), neg, c)
	return lo, hi, raised(c)
end

export function fma32(a: number, b: number, z: number, neg: number, word: number?): (number, number)
	if not word or plain(word) then
		const x, y = decode32(a), decode32(z)
		const w, flags = quickFused32(
			if neg % 2 == 1 then -x else x,
			decode32(b),
			if neg >= 2 then -y else y
		)
		if flags >= 0 then
			return w, flags
		end
	end
	const c = control(word or 0)
	const x, y = decode(F32, a, 0, c.daz), decode(F32, b, 0, c.daz)
	return (fma(F32, x, y, decode(F32, z, 0, c.daz), neg, c)), raised(c)
end

const function binary16(kind: number)
	-- A double keeps every result exact enough to round once.
	return function(a: number, b: number, word: number?): (number, number)
		if word and plain(word) and ordinary16(a) and ordinary16(b) then
			const y = decode16(b)
			if y ~= 0 or kind ~= DIV then
				const w, flags = quickRound16(arithmetic(kind, decode16(a), y))
				if flags >= 0 then
					return w, flags
				end
			end
		end
		const c = control(word or 0)
		if not word then
			const r = arithmetic(kind, decode16(a), decode16(b))
			if r == r then
				return encode16(r), 0
			end
		end
		return (arith(kind, F16, decode(F16, a, 0, c.daz), decode(F16, b, 0, c.daz), c)), raised(c)
	end
end

export const add16 = binary16(ADD)
export const sub16 = binary16(SUB)
export const mul16 = binary16(MUL)
export const div16 = binary16(DIV)

export function sqrt16(w: number, word: number?): (number, number)
	const r = math.sqrt(decode16(w))
	if word and plain(word) and ordinary16(w) and r == r then
		return quickRound16(r)
	end
	if not word and r == r then
		return encode16(r), 0
	end
	const c = control(word or 0)
	const x = decode(F16, w, 0, c.daz)
	const nan = nanOf(F16, { x }, c)
	if nan then
		return nan, raised(c)
	end
	denormals({ x }, c)
	return (squareRoot(F16, x, c)), raised(c)
end

export function fma16(a: number, b: number, z: number, neg: number, word: number?): (number, number)
	const quick = word and plain(word) and ordinary16(a) and ordinary16(b) and ordinary16(z)
	if not word or quick then
		local p, q = decode16(a) * decode16(b), decode16(z)
		p = if bit32.btest(neg, 1) then -p else p
		q = if bit32.btest(neg, 2) then -q else q
		const r = p + q
		-- The product is exact; the sum is too unless the two are far apart.
		if r - p == q and r - q == p then
			if not word then
				return encode16(r), 0
			end
			const w, flags = quickRound16(r)
			if flags >= 0 then
				return w, flags
			end
		end
	end
	const c = control(word or 0)
	const x, y = decode(F16, a, 0, c.daz), decode(F16, b, 0, c.daz)
	return (fma(F16, x, y, decode(F16, z, 0, c.daz), neg, c)), raised(c)
end

export function fromInt16(lo: number, hi: number, bits: number, word: number?): (number, number)
	-- `bits` also holds 256 times the fraction bits, as one rounding has to do both.
	const neg, mlo, mhi = magnitude(lo, hi, bits % 256)
	if mlo == 0 and mhi == 0 then
		return 0, 0
	elseif mhi < 0x200000 and (not word or plain(word)) then
		const x = (mhi * TWO_32 + mlo) * 2 ^ -(bits // 256)
		const w, flags = quickRound16(if neg then -x else x)
		if flags >= 0 then
			return w, flags
		end
	end
	const c = control(word or 0)
	const sum = table.create(LIMBS, 0)
	sum[1] = mlo % LIMB
	sum[2] = mlo // LIMB + (mhi % 2 ^ 16) * 256
	sum[3] = mhi // 2 ^ 16
	return (round(F16, neg, sum, -(bits // 256), c)), raised(c)
end

const function halve(from: Format, n: Num, c: Control, alternative: boolean): number
	-- Bit 15 asks for ARM's alternative half, where what doesn't fit is invalid.
	if not alternative then
		return (convert(from, F16, n, c))
	end
	const top = if n.neg then 0x8000 else 0
	if n.nan or n.inf then
		raise(c, IE)
		return if n.nan then top else top + 0x7FFF
	end
	const w = convert(from, ALTERNATIVE, n, c)
	if bit32.btest(c.flags, OE) then
		c.flags = IE
		return top + 0x7FFF
	end
	return w
end

export function halve32(w: number, word: number?): (number, number)
	if not word and not isNan32(w) then
		return encode16(decode32(w)), 0
	end
	if word and plain(word) then
		const r, flags = quickRound16(decode32(w))
		if flags >= 0 then
			return r, flags
		end
	end
	const c = control(word or 0)
	return halve(F32, decode(F32, w, 0, c.daz), c, bit32.btest(word or 0, 0x8000)), raised(c)
end

export function halve64(lo: number, hi: number, word: number?): (number, number)
	if not word and not isNan64(lo, hi) then
		return encode16(decode64(lo, hi)), 0
	end
	if word and plain(word) then
		const r, flags = quickRound16(decode64(lo, hi))
		if flags >= 0 then
			return r, flags
		end
	end
	const c = control(word or 0)
	return halve(F64, decode(F64, lo, hi, c.daz), c, bit32.btest(word or 0, 0x8000)), raised(c)
end

export const exact = {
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
