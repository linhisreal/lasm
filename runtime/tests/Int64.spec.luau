--!strict
local Runtime = require("../src")
local expect = require("./expect")

local Int64 = Runtime.Int64
local MAX = 0xFFFFFFFF

local function words(label: string, expected: { number }, ...: number)
	local actual = { ... }
	for i, want in expected do
		expect.eq(actual[i], want, `{label} word {i}`)
	end
end

return {
	mulu = function()
		words("max*max", { 1, 0, 0xFFFFFFFE, MAX }, Int64.mulu(MAX, MAX, MAX, MAX))
		words("small", { 6, 0, 0, 0 }, Int64.mulu(2, 0, 3, 0))
	end,
	muls = function()
		words("-1*-1", { 1, 0, 0, 0 }, Int64.muls(MAX, MAX, MAX, MAX))
		words("-2*3", { 0xFFFFFFFA, MAX, MAX, MAX }, Int64.muls(0xFFFFFFFE, MAX, 3, 0))
		words(
			"int64max squared",
			{ 1, 0, MAX, 0x3FFFFFFF },
			Int64.muls(MAX, 0x7FFFFFFF, MAX, 0x7FFFFFFF)
		)
	end,
	divu = function()
		words("10/3", { 3, 0, 1, 0 }, Int64.divu(10, 0, 0, 0, 3, 0, 64))
		words("2^64/3", { 0x55555555, 0x55555555, 1, 0 }, Int64.divu(0, 0, 1, 0, 3, 0, 64))
		words("max/max", { 1, 0, 0, 0 }, Int64.divu(MAX, MAX, 0, 0, MAX, MAX, 64))
	end,
	divs = function()
		words(
			"-7/2",
			{ 0xFFFFFFFD, MAX, MAX, MAX },
			Int64.divs(0xFFFFFFF9, MAX, MAX, MAX, 2, 0, 64)
		)
		words("7/-2", { 0xFFFFFFFD, MAX, 1, 0 }, Int64.divs(7, 0, 0, 0, 0xFFFFFFFE, MAX, 64))
		words("-2^64/3", { 0xAAAAAAAB, 0xAAAAAAAA, MAX, MAX }, Int64.divs(0, 0, MAX, MAX, 3, 0, 64))
	end,
	narrowQuotients = function()
		words("255/1 fits 8", { 255, 0, 0, 0 }, Int64.divu(255, 0, 0, 0, 1, 0, 8))
		expect.errors(function()
			Int64.divu(256, 0, 0, 0, 1, 0, 8)
		end, "lasm: divide error")
		words(
			"-128 fits 8",
			{ 0xFFFFFF80, MAX, 0, 0 },
			Int64.divs(0xFFFFFF80, MAX, MAX, MAX, 1, 0, 8)
		)
		expect.errors(function()
			Int64.divs(128, 0, 0, 0, 1, 0, 8)
		end, "lasm: divide error")
		expect.errors(function()
			Int64.divu(0, 1, 0, 0, 1, 0, 32)
		end, "lasm: divide error")
	end,
	divideErrors = function()
		expect.errors(function()
			Int64.divu(1, 0, 0, 0, 0, 0, 64)
		end, "lasm: divide error")
		expect.errors(function()
			Int64.divu(0, 0, 1, 0, 1, 0, 64)
		end, "lasm: divide error")
		expect.errors(function()
			Int64.divs(0, 0x80000000, MAX, MAX, MAX, MAX, 64)
		end, "lasm: divide error")
	end,
	divideErrorsSayTheValues = function()
		expect.errors(function()
			Int64.divu(5, 0, 0, 0, 0, 0, 64)
		end, "lasm: divide error: 0x5 / 0x0, unsigned 64-bit quotient")
		expect.errors(function()
			Int64.divs(0, 1, 0, 0, 1, 0, 32)
		end, "lasm: divide error: 0x100000000 / 0x1, signed 32-bit quotient")
		expect.errors(
			function()
				Int64.divs(0, 0x80000000, MAX, MAX, MAX, MAX, 64)
			end,
			"lasm: divide error: 0xffffffffffffffff8000000000000000 / 0xffffffffffffffff, signed 64-bit quotient"
		)
	end,
	shifts64 = function()
		words("shl 63", { 0, 0x80000000 }, Int64.shl(1, 0, 63, 64))
		words("shl 4", { 0x10, 0xF }, Int64.shl(0xF0000001, 0, 4, 64))
		words("sar 63", { MAX, MAX }, Int64.sar(0, 0x80000000, 63, 64))
		words("shr 36", { 0x08000000, 0 }, Int64.shr(0, 0x80000000, 36, 64))
		words("masked", { 5, 7 }, Int64.shl(5, 7, 64, 64))
		words("ror 1", { 0, 0x80000000 }, Int64.ror(1, 0, 1, 64))
		words("rol 4", { 0x1F, 0 }, Int64.rol(1, 0xF0000000, 4, 64))
	end,
	shiftsNarrow = function()
		words("rol32", { 1, 9 }, Int64.rol(0x80000000, 9, 1, 32))
		words("shr32", { 1, 9 }, Int64.shr(0x80000000, 9, 31, 32))
		words("sar8", { 0xC0, 0 }, Int64.sar(0x80, 0, 1, 8))
		words("shl8", { 0xF0, 0 }, Int64.shl(0xFF, 0, 4, 8))
		words("rol16", { 3, 0 }, Int64.rol(0x8001, 0, 1, 16))
		words("shl8 past width", { 0, 0 }, Int64.shl(0xFF, 0, 9, 8))
	end,
	depositExtract = function()
		words("pdep", { 0xB0, 0 }, Int64.pdep(0xB, 0, 0xF0F0, 0))
		words("pdep high", { 1, 0x80000000 }, Int64.pdep(MAX, MAX, 1, 0x80000000))
		words("pdep runs out", { 0x10, 0 }, Int64.pdep(1, 0, 0xF0, 0xF0))
		words("pext", { 0x1256, 0 }, Int64.pext(0x12345678, 0, 0xFF00FF00, 0))
		words("pext high", { 2, 0 }, Int64.pext(0, 0x80000001, 1, 0x80000000))
		words("pext all", { 7, 9 }, Int64.pext(7, 9, MAX, MAX))
	end,
}
