--!strict
-- What SVE's interpreted instructions share: their operands, and results under a predicate.
-- Vectors are 128 bits or 256, where the upper half has slots of its own. Predicates have a bit for
-- each byte.
local ArmState = require("./ArmState")
local ArmVector = require("./ArmVector")
local ScalableCode = require("./ScalableCode")

type Step = ArmState.Step
type Operand = ScalableCode.Operand
export type Lane = (number) -> (number, number)

local ZERO, NONE, VECTORS = ArmState.ZERO, ArmState.NONE, ArmState.VECTORS

local ScalableState = {
	PREDICATES = 270,
	FFR = 286,
	SVCR = 287,
	TPIDR2 = 288,
	--- `tpidr_el0`, which programs without SVE have too.
	TPIDR = 290,
	--- From a register's slots to those of its upper half, and to a half's copy of a predicate.
	UPPER = 256,
	HALF = 220,
	--- Words of a vector from its first slot.
	WORDS = { 0, 1, 2, 3, 256, 257, 258, 259 },
}

-- The first bit of each lane in 128 bits, by the lane's size in bits.
local EVERY: { [number]: number } =
	{ [8] = 0xFFFF, [16] = 0x5555, [32] = 0x1111, [64] = 0x0101, [128] = 1 }

--- With `half`, everything is that of one half of each register, as if it were all.
function ScalableState.new(cpu: ArmState.Cpu, vector: ArmVector.Vector, half: number?)
	local r = cpu.r
	local long = cpu.vector == 32 and not half
	local bank = (half or 0) * ScalableState.UPPER
	local predicates = ScalableState.PREDICATES + (if half then ScalableState.HALF else 0)
	local every = {}
	for bits, mask in EVERY do
		every[bits] = if long then mask * 0x10001 else mask
	end
	local state = {
		cpu = cpu,
		r = r,
		vector = vector,
		unit = vector.unit,
		-- The bytes of a vector.
		size = if long then 32 else 16,
		-- Every byte's bit, and the first of each lane, by the lane's size in bits.
		all = every[8],
		every = every,
		words = table.move(ScalableState.WORDS, 1, if long then 8 else 4, 1, {}),
	}

	--- The lanes of the vector at slot `at`, from number `first` on.
	function state.lane(at: number, bits: number, signed: boolean, first: number?): Lane
		local lower = vector.lane(at, bits, signed, first)
		if not long then
			return lower
		end
		local count, from = 128 // bits, first or 0
		local upper = vector.lane(at + ScalableState.UPPER, bits, signed, from - count)
		return function(k)
			return (if k + from < count then lower else upper)(k)
		end
	end

	function state.insert(d: number, bits: number, k: number, lo: number, hi: number)
		local count = 128 // bits
		if k >= count then
			d, k = d + ScalableState.UPPER, k - count
		end
		vector.insert(d, bits, k, lo, hi)
	end
	if not long then
		state.insert = vector.insert
	end

	--- Zeros what is past the 128 bits that an instruction wrote.
	function state.clearUpper(d: number)
		if long then
			for w = ScalableState.UPPER, ScalableState.UPPER + 3 do
				r[d + w] = 0
			end
		end
	end

	--- A register's first slot, with 31 as the zero register or, if `stack`, `sp`.
	function state.slot(op: Operand, stack: boolean?): number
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

	--- An operand's lanes: of a register, or one value for all of them.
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

	--- Computes the lanes that are on, then writes them. The others stay, or with `zeroes`
	--- become zero.
	function state.put(d: number, bits: number, p: number?, zeroes: boolean, f: Lane): Step
		local out: { number } = table.create(4 * state.size // (bits // 8), 0)
		local count, bytes = state.size * 8 // bits, bits // 8
		return function()
			local on = if p then r[p] else state.all
			for k = 0, count - 1 do
				if bit32.extract(on, k * bytes) == 1 then
					out[2 * k + 1], out[2 * k + 2] = f(k)
				end
			end
			for k = 0, count - 1 do
				if bit32.extract(on, k * bytes) == 1 then
					state.insert(d, bits, k, out[2 * k + 1], out[2 * k + 2])
				elseif zeroes then
					state.insert(d, bits, k, 0, 0)
				end
			end
			return nil
		end
	end

	--- `put` by an instruction's first operand and its predicate, if it has one.
	function state.lanesInto(d: Operand, p: Operand?, bits: number, f: Lane): Step
		local on = if p then state.slot(p) else nil
		return state.put(state.slot(d), bits, on, p ~= nil and p.how == "z", f)
	end

	--- `step` without the saturation it notes, which SVE has no flag for.
	function state.quietly(step: Step): Step
		return function()
			local status = r[ArmState.FPSR]
			step()
			r[ArmState.FPSR] = status
			return nil
		end
	end

	--- Sets the flags as `ptest` does for `value` under `on`.
	function state.test(on: number, value: number)
		local z = ArmState.NZCV
		local first = bit32.band(on, -on)
		local last = if on == 0 then 0 else 2 ^ (31 - bit32.countlz(on))
		r[z] = if bit32.btest(value, first) then 1 else 0
		r[z + 1] = if bit32.btest(value, on) then 0 else 1
		r[z + 2] = if bit32.btest(value, last) then 0 else 1
		r[z + 3] = 0
	end

	function state.readable(addr: number, size: number): boolean
		return cpu.span(addr, 0, size)
	end

	--- Whether lane `k` is on in the predicate at slot `p`.
	function state.isOn(p: number, bits: number, k: number): boolean
		return bit32.extract(r[p], k * bits // 8) == 1
	end

	--- A scalar register's new value; the rest of it becomes zero.
	function state.single(d: number, bits: number, lo: number, hi: number)
		r[d] = if bits < 32 then lo % 2 ^ bits else lo
		r[d + 1] = if bits == 64 then hi else 0
		r[d + 2], r[d + 3] = 0, 0
		state.clearUpper(d)
	end

	--- A predicate of the lanes that are on in `p` and hold, with the flags if `sets`.
	function state.flagged(
		d: Operand,
		p: Operand,
		bits: number,
		sets: boolean,
		holds: (number) -> boolean
	): Step
		local to, on = state.slot(d), state.slot(p)
		local count, bytes = state.size * 8 // bits, bits // 8
		return function()
			local mask, value = bit32.band(r[on], every[bits]), 0
			for k = 0, count - 1 do
				if bit32.extract(mask, k * bytes) == 1 and holds(k) then
					value += 2 ^ (k * bytes)
				end
			end
			r[to] = value
			if sets then
				state.test(mask, value)
			end
			return nil
		end
	end

	return state
end

--- What a change of mode leaves in the registers it clears.
function ScalableState.clear(r: { [number]: number }, size: number)
	for at = VECTORS, VECTORS + 127 do
		r[at] = 0
		if size > 16 then
			r[at + ScalableState.UPPER] = 0
		end
	end
	for at = ScalableState.PREDICATES, ScalableState.FFR do
		r[at] = 0
	end
	-- Every exception counts as raised.
	r[ArmState.FPSR] = 0x0800003F
end

--- Predicate `k` after `op`.
function ScalableState.neighbour(op: Operand, k: number): Operand
	local next = table.clone(op)
	next.n = (op.n + k) % 16
	return next
end

--- The register after the one at slot `at`; `z31` is followed by `z0`.
function ScalableState.after(at: number): number
	local first = if at >= VECTORS + ScalableState.UPPER
		then VECTORS + ScalableState.UPPER
		else VECTORS
	return first + (at + 4 - first) % 128
end

--- The operands without their predicate, and that.
function ScalableState.governed(ops: { Operand }): ({ Operand }, Operand?)
	local p = ops[2]
	if not p or p.kind ~= "p" then
		return ops, nil
	end
	local rest = table.clone(ops)
	table.remove(rest, 2)
	return rest, p
end

export type State = typeof(ScalableState.new(
	(nil :: any) :: ArmState.Cpu,
	(nil :: any) :: ArmVector.Vector
))

return ScalableState
