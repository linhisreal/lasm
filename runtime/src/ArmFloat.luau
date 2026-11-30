--!strict
-- AArch64 with FPCR.DN clear: a NaN result takes the first signaling NaN operand, quieted, else
-- the first quiet one, and an invalid operation gives the positive default NaN. min and max
-- return a NaN operand with -0 below +0; bit 6 of the control word lets a number beat a quiet
-- NaN (fminnm, fmaxnm). Bit 14 is FPCR.DN: any NaN result is the default one. A result underflows
-- by its size before rounding. Flushing reports only the flush: DE for an operand, UE for a result.
-- Bit 17 is set in programs that read those flags back.
local Float = require("./Float")

local SIGN = 0x80000000
local QUIET64, QUIET32 = 0x80000, 0x400000
local DEFAULT_NAN32, DEFAULT_NAN = 0x7FC00000, 0x4000
local IE, DE, ZE, OE, UE, PE = 1, 2, 4, 8, 16, 32
local FTZ, DAZ, NO_INEXACT, NUMBER = 4, 8, 32, 64

local function isNan64(lo: number, hi: number): boolean
	local top = bit32.band(hi, 0x7FFFFFFF)
	return top > 0x7FF00000 or (top == 0x7FF00000 and lo ~= 0)
end

local function isNan32(w: number): boolean
	return bit32.band(w, 0x7FFFFFFF) > 0x7F800000
end

-- The NaN AArch64 returns for operands given in its priority order, low word first.
local function chosen64(pairs: { number }, word: number?): (number, number)
	if word and bit32.btest(word, DEFAULT_NAN) then
		return 0, 0x7FF80000
	end
	local qlo, qhi
	for i = 1, #pairs, 2 do
		local lo, hi = pairs[i], pairs[i + 1]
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

local function chosen32(ws: { number }, word: number?): number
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

local function flushed32(w: number): number
	return if bit32.btest(w, 0x7F800000) then w else bit32.band(w, SIGN)
end

-- `w` is the result rounded from flushed operands; only the smallest normal number leaves open
-- whether the value was below it before rounding, which gives nil.
local function neon32(w: number): number?
	local size = bit32.band(w, 0x7FFFFFFF)
	if size > 0x7F800000 then
		return DEFAULT_NAN32
	elseif size == 0x00800000 then
		return nil
	end
	return flushed32(w)
end

-- AArch32 NEON's fixed mode, where nothing reads the flags.
local function quick(word: number?): boolean
	return word ~= nil and bit32.band(word, 0x2400F) == 0x400C
end

local function tiny32(w: number): boolean
	return bit32.band(w, 0x7F800000) == 0 and bit32.band(w, 0x7FFFFF) ~= 0
end

local function tiny64(lo: number, hi: number): boolean
	return bit32.band(hi, 0x7FF00000) == 0 and (lo ~= 0 or bit32.band(hi, 0xFFFFF) ~= 0)
end

local function before(word: number?): number?
	return word and bit32.bor(word, DEFAULT_NAN)
end

local function raised(flags: number, word: number?, tiny: boolean): number
	if not word then
		return 0
	end
	flags = bit32.band(flags, bit32.bnot(DE))
	if bit32.btest(word, FTZ) and bit32.btest(flags, UE) then
		flags = bit32.band(flags, bit32.bnot(PE))
	end
	return if tiny and bit32.btest(word, DAZ) then flags + DE else flags
end

local function binary64(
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

local function binary32(
	f: (number, number, number?) -> (number, number)
): (number, number, number?) -> (number, number)
	return function(a, b, word)
		if quick(word) then
			local w = neon32((f(flushed32(a), flushed32(b))))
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

local function sized(lo: number, hi: number, word: number?): number
	local size = bit32.band(hi, 0x7FFFFFFF)
	if size == 0 and lo == 0 or word and bit32.btest(word, DAZ) and tiny64(lo, hi) then
		return 0
	end
	return if size == 0x7FF00000 and lo == 0 then math.huge else 1
end

local function sized32(w: number, word: number?): number
	local size = bit32.band(w, 0x7FFFFFFF)
	if size == 0 or word and bit32.btest(word, DAZ) and tiny32(w) then
		return 0
	end
	return if size == 0x7F800000 then math.huge else 1
end

local function fma64(
	alo: number,
	ahi: number,
	blo: number,
	bhi: number,
	clo: number,
	chi: number,
	neg: number,
	word: number?
): (number, number, number)
	local lo: number, hi: number, flags: number =
		Float.fma64(alo, ahi, blo, bhi, clo, chi, neg, before(word))
	if isNan64(lo, hi) then
		local na = if bit32.btest(neg, 1) then bit32.bxor(ahi, SIGN) else ahi
		local nc = if bit32.btest(neg, 2) then bit32.bxor(chi, SIGN) else chi
		lo, hi = chosen64({ clo, nc, alo, na, blo, bhi }, word)
		-- Infinity times zero is invalid even when a quiet NaN is added to it.
		if isNan64(clo, chi) and bit32.btest(chi, QUIET64) then
			local x, y = sized(alo, ahi, word), sized(blo, bhi, word)
			if x * y ~= x * y and not (isNan64(alo, ahi) or isNan64(blo, bhi)) then
				lo, hi, flags = 0, 0x7FF80000, bit32.bor(flags, IE)
			end
		end
	end
	local tiny = tiny64(alo, ahi) or tiny64(blo, bhi) or tiny64(clo, chi)
	return lo, hi, raised(flags, word, tiny)
end

local function fma32(a: number, b: number, c: number, neg: number, word: number?): (number, number)
	if quick(word) then
		local w = neon32((Float.fma32(flushed32(a), flushed32(b), flushed32(c), neg)))
		if w then
			return w, 0
		end
	end
	local w: number, flags: number = Float.fma32(a, b, c, neg, before(word))
	if isNan32(w) then
		local na = if bit32.btest(neg, 1) then bit32.bxor(a, SIGN) else a
		local nc = if bit32.btest(neg, 2) then bit32.bxor(c, SIGN) else c
		w = chosen32({ nc, na, b }, word)
		if isNan32(c) and bit32.btest(c, QUIET32) then
			local x, y = sized32(a, word), sized32(b, word)
			if x * y ~= x * y and not (isNan32(a) or isNan32(b)) then
				w, flags = DEFAULT_NAN32, bit32.bor(flags, IE)
			end
		end
	end
	return w, raised(flags, word, tiny32(a) or tiny32(b) or tiny32(c))
end

local function unary64(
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

local function unary32(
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

local function pick64(less: boolean)
	return function(
		alo: number,
		ahi: number,
		blo: number,
		bhi: number,
		word: number?
	): (number, number, number)
		local w = word or 0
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
				local aNan, bNan = isNan64(alo, ahi), isNan64(blo, bhi)
				if aNan and not bNan and bit32.btest(ahi, QUIET64) then
					return blo, bhi, flags
				elseif bNan and not aNan and bit32.btest(bhi, QUIET64) then
					return alo, ahi, flags
				end
			end
			local lo, hi = chosen64({ alo, ahi, blo, bhi }, word)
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

local function pick32(less: boolean)
	return function(a: number, b: number, word: number?): (number, number)
		local w = word or 0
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
				local aNan, bNan = isNan32(a), isNan32(b)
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

local function compare64(
	alo: number,
	ahi: number,
	blo: number,
	bhi: number,
	word: number?
): (number, number)
	local order, flags = Float.compare64(alo, ahi, blo, bhi, word)
	return order, raised(flags, word, tiny64(alo, ahi) or tiny64(blo, bhi))
end

local function compare32(a: number, b: number, word: number?): (number, number)
	if quick(word) then
		return Float.compare32(flushed32(a), flushed32(b))
	end
	local order, flags = Float.compare32(a, b, word)
	return order, raised(flags, word, tiny32(a) or tiny32(b))
end

local function toInt64(f: (number, number, number, number?) -> (number, number, number))
	return function(lo: number, hi: number, bits: number, word: number?): (number, number, number)
		local rlo, rhi, flags = f(lo, hi, bits, word)
		return rlo, rhi, raised(flags, word, tiny64(lo, hi))
	end
end

local function toInt32(f: (number, number, number?) -> (number, number, number))
	return function(w: number, bits: number, word: number?): (number, number, number)
		local rlo, rhi, flags = f(w, bits, word)
		return rlo, rhi, raised(flags, word, tiny32(w))
	end
end

local function widen32(w: number, word: number?): (number, number, number)
	local lo, hi, flags = Float.widen32(w, word)
	if word and bit32.btest(word, DEFAULT_NAN) and isNan32(w) then
		lo, hi = 0, 0x7FF80000
	end
	return lo, hi, raised(flags, word, tiny32(w))
end

local function narrow64(lo: number, hi: number, word: number?): (number, number)
	local w, flags = Float.narrow64(lo, hi, before(word))
	if word and bit32.btest(word, DEFAULT_NAN) and isNan64(lo, hi) then
		w = DEFAULT_NAN32
	end
	return w, raised(flags, word, tiny64(lo, hi))
end

-- The 9-bit estimates of 1/x and 1/sqrt(x) the architecture defines, from the top bits of x.
local function reciprocal(x: number): number
	local m, e = math.frexp(x)
	local b = 0x80000 // (math.floor(m * 512) * 2 + 1)
	return math.ldexp((b + 1) // 2, -e - 8)
end

local function reciprocalRoot(x: number): number
	local m, e = math.frexp(x)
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

-- Whether an estimate that overflows gives infinity instead of the largest number.
local function toInfinity(word: number?, negative: boolean): boolean
	local mode = bit32.band(word or 0, 3)
	return mode == 0 or mode == (if negative then 1 else 2)
end

local scratch = buffer.create(8)

local function estimate32(root: boolean)
	return function(w: number, word: number?): (number, number)
		local tiny = tiny32(w)
		local flags = raised(0, word, tiny)
		if tiny and word and bit32.btest(word, DAZ) then
			w = flushed32(w)
		end
		local sign, size = bit32.band(w, SIGN), bit32.band(w, 0x7FFFFFFF)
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
		local x = buffer.readf32(scratch, 0)
		buffer.writef32(scratch, 0, if root then reciprocalRoot(x) else reciprocal(x))
		return sign + buffer.readu32(scratch, 0), flags
	end
end

local function estimate64(root: boolean)
	return function(lo: number, hi: number, word: number?): (number, number, number)
		local tiny = tiny64(lo, hi)
		local flags = raised(0, word, tiny)
		if tiny and word and bit32.btest(word, DAZ) then
			lo, hi = 0, bit32.band(hi, SIGN)
		end
		local sign, size = bit32.band(hi, SIGN), bit32.band(hi, 0x7FFFFFFF)
		local zero = size == 0 and lo == 0
		if isNan64(lo, hi) then
			local rlo, rhi = chosen64({ lo, hi }, word)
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
		local x = buffer.readf64(scratch, 0)
		buffer.writef64(scratch, 0, if root then reciprocalRoot(x) else reciprocal(x))
		return buffer.readu32(scratch, 0), sign + buffer.readu32(scratch, 4), flags
	end
end

-- Half precision. The value of an f16 fits an f32, so whatever rounds to a value the operands
-- already had, or to an integer, goes through the f32 function.
local FZ16, ALTERNATIVE = 0x10000, 0x8000

-- FZ16 alone flushes f16 operands and results.
local function word16(word: number?): number?
	if not word then
		return nil
	end
	local w = bit32.band(word, bit32.bnot(FTZ + DAZ))
	return if bit32.btest(word, FZ16) then w + FTZ + DAZ else w
end

local function isNan16(w: number): boolean
	return bit32.band(w, 0x7FFF) > 0x7C00
end

local function tiny16(w: number): boolean
	return bit32.band(w, 0x7C00) == 0 and bit32.band(w, 0x3FF) ~= 0
end

local function flushed16(w: number, word: number?): number
	return if word and bit32.btest(word, DAZ) and tiny16(w) then bit32.band(w, 0x8000) else w
end

-- The f32 of the same value; a NaN keeps its payload and stays signaling.
local function lifted(w: number): number
	local size = bit32.band(w, 0x7FFF)
	local sign = (w - size) * 0x10000
	if size >= 0x7C00 then
		return sign + 0x7F800000 + (size - 0x7C00) * 0x2000
	elseif size >= 0x400 then
		return sign + (size + 0x1C000) * 0x2000
	end
	buffer.writef32(scratch, 0, size * 2 ^ -24)
	return sign + buffer.readu32(scratch, 0)
end

-- The f16 of an f32 that has one.
local function lowered(w: number): number
	local size = bit32.band(w, 0x7FFFFFFF)
	local sign = (w - size) / 0x10000
	if size >= 0x7F800000 then
		return sign + 0x7C00 + (size - 0x7F800000) // 0x2000
	elseif size >= 0x38800000 then
		return sign + size // 0x2000 - 0x1C000
	end
	buffer.writeu32(scratch, 0, size)
	return sign + buffer.readf32(scratch, 0) * 2 ^ 24
end

local function chosen16(ws: { number }, word: number?): number
	local up: { number } = {}
	for i, w in ws do
		up[i] = lifted(w)
	end
	return lowered(chosen32(up, word))
end

-- Unlike the wider formats, an operand that FZ16 flushes raises nothing.
local function raised16(flags: number, word: number?): number
	return raised(flags, word, false)
end

local function binary16(
	f: (number, number, number?) -> (number, number)
): (number, number, number?) -> (number, number)
	return function(a, b, given)
		local word = if quick(given) then nil else word16(given)
		local w, flags = f(a, b, before(word))
		if isNan16(w) then
			w = chosen16({ a, b }, given)
		end
		return w, raised16(flags, word)
	end
end

local function sqrt16(a: number, given: number?): (number, number)
	local word = if quick(given) then nil else word16(given)
	local w, flags = Float.sqrt16(a, before(word))
	if isNan16(w) then
		w = chosen16({ a }, given)
	end
	return w, raised16(flags, word)
end

local function fma16(a: number, b: number, c: number, neg: number, given: number?): (number, number)
	local word = if quick(given) then nil else word16(given)
	a, b, c = flushed16(a, word), flushed16(b, word), flushed16(c, word)
	local w, flags = Float.fma16(a, b, c, neg, before(word))
	if isNan16(w) then
		-- An f32 can hold everything the choice of NaN and invalid depends on.
		local nan, invalid = fma32(lifted(a), lifted(b), lifted(c), neg, word)
		w, flags = lowered(nan), invalid
	end
	return w, raised16(flags, word)
end

-- Runs `f` on the operands as f32, flushed first if FZ16 says so.
local function lifting(
	f: (number, number, number?) -> (number, number),
	back: boolean
): (number, number, number?) -> (number, number)
	return function(a, b, given)
		local word = word16(given)
		local x, y = lifted(flushed16(a, word)), lifted(flushed16(b, word))
		local r, found = f(x, y, word)
		return if back then lowered(r) else r, found
	end
end

local function unary16(
	f: (number, number?) -> (number, number)
): (number, number?) -> (number, number)
	local lift = lifting(function(a: number, _: number, word: number?)
		return f(a, word)
	end, true)
	return function(w, word)
		return lift(w, 0, word)
	end
end

-- Bit 5 marks the first step of a conversion to an integer or of `fmlal`: FZ16 counts and AHP
-- doesn't.
local function widen16(w: number, word: number?): (number, number)
	local size = bit32.band(w, 0x7FFF)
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

-- A conversion flushes its operand by FZ and never its result.
local function halving(word: number?): number?
	return word and bit32.band(word, bit32.bnot(FTZ))
end

local function halve32(w: number, given: number?): (number, number)
	local word = halving(given)
	local r, flags = Float.halve32(w, before(word))
	if isNan16(r) and isNan32(w) and word and bit32.btest(word, DEFAULT_NAN) then
		r = 0x7E00
	end
	return r, raised(flags, word, tiny32(w))
end

local function halve64(lo: number, hi: number, given: number?): (number, number)
	local word = halving(given)
	local r, flags = Float.halve64(lo, hi, before(word))
	if isNan16(r) and isNan64(lo, hi) and word and bit32.btest(word, DEFAULT_NAN) then
		r = 0x7E00
	end
	return r, raised(flags, word, tiny64(lo, hi))
end

--- f32 to bf16, the top half of an f32.
local function brain32(w: number, word: number?): (number, number)
	local size, top = bit32.band(w, 0x7FFFFFFF), bit32.rshift(w, 16)
	if size > 0x7F800000 then
		local flags = if word and not bit32.btest(w, QUIET32) then IE else 0
		return if word and bit32.btest(word, DEFAULT_NAN) then 0x7FC0 else bit32.bor(top, 0x40),
			flags
	elseif word and tiny32(w) and bit32.btest(word, DAZ) then
		return bit32.band(top, 0x8000), DE
	end
	local rest, mode = w % 0x10000, if word then word % 4 else 0
	if rest == 0 then
		return top, 0
	end
	local up
	if mode == 0 then
		up = rest + top % 2 > 0x8000
	else
		up = mode == (if w >= SIGN then 1 else 2)
	end
	local r = if up then top + 1 else top
	if not word then
		return r, 0
	elseif r % 0x8000 == 0x7F80 then
		return r, OE + PE
	end
	return r, if tiny32(w) then UE + PE else PE
end

-- Toward zero with the last bit set if anything was dropped, but past the largest is infinity.
local function odd(w: number, flags: number): number
	if isNan32(w) then
		return DEFAULT_NAN32
	elseif bit32.btest(flags, OE) then
		return bit32.band(w, SIGN) + 0x7F800000
	elseif bit32.btest(flags, PE) and not bit32.btest(flags, UE) then
		return bit32.bor(w, 1)
	end
	return w
end

local function ordinary32(x: number): boolean
	return x == 0 or math.abs(x) >= 2 ^ -126 and math.abs(x) < 2 ^ 126
end

local function value32(w: number): number
	buffer.writeu32(scratch, 0, w)
	return buffer.readf32(scratch, 0)
end

-- `x + y` rounded to odd as an f32, for ordinary numbers, or nil if that isn't one.
local function oddSum(x: number, y: number): number?
	local z = x + y
	if not ordinary32(z) then
		return nil
	end
	local bb = z - x
	local err = (x - (z - bb)) + (y - bb)
	buffer.writef32(scratch, 0, z)
	local w = buffer.readf32(scratch, 0)
	if w == z and err == 0 then
		return w
	end
	local word = buffer.readu32(scratch, 0)
	if math.abs(w) > math.abs(z) or w == z and (err < 0) == (z > 0) then
		word -= 1
	end
	return value32(bit32.bor(word, 1))
end

--- `c` plus the products of the two bf16 in `a` and `b`, each step rounded to odd.
local function braindot32(c: number, a: number, b: number): number
	local alo, ahi = value32(a % 0x10000 * 0x10000), value32(bit32.band(a, 0xFFFF0000))
	local blo, bhi = value32(b % 0x10000 * 0x10000), value32(bit32.band(b, 0xFFFF0000))
	local z = value32(c)
	if
		ordinary32(alo)
		and ordinary32(ahi)
		and ordinary32(blo)
		and ordinary32(bhi)
		and ordinary32(alo * blo)
		and ordinary32(ahi * bhi)
		and ordinary32(z)
	then
		local products = oddSum(alo * blo, ahi * bhi)
		local sum = if products then oddSum(z, products) else nil
		if sum then
			buffer.writef32(scratch, 0, sum)
			return buffer.readu32(scratch, 0)
		end
	end
	local word = 3 + FTZ + DAZ + DEFAULT_NAN
	local high = odd(Float.mul32(bit32.band(a, 0xFFFF0000), bit32.band(b, 0xFFFF0000), word))
	local low = odd(Float.mul32(a % 0x10000 * 0x10000, b % 0x10000 * 0x10000, word))
	return odd(Float.add32(c, odd(Float.add32(low, high, word)), word))
end

local function estimate16(root: boolean)
	local lift = unary16(estimate32(root))
	return function(w: number, given: number?): (number, number)
		local word = word16(given)
		local size, sign = bit32.band(w, 0x7FFF), bit32.band(w, 0x8000)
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

local ArmFloat = table.clone(Float) :: typeof(Float) & {
	rcp64: (number, number, number?) -> (number, number, number),
	rsqrt64: (number, number, number?) -> (number, number, number),
	min16: (number, number, number?) -> (number, number),
	max16: (number, number, number?) -> (number, number),
	compare16: (number, number, number?) -> (number, number),
	integral16: (number, number?) -> (number, number),
	widen16: (number, number?) -> (number, number),
	brain32: (number, number?) -> (number, number),
	braindot32: (number, number, number) -> number,
	rcp16: (number, number?) -> (number, number),
	rsqrt16: (number, number?) -> (number, number),
}
ArmFloat.rcp32, ArmFloat.rsqrt32 = estimate32(false), estimate32(true)
ArmFloat.rcp64, ArmFloat.rsqrt64 = estimate64(false), estimate64(true)
ArmFloat.add64, ArmFloat.add32 = binary64(Float.add64), binary32(Float.add32)
ArmFloat.sub64, ArmFloat.sub32 = binary64(Float.sub64), binary32(Float.sub32)
ArmFloat.mul64, ArmFloat.mul32 = binary64(Float.mul64), binary32(Float.mul32)
ArmFloat.div64, ArmFloat.div32 = binary64(Float.div64), binary32(Float.div32)
ArmFloat.sqrt64, ArmFloat.sqrt32 = unary64(Float.sqrt64), unary32(Float.sqrt32)
ArmFloat.fma64, ArmFloat.fma32 = fma64, fma32
ArmFloat.integral64, ArmFloat.integral32 = unary64(Float.integral64), unary32(Float.integral32)
ArmFloat.compare64, ArmFloat.compare32 = compare64, compare32
ArmFloat.truncate64, ArmFloat.truncate32 = toInt64(Float.truncate64), toInt32(Float.truncate32)
ArmFloat.round64, ArmFloat.round32 = toInt64(Float.round64), toInt32(Float.round32)
ArmFloat.widen32, ArmFloat.narrow64 = widen32, narrow64
ArmFloat.min64, ArmFloat.max64 = pick64(true), pick64(false)
ArmFloat.min32, ArmFloat.max32 = pick32(true), pick32(false)
ArmFloat.add16 = binary16(Float.add16)
ArmFloat.sub16 = binary16(Float.sub16)
ArmFloat.mul16 = binary16(Float.mul16)
ArmFloat.div16 = binary16(Float.div16)
ArmFloat.sqrt16, ArmFloat.fma16 = sqrt16, fma16
ArmFloat.min16 = lifting(pick32(true), true)
ArmFloat.max16 = lifting(pick32(false), true)
function ArmFloat.fromInt16(lo: number, hi: number, bits: number, given: number?): (number, number)
	local word = word16(given)
	local w, flags = Float.fromInt16(lo, hi, bits, before(word))
	return w, raised16(flags, word)
end
ArmFloat.compare16 = lifting(compare32, false)
ArmFloat.integral16 = unary16(unary32(Float.integral32))
ArmFloat.widen16, ArmFloat.halve32, ArmFloat.halve64 = widen16, halve32, halve64
ArmFloat.brain32, ArmFloat.braindot32 = brain32, braindot32
ArmFloat.rcp16 = estimate16(false)
ArmFloat.rsqrt16 = estimate16(true)

return ArmFloat
