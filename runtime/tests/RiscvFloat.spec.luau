--!strict
local RiscvFloat = require("../src/RiscvFloat")
local expect = require("./expect")

local function words(label: string, expected: { number }, ...: number)
	local actual = { ... }
	for i, want in expected do
		expect.eq(actual[i], want, `{label} word {i}`)
	end
end

return {
	canonicalNan = function()
		words("0/0", { 0, 0x7FF80000 }, RiscvFloat.div64(0, 0, 0, 0))
		words("NaN payload", { 0, 0x7FF80000 }, RiscvFloat.add64(0x123, 0xFFF80000, 0, 0x3FF00000))
		words("f32 sqrt -1", { 0x7FC00000, 1 }, RiscvFloat.sqrt32(0xBF800000, 0))
		words("widen NaN", { 0, 0x7FF80000 }, RiscvFloat.widen32(0xFFC00123))
		words("1/3 is untouched", { 0x3EAAAAAB }, RiscvFloat.div32(0x3F800000, 0x40400000))
	end,
	minMax = function()
		words("min NaN, 1", { 0, 0x3FF00000 }, RiscvFloat.min64(0, 0x7FF80000, 0, 0x3FF00000))
		words("max 1, NaN", { 0, 0x3FF00000 }, RiscvFloat.max64(0, 0x3FF00000, 0, 0x7FF80000))
		words("min NaN, NaN", { 0, 0x7FF80000 }, RiscvFloat.min64(1, 0x7FF00000, 0, 0xFFF80000))
		words("min +0, -0", { 0, 0x80000000 }, RiscvFloat.min64(0, 0, 0, 0x80000000))
		words("max -0, +0", { 0, 0 }, RiscvFloat.max64(0, 0x80000000, 0, 0))
		words("min 1, 2", { 0, 0x3FF00000 }, RiscvFloat.min64(0, 0x40000000, 0, 0x3FF00000))
		words("f32 min sNaN raises", { 0x3F800000, 1 }, RiscvFloat.min32(0x7F800001, 0x3F800000, 0))
		words(
			"f32 max qNaN is quiet",
			{ 0x3F800000, 0 },
			RiscvFloat.max32(0x7FC00000, 0x3F800000, 0)
		)
		words("f32 max -0, +0", { 0 }, RiscvFloat.max32(0x80000000, 0))
	end,
}
