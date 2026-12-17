--!strict
const Avx512Float = require("./Avx512Float")
const Float = require("@lasm/math/Float")

type Method = (...number) -> ...number
type At = (base: number, offset: number, size: number) -> number

const TILES, ROWS, WIDTH = 8, 16, 64
const TWO_32 = 4294967296
-- Below this a result is still under the smallest normal float once it is rounded.
const TINY = 2 ^ -126 * (1 - 2 ^ -25)
-- FTZ and DAZ, which these always round with, to nearest.
const FLUSH = 12

const NAN = 0xFFC00000

-- BF8 has five bits of exponent with infinities, and HF8 four and none.
const BF8, HF8 = table.create(256, 0), table.create(256, 0)
for i = 0, 255 do
	const size, sign = i % 128, if i < 128 then 1 else -1
	local e, m = size // 4, size % 4
	BF8[i + 1] = sign
		* (
			if e == 31 then
					if m == 0 then math.huge else 0 / 0
				elseif e == 0 then
					m * 2 ^ -16
				else
					(4 + m) * 2 ^ (e - 17)
		)
	e, m = size // 8, size % 8
	HF8[i + 1] = sign
		* (if size == 127 then 0 / 0 elseif e == 0 then m * 2 ^ -9 else (8 + m) * 2 ^ (e - 10))
end

const function short(word: number): number
	const size = word % 0x80000000
	if size > 0x7F800000 then
		word = bit32.bor(word, 0x400000)
	end
	return word - word % 8192
end

const function sticky(sum: number, lost: number): number
	-- Made odd, so that rounding it again goes the right way.
	const bits = buffer.create(8)
	buffer.writef64(bits, 0, sum)
	if buffer.readu32(bits, 0) % 2 == 1 then
		return sum
	end
	const by = if (lost > 0) == (sum > 0) then 1 else -1
	const low = buffer.readu32(bits, 0) + by
	buffer.writeu32(bits, 0, low)
	if low < 0 then
		buffer.writeu32(bits, 4, buffer.readu32(bits, 4) - 1)
	end
	return buffer.readf64(bits, 0)
end

const function toBrain(word: number): number
	return (Avx512Float.lanes.f32tobf16(0, 0, word, 0, 0, 0, 0, 0))
end

export function new(mem: buffer, at: At, atStore: At): { [string]: Method }
	const data = buffer.create(TILES * ROWS * WIDTH)
	const rows, widths = table.create(TILES, 0), table.create(TILES, 0)
	local configured, first = false, 0
	const single = buffer.create(4)
	const tiles: { [string]: Method } = {}

	const function illegal(why: string): never
		error(`lasm: illegal instruction: {why}`, 0)
	end

	const function shape(tile: number): (number, number, number)
		if not configured then
			illegal("a tile is used before `ldtilecfg`")
		elseif rows[tile + 1] == 0 then
			illegal(`tmm{tile} has no rows`)
		end
		return rows[tile + 1], widths[tile + 1], tile * ROWS * WIDTH
	end

	const function whole(tile: number): (number, number, number)
		-- All but `tilezero` need rows of whole words.
		const height, width, from = shape(tile)
		if width % 4 ~= 0 then
			illegal(`tmm{tile} has rows of {width} bytes`)
		end
		return height, width, from
	end

	const function moved(tile: number): (number, number, number)
		const height, width, from = whole(tile)
		if first >= height then
			illegal(`tmm{tile} starts at row {first} but has {height}`)
		end
		return height, width, from
	end

	const function release()
		configured, first = false, 0
		for i = 1, TILES do
			rows[i], widths[i] = 0, 0
		end
		buffer.fill(data, 0, 0)
	end

	release()
	const all = tiles :: any
	function all.keep()
		const copy = buffer.create(buffer.len(data))
		buffer.copy(copy, 0, data)
		return {
			data = copy,
			rows = table.clone(rows),
			widths = table.clone(widths),
			configured = configured,
			first = first,
		}
	end

	function all.take(kept)
		buffer.copy(data, 0, kept.data)
		for i = 1, TILES do
			rows[i], widths[i] = kept.rows[i], kept.widths[i]
		end
		configured, first = kept.configured, kept.first
	end

	function tiles.tile_release()
		release()
	end

	function tiles.tile_configure(base)
		const from = at(base, 0, 64)
		const palette, start = buffer.readu8(mem, from), buffer.readu8(mem, from + 1)
		if palette == 0 then
			release()
			return
		end
		local bad = palette ~= 1
		for i = 2, 63 do
			const reserved = i < 16 or i >= 32 and i < 48 or i >= 56
			bad = bad or reserved and buffer.readu8(mem, from + i) ~= 0
		end
		for i = 0, TILES - 1 do
			const width, height =
				buffer.readu16(mem, from + 16 + 2 * i),
				buffer.readu8(mem, from + 48 + i)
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
		const to = atStore(base, 0, 64)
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
		const _, _, to = shape(tile)
		buffer.fill(data, to, 0, ROWS * WIDTH)
		first = 0
	end

	function tiles.tile_load(tile: number, base: number, stride: number)
		const height, width, to = moved(tile)
		for row = first, height - 1 do
			const from = at((base + stride * row) % TWO_32, 0, width)
			buffer.fill(data, to + WIDTH * row, 0, WIDTH)
			buffer.copy(data, to + WIDTH * row, mem, from, width)
			first = row + 1
		end
		buffer.fill(data, to + WIDTH * height, 0, WIDTH * (ROWS - height))
		first = 0
	end

	function tiles.tile_store(tile: number, base: number, stride: number)
		const height, width, from = moved(tile)
		for row = first, height - 1 do
			const to = atStore((base + stride * row) % TWO_32, 0, width)
			buffer.copy(mem, to, data, from + WIDTH * row, width)
			first = row + 1
		end
		first = 0
	end

	type Each = (left: number, step: number, right: number, inner: number, old: number) -> number

	const function multiply(to: number, a: number, b: number, turned: boolean, each: Each)
		const height, width, target = whole(to)
		local leftRows, leftWidth, left = whole(a)
		const inner, rightWidth, right = whole(b)
		local along, down = 4, WIDTH
		if turned then
			along, down = WIDTH, 4
			leftRows, leftWidth = leftWidth // 4, leftRows * 4
		end
		if to == a or to == b or a == b then
			illegal("a tile multiplication needs three different tiles")
		elseif leftRows ~= height or rightWidth ~= width or leftWidth ~= 4 * inner then
			const text = "tiles of %dx%d and %dx%d bytes don't multiply into %dx%d"
			illegal(string.format(text, leftRows, leftWidth, inner, rightWidth, height, width))
		end
		for m = 0, height - 1 do
			const row = target + WIDTH * m
			for n = 0, width - 1, 4 do
				const old = buffer.readu32(data, row + n)
				buffer.writeu32(data, row + n, each(left + down * m, along, right + n, inner, old))
			end
			buffer.fill(data, row + width, 0, WIDTH - width)
		end
		buffer.fill(data, target + WIDTH * height, 0, WIDTH * (ROWS - height))
		first = 0
	end

	const signed, plain = buffer.readi8, buffer.readu8
	const bytes: { [string]: { (buffer, number) -> number } } = {
		tile_bssd = { signed, signed },
		tile_bsud = { signed, plain },
		tile_busd = { plain, signed },
		tile_buud = { plain, plain },
	}
	for name, read in bytes do
		const x, y = read[1], read[2]
		tiles[name] = function(to, a, b)
			multiply(to, a, b, false, function(left, step, right, inner, old)
				for k = 0, inner - 1 do
					const p, q = left + step * k, right + WIDTH * k
					old += x(data, p) * y(data, q)
						+ x(data, p + 1) * y(data, q + 1)
						+ x(data, p + 2) * y(data, q + 2)
						+ x(data, p + 3) * y(data, q + 3)
				end
				return old % TWO_32
			end)
		end
	end

	const function toFloat(word: number): number
		buffer.writeu32(single, 0, word)
		return buffer.readf32(single, 0)
	end

	const function toWord(value: number): number
		buffer.writef32(single, 0, value)
		return buffer.readu32(single, 0)
	end

	const function rounded(sum: number): number
		-- The doubles it came from hold enough bits for one rounding.
		if sum < TINY and sum > -TINY then
			return 0 * sum
		end
		buffer.writef32(single, 0, sum)
		return buffer.readf32(single, 0)
	end

	const function brain(half: number): number
		-- A denormal counts as 0.
		return bit32.lshift(
			if bit32.btest(half, 0x7F80) then half else bit32.band(half, 0x8000),
			16
		)
	end

	const function half(value: number): number
		return (Float.widen16(value))
	end

	const function dot(
		widen: (number) -> number,
		cross: boolean,
		minus: boolean,
		turned: boolean
	): Method
		-- `cross` swaps the halves of `a`, and `minus` negates the products of its odd halves.
		const swap = if cross then 2 else 0
		const evenSign = if minus and cross then -1 else 1
		const oddSign = if minus and not cross then -1 else 1
		return function(to, a, b)
			multiply(to, a, b, turned, function(left, step, right, inner, old)
				local even, odd = 0, 0
				for k = 0, inner - 1 do
					const p, q = left + step * k, right + WIDTH * k
					const x0 = toFloat(widen(buffer.readu16(data, p + swap)))
					const x1 = toFloat(widen(buffer.readu16(data, p + 2 - swap)))
					const y0 = toFloat(widen(buffer.readu16(data, q)))
					const y1 = toFloat(widen(buffer.readu16(data, q + 2)))
					even = rounded(even + evenSign * x0 * y0)
					odd = rounded(odd + oddSign * x1 * y1)
				end
				if old % 0x80000000 < 0x800000 then
					old -= old % 0x80000000
				end
				const sum = rounded(toFloat(old) + rounded(even + odd))
				if sum == sum then
					return toWord(sum)
				end
				-- Which NaN comes out depends on the order, so go through it bit by bit.
				even, odd = 0, 0
				for k = 0, inner - 1 do
					const p, q = left + step * k, right + WIDTH * k
					const x0, x1 =
						widen(buffer.readu16(data, p + swap)),
						widen(buffer.readu16(data, p + 2 - swap))
					const y0, y1 =
						widen(buffer.readu16(data, q)),
						widen(buffer.readu16(data, q + 2))
					even = Float.fma32(x0, y0, even, if evenSign < 0 then 1 else 0, FLUSH)
					odd = Float.fma32(x1, y1, odd, if oddSign < 0 then 1 else 0, FLUSH)
				end
				return (Float.add32(old, (Float.add32(even, odd, FLUSH)), FLUSH))
			end)
		end
	end

	for _, turned in { false, true } do
		const start = if turned then "tile_turned_" else "tile_"
		tiles[start .. "bf16ps"] = dot(brain, false, false, turned)
		tiles[start .. "fp16ps"] = dot(half, false, false, turned)
		tiles[start .. "imfp16ps"] = dot(half, true, false, turned)
		tiles[start .. "rlfp16ps"] = dot(half, false, true, turned)

		tiles[start .. "tf32ps"] = function(to, a, b)
			-- Floats with the low 13 bits taken off.
			multiply(to, a, b, turned, function(left, step, right, inner, old)
				local sum = 0
				for k = 0, inner - 1 do
					const x = short(buffer.readu32(data, left + step * k))
					const y = short(buffer.readu32(data, right + WIDTH * k))
					sum = Float.fma32(x, y, sum, 0, FLUSH)
				end
				return (Float.add32(sum, old, FLUSH))
			end)
		end
	end
	tiles.tile_turned_conjimfp16ps = dot(half, true, true, true)

	-- 8-bit floats: the products are summed exactly, then rounded once.
	const eights: { [string]: { { number } } } = {
		bf8 = { BF8, BF8 },
		bhf8 = { BF8, HF8 },
		hbf8 = { HF8, BF8 },
		hf8 = { HF8, HF8 },
	}
	for name, kinds in eights do
		const first8, second8 = kinds[1], kinds[2]
		tiles[`tile_{name}ps`] = function(to, a, b)
			multiply(to, a, b, false, function(left, step, right, inner, old)
				-- Every product is a multiple of 2^-32, and one of at least 1 a multiple of 2^-5.
				local large, small = 0, 0
				for k = 0, inner - 1 do
					for i = 0, 3 do
						const x = first8[buffer.readu8(data, left + step * k + i) + 1]
						const y = second8[buffer.readu8(data, right + WIDTH * k + i) + 1]
						const product = x * y
						if product < 1 and product > -1 then
							small += product
						else
							large += product
						end
					end
				end
				local sum = large + small
				if sum ~= sum or old % 0x80000000 > 0x7F800000 then
					return NAN
				end
				const lost = if math.abs(sum) == math.huge then 0 else small - (sum - large)
				if lost ~= 0 then
					sum = sticky(sum, lost)
				end
				return (Float.add32(old, toWord(sum), FLUSH))
			end)
		end
	end

	function tiles.tile_turn(to: number, from: number, conjugate: number)
		const height, width, target = whole(to)
		const across, down, source = whole(from)
		if width ~= 4 * across or down ~= 4 * height then
			const text = "a tile of %dx%d bytes doesn't turn into one of %dx%d"
			illegal(string.format(text, across, down, height, width))
		end
		const old = buffer.create(ROWS * WIDTH)
		buffer.copy(old, 0, data, source, ROWS * WIDTH)
		buffer.fill(data, target, 0, ROWS * WIDTH)
		for i = 0, height - 1 do
			for j = 0, across - 1 do
				local word = buffer.readu32(old, WIDTH * j + 4 * i)
				if conjugate == 1 then
					word = bit32.bxor(word, 0x80000000)
				end
				buffer.writeu32(data, target + WIDTH * i + 4 * j, word)
			end
		end
		first = 0
	end

	function tiles.tile_load_pair(tile: number, base: number, stride: number, ends: number)
		-- With `ends` the last row is zeros and isn't read.
		const one, two = tile - tile % 2, tile - tile % 2 + 1
		const height, width, left = shape(one)
		const more = widths[two + 1]
		if rows[two + 1] ~= 0 and rows[two + 1] ~= height or (width + more) % 4 ~= 0 then
			illegal("the two tiles of a pair have different numbers of rows")
		end
		const size = (width + more) // 2
		const held = buffer.create(2 * size)
		for row = 0, height - 1 do
			for part = 0, 1 do
				const i = 2 * row + part
				if ends == 1 and i == 2 * height - 1 then
					buffer.fill(held, size, 0)
				else
					const from = at((base + stride * i) % TWO_32, 0, size)
					buffer.copy(held, part * size, mem, from, size)
				end
			end
			buffer.fill(data, left + WIDTH * row, 0, WIDTH)
			buffer.fill(data, left + WIDTH * (ROWS + row), 0, WIDTH)
			for n = 0, (width + more) // 4 - 1 do
				const to = if 4 * n < width then
						left + 4 * n
					else
						left + ROWS * WIDTH + 4 * n - width
				buffer.writeu16(data, to + WIDTH * row, buffer.readu16(held, 2 * n))
				buffer.writeu16(data, to + WIDTH * row + 2, buffer.readu16(held, size + 2 * n))
			end
		end
		buffer.fill(data, left + WIDTH * height, 0, WIDTH * (ROWS - height))
		buffer.fill(data, left + WIDTH * (ROWS + height), 0, WIDTH * (ROWS - height))
		first = 0
	end

	const rowed: { [string]: (word: number) -> number } = {
		[""] = function(word)
			return word
		end,
		_d2ps = function(word)
			return toWord(if word >= 0x80000000 then word - TWO_32 else word)
		end,
		_ps2bf16l = toBrain,
		_ps2bf16h = function(word)
			return toBrain(word) * 65536
		end,
		_ps2phl = function(word)
			return (Float.halve32(word))
		end,
		_ps2phh = function(word)
			return Float.halve32(word) * 65536
		end,
	}
	for name, convert in rowed do
		tiles["tile_row" .. name] = function(tile: number, which: number)
			const height, width, from = whole(tile)
			const row = which % 16
			const out = table.create(16, 0)
			if row < height then
				for i = 0, width // 4 - 1 do
					out[i + 1] = convert(buffer.readu32(data, from + WIDTH * row + 4 * i))
				end
			end
			first = 0
			return table.unpack(out, 1, 16)
		end
	end

	return tiles
end
