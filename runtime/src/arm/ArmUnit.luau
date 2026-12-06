--!strict
const ArmState = require("./ArmState")

const TWO_32 = 4294967296
export const ZERO_WARD, UP, DOWN, AWAY = 3, 2, 1, 128
export const SIGNALING, NO_INEXACT, NUMBER = 16, 32, 64
const DAZ = 8
const FLUSH_HALF, ALTERNATIVE, TRACKED = 0x10000, 0x8000, 0x20000
-- AArch32 NEON's fixed mode: denormals are zero and NaNs are the default one.
const NEON = 0x400C
const IE, DE, UE, INEXACT = 1, 2, 16, 32
const LEAST = 2 ^ -126
const SIGN, ONES = 0x80000000, 0xFFFFFFFF

export type Pair = (number, number) -> (number, number)
export type Two = (number, number, number, number) -> (number, number)
export type Three = (number, number, number, number, number, number) -> (number, number)
export type Compare = (number, number, number, number) -> number

const FIELDS: { [number]: { sign: number, exponent: number, unit: number } } = {
	[16] = { sign = 0x8000, exponent = 0x7C00, unit = 0x400 },
	[32] = { sign = SIGN, exponent = 0x7F800000, unit = 0x800000 },
	[64] = { sign = SIGN, exponent = 0x7FF00000, unit = 0x100000 },
}

const scratch = buffer.create(8)

export function float(x: number, bits: number): (number, number)
	-- An f16 has to be zero or a normal number.
	if bits == 64 then
		buffer.writef64(scratch, 0, x)
		return buffer.readu32(scratch, 0), buffer.readu32(scratch, 4)
	end
	buffer.writef32(scratch, 0, x)
	const w = buffer.readu32(scratch, 0)
	if bits == 32 then
		return w, 0
	end
	return w // SIGN * 0x8000 + math.max(w % SIGN // 0x2000 - 0x1C000, 0), 0
end

export function expand(value: number, bits: number): (number, number)
	const sign, small, rest = value // 128, bit32.btest(value, 64), value % 64
	if bits == 16 then
		return sign * 0x8000 + (if small then 0x3000 else 0x4000) + rest * 0x40, 0
	elseif bits == 32 then
		return sign * SIGN + (if small then 0x3E000000 else 0x40000000) + rest * 0x80000, 0
	end
	return 0, sign * SIGN + (if small then 0x3FC00000 else 0x40000000) + rest * 0x10000
end

export function infinity(bits: number, minus: boolean): (number, number)
	const fields = FIELDS[bits]
	const top = fields.exponent + (if minus then fields.sign else 0)
	if bits == 64 then
		return 0, top
	end
	return top, 0
end

export function nan(bits: number): (number, number)
	const fields = FIELDS[bits]
	const top = fields.exponent + fields.unit // 2
	if bits == 64 then
		return 0, top
	end
	return top, 0
end

const function value32(w: number): number
	buffer.writeu32(scratch, 0, w)
	return buffer.readf32(scratch, 0)
end

export function value16(w: number): number
	const size = w % 0x8000
	const field, rest = size // 0x400, size % 0x400
	const x = if field == 0 then
			rest * 2 ^ -24
		elseif field < 31 then
			(1024 + rest) * 2 ^ (field - 25)
		elseif rest == 0 then
			math.huge
		else
			0 / 0
	return if w >= 0x8000 then -x else x
end

export function settled(lo: number, hi: number, bits: number): (number, number)
	const low, high = infinity(bits, false)
	const size, past =
		if bits == 64 then hi % SIGN else lo % 2 ^ (bits - 1),
		if bits == 64 then high else low
	if size > past or bits == 64 and size == past and lo > 0 then
		return nan(bits)
	end
	return lo, hi
end

export function new(cpu: ArmState.Cpu, neon: boolean)
	const r, fp = cpu.r, cpu.fp
	const FPCR, FPSR = ArmState.FPCR, ArmState.FPSR

	const function raise(flags: number)
		r[FPSR] = bit32.bor(r[FPSR], flags)
	end

	const function control(half: boolean, extra: number, rounding: number?): number
		if neon then
			const own = if half then bit32.band(r[FPCR], FLUSH_HALF + ALTERNATIVE) else 0
			return bit32.bor(own, NEON, extra, rounding or 0, TRACKED)
		end
		local word = r[FPCR]
		if rounding then
			word = bit32.bor(bit32.band(word, bit32.bnot(ZERO_WARD)), rounding)
		end
		return bit32.bor(word, extra, TRACKED)
	end

	const unit = {}

	function unit.quiet(op: string, bits: number): Two
		const run = fp[op .. bits]
		if bits == 64 then
			return function(alo, ahi, blo, bhi)
				const lo, hi = run(alo, ahi, blo, bhi, control(false, 0))
				return lo, hi
			end
		end
		return function(a, _, b)
			const w = run(a, b, control(bits == 16, 0))
			return w, 0
		end
	end

	function unit.two(op: string, bits: number, extra: number?): Two
		const run, more = fp[op .. bits], extra or 0
		if bits == 64 then
			return function(alo, ahi, blo, bhi)
				const lo, hi, flags = run(alo, ahi, blo, bhi, control(false, more))
				raise(flags)
				return lo, hi
			end
		end
		return function(a, _, b)
			const w, flags = run(a, b, control(bits == 16, more))
			raise(flags)
			return w, 0
		end
	end

	function unit.one(op: string, bits: number, extra: number?, rounding: number?): Pair
		const run, more = fp[op .. bits], extra or 0
		if bits == 64 then
			return function(lo, hi)
				const rlo, rhi, flags = run(lo, hi, control(false, more, rounding))
				raise(flags)
				return rlo, rhi
			end
		end
		return function(a)
			const w, flags = run(a, control(bits == 16, more, rounding))
			raise(flags)
			return w, 0
		end
	end

	function unit.fma(bits: number, neg: number): Three
		-- Bit 0 of `neg` negates the product and bit 1 `c`.
		const run = fp["fma" .. bits]
		if bits == 64 then
			return function(alo, ahi, blo, bhi, clo, chi)
				const lo, hi, flags = run(alo, ahi, blo, bhi, clo, chi, neg, control(false, 0))
				raise(flags)
				return lo, hi
			end
		end
		return function(a, _, b, _, c)
			const w, flags = run(a, b, c, neg, control(bits == 16, 0))
			raise(flags)
			return w, 0
		end
	end

	function unit.compare(bits: number, signaling: boolean): Compare
		-- 0 greater, 1 less, 2 equal, 3 unordered.
		const run, more = fp["compare" .. bits], if signaling then SIGNALING else 0
		if bits == 64 then
			return function(alo, ahi, blo, bhi)
				const order, flags = run(alo, ahi, blo, bhi, control(false, more))
				raise(flags)
				return order
			end
		end
		return function(a, _, b)
			const order, flags = run(a, b, control(bits == 16, more))
			raise(flags)
			return order
		end
	end

	function unit.abs(bits: number): Pair
		const sign = FIELDS[bits].sign
		return function(lo, hi)
			if bits == 64 then
				return lo, hi % sign
			end
			return lo % sign, 0
		end
	end

	function unit.neg(bits: number): Pair
		const sign = FIELDS[bits].sign
		return function(lo, hi)
			if bits == 64 then
				return lo, bit32.bxor(hi, sign)
			end
			return bit32.bxor(lo, sign), 0
		end
	end

	function unit.convert(from: number, to: number, ieee: boolean?): Pair
		-- With `ieee`, FPCR.AHP doesn't apply, as in SVE.
		const kept = if ieee then ONES - ALTERNATIVE else ONES
		if from == to then
			return function(lo, hi)
				return lo, hi
			end
		elseif from == 16 and to == 64 then
			const first, run = unit.convert(16, 32, ieee), fp.widen32
			return function(lo)
				const rlo, rhi = run(first(lo, 0), control(false, 0))
				return rlo, rhi
			end
		elseif from < to then
			const run = fp["widen" .. from]
			return function(a)
				const word = bit32.band(control(from == 16, 0), kept)
				if to == 64 then
					const lo, hi, flags = run(a, word)
					raise(flags)
					return lo, hi
				end
				const w, flags = run(a, word)
				raise(flags)
				return w, 0
			end
		end
		const run = if to == 16 then fp["halve" .. from] else fp.narrow64
		return function(lo, hi)
			const word = bit32.band(control(to == 16, 0), kept)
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

	function unit.narrowOdd(lo: number, hi: number): (number, number)
		-- Toward zero, with the last bit set if anything was dropped.
		const w, flags = fp.narrow64(lo, hi, control(false, 0, ZERO_WARD))
		raise(flags)
		return bit32.bor(w, bit32.extract(flags, 5)), 0
	end

	function unit.fromInt(
		bits: number,
		signed: boolean,
		wide: boolean,
		fraction: number,
		rounding: number?
	): Pair
		-- Rounded once; narrow integers come extended to 64 bits.
		const run = fp["fromInt" .. bits]
		const scale, scaleHigh = float(2 ^ -fraction, bits)
		const multiply, double = unit.quiet("mul", bits), unit.quiet("add", bits)
		return function(lo, hi)
			const intbits = if signed and not wide then 32 else 64
			const big = wide and not signed and hi >= SIGN
			if not signed and not wide then
				hi = 0
			end
			if big then
				-- Halved with the dropped bit kept, then doubled.
				const sticky = lo % 2
				lo, hi = ArmState.shr(lo, hi, 1)
				lo = bit32.bor(lo, sticky)
			end
			if bits == 16 then
				const shift = if big then math.max(fraction - 1, 0) else fraction
				const w, flags = run(lo, hi, intbits + 256 * shift, control(true, 0, rounding))
				raise(flags)
				return w, 0
			end
			local rlo, rhi, flags = run(lo, hi, intbits, control(false, 0, rounding))
			if bits == 32 then
				rhi, flags = 0, rhi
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

	function unit.toInt(
		from: number,
		signed: boolean,
		to: number,
		fraction: number,
		rounding: (number | "current")?
	): Pair
		-- `CURRENT` takes FPCR's rounding, and without one it goes toward zero.
		const bits = math.max(from, 32)
		const run = fp[(if rounding then "round" else "truncate") .. bits]
		const way: number? = if type(rounding) == "number" then rounding else nil
		const scale, scaleHigh = float(2 ^ fraction, bits)
		const limit, limitHigh = float(2 ^ 63, bits)
		const below = unit.quiet("sub", bits)
		const compare = fp["compare" .. bits]
		const function round(lo: number, hi: number): (number, number, number)
			if bits == 64 then
				return run(lo, hi, 64, control(false, 0, way))
			end
			return run(lo, 64, control(false, 0, way))
		end

		const function against(lo: number, hi: number, blo: number, bhi: number): number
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
			const order = against(lo, hi, 0, 0)
			const greater, less = order == 0, order == 1
			if to == 64 then
				if signed then
					raise(flags)
					if rlo == 0 and rhi == SIGN then
						return if greater then ONES else 0,
							if greater then SIGN - 1 elseif less then SIGN else 0
					end
					return rlo, rhi
				end
				const above = against(lo, hi, limit, limitHigh)
				if above == 0 or above == 2 then
					const slo, shi = below(lo, hi, limit, limitHigh)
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
			local value = (if rhi >= SIGN then rhi - TWO_32 else rhi) * TWO_32 + rlo
			const least = if signed then -(2 ^ (to - 1)) else 0
			const most = if signed then 2 ^ (to - 1) - 1 else 2 ^ to - 1
			if rhi == SIGN and rlo == 0 then
				raise(IE)
				const far = if greater then most elseif less then least else 0
				return far % TWO_32, if far < 0 then ONES else 0
			elseif value < least or value > most then
				raise(IE)
				value = math.clamp(value, least, most)
			else
				raise(flags)
			end
			return value % TWO_32, if value < 0 then ONES else 0
		end
	end

	const function flushed(lo: number, hi: number, bits: number): (number, number)
		const fields = FIELDS[bits]
		const top = if bits == 64 then hi else lo
		if bit32.btest(top, fields.exponent) then
			return lo, hi
		end
		const on = if neon and bits ~= 16 then
				true
			else
				bit32.btest(r[FPCR], if bits == 16 then FLUSH_HALF else DAZ)
		if not on then
			return lo, hi
		end
		const rest = top % fields.sign
		if bits ~= 16 and (rest ~= 0 or (bits == 64 and lo ~= 0)) then
			raise(DE)
		end
		if bits == 64 then
			return 0, top - rest
		end
		return top - rest, 0
	end

	const function isInfinity(lo: number, hi: number, bits: number): boolean
		const fields = FIELDS[bits]
		if bits == 64 then
			return lo == 0 and hi % fields.sign == fields.exponent
		end
		return lo % fields.sign == fields.exponent
	end

	const function isZero(lo: number, hi: number, bits: number): boolean
		const fields = FIELDS[bits]
		const top = if bits == 64 then hi else lo
		if neon and bits ~= 16 and not bit32.btest(top, fields.exponent) then
			return true
		end
		return top % fields.sign == 0 and (bits ~= 64 or lo == 0)
	end

	const function halved(top: number, bits: number): number
		const fields = FIELDS[bits]
		const field = bit32.band(top, fields.exponent)
		if field >= 2 * fields.unit and field < fields.exponent then
			return top - fields.unit
		end
		return top
	end

	function unit.step(op: string, bits: number): Two
		-- `mulx` gives 2 for infinity times zero; `recps` is `2 - ab` and `rsqrts` `(3 - ab) / 2`.
		const fields = FIELDS[bits]
		const root = op == "rsqrts"
		const least, leastHigh = float(if root then 1.5 else 2, bits)
		const from, fromHigh = float(if root then 3 else 2, bits)
		const half, halfHigh = float(0.5, bits)
		const multiply, subtract, fused =
			unit.two("mul", bits),
			unit.two("sub", bits),
			unit.fma(bits, 1)
		return function(alo, ahi, blo, bhi)
			alo, ahi = flushed(alo, ahi, bits)
			blo, bhi = flushed(blo, bhi, bits)
			const undefined = isInfinity(alo, ahi, bits) and isZero(blo, bhi, bits)
				or isInfinity(blo, bhi, bits) and isZero(alo, ahi, bits)
			if op == "mulx" then
				if not undefined then
					return multiply(alo, ahi, blo, bhi)
				end
				if bits == 64 then
					const sign = bit32.band(bit32.bxor(ahi, bhi), fields.sign)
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

	function unit.reciprocalExponent(bits: number): Pair
		const fields = FIELDS[bits]
		const same = unit.two("max", bits)
		return function(lo, hi)
			const top = if bits == 64 then hi else lo
			const size = top % fields.sign
			if size > fields.exponent or (size == fields.exponent and bits == 64 and lo ~= 0) then
				return same(lo, hi, lo, hi)
			end
			const field = bit32.band(top, fields.exponent)
			if field == 0 and (size > 0 or bits == 64 and lo > 0) then
				-- Only for the exception that a denormal raises.
				same(lo, hi, lo, hi)
			end
			const turned = if field == 0 then
					fields.exponent - fields.unit
				else
					bit32.bxor(field, fields.exponent)
			const result = top - size + turned
			if bits == 64 then
				return 0, result
			end
			return result, 0
		end
	end

	function unit.estimate(root: boolean): (number) -> number
		return function(x)
			local up = bit32.bor(bit32.extract(x, 8, 23), 0x3F000000)
			if root and x < SIGN then
				up = bit32.bor(bit32.extract(x, 7, 23), 0x3E800000)
			end
			if x < (if root then 0x40000000 else SIGN) then
				return ONES
			end
			const w = (if root then fp.rsqrt32 else fp.rcp32)(up, control(false, 0))
			return bit32.bor(bit32.lshift(w, 8), SIGN)
		end
	end

	function unit.fmaHalves(minus: boolean): (number, number, number) -> number
		const fused = unit.fma(32, if minus then 1 else 0)
		const function widen(half: number): number
			const w, flags = fp.widen16(half, control(true, NO_INEXACT))
			raise(flags)
			const size = half % 0x8000
			if not neon and size > 0x7C00 and size < 0x7E00 then
				-- A signaling NaN stays one, so it wins over the quiet ones.
				return (half - size) * 0x10000 + 0x7F800000 + size % 0x400 * 0x2000
			end
			return w
		end

		return function(a, b, c)
			const w = fused(widen(a), 0, widen(b), 0, c, 0)
			return w
		end
	end

	function unit.brain(w: number): (number, number)
		const half, flags = fp.brain32(w, control(false, 0))
		raise(flags)
		return half, 0
	end

	function unit.brainSum(x: number, y: number, z: number, minus: boolean): number
		-- Rounded to odd first, so that the second rounding sees what the first one dropped.
		if r[FPCR] == 0 and not neon then
			local product, added = value32(x * 0x10000) * value32(y * 0x10000), value32(z * 0x10000)
			product = if minus then -product else product
			const sum = product + added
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
				const rest, top = word % 0x10000, word // 0x10000
				if rest ~= 0 then
					raise(INEXACT)
				end
				return if rest + top % 2 > 0x8000 then top + 1 else top
			end
		end
		const word = control(false, 0, ZERO_WARD)
		const sum, flags = fp.fma32(
			x * 0x10000,
			y * 0x10000,
			z * 0x10000,
			if minus then 1 else 0,
			word
		)
		raise(flags)
		return (unit.brain(bit32.bor(sum, bit32.extract(flags, 5))))
	end

	function unit.brainDot(c: number, a: number, b: number): number
		return fp.braindot32(c, a, b)
	end

	function unit.integral(bits: number, kind: string): Pair
		if kind == "x" then
			return unit.one("integral", bits)
		elseif kind == "i" then
			return unit.one("integral", bits, NO_INEXACT)
		end
		const ways = { n = 0, a = AWAY, m = DOWN, p = UP, z = ZERO_WARD }
		return unit.one("integral", bits, NO_INEXACT, ways[kind])
	end

	const function halveFlushing(lo: number, hi: number): (number, number)
		-- FZ16 makes a denormal zero before it is rounded, which `fcvt` doesn't do.
		const size = hi * 2 % TWO_32
		if bit32.btest(r[FPCR], FLUSH_HALF) and size > 0 and size <= 1009 * 0x200000 then
			raise(UE)
			return bit32.extract(hi, 31) * 0x8000, 0
		end
		const word = bit32.band(control(false, 0), bit32.bnot(FLUSH_HALF + ALTERNATIVE))
		const w, flags = fp.halve64(lo, hi, word)
		raise(flags)
		return w, 0
	end

	function unit.scale(bits: number): (number, number, number) -> (number, number)
		const multiply, narrow = unit.two("mul", bits), unit.convert(64, 32)
		if bits < 64 then
			const widen, times = unit.convert(32, 64), unit.two("mul", 64)
			return function(lo, hi, by)
				-- A double holds every float scaled this far.
				by = math.clamp(by, -400, 400)
				if bits == 16 then
					const w, flags = fp.widen16(lo, control(true, NO_INEXACT))
					raise(flags)
					lo, hi = fp.widen32(w, control(false, 0))
				else
					lo, hi = widen(lo, 0)
				end
				lo, hi = times(lo, hi, 0, (by + 1023) * 0x100000)
				return (if bits == 16 then halveFlushing else narrow)(lo, hi)
			end
		end
		const quietly = unit.quiet("mul", 64)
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

	function unit.dotHalves(a: number, b: number, c: number, d: number): number
		if r[FPCR] == 0 and not neon then
			const first, second = value16(a) * value16(b), value16(c) * value16(d)
			const sum = first + second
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

		const function wide(half: number): (number, number)
			const w, flags = fp.widen16(half, control(true, NO_INEXACT))
			raise(flags)
			const lo, hi, more = fp.widen32(w, control(false, 0))
			raise(more)
			return lo, hi
		end

		const function product(x: number, y: number): (number, number)
			const xlo, xhi = wide(x)
			const ylo, yhi = wide(y)
			const lo, hi, flags = fp.mul64(xlo, xhi, ylo, yhi, control(false, 0))
			raise(flags)
			return lo, hi
		end

		const alo, ahi = product(a, b)
		const blo, bhi = product(c, d)
		-- Rounded to odd, so that the second rounding sees what the first one dropped.
		local lo, hi, flags = fp.add64(alo, ahi, blo, bhi, control(false, 0, ZERO_WARD))
		raise(flags)
		lo = bit32.bor(lo, bit32.extract(flags, 5))
		const sum, more = fp.narrow64(lo, hi, control(false, 0))
		raise(more)
		return sum
	end

	function unit.exponent(bits: number): Pair
		const fields = FIELDS[bits]
		const bias, above = fields.exponent // fields.unit // 2, bit32.countlz(fields.unit)
		return function(lo, hi)
			lo, hi = flushed(lo, hi, bits)
			const top, low = if bits == 64 then hi else lo, if bits == 64 then lo else 0
			const size = top % fields.sign
			const least = if bits == 64 then SIGN else fields.sign
			if size == fields.exponent and low == 0 then
				return if bits == 64 then ONES else least - 1, least - 1
			elseif size >= fields.exponent or size == 0 and low == 0 then
				raise(IE)
				return if bits == 64 then 0 else least, least
			end
			local power = size // fields.unit - bias
			if size < fields.unit then
				const zeros = if size == 0 then 32 + bit32.countlz(low) else bit32.countlz(size)
				power = 1 - bias + above - zeros
			end
			return power % TWO_32, if power < 0 then ONES else 0
		end
	end

	function unit.fit(bits: number, to: number, current: boolean): Pair
		-- What doesn't fit gives the lowest value.
		const run = fp["integral" .. bits]
		const limit = 2 ^ (to - 1)
		const least, leastHigh = float(-limit, bits)
		return function(lo, hi)
			const word = control(false, 0, if current then nil else ZERO_WARD)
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

	function unit.javascript(d: number, n: number): ArmState.Step
		-- Modulo 2^32, with Z set when that loses nothing.
		const convert = unit.toInt(64, true, 32, 0)
		return function()
			const lo, hi = r[n], r[n + 1]
			convert(lo, hi)
			buffer.writeu32(scratch, 0, lo)
			buffer.writeu32(scratch, 4, hi)
			const x = buffer.readf64(scratch, 0)
			local value = if bit32.extract(hi, 20, 11) == 0x7FF then 0 else math.fmod(x, 2 ^ 32)
			value = (if value < 0 then math.ceil(value) else math.floor(value)) % 2 ^ 32
			const back = if value >= SIGN then value - 2 ^ 32 else value
			r[d], r[d + 1] = value, 0
			const exact = back == x and (x ~= 0 or hi == 0)
			const z = ArmState.NZCV + 1
			r[z - 1], r[z], r[z + 1], r[z + 2] = 0, if exact then 1 else 0, 0, 0
			return nil
		end
	end

	return unit
end

export type Unit = typeof(new((nil :: any) :: ArmState.Cpu, false))
