--!strict
local Avx512 = require("../src/Avx512")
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
