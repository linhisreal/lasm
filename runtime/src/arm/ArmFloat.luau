--!strict
const Float = require("@lasm/math/Float")

const SIGN = 0x80000000
const QUIET64, QUIET32 = 0x80000, 0x400000
const DEFAULT_NAN32, DEFAULT_NAN = 0x7FC00000, 0x4000
const IE, DE, ZE, OE, UE, PE = 1, 2, 4, 8, 16, 32
const FTZ, DAZ, NO_INEXACT, NUMBER = 4, 8, 32, 64

const function isNan64(lo: number, hi: number): boolean
	const top = bit32.band(hi, 0x7FFFFFFF)
	return top > 0x7FF00000 or (top == 0x7FF00000 and lo ~= 0)
end

const function isNan32(w: number): boolean
	return bit32.band(w, 0x7FFFFFFF) > 0x7F800000
end

const function chosen64(pairs: { number }, word: number?): (number, number)
	-- The operands come in AArch64's priority order.
	if word and bit32.btest(word, DEFAULT_NAN) then
		return 0, 0x7FF80000
	end
	local qlo, qhi
	for i = 1, #pairs, 2 do
		const lo, hi = pairs[i], pairs[i + 1]
		if isNan64(lo, hi) then
			if not bit32.btest(hi, QUIET64) then
				return lo, bit32.bor(hi, QUIET64)
			end
			if not qlo then
				qlo, qhi = lo, hi
			end
		end
	end
	if qlo then
		return qlo, qhi :: number
	end
	return 0, 0x7FF80000
end

const function chosen32(ws: { number }, word: number?): number
	if word and bit32.btest(word, DEFAULT_NAN) then
		return DEFAULT_NAN32
	end
	local q
	for _, w in ws do
		if isNan32(w) then
			if not bit32.btest(w, QUIET32) then
				return bit32.bor(w, QUIET32)
			end
			q = q or w
		end
	end
	return q or DEFAULT_NAN32
end

const function flushed32(w: number): number
	return if bit32.btest(w, 0x7F800000) then w else bit32.band(w, SIGN)
end

const function neon32(w: number): number?
	-- Only the smallest normal number may have been below it before rounding, which gives nil.
	const size = bit32.band(w, 0x7FFFFFFF)
	if size > 0x7F800000 then
		return DEFAULT_NAN32
	elseif size == 0x00800000 then
		return nil
	end
	return flushed32(w)
end

const function quick(word: number?): boolean
	-- Nothing reads the flags in AArch32 NEON's fixed mode.
	return word ~= nil and bit32.band(word, 0x2400F) == 0x400C
end

const function tiny32(w: number): boolean
	return bit32.band(w, 0x7F800000) == 0 and bit32.band(w, 0x7FFFFF) ~= 0
end

const function tiny64(lo: number, hi: number): boolean
	return bit32.band(hi, 0x7FF00000) == 0 and (lo ~= 0 or bit32.band(hi, 0xFFFFF) ~= 0)
end

const function before(word: number?): number?
	return word and bit32.bor(word, DEFAULT_NAN)
end

const function raised(flags: number, word: number?, tiny: boolean): number
	if not word then
		return 0
	end
	flags = bit32.band(flags, bit32.bnot(DE))
	if bit32.btest(word, FTZ) and bit32.btest(flags, UE) then
		flags = bit32.band(flags, bit32.bnot(PE))
	end
	return if tiny and bit32.btest(word, DAZ) then flags + DE else flags
end

const function binary64(
	f: (number, number, number, number, number?) -> (number, number, number)
): (number, number, number, number, number?) -> (number, number, number)
	return function(alo, ahi, blo, bhi, word)
		local lo, hi, flags = f(alo, ahi, blo, bhi, before(word))
		if isNan64(lo, hi) then
			lo, hi = chosen64({ alo, ahi, blo, bhi }, word)
		end
		return lo, hi, raised(flags, word, tiny64(alo, ahi) or tiny64(blo, bhi))
	end
end

const function binary32(
	f: (number, number, number?) -> (number, number)
): (number, number, number?) -> (number, number)
	return function(a, b, word)
		if quick(word) then
			const w = neon32((f(flushed32(a), flushed32(b))))
			if w then
				return w, 0
			end
		end
		local w, flags = f(a, b, before(word))
		if isNan32(w) then
			w = chosen32({ a, b }, word)
		end
		return w, raised(flags, word, tiny32(a) or tiny32(b))
	end
end

const function sized(lo: number, hi: number, word: number?): number
	const size = bit32.band(hi, 0x7FFFFFFF)
	if size == 0 and lo == 0 or word and bit32.btest(word, DAZ) and tiny64(lo, hi) then
		return 0
	end
	return if size == 0x7FF00000 and lo == 0 then math.huge else 1
end

const function sized32(w: number, word: number?): number
	const size = bit32.band(w, 0x7FFFFFFF)
	if size == 0 or word and bit32.btest(word, DAZ) and tiny32(w) then
		return 0
	end
	return if size == 0x7F800000 then math.huge else 1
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
	local lo: number, hi: number, flags: number = Float.fma64(
		alo,
		ahi,
		blo,
		bhi,
		clo,
		chi,
		neg,
		before(word)
	)
	if isNan64(lo, hi) then
		const na = if bit32.btest(neg, 1) then bit32.bxor(ahi, SIGN) else ahi
		const nc = if bit32.btest(neg, 2) then bit32.bxor(chi, SIGN) else chi
		lo, hi = chosen64({ clo, nc, alo, na, blo, bhi }, word)
		-- Infinity times zero is invalid even when a quiet NaN is added to it.
		if isNan64(clo, chi) and bit32.btest(chi, QUIET64) then
			const x, y = sized(alo, ahi, word), sized(blo, bhi, word)
			if x * y ~= x * y and not (isNan64(alo, ahi) or isNan64(blo, bhi)) then
				lo, hi, flags = 0, 0x7FF80000, bit32.bor(flags, IE)
			end
		end
	end
	const tiny = tiny64(alo, ahi) or tiny64(blo, bhi) or tiny64(clo, chi)
	return lo, hi, raised(flags, word, tiny)
end

export function fma32(a: number, b: number, c: number, neg: number, word: number?): (number, number)
	if quick(word) then
		const w = neon32((Float.fma32(flushed32(a), flushed32(b), flushed32(c), neg)))
		if w then
			return w, 0
		end
	end
	local w: number, flags: number = Float.fma32(a, b, c, neg, before(word))
	if isNan32(w) then
		const na = if bit32.btest(neg, 1) then bit32.bxor(a, SIGN) else a
		const nc = if bit32.btest(neg, 2) then bit32.bxor(c, SIGN) else c
		w = chosen32({ nc, na, b }, word)
		if isNan32(c) and bit32.btest(c, QUIET32) then
			const x, y = sized32(a, word), sized32(b, word)
			if x * y ~= x * y and not (isNan32(a) or isNan32(b)) then
				w, flags = DEFAULT_NAN32, bit32.bor(flags, IE)
			end
		end
	end
	return w, raised(flags, word, tiny32(a) or tiny32(b) or tiny32(c))
end

const function unary64(
	f: (number, number, number) -> (number, number, number)
): (number, number, number?) -> (number, number, number)
	return function(lo, hi, word)
		local rlo, rhi, flags = f(lo, hi, before(word) :: number)
		if isNan64(rlo, rhi) then
			rlo, rhi = chosen64({ lo, hi }, word)
		end
		return rlo, rhi, raised(flags, word, tiny64(lo, hi))
	end
end

const function unary32(
	f: (number, number) -> (number, number)
): (number, number?) -> (number, number)
	return function(w, word)
		local r, flags = f(w, before(word) :: number)
		if isNan32(r) then
			r = chosen32({ w }, word)
		end
		return r, raised(flags, word, tiny32(w))
	end
end

const function pick64(less: boolean)
	return function(
		alo: number,
		ahi: number,
		blo: number,
		bhi: number,
		word: number?
	): (number, number, number)
		const w = word or 0
		local order, flags = Float.compare64(alo, ahi, blo, bhi, bit32.band(w, 0xFFFFFFBF))
		flags = raised(flags, word, tiny64(alo, ahi) or tiny64(blo, bhi))
		if bit32.btest(w, DAZ) then
			if tiny64(alo, ahi) then
				alo, ahi = 0, bit32.band(ahi, SIGN)
			end
			if tiny64(blo, bhi) then
				blo, bhi = 0, bit32.band(bhi, SIGN)
			end
		end
		if order == 3 then
			if bit32.btest(w, NUMBER) then
				const aNan, bNan = isNan64(alo, ahi), isNan64(blo, bhi)
				if aNan and not bNan and bit32.btest(ahi, QUIET64) then
					return blo, bhi, flags
				elseif bNan and not aNan and bit32.btest(bhi, QUIET64) then
					return alo, ahi, flags
				end
			end
			const lo, hi = chosen64({ alo, ahi, blo, bhi }, word)
			return lo, hi, flags
		end
		local first
		if order == 2 then
			first = (ahi >= SIGN) == less
		else
			first = (order == 1) == less
		end
		if first then
			return alo, ahi, flags
		end
		return blo, bhi, flags
	end
end

const function pick32(less: boolean)
	return function(a: number, b: number, word: number?): (number, number)
		const w = word or 0
		local order, flags
		if quick(word) then
			a, b = flushed32(a), flushed32(b)
			order, flags = Float.compare32(a, b)
		else
			order, flags = Float.compare32(a, b, bit32.band(w, 0xFFFFFFBF))
			flags = raised(flags, word, tiny32(a) or tiny32(b))
			if bit32.btest(w, DAZ) then
				a, b = flushed32(a), flushed32(b)
			end
		end
		if order == 3 then
			if bit32.btest(w, NUMBER) then
				const aNan, bNan = isNan32(a), isNan32(b)
				if aNan and not bNan and bit32.btest(a, QUIET32) then
					return b, flags
				elseif bNan and not aNan and bit32.btest(b, QUIET32) then
					return a, flags
				end
			end
			return chosen32({ a, b }, word), flags
		elseif order == 2 then
			return if (a >= SIGN) == less then a else b, flags
		end
		return if (order == 1) == less then a else b, flags
	end
end

export function compare64(
	alo: number,
	ahi: number,
	blo: number,
	bhi: number,
	word: number?
): (number, number)
	const order, flags = Float.compare64(alo, ahi, blo, bhi, word)
	return order, raised(flags, word, tiny64(alo, ahi) or tiny64(blo, bhi))
end

export function compare32(a: number, b: number, word: number?): (number, number)
	if quick(word) then
		return Float.compare32(flushed32(a), flushed32(b))
	end
	const order, flags = Float.compare32(a, b, word)
	return order, raised(flags, word, tiny32(a) or tiny32(b))
end

const function toInt64(f: (number, number, number, number?) -> (number, number, number))
	return function(lo: number, hi: number, bits: number, word: number?): (number, number, number)
		const rlo, rhi, flags = f(lo, hi, bits, word)
		return rlo, rhi, raised(flags, word, tiny64(lo, hi))
	end
end

const function toInt32(f: (number, number, number?) -> (number, number, number))
	return function(w: number, bits: number, word: number?): (number, number, number)
		const rlo, rhi, flags = f(w, bits, word)
		return rlo, rhi, raised(flags, word, tiny32(w))
	end
end

export function widen32(w: number, word: number?): (number, number, number)
	local lo, hi, flags = Float.widen32(w, word)
	if word and bit32.btest(word, DEFAULT_NAN) and isNan32(w) then
		lo, hi = 0, 0x7FF80000
	end
	return lo, hi, raised(flags, word, tiny32(w))
end

export function narrow64(lo: number, hi: number, word: number?): (number, number)
	local w, flags = Float.narrow64(lo, hi, before(word))
	if word and bit32.btest(word, DEFAULT_NAN) and isNan64(lo, hi) then
		w = DEFAULT_NAN32
	end
	return w, raised(flags, word, tiny64(lo, hi))
end

const function reciprocal(x: number): number
	const m, e = math.frexp(x)
	const b = 0x80000 // (math.floor(m * 512) * 2 + 1)
	return math.ldexp((b + 1) // 2, -e - 8)
end

const function reciprocalRoot(x: number): number
	const m, e = math.frexp(x)
	local a
	if e % 2 == 0 then
		a = (math.floor(m * 256) * 2 + 1) * 2
	else
		a = math.floor(m * 256) * 2 + 1
	end
	local b = math.floor(math.sqrt(0x10000000 / a))
	if a * b * b >= 0x10000000 then
		b -= 1
	end
	return math.ldexp((b + 1) // 2, -e // 2 - 8)
end

const function toInfinity(word: number?, negative: boolean): boolean
	const mode = bit32.band(word or 0, 3)
	return mode == 0 or mode == (if negative then 1 else 2)
end

const scratch = buffer.create(8)

const function estimate32(root: boolean)
	return function(w: number, word: number?): (number, number)
		const tiny = tiny32(w)
		const flags = raised(0, word, tiny)
		if tiny and word and bit32.btest(word, DAZ) then
			w = flushed32(w)
		end
		const sign, size = bit32.band(w, SIGN), bit32.band(w, 0x7FFFFFFF)
		if size > 0x7F800000 then
			return chosen32({ w }, word), if bit32.btest(w, QUIET32) then flags else IE
		elseif root and sign ~= 0 and size ~= 0 then
			return DEFAULT_NAN32, flags + IE
		elseif size == 0 then
			return sign + 0x7F800000, flags + ZE
		elseif size == 0x7F800000 then
			return sign, flags
		elseif not root and size < 0x00200000 then
			return sign + (if toInfinity(word, sign ~= 0) then 0x7F800000 else 0x7F7FFFFF),
				flags + OE + PE
		elseif not root and size >= 0x7E800000 and word and bit32.btest(word, FTZ) then
			return sign, flags + UE
		end
		buffer.writeu32(scratch, 0, size)
		const x = buffer.readf32(scratch, 0)
		if not root and size >= 0x7E800000 then
			-- Subnormal, which Roblox's servers would make 0.
			return sign + reciprocal(x) * 2 ^ 149, flags
		end
		buffer.writef32(scratch, 0, if root then reciprocalRoot(x) else reciprocal(x))
		return sign + buffer.readu32(scratch, 0), flags
	end
end

const function estimate64(root: boolean)
	return function(lo: number, hi: number, word: number?): (number, number, number)
		const tiny = tiny64(lo, hi)
		const flags = raised(0, word, tiny)
		if tiny and word and bit32.btest(word, DAZ) then
			lo, hi = 0, bit32.band(hi, SIGN)
		end
		const sign, size = bit32.band(hi, SIGN), bit32.band(hi, 0x7FFFFFFF)
		const zero = size == 0 and lo == 0
		if isNan64(lo, hi) then
			const rlo, rhi = chosen64({ lo, hi }, word)
			return rlo, rhi, if bit32.btest(hi, QUIET64) then flags else IE
		elseif root and sign ~= 0 and not zero then
			return 0, 0x7FF80000, flags + IE
		elseif zero then
			return 0, sign + 0x7FF00000, flags + ZE
		elseif size == 0x7FF00000 then
			return 0, sign, flags
		elseif not root and size < 0x00040000 then
			if toInfinity(word, sign ~= 0) then
				return 0, sign + 0x7FF00000, flags + OE + PE
			end
			return 0xFFFFFFFF, sign + 0x7FEFFFFF, flags + OE + PE
		elseif not root and size >= 0x7FD00000 and word and bit32.btest(word, FTZ) then
			return 0, sign, flags + UE
		end
		buffer.writeu32(scratch, 0, lo)
		buffer.writeu32(scratch, 4, size)
		const x = buffer.readf64(scratch, 0)
		if not root and size >= 0x7FD00000 then
			-- Subnormal, which Roblox's servers would make 0.
			const q = reciprocal(x * 2 ^ -1000) * 2 ^ 74
			return q % 0x100000000, sign + q // 0x100000000, flags
		end
		buffer.writef64(scratch, 0, if root then reciprocalRoot(x) else reciprocal(x))
		return buffer.readu32(scratch, 0), sign + buffer.readu32(scratch, 4), flags
	end
end

-- An f16 fits an f32, so what rounds to an operand or an integer goes through the f32 function.
const FZ16, ALTERNATIVE = 0x10000, 0x8000

const function word16(word: number?): number?
	-- FZ16 alone flushes f16 operands and results.
	if not word then
		return nil
	end
	const w = bit32.band(word, bit32.bnot(FTZ + DAZ))
	return if bit32.btest(word, FZ16) then w + FTZ + DAZ else w
end

const function isNan16(w: number): boolean
	return bit32.band(w, 0x7FFF) > 0x7C00
end

const function tiny16(w: number): boolean
	return bit32.band(w, 0x7C00) == 0 and bit32.band(w, 0x3FF) ~= 0
end

const function flushed16(w: number, word: number?): number
	return if word and bit32.btest(word, DAZ) and tiny16(w) then bit32.band(w, 0x8000) else w
end

const function lifted(w: number): number
	-- A NaN keeps its payload and stays signaling.
	const size = bit32.band(w, 0x7FFF)
	const sign = (w - size) * 0x10000
	if size >= 0x7C00 then
		return sign + 0x7F800000 + (size - 0x7C00) * 0x2000
	elseif size >= 0x400 then
		return sign + (size + 0x1C000) * 0x2000
	end
	buffer.writef32(scratch, 0, size * 2 ^ -24)
	return sign + buffer.readu32(scratch, 0)
end

const function lowered(w: number): number
	const size = bit32.band(w, 0x7FFFFFFF)
	const sign = (w - size) / 0x10000
	if size >= 0x7F800000 then
		return sign + 0x7C00 + (size - 0x7F800000) // 0x2000
	elseif size >= 0x38800000 then
		return sign + size // 0x2000 - 0x1C000
	end
	buffer.writeu32(scratch, 0, size)
	return sign + buffer.readf32(scratch, 0) * 2 ^ 24
end

const function chosen16(ws: { number }, word: number?): number
	const up: { number } = {}
	for i, w in ws do
		up[i] = lifted(w)
	end
	return lowered(chosen32(up, word))
end

const function raised16(flags: number, word: number?): number
	-- Unlike the wider formats, an operand that FZ16 flushes raises nothing.
	return raised(flags, word, false)
end

const function binary16(
	f: (number, number, number?) -> (number, number)
): (number, number, number?) -> (number, number)
	return function(a, b, given)
		const word = if quick(given) then nil else word16(given)
		local w, flags = f(a, b, before(word))
		if isNan16(w) then
			w = chosen16({ a, b }, given)
		end
		return w, raised16(flags, word)
	end
end

export function sqrt16(a: number, given: number?): (number, number)
	const word = if quick(given) then nil else word16(given)
	local w, flags = Float.sqrt16(a, before(word))
	if isNan16(w) then
		w = chosen16({ a }, given)
	end
	return w, raised16(flags, word)
end

export function fma16(
	a: number,
	b: number,
	c: number,
	neg: number,
	given: number?
): (number, number)
	const word = if quick(given) then nil else word16(given)
	a, b, c = flushed16(a, word), flushed16(b, word), flushed16(c, word)
	local w, flags = Float.fma16(a, b, c, neg, before(word))
	if isNan16(w) then
		-- An f32 can hold everything the choice of NaN and invalid depends on.
		const nan, invalid = fma32(lifted(a), lifted(b), lifted(c), neg, word)
		w, flags = lowered(nan), invalid
	end
	return w, raised16(flags, word)
end

const function lifting(
	f: (number, number, number?) -> (number, number),
	back: boolean
): (number, number, number?) -> (number, number)
	return function(a, b, given)
		const word = word16(given)
		const x, y = lifted(flushed16(a, word)), lifted(flushed16(b, word))
		const r, found = f(x, y, word)
		return if back then lowered(r) else r, found
	end
end

const function unary16(
	f: (number, number?) -> (number, number)
): (number, number?) -> (number, number)
	const lift = lifting(function(a: number, _: number, word: number?)
		return f(a, word)
	end, true)
	return function(w, word)
		return lift(w, 0, word)
	end
end

export function widen16(w: number, word: number?): (number, number)
	-- Bit 5 is for conversions to integers and `fmlal`, where FZ16 counts and AHP doesn't.
	const size = bit32.band(w, 0x7FFF)
	if word and bit32.btest(word, NO_INEXACT) then
		if tiny16(w) and bit32.btest(word, FZ16) then
			w = bit32.band(w, 0x8000)
		end
		word = bit32.band(word, bit32.bnot(ALTERNATIVE))
	end
	if size <= 0x7C00 or not isNan16(w) then
		if size == 0x7C00 and word and bit32.btest(word, ALTERNATIVE) then
			return (w - size) * 0x10000 + 0x47800000, 0
		end
		return lifted(w), 0
	elseif word and bit32.btest(word, ALTERNATIVE) then
		return (w - size) * 0x10000 + (size + 0x1C000) * 0x2000, 0
	end
	return chosen32({ lifted(w) }, word), if word and not bit32.btest(w, 0x200) then IE else 0
end

const function halving(word: number?): number?
	-- A conversion flushes its operand by FZ and never its result.
	return word and bit32.band(word, bit32.bnot(FTZ))
end

export function halve32(w: number, given: number?): (number, number)
	const word = halving(given)
	local r, flags = Float.halve32(w, before(word))
	if isNan16(r) and isNan32(w) and word and bit32.btest(word, DEFAULT_NAN) then
		r = 0x7E00
	end
	return r, raised(flags, word, tiny32(w))
end

export function halve64(lo: number, hi: number, given: number?): (number, number)
	const word = halving(given)
	local r, flags = Float.halve64(lo, hi, before(word))
	if isNan16(r) and isNan64(lo, hi) and word and bit32.btest(word, DEFAULT_NAN) then
		r = 0x7E00
	end
	return r, raised(flags, word, tiny64(lo, hi))
end

export function brain32(w: number, word: number?): (number, number)
	const size, top = bit32.band(w, 0x7FFFFFFF), bit32.rshift(w, 16)
	if size > 0x7F800000 then
		const flags = if word and not bit32.btest(w, QUIET32) then IE else 0
		return if word and bit32.btest(word, DEFAULT_NAN) then 0x7FC0 else bit32.bor(top, 0x40),
			flags
	elseif word and tiny32(w) and bit32.btest(word, DAZ) then
		return bit32.band(top, 0x8000), DE
	end
	const rest, mode = w % 0x10000, if word then word % 4 else 0
	if rest == 0 then
		return top, 0
	end
	local up
	if mode == 0 then
		up = rest + top % 2 > 0x8000
	else
		up = mode == (if w >= SIGN then 1 else 2)
	end
	const r = if up then top + 1 else top
	if not word then
		return r, 0
	elseif r % 0x8000 == 0x7F80 then
		return r, OE + PE
	end
	return r, if tiny32(w) then UE + PE else PE
end

const function odd(w: number, flags: number): number
	-- Toward zero with the last bit set if anything was dropped, but past the largest is infinity.
	if isNan32(w) then
		return DEFAULT_NAN32
	elseif bit32.btest(flags, OE) then
		return bit32.band(w, SIGN) + 0x7F800000
	elseif bit32.btest(flags, PE) and not bit32.btest(flags, UE) then
		return bit32.bor(w, 1)
	end
	return w
end

const function ordinary32(x: number): boolean
	return x == 0 or math.abs(x) >= 2 ^ -126 and math.abs(x) < 2 ^ 126
end

const function value32(w: number): number
	buffer.writeu32(scratch, 0, w)
	return buffer.readf32(scratch, 0)
end

const function oddSum(x: number, y: number): number?
	-- Rounded to odd; nil if anything isn't an ordinary number.
	const z = x + y
	if not ordinary32(z) then
		return nil
	end
	const bb = z - x
	const err = (x - (z - bb)) + (y - bb)
	buffer.writef32(scratch, 0, z)
	const w = buffer.readf32(scratch, 0)
	if w == z and err == 0 then
		return w
	end
	local word = buffer.readu32(scratch, 0)
	if math.abs(w) > math.abs(z) or w == z and (err < 0) == (z > 0) then
		word -= 1
	end
	return value32(bit32.bor(word, 1))
end

export function braindot32(c: number, a: number, b: number): number
	-- Each step is rounded to odd.
	const alo, ahi = value32(a % 0x10000 * 0x10000), value32(bit32.band(a, 0xFFFF0000))
	const blo, bhi = value32(b % 0x10000 * 0x10000), value32(bit32.band(b, 0xFFFF0000))
	const z = value32(c)
	if
		ordinary32(alo)
		and ordinary32(ahi)
		and ordinary32(blo)
		and ordinary32(bhi)
		and ordinary32(alo * blo)
		and ordinary32(ahi * bhi)
		and ordinary32(z)
	then
		const products = oddSum(alo * blo, ahi * bhi)
		const sum = if products then oddSum(z, products) else nil
		if sum and ordinary32(sum) then
			buffer.writef32(scratch, 0, sum)
			return buffer.readu32(scratch, 0)
		end
	end
	const word = 3 + FTZ + DAZ + DEFAULT_NAN
	const high = odd(Float.mul32(bit32.band(a, 0xFFFF0000), bit32.band(b, 0xFFFF0000), word))
	const low = odd(Float.mul32(a % 0x10000 * 0x10000, b % 0x10000 * 0x10000, word))
	return odd(Float.add32(c, odd(Float.add32(low, high, word)), word))
end

const function estimate16(root: boolean)
	const lift = unary16(estimate32(root))
	return function(w: number, given: number?): (number, number)
		const word = word16(given)
		const size, sign = bit32.band(w, 0x7FFF), bit32.band(w, 0x8000)
		if not root and size ~= 0 and size < 0x7C00 then
			if tiny16(w) and word and bit32.btest(word, DAZ) then
				return sign + 0x7C00, ZE
			elseif size < 0x100 then
				return sign + (if toInfinity(word, sign ~= 0) then 0x7C00 else 0x7BFF),
					if word then OE + PE else 0
			elseif size >= 0x7400 and word and bit32.btest(word, FTZ) then
				return sign, UE
			end
		end
		return lift(w, given)
	end
end

export const rcp32, rsqrt32 = estimate32(false), estimate32(true)
export const rcp64, rsqrt64 = estimate64(false), estimate64(true)
export const add64, add32 = binary64(Float.add64), binary32(Float.add32)
export const sub64, sub32 = binary64(Float.sub64), binary32(Float.sub32)
export const mul64, mul32 = binary64(Float.mul64), binary32(Float.mul32)
export const div64, div32 = binary64(Float.div64), binary32(Float.div32)
export const sqrt64, sqrt32 = unary64(Float.sqrt64), unary32(Float.sqrt32)
export const integral64, integral32 = unary64(Float.integral64), unary32(Float.integral32)
export const truncate64, truncate32 = toInt64(Float.truncate64), toInt32(Float.truncate32)
export const round64, round32 = toInt64(Float.round64), toInt32(Float.round32)
export const min64, max64 = pick64(true), pick64(false)
export const min32, max32 = pick32(true), pick32(false)
export const add16 = binary16(Float.add16)
export const sub16 = binary16(Float.sub16)
export const mul16 = binary16(Float.mul16)
export const div16 = binary16(Float.div16)
export const min16 = lifting(pick32(true), true)
export const max16 = lifting(pick32(false), true)
export function fromInt16(lo: number, hi: number, bits: number, given: number?): (number, number)
	const word = word16(given)
	const w, flags = Float.fromInt16(lo, hi, bits, before(word))
	return w, raised16(flags, word)
end

export const compare16 = lifting(compare32, false)
export const integral16 = unary16(unary32(Float.integral32))
export const rcp16 = estimate16(false)
export const rsqrt16 = estimate16(true)
export const exact, fromInt32 = Float.exact, Float.fromInt32
export const fromInt64 = Float.fromInt64
