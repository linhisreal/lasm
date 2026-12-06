--!strict
const expect = require("./expect")
const Runtime = require("@lasm")

const Simd = Runtime.Simd

const function words(label: string, expected: { number }, ...: number)
	const actual = { ... }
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
		const a = { 0x094D03C8, 0x1200FF8C, 0x04FA3D63, 0xBE078021 }
		const b = { 0x8C21FA0A, 0x11C96300, 0xDEB40740, 0x0331800F }
		words(
			"mpsadbw",
			{ 0x026B01F2, 0x018700E3, 0x01A900C7, 0x00990270 },
			Simd.mpsad8(a[1], a[2], a[3], a[4], b[1], b[2], b[3], b[4], 5)
		)
	end,

	strings = function()
		const text = { 0x6C6C6568, 0x77202C6F, 0x646C726F, 0 }
		const set = { 0x6F2C, 0, 0, 0 }
		const function cmpstr(bits: number, a: { number }, b: { number }, ...: number): ...number
			return Simd["cmpstr" .. bits](a[1], a[2], a[3], a[4], b[1], b[2], b[3], b[4], ...)
		end

		words("first of a set", { 0x130, 0, 0, 0, 4, 7 }, cmpstr(8, set, text, 0, 0, 0x100))
		words("substring", { 0x08, 0, 0, 0, 3, 7 }, cmpstr(8, {
			0x6F6C,
			0,
			0,
			0
		}, text, 0, 0, 0x10C))
		words("lowercase range, explicit lengths, byte mask", {
			0xFFFFFFFF,
			0xFF,
			0,
			0,
			4,
			15
		}, cmpstr(8, { 0x7A61, 0, 0, 0 }, text, 2, 0xFFFFFFFB, 0x44))
		words("words, masked negative, last index", {
			0xFFFF0000,
			0xFFFFFFFF,
			0xFFFFFFFF,
			0xFFFFFFFF,
			7,
			7
		}, cmpstr(16, { 0x00620061, 0, 0, 0 }, { 0x00630061, 0, 0, 0 }, 0, 0, 0x179))
	end,
	crypto = function()
		const state = { 0x03020100, 0x07060504, 0x0B0A0908, 0x0F0E0D0C }
		const key = { 0x13121110, 0x17161514, 0x1B1A1918, 0x1F1E1D1C }
		const function round(name: string): ...number
			return Simd[name](
				state[1],
				state[2],
				state[3],
				state[4],
				key[1],
				key[2],
				key[3],
				key[4]
			)
		end

		words("aesenc", { 0x564E7B7A, 0x46257838, 0x7A47C0A8, 0x433F813B }, round("aesenc8"))
		words(
			"aesenclast",
			{ 0x65757A73, 0x6CBD14E6, 0xDE6DCE28, 0x347161E2 },
			round("aesenclast8")
		)
		words("aesdec", { 0x0F84B203, 0x793F0C3A, 0xA9E8560F, 0x4E85A0DA }, round("aesdec8"))
		words(
			"aesdeclast",
			{ 0x2BB1E242, 0x89C11C24, 0xE0702FA7, 0xCABB5D9D },
			round("aesdeclast8")
		)
		words(
			"aesimc",
			{ 0x0D080F0A, 0x090C0B0E, 0x05000702, 0x01040306 },
			Simd.aesimc8(state[1], state[2], state[3], state[4])
		)
		words("aeskeygenassist", {
			0xC56F6BF2,
			0xF2C56F5D,
			0x76ABD7FE,
			0xFE76ABE1
		}, Simd.aeskeygen8(state[1], state[2], state[3], state[4], 0x36))
		words("pclmulqdq high by low", {
			0x00A91880,
			0x00CD18E4,
			0x00B91890,
			0x00DD18F4
		}, Simd.clmul64(state[1], state[2], state[3], state[4], key[1], key[2], key[3], key[4], 1))
		const ones = 0xFFFFFFFF
		words("pclmulqdq all ones", {
			0x55555555,
			0x55555555,
			0x55555555,
			0x55555555
		}, Simd.clmul64(ones, ones, ones, ones, ones, ones, ones, ones, 0))
		words("crc32b", { 0x3E2FBCCF }, Simd.crc8(0xFFFFFFFF, 0x61, 0))
		-- "12345678" then "9", the check value of zip's CRC.
		const zip = Simd.crcieee64(0xFFFFFFFF, 0x34333231, 0x38373635)
		words("crc32b", { 0xCBF43926 }, bit32.bnot((Simd.crcieee8(zip, 0x39, 0))))
		words("aesmc undoes aesimc", {
			0x03020100,
			0x07060504,
			0x0B0A0908,
			0x0F0E0D0C
		}, Simd.aesmc8(Simd.aesimc8(0x03020100, 0x07060504, 0x0B0A0908, 0x0F0E0D0C)))
		words("crc32q", { 0x9F787F65 }, Simd.crc64(0xFFFFFFFF, 0x34333231, 0x38373635))
	end,
}
