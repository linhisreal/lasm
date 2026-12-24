--!strict
-- SVE's arithmetic on floats of 32 and 64 bits in long vectors, done to all of a vector at once.
-- Luau's own numbers give the result and whether it is exact unless a lane is unusual, which then
-- goes through the exact functions alone.
local ArmState = require("./ArmState")
local ArmUnit = require("./ArmUnit")
local ScalableCode = require("./ScalableCode")
local ScalableState = require("./ScalableState")

type Step = ArmState.Step
type Operand = ScalableCode.Operand
type Numbers = { number }

local FPCR, FPSR, INEXACT = ArmState.FPCR, ArmState.FPSR, 32
-- The smallest normal `float`.
local LEAST = 2 ^ -126

local ADD, SUB, MUL, DIV, FUSED, MORE, LESS, APART = 1, 2, 3, 4, 5, 6, 7, 8
local TWO: { [string]: number } = {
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
-- Whether the first register is what is added, and what negates the product (1) and that (2).
local THREE: { [string]: { own: boolean, neg: number } } = {
	fmla = { own = true, neg = 0 },
	fmls = { own = true, neg = 1 },
	fnmla = { own = true, neg = 3 },
	fnmls = { own = true, neg = 2 },
	fmad = { own = false, neg = 0 },
	fmsb = { own = false, neg = 1 },
	fnmad = { own = false, neg = 3 },
	fnmsb = { own = false, neg = 2 },
}

local ScalableReals = {}

--- Gives the step for an instruction, or nil if it isn't such arithmetic; `general` does the same
--- when FPCR isn't zero.
function ScalableReals.new(
	state: ScalableState.State
): (name: string, ops: { Operand }, general: Step) -> Step?
	local r, words, slot, SIZE = state.r, state.words, state.slot, state.size
	local unit, vector, full = state.unit, state.vector, state.full
	local scratch = buffer.create(8)
	local left: Numbers, right: Numbers, third: Numbers = {}, {}, {}
	local low: Numbers, high: Numbers = {}, {}

	-- What fills a table with an operand's lanes, and those as words. An index is one of each 128
	-- bits.
	local function reading(op: Operand, bits: number): (((to: Numbers) -> ())?, ScalableState.Lane)
		local lanes, per = 8 * SIZE // bits, 128 // bits
		if op.kind == "imm" then
			local lo, hi = ArmUnit.float(op.value, bits)
			return function(to)
				for k = 1, lanes do
					to[k] = op.value
				end
			end, function()
				return lo, hi
			end
		end
		local at, index = slot(op), op.index
		local lane = state.lane(at, bits, false)
		if op.kind ~= "z" or op.bits ~= bits then
			return nil, lane
		end
		local function all(to: Numbers)
			if bits == 32 then
				for i, w in words do
					buffer.writeu32(scratch, 0, r[at + w])
					to[i] = buffer.readf32(scratch, 0)
				end
				return
			end
			for i = 1, #words, 2 do
				local w = at + words[i]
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
				local x = to[k + index]
				for i = k, k + per - 1 do
					to[i] = x
				end
			end
		end, function(k)
			return lane(k - k % per + index)
		end
	end

	return function(name, ops, general)
		local own, p = ScalableState.governed(ops)
		local d, n, k = own[1], own[2], own[3]
		local bits = d.bits
		if #own ~= 3 or bits ~= 32 and bits ~= 64 or string.sub(name, 1, 1) ~= "f" then
			return nil
		end
		local kind, fused = string.sub(name, 2), THREE[name]
		if kind == "subr" or kind == "divr" then
			kind, n, k = string.sub(kind, 1, 3), k, n
		end
		local how = if fused then FUSED else TWO[kind]
		if not how then
			return nil
		end
		local added = if not fused then n elseif fused.own then d else k
		if fused and not fused.own then
			n, k = d, n
		end
		local a, aLane = reading(n, bits)
		local b, bLane = reading(k, bits)
		local c, cLane = reading(added, bits)
		if not a or not b or not c then
			return nil
		end
		local first, second, last = a, b, c
		local exactly = if fused
			then unit.fma(bits, fused.neg)
			else vector.floatTwo(kind, bits) :: any
		local negates = fused ~= nil and fused.neg % 2 == 1
		local takes = fused ~= nil and fused.neg >= 2
		local to, on, zeroes = slot(d), if p then slot(p) else 0, p ~= nil and p.how == "z"
		local lanes, slots, at = 8 * SIZE // bits, state.spots[bits].slots, state.spots[bits].at

		-- An unusual lane.
		local function one(i: number)
			local alo, ahi = aLane(i - 1)
			local blo, bhi = bLane(i - 1)
			local clo, chi = cLane(i - 1)
			low[i], high[i] = exactly(alo, ahi, blo, bhi, clo, chi)
		end

		-- One of the operands as it is.
		local function pick(i: number, lane: ScalableState.Lane)
			low[i], high[i] = lane(i - 1)
		end

		local function float32(i: number)
			local x, y = left[i], right[i]
			local v: number, exact = 0, true
			if how == FUSED then
				local z = if takes then -third[i] else third[i]
				local product = if negates then -(x * y) else x * y
				v = product + z
				exact = v - product == z and v - z == product
				if not exact then
					-- A sum just off the middle of two floats could round to it first, and then the
					-- wrong way.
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
			local w = buffer.readf32(scratch, 0)
			local size = math.abs(w)
			if not (size > LEAST and size < math.huge or v == 0 and exact) then
				return one(i)
			elseif w ~= v or not exact or how == DIV and w * y ~= x then
				r[FPSR] = bit32.bor(r[FPSR], INEXACT)
			end
			low[i] = buffer.readu32(scratch, 0)
			return
		end

		local function float64(i: number)
			local x, y = left[i], right[i]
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
			local size = math.abs(v)
			if not (size > 1e-290 and size < 1e299 or v == 0 and exact) then
				return one(i)
			elseif not exact then
				r[FPSR] = bit32.bor(r[FPSR], INEXACT)
			end
			buffer.writef64(scratch, 0, v)
			low[i], high[i] = buffer.readu32(scratch, 0), buffer.readu32(scratch, 4)
			return
		end

		local function larger(i: number)
			local x, y = left[i], right[i]
			if x > y then
				pick(i, if how == MORE then aLane else bLane)
			elseif x < y then
				pick(i, if how == MORE then bLane else aLane)
			else
				-- Equal, which could be zeros of either sign, or not numbers.
				one(i)
			end
		end

		local run = if how == MORE or how == LESS
			then larger
			elseif bits == 32 then float32
			elseif how == FUSED then one
			else float64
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
			local all = not p or full(on, bits)
			for i = 1, lanes do
				if all or bit32.extract(r[on + slots[i]], at[i]) == 1 then
					run(i)
				end
			end
			local per = bits // 32
			for i = 1, lanes do
				local w = to + words[(i - 1) * per + 1]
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

return ScalableReals
