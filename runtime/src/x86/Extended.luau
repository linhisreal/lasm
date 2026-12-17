--!strict
const ExtendedFunctions = require("./ExtendedFunctions")
const Numbers = require("./ExtendedNumbers")
const Int64 = require("@lasm/math/Int64")

const TWO_32 = 4294967296
const TOP, BIAS = Numbers.TOP, Numbers.BIAS
const ZERO, NORMAL, DENORMAL = Numbers.ZERO, Numbers.NORMAL, Numbers.DENORMAL
const INFINITE, NAN, INVALID = Numbers.INFINITE, Numbers.NAN, Numbers.INVALID
const divide, from32, from64, fromInt =
	Numbers.divide,
	Numbers.from32,
	Numbers.from64,
	Numbers.fromInt
const jam, kind, left, less = Numbers.jam, Numbers.kind, Numbers.left, Numbers.less
const normal, times = Numbers.normal, Numbers.times

const IE, DE, ZE, OE, UE, PE, SF = 1, 2, 4, 8, 16, 32, 64
const C0, C1, C2, C3 = 0x100, 0x200, 0x400, 0x4000
const CODES = { "IE", "DE", "ZE", "OE", "UE", "PE" }

const ADD, MUL, SUB, DIV = 0, 1, 2, 3

-- 1, log2 10, log2 e, pi, log10 2, ln 2 and 0: exponent and three words, the last for rounding.
const CONSTANTS = {
	{ 0x3FFF, 0x80000000, 0, 0 },
	{ 0x4000, 0xD49A784B, 0xCD1B8AFE, 0x492BF6FF },
	{ 0x3FFF, 0xB8AA3B29, 0x5C17F0BB, 0xBE87FED0 },
	{ 0x4000, 0xC90FDAA2, 0x2168C234, 0xC4C6628B },
	{ 0x3FFD, 0x9A209A84, 0xFBCFF798, 0x8F8959AC },
	{ 0x3FFE, 0xB17217F7, 0xD1CF79AB, 0xC9E3B398 },
	{ 0, 0, 0, 0 },
}

-- Everything the unit holds, for a process that goes on in the middle of what used it.
export type Kept = {
	signs: { [number]: number },
	exponents: { [number]: number },
	high: { [number]: number },
	low: { [number]: number },
	empty: { [number]: boolean },
	top: number,
	control: number,
	status: number,
}

export function new()
	const S, E, H, L = {}, {}, {}, {}
	const empty = {}
	for i = 0, 7 do
		S[i], E[i], H[i], L[i], empty[i] = 0, 0, 0, 0, true
	end
	local top, cw, sw = 0, 0x37F, 0

	const self = {}

	const function raise(flags: number)
		sw = bit32.bor(sw, flags)
		const unmasked = bit32.band(flags, bit32.bnot(cw), 0x3F)
		if unmasked ~= 0 then
			const names = {}
			for bit, code in CODES do
				if bit32.extract(unmasked, bit - 1) == 1 then
					table.insert(names, code)
				end
			end
			error(`lasm: floating-point exception: {table.concat(names, " ")}`, 0)
		end
	end

	const function condition(mask: number, bits: number)
		sw = bit32.bor(bit32.band(sw, bit32.bnot(mask)), bits)
	end

	const function indefinite(): (number, number, number, number)
		return 1, 0x7FFF, 0xC0000000, 0
	end

	const function read(i: number): (number, number, number, number)
		const r = (top + i) % 8
		if empty[r] then
			condition(C1, 0)
			raise(IE + SF)
			return indefinite()
		end
		return S[r], E[r], H[r], L[r]
	end

	const function write(i: number, s: number, e: number, h: number, l: number)
		const r = (top + i) % 8
		S[r], E[r], H[r], L[r], empty[r] = s, e, h, l, false
	end

	const function push(s: number, e: number, h: number, l: number)
		const r = (top - 1) % 8
		if not empty[r] then
			condition(C1, C1)
			raise(IE + SF)
			s, e, h, l = indefinite()
		end
		top = r
		S[r], E[r], H[r], L[r], empty[r] = s, e, h, l, false
	end

	const function up(s: number, odd: boolean, rest: number, half: number): boolean
		const mode = bit32.extract(cw, 10, 2)
		if mode == 0 then
			return rest > half or (rest == half and odd)
		end
		return rest > 0 and ((mode == 1 and s == 1) or (mode == 2 and s == 0))
	end

	const function round(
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
			const low = h % 256
			rest = (low * TWO_32 + l) * 2 + (if x ~= 0 then 1 else 0)
			half, unit = 2 ^ 40, 256
			h -= low
			l = 0
		end
		const last = if bits == 24 then h else l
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

	const function pack(
		s: number,
		e: number,
		h: number,
		l: number,
		x: number,
		full: boolean?
	): (number, number, number, number)
		const control = bit32.extract(cw, 8, 2)
		const bits = if full or control == 3 then 64 elseif control == 2 then 53 else 24
		condition(C1, 0)
		local flags = 0
		local wentUp, over, inexact
		if e <= 0 then
			const _, _, _, carried = round(s, h, l, x, bits)
			const tiny = e < 0 or not carried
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
				const mode = bit32.extract(cw, 10, 2)
				const toInfinity = mode == 0 or (mode == 1 and s == 1) or (mode == 2 and s == 0)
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

	const function invalid(): (number, number, number, number)
		condition(C1, 0)
		raise(IE)
		return indefinite()
	end

	const function pick(
		sa: number,
		ea: number,
		ha: number,
		la: number,
		sb: number,
		eb: number,
		hb: number,
		lb: number
	): (number, number, number, number)
		const a, b = kind(ea, ha, la) == NAN, kind(eb, hb, lb) == NAN
		const signalsA, signalsB = a and ha < 0xC0000000, b and hb < 0xC0000000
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

	const function plus(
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
		const n = if h ~= 0 then
				bit32.countlz(h)
			elseif l ~= 0 then
				32 + bit32.countlz(l)
			else
				64 + bit32.countlz(x)
		h, l, x = left(h, l, x, n)
		return pack(sa, ea - n, h, l, x)
	end

	const function added(
		a: number,
		b: number,
		sa: number,
		ea: number,
		ha: number,
		la: number,
		sb: number,
		eb: number,
		hb: number,
		lb: number
	): (number, number, number, number)
		if a == INFINITE then
			return sa, ea, ha, la
		elseif b == INFINITE then
			return sb, eb, hb, lb
		elseif a == ZERO and b == ZERO then
			const down = bit32.extract(cw, 10, 2) == 1
			return if sa == sb then sa elseif down then 1 else 0, 0, 0, 0
		elseif a == ZERO then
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

	const function arithmetic(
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
		const a, b = kind(ea, ha, la), kind(eb, hb, lb)
		if a == INVALID or b == INVALID then
			return invalid()
		elseif a == NAN or b == NAN then
			return pick(sa, ea, ha, la, sb, eb, hb, lb)
		end
		if op == SUB then
			sb = 1 - sb
			op = ADD
		end
		const s = if sa == sb then 0 else 1
		local impossible
		if op == ADD then
			impossible = a == INFINITE and b == INFINITE and sa ~= sb
		elseif op == MUL then
			impossible = (a == INFINITE and b == ZERO) or (a == ZERO and b == INFINITE)
		else
			impossible = a == b and (a == ZERO or a == INFINITE)
		end
		if impossible then
			return invalid()
		end
		condition(C1, 0)
		-- Only a division by zero comes before the denormal operand.
		if op == DIV and b == ZERO and a ~= INFINITE then
			raise(ZE)
			return s, 0x7FFF, TOP, 0
		elseif forced or a == DENORMAL or b == DENORMAL then
			raise(DE)
		end
		if op == ADD then
			return added(a, b, sa, ea, ha, la, sb, eb, hb, lb)
		elseif a == INFINITE or (op == MUL and b == INFINITE) then
			return s, 0x7FFF, TOP, 0
		elseif a == ZERO or b == ZERO or b == INFINITE then
			return s, 0, 0, 0
		end
		ea, ha, la = normal(ea, ha, la)
		eb, hb, lb = normal(eb, hb, lb)
		const combine = if op == MUL then times else divide
		const e, h, l, x = combine(ea, ha, la, eb, hb, lb)
		return pack(s, e, h, l, x)
	end

	const function load(s: number, e: number, h: number, l: number, class: number)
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

	function self.ldbcd(a: number, b: number, c: number)
		-- Two digits a byte, the sign in the last.
		local lo, hi = 0, 0
		for _, word in { bit32.band(c, 0xFF), b, a } do
			for at = 28, 0, -4 do
				lo = lo * 10 + bit32.extract(word, at, 4)
				hi = (hi * 10 + lo // TWO_32) % TWO_32
				lo %= TWO_32
			end
		end
		condition(C1, 0)
		const _, e, h, l = fromInt(lo, hi)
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

	const function narrow(bits: number, max: number, bias: number): (number, number, number, number)
		local s, e, h, l = read(0)
		const class = kind(e, h, l)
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
		local wentUp, carried, inexact, _
		if e <= 0 then
			carried = select(4, round(s, h, l, 0, bits))
			const tiny = e < 0 or not carried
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
				const mode = bit32.extract(cw, 10, 2)
				const toInfinity = mode == 0 or (mode == 1 and s == 1) or (mode == 2 and s == 0)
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
		const s, e, h = narrow(24, 255, 127)
		return s * TOP + e * 0x800000 + h // 256
	end

	function self.st64(): (number, number)
		const s, e, h, l = narrow(53, 2047, 1023)
		return (h % 2048) * 0x200000 + l // 2048, s * TOP + e * 0x100000 + h // 2048
	end

	function self.st80(): (number, number, number)
		condition(C1, 0)
		const s, e, h, l = read(0)
		return l, h, s * 0x8000 + e
	end

	const function whole(truncate: boolean): (number, number?, number, boolean, boolean)
		-- Nil past 64 bits; no flags yet.
		local s, e, h, l = read(0)
		const class = kind(e, h, l)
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

	const function rounded(inexact: boolean, wentUp: boolean)
		condition(C1, if wentUp then C1 else 0)
		if inexact then
			raise(PE)
		end
	end

	function self.stint(bits: number, truncate: number): (number, number)
		const s, h, l, inexact, wentUp = whole(truncate ~= 0)
		const limit = 2 ^ (bits - 1)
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
		const lo = (TWO_32 - l) % TWO_32
		return lo, (TWO_32 - (h :: number) - (if lo == 0 then 0 else 1)) % TWO_32
	end

	function self.stbcd(): (number, number, number)
		const s, h, l, inexact, wentUp = whole(false)
		-- 10^18
		if not h or not less(h, l, 0x0DE0B6B3, 0xA7640000) then
			condition(C1, 0)
			raise(IE)
			return 0, 0xC0000000, 0xFFFF
		end
		rounded(inexact, wentUp)
		local q, _, r = Int64.divu(l, h, 0, 0, 1000000000, 0, 64)
		const out = { 0, 0, 0 }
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
		const sa, ea, ha, la = read(0)
		const sb, eb, hb, lb = read(i)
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
		const r = top
		if empty[r] then
			raise(IE + SF)
			s, e, h, l = indefinite()
			write(0, s, e, h, l)
		elseif when ~= 0 then
			write(0, s, e, h, l)
		end
	end

	function self.arith(op: number, dst: number, a: number, b: number)
		-- `op` is 0 to 3 for add, mul, sub and div.
		const sa, ea, ha, la = read(a)
		const sb, eb, hb, lb = read(b)
		if empty[(top + a) % 8] or empty[(top + b) % 8] then
			write(dst, indefinite())
			return
		end
		write(dst, arithmetic(op, sa, ea, ha, la, sb, eb, hb, lb))
	end

	const function with(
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

	function self.arith32(op: number, reverse: number, w: number)
		with(op, reverse, from32(w))
	end

	function self.arith64(op: number, reverse: number, lo: number, hi: number)
		with(op, reverse, from64(lo, hi))
	end

	function self.arithint(op: number, reverse: number, lo: number, hi: number)
		with(op, reverse, fromInt(lo, hi))
	end

	const function order(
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
		-- 0 greater, 1 less, 2 equal, 3 unordered.
		const a, b = kind(ea, ha, la), kind(eb, hb, lb)
		condition(C1, 0)
		if a >= NAN or b >= NAN then
			const signals = a == INVALID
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
		const xa, xb = math.max(ea, 1), math.max(eb, 1)
		if xa == xb and ha == hb and la == lb then
			return 2
		end
		const smaller = xa < xb or (xa == xb and less(ha, la, hb, lb))
		return if smaller == (sa == 0) then 1 else 0
	end

	const FLAGS = { 0, C0, C3, C0 + C2 + C3 }

	function self.order(quiet: number, i: number): number
		const sa, ea, ha, la = read(0)
		const sb, eb, hb, lb = read(i)
		if empty[top] or empty[(top + i) % 8] then
			return 3
		end
		return order(quiet ~= 0, sa, ea, ha, la, sb, eb, hb, lb)
	end

	function self.compare(quiet: number, i: number)
		condition(C0 + C2 + C3, FLAGS[self.order(quiet, i) + 1])
	end

	const function against(s: number, e: number, h: number, l: number, class: number?)
		const sa, ea, ha, la = read(0)
		const code = if empty[top] then 3 else order(false, sa, ea, ha, la, s, e, h, l)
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
		const s, e, h, l = S[top], E[top], H[top], L[top]
		const class = kind(e, h, l)
		const bits = if empty[top] then
				C3 + C0
			elseif class == ZERO then
				C3
			elseif class == NORMAL then
				C2
			elseif class == DENORMAL then
				C3 + C2
			elseif class == INFINITE then
				C2 + C0
			elseif class == NAN then
				C0
			else
				0
		condition(C0 + C1 + C2 + C3, bits + s * C1)
	end

	function self.negate()
		const s, e, h, l = read(0)
		condition(C1, 0)
		write(0, if empty[top] then s else 1 - s, e, h, l)
	end

	function self.abs()
		const s, e, h, l = read(0)
		condition(C1, 0)
		write(0, if empty[top] then s else 0, e, h, l)
	end

	ExtendedFunctions.install(self, {
		raise = raise,
		condition = condition,
		has = function(mask)
			return bit32.btest(sw, mask)
		end,
		empty = function(i)
			return empty[(top + i) % 8]
		end,
		peek = function()
			return S[top], E[top], H[top], L[top]
		end,
		read = read,
		write = write,
		push = push,
		pack = pack,
		invalid = invalid,
		indefinite = indefinite,
		pick = pick,
		whole = whole,
		rounded = rounded,
	})

	function self.keep(): Kept
		return {
			signs = table.clone(S),
			exponents = table.clone(E),
			high = table.clone(H),
			low = table.clone(L),
			empty = table.clone(empty),
			top = top,
			control = cw,
			status = sw,
		}
	end

	function self.take(kept: Kept)
		for r = 0, 7 do
			S[r], E[r], H[r], L[r] = kept.signs[r], kept.exponents[r], kept.high[r], kept.low[r]
			empty[r] = kept.empty[r]
		end
		top, cw, sw = kept.top, kept.control, kept.status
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

	function self.wait()
		raise(bit32.band(sw, 0x3F))
	end

	function self.tags(): number
		-- 0 valid, 1 zero, 2 special, 3 empty.
		local word = 0
		for r = 0, 7 do
			const class = kind(E[r], H[r], L[r])
			const tag = if empty[r] then
					3
				elseif class == ZERO then
					1
				elseif class == NORMAL then
					0
				else
					2
			word += tag * 4 ^ r
		end
		return word
	end

	function self.used(): number
		local byte = 0
		for r = 0, 7 do
			byte += if empty[r] then 0 else 2 ^ r
		end
		return byte
	end

	function self.mask()
		-- Saving the environment masks every exception.
		cw = bit32.bor(cw, 0x3F)
	end

	function self.settags(control: number, status: number, tags: number, short: number)
		-- With `short` the tag word is as `used` gives it.
		self.setcontrol(control)
		sw = bit32.band(status, 0x477F)
		top = bit32.extract(status, 11, 3)
		for r = 0, 7 do
			empty[r] = if short ~= 0 then
					bit32.extract(tags, r) == 0
				else
					bit32.extract(tags, 2 * r, 2) == 3
		end
	end

	function self.raw(i: number): (number, number, number)
		const r = (top + i) % 8
		return L[r], H[r], S[r] * 0x8000 + E[r]
	end

	function self.setraw(i: number, lo: number, hi: number, se: number)
		const r = (top + i) % 8
		S[r], E[r], H[r], L[r] = se // 0x8000, se % 0x8000, hi, lo
	end

	function self.mmx(n: number): (number, number)
		-- MMX register `n` is the mantissa of the register with that number, whatever the top is.
		return L[n], H[n]
	end

	function self.setmmx(n: number, lo: number, hi: number)
		S[n], E[n], H[n], L[n] = 1, 0x7FFF, hi, lo
	end

	function self.usemmx()
		-- Any MMX instruction but `emms` makes every register count as in use.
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
