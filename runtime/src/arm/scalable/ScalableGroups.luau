--!strict
const ScalableCode = require("./ScalableCode")
const ScalableMemory = require("./ScalableMemory")
const ScalableState = require("./ScalableState")
const ScalableTiles = require("./ScalableTiles")
const ArmState = require("@lasm/arm/ArmState")
const ArmUnit = require("@lasm/arm/ArmUnit")

type Operand = ScalableCode.Operand
type Lane = ScalableState.Lane

type Step = ArmState.Step
type Decode = (name: string, ops: { Operand }) -> Step?
type Steps = (how: string, ops: { Operand }, lanes: number) -> (() -> number, boolean)

const ZT0, PART = ScalableTiles.ZT0, ScalableState.PART

-- Vectors past `z31`, for what an instruction reads or writes on the way, and the masks after them.
const SCRATCH, EXTRA, MASKS = 32, 36, 244
const ANY = MASKS + 4

const function member(op: Operand, r: number): Operand
	if op.kind ~= "z" or op.count == 1 then
		return op
	end
	const one = table.clone(op)
	one.n, one.count, one.step = (op.n + r * op.step) % 32, 1, 1
	return one
end

const function vectorAt(n: number, bits: number): Operand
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

const function isSeveral(name: string, ops: { Operand }): boolean
	if name == "movaz" or name == "pmov" then
		return true
	end
	for _, op in ops do
		const groups = op.kind == "za" and op.by and (op.by < 12 or op.slices > 1)
		if groups or op.kind == "pn" or op.kind == "zt" or op.kind == "p" and op.count > 1 then
			return true
		end
	end
	const first, second = ops[1], ops[2]
	if not second or first.kind ~= "z" then
		return false
	elseif first.count > 1 then
		return ops[#ops].kind ~= "mem"
	end
	const narrows = string.find(name, "cvt") or string.find(name, "shr")
	return second.kind == "z" and second.count > 1 and narrows ~= nil
end

export function new(
	state: ScalableState.State,
	memory: ScalableMemory.Memory,
	tiles: ScalableTiles.Tiles,
	single: Decode,
	steps: Steps
): Decode
	const r, slot, unit, vector = state.r, state.slot, state.unit, state.vector
	const lanes, m, za = state.lanes, tiles.m, tiles.za
	const SIZE, ALL, EVERY, WORDS = state.size, state.all, state.every, state.words
	const ZA, BITS = SIZE * SIZE, 8 * SIZE

	const function copy(to: number, from: number)
		for _, w in WORDS do
			r[to + w] = r[from + w]
		end
	end

	const function into(d: Operand, each: { Step }): Step
		const to = {}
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

	const function spread(d: Operand, f: Lane): Step
		const each, per = {}, BITS // d.bits
		for k = 0, d.count - 1 do
			const to = slot(vectorAt(SCRATCH + k, d.bits))
			table.insert(each, state.put(to, d.bits, nil, false, function(i)
				return f(k * per + i)
			end))
		end
		return into(d, each)
	end

	const function gathered(from: { Operand }, bits: number, signed: boolean): (Lane, number)
		const all: { Lane } = {}
		for _, op in from do
			for k = 0, op.count - 1 do
				table.insert(all, state.lane(slot(member(op, k)), bits, signed))
			end
		end
		const per = BITS // bits
		return function(k)
			return all[k // per + 1](k % per)
		end, #all
	end

	const function rows(op: Operand, groups: number): () -> number
		-- Each of the `groups` starts at the same row of its own part of `za`.
		const by, index, apart = 2 * (op.by :: number), op.index :: number, SIZE // groups
		return function()
			const k = (r[by] + index) % apart
			return za + SIZE * (k - k % op.slices)
		end
	end

	const function load(to: number, at: number)
		for k, w in WORDS do
			r[to + w] = buffer.readu32(m, at + 4 * k - 4)
		end
	end

	const function store(at: number, from: number)
		for k, w in WORDS do
			buffer.writeu32(m, at + 4 * k - 4, r[from + w])
		end
	end

	const function moved(name: string, ops: { Operand }): Step?
		-- `movaz` leaves zeros where it read.
		const out = ops[1].kind == "z"
		const z, tile = if out then ops[1] else ops[2], if out then ops[2] else ops[1]
		const count = z.count
		if (tile.by :: number) < 12 then
			const start = rows(tile, count)
			const each = {}
			for k = 0, count - 1 do
				each[k] = slot(member(z, k))
			end
			return function()
				const at = start()
				for k = 0, count - 1 do
					const row = at + k * (ZA // count)
					if out then
						load(each[k], row)
						if name == "movaz" then
							buffer.fill(m, row, 0, SIZE)
						end
					else
						store(row, each[k])
					end
				end
				return nil
			end
		end
		const bits = tile.bits
		if tile.slices > BITS // bits then
			return nil
		end
		const size = math.min(bits, 64)
		const each: { Step } = {}
		for k = 0, count - 1 do
			const start, apart = tiles.slice(tile, k)
			const reg = slot(member(z, k))
			const lane = state.lane(reg, size, false)
			const function place(i: number): number
				return if bits == 128 then i // 2 * apart + i % 2 * 8 else i * apart
			end

			table.insert(each, function()
				const at = start()
				for i = 0, BITS // size - 1 do
					if out then
						const lo, hi = tiles.read(at + place(i), size)
						state.insert(reg, size, i, lo, hi)
						if name == "movaz" then
							tiles.write(at + place(i), size, 0, 0)
						end
					else
						const lo, hi = lane(i)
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

	const function settled(at: number, bits: number, brain: boolean)
		const lane = state.lane(at, bits, false)
		for k = 0, BITS // bits - 1 do
			const lo, hi = lane(k)
			if brain then
				if lo % 0x8000 > 0x7F80 then
					state.insert(at, 16, k, 0x7FC0, 0)
				end
			else
				state.insert(at, bits, k, ArmUnit.settled(lo, hi, bits))
			end
		end
	end

	const function quarters(name: string, old: Operand, n: Operand, b: Operand, i: number): Step
		-- Row `i` of four takes the products of lane `i` in each group of four.
		const signs, way = string.match(name, "^([su]+)ml([as])ll$")
		const first, second =
			string.sub(signs :: string, 1, 1) == "s",
			signs == "s" or signs == "us"
		const x, y = lanes(n, n.bits, first), state.lane(slot(b), n.bits, second)
		const c = lanes(old, old.bits, false)
		return state.lanesInto(old, nil, old.bits, function(k)
			local alo, ahi = x(4 * k + i)
			-- An index counts from the start of each 128 bits.
			const blo, bhi = y(
				if b.index then (k - k % (128 // old.bits)) * 4 + b.index else 4 * k + i
			)
			const clo, chi = c(k)
			alo, ahi = ArmState.mul(alo, ahi, blo, bhi)
			return (if way == "s" then ArmState.sub else ArmState.add)(clo, chi, alo, ahi)
		end)
	end

	const function onArray(name: string, ops: { Operand }): Step?
		const tile, bits = ops[1], ops[1].bits
		const groups = ops[2].count
		const start = rows(tile, groups)
		const old, floats = vectorAt(EXTRA, bits), string.find(name, "^b?f") ~= nil
		const at = slot(old)
		const each: { { step: Step, row: number } } = {}
		const vertical = string.match(name, "^(%a+)vdot$")
		for k = 0, groups - 1 do
			for i = 0, tile.slices - 1 do
				const from = { old }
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
					const narrow = ops[2].bits
					const turned = vectorAt(EXTRA + 1, narrow)
					const all: { Lane } = {}
					for reg = 0, groups - 1 do
						all[reg] = lanes(member(ops[2], reg), narrow, false)
					end
					const gather = state.put(slot(turned), narrow, nil, false, function(lane)
						return all[lane % groups](lane - lane % groups + k)
					end)
					const sum = single(vertical .. "dot", { old, turned, from[3] })
					step = sum and function()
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
				table.insert(each, { step = step, row = SIZE * (k * (SIZE // groups) + i) })
			end
		end

		const function run()
			const base = start()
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

	const function narrowed(name: string, ops: { Operand }): Step?
		const d, n, by = ops[1], ops[2], if ops[3] then ops[3].value else 0
		const bits, count = d.bits, n.count
		const wide, per = bits * count, BITS // (bits * count)
		const base, turns = string.gsub(name, "n$", "")
		const signed = string.sub(base, 1, 1) == "s"
		const toSigned = signed and string.sub(base, -1) ~= "u"
		const convert = if base == "fcvt" then
				unit.convert(32, 16, true)
			elseif base == "bfcvt" then
				unit.brain
			else
				nil
		const get = gathered({ n }, wide, signed)
		const step = spread(d, function(k)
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

	const function onLists(name: string, ops: { Operand }): Step?
		const d, n = ops[1], ops[2]
		const bits, count = d.bits, d.count
		const per = BITS // bits
		const from = table.move(ops, 2, #ops, 1, {})
		if name == "zip" or name == "uzp" then
			if per < count then
				return nil
			end

			const function source(k: number): number
				if name == "zip" then
					return k % count * per + k // count
				end
				return count * (k % per) + k // per
			end

			if bits < 128 then
				const get = gathered(from, bits, false)
				return spread(d, function(k)
					return get(source(k))
				end)
			end
			const get = gathered(from, 64, false)
			const halves = table.clone(d)
			halves.bits = 64
			return spread(halves, function(k)
				return get(2 * source(k // 2) + k % 2)
			end)
		elseif name == "sunpk" or name == "uunpk" then
			return spread(d, (gathered(from, bits // 2, name == "sunpk")))
		elseif name == "fcvtl" or name == "fcvt" then
			const get, widen = lanes(n, 16, false), unit.convert(16, 32, true)
			return spread(d, function(k)
				return widen(
					get(if name == "fcvtl" then k % (SIZE // 4) * 2 + k // (SIZE // 4) else k)
				)
			end)
		end
		const each: { Step } = {}
		for k = 0, count - 1 do
			const result, own = vectorAt(SCRATCH + k, bits), slot(member(d, k))
			const one = { result }
			for _, op in from do
				table.insert(one, member(op, k))
			end
			const step = single(name, one)
			if not step then
				return nil
			end
			const to, run = slot(result), step
			table.insert(each, function()
				copy(to, own)
				return run()
			end)
		end
		return into(d, each)
	end

	const function counted(value: number, k: number, w: number): number
		-- The lowest bit gives the lanes' size, the rest their number, and bit 15 inverts them.
		const size = bit32.band(value, -value, 15)
		if size == 0 then
			return 0
		end
		const bytes = (value % (8 * SIZE) - size) // 2
		local first = state.lowest(math.min(bytes - SIZE * k, SIZE), w)
		if bit32.extract(value, 15) == 1 then
			first = ALL - first
		end
		return bit32.band(first, EVERY[8 * size])
	end

	const function transfer(name: string, ops: { Operand }): Step
		const reg, pn, mem = ops[1], slot(ops[2]), ops[3]
		const bits, count = reg.bits, reg.count
		const size, loads = bits // 8, string.sub(name, 1, 2) == "ld"
		const at = memory.place(mem, bits, size, SIZE)
		const each: { Step } = {}
		for k = 0, count - 1 do
			const from, on, first = slot(member(reg, k)), MASKS + k, k * BITS // bits
			if loads then
				const get = memory.loads(at, size, false, 1, first)
				table.insert(each, state.put(from, bits, on, true, get))
			else
				const lane = state.lane(from, bits, false)
				table.insert(each, function()
					memory.store(at, size, on, bits, 1, first, lane)
					return nil
				end)
			end
		end
		const run = memory.guarded(mem, at, ANY, bits, function()
			for _, step in each do
				step()
			end
			return nil
		end)
		return function()
			for w = 0, state.past, PART do
				r[ANY + w] = 0
				for k = 0, count - 1 do
					r[MASKS + k + w] = counted(r[pn], k, w)
					r[ANY + w] = bit32.bor(r[ANY + w], r[MASKS + k + w])
				end
			end
			return run()
		end
	end

	const function setCounter(to: number, value: number)
		for w = PART, state.past, PART do
			r[to + w] = 0
		end
		r[to] = value
	end

	const function counting(name: string, ops: { Operand }): Step?
		const d = ops[1]
		const to, bits = slot(d), d.bits
		const size, groups = bits // 8, if d.kind == "pn" then ops[4].value else 2
		const total = groups * BITS // bits
		const left, down = steps(string.sub(name, 6), ops, total)
		const flags = ArmState.NZCV
		const function flag(some: number)
			const all = some == total
			r[flags] = if down and all or not down and some > 0 then 1 else 0
			r[flags + 1] = if some == 0 then 1 else 0
			r[flags + 2] = if down and some == 0 or not down and not all then 1 else 0
			r[flags + 3] = 0
		end

		if d.kind == "pn" then
			return function()
				const some = left()
				const all = some == total
				const count = if down then total - some elseif all then 0 else some
				const turned = if down or all then 0x8000 else 0
				setCounter(to, if some == 0 then 0 else turned + 2 * size * count + size)
				flag(some)
				return nil
			end
		end
		const other = slot(ScalableState.neighbour(d, 1))
		return function()
			const some = left()
			flag(some)
			for k = 0, 1 do
				const bytes = math.clamp(some * size - SIZE * (if down then 1 - k else k), 0, SIZE)
				for w = 0, state.past, PART do
					const first = if down then
							bit32.bnot(state.lowest(SIZE - bytes, w))
						else
							state.lowest(bytes, w)
					r[(if k == 0 then to else other) + w] = bit32.band(first, EVERY[bits])
				end
			end
			return nil
		end
	end

	const function movedMask(d: Operand, n: Operand): Step
		const to, from = slot(d), slot(n)
		const p = if d.kind == "p" then d else n
		const count, size = BITS // p.bits, p.bits // 8
		const part = (if d.kind == "p" then n.index else d.index) or 0
		const first = part * count
		if d.kind == "p" then
			return state.mask(to, function(w)
				local value = 0
				for k = 0, math.min(32, SIZE) // size - 1 do
					const bit = first + w // 8 // size + k
					value += bit32.extract(r[from + WORDS[bit // 32 + 1]], bit % 32)
						* 2 ^ (k * size)
				end
				return value
			end)
		end
		return function()
			if part == 0 then
				-- Only the first part clears the others.
				for _, w in WORDS do
					r[to + w] = 0
				end
			end
			for k = 0, count - 1 do
				const at, bit = to + WORDS[(first + k) // 32 + 1], (first + k) % 32
				r[at] = bit32.replace(r[at], if state.isOn(from, p.bits, k) then 1 else 0, bit)
			end
			return nil
		end
	end

	const function byCounters(name: string, ops: { Operand }): Step?
		const d, n = ops[1], ops[2]
		if name == "ptrue" then
			const to, value = slot(d), 0x8000 + d.bits // 8
			return function()
				setCounter(to, value)
				return nil
			end
		elseif name == "cntp" then
			const to, from, every = state.target(d), slot(n), EVERY[n.bits]
			return function()
				local sum = 0
				for k = 0, ops[3].value - 1 do
					sum += state.count(function(w)
						return bit32.band(counted(r[from], k, w), every)
					end)
				end
				r[to], r[to + 1] = sum, 0
				return nil
			end
		elseif name == "pext" then
			const from, every, first = slot(n), EVERY[d.bits], (n.index :: number) * d.count
			return function()
				const value = r[from]
				for k = 0, d.count - 1 do
					const to = slot(ScalableState.neighbour(d, k))
					for w = 0, state.past, PART do
						r[to + w] = bit32.band(counted(value, first + k, w), every)
					end
				end
				return nil
			end
		elseif name == "pmov" then
			return movedMask(d, n)
		elseif name == "sel" then
			const each: { Step } = {}
			const pn = slot(n)
			for k = 0, d.count - 1 do
				const a = lanes(member(ops[3], k), d.bits, false)
				const b = lanes(member(ops[4], k), d.bits, false)
				const on = MASKS + k
				const step = state.lanesInto(vectorAt(SCRATCH + k, d.bits), nil, d.bits, function(i)
					return (if state.isOn(on, d.bits, i) then a else b)(i)
				end)
				table.insert(each, function()
					for w = 0, state.past, PART do
						r[on + w] = counted(r[pn], k, w)
					end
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

	const function onTable(name: string, ops: { Operand }): Step?
		const d, n = ops[1], ops[2]
		const at = za + ZA
		if name == "zero" then
			return function()
				buffer.fill(m, at, 0, ZT0)
				return nil
			end
		elseif name == "movt" then
			const out = d.kind == "r"
			const place = at + ((if out then n.index else d.index) :: number)
			const to, from = if out then state.target(d) else 0, if out then 0 else slot(n)
			return function()
				if out then
					r[to], r[to + 1] = tiles.read(place, 64)
				else
					tiles.write(place, 64, r[from], r[from + 1])
				end
				return nil
			end
		elseif name == "ldr" or name == "str" then
			const place = memory.place(n, 64, 16, 64)
			return memory.guarded(n, place, nil, 8, function()
				for k = 0, 3 do
					if name == "ldr" then
						r[MASKS], r[MASKS + 1], r[MASKS + 2], r[MASKS + 3] = memory.loadRow(
							place.spot(k)
						)
						for w = 0, 3 do
							buffer.writeu32(m, at + 16 * k + 4 * w, r[MASKS + w])
						end
					else
						for w = 0, 3 do
							r[MASKS + w] = buffer.readu32(m, at + 16 * k + 4 * w)
						end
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
		const bits = if name == "luti2" then 2 else 4
		const from, index = slot(ops[3]), ops[3].index :: number
		const all = d.count * BITS // d.bits
		const first = index % (BITS // (bits * all)) * all
		return spread(d, function(k)
			const spot = (first + k) * bits
			const i = bit32.extract(r[from + WORDS[spot // 32 + 1]], spot % 32, bits)
			return tiles.read(at + 4 * i, d.bits), 0
		end)
	end

	return function(name: string, ops: { Operand }): Step?
		const first, second = ops[1], ops[2]
		if not first or not isSeveral(name, ops) then
			return nil
		elseif first.kind == "zt" or second and second.kind == "zt" then
			return onTable(name, ops)
		elseif name == "zero" then
			const start = rows(first, first.count)
			return function()
				const at = start()
				for k = 0, first.count - 1 do
					buffer.fill(m, at + k * (ZA // first.count), 0, SIZE * first.slices)
				end
				return nil
			end
		elseif name == "mov" or name == "movaz" then
			return moved(name, ops)
		elseif first.kind == "za" then
			return onArray(name, ops)
		end
		const step = byCounters(name, ops)
		if step then
			return step
		elseif first.count > 1 then
			return onLists(name, ops)
		end
		return narrowed(name, ops)
	end
end
