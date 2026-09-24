--!strict
local Tiles = require("../src/Tiles")
local expect = require("./expect")

local NAN = 0xFFC00000

type Shape = { rows: number, width: number }

local function start(shapes: { Shape }, firstRow: number?)
	local mem = buffer.create(8192)
	local function at(base: number, offset: number): number
		return base + offset
	end
	buffer.writeu8(mem, 0, 1)
	buffer.writeu8(mem, 1, firstRow or 0)
	for i, shape in shapes do
		buffer.writeu16(mem, 14 + 2 * i, shape.width)
		buffer.writeu8(mem, 47 + i, shape.rows)
	end
	local tiles = Tiles.new(mem, at, at)
	tiles.tile_configure(0)
	return mem, tiles
end

-- `to += a * b` for tiles of one element.
local function one(name: string, to: number, a: number, b: number): number
	local word = { rows = 1, width = 4 }
	local mem, tiles = start({ word, word, word })
	for i, value in { to, a, b } do
		buffer.writeu32(mem, 64, value)
		tiles.tile_load(i - 1, 64, 0)
	end
	tiles[name](0, 1, 2)
	tiles.tile_store(0, 64, 0)
	return buffer.readu32(mem, 64)
end

return {
	aRowOutsideTheTileIsZeros = function()
		local mem, tiles = start({ { rows = 3, width = 8 } })
		for i = 0, 5 do
			buffer.writeu32(mem, 64 + 4 * i, i + 1)
		end
		tiles.tile_load(0, 64, 8)
		local function row(which: number): string
			return table.concat({ tiles.tile_row(0, which) }, " ")
		end
		local zeros = string.rep(" 0", 14)
		expect.eq(row(2), "5 6" .. zeros)
		expect.eq(row(3), "0 0" .. zeros)
		expect.eq(row(0x10011), "3 4" .. zeros)
	end,

	aNaNInEightBitProductsGivesTheDefaultNaN = function()
		expect.eq(one("tile_bf8ps", 0x7FC12345, 0, 0), NAN)
		expect.eq(one("tile_bf8ps", 0x7F812345, 0x7F, 0x3C), NAN)
		expect.eq(one("tile_hf8ps", 0x3F800000, 0x7F, 0), NAN)
		expect.eq(one("tile_bf8ps", 0x3F800000, 0x7C, 0), NAN)
		expect.eq(one("tile_bf8ps", 0xFF800000, 0x7C, 0x3C), NAN)
	end,

	theImaginaryPartOfTheFirstSourceGoesFirst = function()
		expect.eq(one("tile_imfp16ps", 0, 0x7E117E22, 0x3C003C00), 0x7FC22000)
		expect.eq(one("tile_imfp16ps", 0, 0x7E113C00, 0x7E333C00), 0x7FC22000)
		expect.eq(one("tile_turned_conjimfp16ps", 0, 0x40004200, 0x3C004400), 0xC0A00000)
	end,

	theFirstRowIsClearedByWhatFinishes = function()
		for _, use in
			{
				function(tiles: any)
					tiles.tile_zero(0)
				end,
				function(tiles: any)
					tiles.tile_row(0, 0)
				end,
				function(tiles: any)
					tiles.tile_bssd(0, 1, 2)
				end,
			}
		do
			local word = { rows = 1, width = 4 }
			local mem, tiles = start({ word, word, word }, 5)
			use(tiles)
			tiles.tile_configuration(0)
			expect.eq(buffer.readu8(mem, 1), 0)
		end
	end,

	aLoadOrStoreNeedsWholeWordsAndARowToStartAt = function()
		local _, narrow = start({ { rows = 1, width = 6 } })
		for _, name in { "tile_load", "tile_store" } do
			expect.errors(function()
				narrow[name](0, 64, 0)
			end, "tmm0 has rows of 6 bytes")
			local _, late = start({ { rows = 2, width = 4 } }, 2)
			expect.errors(function()
				late[name](0, 64, 0)
			end, "tmm0 starts at row 2 but has 2")
		end
	end,
}
