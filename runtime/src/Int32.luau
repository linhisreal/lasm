--!strict
local TWO_32 = 4294967296
local TWO_31 = 2147483648

local Int32 = {}

function Int32.signed(x: number): number
	return if x >= TWO_31 then x - TWO_32 else x
end

-- Products of two 32-bit values go past 2^53, where doubles stop being exact,
-- so everything below multiplies 16-bit halves instead.
function Int32.mul(a: number, b: number): number
	local aLow, aHigh = a % 65536, a // 65536
	return (aLow * b + ((aHigh * b) % 65536) * 65536) % TWO_32
end

function Int32.mulhu(a: number, b: number): number
	local a0, a1 = a % 65536, a // 65536
	local b0, b1 = b % 65536, b // 65536
	local middle = a0 * b1 + a1 * b0 + (a0 * b0) // 65536
	return (a1 * b1 + middle // 65536) % TWO_32
end

function Int32.mulh(a: number, b: number): number
	local high = Int32.mulhu(a, b)
	if a >= TWO_31 then
		high -= b
	end
	if b >= TWO_31 then
		high -= a
	end
	return high % TWO_32
end

function Int32.mulhsu(a: number, b: number): number
	local high = Int32.mulhu(a, b)
	if a >= TWO_31 then
		high -= b
	end
	return high % TWO_32
end

-- Float division can land one off for large operands, so fix the quotient up from the remainder.
local function divmod(a: number, b: number): (number, number)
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

function Int32.divu(a: number, b: number): number
	if b == 0 then
		return 0xFFFFFFFF
	end
	return (divmod(a, b))
end

function Int32.remu(a: number, b: number): number
	if b == 0 then
		return a
	end
	local _, r = divmod(a, b)
	return r
end

-- RISC-V defines these edge cases instead of trapping: divide by zero gives all ones,
-- and INT_MIN / -1 overflows back to INT_MIN with remainder 0.
function Int32.div(a: number, b: number): number
	if b == 0 then
		return 0xFFFFFFFF
	end
	local sa, sb = Int32.signed(a), Int32.signed(b)
	if sa == -TWO_31 and sb == -1 then
		return a
	end
	local q = divmod(math.abs(sa), math.abs(sb))
	if (sa < 0) ~= (sb < 0) then
		q = -q
	end
	return q % TWO_32
end

function Int32.rem(a: number, b: number): number
	if b == 0 then
		return a
	end
	local sa, sb = Int32.signed(a), Int32.signed(b)
	if sa == -TWO_31 and sb == -1 then
		return 0
	end
	local _, r = divmod(math.abs(sa), math.abs(sb))
	if sa < 0 then
		r = -r
	end
	return r % TWO_32
end

return Int32
