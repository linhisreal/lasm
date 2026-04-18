--!strict
local Runtime = require("../src")
local expect = require("./expect")

local Float = Runtime.Float
local MAX = 0xFFFFFFFF

local function words(label: string, expected: { number }, ...: number)
	local actual = { ... }
	for i, want in expected do
		expect.eq(actual[i], want, `{label} word {i}`)
	end
end

return {
	arithmetic64 = function()
		words("1.5+2.25", { 0, 0x400E0000 }, Float.add64(0, 0x3FF80000, 0, 0x40020000))
		words(
			"0.1+0.2",
			{ 0x33333334, 0x3FD33333 },
			Float.add64(0x9999999A, 0x3FB99999, 0x9999999A, 0x3FC99999)
		)
		words("1-1 is +0", { 0, 0 }, Float.sub64(0, 0x3FF00000, 0, 0x3FF00000))
		words("-0*1 is -0", { 0, 0x80000000 }, Float.mul64(0, 0x80000000, 0, 0x3FF00000))
		words("1/0", { 0, 0x7FF00000 }, Float.div64(0, 0x3FF00000, 0, 0))
		words("0/0 is the default NaN", { 0, 0xFFF80000 }, Float.div64(0, 0, 0, 0))
		words("sqrt -1", { 0, 0xFFF80000 }, Float.sqrt64(0, 0xBFF00000))
	end,
	arithmetic32 = function()
		words("0.1+0.2", { 0x3E99999A }, Float.add32(0x3DCCCCCD, 0x3E4CCCCD))
		words("1/3", { 0x3EAAAAAB }, Float.div32(0x3F800000, 0x40400000))
		words("sqrt 2", { 0x3FB504F3 }, Float.sqrt32(0x40000000))
		words("0/0", { 0xFFC00000 }, Float.div32(0, 0))
		words("1/-0", { 0xFF800000 }, Float.div32(0x3F800000, 0x80000000))
	end,
	subnormals = function()
		words("smallest f64 doubled", { 2, 0 }, Float.add64(1, 0, 1, 0))
		words("smallest f32 doubled", { 2 }, Float.add32(1, 1))
		words("f32 subnormal halves to even", { 0 }, Float.mul32(1, 0x3F000000))
		words("f32 1.5 subnormal ulps round to even", { 2 }, Float.mul32(3, 0x3F000000))
	end,
	minMax = function()
		words("min", { 0, 0x3FF00000 }, Float.min64(0, 0x3FF00000, 0, 0x40000000))
		words("max", { 0x40000000 }, Float.max32(0x3F800000, 0x40000000))
		words("min of NaN gives second", { 0x3F800000 }, Float.min32(0xFFC00000, 0x3F800000))
		words("min of zeros gives second", { 0x80000000 }, Float.min32(0, 0x80000000))
	end,
	compare = function()
		expect.eq(Float.compare64(0, 0x40000000, 0, 0x3FF00000), 0, "greater")
		expect.eq(Float.compare64(0, 0x3FF00000, 0, 0x40000000), 1, "less")
		expect.eq(Float.compare32(0, 0x80000000), 2, "0 equals -0")
		expect.eq(Float.compare32(0x7FC00000, 0), 3, "unordered")
	end,
	narrowAndWiden = function()
		words("tie rounds to even", { 0x3F800000 }, Float.narrow64(0x10000000, 0x3FF00000))
		words("above tie rounds up", { 0x3F800002 }, Float.narrow64(0x30000000, 0x3FF00000))
		words("overflow", { 0x7F800000 }, Float.narrow64(0x8800759C, 0x7E37E43C))
		words("NaN", { 0xFFC00000 }, Float.narrow64(0, 0x7FF80000))
		words("widen 0.1f", { 0xA0000000, 0x3FB99999 }, Float.widen32(0x3DCCCCCD))
		words("widen subnormal", { 0, 0x36A00000 }, Float.widen32(1))
		words("widen -inf", { 0, 0xFFF00000 }, Float.widen32(0xFF800000))
	end,
	fromInt = function()
		words("-1 to f64", { 0, 0xBFF00000 }, Float.fromInt64(MAX, MAX, 64))
		words("int32 -1 to f64", { 0, 0xBFF00000 }, Float.fromInt64(MAX, 0, 32))
		words("2^60+1 rounds", { 0, 0x43B00000 }, Float.fromInt64(1, 0x10000000, 64))
		words("int64 max to f32", { 0x5F000000 }, Float.fromInt32(MAX, 0x7FFFFFFF, 64))
		words("rounds once to f32", { 0x5B800001 }, Float.fromInt32(1, 0x01000001, 64))
		words("int64 min to f64", { 0, 0xC3E00000 }, Float.fromInt64(0, 0x80000000, 64))
	end,
	toInt = function()
		words("trunc -2.5", { 0xFFFFFFFE, MAX }, Float.truncate64(0, 0xC0040000, 64))
		words("trunc -2.5 to 32", { 0xFFFFFFFE, 0 }, Float.truncate64(0, 0xC0040000, 32))
		words("round -2.5", { 0xFFFFFFFE, MAX }, Float.round64(0, 0xC0040000, 64))
		words("round 3.5", { 4, 0 }, Float.round64(0, 0x400C0000, 64))
		words("round 2.5f", { 2, 0 }, Float.round32(0x40200000, 32))
		words("1e20 out of range", { 0, 0x80000000 }, Float.truncate64(0x78B58C40, 0x4415AF1D, 64))
		words("NaN to 32", { 0x80000000, 0 }, Float.truncate32(0x7FC00000, 32))
		words("2^31 to 32", { 0x80000000, 0 }, Float.truncate64(0, 0x41E00000, 32))
		words("-2^31 to 32", { 0x80000000, 0 }, Float.truncate64(0, 0xC1E00000, 32))
		words("2^62 to 64", { 0, 0x40000000 }, Float.truncate64(0, 0x43D00000, 64))
	end,
}
