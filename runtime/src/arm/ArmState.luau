--!strict
const Tags = require("./Tags")
const Int32 = require("@lasm/math/Int32")
const Int64 = require("@lasm/math/Int64")

const TWO_32 = 4294967296
const SIGN, ONES = 0x80000000, 0xFFFFFFFF

export type Step = () -> number?

-- Registers are in compiled code's slots, plus a zero one at `ZERO` and one to write to at `NONE`.
export type Cpu = {
	r: { [number]: number },
	m: buffer,
	at: (number, number, number) -> number,
	atStore: (number, number, number) -> number,
	fp: any,
	simd: any,
	sys: () -> boolean,
	clock: () -> (number, number),
	tags: Tags.Tags?,
	signed: boolean?,
	span: (base: number, offset: number, size: number) -> boolean,
	-- Whether they can be written, and nothing but memory changes with them.
	stores: ((base: number, offset: number, size: number) -> boolean)?,
	lengths: { normal: number, streaming: number, longest: number }?,
	za: number?,
	-- Where the address of an exclusive load is kept once a program has threads. The runtime
	-- clears it when another one gets a turn.
	monitor: { at: number? }?,
	-- Sets the upper word whose tag the next accesses are checked with.
	expect: ((high: number?) -> ())?,
}

export const ZERO = 256
export const NONE = 258
export const SP = 62
export const NZCV = 64
export const FPCR = 74
export const FPSR = 75
export const VECTORS = 76
-- AArch32's GE flags, as a mask of whole bytes, and its Q flag.
export const GREATER = 3
export const STICKY = 5
-- `pc` as an instruction reads it, as one writes it, and the state of a Thumb `it` block.
export const PC = 260
export const NEXT = 261
export const IT = 262
export const ENDED = -1

-- FPCR's and FPSR's bits, and where they are in the runtime's control word and exceptions.
const CONTROL = { { 23, 0 }, { 22, 1 }, { 24, 2 }, { 25, 14 }, { 26, 15 }, { 19, 16 } }
const STATUS = { { 0, 0 }, { 1, 2 }, { 2, 3 }, { 3, 4 }, { 4, 5 }, { 7, 1 }, { 27, 27 } }

const function gather(word: number, moves: { { number } }, back: boolean): number
	local out = 0
	for _, move in moves do
		const from, to = if back then move[2] else move[1], if back then move[1] else move[2]
		out += bit32.extract(word, from) * 2 ^ to
	end
	return out
end

export function core(n: number): number
	return if n == 13 then SP else 2 * n
end

export function readControl(r: { [number]: number }): number
	return gather(r[FPCR], CONTROL, true)
end

export function writeControl(r: { [number]: number }, value: number)
	-- Flushing covers operands as well as results.
	const flushes = bit32.extract(value, 24) * 8
	r[FPCR] = gather(value, CONTROL, false) + flushes + 0x20000
end

export function readStatus(r: { [number]: number }): number
	return gather(r[FPSR], STATUS, true)
end

export function writeStatus(r: { [number]: number }, value: number)
	r[FPSR] = gather(value, STATUS, false)
end

export function reserve(cpu: Cpu, addr: number)
	const at = if cpu.monitor then cpu.monitor.at else nil
	if at then
		buffer.writeu32(cpu.m, at, addr)
	end
end

export function reserved(cpu: Cpu, addr: number): boolean
	-- With one thread an exclusive store always succeeds.
	const at = if cpu.monitor then cpu.monitor.at else nil
	if not at then
		return true
	end
	const same = buffer.readu32(cpu.m, at) == addr
	buffer.writeu32(cpu.m, at, 0)
	return same
end

export function packFlags(r: { [number]: number }): number
	local word = 0
	for k = 0, 3 do
		word += r[NZCV + k] * 2 ^ (31 - k)
	end
	return word
end

export function unpackFlags(r: { [number]: number }, word: number)
	for k = 0, 3 do
		r[NZCV + k] = bit32.extract(word, 31 - k)
	end
end

export function trap(name: string, operand: number): Step
	return function(): number?
		error(string.format("lasm: `%s #0x%x` reached", name, operand), 0)
	end
end

export function signed(value: number, low: number, count: number): number
	const field = bit32.extract(value, low, count)
	return if field >= 2 ^ (count - 1) then field - 2 ^ count else field
end

export function add(alo: number, ahi: number, blo: number, bhi: number): (number, number)
	const lo = alo + blo
	return lo % TWO_32, (ahi + bhi + lo // TWO_32) % TWO_32
end

export function sub(alo: number, ahi: number, blo: number, bhi: number): (number, number)
	const lo = alo - blo
	return lo % TWO_32, (ahi - bhi + lo // TWO_32) % TWO_32
end

export function mul(alo: number, ahi: number, blo: number, bhi: number): (number, number)
	const high = Int32.mulhu(alo, blo) + Int32.mul(alo, bhi) + Int32.mul(ahi, blo)
	return Int32.mul(alo, blo), high % TWO_32
end

export function divide(
	nlo: number,
	nhi: number,
	dlo: number,
	dhi: number,
	isSigned: boolean
): (number, number)
	if dlo == 0 and dhi == 0 then
		return 0, 0
	end
	const negative = isSigned and (nhi >= SIGN) ~= (dhi >= SIGN)
	if isSigned and nhi >= SIGN then
		nlo, nhi = sub(0, 0, nlo, nhi)
	end
	if isSigned and dhi >= SIGN then
		dlo, dhi = sub(0, 0, dlo, dhi)
	end
	local lo, hi = 0, 0
	if nhi == 0 and dhi == 0 then
		lo = nlo // dlo
	else
		lo, hi = Int64.divu(nlo, nhi, 0, 0, dlo, dhi, 64)
	end
	if negative then
		return sub(0, 0, lo, hi)
	end
	return lo, hi
end

export function below(alo: number, ahi: number, blo: number, bhi: number): boolean
	return ahi < bhi or (ahi == bhi and alo < blo)
end

export function less(alo: number, ahi: number, blo: number, bhi: number): boolean
	const a, b = bit32.bxor(ahi, SIGN), bit32.bxor(bhi, SIGN)
	return a < b or (a == b and alo < blo)
end

export function shl(lo: number, hi: number, by: number): (number, number)
	if by == 0 then
		return lo, hi
	elseif by >= 64 then
		return 0, 0
	elseif by >= 32 then
		return 0, bit32.lshift(lo, by - 32)
	end
	return bit32.lshift(lo, by), bit32.bor(bit32.lshift(hi, by), bit32.rshift(lo, 32 - by))
end

export function shr(lo: number, hi: number, by: number): (number, number)
	if by == 0 then
		return lo, hi
	elseif by >= 64 then
		return 0, 0
	elseif by >= 32 then
		return bit32.rshift(hi, by - 32), 0
	end
	return bit32.bor(bit32.rshift(lo, by), bit32.lshift(hi, 32 - by)), bit32.rshift(hi, by)
end

export function sar(lo: number, hi: number, by: number): (number, number)
	if by == 0 then
		return lo, hi
	elseif by >= 32 then
		return bit32.arshift(hi, math.min(by - 32, 31)), bit32.arshift(hi, 31)
	end
	return bit32.bor(bit32.rshift(lo, by), bit32.lshift(hi, 32 - by)), bit32.arshift(hi, by)
end

export function addCarry(
	alo: number,
	ahi: number,
	blo: number,
	bhi: number,
	carry: number,
	wide: boolean
): (number, number, number, number)
	local sum = alo + blo + carry
	const lo = sum % TWO_32
	carry = sum // TWO_32
	if not wide then
		const both = bit32.band(bit32.bxor(alo, lo), bit32.bxor(blo, lo))
		return lo, 0, carry, both // SIGN
	end
	sum = ahi + bhi + carry
	const hi = sum % TWO_32
	const both = bit32.band(bit32.bxor(ahi, hi), bit32.bxor(bhi, hi))
	return lo, hi, sum // TWO_32, both // SIGN
end

export function condition(r: { [number]: number }, code: number): () -> boolean
	const n, z, c, v = 64, 65, 66, 67
	const tests: { [number]: () -> boolean } = {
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

export function loader(
	cpu: Cpu,
	size: number,
	isSigned: boolean
): (number, number) -> (number, number)
	const m, at = cpu.m, cpu.at
	if size == 8 then
		return function(base, offset)
			const addr = at(base, offset, 8)
			return buffer.readu32(m, addr), buffer.readu32(m, addr + 4)
		end
	end
	local read: (buffer, number) -> number
	if size == 4 then
		read = if isSigned then buffer.readi32 else buffer.readu32
	elseif size == 2 then
		read = if isSigned then buffer.readi16 else buffer.readu16
	else
		read = if isSigned then buffer.readi8 else buffer.readu8
	end
	return function(base, offset)
		const value = read(m, at(base, offset, size))
		return value % TWO_32, if value < 0 then ONES else 0
	end
end

export function storer(cpu: Cpu, size: number): (number, number, number, number) -> ()
	const m, at = cpu.m, cpu.atStore
	if size == 8 then
		return function(base, offset, lo, hi)
			const addr = at(base, offset, 8)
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
