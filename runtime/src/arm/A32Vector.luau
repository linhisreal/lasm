--!strict
local Arm32 = require("./Arm32")
local ArmExtension = require("./ArmExtension")
local ArmState = require("./ArmState")
local ArmUnit = require("./ArmUnit")
local ArmVector = require("./ArmVector")

local NONE, NZCV, VECTORS = ArmState.NONE, ArmState.NZCV, ArmState.VECTORS
-- The slot of the last `vcmp`'s order, or 4 and the flags `vmsr` wrote.
local ORDER, WRITTEN = 1, 4
-- Holds one result while a permute computes the other.
local SPARE = ArmState.IT + 2

type Step = ArmState.Step
export type Decoder = (number) -> Step?

local extract = bit32.extract
local band, bor, countlz, countrz, replace =
	bit32.band, bit32.bor, bit32.countlz, bit32.countrz, bit32.replace

-- N, Z, C and V after a compare gives greater, less, equal or unordered.
local FLAGS = { [0] = 2, [1] = 8, [2] = 6, [3] = 3 }
local FLOATS: { [number]: number } = { [9] = 16, [10] = 32, [11] = 64 }
-- By bits 11 to 8 from 12 on, then bit 4 as 1, bit 21 as 8 and U as 16.
local SAME: { [number]: string } = {
	[1] = "mla",
	[9] = "mls",
	[2] = "add",
	[10] = "sub",
	[26] = "abd",
	[19] = "mul",
	[4] = "cmeq",
	[20] = "cmge",
	[28] = "cmgt",
	[21] = "acge",
	[29] = "acgt",
	[6] = "max",
	[14] = "min",
	[7] = "recps",
	[15] = "rsqrts",
	[23] = "maxnm",
	[31] = "minnm",
}
local PAIRS: { [number]: string } = { [18] = "add", [22] = "max", [30] = "min" }
local WIDENING: { [number]: number } =
	{ [2] = 8, [3] = 9, [6] = 10, [7] = 11, [10] = 12, [11] = 13 }
local ZEROS = { [0] = "gt", [1] = "ge", [2] = "eq", [3] = "le", [4] = "lt" }
-- The registers of each `vld1` to `vld4` form: how many at a time, how far apart, how often.
local FORMS: { [number]: { number } } = {
	[0] = { 4, 1, 1 },
	[1] = { 4, 2, 1 },
	[2] = { 1, 1, 4 },
	[3] = { 2, 2, 2 },
	[4] = { 3, 1, 1 },
	[5] = { 3, 2, 1 },
	[6] = { 1, 1, 3 },
	[7] = { 1, 1, 1 },
	[8] = { 2, 1, 1 },
	[9] = { 2, 2, 1 },
	[10] = { 1, 1, 2 },
}

local A32Vector = {}

local function place(code: number, low: number, bit: number, isDouble: boolean): number
	local four, one = extract(code, low, 4), extract(code, bit)
	return VECTORS + (if isDouble then 2 * (four + 16 * one) else 2 * four + one)
end

local function double(code: number): (number, number, number)
	return place(code, 12, 22, true), place(code, 16, 7, true), place(code, 0, 5, true)
end

function A32Vector.new(cpu: ArmState.Cpu, core: Arm32.Core): Decoder
	local r = cpu.r
	local plain = ArmUnit.new(cpu, false)
	local vector = ArmVector.new(cpu, true)
	local unit = vector.unit
	local extension = ArmExtension.new(cpu, vector)

	local function read(at: number, bits: number): (number, number)
		if bits == 64 then
			return r[at], r[at + 1]
		end
		return if bits == 16 then r[at] % 0x10000 else r[at], 0
	end

	local function write(at: number, bits: number, lo: number, hi: number)
		r[at] = lo
		if bits == 64 then
			r[at + 1] = hi
		end
	end

	local function apply(d: number, m: number, to: number, from: number, f: ArmUnit.Pair): Step
		return function()
			write(d, to, f(read(m, from)))
			return nil
		end
	end

	local function accumulate(
		bits: number,
		name: string,
		minus: boolean,
		negates: boolean,
		d: number,
		n: number,
		m: number
	): Step
		-- `vmla` and the rest round twice, unlike `vfma`.
		local multiply, sum, negate =
			plain.two("mul", bits), plain.two("add", bits), plain.neg(bits)
		return function()
			local alo, ahi = read(n, bits)
			local blo, bhi = read(m, bits)
			local lo, hi = multiply(alo, ahi, blo, bhi)
			if minus then
				lo, hi = negate(lo, hi)
			end
			if name == "mla" then
				local clo, chi = read(d, bits)
				if negates then
					clo, chi = negate(clo, chi)
				end
				lo, hi = sum(clo, chi, lo, hi)
			end
			write(d, bits, lo, hi)
			return nil
		end
	end

	local function twoSources(bits: number, f: ArmUnit.Two, d: number, n: number, m: number): Step
		return function()
			local alo, ahi = read(n, bits)
			write(d, bits, f(alo, ahi, read(m, bits)))
			return nil
		end
	end

	local function halves(code: number, bits: number): Step
		local top, narrows = 16 * extract(code, 7), extract(code, 16) == 1
		local other = bits == 64
		if narrows then
			local d, m = place(code, 12, 22, false), place(code, 0, 5, other)
			local brain = bits == 16
			local f = if brain then plain.brain else plain.convert(bits, 16)
			return function()
				local half = f(read(m, if brain then 32 else bits))
				r[d] = replace(r[d], half, top, 16)
				return nil
			end
		end
		local d, m = place(code, 12, 22, other), place(code, 0, 5, false)
		local f = plain.convert(16, bits)
		return function()
			write(d, bits, f(extract(r[m], top, 16), 0))
			return nil
		end
	end

	local function fixedPoint(code: number, bits: number): Step?
		local unsigned, out = extract(code, 16) == 1, extract(code, 18) == 1
		local size = if extract(code, 7) == 1 then 32 else 16
		local fraction = size - extract(code, 0, 4) * 2 - extract(code, 5)
		local d = place(code, 12, 22, bits == 64)
		if fraction < 0 then
			return nil
		elseif out then
			local f = plain.toInt(bits, not unsigned, size, fraction)
			return function()
				local lo, hi = f(read(d, bits))
				write(d, bits, lo, hi)
				return nil
			end
		end
		local f = plain.fromInt(bits, not unsigned, false, fraction, 0)
		return function()
			local value = r[d]
			if size == 16 then
				value %= 0x10000
				if not unsigned and value >= 0x8000 then
					value += 0xFFFF0000
				end
			end
			write(d, bits, f(value, 0))
			return nil
		end
	end

	local function oneSource(code: number, bits: number): Step?
		local kind, second = extract(code, 16, 4), extract(code, 7) == 1
		local isDouble = bits == 64
		local d, m = place(code, 12, 22, isDouble), place(code, 0, 5, isDouble)
		if kind <= 1 then
			local f = if kind == 1
				then (if second then plain.one("sqrt", bits) else plain.neg(bits))
				elseif second then plain.abs(bits)
				else plain.convert(bits, bits)
			return apply(d, m, bits, bits, f)
		elseif kind <= 3 then
			return if bits == 16 and kind == 2 then nil else halves(code, bits)
		elseif kind <= 5 then
			local order = plain.compare(bits, second)
			return function()
				local alo, ahi = read(d, bits)
				local blo, bhi = 0, 0
				if kind == 4 then
					blo, bhi = read(m, bits)
				end
				r[ORDER] = order(alo, ahi, blo, bhi)
				return nil
			end
		elseif kind == 6 or kind == 7 and not second then
			local way = if kind == 7 then "x" elseif second then "z" else "i"
			return apply(d, m, bits, bits, plain.integral(bits, way))
		elseif kind == 7 then
			if bits == 16 then
				return nil
			end
			local to = place(code, 12, 22, not isDouble)
			return apply(to, m, 96 - bits, bits, plain.convert(bits, 96 - bits))
		elseif kind == 8 then
			local from = place(code, 0, 5, false)
			local f = plain.fromInt(bits, second, false, 0)
			return apply(d, from, bits, 32, f)
		elseif kind == 9 then
			if not isDouble or not second then
				return nil
			end
			local to, z = place(code, 12, 22, false), NZCV + 1
			local convert = plain.javascript(NONE, m)
			return function()
				local before = { r[z - 1], r[z], r[z + 1], r[z + 2] }
				convert()
				r[to], r[ORDER] = r[NONE], WRITTEN + 4 * r[z]
				r[z - 1], r[z], r[z + 1], r[z + 2] = table.unpack(before)
				return nil
			end
		elseif kind == 12 or kind == 13 then
			local to = place(code, 12, 22, false)
			local rounding: "current"? = if second then nil else "current"
			local f = plain.toInt(bits, kind == 13, 32, 0, rounding)
			return apply(to, m, 32, bits, f)
		end
		return fixedPoint(code, bits)
	end

	local function arithmetic(code: number): Step?
		local bits = FLOATS[extract(code, 8, 4)]
		if not bits then
			return nil
		end
		local isDouble = bits == 64
		local d, n, m =
			place(code, 12, 22, isDouble), place(code, 16, 7, isDouble), place(code, 0, 5, isDouble)
		local op, minus = extract(code, 23) * 4 + extract(code, 20, 2), extract(code, 6) == 1
		if op <= 1 then
			return accumulate(bits, "mla", minus, op == 1, d, n, m)
		elseif op == 2 then
			return accumulate(bits, "mul", minus, false, d, n, m)
		elseif op == 3 then
			return twoSources(bits, plain.two(if minus then "sub" else "add", bits), d, n, m)
		elseif op == 4 then
			return if minus then nil else twoSources(bits, plain.two("div", bits), d, n, m)
		elseif op <= 6 then
			local f = plain.fma(bits, (if minus then 1 else 0) + (if op == 5 then 2 else 0))
			return function()
				local alo, ahi = read(n, bits)
				local blo, bhi = read(m, bits)
				write(d, bits, f(alo, ahi, blo, bhi, read(d, bits)))
				return nil
			end
		elseif minus then
			return oneSource(code, bits)
		end
		local value = extract(code, 16, 4) * 16 + extract(code, 0, 4)
		local lo, hi = ArmUnit.expand(value, bits)
		return function()
			write(d, bits, lo, hi)
			return nil
		end
	end

	local function unconditional(code: number): Step?
		local bits = FLOATS[extract(code, 8, 4)]
		if not bits then
			return nil
		end
		local isDouble = bits == 64
		local d, n, m =
			place(code, 12, 22, isDouble), place(code, 16, 7, isDouble), place(code, 0, 5, isDouble)
		local op, second = extract(code, 20, 2), extract(code, 6) == 1
		if extract(code, 23) == 0 then
			if second then
				return nil
			end
			local holds = ArmState.condition(r, ({ [0] = 0, [1] = 6, [2] = 10, [3] = 12 })[op])
			return function()
				write(d, bits, read(if holds() then n else m, bits))
				return nil
			end
		elseif op == 0 then
			local name = if second then "min" else "max"
			return twoSources(bits, plain.two(name, bits, ArmUnit.NUMBER), d, n, m)
		elseif op ~= 3 or not second then
			return nil
		end
		local kind, signed = extract(code, 16, 4), extract(code, 7) == 1
		if kind == 0 and bits == 32 then
			return function()
				r[d] = if signed then replace(r[d], r[m] % 0x10000, 16, 16) else r[m] // 0x10000
				return nil
			end
		elseif kind >= 12 then
			local way = ({ [0] = ArmUnit.AWAY, [1] = 0, [2] = ArmUnit.UP, [3] = ArmUnit.DOWN })[kind - 12]
			local to = place(code, 12, 22, false)
			return apply(to, m, 32, bits, plain.toInt(bits, signed, 32, 0, way))
		elseif kind >= 8 and not signed then
			local way = ({ [0] = "a", [1] = "n", [2] = "p", [3] = "m" })[kind - 8]
			return apply(d, m, bits, bits, plain.integral(bits, way))
		end
		return nil
	end

	local function flags(): number
		local order = r[ORDER]
		return if order < WRITTEN then FLAGS[order] else order - WRITTEN
	end

	local function transfer(code: number): Step?
		local kind, op = extract(code, 8, 4), extract(code, 21, 3)
		local out = extract(code, 20) == 1
		local rt = extract(code, 12, 4)
		if kind == 10 and op == 7 and extract(code, 16, 4) == 1 then
			if out and rt == 15 then
				return function()
					local word = flags()
					for k = 0, 3 do
						r[NZCV + k] = extract(word, 3 - k)
					end
					return nil
				end
			elseif out then
				local t = core.target(rt)
				return function()
					local word = flags() * 0x10000000
					r[t] = bor(word, ArmState.readControl(r), ArmState.readStatus(r))
					return nil
				end
			end
			local t = core.source(rt)
			return function()
				local word = r[t]
				ArmState.writeControl(r, word)
				ArmState.writeStatus(r, word)
				r[ORDER] = WRITTEN + word // 0x10000000
				return nil
			end
		elseif kind == 9 or kind == 10 then
			if op ~= 0 then
				return nil
			end
			local bits, n = FLOATS[kind], place(code, 16, 7, false)
			local from, to = if out then n else core.source(rt), if out then core.target(rt) else n
			return function()
				local word = read(from, bits)
				r[to] = word
				return nil
			end
		elseif kind ~= 11 then
			return nil
		end
		local d = place(code, 16, 7, true)
		if op >= 4 and not out then
			local bits = if extract(code, 22) == 1
				then 8
				elseif extract(code, 5) == 1 then 16
				else 32
			local t = core.source(rt)
			return vector.fill(d, bits, if extract(code, 21) == 1 then 16 else 8, false, function()
				return r[t], 0
			end)
		end
		local place4 = extract(code, 21, 2) * 4 + extract(code, 5, 2)
		local bits, index = 32, place4 // 4
		if place4 >= 8 then
			bits, index = 8, place4 - 8
		elseif place4 % 2 == 1 then
			bits, index = 16, place4 // 2
		elseif place4 % 4 ~= 0 then
			return nil
		end
		if not out then
			local t = core.source(rt)
			return function()
				vector.insert(d, bits, index, r[t], 0)
				return nil
			end
		end
		local get, t = vector.lane(d, bits, op < 4), core.target(rt)
		return function()
			local word = get(index)
			r[t] = word
			return nil
		end
	end

	local function memory(code: number): Step?
		local kind = extract(code, 8, 4)
		local bits = FLOATS[kind]
		local up, before = extract(code, 23) == 1, extract(code, 24) == 1
		local writes, loads = extract(code, 21) == 1, extract(code, 20) == 1
		local rn, count = extract(code, 16, 4), extract(code, 0, 8)
		if not bits then
			return nil
		elseif band(code, 0x0FE00000) == 0x0C400000 then
			if bits == 16 or extract(code, 6, 2) ~= 0 or extract(code, 4) == 0 then
				return nil
			end
			local m, rt = place(code, 0, 5, bits == 64), extract(code, 12, 4)
			if rt == 15 or rn == 15 then
				return nil
			end
			local t, u = ArmState.core(rt), ArmState.core(rn)
			return function()
				if loads then
					r[t], r[u] = r[m], r[m + 1]
				else
					r[m], r[m + 1] = r[t], r[u]
				end
				return nil
			end
		end
		local n, d = core.source(rn, true), place(code, 12, 22, bits == 64)
		local m, at, atStore = cpu.m, cpu.at, cpu.atStore
		if before and not writes then
			if bits == 16 then
				local by = if up then 2 * count else -2 * count
				return function()
					if loads then
						r[d] = buffer.readu16(m, at(r[n], by, 2))
					else
						buffer.writeu16(m, atStore(r[n], by, 2), r[d] % 0x10000)
					end
					return nil
				end
			end
			local by = if up then 4 * count else -4 * count
			local load, store =
				ArmState.loader(cpu, bits // 8, false), ArmState.storer(cpu, bits // 8)
			return function()
				if loads then
					write(d, bits, load(r[n], by))
				else
					store(r[n], by, r[d], r[d + 1])
				end
				return nil
			end
		elseif bits == 16 or before == up or count == 0 or writes and rn == 15 then
			return nil
		end
		local words = if bits == 64 then count - count % 2 else count
		if d + words > VECTORS + 64 then
			return nil
		end
		return function()
			local base = r[n]
			local first = if up then 0 else -4 * count
			for k = 0, words - 1 do
				if loads then
					r[d + k] = buffer.readu32(m, at(base, first + 4 * k, 4))
				else
					buffer.writeu32(m, atStore(base, first + 4 * k, 4), r[d + k])
				end
			end
			if writes then
				r[n] = (base + (if up then 4 * count else first)) % 2 ^ 32
			end
			return nil
		end
	end

	local function structure(code: number): Step?
		local loads, n = extract(code, 21) == 1, ArmState.core(extract(code, 16, 4))
		local first = extract(code, 12, 4) + 16 * extract(code, 22)
		local rm, size = extract(code, 0, 4), extract(code, 6, 2)
		local kind = extract(code, 8, 4)
		local move: (number) -> ()
		local total: number
		if n == 30 or extract(code, 20) == 1 then
			return nil
		elseif extract(code, 23) == 0 then
			local form = FORMS[kind]
			if not form or first + (form[1] - 1) * form[2] + form[3] > 32 then
				return nil
			end
			local groups = {}
			for i = 0, form[3] - 1 do
				local group = {}
				for k = 0, form[1] - 1 do
					table.insert(group, VECTORS + 2 * (first + i + k * form[2]))
				end
				table.insert(groups, group)
			end
			move = vector.structures(loads, groups, 8 * 2 ^ size, 8, false)
			total = 8 * form[1] * form[3]
		else
			local many, bytes = kind % 4 + 1, 8
			local index: number?
			local apart = 1
			size = kind // 4
			if size == 3 then
				size = extract(code, 6, 2)
				if not loads or (size == 3 and many ~= 4) then
					return nil
				end
				size = math.min(size, 2)
				if extract(code, 5) == 1 then
					bytes, apart = if many == 1 then 16 else 8, 2
				end
			else
				local field = extract(code, 4, 4)
				index = field // 2 ^ (size + 1)
				if size > 0 and extract(field, size) == 1 then
					apart = 2
				end
			end
			if first + (many - 1) * apart > 31 then
				return nil
			end
			local registers = {}
			for k = 0, many - 1 do
				table.insert(registers, VECTORS + 2 * (first + k * apart))
			end
			move = vector.oneLane(loads, registers, 8 * 2 ^ size, index, bytes, false)
			total = many * 2 ^ size
		end
		return function()
			move(r[n])
			if rm ~= 15 then
				r[n] = (r[n] + (if rm == 13 then total else r[ArmState.core(rm)])) % 2 ^ 32
			end
			return nil
		end
	end

	local function same(code: number, u: boolean, bytes: number): Step?
		local d, n, m = double(code)
		local size, op = extract(code, 20, 2), extract(code, 8, 4) * 2 + extract(code, 4)
		local bits = 8 * 2 ^ size
		if op == 3 then
			return vector.bitwise(u, size, bytes, false, d, n, m)
		elseif op == 24 then
			local names = {
				[0] = "sha1c",
				[1] = "sha1p",
				[2] = "sha1m",
				[3] = "sha1su0",
				[4] = "sha256h",
				[5] = "sha256h2",
				[6] = "sha256su1",
			}
			return extension.crypto(names[size + (if u then 4 else 0)], d, n, m)
		elseif u and (op == 23 or op == 25) then
			if size ~= 1 and size ~= 2 then
				return nil
			end
			return vector.doubledAdd(op == 25, bits, bytes, false, d, n, m)
		elseif op >= 25 then
			local key = op - 24 + size // 2 * 8 + (if u then 16 else 0)
			bits = if size % 2 == 1 then 16 else 32
			if op == 27 and not u then
				-- `vmla` and `vmls`, rounded after the product and after the sum.
				local multiply, sum = unit.two("mul", bits), unit.two("add", bits)
				local negate, minus = unit.neg(bits), size >= 2
				local a, b, c =
					vector.lane(n, bits, false),
					vector.lane(m, bits, false),
					vector.lane(d, bits, false)
				return vector.build(d, bits, bytes, false, function(i)
					local alo = a(i)
					local blo = b(i)
					local lo = multiply(alo, 0, blo, 0)
					if minus then
						lo = negate(lo, 0)
					end
					local clo = c(i)
					return sum(clo, 0, lo, 0)
				end)
			end
			key = if op == 25 then (if size >= 2 then 9 else 1) elseif op == 27 then 19 else key
			if op == 25 and u or op == 27 and size >= 2 then
				return nil
			elseif PAIRS[key] then
				return if bytes == 16
					then nil
					else vector.floatPairs(PAIRS[key], bits, bytes, false, d, n, m)
			end
			return if SAME[key] then vector.float(SAME[key], bits, bytes, false, d, n, m) else nil
		elseif op >= 8 and op <= 11 then
			-- These name the shifted value last.
			return vector.same(u, op, bits, bytes, false, d, m, n)
		elseif size == 3 and op ~= 1 and op ~= 5 and op ~= 16 then
			return nil
		elseif (op == 20 or op == 21 or op == 23) and bytes == 16 then
			return nil
		elseif op == 19 and u and size ~= 0 then
			return nil
		end
		return vector.same(u, op, bits, bytes, false, d, n, m)
	end

	local function byLane(code: number, u: boolean): Step?
		local d, n = double(code)
		local op, bits = extract(code, 8, 4), 8 * 2 ^ extract(code, 20, 2)
		local field, index = extract(code, 0, 4), extract(code, 5)
		local bytes = if u then 16 else 8
		if bits == 8 then
			return nil
		elseif bits == 16 then
			index = index * 2 + field // 8
			field %= 8
		end
		local m = VECTORS + 2 * field
		if WIDENING[op] then
			return vector.different(u, WIDENING[op], bits, false, false, d, n, m, index)
		elseif op == 1 or op == 5 then
			local multiply, sum, negate =
				unit.two("mul", bits), unit.two("add", bits), unit.neg(bits)
			local a, b, c =
				vector.lane(n, bits, false),
				vector.lane(m, bits, false),
				vector.lane(d, bits, false)
			return vector.build(d, bits, bytes, false, function(i)
				local alo = a(i)
				local blo = b(index)
				local lo = multiply(alo, 0, blo, 0)
				if op == 5 then
					lo = negate(lo, 0)
				end
				local clo = c(i)
				return sum(clo, 0, lo, 0)
			end)
		elseif op == 9 then
			return vector.float("mul", bits, bytes, false, d, n, m, index)
		elseif op >= 14 then
			return vector.doubledAdd(op == 15, bits, bytes, false, d, n, m, index)
		elseif op >= 12 then
			return vector.byElement(op == 13, 22, bits, bytes, false, d, n, m, index)
		end
		return vector.byElement(
			op == 4,
			if op == 8 then 19 else 18,
			bits,
			bytes,
			false,
			d,
			n,
			m,
			index
		)
	end

	local function shifted(code: number, u: boolean, bytes: number): Step?
		local d, _, m = double(code)
		local field = extract(code, 7) * 64 + extract(code, 16, 6)
		local op, second = extract(code, 8, 4), extract(code, 6) == 1
		if field < 8 then
			local value = (if u then 128 else 0) + extract(code, 16, 3) * 16 + extract(code, 0, 4)
			local inverts = extract(code, 5) == 1
			if op == 15 and inverts then
				return nil
			end
			return vector.immediate(inverts, op, value, bytes, false, d)
		end
		local bits = 2 ^ (31 - countlz(field))
		local right, left = 2 * bits - field, field - bits
		if op >= 12 then
			local size = if op >= 14 then 32 else 16
			local fraction = 64 - field
			if field >= 64 or field < 32 then
				return nil
			elseif op % 2 == 1 then
				local f = unit.toInt(size, not u, size, fraction)
				return vector.each1(d, size, bytes, false, m, false, f)
			end
			local f = unit.fromInt(size, not u, false, fraction)
			return vector.each1(d, size, bytes, false, m, not u, f)
		elseif op == 8 or op == 9 then
			if bits == 64 then
				return nil
			end
			local kind = 2 * op + (if second then 1 else 0)
			return vector.shiftNarrow(u, kind, bits, false, false, d, m, right)
		elseif op == 10 then
			if bits == 64 or second then
				return nil
			end
			return vector.long(not u, bits, false, false, d, m, left)
		elseif op > 10 then
			return nil
		end
		return vector.shift(u, 2 * op, bits, bytes, false, d, m, if op <= 4 then right else left)
	end

	local function permute(kind: number, bits: number, bytes: number, d: number, m: number): Step?
		if bits == 64 or kind ~= 2 and bits == 32 and bytes == 8 then
			return nil
		end
		local first =
			vector.build(SPARE, bits, bytes, false, vector.permuted(kind, false, bits, bytes, d, m))
		local second =
			vector.build(m, bits, bytes, false, vector.permuted(kind, true, bits, bytes, d, m))
		return function()
			first()
			second()
			for w = 0, bytes // 4 - 1 do
				r[d + w] = r[SPARE + w]
			end
			return nil
		end
	end

	local function reversed(code: number, bits: number, bytes: number, d: number, m: number): Step?
		local op, second = extract(code, 7, 4), extract(code, 6) == 1
		if op == 6 then
			return extension.crypto(if second then "aesd" else "aese", d, m, m)
		elseif op == 7 then
			return extension.crypto(if second then "aesimc" else "aesmc", d, m, m)
		elseif op == 3 or bits == 64 then
			return nil
		end
		local u = op % 2 == 1
		local kind = if op <= 1
			then 0
			elseif op == 2 then 1
			elseif op <= 5 then 2
			elseif op <= 9 then 4
			elseif op <= 11 then 5
			elseif op <= 13 then 6
			else 7
		return vector.unary(u, kind, bits, bytes, false, d, m)
	end

	local function compared(code: number, bits: number, bytes: number, d: number, m: number): Step?
		local op = extract(code, 7, 4)
		local kind = op % 8
		if kind == 5 then
			return extension.crypto("sha1h", d, m, m)
		elseif op >= 8 then
			if bits ~= 16 and bits ~= 32 then
				return nil
			elseif kind >= 6 then
				local f = if kind == 6 then unit.abs(bits) else unit.neg(bits)
				return vector.each1(d, bits, bytes, false, m, false, f)
			end
			return vector.floatZero(ZEROS[kind], bits, bytes, false, d, m)
		elseif bits == 64 then
			return nil
		end
		local as = if kind < 5 then 8 + kind // 2 else 11
		return vector.unary(kind % 2 == 1, as, bits, bytes, false, d, m)
	end

	local function converted(code: number, bits: number, bytes: number, d: number, m: number): Step?
		local op = extract(code, 7, 4)
		if op == 8 or op == 9 then
			local estimate = unit.estimate(op == 9)
			if bits ~= 32 then
				return nil
			end
			return vector.each1(d, 32, bytes, false, m, false, function(lo)
				return estimate(lo), 0
			end)
		elseif bits ~= 16 and bits ~= 32 then
			return nil
		elseif op == 10 or op == 11 then
			local f = unit.one(if op == 10 then "rcp" else "rsqrt", bits)
			return vector.each1(d, bits, bytes, false, m, false, f)
		elseif op == 12 or op == 13 then
			local f = unit.fromInt(bits, op == 12, false, 0)
			return vector.each1(d, bits, bytes, false, m, op == 12, f)
		end
		local ways = { [0] = ArmUnit.AWAY, [1] = 0, [2] = ArmUnit.UP, [3] = ArmUnit.DOWN }
		local way: number? = if op < 8 then ways[op // 2] else nil
		local f = unit.toInt(bits, op % 2 == 0, bits, 0, way)
		return vector.each1(d, bits, bytes, false, m, false, f)
	end

	local function rearranged(
		code: number,
		bits: number,
		bytes: number,
		d: number,
		m: number
	): Step?
		local op, second = extract(code, 7, 4), extract(code, 6) == 1
		if op == 0 then
			return function()
				for w = 0, bytes // 4 - 1 do
					r[d + w], r[m + w] = r[m + w], r[d + w]
				end
				return nil
			end
		elseif op <= 3 then
			return permute(({ 2, 1, 3 })[op], bits, bytes, d, m)
		elseif op == 4 or op == 5 then
			if bits == 64 then
				return nil
			end
			local saturates = op == 5 or second
			return vector.narrow(
				bits,
				false,
				false,
				d,
				m,
				saturates,
				op == 4 or not second,
				op == 5 and not second
			)
		elseif op == 6 then
			if second or bits == 64 then
				return nil
			end
			return vector.long(false, bits, false, false, d, m, bits)
		elseif op == 7 then
			return extension.crypto(if second then "sha256su0" else "sha1su1", d, m, m)
		elseif op == 12 or op == 14 then
			if op == 12 and bits == 16 and second then
				return vector.brainNarrow(false, false, d, m)
			elseif second or bits ~= 16 then
				return nil
			elseif op == 12 then
				return vector.floatNarrow(16, false, false, d, m, false)
			end
			return vector.floatLong(16, false, false, d, m)
		end
		local way = ({ [8] = "n", [9] = "x", [10] = "a", [11] = "z", [13] = "m", [15] = "p" })[op]
		if not way or bits ~= 16 and bits ~= 32 then
			return nil
		end
		return vector.each1(d, bits, bytes, false, m, false, unit.integral(bits, way))
	end

	local function unary(code: number, bytes: number): Step?
		local d, _, m = double(code)
		local size, group = extract(code, 18, 2), extract(code, 16, 2)
		local bits = 8 * 2 ^ size
		if group == 0 then
			return reversed(code, bits, bytes, d, m)
		elseif group == 1 then
			return compared(code, bits, bytes, d, m)
		elseif group == 3 then
			return converted(code, bits, bytes, d, m)
		end
		return rearranged(code, bits, bytes, d, m)
	end

	local function neon(code: number): Step?
		local u, bytes = extract(code, 24) == 1, if extract(code, 6) == 1 then 16 else 8
		local d, n, m = double(code)
		if extract(code, 23) == 0 then
			return same(code, u, bytes)
		elseif extract(code, 4) == 1 then
			return shifted(code, u, bytes)
		elseif extract(code, 20, 2) ~= 3 then
			if bytes == 16 then
				return byLane(code, u)
			end
			local op, bits = extract(code, 8, 4), 8 * 2 ^ extract(code, 20, 2)
			if op == 14 and bits == 32 then
				bits = 64
			end
			return vector.different(u, op, bits, false, false, d, n, m)
		elseif not u then
			local by = extract(code, 8, 4)
			return if by < bytes then vector.extract(bytes, false, d, n, m, by) else nil
		elseif extract(code, 11) == 0 then
			return unary(code, bytes)
		elseif extract(code, 10) == 0 then
			local tables = {}
			for k = 0, extract(code, 8, 2) do
				table.insert(tables, n + 2 * k)
			end
			return vector.tables(8, false, d, tables, 8, m, bytes == 16)
		elseif extract(code, 7, 3) == 0 then
			local field = extract(code, 16, 4)
			local log = countrz(field)
			if log > 2 then
				return nil
			end
			local bits = 8 * 2 ^ log
			local get, index = vector.lane(m, bits, false), field // 2 ^ (log + 1)
			return vector.fill(d, bits, bytes, false, function()
				return get(index)
			end)
		end
		return nil
	end

	local function extendedLane(
		code: number,
		by: number,
		bytes: number,
		d: number,
		n: number,
		m: number
	): Step?
		local kind, second = extract(code, 8, 4), extract(code, 4) == 1
		local half = VECTORS + 2 * extract(code, 0, 4)
		if kind == 13 and (by % 8 == 2 or by % 8 == 0) and by >= 2 then
			-- `vsdot` and `vudot`, or `vusdot` and `vsudot`.
			local mixed = by >= 8
			local first = if mixed then second else not second
			local other = if mixed then not second else not second
			return extension.dot(first, other, bytes, false, d, n, half, extract(code, 5))
		elseif kind ~= 8 then
			return nil
		elseif second then
			local register, index = extract(code, 0, 3), extract(code, 3)
			if bytes == 16 then
				index += 2 * extract(code, 5)
			else
				n = place(code, 16, 7, false)
			end
			local from = if bytes == 16
				then VECTORS + 2 * register
				else VECTORS + 2 * register + extract(code, 5)
			return vector.floatHalves(by % 2 == 1, false, bytes, false, d, n, from, index)
		end
		local turn = by % 4
		if by >= 8 then
			return extension.complex(turn, 32, bytes, d, n, m, 0, true)
		end
		return extension.complex(turn, 16, bytes, d, n, half, extract(code, 5), true)
	end

	local function extended(code: number): Step?
		local d, n, m = double(code)
		local bytes = if extract(code, 6) == 1 then 16 else 8
		-- Bits 23, 21 and 20, without the one that belongs to a register.
		local by, second = extract(code, 23) * 8 + extract(code, 20, 2), extract(code, 4) == 1
		local kind, element = extract(code, 8, 4), extract(code, 25) == 1
		local half = VECTORS + 2 * extract(code, 0, 4)
		if by == 0 and (kind == 13 or (kind == 12 and not element and bytes == 16)) then
			local pair = if element then extract(code, 5) else nil
			return extension.brain(
				kind == 12,
				bytes,
				false,
				d,
				n,
				if element then half else m,
				pair
			)
		elseif by == 3 and kind == 8 and second then
			-- `vfmab` and `vfmat`, where bit 6 isn't the size.
			local index = extract(code, 3) + 2 * extract(code, 5)
			local from = if element then VECTORS + 2 * extract(code, 0, 3) else m
			local top = extract(code, 6)
			return vector.brainLong(d, n, from, top, if element then index else nil)
		elseif element then
			return extendedLane(code, by, bytes, d, n, m)
		elseif kind == 13 and by % 4 == 2 then
			local mixed = by >= 8
			return extension.dot(
				not mixed and not second,
				mixed or not second,
				bytes,
				false,
				d,
				n,
				m
			)
		elseif kind == 12 and by % 4 == 2 and bytes == 16 then
			local mixed = by >= 8
			return extension.matrix(not mixed and not second, mixed or not second, d, n, m)
		elseif kind ~= 8 then
			return nil
		elseif second then
			if by % 8 ~= 2 or extract(code, 24) == 1 then
				return nil
			elseif bytes == 8 then
				n, m = place(code, 16, 7, false), place(code, 0, 5, false)
			end
			return vector.floatHalves(by >= 8, false, bytes, false, d, n, m)
		end
		local bits = if by % 2 == 1 then 32 else 16
		if by % 4 >= 2 then
			return extension.complex(extract(code, 23, 2), bits, bytes, d, n, m, nil, true)
		elseif by >= 8 then
			return extension.complexAdd(extract(code, 24) == 1, bits, bytes, d, n, m, true)
		end
		return nil
	end

	return function(code)
		local top = extract(code, 24, 4)
		if extract(code, 28, 4) ~= 15 then
			if top == 14 then
				return if extract(code, 4) == 1 then transfer(code) else arithmetic(code)
			end
			return if top == 12 or top == 13 then memory(code) else nil
		elseif top == 2 or top == 3 then
			return neon(code)
		elseif top == 4 then
			return structure(code)
		elseif top == 14 and extract(code, 4) == 0 then
			return unconditional(code) or extended(code)
		elseif top == 12 or top == 13 or top == 14 then
			return extended(code)
		end
		return nil
	end
end

return A32Vector
