--!strict
local ArmFloat = require("../src/arm/ArmFloat")
local expect = require("./expect")

local function words(label: string, expected: { number }, ...: number)
	local actual = { ... }
	for i, want in expected do
		expect.eq(actual[i], want, `{label} word {i}`)
	end
end

return {
	defaultNan = function()
		words("0/0", { 0, 0x7FF80000 }, ArmFloat.div64(0, 0, 0, 0))
		words("f32 sqrt -1", { 0x7FC00000, 1 }, ArmFloat.sqrt32(0xBF800000, 0))
		words("inf - inf", { 0x7FC00000 }, ArmFloat.sub32(0x7F800000, 0x7F800000))
		words("1/3 is untouched", { 0x3EAAAAAB }, ArmFloat.div32(0x3F800000, 0x40400000))
	end,
	propagation = function()
		words(
			"payload kept",
			{ 0x123, 0xFFF80000 },
			ArmFloat.add64(0x123, 0xFFF80000, 0, 0x3FF00000)
		)
		words("second NaN", { 0x7FC00005 }, ArmFloat.mul32(0x3F800000, 0x7FC00005))
		words("signaling before quiet", { 0x7FC00009 }, ArmFloat.add32(0x7FC00001, 0x7F800009))
		words("f32 sNaN quieted", { 0xFFC00002, 1 }, ArmFloat.add32(0xFF800002, 0x3F800000, 0))
		words(
			"fma addend first",
			{ 0x7FC00003 },
			ArmFloat.fma32(0x7FC00001, 0x3F800000, 0x7FC00003, 0)
		)
		words(
			"fmsub negates the product's NaN",
			{ 0xFFC00001 },
			ArmFloat.fma32(0x7FC00001, 0x3F800000, 0x3F800000, 1)
		)
	end,
	neon = function()
		local neon = 0x400C
		words("denormals are zero", { 0 }, ArmFloat.add32(1, 0x007FFFFF, neon))
		words("the sign stays", { 0x80000000 }, ArmFloat.max32(0x80000001, 0x80000002, neon))
		words("rounds up to normal", { 0 }, ArmFloat.mul32(0x3F000400, 0x00FFF800, neon))
		words("so does VFP", { 0, 16 }, ArmFloat.mul32(0x3F000400, 0x00FFF800, 12))
		words("default NaN", { 0x7FC00000 }, ArmFloat.sub32(0xFFC12345, 0, neon))
		words("fmin NaN", { 0x7FC00000 }, ArmFloat.min32(0x7F812345, 0, neon))
		words("frint NaN", { 0x7FC00000 }, ArmFloat.integral32(0xFFC12345, neon))
		words("frintp denormal", { 0 }, ArmFloat.integral32(1, neon + 2))
	end,
	status = function()
		local word = 0x20000
		words("1/3 is inexact", { 0x3EAAAAAB, 32 }, ArmFloat.div32(0x3F800000, 0x40400000, word))
		words("up", { 0x3EAAAAAB }, ArmFloat.div32(0x3F800000, 0x40400000, word + 2))
		words("down", { 0x3EAAAAAA }, ArmFloat.div32(0x3F800000, 0x40400000, word + 1))
		words("a denormal alone raises nothing", { 1, 0 }, ArmFloat.add32(1, 0, word))
		words("flushing one does", { 0, 2 }, ArmFloat.add32(1, 0, word + 12))
		words("a flushed result", { 0, 16 }, ArmFloat.mul32(0x00800000, 0x3F000000, word + 4))
		words("the estimate of 0", { 0x7F800000, 4 }, ArmFloat.rcp32(0, word))
		words(
			"inf * 0 + NaN",
			{ 0x7FC00000, 1 },
			ArmFloat.fma32(0x7F800000, 0, 0x7FC00001, 0, word)
		)
		words("default NaN", { 0x7FC00000, 0 }, ArmFloat.add32(0xFFC00123, 0, word + 0x4000))
	end,
	half = function()
		for w = 0, 0xFFFF do
			if bit32.band(w, 0x7FFF) <= 0x7C00 then
				local back = ArmFloat.halve32((ArmFloat.widen16(w)))
				if back ~= w then
					error(`{w} came back as {back}`)
				end
			end
		end
		words("1 + 2^-11 ties to even", { 0x3C00 }, ArmFloat.add16(0x3C00, 0x1000))
		words("1 + 3 * 2^-11 ties up", { 0x3C02 }, ArmFloat.add16(0x3C01, 0x1000))
		words("65519 to f16", { 0x7BFF }, ArmFloat.halve32(0x477FEF00))
		words("65520 to f16", { 0x7C00 }, ArmFloat.halve32(0x477FF000))
		words("65536 to AHP", { 0x7C00, 0 }, ArmFloat.halve32(0x47800000, 0x28000))
		words("a NaN keeps its sign", { 0xFE01 }, ArmFloat.mul16(0xFC01, 0x3C00))
		words("fma rounds once", { 0x3C01 }, ArmFloat.fma16(0x3C01, 0x3C00, 0x0001, 0))
		words("FZ16 raises nothing for an operand", { 0, 0 }, ArmFloat.add16(1, 0, 0x30000))
		words("3 / 2^2 at once", { 0x3A00, 0 }, ArmFloat.fromInt16(3, 0, 32 + 2 * 256, 0x20000))
	end,
	minMax = function()
		words("fmin NaN, 1", { 0, 0x7FF80000 }, ArmFloat.min64(0, 0x7FF80000, 0, 0x3FF00000, 0))
		words("fminnm NaN, 1", { 0, 0x3FF00000 }, ArmFloat.min64(0, 0x7FF80000, 0, 0x3FF00000, 64))
		words("fmaxnm 1, NaN", { 0, 0x3FF00000 }, ArmFloat.max64(0, 0x3FF00000, 0, 0x7FF80000, 64))
		words(
			"fminnm sNaN propagates",
			{ 0x7FC00001, 1 },
			ArmFloat.min32(0x7F800001, 0x3F800000, 64)
		)
		words("fmin +0, -0", { 0, 0x80000000 }, ArmFloat.min64(0, 0, 0, 0x80000000, 0))
		words("fmax -0, +0", { 0 }, ArmFloat.max32(0x80000000, 0, 0))
		words("fmin 2, 1", { 0, 0x3FF00000 }, ArmFloat.min64(0, 0x40000000, 0, 0x3FF00000, 0))
		words("fmax 1, 2", { 0x40000000 }, ArmFloat.max32(0x3F800000, 0x40000000, 0))
	end,
}
