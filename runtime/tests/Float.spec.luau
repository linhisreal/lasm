--!strict
const expect = require("./expect")
const Runtime = require("@lasm")

const ArmFloat = require("@lasm/arm/ArmFloat")
const RiscvFloat = require("@lasm/riscv/RiscvFloat")

const Float = Runtime.Float
const MAX = 0xFFFFFFFF

const function words(label: string, expected: { number }, ...: number)
	const actual = { ... }
	for i, want in expected do
		expect.eq(actual[i], want, `{label} word {i}`)
	end
end

return {
	everyArchHasEveryFunction = function()
		const all: { [string]: any } = Float :: any
		for name, value in all do
			expect.eq(type((ArmFloat :: any)[name]), type(value), `ArmFloat.{name}`)
			expect.eq(type((RiscvFloat :: any)[name]), type(value), `RiscvFloat.{name}`)
		end
	end,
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
	roundsOnceWithFlags = function()
		-- 1 + 2^-24 is halfway between two floats, and what is past it decides.
		words(
			"just above",
			{ 0x3F800001, 32 },
			Float.fma32(0x33800001, 0x3F800000, 0x3F800000, 0, 0)
		)
		words("halfway", { 0x3F800000, 32 }, Float.fma32(0x33800000, 0x3F800000, 0x3F800000, 0, 0))
		words(
			"above by a product's last bits",
			{ 0x3F800001, 32 },
			Float.fma32(0x3F800001, 0x3F800001, 0xB3FFFFFF, 0, 0)
		)
		words(
			"the last bit of a 106-bit product",
			{ 1, 0x3FF00000, 32 },
			Float.fma64(1, 0x3CA00000, 0, 0x3FF00000, 0, 0x3FF00000, 0, 0)
		)
		words(
			"exact",
			{ 0, 0x401C0000, 0 },
			Float.fma64(0, 0x40000000, 0, 0x40080000, 0, 0x3FF00000, 0, 0)
		)
		words(
			"a third",
			{ 0x55555555, 0x3FD55555, 32 },
			Float.div64(0, 0x3FF00000, 0, 0x40080000, 0)
		)
		words("a half", { 0, 0x3FE00000, 0 }, Float.div64(0, 0x3FF00000, 0, 0x40000000, 0))
		words("the root of 2", { 0x3FB504F3, 32 }, Float.sqrt32(0x40000000, 0))
		words("the root of 4", { 0x40000000, 0 }, Float.sqrt32(0x40800000, 0))
	end,
	tiesAway = function()
		words(
			"1 + half ulp away",
			{ 1, 0x3FF00000, 32 },
			Float.add64(0, 0x3FF00000, 0, 0x3CA00000, 128)
		)
		words(
			"1 + half ulp even",
			{ 0, 0x3FF00000, 32 },
			Float.add64(0, 0x3FF00000, 0, 0x3CA00000, 0)
		)
		words("2.5 rounds to 3", { 3, 0, 32 }, Float.round64(0, 0x40040000, 32, 128))
		words("-2.5 rounds to -3", { 0xFFFFFFFD, 0, 32 }, Float.round64(0, 0xC0040000, 32, 128))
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
		words("NaN keeps its sign", { 0x7FC00000 }, Float.narrow64(0, 0x7FF80000))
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
	nanPayloads = function()
		words("first NaN wins", { 1, 0x7FF80000 }, Float.add64(1, 0x7FF00000, 2, 0x7FF80000))
		words("second NaN quieted", { 5, 0xFFF80000 }, Float.mul64(0, 0x3FF00000, 5, 0xFFF00000))
		words("f32 NaN quieted", { 0x7FC00001 }, Float.sub32(0x3F800000, 0x7F800001))
		words("sqrt keeps payload", { 0x7FC00002 }, Float.sqrt32(0x7F800002))
		words("widen keeps payload", { 0x20000000, 0x7FF80000 }, Float.widen32(0x7F800001))
		words("narrow keeps payload", { 0xFFC00001 }, Float.narrow64(0x20000000, 0xFFF00000))
		words("invalid gives default", { 0, 0xFFF80000 }, Float.sub64(0, 0x7FF00000, 0, 0x7FF00000))
	end,
	roundingModes = function()
		words("1/3 down", { 0x55555555, 0x3FD55555 }, Float.div64(0, 0x3FF00000, 0, 0x40080000, 1))
		words("1/3 up", { 0x55555556, 0x3FD55555 }, Float.div64(0, 0x3FF00000, 0, 0x40080000, 2))
		words(
			"-1/3 toward zero",
			{ 0x55555555, 0xBFD55555 },
			Float.div64(0, 0xBFF00000, 0, 0x40080000, 3)
		)
		words("f32 1/3 down", { 0x3EAAAAAA }, Float.div32(0x3F800000, 0x40400000, 1))
		words("1-1 down is -0", { 0, 0x80000000 }, Float.sub64(0, 0x3FF00000, 0, 0x3FF00000, 1))
		words("overflow down", { MAX, 0x7FEFFFFF }, Float.mul64(MAX, 0x7FEFFFFF, 0, 0x40000000, 1))
		words("overflow up", { 0, 0x7FF00000 }, Float.mul64(MAX, 0x7FEFFFFF, 0, 0x40000000, 2))
		words("sqrt 2 up", { 0x667F3BCD, 0x3FF6A09E }, Float.sqrt64(0, 0x40000000, 2))
		words("1+tiny up", { 1, 0x3FF00000 }, Float.add64(0, 0x3FF00000, 1, 0, 2))
		words("narrow down", { 0x3DCCCCCC }, Float.narrow64(0x9999999A, 0x3FB99999, 1))
		words("2^53+1 up", { 1, 0x43400000 }, Float.fromInt64(1, 0x00200000, 64, 2))
		words("round 2.5 up", { 3, 0 }, Float.round64(0, 0x40040000, 64, 2))
	end,
	integral = function()
		words("floor -2.5", { 0, 0xC0080000 }, Float.integral64(0, 0xC0040000, 1))
		words("ceil -0.5 is -0", { 0, 0x80000000 }, Float.integral64(0, 0xBFE00000, 2))
		words("nearest 2.5f", { 0x40000000 }, Float.integral32(0x40200000, 0))
		words(
			"trunc 1e300",
			{ 0x8800759C, 0x7E37E43C },
			Float.integral64(0x8800759C, 0x7E37E43C, 3)
		)
	end,
	fma = function()
		const tenth, ten, one = 0x9999999A, 0x40240000, 0x3FF00000
		words(
			"0.1*10-1 rounds once",
			{ 0, 0x3C900000 },
			Float.fma64(tenth, 0x3FB99999, 0, ten, 0, one, 2)
		)
		words("f32 0.1*10-1", { 0x32800000 }, Float.fma32(0x3DCCCCCD, 0x41200000, 0x3F800000, 2))
		words("-(2*3)+1", { 0, 0xC0140000 }, Float.fma64(0, 0x40000000, 0, 0x40080000, 0, one, 1))
		words("inf*0+1", { 0, 0xFFF80000 }, Float.fma64(0, 0x7FF00000, 0, 0, 0, one, 0))
		words(
			"NaN in c kept unnegated",
			{ 3, 0x7FF80000 },
			Float.fma64(0, one, 0, one, 3, 0x7FF00000, 3)
		)
		words("1*1+2^-60 up", { 1, one }, Float.fma64(0, one, 0, one, 0, 0x3C300000, 0, 2))
		words("tiny*tiny up", { 1, 0 }, Float.fma64(1, 0, 1, 0, 0, 0, 0, 2))
		words("1*1-1 down is -0", { 0, 0x80000000 }, Float.fma64(0, one, 0, one, 0, one, 2, 1))
		words(
			"MAX*2 toward zero",
			{ MAX, 0x7FEFFFFF },
			Float.fma64(MAX, 0x7FEFFFFF, 0, 0x40000000, 0, 0, 0, 3)
		)
	end,
	control = function()
		const one = 0x3FF00000
		words("1/0 raises divide by zero", { 0, 0x7FF00000, 4 }, Float.div64(0, one, 0, 0, 0))
		words("0/0 raises invalid", { 0, 0xFFF80000, 1 }, Float.div64(0, 0, 0, 0, 0))
		words(
			"MAX*2 overflows",
			{ 0, 0x7FF00000, 0x28 },
			Float.mul64(MAX, 0x7FEFFFFF, 0, 0x40000000, 0)
		)
		words("tiny*0.5 underflows", { 0, 0x32 }, Float.mul32(1, 0x3F000000, 0))
		words("tiny+0 is a denormal operand", { 1, 0, 2 }, Float.add64(1, 0, 0, 0, 0))
		words("FTZ flushes", { 0, 0, 0x30 }, Float.mul64(0, 0x00100000, 0, 0x3FE00000, 4))
		words("DAZ reads zero", { 0, 0, 0 }, Float.add64(1, 0, 0, 0, 8))
		words("quiet compare", { 3, 0 }, Float.compare32(0x7FC00000, 0, 0))
		words("signaling compare", { 3, 1 }, Float.compare32(0x7FC00000, 0, 16))
		words("roundsd without inexact", { 0, 0x40000000, 0 }, Float.integral64(0, 0x40040000, 32))
		words("cvttsd2si of NaN", { 0, 0x80000000, 1 }, Float.truncate64(0, 0x7FF80000, 64, 0))
		expect.errors(function()
			Float.div64(0, one, 0, 0, 0x400)
		end, "lasm: floating-point exception: ZE")
	end,
	approximate = function()
		const inputs = {
			0x40400000,
			0xBDCCCCCD,
			1,
			0x7F800000,
			0x7F800001,
			0x7E967699,
			0x40800000,
			0xBF800000,
		}
		const rcp = { 0x3EAAA000, 0xC1200000, 0x7F800000, 0, 0x7FC00001, 0, 0x3E7FF000, 0xBF7FF000 }
		const rsqrt = {
			0x3F13C800,
			0xFFC00000,
			0x7F800000,
			0,
			0x7FC00001,
			0x1FEC2000,
			0x3EFFF000,
			0xFFC00000,
		}
		for i, x in inputs do
			words(`rcp {i}`, { rcp[i], 0 }, Float.rcp32(x, 0x3F80))
			words(`rsqrt {i}`, { rsqrt[i], 0 }, Float.rsqrt32(x))
		end
	end,
	widenHalf = function()
		words("largest", { 0x477FE000, 0 }, Float.widen16(0x7BFF))
		words("smallest", { 0xB3800000, 0 }, Float.widen16(0x8001))
		words("signaling NaN", { 0xFFC02000, 1 }, Float.widen16(0xFC01, 32))
	end,
}
