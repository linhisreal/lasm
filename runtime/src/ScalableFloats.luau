--!strict
-- SVE's interpreted instructions on floats. A lane that is off isn't computed, so it raises
-- nothing.
local ArmExtension = require("./ArmExtension")
local ArmState = require("./ArmState")
local ArmUnit = require("./ArmUnit")
local ScalableCode = require("./ScalableCode")
local ScalableState = require("./ScalableState")

type Step = ArmState.Step
type Operand = ScalableCode.Operand

local SIGN = 0x80000000

local TWO: { [string]: boolean } = {
	add = true,
	sub = true,
	mul = true,
	div = true,
	max = true,
	min = true,
	maxnm = true,
	minnm = true,
	abd = true,
	mulx = true,
	recps = true,
	rsqrts = true,
}

-- The multiply-adds: whether the first register is what is added, and whether the product (1)
-- and that (2) are negated.
local FUSED: { [string]: { own: boolean, neg: number } } = {
	fmla = { own = true, neg = 0 },
	fmls = { own = true, neg = 1 },
	fnmla = { own = true, neg = 3 },
	fnmls = { own = true, neg = 2 },
	fmad = { own = false, neg = 0 },
	fmsb = { own = false, neg = 1 },
	fnmad = { own = false, neg = 3 },
	fnmsb = { own = false, neg = 2 },
}

-- The fraction bits of 2^(i / 64), which `fexpa` looks up.
local POWERS = [[
0000000000000 02C9A3E778061 059B0D3158574 0874518759BC8 0B5586CF9890F 0E3EC32D3D1A2 11301D0125B51
1429AAEA92DE0 172B83C7D517B 1A35BEB6FCB75 1D4873168B9AA 2063B88628CD6 2387A6E756238 26B4565E27CDD
29E9DF51FDEE1 2D285A6E4030B 306FE0A31B715 33C08B26416FF 371A7373AA9CB 3A7DB34E59FF7 3DEA64C123422
4160A21F72E2A 44E086061892D 486A2B5C13CD0 4BFDAD5362A27 4F9B2769D2CA7 5342B569D4F82 56F4736B527DA
5AB07DD485429 5E76F15AD2148 6247EB03A5585 6623882552225 6A09E667F3BCD 6DFB23C651A2F 71F75E8EC5F74
75FEB564267C9 7A11473EB0187 7E2F336CF4E62 82589994CCE13 868D99B4492ED 8ACE5422AA0DB 8F1AE99157736
93737B0CDC5E5 97D829FDE4E50 9C49182A3F090 A0C667B5DE565 A5503B23E255D A9E6B5579FDBF AE89F995AD3AD
B33A2B84F15FB B7F76F2FB5E47 BCC1E904BC1D2 C199BDD85529C C67F12E57D14B CB720DCEF9069 D072D4A07897C
D5818DCFBA487 DA9E603DB3285 DFC97337B9B5F E502EE78B3FF6 EA4AFA2A490DA EFA1BEE615A27 F50765B6E4540
FA7C1819E90D8
]]

-- `ftmad`'s steps of the series for the sine, then for the cosine.
local STEPS: { [number]: { string } } = {
	[16] = { "3C00", "B155", "2030", "0", "0", "0", "0", "0", "3C00", "B800", "293A" },
	[32] = {
		"3F800000",
		"BE2AAAAB",
		"3C088886",
		"B95008B9",
		"36369D6D",
		"0",
		"0",
		"0",
		"3F800000",
		"BF000000",
		"3D2AAAA6",
		"BAB60705",
		"37CD37CC",
	},
	[64] = {
		"3FF0000000000000",
		"BFC5555555555543",
		"3F8111111110F30C",
		"BF2A01A019B92FC6",
		"3EC71DE351F3D22B",
		"BE5AE5E2B60F7B91",
		"3DE5D8408868552F",
		"0",
		"3FF0000000000000",
		"BFE0000000000000",
		"3FA5555555555536",
		"BF56C16C16C13A0B",
		"3EFA01A019B1E8D8",
		"BE927E4F7282F468",
		"3E21EE96D2641B13",
		"BDA8F76380FBB401",
	},
}

local function words(hex: string): (number, number)
	local lo = tonumber(string.sub(hex, -8), 16) :: number
	return lo, tonumber("0" .. string.sub(hex, 1, -9), 16) :: number
end

local ScalableFloats = {}

function ScalableFloats.new(state: ScalableState.State)
	local r, vector, unit = state.r, state.vector, state.unit
	local lanes, slot = state.lanes, state.slot
	local extension = ArmExtension.new(state.cpu, vector)

	-- An operand's lanes, with a number as a float.
	local function values(op: Operand, bits: number): ScalableState.Lane
		if op.kind == "imm" then
			local lo, hi = ArmUnit.float(op.value, bits)
			return function()
				return lo, hi
			end
		end
		return lanes(op, bits, false)
	end

	-- The sign bit's word turned over if `when`.
	local function signed(lo: number, hi: number, bits: number, when: boolean): (number, number)
		if not when then
			return lo, hi
		end
		return unit.neg(bits)(lo, hi)
	end

	local function isNan(lo: number, hi: number, bits: number): boolean
		if bits == 64 then
			local size = hi % SIGN
			return size > 0x7FF00000 or size == 0x7FF00000 and lo > 0
		end
		return lo % 2 ^ (bits - 1) > (if bits == 16 then 0x7C00 else 0x7F800000)
	end

	local function conversion(name: string, d: Operand, p: Operand?, n: Operand): Step?
		local to, from = d.bits, n.bits
		local bits = math.max(to, from)
		local f: ArmUnit.Pair
		if name == "fcvtx" or name == "fcvtxnt" then
			f = unit.narrowOdd
		elseif name == "bfcvt" or name == "bfcvtnt" then
			f = unit.brain
		elseif name == "scvtf" or name == "ucvtf" then
			f = unit.fromInt(to, name == "scvtf", from == 64, 0)
		elseif name == "fcvtzs" or name == "fcvtzu" then
			f = unit.toInt(from, name == "fcvtzs", to, 0)
		elseif name == "fcvt" or name == "fcvtlt" or name == "fcvtnt" then
			f = unit.convert(from, to, true)
		else
			return nil
		end
		-- `nt` writes the high part of each lane, `lt` reads it.
		local writesTop = string.sub(name, -2) == "nt"
		local per = bits // from
		local first = if name == "fcvtlt" then per - 1 else 0
		local a, old = lanes(n, from, name == "scvtf"), lanes(d, to, false)
		return state.lanesInto(d, p, bits, function(k)
			local lo, hi = f(a(k * per + first))
			if writesTop then
				local below = old(2 * k)
				if to == 32 then
					return below, lo
				end
				return below + lo * 0x10000, 0
			end
			return lo, hi
		end)
	end

	local function one(name: string, bits: number): ArmUnit.Pair?
		local rest = string.sub(name, 2)
		if rest == "abs" then
			return unit.abs(bits)
		elseif rest == "neg" then
			return unit.neg(bits)
		elseif rest == "sqrt" then
			return unit.one("sqrt", bits)
		elseif rest == "recpe" then
			return unit.one("rcp", bits)
		elseif rest == "rsqrte" then
			return unit.one("rsqrt", bits)
		elseif rest == "recpx" then
			return unit.reciprocalExponent(bits)
		elseif rest == "logb" then
			return unit.exponent(bits)
		elseif string.sub(rest, 1, 4) == "rint" then
			return unit.integral(bits, string.sub(rest, 5))
		end
		return nil
	end

	-- The helpers for sines and powers.
	local function series(name: string, own: { Operand }): Step?
		local d, n, m = own[1], own[2], own[3]
		local bits = d.bits
		local a = lanes(n, bits, false)
		if name == "fexpa" then
			local entries = {}
			for hex in string.gmatch(POWERS, "%x+") do
				table.insert(entries, { words(hex) })
			end
			local index = if bits == 16 then 5 else 6
			local fraction = if bits == 16 then 10 else 23
			return state.lanesInto(d, nil, bits, function(k)
				local x = a(k)
				local entry =
					entries[bit32.extract(x, 0, index) * (if bits == 16 then 2 else 1) + 1]
				if bits == 64 then
					return entry[1], bit32.replace(entry[2], bit32.extract(x, 6, 11), 20, 11)
				end
				local whole = entry[2] * 4096 + entry[1] / 0x100000
				local low = math.floor(whole / 2 ^ (32 - fraction) + 0.5)
				local power = bit32.extract(x, index, bits - 1 - fraction)
				return low + power * 2 ^ fraction, 0
			end)
		end
		local b = lanes(m, bits, false)
		if name == "ftmad" then
			local at, steps, fused, abs =
				own[4].value, STEPS[bits], unit.fma(bits, 0), unit.abs(bits)
			return state.lanesInto(d, nil, bits, function(k)
				local alo, ahi = a(k)
				local blo, bhi = b(k)
				local negative = (if bits == 64 then bhi // SIGN else blo // 2 ^ (bits - 1)) == 1
				local clo, chi = words(steps[at + (if negative then 9 else 1)] or "0")
				blo, bhi = abs(blo, bhi)
				return fused(alo, ahi, blo, bhi, clo, chi)
			end)
		end
		local multiply, abs = unit.two("mul", bits), unit.abs(bits)
		local oneLow, oneHigh = ArmUnit.float(1, bits)
		return state.lanesInto(d, nil, bits, function(k)
			local lo, hi = a(k)
			local how = b(k)
			if name == "ftssel" then
				if how % 2 == 1 then
					lo, hi = oneLow, oneHigh
				end
				return signed(lo, hi, bits, bit32.extract(how, 1) == 1)
			end
			lo, hi = multiply(lo, hi, lo, hi)
			if isNan(lo, hi, bits) then
				return lo, hi
			end
			lo, hi = abs(lo, hi)
			return signed(lo, hi, bits, how % 2 == 1)
		end)
	end

	local function complex(name: string, d: Operand, p: Operand?, own: { Operand }): Step
		local n, m, turn, bits = own[2], own[3], own[4].value // 90, d.bits
		local a, b = lanes(n, bits, false), vector.lane(slot(m), bits, false)
		if name == "fcadd" then
			local sum = unit.two("add", bits)
			return state.lanesInto(d, p, bits, function(k)
				local alo, ahi = a(k)
				local blo, bhi = b(bit32.bxor(k, 1))
				blo, bhi = signed(blo, bhi, bits, (k % 2 == 0) == (turn == 1))
				return sum(alo, ahi, blo, bhi)
			end)
		end
		local c, fused, odd = lanes(d, bits, false), unit.fma(bits, 0), turn % 2
		return state.lanesInto(d, p, bits, function(k)
			local pair, imaginary = k // 2, k % 2
			local alo, ahi = a(2 * pair + odd)
			local blo, bhi = b(2 * (m.index or pair) + bit32.bxor(odd, imaginary))
			local minus = if imaginary == 0 then turn == 1 or turn == 2 else turn >= 2
			blo, bhi = signed(blo, bhi, bits, minus)
			local clo, chi = c(k)
			return fused(alo, ahi, blo, bhi, clo, chi)
		end)
	end

	-- f16 and bf16 pairs that add to f32, and matrices.
	local function widening(name: string, own: { Operand }): Step?
		local d, n, m = own[1], own[2], own[3]
		local first = if string.sub(name, -1) == "t" then 1 else 0
		if name == "bfdot" or name == "bfmmla" then
			return extension.brain(name == "bfmmla", 16, true, slot(d), slot(n), slot(m), m.index)
		elseif string.find(name, "^bfml[as]l[bt]$") then
			local minus = string.sub(name, 5, 5) == "s"
			return vector.brainLong(slot(d), slot(n), slot(m), first, m.index, minus)
		elseif string.find(name, "^fml[as]l[bt]$") then
			local fused = unit.fmaHalves(string.sub(name, 4, 4) == "s")
			local a, b, c = lanes(n, 16, false), lanes(m, 16, false), slot(d)
			return state.lanesInto(d, nil, 32, function(k)
				local x, y = a(2 * k + first), b(2 * k + first)
				return fused(x, y, r[c + k]), 0
			end)
		elseif name == "fmmla" and d.bits * 4 <= state.size * 8 then
			local bits = d.bits
			local multiply, sum = unit.two("mul", bits), unit.two("add", bits)
			local a, b, c = lanes(n, bits, false), lanes(m, bits, false), lanes(d, bits, false)
			return state.lanesInto(d, nil, bits, function(k)
				-- Four lanes are one matrix.
				local row, column = k // 2 * 2, k - k % 4 + k % 2 * 2
				local function times(i: number): (number, number)
					local alo, ahi = a(row + i)
					return multiply(alo, ahi, b(column + i))
				end
				local xlo, xhi = times(0)
				xlo, xhi = sum(xlo, xhi, times(1))
				local lo, hi = c(k)
				return sum(lo, hi, xlo, xhi)
			end)
		end
		return nil
	end

	-- The first signaling NaN among some f16 values, else the first quiet one.
	local function firstNan(...: number): number?
		local quiet
		for _, x in { ... } do
			if isNan(x, 0, 16) then
				if not bit32.btest(x, 0x200) then
					return x
				end
				quiet = quiet or x
			end
		end
		return quiet
	end

	-- `fdot` on f16 pairs.
	local function dot(d: Operand, n: Operand, m: Operand): Step
		local a, b, c = lanes(n, 16, false), vector.lane(slot(m), 16, false), slot(d)
		local sum, widen = unit.two("add", 32), unit.convert(16, 32, true)
		return state.lanesInto(d, nil, 32, function(k)
			local at = 2 * (m.index or k)
			local x, y, z, w = a(2 * k), a(2 * k + 1), b(at), b(at + 1)
			local products = unit.dotHalves(x, z, y, w)
			local nan = firstNan(x, y, z, w)
			if nan then
				products = widen(nan, 0)
			end
			return sum(r[c + k], 0, products, 0)
		end)
	end

	-- Arithmetic on bf16, the upper half of an f32. Rounding a sum or a product twice is the same
	-- as once, as an f32 has more than twice the bits.
	local function brain(name: string, d: Operand, p: Operand?, n: Operand, m: Operand): Step?
		local kind = string.sub(name, 3)
		local a, b, c = lanes(n, 16, false), lanes(m, 16, false), lanes(d, 16, false)
		if kind == "mla" or kind == "mls" then
			return state.lanesInto(d, p, 16, function(k)
				return unit.brainSum(a(k), b(k), c(k), kind == "mls"), 0
			end)
		elseif kind == "clamp" then
			local top = vector.floatTwo("maxnm", 32) :: ArmUnit.Two
			local low = vector.floatTwo("minnm", 32) :: ArmUnit.Two
			return state.lanesInto(d, p, 16, function(k)
				local x = top(a(k) * 0x10000, 0, c(k) * 0x10000, 0)
				return unit.brain((low(x, 0, b(k) * 0x10000, 0)))
			end)
		end
		local f = if TWO[kind] then vector.floatTwo(kind, 32) else nil
		if not f then
			return nil
		end
		local run = f
		return state.lanesInto(d, p, 16, function(k)
			return unit.brain((run(a(k) * 0x10000, 0, b(k) * 0x10000, 0)))
		end)
	end

	local function onLanes(name: string, ops: { Operand }): Step?
		local own, p = ScalableState.governed(ops)
		local d, n, m = own[1], own[2], own[3]
		local bits = d.bits
		if name == "fexpa" or name == "ftmad" or name == "ftsmul" or name == "ftssel" then
			return series(name, own)
		elseif #own == 2 then
			local f = one(name, bits)
			if not f then
				return conversion(name, d, p, n)
			end
			local a = lanes(n, bits, false)
			return state.lanesInto(d, p, bits, function(k)
				return f(a(k))
			end)
		elseif name == "fcmla" or name == "fcadd" then
			return complex(name, d, p, own)
		elseif name == "fdot" then
			return dot(d, n, m)
		elseif name == "fclamp" then
			local top = vector.floatTwo("maxnm", bits) :: ArmUnit.Two
			local low = vector.floatTwo("minnm", bits) :: ArmUnit.Two
			local a, b, c = lanes(n, bits, false), lanes(m, bits, false), lanes(d, bits, false)
			return state.lanesInto(d, nil, bits, function(k)
				local lo, hi = a(k)
				local clo, chi = c(k)
				lo, hi = top(lo, hi, clo, chi)
				local blo, bhi = b(k)
				return low(lo, hi, blo, bhi)
			end)
		elseif bits == 16 and string.sub(name, 1, 1) == "b" then
			return brain(name, d, p, n, m)
		end
		local mixed = widening(name, own)
		if mixed or #own ~= 3 then
			return mixed
		end
		local fused = FUSED[name]
		if fused then
			local f = unit.fma(bits, fused.neg)
			local a = lanes(if fused.own then n else d, bits, false)
			local b = lanes(if fused.own then m else n, bits, false)
			local c = lanes(if fused.own then d else m, bits, false)
			return state.lanesInto(d, p, bits, function(k)
				local alo, ahi = a(k)
				local blo, bhi = b(k)
				local clo, chi = c(k)
				return f(alo, ahi, blo, bhi, clo, chi)
			end)
		elseif name == "fscale" then
			local a, b, f = lanes(n, bits, false), lanes(m, bits, true), unit.scale(bits)
			return state.lanesInto(d, p, bits, function(k)
				local lo, hi = a(k)
				local by, high = b(k)
				by += (if high >= SIGN then high - 2 ^ 32 else high) * 2 ^ 32
				return f(lo, hi, math.clamp(by, -5000, 5000))
			end)
		end
		local kind = string.sub(name, 2)
		if kind == "subr" or kind == "divr" then
			kind = string.sub(kind, 1, 3)
			n, m = m, n
		elseif p and string.sub(kind, -1) == "p" then
			local f = vector.floatTwo(string.sub(kind, 1, -2), bits) :: ArmUnit.Two
			local a, b = lanes(d, bits, false), lanes(m, bits, false)
			return state.lanesInto(d, p, bits, function(k)
				local from = if k % 2 == 0 then a else b
				local alo, ahi = from(k - k % 2)
				local blo, bhi = from(k - k % 2 + 1)
				return f(alo, ahi, blo, bhi)
			end)
		end
		local f = if TWO[kind] then vector.floatTwo(kind, bits) else nil
		if not f then
			return nil
		end
		local run, a, b = f, values(n, bits), values(m, bits)
		return state.lanesInto(d, p, bits, function(k)
			local alo, ahi = a(k)
			local blo, bhi = b(k)
			return run(alo, ahi, blo, bhi)
		end)
	end

	-- `fcmgt`, `facge` and the like, into a predicate.
	local function comparison(name: string, ops: { Operand }): Step?
		local kind, how = string.match(name, "^f(%a%a)(%a%a)$")
		local holds: { [string]: (number) -> boolean } = {
			eq = function(order)
				return order == 2
			end,
			ne = function(order)
				return order ~= 2
			end,
			uo = function(order)
				return order == 3
			end,
			gt = function(order)
				return order == 0
			end,
			ge = function(order)
				return order % 2 == 0
			end,
			lt = function(order)
				return order == 1
			end,
			le = function(order)
				return order == 1 or order == 2
			end,
		}
		local test = holds[how or ""]
		if not kind or not test then
			return nil
		end
		local d, p, n, m = ops[1], ops[2], ops[3], ops[4]
		local bits = d.bits
		local quiet = how == "eq" or how == "ne" or how == "uo"
		local compare, abs = unit.compare(bits, not quiet), unit.abs(bits)
		local a, b = values(n, bits), values(m, bits)
		return state.flagged(d, p, bits, false, function(k)
			local alo, ahi = a(k)
			local blo, bhi = b(k)
			if kind ~= "cm" then
				alo, ahi = abs(alo, ahi)
				blo, bhi = abs(blo, bhi)
			end
			return test(compare(alo, ahi, blo, bhi))
		end)
	end

	local function reduction(name: string, ops: { Operand }): Step?
		local d, p, n = ops[1], ops[2], ops[#ops]
		local bits, to = n.bits, slot(d)
		local a, on = lanes(n, bits, false), slot(p)
		local count = 8 * state.size // bits
		if name == "fadda" then
			local sum, start = unit.two("add", bits), lanes(ops[3], bits, false)
			return function()
				local lo, hi = start(0)
				for k = 0, count - 1 do
					if state.isOn(on, bits, k) then
						local blo, bhi = a(k)
						lo, hi = sum(lo, hi, blo, bhi)
					end
				end
				state.single(to, bits, lo, hi)
				return nil
			end
		end
		local kind, each = string.match(name, "^f(%a-)(q?)v$")
		local f = if kind and TWO[kind] then vector.floatTwo(kind, bits) else nil
		if not f then
			return nil
		end
		-- What a lane that is off counts as.
		local offLow, offHigh = 0, 0
		if kind == "max" or kind == "min" then
			offLow, offHigh = ArmUnit.infinity(bits, kind == "max")
		elseif kind ~= "add" then
			offLow, offHigh = ArmUnit.nan(bits)
		end
		local run = f
		local function reduce(first: number, size: number): (number, number)
			if size == 1 then
				if state.isOn(on, bits, first) then
					return a(first)
				end
				return offLow, offHigh
			end
			local half = size // 2
			local alo, ahi = reduce(first, half)
			local blo, bhi = reduce(first + half, half)
			return run(alo, ahi, blo, bhi)
		end
		if each == "q" then
			-- Each lane is a reduction of its own.
			local per = 128 // bits
			local function across(first: number, parts: number): (number, number)
				if parts == 1 then
					return reduce(first, 1)
				end
				local half = parts // 2
				local alo, ahi = across(first, half)
				return run(alo, ahi, across(first + half * per, half))
			end
			return function()
				local out = {}
				for k = 0, per - 1 do
					out[k + 1] = { across(k, count // per) }
				end
				for k, pair in out do
					vector.insert(to, bits, k - 1, pair[1], pair[2])
				end
				state.clearUpper(to)
				return nil
			end
		end
		return function()
			state.single(to, bits, reduce(0, count))
			return nil
		end
	end

	--- The step for an instruction on floats, if it is one.
	return function(name: string, ops: { Operand }): Step?
		local first = string.sub(name, 1, 1)
		local floats = first == "f" or first == "b" and string.sub(name, 2, 2) == "f"
		if #ops < 2 or not floats and name ~= "scvtf" and name ~= "ucvtf" or name == "fmov" then
			return nil
		elseif ops[1].kind == "p" then
			return comparison(name, ops)
		elseif ops[1].kind == "f" or ops[1].kind == "v" then
			return reduction(name, ops)
		elseif ops[1].kind ~= "z" then
			return nil
		end
		return onLanes(name, ops)
	end
end

return ScalableFloats
