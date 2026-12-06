--!strict
const TWO_32 = 4294967296

const function sum(a: number, b: number): (number, number)
	const s = a + b
	const v = s - a
	return s, (a - (s - v)) + (b - v)
end

const function fast(a: number, b: number): (number, number)
	const s = a + b
	return s, b - (s - a)
end

const function add(ah: number, al: number, bh: number, bl: number): (number, number)
	local s, e = sum(ah, bh)
	const t, f = sum(al, bl)
	s, e = fast(s, e + t)
	return fast(s, e + f)
end

const function product(a: number, b: number): (number, number)
	const p = a * b
	const c, d = 134217729 * a, 134217729 * b
	const ah, bh = c - (c - a), d - (d - b)
	const al, bl = a - ah, b - bh
	return p, ((ah * bh - p) + ah * bl + al * bh) + al * bl
end

const function mul(ah: number, al: number, bh: number, bl: number): (number, number)
	const p, e = product(ah, bh)
	return fast(p, e + (ah * bl + al * bh))
end

const function div(ah: number, al: number, bh: number, bl: number): (number, number)
	const q = ah / bh
	local ph, pl = mul(q, 0, bh, bl)
	local rh, rl = add(ah, al, -ph, -pl)
	const q2 = rh / bh
	ph, pl = mul(q2, 0, bh, bl)
	rh, rl = add(rh, rl, -ph, -pl)
	const h, l = fast(q, q2)
	return add(h, l, rh / bh, 0)
end

const LN2_H, LN2_L = 0.6931471805599453, 2.3190468138462996e-17
const LOG2E_H, LOG2E_L = 1.4426950408889634, 2.0355273740931033e-17
const PI_H, PI_L = 3.141592653589793, 1.2246467991473532e-16
-- An amount below what any result keeps, which still makes it inexact on the right side.
const TINY = 2 ^ -100

const function mantissa(h: number, l: number): (number, number)
	return fast(h * 2 ^ -31, l * 2 ^ -63)
end

const function alternating(xh: number, xl: number, first: number): (number, number)
	-- 1 - x²/a + x⁴/b.., with the divisors n(n+1) from `first` on.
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
const HALF_PI_H, HALF_PI_L = 0xC90FDAA22, 0x168C234C

const function reduce(h: number, l: number, e: number): (number, boolean, number, number, number)
	if e < -1 then
		const mh, ml = mantissa(h, l)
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
	const negative = rh * 2 > HALF_PI_H
	if negative then
		rl = HALF_PI_L - rl
		rh = HALF_PI_H - rh
		if rl < 0 then
			rl += TWO_32
			rh -= 1
		end
		q = (q + 1) % 4
	end
	const a, b = fast(rh * 2 ^ -35, rl * 2 ^ -67)
	return q, negative, a, b, 0
end

const function square(mh: number, ml: number, e: number): (number, number)
	const sh, sl = mul(mh, ml, mh, ml)
	const scale = 2 ^ math.max(2 * e, -1000)
	return sh * scale, sl * scale
end

const function sine(mh: number, ml: number, e: number): (number, number)
	const sh, sl = square(mh, ml, e)
	local fh, fl = alternating(sh, sl, 2)
	if fh == 1 and fl > -TINY then
		fl = -TINY
	end
	return mul(mh, ml, fh, fl)
end

const function cosine(mh: number, ml: number, e: number): (number, number)
	const sh, sl = square(mh, ml, e)
	local h, l = alternating(sh, sl, 1)
	if h == 1 and l > -TINY then
		l = -TINY
	end
	return h, l
end

export function sincos(
	h: number,
	l: number,
	e: number
): (boolean, number, number, number, boolean, number, number, number)
	const q, negative, mh, ml, scale = reduce(h, l, e)
	const sh, sl = sine(mh, ml, scale)
	const ch, cl = cosine(mh, ml, scale)
	if q % 2 == 0 then
		return (q == 2) ~= negative, sh, sl, scale, q == 2, ch, cl, 0
	end
	return q == 3, ch, cl, 0, (q == 1) ~= negative, sh, sl, scale
end

export function tan(h: number, l: number, e: number): (boolean, number, number, number)
	const sn, sh, sl, se, cn, ch, cl, ce = sincos(h, l, e)
	const th, tl = div(sh, sl, ch, cl)
	return sn ~= cn, th, tl, se - ce
end

export function atan(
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
	const steep = e > 0 or (e == 0 and (yh > xh or (yh == xh and yl > xl)))
	if steep then
		ah, al, bh, bl, e = bh, bl, ah, al, -e
	end
	local th, tl = div(ah, al, bh, bl)
	local rh, rl
	if e < -50 then
		rh, rl = th, tl - TINY
	else
		const scale = 2 ^ e
		th *= scale
		tl *= scale
		e = 0
		-- One step from the double's angle leaves an error far below the pair's.
		const c = math.atan(th)
		const ch, cl = cosine(c, 0, 0)
		const sh, sl = sine(c, 0, 0)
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
	const scale = 2 ^ math.max(e, -120)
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

export function quarters(n: number): (number, number, number)
	const h, l = mul(PI_H, PI_L, n / 4, 0)
	return h, l, 0
end

const function logarithm(zh: number, zl: number): (number, number)
	-- 2/ln 2 * (1 + z²/3 + z⁴/5..), which times z is log2((1 + z) / (1 - z)).
	const sh, sl = mul(zh, zl, zh, zl)
	local h, l = 1, 0
	local th, tl = 1, 0
	for n = 3, 45, 2 do
		th, tl = mul(th, tl, sh, sl)
		if th < 2 ^ -108 then
			break
		end
		const ph, pl = div(th, tl, n, 0)
		h, l = add(h, l, ph, pl)
	end
	h, l = mul(h, l, LOG2E_H, LOG2E_L)
	return 2 * h, 2 * l
end

export function log2(h: number, l: number, e: number, nh: number, nl: number): (number, number)
	local mh, ml = mantissa(h, l)
	if mh > 1.4142135623730951 then
		mh /= 2
		ml /= 2
		e += 1
	end
	const uh, ul = add(mh, ml, -1, 0)
	const dh, dl = add(mh, ml, 1, 0)
	const zh, zl = div(uh, ul, dh, dl)
	local fh, fl = logarithm(zh, zl)
	fh, fl = mul(fh, fl, zh, zl)
	fh, fl = add(e, 0, fh, fl)
	const yh, yl = mantissa(nh, nl)
	return mul(fh, fl, yh, yl)
end

export function log2p1(
	negative: boolean,
	h: number,
	l: number,
	e: number,
	nh: number,
	nl: number
): (number, number)
	const mh, ml = mantissa(h, l)
	const scale = (if negative then -1 else 1) * 2 ^ math.max(e, -500)
	const dh, dl = add(2, 0, mh * scale, ml * scale)
	const zh, zl = div(mh, ml, dh, dl)
	local fh, fl = logarithm(zh * scale, zl * scale)
	fh, fl = mul(fh, fl, zh, zl)
	const yh, yl = mantissa(nh, nl)
	return mul(fh, fl, yh, yl)
end

export function exp2m1(negative: boolean, h: number, l: number, e: number): (number, number)
	local mh, ml = mantissa(h, l)
	mh, ml = mul(mh, ml, LN2_H, LN2_L)
	const scale = (if negative then -1 else 1) * 2 ^ math.max(e, -500)
	const yh, yl = mh * scale, ml * scale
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
