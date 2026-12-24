--!strict
local ArmState = require("../ArmState")
local ArmVector = require("../ArmVector")
local ScalableCode = require("./ScalableCode")

type Step = ArmState.Step
type Operand = ScalableCode.Operand
export type Lane = (number) -> (number, number)
export type Mask = (w: number) -> number

local ZERO, NONE, VECTORS = ArmState.ZERO, ArmState.NONE, ArmState.VECTORS

local ScalableState = {
	PREDICATES = 270,
	FFR = 286,
	SVCR = 287,
	TPIDR2 = 288,
	-- `tpidr_el0`, which programs without SVE have too.
	TPIDR = 290,
	PART = 256,
	-- From a predicate to a copy of the bits for one part.
	COPY = 220,
}

local PART = ScalableState.PART

-- The first bit of each lane in 128 bits, by the lane's size in bits.
local EVERY: { [number]: number } =
	{ [8] = 0xFFFF, [16] = 0x5555, [32] = 0x1111, [64] = 0x0101, [128] = 1 }

function ScalableState.new(cpu: ArmState.Cpu, vector: ArmVector.Vector, size: number, part: number?)
	-- With `part`, everything is that of one part of each register, as if it were all.
	local r = cpu.r
	size = if part then 16 else size
	local parts = size // 16
	local bank = (part or 0) * PART
	local predicates = ScalableState.PREDICATES + (if part then ScalableState.COPY else 0)
	local every = {}
	for bits, mask in EVERY do
		every[bits] = if parts > 1 then mask * 0x10001 else mask
	end
	local words = {}
	for k = 0, 4 * parts - 1 do
		table.insert(words, k // 4 * PART + k % 4)
	end
	-- Where a predicate keeps the bit of each lane, by the lane's size in bits.
	local spots: { [number]: { slots: { number }, at: { number } } } = {}
	for bits in EVERY do
		local spot = { slots = {}, at = {} }
		for byte = 0, size - 1, bits // 8 do
			table.insert(spot.slots, byte // 32 * PART)
			table.insert(spot.at, byte % 32)
		end
		spots[bits] = spot
	end
	-- From a predicate's first slot to its last.
	local past = (math.ceil(parts / 2) - 1) * PART
	local state = {
		cpu = cpu,
		r = r,
		vector = vector,
		unit = vector.unit,
		size = size,
		-- Every byte's bit in one slot, and the first of each lane, by the lane's size in bits.
		all = every[8],
		every = every,
		words = words,
		spots = spots,
		past = past,
	}

	function state.lane(at: number, bits: number, signed: boolean, first: number?): Lane
		local from: number = first or 0
		if parts == 1 then
			return vector.lane(at, bits, signed, from)
		end
		if bits == 64 then
			return function(k)
				k += from
				local w = at + k // 2 * PART + k % 2 * 2
				return r[w], r[w + 1]
			end
		end
		local per = 32 // bits
		if not signed then
			return function(k)
				k += from
				local w = k // per
				return bit32.extract(r[at + w // 4 * PART + w % 4], k % per * bits, bits), 0
			end
		end
		local least, above = 2 ^ (bits - 1), 2 ^ 32 - 2 ^ bits
		return function(k)
			k += from
			local w = k // per
			local value = bit32.extract(r[at + w // 4 * PART + w % 4], k % per * bits, bits)
			if value >= least then
				return value + above, 0xFFFFFFFF
			end
			return value, 0
		end
	end

	function state.insert(d: number, bits: number, k: number, lo: number, hi: number)
		local count = 128 // bits
		vector.insert(d + k // count * PART, bits, k % count, lo, hi)
	end

	if parts == 1 then
		state.insert = vector.insert
	end

	function state.clearUpper(d: number)
		for k = 5, #words do
			r[d + words[k]] = 0
		end
	end

	function state.slot(op: Operand, stack: boolean?): number
		-- 31 is the zero register or, if `stack`, `sp`.
		if op.kind == "r" then
			return if op.n == 31 and not stack then ZERO else 2 * op.n
		elseif op.kind == "p" or op.kind == "pn" then
			return predicates + op.n
		end
		return VECTORS + 4 * op.n + (if op.kind == "z" then bank else 0)
	end

	function state.target(op: Operand): number
		return if op.n == 31 then NONE else 2 * op.n
	end

	function state.lanes(op: Operand, bits: number, signed: boolean, stack: boolean?): Lane
		local at = if op.kind == "imm" then 0 else state.slot(op, stack)
		if op.kind == "imm" then
			return function()
				return op.lo, op.hi
			end
		elseif op.kind == "r" then
			return function()
				return r[at], r[at + 1]
			end
		elseif op.kind == "f" then
			return vector.each(at, bits, signed, 0)
		elseif op.index then
			local get, index = state.lane(at, bits, signed), op.index
			return function()
				return get(index)
			end
		end
		return state.lane(at, bits, signed)
	end

	function state.put(d: number, bits: number, p: number?, zeroes: boolean, f: Lane): Step
		-- All are known before any is written; the others stay, or with `zeroes` become zero.
		local count, on = state.size * 8 // bits, p or 0
		local low: { number }, high: { number } = table.create(count, 0), table.create(count, 0)
		local slots, at = spots[bits].slots, spots[bits].at
		local per = 32 // bits
		return function()
			for k = 1, count do
				if not p or bit32.extract(r[on + slots[k]], at[k]) == 1 then
					low[k], high[k] = f(k - 1)
				end
			end
			if per == 0 then
				for k = 1, count do
					local to = d + words[2 * k - 1]
					if not p or bit32.extract(r[on + slots[k]], at[k]) == 1 then
						r[to], r[to + 1] = low[k], high[k]
					elseif zeroes then
						r[to], r[to + 1] = 0, 0
					end
				end
				return nil
			end
			local k = 1
			for _, w in words do
				local word = if zeroes then 0 else r[d + w]
				for from = 0, 31, bits do
					if not p or bit32.extract(r[on + slots[k]], at[k]) == 1 then
						word = bit32.replace(word, low[k], from, bits)
					end
					k += 1
				end
				r[d + w] = word
			end
			return nil
		end
	end

	function state.lanesInto(d: Operand, p: Operand?, bits: number, f: Lane): Step
		local on = if p then state.slot(p) else nil
		return state.put(state.slot(d), bits, on, p ~= nil and p.how == "z", f)
	end

	function state.quietly(step: Step): Step
		-- SVE has no flag for the saturation that `step` notes.
		return function()
			local status = r[ArmState.FPSR]
			step()
			r[ArmState.FPSR] = status
			return nil
		end
	end

	function state.lowest(count: number, w: number): number
		return 2 ^ math.clamp(count - w // 8, 0, 32) - 1
	end

	function state.test(on: Mask, value: Mask)
		-- `value` and `on` give the slot `w` past the first.
		local z = ArmState.NZCV
		local first, any, last = nil :: boolean?, false, false
		for w = 0, past, PART do
			local mask, set = on(w), value(w)
			if mask ~= 0 then
				if first == nil then
					first = bit32.btest(set, bit32.band(mask, -mask))
				end
				any = any or bit32.btest(set, mask)
				last = bit32.btest(set, 2 ^ (31 - bit32.countlz(mask)))
			end
		end
		r[z] = if first then 1 else 0
		r[z + 1] = if any then 0 else 1
		r[z + 2] = if last then 0 else 1
		r[z + 3] = 0
	end

	function state.mask(to: number, value: Mask, on: Mask?): Step
		-- All of the predicate is known before any of it is written.
		local out: { [number]: number } = {}
		local function result(w: number): number
			return out[w]
		end

		return function()
			for w = 0, past, PART do
				out[w] = value(w)
			end
			if on then
				state.test(on, result)
			end
			for w = 0, past, PART do
				r[to + w] = out[w]
			end
			return nil
		end
	end

	function state.read(p: number, bits: number?): Mask
		-- Only the bits that `bits`-bit lanes look at.
		local keeps = every[bits or 8]
		return function(w)
			return bit32.band(r[p + w], keeps)
		end
	end

	function state.full(p: number, bits: number): boolean
		local each = every[bits]
		for w = 0, past, PART do
			local all = if size - w // 8 >= 32
				then each
				else bit32.band(each, state.lowest(size, w))
			if bit32.band(r[p + w], all) ~= all then
				return false
			end
		end
		return true
	end

	function state.ends(on: Mask): (number?, number)
		-- Nil if no lane is on.
		local first, last = nil :: number?, 0
		for w = 0, past, PART do
			local mask = on(w)
			if mask ~= 0 then
				first = first or w // 8 + bit32.countrz(mask)
				last = w // 8 + 31 - bit32.countlz(mask)
			end
		end
		return first, last
	end

	function state.count(on: Mask): number
		local n = 0
		for w = 0, past, PART do
			local left = on(w)
			while left > 0 do
				left = bit32.band(left, left - 1)
				n += 1
			end
		end
		return n
	end

	function state.readable(addr: number, bytes: number): boolean
		return cpu.span(addr, 0, bytes)
	end

	function state.isOn(p: number, bits: number, k: number): boolean
		local bit = k * bits // 8
		return bit32.extract(r[p + bit // 32 * PART], bit % 32) == 1
	end

	function state.single(d: number, bits: number, lo: number, hi: number)
		-- The rest of the register becomes zero.
		r[d] = if bits < 32 then lo % 2 ^ bits else lo
		r[d + 1] = if bits == 64 then hi else 0
		r[d + 2], r[d + 3] = 0, 0
		state.clearUpper(d)
	end

	function state.flagged(
		d: Operand,
		p: Operand,
		bits: number,
		sets: boolean,
		holds: (number) -> boolean
	): Step
		local to, on = state.slot(d), state.slot(p)
		local bytes, mask = bits // 8, state.read(on, bits)
		return state.mask(to, function(w)
			local left, value = mask(w), 0
			while left ~= 0 do
				local bit = bit32.countrz(left)
				if holds((w // 8 + bit) // bytes) then
					value += 2 ^ bit
				end
				left = bit32.band(left, left - 1)
			end
			return value
		end, if sets then mask else nil)
	end

	return state
end

function ScalableState.clearing(r: { [number]: number }, size: number): (n: number) -> ()
	return function(n)
		for part = 1, size // 16 - 1 do
			local at = VECTORS + 4 * n + part * PART
			r[at], r[at + 1], r[at + 2], r[at + 3] = 0, 0, 0, 0
		end
	end
end

function ScalableState.shorten(r: { [number]: number }, size: number)
	for part = 1, size // 16 - 1 do
		for at = VECTORS + part * PART, VECTORS + part * PART + 127 do
			r[at] = 0
		end
	end
	for w = 0, size * 8 - 1, PART do
		for at = ScalableState.PREDICATES, ScalableState.FFR do
			r[at + w] = 0
		end
	end
end

function ScalableState.clear(r: { [number]: number }, size: number)
	for at = VECTORS, VECTORS + 127 do
		r[at] = 0
	end
	ScalableState.shorten(r, size)
	-- Every exception counts as raised.
	r[ArmState.FPSR] = 0x0800003F
end

function ScalableState.lengths(r: { [number]: number }, longest: number)
	-- Both lengths start as `longest`.
	local lengths = { normal = longest, streaming = longest, longest = longest }

	function lengths.set(streaming: boolean, size: number)
		-- A new length clears what it leaves undefined, and SME's turns `za` off.
		if streaming and size ~= lengths.streaming then
			lengths.streaming = size
			r[ScalableState.SVCR] = 0
		elseif not streaming and size ~= lengths.normal then
			lengths.normal = size
			ScalableState.shorten(r, longest)
		end
	end

	return lengths
end

function ScalableState.neighbour(op: Operand, k: number): Operand
	local next = table.clone(op)
	next.n = (op.n + k) % 16
	return next
end

function ScalableState.after(at: number): number
	-- `z31` is followed by `z0`.
	local first = at - (at - VECTORS) % PART
	return first + (at + 4 - first) % 128
end

function ScalableState.governed(ops: { Operand }): ({ Operand }, Operand?)
	local p = ops[2]
	if not p or p.kind ~= "p" then
		return ops, nil
	end
	local rest = table.clone(ops)
	table.remove(rest, 2)
	return rest, p
end

export type Lengths = typeof(ScalableState.lengths({}, 16))
export type State = typeof(ScalableState.new(
	(nil :: any) :: ArmState.Cpu,
	(nil :: any) :: ArmVector.Vector,
	16
))

return ScalableState
