--!strict
-- AMX: eight tiles of up to 16 rows of 64 bytes, and the instructions that work on them.
local Float = require("./Float")

type Method = (...number) -> ...number
type At = (base: number, offset: number, size: number) -> number

local TILES, ROWS, WIDTH = 8, 16, 64
local TWO_32 = 4294967296
-- Below this a result is still under the smallest normal float once it is rounded.
local TINY = 2 ^ -126 * (1 - 2 ^ -25)
-- FTZ and DAZ, which these always round with, to nearest.
local FLUSH = 12

local Tiles = {}

--- The `tile_` functions of `rt.Vector`, on tiles of their own.
function Tiles.new(mem: buffer, at: At, atStore: At): { [string]: Method }
	local data = buffer.create(TILES * ROWS * WIDTH)
	local rows, widths = table.create(TILES, 0), table.create(TILES, 0)
	local configured, first = false, 0
	local single = buffer.create(4)
	local tiles: { [string]: Method } = {}

	local function illegal(why: string): never
		error(`lasm: illegal instruction: {why}`, 0)
	end

	local function shape(tile: number): (number, number, number)
		if not configured then
			illegal("a tile is used before `ldtilecfg`")
		elseif rows[tile + 1] == 0 then
			illegal(`tmm{tile} has no rows`)
		end
		return rows[tile + 1], widths[tile + 1], tile * ROWS * WIDTH
	end

	local function release()
		configured, first = false, 0
		for i = 1, TILES do
			rows[i], widths[i] = 0, 0
		end
		buffer.fill(data, 0, 0)
	end
	release()
	function tiles.tile_release()
		release()
	end

	function tiles.tile_configure(base)
		local from = at(base, 0, 64)
		local palette, start = buffer.readu8(mem, from), buffer.readu8(mem, from + 1)
		if palette == 0 then
			release()
			return
		end
		local bad = palette ~= 1
		for i = 2, 63 do
			local reserved = i < 16 or i >= 32 and i < 48 or i >= 56
			bad = bad or reserved and buffer.readu8(mem, from + i) ~= 0
		end
		for i = 0, TILES - 1 do
			local width, height =
				buffer.readu16(mem, from + 16 + 2 * i), buffer.readu8(mem, from + 48 + i)
			bad = bad or width > WIDTH or height > ROWS or (width == 0) ~= (height == 0)
		end
		if bad then
			error("lasm: `ldtilecfg` of a configuration the processor doesn't take", 0)
		end
		release()
		configured, first = true, start
		for i = 0, TILES - 1 do
			widths[i + 1] = buffer.readu16(mem, from + 16 + 2 * i)
			rows[i + 1] = buffer.readu8(mem, from + 48 + i)
		end
	end

	function tiles.tile_configuration(base)
		local to = atStore(base, 0, 64)
		buffer.fill(mem, to, 0, 64)
		if configured then
			buffer.writeu8(mem, to, 1)
			buffer.writeu8(mem, to + 1, first)
			for i = 0, TILES - 1 do
				buffer.writeu16(mem, to + 16 + 2 * i, widths[i + 1])
				buffer.writeu8(mem, to + 48 + i, rows[i + 1])
			end
		end
	end

	function tiles.tile_zero(tile)
		local _, _, to = shape(tile)
		buffer.fill(data, to, 0, ROWS * WIDTH)
	end

	function tiles.tile_load(tile: number, base: number, stride: number)
		local height, width, to = shape(tile)
		if first >= height then
			error(`lasm: tmm{tile} starts at row {first} but has {height}`, 0)
		end
		for row = first, height - 1 do
			local from = at((base + stride * row) % TWO_32, 0, width)
			buffer.fill(data, to + WIDTH * row, 0, WIDTH)
			buffer.copy(data, to + WIDTH * row, mem, from, width)
			first = row + 1
		end
		buffer.fill(data, to + WIDTH * height, 0, WIDTH * (ROWS - height))
		first = 0
	end

	function tiles.tile_store(tile: number, base: number, stride: number)
		local height, width, from = shape(tile)
		for row = first, height - 1 do
			local to = atStore((base + stride * row) % TWO_32, 0, width)
			buffer.copy(mem, to, data, from + WIDTH * row, width)
			first = row + 1
		end
		first = 0
	end

	-- Checks the shapes of `to += a * b`, and calls `each` with where row `m` of `a` and element
	-- `n` of `b` start, how many rows of `b` there are, and what the element was.
	local function multiply(
		to: number,
		a: number,
		b: number,
		each: (left: number, right: number, inner: number, old: number) -> number
	)
		local height, width, target = shape(to)
		local leftRows, leftWidth, left = shape(a)
		local inner, rightWidth, right = shape(b)
		if to == a or to == b or a == b then
			illegal("a tile multiplication needs three different tiles")
		elseif
			leftRows ~= height
			or rightWidth ~= width
			or leftWidth ~= 4 * inner
			or width % 4 ~= 0
		then
			local text = "tiles of %dx%d and %dx%d bytes don't multiply into %dx%d"
			illegal(string.format(text, leftRows, leftWidth, inner, rightWidth, height, width))
		end
		for m = 0, height - 1 do
			local row = target + WIDTH * m
			for n = 0, width - 1, 4 do
				local old = buffer.readu32(data, row + n)
				buffer.writeu32(data, row + n, each(left + WIDTH * m, right + n, inner, old))
			end
			buffer.fill(data, row + width, 0, WIDTH - width)
		end
		buffer.fill(data, target + WIDTH * height, 0, WIDTH * (ROWS - height))
	end

	local signed, plain = buffer.readi8, buffer.readu8
	local bytes: { [string]: { (buffer, number) -> number } } = {
		tile_bssd = { signed, signed },
		tile_bsud = { signed, plain },
		tile_busd = { plain, signed },
		tile_buud = { plain, plain },
	}
	for name, read in bytes do
		local x, y = read[1], read[2]
		tiles[name] = function(to, a, b)
			multiply(to, a, b, function(left, right, inner, old)
				for k = 0, inner - 1 do
					local p, q = left + 4 * k, right + WIDTH * k
					old += x(data, p) * y(data, q) + x(data, p + 1) * y(data, q + 1) + x(
						data,
						p + 2
					) * y(data, q + 2) + x(data, p + 3) * y(data, q + 3)
				end
				return old % TWO_32
			end)
		end
	end

	local function toFloat(word: number): number
		buffer.writeu32(single, 0, word)
		return buffer.readf32(single, 0)
	end
	local function toWord(value: number): number
		buffer.writef32(single, 0, value)
		return buffer.readu32(single, 0)
	end
	-- Rounds a sum to a float. The doubles it came from hold enough bits for one rounding.
	local function rounded(sum: number): number
		if sum < TINY and sum > -TINY then
			return 0 * sum
		end
		buffer.writef32(single, 0, sum)
		return buffer.readf32(single, 0)
	end

	local function brain(half: number): number
		-- A denormal counts as 0.
		return bit32.lshift(
			if bit32.btest(half, 0x7F80) then half else bit32.band(half, 0x8000),
			16
		)
	end
	local function half(value: number): number
		return (Float.widen16(value))
	end

	-- `to += even products + odd products`, each a chain of fused multiply-adds on floats.
	-- `cross` swaps the halves of `b`, and `minus` negates the odd products.
	local function dot(widen: (number) -> number, cross: boolean, minus: boolean): Method
		return function(to, a, b)
			multiply(to, a, b, function(left, right, inner, old)
				local swap = if cross then 2 else 0
				local even, odd = 0, 0
				for k = 0, inner - 1 do
					local p, q = left + 4 * k, right + WIDTH * k
					local x0 = toFloat(widen(buffer.readu16(data, p)))
					local x1 = toFloat(widen(buffer.readu16(data, p + 2)))
					local y0 = toFloat(widen(buffer.readu16(data, q + swap)))
					local y1 = toFloat(widen(buffer.readu16(data, q + 2 - swap)))
					even = rounded(even + x0 * y0)
					odd = rounded(if minus then odd - x1 * y1 else odd + x1 * y1)
				end
				if old % 0x80000000 < 0x800000 then
					old -= old % 0x80000000
				end
				local sum = rounded(toFloat(old) + rounded(even + odd))
				if sum == sum then
					return toWord(sum)
				end
				-- Which NaN comes out depends on the order, so go through it bit by bit.
				even, odd = 0, 0
				for k = 0, inner - 1 do
					local p, q = left + 4 * k, right + WIDTH * k
					local x0, x1 =
						widen(buffer.readu16(data, p)), widen(buffer.readu16(data, p + 2))
					local y0, y1 =
						widen(buffer.readu16(data, q + swap)),
						widen(buffer.readu16(data, q + 2 - swap))
					even = Float.fma32(x0, y0, even, 0, FLUSH)
					odd = Float.fma32(x1, y1, odd, if minus then 1 else 0, FLUSH)
				end
				return (Float.add32(old, (Float.add32(even, odd, FLUSH)), FLUSH))
			end)
		end
	end
	tiles.tile_bf16ps = dot(brain, false, false)
	tiles.tile_fp16ps = dot(half, false, false)
	tiles.tile_imfp16ps = dot(half, true, false)
	tiles.tile_rlfp16ps = dot(half, false, true)

	return tiles
end

return Tiles
