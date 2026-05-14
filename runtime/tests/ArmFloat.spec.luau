--!strict
local ArmFloat = require("../src/ArmFloat")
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
