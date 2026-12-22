--!strict
-- Pointer authentication for code made at run time. `sign.rs` in lasm-arm works out the same.

local Int32 = require("./Int32")

local Sign = {}

local INSTRUCTION, DATA = 0xFF7F0000, 0x007F0000
local MASKS = { INSTRUCTION, INSTRUCTION, DATA, DATA }
local KEYS = { 0x9E3779B9, 0x3C6EF372, 0xDAA66D2B, 0x78DDE6E4 }

local function hash(lo: number, high: number, mlo: number, mhi: number, key: number): number
	local a = bit32.bxor(lo, high, bit32.lshift(high, 16), key)
	a = Int32.mul(a, 0x85EBCA77)
	a = bit32.bxor(a, bit32.rshift(a, 15), mlo, mhi, bit32.lshift(mhi, 16))
	return Int32.mul(a, 0xC2B2AE3D)
end

--- The high word of a pointer with its signature laid over it, or with the same one taken off.
--- Keys 0 to 3 are IA, IB, DA and DB.
function Sign.turn(lo: number, hi: number, mlo: number, mhi: number, key: number): number
	local mask = MASKS[key + 1]
	local signature = hash(lo, bit32.band(hi, bit32.bnot(mask)), mlo, mhi, KEYS[key + 1])
	return bit32.bxor(hi, bit32.band(signature, mask))
end

--- The high word of a pointer without a signature.
function Sign.strip(hi: number, key: number): number
	local mask = MASKS[key + 1]
	return if bit32.extract(hi, 23) == 1
		then bit32.bor(hi, mask)
		else bit32.band(hi, bit32.bnot(mask))
end

--- The high word once the signature is checked; `n` is the register to name if it is wrong.
function Sign.check(
	lo: number,
	hi: number,
	mlo: number,
	mhi: number,
	key: number,
	n: number
): number
	local bare = Sign.turn(lo, hi, mlo, mhi, key)
	if Sign.strip(bare, key) ~= bare then
		local register = if n == 31 then "sp" else "x" .. n
		error(`lasm: wrong signature on the pointer in {register}`, 0)
	end
	return bare
end

--- Stops the program unless bits 55:32 of an address are zero: hardware faults on a pointer that
--- still has a signature. The offset is shifted left by `by` first.
function Sign.address(lo: number, hi: number, low: number, high: number, by: number, name: string)
	local offset = low * 2 ^ by
	high = (high * 2 ^ by + offset // 4294967296) % 4294967296
	local sum = lo + offset % 4294967296
	local top = (hi + high + sum // 4294967296) % 4294967296
	if top % 0x1000000 ~= 0 then
		error(
			string.format(
				"lasm: the pointer in %s has a signature or isn't an address: 0x%08x%08x",
				name,
				top,
				sum % 4294967296
			),
			0
		)
	end
end

--- The high word `pacga` gives.
function Sign.generic(lo: number, hi: number, mlo: number, mhi: number): number
	local a = hash(lo, hi, mlo, mhi, 0x452E31D7)
	return bit32.bxor(a, bit32.rshift(a, 15))
end

return Sign
