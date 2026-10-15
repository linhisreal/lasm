--!strict
local RiscvFloat = require("../src/riscv/RiscvFloat")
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
	halves = function()
		words("f16 sNaN", { 0x7FC00000, 1 }, RiscvFloat.widen16(0x7D01, 0))
		words("f16 smallest", { 0x33800000, 0 }, RiscvFloat.widen16(1, 0))
		words("f16 -65504", { 0xC77FE000, 0 }, RiscvFloat.widen16(0xFBFF, 0))
		words("bf16 NaN", { 0x7FC0, 0 }, RiscvFloat.brain32(0xFFC00001, 0))
		words("bf16 tie to even", { 0x3F80, 32 }, RiscvFloat.brain32(0x3F808000, 0))
		words("bf16 tie away", { 0x3F81, 32 }, RiscvFloat.brain32(0x3F808000, 128))
		words("bf16 overflow", { 0x7F80, 40 }, RiscvFloat.brain32(0x7F7FFFFF, 0))
	end,
	invalidProductPlusNan = function()
		-- Infinity times zero is invalid even when a quiet NaN is added to it.
		local infinity, nan = 0x7F800000, 0x7FC00000
		words("f32", { nan, 1 }, RiscvFloat.fma32(infinity, 0, nan, 0, 0))
		words("f32 numbers", { nan, 0 }, RiscvFloat.fma32(infinity, infinity, nan, 0, 0))
		words("f16", { 0x7E00, 1 }, RiscvFloat.fma16(0, 0x7C00, 0x7E00, 0, 0))
		words(
			"f64",
			{ 0, 0x7FF80000, 1 },
			RiscvFloat.fma64(0, 0, 0, 0x7FF00000, 0, 0x7FF80000, 0, 0)
		)
	end,
	underflowAfterRounding = function()
		words("rounds to normal", { 0x80, 32 }, RiscvFloat.brain32(0x7FC000, 0))
		words("just below", { 0x80, 48 }, RiscvFloat.brain32(0x7FBFFF, 0))
		words("up", { 0x80, 48 }, RiscvFloat.brain32(0x7F8000, 2))
	end,
}
