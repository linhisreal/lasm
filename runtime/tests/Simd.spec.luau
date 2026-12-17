--!strict
local Runtime = require("../src")
local expect = require("./expect")

local Simd = Runtime.Simd

local function words(label: string, expected: { number }, ...: number)
	local actual = { ... }
	for i, want in expected do
		expect.eq(actual[i], want, `{label} word {i}`)
	end
end

return {
	arithmetic = function()
		words("bytes wrap", { 0x00FF0100 }, Simd.add8(0x7FFF00FF, 0, 0, 0, 0x81000101, 0, 0, 0))
		words(
			"signed words saturate",
			{ 0x80007FFF },
			Simd.adds16(0x80017FFE, 0, 0, 0, 0xFFF00010, 0, 0, 0)
		)
		words(
			"unsigned bytes saturate",
			{ 0x000000EF },
			Simd.subu8(0x000010F0, 0, 0, 0, 0x00002001, 0, 0, 0)
		)
		words("quad carries", { 0, 1, 0, 0 }, Simd.add64(0xFFFFFFFF, 0, 0, 0, 1, 0, 0, 0))
		words("low dword product", { 0xFFFFFFFE }, Simd.mullo32(0xFFFFFFFF, 0, 0, 0, 2, 0, 0, 0))
		words(
			"unsigned wide product",
			{ 1, 0xFFFFFFFE },
			Simd.mulwide32(0xFFFFFFFF, 0, 0, 0, 0xFFFFFFFF, 0, 0, 0)
		)
		words("pmulhrsw", { 0x4000 }, Simd.mulhrs16(0x4000, 0, 0, 0, 0x7FFF, 0, 0, 0))
	end,
	shifts = function()
		words(
			"arithmetic past width fills sign",
			{ 0xFFFF0000 },
			Simd.sar16(0x80000001, 0, 0, 0, 16, 0)
		)
		words("logical past width clears", { 0, 0 }, Simd.shl64(1, 0, 1, 0, 64, 0))
		words("bytes left", { 0x00000100, 0, 0, 0 }, Simd.shlbytes8(1, 0, 0, 0, 1))
		words("per-element counts", { 2, 0 }, Simd.shlv32(1, 1, 0, 0, 1, 32, 0, 0))
	end,
	lanes = function()
		words(
			"pshufb",
			{ 0x00000304 },
			Simd.shufflebytes8(0x04030201, 0, 0, 0, 0x80800203, 0, 0, 0)
		)
		words("packuswb", { 0xFFFF007F }, Simd.packu16(0x8000007F, 0x00FF7FFF, 0, 0, 0, 0, 0, 0))
		words("unpack low dwords", { 1, 5, 2, 6 }, Simd.unpacklo32(1, 2, 3, 4, 5, 6, 7, 8))
		words(
			"sign-extend bytes to dwords",
			{ 0xFFFFFF80, 1 },
			Simd.extends8(0x0180, 0, 0, 0, 32, 0)
		)
		words("movemask", { 0x8001 }, Simd.movemask8(0x80, 0, 0, 0x80000000))
		words("extract byte", { 0x22, 0 }, Simd.extract8(0x33221100, 0, 0, 0, 2))
		words("insert quad", { 1, 2, 9, 8 }, Simd.insert64(1, 2, 3, 4, 9, 8, 1))
		words("vpermd", { 8, 1 }, Simd.permute832(1, 2, 3, 4, 5, 6, 7, 8, 7, 8, 0, 0, 0, 0, 0, 0))
		words("ptest gives ZF and CF", { 3 }, Simd.test8(0, 0, 0, 0, 0, 0, 0, 0))
		words(
			"phminposuw",
			{ 0x00020001 },
			Simd.minpos16(0x00050009, 0x00020001, 0x00070001, 0x00080006)
		)
	end,

	strings = function()
		local text = { 0x6C6C6568, 0x77202C6F, 0x646C726F, 0 }
		local set = { 0x6F2C, 0, 0, 0 }
		local function cmpstr(bits: number, a: { number }, b: { number }, ...: number): ...number
			return Simd["cmpstr" .. bits](a[1], a[2], a[3], a[4], b[1], b[2], b[3], b[4], ...)
		end
		words("first of a set", { 0x130, 0, 0, 0, 4, 7 }, cmpstr(8, set, text, 0, 0, 0x100))
		words(
			"substring",
			{ 0x08, 0, 0, 0, 3, 7 },
			cmpstr(8, { 0x6F6C, 0, 0, 0 }, text, 0, 0, 0x10C)
		)
		words(
			"lowercase range, explicit lengths, byte mask",
			{ 0xFFFFFFFF, 0xFF, 0, 0, 4, 15 },
			cmpstr(8, { 0x7A61, 0, 0, 0 }, text, 2, 0xFFFFFFFB, 0x44)
		)
		words(
			"words, masked negative, last index",
			{ 0xFFFF0000, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 7, 7 },
			cmpstr(16, { 0x00620061, 0, 0, 0 }, { 0x00630061, 0, 0, 0 }, 0, 0, 0x179)
		)
	end,
}
