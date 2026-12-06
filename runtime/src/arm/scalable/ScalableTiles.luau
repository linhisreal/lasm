--!strict
const ScalableCode = require("./ScalableCode")
const ScalableMemory = require("./ScalableMemory")
const ScalableProducts = require("./ScalableProducts")
const ScalableState = require("./ScalableState")
const ArmState = require("@lasm/arm/ArmState")

const SVCR = ScalableState.SVCR

type Operand = ScalableCode.Operand

type Step = ArmState.Step

export const STREAMING, STORAGE = 1, 2
export const ZT0 = 64

export function new(
	state: ScalableState.State,
	memory: ScalableMemory.Memory,
	m: buffer,
	za: number
)
	-- `m` holds `za` from `za` on, then `zt0`.
	const r = state.r
	const slot, lanes = state.slot, state.lanes
	const SIZE = state.size
	const longest = if state.cpu.lengths then state.cpu.lengths.longest else SIZE
	const ZA = SIZE * SIZE

	const tiles = { m = m, za = za }

	function tiles.enter(which: number, on: number)
		-- A change of streaming mode clears the vectors, and turning `za` on clears it.
		const old = r[SVCR]
		const now = bit32.bor(bit32.band(old, bit32.bnot(which)), on)
		const changed = bit32.bxor(old, now)
		if bit32.btest(changed, STREAMING) then
			ScalableState.clear(r, longest)
		end
		if bit32.btest(changed, STORAGE) and bit32.btest(now, STORAGE) then
			buffer.fill(m, za, 0, ZA + ZT0)
		end
		r[SVCR] = now
	end

	function tiles.read(at: number, bits: number): (number, number)
		if bits == 64 then
			return buffer.readu32(m, at), buffer.readu32(m, at + 4)
		elseif bits == 32 then
			return buffer.readu32(m, at), 0
		end
		return if bits == 16 then buffer.readu16(m, at) else buffer.readu8(m, at), 0
	end

	function tiles.write(at: number, bits: number, lo: number, hi: number)
		if bits >= 32 then
			buffer.writeu32(m, at, lo)
			if bits == 64 then
				buffer.writeu32(m, at + 4, hi)
			end
		elseif bits == 16 then
			buffer.writeu16(m, at, lo % 0x10000)
		else
			buffer.writeu8(m, at, lo % 0x100)
		end
	end

	const read, write = tiles.read, tiles.write

	function tiles.slice(tile: Operand, nth: number?): (() -> number, number)
		const size = math.max(tile.bits // 8, 1)
		const vertical = tile.how == "v"
		const by, index = 2 * (tile.by :: number), (tile.index :: number) + (nth or 0)
		const apart, count = if vertical then size else SIZE * size, SIZE // size
		return function()
			const from = r[by] - r[by] % tile.slices
			return za + SIZE * tile.n + (from + index) % count * apart
		end, if vertical then SIZE * size else size
	end

	const slice = tiles.slice

	const function moved(ops: { Operand }): Step
		const out = ops[1].kind == "z"
		const z, p, tile = if out then ops[1] else ops[3], ops[2], if out then ops[3] else ops[1]
		const start, apart = slice(tile)
		const bits, on, v = tile.bits, slot(p), slot(z)
		if bits == 128 then
			return function()
				const at = start()
				for k, w in state.words do
					const lane = (k - 1) // 4
					const spot = at + lane * apart + 4 * ((k - 1) % 4)
					if not state.isOn(on, 128, lane) then
						continue
					elseif out then
						r[v + w] = buffer.readu32(m, spot)
					else
						buffer.writeu32(m, spot, r[v + w])
					end
				end
				return nil
			end
		elseif out then
			local at = 0
			const step = state.lanesInto(z, p, bits, function(k)
				return read(at + k * apart, bits)
			end)
			return function()
				at = start()
				return step()
			end
		end
		const lane = lanes(z, bits, false)
		return function()
			const at = start()
			for k = 0, 8 * SIZE // bits - 1 do
				if state.isOn(on, bits, k) then
					const lo, hi = lane(k)
					write(at + k * apart, bits, lo, hi)
				end
			end
			return nil
		end
	end

	const function transfer(name: string, ops: { Operand }): Step?
		const tile, mem = ops[1], ops[#ops]
		const loads = string.sub(name, 1, 2) == "ld"
		const start, apart = slice(tile)
		if tile.bits == 0 or tile.bits == 128 then
			const place = memory.place(mem, 64, 16, SIZE)
			const on = if #ops == 3 then slot(ops[2]) else nil
			return memory.guarded(mem, place, on, 128, function()
				for k = 0, SIZE // 16 - 1 do
					const at = start() + k * (if on then apart else 16)
					const off = if on then not state.isOn(on :: number, 128, k) else false
					if off then
						if loads then
							buffer.fill(m, at, 0, 16)
						end
					elseif loads then
						const a, b, c, d = memory.loadRow(place.spot(k))
						buffer.writeu32(m, at, a)
						buffer.writeu32(m, at + 4, b)
						buffer.writeu32(m, at + 8, c)
						buffer.writeu32(m, at + 12, d)
					else
						const a, b = read(at, 64)
						const c, d = read(at + 8, 64)
						memory.storeRow(place.spot(k), a, b, c, d)
					end
				end
				return nil
			end)
		end
		const bits, on = tile.bits, slot(ops[2])
		const size = bits // 8
		const place = memory.place(mem, bits, size, SIZE)
		const get = memory.loads(place, size, false, 1, 0)
		return memory.guarded(mem, place, on, bits, function()
			const at = start()
			if not loads then
				memory.store(place, size, on, bits, 1, 0, function(k)
					return read(at + k * apart, bits)
				end)
				return nil
			end
			const rows: { number } = {}
			for k = 0, 8 * SIZE // bits - 1 do
				rows[2 * k + 1], rows[2 * k + 2] = 0, 0
				if state.isOn(on, bits, k) then
					rows[2 * k + 1], rows[2 * k + 2] = get(k)
				end
			end
			for k = 0, 8 * SIZE // bits - 1 do
				write(at + k * apart, bits, rows[2 * k + 1], rows[2 * k + 2])
			end
			return nil
		end)
	end

	type Cell = (row: number, column: number, lo: number, hi: number) -> (number, number)

	const function cells(tile: Operand, f: Cell): Step
		const bits = tile.bits
		const size = bits // 8
		return function()
			for row = 0, SIZE // size - 1 do
				const from = za + SIZE * (tile.n + size * row)
				for column = 0, SIZE // size - 1 do
					const at = from + size * column
					local lo, hi = read(at, bits)
					lo, hi = f(row, column, lo, hi)
					write(at, bits, lo, hi)
				end
			end
			return nil
		end
	end

	const product = ScalableProducts.new(state, m, za)

	function tiles.step(name: string, ops: { Operand }): Step?
		const first = ops[1]
		if not first then
			return nil
		elseif name == "zero" and first.kind == "za" then
			return function()
				for row = 0, SIZE - 1 do
					if bit32.extract(first.value, row % 8) == 1 then
						buffer.fill(m, za + SIZE * row, 0, SIZE)
					end
				end
				return nil
			end
		elseif name == "mov" and #ops == 3 and (first.kind == "za" or ops[3].kind == "za") then
			return moved(ops)
		elseif first.kind ~= "za" then
			return nil
		elseif ops[#ops].kind == "mem" then
			return transfer(name, ops)
		elseif name == "addha" or name == "addva" then
			const bits, rows, columns = first.bits, slot(ops[2]), slot(ops[3])
			const lane = lanes(ops[4], bits, false)
			return cells(first, function(row, column, lo, hi)
				if not state.isOn(rows, bits, row) or not state.isOn(columns, bits, column) then
					return lo, hi
				end
				const blo, bhi = lane(if name == "addha" then column else row)
				return ArmState.add(lo, hi, blo, bhi)
			end)
		end
		return product(name, ops)
	end

	return tiles
end

export type Tiles = typeof(
	new(
		(nil :: any) :: ScalableState.State,
		(nil :: any) :: ScalableMemory.Memory,
		(nil :: any) :: buffer,
		0
	)
)
