--!strict
local ExtendedMath = require("./ExtendedMath")
local Numbers = require("./ExtendedNumbers")

-- What the functions below need of the register stack and the status word.
export type Unit = {
	raise: (flags: number) -> (),
	condition: (mask: number, bits: number) -> (),
	has: (mask: number) -> boolean,
	empty: (i: number) -> boolean,
	-- The top register as it is, empty or not.
	peek: () -> (number, number, number, number),
	read: (i: number) -> (number, number, number, number),
	write: (i: number, s: number, e: number, h: number, l: number) -> (),
	push: (s: number, e: number, h: number, l: number) -> (),
	pack: (
		s: number,
		e: number,
		h: number,
		l: number,
		x: number,
		full: boolean?
	) -> (number, number, number, number),
	invalid: () -> (number, number, number, number),
	indefinite: () -> (number, number, number, number),
	-- The NaN that an operation on these two gives.
	pick: (
		sa: number,
		ea: number,
		ha: number,
		la: number,
		sb: number,
		eb: number,
		hb: number,
		lb: number
	) -> (number, number, number, number),
	-- Rounds st(0) to a whole number, or gives nil past 64 bits; sets no flags.
	whole: (truncate: boolean) -> (number, number?, number, boolean, boolean),
	rounded: (inexact: boolean, wentUp: boolean) -> (),
}

local TWO_32 = 4294967296
local TOP, BIAS = Numbers.TOP, Numbers.BIAS
local ZERO, NORMAL, DENORMAL = Numbers.ZERO, Numbers.NORMAL, Numbers.DENORMAL
local INFINITE, NAN, INVALID = Numbers.INFINITE, Numbers.NAN, Numbers.INVALID
local fromInt, jam, kind, left = Numbers.fromInt, Numbers.jam, Numbers.kind, Numbers.left
local less, normal, reduce, root = Numbers.less, Numbers.normal, Numbers.reduce, Numbers.root
local times = Numbers.times
local DE, ZE, PE = 2, 4, 32
local C0, C1, C2, C3 = 0x100, 0x200, 0x400, 0x4000

local ExtendedFunctions = {}

local function double(h: number, l: number): (number, number)
	l *= 2
	return h * 2 + l // TWO_32, l % TWO_32
end

function ExtendedFunctions.install(self: any, unit: Unit)
	local raise, condition, invalid = unit.raise, unit.condition, unit.invalid
	local read, write, push, pack = unit.read, unit.write, unit.push, unit.pack
	local whole, rounded = unit.whole, unit.rounded

	local function operand(i: number): (number?, number, number, number, number)
		-- Nil once a special value has been dealt with.
		local missing = unit.empty(i)
		local s, e, h, l = read(i)
		if missing then
			write(0, unit.indefinite())
			return nil, 0, 0, 0, 0
		end
		local class = kind(e, h, l)
		if class == INVALID then
			write(0, invalid())
			return nil, 0, 0, 0, 0
		elseif class == NAN then
			write(0, unit.pick(s, e, h, l, 0, 0, 0, 0))
			return nil, 0, 0, 0, 0
		end
		condition(C1, 0)
		return class, s, e, h, l
	end

	function self.sqrt()
		local class, s, e, h, l = operand(0)
		if not class or class == ZERO then
			return
		elseif s == 1 then
			write(0, invalid())
			return
		elseif class == INFINITE then
			return
		elseif class == DENORMAL then
			raise(DE)
		end
		e, h, l = normal(e, h, l)
		local power, x = e - BIAS, 0
		if power % 2 == 0 then
			h, l, x = jam(h, l, 0, 1)
		else
			power -= 1
		end
		h, l, x = root(h, l, x)
		write(0, pack(0, power / 2 + BIAS, h, l, x))
	end

	function self.integral()
		local class, s, e, h, l = operand(0)
		if not class or class == ZERO or class == INFINITE then
			return
		elseif class == DENORMAL then
			raise(DE)
		end
		if e >= BIAS + 63 then
			return
		end
		local _, high, low, inexact, wentUp = whole(false)
		rounded(inexact, wentUp)
		if high == 0 and low == 0 then
			write(0, s, 0, 0, 0)
			return
		end
		e, h, l = normal(BIAS + 63, high :: number, low)
		write(0, s, e, h, l)
	end

	local function settle(s: number, a: number, b: number, e: number, partial: boolean?)
		local _, n = math.frexp(a)
		local scale = 2 ^ (32 - n)
		a *= scale
		b *= scale * TWO_32
		local h = a // 1
		local below = b // 1
		local l = (a - h) * TWO_32 + below
		local x = (b - below) * TWO_32 // 1
		h += l // TWO_32
		l %= TWO_32
		if h < TOP then
			h, l, x = left(h, l, x, 1)
			n -= 1
		elseif h >= TWO_32 then
			h, l, x = TOP, 0, 0
			n += 1
		end
		if x % 2 == 0 then
			x += 1
		end
		return pack(s, e + n - 1 + BIAS, h, l, x, not partial)
	end

	local function angle(): (number?, number, number, number, number)
		-- Too large an operand is left alone, which C2 says.
		condition(C2, 0)
		local class, s, e, h, l = operand(0)
		if class == INFINITE then
			write(0, invalid())
			return nil, 0, 0, 0, 0
		elseif class == NORMAL and e >= BIAS + 63 then
			condition(C2, C2)
			return nil, 0, 0, 0, 0
		elseif class == DENORMAL then
			raise(DE)
		end
		if class and class ~= ZERO then
			e, h, l = normal(e, h, l)
		end
		return class, s, e - BIAS, h, l
	end

	local function sign(s: number, flip: boolean): number
		return if flip then 1 - s else s
	end

	function self.sin()
		local class, s, e, h, l = angle()
		if class and class ~= ZERO then
			local flip, a, b, scale = ExtendedMath.sincos(h, l, e)
			write(0, settle(sign(s, flip), a, b, scale))
		end
	end

	function self.cos()
		local class, _, e, h, l = angle()
		if class == ZERO then
			write(0, 0, BIAS, TOP, 0)
		elseif class then
			local _, _, _, _, flip, a, b, scale = ExtendedMath.sincos(h, l, e)
			write(0, settle(sign(0, flip), a, b, scale))
		end
	end

	local function again(one: boolean)
		-- What a second result pushes when the first is a NaN, or 1 for the tangent.
		if not unit.has(C2) then
			local s, e, h, l = unit.peek()
			if one and kind(e, h, l) ~= NAN then
				push(0, BIAS, TOP, 0)
			else
				push(s, e, h, l)
			end
		end
	end

	function self.sincos()
		local class, s, e, h, l = angle()
		if not class then
			again(false)
		elseif class == ZERO then
			push(0, BIAS, TOP, 0)
		else
			local sf, sa, sb, se, cf, ca, cb, ce = ExtendedMath.sincos(h, l, e)
			write(0, settle(sign(s, sf), sa, sb, se))
			push(settle(sign(0, cf), ca, cb, ce))
		end
	end

	function self.tan()
		local class, s, e, h, l = angle()
		if class and class ~= ZERO then
			local flip, a, b, scale = ExtendedMath.tan(h, l, e)
			write(0, settle(sign(s, flip), a, b, scale))
		end
		again(true)
	end

	local function pair(pops: boolean): (
		number?,
		number,
		number,
		number,
		number,
		number,
		number,
		number,
		number,
		number
	)
		-- Gives classes, then st(1) and st(0), or nil once a NaN or a missing one has been dealt with.
		local missing = unit.empty(0) or unit.empty(1)
		local sy, ey, hy, ly = read(1)
		local sx, ex, hx, lx = read(0)
		local y, x = kind(ey, hy, ly), kind(ex, hx, lx)
		if missing or y >= NAN or x >= NAN then
			if pops then
				self.pop()
			end
			if missing then
				write(0, unit.indefinite())
			elseif y == INVALID or x == INVALID then
				write(0, invalid())
			else
				write(0, unit.pick(sx, ex, hx, lx, sy, ey, hy, ly))
			end
			return nil, 0, 0, 0, 0, 0, 0, 0, 0, 0
		end
		condition(C1, 0)
		return y, x, sy, ey, hy, ly, sx, ex, hx, lx
	end

	local function finish(s: number, e: number, h: number, l: number)
		self.pop()
		write(0, s, e, h, l)
	end

	function self.atan()
		local y, x, sy, ey, hy, ly, sx, ex, hx, lx = pair(true)
		if not y then
			return
		end
		if y == DENORMAL or x == DENORMAL then
			raise(DE)
		end
		if y == ZERO or (x == INFINITE and y ~= INFINITE) then
			if sx == 0 then
				finish(sy, 0, 0, 0)
			else
				finish(settle(sy, ExtendedMath.quarters(4)))
			end
		elseif y == INFINITE or x == ZERO then
			local n = if x ~= INFINITE then 2 elseif sx == 0 then 1 else 3
			finish(settle(sy, ExtendedMath.quarters(n)))
		else
			ey, hy, ly = normal(ey, hy, ly)
			ex, hx, lx = normal(ex, hx, lx)
			-- A quotient of equal mantissas is exact, and so is its tiny angle.
			local a, b, e = ExtendedMath.atan(hy, ly, ey, hx, lx, ex, sx == 1)
			finish(settle(sy, a, b, e))
		end
	end

	function self.log2()
		local y, x, sy, ey, hy, ly, sx, ex, hx, lx = pair(true)
		if not y then
			return
		end
		if sx == 1 and x ~= ZERO then
			finish(invalid())
			return
		elseif x == ZERO then
			if y == ZERO then
				finish(invalid())
			elseif y == INFINITE then
				finish(1 - sy, 0x7FFF, TOP, 0)
			else
				raise(ZE)
				finish(1 - sy, 0x7FFF, TOP, 0)
			end
			return
		end
		local one = x == NORMAL and ex == BIAS and hx == TOP and lx == 0
		if (one and y == INFINITE) or (x == INFINITE and y == ZERO) then
			finish(invalid())
			return
		end
		if y == DENORMAL or x == DENORMAL then
			raise(DE)
		end
		local below = ex < BIAS
		if y == INFINITE or x == INFINITE then
			finish(if below then 1 - sy else sy, 0x7FFF, TOP, 0)
			return
		elseif y == ZERO or one then
			finish(if below then 1 - sy else sy, 0, 0, 0)
			return
		end
		ex, hx, lx = normal(ex, hx, lx)
		ey, hy, ly = normal(ey, hy, ly)
		if hx == TOP and lx == 0 then
			-- A power of two has an exact logarithm.
			local s, e, h, l = fromInt((ex - BIAS) % TWO_32, if below then 0xFFFFFFFF else 0)
			local re, rh, rl, rx = times(e, h, l, ey, hy, ly)
			-- The processor reports it as inexact all the same.
			finish(pack(if s == sy then 0 else 1, re, rh, rl, bit32.bor(rx, 1), true))
			return
		end
		local a, b = ExtendedMath.log2(hx, lx, ex - BIAS, hy, ly)
		if a < 0 then
			a, b, sy = -a, -b, 1 - sy
		end
		finish(settle(sy, a, b, ey - BIAS))
	end

	function self.log2p1()
		local y, x, sy, ey, hy, ly, sx, ex, hx, lx = pair(true)
		if not y then
			return
		end
		if (x == ZERO and y == INFINITE) or (x == INFINITE and (y == ZERO or sx == 1)) then
			finish(invalid())
			return
		end
		if y == DENORMAL or x == DENORMAL then
			raise(DE)
		end
		local s = if sx == sy then 0 else 1
		if y == INFINITE or x == INFINITE then
			finish(s, 0x7FFF, TOP, 0)
			return
		elseif y == ZERO or x == ZERO then
			finish(s, 0, 0, 0)
			return
		end
		ex, hx, lx = normal(ex, hx, lx)
		ey, hy, ly = normal(ey, hy, ly)
		if ex >= BIAS then
			-- Past the range the processor promises anything for.
			if sx == 1 then
				raise(PE)
				finish(sx, ex, hx, lx)
				return
			end
			local re, rh, rl = hx, hx, lx
			local moved = ex - BIAS
			local oh, ol, ox = jam(TOP, 0, 0, moved)
			rl += ol
			rh += oh + rl // TWO_32
			rl %= TWO_32
			re = moved
			if rh >= TWO_32 then
				rh, rl, ox = jam(rh, rl, ox, 1)
				re += 1
			end
			local a, b = ExtendedMath.log2(rh, rl, re, hy, ly)
			finish(settle(s, a, b, ey - BIAS))
			return
		end
		local a, b = ExtendedMath.log2p1(sx == 1, hx, lx, ex - BIAS, hy, ly)
		finish(settle(s, a, b, ey - BIAS + ex - BIAS))
	end

	function self.exp2m1()
		local class, s, e, h, l = operand(0)
		if not class or class == ZERO then
			return
		elseif class == INFINITE then
			if s == 1 then
				write(0, 1, BIAS, TOP, 0)
			end
			return
		elseif class == DENORMAL then
			raise(DE)
		end
		e, h, l = normal(e, h, l)
		if e == BIAS and h == TOP and l == 0 then
			raise(PE)
			write(0, s, BIAS - s, TOP, 0)
			return
		elseif e >= BIAS then
			-- Out of range, which leaves the operand as it was.
			raise(PE)
			return
		end
		local a, b = ExtendedMath.exp2m1(s == 1, h, l, e - BIAS)
		write(0, settle(s, a, b, e - BIAS))
	end

	function self.scale()
		local b, a, sb, eb, hb, _, sa, ea, ha, la = pair(false)
		if not b then
			return
		end
		if b == INFINITE then
			if (a == INFINITE and sb == 1) or (a == ZERO and sb == 0) then
				write(0, invalid())
			else
				if a == DENORMAL then
					raise(DE)
				end
				write(0, sa, if sb == 0 then 0x7FFF else 0, if sb == 0 then TOP else 0, 0)
			end
			return
		end
		if a == DENORMAL or b == DENORMAL then
			raise(DE)
		end
		if a == ZERO or a == INFINITE then
			return
		end
		local by = 0
		if b == NORMAL and eb >= BIAS then
			by = if eb >= BIAS + 17 then 0x20000 else hb // 2 ^ (31 - (eb - BIAS))
		end
		ea, ha, la = normal(ea, ha, la)
		write(0, pack(sa, ea + (if sb == 1 then -by else by), ha, la, 0, true))
	end

	function self.extract()
		local class, s, e, h, l = operand(0)
		if not class then
			push(unit.peek())
			return
		elseif class == INFINITE then
			write(0, 0, 0x7FFF, TOP, 0)
			push(s, 0x7FFF, TOP, 0)
			return
		elseif class == ZERO then
			raise(ZE)
			write(0, 1, 0x7FFF, TOP, 0)
			push(s, 0, 0, 0)
			return
		elseif class == DENORMAL then
			raise(DE)
		end
		e, h, l = normal(e, h, l)
		local power = e - BIAS
		write(0, fromInt(power % TWO_32, if power < 0 then 0xFFFFFFFF else 0))
		push(s, BIAS, h, l)
	end

	local function nearer(
		gap: number,
		ha: number,
		la: number,
		hb: number,
		lb: number,
		odd: boolean
	): (boolean, number, number)
		-- Whether the quotient goes up to the nearest whole number, and what is left then.
		local th, tl = ha, la
		if gap >= 0 then
			th, tl = double(ha, la)
		end
		if not less(hb, lb, th, tl) and not (th == hb and tl == lb and odd) then
			return false, ha, la
		end
		if gap < 0 then
			hb, lb = double(hb, lb)
		end
		local h, l = hb - ha, lb - la
		if l < 0 then
			l += TWO_32
			h -= 1
		end
		return true, h, l
	end

	local function remainder(nearest: boolean)
		-- At most 63 bits of quotient in one go.
		if not unit.empty(0) and not unit.empty(1) then
			condition(C0 + C1 + C2 + C3, 0)
		end
		local b, a, _, eb, hb, lb, sa, ea, ha, la = pair(false)
		if not b then
			return
		elseif a == INFINITE or b == ZERO then
			write(0, invalid())
			return
		end
		if a == DENORMAL or b == DENORMAL then
			raise(DE)
		end
		if a == ZERO or b == INFINITE then
			write(0, sa, if a == DENORMAL and ha >= TOP then 1 else ea, ha, la)
			return
		end
		ea, ha, la = normal(ea, ha, la)
		eb, hb, lb = normal(eb, hb, lb)
		local gap = ea - eb
		local steps = gap
		if gap >= 64 then
			steps = gap % 32 + 32
			condition(C2, C2)
		end
		local q = 0
		if gap >= 0 then
			ha, la, q = reduce(ha, la, hb, lb, steps)
			ea -= steps
		end
		if gap < 64 then
			if nearest and gap >= -1 then
				local up
				up, ha, la = nearer(gap, ha, la, hb, lb, q % 2 == 1)
				if up then
					sa = 1 - sa
					q = (q + 1) % 8
				end
			end
			condition(
				C0 + C1 + C3,
				(if q >= 4 then C0 else 0)
					+ (if q // 2 % 2 == 1 then C3 else 0)
					+ (if q % 2 == 1 then C1 else 0)
			)
		end
		if ha == 0 and la == 0 then
			write(0, sa, 0, 0, 0)
			return
		end
		local kept = if unit.has(C1) then C1 else 0
		local n = if ha ~= 0 then bit32.countlz(ha) else 32 + bit32.countlz(la)
		ha, la = left(ha, la, 0, n)
		write(0, pack(sa, ea - n, ha, la, 0, true))
		condition(C1, kept)
	end

	function self.prem()
		remainder(false)
	end

	function self.prem1()
		remainder(true)
	end
end

return ExtendedFunctions
