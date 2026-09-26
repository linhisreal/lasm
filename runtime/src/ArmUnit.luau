--!strict
-- The interpreter's float operations, on elements of 16, 32 or 64 bits held as two words.
local ArmState = require("./ArmState")

local ZERO_WARD, UP, DOWN, AWAY = 3, 2, 1, 128
local DAZ, SIGNALING, NO_INEXACT, NUMBER = 8, 16, 32, 64
local FLUSH_HALF, ALTERNATIVE, TRACKED = 0x10000, 0x8000, 0x20000
-- AArch32 NEON's fixed mode: denormals are zero and NaNs are the default one.
local NEON = 0x400C
local IE, DE, UE, INEXACT = 1, 2, 16, 32
-- The smallest normal f32.
local LEAST = 2 ^ -126
local SIGN, ONES = 0x80000000, 0xFFFFFFFF

export type Pair = (number, number) -> (number, number)
export type Two = (number, number, number, number) -> (number, number)
export type Three = (number, number, number, number, number, number) -> (number, number)
export type Compare = (number, number, number, number) -> number

local FIELDS: { [number]: { sign: number, exponent: number, unit: number } } = {
	[16] = { sign = 0x8000, exponent = 0x7C00, unit = 0x400 },
	[32] = { sign = SIGN, exponent = 0x7F800000, unit = 0x800000 },
	[64] = { sign = SIGN, exponent = 0x7FF00000, unit = 0x100000 },
}

local scratch = buffer.create(8)

-- A constant as a float of `bits` bits; an f16 has to be zero or a normal number.
local function float(x: number, bits: number): (number, number)
	if bits == 64 then
		buffer.writef64(scratch, 0, x)
		return buffer.readu32(scratch, 0), buffer.readu32(scratch, 4)
	end
	buffer.writef32(scratch, 0, x)
	local w = buffer.readu32(scratch, 0)
	if bits == 32 then
		return w, 0
	end
	return w // SIGN * 0x8000 + math.max(w % SIGN // 0x2000 - 0x1C000, 0), 0
end

-- The float an instruction's 8 bits stand for.
local function expand(value: number, bits: number): (number, number)
	local sign, small, rest = value // 128, bit32.btest(value, 64), value % 64
	if bits == 16 then
		return sign * 0x8000 + (if small then 0x3000 else 0x4000) + rest * 0x40, 0
	elseif bits == 32 then
		return sign * SIGN + (if small then 0x3E000000 else 0x40000000) + rest * 0x80000, 0
	end
	return 0, sign * SIGN + (if small then 0x3FC00000 else 0x40000000) + rest * 0x10000
end

-- Infinity, or minus that, as a float of `bits` bits.
local function infinity(bits: number, minus: boolean): (number, number)
	local fields = FIELDS[bits]
	local top = fields.exponent + (if minus then fields.sign else 0)
	if bits == 64 then
		return 0, top
	end
	return top, 0
end

-- The default NaN.
local function nan(bits: number): (number, number)
	local fields = FIELDS[bits]
	local top = fields.exponent + fields.unit // 2
	if bits == 64 then
		return 0, top
	end
	return top, 0
end

local function value32(w: number): number
	buffer.writeu32(scratch, 0, w)
	return buffer.readf32(scratch, 0)
end

-- An f16's value.
local function value16(w: number): number
	local size = w % 0x8000
	local field, rest = size // 0x400, size % 0x400
	local x = if field == 0
		then rest * 2 ^ -24
		elseif field < 31 then (1024 + rest) * 2 ^ (field - 25)
		elseif rest == 0 then math.huge
		else 0 / 0
	return if w >= 0x8000 then -x else x
end

local ArmUnit = {
	value16 = value16,
	ZERO_WARD = ZERO_WARD,
	UP = UP,
	DOWN = DOWN,
	AWAY = AWAY,
	SIGNALING = SIGNALING,
	NO_INEXACT = NO_INEXACT,
	NUMBER = NUMBER,
	float = float,
	expand = expand,
	infinity = infinity,
	nan = nan,
}

--- The operations for one CPU; with `neon`, in AArch32 NEON's fixed mode.
--- A float, or the default NaN if it is any.
function ArmUnit.settled(lo: number, hi: number, bits: number): (number, number)
	local low, high = ArmUnit.infinity(bits, false)
	local size, past =
		if bits == 64 then hi % 0x80000000 else lo % 2 ^ (bits - 1),
		if bits == 64 then high else low
	if size > past or bits == 64 and size == past and lo > 0 then
		return ArmUnit.nan(bits)
	end
	return lo, hi
end

function ArmUnit.new(cpu: ArmState.Cpu, neon: boolean)
	local r, fp = cpu.r, cpu.fp
	local FPCR, FPSR = ArmState.FPCR, ArmState.FPSR

	local function raise(flags: number)
		r[FPSR] = bit32.bor(r[FPSR], flags)
	end

	-- The control word; `rounding` replaces FPCR's own, and `extra` is more bits for the runtime.
	local function control(half: boolean, extra: number, rounding: number?): number
		if neon then
			local own = if half then bit32.band(r[FPCR], FLUSH_HALF + ALTERNATIVE) else 0
			return bit32.bor(own, NEON, extra, rounding or 0, TRACKED)
		end
		local word = r[FPCR]
		if rounding then
			word = bit32.bor(bit32.band(word, bit32.bnot(ZERO_WARD)), rounding)
		end
		return bit32.bor(word, extra, TRACKED)
	end

	local unit = {}

	function unit.quiet(op: string, bits: number): Two
		local run = fp[op .. bits]
		if bits == 64 then
			return function(alo, ahi, blo, bhi)
				local lo, hi = run(alo, ahi, blo, bhi, control(false, 0))
				return lo, hi
			end
		end
		return function(a, _, b)
			local w = run(a, b, control(bits == 16, 0))
			return w, 0
		end
	end

	--- `add`, `sub`, `mul`, `div`, `min` or `max`.
	function unit.two(op: string, bits: number, extra: number?): Two
		local run, more = fp[op .. bits], extra or 0
		if bits == 64 then
			return function(alo, ahi, blo, bhi)
				local lo, hi, flags = run(alo, ahi, blo, bhi, control(false, more))
				raise(flags)
				return lo, hi
			end
		end
		return function(a, _, b)
			local w, flags = run(a, b, control(bits == 16, more))
			raise(flags)
			return w, 0
		end
	end

	--- `sqrt`, `integral`, `rcp` or `rsqrt`.
	function unit.one(op: string, bits: number, extra: number?, rounding: number?): Pair
		local run, more = fp[op .. bits], extra or 0
		if bits == 64 then
			return function(lo, hi)
				local rlo, rhi, flags = run(lo, hi, control(false, more, rounding))
				raise(flags)
				return rlo, rhi
			end
		end
		return function(a)
			local w, flags = run(a, control(bits == 16, more, rounding))
			raise(flags)
			return w, 0
		end
	end

	--- `a * b + c`; bit 0 of `neg` negates the product, bit 1 `c`.
	function unit.fma(bits: number, neg: number): Three
		local run = fp["fma" .. bits]
		if bits == 64 then
			return function(alo, ahi, blo, bhi, clo, chi)
				local lo, hi, flags = run(alo, ahi, blo, bhi, clo, chi, neg, control(false, 0))
				raise(flags)
				return lo, hi
			end
		end
		return function(a, _, b, _, c)
			local w, flags = run(a, b, c, neg, control(bits == 16, 0))
			raise(flags)
			return w, 0
		end
	end

	--- 0 greater, 1 less, 2 equal, 3 unordered.
	function unit.compare(bits: number, signaling: boolean): Compare
		local run, more = fp["compare" .. bits], if signaling then SIGNALING else 0
		if bits == 64 then
			return function(alo, ahi, blo, bhi)
				local order, flags = run(alo, ahi, blo, bhi, control(false, more))
				raise(flags)
				return order
			end
		end
		return function(a, _, b)
			local order, flags = run(a, b, control(bits == 16, more))
			raise(flags)
			return order
		end
	end

	function unit.abs(bits: number): Pair
		local sign = FIELDS[bits].sign
		return function(lo, hi)
			if bits == 64 then
				return lo, hi % sign
			end
			return lo % sign, 0
		end
	end

	function unit.neg(bits: number): Pair
		local sign = FIELDS[bits].sign
		return function(lo, hi)
			if bits == 64 then
				return lo, bit32.bxor(hi, sign)
			end
			return bit32.bxor(lo, sign), 0
		end
	end

	--- Between float sizes.
	--- With `ieee`, FPCR.AHP doesn't apply, as in SVE.
	function unit.convert(from: number, to: number, ieee: boolean?): Pair
		local kept = if ieee then ONES - ALTERNATIVE else ONES
		if from == to then
			return function(lo, hi)
				return lo, hi
			end
		elseif from == 16 and to == 64 then
			local first, run = unit.convert(16, 32, ieee), fp.widen32
			return function(lo)
				local rlo, rhi = run(first(lo, 0), control(false, 0))
				return rlo, rhi
			end
		elseif from < to then
			local run = fp["widen" .. from]
			return function(a)
				local word = bit32.band(control(from == 16, 0), kept)
				if to == 64 then
					local lo, hi, flags = run(a, word)
					raise(flags)
					return lo, hi
				end
				local w, flags = run(a, word)
				raise(flags)
				return w, 0
			end
		end
		local run = if to == 16 then fp["halve" .. from] else fp.narrow64
		return function(lo, hi)
			local word = bit32.band(control(to == 16, 0), kept)
			local w, flags
			if from == 64 then
				w, flags = run(lo, hi, word)
			else
				w, flags = run(lo, word)
			end
			raise(flags)
			return w, 0
		end
	end

	--- f64 to f32 toward zero, with the last bit set if anything was dropped.
	function unit.narrowOdd(lo: number, hi: number): (number, number)
		local w, flags = fp.narrow64(lo, hi, control(false, 0, ZERO_WARD))
		raise(flags)
		return bit32.bor(w, bit32.extract(flags, 5)), 0
	end

	--- A signed or unsigned integer over 2^`fraction`, rounded once. Narrow integers come
	--- extended to 64 bits.
	function unit.fromInt(
		bits: number,
		signed: boolean,
		wide: boolean,
		fraction: number,
		rounding: number?
	): Pair
		local run = fp["fromInt" .. bits]
		local scale, scaleHigh = float(2 ^ -fraction, bits)
		local multiply, double = unit.quiet("mul", bits), unit.quiet("add", bits)
		return function(lo, hi)
			local intbits = if signed and not wide then 32 else 64
			local big = wide and not signed and hi >= SIGN
			if not signed and not wide then
				hi = 0
			end
			if big then
				-- Halved with the dropped bit kept, then doubled.
				local sticky = lo % 2
				lo, hi = ArmState.shr(lo, hi, 1)
				lo = bit32.bor(lo, sticky)
			end
			if bits == 16 then
				local shift = if big then math.max(fraction - 1, 0) else fraction
				local w, flags = run(lo, hi, intbits + 256 * shift, control(true, 0, rounding))
				raise(flags)
				return w, 0
			end
			local rlo, rhi, flags = run(lo, hi, intbits, control(false, 0, rounding))
			if bits == 32 then
				rlo, rhi, flags = rlo, 0, rhi
			end
			raise(flags)
			if big then
				rlo, rhi = double(rlo, rhi, rlo, rhi)
			end
			if fraction > 0 then
				rlo, rhi = multiply(rlo, rhi, scale, scaleHigh)
			end
			return rlo, rhi
		end
	end

	--- To an integer of `to` bits, saturated, after multiplying by 2^`fraction`. Without
	--- `rounding` it goes toward zero, and `CURRENT` takes FPCR's.
	function unit.toInt(
		from: number,
		signed: boolean,
		to: number,
		fraction: number,
		rounding: (number | "current")?
	): Pair
		local bits = math.max(from, 32)
		local run = fp[(if rounding then "round" else "truncate") .. bits]
		local way: number? = if type(rounding) == "number" then rounding else nil
		local scale, scaleHigh = float(2 ^ fraction, bits)
		local limit, limitHigh = float(2 ^ 63, bits)
		local below = unit.quiet("sub", bits)
		local compare = fp["compare" .. bits]
		local function round(lo: number, hi: number): (number, number, number)
			if bits == 64 then
				return run(lo, hi, 64, control(false, 0, way))
			end
			return run(lo, 64, control(false, 0, way))
		end
		local function against(lo: number, hi: number, blo: number, bhi: number): number
			local order
			if bits == 64 then
				order = compare(lo, hi, blo, bhi, control(false, 0))
			else
				order = compare(lo, blo, control(false, 0))
			end
			return order
		end
		return function(lo, hi)
			if from == 16 then
				lo, hi = fp.widen16(lo, control(true, NO_INEXACT)), 0
			end
			if fraction > 0 then
				local flags
				if bits == 64 then
					lo, hi, flags = fp.mul64(lo, hi, scale, scaleHigh, control(false, 0))
				else
					lo, flags = fp.mul32(lo, scale, control(false, 0))
				end
				raise(bit32.band(flags, IE + DE))
			end
			local rlo, rhi, flags = round(lo, hi)
			local order = against(lo, hi, 0, 0)
			local greater, less = order == 0, order == 1
			if to == 64 then
				if signed then
					raise(flags)
					if rlo == 0 and rhi == SIGN then
						return if greater then ONES else 0,
							if greater then SIGN - 1 elseif less then SIGN else 0
					end
					return rlo, rhi
				end
				local above = against(lo, hi, limit, limitHigh)
				if above == 0 or above == 2 then
					local slo, shi = below(lo, hi, limit, limitHigh)
					rlo, rhi, flags = round(slo, shi)
					raise(flags)
					if rhi == SIGN then
						return ONES, ONES
					end
					return rlo, bit32.bxor(rhi, SIGN)
				elseif order == 0 or order == 2 then
					raise(flags)
					return rlo, rhi
				end
				raise(if rlo == 0 and rhi == 0 then flags else IE)
				return 0, 0
			end
			-- Rounded to 64 bits, so whether it fits shows in the high word.
			local value = (if rhi >= SIGN then rhi - 4294967296 else rhi) * 4294967296 + rlo
			local least = if signed then -(2 ^ (to - 1)) else 0
			local most = if signed then 2 ^ (to - 1) - 1 else 2 ^ to - 1
			if rhi == SIGN and rlo == 0 then
				raise(IE)
				local far = if greater then most elseif less then least else 0
				return far % 4294967296, if far < 0 then ONES else 0
			elseif value < least or value > most then
				raise(IE)
				value = math.clamp(value, least, most)
			else
				raise(flags)
			end
			return value % 4294967296, if value < 0 then ONES else 0
		end
	end

	-- A denormal as the zero it counts as.
	local function flushed(lo: number, hi: number, bits: number): (number, number)
		local fields = FIELDS[bits]
		local top = if bits == 64 then hi else lo
		if bit32.btest(top, fields.exponent) then
			return lo, hi
		end
		local on = if neon and bits ~= 16
			then true
			else bit32.btest(r[FPCR], if bits == 16 then FLUSH_HALF else DAZ)
		if not on then
			return lo, hi
		end
		local rest = top % fields.sign
		if bits ~= 16 and (rest ~= 0 or (bits == 64 and lo ~= 0)) then
			raise(DE)
		end
		if bits == 64 then
			return 0, top - rest
		end
		return top - rest, 0
	end

	local function isInfinity(lo: number, hi: number, bits: number): boolean
		local fields = FIELDS[bits]
		if bits == 64 then
			return lo == 0 and hi % fields.sign == fields.exponent
		end
		return lo % fields.sign == fields.exponent
	end

	local function isZero(lo: number, hi: number, bits: number): boolean
		local fields = FIELDS[bits]
		local top = if bits == 64 then hi else lo
		if neon and bits ~= 16 and not bit32.btest(top, fields.exponent) then
			return true
		end
		return top % fields.sign == 0 and (bits ~= 64 or lo == 0)
	end

	-- The top word of half of `x`, unless that isn't a normal number.
	local function halved(top: number, bits: number): number
		local fields = FIELDS[bits]
		local field = bit32.band(top, fields.exponent)
		if field >= 2 * fields.unit and field < fields.exponent then
			return top - fields.unit
		end
		return top
	end

	--- `mulx`, where infinity times zero is 2; `recps`, `2 - ab`; `rsqrts`, `(3 - ab) / 2`.
	function unit.step(op: string, bits: number): Two
		local fields = FIELDS[bits]
		local root = op == "rsqrts"
		local least, leastHigh = float(if root then 1.5 else 2, bits)
		local from, fromHigh = float(if root then 3 else 2, bits)
		local half, halfHigh = float(0.5, bits)
		local multiply, subtract, fused =
			unit.two("mul", bits), unit.two("sub", bits), unit.fma(bits, 1)
		return function(alo, ahi, blo, bhi)
			alo, ahi = flushed(alo, ahi, bits)
			blo, bhi = flushed(blo, bhi, bits)
			local undefined = isInfinity(alo, ahi, bits) and isZero(blo, bhi, bits)
				or isInfinity(blo, bhi, bits) and isZero(alo, ahi, bits)
			if op == "mulx" then
				if not undefined then
					return multiply(alo, ahi, blo, bhi)
				end
				if bits == 64 then
					local sign = bit32.band(bit32.bxor(ahi, bhi), fields.sign)
					return least, bit32.bor(leastHigh, sign)
				end
				return bit32.bor(least, bit32.band(bit32.bxor(alo, blo), fields.sign)), 0
			elseif undefined then
				return least, leastHigh
			elseif neon then
				local plo, phi = multiply(alo, ahi, blo, bhi)
				plo, phi = subtract(from, fromHigh, plo, phi)
				if root then
					return multiply(plo, phi, half, halfHigh)
				end
				return plo, phi
			end
			if root then
				-- Halving the larger one is exact whenever the product matters.
				if bits == 64 then
					if ahi % fields.sign < bhi % fields.sign then
						bhi = halved(bhi, bits)
					else
						ahi = halved(ahi, bits)
					end
				elseif alo % fields.sign < blo % fields.sign then
					blo = halved(blo, bits)
				else
					alo = halved(alo, bits)
				end
			end
			return fused(alo, ahi, blo, bhi, least, leastHigh)
		end
	end

	--- `frecpx`: 2 to minus the exponent, roughly, with the sign.
	function unit.reciprocalExponent(bits: number): Pair
		local fields = FIELDS[bits]
		local same = unit.two("max", bits)
		return function(lo, hi)
			local top = if bits == 64 then hi else lo
			local size = top % fields.sign
			if size > fields.exponent or (size == fields.exponent and bits == 64 and lo ~= 0) then
				return same(lo, hi, lo, hi)
			end
			local field = bit32.band(top, fields.exponent)
			if field == 0 and (size > 0 or bits == 64 and lo > 0) then
				-- Only for the exception that a denormal raises.
				same(lo, hi, lo, hi)
			end
			local turned = if field == 0
				then fields.exponent - fields.unit
				else bit32.bxor(field, fields.exponent)
			local result = top - size + turned
			if bits == 64 then
				return 0, result
			end
			return result, 0
		end
	end

	--- `urecpe` and `ursqrte`: the estimate for a fraction of 2^32.
	function unit.estimate(root: boolean): (number) -> number
		return function(x)
			local up = bit32.bor(bit32.extract(x, 8, 23), 0x3F000000)
			if root and x < SIGN then
				up = bit32.bor(bit32.extract(x, 7, 23), 0x3E800000)
			end
			if x < (if root then 0x40000000 else SIGN) then
				return ONES
			end
			local w = (if root then fp.rsqrt32 else fp.rcp32)(up, control(false, 0))
			return bit32.bor(bit32.lshift(w, 8), SIGN)
		end
	end

	--- An f32 plus or minus the product of two f16, rounded once.
	function unit.fmaHalves(minus: boolean): (number, number, number) -> number
		local fused = unit.fma(32, if minus then 1 else 0)
		local function widen(half: number): number
			local w, flags = fp.widen16(half, control(true, NO_INEXACT))
			raise(flags)
			local size = half % 0x8000
			if not neon and size > 0x7C00 and size < 0x7E00 then
				-- A signaling NaN stays one, so it wins over the quiet ones.
				return (half - size) * 0x10000 + 0x7F800000 + size % 0x400 * 0x2000
			end
			return w
		end
		return function(a, b, c)
			local w = fused(widen(a), 0, widen(b), 0, c, 0)
			return w
		end
	end

	--- f32 to bf16.
	function unit.brain(w: number): (number, number)
		local half, flags = fp.brain32(w, control(false, 0))
		raise(flags)
		return half, 0
	end

	--- `x * y + z` on bf16, or `z - x * y`: rounded to odd first, so that the second rounding sees
	--- what the first one dropped.
	function unit.brainSum(x: number, y: number, z: number, minus: boolean): number
		if r[FPCR] == 0 and not neon then
			local product, added = value32(x * 0x10000) * value32(y * 0x10000), value32(z * 0x10000)
			product = if minus then -product else product
			local sum = product + added
			-- Only an exact sum that is a normal number, as is what it rounds to.
			if
				math.abs(sum) > LEAST
				and math.abs(sum) < 2 ^ 126
				and sum - product == added
				and sum - added == product
			then
				buffer.writef32(scratch, 0, sum)
				local near, word = buffer.readf32(scratch, 0), buffer.readu32(scratch, 0)
				if near ~= sum then
					word = bit32.bor(if math.abs(near) > math.abs(sum) then word - 1 else word, 1)
				end
				local rest, top = word % 0x10000, word // 0x10000
				if rest ~= 0 then
					raise(INEXACT)
				end
				return if rest + top % 2 > 0x8000 then top + 1 else top
			end
		end
		local word = control(false, 0, ZERO_WARD)
		local sum, flags =
			fp.fma32(x * 0x10000, y * 0x10000, z * 0x10000, if minus then 1 else 0, word)
		raise(flags)
		return (unit.brain(bit32.bor(sum, bit32.extract(flags, 5))))
	end

	--- `c` plus the products of the bf16 pairs in `a` and `b`.
	function unit.brainDot(c: number, a: number, b: number): number
		return fp.braindot32(c, a, b)
	end

	--- Rounds to an integral float.
	function unit.integral(bits: number, kind: string): Pair
		if kind == "x" then
			return unit.one("integral", bits)
		elseif kind == "i" then
			return unit.one("integral", bits, NO_INEXACT)
		end
		local ways = { n = 0, a = AWAY, m = DOWN, p = UP, z = ZERO_WARD }
		return unit.one("integral", bits, NO_INEXACT, ways[kind])
	end

	-- An f64 as the f16 an arithmetic instruction gives: FZ16 makes a denormal zero before it is
	-- rounded, which `fcvt` doesn't do.
	local function halveFlushing(lo: number, hi: number): (number, number)
		local size = hi * 2 % 4294967296
		if bit32.btest(r[FPCR], FLUSH_HALF) and size > 0 and size <= 1009 * 0x200000 then
			raise(UE)
			return bit32.extract(hi, 31) * 0x8000, 0
		end
		local word = bit32.band(control(false, 0), bit32.bnot(FLUSH_HALF + ALTERNATIVE))
		local w, flags = fp.halve64(lo, hi, word)
		raise(flags)
		return w, 0
	end

	--- `fscale`: a float times 2^`by`, rounded once.
	function unit.scale(bits: number): (number, number, number) -> (number, number)
		local multiply, narrow = unit.two("mul", bits), unit.convert(64, 32)
		if bits < 64 then
			local widen, times = unit.convert(32, 64), unit.two("mul", 64)
			return function(lo, hi, by)
				-- A double holds every float scaled this far.
				by = math.clamp(by, -400, 400)
				if bits == 16 then
					local w, flags = fp.widen16(lo, control(true, NO_INEXACT))
					raise(flags)
					lo, hi = fp.widen32(w, control(false, 0))
				else
					lo, hi = widen(lo, 0)
				end
				lo, hi = times(lo, hi, 0, (by + 1023) * 0x100000)
				return (if bits == 16 then halveFlushing else narrow)(lo, hi)
			end
		end
		local quietly = unit.quiet("mul", 64)
		return function(lo, hi, by)
			lo, hi = flushed(lo, hi, 64)
			local field = bit32.extract(hi, 20, 11)
			if field == 0x7FF or lo == 0 and hi % SIGN == 0 then
				return multiply(lo, hi, 0, 0x3FF00000)
			elseif field == 0 then
				-- A denormal is made normal first.
				lo, hi = quietly(lo, hi, 0, (1023 + 64) * 0x100000)
				field = bit32.extract(hi, 20, 11) - 64
			end
			-- One last multiplication does all the rounding.
			local to, factor = math.clamp(field + by, -64, 0x7FF), 1023
			if to <= 0 then
				to, factor = to + 70, 1023 - 70
			elseif to == 0x7FF then
				to, factor = 0x7FE, 1024
			end
			return multiply(lo, bit32.replace(hi, to, 20, 11), 0, factor * 0x100000)
		end
	end

	--- The f32 nearest to `a * b + c * d`, all f16, rounded once.
	function unit.dotHalves(a: number, b: number, c: number, d: number): number
		if r[FPCR] == 0 and not neon then
			local first, second = value16(a) * value16(b), value16(c) * value16(d)
			local sum = first + second
			if
				math.abs(sum) > LEAST
				and math.abs(sum) < 2 ^ 126
				and sum - first == second
				and sum - second == first
			then
				buffer.writef32(scratch, 0, sum)
				if buffer.readf32(scratch, 0) ~= sum then
					raise(INEXACT)
				end
				return buffer.readu32(scratch, 0)
			end
		end
		local function wide(half: number): (number, number)
			local w, flags = fp.widen16(half, control(true, NO_INEXACT))
			raise(flags)
			local lo, hi, more = fp.widen32(w, control(false, 0))
			raise(more)
			return lo, hi
		end
		local function product(x: number, y: number): (number, number)
			local xlo, xhi = wide(x)
			local ylo, yhi = wide(y)
			local lo, hi, flags = fp.mul64(xlo, xhi, ylo, yhi, control(false, 0))
			raise(flags)
			return lo, hi
		end
		local alo, ahi = product(a, b)
		local blo, bhi = product(c, d)
		-- Rounded to odd, so that the second rounding sees what the first one dropped.
		local lo, hi, flags = fp.add64(alo, ahi, blo, bhi, control(false, 0, ZERO_WARD))
		raise(flags)
		lo = bit32.bor(lo, bit32.extract(flags, 5))
		local sum, more = fp.narrow64(lo, hi, control(false, 0))
		raise(more)
		return sum
	end

	--- `flogb`: the exponent of a float as an integer.
	function unit.exponent(bits: number): Pair
		local fields = FIELDS[bits]
		local bias, above = fields.exponent // fields.unit // 2, bit32.countlz(fields.unit)
		return function(lo, hi)
			lo, hi = flushed(lo, hi, bits)
			local top, low = if bits == 64 then hi else lo, if bits == 64 then lo else 0
			local size = top % fields.sign
			local least = if bits == 64 then SIGN else fields.sign
			if size == fields.exponent and low == 0 then
				return if bits == 64 then ONES else least - 1, least - 1
			elseif size >= fields.exponent or size == 0 and low == 0 then
				raise(IE)
				return if bits == 64 then 0 else least, least
			end
			local power = size // fields.unit - bias
			if size < fields.unit then
				local zeros = if size == 0 then 32 + bit32.countlz(low) else bit32.countlz(size)
				power = 1 - bias + above - zeros
			end
			return power % 4294967296, if power < 0 then ONES else 0
		end
	end

	--- `frint32z` and its family: what doesn't fit `to` bits gives the lowest value.
	function unit.fit(bits: number, to: number, current: boolean): Pair
		local run = fp["integral" .. bits]
		local limit = 2 ^ (to - 1)
		local least, leastHigh = float(-limit, bits)
		return function(lo, hi)
			local word = control(false, 0, if current then nil else ZERO_WARD)
			local rlo, rhi, flags, value
			if bits == 64 then
				rlo, rhi, flags = run(lo, hi, word)
				buffer.writeu32(scratch, 0, rlo)
				buffer.writeu32(scratch, 4, rhi)
				value = buffer.readf64(scratch, 0)
			else
				rlo, flags = run(lo, word)
				rhi = 0
				buffer.writeu32(scratch, 0, rlo)
				value = buffer.readf32(scratch, 0)
			end
			if value >= -limit and value < limit then
				raise(flags)
				return rlo, rhi
			end
			raise(IE)
			return least, leastHigh
		end
	end

	--- `fjcvtzs`: modulo 2^32, with Z set when that loses nothing.
	function unit.javascript(d: number, n: number): ArmState.Step
		local convert = unit.toInt(64, true, 32, 0)
		return function()
			local lo, hi = r[n], r[n + 1]
			convert(lo, hi)
			buffer.writeu32(scratch, 0, lo)
			buffer.writeu32(scratch, 4, hi)
			local x = buffer.readf64(scratch, 0)
			local value = if bit32.extract(hi, 20, 11) == 0x7FF then 0 else math.fmod(x, 2 ^ 32)
			value = (if value < 0 then math.ceil(value) else math.floor(value)) % 2 ^ 32
			local back = if value >= SIGN then value - 2 ^ 32 else value
			r[d], r[d + 1] = value, 0
			local exact = back == x and (x ~= 0 or hi == 0)
			local z = ArmState.NZCV + 1
			r[z - 1], r[z], r[z + 1], r[z + 2] = 0, if exact then 1 else 0, 0, 0
			return nil
		end
	end

	return unit
end

export type Unit = typeof(ArmUnit.new((nil :: any) :: ArmState.Cpu, false))

return ArmUnit
