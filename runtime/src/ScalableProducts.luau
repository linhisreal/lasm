--!strict
-- SME's outer products, with each vector's lanes read once for the whole tile.
local ArmState = require("./ArmState")
local ArmUnit = require("./ArmUnit")
local ScalableCode = require("./ScalableCode")
local ScalableState = require("./ScalableState")

type Step = ArmState.Step
type Operand = ScalableCode.Operand
type Numbers = { number }
-- A tile's lane after the products of row `i` and column `k` are added to it.
type Sum = (i: number, k: number, lo: number, hi: number) -> (number, number)

local TWO_32 = 4294967296
local FPCR = ArmState.FPCR
local DEFAULT_NAN = 0x7FC00000
-- The smallest normal `float`.
local LEAST = 2 ^ -126
local NEG_ZERO = -0.0

local function count(x: number): number
	x -= bit32.band(bit32.rshift(x, 1), 0x55555555)
	x = bit32.band(x, 0x33333333) + bit32.band(bit32.rshift(x, 2), 0x33333333)
	x = bit32.band(x + bit32.rshift(x, 4), 0x0F0F0F0F)
	return (x + x // 0x100 + x // 0x10000 + x // 0x1000000) % 0x40
end

local ScalableProducts = {}

--- Gives the step for `fmopa` and the like on the tiles in `m` from `za` on, if it is one.
function ScalableProducts.new(state: ScalableState.State, m: buffer, za: number)
	local r, unit, slot = state.r, state.unit, state.slot
	local lanes, SIZE = state.lanes, state.size
	local scratch = buffer.create(8)
	local settled, value16 = ArmUnit.settled, ArmUnit.value16

	-- The float nearest to `x + y`, for `x` with no more bits than a double holds, or nil if it
	-- takes the exact way.
	local function sum32(x: number, y: number): number?
		local z = x + y
		if z ~= z then
			return DEFAULT_NAN
		end
		buffer.writef64(scratch, 0, z)
		-- A sum just off the middle of two floats could round to it first, and then the wrong way.
		local middle = buffer.readu32(scratch, 0) % 0x20000000 == 0x10000000
		if middle or math.abs(z) < LEAST then
			if z - x ~= y or z - y ~= x then
				return nil
			end
		end
		buffer.writef32(scratch, 0, z)
		return buffer.readu32(scratch, 0)
	end

	-- The same for f16.
	local function sum16(x: number, y: number): number?
		local z = x + y
		if z ~= z then
			return 0x7E00
		end
		local size = math.abs(z)
		if not (size >= 2 ^ -14 and size < 65504) or z - x ~= y or z - y ~= x then
			return nil
		end
		local part, e = math.frexp(size)
		part *= 2048
		local whole = math.floor(part)
		local rest = part - whole
		if rest > 0.5 or rest == 0.5 and whole % 2 == 1 then
			whole += 1
		end
		return (e + 13) * 1024 + whole + (if z < 0 then 0x8000 else 0)
	end

	local function float32(w: number): number
		buffer.writeu32(scratch, 0, w)
		return buffer.readf32(scratch, 0)
	end

	return function(name: string, ops: { Operand }): Step?
		local kind, way = string.match(name, "^(%a*)mop([as])$")
		if not kind then
			return nil
		end
		local tile, minus = ops[1], way == "s"
		local rows, columns, bits, from = slot(ops[2]), slot(ops[3]), tile.bits, ops[4].bits
		local per, sign = bits // from, if minus then -1 else 1
		local floats = kind == "f" or kind == "bf"
		local a = lanes(ops[4], from, kind == "s" or kind == "su")
		local b = lanes(ops[5], from, kind == "s" or kind == "us")
		-- The lanes' words, their values for the kinds that use them, and which lanes of each group
		-- are on, a bit for each.
		local xlo: Numbers, xhi: Numbers, x: Numbers, xOn: Numbers = {}, {}, {}, {}
		local ylo: Numbers, yhi: Numbers, y: Numbers, yOn: Numbers = {}, {}, {}, {}

		local function read(
			get: ScalableState.Lane,
			on: number,
			los: Numbers,
			his: Numbers,
			values: Numbers,
			groups: Numbers,
			turn: number
		)
			for k = 0, SIZE * 8 // from - 1 do
				local lo, hi, by = 0, 0, 1
				if k % per == 0 then
					groups[k // per + 1] = 0
				end
				-- Each side is zero on its own, so infinity by a lane that is off is NaN.
				if state.isOn(on, from, k) then
					groups[k // per + 1] += 2 ^ (k % per)
					lo, hi = get(k)
					by = turn
				end
				los[k + 1], his[k + 1] = lo, hi
				local value = if hi > 0 then lo - TWO_32 else lo
				if kind == "f" then
					value = if from == 16 then value16(lo) elseif from == 32 then float32(lo) else 0
				elseif kind == "bf" then
					value = float32(lo * 0x10000)
				end
				values[k + 1] = by * value
			end
		end

		-- What is the same for all lanes, in the instruction's own order of rounding.
		local exactly: Sum
		local sum: Sum?
		if kind == "b" then
			-- The number of bits that are the same.
			exactly = function(i: number, k: number, lo: number, _: number): (number, number)
				return (lo + sign * (32 - count(bit32.bxor(xlo[i], ylo[k])))) % TWO_32, 0
			end
		elseif not floats then
			exactly = function(i: number, k: number, lo: number, hi: number): (number, number)
				local total = 0
				for j = (i - 1) * per + 1, i * per do
					total += x[j] * y[j + (k - i) * per]
				end
				total += lo
				return total % TWO_32, if bits == 64 then (hi + total // TWO_32) % TWO_32 else 0
			end
		elseif per == 1 and kind == "f" then
			local fused = unit.fma(bits, if minus then 1 else 0)
			exactly = function(i: number, k: number, lo: number, hi: number): (number, number)
				lo, hi = fused(xlo[i], xhi[i], ylo[k], yhi[k], lo, hi)
				return settled(lo, hi, bits)
			end
			if bits == 16 then
				sum = function(i: number, k: number, lo: number, hi: number): (number, number)
					local w = sum16(x[i] * y[k], value16(lo))
					if w then
						return w, 0
					end
					return exactly(i, k, lo, hi)
				end
			elseif bits == 32 then
				sum = function(i: number, k: number, lo: number, hi: number): (number, number)
					local w = sum32(x[i] * y[k], float32(lo))
					if w then
						return w, 0
					end
					return exactly(i, k, lo, hi)
				end
			end
		elseif per == 1 then
			exactly = function(i: number, k: number, lo: number, _: number): (number, number)
				local w = unit.brainSum(xlo[i], ylo[k], lo, minus)
				return if w % 0x8000 > 0x7F80 then 0x7FC0 else w, 0
			end
		elseif kind == "f" then
			local add = unit.two("add", 32)
			local turn = if minus then 0x8000 else 0
			exactly = function(i: number, k: number, lo: number, _: number): (number, number)
				local first, second = 2 * i - 1, 2 * k - 1
				local w = unit.dotHalves(
					bit32.bxor(xlo[first], if xOn[i] % 2 == 1 then turn else 0),
					ylo[second],
					bit32.bxor(xlo[first + 1], if xOn[i] >= 2 then turn else 0),
					ylo[second + 1]
				)
				return settled(add(lo, 0, w, 0), 0, 32)
			end
			sum = function(i: number, k: number, lo: number, hi: number): (number, number)
				local first, second = 2 * i - 1, 2 * k - 1
				local p, q = x[first] * y[second], x[first + 1] * y[second + 1]
				local z = p + q
				local w = if z - p == q and z - q == p then sum32(z, NEG_ZERO) else nil
				if w then
					w = sum32(float32(w), float32(lo))
				end
				if w then
					return w, 0
				end
				return exactly(i, k, lo, hi)
			end
		else
			local turn = if minus then 0x8000 else 0
			exactly = function(i: number, k: number, lo: number, _: number): (number, number)
				local first, second = 2 * i - 1, 2 * k - 1
				local low = bit32.bxor(xlo[first], if xOn[i] % 2 == 1 then turn else 0)
				local high = bit32.bxor(xlo[first + 1], if xOn[i] >= 2 then turn else 0)
				return unit.brainDot(
					lo,
					low + high * 0x10000,
					ylo[second] + ylo[second + 1] * 0x10000
				),
					0
			end
		end
		local quick: Sum = sum or exactly
		local size, across = bits // 8, SIZE * 8 // bits
		local function step()
			read(a, rows, xlo, xhi, x, xOn, sign)
			read(b, columns, ylo, yhi, y, yOn, 1)
			local f = if r[FPCR] == 0 then quick else exactly
			for i = 1, across do
				if xOn[i] == 0 then
					continue
				end
				local at = za + SIZE * (tile.n + size * (i - 1))
				for k = 1, across do
					if bit32.btest(xOn[i], yOn[k]) then
						if bits == 32 then
							local w = f(i, k, buffer.readu32(m, at), 0)
							buffer.writeu32(m, at, w)
						elseif bits == 64 then
							local lo, hi = f(i, k, buffer.readu32(m, at), buffer.readu32(m, at + 4))
							buffer.writeu32(m, at, lo)
							buffer.writeu32(m, at + 4, hi)
						else
							local w = f(i, k, buffer.readu16(m, at), 0)
							buffer.writeu16(m, at, w)
						end
					end
					at += size
				end
			end
			return nil
		end
		return if floats then state.quietly(step) else step
	end
end

return ScalableProducts
