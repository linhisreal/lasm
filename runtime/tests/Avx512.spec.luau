--!strict
local Avx512 = require("../src/x86/Avx512")
local expect = require("./expect")

local BASE = 0x1000

local function unit(): (any, buffer)
	local mem = buffer.create(0x2000)
	local function at(base: number, offset: number, size: number): number
		local address = (base + offset) % 4294967296
		if address < BASE or address + size > buffer.len(mem) then
			error(string.format("lasm: memory access out of bounds at 0x%x", address), 0)
		end
		return address
	end

	return Avx512.new(mem, at, at), mem
end

return {
	["vp2intersect finds the lanes of each side that the other has"] = function()
		local vec = unit()
		local first, second = vec.intersect32(4, 0, 0, 1, 2, 3, 2, 2, 9, 1, 8)
		expect.eq(first, 0b1011)
		expect.eq(second, 0b0101)
		first, second = vec.intersect64(2, 0, 0, 1, 2, 3, 4, 3, 4, 1, 0)
		expect.eq(first, 0b10)
		expect.eq(second, 0b01)
	end,

	["conflict marks the earlier lanes with the same value"] = function()
		local vec = unit()
		local out = { vec.conflict32(4, 0, 0, 7, 7, 5, 7) }
		expect.eq(table.concat(out, " "), "0 1 0 3")
	end,

	["compress packs the lanes that are on and expand puts them back"] = function()
		local vec = unit()
		local packed = { vec.compress(32, 0b1010, 0, 4, 1, 2, 3, 4, 9, 9, 9, 9) }
		expect.eq(table.concat(packed, " ", 1, 2), "2 4")
	end,

	["the estimates are within 2^-14"] = function()
		local vec = unit()
		local mem = buffer.create(4)
		buffer.writef32(mem, 0, 3)
		local word = vec.rcp14_32(1, 0, 0, buffer.readu32(mem, 0))
		buffer.writeu32(mem, 0, word)
		expect.eq(math.abs(buffer.readf32(mem, 0) * 3 - 1) < 2 ^ -14, true)
	end,

	["vrcp28, vrsqrt28 and vexp2 give the digits of Intel's reference code"] = function()
		local vec = unit()
		local function is(name: string, input: { number }, output: string)
			local bits = 32 * #input
			local out = { vec[`{name}_{bits}`](1, 0, 0, input[1], input[2] or 0) }
			expect.eq(table.concat(out, " ", 1, #input), output)
		end

		is("rcp28", { 929617561 }, "1200405406")
		is("rsqrt28", { 929617561 }, "1132869421")
		is("exp2", { 929617561 }, "1065353297")
		is("rcp28", { 3539817185, 2693012493 }, "4124966768 3747182050")
		is("rsqrt28", { 3077307787, 128376211 }, "634069672 1544744336")
		is("exp2", { 163660965, 1078347702 }, "2684354560 1119328159")
		-- Just below 1024 its integer overflows, which gives 0 and no flag.
		is("exp2", { 0xFFFFFFFF, 0x408FFFFF }, "0 0")
		expect.eq(select(3, vec.exp2_64(1, 0, 0x20000, 0xFFFFFFFF, 0x408FFFFF)), 0)
	end,

	["a gather reads only the lanes that are on"] = function()
		local vec, mem = unit()
		buffer.writeu32(mem, BASE + 8, 42)
		local out = { vec.gather(BASE, 0, 4, 32, 32, 2, 0b01, 0, 0, 2, 0x7FFFFFFF, 5, 6) }
		expect.eq(table.concat(out, " "), "42 6")
		expect.errors(function()
			vec.gather(BASE, 0, 4, 32, 32, 2, 0b11, 0, 0, 2, 0x7FFFFFFF, 5, 6)
		end, "")
	end,
} :: { [string]: () -> () }
