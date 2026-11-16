--!strict
-- Floating point for the RISC-V vector unit. A method takes the control word last, only from
-- programs that track fcsr, and gives the exceptions raised.
local RiscvFloat = require("./RiscvFloat")

local fp: { [string]: any } = RiscvFloat :: any

local TWO_32 = 4294967296
local MAX = 0xFFFFFFFF
local SIGN = 2147483648
local IE, ZE, OE, PE = 1, 4, 8, 32
local ODD, SIGNALING = 3, 16

local band, bor, bxor = bit32.band, bit32.bor, bit32.bxor

local FRACTION = { [16] = 10, [32] = 23, [64] = 52 }
local QUIET = { [16] = 0x7E00, [32] = 0x7FC00000, [64] = 0x7FF80000 }

export type File = {
	group: (number, number) -> number,
	pair: (number, number, number, boolean) -> (number, number),
	put: (number, number, number, number, number) -> (),
	on: (number) -> boolean,
	setBit: (number, number, boolean) -> (),
	fromFirst: () -> (),
	start: () -> number,
	masked: (number, number) -> (),
	slideOne: (number, number, number, number, boolean, number) -> (),
	merge: (number, number, number, number, boolean) -> (),
	sew: () -> number,
	vl: () -> number,
	file: buffer,
	bytes: number,
	apart: (number, number, number, number) -> (),
}

type Binary = (number, number, number, number, number, number?) -> (number, number, number)

local scratch = buffer.create(8)

local function canonical(n: number): (number, number)
	return if n == 64 then 0 else QUIET[n], if n == 64 then QUIET[64] else 0
end

local function isNan(n: number, lo: number, hi: number): boolean
	if n == 64 then
		local top = band(hi, 0x7FFFFFFF)
		return top > 0x7FF00000 or (top == 0x7FF00000 and lo ~= 0)
	end
	return if n == 32 then band(lo, 0x7FFFFFFF) > 0x7F800000 else band(lo, 0x7FFF) > 0x7C00
end

local function bothFlags(a: number, b: number): number
	return bor(a, b)
end

-- One operation of `RiscvFloat` with its results as two words and the exceptions.
local function run(name: string): Binary
	return function(n, al, ah, bl, bh, word)
		if n == 64 then
			return fp[`{name}64`](al, ah, bl, bh, word)
		end
		local r, flags = fp[`{name}{n}`](al, bl, word)
		return r, 0, flags
	end
end

-- An f16 has no compare or minimum of its own, but it is an exact f32.
local function picked(name: string): Binary
	local direct = run(name)
	return function(n, al, ah, bl, bh, word)
		local given = word or 0
		if n > 16 then
			return direct(n, al, ah, bl, bh, given)
		end
		local a, fa = fp.widen16(al, given)
		local b, fb = fp.widen16(bl, given)
		local r, flags = fp[`{name}32`](a, b, given)
		return (fp.halve32(r)), 0, bor(fa, fb, flags)
	end
end

local function signs(pick: (number, number) -> number): Binary
	return function(n, al, ah, bl, bh)
		if n == 64 then
			return al, band(ah, 0x7FFFFFFF) + band(pick(ah, bh), SIGN), 0
		end
		local top = 2 ^ (n - 1)
		return al % top + band(pick(al, bl), top), 0, 0
	end
end

local add, sub, mul, div = run("add"), run("sub"), run("mul"), run("div")

local BINARY: { [string]: Binary } = {
	add = add,
	sub = sub,
	mul = mul,
	div = div,
	rsub = function(n, al, ah, bl, bh, word)
		return sub(n, bl, bh, al, ah, word)
	end,
	rdiv = function(n, al, ah, bl, bh, word)
		return div(n, bl, bh, al, ah, word)
	end,
	min = picked("min"),
	max = picked("max"),
	sgnj = signs(function(_, b)
		return b
	end),
	sgnjn = signs(function(_, b)
		return MAX - b
	end),
	sgnjx = signs(function(a, b)
		return bxor(a, b)
	end),
}

-- The same on doubles, for programs that look at no flags and change no rounding.
local PLAIN: { [string]: (number, number) -> number } = {
	add = function(a, b)
		return a + b
	end,
	sub = function(a, b)
		return a - b
	end,
	mul = function(a, b)
		return a * b
	end,
	div = function(a, b)
		return a / b
	end,
	rsub = function(a, b)
		return b - a
	end,
	rdiv = function(a, b)
		return b / a
	end,
}

-- Which operand pairs of a multiply-add are negated: 1 the product, 2 the addend.
local TERNARY: { [string]: { negate: number, onto: boolean, wide: boolean } } = {}
for name, negate in { macc = 0, nmsac = 1, msac = 2, nmacc = 3 } :: { [string]: number } do
	TERNARY[`vf{name}`] = { negate = negate, onto = true, wide = false }
	TERNARY[`vfw{name}`] = { negate = negate, onto = true, wide = true }
end
for name, negate in { madd = 0, nmsub = 1, msub = 2, nmadd = 3 } :: { [string]: number } do
	TERNARY[`vf{name}`] = { negate = negate, onto = false, wide = false }
end
TERNARY["vfwmaccbf16"] = { negate = 0, onto = true, wide = true }

local TESTS: { [string]: (number) -> boolean } = {
	feq = function(order)
		return order == 2
	end,
	fne = function(order)
		return order ~= 2
	end,
	flt = function(order)
		return order == 1
	end,
	fle = function(order)
		return order == 1 or order == 2
	end,
	fgt = function(order)
		return order == 0
	end,
	fge = function(order)
		return order == 0 or order == 2
	end,
}

local function widen(n: number, lo: number, word: number?): (number, number, number)
	if n == 32 then
		return fp.widen32(lo, word)
	end
	local r, flags = fp.widen16(lo, word)
	return r, 0, flags
end

local function brainWiden(x: number, word: number?): (number, number)
	if band(x, 0x7FFF) > 0x7F80 then
		return QUIET[32], if word and band(x, 0x40) == 0 then IE else 0
	end
	return x * 65536, 0
end

local function compare(
	n: number,
	al: number,
	ah: number,
	bl: number,
	bh: number,
	word: number
): (number, number)
	if n == 64 then
		return fp.compare64(al, ah, bl, bh, word)
	elseif n == 32 then
		return fp.compare32(al, bl, word)
	end
	local a, fa = fp.widen16(al, word)
	local b, fb = fp.widen16(bl, word)
	local order, flags = fp.compare32(a, b, word)
	return order, bor(fa, fb, flags)
end

-- The value of a number that isn't a NaN.
local function double(n: number, lo: number, hi: number): number
	if n == 64 then
		buffer.writeu32(scratch, 0, lo)
		buffer.writeu32(scratch, 4, hi)
		return buffer.readf64(scratch, 0)
	end
	buffer.writeu32(scratch, 0, if n == 16 then (fp.widen16(lo)) else lo)
	return buffer.readf32(scratch, 0)
end

local function toInteger(x: number, word: number): number
	local down = math.floor(x)
	local rest = x - down
	if word % 256 >= 128 then
		local up = rest > 0.5 or (rest == 0.5 and x > 0)
		return if up then down + 1 else down
	end
	local mode = word % 4
	if mode == 0 then
		local up = rest > 0.5 or (rest == 0.5 and down % 2 == 1)
		return if up then down + 1 else down
	elseif mode == 1 then
		return down
	elseif mode == 2 then
		return math.ceil(x)
	end
	return if x < 0 then math.ceil(x) else down
end

-- Out of range gives the nearest integer, and a NaN the largest.
local function convertOut(
	from: number,
	lo: number,
	hi: number,
	to: number,
	signed: boolean,
	word: number
): (number, number, number)
	local least = if signed then -2 ^ (to - 1) else 0
	local past = if signed then 2 ^ (to - 1) else 2 ^ to
	local nan = isNan(from, lo, hi)
	local x = if nan then 0 else double(from, lo, hi)
	local r = if nan then past elseif math.abs(x) == math.huge then x else toInteger(x, word)
	if r >= past then
		local top = if signed then SIGN - 1 else MAX
		if to == 64 then
			return MAX, top, IE
		end
		return past - 1, 0, IE
	elseif r < least then
		if to == 64 then
			return 0, if signed then SIGN else 0, IE
		end
		return -least, 0, IE
	end
	local flags = if r == x then 0 else PE
	if to == 64 then
		return r % TWO_32, r // TWO_32 % TWO_32, flags
	end
	return r % 2 ^ to, 0, flags
end

local function convertIn(
	lo: number,
	hi: number,
	to: number,
	signed: boolean,
	word: number?
): (number, number, number)
	local halved = not signed and hi >= SIGN
	if halved then
		-- The bit shifted out stays as a sticky one, so rounding still happens once.
		lo, hi = bor(bit32.rshift(lo, 1), bit32.lshift(hi, 31), lo % 2), bit32.rshift(hi, 1)
	end
	if to == 64 then
		local rlo, rhi, flags = fp.fromInt64(lo, hi, 64, word)
		return rlo, if halved then rhi + 0x100000 else rhi, flags
	end
	local r, flags = fp[`fromInt{to}`](lo, hi, 64, word)
	return if halved and to == 32 then r + 0x800000 else r, 0, flags
end

local function classify(n: number, lo: number, hi: number): number
	local f = FRACTION[n]
	local top = if n == 64 then hi else lo
	local shift = if n == 64 then 20 else f
	local negative = top >= 2 ^ (if n == 64 then 31 else n - 1)
	local exp = bit32.extract(top, shift, if n == 64 then 11 else n - 1 - f)
	local rest = top % 2 ^ shift
	local zero = rest == 0 and (n < 64 or lo == 0)
	if exp == 2 ^ (if n == 64 then 11 else n - 1 - f) - 1 then
		if not zero then
			return if rest >= 2 ^ (shift - 1) then 512 else 256
		end
		return if negative then 1 else 128
	elseif exp == 0 then
		if zero then
			return if negative then 8 else 16
		end
		return if negative then 4 else 32
	end
	return if negative then 2 else 64
end

-- Sign, exponent and fraction; a subnormal comes back normalized.
local function parts(n: number, lo: number, hi: number): (number, number, number)
	local f = FRACTION[n]
	local neg, exp, frac
	if n == 64 then
		neg, exp, frac = hi // SIGN, bit32.extract(hi, 20, 11), hi % 0x100000 * TWO_32 + lo
	else
		neg, exp, frac = lo // 2 ^ (n - 1), bit32.extract(lo, f, n - 1 - f), lo % 2 ^ f
	end
	if exp == 0 and frac ~= 0 then
		exp = 1
		while frac < 2 ^ f do
			frac *= 2
			exp -= 1
		end
		frac -= 2 ^ f
	end
	return neg, exp, frac
end

-- `seven` is a fraction of 7 bits. An exponent of 0 or -1 gives a subnormal.
local function assemble(n: number, neg: number, exp: number, seven: number): (number, number)
	local f = if n == 64 then 20 else FRACTION[n]
	local frac = seven * 2 ^ (f - 7)
	if exp <= 0 then
		frac = (frac + 2 ^ f) * 2 ^ (exp - 1)
		exp = 0
	end
	local top = neg * 2 ^ (if n == 64 then 31 else n - 1) + exp * 2 ^ f + frac
	return if n == 64 then 0 else top, if n == 64 then top else 0
end

local function reciprocal(n: number, lo: number, hi: number, word: number): (number, number, number)
	local class = classify(n, lo, hi)
	local f = FRACTION[n]
	local bias = 2 ^ ((if n == 64 then 11 else n - 1 - f) - 1) - 1
	local neg, exp, frac = parts(n, lo, hi)
	if class >= 256 then
		local rlo, rhi = canonical(n)
		return rlo, rhi, if class == 256 then IE else 0
	elseif class == 1 or class == 128 then
		local rlo, rhi = assemble(n, neg, 0, 0)
		return if n == 64 then 0 else neg * 2 ^ (n - 1),
			if n == 64 then neg * SIGN else rhi * 0,
			rlo * 0
	elseif class == 8 or class == 16 then
		local rlo, rhi = assemble(n, neg, 2 * bias + 1, 0)
		return rlo, rhi, ZE
	elseif exp < -1 then
		-- Too large: infinity, or the largest number if rounding goes the other way.
		local mode = word % 4
		local finite = mode == 3 or (mode == 1 and neg == 0) or (mode == 2 and neg == 1)
		if finite then
			local top = neg * 2 ^ (if n == 64 then 31 else n - 1)
			local size = (2 * bias + 1) * 2 ^ (if n == 64 then 20 else f) - 1
			return if n == 64 then MAX else top + size, if n == 64 then top + size else 0, OE + PE
		end
		local rlo, rhi = assemble(n, neg, 2 * bias + 1, 0)
		return rlo, rhi, OE + PE
	end
	local index = frac // 2 ^ (f - 7)
	local seven = math.round(128 * (2 / (1 + (index + 0.5) / 128) - 1))
	local rlo, rhi = assemble(n, neg, 2 * bias - 1 - exp, seven)
	return rlo, rhi, 0
end

local function reciprocalRoot(n: number, lo: number, hi: number): (number, number, number)
	local class = classify(n, lo, hi)
	local f = FRACTION[n]
	local bias = 2 ^ ((if n == 64 then 11 else n - 1 - f) - 1) - 1
	local neg, exp, frac = parts(n, lo, hi)
	if class == 8 or class == 16 then
		local rlo, rhi = assemble(n, neg, 2 * bias + 1, 0)
		return rlo, rhi, ZE
	elseif class == 128 then
		return 0, 0, 0
	elseif neg == 1 or class >= 256 then
		local rlo, rhi = canonical(n)
		return rlo, rhi, if class == 512 then 0 else IE
	end
	local even = exp % 2 == 0
	local x = (1 + (frac // 2 ^ (f - 6) + 0.5) / 64) * (if even then 2 else 1)
	local seven = math.round(128 * (2 / math.sqrt(x) - 1))
	local rlo, rhi = assemble(n, 0, (3 * bias - 1 - exp) // 2, seven)
	return rlo, rhi, 0
end

local function root(n: number, lo: number, hi: number, word: number?): (number, number, number)
	if n == 64 then
		return fp.sqrt64(lo, hi, word)
	end
	local r, flags = fp[`sqrt{n}`](lo, word)
	return r, 0, flags
end

local function narrowed(
	n: number,
	lo: number,
	hi: number,
	word: number?,
	odd: boolean
): (number, number, number)
	local r, flags
	local with = if odd then ODD else word
	if n == 64 then
		r, flags = fp.narrow64(lo, hi, with)
	else
		r, flags = fp.halve32(lo, with)
	end
	if odd and flags >= PE and r % 2 == 0 then
		r += 1
	end
	return r, 0, flags
end

local function fused(
	n: number,
	al: number,
	ah: number,
	bl: number,
	bh: number,
	cl: number,
	ch: number,
	negate: number,
	word: number?
): (number, number, number)
	if n == 64 then
		return fp.fma64(al, ah, bl, bh, cl, ch, negate, word)
	end
	local r, flags = fp[`fma{n}`](al, bl, cl, negate, word)
	return r, 0, flags
end

--- Adds the instructions to a unit's methods.
local function install(unit: { [string]: any }, r: File)
	local group, pair, put, on, masked = r.group, r.pair, r.put, r.on, r.masked
	local apart = r.apart
	local file = r.file

	local function width(n: number, least: number)
		if n < least or n > 64 then
			error(`lasm: illegal vector instruction: no {n}-bit floats`, 0)
		end
	end

	-- A scalar operand, which is a NaN unless the register is boxed for its width.
	local function boxed(n: number, lo: number, hi: number, nan: number?): (number, number)
		if n == 64 then
			return lo, hi
		elseif hi ~= MAX or (n == 16 and lo < 0xFFFF0000) then
			if nan then
				return nan, 0
			end
			return canonical(n)
		end
		return if n == 16 then lo % 65536 else lo, 0
	end

	-- `f` reads elements of `from` bits and gives ones of `to` bits, counted in SEW.
	local function unary(
		from: number,
		to: number,
		least: number,
		f: (number, number, number, number, number?) -> (number, number, number)
	)
		return function(vd: number, vs2: number, vm: number, word: number?): number
			local n = r.sew()
			local a, d = group(vs2, from * n), group(vd, to * n)
			width(math.max(from, to) * n, least)
			masked(vd, vm)
			apart(vd, to * n, vs2, from * n)
			local raised = 0
			for i = r.start(), r.vl() - 1 do
				if vm == 1 or on(i) then
					local lo, hi = pair(from * n, a, i, false)
					local rlo, rhi, flags = f(from * n, lo, hi, to * n, word)
					raised = bor(raised, flags)
					put(to * n, d, i, rlo, rhi)
				end
			end
			return raised
		end
	end

	-- `wideA` says `vs2` has elements of the result's width already.
	local function binary(op: string, scalar: boolean, wide: boolean, wideA: boolean)
		local f, plain = BINARY[op], PLAIN[op]
		local function apply(
			vd: number,
			vs2: number,
			src: number,
			xl: number,
			xh: number,
			vm: number,
			word: number?
		): number
			local n = r.sew()
			local m = if wide then 2 * n else n
			width(n, 16)
			width(m, 16)
			local na = if wideA then m else n
			local a, d = group(vs2, na), group(vd, m)
			local b = if scalar then 0 else group(src, n)
			masked(vd, vm)
			apart(vd, m, vs2, na)
			if scalar then
				xl, xh = boxed(n, xl, xh)
			else
				apart(vd, m, src, n)
			end
			local vl = r.vl()
			if plain and not word and n > 16 then
				local nan = isNan(n, xl, xh)
				local x = if nan then 0 / 0 else double(n, xl, xh)
				for i = r.start(), vl - 1 do
					if vm == 1 or on(i) then
						local p = if na == 32
							then buffer.readf32(file, a + 4 * i)
							else buffer.readf64(file, a + 8 * i)
						local q = x
						if not scalar then
							q = if n == 32
								then buffer.readf32(file, b + 4 * i)
								else buffer.readf64(file, b + 8 * i)
						end
						local s = plain(p, q)
						if s ~= s then
							put(m, d, i, canonical(m))
						elseif m == 32 then
							buffer.writef32(file, d + 4 * i, s)
						else
							buffer.writef64(file, d + 8 * i, s)
						end
					end
				end
				return 0
			end
			local raised, fx = 0, 0
			if scalar and wide then
				xl, xh, fx = widen(n, xl, word)
			end
			for i = r.start(), vl - 1 do
				if vm == 1 or on(i) then
					local al, ah = pair(na, a, i, false)
					local bl, bh = xl, xh
					local fa, fb = 0, fx
					if not scalar then
						bl, bh = pair(n, b, i, false)
						if wide then
							bl, bh, fb = widen(n, bl, word)
						end
					end
					if wide and not wideA then
						al, ah, fa = widen(n, al, word)
					end
					local lo, hi, flags = f(m, al, ah, bl, bh, word)
					raised = bor(raised, flags, bothFlags(fa, fb))
					put(m, d, i, lo, hi)
				end
			end
			return raised
		end
		if scalar then
			return function(
					vd: number,
					vs2: number,
					xl: number,
					xh: number,
					vm: number,
					w: number?
				)
					return apply(vd, vs2, 0, xl, xh, vm, w)
				end :: any
		end
		return function(vd: number, vs2: number, vs1: number, vm: number, w: number?)
			return apply(vd, vs2, vs1, 0, 0, vm, w)
		end :: any
	end

	local function ternary(name: string, scalar: boolean)
		local t = TERNARY[name]
		local brain = name == "vfwmaccbf16"
		local function up(n: number, x: number, word: number?): (number, number, number)
			if brain then
				local w, flags = brainWiden(x, word)
				return w, 0, flags
			end
			return widen(n, x, word)
		end
		local function apply(
			vd: number,
			vs2: number,
			src: number,
			xl: number,
			xh: number,
			vm: number,
			word: number?
		): number
			local n = r.sew()
			local m = if t.wide then 2 * n else n
			width(n, 16)
			width(m, 16)
			local a, d = group(vs2, n), group(vd, m)
			local b = if scalar then 0 else group(src, n)
			masked(vd, vm)
			apart(vd, m, vs2, n)
			if not scalar then
				apart(vd, m, src, n)
			end
			local raised, fx = 0, 0
			if scalar then
				xl, xh = boxed(n, xl, xh, if brain then 0x7FC0 else nil)
				if t.wide then
					xl, xh, fx = up(n, xl, word)
				end
			end
			for i = r.start(), r.vl() - 1 do
				if vm == 1 or on(i) then
					local al, ah = pair(n, a, i, false)
					local bl, bh = xl, xh
					local fa, fb = 0, fx
					if not scalar then
						bl, bh = pair(n, b, i, false)
						if t.wide then
							bl, bh, fb = up(n, bl, word)
						end
					end
					if t.wide then
						al, ah, fa = up(n, al, word)
					end
					local cl, ch = pair(m, d, i, false)
					if not t.onto then
						al, ah, cl, ch = cl, ch, al, ah
					end
					local lo, hi, flags = fused(m, al, ah, bl, bh, cl, ch, t.negate, word)
					raised = bor(raised, flags, fa, fb)
					put(m, d, i, lo, hi)
				end
			end
			return raised
		end
		if scalar then
			return function(
					vd: number,
					vs2: number,
					xl: number,
					xh: number,
					vm: number,
					w: number?
				)
					return apply(vd, vs2, 0, xl, xh, vm, w)
				end :: any
		end
		return function(vd: number, vs2: number, vs1: number, vm: number, w: number?)
			return apply(vd, vs2, vs1, 0, 0, vm, w)
		end :: any
	end

	local function tested(name: string, scalar: boolean)
		local holds = TESTS[name]
		local extra = if name == "feq" or name == "fne" then 0 else SIGNALING
		local function apply(
			vd: number,
			vs2: number,
			src: number,
			xl: number,
			xh: number,
			vm: number
		): number
			local n = r.sew()
			width(n, 16)
			local a, b = group(vs2, n), if scalar then 0 else group(src, n)
			apart(vd, 1, vs2, n)
			if scalar then
				xl, xh = boxed(n, xl, xh)
			else
				apart(vd, 1, src, n)
			end
			local raised = 0
			for i = r.start(), r.vl() - 1 do
				if vm == 1 or on(i) then
					local al, ah = pair(n, a, i, false)
					local bl, bh = xl, xh
					if not scalar then
						bl, bh = pair(n, b, i, false)
					end
					local order, flags = compare(n, al, ah, bl, bh, extra)
					raised = bor(raised, flags)
					r.setBit(vd * r.bytes, i, holds(order))
				end
			end
			return raised
		end
		if scalar then
			return function(vd: number, vs2: number, xl: number, xh: number, vm: number)
				return apply(vd, vs2, 0, xl, xh, vm)
			end :: any
		end
		return function(vd: number, vs2: number, vs1: number, vm: number)
			return apply(vd, vs2, vs1, 0, 0, vm)
		end :: any
	end

	local function reduction(op: string, wide: boolean)
		local f = BINARY[op]
		return function(vd: number, vs2: number, vs1: number, vm: number, word: number?): number
			local n = r.sew()
			local m = if wide then 2 * n else n
			width(n, 16)
			width(m, 16)
			local a = group(vs2, n)
			r.fromFirst()
			local vl = r.vl()
			if vl == 0 then
				return 0
			end
			local lo, hi = pair(m, vs1 * r.bytes, 0, false)
			local raised = 0
			for i = 0, vl - 1 do
				if vm == 1 or on(i) then
					local bl, bh = pair(n, a, i, false)
					local fb = 0
					if wide then
						bl, bh, fb = widen(n, bl, word)
					end
					local flags
					lo, hi, flags = f(m, lo, hi, bl, bh, word)
					raised = bor(raised, flags, fb)
				end
			end
			put(m, vd * r.bytes, 0, lo, hi)
			return raised
		end
	end

	local function out(signed: boolean, zero: boolean)
		return function(from: number, lo: number, hi: number, to: number, word: number?)
			return convertOut(from, lo, hi, to, signed, if zero then 3 else word or 0)
		end
	end
	local function into(signed: boolean)
		return function(from: number, lo: number, hi: number, to: number, word: number?)
			if from < 64 and signed and lo >= 2 ^ (from - 1) then
				lo, hi = lo + TWO_32 - 2 ^ from, MAX
			end
			return convertIn(lo, hi, to, signed, word)
		end
	end
	for _, shape in
		{
			{ name = "vfcvt", form = "v", from = 1, to = 1 },
			{ name = "vfwcvt", form = "v", from = 1, to = 2 },
			{ name = "vfncvt", form = "w", from = 2, to = 1 },
		}
	do
		local name, form, from, to = shape.name, shape.form, shape.from, shape.to
		for kind, signed in { x = true, xu = false } :: { [string]: boolean } do
			-- Narrowing a float to 8 bits is fine; the float side sets the least width.
			unit[`{name}_{kind}_f_{form}`] = unary(from, to, 16, out(signed, false))
			unit[`{name}_rtz_{kind}_f_{form}`] = unary(from, to, 16, out(signed, true))
			unit[`{name}_f_{kind}_{form}`] = unary(from, to, 16, into(signed))
		end
	end
	unit.vfwcvt_f_f_v = unary(1, 2, 32, function(n, lo, _, _, word)
		return widen(n, lo, word)
	end)
	unit.vfncvt_f_f_w = unary(2, 1, 32, function(n, lo, hi, _, word)
		return narrowed(n, lo, hi, word, false)
	end)
	unit.vfncvt_rod_f_f_w = unary(2, 1, 32, function(n, lo, hi, _, word)
		return narrowed(n, lo, hi, word, true)
	end)
	unit.vfwcvtbf16_f_f_v = unary(1, 2, 32, function(_, lo, _, _, word)
		local w, flags = brainWiden(lo, word)
		return w, 0, flags
	end)
	unit.vfncvtbf16_f_f_w = unary(2, 1, 32, function(_, lo, _, _, word)
		local w, flags = fp.brain32(lo, word)
		return w, 0, flags
	end)
	unit.vfsqrt_v = unary(1, 1, 16, function(n, lo, hi, _, word)
		return root(n, lo, hi, word)
	end)
	unit.vfrec7_v = unary(1, 1, 16, function(n, lo, hi, _, word)
		return reciprocal(n, lo, hi, word or 0)
	end)
	unit.vfrsqrt7_v = unary(1, 1, 16, function(n, lo, hi)
		return reciprocalRoot(n, lo, hi)
	end)
	unit.vfclass_v = unary(1, 1, 16, function(n, lo, hi)
		return classify(n, lo, hi), 0, 0
	end)

	for op in BINARY do
		unit[`vf{op}_vv`] = binary(op, false, false, false)
		unit[`vf{op}_vf`] = binary(op, true, false, false)
	end
	for _, op in { "add", "sub", "mul" } do
		unit[`vfw{op}_vv`] = binary(op, false, true, false)
		unit[`vfw{op}_vf`] = binary(op, true, true, false)
		unit[`vfw{op}_wv`] = binary(op, false, true, true)
		unit[`vfw{op}_wf`] = binary(op, true, true, true)
	end
	for name in TERNARY do
		unit[`{name}_vv`] = ternary(name, false)
		unit[`{name}_vf`] = ternary(name, true)
	end
	for name in TESTS do
		unit[`vm{name}_vv`] = tested(name, false)
		unit[`vm{name}_vf`] = tested(name, true)
	end
	for name, op in { osum = "add", usum = "add", min = "min", max = "max" } :: { [string]: string } do
		unit[`vfred{name}_vs`] = reduction(op, false)
		unit[`vfwred{name}_vs`] = reduction(op, true)
	end

	function unit.vfslide1up_vf(vd: number, vs2: number, lo: number, hi: number, vm: number)
		lo, hi = boxed(r.sew(), lo, hi)
		r.slideOne(vd, vs2, lo, hi, true, vm)
	end
	function unit.vfslide1down_vf(vd: number, vs2: number, lo: number, hi: number, vm: number)
		lo, hi = boxed(r.sew(), lo, hi)
		r.slideOne(vd, vs2, lo, hi, false, vm)
	end
	function unit.vfmerge_vfm(vd: number, vs2: number, lo: number, hi: number)
		lo, hi = boxed(r.sew(), lo, hi)
		r.merge(vd, vs2, lo, hi, false)
	end
	function unit.vfmv_v_f(vd: number, lo: number, hi: number)
		lo, hi = boxed(r.sew(), lo, hi)
		r.merge(vd, 0, lo, hi, true)
	end
	function unit.vfmv_s_f(vd: number, lo: number, hi: number)
		local n = r.sew()
		group(0, n)
		if r.start() < r.vl() then
			put(n, vd * r.bytes, 0, boxed(n, lo, hi))
		end
	end
	function unit.vfmv_f_s(vs2: number): (number, number)
		local n = r.sew()
		group(0, n)
		local lo, hi = pair(n, vs2 * r.bytes, 0, false)
		return if n == 16 then lo + 0xFFFF0000 else lo, if n == 64 then hi else MAX
	end
end

return { install = install }
