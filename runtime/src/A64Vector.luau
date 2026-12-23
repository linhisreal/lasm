--!strict
-- AArch64's vector and scalar float instructions.
local ArmExtension = require("./ArmExtension")
local ArmState = require("./ArmState")
local ArmUnit = require("./ArmUnit")
local ArmVector = require("./ArmVector")

local ZERO, NONE, NZCV, VECTORS = ArmState.ZERO, ArmState.NONE, ArmState.NZCV, ArmState.VECTORS

type Step = ArmState.Step
type Mover = (number, number) -> ()

local extract = bit32.extract

-- By bits 13 to 11, bit 23 as 8 and U as 16.
local SAME: { [number]: string } = {
	[0] = "maxnm",
	[1] = "mla",
	[2] = "add",
	[3] = "mulx",
	[4] = "cmeq",
	[6] = "max",
	[7] = "recps",
	[8] = "minnm",
	[9] = "mls",
	[10] = "sub",
	[14] = "min",
	[15] = "rsqrts",
	[19] = "mul",
	[20] = "cmge",
	[21] = "acge",
	[23] = "div",
	[26] = "abd",
	[28] = "cmgt",
	[29] = "acgt",
}
local PAIRS: { [number]: string } =
	{ [16] = "maxnm", [18] = "add", [22] = "max", [24] = "minnm", [30] = "min" }
local ZEROS: { [number]: string } =
	{ [12] = "cmgt", [13] = "cmeq", [14] = "cmlt", [44] = "cmge", [45] = "cmle" }
local TWO_SOURCES = {
	[0] = "mul",
	[1] = "div",
	[2] = "add",
	[3] = "sub",
	[4] = "max",
	[5] = "min",
	[6] = "maxnm",
	[7] = "minnm",
	[8] = "mul",
}
local INTEGRAL: { [number]: string } =
	{ [8] = "n", [9] = "p", [10] = "m", [11] = "z", [12] = "a", [14] = "x", [15] = "i" }
local ELEMENTS: { [number]: number } =
	{ [2] = 8, [3] = 9, [6] = 10, [7] = 11, [10] = 12, [11] = 13 }
local ELEMENT_TYPES: { [number]: number } = { [0] = 16, [2] = 32, [3] = 64 }
local TYPES: { [number]: number } = { [0] = 32, [1] = 64, [3] = 16 }
-- The rounding of `fcvtn`, `fcvtp`, `fcvtm` and `fcvtz`.
local WAYS = { [0] = 0, [1] = ArmUnit.UP, [2] = ArmUnit.DOWN, [3] = ArmUnit.ZERO_WARD }

local A64Vector = {}

local function slot(n: number): number
	return VECTORS + 4 * n
end

function A64Vector.new(cpu: ArmState.Cpu)
	local r = cpu.r
	local vector = ArmVector.new(cpu, false)
	local unit = vector.unit
	local extension = ArmExtension.new(cpu, vector)

	-- The low `bits` of a register.
	local function read(at: number, bits: number): (number, number)
		if bits == 64 then
			return r[at], r[at + 1]
		elseif bits == 16 then
			return r[at] % 0x10000, 0
		end
		return r[at], 0
	end

	local function write(at: number, lo: number, hi: number)
		r[at], r[at + 1], r[at + 2], r[at + 3] = lo, hi, 0, 0
	end

	-- An integer or float between a register and memory.
	local function mover(loads: boolean, bytes: number, t: number): Mover
		local at = slot(t)
		if bytes == 16 then
			local load, store = ArmState.loader(cpu, 8, false), ArmState.storer(cpu, 8)
			if loads then
				return function(base, offset)
					local lo, hi = load(base, offset)
					local up, top = load(base, offset + 8)
					r[at], r[at + 1], r[at + 2], r[at + 3] = lo, hi, up, top
				end
			end
			return function(base, offset)
				store(base, offset, r[at], r[at + 1])
				store(base, offset + 8, r[at + 2], r[at + 3])
			end
		elseif loads then
			local load = ArmState.loader(cpu, bytes, false)
			return function(base, offset)
				write(at, load(base, offset))
			end
		end
		local store = ArmState.storer(cpu, bytes)
		return function(base, offset)
			store(base, offset, r[at], r[at + 1])
		end
	end

	local function structure(code: number): Step?
		local loads = extract(code, 22) == 1
		local n, t, m = 2 * extract(code, 5, 5), extract(code, 0, 5), extract(code, 16, 5)
		local after = extract(code, 23) == 1
		local bytes = if extract(code, 30) == 1 then 16 else 8
		local op, size = extract(code, 12, 4), extract(code, 10, 2)
		local move: (number) -> ()
		local total: number
		if code >= 0x80000000 or extract(code, 29) == 1 or (not after and m ~= 0) then
			return nil
		elseif extract(code, 24) == 0 then
			local counts: { [number]: { number } } = {
				[0] = { 1, 4 },
				[2] = { 4, 1 },
				[4] = { 1, 3 },
				[6] = { 3, 1 },
				[7] = { 1, 1 },
				[8] = { 1, 2 },
				[10] = { 2, 1 },
			}
			local count = counts[op]
			if not count or extract(code, 21) == 1 then
				return nil
			end
			local groups = {}
			for i = 0, count[1] - 1 do
				local group = {}
				for k = 0, count[2] - 1 do
					table.insert(group, slot((t + i + k) % 32))
				end
				table.insert(groups, group)
			end
			move = vector.structures(loads, groups, 8 * 2 ^ size, bytes, true)
			total = count[1] * count[2] * bytes
		else
			local many = op // 2 % 2 * 2 + extract(code, 21) + 1
			local kind = op // 4
			local registers = {}
			for k = 0, many - 1 do
				table.insert(registers, slot((t + k) % 32))
			end
			local index: number?
			if kind == 3 then
				if not loads then
					return nil
				end
			else
				local place = (bytes // 16) * 8 + op % 2 * 4 + size
				if kind == 2 then
					kind += size % 2
				end
				size = kind
				index = place // 2 ^ size
			end
			move = vector.oneLane(loads, registers, 8 * 2 ^ size, index, bytes, true)
			total = many * 2 ^ size
		end
		return function()
			move(r[n])
			if after then
				local lo, hi = total, 0
				if m ~= 31 then
					lo, hi = r[2 * m], r[2 * m + 1]
				end
				r[n], r[n + 1] = ArmState.add(r[n], r[n + 1], lo, hi)
			end
			return nil
		end
	end

	local function compared(order: number)
		r[NZCV] = if order == 1 then 1 else 0
		r[NZCV + 1] = if order == 2 then 1 else 0
		r[NZCV + 2] = if order ~= 1 then 1 else 0
		r[NZCV + 3] = if order == 3 then 1 else 0
	end

	local function oneSource(op: number, bits: number, d: number, n: number): Step?
		local f: ArmUnit.Pair
		local to = bits
		if op == 0 then
			f = unit.convert(bits, bits)
		elseif op == 1 then
			f = unit.abs(bits)
		elseif op == 2 then
			f = unit.neg(bits)
		elseif op == 3 then
			f = unit.one("sqrt", bits)
		elseif op == 6 and bits == 64 then
			-- `bfcvt` has the type of a double and reads a single.
			bits, to, f = 32, 16, unit.brain
		elseif op < 8 then
			to = TYPES[op - 4]
			if not to or to == bits then
				return nil
			end
			f = unit.convert(bits, to)
		elseif INTEGRAL[op] then
			f = unit.integral(bits, INTEGRAL[op])
		elseif op >= 16 and op <= 19 and bits ~= 16 then
			f = unit.fit(bits, if op < 18 then 32 else 64, op % 2 == 1)
		else
			return nil
		end
		return function()
			write(d, f(read(n, bits)))
			return nil
		end
	end

	local function general(code: number, bits: number?, fraction: number): Step?
		local wide = code >= 0x80000000
		local way, op = extract(code, 19, 2), extract(code, 16, 3)
		local rn, rd = extract(code, 5, 5), extract(code, 0, 5)
		local n, d = slot(rn), slot(rd)
		local x = if rn == 31 then ZERO else 2 * rn
		local g = if rd == 31 then NONE else 2 * rd
		if fraction > 0 and (op > 3 or way ~= (if op < 2 then 3 else 0)) then
			return nil
		elseif not bits then
			-- `fmov` with the top half of a register.
			if not wide or way ~= 1 or op < 6 then
				return nil
			end
			return function()
				if op == 6 then
					r[g], r[g + 1] = r[n + 2], r[n + 3]
				else
					r[d + 2], r[d + 3] = r[x], r[x + 1]
				end
				return nil
			end
		elseif op >= 6 then
			if op == 6 and way == 3 and bits == 64 and not wide then
				return unit.javascript(g, n)
			elseif way ~= 0 or (bits ~= 16 and (bits == 64) ~= wide) then
				return nil
			end
			return function()
				if op == 6 then
					local lo, hi = read(n, bits)
					r[g], r[g + 1] = lo, hi
				else
					write(d, read(x, bits))
				end
				return nil
			end
		elseif op == 2 or op == 3 then
			if way ~= 0 then
				return nil
			end
			local f = unit.fromInt(bits, op == 2, wide, fraction)
			return function()
				write(d, f(r[x], r[x + 1]))
				return nil
			end
		end
		if op >= 4 and way ~= 0 then
			return nil
		end
		local rounding: number? = if op >= 4 then ArmUnit.AWAY else WAYS[way]
		if op < 4 and way == 3 then
			rounding = nil
		end
		local f = unit.toInt(bits, op % 2 == 0, if wide then 64 else 32, fraction, rounding)
		return function()
			local lo, hi = f(read(n, bits))
			r[g], r[g + 1] = lo, if wide then hi else 0
			return nil
		end
	end

	local function scalar(code: number): Step?
		local kind = extract(code, 22, 2)
		local bits = TYPES[kind]
		local d, n, m = slot(extract(code, 0, 5)), slot(extract(code, 5, 5)), extract(code, 16, 5)
		if extract(code, 24) == 1 then
			if not bits or code >= 0x80000000 then
				return nil
			end
			local product, whole = extract(code, 15), extract(code, 21)
			local f = unit.fma(bits, bit32.bxor(product, whole) + 2 * whole)
			local a, b = slot(extract(code, 10, 5)), slot(m)
			return function()
				local alo, ahi = read(n, bits)
				local blo, bhi = read(b, bits)
				write(d, f(alo, ahi, blo, bhi, read(a, bits)))
				return nil
			end
		elseif extract(code, 21) == 0 then
			local fraction = 64 - extract(code, 10, 6)
			if not bits or (code < 0x80000000 and fraction > 32) then
				return nil
			end
			return general(code, bits, fraction)
		elseif extract(code, 10, 6) == 0 then
			return general(code, bits, 0)
		elseif not bits or code >= 0x80000000 then
			return nil
		end
		local b = slot(m)
		local low = extract(code, 10, 2)
		if low == 0 then
			if extract(code, 12) == 1 then
				local lo, hi = ArmUnit.expand(extract(code, 13, 8), bits)
				if extract(code, 5, 5) ~= 0 then
					return nil
				end
				return function()
					write(d, lo, hi)
					return nil
				end
			elseif extract(code, 13) == 1 then
				local order = unit.compare(bits, extract(code, 4) == 1)
				local zero = extract(code, 3) == 1
				if extract(code, 14, 2) ~= 0 or extract(code, 0, 3) ~= 0 or (zero and m ~= 0) then
					return nil
				end
				return function()
					local alo, ahi = read(n, bits)
					local blo, bhi = 0, 0
					if not zero then
						blo, bhi = read(b, bits)
					end
					compared(order(alo, ahi, blo, bhi))
					return nil
				end
			elseif extract(code, 14) == 1 then
				return oneSource(extract(code, 15, 6), bits, d, n)
			end
			return nil
		elseif low == 1 then
			local holds = ArmState.condition(r, extract(code, 12, 4))
			local order = unit.compare(bits, extract(code, 4) == 1)
			local otherwise = extract(code, 0, 4)
			return function()
				if holds() then
					local alo, ahi = read(n, bits)
					compared(order(alo, ahi, read(b, bits)))
					return nil
				end
				for k = 0, 3 do
					r[NZCV + k] = extract(otherwise, 3 - k)
				end
				return nil
			end
		elseif low == 3 then
			local holds = ArmState.condition(r, extract(code, 12, 4))
			return function()
				write(d, read(if holds() then n else b, bits))
				return nil
			end
		end
		local op = extract(code, 12, 4)
		local f = if TWO_SOURCES[op] then vector.floatTwo(TWO_SOURCES[op], bits) else nil
		local negate = unit.neg(bits)
		if not f then
			return nil
		end
		return function()
			local alo, ahi = read(n, bits)
			local lo, hi = f(alo, ahi, read(b, bits))
			if op == 8 then
				lo, hi = negate(lo, hi)
			end
			write(d, lo, hi)
			return nil
		end
	end

	-- Moves between elements and general registers.
	local function copy(code: number, u: boolean, one: boolean, bytes: number): Step?
		local from, op = extract(code, 16, 5), extract(code, 11, 4)
		local rn, rd = extract(code, 5, 5), extract(code, 0, 5)
		local n, d = slot(rn), slot(rd)
		local x = if rn == 31 then ZERO else 2 * rn
		local g = if rd == 31 then NONE else 2 * rd
		local log = bit32.countrz(from)
		local bits = 8 * 2 ^ log
		local index = from // 2 ^ (log + 1)
		if log > 3 then
			return nil
		elseif u then
			if one or bytes == 8 then
				return nil
			end
			local get, at = vector.lane(n, bits, false), op // 2 ^ log
			return function()
				vector.insert(d, bits, index, get(at))
				return nil
			end
		elseif op == 0 then
			local get = vector.lane(n, bits, false)
			return vector.fill(d, bits, if one then bits // 8 else bytes, true, function()
				return get(index)
			end)
		elseif one then
			return nil
		elseif op == 1 then
			return vector.fill(d, bits, bytes, true, function()
				return r[x], r[x + 1]
			end)
		elseif op == 3 and bytes == 16 then
			return function()
				vector.insert(d, bits, index, r[x], r[x + 1])
				return nil
			end
		elseif op == 5 or op == 7 then
			local get = vector.lane(n, bits, op == 5)
			local wide = bytes == 16
			return function()
				local lo, hi = get(index)
				r[g], r[g + 1] = lo, if wide then hi else 0
				return nil
			end
		end
		return nil
	end

	local function shifted(code: number, u: boolean, one: boolean, bytes: number): Step?
		local field, op = extract(code, 16, 7), extract(code, 11, 5)
		local d, n = slot(extract(code, 0, 5)), slot(extract(code, 5, 5))
		if field < 8 then
			local cmode, half = extract(code, 12, 4), extract(code, 11) == 1
			if one or (half and (cmode ~= 15 or u)) then
				return nil
			end
			local value = extract(code, 16, 3) * 32 + extract(code, 5, 5)
			return vector.immediate(u, cmode, value, bytes, true, d, half)
		end
		local bits = 2 ^ (31 - bit32.countlz(field))
		local size = if one then bits // 8 else bytes
		local right, high = 2 * bits - field, bytes == 16
		if op >= 28 then
			if bits == 8 then
				return nil
			elseif op == 28 then
				local f = unit.fromInt(bits, not u, bits == 64, right)
				return vector.each1(d, bits, size, true, n, not u, f)
			elseif op == 31 then
				local f = unit.toInt(bits, not u, bits, right)
				return vector.each1(d, bits, size, true, n, false, f)
			end
			return nil
		elseif op >= 16 and op <= 19 then
			if bits == 64 then
				return nil
			end
			return vector.shiftNarrow(u, op, bits, high and not one, true, d, n, right, one)
		elseif op == 20 then
			if bits == 64 or one then
				return nil
			end
			return vector.long(not u, bits, high, true, d, n, field - bits)
		elseif op % 2 == 1 or op > 14 then
			return nil
		end
		return vector.shift(u, op, bits, size, true, d, n, if op <= 8 then right else field - bits)
	end

	local function byElement(code: number, u: boolean, one: boolean, bytes: number): Step?
		local size, op = extract(code, 22, 2), extract(code, 12, 4)
		local d, n = slot(extract(code, 0, 5)), slot(extract(code, 5, 5))
		local h, l, m = extract(code, 11), extract(code, 21), extract(code, 16, 5)
		local high = bytes == 16 and not one
		local isFloat = not u and (op == 1 or op == 5 or op == 9) or u and op == 9
		local long = size == 2 and (if u then op == 8 or op == 12 else op == 0 or op == 4)
		local bits = if isFloat then ELEMENT_TYPES[size] else 8 * 2 ^ size
		if u and op % 2 == 1 and op < 8 then
			bits = 8 * 2 ^ size
			local index = if size == 1 then h * 2 + l else h
			if one or (size ~= 1 and size ~= 2) then
				return nil
			end
			return extension.complex(op // 2, bits, bytes, d, n, slot(m), index)
		elseif op == 15 and not u and size == 1 and not one then
			return extension.brain(false, bytes, true, d, n, slot(m), h * 2 + l)
		elseif op == 15 and not u and size == 3 and not one then
			local index = h * 4 + l * 2 + m // 16
			return vector.brainLong(d, n, slot(m % 16), bytes // 16, index)
		elseif op == 14 or (op == 15 and not u) then
			if one or (op == 14 and size ~= 2) or size % 2 == 1 then
				return nil
			end
			local first = if op == 14 then u else size == 2
			local second = if op == 14 then u else size == 0
			return extension.dot(not first, not second, bytes, true, d, n, slot(m), h * 2 + l)
		elseif not bits or bits == 8 then
			return nil
		end
		local index = if bits == 64 then h else h * 2 + l
		if bits == 16 or long then
			index, m = index * 2 + m // 16, m % 16
		end
		local b = slot(m)
		local size8 = if one then bits // 8 else bytes
		if long then
			return vector.floatHalves(op % 8 == 4, u, bytes, true, d, n, b, index)
		elseif isFloat then
			local name = if op == 1
				then "mla"
				elseif op == 5 then "mls"
				elseif u then "mulx"
				else "mul"
			return vector.float(name, bits, size8, true, d, n, b, index)
		elseif bits == 64 then
			return nil
		elseif u and (op == 13 or op == 15) then
			return vector.doubledAdd(op == 15, bits, size8, true, d, n, b, index)
		elseif ELEMENTS[op] then
			return vector.different(u, ELEMENTS[op], bits, high, true, d, n, b, index, one)
		elseif (u and (op == 0 or op == 4)) or (not u and op == 8) then
			local kind = if op == 8 then 19 else 18
			return vector.byElement(op == 4, kind, bits, size8, true, d, n, b, index)
		elseif not u and (op == 12 or op == 13) then
			return vector.byElement(op == 13, 22, bits, size8, true, d, n, b, index)
		end
		return nil
	end

	local function floatUnary(
		op: number,
		u: boolean,
		alt: boolean,
		bits: number,
		size: number,
		one: boolean,
		d: number,
		n: number
	): Step?
		local kind = ZEROS[op + (if u then 32 else 0)]
		local f: ArmUnit.Pair?
		if op >= 12 and op <= 14 then
			if not alt or not kind then
				return nil
			end
			return vector.floatZero(string.sub(kind, 3), bits, size, true, d, n)
		elseif op == 15 then
			f = if not alt then nil elseif u then unit.neg(bits) else unit.abs(bits)
		elseif op == 24 or op == 25 then
			local names = if op == 24 then { "n", "p", "a" } else { "m", "z", "x", "i" }
			local name = names[(if u then 2 else 0) + (if alt then 1 else 0) + 1]
			f = if name and not one then unit.integral(bits, name) else nil
		elseif op == 26 or op == 27 or (op == 28 and not alt) then
			local rounding: number?
			if op == 28 then
				rounding = ArmUnit.AWAY
			elseif op == 26 then
				rounding = if alt then ArmUnit.UP else 0
			elseif not alt then
				rounding = ArmUnit.DOWN
			end
			f = unit.toInt(bits, not u, bits, 0, rounding)
		elseif op == 28 and bits == 32 and not one then
			local estimate = unit.estimate(u)
			f = function(lo)
				return estimate(lo), 0
			end
		elseif op == 29 and not alt then
			f = unit.fromInt(bits, not u, bits == 64, 0)
			return vector.each1(d, bits, size, true, n, not u, f)
		elseif op == 29 then
			f = unit.one(if u then "rsqrt" else "rcp", bits)
		elseif op == 31 and alt then
			f = if u
				then (if one then nil else unit.one("sqrt", bits))
				else (if one then unit.reciprocalExponent(bits) else nil)
		elseif (op == 30 or op == 31) and not alt and bits ~= 16 and not one then
			f = unit.fit(bits, if op == 30 then 32 else 64, u)
		end
		return if f then vector.each1(d, bits, size, true, n, false, f) else nil
	end

	local function unary(code: number, u: boolean, one: boolean, bytes: number): Step?
		local size, op = extract(code, 22, 2), extract(code, 12, 5)
		local d, n = slot(extract(code, 0, 5)), slot(extract(code, 5, 5))
		local bits, high = 8 * 2 ^ size, bytes == 16 and not one
		local alt = size >= 2
		if op == 22 or op == 23 then
			if op == 22 and size == 2 and not u and not one then
				return vector.brainNarrow(high, true, d, n)
			elseif alt or (one and not (u and op == 22)) then
				return nil
			elseif op == 23 then
				return if u then nil else vector.floatLong(16 * 2 ^ size, high, true, d, n)
			elseif u and size == 0 then
				return nil
			elseif one then
				return function()
					write(d, unit.narrowOdd(read(n, 64)))
					return nil
				end
			end
			return vector.floatNarrow(16 * 2 ^ size, high, true, d, n, u)
		elseif op >= 24 or (op >= 12 and op <= 15) then
			bits = if size % 2 == 1 then 64 else 32
			return floatUnary(op, u, alt, bits, if one then bits // 8 else bytes, one, d, n)
		elseif op == 18 or op == 20 then
			if bits == 64 or (one and op == 18 and not u) then
				return nil
			end
			local saturates = op == 20 or u
			local from, to = op == 18 or not u, op == 20 and not u
			return vector.narrow(bits, high, true, d, n, saturates, from, to, one)
		elseif op == 19 then
			if not u or one or bits == 64 then
				return nil
			end
			return vector.long(false, bits, high, true, d, n, bits)
		elseif op > 11 then
			return nil
		end
		return vector.unary(u, op, bits, if one then bits // 8 else bytes, true, d, n)
	end

	local function across(code: number, u: boolean, one: boolean, bytes: number): Step?
		local size, op = extract(code, 22, 2), extract(code, 12, 5)
		local d, n = slot(extract(code, 0, 5)), slot(extract(code, 5, 5))
		local bits = 8 * 2 ^ size
		if op == 12 or op == 15 or (op == 13 and one) then
			local name = if op == 12 then "nm" else ""
			name = if op == 13 then "add" else (if size >= 2 then "min" else "max") .. name
			bits = if not u then 16 elseif size % 2 == 1 then 64 else 32
			if one then
				bytes = bits // 4
			end
			return vector.floatAcross(name, bits, bytes, d, n)
		elseif one then
			if op ~= 27 or bits ~= 64 or u then
				return nil
			end
			return vector.across(0, false, 64, 16, 64, d, n)
		elseif bits == 64 then
			return nil
		elseif op == 3 then
			return vector.across(0, not u, bits, bytes, 2 * bits, d, n)
		elseif op == 10 or op == 26 then
			return vector.across(if op == 10 then 1 else 2, not u, bits, bytes, bits, d, n)
		elseif op == 27 and not u then
			return vector.across(0, false, bits, bytes, bits, d, n)
		end
		return nil
	end

	local function floatSame(
		op: number,
		bits: number,
		size: number,
		one: boolean,
		d: number,
		n: number,
		m: number
	): Step?
		if PAIRS[op] then
			return if one then nil else vector.floatPairs(PAIRS[op], bits, size, true, d, n, m)
		end
		return if SAME[op] then vector.float(SAME[op], bits, size, true, d, n, m) else nil
	end

	local function same(code: number, u: boolean, one: boolean, bytes: number): Step?
		local size, op = extract(code, 22, 2), extract(code, 11, 5)
		local d, n, m =
			slot(extract(code, 0, 5)), slot(extract(code, 5, 5)), slot(extract(code, 16, 5))
		if op == 3 then
			return if one then nil else vector.bitwise(u, size, bytes, true, d, n, m)
		elseif op >= 24 then
			if size % 2 == 0 and not one and op == (if u then 25 else 29) then
				return vector.floatHalves(size == 2, u, bytes, true, d, n, m)
			end
			local bits = if size % 2 == 1 then 64 else 32
			local key = op - 24 + size // 2 * 8 + (if u then 16 else 0)
			return floatSame(key, bits, if one then bits // 8 else bytes, one, d, n, m)
		end
		local bits = 8 * 2 ^ size
		if bits == 64 and not one and bytes == 8 then
			return nil
		end
		return vector.same(u, op, bits, if one then bits // 8 else bytes, true, d, n, m)
	end

	-- The groups with bit 21 clear.
	local function special(code: number, u: boolean, one: boolean, bytes: number): Step?
		local size, low = extract(code, 22, 2), extract(code, 10, 2)
		local d, n = slot(extract(code, 0, 5)), slot(extract(code, 5, 5))
		local rm = extract(code, 16, 5)
		local m, bits = slot(rm), 8 * 2 ^ size
		if extract(code, 15) == 1 and low % 2 == 1 then
			local op = extract(code, 11, 4)
			local size8 = if one then bits // 8 else bytes
			if op <= 1 and u and (size == 1 or size == 2) then
				return vector.doubledAdd(op == 1, bits, size8, true, d, n, m)
			elseif one then
				return nil
			elseif op == 15 and u and size == 1 then
				return extension.brain(false, bytes, true, d, n, m)
			elseif op == 13 and u and size == 1 and bytes == 16 then
				return extension.brain(true, bytes, true, d, n, m)
			elseif op == 15 and u and size == 3 then
				return vector.brainLong(d, n, m, bytes // 16)
			elseif (op == 2 or (op == 3 and not u)) and size == 2 then
				return extension.dot(op == 2 and not u, op == 3 or not u, bytes, true, d, n, m)
			elseif (op == 4 or (op == 5 and not u)) and size == 2 and bytes == 16 then
				return extension.matrix(op == 4 and not u, op == 5 or not u, d, n, m)
			elseif u and op >= 8 and op < 12 and size > 0 then
				return extension.complex(op % 4, bits, bytes, d, n, m)
			elseif u and (op == 12 or op == 14) and size > 0 then
				return extension.complexAdd(op == 14, bits, bytes, d, n, m)
			end
			return nil
		elseif extract(code, 15) == 1 then
			return nil
		elseif low % 2 == 1 then
			if size == 0 then
				return copy(code, u, one, bytes)
			elseif extract(code, 22) == 1 and extract(code, 14) == 0 then
				local key = extract(code, 11, 3) + size // 2 * 8 + (if u then 16 else 0)
				return floatSame(key, 16, if one then 2 else bytes, one, d, n, m)
			end
			return nil
		elseif one then
			return nil
		elseif low == 2 and not u then
			local op = extract(code, 12, 3)
			if op % 4 == 0 or (bits == 64 and bytes == 8) then
				return nil
			end
			local f = vector.permuted(op % 4, op >= 4, bits, bytes, n, m)
			return vector.build(d, bits, bytes, true, f)
		elseif size ~= 0 then
			return nil
		elseif u then
			local by = extract(code, 11, 4)
			return if by < bytes then vector.extract(bytes, true, d, n, m, by) else nil
		end
		local tables = {}
		for k = 0, extract(code, 13, 2) do
			table.insert(tables, slot((extract(code, 5, 5) + k) % 32))
		end
		return vector.tables(bytes, true, d, tables, 16, m, extract(code, 12) == 1)
	end

	-- The ciphers and hashes.
	local function crypto(code: number): Step?
		local d, n, m =
			slot(extract(code, 0, 5)), slot(extract(code, 5, 5)), slot(extract(code, 16, 5))
		local op = extract(code, 12, 5)
		if bit32.band(code, 0xFFFE0C00) == 0x4E280800 then
			local names = { [4] = "aese", [5] = "aesd", [6] = "aesmc", [7] = "aesimc" }
			return extension.crypto(names[op], d, n, d)
		elseif bit32.band(code, 0xFFFE0C00) == 0x5E280800 then
			local names = { [0] = "sha1h", [1] = "sha1su1", [2] = "sha256su0" }
			return extension.crypto(names[op], d, n, d)
		elseif bit32.band(code, 0xFFE08C00) == 0x5E000000 then
			local names = {
				[0] = "sha1c",
				[1] = "sha1p",
				[2] = "sha1m",
				[3] = "sha1su0",
				[4] = "sha256h",
				[5] = "sha256h2",
				[6] = "sha256su1",
			}
			return extension.crypto(names[op % 8], d, n, m)
		elseif extract(code, 24, 8) ~= 0xCE then
			return nil
		end
		local kind, low, a = extract(code, 21, 3), extract(code, 10, 6), slot(extract(code, 10, 5))
		if kind <= 2 and low < 32 then
			local names = { [0] = "eor3", [1] = "bcax", [2] = "sm3ss1" }
			return extension.crypto(names[kind], d, n, m, a)
		elseif kind == 2 and extract(code, 14) == 0 then
			local names = { [0] = "sm3tt1a", [1] = "sm3tt1b", [2] = "sm3tt2a", [3] = "sm3tt2b" }
			return extension.crypto(names[low % 4], d, n, m, extract(code, 12, 2))
		elseif kind == 3 then
			local names: { [number]: string } = {
				[32] = "sha512h",
				[33] = "sha512h2",
				[34] = "sha512su1",
				[35] = "rax1",
				[48] = "sm3partw1",
				[49] = "sm3partw2",
				[50] = "sm4ekey",
			}
			return extension.crypto(names[low], d, n, m)
		elseif kind == 4 then
			return extension.crypto("xar", d, n, m, low)
		elseif kind == 6 and m == VECTORS and (low == 32 or low == 33) then
			return extension.crypto(if low == 32 then "sha512su0" else "sm4e", d, n, d)
		end
		return nil
	end

	local function decode(code: number): Step?
		if extract(code, 28) == 1 and extract(code, 30) == 0 then
			return if extract(code, 29) == 0 then scalar(code) else nil
		elseif code >= 0x80000000 then
			return crypto(code)
		end
		local u, one = extract(code, 29) == 1, extract(code, 28) == 1
		local bytes = if extract(code, 30) == 1 then 16 else 8
		local low = extract(code, 10, 2)
		if extract(code, 24) == 1 then
			if low % 2 == 0 then
				return byElement(code, u, one, bytes)
			end
			return if extract(code, 23) == 0 then shifted(code, u, one, bytes) else nil
		elseif extract(code, 21) == 0 then
			return special(code, u, one, bytes) or crypto(code)
		elseif low % 2 == 1 then
			return same(code, u, one, bytes)
		elseif low == 2 then
			local group = extract(code, 17, 4)
			if group == 0 then
				return unary(code, u, one, bytes)
			elseif group == 8 then
				return across(code, u, one, bytes)
			elseif group == 12 and extract(code, 22) == 1 then
				local d, n = slot(extract(code, 0, 5)), slot(extract(code, 5, 5))
				local alt, size = extract(code, 23) == 1, if one then 2 else bytes
				return floatUnary(extract(code, 12, 5), u, alt, 16, size, one, d, n)
			end
			return crypto(code)
		end
		local d, n, m =
			slot(extract(code, 0, 5)), slot(extract(code, 5, 5)), slot(extract(code, 16, 5))
		local op, bits = extract(code, 12, 4), 8 * 2 ^ extract(code, 22, 2)
		if one and (op ~= 9 and op ~= 11 and op ~= 13 or u) then
			return nil
		end
		return vector.different(u, op, bits, bytes == 16 and not one, true, d, n, m, nil, one)
	end

	return { decode = decode, structure = structure, mover = mover, vector = vector }
end

return A64Vector
