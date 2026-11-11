--!strict
-- A32 machine code, decoded into closures the interpreter runs.
local A32Vector = require("./A32Vector")
local Arm32 = require("./Arm32")
local ArmState = require("./ArmState")

type Step = ArmState.Step

local extract = bit32.extract

local PARALLEL: { [number]: string } = {
	[0] = "add16",
	[1] = "asx",
	[2] = "sax",
	[3] = "sub16",
	[4] = "add8",
	[7] = "sub8",
}

local A32 = {}

--- Returns `decode(code, pc)`, which gives nil for what isn't an instruction it knows.
function A32.new(
	cpu: ArmState.Cpu,
	core: Arm32.Core,
	vector: A32Vector.Decoder
): (number, number) -> Step?
	local r = cpu.r

	local function shifted(code: number): Arm32.Operand
		local m, kind = extract(code, 0, 4), extract(code, 5, 2)
		if extract(code, 4) == 1 then
			return core.shiftedBy(m, kind, extract(code, 8, 4))
		end
		return core.shifted(m, kind, extract(code, 7, 5))
	end

	-- What a load or store adds to its base; `up` is off to take it away.
	local function distance(up: boolean, second: Arm32.Operand): () -> number
		return function()
			local by = second()
			return if up then by else -by
		end
	end

	local function multiply(code: number): Step?
		local op, sets = extract(code, 21, 3), extract(code, 20) == 1
		local d, a = extract(code, 16, 4), extract(code, 12, 4)
		local m, n = extract(code, 8, 4), extract(code, 0, 4)
		if op == 0 or op == 1 then
			return core.multiply(sets, d, n, m, if op == 1 then a else nil, false)
		elseif op == 3 and not sets then
			return core.multiply(false, d, n, m, a, true)
		elseif op == 2 and not sets then
			return core.multiplyLong(false, false, false, true, a, d, n, m)
		elseif op >= 4 then
			return core.multiplyLong(sets, op >= 6, op % 2 == 1, false, a, d, n, m)
		end
		return nil
	end

	local function exclusive(code: number): Step?
		local size, loads = extract(code, 21, 2), extract(code, 20) == 1
		local n, d, t = extract(code, 16, 4), extract(code, 12, 4), extract(code, 0, 4)
		local function zero(): number
			return 0
		end
		-- 0x9F and 0xF9 mark the exclusive ones; the ordered ones differ in bits 8 and 9.
		if extract(code, 23) == 0 or extract(code, 4, 4) ~= 9 then
			return nil
		end
		local plain = extract(code, 8, 2) == 0
		local from = if loads then d else t
		local access
		if size == 1 then
			access = core.pair(loads, from, from + 1, n, zero, true, false)
		else
			local bytes = ({ [0] = 4, [2] = 1, [3] = 2 })[size]
			access = core.transfer(loads, bytes, false, from, n, zero, true, false)
		end
		return core.exclusive(access, if loads or plain then nil else d)
	end

	-- Halves, signed bytes and pairs.
	local function extra(code: number): Step?
		local kind, loads = extract(code, 5, 2), extract(code, 20) == 1
		local before, writes = extract(code, 24) == 1, extract(code, 21) == 1
		local n, t = extract(code, 16, 4), extract(code, 12, 4)
		local second = if extract(code, 22) == 1
			then core.constant(extract(code, 8, 4) * 16 + extract(code, 0, 4))
			else core.shifted(extract(code, 0, 4), 0, 0)
		local by = distance(extract(code, 23) == 1, second)
		writes = writes or not before
		if loads or kind == 1 then
			local bytes = if kind == 2 then 1 else 2
			return core.transfer(loads, bytes, kind >= 2, t, n, by, before, writes)
		elseif t % 2 == 1 then
			return nil
		end
		return core.pair(kind == 2, t, t + 1, n, by, before, writes)
	end

	-- What has the code of a compare that sets no flags.
	local function miscellaneous(code: number): Step?
		local op, kind = extract(code, 21, 2), extract(code, 4, 4)
		local d, n, m = extract(code, 12, 4), extract(code, 16, 4), extract(code, 0, 4)
		if kind >= 8 and kind % 2 == 0 then
			local s, x, y = extract(code, 8, 4), extract(code, 5) == 1, extract(code, 6) == 1
			if op == 1 then
				return core.multiplyHalves(nil, y, n, m, s, if x then nil else d)
			elseif op == 2 then
				return core.addHalvesLong(x, y, d, n, m, s)
			end
			return core.multiplyHalves(x, y, n, m, s, if op == 0 then d else nil)
		elseif kind == 1 and op == 1 then
			return core.jumpTo(m)
		elseif kind == 3 and op == 1 then
			return core.jumpTo(m, core.link(4))
		elseif kind == 1 and op == 3 then
			return core.turned("clz", d, m)
		elseif kind == 4 then
			return core.checksum(op, extract(code, 9) == 1, d, n, m)
		elseif kind == 7 and op == 1 then
			return ArmState.trap("bkpt", extract(code, 8, 12) * 16 + m)
		elseif kind == 0 and op == 0 and d ~= 15 then
			return core.flags(d)
		elseif kind == 0 and op == 1 and bit32.band(code, 0x3FFF0) == 0xF000 and n ~= 0 then
			return core.setFlags(n // 4, core.shifted(m, 0, 0))
		elseif kind == 5 then
			return core.addSaturating(op >= 2, op % 2 == 1, d, m, n)
		end
		return nil
	end

	local function media(code: number): Step?
		local op, kind = extract(code, 20, 5), extract(code, 5, 3)
		local n, d = extract(code, 16, 4), extract(code, 12, 4)
		local s, m = extract(code, 8, 4), extract(code, 0, 4)
		local by = extract(code, 7, 5)
		if op < 8 then
			local group, name = op % 4, PARALLEL[kind]
			return if group > 0 and name
				then core.parallel(op < 4, group - 1, name, d, n, m)
				else nil
		elseif op <= 15 then
			local signed = op < 12
			if op == 8 and kind % 2 == 0 then
				return core.pack(kind % 4 == 2, d, n, core.shifted(m, extract(code, 6) * 2, by))
			elseif op == 8 and kind == 5 then
				return core.select(d, n, m)
			elseif op % 4 == 0 and kind == 3 then
				return core.extendHalves(signed, d, n, m, extract(code, 10, 2) * 8)
			elseif op % 4 == 2 and kind == 1 then
				return core.saturateHalves(signed, if signed then n + 1 else n, d, m)
			elseif kind % 2 == 0 then
				if op % 4 < 2 then
					return nil
				end
				local bits = extract(code, 16, 5) + (if signed then 1 else 0)
				local second = core.shifted(m, extract(code, 6) * 2, by)
				return core.saturate(signed, bits, d, second)
			elseif kind == 3 and op % 4 >= 2 then
				local bits = if op % 2 == 0 then 8 else 16
				return core.extend(signed, bits, d, n, m, extract(code, 10, 2) * 8)
			elseif op == 11 or op == 15 then
				local name = if kind == 1
					then (if op == 11 then "rev" else "rbit")
					elseif kind == 5 then (if op == 11 then "rev16" else "revsh")
					else nil
				return if name then core.turned(name, d, m) else nil
			end
			return nil
		elseif (op == 17 or op == 19) and kind == 0 then
			return core.divide(op == 17, n, m, s)
		elseif op == 16 and kind < 4 then
			return core.multiplyBoth(kind % 2 == 1, kind >= 2, n, m, s, if d == 15 then nil else d)
		elseif op == 20 and kind < 4 then
			return core.addBothLong(kind % 2 == 1, kind >= 2, d, n, m, s)
		elseif op == 24 and kind == 0 then
			return core.distance(n, m, s, if d == 15 then nil else d)
		elseif op == 21 and kind % 6 <= 1 then
			local minus = kind >= 6
			return core.multiplyHigh(
				kind % 2 == 1,
				n,
				m,
				s,
				if d == 15 and not minus then nil else d,
				minus
			)
		elseif op >= 26 and kind % 4 == 2 and op < 28 or op >= 30 and kind % 4 == 2 then
			return core.field(op < 28, d, m, by, extract(code, 16, 5) + 1)
		elseif (op == 28 or op == 29) and kind % 4 == 0 then
			return core.insert(d, m, by, extract(code, 16, 5))
		elseif op == 31 and kind == 7 then
			return ArmState.trap("udf", extract(code, 8, 12) * 16 + m)
		end
		return nil
	end

	local function single(code: number): Step?
		local before, writes = extract(code, 24) == 1, extract(code, 21) == 1
		local second = if extract(code, 25) == 1
			then shifted(code)
			else core.constant(extract(code, 0, 12))
		return core.transfer(
			extract(code, 20) == 1,
			if extract(code, 22) == 1 then 1 else 4,
			false,
			extract(code, 12, 4),
			extract(code, 16, 4),
			distance(extract(code, 23) == 1, second),
			before,
			writes or not before
		)
	end

	local function data(code: number): Step?
		local op, sets = extract(code, 21, 4), extract(code, 20) == 1
		local n, d = extract(code, 16, 4), extract(code, 12, 4)
		local isConstant = extract(code, 25) == 1
		if not isConstant and extract(code, 4) == 1 and extract(code, 7) == 1 then
			if extract(code, 5, 2) ~= 0 then
				return extra(code)
			end
			return if extract(code, 24) == 0 then multiply(code) else exclusive(code)
		elseif op >= 8 and op <= 11 and not sets then
			if not isConstant then
				return miscellaneous(code)
			end
			local constant = n * 0x1000 + extract(code, 0, 12)
			if op == 8 then
				return core.data(13, false, d, 0, core.constant(constant))
			elseif op == 10 then
				return core.moveTop(d, constant)
			end
			if op == 9 and n % 4 == 0 and n > 0 and d == 15 then
				local turn = extract(code, 8, 4) * 2
				local word = bit32.rrotate(extract(code, 0, 8), turn)
				return core.setFlags(n // 4, core.constant(word))
			end
			return if op == 9 and n == 0 then core.nothing() else nil
		end
		if op == 13 or op == 15 then
			-- These have no first operand; `r0` stands in for it.
			n = 0
		end
		if not isConstant then
			return core.data(op, sets, d, n, shifted(code))
		end
		local turn = extract(code, 8, 4) * 2
		local constant = bit32.rrotate(extract(code, 0, 8), turn)
		local carry = if turn == 0 then nil else constant // 0x80000000
		return core.data(op, sets, d, n, core.constant(constant, carry))
	end

	local function always(code: number, pc: number): Step?
		local top = extract(code, 24, 4)
		if top == 10 or top == 11 then
			local to = pc + 8 + ArmState.signed(code, 0, 24) * 4 + extract(code, 24) * 2
			return core.jump(to + 1, core.link(4))
		elseif bit32.band(code, 0xFFFFFF00) == 0xF57FF000 then
			local kind = extract(code, 4, 4)
			if kind == 6 then
				return core.refetch()
			end
			return if kind == 1 or kind == 4 or kind == 5 then core.nothing() else nil
		elseif (top == 4 or top == 5 or top == 6 or top == 7) and extract(code, 20, 2) == 1 then
			-- `pld`, `pldw` and `pli`.
			return if extract(code, 12, 4) == 15 then core.nothing() else nil
		end
		return vector(code)
	end

	local function plain(code: number, pc: number): Step?
		local group = extract(code, 25, 3)
		if group <= 1 then
			return data(code)
		elseif group == 2 or group == 3 and extract(code, 4) == 0 then
			return single(code)
		elseif group == 3 then
			return media(code)
		elseif group == 4 then
			return if extract(code, 22) == 0
				then core.multiple(
					extract(code, 20) == 1,
					extract(code, 0, 16),
					extract(code, 16, 4),
					extract(code, 23) == 1,
					extract(code, 24) == 1,
					extract(code, 21) == 1
				)
				else nil
		elseif group == 5 then
			local to = pc + 8 + ArmState.signed(code, 0, 24) * 4
			return core.jump(to, if extract(code, 24) == 1 then core.link(4) else nil)
		elseif extract(code, 24, 4) == 15 then
			return core.syscall()
		elseif core.isBarrier(code) then
			return core.nothing()
		end
		return core.readsThread(code) or vector(code)
	end

	return function(code, pc)
		core.begin(pc, false)
		local condition = extract(code, 28, 4)
		local step = (if condition == 15 then always else plain)(code, pc)
		if not step then
			return nil
		end
		local whole = core.finish(step)
		if condition >= 14 then
			return whole
		end
		local holds = ArmState.condition(r, condition)
		return function()
			if holds() then
				return whole()
			end
			return nil
		end
	end
end

return A32
