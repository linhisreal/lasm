--!strict
const ScalableCode = require("./ScalableCode")
const ScalableState = require("./ScalableState")
const ArmState = require("@lasm/arm/ArmState")
const ArmUnit = require("@lasm/arm/ArmUnit")

type Operand = ScalableCode.Operand

type Step = ArmState.Step
type Numbers = { number }

const FPCR, FPSR, INEXACT = ArmState.FPCR, ArmState.FPSR, 32
const LEAST = 2 ^ -126

const ADD, SUB, MUL, DIV, FUSED, MORE, LESS, APART = 1, 2, 3, 4, 5, 6, 7, 8
const TWO: { [string]: number } = {
	add = ADD,
	sub = SUB,
	mul = MUL,
	div = DIV,
	max = MORE,
	maxnm = MORE,
	min = LESS,
	minnm = LESS,
	abd = APART,
}
const THREE: { [string]: { own: boolean, neg: number } } = {
	fmla = { own = true, neg = 0 },
	fmls = { own = true, neg = 1 },
	fnmla = { own = true, neg = 3 },
	fnmls = { own = true, neg = 2 },
	fmad = { own = false, neg = 0 },
	fmsb = { own = false, neg = 1 },
	fnmad = { own = false, neg = 3 },
	fnmsb = { own = false, neg = 2 },
}

export function new(
	state: ScalableState.State
): (name: string, ops: { Operand }, general: Step) -> Step?
	-- `general` does the same when FPCR isn't zero.
	const r, words, slot, SIZE = state.r, state.words, state.slot, state.size
	const unit, vector, full = state.unit, state.vector, state.full
	const scratch = buffer.create(8)
	const left: Numbers, right: Numbers, third: Numbers = {}, {}, {}
	const low: Numbers, high: Numbers = {}, {}

	const function reading(op: Operand, bits: number): (((to: Numbers) -> ())?, ScalableState.Lane)
		-- An index is one of each 128 bits.
		const lanes, per = 8 * SIZE // bits, 128 // bits
		if op.kind == "imm" then
			const lo, hi = ArmUnit.float(op.value, bits)
			return function(to)
				for k = 1, lanes do
					to[k] = op.value
				end
			end, function()
				return lo, hi
			end
		end
		const at, index = slot(op), op.index
		const lane = state.lane(at, bits, false)
		if op.kind ~= "z" or op.bits ~= bits then
			return nil, lane
		end

		const function all(to: Numbers)
			if bits == 32 then
				for i, w in words do
					buffer.writeu32(scratch, 0, r[at + w])
					to[i] = buffer.readf32(scratch, 0)
				end
				return
			end
			for i = 1, #words, 2 do
				const w = at + words[i]
				buffer.writeu32(scratch, 0, r[w])
				buffer.writeu32(scratch, 4, r[w + 1])
				to[(i + 1) // 2] = buffer.readf64(scratch, 0)
			end
		end

		if not index then
			return all, lane
		end
		return function(to)
			all(to)
			for k = 1, lanes, per do
				const x = to[k + index]
				for i = k, k + per - 1 do
					to[i] = x
				end
			end
		end, function(k)
			return lane(k - k % per + index)
		end
	end

	return function(name, ops, general)
		const own, p = ScalableState.governed(ops)
		local d, n, k = own[1], own[2], own[3]
		const bits = d.bits
		if #own ~= 3 or bits ~= 32 and bits ~= 64 or string.sub(name, 1, 1) ~= "f" then
			return nil
		end
		local kind, fused = string.sub(name, 2), THREE[name]
		if kind == "subr" or kind == "divr" then
			kind, n, k = string.sub(kind, 1, 3), k, n
		end
		const how = if fused then FUSED else TWO[kind]
		if not how then
			return nil
		end
		const added = if not fused then n elseif fused.own then d else k
		if fused and not fused.own then
			n, k = d, n
		end
		const a, aLane = reading(n, bits)
		const b, bLane = reading(k, bits)
		const c, cLane = reading(added, bits)
		if not a or not b or not c then
			return nil
		end
		const first, second, last = a, b, c
		const exactly = if fused then
				unit.fma(bits, fused.neg)
			else
				vector.floatTwo(kind, bits) :: any
		const negates = fused ~= nil and fused.neg % 2 == 1
		const takes = fused ~= nil and fused.neg >= 2
		const to, on, zeroes = slot(d), if p then slot(p) else 0, p ~= nil and p.how == "z"
		const lanes, slots, at = 8 * SIZE // bits, state.spots[bits].slots, state.spots[bits].at

		const function one(i: number)
			const alo, ahi = aLane(i - 1)
			const blo, bhi = bLane(i - 1)
			const clo, chi = cLane(i - 1)
			low[i], high[i] = exactly(alo, ahi, blo, bhi, clo, chi)
		end

		const function pick(i: number, lane: ScalableState.Lane)
			low[i], high[i] = lane(i - 1)
		end

		const function float32(i: number)
			const x, y = left[i], right[i]
			local v: number, exact = 0, true
			if how == FUSED then
				const z = if takes then -third[i] else third[i]
				const product = if negates then -(x * y) else x * y
				v = product + z
				exact = v - product == z and v - z == product
				if not exact then
					-- A sum just off the middle of two floats could round twice, the wrong way.
					buffer.writef64(scratch, 0, v)
					if buffer.readu32(scratch, 0) % 0x20000000 == 0x10000000 then
						return one(i)
					end
				end
			elseif how == ADD then
				v = x + y
				exact = v - x == y and v - y == x
			elseif how == MUL then
				v = x * y
			elseif how == DIV then
				v = x / y
			else
				v = x - y
				exact = x - v == y and v + y == x
				if how == APART then
					v = math.abs(v)
				end
			end
			buffer.writef32(scratch, 0, v)
			const w = buffer.readf32(scratch, 0)
			const size = math.abs(w)
			if not (size > LEAST and size < math.huge or v == 0 and exact) then
				return one(i)
			elseif w ~= v or not exact or how == DIV and w * y ~= x then
				r[FPSR] = bit32.bor(r[FPSR], INEXACT)
			end
			low[i] = buffer.readu32(scratch, 0)
			return
		end

		const function float64(i: number)
			const x, y = left[i], right[i]
			local v: number, exact = 0, false
			if how == ADD then
				v = x + y
				exact = v - x == y and v - y == x
			elseif how == MUL or how == DIV then
				-- Whether these are exact takes longer to find out, but once is enough.
				if not bit32.btest(r[FPSR], INEXACT) then
					return one(i)
				end
				v = if how == MUL then x * y else x / y
				exact = v == 0 and (how == MUL and (x == 0 or y == 0) or x == 0)
			else
				v = x - y
				exact = x - v == y and v + y == x
				if how == APART then
					v = math.abs(v)
				end
			end
			const size = math.abs(v)
			if not (size > 1e-290 and size < 1e299 or v == 0 and exact) then
				return one(i)
			elseif not exact then
				r[FPSR] = bit32.bor(r[FPSR], INEXACT)
			end
			buffer.writef64(scratch, 0, v)
			low[i], high[i] = buffer.readu32(scratch, 0), buffer.readu32(scratch, 4)
			return
		end

		const function larger(i: number)
			const x, y = left[i], right[i]
			if x > y then
				pick(i, if how == MORE then aLane else bLane)
			elseif x < y then
				pick(i, if how == MORE then bLane else aLane)
			else
				-- Equal, which could be zeros of either sign, or not numbers.
				one(i)
			end
		end

		const run = if how == MORE or how == LESS then
				larger
			elseif bits == 32 then
				float32
			elseif how == FUSED then
				one
			else
				float64
		return function()
			if r[FPCR] ~= 0 then
				return general()
			end
			if run ~= one then
				first(left)
				second(right)
				if fused then
					last(third)
				end
			end
			const all = not p or full(on, bits)
			for i = 1, lanes do
				if all or bit32.extract(r[on + slots[i]], at[i]) == 1 then
					run(i)
				end
			end
			const per = bits // 32
			for i = 1, lanes do
				const w = to + words[(i - 1) * per + 1]
				if all or bit32.extract(r[on + slots[i]], at[i]) == 1 then
					r[w] = low[i]
					if per == 2 then
						r[w + 1] = high[i]
					end
				elseif zeroes then
					r[w] = 0
					if per == 2 then
						r[w + 1] = 0
					end
				end
			end
			return nil
		end
	end
end
