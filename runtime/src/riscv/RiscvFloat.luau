--!strict
const Float = require("@lasm/math/Float")

const IE, OE, UE, PE = 1, 8, 16, 32
const QUIET64, QUIET32, QUIET16 = 0x7FF80000, 0x7FC00000, 0x7E00

const function isNan64(lo: number, hi: number): boolean
	const top = bit32.band(hi, 0x7FFFFFFF)
	return top > 0x7FF00000 or (top == 0x7FF00000 and lo ~= 0)
end

const function isNan32(w: number): boolean
	return bit32.band(w, 0x7FFFFFFF) > 0x7F800000
end

const function wide<A...>(f: (A...) -> (number, number, number)): (A...) -> (number, number, number)
	return function(...: A...): (number, number, number)
		const lo, hi, flags = f(...)
		if isNan64(lo, hi) then
			return 0, QUIET64, flags
		end
		return lo, hi, flags
	end
end

const function narrow<A...>(f: (A...) -> (number, number)): (A...) -> (number, number)
	return function(...: A...): (number, number)
		const w, flags = f(...)
		if isNan32(w) then
			return QUIET32, flags
		end
		return w, flags
	end
end

const function short<A...>(f: (A...) -> (number, number)): (A...) -> (number, number)
	return function(...: A...): (number, number)
		const w, flags = f(...)
		if bit32.band(w, 0x7FFF) > 0x7C00 then
			return QUIET16, flags
		end
		return w, flags
	end
end

const function pick64(less: boolean)
	return function(
		alo: number,
		ahi: number,
		blo: number,
		bhi: number,
		word: number?
	): (number, number, number)
		const order, flags = Float.compare64(alo, ahi, blo, bhi, word)
		local first
		if order == 3 then
			if isNan64(alo, ahi) and isNan64(blo, bhi) then
				return 0, QUIET64, flags
			end
			first = not isNan64(alo, ahi)
		elseif order == 2 then
			first = (ahi >= 0x80000000) == less
		else
			first = (order == 1) == less
		end
		if first then
			return alo, ahi, flags
		end
		return blo, bhi, flags
	end
end

const function pick32(less: boolean)
	return function(a: number, b: number, word: number?): (number, number)
		const order, flags = Float.compare32(a, b, word)
		if order == 3 then
			if isNan32(a) and isNan32(b) then
				return QUIET32, flags
			end
			return if isNan32(a) then b else a, flags
		elseif order == 2 then
			return if (a >= 0x80000000) == less then a else b, flags
		end
		return if (order == 1) == less then a else b, flags
	end
end

const function product(flags: number, of: number): number
	-- Infinity times zero is invalid even when a quiet NaN is added to it.
	return bit32.bor(flags, bit32.band(of, IE))
end

export function fma64(
	alo: number,
	ahi: number,
	blo: number,
	bhi: number,
	clo: number,
	chi: number,
	neg: number,
	word: number?
): (number, number, number)
	local lo, hi, flags = Float.fma64(alo, ahi, blo, bhi, clo, chi, neg, word)
	if not isNan64(lo, hi) then
		return lo, hi, flags
	elseif word then
		flags = product(flags, (select(3, Float.mul64(alo, ahi, blo, bhi, word))))
	end
	return 0, QUIET64, flags
end

export function fma32(a: number, b: number, c: number, neg: number, word: number?): (number, number)
	const w, flags = Float.fma32(a, b, c, neg, word)
	if not isNan32(w) then
		return w, flags
	end
	return QUIET32, if word then product(flags, (select(2, Float.mul32(a, b, word)))) else flags
end

export function fma16(a: number, b: number, c: number, neg: number, word: number?): (number, number)
	const w, flags = Float.fma16(a, b, c, neg, word)
	if bit32.band(w, 0x7FFF) <= 0x7C00 then
		return w, flags
	end
	return QUIET16, if word then product(flags, (select(2, Float.mul16(a, b, word)))) else flags
end

export function widen16(w: number, word: number?): (number, number)
	const size = bit32.band(w, 0x7FFF)
	const sign = (w - size) * 0x10000
	if size > 0x7C00 then
		return QUIET32, if word and not bit32.btest(w, 0x200) then IE else 0
	elseif size == 0x7C00 then
		return sign + 0x7F800000, 0
	elseif size >= 0x400 then
		return sign + (size + 0x1C000) * 0x2000, 0
	elseif size == 0 then
		return sign, 0
	end
	const top = 31 - bit32.countlz(size)
	return sign + (top + 103) * 0x800000 + (size - 2 ^ top) * 2 ^ (23 - top), 0
end

export function brain32(w: number, given: number?): (number, number)
	-- Underflow is judged after rounding.
	const size, word = bit32.band(w, 0x7FFFFFFF), given or 0
	if size > 0x7F800000 then
		return 0x7FC0, if given and not bit32.btest(w, 0x400000) then IE else 0
	end
	const rest, top = w % 0x10000, w // 0x10000
	if rest == 0 then
		return top, 0
	end
	const mode, neg = word % 4, w >= 0x80000000
	const away = mode == (if neg then 1 else 2)
	local up = away
	if bit32.btest(word, 128) then
		up = rest >= 0x8000
	elseif mode == 0 then
		up = rest + top % 2 > 0x8000
	end
	const r = if up then top + 1 else top
	if not given then
		return r, 0
	elseif r % 0x8000 == 0x7F80 then
		return r, OE + PE
	end
	-- From here on, eight bits without a lower limit on the exponent reach the smallest normal.
	const normal = if away then
			size > 0x7F8000
		else
			(mode == 0 and size >= 0x7FC000) or size >= 0x800000
	return r, if normal then PE else UE + PE
end

export const add64, add32 = wide(Float.add64), narrow(Float.add32)
export const sub64, sub32 = wide(Float.sub64), narrow(Float.sub32)
export const mul64, mul32 = wide(Float.mul64), narrow(Float.mul32)
export const div64, div32 = wide(Float.div64), narrow(Float.div32)
export const sqrt64, sqrt32 = wide(Float.sqrt64), narrow(Float.sqrt32)
export const widen32, narrow64 = wide(Float.widen32), narrow(Float.narrow64)
export const integral64, integral32 = wide(Float.integral64), narrow(Float.integral32)
export const add16, sub16 = short(Float.add16), short(Float.sub16)
export const mul16, div16 = short(Float.mul16), short(Float.div16)
export const sqrt16 = short(Float.sqrt16)
export const halve32, halve64 = short(Float.halve32), short(Float.halve64)
export const min64, max64 = pick64(true), pick64(false)
export const min32, max32 = pick32(true), pick32(false)
export const compare32, compare64 = Float.compare32, Float.compare64
export const rcp32, rsqrt32 = Float.rcp32, Float.rsqrt32
export const fromInt64, fromInt32 = Float.fromInt64, Float.fromInt32
export const fromInt16, truncate64 = Float.fromInt16, Float.truncate64
export const truncate32, round64 = Float.truncate32, Float.round64
export const round32, exact = Float.round32, Float.exact
