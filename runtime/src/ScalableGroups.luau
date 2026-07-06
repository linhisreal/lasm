--!strict
-- SME2's interpreted instructions, which work on groups of vectors, rows of `za` and `zt0`, and
-- the predicates that hold a count. Most run a single vector's instruction once for each.
local ArmState = require("./ArmState")
local ArmUnit = require("./ArmUnit")
local ScalableCode = require("./ScalableCode")
local ScalableMemory = require("./ScalableMemory")
local ScalableState = require("./ScalableState")
local ScalableTiles = require("./ScalableTiles")

type Step = ArmState.Step
type Operand = ScalableCode.Operand
type Lane = ScalableState.Lane
type Decode = (name: string, ops: { Operand }) -> Step?
type Steps = (how: string, ops: { Operand }, lanes: number) -> (() -> number, boolean)

local ALL, EVERY = ScalableState.ALL, ScalableState.EVERY
local ZA, ZT0 = ScalableTiles.ZA, ScalableTiles.ZT0

-- Vectors past `z31`, for what an instruction reads or writes on the way, and the masks after them.
local SCRATCH, EXTRA, MASKS = 32, 36, 244
local ANY = MASKS + 4

local ScalableGroups = {}

--- Register `r` of a list; anything else is the same for every one.
local function member(op: Operand, r: number): Operand
	if op.kind ~= "z" or op.count == 1 then
		return op
	end
	local one = table.clone(op)
	one.n, one.count, one.step = (op.n + r * op.step) % 32, 1, 1
	return one
end

local function vectorAt(n: number, bits: number): Operand
	return {
		kind = "z",
		n = n,
		bits = bits,
		count = 1,
		step = 1,
		lo = 0,
		hi = 0,
		value = 0,
		slices = 1,
		shift = 0,
	}
end

local function isSeveral(name: string, ops: { Operand }): boolean
	if name == "movaz" or name == "pmov" then
		return true
	end
	for _, op in ops do
		local groups = op.kind == "za" and op.by and (op.by < 12 or op.slices > 1)
		if groups or op.kind == "pn" or op.kind == "zt" or op.kind == "p" and op.count > 1 then
			return true
		end
	end
	local first, second = ops[1], ops[2]
	if not second or first.kind ~= "z" then
		return false
	elseif first.count > 1 then
		return ops[#ops].kind ~= "mem"
	end
	local narrows = string.find(name, "cvt") or string.find(name, "shr")
	return second.kind == "z" and second.count > 1 and narrows ~= nil
end

--- `single` decodes an instruction on single vectors, and `steps` gives how many lanes a `while`
--- turns on.
function ScalableGroups.new(
	state: ScalableState.State,
	memory: ScalableMemory.Memory,
	tiles: ScalableTiles.Tiles,
	single: Decode,
	steps: Steps
): Decode
	local r, slot, unit, vector = state.r, state.slot, state.unit, state.vector
	local lanes, m, za = state.lanes, tiles.m, tiles.za

	local function copy(to: number, from: number)
		r[to], r[to + 1], r[to + 2], r[to + 3] = r[from], r[from + 1], r[from + 2], r[from + 3]
	end

	-- Runs `each`, which leaves its results in the scratch vectors, then writes them to a list.
	local function into(d: Operand, each: { Step }): Step
		local to = {}
		for k = 0, d.count - 1 do
			to[k] = slot(member(d, k))
		end
		return function()
			for _, step in each do
				step()
			end
			for k = 0, d.count - 1 do
				copy(to[k], slot(vectorAt(SCRATCH + k, 0)))
			end
			return nil
		end
	end

	-- Every lane of a list, by its place in all of them.
	local function spread(d: Operand, f: Lane): Step
		local each, per = {}, 128 // d.bits
		for k = 0, d.count - 1 do
			local to = slot(vectorAt(SCRATCH + k, d.bits))
			table.insert(
				each,
				state.put(to, d.bits, nil, false, function(i)
					return f(k * per + i)
				end)
			)
		end
		return into(d, each)
	end

	-- Lanes of all the registers of some operands in a row.
	local function gathered(from: { Operand }, bits: number, signed: boolean): (Lane, number)
		local all: { Lane } = {}
		for _, op in from do
			for k = 0, op.count - 1 do
				table.insert(all, vector.lane(slot(member(op, k)), bits, signed))
			end
		end
		local per = 128 // bits
		return function(k)
			return all[k // per + 1](k % per)
		end, #all
	end

	-- Where the first row `za.s[w8, 1, vgx2]` names is. Each of the `groups` starts at the same row
	-- of its own part of `za`.
	local function rows(op: Operand, groups: number): () -> number
		local by, index, apart = 2 * (op.by :: number), op.index :: number, 16 // groups
		return function()
			local k = (r[by] + index) % apart
			return za + 16 * (k - k % op.slices)
		end
	end

	local function load(to: number, at: number)
		for w = 0, 3 do
			r[to + w] = buffer.readu32(m, at + 4 * w)
		end
	end

	local function store(at: number, from: number)
		for w = 0, 3 do
			buffer.writeu32(m, at + 4 * w, r[from + w])
		end
	end

	-- Between vectors and rows or slices; `movaz` leaves zeros where it read.
	local function moved(name: string, ops: { Operand }): Step?
		local out = ops[1].kind == "z"
		local z, tile = if out then ops[1] else ops[2], if out then ops[2] else ops[1]
		local count = z.count
		if (tile.by :: number) < 12 then
			local start = rows(tile, count)
			local each = {}
			for k = 0, count - 1 do
				each[k] = slot(member(z, k))
			end
			return function()
				local at = start()
				for k = 0, count - 1 do
					local row = at + k * (ZA // count)
					if out then
						load(each[k], row)
						if name == "movaz" then
							buffer.fill(m, row, 0, 16)
						end
					else
						store(row, each[k])
					end
				end
				return nil
			end
		end
		local bits = tile.bits
		if tile.slices > 128 // bits then
			return nil
		end
		-- A slice of 128-bit lanes goes in two parts.
		local size = math.min(bits, 64)
		local each: { Step } = {}
		for k = 0, count - 1 do
			local start, apart = tiles.slice(tile, k)
			local reg = slot(member(z, k))
			local lane = vector.lane(reg, size, false)
			local function place(i: number): number
				return if bits == 128 then 8 * i else i * apart
			end
			table.insert(each, function()
				local at = start()
				for i = 0, 128 // size - 1 do
					if out then
						local lo, hi = tiles.read(at + place(i), size)
						vector.insert(reg, size, i, lo, hi)
						if name == "movaz" then
							tiles.write(at + place(i), size, 0, 0)
						end
					else
						local lo, hi = lane(i)
						tiles.write(at + place(i), size, lo, hi)
					end
				end
				return nil
			end)
		end
		return function()
			for _, step in each do
				step()
			end
			return nil
		end
	end

	-- What isn't a number becomes the default NaN.
	local function settled(at: number, bits: number, brain: boolean)
		local lane = vector.lane(at, bits, false)
		for k = 0, 128 // bits - 1 do
			local lo, hi = lane(k)
			if brain then
				if lo % 0x8000 > 0x7F80 then
					vector.insert(at, 16, k, 0x7FC0, 0)
				end
			else
				vector.insert(at, bits, k, ArmUnit.settled(lo, hi, bits))
			end
		end
	end

	-- `smlall`: row `i` of four takes the products of lane `i` in each group of four.
	local function quarters(name: string, old: Operand, n: Operand, b: Operand, i: number): Step
		local signs, way = string.match(name, "^([su]+)ml([as])ll$")
		local first, second =
			string.sub(signs :: string, 1, 1) == "s", signs == "s" or signs == "us"
		local x, y = lanes(n, n.bits, first), lanes(b, n.bits, second)
		local c = lanes(old, old.bits, false)
		return state.lanesInto(old, nil, old.bits, function(k)
			local alo, ahi = x(4 * k + i)
			local blo, bhi = y(4 * k + i)
			local clo, chi = c(k)
			alo, ahi = ArmState.mul(alo, ahi, blo, bhi)
			return (if way == "s" then ArmState.sub else ArmState.add)(clo, chi, alo, ahi)
		end)
	end

	-- Arithmetic whose results are rows of `za`.
	local function onArray(name: string, ops: { Operand }): Step?
		local tile, bits = ops[1], ops[1].bits
		local groups = ops[2].count
		local start = rows(tile, groups)
		local old, floats = vectorAt(EXTRA, bits), string.find(name, "^b?f") ~= nil
		local at = slot(old)
		local each: { { step: Step, row: number } } = {}
		local vertical = string.match(name, "^(%a+)vdot$")
		for k = 0, groups - 1 do
			for i = 0, tile.slices - 1 do
				local from = { old }
				for index = 2, #ops do
					table.insert(from, member(ops[index], k))
				end
				local step: Step?
				if name == "add" or name == "sub" then
					if #from == 2 then
						table.insert(from, 2, old)
					end
					step = single(name, from)
				elseif #from == 2 then
					step = single(name, { old, old, from[2] })
				elseif string.sub(name, -2) == "ll" then
					step = quarters(name, old, from[2], from[3], i)
				elseif tile.slices == 2 then
					step = single(name .. (if i == 0 then "b" else "t"), from)
				elseif vertical then
					-- Lane `k` of each group of lanes in every register, side by side.
					local narrow = ops[2].bits
					local turned = vectorAt(EXTRA + 1, narrow)
					local all: { Lane } = {}
					for reg = 0, groups - 1 do
						all[reg] = lanes(member(ops[2], reg), narrow, false)
					end
					local gather = state.put(slot(turned), narrow, nil, false, function(lane)
						return all[lane % groups](lane - lane % groups + k)
					end)
					local sum = single(vertical .. "dot", { old, turned, from[3] })
					step = sum
						and function()
							gather();
							(sum :: Step)()
							return nil
						end
				else
					step = single(name, from)
				end
				if not step then
					return nil
				end
				table.insert(each, { step = step, row = 16 * (k * (16 // groups) + i) })
			end
		end
		local function run()
			local base = start()
			for _, one in each do
				load(at, base + one.row)
				one.step()
				if floats then
					settled(at, bits, bits == 16 and string.sub(name, 1, 1) == "b")
				end
				store(base + one.row, at)
			end
			return nil
		end
		return if floats then state.quietly(run) else run
	end

	-- Two or four registers into the lanes of one: side by side, or with an `n`, in turn.
	local function narrowed(name: string, ops: { Operand }): Step?
		local d, n, by = ops[1], ops[2], if ops[3] then ops[3].value else 0
		local bits, count = d.bits, n.count
		local wide, per = bits * count, 128 // (bits * count)
		local base, turns = string.gsub(name, "n$", "")
		local signed = string.sub(base, 1, 1) == "s"
		local toSigned = signed and string.sub(base, -1) ~= "u"
		local convert = if base == "fcvt"
			then unit.convert(32, 16, true)
			elseif base == "bfcvt" then unit.brain
			else nil
		local get = gathered({ n }, wide, signed)
		local step = spread(d, function(k)
			local lo, hi = get(if turns == 1 then k % count * per + k // count else k)
			if convert then
				return convert(lo, hi)
			elseif by > 0 then
				lo, hi = vector.shiftBy(lo, hi, -by, wide, signed, true, false, signed)
			end
			return vector.saturate(lo, hi, bits, signed, toSigned)
		end)
		return if convert then step else state.quietly(step)
	end

	local function onLists(name: string, ops: { Operand }): Step?
		local d, n = ops[1], ops[2]
		local bits, count = d.bits, d.count
		local per = 128 // bits
		local from = table.move(ops, 2, #ops, 1, {})
		if name == "zip" or name == "uzp" then
			if per < count then
				return nil
			end
			local get = gathered(from, bits, false)
			return spread(d, function(k)
				if name == "zip" then
					return get(k % count * per + k // count)
				end
				return get(count * (k % per) + k // per)
			end)
		elseif name == "sunpk" or name == "uunpk" then
			return spread(d, (gathered(from, bits // 2, name == "sunpk")))
		elseif name == "fcvtl" or name == "fcvt" then
			local get, widen = lanes(n, 16, false), unit.convert(16, 32, true)
			return spread(d, function(k)
				return widen(get(if name == "fcvtl" then k % 4 * 2 + k // 4 else k))
			end)
		end
		local each: { Step } = {}
		for k = 0, count - 1 do
			local result, own = vectorAt(SCRATCH + k, bits), slot(member(d, k))
			local one = { result }
			for _, op in from do
				table.insert(one, member(op, k))
			end
			local step = single(name, one)
			if not step then
				return nil
			end
			local to, run = slot(result), step
			table.insert(each, function()
				copy(to, own)
				return run()
			end)
		end
		return into(d, each)
	end

	-- The lanes `pn` turns on in register `k` of a group. The lowest bit gives their size, the bits
	-- above it their number, and bit 15 whether those are the ones left out.
	local function counted(value: number, k: number): number
		local size = bit32.band(value, -value, 15)
		if size == 0 then
			return 0
		end
		local bytes = (value % 0x80 - size) // 2
		local first = 2 ^ math.clamp(bytes - 16 * k, 0, 16) - 1
		if value >= 0x8000 then
			first = ALL - first
		end
		return bit32.band(first, EVERY[8 * size])
	end

	local function transfer(name: string, ops: { Operand }): Step
		local reg, pn, mem = ops[1], slot(ops[2]), ops[3]
		local bits, count = reg.bits, reg.count
		local size, loads = bits // 8, string.sub(name, 1, 2) == "ld"
		local at = memory.place(mem, bits, size, 16)
		local each: { Step } = {}
		for k = 0, count - 1 do
			local from, on, first = slot(member(reg, k)), MASKS + k, k * 128 // bits
			if loads then
				local get = memory.loads(at, size, false, 1, first)
				table.insert(each, state.put(from, bits, on, true, get))
			else
				local lane = vector.lane(from, bits, false)
				table.insert(each, function()
					memory.store(at, size, on, bits, 1, first, lane)
					return nil
				end)
			end
		end
		local run = memory.guarded(mem, at, ANY, bits, function()
			for _, step in each do
				step()
			end
			return nil
		end)
		return function()
			r[ANY] = 0
			for k = 0, count - 1 do
				r[MASKS + k] = counted(r[pn], k)
				r[ANY] = bit32.bor(r[ANY], r[MASKS + k])
			end
			return run()
		end
	end

	local function counting(name: string, ops: { Operand }): Step?
		local d = ops[1]
		local to, bits = slot(d), d.bits
		local size, groups = bits // 8, if d.kind == "pn" then ops[4].value else 2
		local total = groups * 128 // bits
		local left, down = steps(string.sub(name, 6), ops, total)
		local flags = ArmState.NZCV
		if d.kind == "pn" then
			return function()
				local some = left()
				local all = some == total
				local count = if down then total - some elseif all then 0 else some
				local turned = if down or all then 0x8000 else 0
				r[to] = if some == 0 then 0 else turned + 2 * size * count + size
				r[flags] = if down and all or not down and some > 0 then 1 else 0
				r[flags + 1] = if some == 0 then 1 else 0
				r[flags + 2] = if down and some == 0 or not down and not all then 1 else 0
				r[flags + 3] = 0
				return nil
			end
		end
		local other = slot(ScalableState.neighbour(d, 1))
		return function()
			local bytes = left() * size
			local first = 2 ^ bytes - 1
			if down then
				first = 2 ^ 32 - 2 ^ (32 - bytes)
			end
			local every = EVERY[bits] * 0x10001
			local value = bit32.band(first, every)
			state.test(every, value)
			r[to], r[other] = value % 0x10000, value // 0x10000
			return nil
		end
	end

	-- `pmov`: a predicate's lanes as neighbouring bits of a vector, and back.
	local function movedMask(d: Operand, n: Operand): Step
		local to, from = slot(d), slot(n)
		local p = if d.kind == "p" then d else n
		local count, size = 128 // p.bits, p.bits // 8
		local part = (if d.kind == "p" then n.index else d.index) or 0
		return function()
			local value = 0
			for k = 0, count - 1 do
				if d.kind == "p" then
					value += bit32.extract(r[from], part * count + k) * 2 ^ (k * size)
				else
					value += bit32.extract(r[from], k * size) * 2 ^ k
				end
			end
			if d.kind == "p" then
				r[to] = value
			elseif part > 0 then
				r[to] = bit32.replace(r[to], value, part * count, count)
			else
				-- Only the first part clears the others.
				r[to], r[to + 1], r[to + 2], r[to + 3] = value, 0, 0, 0
			end
			return nil
		end
	end

	local function byCounters(name: string, ops: { Operand }): Step?
		local d, n = ops[1], ops[2]
		if name == "ptrue" then
			local to, value = slot(d), 0x8000 + d.bits // 8
			return function()
				r[to] = value
				return nil
			end
		elseif name == "cntp" then
			local to, from, every = state.target(d), slot(n), EVERY[n.bits]
			return function()
				local sum = 0
				for k = 0, ops[3].value - 1 do
					local on = bit32.band(counted(r[from], k), every)
					while on > 0 do
						on = bit32.band(on, on - 1)
						sum += 1
					end
				end
				r[to], r[to + 1] = sum, 0
				return nil
			end
		elseif name == "pext" then
			local from, every, first = slot(n), EVERY[d.bits], (n.index :: number) * d.count
			return function()
				local value = r[from]
				for k = 0, d.count - 1 do
					local to = slot(ScalableState.neighbour(d, k))
					r[to] = bit32.band(counted(value, first + k), every)
				end
				return nil
			end
		elseif name == "pmov" then
			return movedMask(d, n)
		elseif name == "sel" then
			local each: { Step } = {}
			local pn = slot(n)
			for k = 0, d.count - 1 do
				local a = lanes(member(ops[3], k), d.bits, false)
				local b = lanes(member(ops[4], k), d.bits, false)
				local on = 0
				local step = state.lanesInto(vectorAt(SCRATCH + k, d.bits), nil, d.bits, function(i)
					return (if bit32.extract(on, i * d.bits // 8) == 1 then a else b)(i)
				end)
				table.insert(each, function()
					on = counted(r[pn], k)
					return step()
				end)
			end
			return into(d, each)
		elseif string.sub(name, 1, 5) == "while" then
			return counting(name, ops)
		elseif ops[#ops].kind == "mem" then
			return transfer(name, ops)
		end
		return nil
	end

	local function onTable(name: string, ops: { Operand }): Step?
		local d, n = ops[1], ops[2]
		local at = za + ZA
		if name == "zero" then
			return function()
				buffer.fill(m, at, 0, ZT0)
				return nil
			end
		elseif name == "movt" then
			local out = d.kind == "r"
			local place = at + ((if out then n.index else d.index) :: number)
			local to, from = if out then state.target(d) else 0, if out then 0 else slot(n)
			return function()
				if out then
					r[to], r[to + 1] = tiles.read(place, 64)
				else
					tiles.write(place, 64, r[from], r[from + 1])
				end
				return nil
			end
		elseif name == "ldr" or name == "str" then
			local place = memory.place(n, 64, 16, 64)
			return memory.guarded(n, place, nil, 8, function()
				for k = 0, 3 do
					if name == "ldr" then
						r[MASKS], r[MASKS + 1], r[MASKS + 2], r[MASKS + 3] =
							memory.loadRow(place.spot(k))
						store(at + 16 * k, MASKS)
					else
						load(MASKS, at + 16 * k)
						memory.storeRow(
							place.spot(k),
							r[MASKS],
							r[MASKS + 1],
							r[MASKS + 2],
							r[MASKS + 3]
						)
					end
				end
				return nil
			end)
		end
		-- Numbers of 2 or 4 bits pick from the 16 words.
		local bits = if name == "luti2" then 2 else 4
		local from, index = slot(ops[3]), ops[3].index :: number
		local all = d.count * 128 // d.bits
		local first = index % (128 // (bits * all)) * all
		return spread(d, function(k)
			local spot = (first + k) * bits
			local i = bit32.extract(r[from + spot // 32], spot % 32, bits)
			return tiles.read(at + 4 * i, d.bits), 0
		end)
	end

	--- The step for an instruction on several registers, if it is one.
	return function(name: string, ops: { Operand }): Step?
		local first, second = ops[1], ops[2]
		if not first or not isSeveral(name, ops) then
			return nil
		elseif first.kind == "zt" or second and second.kind == "zt" then
			return onTable(name, ops)
		elseif name == "zero" then
			local start = rows(first, first.count)
			return function()
				local at = start()
				for k = 0, first.count - 1 do
					buffer.fill(m, at + k * (ZA // first.count), 0, 16 * first.slices)
				end
				return nil
			end
		elseif name == "mov" or name == "movaz" then
			return moved(name, ops)
		elseif first.kind == "za" then
			return onArray(name, ops)
		end
		local step = byCounters(name, ops)
		if step then
			return step
		elseif first.count > 1 then
			return onLists(name, ops)
		end
		return narrowed(name, ops)
	end
end

return ScalableGroups
