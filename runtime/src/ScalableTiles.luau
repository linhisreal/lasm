--!strict
-- SME's interpreted instructions on `za`: as many rows as a vector has bytes, where row `i` of tile `zaN.T` is row
-- `N + size * i`.
local ArmState = require("./ArmState")
local ArmUnit = require("./ArmUnit")
local ScalableCode = require("./ScalableCode")
local ScalableMemory = require("./ScalableMemory")
local ScalableState = require("./ScalableState")

type Step = ArmState.Step
type Operand = ScalableCode.Operand

local SVCR, STREAMING, STORAGE = ScalableState.SVCR, 1, 2

local ZT0 = 64

local ScalableTiles = {}

--- `m` holds `za` from `za` on, then `zt0`.
function ScalableTiles.new(
	state: ScalableState.State,
	memory: ScalableMemory.Memory,
	m: buffer,
	za: number
)
	local r, unit = state.r, state.unit
	local slot, lanes = state.slot, state.lanes
	local SIZE = state.size
	local longest = if state.cpu.lengths then state.cpu.lengths.longest else SIZE
	local ZA = SIZE * SIZE

	local tiles = { m = m, za = za }

	--- Sets the `which` bits of SVCR to `on`. Entering or leaving streaming mode clears the vector
	--- registers, and turning `za` on clears it.
	function tiles.enter(which: number, on: number)
		local old = r[SVCR]
		local new = bit32.bor(bit32.band(old, bit32.bnot(which)), on)
		local changed = bit32.bxor(old, new)
		if bit32.btest(changed, STREAMING) then
			ScalableState.clear(r, longest)
		end
		if bit32.btest(changed, STORAGE) and bit32.btest(new, STORAGE) then
			buffer.fill(m, za, 0, ZA + ZT0)
		end
		r[SVCR] = new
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

	local read, write = tiles.read, tiles.write

	--- Where a slice starts, or number `nth` of a group, and how far apart its lanes are.
	function tiles.slice(tile: Operand, nth: number?): (() -> number, number)
		local size = math.max(tile.bits // 8, 1)
		local vertical = tile.how == "v"
		local by, index = 2 * (tile.by :: number), (tile.index :: number) + (nth or 0)
		local apart, count = if vertical then size else SIZE * size, SIZE // size
		return function()
			local from = r[by] - r[by] % tile.slices
			return za + SIZE * tile.n + (from + index) % count * apart
		end,
			if vertical then SIZE * size else size
	end

	local slice = tiles.slice

	-- Between a vector and a slice.
	local function moved(ops: { Operand }): Step
		local out = ops[1].kind == "z"
		local z, p, tile = if out then ops[1] else ops[3], ops[2], if out then ops[3] else ops[1]
		local start, apart = slice(tile)
		local bits, on, v = tile.bits, slot(p), slot(z)
		if bits == 128 then
			return function()
				local at = start()
				for k, w in state.words do
					local lane = (k - 1) // 4
					local spot = at + lane * apart + 4 * ((k - 1) % 4)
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
			local step = state.lanesInto(z, p, bits, function(k)
				return read(at + k * apart, bits)
			end)
			return function()
				at = start()
				return step()
			end
		end
		local lane = lanes(z, bits, false)
		return function()
			local at = start()
			for k = 0, 8 * SIZE // bits - 1 do
				if state.isOn(on, bits, k) then
					local lo, hi = lane(k)
					write(at + k * apart, bits, lo, hi)
				end
			end
			return nil
		end
	end

	-- `ldr za[w12, 1], [x0, #1, mul vl]`, or a slice's lanes under a predicate.
	local function transfer(name: string, ops: { Operand }): Step?
		local tile, mem = ops[1], ops[#ops]
		local loads = string.sub(name, 1, 2) == "ld"
		local start, apart = slice(tile)
		if tile.bits == 0 or tile.bits == 128 then
			local place = memory.place(mem, 64, 16, SIZE)
			local on = if #ops == 3 then slot(ops[2]) else nil
			return memory.guarded(mem, place, on, 128, function()
				for k = 0, SIZE // 16 - 1 do
					local at = start() + k * (if on then apart else 16)
					local off = if on then not state.isOn(on :: number, 128, k) else false
					if off then
						if loads then
							buffer.fill(m, at, 0, 16)
						end
					elseif loads then
						local a, b, c, d = memory.loadRow(place.spot(k))
						buffer.writeu32(m, at, a)
						buffer.writeu32(m, at + 4, b)
						buffer.writeu32(m, at + 8, c)
						buffer.writeu32(m, at + 12, d)
					else
						local a, b = read(at, 64)
						local c, d = read(at + 8, 64)
						memory.storeRow(place.spot(k), a, b, c, d)
					end
				end
				return nil
			end)
		end
		local bits, on = tile.bits, slot(ops[2])
		local size = bits // 8
		local place = memory.place(mem, bits, size, SIZE)
		local get = memory.loads(place, size, false, 1, 0)
		return memory.guarded(mem, place, on, bits, function()
			local at = start()
			if not loads then
				memory.store(place, size, on, bits, 1, 0, function(k)
					return read(at + k * apart, bits)
				end)
				return nil
			end
			local new: { number } = {}
			for k = 0, 8 * SIZE // bits - 1 do
				new[2 * k + 1], new[2 * k + 2] = 0, 0
				if state.isOn(on, bits, k) then
					new[2 * k + 1], new[2 * k + 2] = get(k)
				end
			end
			for k = 0, 8 * SIZE // bits - 1 do
				write(at + k * apart, bits, new[2 * k + 1], new[2 * k + 2])
			end
			return nil
		end)
	end

	type Cell = (row: number, column: number, lo: number, hi: number) -> (number, number)

	-- Changes each lane of a tile.
	local function cells(tile: Operand, f: Cell): Step
		local bits = tile.bits
		local size = bits // 8
		return function()
			for row = 0, SIZE // size - 1 do
				local from = za + SIZE * (tile.n + size * row)
				for column = 0, SIZE // size - 1 do
					local at = from + size * column
					local lo, hi = read(at, bits)
					lo, hi = f(row, column, lo, hi)
					write(at, bits, lo, hi)
				end
			end
			return nil
		end
	end

	local settled = ArmUnit.settled

	local function product(name: string, ops: { Operand }): Step?
		local kind, way = string.match(name, "^(%a*)mop([as])$")
		if not kind then
			return nil
		end
		local tile, minus = ops[1], way == "s"
		local rows, columns, bits, from = slot(ops[2]), slot(ops[3]), tile.bits, ops[4].bits
		local floats = kind == "f" or kind == "bf"
		local a = lanes(ops[4], from, kind == "s" or kind == "su")
		local b = lanes(ops[5], from, kind == "s" or kind == "us")
		if bits == from then
			local fused = unit.fma(bits, if minus then 1 else 0)
			if kind == "bf" then
				fused = function(x, _, y, _, z: number, _)
					local sum = unit.brainSum(x, y, z, minus)
					return if sum % 0x8000 > 0x7F80 then 0x7FC0 else sum, 0
				end
			elseif kind == "b" then
				-- The number of bits that are the same.
				fused = function(x, _, y, _, z: number, _)
					local differ, same = bit32.bxor(x, y), 32
					while differ > 0 do
						differ = bit32.band(differ, differ - 1)
						same -= 1
					end
					return (z + (if minus then -same else same)) % 2 ^ 32, 0
				end
			end
			return state.quietly(cells(tile, function(row, column, lo, hi)
				if not state.isOn(rows, bits, row) or not state.isOn(columns, bits, column) then
					return lo, hi
				end
				local alo, ahi = a(row)
				local blo, bhi = b(column)
				lo, hi = fused(alo, ahi, blo, bhi, lo, hi)
				if kind == "f" then
					return settled(lo, hi, bits)
				end
				return lo, hi
			end))
		end
		local per = bits // from
		local sum = unit.two("add", 32)
		-- Each side is zero on its own, so infinity by a lane that is off is NaN.
		local function side(lane: ScalableState.Lane, on: number, k: number): number
			if not state.isOn(on, from, k) then
				return 0
			end
			local lo, hi = lane(k)
			return if hi > 0 then lo - 2 ^ 32 else lo
		end
		local step = cells(tile, function(row, column, lo, hi)
			local any = false
			local x: { number }, y: { number } = {}, {}
			for i = 0, per - 1 do
				local j, k = row * per + i, column * per + i
				any = any or state.isOn(rows, from, j) and state.isOn(columns, from, k)
				x[i + 1], y[i + 1] = side(a, rows, j), side(b, columns, k)
				if minus and floats and state.isOn(rows, from, j) then
					x[i + 1] = bit32.bxor(x[i + 1], 0x8000)
				end
			end
			if not any then
				return lo, hi
			elseif kind == "bf" then
				return unit.brainDot(lo, x[1] + x[2] * 0x10000, y[1] + y[2] * 0x10000), 0
			elseif kind == "f" then
				lo = sum(lo, 0, unit.dotHalves(x[1], y[1], x[2], y[2]), 0)
				return settled(lo, 0, 32)
			end
			local total = 0
			for i = 1, per do
				total += x[i] * y[i]
			end
			local change = if minus then -total else total
			return ArmState.add(lo, hi, change % 2 ^ 32, change // 2 ^ 32 % 2 ^ 32)
		end)
		return if floats then state.quietly(step) else step
	end

	--- The step for an instruction on `za`, if it is one.
	function tiles.step(name: string, ops: { Operand }): Step?
		local first = ops[1]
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
			local bits, rows, columns = first.bits, slot(ops[2]), slot(ops[3])
			local lane = lanes(ops[4], bits, false)
			return cells(first, function(row, column, lo, hi)
				if not state.isOn(rows, bits, row) or not state.isOn(columns, bits, column) then
					return lo, hi
				end
				local blo, bhi = lane(if name == "addha" then column else row)
				return ArmState.add(lo, hi, blo, bhi)
			end)
		end
		return product(name, ops)
	end

	return tiles
end

export type Tiles = typeof(ScalableTiles.new(
	(nil :: any) :: ScalableState.State,
	(nil :: any) :: ScalableMemory.Memory,
	(nil :: any) :: buffer,
	0
))

ScalableTiles.ZT0 = ZT0
ScalableTiles.STREAMING = STREAMING
ScalableTiles.STORAGE = STORAGE

return ScalableTiles
