--!strict
-- The interpreter's vector instructions, shared by AArch64 and AArch32. Registers are given by
-- their first word's slot. Elements are pairs of words, extended to 64 bits as the operation reads
-- them. Opcodes are the encodings' own numbers, which the two instruction sets have in common.
local ArmState = require("./ArmState")
local ArmUnit = require("./ArmUnit")

local TWO_32 = 4294967296
local SIGN, ONES = 0x80000000, 0xFFFFFFFF
local SATURATED = 0x8000000

type Step = ArmState.Step
type Pair = ArmUnit.Pair
type Lane = (number) -> (number, number)
type Element = (number, number, number, number, number, number) -> (number, number)

local add, sub, mul = ArmState.add, ArmState.sub, ArmState.mul
local shl, shr, sar = ArmState.shl, ArmState.shr, ArmState.sar
local below, less = ArmState.below, ArmState.less

local ArmVector = {}

--- `bytes` is the size of a result, and with `clear` the rest of its register becomes zero.
function ArmVector.new(cpu: ArmState.Cpu, neon: boolean)
	local r = cpu.r
	local unit = ArmUnit.new(cpu, neon)
	local out = { 0, 0, 0, 0 }

	local function saturated()
		r[ArmState.FPSR] = bit32.bor(r[ArmState.FPSR], SATURATED)
	end

	--- Element `first + i` of the register at `at`.
	local function lane(at: number, bits: number, signed: boolean, first: number?): Lane
		local from = first or 0
		if bits == 64 then
			return function(i)
				local w = at + 2 * (from + i)
				return r[w], r[w + 1]
			end
		end
		local per = 32 // bits
		if not signed then
			return function(i)
				i += from
				return bit32.extract(r[at + i // per], i % per * bits, bits), 0
			end
		end
		local least, above = 2 ^ (bits - 1), TWO_32 - 2 ^ bits
		return function(i)
			i += from
			local value = bit32.extract(r[at + i // per], i % per * bits, bits)
			if value >= least then
				return value + above, ONES
			end
			return value, 0
		end
	end

	--- The same element whatever `i` is.
	local function each(at: number, bits: number, signed: boolean, index: number): Lane
		local get = lane(at, bits, signed)
		return function()
			return get(index)
		end
	end

	-- Writes `bytes` of `out`, and zeros up to 16 bytes with `clear`.
	local function write(d: number, bytes: number, clear: boolean)
		local words = bytes // 4
		for w = 0, words - 1 do
			r[d + w] = out[w + 1]
		end
		if clear then
			for w = math.max(words, 1), 3 do
				r[d + w] = 0
			end
			if words == 0 then
				r[d] = out[1]
			end
		end
	end

	--- Builds a register from the elements `f` gives; `first` leaves the ones before it alone.
	local function build(d: number, bits: number, bytes: number, clear: boolean, f: Lane): Step
		local count = math.max(bytes * 8 // bits, 1)
		local per = 32 // bits
		return function()
			if bits == 64 then
				local lo, hi = f(0)
				if count == 2 then
					out[3], out[4] = f(1)
				end
				out[1], out[2] = lo, hi
			elseif bits == 32 then
				for i = 0, count - 1 do
					local lo = f(i)
					out[i + 1] = lo
				end
			else
				local at, word = 1, 0
				for i = 0, count - 1 do
					local lo = f(i)
					word = bit32.replace(word, lo % 2 ^ bits, i % per * bits, bits)
					if i % per == per - 1 or i == count - 1 then
						out[at] = word
						at, word = at + 1, 0
					end
				end
			end
			write(d, bytes, clear)
			return nil
		end
	end

	--- A result half as wide as its source, in the low or the high half of a register.
	local function narrowed(d: number, bits: number, high: boolean, clear: boolean, f: Lane): Step
		return build(if high then d + 2 else d, bits, 8, clear and not high, f)
	end

	-- `value` in `bits` bits, or the nearest that is.
	local function saturate(
		lo: number,
		hi: number,
		bits: number,
		from: boolean,
		to: boolean
	): (number, number)
		local negative = from and hi >= SIGN
		if not to then
			if negative then
				saturated()
				return 0, 0
			elseif bits < 64 and (hi > 0 or lo >= 2 ^ bits) then
				saturated()
				return 2 ^ bits - 1, 0
			end
			return lo, hi
		end
		local topLow, topHigh = if bits == 64 then ONES else 2 ^ (bits - 1) - 1, 0
		if bits == 64 then
			topHigh = SIGN - 1
		end
		if negative then
			local least = bit32.bnot(topLow)
			local leastHigh = bit32.bnot(topHigh)
			if below(lo, hi, least, leastHigh) then
				saturated()
				return least, leastHigh
			end
		elseif below(topLow, topHigh, lo, hi) then
			saturated()
			return topLow, topHigh
		end
		return lo, hi
	end

	-- What overflows 64 bits goes to the far end the operands were heading for.
	local function saturatingAdd(
		alo: number,
		ahi: number,
		blo: number,
		bhi: number,
		bits: number,
		signed: boolean,
		minus: boolean
	): (number, number)
		local f = if minus then sub else add
		local lo, hi = f(alo, ahi, blo, bhi)
		if bits < 64 then
			-- Unsigned differences below zero look like signed ones.
			return saturate(lo, hi, bits, signed or minus, signed)
		elseif signed then
			local other = if minus then bit32.bnot(bhi) else bhi
			if bit32.band(bit32.bxor(ahi, hi), bit32.bxor(other, hi)) >= SIGN then
				saturated()
				if ahi >= SIGN then
					return 0, SIGN
				end
				return ONES, SIGN - 1
			end
		elseif minus and below(alo, ahi, blo, bhi) then
			saturated()
			return 0, 0
		elseif not minus and below(lo, hi, alo, ahi) then
			saturated()
			return ONES, ONES
		end
		return lo, hi
	end

	-- `by` is the signed low byte of the second operand; right when it is negative.
	local function shiftBy(
		lo: number,
		hi: number,
		by: number,
		bits: number,
		signed: boolean,
		rounds: boolean,
		saturates: boolean,
		to: boolean
	): (number, number)
		local back = if signed then sar else shr
		if by < 0 then
			local rlo, rhi = back(lo, hi, -by)
			if rounds then
				local dropped = back(lo, hi, -by - 1)
				rlo, rhi = add(rlo, rhi, dropped % 2, 0)
			end
			return rlo, rhi
		end
		local rlo, rhi = shl(lo, hi, by)
		if saturates then
			if lo == 0 and hi == 0 then
				return 0, 0
			elseif signed and not to and hi >= SIGN then
				saturated()
				return 0, 0
			end
			local over = by >= bits
			if not over then
				if bits < 64 then
					local before = if to then saturate(rlo, rhi, bits, signed, true) else rlo
					over = if to then before ~= rlo else rhi ~= 0 or rlo >= 2 ^ bits
				else
					local blo, bhi = (if to then sar else shr)(rlo, rhi, by)
					over = blo ~= lo or bhi ~= hi
				end
			end
			if over then
				saturated()
				local ones, top = ONES, ONES
				if to then
					top = SIGN - 1
				end
				if bits < 64 then
					ones, top = 2 ^ (if to then bits - 1 else bits) - 1, 0
				end
				if to and hi >= SIGN then
					return bit32.bnot(ones), bit32.bnot(top)
				end
				return ones, top
			end
		end
		return rlo, rhi
	end

	local function lowByte(lo: number): number
		local by = lo % 256
		return if by >= 128 then by - 256 else by
	end

	local function pick(test: boolean): (number, number)
		if test then
			return ONES, ONES
		end
		return 0, 0
	end

	local function difference(alo: number, ahi: number, blo: number, bhi: number): (number, number)
		if less(alo, ahi, blo, bhi) then
			return sub(blo, bhi, alo, ahi)
		end
		return sub(alo, ahi, blo, bhi)
	end

	-- Without carries, in up to 128 bits.
	local function polynomial(
		alo: number,
		ahi: number,
		blo: number,
		bhi: number
	): (number, number, number, number)
		local w0, w1, w2, w3 = 0, 0, 0, 0
		for bit = 0, 63 do
			local word = if bit < 32 then blo else bhi
			if bit32.extract(word, bit % 32) == 1 then
				local lo, hi = shl(alo, ahi, bit)
				w0, w1 = bit32.bxor(w0, lo), bit32.bxor(w1, hi)
				if bit > 0 then
					local up, top = shr(alo, ahi, 64 - bit)
					w2 = bit32.bxor(w2, up)
					w3 = bit32.bxor(w3, top)
				end
			end
		end
		return w0, w1, w2, w3
	end

	-- `2ab`, or its top half with the operands' own size, plus `c`.
	local function doubledHigh(
		alo: number,
		ahi: number,
		blo: number,
		bhi: number,
		bits: number,
		rounds: boolean
	): (number, number)
		local lo, hi = mul(alo, ahi, blo, bhi)
		if bits == 32 and lo == 0 and hi == 0x40000000 then
			saturated()
			return SIGN - 1, 0
		end
		lo, hi = shl(lo, hi, 1)
		if rounds then
			lo, hi = add(lo, hi, 2 ^ (bits - 1), 0)
		end
		lo, hi = sar(lo, hi, bits)
		return saturate(lo, hi, bits, true, true)
	end

	local vector = {
		unit = unit,
		lane = lane,
		each = each,
		build = build,
		narrowed = narrowed,
		saturate = saturate,
		saturatingAdd = saturatingAdd,
		shiftBy = shiftBy,
		difference = difference,
		polynomial = polynomial,
	}

	-- Whether an operation on three registers of one shape takes signed elements.
	local function isSigned(u: boolean, op: number): boolean
		if op == 22 then
			return true
		elseif op >= 16 and op <= 19 or op == 23 then
			return false
		end
		return not u
	end

	--- What such an operation does, by opcode; `u` is the encoding's U bit.
	function vector.element(u: boolean, op: number, bits: number): Element?
		local signed = isSigned(u, op)
		if op == 0 or op == 2 or op == 4 then
			local f = if op == 4 then sub else add
			local rounds = if op == 2 then 1 else 0
			return function(alo, ahi, blo, bhi)
				local lo, hi = f(alo, ahi, blo, bhi)
				lo, hi = add(lo, hi, rounds, 0)
				return sar(lo, hi, 1)
			end
		elseif op == 1 or op == 5 then
			return function(alo, ahi, blo, bhi)
				return saturatingAdd(alo, ahi, blo, bhi, bits, signed, op == 5)
			end
		elseif op == 6 or op == 7 then
			local above = if u then below else less
			return function(alo, ahi, blo, bhi)
				if op == 6 then
					return pick(above(blo, bhi, alo, ahi))
				end
				return pick(not above(alo, ahi, blo, bhi))
			end
		elseif op >= 8 and op <= 11 then
			local rounds, saturates = op >= 10, op % 2 == 1
			return function(alo, ahi, blo)
				return shiftBy(alo, ahi, lowByte(blo), bits, signed, rounds, saturates, signed)
			end
		elseif op == 12 or op == 13 or op == 20 or op == 21 then
			local max = op % 2 == 0
			return function(alo, ahi, blo, bhi)
				if less(alo, ahi, blo, bhi) == max then
					return blo, bhi
				end
				return alo, ahi
			end
		elseif op == 14 or op == 15 then
			return function(alo, ahi, blo, bhi, dlo, dhi)
				local lo, hi = difference(alo, ahi, blo, bhi)
				if op == 15 then
					return add(lo, hi, dlo, dhi)
				end
				return lo, hi
			end
		elseif op == 16 or op == 23 then
			return if u and op == 16 then sub else add
		elseif op == 17 then
			return function(alo, ahi, blo, bhi)
				if u then
					return pick(alo == blo and ahi == bhi)
				end
				return pick(bit32.btest(alo, blo) or bit32.btest(ahi, bhi))
			end
		elseif op == 18 then
			return function(alo, ahi, blo, bhi, dlo, dhi)
				local lo, hi = mul(alo, ahi, blo, bhi)
				return (if u then sub else add)(dlo, dhi, lo, hi)
			end
		elseif op == 19 then
			if u then
				return function(alo, ahi, blo, bhi)
					local lo, hi = polynomial(alo, ahi, blo, bhi)
					return lo, hi
				end
			end
			return mul
		elseif op == 22 then
			return function(alo, ahi, blo, bhi)
				return doubledHigh(alo, ahi, blo, bhi, bits, u)
			end
		end
		return nil
	end

	--- Three registers of one shape; opcodes 20, 21 and 23 work on adjacent pairs.
	function vector.same(
		u: boolean,
		op: number,
		bits: number,
		bytes: number,
		clear: boolean,
		d: number,
		n: number,
		m: number
	): Step?
		local f, signed = vector.element(u, op, bits), isSigned(u, op)
		if not f or (op == 23 and u) then
			return nil
		end
		local a, b, c = lane(n, bits, signed), lane(m, bits, signed), lane(d, bits, false)
		if op == 20 or op == 21 or op == 23 then
			local half = bytes * 8 // bits // 2
			return build(d, bits, bytes, clear, function(i)
				local from = if i < half then a else b
				i = i % half * 2
				local alo, ahi = from(i)
				local blo, bhi = from(i + 1)
				return f(alo, ahi, blo, bhi, 0, 0)
			end)
		end
		return build(d, bits, bytes, clear, function(i)
			local alo, ahi = a(i)
			local blo, bhi = b(i)
			local dlo, dhi = c(i)
			return f(alo, ahi, blo, bhi, dlo, dhi)
		end)
	end

	--- `and`, `bic`, `orr`, `orn`, then with `u` `eor`, `bsl`, `bit`, `bif`.
	function vector.bitwise(
		u: boolean,
		op: number,
		bytes: number,
		clear: boolean,
		d: number,
		n: number,
		m: number
	): Step
		return build(d, 32, bytes, clear, function(i)
			local a, b, c = r[n + i], r[m + i], r[d + i]
			if u then
				if op == 0 then
					return bit32.bxor(a, b), 0
				elseif op == 1 then
					return bit32.bxor(b, bit32.band(bit32.bxor(b, a), c)), 0
				end
				local mask = if op == 2 then b else bit32.bnot(b)
				return bit32.bxor(c, bit32.band(bit32.bxor(c, a), mask)), 0
			end
			if op % 2 == 1 then
				b = bit32.bnot(b)
			end
			return if op < 2 then bit32.band(a, b) else bit32.bor(a, b), 0
		end)
	end

	-- `2ab` added to or taken from `c`, each step saturated to twice `bits`.
	local function doubled(
		alo: number,
		ahi: number,
		blo: number,
		bhi: number,
		wide: number
	): (number, number)
		local lo, hi = mul(alo, ahi, blo, bhi)
		return saturatingAdd(lo, hi, lo, hi, wide, true, false)
	end

	--- Two operands half as wide as the result, or a result half as wide. `b` replaces the second
	--- operand's elements, as one lane does.
	function vector.different(
		u: boolean,
		op: number,
		bits: number,
		high: boolean,
		clear: boolean,
		d: number,
		n: number,
		m: number,
		index: number?,
		scalar: boolean?
	): Step?
		local signed = not u and op ~= 14
		local wide = 2 * bits
		if op == 14 then
			if u then
				return nil
			elseif bits == 64 then
				local at = if high then 2 else 0
				return function()
					local w0, w1, w2, w3 =
						polynomial(r[n + at], r[n + at + 1], r[m + at], r[m + at + 1])
					r[d], r[d + 1], r[d + 2], r[d + 3] = w0, w1, w2, w3
					return nil
				end
			end
		end
		if bits == 64 then
			return nil
		end
		if op == 4 or op == 6 then
			local a, b = lane(n, wide, false), lane(m, wide, false)
			local f = if op == 4 then add else sub
			return narrowed(d, bits, high, clear, function(i)
				local alo, ahi = a(i)
				local blo, bhi = b(i)
				local lo, hi = f(alo, ahi, blo, bhi)
				if u then
					lo, hi = add(lo, hi, 2 ^ (bits - 1), 0)
				end
				lo, hi = shr(lo, hi, bits)
				return lo, hi
			end)
		elseif u and (op == 9 or op == 11 or op == 13) then
			return nil
		end
		local first = if high then 64 // bits else 0
		local wideFirst = op == 1 or op == 3
		local a = if wideFirst then lane(n, wide, signed) else lane(n, bits, signed, first)
		local b = if index then each(m, bits, signed, index) else lane(m, bits, signed, first)
		local c = lane(d, wide, op == 9 or op == 11)
		return build(d, wide, if scalar then wide // 8 else 16, clear, function(i)
			local alo, ahi = a(i)
			local blo, bhi = b(i)
			if op <= 3 then
				return (if op <= 1 then add else sub)(alo, ahi, blo, bhi)
			elseif op == 7 then
				return difference(alo, ahi, blo, bhi)
			elseif op == 12 then
				return mul(alo, ahi, blo, bhi)
			elseif op == 13 then
				return doubled(alo, ahi, blo, bhi, wide)
			elseif op == 14 then
				local lo, hi = polynomial(alo, ahi, blo, bhi)
				return lo, hi
			end
			local dlo, dhi = c(i)
			if op == 5 then
				alo, ahi = difference(alo, ahi, blo, bhi)
				return add(dlo, dhi, alo, ahi)
			elseif op == 9 or op == 11 then
				alo, ahi = doubled(alo, ahi, blo, bhi, wide)
				return saturatingAdd(dlo, dhi, alo, ahi, wide, true, op == 11)
			end
			alo, ahi = mul(alo, ahi, blo, bhi)
			return (if op == 8 then add else sub)(dlo, dhi, alo, ahi)
		end)
	end

	--- `mla`, `mls`, `mul`, `sqdmulh` and `sqrdmulh` with one lane, by the opcode `same` has.
	function vector.byElement(
		u: boolean,
		op: number,
		bits: number,
		bytes: number,
		clear: boolean,
		d: number,
		n: number,
		m: number,
		index: number
	): Step?
		local f, signed = vector.element(u, op, bits), isSigned(u, op)
		if not f then
			return nil
		end
		local a, b, c = lane(n, bits, signed), each(m, bits, signed, index), lane(d, bits, false)
		return build(d, bits, bytes, clear, function(i)
			local alo, ahi = a(i)
			local blo, bhi = b(i)
			local dlo, dhi = c(i)
			return f(alo, ahi, blo, bhi, dlo, dhi)
		end)
	end

	--- `sqrdmlah` and `sqrdmlsh`.
	function vector.doubledAdd(
		minus: boolean,
		bits: number,
		bytes: number,
		clear: boolean,
		d: number,
		n: number,
		m: number,
		index: number?
	): Step
		local a, c = lane(n, bits, true), lane(d, bits, true)
		local b = if index then each(m, bits, true, index) else lane(m, bits, true)
		return build(d, bits, bytes, clear, function(i)
			local alo, ahi = a(i)
			local blo, bhi = b(i)
			local dlo, dhi = c(i)
			-- Halved throughout, so the sum fits 64 bits.
			local lo, hi = mul(alo, ahi, blo, bhi)
			dlo, dhi = shl(dlo, dhi, bits - 1)
			lo, hi = (if minus then sub else add)(dlo, dhi, lo, hi)
			lo, hi = add(lo, hi, 2 ^ (bits - 2), 0)
			lo, hi = sar(lo, hi, bits - 1)
			return saturate(lo, hi, bits, true, true)
		end)
	end

	local function zeros(lo: number, hi: number, bits: number): number
		if bits == 64 then
			return if hi ~= 0 then bit32.countlz(hi) else 32 + bit32.countlz(lo)
		end
		return bit32.countlz(lo) - 32 + bits
	end

	--- One source register, by AArch64's opcode.
	function vector.unary(
		u: boolean,
		op: number,
		bits: number,
		bytes: number,
		clear: boolean,
		d: number,
		n: number
	): Step?
		if op <= 1 then
			-- `rev64`, `rev32` and `rev16`.
			local group = if op == 1 then 16 elseif u then 32 else 64
			local count = group // bits
			if count < 2 or (op == 1 and u) then
				return nil
			end
			local a = lane(n, bits, false)
			return build(d, bits, bytes, clear, function(i)
				return a(i - i % count + count - 1 - i % count)
			end)
		elseif op == 2 or op == 6 then
			local a, c = lane(n, bits, not u), lane(d, 2 * bits, false)
			return build(d, 2 * bits, bytes, clear, function(i)
				local alo, ahi = a(2 * i)
				local blo, bhi = a(2 * i + 1)
				local lo, hi = add(alo, ahi, blo, bhi)
				if op == 6 then
					alo, ahi = c(i)
					return add(lo, hi, alo, ahi)
				end
				return lo, hi
			end)
		elseif op == 5 then
			if u then
				local reverses = bits == 16
				return build(d, 8, bytes, clear, function(i)
					local value = bit32.extract(r[n + i // 4], i % 4 * 8, 8)
					if not reverses then
						return 255 - value, 0
					end
					local turned = 0
					for bit = 0, 7 do
						turned = turned * 2 + bit32.extract(value, bit)
					end
					return turned, 0
				end)
			end
			local a = lane(n, 8, false)
			return build(d, 8, bytes, clear, function(i)
				local value, count = a(i), 0
				while value > 0 do
					count += value % 2
					value //= 2
				end
				return count, 0
			end)
		end
		local a, c = lane(n, bits, true), lane(d, bits, not u)
		local other = lane(n, bits, u)
		local f: Lane?
		if op == 3 then
			-- `suqadd` and `usqadd`: the operands differ in sign.
			f = function(i)
				local alo, ahi = other(i)
				local dlo, dhi = c(i)
				local lo, hi = add(alo, ahi, dlo, dhi)
				if bits < 64 then
					return saturate(lo, hi, bits, true, not u)
				elseif not u then
					local carried = below(lo, hi, dlo, dhi)
					if hi >= SIGN and (carried or dhi < SIGN) or carried and dhi < SIGN then
						saturated()
						return ONES, SIGN - 1
					end
					return lo, hi
				elseif ahi >= SIGN then
					if not below(lo, hi, dlo, dhi) then
						saturated()
						return 0, 0
					end
				elseif below(lo, hi, dlo, dhi) then
					saturated()
					return ONES, ONES
				end
				return lo, hi
			end
		elseif op == 4 then
			local plain = lane(n, bits, false)
			f = function(i)
				local lo, hi = plain(i)
				if u then
					return zeros(lo, hi, bits), 0
				end
				-- `cls` counts the bits that repeat the sign.
				lo, hi = a(i)
				if hi >= SIGN then
					lo = bit32.bnot(lo)
					hi = bit32.bnot(hi)
				end
				return zeros(lo, hi, bits) - 1, 0
			end
		elseif op == 7 or op == 11 then
			f = function(i)
				local lo, hi = a(i)
				if u or hi >= SIGN then
					if op == 7 then
						return saturatingAdd(0, 0, lo, hi, bits, true, true)
					end
					return sub(0, 0, lo, hi)
				end
				return lo, hi
			end
		elseif op >= 8 and op <= 10 then
			f = function(i)
				local lo, hi = a(i)
				local negative, zero = hi >= SIGN, lo == 0 and hi == 0
				if op == 8 then
					return pick(not negative and (u or not zero))
				elseif op == 9 then
					return pick(zero or (u and negative))
				end
				return pick(negative)
			end
		end
		if not f then
			return nil
		end
		return build(d, bits, bytes, clear, f)
	end

	--- `xtn`, `sqxtn`, `uqxtn` and `sqxtun` by whether the source and the result are signed.
	function vector.narrow(
		bits: number,
		high: boolean,
		clear: boolean,
		d: number,
		n: number,
		saturates: boolean,
		from: boolean,
		to: boolean,
		scalar: boolean?
	): Step
		local a = lane(n, 2 * bits, from)
		local function f(i: number): (number, number)
			local lo, hi = a(i)
			if saturates then
				return saturate(lo, hi, bits, from, to)
			end
			return lo, hi
		end
		if scalar then
			return build(d, bits, bits // 8, clear, f)
		end
		return narrowed(d, bits, high, clear, f)
	end

	--- `sshll` and `ushll`.
	function vector.long(
		signed: boolean,
		bits: number,
		high: boolean,
		clear: boolean,
		d: number,
		n: number,
		by: number
	): Step
		local a = lane(n, bits, signed, if high then 64 // bits else 0)
		return build(d, 2 * bits, 16, clear, function(i)
			local lo, hi = a(i)
			return shl(lo, hi, by)
		end)
	end

	--- Shifts by a constant, by AArch64's opcode: `sshr` 0, `ssra` 2, `srshr` 4, `srsra` 6,
	--- `sri` 8, `shl` and `sli` 10, `sqshlu` 12, `sqshl` 14.
	function vector.shift(
		u: boolean,
		op: number,
		bits: number,
		bytes: number,
		clear: boolean,
		d: number,
		n: number,
		by: number
	): Step?
		local signed = not u or op == 12
		local a, c = lane(n, bits, signed), lane(d, bits, false)
		local f: Lane
		if op <= 6 then
			f = function(i)
				local lo, hi = a(i)
				lo, hi = shiftBy(lo, hi, -by, bits, signed, op >= 4, false, signed)
				if op % 4 == 2 then
					local dlo, dhi = c(i)
					return add(lo, hi, dlo, dhi)
				end
				return lo, hi
			end
		elseif op == 8 or op == 10 then
			if op == 8 and not u then
				return nil
			end
			local plain = lane(n, bits, false)
			local move = if op == 8 then shr else shl
			local ones, top = ONES, ONES
			if bits < 64 then
				ones, top = 2 ^ bits - 1, 0
			end
			local maskLow, maskHigh = move(ones, top, by)
			f = function(i)
				local lo, hi = plain(i)
				lo, hi = move(lo, hi, by)
				if u then
					local dlo, dhi = c(i)
					return bit32.bor(lo, bit32.band(dlo, bit32.bnot(maskLow))),
						bit32.bor(hi, bit32.band(dhi, bit32.bnot(maskHigh)))
				end
				return lo, hi
			end
		elseif op == 12 or op == 14 then
			if op == 12 and not u then
				return nil
			end
			f = function(i)
				local lo, hi = a(i)
				return shiftBy(lo, hi, by, bits, signed, false, true, not u)
			end
		else
			return nil
		end
		return build(d, bits, bytes, clear, f)
	end

	--- `shrn` 16 and 17 rounded, with `u` `sqshrun`; `sqshrn` and `uqshrn` 18 and 19.
	function vector.shiftNarrow(
		u: boolean,
		op: number,
		bits: number,
		high: boolean,
		clear: boolean,
		d: number,
		n: number,
		by: number,
		scalar: boolean?
	): Step
		local saturates = u or op >= 18
		local from = if op >= 18 then not u else true
		local to = op >= 18 and not u
		local a = lane(n, 2 * bits, from)
		local rounds = op % 2 == 1
		local function f(i: number): (number, number)
			local lo, hi = a(i)
			lo, hi = shiftBy(lo, hi, -by, 2 * bits, from, rounds, false, from)
			if saturates then
				return saturate(lo, hi, bits, from, to)
			end
			return lo, hi
		end
		if scalar then
			return build(d, bits, bits // 8, clear, f)
		end
		return narrowed(d, bits, high, clear, f)
	end

	--- `addv`, `saddlv`, `smaxv` and the rest: 0 adds, 1 is the maximum, 2 the minimum.
	function vector.across(
		kind: number,
		signed: boolean,
		bits: number,
		bytes: number,
		to: number,
		d: number,
		n: number
	): Step
		local a = lane(n, bits, signed)
		local count = bytes * 8 // bits
		return build(d, to, to // 8, true, function()
			local lo, hi = a(0)
			for i = 1, count - 1 do
				local blo, bhi = a(i)
				if kind == 0 then
					lo, hi = add(lo, hi, blo, bhi)
				elseif less(lo, hi, blo, bhi) == (kind == 1) then
					lo, hi = blo, bhi
				end
			end
			return lo, hi
		end)
	end

	--- `uzp`, `trn` and `zip`, as 1, 2 and 3; `second` gives the `2` forms.
	function vector.permuted(
		kind: number,
		second: boolean,
		bits: number,
		bytes: number,
		n: number,
		m: number
	): Lane
		local a, b = lane(n, bits, false), lane(m, bits, false)
		local count = bytes * 8 // bits
		local half, more = count // 2, if second then 1 else 0
		return function(i)
			if kind == 1 then
				return (if i < half then a else b)(i % half * 2 + more)
			elseif kind == 2 then
				return (if i % 2 == 0 then a else b)(i - i % 2 + more)
			end
			return (if i % 2 == 0 then a else b)(i // 2 + more * half)
		end
	end

	--- Bytes from `n` on, then from `m`.
	function vector.extract(
		bytes: number,
		clear: boolean,
		d: number,
		n: number,
		m: number,
		by: number
	): Step
		local a, b = lane(n, 8, false), lane(m, 8, false)
		return build(d, 8, bytes, clear, function(i)
			i += by
			if i < bytes then
				return a(i)
			end
			return b(i - bytes)
		end)
	end

	--- Table lookup in `size` bytes starting at each of `tables`, 16 or 8 bytes apiece.
	function vector.tables(
		bytes: number,
		clear: boolean,
		d: number,
		tables: { number },
		each16: number,
		m: number,
		keeps: boolean
	): Step
		local index, old = lane(m, 8, false), lane(d, 8, false)
		return build(d, 8, bytes, clear, function(i)
			local at = index(i)
			local from = tables[at // each16 + 1]
			if from then
				at %= each16
				return bit32.extract(r[from + at // 4], at % 4 * 8, 8), 0
			elseif keeps then
				return old(i)
			end
			return 0, 0
		end)
	end

	--- `value` in every element.
	function vector.fill(d: number, bits: number, bytes: number, clear: boolean, value: Lane): Step
		return build(d, bits, bytes, clear, function()
			return value(0)
		end)
	end

	--- Writes element `index` and leaves the others.
	function vector.insert(d: number, bits: number, index: number, lo: number, hi: number)
		if bits == 64 then
			r[d + 2 * index], r[d + 2 * index + 1] = lo, hi
			return
		end
		local per = 32 // bits
		local w = d + index // per
		r[w] = if bits == 32
			then lo
			else bit32.replace(r[w], lo % 2 ^ bits, index % per * bits, bits)
	end

	--- `movi`, `mvni`, `orr`, `bic` and `fmov`, from the encoding's `cmode` and 8 bits.
	function vector.immediate(
		inverts: boolean,
		cmode: number,
		value: number,
		bytes: number,
		clear: boolean,
		d: number,
		half: boolean?
	): Step
		local lo: number, hi: number?
		local merges = cmode < 12 and cmode % 2 == 1
		if cmode < 8 then
			lo = value * 2 ^ (cmode // 2 * 8)
		elseif cmode < 12 then
			lo = value * 2 ^ (cmode // 2 % 2 * 8) * 0x10001
		elseif cmode < 14 then
			lo = if cmode == 12 then value * 0x100 + 0xFF else value * 0x10000 + 0xFFFF
		elseif cmode == 14 and not inverts then
			lo = value * 0x1010101
		elseif cmode == 14 then
			local up = 0
			lo = 0
			for bit = 0, 3 do
				lo += bit32.extract(value, bit) * 0xFF * 2 ^ (8 * bit)
				up += bit32.extract(value, bit + 4) * 0xFF * 2 ^ (8 * bit)
			end
			hi = up
		elseif inverts then
			lo, hi = ArmUnit.expand(value, 64)
		else
			lo = ArmUnit.expand(value, if half then 16 else 32)
			lo *= if half then 0x10001 else 1
		end
		if inverts and cmode < 14 then
			lo = bit32.bnot(lo)
		end
		local top = hi or lo
		return build(d, 32, bytes, clear, function(i)
			local word = if i % 2 == 0 then lo else top
			if merges then
				word = if inverts then bit32.band(r[d + i], word) else bit32.bor(r[d + i], word)
			end
			return word, 0
		end)
	end

	--- Moves whole registers, `groups` of them at a time with their elements interleaved.
	--- Returns what does so at an address.
	function vector.structures(
		loads: boolean,
		groups: { { number } },
		bits: number,
		bytes: number,
		clear: boolean
	): (number) -> ()
		local size, count = bits // 8, bytes * 8 // bits
		local load, store = ArmState.loader(cpu, size, false), ArmState.storer(cpu, size)
		return function(base)
			local offset = 0
			for _, group in groups do
				for i = 0, count - 1 do
					for _, at in group do
						if loads then
							local lo, hi = load(base, offset)
							vector.insert(at, bits, i, lo, hi)
						else
							store(base, offset, lane(at, bits, false)(i))
						end
						offset += size
					end
				end
				if loads and clear and bytes == 8 then
					for _, at in group do
						r[at + 2], r[at + 3] = 0, 0
					end
				end
			end
		end
	end

	--- Moves one element of each register, or with no `index` loads it into every one.
	function vector.oneLane(
		loads: boolean,
		registers: { number },
		bits: number,
		index: number?,
		bytes: number,
		clear: boolean
	): (number) -> ()
		local size, one = bits // 8, index or 0
		local load, store = ArmState.loader(cpu, size, false), ArmState.storer(cpu, size)
		return function(base)
			for k, at in registers do
				local offset = (k - 1) * size
				if not loads then
					store(base, offset, lane(at, bits, false)(one))
					continue
				end
				local lo, hi = load(base, offset)
				if index then
					vector.insert(at, bits, one, lo, hi)
				else
					vector.fill(at, bits, bytes, clear, function()
						return lo, hi
					end)()
				end
			end
		end
	end

	-- Floats.

	local comparisons: { [string]: (number) -> boolean } = {
		eq = function(order)
			return order == 2
		end,
		gt = function(order)
			return order == 0
		end,
		ge = function(order)
			return order % 2 == 0
		end,
		lt = function(order)
			return order == 1
		end,
		le = function(order)
			return order == 1 or order == 2
		end,
	}

	local function compared(kind: string, bits: number, magnitudes: boolean): ArmUnit.Two
		local compare, holds = unit.compare(bits, kind ~= "eq"), comparisons[kind]
		local abs = unit.abs(bits)
		return function(alo, ahi, blo, bhi)
			if magnitudes then
				alo, ahi = abs(alo, ahi)
				blo, bhi = abs(blo, bhi)
			end
			return pick(holds(compare(alo, ahi, blo, bhi)))
		end
	end

	--- What an instruction with two float operands does to a pair of elements.
	function vector.floatTwo(name: string, bits: number): ArmUnit.Two?
		if name == "maxnm" or name == "minnm" then
			return unit.two(string.sub(name, 1, 3), bits, ArmUnit.NUMBER)
		elseif name == "abd" then
			local subtract, abs = unit.two("sub", bits), unit.abs(bits)
			return function(alo, ahi, blo, bhi)
				return abs(subtract(alo, ahi, blo, bhi))
			end
		elseif name == "mulx" or name == "recps" or name == "rsqrts" then
			return unit.step(name, bits)
		elseif string.sub(name, 1, 1) == "c" then
			return compared(string.sub(name, 3), bits, false)
		elseif string.sub(name, 1, 2) == "ac" then
			return compared(string.sub(name, 3), bits, true)
		end
		return unit.two(name, bits)
	end

	function vector.float(
		name: string,
		bits: number,
		bytes: number,
		clear: boolean,
		d: number,
		n: number,
		m: number,
		index: number?
	): Step?
		local a, c = lane(n, bits, false), lane(d, bits, false)
		local b = if index then each(m, bits, false, index) else lane(m, bits, false)
		if name == "mla" or name == "mls" then
			local fused = unit.fma(bits, if name == "mls" then 1 else 0)
			return build(d, bits, bytes, clear, function(i)
				local alo, ahi = a(i)
				local blo, bhi = b(i)
				local clo, chi = c(i)
				return fused(alo, ahi, blo, bhi, clo, chi)
			end)
		end
		local f = vector.floatTwo(name, bits)
		if not f then
			return nil
		end
		return build(d, bits, bytes, clear, function(i)
			local alo, ahi = a(i)
			local blo, bhi = b(i)
			return f(alo, ahi, blo, bhi)
		end)
	end

	--- `fmlal` and `fmlsl`: f16 products added to f32, from the low or the high half.
	function vector.floatHalves(
		minus: boolean,
		high: boolean,
		bytes: number,
		clear: boolean,
		d: number,
		n: number,
		m: number,
		index: number?
	): Step
		local first = if high then bytes // 4 else 0
		local a = lane(n, 16, false, first)
		local b = if index then each(m, 16, false, index) else lane(m, 16, false, first)
		local fused = unit.fmaHalves(minus)
		return build(d, 32, bytes, clear, function(i)
			local x, y = a(i), b(i)
			return fused(x, y, r[d + i]), 0
		end)
	end

	--- `bfmlalb` and `bfmlalt`, on every second half from `first`.
	function vector.brainLong(
		d: number,
		n: number,
		m: number,
		first: number,
		index: number?,
		minus: boolean?
	): Step
		local a = lane(n, 16, false)
		local b = if index then each(m, 16, false, index) else lane(m, 16, false)
		local fused = unit.fma(32, if minus then 1 else 0)
		return build(d, 32, 16, true, function(i)
			local at = 2 * i + first
			return fused(a(at) * 0x10000, 0, b(at) * 0x10000, 0, r[d + i], 0)
		end)
	end

	--- `bfcvtn` and `bfcvtn2`.
	function vector.brainNarrow(high: boolean, clear: boolean, d: number, n: number): Step
		return narrowed(d, 16, high, clear, function(i)
			return unit.brain(r[n + i])
		end)
	end

	--- `faddp` and the like on whole registers.
	function vector.floatPairs(
		name: string,
		bits: number,
		bytes: number,
		clear: boolean,
		d: number,
		n: number,
		m: number
	): Step?
		local a, b = lane(n, bits, false), lane(m, bits, false)
		local f = vector.floatTwo(name, bits)
		local half = bytes * 8 // bits // 2
		if not f then
			return nil
		end
		return build(d, bits, bytes, clear, function(i)
			local from = if i < half then a else b
			i = i % half * 2
			local alo, ahi = from(i)
			local blo, bhi = from(i + 1)
			return f(alo, ahi, blo, bhi)
		end)
	end

	--- All of a register into one float, in pairs as the hardware goes.
	function vector.floatAcross(
		name: string,
		bits: number,
		bytes: number,
		d: number,
		n: number
	): Step?
		local f = vector.floatTwo(name, bits)
		if not f then
			return nil
		end
		local a = lane(n, bits, false)
		local function reduce(first: number, count: number): (number, number)
			if count == 1 then
				return a(first)
			end
			local half = count // 2
			local alo, ahi = reduce(first, half)
			local blo, bhi = reduce(first + half, half)
			return f(alo, ahi, blo, bhi)
		end
		return build(d, bits, bits // 8, true, function()
			return reduce(0, bytes * 8 // bits)
		end)
	end

	--- Applies `f` to each element of `from` bits, giving ones of `bits`.
	function vector.each1(
		d: number,
		bits: number,
		bytes: number,
		clear: boolean,
		n: number,
		signed: boolean,
		f: Pair
	): Step
		local a = lane(n, bits, signed)
		return build(d, bits, bytes, clear, function(i)
			return f(a(i))
		end)
	end

	--- A comparison with zero.
	function vector.floatZero(
		kind: string,
		bits: number,
		bytes: number,
		clear: boolean,
		d: number,
		n: number
	): Step
		local f = compared(kind, bits, false)
		return vector.each1(d, bits, bytes, clear, n, false, function(lo, hi)
			return f(lo, hi, 0, 0)
		end)
	end

	--- `fcvtl` and `fcvtn`, and `fcvtxn` with `odd`.
	function vector.floatLong(
		from: number,
		high: boolean,
		clear: boolean,
		d: number,
		n: number
	): Step
		local a = lane(n, from, false, if high then 64 // from else 0)
		local f = unit.convert(from, 2 * from)
		return build(d, 2 * from, 16, clear, function(i)
			return f(a(i))
		end)
	end

	function vector.floatNarrow(
		to: number,
		high: boolean,
		clear: boolean,
		d: number,
		n: number,
		odd: boolean
	): Step
		local a = lane(n, 2 * to, false)
		local f = if odd then unit.narrowOdd else unit.convert(2 * to, to)
		return narrowed(d, to, high, clear, function(i)
			return f(a(i))
		end)
	end

	return vector
end

export type Vector = typeof(ArmVector.new((nil :: any) :: ArmState.Cpu, false))

return ArmVector
