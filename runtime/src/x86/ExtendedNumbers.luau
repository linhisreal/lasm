--!strict
local Int64 = require("../math/Int64")

local TWO_32 = 4294967296
local TOP = 0x80000000
local BIAS = 16383
local ZERO, NORMAL, DENORMAL, INFINITE, NAN, INVALID = 0, 1, 2, 3, 4, 5

-- A number is its sign, exponent and two words of mantissa; `x` is a third word below them, whose
-- lowest bit keeps whether anything was lost past it.
local Numbers = {
	TOP = TOP,
	BIAS = BIAS,
	ZERO = ZERO,
	NORMAL = NORMAL,
	DENORMAL = DENORMAL,
	INFINITE = INFINITE,
	NAN = NAN,
	INVALID = INVALID,
}

function Numbers.kind(e: number, h: number, l: number): number
	if e == 0 then
		return if h == 0 and l == 0 then ZERO else DENORMAL
	elseif h < TOP then
		return INVALID
	elseif e == 0x7FFF then
		return if h == TOP and l == 0 then INFINITE else NAN
	end
	return NORMAL
end

function Numbers.jam(h: number, l: number, x: number, n: number): (number, number, number)
	if n >= 96 then
		return 0, 0, if h ~= 0 or l ~= 0 or x ~= 0 then 1 else 0
	end
	local lost = false
	while n >= 32 do
		lost = lost or x ~= 0
		h, l, x = 0, h, l
		n -= 32
	end
	if n > 0 then
		local unit = 2 ^ n
		local up = TWO_32 / unit
		lost = lost or x % unit ~= 0
		x = (l % unit) * up + x // unit
		l = (h % unit) * up + l // unit
		h //= unit
	end
	if lost and x % 2 == 0 then
		x += 1
	end
	return h, l, x
end

function Numbers.left(h: number, l: number, x: number, n: number): (number, number, number)
	while n >= 32 do
		h, l, x = l, x, 0
		n -= 32
	end
	if n > 0 then
		local unit = 2 ^ n
		local down = TWO_32 / unit
		h = (h * unit) % TWO_32 + l // down
		l = (l * unit) % TWO_32 + x // down
		x = (x * unit) % TWO_32
	end
	return h, l, x
end

function Numbers.normal(e: number, h: number, l: number): (number, number, number)
	-- A denormal's exponent counts as 1.
	if e == 0 then
		e = 1
	end
	local n = if h ~= 0 then bit32.countlz(h) else 32 + bit32.countlz(l)
	h, l = Numbers.left(h, l, 0, n)
	return e - n, h, l
end

function Numbers.less(ah: number, al: number, bh: number, bl: number): boolean
	return ah < bh or (ah == bh and al < bl)
end

function Numbers.times(
	ea: number,
	ha: number,
	la: number,
	eb: number,
	hb: number,
	lb: number
): (number, number, number, number)
	local w0, w1, w2, w3 = Int64.mulu(la, ha, lb, hb)
	local e = ea + eb - BIAS + 1
	if w3 < TOP then
		w3, w2, w1 = Numbers.left(w3, w2, w1, 1)
		w1 += w0 // TOP
		w0 = w0 * 2 % TWO_32
		e -= 1
	end
	if w0 ~= 0 and w1 % 2 == 0 then
		w1 += 1
	end
	return e, w3, w2, w1
end

function Numbers.divide(
	ea: number,
	ha: number,
	la: number,
	eb: number,
	hb: number,
	lb: number
): (number, number, number, number)
	local e = ea - eb + BIAS
	local n1, n2, n3 = 0, la, ha
	if Numbers.less(ha, la, hb, lb) then
		e -= 1
	else
		n3, n2, n1 = Numbers.jam(ha, la, 0, 1)
	end
	local l, h, rl, rh = Int64.divu(0, n1, n2, n3, lb, hb, 64)
	local x = 0
	if rl ~= 0 or rh ~= 0 then
		local dl = rl * 2
		local dh = rh * 2 + dl // TWO_32
		dl %= TWO_32
		x = if dh == hb and dl == lb
			then TOP
			elseif Numbers.less(dh, dl, hb, lb) then 0x40000000
			else 0xC0000000
	end
	return e, h, l, x
end

function Numbers.root(h: number, l: number, x: number): (number, number, number)
	-- Two bits of the radicand come down for each bit of the root.
	local words = { h, l, x, 0 }
	local rh, rl, qh, ql = 0, 0, 0, 0
	for i = 0, 63 do
		local pair = bit32.extract(words[i // 16 + 1], 30 - i % 16 * 2, 2)
		rl = rl * 4 + pair
		rh = rh * 4 + rl // TWO_32
		rl %= TWO_32
		local tl = ql * 4 + 1
		local th = qh * 4 + tl // TWO_32
		tl %= TWO_32
		ql *= 2
		qh = qh * 2 + ql // TWO_32
		ql %= TWO_32
		if not Numbers.less(rh, rl, th, tl) then
			rl -= tl
			rh -= th
			if rl < 0 then
				rl += TWO_32
				rh -= 1
			end
			ql += 1
		end
	end
	local rest = if rh == 0 and rl == 0
		then 0
		elseif Numbers.less(qh, ql, rh, rl) then 0xC0000000
		else 0x40000000
	return qh, ql, rest
end

function Numbers.reduce(
	ha: number,
	la: number,
	hb: number,
	lb: number,
	steps: number
): (number, number, number)
	-- Gives what is left and the lowest three bits of the quotient.
	local q = 0
	for i = 0, steps do
		if i > 0 then
			la *= 2
			ha = ha * 2 + la // TWO_32
			la %= TWO_32
		end
		q = q * 2 % 8
		-- The remainder doubled may pass 2^64, so `ha` holds one bit more.
		if not Numbers.less(ha, la, hb, lb) then
			la -= lb
			ha -= hb
			if la < 0 then
				la += TWO_32
				ha -= 1
			end
			q += 1
		end
	end
	return ha, la, q
end

local function widen(
	s: number,
	e: number,
	h: number,
	l: number,
	max: number,
	bias: number
): (number, number, number, number, number)
	if e == max then
		return s, 0x7FFF, h + TOP, l, if h == 0 and l == 0 then INFINITE else NAN
	elseif e == 0 then
		if h == 0 and l == 0 then
			return s, 0, 0, 0, ZERO
		end
		e, h, l = Numbers.normal(0, h, l)
		return s, e + BIAS - bias, h, l, DENORMAL
	end
	return s, e + BIAS - bias, h + TOP, l, NORMAL
end

function Numbers.from32(w: number): (number, number, number, number, number)
	return widen(w // TOP, w // 0x800000 % 256, w % 0x800000 * 256, 0, 255, 127)
end

function Numbers.from64(lo: number, hi: number): (number, number, number, number, number)
	local h = hi % 0x100000 * 2048 + lo // 0x200000
	return widen(hi // TOP, hi // 0x100000 % 2048, h, lo % 0x200000 * 2048, 2047, 1023)
end

function Numbers.fromInt(lo: number, hi: number): (number, number, number, number)
	local s = hi // TOP
	if s == 1 then
		lo = (TWO_32 - lo) % TWO_32
		hi = (TWO_32 - hi - (if lo == 0 then 0 else 1)) % TWO_32
	end
	if lo == 0 and hi == 0 then
		return 0, 0, 0, 0
	end
	local e, h, l = Numbers.normal(BIAS + 63, hi, lo)
	return s, e, h, l
end

return Numbers
