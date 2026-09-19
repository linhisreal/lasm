--!strict
-- What AVX-512 does to one float: each function takes the immediate, a control word (0 for none)
-- and its sources as pairs of words, and gives the result's two words and the exceptions raised.
local Approximations = require("./Approximations")
local Float = require("./Float")

type Num = Float.Num
type Control = Float.Control
type Format = Float.Format

export type Lane = (
	imm: number,
	word: number,
	alo: number,
	ahi: number,
	blo: number,
	bhi: number,
	clo: number,
	chi: number
) -> (number, number, number)

local fp = Float
local x = Float.exact
local band, bor, btest, extract = bit32.band, bit32.bor, bit32.btest, bit32.extract

local TWO_32 = 4294967296
local SIGN = 0x80000000
local IE, DE, ZE, OE, PE = 1, 2, 4, 8, 32

local FORMATS: { [number]: Format } = { [16] = x.F16, [32] = x.F32, [64] = x.F64 }

-- `vrcp14` and `vrsqrt14` as Intel computes them: 64 lines, by the top bits of the fraction. The
-- starts are in units of 2^-19 below 1; a root has 32 lines for even exponents, then 32 for odd.
local RECIP_START = {
	18,
	8088,
	15904,
	23492,
	30862,
	38006,
	44958,
	51704,
	58272,
	64652,
	70868,
	76912,
	82796,
	88526,
	94114,
	99564,
	104870,
	110050,
	115096,
	120030,
	124842,
	129542,
	134128,
	138618,
	143000,
	147284,
	151466,
	155568,
	159574,
	163498,
	167336,
	171094,
	174768,
	178374,
	181900,
	185364,
	188752,
	192074,
	195332,
	198526,
	201652,
	204730,
	207746,
	210702,
	213602,
	216458,
	219256,
	222004,
	224702,
	227354,
	229960,
	232512,
	235032,
	237506,
	239932,
	242326,
	244672,
	246982,
	249258,
	251486,
	253682,
	255846,
	257978,
	260078,
}
local RECIP_SLOPE = {
	1009,
	977,
	949,
	921,
	893,
	869,
	843,
	821,
	797,
	777,
	755,
	735,
	717,
	699,
	681,
	663,
	647,
	631,
	617,
	601,
	587,
	573,
	561,
	547,
	535,
	523,
	513,
	501,
	491,
	479,
	469,
	459,
	451,
	441,
	433,
	423,
	415,
	407,
	399,
	391,
	385,
	377,
	369,
	363,
	357,
	349,
	343,
	337,
	331,
	325,
	319,
	315,
	309,
	303,
	299,
	293,
	289,
	285,
	279,
	275,
	271,
	267,
	263,
	259,
}
local ROOT_START = {
	27,
	8035,
	15679,
	22994,
	30006,
	36733,
	43191,
	49395,
	55370,
	61123,
	66669,
	72016,
	77186,
	82186,
	87013,
	91689,
	96221,
	100609,
	104869,
	109004,
	113015,
	116913,
	120700,
	124385,
	127973,
	131465,
	134862,
	138182,
	141413,
	144558,
	147637,
	150634,
	153583,
	159243,
	164648,
	169824,
	174776,
	179533,
	184099,
	188491,
	192711,
	196777,
	200703,
	204487,
	208143,
	211674,
	215091,
	218393,
	221597,
	224705,
	227717,
	230635,
	233473,
	236230,
	238912,
	241516,
	244050,
	246519,
	248925,
	251270,
	253551,
	255783,
	257956,
	260078,
}
local ROOT_SLOPE = {
	1001,
	955,
	915,
	877,
	841,
	807,
	775,
	747,
	719,
	693,
	669,
	647,
	625,
	603,
	585,
	567,
	549,
	533,
	517,
	501,
	487,
	473,
	461,
	449,
	437,
	425,
	415,
	403,
	393,
	385,
	375,
	367,
	707,
	675,
	647,
	619,
	595,
	571,
	549,
	527,
	509,
	491,
	473,
	457,
	441,
	427,
	413,
	401,
	389,
	377,
	365,
	355,
	345,
	335,
	325,
	317,
	309,
	301,
	293,
	285,
	279,
	271,
	265,
	259,
}

local Lanes: { [string]: Lane } = {}

-- MXCSR's flush bits don't apply to halves.
local function controlOf(bits: number, word: number): Control
	return x.control(if bits == 16 then band(word, 0xFFFFFFF3) else word)
end

local function optional(word: number): number?
	return if word == 0 then nil else word
end

local function each(name: string, f: (bits: number) -> Lane)
	for bits in FORMATS do
		Lanes[name .. bits] = f(bits)
	end
end

local basic = fp :: any

for _, op in { "add", "sub", "mul", "div" } do
	local run = basic[op .. "16"]
	Lanes[op .. "16"] = function(_, word, a, _, b)
		local r, flags = run(a, b, if word == 0 then nil else band(word, 0xFFFFFFF3))
		return r, 0, flags
	end
end

Lanes.sqrt16 = function(_, word, a)
	local r, flags = fp.sqrt16(a, if word == 0 then nil else band(word, 0xFFFFFFF3))
	return r, 0, flags
end

local function order(c: Control, a: Num, b: Num): number
	if a.nan or b.nan then
		if a.snan or b.snan or c.signaling then
			x.raise(c, IE)
		end
		return 3
	end
	x.denormals({ a, b }, c)
	local p, q = x.value(a), x.value(b)
	return if p > q then 0 elseif p < q then 1 else 2
end

for name, wanted in { min16 = 1, max16 = 0 } :: { [string]: number } do
	Lanes[name] = function(_, word, a, _, b)
		local c = controlOf(16, word)
		c.signaling = true
		local r = order(c, x.decode(x.F16, a, 0, false), x.decode(x.F16, b, 0, false))
		return if r == wanted then a else b, 0, x.raised(c)
	end
end

-- Bit 0 of the immediate makes a quiet NaN invalid too.
Lanes.order16 = function(imm, word, a, _, b)
	local c = controlOf(16, word)
	c.signaling = imm == 1
	local r = order(c, x.decode(x.F16, a, 0, false), x.decode(x.F16, b, 0, false))
	return r, 0, x.raised(c)
end

-- Bits 0 and 1 of the immediate are the signs of `fma`, and 2 and 3 those of odd lanes, which
-- the caller moves down.
Lanes.fma16 = function(imm, word, a, _, b, _, z)
	local r, flags =
		fp.fma16(a, b, z, band(imm, 3), if word == 0 then nil else band(word, 0xFFFFFFF3))
	return r, 0, flags
end

each("scalef", function(bits)
	local f = FORMATS[bits]
	return function(_, word, alo, ahi, blo, bhi)
		local c = controlOf(bits, word)
		local a, b = x.decode(f, alo, ahi, c.daz), x.decode(f, blo, bhi, c.daz)
		if not a.nan and not b.nan then
			-- A denormal in the second source raises nothing.
			x.denormals({ a }, c)
		end
		local lo, hi
		if a.snan or b.snan or (a.nan and not b.inf) or (b.nan and not a.nan) then
			local nlo, nhi = x.nanOf(f, { a, b }, c)
			lo, hi = nlo :: number, nhi
		elseif a.nan then
			if b.neg then
				lo, hi = x.pack(f, false, 0, 0)
			else
				lo, hi = x.infinity(f, false)
			end
		elseif b.inf then
			if if b.neg then a.inf else a.m == 0 and not a.inf then
				x.raise(c, IE)
				lo, hi = x.defaultNan(f)
			elseif b.neg then
				lo, hi = x.pack(f, a.neg, 0, 0)
			else
				lo, hi = x.infinity(f, a.neg)
			end
		elseif a.inf or a.m == 0 then
			lo, hi = a.lo, a.hi
		else
			local by = math.clamp(math.floor(x.value(b)), -5000, 5000)
			lo, hi = x.round(f, a.neg, x.limbs(a.m), a.e + by, c)
		end
		return lo, hi, x.raised(c)
	end
end)

-- The exponent of a finite number that isn't 0, and its fraction bits below the leading 1.
local function normalized(f: Format, a: Num): (number, number)
	local _, e = math.frexp(a.m)
	return a.e + e - 1, a.m * 2 ^ (f.p - e) - 2 ^ (f.p - 1)
end

each("getexp", function(bits)
	local f = FORMATS[bits]
	return function(_, word, alo, ahi)
		local c = controlOf(bits, word)
		local a = x.decode(f, alo, ahi, c.daz)
		local lo, hi
		if a.nan then
			local nlo, nhi = x.nanOf(f, { a }, c)
			lo, hi = nlo :: number, nhi
		elseif a.inf then
			lo, hi = x.infinity(f, false)
		elseif a.m == 0 then
			lo, hi = x.infinity(f, true)
		else
			x.denormals({ a }, c)
			local e = normalized(f, a)
			if e == 0 then
				lo, hi = 0, 0
			else
				lo, hi = x.round(f, e < 0, x.limbs(math.abs(e)), 0, c)
			end
		end
		return lo, hi, x.raised(c)
	end
end)

each("getmant", function(bits)
	local f = FORMATS[bits]
	local bias = 1 - f.emin - f.p + 1
	return function(imm, word, alo, ahi)
		local c = controlOf(bits, word)
		local a = x.decode(f, alo, ahi, c.daz)
		local neg = a.neg and not btest(imm, 4)
		local lo, hi
		if a.nan then
			local nlo, nhi = x.nanOf(f, { a }, c)
			lo, hi = nlo :: number, nhi
		elseif a.neg and btest(imm, 8) and (a.inf or a.m ~= 0) then
			x.raise(c, IE)
			lo, hi = x.defaultNan(f)
		elseif a.inf or a.m == 0 then
			lo, hi = x.pack(f, neg, bias, 0)
		else
			x.denormals({ a }, c)
			local e, fraction = normalized(f, a)
			local interval = imm % 4
			local down = if interval == 0
				then false
				elseif interval == 1 then e % 2 == 1
				elseif interval == 2 then true
				else fraction >= 2 ^ (f.p - 2)
			lo, hi = x.pack(f, neg, if down then bias - 1 else bias, fraction)
		end
		return lo, hi, x.raised(c)
	end
end)

-- `a` rounded to a multiple of 2^-M, with M in the top half of the immediate.
local function scaled(imm: number, a: Num, c: Control): (number, boolean)
	local n = table.clone(a)
	n.e += imm // 16
	return x.integer(n, if btest(imm, 4) then c.mode else imm % 4)
end

each("rndscale", function(bits)
	local f = FORMATS[bits]
	return function(imm, word, alo, ahi)
		local c = controlOf(bits, word)
		local a = x.decode(f, alo, ahi, c.daz)
		local lo, hi = a.lo, a.hi
		if a.nan then
			local nlo, nhi = x.nanOf(f, { a }, c)
			lo, hi = nlo :: number, nhi
		elseif not a.inf and a.m ~= 0 and a.e + imm // 16 < 0 then
			local q, inexact = scaled(imm, a, c)
			if inexact and not btest(imm, 8) then
				x.raise(c, PE)
			end
			if q == 0 then
				lo, hi = x.pack(f, a.neg, 0, 0)
			else
				local quiet = table.clone(c)
				lo, hi = x.round(f, a.neg, x.limbs(q), -(imm // 16), quiet)
			end
		end
		return lo, hi, x.raised(c)
	end
end)

each("reduce", function(bits)
	local f = FORMATS[bits]
	return function(imm, word, alo, ahi)
		local c = controlOf(bits, word)
		local a = x.decode(f, alo, ahi, c.daz)
		local lo, hi
		if a.nan then
			local nlo, nhi = x.nanOf(f, { a }, c)
			lo, hi = nlo :: number, nhi
		elseif a.inf then
			lo, hi = x.pack(f, false, 0, 0)
		else
			local whole = a
			if a.e + imm // 16 < 0 then
				whole = x.constant(a.neg, (scaled(imm, a, c)), -(imm // 16))
			end
			local one = x.constant(false, 1, 0)
			if not btest(imm, 4) then
				c.mode = imm % 4
			end
			lo, hi = x.fused(f, a, one, whole, 2, c)
			c.flags = band(c.flags, if btest(imm, 8) then IE + DE else IE + DE + PE)
		end
		return lo, hi, x.raised(c)
	end
end)

each("range", function(bits)
	local f = FORMATS[bits]
	return function(imm: number, word: number, alo: number, ahi: number, blo: number, bhi: number)
		local c = controlOf(bits, word)
		local a, b = x.decode(f, alo, ahi, c.daz), x.decode(f, blo, bhi, c.daz)
		if a.snan or b.snan then
			x.raise(c, IE)
			local lo, hi = x.quieted(f, if a.snan then a else b)
			return lo, hi, x.raised(c)
		elseif a.nan and b.nan then
			local lo, hi = x.quieted(f, a)
			return lo, hi, x.raised(c)
		end
		local pick
		if a.nan or b.nan then
			pick = if a.nan then b else a
		else
			x.denormals({ a, b }, c)
			local p, q = x.value(a), x.value(b)
			local kind = imm % 4
			if kind >= 2 then
				local s, t = math.abs(p), math.abs(q)
				if s ~= t then
					p, q = s, t
				end
				kind -= 2
			end
			local first
			if p == q then
				first = if a.neg == b.neg then true else a.neg == (kind == 0)
			else
				first = (p < q) == (kind == 0)
			end
			pick = if first then a else b
		end
		local lo, hi = pick.lo, pick.hi
		local mode = imm // 4 % 4
		if mode ~= 1 then
			local neg = if mode == 0 then a.neg else mode == 3
			if bits == 64 then
				hi = band(hi, 0x7FFFFFFF) + (if neg then SIGN else 0)
			else
				lo = band(lo, 0x7FFFFFFF) + (if neg then SIGN else 0)
			end
		end
		return lo, hi, x.raised(c)
	end
end)

local TOKENS = { quiet = 0, signaling = 1, zero = 2, one = 3, low = 4, high = 5, neg = 6, pos = 7 }
-- Which bits of the immediate raise something for a token, and what.
local FIXUP_RAISES: { [number]: { number } } = {
	[TOKENS.zero] = { ZE, IE },
	[TOKENS.one] = { 0, 0, ZE, IE },
	[TOKENS.signaling] = { 0, 0, 0, 0, IE },
	[TOKENS.low] = { 0, 0, 0, 0, 0, IE },
	[TOKENS.neg] = { 0, 0, 0, 0, 0, 0, IE },
	[TOKENS.high] = { 0, 0, 0, 0, 0, 0, 0, IE },
}
local FIXED: { [number]: number } = {
	[9] = -1,
	[10] = 1,
	[11] = 0.5,
	[12] = 90,
	[13] = math.pi / 2,
}

for _, bits in { 32, 64 } do
	local f = FORMATS[bits]
	Lanes["fixupimm" .. bits] = function(
		imm: number,
		word: number,
		alo: number,
		ahi: number,
		blo: number,
		bhi: number,
		table32: number
	): (number, number, number)
		local c = controlOf(bits, word)
		local b = x.decode(f, blo, bhi, c.daz)
		local size = x.value(b)
		local token = if b.nan
			then if b.snan then TOKENS.signaling else TOKENS.quiet
			elseif b.inf then if b.neg then TOKENS.low else TOKENS.high
			elseif size == 0 then TOKENS.zero
			elseif size == 1 then TOKENS.one
			elseif b.neg then TOKENS.neg
			else TOKENS.pos
		for i, flag in FIXUP_RAISES[token] or {} do
			if extract(imm, i - 1) == 1 then
				x.raise(c, flag)
			end
		end
		local pick = extract(table32, 4 * token, 4)
		local lo, hi
		if pick == 0 then
			lo, hi = alo, ahi
		elseif pick == 1 then
			lo, hi = b.lo, b.hi
		elseif pick == 2 then
			if b.nan then
				lo, hi = x.quieted(f, b)
			elseif bits == 64 then
				lo, hi = b.lo, bor(b.hi, 0x7FF80000)
			else
				lo, hi = bor(b.lo, 0x7FC00000), 0
			end
		elseif pick == 3 then
			lo, hi = x.defaultNan(f)
		elseif pick <= 6 then
			lo, hi = x.infinity(f, if pick == 6 then b.neg else pick == 4)
		elseif pick <= 8 then
			lo, hi = x.pack(f, pick == 7, 0, 0)
		elseif pick >= 14 then
			lo, hi = x.pack(f, pick == 15, f.emax - f.emin + 1, 2 ^ (f.p - 1) - 1)
		else
			local fixed = buffer.create(8)
			if bits == 64 then
				buffer.writef64(fixed, 0, FIXED[pick])
			else
				buffer.writef32(fixed, 0, FIXED[pick])
			end
			lo, hi = buffer.readu32(fixed, 0), buffer.readu32(fixed, 4)
		end
		return lo, hi :: number, x.raised(c)
	end
end

-- 1 - n / 2^17, as Intel's approximation of 1 / x or 1 / sqrt(x) without the exponents.
local function below(starts: { number }, slopes: { number }, line: number, i: number): number
	return (starts[line + 1] * 128 - 1 + slopes[line + 1] * i) // 512
end

local function approximate(f: Format, bits: number, root: boolean, half: boolean): Lane
	return function(_, word, alo, ahi)
		local c = controlOf(bits, word)
		local a = x.decode(f, alo, ahi, c.daz)
		local lo, hi: number
		if a.nan then
			lo, hi = x.quieted(f, a)
		elseif a.inf then
			if root and a.neg then
				lo, hi = x.defaultNan(f)
			else
				lo, hi = x.pack(f, a.neg, 0, 0)
			end
		elseif a.m == 0 then
			lo, hi = x.infinity(f, a.neg)
		elseif root and a.neg then
			lo, hi = x.defaultNan(f)
		else
			local e, fraction = normalized(f, a)
			local top = math.floor(math.ldexp(fraction, 17 - f.p))
			local n
			if fraction == 0 and not (root and e % 2 == 1) then
				n = 0
			elseif root then
				top //= 2
				local line = top // 1024 + (if e % 2 == 1 then 32 else 0)
				n = below(ROOT_START, ROOT_SLOPE, line, top % 1024)
			else
				n = below(RECIP_START, RECIP_SLOPE, top // 1024, top % 1024)
			end
			local by = if root then -(e // 2) else -e
			-- The bit below the 17 makes a half round up from the middle.
			local m = 2 * (131072 - n) + (if half and n > 0 then 1 else 0)
			local quiet = table.clone(c)
			quiet.mode = 0
			lo, hi = x.round(f, a.neg, x.limbs(m), by - 18, quiet)
		end
		return lo, hi, 0
	end
end

for _, bits in { 32, 64 } do
	Lanes[`rcp14_{bits}`] = approximate(FORMATS[bits], bits, false, false)
	Lanes[`rsqrt14_{bits}`] = approximate(FORMATS[bits], bits, true, false)
end
Lanes.rcp16 = approximate(x.F16, 16, false, true)
Lanes.rsqrt16 = approximate(x.F16, 16, true, true)

-- The three coefficients of each parabola that approximates `1/x`, `1/sqrt(x)` or `2^x`, scaled so
-- that a value is a whole number.
local function parabolas(op: "rcp" | "rsqrt" | "exp2"): { number }
	local text = if op == "rcp"
		then Approximations.rcp
		elseif op == "rsqrt" then Approximations.rsqrt
		else Approximations.exp2
	local out = {}
	local slope, first = if op == "exp2" then 0 else 4194304, if op == "exp2" then 32768 else 131072
	for at = 1, #text, 19 do
		table.insert(out, (tonumber(string.sub(text, at, at + 8), 16) :: number) * first)
		table.insert(out, (tonumber(string.sub(text, at + 9, at + 14), 16) :: number) - slope)
		table.insert(out, tonumber(string.sub(text, at + 15, at + 18), 16) :: number)
	end
	return out
end

-- The Xeon Phi approximations, as Intel computes them: `at` picks a parabola with its high bits,
-- and its low 22 are the place on it. Denormals are zeros both ways, unflagged.
local function precise(bits: number, op: "rcp" | "rsqrt" | "exp2"): Lane
	local f = FORMATS[bits]
	local largest = f.emax + f.p - 1
	local least = 2 ^ (1 - largest)
	local both = buffer.create(8)
	local lines: { number }? = nil
	local function look(at: number): number
		local known = lines or parabolas(op)
		lines = known
		local line, z = 3 * (at // 4194304), at % 4194304
		return known[line + 1] + known[line + 2] * z + known[line + 3] * (z * z // 16777216)
	end
	return function(_, word, alo, ahi)
		local c = controlOf(bits, word)
		local a = x.decode(f, alo, ahi, true)
		local lo, hi: number
		if a.nan then
			if a.snan then
				x.raise(c, IE)
			end
			lo, hi = x.quieted(f, a)
			return lo, hi, x.raised(c)
		elseif op == "rsqrt" and a.neg and a.m ~= 0 then
			x.raise(c, IE)
			lo, hi = x.defaultNan(f)
			return lo, hi, x.raised(c)
		elseif op ~= "exp2" and a.m == 0 then
			x.raise(c, ZE)
			lo, hi = x.infinity(f, a.neg)
			return lo, hi, x.raised(c)
		end
		local r
		if op == "exp2" then
			local v = if a.inf then math.huge else math.ldexp(a.m, a.e)
			v = if a.neg then -v else v
			if v >= largest + 1 then
				r = math.huge
				x.raise(c, if a.inf then 0 else OE)
			elseif v < -largest - 1 then
				r = 0
			else
				-- 24 bits of the fraction count, rounded to even.
				local n = v * 16777216
				local whole = n // 1
				local rest = n - whole
				n = if rest > 0.5 or rest == 0.5 and whole % 2 == 1 then whole + 1 else whole
				local fraction = n % 16777216
				r = if fraction == 0 and rest == 0 then 1 else look(fraction * 16) / 2 ^ 44
				buffer.writef32(both, 0, r)
				local power = n // 16777216
				r = buffer.readf32(both, 0)
				if power > largest or power == largest and r == 2 then
					r = math.huge
					x.raise(c, OE)
				else
					r = math.ldexp(r, power)
				end
			end
		elseif a.inf then
			r = 0
		else
			-- The number is `m * 2^e` with `m` from 1 up to 2.
			local m, e = math.frexp(a.m)
			m, e = 2 * m, e - 1 + a.e
			-- The top 30 bits of the fraction.
			local at = (m - 1) * 1073741824 // 1
			if op == "rsqrt" then
				local even = e % 2 == 0
				r = if m == 1 and even
					then 1
					else look(if even then at + 1073741824 else at) / 2 ^ 50
				r = math.ldexp(r, -(e // 2))
			else
				r = math.ldexp(if m == 1 then 1 else look(at) / 2 ^ 50, -e)
			end
		end
		if bits == 32 then
			buffer.writef32(both, 0, r)
			r = buffer.readf32(both, 0)
		end
		r = if r < least then 0 else r
		r = if a.neg and op == "rcp" then -r else r
		if bits == 64 then
			buffer.writef64(both, 0, r)
			return buffer.readu32(both, 0), buffer.readu32(both, 4), x.raised(c)
		end
		buffer.writef32(both, 0, r)
		return buffer.readu32(both, 0), 0, x.raised(c)
	end
end

for _, bits in { 32, 64 } do
	Lanes[`rcp28_{bits}`] = precise(bits, "rcp")
	Lanes[`rsqrt28_{bits}`] = precise(bits, "rsqrt")
	Lanes[`exp2_{bits}`] = precise(bits, "exp2")
end

-- A complex number is two halves in a word, the real part low.
local function complex(conjugate: boolean, onto: boolean): Lane
	return function(_, word, first, _, second, _, third)
		local w = if word == 0 then nil else band(word, 0xFFFFFFF3)
		local a, b = first, second
		if onto then
			a, b = second, third
		end
		local ar, ai = band(a, 0xFFFF), a // 65536
		local br, bi = band(b, 0xFFFF), b // 65536
		local re, im, f1, f2, f3, f4
		if onto then
			re, f1 = fp.fma16(ar, br, band(first, 0xFFFF), 0, w)
			im, f2 = fp.fma16(ai, br, first // 65536, 0, w)
		else
			re, f1 = fp.mul16(ar, br, w)
			im, f2 = fp.mul16(ai, br, w)
		end
		re, f3 = fp.fma16(ai, bi, re, if conjugate then 0 else 1, w)
		im, f4 = fp.fma16(ar, bi, im, if conjugate then 1 else 0, w)
		return im * 65536 + re, 0, bor(f1, f2, f3, f4)
	end
end

Lanes.fmulc32 = complex(false, false)
Lanes.fcmulc32 = complex(true, false)
Lanes.fmaddc32 = complex(false, true)
Lanes.fcmaddc32 = complex(true, true)

-- Brain floats round to nearest and flush denormals, whatever MXCSR says, and raise nothing.
local FLUSH = 12

Lanes.dotbf32 = function(_, _, sum, _, a, _, b)
	local high = band(a, 0xFFFF0000)
	local low = band(a, 0xFFFF) * 65536
	local r = fp.fma32(high, band(b, 0xFFFF0000), sum, 0, FLUSH)
	r = fp.fma32(low, band(b, 0xFFFF) * 65536, r, 0, FLUSH)
	return r, 0, 0
end

Lanes.f32tobf16 = function(_, _, a)
	local size = band(a, 0x7FFFFFFF)
	local top = a // 65536
	if size > 0x7F800000 then
		return bor(top, 0x40), 0, 0
	elseif size < 0x800000 then
		return band(top, 0x8000), 0, 0
	end
	local rest = a % 65536
	if rest > 0x8000 or (rest == 0x8000 and top % 2 == 1) then
		top += 1
	end
	return top, 0, 0
end

Lanes.f16tof32 = function(_, word, a)
	local r, flags = fp.widen16(a, optional(word))
	local size = band(a, 0x7FFF)
	if size > 0 and size < 0x400 then
		local c = controlOf(16, word)
		x.raise(c, DE)
		flags = x.raised(c)
	end
	return r, 0, flags
end

Lanes.f16tof64 = function(_, word, a)
	local c = controlOf(16, word)
	local r, flags = fp.widen16(a, optional(word))
	local size = band(a, 0x7FFF)
	if size > 0 and size < 0x400 then
		x.raise(c, DE)
		flags = x.raised(c)
	end
	local lo, hi = fp.widen32(r)
	return lo, hi, flags
end

Lanes.f32tof16 = function(_, word, a)
	local r, flags = fp.halve32(a, if word == 0 then nil else band(word, 0xFFFFFFFB))
	return r, 0, flags
end

Lanes.f64tof16 = function(_, word, lo, hi)
	local r, flags = fp.halve64(lo, hi, if word == 0 then nil else band(word, 0xFFFFFFFB))
	return r, 0, flags
end

local function toInteger(from: number, to: number, signed: boolean, truncate: boolean): Lane
	local f = FORMATS[from]
	local least, limit = 0, 2 ^ to
	if signed then
		least, limit = -2 ^ (to - 1), 2 ^ (to - 1)
	end
	return function(_, word, alo, ahi)
		local c = controlOf(from, word)
		local a = x.decode(f, alo, ahi, c.daz)
		local q, inexact = 0, false
		if not a.nan and not a.inf then
			q, inexact = x.integer(a, if truncate then 3 else c.mode)
			q = if a.neg then -q else q
		end
		if a.nan or a.inf or q < least or q >= limit then
			x.raise(c, IE)
			local flags = x.raised(c)
			if not signed then
				return 2 ^ math.min(to, 32) - 1, 0xFFFFFFFF, flags
			end
			return if to == 64 then 0 else 2 ^ (to - 1), SIGN, flags
		end
		if inexact then
			x.raise(c, PE)
		end
		local hi = math.floor(q / TWO_32)
		return (q - hi * TWO_32) % 2 ^ math.min(to, 32), hi % TWO_32, x.raised(c)
	end
end

local function fromInteger(from: number, to: number, signed: boolean): Lane
	local convert = basic["fromInt" .. to] :: (...number) -> ...number
	return function(_, word, lo, hi)
		local w = if word == 0 and to ~= 16
			then nil
			elseif to == 16 then band(word, 0xFFFFFFF3)
			else word
		local bits, double = 64, false
		if from ~= 64 then
			hi = 0
			if signed and lo >= 2 ^ (from - 1) then
				lo, hi = lo + TWO_32 - 2 ^ from, 0xFFFFFFFF
			end
		elseif not signed and hi >= SIGN then
			-- Halved with its last bit kept, it rounds the same and fits a signed integer.
			local odd = lo % 2
			lo = bor(lo // 2 + hi % 2 * SIGN, odd)
			hi //= 2
			double = true
		end
		if to == 64 then
			local rlo, rhi, flags = convert(lo, hi, bits, w :: number)
			return rlo, if double then rhi + 0x100000 else rhi, flags
		end
		local r, flags = convert(lo, hi, bits, w :: number)
		return if double and to == 32 then r + 0x800000 else r, 0, flags
	end
end

for from in FORMATS do
	for to in { [16] = true, [32] = true, [64] = true } do
		if to == 16 and from ~= 16 then
			continue
		end
		for sign, signed in { i = true, u = false } :: { [string]: boolean } do
			Lanes[`f{from}to{sign}{to}`] = toInteger(from, to, signed, false)
			Lanes[`tf{from}to{sign}{to}`] = toInteger(from, to, signed, true)
			Lanes[`{sign}{to}tof{from}`] = fromInteger(to, from, signed)
		end
	end
end

-- Bit `c` is the result for compare code `c`: 0 greater, 1 less, 2 equal, 3 unordered.
local PREDICATES = { 4, 2, 6, 8, 11, 13, 9, 7, 12, 10, 14, 0, 3, 5, 1, 15 }

local function comparison(bits: number): Lane
	local f = FORMATS[bits]
	return function(imm, word, alo, ahi, blo, bhi)
		local result
		local flags = 0
		if word == 0 and bits == 64 then
			result = fp.compare64(alo, ahi, blo, bhi)
		elseif word == 0 and bits == 32 then
			result = fp.compare32(alo, blo)
		else
			local c = controlOf(bits, word)
			local low = band(imm, 3)
			c.signaling = (low == 1 or low == 2) ~= btest(imm, 16)
			result = order(c, x.decode(f, alo, ahi, c.daz), x.decode(f, blo, bhi, c.daz))
			flags = x.raised(c)
		end
		return extract(PREDICATES[imm % 16 + 1], result), 0, flags
	end
end

--- Tests that give one bit a lane.
local Tests: { [string]: Lane } = {}

for bits in FORMATS do
	Tests[`cmp{bits}`] = comparison(bits)
	local f = FORMATS[bits]
	Tests[`class{bits}`] = function(imm, word, lo, hi)
		local a = x.decode(f, lo, hi, bits ~= 16 and btest(word, 8))
		local class
		if a.nan then
			class = if a.snan then 128 else 1
		elseif a.inf then
			class = if a.neg then 16 else 8
		elseif a.m == 0 then
			class = if a.neg then 4 else 2
		else
			class = (if a.denormal then 32 else 0) + (if a.neg then 64 else 0)
		end
		return if btest(imm, class) then 1 else 0, 0, 0
	end
end

return { lanes = Lanes, tests = Tests }
