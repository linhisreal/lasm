--!strict

local Int32 = require("../math/Int32")

local TWO_32 = 4294967296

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

function Sign.turn(lo: number, hi: number, mlo: number, mhi: number, key: number): number
	-- Keys 0 to 3 are IA, IB, DA and DB.
	local mask = MASKS[key + 1]
	local signature = hash(lo, bit32.band(hi, bit32.bnot(mask)), mlo, mhi, KEYS[key + 1])
	return bit32.bxor(hi, bit32.band(signature, mask))
end

function Sign.strip(hi: number, key: number): number
	local mask = MASKS[key + 1]
	return if bit32.extract(hi, 23) == 1
		then bit32.bor(hi, mask)
		else bit32.band(hi, bit32.bnot(mask))
end

function Sign.check(
	lo: number,
	hi: number,
	mlo: number,
	mhi: number,
	key: number,
	n: number
): number
	-- `n` is the register to name if the signature is wrong.
	local bare = Sign.turn(lo, hi, mlo, mhi, key)
	if Sign.strip(bare, key) ~= bare then
		local register = if n == 31 then "sp" else "x" .. n
		error(`lasm: wrong signature on the pointer in {register}`, 0)
	end
	return bare
end

function Sign.address(lo: number, hi: number, low: number, high: number, by: number, name: string)
	-- Hardware faults on a pointer that still has a signature.
	local offset = low * 2 ^ by
	high = (high * 2 ^ by + offset // TWO_32) % TWO_32
	local sum = lo + offset % TWO_32
	local top = (hi + high + sum // TWO_32) % TWO_32
	if top % 0x1000000 ~= 0 then
		error(
			string.format(
				"lasm: the pointer in %s has a signature or isn't an address: 0x%08x%08x",
				name,
				top,
				sum % TWO_32
			),
			0
		)
	end
end

function Sign.generic(lo: number, hi: number, mlo: number, mhi: number): number
	local a = hash(lo, hi, mlo, mhi, 0x452E31D7)
	return bit32.bxor(a, bit32.rshift(a, 15))
end

return Sign
