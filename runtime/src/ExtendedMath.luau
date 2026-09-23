--!strict
-- The transcendental x87 functions, in pairs of doubles whose sum is good to about 100 bits.
-- A mantissa here is in [1, 2), given as its two words; results come with a power of two apart.
local TWO_32 = 4294967296

local ExtendedMath = {}

local function sum(a: number, b: number): (number, number)
	local s = a + b
	local v = s - a
	return s, (a - (s - v)) + (b - v)
end

local function fast(a: number, b: number): (number, number)
	local s = a + b
	return s, b - (s - a)
end

local function add(ah: number, al: number, bh: number, bl: number): (number, number)
	local s, e = sum(ah, bh)
	local t, f = sum(al, bl)
	s, e = fast(s, e + t)
	return fast(s, e + f)
end

local function product(a: number, b: number): (number, number)
	local p = a * b
	local c, d = 134217729 * a, 134217729 * b
	local ah, bh = c - (c - a), d - (d - b)
	local al, bl = a - ah, b - bh
	return p, ((ah * bh - p) + ah * bl + al * bh) + al * bl
end

local function mul(ah: number, al: number, bh: number, bl: number): (number, number)
	local p, e = product(ah, bh)
	return fast(p, e + (ah * bl + al * bh))
end

local function div(ah: number, al: number, bh: number, bl: number): (number, number)
	local q = ah / bh
	local ph, pl = mul(q, 0, bh, bl)
	local rh, rl = add(ah, al, -ph, -pl)
	local q2 = rh / bh
	ph, pl = mul(q2, 0, bh, bl)
	rh, rl = add(rh, rl, -ph, -pl)
	local h, l = fast(q, q2)
	return add(h, l, rh / bh, 0)
end

local LN2_H, LN2_L = 0.6931471805599453, 2.3190468138462996e-17
local LOG2E_H, LOG2E_L = 1.4426950408889634, 2.0355273740931033e-17
local PI_H, PI_L = 3.141592653589793, 1.2246467991473532e-16
-- An amount below what any result keeps, which still makes it inexact on the right side.
local TINY = 2 ^ -100

local function mantissa(h: number, l: number): (number, number)
	return fast(h * 2 ^ -31, l * 2 ^ -63)
end

-- 1 - x²/a + x⁴/b.., with the divisors n(n+1) from `first` on.
local function alternating(xh: number, xl: number, first: number): (number, number)
	local h, l = 1, 0
	local th, tl = 1, 0
	for n = first, first + 26, 2 do
		th, tl = mul(th, tl, -xh, -xl)
		th, tl = div(th, tl, n * (n + 1), 0)
		h, l = add(h, l, th, tl)
		if math.abs(th) < 2 ^ -108 then
			break
		end
	end
	return h, l
end

-- Pi / 2 as the processor has it, 66 bits long, times 2^67.
local HALF_PI_H, HALF_PI_L = 0xC90FDAA22, 0x168C234C

-- `|x| = m * 2^e` less a multiple of pi / 2: the multiple mod 4, whether what is left is negative,
-- and it as a pair with its power of two.
local function reduce(h: number, l: number, e: number): (number, boolean, number, number, number)
	if e < -1 then
		local mh, ml = mantissa(h, l)
		return 0, false, mh, ml, e
	end
	local q, rh, rl = 0, h, l
	for _ = 1, e + 4 do
		rl *= 2
		rh = rh * 2 + rl // TWO_32
		rl %= TWO_32
		q = q * 2 % 4
		if rh > HALF_PI_H or (rh == HALF_PI_H and rl >= HALF_PI_L) then
			rl -= HALF_PI_L
			rh -= HALF_PI_H
			if rl < 0 then
				rl += TWO_32
				rh -= 1
			end
			q += 1
		end
	end
	local negative = rh * 2 > HALF_PI_H
	if negative then
		rl = HALF_PI_L - rl
		rh = HALF_PI_H - rh
		if rl < 0 then
			rl += TWO_32
			rh -= 1
		end
		q = (q + 1) % 4
	end
	local a, b = fast(rh * 2 ^ -35, rl * 2 ^ -67)
	return q, negative, a, b, 0
end

local function square(mh: number, ml: number, e: number): (number, number)
	local sh, sl = mul(mh, ml, mh, ml)
	local scale = 2 ^ math.max(2 * e, -1000)
	return sh * scale, sl * scale
end

local function sine(mh: number, ml: number, e: number): (number, number)
	local sh, sl = square(mh, ml, e)
	local fh, fl = alternating(sh, sl, 2)
	if fh == 1 and fl > -TINY then
		fl = -TINY
	end
	return mul(mh, ml, fh, fl)
end

local function cosine(mh: number, ml: number, e: number): (number, number)
	local sh, sl = square(mh, ml, e)
	local h, l = alternating(sh, sl, 1)
	if h == 1 and l > -TINY then
		l = -TINY
	end
	return h, l
end

--- Sine and cosine of `m * 2^e`, each as sign, pair and power of two.
function ExtendedMath.sincos(
	h: number,
	l: number,
	e: number
): (boolean, number, number, number, boolean, number, number, number)
	local q, negative, mh, ml, scale = reduce(h, l, e)
	local sh, sl = sine(mh, ml, scale)
	local ch, cl = cosine(mh, ml, scale)
	if q % 2 == 0 then
		return (q == 2) ~= negative, sh, sl, scale, q == 2, ch, cl, 0
	end
	return q == 3, ch, cl, 0, (q == 1) ~= negative, sh, sl, scale
end

--- Tangent of `m * 2^e` as sign, pair and power of two.
function ExtendedMath.tan(h: number, l: number, e: number): (boolean, number, number, number)
	local sn, sh, sl, se, cn, ch, cl, ce = ExtendedMath.sincos(h, l, e)
	local th, tl = div(sh, sl, ch, cl)
	return sn ~= cn, th, tl, se - ce
end

--- The angle of the point `(x, y)`, both positive, `y = m * 2^e` and so on; from pi if `back`.
function ExtendedMath.atan(
	yh: number,
	yl: number,
	ye: number,
	xh: number,
	xl: number,
	xe: number,
	back: boolean
): (number, number, number)
	local ah, al = mantissa(yh, yl)
	local bh, bl = mantissa(xh, xl)
	local e = ye - xe
	local steep = e > 0 or (e == 0 and (yh > xh or (yh == xh and yl > xl)))
	if steep then
		ah, al, bh, bl, e = bh, bl, ah, al, -e
	end
	local th, tl = div(ah, al, bh, bl)
	local rh, rl
	if e < -50 then
		rh, rl = th, tl - TINY
	else
		local scale = 2 ^ e
		th *= scale
		tl *= scale
		e = 0
		-- One step from the double's angle leaves an error far below the pair's.
		local c = math.atan(th)
		local ch, cl = cosine(c, 0, 0)
		local sh, sl = sine(c, 0, 0)
		local nh, nl = mul(th, tl, ch, cl)
		nh, nl = add(nh, nl, -sh, -sl)
		local dh, dl = mul(th, tl, sh, sl)
		dh, dl = add(dh, dl, ch, cl)
		nh, nl = div(nh, nl, dh, dl)
		rh, rl = add(c, 0, nh, nl)
	end
	if not steep and not back then
		return rh, rl, e
	end
	local scale = 2 ^ math.max(e, -120)
	rh *= scale
	rl *= scale
	if not steep then
		rh, rl = add(PI_H, PI_L, -rh, -rl)
	elseif back then
		rh, rl = add(PI_H / 2, PI_L / 2, rh, rl)
	else
		rh, rl = add(PI_H / 2, PI_L / 2, -rh, -rl)
	end
	return rh, rl, 0
end

--- `n` quarters of pi.
function ExtendedMath.quarters(n: number): (number, number, number)
	local h, l = mul(PI_H, PI_L, n / 4, 0)
	return h, l, 0
end

-- 2/ln 2 * (1 + z²/3 + z⁴/5..), which times z is the logarithm to base 2 of (1 + z) / (1 - z).
local function logarithm(zh: number, zl: number): (number, number)
	local sh, sl = mul(zh, zl, zh, zl)
	local h, l = 1, 0
	local th, tl = 1, 0
	for n = 3, 45, 2 do
		th, tl = mul(th, tl, sh, sl)
		if th < 2 ^ -108 then
			break
		end
		local ph, pl = div(th, tl, n, 0)
		h, l = add(h, l, ph, pl)
	end
	h, l = mul(h, l, LOG2E_H, LOG2E_L)
	return 2 * h, 2 * l
end

--- The logarithm to base 2 of `m * 2^e`, times `n`'s mantissa.
function ExtendedMath.log2(
	h: number,
	l: number,
	e: number,
	nh: number,
	nl: number
): (number, number)
	local mh, ml = mantissa(h, l)
	if mh > 1.4142135623730951 then
		mh /= 2
		ml /= 2
		e += 1
	end
	local uh, ul = add(mh, ml, -1, 0)
	local dh, dl = add(mh, ml, 1, 0)
	local zh, zl = div(uh, ul, dh, dl)
	local fh, fl = logarithm(zh, zl)
	fh, fl = mul(fh, fl, zh, zl)
	fh, fl = add(e, 0, fh, fl)
	local yh, yl = mantissa(nh, nl)
	return mul(fh, fl, yh, yl)
end

--- The logarithm to base 2 of `1 + x`, `x = m * 2^e`, times `n`'s mantissa and over `2^e`.
function ExtendedMath.log2p1(
	negative: boolean,
	h: number,
	l: number,
	e: number,
	nh: number,
	nl: number
): (number, number)
	local mh, ml = mantissa(h, l)
	local scale = (if negative then -1 else 1) * 2 ^ math.max(e, -500)
	local dh, dl = add(2, 0, mh * scale, ml * scale)
	local zh, zl = div(mh, ml, dh, dl)
	local fh, fl = logarithm(zh * scale, zl * scale)
	fh, fl = mul(fh, fl, zh, zl)
	local yh, yl = mantissa(nh, nl)
	return mul(fh, fl, yh, yl)
end

--- `2^x - 1` for `x = m * 2^e` from -1 to 1, over `2^e`.
function ExtendedMath.exp2m1(negative: boolean, h: number, l: number, e: number): (number, number)
	local mh, ml = mantissa(h, l)
	mh, ml = mul(mh, ml, LN2_H, LN2_L)
	local scale = (if negative then -1 else 1) * 2 ^ math.max(e, -500)
	local yh, yl = mh * scale, ml * scale
	local fh, fl = 1, 0
	local th, tl = 1, 0
	for n = 2, 30 do
		th, tl = mul(th, tl, yh, yl)
		th, tl = div(th, tl, n, 0)
		fh, fl = add(fh, fl, th, tl)
		if math.abs(th) < 2 ^ -108 then
			break
		end
	end
	return mul(fh, fl, mh, ml)
end

return ExtendedMath
