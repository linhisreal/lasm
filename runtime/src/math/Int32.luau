--!strict
const TWO_32 = 4294967296
const SIGN = 0x80000000

export function signed(x: number): number
	return if x >= SIGN then x - TWO_32 else x
end

export function mul(a: number, b: number): number
	-- Products of 32-bit values pass 2^53, so this multiplies 16-bit halves.
	const aLow, aHigh = a % 65536, a // 65536
	return (aLow * b + ((aHigh * b) % 65536) * 65536) % TWO_32
end

export function mulhu(a: number, b: number): number
	const a0, a1 = a % 65536, a // 65536
	const b0, b1 = b % 65536, b // 65536
	const middle = a0 * b1 + a1 * b0 + (a0 * b0) // 65536
	return (a1 * b1 + middle // 65536) % TWO_32
end

export function mulh(a: number, b: number): number
	local high = mulhu(a, b)
	if a >= SIGN then
		high -= b
	end
	if b >= SIGN then
		high -= a
	end
	return high % TWO_32
end

export function mulhsu(a: number, b: number): number
	local high = mulhu(a, b)
	if a >= SIGN then
		high -= b
	end
	return high % TWO_32
end

const function divmod(a: number, b: number): (number, number)
	-- Float division can land one off for large operands, which the remainder shows.
	local q = a // b
	local r = a - q * b
	if r < 0 then
		q -= 1
		r += b
	elseif r >= b then
		q += 1
		r -= b
	end
	return q, r
end

export function divu(a: number, b: number): number
	if b == 0 then
		return 0xFFFFFFFF
	end
	return (divmod(a, b))
end

export function remu(a: number, b: number): number
	if b == 0 then
		return a
	end
	const _, r = divmod(a, b)
	return r
end

export function div(a: number, b: number): number
	-- RISC-V doesn't trap: x / 0 is all ones, INT_MIN / -1 is INT_MIN remainder 0.
	if b == 0 then
		return 0xFFFFFFFF
	end
	const sa, sb = signed(a), signed(b)
	if sa == -SIGN and sb == -1 then
		return a
	end
	local q = divmod(math.abs(sa), math.abs(sb))
	if (sa < 0) ~= (sb < 0) then
		q = -q
	end
	return q % TWO_32
end

export function rem(a: number, b: number): number
	if b == 0 then
		return a
	end
	const sa, sb = signed(a), signed(b)
	if sa == -SIGN and sb == -1 then
		return 0
	end
	local _, r = divmod(math.abs(sa), math.abs(sb))
	if sa < 0 then
		r = -r
	end
	return r % TWO_32
end
