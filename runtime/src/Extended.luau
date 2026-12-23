--!strict
-- The x87 stack: eight 80-bit floats, which the MMX registers share, with their control and status
-- words. A number is sign, exponent (biased by 16383) and the two words of its 64-bit mantissa.
local ExtendedMath = require("./ExtendedMath")
local Int64 = require("./Int64")

local TWO_32 = 4294967296
local TOP = 0x80000000
local BIAS = 16383

local IE, DE, ZE, OE, UE, PE, SF = 1, 2, 4, 8, 16, 32, 64
local C0, C1, C2, C3 = 0x100, 0x200, 0x400, 0x4000
local CODES = { "IE", "DE", "ZE", "OE", "UE", "PE" }

local ADD, MUL, SUB = 0, 1, 2

local ZERO, NORMAL, DENORMAL, INFINITE, NAN, INVALID = 0, 1, 2, 3, 4, 5

-- 1, log2 10, log2 e, pi, log10 2, ln 2 and 0: exponent and three words, the last for rounding.
local CONSTANTS = {
	{ 0x3FFF, 0x80000000, 0, 0 },
	{ 0x4000, 0xD49A784B, 0xCD1B8AFE, 0x492BF6FF },
	{ 0x3FFF, 0xB8AA3B29, 0x5C17F0BB, 0xBE87FED0 },
	{ 0x4000, 0xC90FDAA2, 0x2168C234, 0xC4C6628B },
	{ 0x3FFD, 0x9A209A84, 0xFBCFF798, 0x8F8959AC },
	{ 0x3FFE, 0xB17217F7, 0xD1CF79AB, 0xC9E3B398 },
	{ 0, 0, 0, 0 },
}

local function kind(e: number, h: number, l: number): number
	if e == 0 then
		return if h == 0 and l == 0 then ZERO else DENORMAL
	elseif h < TOP then
		return INVALID
	elseif e == 0x7FFF then
		return if h == TOP and l == 0 then INFINITE else NAN
	end
	return NORMAL
end

-- Shifts three words right, keeping whether any 1 fell off in the lowest bit.
local function jam(h: number, l: number, x: number, n: number): (number, number, number)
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

local function left(h: number, l: number, x: number, n: number): (number, number, number)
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

-- Moves the highest 1 to the top. A denormal's exponent counts as 1.
local function normal(e: number, h: number, l: number): (number, number, number)
	if e == 0 then
		e = 1
	end
	local n = if h ~= 0 then bit32.countlz(h) else 32 + bit32.countlz(l)
	h, l = left(h, l, 0, n)
	return e - n, h, l
end

local function less(ah: number, al: number, bh: number, bl: number): boolean
	return ah < bh or (ah == bh and al < bl)
end

local function new()
	local S, E, H, L = {}, {}, {}, {}
	local empty = {}
	for i = 0, 7 do
		S[i], E[i], H[i], L[i], empty[i] = 0, 0, 0, 0, true
	end
	local top, cw, sw = 0, 0x37F, 0

	local self = {}

	local function raise(flags: number)
		sw = bit32.bor(sw, flags)
		local unmasked = bit32.band(flags, bit32.bnot(cw), 0x3F)
		if unmasked ~= 0 then
			local names = {}
			for bit, code in CODES do
				if bit32.extract(unmasked, bit - 1) == 1 then
					table.insert(names, code)
				end
			end
			error(`lasm: floating-point exception: {table.concat(names, " ")}`, 0)
		end
	end

	local function condition(mask: number, bits: number)
		sw = bit32.bor(bit32.band(sw, bit32.bnot(mask)), bits)
	end

	local function indefinite(): (number, number, number, number)
		return 1, 0x7FFF, 0xC0000000, 0
	end

	local function read(i: number): (number, number, number, number)
		local r = (top + i) % 8
		if empty[r] then
			condition(C1, 0)
			raise(IE + SF)
			return indefinite()
		end
		return S[r], E[r], H[r], L[r]
	end

	local function write(i: number, s: number, e: number, h: number, l: number)
		local r = (top + i) % 8
		S[r], E[r], H[r], L[r], empty[r] = s, e, h, l, false
	end

	local function push(s: number, e: number, h: number, l: number)
		local r = (top - 1) % 8
		if not empty[r] then
			condition(C1, C1)
			raise(IE + SF)
			s, e, h, l = indefinite()
		end
		top = r
		S[r], E[r], H[r], L[r], empty[r] = s, e, h, l, false
	end

	local function up(s: number, odd: boolean, rest: number, half: number): boolean
		local mode = bit32.extract(cw, 10, 2)
		if mode == 0 then
			return rest > half or (rest == half and odd)
		end
		return rest > 0 and ((mode == 1 and s == 1) or (mode == 2 and s == 0))
	end

	-- Rounds a mantissa to `bits` places: the new words, whether it went up, past the top, inexact.
	local function round(
		s: number,
		h: number,
		l: number,
		x: number,
		bits: number
	): (number, number, boolean, boolean, boolean)
		local rest, half, unit
		if bits == 64 then
			rest, half, unit = x, TOP, 1
		elseif bits == 53 then
			rest, half, unit = (l % 2048) * TWO_32 + x, 2 ^ 42, 2048
			l -= l % 2048
		else
			local low = h % 256
			rest = (low * TWO_32 + l) * 2 + (if x ~= 0 then 1 else 0)
			half, unit = 2 ^ 40, 256
			h -= low
			l = 0
		end
		local last = if bits == 24 then h else l
		if not up(s, last // unit % 2 == 1, rest, half) then
			return h, l, false, false, rest ~= 0
		end
		if bits == 24 then
			h += unit
		else
			l += unit
			if l >= TWO_32 then
				l -= TWO_32
				h += 1
			end
		end
		if h >= TWO_32 then
			return TOP, 0, true, true, true
		end
		return h, l, true, false, true
	end

	-- Rounds and packs a result whose mantissa has its top bit set, for any exponent.
	local function pack(
		s: number,
		e: number,
		h: number,
		l: number,
		x: number,
		full: boolean?
	): (number, number, number, number)
		local control = bit32.extract(cw, 8, 2)
		local bits = if full or control == 3 then 64 elseif control == 2 then 53 else 24
		condition(C1, 0)
		local flags = 0
		local wentUp, over, inexact
		if e <= 0 then
			local _, _, _, carried = round(s, h, l, x, bits)
			local tiny = e < 0 or not carried
			h, l, x = jam(h, l, x, 1 - e)
			h, l, wentUp, over, inexact = round(s, h, l, x, bits)
			e = if h >= TOP then 1 else 0
			if tiny and (inexact or bit32.band(cw, UE) == 0) then
				flags += UE
			end
		else
			h, l, wentUp, over, inexact = round(s, h, l, x, bits)
			if over then
				e += 1
			end
			if e >= 0x7FFF then
				local mode = bit32.extract(cw, 10, 2)
				local toInfinity = mode == 0 or (mode == 1 and s == 1) or (mode == 2 and s == 0)
				e, h, l = 0x7FFF, TOP, 0
				if not toInfinity then
					e = 0x7FFE
					h = if bits == 24 then 0xFFFFFF00 else 0xFFFFFFFF
					l = if bits == 24 then 0 elseif bits == 53 then 0xFFFFF800 else 0xFFFFFFFF
				end
				condition(C1, if toInfinity then C1 else 0)
				raise(OE + PE)
				return s, e, h, l
			end
		end
		if wentUp then
			condition(C1, C1)
		end
		if inexact then
			flags += PE
		end
		if flags ~= 0 then
			raise(flags)
		end
		return s, e, h, l
	end

	local function invalid(): (number, number, number, number)
		condition(C1, 0)
		raise(IE)
		return indefinite()
	end

	-- The quiet NaN from two operands, at least one of them a NaN.
	local function pick(
		sa: number,
		ea: number,
		ha: number,
		la: number,
		sb: number,
		eb: number,
		hb: number,
		lb: number
	): (number, number, number, number)
		local a, b = kind(ea, ha, la) == NAN, kind(eb, hb, lb) == NAN
		local signalsA, signalsB = a and ha < 0xC0000000, b and hb < 0xC0000000
		condition(C1, 0)
		if signalsA or signalsB then
			raise(IE)
		end
		local first = a
		if a and b then
			if signalsA ~= signalsB then
				first = signalsB
			elseif ha == hb and la == lb then
				first = sa <= sb
			else
				first = less(hb, lb, ha, la)
			end
		end
		if first then
			return sa, ea, bit32.bor(ha, 0x40000000), la
		end
		return sb, eb, bit32.bor(hb, 0x40000000), lb
	end

	local function plus(
		sa: number,
		ea: number,
		ha: number,
		la: number,
		sb: number,
		eb: number,
		hb: number,
		lb: number
	): (number, number, number, number)
		if ea < eb or (ea == eb and less(ha, la, hb, lb)) then
			sa, ea, ha, la, sb, eb, hb, lb = sb, eb, hb, lb, sa, ea, ha, la
		end
		local x = 0
		hb, lb, x = jam(hb, lb, 0, ea - eb)
		if sa == sb then
			local l = la + lb
			local h = ha + hb + l // TWO_32
			l %= TWO_32
			if h >= TWO_32 then
				x = (l % 2) * TOP + x // 2 + (if x % 2 == 1 and x // 2 % 2 == 0 then 1 else 0)
				l = (h % 2) * TOP + l // 2
				h //= 2
				ea += 1
			end
			return pack(sa, ea, h, l, x)
		end
		x = -x
		local l = la - lb
		if x < 0 then
			x += TWO_32
			l -= 1
		end
		local h = ha - hb
		if l < 0 then
			l += TWO_32
			h -= 1
		end
		if h == 0 and l == 0 and x == 0 then
			condition(C1, 0)
			return if bit32.extract(cw, 10, 2) == 1 then 1 else 0, 0, 0, 0
		end
		local n = if h ~= 0
			then bit32.countlz(h)
			elseif l ~= 0 then 32 + bit32.countlz(l)
			else 64 + bit32.countlz(x)
		h, l, x = left(h, l, x, n)
		return pack(sa, ea - n, h, l, x)
	end

	local function times(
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
			w3, w2, w1 = left(w3, w2, w1, 1)
			w1 += w0 // TOP
			w0 = w0 * 2 % TWO_32
			e -= 1
		end
		if w0 ~= 0 and w1 % 2 == 0 then
			w1 += 1
		end
		return e, w3, w2, w1
	end

	local function over(
		ea: number,
		ha: number,
		la: number,
		eb: number,
		hb: number,
		lb: number
	): (number, number, number, number)
		local e = ea - eb + BIAS
		local n1, n2, n3 = 0, la, ha
		if less(ha, la, hb, lb) then
			e -= 1
		else
			n3, n2, n1 = jam(ha, la, 0, 1)
		end
		local l, h, rl, rh = Int64.divu(0, n1, n2, n3, lb, hb, 64)
		local x = 0
		if rl ~= 0 or rh ~= 0 then
			local dl = rl * 2
			local dh = rh * 2 + dl // TWO_32
			dl %= TWO_32
			x = if dh == hb and dl == lb
				then TOP
				elseif less(dh, dl, hb, lb) then 0x40000000
				else 0xC0000000
		end
		return e, h, l, x
	end

	local function arithmetic(
		op: number,
		sa: number,
		ea: number,
		ha: number,
		la: number,
		sb: number,
		eb: number,
		hb: number,
		lb: number,
		forced: boolean?
	): (number, number, number, number)
		local a, b = kind(ea, ha, la), kind(eb, hb, lb)
		if a == INVALID or b == INVALID then
			return invalid()
		elseif a == NAN or b == NAN then
			return pick(sa, ea, ha, la, sb, eb, hb, lb)
		end
		if op == SUB then
			sb = 1 - sb
			op = ADD
		end
		local s = if sa == sb then 0 else 1
		-- Only a division by zero comes before the denormal operand.
		local denormal = forced or a == DENORMAL or b == DENORMAL
		if op == ADD then
			if a == INFINITE and b == INFINITE and sa ~= sb then
				return invalid()
			end
		elseif op == MUL then
			if (a == INFINITE and b == ZERO) or (a == ZERO and b == INFINITE) then
				return invalid()
			end
		elseif a == b and (a == ZERO or a == INFINITE) then
			return invalid()
		elseif b == ZERO and a ~= INFINITE then
			condition(C1, 0)
			raise(ZE)
			return s, 0x7FFF, TOP, 0
		end
		condition(C1, 0)
		if denormal then
			raise(DE)
		end
		if op == ADD then
			if a == INFINITE then
				return sa, ea, ha, la
			elseif b == INFINITE then
				return sb, eb, hb, lb
			elseif a == ZERO and b == ZERO then
				local down = bit32.extract(cw, 10, 2) == 1
				return if sa == sb then sa elseif down then 1 else 0, 0, 0, 0
			end
			if a == ZERO then
				eb, hb, lb = normal(eb, hb, lb)
				return pack(sb, eb, hb, lb, 0)
			end
			ea, ha, la = normal(ea, ha, la)
			if b == ZERO then
				return pack(sa, ea, ha, la, 0)
			end
			eb, hb, lb = normal(eb, hb, lb)
			return plus(sa, ea, ha, la, sb, eb, hb, lb)
		end
		if a == INFINITE or (op == MUL and b == INFINITE) then
			return s, 0x7FFF, TOP, 0
		elseif a == ZERO or b == ZERO or b == INFINITE then
			return s, 0, 0, 0
		end
		ea, ha, la = normal(ea, ha, la)
		eb, hb, lb = normal(eb, hb, lb)
		local e, h, l, x
		if op == MUL then
			e, h, l, x = times(ea, ha, la, eb, hb, lb)
		else
			e, h, l, x = over(ea, ha, la, eb, hb, lb)
		end
		return pack(s, e, h, l, x)
	end

	-- Of an f32 or f64 in memory: its fields, with a denormal made normal.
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
			e, h, l = normal(0, h, l)
			return s, e + BIAS - bias, h, l, DENORMAL
		end
		return s, e + BIAS - bias, h + TOP, l, NORMAL
	end

	local function from32(w: number): (number, number, number, number, number)
		return widen(w // TOP, w // 0x800000 % 256, w % 0x800000 * 256, 0, 255, 127)
	end

	local function from64(lo: number, hi: number): (number, number, number, number, number)
		local h = hi % 0x100000 * 2048 + lo // 0x200000
		return widen(hi // TOP, hi // 0x100000 % 2048, h, lo % 0x200000 * 2048, 2047, 1023)
	end

	local function fromInt(lo: number, hi: number): (number, number, number, number)
		local s = hi // TOP
		if s == 1 then
			lo = (TWO_32 - lo) % TWO_32
			hi = (TWO_32 - hi - (if lo == 0 then 0 else 1)) % TWO_32
		end
		if lo == 0 and hi == 0 then
			return 0, 0, 0, 0
		end
		local e, h, l = normal(BIAS + 63, hi, lo)
		return s, e, h, l
	end

	local function load(s: number, e: number, h: number, l: number, class: number)
		condition(C1, 0)
		if class == DENORMAL then
			raise(DE)
		elseif class == NAN and h < 0xC0000000 then
			raise(IE)
			h += 0x40000000
		end
		push(s, e, h, l)
	end

	function self.ld32(w: number)
		load(from32(w))
	end

	function self.ld64(lo: number, hi: number)
		load(from64(lo, hi))
	end

	function self.ld80(lo: number, hi: number, se: number)
		condition(C1, 0)
		push(se // 0x8000, se % 0x8000, hi, lo)
	end

	function self.ldint(lo: number, hi: number)
		condition(C1, 0)
		push(fromInt(lo, hi))
	end

	-- Ten bytes of two digits each, the sign in the last.
	function self.ldbcd(a: number, b: number, c: number)
		local lo, hi = 0, 0
		for _, word in { bit32.band(c, 0xFF), b, a } do
			for at = 28, 0, -4 do
				lo = lo * 10 + bit32.extract(word, at, 4)
				hi = (hi * 10 + lo // TWO_32) % TWO_32
				lo %= TWO_32
			end
		end
		condition(C1, 0)
		local _, e, h, l = fromInt(lo, hi)
		push(bit32.extract(c, 15), e, h, l)
	end

	function self.ldconst(n: number)
		local e, h, l, x = table.unpack(CONSTANTS[n + 1])
		condition(C1, 0)
		if x ~= 0 and up(0, l % 2 == 1, x, TOP) then
			l += 1
		end
		push(0, e, h, l)
	end

	function self.dup(i: number)
		condition(C1, 0)
		push(read(i))
	end

	-- Rounds to an f32 or f64: sign, exponent field and the mantissa's words, its top bit cut off.
	local function narrow(bits: number, max: number, bias: number): (number, number, number, number)
		local s, e, h, l = read(0)
		local class = kind(e, h, l)
		if class == INVALID then
			raise(IE)
			return 1, max, 0x40000000, 0
		elseif class == NAN then
			condition(C1, 0)
			if h < 0xC0000000 then
				raise(IE)
			end
			return s, max, bit32.bor(h, 0x40000000) - TOP, l
		elseif class == INFINITE or class == ZERO then
			condition(C1, 0)
			return s, if class == ZERO then 0 else max, 0, 0
		end
		condition(C1, 0)
		e, h, l = normal(e, h, l)
		e += bias - BIAS
		local x, flags = 0, 0
		local wentUp, carried, inexact
		if e <= 0 then
			carried = select(4, round(s, h, l, 0, bits))
			local tiny = e < 0 or not carried
			h, l, x = jam(h, l, 0, 1 - e)
			h, l, wentUp, _, inexact = round(s, h, l, x, bits)
			e = if h >= TOP then 1 else 0
			if tiny and (inexact or bit32.band(cw, UE) == 0) then
				flags = UE
			end
		else
			h, l, wentUp, carried, inexact = round(s, h, l, 0, bits)
			if carried then
				e += 1
			end
			if e >= max then
				local mode = bit32.extract(cw, 10, 2)
				local toInfinity = mode == 0 or (mode == 1 and s == 1) or (mode == 2 and s == 0)
				condition(C1, if toInfinity then C1 else 0)
				raise(OE + PE)
				if toInfinity then
					return s, max, 0, 0
				end
				return s, max - 1, 0x7FFFFFFF, 0xFFFFFFFF
			end
		end
		if wentUp then
			condition(C1, C1)
		end
		if inexact then
			flags += PE
		end
		if flags ~= 0 then
			raise(flags)
		end
		return s, e, h % TOP, l
	end

	function self.st32(): number
		local s, e, h = narrow(24, 255, 127)
		return s * TOP + e * 0x800000 + h // 256
	end

	function self.st64(): (number, number)
		local s, e, h, l = narrow(53, 2047, 1023)
		return (h % 2048) * 0x200000 + l // 2048, s * TOP + e * 0x100000 + h // 2048
	end

	function self.st80(): (number, number, number)
		condition(C1, 0)
		local s, e, h, l = read(0)
		return l, h, s * 0x8000 + e
	end

	-- The magnitude of st(0) rounded to an integer, or nil past 64 bits; no flags yet.
	local function whole(truncate: boolean): (number, number?, number, boolean, boolean)
		local s, e, h, l = read(0)
		local class = kind(e, h, l)
		if class == ZERO then
			return s, 0, 0, false, false
		elseif class ~= NORMAL and class ~= DENORMAL then
			return s, nil, 0, false, false
		end
		e, h, l = normal(e, h, l)
		if e > BIAS + 63 then
			return s, nil, 0, false, false
		end
		local x
		h, l, x = jam(h, l, 0, BIAS + 63 - e)
		if not truncate and up(s, l % 2 == 1, x, TOP) then
			l += 1
			if l == TWO_32 then
				l = 0
				h += 1
			end
			return s, h, l, x ~= 0, true
		end
		return s, h, l, x ~= 0, false
	end

	local function rounded(inexact: boolean, wentUp: boolean)
		condition(C1, if wentUp then C1 else 0)
		if inexact then
			raise(PE)
		end
	end

	function self.stint(bits: number, truncate: number): (number, number)
		local s, h, l, inexact, wentUp = whole(truncate ~= 0)
		local limit = 2 ^ (bits - 1)
		local fits = h ~= nil
		if fits and bits == 64 then
			fits = (h :: number) < TOP or (s == 1 and h == TOP and l == 0)
		elseif fits then
			fits = h == 0 and (l < limit or (s == 1 and l == limit))
		end
		if not fits then
			condition(C1, 0)
			raise(IE)
			if bits == 64 then
				return 0, TOP
			end
			return TWO_32 - limit, 0xFFFFFFFF
		end
		rounded(inexact, wentUp)
		if s == 0 then
			return l, h :: number
		end
		local lo = (TWO_32 - l) % TWO_32
		return lo, (TWO_32 - (h :: number) - (if lo == 0 then 0 else 1)) % TWO_32
	end

	function self.stbcd(): (number, number, number)
		local s, h, l, inexact, wentUp = whole(false)
		-- 10^18
		if not h or not less(h, l, 0x0DE0B6B3, 0xA7640000) then
			condition(C1, 0)
			raise(IE)
			return 0, 0xC0000000, 0xFFFF
		end
		rounded(inexact, wentUp)
		local q, _, r = Int64.divu(l, h, 0, 0, 1000000000, 0, 64)
		local out = { 0, 0, 0 }
		for i = 0, 17 do
			local digit
			if i < 9 then
				digit = r % 10
				r //= 10
			else
				digit = q % 10
				q //= 10
			end
			out[i // 8 + 1] += digit * 16 ^ (i % 8)
		end
		return out[1], out[2], out[3] + s * 0x8000
	end

	function self.pop()
		empty[top] = true
		top = (top + 1) % 8
	end

	function self.copy(i: number)
		condition(C1, 0)
		write(i, read(0))
	end

	function self.exchange(i: number)
		condition(C1, 0)
		local sa, ea, ha, la = read(0)
		local sb, eb, hb, lb = read(i)
		write(0, sb, eb, hb, lb)
		write(i, sa, ea, ha, la)
	end

	function self.free(i: number)
		empty[(top + i) % 8] = true
	end

	function self.step(by: number)
		condition(C1, 0)
		top = (top + by) % 8
	end

	function self.cmov(i: number, when: number)
		local s, e, h, l = read(i)
		local r = top
		if empty[r] then
			raise(IE + SF)
			s, e, h, l = indefinite()
			write(0, s, e, h, l)
		elseif when ~= 0 then
			write(0, s, e, h, l)
		end
	end

	--- st(dst) = st(a) op st(b), with `op` 0 to 3 for add, mul, sub and div.
	function self.arith(op: number, dst: number, a: number, b: number)
		local sa, ea, ha, la = read(a)
		local sb, eb, hb, lb = read(b)
		if empty[(top + a) % 8] or empty[(top + b) % 8] then
			write(dst, indefinite())
			return
		end
		write(dst, arithmetic(op, sa, ea, ha, la, sb, eb, hb, lb))
	end

	local function with(
		op: number,
		reverse: number,
		s: number,
		e: number,
		h: number,
		l: number,
		class: number?
	)
		local sa, ea, ha, la = read(0)
		if empty[top] then
			write(0, indefinite())
			return
		end
		if reverse ~= 0 then
			sa, ea, ha, la, s, e, h, l = s, e, h, l, sa, ea, ha, la
		end
		write(0, arithmetic(op, sa, ea, ha, la, s, e, h, l, class == DENORMAL))
	end

	--- st(0) = st(0) op a value from memory, or the other way around.
	function self.arith32(op: number, reverse: number, w: number)
		with(op, reverse, from32(w))
	end

	function self.arith64(op: number, reverse: number, lo: number, hi: number)
		with(op, reverse, from64(lo, hi))
	end

	function self.arithint(op: number, reverse: number, lo: number, hi: number)
		with(op, reverse, fromInt(lo, hi))
	end

	-- 0 greater, 1 less, 2 equal, 3 unordered.
	local function order(
		quiet: boolean,
		sa: number,
		ea: number,
		ha: number,
		la: number,
		sb: number,
		eb: number,
		hb: number,
		lb: number
	): number
		local a, b = kind(ea, ha, la), kind(eb, hb, lb)
		condition(C1, 0)
		if a >= NAN or b >= NAN then
			local signals = a == INVALID
				or b == INVALID
				or (a == NAN and ha < 0xC0000000)
				or (b == NAN and hb < 0xC0000000)
			if signals or not quiet then
				raise(IE)
			end
			return 3
		end
		if a == DENORMAL or b == DENORMAL then
			raise(DE)
		end
		if a == ZERO and b == ZERO then
			return 2
		elseif sa ~= sb then
			return sa
		end
		if ea == eb and ha == hb and la == lb then
			return 2
		end
		-- A pseudo-denormal is worth as much as the normal number after it.
		local xa, xb = math.max(ea, 1), math.max(eb, 1)
		if xa == xb and ha == hb and la == lb then
			return 2
		end
		local smaller = xa < xb or (xa == xb and less(ha, la, hb, lb))
		return if smaller == (sa == 0) then 1 else 0
	end

	local FLAGS = { 0, C0, C3, C0 + C2 + C3 }

	function self.order(quiet: number, i: number): number
		local sa, ea, ha, la = read(0)
		local sb, eb, hb, lb = read(i)
		if empty[top] or empty[(top + i) % 8] then
			return 3
		end
		return order(quiet ~= 0, sa, ea, ha, la, sb, eb, hb, lb)
	end

	function self.compare(quiet: number, i: number)
		condition(C0 + C2 + C3, FLAGS[self.order(quiet, i) + 1])
	end

	local function against(s: number, e: number, h: number, l: number, class: number?)
		local sa, ea, ha, la = read(0)
		local code = if empty[top] then 3 else order(false, sa, ea, ha, la, s, e, h, l)
		if class == DENORMAL and code ~= 3 then
			raise(DE)
		end
		condition(C0 + C2 + C3, FLAGS[code + 1])
	end

	function self.compare32(w: number)
		against(from32(w))
	end

	function self.compare64(lo: number, hi: number)
		against(from64(lo, hi))
	end

	function self.compareint(lo: number, hi: number)
		against(fromInt(lo, hi))
	end

	function self.test()
		against(0, 0, 0, 0)
	end

	function self.examine()
		local s, e, h, l = S[top], E[top], H[top], L[top]
		local class = kind(e, h, l)
		local bits = if empty[top]
			then C3 + C0
			elseif class == ZERO then C3
			elseif class == NORMAL then C2
			elseif class == DENORMAL then C3 + C2
			elseif class == INFINITE then C2 + C0
			elseif class == NAN then C0
			else 0
		condition(C0 + C1 + C2 + C3, bits + s * C1)
	end

	function self.negate()
		local s, e, h, l = read(0)
		condition(C1, 0)
		write(0, if empty[top] then s else 1 - s, e, h, l)
	end

	function self.abs()
		local s, e, h, l = read(0)
		condition(C1, 0)
		write(0, if empty[top] then s else 0, e, h, l)
	end

	-- st(0) for an instruction with one operand; nil once a special value has been dealt with.
	local function operand(i: number): (number?, number, number, number, number)
		local s, e, h, l = read(i)
		if empty[(top + i) % 8] then
			write(0, indefinite())
			return nil, 0, 0, 0, 0
		end
		local class = kind(e, h, l)
		if class == INVALID then
			write(0, invalid())
			return nil, 0, 0, 0, 0
		elseif class == NAN then
			write(0, pick(s, e, h, l, 0, 0, 0, 0))
			return nil, 0, 0, 0, 0
		end
		condition(C1, 0)
		return class, s, e, h, l
	end

	function self.sqrt()
		local class, s, e, h, l = operand(0)
		if not class or class == ZERO then
			return
		elseif s == 1 then
			write(0, invalid())
			return
		elseif class == INFINITE then
			return
		elseif class == DENORMAL then
			raise(DE)
		end
		e, h, l = normal(e, h, l)
		local power = e - BIAS
		if power % 2 == 0 then
			h, l, class = jam(h, l, 0, 1)
		else
			class = 0
			power -= 1
		end
		-- Two bits of the radicand come down for each bit of the root.
		local words = { h, l, class :: number, 0 }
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
			if not less(rh, rl, th, tl) then
				rl -= tl
				rh -= th
				if rl < 0 then
					rl += TWO_32
					rh -= 1
				end
				ql += 1
			end
		end
		local x = if rh == 0 and rl == 0
			then 0
			elseif less(qh, ql, rh, rl) then 0xC0000000
			else 0x40000000
		write(0, pack(0, power / 2 + BIAS, qh, ql, x))
	end

	function self.integral()
		local class, s, e, h, l = operand(0)
		if not class or class == ZERO or class == INFINITE then
			return
		elseif class == DENORMAL then
			raise(DE)
		end
		if e >= BIAS + 63 then
			return
		end
		local _, high, low, inexact, wentUp = whole(false)
		rounded(inexact, wentUp)
		if high == 0 and low == 0 then
			write(0, s, 0, 0, 0)
			return
		end
		e, h, l = normal(BIAS + 63, high :: number, low)
		write(0, s, e, h, l)
	end

	-- Packs a positive pair of doubles times 2^e.
	local function settle(s: number, a: number, b: number, e: number, partial: boolean?)
		local _, n = math.frexp(a)
		local unit = 2 ^ (32 - n)
		a *= unit
		b *= unit * TWO_32
		local h = a // 1
		local below = b // 1
		local l = (a - h) * TWO_32 + below
		local x = (b - below) * TWO_32 // 1
		h += l // TWO_32
		l %= TWO_32
		if h < TOP then
			h, l, x = left(h, l, x, 1)
			n -= 1
		elseif h >= TWO_32 then
			h, l, x = TOP, 0, 0
			n += 1
		end
		if x % 2 == 0 then
			x += 1
		end
		return pack(s, e + n - 1 + BIAS, h, l, x, not partial)
	end

	-- st(0) for sine and the like, which leave too large a one alone and say so in C2.
	local function angle(): (number?, number, number, number, number)
		condition(C2, 0)
		local class, s, e, h, l = operand(0)
		if class == INFINITE then
			write(0, invalid())
			return nil, 0, 0, 0, 0
		elseif class == NORMAL and e >= BIAS + 63 then
			condition(C2, C2)
			return nil, 0, 0, 0, 0
		elseif class == DENORMAL then
			raise(DE)
		end
		if class and class ~= ZERO then
			e, h, l = normal(e, h, l)
		end
		return class, s, e - BIAS, h, l
	end

	local function sign(s: number, flip: boolean): number
		return if flip then 1 - s else s
	end

	function self.sin()
		local class, s, e, h, l = angle()
		if class and class ~= ZERO then
			local flip, a, b, scale = ExtendedMath.sincos(h, l, e)
			write(0, settle(sign(s, flip), a, b, scale))
		end
	end

	function self.cos()
		local class, _, e, h, l = angle()
		if class == ZERO then
			write(0, 0, BIAS, TOP, 0)
		elseif class then
			local _, _, _, _, flip, a, b, scale = ExtendedMath.sincos(h, l, e)
			write(0, settle(sign(0, flip), a, b, scale))
		end
	end

	-- What a second result pushes when the first is a NaN, or 1 for the tangent.
	local function again(one: boolean)
		if bit32.band(sw, C2) == 0 then
			if one and kind(E[top], H[top], L[top]) ~= NAN then
				push(0, BIAS, TOP, 0)
			else
				push(S[top], E[top], H[top], L[top])
			end
		end
	end

	function self.sincos()
		local class, s, e, h, l = angle()
		if not class then
			again(false)
		elseif class == ZERO then
			push(0, BIAS, TOP, 0)
		else
			local sf, sa, sb, se, cf, ca, cb, ce = ExtendedMath.sincos(h, l, e)
			write(0, settle(sign(s, sf), sa, sb, se))
			push(settle(sign(0, cf), ca, cb, ce))
		end
	end

	function self.tan()
		local class, s, e, h, l = angle()
		if class and class ~= ZERO then
			local flip, a, b, scale = ExtendedMath.tan(h, l, e)
			write(0, settle(sign(s, flip), a, b, scale))
		end
		again(true)
	end

	-- The operands of an instruction that pops st(0) and leaves its result in st(1), or nil after
	-- a NaN: classes, then st(1) and st(0).
	local function two(): (
		number?,
		number,
		number,
		number,
		number,
		number,
		number,
		number,
		number,
		number
	)
		local sy, ey, hy, ly = read(1)
		local sx, ex, hx, lx = read(0)
		local missing = empty[top] or empty[(top + 1) % 8]
		local y, x = kind(ey, hy, ly), kind(ex, hx, lx)
		if missing or y >= NAN or x >= NAN then
			self.pop()
			if missing then
				write(0, indefinite())
			elseif y == INVALID or x == INVALID then
				write(0, invalid())
			else
				write(0, pick(sx, ex, hx, lx, sy, ey, hy, ly))
			end
			return nil, 0, 0, 0, 0, 0, 0, 0, 0, 0
		end
		condition(C1, 0)
		return y, x, sy, ey, hy, ly, sx, ex, hx, lx
	end

	local function finish(s: number, e: number, h: number, l: number)
		self.pop()
		write(0, s, e, h, l)
	end

	function self.atan()
		local y, x, sy, ey, hy, ly, sx, ex, hx, lx = two()
		if not y then
			return
		end
		if y == DENORMAL or x == DENORMAL then
			raise(DE)
		end
		if y == ZERO or (x == INFINITE and y ~= INFINITE) then
			if sx == 0 then
				finish(sy, 0, 0, 0)
			else
				finish(settle(sy, ExtendedMath.quarters(4)))
			end
		elseif y == INFINITE or x == ZERO then
			local n = if x ~= INFINITE then 2 elseif sx == 0 then 1 else 3
			finish(settle(sy, ExtendedMath.quarters(n)))
		else
			ey, hy, ly = normal(ey, hy, ly)
			ex, hx, lx = normal(ex, hx, lx)
			-- A quotient of equal mantissas is exact, and so is its tiny angle.
			local a, b, e = ExtendedMath.atan(hy, ly, ey, hx, lx, ex, sx == 1)
			finish(settle(sy, a, b, e))
		end
	end

	function self.log2()
		local y, x, sy, ey, hy, ly, sx, ex, hx, lx = two()
		if not y then
			return
		end
		if sx == 1 and x ~= ZERO then
			finish(invalid())
			return
		elseif x == ZERO then
			if y == ZERO then
				finish(invalid())
			elseif y == INFINITE then
				finish(1 - sy, 0x7FFF, TOP, 0)
			else
				raise(ZE)
				finish(1 - sy, 0x7FFF, TOP, 0)
			end
			return
		end
		local one = x == NORMAL and ex == BIAS and hx == TOP and lx == 0
		if (one and y == INFINITE) or (x == INFINITE and y == ZERO) then
			finish(invalid())
			return
		end
		if y == DENORMAL or x == DENORMAL then
			raise(DE)
		end
		local below = ex < BIAS
		if y == INFINITE or x == INFINITE then
			finish(if below then 1 - sy else sy, 0x7FFF, TOP, 0)
			return
		elseif y == ZERO or one then
			finish(if below then 1 - sy else sy, 0, 0, 0)
			return
		end
		ex, hx, lx = normal(ex, hx, lx)
		ey, hy, ly = normal(ey, hy, ly)
		if hx == TOP and lx == 0 then
			-- A power of two has an exact logarithm.
			local s, e, h, l = fromInt((ex - BIAS) % TWO_32, if below then 0xFFFFFFFF else 0)
			local re, rh, rl, rx = times(e, h, l, ey, hy, ly)
			-- The processor reports it as inexact all the same.
			finish(pack(if s == sy then 0 else 1, re, rh, rl, bit32.bor(rx, 1), true))
			return
		end
		local a, b = ExtendedMath.log2(hx, lx, ex - BIAS, hy, ly)
		if a < 0 then
			a, b, sy = -a, -b, 1 - sy
		end
		finish(settle(sy, a, b, ey - BIAS))
	end

	function self.log2p1()
		local y, x, sy, ey, hy, ly, sx, ex, hx, lx = two()
		if not y then
			return
		end
		if (x == ZERO and y == INFINITE) or (x == INFINITE and (y == ZERO or sx == 1)) then
			finish(invalid())
			return
		end
		if y == DENORMAL or x == DENORMAL then
			raise(DE)
		end
		local s = if sx == sy then 0 else 1
		if y == INFINITE or x == INFINITE then
			finish(s, 0x7FFF, TOP, 0)
			return
		elseif y == ZERO or x == ZERO then
			finish(s, 0, 0, 0)
			return
		end
		ex, hx, lx = normal(ex, hx, lx)
		ey, hy, ly = normal(ey, hy, ly)
		if ex >= BIAS then
			-- Past the range the processor promises anything for.
			if sx == 1 then
				raise(PE)
				finish(sx, ex, hx, lx)
				return
			end
			local re, rh, rl = hx, hx, lx
			local moved = ex - BIAS
			local oh, ol, ox = jam(TOP, 0, 0, moved)
			rl += ol
			rh += oh + rl // TWO_32
			rl %= TWO_32
			re = moved
			if rh >= TWO_32 then
				rh, rl, ox = jam(rh, rl, ox, 1)
				re += 1
			end
			local a, b = ExtendedMath.log2(rh, rl, re, hy, ly)
			finish(settle(s, a, b, ey - BIAS))
			return
		end
		local a, b = ExtendedMath.log2p1(sx == 1, hx, lx, ex - BIAS, hy, ly)
		finish(settle(s, a, b, ey - BIAS + ex - BIAS))
	end

	function self.exp2m1()
		local class, s, e, h, l = operand(0)
		if not class or class == ZERO then
			return
		elseif class == INFINITE then
			if s == 1 then
				write(0, 1, BIAS, TOP, 0)
			end
			return
		elseif class == DENORMAL then
			raise(DE)
		end
		e, h, l = normal(e, h, l)
		if e == BIAS and h == TOP and l == 0 then
			raise(PE)
			write(0, s, BIAS - s, TOP, 0)
			return
		elseif e >= BIAS then
			-- Out of range, which leaves the operand as it was.
			raise(PE)
			return
		end
		local a, b = ExtendedMath.exp2m1(s == 1, h, l, e - BIAS)
		write(0, settle(s, a, b, e - BIAS))
	end

	function self.scale()
		local sa, ea, ha, la = read(0)
		local sb, eb, hb, lb = read(1)
		if empty[top] or empty[(top + 1) % 8] then
			write(0, indefinite())
			return
		end
		local a, b = kind(ea, ha, la), kind(eb, hb, lb)
		if a == INVALID or b == INVALID then
			write(0, invalid())
			return
		elseif a == NAN or b == NAN then
			write(0, pick(sa, ea, ha, la, sb, eb, hb, lb))
			return
		end
		condition(C1, 0)
		if b == INFINITE then
			if (a == INFINITE and sb == 1) or (a == ZERO and sb == 0) then
				write(0, invalid())
			else
				if a == DENORMAL then
					raise(DE)
				end
				write(0, sa, if sb == 0 then 0x7FFF else 0, if sb == 0 then TOP else 0, 0)
			end
			return
		end
		if a == DENORMAL or b == DENORMAL then
			raise(DE)
		end
		if a == ZERO or a == INFINITE then
			return
		end
		local by = 0
		if b == NORMAL and eb >= BIAS then
			by = if eb >= BIAS + 17 then 0x20000 else hb // 2 ^ (31 - (eb - BIAS))
		end
		ea, ha, la = normal(ea, ha, la)
		write(0, pack(sa, ea + (if sb == 1 then -by else by), ha, la, 0, true))
	end

	function self.extract()
		local class, s, e, h, l = operand(0)
		if not class then
			push(S[top], E[top], H[top], L[top])
			return
		elseif class == INFINITE then
			write(0, 0, 0x7FFF, TOP, 0)
			push(s, 0x7FFF, TOP, 0)
			return
		elseif class == ZERO then
			raise(ZE)
			write(0, 1, 0x7FFF, TOP, 0)
			push(s, 0, 0, 0)
			return
		elseif class == DENORMAL then
			raise(DE)
		end
		e, h, l = normal(e, h, l)
		local power = e - BIAS
		write(0, fromInt(power % TWO_32, if power < 0 then 0xFFFFFFFF else 0))
		push(s, BIAS, h, l)
	end

	-- The remainder of st(0) / st(1), 63 bits of quotient at most in one go.
	local function remainder(nearest: boolean)
		local sa, ea, ha, la = read(0)
		local sb, eb, hb, lb = read(1)
		if empty[top] or empty[(top + 1) % 8] then
			write(0, indefinite())
			return
		end
		local a, b = kind(ea, ha, la), kind(eb, hb, lb)
		condition(C0 + C1 + C2 + C3, 0)
		local lost = a == INVALID or b == INVALID
		if lost or (a ~= NAN and b ~= NAN and (a == INFINITE or b == ZERO)) then
			write(0, invalid())
			return
		elseif a == NAN or b == NAN then
			write(0, pick(sa, ea, ha, la, sb, eb, hb, lb))
			return
		end
		if a == DENORMAL or b == DENORMAL then
			raise(DE)
		end
		if a == ZERO or b == INFINITE then
			write(0, sa, if a == DENORMAL and ha >= TOP then 1 else ea, ha, la)
			return
		end
		ea, ha, la = normal(ea, ha, la)
		eb, hb, lb = normal(eb, hb, lb)
		local gap = ea - eb
		local steps = gap
		if gap >= 64 then
			steps = gap % 32 + 32
			condition(C2, C2)
		end
		local q = 0
		-- A borrow bit beyond the two words: the remainder doubled may pass 2^64.
		if gap >= 0 then
			for i = 0, steps do
				if i > 0 then
					la *= 2
					ha = ha * 2 + la // TWO_32
					la %= TWO_32
				end
				q = q * 2 % 8
				if not less(ha, la, hb, lb) then
					la -= lb
					ha -= hb
					if la < 0 then
						la += TWO_32
						ha -= 1
					end
					q += 1
				end
			end
			ea -= steps
		end
		if gap < 64 then
			if nearest and gap >= -1 then
				-- Twice the remainder against the divisor.
				local tl = la * 2
				local th = ha * 2 + tl // TWO_32
				tl %= TWO_32
				if gap == -1 then
					th, tl = ha, la
				end
				if less(hb, lb, th, tl) or (th == hb and tl == lb and q % 2 == 1) then
					if gap == -1 then
						tl, th = lb * 2, hb * 2 + lb * 2 // TWO_32
						tl %= TWO_32
						la = tl - la
						ha = th - ha
					else
						la = lb - la
						ha = hb - ha
					end
					if la < 0 then
						la += TWO_32
						ha -= 1
					end
					sa = 1 - sa
					q = (q + 1) % 8
				end
			end
			condition(
				C0 + C1 + C3,
				(if q >= 4 then C0 else 0)
					+ (if q // 2 % 2 == 1 then C3 else 0)
					+ (if q % 2 == 1 then C1 else 0)
			)
		end
		if ha == 0 and la == 0 then
			write(0, sa, 0, 0, 0)
			return
		end
		local kept = bit32.band(sw, C1)
		local n = if ha ~= 0 then bit32.countlz(ha) else 32 + bit32.countlz(la)
		ha, la = left(ha, la, 0, n)
		write(0, pack(sa, ea - n, ha, la, 0, true))
		condition(C1, kept)
	end

	function self.prem()
		remainder(false)
	end

	function self.prem1()
		remainder(true)
	end

	function self.control(): number
		return cw
	end

	function self.setcontrol(word: number)
		cw = bit32.bor(bit32.band(word, 0x1F3F), 0x40)
	end

	function self.status(): number
		return bit32.bor(bit32.band(sw, 0xC7FF), top * 0x800)
	end

	function self.clear()
		sw = bit32.band(sw, 0x7F00)
	end

	function self.init()
		cw, sw, top = 0x37F, 0, 0
		for i = 0, 7 do
			empty[i] = true
		end
	end

	--- Raises what an earlier instruction left pending and the control word now lets through.
	function self.wait()
		raise(bit32.band(sw, 0x3F))
	end

	--- Two bits for each register: 0 valid, 1 zero, 2 special, 3 empty.
	function self.tags(): number
		local word = 0
		for r = 0, 7 do
			local class = kind(E[r], H[r], L[r])
			local tag = if empty[r]
				then 3
				elseif class == ZERO then 1
				elseif class == NORMAL then 0
				else 2
			word += tag * 4 ^ r
		end
		return word
	end

	--- One bit for each register in use.
	function self.used(): number
		local byte = 0
		for r = 0, 7 do
			byte += if empty[r] then 0 else 2 ^ r
		end
		return byte
	end

	--- Masks every exception, as saving the environment does.
	function self.mask()
		cw = bit32.bor(cw, 0x3F)
	end

	--- Loads the control, status and tag words, the last as `used` gives it if `short`.
	function self.settags(control: number, status: number, tags: number, short: number)
		self.setcontrol(control)
		sw = bit32.band(status, 0x477F)
		top = bit32.extract(status, 11, 3)
		for r = 0, 7 do
			empty[r] = if short ~= 0
				then bit32.extract(tags, r) == 0
				else bit32.extract(tags, 2 * r, 2) == 3
		end
	end

	--- One register as it is, by its place on the stack.
	function self.raw(i: number): (number, number, number)
		local r = (top + i) % 8
		return L[r], H[r], S[r] * 0x8000 + E[r]
	end

	function self.setraw(i: number, lo: number, hi: number, se: number)
		local r = (top + i) % 8
		S[r], E[r], H[r], L[r] = se // 0x8000, se % 0x8000, hi, lo
	end

	--- MMX register `n` is the mantissa of the register with that number, whatever the top is.
	function self.mmx(n: number): (number, number)
		return L[n], H[n]
	end

	function self.setmmx(n: number, lo: number, hi: number)
		S[n], E[n], H[n], L[n] = 1, 0x7FFF, hi, lo
	end

	--- Any MMX instruction but `emms` makes every register count as in use.
	function self.usemmx()
		top = 0
		for r = 0, 7 do
			empty[r] = false
		end
	end

	function self.emms()
		top = 0
		for r = 0, 7 do
			empty[r] = true
		end
	end

	return self
end

return { new = new }
