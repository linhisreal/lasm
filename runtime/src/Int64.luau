--!strict
local TWO_32 = 4294967296
local MAX = 0xFFFFFFFF

local Int64 = {}

local function limbs(lo: number, hi: number): { number }
	return { lo % 65536, lo // 65536, hi % 65536, hi // 65536 }
end

--- Unsigned 64×64 multiply. Returns the 128-bit product as four 32-bit words, low first.
function Int64.mulu(
	alo: number,
	ahi: number,
	blo: number,
	bhi: number
): (number, number, number, number)
	-- 16-bit limbs keep every partial product and column sum far below 2^53.
	local a, b = limbs(alo, ahi), limbs(blo, bhi)
	local out = { 0, 0, 0, 0, 0, 0, 0, 0 }
	for i = 1, 4 do
		local carry = 0
		for j = 1, 4 do
			local sum = out[i + j - 1] + a[i] * b[j] + carry
			out[i + j - 1] = sum % 65536
			carry = sum // 65536
		end
		out[i + 4] += carry
	end
	return out[1] + out[2] * 65536,
		out[3] + out[4] * 65536,
		out[5] + out[6] * 65536,
		out[7] + out[8] * 65536
end

local function sub64(alo: number, ahi: number, blo: number, bhi: number): (number, number)
	local lo = alo - blo
	local borrow = if lo < 0 then 1 else 0
	return lo % TWO_32, (ahi - bhi - borrow) % TWO_32
end

--- Signed 64×64 multiply. Returns the 128-bit product as four 32-bit words, low first.
function Int64.muls(
	alo: number,
	ahi: number,
	blo: number,
	bhi: number
): (number, number, number, number)
	local w0, w1, w2, w3 = Int64.mulu(alo, ahi, blo, bhi)
	if ahi >= 0x80000000 then
		w2, w3 = sub64(w2, w3, blo, bhi)
	end
	if bhi >= 0x80000000 then
		w2, w3 = sub64(w2, w3, alo, ahi)
	end
	return w0, w1, w2, w3
end

local function less64(alo: number, ahi: number, blo: number, bhi: number): boolean
	return ahi < bhi or (ahi == bhi and alo < blo)
end

local function hexWords(...: number): string
	local text = string.gsub(string.format(string.rep("%08x", select("#", ...)), ...), "^0+", "")
	return "0x" .. (if text == "" then "0" else text)
end

local function divideError(
	n0: number,
	n1: number,
	n2: number,
	n3: number,
	dlo: number,
	dhi: number,
	bits: number,
	signed: boolean
): string
	local kind = if signed then "signed" else "unsigned"
	return `lasm: divide error: {hexWords(n3, n2, n1, n0)} / {hexWords(dhi, dlo)}, {kind} {bits}-bit quotient`
end

-- Quotient bits shift in one at a time; `high` holds the bit pushed out of the remainder.
local function divu128(
	n0: number,
	n1: number,
	n2: number,
	n3: number,
	dlo: number,
	dhi: number
): (number?, number, number, number)
	if (dlo == 0 and dhi == 0) or not less64(n2, n3, dlo, dhi) then
		return nil, 0, 0, 0
	end
	if n3 == 0 and n2 == 0 and n1 < 0x100000 and dhi < 0x100000 then
		local n, d = n1 * TWO_32 + n0, dhi * TWO_32 + dlo
		local q = n // d
		local r = n - q * d
		if r < 0 then
			q -= 1
			r += d
		elseif r >= d then
			q += 1
			r -= d
		end
		return q % TWO_32, q // TWO_32, r % TWO_32, r // TWO_32
	end
	local rlo, rhi = n2, n3
	local qlo, qhi = 0, 0
	for i = 63, 0, -1 do
		local bit = if i >= 32 then bit32.extract(n1, i - 32) else bit32.extract(n0, i)
		local high = rhi >= 0x80000000
		rhi = (rhi * 2 + rlo // 0x80000000) % TWO_32
		rlo = (rlo * 2 + bit) % TWO_32
		qhi = (qhi * 2 + qlo // 0x80000000) % TWO_32
		qlo = (qlo * 2) % TWO_32
		if high or not less64(rlo, rhi, dlo, dhi) then
			rlo, rhi = sub64(rlo, rhi, dlo, dhi)
			qlo += 1
		end
	end
	return qlo, qhi, rlo, rhi
end

--- Unsigned 128/64 divide. Returns quotient then remainder, 64 bits each, as 32-bit words.
--- Raises "lasm: divide error: <dividend> / <divisor>, unsigned <bits>-bit quotient" for a zero
--- divisor or a quotient wider than `bits`.
function Int64.divu(
	n0: number,
	n1: number,
	n2: number,
	n3: number,
	dlo: number,
	dhi: number,
	bits: number
): (number, number, number, number)
	local qlo, qhi, rlo, rhi = divu128(n0, n1, n2, n3, dlo, dhi)
	if not qlo or (bits < 64 and (qhi ~= 0 or (bits < 32 and qlo >= 2 ^ bits))) then
		error(divideError(n0, n1, n2, n3, dlo, dhi, bits, false), 0)
	end
	return qlo, qhi, rlo, rhi
end

local function negate(...: number): ...number
	local out = { ... }
	local carry = 1
	for i, w in out do
		local v = (MAX - w) + carry
		out[i] = v % TWO_32
		carry = v // TWO_32
	end
	return table.unpack(out)
end

--- Signed 128/64 divide, truncating toward zero; the remainder takes the dividend's sign.
--- Raises "lasm: divide error: <dividend> / <divisor>, signed <bits>-bit quotient" for a zero
--- divisor or a quotient outside the signed `bits` range.
function Int64.divs(
	n0: number,
	n1: number,
	n2: number,
	n3: number,
	dlo: number,
	dhi: number,
	bits: number
): (number, number, number, number)
	local w0, w1, w2, w3, wlo, whi = n0, n1, n2, n3, dlo, dhi
	local nNeg, dNeg = n3 >= 0x80000000, dhi >= 0x80000000
	if nNeg then
		n0, n1, n2, n3 = negate(n0, n1, n2, n3)
	end
	if dNeg then
		dlo, dhi = negate(dlo, dhi)
	end
	local qlo, qhi, rlo, rhi = divu128(n0, n1, n2, n3, dlo, dhi)
	if not qlo then
		error(divideError(w0, w1, w2, w3, wlo, whi, bits, true), 0)
	end
	-- The quotient's magnitude may reach 2^(bits-1) only when the result is negative.
	local limitLo, limitHi = 2 ^ (bits - 1), 0
	if bits == 64 then
		limitLo, limitHi = 0, 0x80000000
	end
	local atLimit = qlo == limitLo and qhi == limitHi
	if not less64(qlo, qhi, limitLo, limitHi) and not (atLimit and nNeg ~= dNeg) then
		error(divideError(w0, w1, w2, w3, wlo, whi, bits, true), 0)
	end
	if nNeg ~= dNeg then
		qlo, qhi = negate(qlo, qhi)
	end
	if nNeg then
		rlo, rhi = negate(rlo, rhi)
	end
	return qlo, qhi, rlo, rhi
end

local function shift64(kind: string, lo: number, hi: number, n: number): (number, number)
	if n == 0 then
		return lo, hi
	elseif kind == "shl" then
		if n >= 32 then
			return 0, bit32.lshift(lo, n - 32)
		end
		return bit32.lshift(lo, n), bit32.bor(bit32.lshift(hi, n), bit32.rshift(lo, 32 - n))
	elseif kind == "shr" then
		if n >= 32 then
			return bit32.rshift(hi, n - 32), 0
		end
		return bit32.bor(bit32.rshift(lo, n), bit32.lshift(hi, 32 - n)), bit32.rshift(hi, n)
	end
	if n >= 32 then
		return bit32.arshift(hi, n - 32), bit32.arshift(hi, 31)
	end
	return bit32.bor(bit32.rshift(lo, n), bit32.lshift(hi, 32 - n)), bit32.arshift(hi, n)
end

local function narrow(kind: string, value: number, n: number, bits: number): number
	local mask = if bits == 32 then MAX else 2 ^ bits - 1
	value = bit32.band(value, mask)
	if kind == "shl" then
		return if n >= bits then 0 else bit32.band(bit32.lshift(value, n), mask)
	elseif kind == "shr" then
		return if n >= bits then 0 else bit32.rshift(value, n)
	elseif kind == "sar" then
		local signed = bit32.arshift(bit32.lshift(value, 32 - bits), 32 - bits)
		return bit32.band(bit32.arshift(signed, math.min(n, 31)), mask)
	end
	n %= bits
	if n == 0 then
		return value
	end
	if kind == "ror" then
		n = bits - n
	end
	return bit32.band(bit32.bor(bit32.lshift(value, n), bit32.rshift(value, bits - n)), mask)
end

local function shiftOp(
	kind: string
): (lo: number, hi: number, amount: number, bits: number) -> (number, number)
	return function(lo, hi, amount, bits)
		if bits < 64 then
			return narrow(kind, lo, bit32.band(amount, 31), bits), hi
		end
		local n = bit32.band(amount, 63)
		if kind == "rol" or kind == "ror" then
			if n == 0 then
				return lo, hi
			end
			local left = if kind == "rol" then n else 64 - n
			local llo, lhi = shift64("shl", lo, hi, left)
			local rlo, rhi = shift64("shr", lo, hi, 64 - left)
			return bit32.bor(llo, rlo), bit32.bor(lhi, rhi)
		end
		return shift64(kind, lo, hi, n)
	end
end

--- Shifts and rotates for 8, 16, 32 and 64-bit values, with the count masked as x86 does.
--- Below 64 bits the result is in the low word and `hi` comes back unchanged.
Int64.shl = shiftOp("shl")
Int64.shr = shiftOp("shr")
Int64.sar = shiftOp("sar")
Int64.rol = shiftOp("rol")
Int64.ror = shiftOp("ror")

local function moveBits(
	deposit: boolean,
	lo: number,
	hi: number,
	mlo: number,
	mhi: number
): (number, number)
	local out = { 0, 0 }
	local value = { lo, hi }
	local mask = { mlo, mhi }
	local k = 0
	for word = 1, 2 do
		local m = mask[word]
		while m ~= 0 do
			local lowest = bit32.band(m, -m)
			if deposit then
				if bit32.btest(value[1 + k // 32], bit32.lshift(1, k % 32)) then
					out[word] = bit32.bor(out[word], lowest)
				end
			elseif bit32.btest(value[word], lowest) then
				local into = 1 + k // 32
				out[into] = bit32.bor(out[into], bit32.lshift(1, k % 32))
			end
			k += 1
			m = bit32.band(m, m - 1)
		end
	end
	return out[1], out[2]
end

--- Deposits the low bits of `lo:hi` at the set bits of `mlo:mhi`, lowest first, as x86 `pdep` does.
function Int64.pdep(lo: number, hi: number, mlo: number, mhi: number): (number, number)
	return moveBits(true, lo, hi, mlo, mhi)
end

--- Gathers the bits of `lo:hi` at the set bits of `mlo:mhi` into the low bits, as x86 `pext` does.
function Int64.pext(lo: number, hi: number, mlo: number, mhi: number): (number, number)
	return moveBits(false, lo, hi, mlo, mhi)
end

return Int64
