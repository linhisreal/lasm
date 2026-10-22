--!strict
local A64Scalable = require("./scalable/A64Scalable")
local A64Vector = require("./A64Vector")
local ArmState = require("./ArmState")
local Int64 = require("../math/Int64")
local ScalableState = require("./scalable/ScalableState")
local Sign = require("./Sign")

local TWO_32 = 4294967296
local SIGN, ONES = 0x80000000, 0xFFFFFFFF
local ZERO, NONE, SP, NZCV = ArmState.ZERO, ArmState.NONE, ArmState.SP, ArmState.NZCV

type Step = ArmState.Step
type Second = () -> (number, number)
type Mover = (number, number) -> ()

local extract, signed = bit32.extract, ArmState.signed
local arshift, band, bnot, bor, btest, bxor, byteswap, countlz, countrz, lshift, replace, rrotate, rshift =
	bit32.arshift,
	bit32.band,
	bit32.bnot,
	bit32.bor,
	bit32.btest,
	bit32.bxor,
	bit32.byteswap,
	bit32.countlz,
	bit32.countrz,
	bit32.lshift,
	bit32.replace,
	bit32.rrotate,
	bit32.rshift

local A64 = {}

local function source(n: number): number
	return if n == 31 then ZERO else 2 * n
end

local function target(n: number): number
	return if n == 31 then NONE else 2 * n
end

local function masks(code: number, immediate: boolean): (number?, number, number, number)
	local n, immr, imms = extract(code, 22), extract(code, 16, 6), extract(code, 10, 6)
	local length = 31 - countlz(n * 64 + bxor(imms, 63))
	if length < 1 then
		return nil, 0, 0, 0
	end
	local size = 2 ^ length
	local s, turn = imms % size, immr % size
	if immediate and s == size - 1 then
		return nil, 0, 0, 0
	end
	local wmask, tmask = { 0, 0 }, { 0, 0 }
	local past = (s - turn) % size
	for bit = 0, 63 do
		local word, at = bit // 32 + 1, bit % 32
		if (bit % size + turn) % size <= s then
			wmask[word] += 2 ^ at
		end
		if bit % size <= past then
			tmask[word] += 2 ^ at
		end
	end
	return wmask[1], wmask[2], tmask[1], tmask[2]
end

local function rotate(lo: number, hi: number, by: number, wide: boolean): (number, number)
	if not wide then
		return rrotate(lo, by), 0
	elseif by == 0 then
		return lo, hi
	end
	local alo, ahi = ArmState.shr(lo, hi, by)
	local blo, bhi = ArmState.shl(lo, hi, 64 - by)
	return bor(alo, blo), bor(ahi, bhi)
end

local function shifted(
	kind: number,
	lo: number,
	hi: number,
	by: number,
	wide: boolean
): (number, number)
	if kind == 3 then
		return rotate(lo, hi, by, wide)
	elseif not wide then
		if kind == 0 then
			return lshift(lo, by), 0
		elseif kind == 1 then
			return rshift(lo, by), 0
		end
		return arshift(lo, by), 0
	elseif kind == 0 then
		return ArmState.shl(lo, hi, by)
	elseif kind == 1 then
		return ArmState.shr(lo, hi, by)
	end
	return ArmState.sar(lo, hi, by)
end

local function extended(kind: number, lo: number, hi: number): (number, number)
	local size = kind % 4
	if size == 3 then
		return lo, hi
	end
	local bits = 8 * 2 ^ size
	if bits < 32 then
		lo %= 2 ^ bits
		if kind >= 4 and lo >= 2 ^ (bits - 1) then
			return lo + TWO_32 - 2 ^ bits, ONES
		end
	elseif kind >= 4 and lo >= SIGN then
		return lo, ONES
	end
	return lo, 0
end

local function byteSwapped(lo: number, group: number): number
	if group == 2 then
		return bor(lshift(band(lo, 0x00FF00FF), 8), band(rshift(lo, 8), 0x00FF00FF))
	end
	return byteswap(lo)
end

local function reversed(lo: number): number
	local r = 0
	for bit = 0, 31 do
		if btest(lo, lshift(1, bit)) then
			r += 2 ^ (31 - bit)
		end
	end
	return r
end

function A64.new(cpu: ArmState.Cpu): (number, number) -> Step?
	local r = cpu.r
	local vector = A64Vector.new(cpu)
	local scalable = A64Scalable.new(cpu, vector.vector)

	local function flags(lo: number, hi: number, c: number, v: number, wide: boolean)
		r[NZCV] = (if wide then hi else lo) // SIGN
		r[NZCV + 1] = if lo == 0 and hi == 0 then 1 else 0
		r[NZCV + 2], r[NZCV + 3] = c, v
	end

	local function put(d: number, f: Second): Step
		return function()
			r[d], r[d + 1] = f()
			return nil
		end
	end

	local function arithmetic(op: number, wide: boolean, d: number, n: number, second: Second): Step
		local minus, sets = op >= 2, op % 2 == 1
		return function()
			local blo, bhi = second()
			if minus then
				blo, bhi = bnot(blo), bnot(bhi)
			end
			local lo, hi, c, v =
				ArmState.addCarry(r[n], r[n + 1], blo, bhi, if minus then 1 else 0, wide)
			if sets then
				flags(lo, hi, c, v, wide)
			end
			r[d], r[d + 1] = lo, hi
			return nil
		end
	end

	local function logic(op: number, wide: boolean, d: number, n: number, second: Second): Step
		local f = if op == 1 then bit32.bor elseif op == 2 then bit32.bxor else bit32.band
		return function()
			local blo, bhi = second()
			local lo = f(r[n], blo)
			local hi = if wide then f(r[n + 1], bhi) else 0
			if op == 3 then
				flags(lo, hi, 0, 0, wide)
			end
			r[d], r[d + 1] = lo, hi
			return nil
		end
	end

	local function register(m: number, wide: boolean): Second
		if wide then
			return function()
				return r[m], r[m + 1]
			end
		end
		return function()
			return r[m], 0
		end
	end

	local function constant(lo: number, hi: number): Second
		return function()
			return lo, hi
		end
	end

	local function picked(which: number, wide: boolean, d: number, n: number, second: Second): Step
		local signs = if which % 2 == 0 then SIGN else 0
		return function()
			local alo, ahi = r[n], if wide then r[n + 1] else 0
			local blo, bhi = second()
			local a, b = if wide then ahi else alo, if wide then bhi else blo
			local less = a == b and alo < blo or bxor(a, signs) < bxor(b, signs)
			if less == (which < 2) then
				alo, ahi = blo, bhi
			end
			r[d], r[d + 1] = alo, if wide then ahi else 0
			return nil
		end
	end

	local function moveWide(code: number, op: number, wide: boolean, d: number): Step?
		local slot, value = extract(code, 21, 2), extract(code, 5, 16)
		if op == 1 or (not wide and slot > 1) then
			return nil
		end
		local word = slot // 2
		local by = slot % 2 * 16
		if op == 3 then
			return function()
				r[d + word] = replace(r[d + word], value, by, 16)
				if not wide then
					r[d + 1] = 0
				end
				return nil
			end
		end
		local lo = if word == 0 then value * 2 ^ by else 0
		local hi = if word == 1 then value * 2 ^ by else 0
		if op == 0 then
			lo, hi = bnot(lo), if wide then bnot(hi) else 0
		end
		return put(d, constant(lo, hi))
	end

	local function bitfield(code: number, op: number, wide: boolean, d: number, n: number): Step?
		local wlo, whi, tlo, thi = masks(code, false)
		local by, top = extract(code, 16, 6), extract(code, 10, 6)
		if not wlo or op == 3 or (extract(code, 22) == 1) ~= wide then
			return nil
		elseif not wide and (by > 31 or top > 31) then
			return nil
		end
		return function()
			local lo, hi = rotate(r[n], r[n + 1], by, wide)
			local under, underHigh, over, overHigh = 0, 0, 0, 0
			if op == 0 then
				local word = if top >= 32 then r[n + 1] else r[n]
				over = if extract(word, top % 32) == 1 then ONES else 0
				overHigh = over
			elseif op == 1 then
				under, underHigh = r[d], r[d + 1]
				over, overHigh = under, underHigh
			end
			lo = bor(band(lo, wlo), band(under, bnot(wlo)))
			hi = bor(band(hi, whi), band(underHigh, bnot(whi)))
			lo = bor(band(lo, tlo), band(over, bnot(tlo)))
			hi = bor(band(hi, thi), band(overHigh, bnot(thi)))
			r[d], r[d + 1] = lo, if wide then hi else 0
			return nil
		end
	end

	local function immediate(code: number, pc: number): Step?
		local wide = code >= SIGN
		local op = extract(code, 29, 2)
		local rd, rn = extract(code, 0, 5), extract(code, 5, 5)
		local group = extract(code, 23, 3)
		if group <= 1 then
			local by = signed(code, 5, 19) * 4 + op
			local at = if wide then pc - pc % 4096 + by * 4096 else pc + by
			return put(target(rd), constant(at % TWO_32, at // TWO_32 % TWO_32))
		elseif group == 2 then
			local value = extract(code, 10, 12) * (if extract(code, 22) == 1 then 4096 else 1)
			local d = if op % 2 == 1 then target(rd) else 2 * rd
			return arithmetic(op, wide, d, 2 * rn, constant(value, 0))
		elseif group == 3 then
			local which, value = extract(code, 18, 4), extract(code, 10, 8)
			if op ~= 0 or which > 3 then
				return nil
			end
			local negative = which % 2 == 0 and value >= 128
			local low = if negative then value + 0xFFFFFF00 else value
			local d, n = target(rd), source(rn)
			return picked(which, wide, d, n, constant(low, if negative and wide then ONES else 0))
		elseif group == 4 then
			local lo, hi = masks(code, true)
			if not lo or (not wide and extract(code, 22) == 1) then
				return nil
			end
			local d = if op == 3 then target(rd) else 2 * rd
			return logic(op, wide, d, source(rn), constant(lo, hi))
		elseif group == 5 then
			return moveWide(code, op, wide, target(rd))
		elseif group == 6 then
			return bitfield(code, op, wide, target(rd), source(rn))
		elseif group == 7 then
			local by = extract(code, 10, 6)
			if op ~= 0 or extract(code, 21) == 1 or (not wide and by > 31) then
				return nil
			end
			local d, n, m = target(rd), source(rn), source(extract(code, 16, 5))
			return function()
				if by == 0 then
					r[d], r[d + 1] = r[m], if wide then r[m + 1] else 0
				elseif wide then
					local alo, ahi = ArmState.shr(r[m], r[m + 1], by)
					local blo, bhi = ArmState.shl(r[n], r[n + 1], 64 - by)
					r[d], r[d + 1] = bor(alo, blo), bor(ahi, bhi)
				else
					local lo = lshift(r[n], 32 - by)
					r[d], r[d + 1] = bor(rshift(r[m], by), lo), 0
				end
				return nil
			end
		end
		return nil
	end

	local function authentic(d: number, with: number, key: number, checks: boolean): Step
		return function()
			local lo, hi, mlo, mhi = r[d], r[d + 1], r[with], r[with + 1]
			r[d + 1] = if checks
				then Sign.check(lo, hi, mlo, mhi, key, d // 2)
				else Sign.turn(lo, hi, mlo, mhi, key)
			return nil
		end
	end

	local function signs(number: number): Step?
		if number == 7 then
			return function()
				r[61] = Sign.strip(r[61], 0)
				return nil
			end
		elseif number >= 8 and number < 16 and number % 2 == 0 then
			return authentic(34, 32, number // 2 % 2, number >= 12)
		elseif number >= 24 and number < 32 then
			local with = if number % 2 == 1 then SP else ZERO
			return authentic(60, with, number // 2 % 2, number >= 28)
		end
		return nil
	end

	local function oneSource(code: number, wide: boolean, d: number, n: number): Step?
		local op = extract(code, 10, 6)
		if extract(code, 16, 5) == 1 and wide then
			local key = op % 4
			if op > 17 or d == NONE or (op >= 8 and extract(code, 5, 5) ~= 31) then
				return nil
			elseif op >= 16 then
				return function()
					r[d + 1] = Sign.strip(r[d + 1], 2 * key)
					return nil
				end
			end
			local with = if op >= 8 then ZERO else 2 * extract(code, 5, 5)
			return authentic(d, with, key, op % 8 >= 4)
		elseif extract(code, 16, 5) ~= 0 or op > 8 or (op == 3 and not wide) then
			return nil
		elseif op == 6 then
			return function()
				local lo, hi = r[n], if wide then r[n + 1] else 0
				r[d], r[d + 1] = countrz(lo), 0
				if wide and lo == 0 then
					r[d] = 32 + countrz(hi)
				end
				return nil
			end
		elseif op == 7 then
			return function()
				local lo, hi, count = r[n], if wide then r[n + 1] else 0, 0
				while lo ~= 0 do
					lo, count = band(lo, lo - 1), count + 1
				end
				while hi ~= 0 do
					hi, count = band(hi, hi - 1), count + 1
				end
				r[d], r[d + 1] = count, 0
				return nil
			end
		elseif op == 8 then
			return function()
				local lo, hi = r[n], if wide then r[n + 1] else 0
				if (if wide then hi else lo) >= SIGN then
					lo, hi = ArmState.sub(0, 0, lo, hi)
				end
				r[d], r[d + 1] = lo, if wide then hi else 0
				return nil
			end
		end
		return function()
			local lo, hi = r[n], r[n + 1]
			if op == 0 then
				lo, hi = reversed(lo), reversed(hi)
				if wide then
					lo, hi = hi, lo
				end
			elseif op <= 3 then
				local size = 2 ^ op
				lo, hi = byteSwapped(lo, size), byteSwapped(hi, size)
				if op == 3 then
					lo, hi = hi, lo
				end
			else
				if op == 5 then
					-- `cls` counts the bits after the first that repeat it.
					local top = if wide then hi else lo
					if top >= SIGN then
						lo, hi = bnot(lo), bnot(hi)
					end
				end
				if wide then
					lo = if hi ~= 0 then countlz(hi) else 32 + countlz(lo)
				else
					lo = countlz(lo)
				end
				lo -= op - 4
				hi = 0
			end
			r[d], r[d + 1] = lo, if wide then hi else 0
			return nil
		end
	end

	local function divide(wide: boolean, isSigned: boolean, d: number, n: number, m: number): Step
		return function()
			local nlo, nhi, dlo, dhi = r[n], r[n + 1], r[m], r[m + 1]
			if not wide then
				nhi, dhi = 0, 0
				if isSigned then
					nhi = if nlo >= SIGN then ONES else 0
					dhi = if dlo >= SIGN then ONES else 0
				end
			end
			local lo, hi = ArmState.divide(nlo, nhi, dlo, dhi, isSigned)
			r[d], r[d + 1] = lo, if wide then hi else 0
			return nil
		end
	end

	local function multiply(code: number, wide: boolean, d: number, n: number, m: number): Step?
		local group, minus = extract(code, 21, 3), extract(code, 15) == 1
		local a = source(extract(code, 10, 5))
		if extract(code, 29, 2) ~= 0 or (group ~= 0 and not wide) then
			return nil
		elseif group == 2 or group == 6 then
			local high = if group == 2 then Int64.muls else Int64.mulu
			return function()
				local _, _, lo, hi = high(r[n], r[n + 1], r[m], r[m + 1])
				r[d], r[d + 1] = lo, hi
				return nil
			end
		elseif group ~= 0 and group ~= 1 and group ~= 5 then
			return nil
		end
		return function()
			local alo, ahi, blo, bhi = r[n], r[n + 1], r[m], r[m + 1]
			if group == 1 then
				ahi = if alo >= SIGN then ONES else 0
				bhi = if blo >= SIGN then ONES else 0
			elseif group == 5 then
				ahi, bhi = 0, 0
			end
			local lo, hi = ArmState.mul(alo, ahi, blo, bhi)
			if minus then
				lo, hi = ArmState.sub(r[a], r[a + 1], lo, hi)
			else
				lo, hi = ArmState.add(r[a], r[a + 1], lo, hi)
			end
			r[d], r[d + 1] = lo, if wide then hi else 0
			return nil
		end
	end

	local function shiftedRegister(
		code: number,
		wide: boolean,
		d: number,
		n: number,
		m: number
	): Step?
		local op = extract(code, 29, 2)
		local group = extract(code, 21, 8)
		local by, kind = extract(code, 10, 6), extract(code, 22, 2)
		if not wide and by > 31 then
			return nil
		end
		local arithmeticOp = group >= 0x58
		local inverted = not arithmeticOp and group % 2 == 1
		if arithmeticOp and kind == 3 then
			return nil
		end
		local plain = register(m, wide)
		local second = plain
		if by ~= 0 or inverted then
			second = function()
				local lo, hi = shifted(kind, r[m], r[m + 1], by, wide)
				if inverted then
					return bnot(lo), bnot(hi)
				end
				return lo, hi
			end
		end
		if arithmeticOp then
			return arithmetic(op, wide, d, n, second)
		end
		return logic(op, wide, d, n, second)
	end

	local function carried(code: number, wide: boolean, d: number, n: number, m: number): Step?
		local op = extract(code, 29, 2)
		local by = extract(code, 10, 6)
		if by == 0 then
			return function()
				local blo, bhi = r[m], r[m + 1]
				if op >= 2 then
					blo, bhi = bnot(blo), bnot(bhi)
				end
				local lo, hi, c, v = ArmState.addCarry(r[n], r[n + 1], blo, bhi, r[NZCV + 2], wide)
				if op % 2 == 1 then
					flags(lo, hi, c, v, wide)
				end
				r[d], r[d + 1] = lo, hi
				return nil
			end
		elseif op ~= 1 then
			return nil
		elseif by % 32 == 1 and wide then
			-- `rmif`
			local turn, mask = extract(code, 15, 6), extract(code, 0, 4)
			return function()
				local lo = rotate(r[n], r[n + 1], turn, true)
				for k = 0, 3 do
					if extract(mask, 3 - k) == 1 then
						r[NZCV + k] = extract(lo, 3 - k)
					end
				end
				return nil
			end
		elseif (by == 2 or by == 18) and not wide and extract(code, 0, 5) == 13 then
			local top = if by == 2 then 7 else 15
			return function()
				local w = r[n]
				r[NZCV] = extract(w, top)
				r[NZCV + 1] = if w % 2 ^ (top + 1) == 0 then 1 else 0
				r[NZCV + 3] = bxor(extract(w, top), extract(w, top + 1))
				return nil
			end
		end
		return nil
	end

	local function comparedIf(code: number, wide: boolean, n: number, m: number): Step?
		local op = extract(code, 29, 2)
		if op % 2 == 0 or extract(code, 10) == 1 or extract(code, 4) == 1 then
			return nil
		end
		local holds = ArmState.condition(r, extract(code, 12, 4))
		local otherwise = extract(code, 0, 4)
		local second = if extract(code, 11) == 1
			then constant(extract(code, 16, 5), 0)
			else register(m, wide)
		local compare = arithmetic(op, wide, NONE, n, second)
		return function()
			if holds() then
				return compare()
			end
			for k = 0, 3 do
				r[NZCV + k] = extract(otherwise, 3 - k)
			end
			return nil
		end
	end

	local function selected(code: number, wide: boolean, d: number, n: number, m: number): Step?
		local op = extract(code, 29, 2)
		if op % 2 == 1 or extract(code, 11) == 1 then
			return nil
		end
		local holds = ArmState.condition(r, extract(code, 12, 4))
		local inverts, increments = op == 2, extract(code, 10) == 1
		return function()
			local lo, hi = r[n], r[n + 1]
			if not holds() then
				lo, hi = r[m], r[m + 1]
				if inverts then
					lo, hi = bnot(lo), bnot(hi)
				end
				if increments then
					lo, hi = ArmState.add(lo, hi, 1, 0)
				end
			end
			r[d], r[d + 1] = lo, if wide then hi else 0
			return nil
		end
	end

	local function twoSources(code: number, wide: boolean, d: number, n: number, m: number): Step?
		local op = extract(code, 29, 2)
		local by = extract(code, 10, 6)
		if op == 2 then
			return oneSource(code, wide, d, n)
		elseif op ~= 0 then
			return nil
		elseif by == 2 or by == 3 then
			return divide(wide, by == 3, d, n, m)
		elseif by >= 8 and by <= 11 then
			local size = if wide then 64 else 32
			return function()
				local lo, hi = shifted(by - 8, r[n], r[n + 1], r[m] % size, wide)
				r[d], r[d + 1] = lo, if wide then hi else 0
				return nil
			end
		elseif by == 12 and wide then
			local with = if extract(code, 16, 5) == 31 then SP else m
			return function()
				local high = Sign.generic(r[n], r[n + 1], r[with], r[with + 1])
				r[d], r[d + 1] = 0, high
				return nil
			end
		elseif by >= 24 and by <= 27 then
			return picked(by - 24, wide, d, n, register(m, wide))
		elseif by >= 16 and by <= 23 then
			local size = 8 * 2 ^ (by % 4)
			if (size == 64) ~= wide then
				return nil
			end
			local crc = cpu.simd[(if by < 20 then "crcieee" else "crc") .. size]
			return function()
				r[d], r[d + 1] = crc(r[n], r[m], r[m + 1]), 0
				return nil
			end
		end
		return nil
	end

	local function registers(code: number): Step?
		local wide = code >= SIGN
		local op = extract(code, 29, 2)
		local rd, rn, rm = extract(code, 0, 5), extract(code, 5, 5), extract(code, 16, 5)
		local d, n, m = target(rd), source(rn), source(rm)
		local group = extract(code, 21, 8)
		if group <= 0x57 or (group <= 0x5F and group % 2 == 0) then
			return shiftedRegister(code, wide, d, n, m)
		elseif group == 0x59 then
			local extend, left = extract(code, 13, 3), extract(code, 10, 3)
			if left > 4 then
				return nil
			end
			return arithmetic(op, wide, if op % 2 == 1 then d else 2 * rd, 2 * rn, function()
				local lo, hi = extended(extend, r[m], r[m + 1])
				lo, hi = ArmState.shl(lo, hi, left)
				return lo, if wide then hi else 0
			end)
		elseif group == 0xD0 then
			return carried(code, wide, d, n, m)
		elseif group == 0xD2 then
			return comparedIf(code, wide, n, m)
		elseif group == 0xD4 then
			return selected(code, wide, d, n, m)
		elseif group == 0xD6 then
			return twoSources(code, wide, d, n, m)
		elseif group >= 0xD8 and group <= 0xDF then
			return multiply(code, wide, d, n, m)
		end
		return nil
	end

	local function flagsTurned(op: number): Step?
		if op == 3 then
			return nil
		end
		return function()
			local z, c, v = r[NZCV + 1], r[NZCV + 2], r[NZCV + 3]
			if op == 0 then
				r[NZCV + 2] = 1 - c
			elseif op == 1 then
				r[NZCV], r[NZCV + 1] = (1 - c) * (1 - z), z * c
				r[NZCV + 2], r[NZCV + 3] = math.max(c, z), (1 - c) * z
			else
				r[NZCV], r[NZCV + 1] = 0, math.max(z, v)
				r[NZCV + 2], r[NZCV + 3] = c * (1 - v), 0
			end
			return nil
		end
	end

	local function hintOrCache(code: number, pc: number, t: number): Step?
		local field = extract(code, 12, 8)
		if field == 0x32 then
			if t ~= 31 then
				return nil
			end
			return signs(extract(code, 5, 7)) or function()
				return nil
			end
		elseif field == 0x33 and t == 31 then
			-- Code after `isb` may be new, so it is looked up again.
			local isIsb = extract(code, 5, 3) == 6
			return function()
				return if isIsb then pc + 4 else nil
			end
		elseif band(code, 0xFFFFFF9F) == 0xD500401F then
			return flagsTurned(extract(code, 5, 2))
		end
		-- `dc` and `ic`, of which only `dc zva` does something here.
		if extract(code, 19, 2) == 1 and extract(code, 12, 4) == 7 then
			if band(code, 0xFFFFFFE0) == 0xD50B7420 then
				local n = source(t)
				return function()
					local base = r[n] - r[n] % 64
					for at = 0, 56, 8 do
						local addr = cpu.atStore(base, at, 8)
						buffer.writef64(cpu.m, addr, 0)
					end
					return nil
				end
			end
			return function()
				return nil
			end
		end
		return nil
	end

	local function system(code: number, pc: number): Step?
		local operation = band(code, 0xFFE0001F)
		local mode = scalable.system(code, pc)
		if mode then
			return mode
		elseif operation == 0xD4000001 then
			return function()
				scalable.leave()
				return if cpu.sys() then pc + 4 else ArmState.ENDED
			end
		elseif operation == 0xD4200000 then
			return ArmState.trap("brk", extract(code, 5, 16))
		elseif operation == 0xD4400000 then
			return ArmState.trap("hlt", extract(code, 5, 16))
		end
		local name = extract(code, 5, 15)
		local t = extract(code, 0, 5)
		local top = extract(code, 20, 12)
		if top == 0xD50 then
			return hintOrCache(code, pc, t)
		end
		if top ~= 0xD51 and top ~= 0xD53 then
			return nil
		end
		local reads = top == 0xD53
		local n = if reads then target(t) else source(t)
		local statuses: { [number]: { any } } = {
			[0x5A10] = { ArmState.packFlags, ArmState.unpackFlags },
			[0x5A20] = { ArmState.readControl, ArmState.writeControl },
			[0x5A21] = { ArmState.readStatus, ArmState.writeStatus },
		}
		local status = statuses[name]
		if status and reads then
			return function()
				r[n], r[n + 1] = status[1](r), 0
				return nil
			end
		elseif status then
			return function()
				status[2](r, r[n])
				return nil
			end
		elseif name == 0x5E82 then
			return function()
				local from, to =
					if reads then ScalableState.TPIDR else n,
					if reads then n else ScalableState.TPIDR
				r[to], r[to + 1] = r[from], r[from + 1]
				return nil
			end
		elseif not reads then
			return nil
		end
		local fixed = ({ [0x5801] = 0x8444C004, [0x5807] = 4, [0x5F00] = 1000000 })[name]
		if fixed then
			return put(n, constant(fixed, 0))
		elseif name == 0x5F02 or name == 0x5F01 then
			return put(n, cpu.clock)
		end
		return nil
	end

	local function branch(code: number, pc: number): Step?
		local kind = extract(code, 26, 6)
		if kind == 5 or kind == 0x25 then
			local to = (pc + signed(code, 0, 26) * 4) % TWO_32
			if kind == 5 then
				return function()
					return to
				end
			end
			return function()
				r[60], r[61] = pc + 4, 0
				return to
			end
		end
		local n = source(extract(code, 0, 5))
		local op = extract(code, 24, 8)
		local near = (pc + signed(code, 5, 19) * 4) % TWO_32
		if op == 0x54 then
			local holds = ArmState.condition(r, extract(code, 0, 4))
			return function()
				return if holds() then near else nil
			end
		elseif extract(op, 1, 6) == 0x1A then
			local wide, on = code >= SIGN, op % 2 == 1
			return function()
				local zero = r[n] == 0 and (not wide or r[n + 1] == 0)
				return if zero ~= on then near else nil
			end
		elseif extract(op, 1, 6) == 0x1B then
			local w, bit, on = n + extract(code, 31), extract(code, 19, 5), op % 2
			local to = (pc + signed(code, 5, 14) * 4) % TWO_32
			return function()
				return if extract(r[w], bit) == on then to else nil
			end
		elseif extract(code, 25, 7) == 0x6B then
			local opc = extract(code, 21, 4)
			-- Bit 11 marks the forms that check a signature.
			local checks = extract(code, 11, 5) == 1 + 30
			if
				extract(code, 16, 5) ~= 31
				or (extract(code, 10, 6) ~= 0 and not checks and extract(code, 11, 5) ~= 1)
			then
				return nil
			end
			local at = source(extract(code, 5, 5))
			local base = opc % 8
			if base == 2 and extract(code, 10, 6) ~= 0 then
				at = 60
			end
			local with, key = ZERO, extract(code, 10)
			if base == 2 then
				with = SP
			elseif opc >= 8 then
				with = 2 * extract(code, 0, 5)
			end

			local function check()
				if checks then
					Sign.check(r[at], r[at + 1], r[with], r[with + 1], key, at // 2)
				end
			end

			if base == 0 or base == 2 then
				return function()
					check()
					return r[at]
				end
			elseif base == 1 then
				return function()
					check()
					local to = r[at]
					r[60], r[61] = pc + 4, 0
					return to
				end
			end
			return nil
		end
		return system(code, pc)
	end

	local function vectorMover(loads: boolean, bytes: number, t: number): Mover?
		local move = vector.mover(loads, bytes, t)
		if not move or not loads or not cpu.lengths then
			return move
		end
		return function(base, offset)
			move(base, offset)
			scalable.clearUpper(t)
		end
	end

	local function mover(code: number, size: number, opc: number, t: number): Mover?
		if extract(code, 26) == 1 then
			local bytes = if opc >= 2 then 16 else 2 ^ size
			if opc >= 2 and size ~= 0 then
				return nil
			end
			return vectorMover(opc % 2 == 1, bytes, t)
		elseif opc == 0 then
			local store, from = ArmState.storer(cpu, 2 ^ size), source(t)
			return function(base, offset)
				store(base, offset, r[from], r[from + 1])
			end
		elseif opc >= 2 and size == 3 or opc == 3 and size == 2 then
			return nil
		end
		local load, to = ArmState.loader(cpu, 2 ^ size, opc >= 2), target(t)
		local wide = opc ~= 3 and (opc == 2 or size == 3)
		return function(base, offset)
			local lo, hi = load(base, offset)
			r[to], r[to + 1] = lo, if wide then hi else 0
		end
	end

	local function advance(n: number, by: number)
		r[n], r[n + 1] = ArmState.add(r[n], r[n + 1], by % TWO_32, if by < 0 then ONES else 0)
	end

	local function atomic(code: number, size: number, n: number, s: number, t: number): Step?
		local op = extract(code, 12, 4)
		local bytes = 2 ^ size
		local load, store = ArmState.loader(cpu, bytes, false), ArmState.storer(cpu, bytes)
		if op > 8 then
			if op == 12 and extract(code, 22, 2) == 2 and extract(code, 16, 5) == 31 then
				return function()
					r[t], r[t + 1] = load(r[n], 0)
					return nil
				end
			end
			return nil
		end
		return function()
			local lo, hi = load(r[n], 0)
			local blo, bhi = r[s], r[s + 1]
			local out, outHigh = blo, bhi
			if op == 0 then
				out, outHigh = ArmState.add(lo, hi, blo, bhi)
			elseif op == 1 then
				out = band(lo, bnot(blo))
				outHigh = band(hi, bnot(bhi))
			elseif op == 2 then
				out = bxor(lo, blo)
				outHigh = bxor(hi, bhi)
			elseif op == 3 then
				out = bor(lo, blo)
				outHigh = bor(hi, bhi)
			elseif op ~= 8 then
				local kind = if op <= 5 then 4 + size else size
				local alo, ahi = extended(kind, lo, hi)
				blo, bhi = extended(kind, blo, bhi)
				local under = (if op <= 5 then ArmState.less else ArmState.below)(
					alo,
					ahi,
					blo,
					bhi
				)
				if under ~= (op % 2 == 0) then
					out, outHigh = alo, ahi
				else
					out, outHigh = blo, bhi
				end
			end
			store(r[n], 0, out, outHigh)
			r[t], r[t + 1] = lo, hi
			return nil
		end
	end

	local function single(code: number): Step?
		local size, opc = extract(code, 30, 2), extract(code, 22, 2)
		local n, t = 2 * extract(code, 5, 5), extract(code, 0, 5)
		local isVector = extract(code, 26) == 1
		local mode = extract(code, 10, 2)
		if extract(code, 24) == 0 and extract(code, 21) == 1 and mode ~= 2 then
			if isVector then
				return nil
			elseif mode == 0 then
				return atomic(code, size, n, source(extract(code, 16, 5)), target(t))
			elseif size == 3 then
				-- `ldraa` and `ldrab`
				local by = signed(code, 22, 1) * 4096 + extract(code, 12, 9) * 8
				local to = target(t)
				local load, key = ArmState.loader(cpu, 8, false), 2 + extract(code, 23)
				return function()
					local high = Sign.check(r[n], r[n + 1], 0, 0, key, n // 2)
					local lo, hi = load(r[n], by)
					if mode == 3 then
						r[n + 1] = high
						advance(n, by)
					end
					r[to], r[to + 1] = lo, hi
					return nil
				end
			end
			return nil
		end
		-- `prfm` only hints.
		local move = if not isVector
				and size == 3
				and opc == 2
			then function() end
			else mover(code, size, opc, t)
		if not move then
			return nil
		end
		local bytes = if isVector and opc >= 2 then 16 else 2 ^ size
		if extract(code, 24) == 1 then
			local offset = extract(code, 10, 12) * bytes
			return function()
				move(r[n], offset)
				return nil
			end
		elseif extract(code, 21) == 1 then
			local m, extend = source(extract(code, 16, 5)), extract(code, 13, 3)
			local scale = if extract(code, 12) == 1 then bytes else 1
			if extend % 4 < 2 then
				return nil
			end
			return function()
				-- Addresses are 32 bits, so the extension doesn't matter.
				move(r[n], r[m] * scale)
				return nil
			end
		end
		local by = signed(code, 12, 9)
		if mode == 1 then
			return function()
				move(r[n], 0)
				advance(n, by)
				return nil
			end
		elseif mode == 3 then
			return function()
				move(r[n], by)
				advance(n, by)
				return nil
			end
		end
		return function()
			move(r[n], by)
			return nil
		end
	end

	local function pair(code: number): Step?
		local opc, mode, loads = extract(code, 30, 2), extract(code, 23, 2), extract(code, 22)
		local n = 2 * extract(code, 5, 5)
		local t, u = extract(code, 0, 5), extract(code, 10, 5)
		local isVector = extract(code, 26) == 1
		local size = if isVector then 2 + opc else 2 + opc // 2
		if opc == 3 or (opc == 1 and not isVector and (loads == 0 or mode == 0)) then
			return nil
		end
		local bytes = 2 ^ size
		local function moverOf(which: number): Mover?
			if isVector then
				return vectorMover(loads == 1, bytes, which)
			end
			return mover(code, size, if opc == 1 then 2 else loads, which)
		end

		local one, two = moverOf(t), moverOf(u)
		if not one or not two then
			return nil
		end
		local by = signed(code, 15, 7) * bytes
		local before = if mode == 1 then 0 else by
		return function()
			-- Both addresses are fixed before the first load, which may replace the base.
			local base = r[n]
			one(base, before)
			two(base, before + bytes)
			if mode == 1 or mode == 3 then
				local lo, hi = r[n], r[n + 1]
				if lo ~= base then
					lo = base
				end
				r[n], r[n + 1] = ArmState.add(lo, hi, by % TWO_32, if by < 0 then ONES else 0)
			end
			return nil
		end
	end

	local function exclusive(code: number): Step?
		-- With one thread an exclusive store always succeeds.
		local size, bytes = extract(code, 30, 2), 2 ^ extract(code, 30, 2)
		local n, s = 2 * extract(code, 5, 5), extract(code, 16, 5)
		local t, u = extract(code, 0, 5), extract(code, 10, 5)
		local loads, ordered, paired =
			extract(code, 22) == 1, extract(code, 23) == 1, extract(code, 21) == 1
		if ordered and paired then
			-- `cas`
			local load, store = ArmState.loader(cpu, bytes, false), ArmState.storer(cpu, bytes)
			local from, into, result = source(s), source(t), target(s)
			if u ~= 31 then
				return nil
			end
			return function()
				local lo, hi = load(r[n], 0)
				local elo, ehi = extended(size, r[from], r[from + 1])
				local same = lo == elo and hi == ehi
				store(r[n], 0, if same then r[into] else lo, if same then r[into + 1] else hi)
				r[result], r[result + 1] = lo, hi
				return nil
			end
		elseif paired and size < 2 then
			-- `casp`
			if u ~= 31 or s % 2 == 1 or t % 2 == 1 then
				return nil
			end
			local width = 2 + size
			local each = 2 ^ width
			local load, store = ArmState.loader(cpu, each, false), ArmState.storer(cpu, each)
			local from, from2, into, into2 = source(s), source(s + 1), source(t), source(t + 1)
			local result, result2 = target(s), target(s + 1)
			return function()
				local base = r[n]
				local lo, hi = load(base, 0)
				local lo2, hi2 = load(base, each)
				local elo, ehi = extended(width, r[from], r[from + 1])
				local elo2, ehi2 = extended(width, r[from2], r[from2 + 1])
				if lo == elo and hi == ehi and lo2 == elo2 and hi2 == ehi2 then
					store(base, 0, r[into], r[into + 1])
					store(base, each, r[into2], r[into2 + 1])
				else
					store(base, 0, lo, hi)
					store(base, each, lo2, hi2)
				end
				r[result], r[result + 1] = lo, hi
				r[result2], r[result2 + 1] = lo2, hi2
				return nil
			end
		end
		local first = mover(0, size, if loads then 1 else 0, t)
		local second = if paired then mover(0, size, if loads then 1 else 0, u) else nil
		if not first then
			return nil
		end
		local status = if loads or ordered then nil else target(s)
		return function()
			local base = r[n]
			first(base, 0)
			if second then
				second(base, bytes)
			end
			if status then
				r[status], r[status + 1] = 0, 0
			end
			return nil
		end
	end

	local function literal(code: number, pc: number): Step?
		local opc, t = extract(code, 30, 2), extract(code, 0, 5)
		local at = pc + signed(code, 5, 19) * 4
		local move: Mover?
		if extract(code, 26) == 1 then
			if opc == 3 then
				return nil
			end
			move = vectorMover(true, 4 * 2 ^ opc, t)
		elseif opc == 3 then
			move = function() end
		else
			move = mover(0, if opc == 1 then 3 else 2, if opc == 2 then 2 else 1, t)
		end
		if not move then
			return nil
		end
		local load: Mover = move
		return function()
			load(at, 0)
			return nil
		end
	end

	local function unscaled(code: number): Step?
		local size, opc, n = extract(code, 30, 2), extract(code, 22, 2), 2 * extract(code, 5, 5)
		if extract(code, 21) == 1 or extract(code, 10, 2) ~= 0 then
			return nil
		end
		local move, by = mover(0, size, opc, extract(code, 0, 5)), signed(code, 12, 9)
		if not move then
			return nil
		end
		return function()
			move(r[n], by)
			return nil
		end
	end

	local function copy(code: number): Step?
		-- The first of the three leaves the way to go in N, the second moves eight bytes at a time.
		local d, n, s = extract(code, 0, 5), extract(code, 5, 5), extract(code, 16, 5)
		local stage, forward = extract(code, 22, 2), extract(code, 26) == 0
		local fills = stage == 3
		if fills then
			stage = extract(code, 14, 2)
		end
		if
			extract(code, 21) == 1
			or extract(code, 10, 2) ~= 1
			or stage == 3
			or (fills and not forward)
			or d == 31
			or n == 31
			or (s == 31 and not fills)
		then
			return nil
		end
		local to, size, from = 2 * d, 2 * n, source(s)
		if stage == 0 then
			return function()
				local above, length = (r[to] - r[from]) % TWO_32, r[size]
				local down = not forward and above ~= 0 and above < length
				if down then
					advance(to, length)
					advance(from, length)
				end
				r[NZCV], r[NZCV + 1], r[NZCV + 2], r[NZCV + 3] = if down then 1 else 0, 0, 1, 0
				return nil
			end
		end
		local bytes = if stage == 1 then 8 else 1
		local load, store = ArmState.loader(cpu, bytes, false), ArmState.storer(cpu, bytes)
		return function()
			local by = if not forward and r[NZCV] == 1 then -bytes else bytes
			local back = math.min(by, 0)
			local all = r[from] % 256 * 0x01010101
			while r[size] >= bytes or r[size + 1] > 0 do
				if fills then
					store(r[to], 0, all, all)
				else
					store((r[to] + back) % TWO_32, 0, load((r[from] + back) % TWO_32, 0))
					advance(from, by)
				end
				advance(to, by)
				advance(size, -bytes)
			end
			return nil
		end
	end

	local function memory(code: number, pc: number): Step?
		local group, isVector = extract(code, 28, 2), extract(code, 26) == 1
		local low = extract(code, 24, 2)
		if group == 0 then
			if isVector then
				return scalable.structure(code, vector.structure(code))
			end
			return if low == 0 then exclusive(code) else nil
		elseif group == 1 then
			if low == 1 and extract(code, 30, 2) == 0 and extract(code, 10, 2) == 1 then
				return copy(code)
			elseif low == 1 and not isVector then
				return unscaled(code)
			end
			return if low == 0 then literal(code, pc) else nil
		elseif group == 2 then
			return pair(code)
		end
		return single(code)
	end

	return function(code: number, pc: number): Step?
		local group = extract(code, 25, 4)
		local refused = scalable.refuses(code, pc)
		if refused then
			return refused
		elseif group == 2 or group == 0 and code >= SIGN then
			return scalable.decode(code)
		end
		if group == 8 or group == 9 then
			return immediate(code, pc)
		elseif group == 10 or group == 11 then
			return branch(code, pc)
		elseif group == 5 or group == 13 then
			return registers(code)
		elseif group == 7 or group == 15 then
			return scalable.neon(code, vector.decode(code))
		elseif group % 2 == 0 and group >= 4 then
			return memory(code, pc)
		end
		return nil
	end
end

A64.SP = SP

return A64
