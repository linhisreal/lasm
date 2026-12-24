--!strict
local Int32 = require("./Int32")
local Int64 = require("./Int64")
local Tags = require("./Tags")

local TWO_32 = 4294967296
local SIGN, ONES = 0x80000000, 0xFFFFFFFF

--- One decoded instruction: runs it and returns where it jumps to, or nil to go on.
export type Step = () -> number?

--- What an interpreted instruction works on. Registers are in the slots compiled code uses, with
--- a zero register at `ZERO` and one to write to at `NONE`.
export type Cpu = {
	r: { [number]: number },
	m: buffer,
	at: (number, number, number) -> number,
	atStore: (number, number, number) -> number,
	fp: any,
	simd: any,
	sys: () -> boolean,
	clock: () -> (number, number),
	-- In a program that uses memory tags.
	tags: Tags.Tags?,
	-- Whether the program signs pointers.
	signed: boolean?,
	-- Whether all of `size` bytes at an address can be read.
	span: (base: number, offset: number, size: number) -> boolean,
	-- Whether they can be written, and nothing but memory changes with them.
	stores: ((base: number, offset: number, size: number) -> boolean)?,
	-- The bytes of SVE's vectors if they aren't 16.
	lengths: { normal: number, streaming: number, longest: number }?,
	-- Where the program keeps SME's `za`, if it does.
	za: number?,
	-- Sets the upper word whose tag the next accesses are checked with.
	expect: ((high: number?) -> ())?,
}

local ArmState = {
	ZERO = 256,
	NONE = 258,
	SP = 62,
	NZCV = 64,
	FPCR = 74,
	FPSR = 75,
	VECTORS = 76,
	--- AArch32's GE flags, as a mask of whole bytes, and its Q flag.
	GREATER = 3,
	STICKY = 5,
	--- AArch32's `pc` as an instruction reads it, where one that writes it leaves the value, and
	--- the state of a Thumb `it` block.
	PC = 260,
	NEXT = 261,
	IT = 262,
	--- What a step returns when the program has ended.
	ENDED = -1,
}

-- FPCR's and FPSR's bits, and where they are in the runtime's control word and exceptions.
local CONTROL = { { 23, 0 }, { 22, 1 }, { 24, 2 }, { 25, 14 }, { 26, 15 }, { 19, 16 } }
local STATUS = { { 0, 0 }, { 1, 2 }, { 2, 3 }, { 3, 4 }, { 4, 5 }, { 7, 1 }, { 27, 27 } }

local function gather(word: number, moves: { { number } }, back: boolean): number
	local out = 0
	for _, move in moves do
		local from, to = if back then move[2] else move[1], if back then move[1] else move[2]
		out += bit32.extract(word, from) * 2 ^ to
	end
	return out
end

--- The slot of AArch32's register `n`.
function ArmState.core(n: number): number
	return if n == 13 then ArmState.SP else 2 * n
end

function ArmState.readControl(r: { [number]: number }): number
	return gather(r[ArmState.FPCR], CONTROL, true)
end

function ArmState.writeControl(r: { [number]: number }, value: number)
	-- Flushing covers operands as well as results.
	local flushes = bit32.extract(value, 24) * 8
	r[ArmState.FPCR] = gather(value, CONTROL, false) + flushes + 0x20000
end

function ArmState.readStatus(r: { [number]: number }): number
	return gather(r[ArmState.FPSR], STATUS, true)
end

function ArmState.writeStatus(r: { [number]: number }, value: number)
	r[ArmState.FPSR] = gather(value, STATUS, false)
end

--- N, Z, C and V in bits 31 to 28.
function ArmState.packFlags(r: { [number]: number }): number
	local word = 0
	for k = 0, 3 do
		word += r[ArmState.NZCV + k] * 2 ^ (31 - k)
	end
	return word
end

function ArmState.unpackFlags(r: { [number]: number }, word: number)
	for k = 0, 3 do
		r[ArmState.NZCV + k] = bit32.extract(word, 31 - k)
	end
end

--- Stops as compiled code does at the same instruction.
function ArmState.trap(name: string, operand: number): Step
	return function(): number?
		error(string.format("lasm: `%s #0x%x` reached", name, operand), 0)
	end
end

--- Bits `low` to `low + count - 1` of `value` as a signed number.
function ArmState.signed(value: number, low: number, count: number): number
	local field = bit32.extract(value, low, count)
	return if field >= 2 ^ (count - 1) then field - 2 ^ count else field
end

function ArmState.add(alo: number, ahi: number, blo: number, bhi: number): (number, number)
	local lo = alo + blo
	return lo % TWO_32, (ahi + bhi + lo // TWO_32) % TWO_32
end

function ArmState.sub(alo: number, ahi: number, blo: number, bhi: number): (number, number)
	local lo = alo - blo
	return lo % TWO_32, (ahi - bhi + lo // TWO_32) % TWO_32
end

function ArmState.mul(alo: number, ahi: number, blo: number, bhi: number): (number, number)
	local high = Int32.mulhu(alo, blo) + Int32.mul(alo, bhi) + Int32.mul(ahi, blo)
	return Int32.mul(alo, blo), high % TWO_32
end

--- A 64-bit quotient, 0 for a division by zero.
function ArmState.divide(
	nlo: number,
	nhi: number,
	dlo: number,
	dhi: number,
	signed: boolean
): (number, number)
	if dlo == 0 and dhi == 0 then
		return 0, 0
	end
	local negative = signed and (nhi >= SIGN) ~= (dhi >= SIGN)
	if signed and nhi >= SIGN then
		nlo, nhi = ArmState.sub(0, 0, nlo, nhi)
	end
	if signed and dhi >= SIGN then
		dlo, dhi = ArmState.sub(0, 0, dlo, dhi)
	end
	local lo, hi = 0, 0
	if nhi == 0 and dhi == 0 then
		lo = nlo // dlo
	else
		lo, hi = Int64.divu(nlo, nhi, 0, 0, dlo, dhi, 64)
	end
	if negative then
		return ArmState.sub(0, 0, lo, hi)
	end
	return lo, hi
end

function ArmState.below(alo: number, ahi: number, blo: number, bhi: number): boolean
	return ahi < bhi or (ahi == bhi and alo < blo)
end

function ArmState.less(alo: number, ahi: number, blo: number, bhi: number): boolean
	local a, b = bit32.bxor(ahi, SIGN), bit32.bxor(bhi, SIGN)
	return a < b or (a == b and alo < blo)
end

function ArmState.shl(lo: number, hi: number, by: number): (number, number)
	if by == 0 then
		return lo, hi
	elseif by >= 64 then
		return 0, 0
	elseif by >= 32 then
		return 0, bit32.lshift(lo, by - 32)
	end
	return bit32.lshift(lo, by), bit32.bor(bit32.lshift(hi, by), bit32.rshift(lo, 32 - by))
end

function ArmState.shr(lo: number, hi: number, by: number): (number, number)
	if by == 0 then
		return lo, hi
	elseif by >= 64 then
		return 0, 0
	elseif by >= 32 then
		return bit32.rshift(hi, by - 32), 0
	end
	return bit32.bor(bit32.rshift(lo, by), bit32.lshift(hi, 32 - by)), bit32.rshift(hi, by)
end

function ArmState.sar(lo: number, hi: number, by: number): (number, number)
	if by == 0 then
		return lo, hi
	elseif by >= 32 then
		return bit32.arshift(hi, math.min(by - 32, 31)), bit32.arshift(hi, 31)
	end
	return bit32.bor(bit32.rshift(lo, by), bit32.lshift(hi, 32 - by)), bit32.arshift(hi, by)
end

--- `a + b + carry` in 32 or 64 bits, its carry out and its signed overflow, each 0 or 1.
function ArmState.addCarry(
	alo: number,
	ahi: number,
	blo: number,
	bhi: number,
	carry: number,
	wide: boolean
): (number, number, number, number)
	local sum = alo + blo + carry
	local lo = sum % TWO_32
	carry = sum // TWO_32
	if not wide then
		local both = bit32.band(bit32.bxor(alo, lo), bit32.bxor(blo, lo))
		return lo, 0, carry, both // SIGN
	end
	sum = ahi + bhi + carry
	local hi = sum % TWO_32
	local both = bit32.band(bit32.bxor(ahi, hi), bit32.bxor(bhi, hi))
	return lo, hi, sum // TWO_32, both // SIGN
end

--- The test a condition code stands for, on N, Z, C and V.
function ArmState.condition(r: { [number]: number }, code: number): () -> boolean
	local n, z, c, v = 64, 65, 66, 67
	local tests: { [number]: () -> boolean } = {
		[0] = function()
			return r[z] ~= 0
		end,
		[1] = function()
			return r[z] == 0
		end,
		[2] = function()
			return r[c] ~= 0
		end,
		[3] = function()
			return r[c] == 0
		end,
		[4] = function()
			return r[n] ~= 0
		end,
		[5] = function()
			return r[n] == 0
		end,
		[6] = function()
			return r[v] ~= 0
		end,
		[7] = function()
			return r[v] == 0
		end,
		[8] = function()
			return r[c] ~= 0 and r[z] == 0
		end,
		[9] = function()
			return r[c] == 0 or r[z] ~= 0
		end,
		[10] = function()
			return r[n] == r[v]
		end,
		[11] = function()
			return r[n] ~= r[v]
		end,
		[12] = function()
			return r[z] == 0 and r[n] == r[v]
		end,
		[13] = function()
			return r[z] ~= 0 or r[n] ~= r[v]
		end,
	}
	return tests[code] or function()
		return true
	end
end

--- Reads `size` bytes at an address as two words, extended to 64 bits.
function ArmState.loader(
	cpu: Cpu,
	size: number,
	signed: boolean
): (number, number) -> (number, number)
	local m, at = cpu.m, cpu.at
	if size == 8 then
		return function(base, offset)
			local addr = at(base, offset, 8)
			return buffer.readu32(m, addr), buffer.readu32(m, addr + 4)
		end
	end
	local read: (buffer, number) -> number
	if size == 4 then
		read = if signed then buffer.readi32 else buffer.readu32
	elseif size == 2 then
		read = if signed then buffer.readi16 else buffer.readu16
	else
		read = if signed then buffer.readi8 else buffer.readu8
	end
	return function(base, offset)
		local value = read(m, at(base, offset, size))
		return value % TWO_32, if value < 0 then ONES else 0
	end
end

--- Writes the low `size` bytes of two words.
function ArmState.storer(cpu: Cpu, size: number): (number, number, number, number) -> ()
	local m, at = cpu.m, cpu.atStore
	if size == 8 then
		return function(base, offset, lo, hi)
			local addr = at(base, offset, 8)
			buffer.writeu32(m, addr, lo)
			buffer.writeu32(m, addr + 4, hi)
		end
	elseif size == 4 then
		return function(base, offset, lo)
			buffer.writeu32(m, at(base, offset, 4), lo)
		end
	elseif size == 2 then
		return function(base, offset, lo)
			buffer.writeu16(m, at(base, offset, 2), lo % 0x10000)
		end
	end
	return function(base, offset, lo)
		buffer.writeu8(m, at(base, offset, 1), lo % 0x100)
	end
end

return ArmState
