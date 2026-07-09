--!strict
-- SVE's interpreted integer instructions that work lane by lane, and the ones that widen or narrow.
local ArmExtension = require("./ArmExtension")
local ArmState = require("./ArmState")
local Int64 = require("./Int64")
local ScalableCode = require("./ScalableCode")
local ScalableState = require("./ScalableState")

type Step = ArmState.Step
type Operand = ScalableCode.Operand
type Lane = ScalableState.Lane
-- What a lane becomes: from the two operands, then the lane as it was.
type Element = (number, number, number, number, number, number) -> (number, number)

local TWO_32 = 4294967296
local SIGN, ONES = 0x80000000, 0xFFFFFFFF

local add, sub, mul = ArmState.add, ArmState.sub, ArmState.mul
local shl, shr, sar = ArmState.shl, ArmState.shr, ArmState.sar
local less = ArmState.less

-- NEON's opcodes for three registers of one shape, 32 more for the unsigned half.
local SAME: { [string]: number } = {
	shadd = 0,
	uhadd = 32,
	sqadd = 1,
	uqadd = 33,
	srhadd = 2,
	urhadd = 34,
	shsub = 4,
	uhsub = 36,
	sqsub = 5,
	uqsub = 37,
	smax = 12,
	umax = 44,
	smin = 13,
	umin = 45,
	sabd = 14,
	uabd = 46,
	saba = 15,
	uaba = 47,
	add = 16,
	sub = 48,
	mla = 18,
	mls = 50,
	mul = 19,
	pmul = 51,
	sqshl = 9,
	uqshl = 41,
	srshl = 10,
	urshl = 42,
	sqrshl = 11,
	uqrshl = 43,
}

-- Those that take their operands the other way round.
local REVERSED: { [string]: string } = {}
for _, name in
	string.split(
		"sub sdiv udiv asr lsl lsr shsub uhsub sqsub uqsub srshl urshl sqshl uqshl sqrshl uqrshl",
		" "
	)
do
	REVERSED[name .. "r"] = name
end

local ScalableLanes = {}

function ScalableLanes.new(state: ScalableState.State)
	local r, vector, unit = state.r, state.vector, state.unit
	local lanes, slot = state.lanes, state.slot
	local extension = ArmExtension.new(state.cpu, vector)

	-- `z` plus or minus the high half of twice `x * y`, saturated once.
	local function doubledHigh(bits: number, rounds: boolean, minus: boolean): Element
		if bits < 64 then
			return function(alo, ahi, blo, bhi, clo, chi)
				local lo, hi = mul(alo, ahi, blo, bhi)
				clo, chi = shl(clo, chi, bits - 1)
				lo, hi = (if minus then sub else add)(clo, chi, lo, hi)
				lo, hi = add(lo, hi, if rounds then 2 ^ (bits - 2) else 0, 0)
				lo, hi = sar(lo, hi, bits - 1)
				return vector.saturate(lo, hi, bits, true, true)
			end
		end
		return function(alo, ahi, blo, bhi, clo, chi)
			local p: { number } = { Int64.muls(alo, ahi, blo, bhi) }
			local carry = if minus then 1 else 0
			for w = 1, 4 do
				local word = if minus then bit32.bnot(p[w]) else p[w]
				local sum = word + carry + (if rounds and w == 2 then 0x40000000 else 0)
				p[w], carry = sum % TWO_32, sum // TWO_32
			end
			local lo = bit32.bor(p[2] // SIGN, p[3] * 2 % TWO_32)
			local hi = bit32.bor(p[3] // SIGN, p[4] * 2 % TWO_32)
			local top = bit32.arshift(p[4], 31)
			lo += clo
			hi += chi + lo // TWO_32
			top = (top + bit32.arshift(chi, 31) + hi // TWO_32) % TWO_32
			lo, hi = lo % TWO_32, hi % TWO_32
			if top == bit32.arshift(hi, 31) then
				return lo, hi
			elseif top >= SIGN then
				return 0, SIGN
			end
			return ONES, SIGN - 1
		end
	end

	-- How far a lane shifts: a signed amount that is past the lane's size is as far as it goes.
	local function near(lo: number, hi: number): number
		if hi >= SIGN then
			return if hi == ONES and lo >= TWO_32 - 100 then lo - TWO_32 else -100
		end
		return if hi == 0 and lo < 100 then lo else 100
	end

	local function shifted(name: string, bits: number): Element
		return function(alo, ahi, blo, bhi)
			local by = if bhi > 0 or blo >= bits then bits else blo
			if name == "asr" then
				return sar(alo, ahi, by)
			end
			return (if name == "lsl" then shl else shr)(alo, ahi, by)
		end
	end

	local function count(lo: number): number
		local n = 0
		while lo > 0 do
			lo = bit32.band(lo, lo - 1)
			n += 1
		end
		return n
	end

	local function gathered(name: string, bits: number): Element
		local move = if name == "bdep" then Int64.pdep else Int64.pext
		return function(alo, ahi, blo, bhi)
			local lo, hi = move(alo, ahi, blo, bhi)
			if name == "bgrp" then
				local rest, top = bit32.bnot(blo), bit32.bnot(bhi)
				if bits < 64 then
					rest, top = rest % 2 ^ bits, 0
				end
				rest, top = move(alo, ahi, rest, top)
				rest, top = shl(rest, top, count(blo) + count(bhi))
				return bit32.bor(lo, rest), bit32.bor(hi, top)
			end
			return lo, hi
		end
	end

	local function logic(name: string): Element?
		local inverts = name == "bic" or name == "orn" or name == "eon"
		local f = ({
			["and"] = bit32.band,
			bic = bit32.band,
			orr = bit32.bor,
			orn = bit32.bor,
			eor = bit32.bxor,
			eon = bit32.bxor,
		})[name]
		if not f then
			return nil
		end
		return function(alo, ahi, blo, bhi)
			if inverts then
				blo, bhi = bit32.bnot(blo), bit32.bnot(bhi)
			end
			return f(alo, blo), f(ahi, bhi)
		end
	end

	-- What NEON has no 64-bit lanes for.
	local function wide(name: string, signed: boolean): Element?
		local before = if signed then less else ArmState.below
		local half = if signed then sar else shr
		local kind = string.sub(name, 2)
		if kind == "max" or kind == "min" then
			return function(alo, ahi, blo, bhi)
				if before(alo, ahi, blo, bhi) == (kind == "max") then
					return blo, bhi
				end
				return alo, ahi
			end
		elseif kind == "abd" or kind == "aba" then
			return function(alo, ahi, blo, bhi, clo, chi)
				if before(alo, ahi, blo, bhi) then
					alo, ahi, blo, bhi = blo, bhi, alo, ahi
				end
				local lo, hi = sub(alo, ahi, blo, bhi)
				if kind == "aba" then
					return add(clo, chi, lo, hi)
				end
				return lo, hi
			end
		elseif kind == "hadd" or kind == "rhadd" or kind == "hsub" then
			-- The sum's top bit would be lost, so the halves are added.
			return function(alo, ahi, blo, bhi)
				local dlo, dhi = half(bit32.bxor(alo, blo), bit32.bxor(ahi, bhi), 1)
				if kind == "hadd" then
					return add(bit32.band(alo, blo), bit32.band(ahi, bhi), dlo, dhi)
				elseif kind == "rhadd" then
					return sub(bit32.bor(alo, blo), bit32.bor(ahi, bhi), dlo, dhi)
				end
				return sub(
					dlo,
					dhi,
					bit32.band(bit32.bnot(alo), blo),
					bit32.band(bit32.bnot(ahi), bhi)
				)
			end
		end
		return nil
	end

	-- What two operands give, and whether their lanes are signed.
	local function pair(name: string, bits: number): (Element?, boolean)
		local signed = string.sub(name, 1, 1) == "s"
		local alone = if bits == 64 then wide(name, signed) else nil
		if alone then
			return alone, signed
		end
		local op = SAME[name]
		if op then
			local f = vector.element(op >= 32, op % 32, bits)
			if f and op % 32 >= 9 and op % 32 <= 11 then
				local run = f
				return function(alo, ahi, blo, bhi)
					return run(alo, ahi, near(blo, bhi) % 256, 0, 0, 0)
				end,
					signed
			end
			return f, signed
		elseif name == "asr" or name == "lsl" or name == "lsr" then
			return shifted(name, bits), name == "asr"
		elseif name == "sdiv" or name == "udiv" then
			return function(alo, ahi, blo, bhi)
				return ArmState.divide(alo, ahi, blo, bhi, signed)
			end,
				signed
		elseif name == "smulh" or name == "umulh" then
			if bits < 64 then
				return function(alo, ahi, blo, bhi)
					local lo, hi = mul(alo, ahi, blo, bhi)
					return shr(lo, hi, bits)
				end,
					signed
			end
			local multiply = if signed then Int64.muls else Int64.mulu
			return function(alo, ahi, blo, bhi)
				local _, _, lo, hi = multiply(alo, ahi, blo, bhi)
				return lo, hi
			end,
				signed
		elseif name == "sqdmulh" or name == "sqrdmulh" then
			local f = doubledHigh(bits, name == "sqrdmulh", false)
			return function(alo, ahi, blo, bhi)
				return f(alo, ahi, blo, bhi, 0, 0)
			end, true
		elseif name == "sqrdmlah" or name == "sqrdmlsh" then
			return doubledHigh(bits, true, name == "sqrdmlsh"), true
		elseif name == "bdep" or name == "bext" or name == "bgrp" then
			return gathered(name, bits), false
		end
		return logic(name), false
	end

	-- Bits in the opposite order.
	local function turned(lo: number, hi: number, bits: number): (number, number)
		local rlo, rhi = 0, 0
		for bit = 0, 31 do
			rhi = bit32.replace(rhi, bit32.extract(lo, bit), 31 - bit)
			rlo = bit32.replace(rlo, bit32.extract(hi, bit), 31 - bit)
		end
		return shr(rlo, rhi, 64 - bits)
	end

	local function zeros(lo: number, hi: number, bits: number): number
		if bits == 64 then
			return if hi > 0 then bit32.countlz(hi) else 32 + bit32.countlz(lo)
		end
		return bit32.countlz(lo) - 32 + bits
	end

	-- What one operand gives, and whether its lanes are signed.
	local function single(
		name: string,
		bits: number
	): (((number, number) -> (number, number))?, boolean)
		local size = ({ b = 8, h = 16, w = 32 })[string.sub(name, 4)]
		if name == "abs" or name == "neg" or name == "sqabs" or name == "sqneg" then
			local saturates = string.sub(name, 1, 2) == "sq"
			local always = string.sub(name, -1) == "g"
			return function(lo, hi)
				if always or hi >= SIGN then
					if saturates then
						return vector.saturatingAdd(0, 0, lo, hi, bits, true, true)
					end
					return sub(0, 0, lo, hi)
				end
				return lo, hi
			end,
				true
		elseif name == "not" then
			return function(lo, hi)
				return bit32.bnot(lo), bit32.bnot(hi)
			end, false
		elseif name == "cnot" then
			return function(lo, hi)
				return if lo == 0 and hi == 0 then 1 else 0, 0
			end, false
		elseif name == "cnt" then
			return function(lo, hi)
				return count(lo) + count(hi), 0
			end, false
		elseif name == "clz" then
			return function(lo, hi)
				return zeros(lo, hi, bits), 0
			end, false
		elseif name == "cls" then
			return function(lo, hi)
				local sign = bit32.arshift(hi, 31)
				return zeros(bit32.bxor(lo, sign), bit32.bxor(hi, sign), bits) - 1, 0
			end,
				true
		elseif name == "rbit" then
			return function(lo, hi)
				return turned(lo, hi, bits)
			end, false
		elseif name == "revb" or name == "revh" or name == "revw" then
			local piece = size
			return function(lo, hi)
				local rlo, rhi = 0, 0
				for _ = 1, bits // piece do
					rlo, rhi = shl(rlo, rhi, piece)
					rlo += if piece == 32 then lo else lo % 2 ^ piece
					lo, hi = shr(lo, hi, piece)
				end
				return rlo, rhi
			end,
				false
		elseif size and string.find(name, "^[su]xt") then
			local extend = if string.sub(name, 1, 1) == "s" then sar else shr
			return function(lo, hi)
				lo, hi = shl(lo, hi, 64 - size)
				return extend(lo, hi, 64 - size)
			end,
				false
		elseif name == "urecpe" or name == "ursqrte" then
			local estimate = unit.estimate(name == "ursqrte")
			return function(lo)
				return estimate(lo), 0
			end, false
		end
		return nil, false
	end

	-- `d = f(a, b, c)`, where `c` is the lane as it was.
	local function two(
		d: Operand,
		p: Operand?,
		bits: number,
		f: Element,
		a: Lane,
		b: Lane,
		c: Lane
	): Step
		return state.lanesInto(d, p, bits, function(k)
			local alo, ahi = a(k)
			local blo, bhi = b(k)
			local clo, chi = c(k)
			return f(alo, ahi, blo, bhi, clo, chi)
		end)
	end

	-- Dot products and matrices: `per` products of narrow lanes in each sum.
	local function dot(name: string, ops: { Operand }): Step?
		local d, n, m = ops[1], ops[2], ops[3]
		local first = string.sub(name, 1, 1) == "s"
		local second = if string.sub(name, 1, 2) == "us"
			then true
			elseif string.sub(name, 1, 2) == "su" then false
			else first
		if string.sub(name, -5) == "smmla" or name == "ummla" then
			return extension.matrix(first, second, slot(d), slot(n), slot(m))
		end
		local bits, narrow = d.bits, n.bits
		local per = bits // narrow
		local a = lanes(n, narrow, first)
		local b = state.lane(slot(m), narrow, second)
		local c = lanes(d, bits, false)
		return state.lanesInto(d, nil, bits, function(k)
			local lo, hi = c(k)
			local from = per * (m.index or k)
			for i = 0, per - 1 do
				local alo, ahi = a(per * k + i)
				local blo, bhi = b(from + i)
				alo, ahi = mul(alo, ahi, blo, bhi)
				lo, hi = add(lo, hi, alo, ahi)
			end
			return lo, hi
		end)
	end

	-- `cdot`, `cmla` and `sqrdcmlah`, turned by quarters.
	local function complex(name: string, ops: { Operand }): Step?
		local d, n, m = ops[1], ops[2], ops[3]
		local turn, bits = ops[4].value // 90, d.bits
		local odd = turn % 2
		if name == "cdot" then
			local narrow = bits // 4
			local a, b = lanes(n, narrow, true), state.lane(slot(m), narrow, true)
			local c = lanes(d, bits, false)
			local minus = turn == 0 or turn == 3
			return state.lanesInto(d, nil, bits, function(k)
				local lo, hi = c(k)
				for i = 0, 3 do
					local alo, ahi = a(4 * k + i)
					local blo, bhi = b(4 * (m.index or k) + bit32.bxor(i, odd))
					alo, ahi = mul(alo, ahi, blo, bhi)
					lo, hi = (if minus and i % 2 == 1 then sub else add)(lo, hi, alo, ahi)
				end
				return lo, hi
			end)
		end
		local a, b = lanes(n, bits, true), state.lane(slot(m), bits, true)
		local c = lanes(d, bits, true)
		local plus = if name == "cmla"
			then vector.element(false, 18, bits)
			else doubledHigh(bits, true, false)
		local minus = if name == "cmla"
			then vector.element(true, 18, bits)
			else doubledHigh(bits, true, true)
		return state.lanesInto(d, nil, bits, function(k)
			local half, imaginary = k // 2, k % 2
			local alo, ahi = a(2 * half + odd)
			local blo, bhi = b(2 * (m.index or half) + bit32.bxor(odd, imaginary))
			local clo, chi = c(k)
			local takes = if imaginary == 0 then turn == 1 or turn == 2 else turn >= 2
			return (if takes then minus else plus :: any)(alo, ahi, blo, bhi, clo, chi)
		end)
	end

	-- What four registers' lanes give, all taken as 64 bits.
	local function bitwise(name: string, ops: { Operand }): Step?
		local n, m, k = slot(ops[2]), slot(ops[3]), slot(ops[4])
		local function f(a: number, b: number, c: number): number
			if name == "eor3" then
				return bit32.bxor(a, b, c)
			elseif name == "bcax" then
				return bit32.bxor(a, bit32.band(b, bit32.bnot(c)))
			end
			if name == "bsl1n" then
				a = bit32.bnot(a)
			elseif name == "bsl2n" then
				b = bit32.bnot(b)
			end
			local word = bit32.bor(bit32.band(a, c), bit32.band(b, bit32.bnot(c)))
			return if name == "nbsl" then bit32.bnot(word) else word
		end
		return state.lanesInto(ops[1], nil, 32, function(i)
			return f(r[n + i], r[m + i], r[k + i]), 0
		end)
	end

	-- Results half as wide: in the even lanes above zeros, or in the odd ones above what was there.
	local function apart(d: Operand, top: boolean, f: Lane): Step
		local old = lanes(d, d.bits, false)
		return state.lanesInto(d, nil, d.bits, function(k)
			if (k % 2 == 1) == top then
				return f(k // 2)
			elseif top then
				return old(k)
			end
			return 0, 0
		end)
	end

	local function narrow(name: string, top: boolean, ops: { Operand }): Step?
		local d, n = ops[1], ops[2]
		local bits = d.bits
		local takes, how = string.match(name, "^([su])qxt(u?)n$")
		if takes then
			local from = takes == "s"
			local a = lanes(n, 2 * bits, from)
			return apart(d, top, function(k)
				local lo, hi = a(k)
				return vector.saturate(lo, hi, bits, from, from and how == "")
			end)
		end
		local kind, rounds, unsigned = string.match(name, "^([su]?)q?(r?)shr(u?)n$")
		if kind then
			local from = kind == "s"
			local by = ops[3].value
			local a = lanes(n, 2 * bits, from)
			return apart(d, top, function(k)
				local lo, hi = a(k)
				lo, hi = vector.shiftBy(lo, hi, -by, 2 * bits, from, rounds == "r", false, from)
				if kind == "" then
					return lo, hi
				end
				return vector.saturate(lo, hi, bits, from, from and unsigned == "")
			end)
		end
		local up, op = string.match(name, "^(r?)(%a%a%a)hn$")
		if not up then
			return nil
		end
		local a, b = lanes(n, 2 * bits, false), lanes(ops[3], 2 * bits, false)
		return apart(d, top, function(k)
			local alo, ahi = a(k)
			local blo, bhi = b(k)
			local lo, hi = (if op == "add" then add else sub)(alo, ahi, blo, bhi)
			lo, hi = add(lo, hi, if up == "r" then 2 ^ (bits - 1) else 0, 0)
			return shr(lo, hi, bits)
		end)
	end

	-- Results twice as wide, from every other lane of the operands.
	local function long(name: string, first: number, second: number, ops: { Operand }): Step?
		local d, n, m = ops[1], ops[2], ops[3]
		local bits = d.bits
		local half = bits // 2
		local signed = string.sub(name, 1, 1) == "s"
		local function every(op: Operand, from: number): Lane
			local get = lanes(op, half, signed)
			return function(k)
				return get(2 * k + from)
			end
		end
		local adds = string.match(name, "^[su](%a%a%a)w$")
		if adds then
			local a, b = lanes(n, bits, signed), every(m, second)
			return two(d, nil, bits, if adds == "add" then add else sub, a, b, a)
		elseif string.sub(name, 2) == "shll" then
			local a, by = every(n, first), m.value
			return state.lanesInto(d, nil, bits, function(k)
				local lo, hi = a(k)
				return shl(lo, hi, by)
			end)
		end
		local doubles = string.sub(name, 1, 4) == "sqdm"
		local kind = string.match(name, if doubles then "^sqdm(%a%a)l$" else "^[su](%a+)l$")
		local function doubled(alo: number, ahi: number, blo: number, bhi: number): (number, number)
			local lo, hi = mul(alo, ahi, blo, bhi)
			return vector.saturatingAdd(lo, hi, lo, hi, bits, true, false)
		end
		local f = ({
			add = add,
			sub = sub,
			abd = vector.difference,
			aba = function(alo, ahi, blo, bhi, clo, chi)
				local lo, hi = vector.difference(alo, ahi, blo, bhi)
				return add(clo, chi, lo, hi)
			end,
			ul = doubled,
			mul = mul,
			mla = function(alo, ahi, blo, bhi, clo, chi)
				local lo, hi = mul(alo, ahi, blo, bhi)
				return add(clo, chi, lo, hi)
			end,
			mls = function(alo, ahi, blo, bhi, clo, chi)
				local lo, hi = mul(alo, ahi, blo, bhi)
				return sub(clo, chi, lo, hi)
			end,
			la = function(alo, ahi, blo, bhi, clo, chi)
				local lo, hi = doubled(alo, ahi, blo, bhi)
				return vector.saturatingAdd(clo, chi, lo, hi, bits, true, false)
			end,
			ls = function(alo, ahi, blo, bhi, clo, chi)
				local lo, hi = doubled(alo, ahi, blo, bhi)
				return vector.saturatingAdd(clo, chi, lo, hi, bits, true, true)
			end,
		} :: { [string]: Element })[kind or ""]
		if not f or not m then
			return nil
		end
		local b = if m.index then lanes(m, half, signed) else every(m, second)
		return two(d, nil, bits, f, every(n, first), b, lanes(d, bits, true))
	end

	-- `adclb`, `sbclb` and the `t` ones: a carry goes in and out through odd lanes.
	local function carried(minus: boolean, first: number, ops: { Operand }): Step
		local d, n, m = ops[1], ops[2], ops[3]
		local bits = d.bits
		local a, b, c = lanes(d, bits, false), lanes(n, bits, false), lanes(m, bits, false)
		return state.lanesInto(d, nil, 64, function(k)
			local i = if bits == 64 then 0 else 2 * k
			local alo, ahi = a(i)
			local blo: number, bhi: number = b(i + first)
			local start = c(i + 1)
			if minus then
				blo, bhi = bit32.bnot(blo), bit32.bnot(bhi)
			end
			local lo, hi, carry = ArmState.addCarry(alo, ahi, blo, bhi, start % 2, bits == 64)
			if bits == 32 then
				return lo, carry
			elseif k == 1 then
				return carry, 0
			end
			return lo, hi
		end)
	end

	local function product(first: number, ops: { Operand }): Step
		local d, n, m = ops[1], ops[2], ops[3]
		local bits = d.bits
		if bits == 128 then
			local x, y, to = slot(n) + 2 * first, slot(m) + 2 * first, slot(d)
			return function()
				local a, b, c, e = vector.polynomial(r[x], r[x + 1], r[y], r[y + 1])
				r[to], r[to + 1], r[to + 2], r[to + 3] = a, b, c, e
				return nil
			end
		end
		local a, b = lanes(n, bits // 2, false), lanes(m, bits // 2, false)
		return state.lanesInto(d, nil, bits, function(k)
			local alo, ahi = a(2 * k + first)
			local blo, bhi = b(2 * k + first)
			local lo, hi = vector.polynomial(alo, ahi, blo, bhi)
			return lo, hi
		end)
	end

	local function widening(name: string, ops: { Operand }): Step?
		local d, n, m = ops[1], ops[2], ops[3]
		if string.find(name, "^[su]unpk") then
			local half = d.bits // 2
			local from = if string.sub(name, -2) == "hi" then 8 * state.size // d.bits else 0
			return state.lanesInto(
				d,
				nil,
				d.bits,
				state.lane(slot(n), half, string.sub(name, 1, 1) == "s", from)
			)
		elseif name == "eorbt" or name == "eortb" then
			local top = if name == "eortb" then 1 else 0
			local a, b, c =
				lanes(n, d.bits, false), lanes(m, d.bits, false), lanes(d, d.bits, false)
			return state.lanesInto(d, nil, d.bits, function(k)
				if k % 2 ~= top then
					return c(k)
				end
				local alo, ahi = a(k)
				local blo, bhi = b(bit32.bxor(k, 1))
				return bit32.bxor(alo, blo), bit32.bxor(ahi, bhi)
			end)
		end
		local both = string.match(name, "^(%a+l)bt$")
		if both then
			return long(both, 0, 1, ops)
		elseif name == "ssubltb" then
			return long("ssubl", 1, 0, ops)
		end
		local base, half = string.sub(name, 1, -2), string.sub(name, -1)
		if half ~= "b" and half ~= "t" then
			return nil
		end
		local first = if half == "t" then 1 else 0
		if base == "adcl" or base == "sbcl" then
			return carried(base == "sbcl", first, ops)
		elseif base == "pmull" then
			return product(first, ops)
		elseif string.sub(base, -1) == "n" then
			return narrow(base, half == "t", ops)
		end
		return long(base, first, first, ops)
	end

	-- Shifts by a number that say how in their name, on `n` or into `d`.
	local function byNumber(name: string, d: Operand, p: Operand?, n: Operand, by: number): Step?
		local bits = d.bits
		local signed = string.sub(name, 1, 1) == "s"
		if name == "asrd" then
			local a = lanes(n, bits, true)
			return state.lanesInto(d, p, bits, function(k)
				local lo, hi = a(k)
				if by == bits then
					return 0, 0
				elseif hi >= SIGN then
					local low, high = shl(1, 0, by)
					low, high = sub(low, high, 1, 0)
					lo, hi = add(lo, hi, low, high)
				end
				return sar(lo, hi, by)
			end)
		elseif name == "sri" or name == "sli" then
			local move = if name == "sri" then shr else shl
			local a, c = lanes(n, bits, false), lanes(d, bits, false)
			local ones, top = ONES, ONES
			if bits < 64 then
				ones, top = 2 ^ bits - 1, 0
			end
			ones, top = move(ones, top, by)
			return state.lanesInto(d, p, bits, function(k)
				local lo, hi = a(k)
				lo, hi = move(lo, hi, by)
				local clo, chi = c(k)
				return bit32.bor(lo, bit32.band(clo, bit32.bnot(ones))),
					bit32.bor(hi, bit32.band(chi, bit32.bnot(top)))
			end)
		elseif name == "sqshlu" then
			local a = lanes(n, bits, signed)
			return state.lanesInto(d, p, bits, function(k)
				local lo, hi = a(k)
				return vector.shiftBy(lo, hi, by, bits, true, false, true, false)
			end)
		end
		local rounds, last = string.match(name, "^[su](r?)s([hr])[ra]$")
		if not rounds then
			return nil
		end
		local a, c = lanes(n, bits, signed), lanes(d, bits, false)
		return state.lanesInto(d, p, bits, function(k)
			local lo, hi = a(k)
			lo, hi = vector.shiftBy(lo, hi, -by, bits, signed, rounds == "r", false, signed)
			if last == "r" then
				local clo, chi = c(k)
				return add(lo, hi, clo, chi)
			end
			return lo, hi
		end)
	end

	local function paired(name: string, d: Operand, p: Operand?, m: Operand): Step?
		local f, signed = pair(name, d.bits)
		if not f then
			return nil
		end
		local a, b = lanes(d, d.bits, signed), lanes(m, d.bits, signed)
		return state.lanesInto(d, p, d.bits, function(k)
			local from = if k % 2 == 0 then a else b
			local alo, ahi = from(k - k % 2)
			local blo, bhi = from(k - k % 2 + 1)
			return f(alo, ahi, blo, bhi, 0, 0)
		end)
	end

	local function mixedSigns(name: string, d: Operand, p: Operand?, m: Operand): Step
		-- Signed lanes with unsigned ones added, or the other way round.
		local signed, bits = name == "suqadd", d.bits
		local a, b = lanes(d, bits, signed), lanes(m, bits, not signed)
		return state.lanesInto(d, p, bits, function(k)
			local alo, ahi = a(k)
			local blo, bhi = b(k)
			local lo, hi = add(alo, ahi, blo, bhi)
			if bits < 64 then
				return vector.saturate(lo, hi, bits, true, signed)
			elseif signed then
				local carry = ArmState.below(lo, hi, blo, bhi)
				local past = hi >= SIGN
				if ahi >= SIGN then
					past = past and carry
				else
					past = past or carry
				end
				if past then
					return ONES, SIGN - 1
				end
			elseif bhi >= SIGN then
				if not ArmState.below(lo, hi, alo, ahi) then
					return 0, 0
				end
			elseif ArmState.below(lo, hi, alo, ahi) then
				return ONES, ONES
			end
			return lo, hi
		end)
	end

	local function rest(name: string, ops: { Operand }): Step?
		local own, p = ScalableState.governed(ops)
		local d, n, m = own[1], own[2], own[3]
		local bits = d.bits
		if string.find(name, "^[su][mu]?[su]?dot$") or string.find(name, "^u?[su]mmla$") then
			return dot(name, own)
		elseif name == "cdot" or name == "cmla" or name == "sqrdcmlah" then
			return complex(name, own)
		elseif name == "cadd" or name == "sqcadd" then
			local a, b = lanes(n, bits, true), lanes(m, bits, true)
			local saturates, back = name == "sqcadd", own[4].value == 270
			return state.lanesInto(d, p, bits, function(k)
				local alo, ahi = a(k)
				local blo, bhi = b(bit32.bxor(k, 1))
				local minus = (k % 2 == 0) ~= back
				if saturates then
					return vector.saturatingAdd(alo, ahi, blo, bhi, bits, true, minus)
				end
				return (if minus then sub else add)(alo, ahi, blo, bhi)
			end)
		elseif #own == 4 and own[4].kind == "z" then
			return bitwise(name, own)
		elseif name == "xar" then
			local a, b, by = lanes(n, bits, false), lanes(m, bits, false), own[4].value
			return state.lanesInto(d, p, bits, function(k)
				local alo, ahi = a(k)
				local blo, bhi = b(k)
				alo, ahi = bit32.bxor(alo, blo), bit32.bxor(ahi, bhi)
				blo, bhi = shl(alo, ahi, bits - by)
				alo, ahi = shr(alo, ahi, by)
				return bit32.bor(alo, blo), bit32.bor(ahi, bhi)
			end)
		elseif name == "sclamp" or name == "uclamp" then
			local signed = name == "sclamp"
			local before = if signed then less else ArmState.below
			local a, b, c = lanes(d, bits, signed), lanes(n, bits, signed), lanes(m, bits, signed)
			return state.lanesInto(d, p, bits, function(k)
				local lo, hi = a(k)
				local blo, bhi = b(k)
				local clo, chi = c(k)
				if before(lo, hi, blo, bhi) then
					lo, hi = blo, bhi
				end
				if before(clo, chi, lo, hi) then
					return clo, chi
				end
				return lo, hi
			end)
		elseif name == "sadalp" or name == "uadalp" then
			local get = lanes(n, bits // 2, name == "sadalp")
			local c = lanes(d, bits, false)
			return state.lanesInto(d, p, bits, function(k)
				local alo, ahi = get(2 * k)
				local blo, bhi = get(2 * k + 1)
				local clo, chi = c(k)
				alo, ahi = add(alo, ahi, blo, bhi)
				return add(clo, chi, alo, ahi)
			end)
		elseif name == "suqadd" or name == "usqadd" then
			return mixedSigns(name, d, p, m)
		elseif name == "mad" or name == "msb" then
			local f = pair(if name == "mad" then "mla" else "mls", bits) :: Element
			return two(
				d,
				p,
				bits,
				f,
				lanes(d, bits, false),
				lanes(n, bits, false),
				lanes(m, bits, false)
			)
		elseif name == "aesmc" or name == "aesimc" then
			return extension.crypto(name, slot(d), slot(n), slot(n))
		elseif name == "aese" or name == "aesd" or name == "sm4e" then
			return extension.crypto(name, slot(d), slot(m), slot(d))
		elseif name == "rax1" or name == "sm4ekey" then
			return extension.crypto(name, slot(d), slot(n), slot(m))
		elseif #own == 2 then
			local f, signed = single(name, bits)
			if not f then
				return nil
			end
			local a = lanes(n, bits, signed)
			return state.lanesInto(d, p, bits, function(k)
				return f(a(k))
			end)
		elseif #own ~= 3 then
			return nil
		elseif m.kind == "imm" then
			local step = byNumber(name, d, p, n, m.value)
			if step then
				return step
			end
		end
		local base = string.match(name, "^([%a]+)p$")
		if base and p then
			return paired(base, d, p, m)
		end
		local plain = REVERSED[name]
		if plain then
			n, m = m, n
		end
		local f, signed = pair(plain or name, bits)
		if not f then
			return nil
		end
		-- A shift's amounts may be in 64-bit lanes.
		local b = lanes(m, m.bits, signed)
		if m.kind == "imm" or n.kind == "imm" then
			b = lanes(m, bits, signed)
		elseif m.bits > bits then
			local get, per = lanes(m, m.bits, false), m.bits // bits
			b = function(k: number)
				return get(k // per)
			end
		elseif string.find(plain or name, "^[su]q?r?shl$") then
			b = lanes(m, bits, true)
		elseif plain == "lsl" or name == "lsl" or plain == "asr" or name == "asr" then
			b = lanes(m, bits, false)
		end
		return two(d, p, bits, f, lanes(n, bits, signed), b, lanes(d, bits, signed))
	end

	--- The step for an instruction on integer lanes, if it is one.
	return function(name: string, ops: { Operand }): Step?
		if #ops < 2 or ops[1].kind ~= "z" then
			return nil
		end
		local step = widening(name, ops) or rest(name, ops)
		if step and string.find(name, "^[su]u?s?q") then
			return state.quietly(step)
		end
		return step
	end
end

return ScalableLanes
