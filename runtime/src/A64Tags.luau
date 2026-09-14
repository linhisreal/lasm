--!strict
-- AArch64's memory tagging, one instruction at a time, and the check each access makes.
local A64 = require("./A64")
local ArmState = require("./ArmState")
local Tags = require("./Tags")

local TWO_32 = 4294967296
local ONES = 0xFFFFFFFF
local SP = 31
local NZCV = ArmState.NZCV

type Step = ArmState.Step
type Cpu = ArmState.Cpu

local extract = bit32.extract

local A64Tags = {}

local function signed(code: number, at: number, bits: number): number
	local value = extract(code, at, bits)
	return if value >= 2 ^ (bits - 1) then value - 2 ^ bits else value
end

local function tagOf(high: number): number
	return extract(high, 24, 4)
end

local function withTag(high: number, tag: number): number
	return bit32.replace(high, tag, 24, 4)
end

-- Bits 55 and below, extended to 64.
local function plain(high: number): number
	return bit32.arshift(bit32.lshift(high, 8), 8)
end

-- Decodes the instructions about tags; nil for any other.
local function decoder(cpu: Cpu, tags: Tags.Tags): (code: number) -> Step?
	local r, m = cpu.r, cpu.m

	local function source(n: number): number
		return if n == 31 then ArmState.ZERO else 2 * n
	end
	local function target(n: number): number
		return if n == 31 then ArmState.NONE else 2 * n
	end

	local function two(code: number): Step?
		local op, sets = extract(code, 10, 6), extract(code, 29) == 1
		local rd, rn, rm = extract(code, 0, 5), extract(code, 5, 5), extract(code, 16, 5)
		local d, n = target(rd), 2 * rn
		if op == 0 then
			local from = 2 * rm
			return function()
				local lo, hi = r[n], plain(r[n + 1])
				local by, high = r[from], plain(r[from + 1])
				local low = (lo - by) % TWO_32
				local borrow = if lo < by then 1 else 0
				local top = (hi - high - borrow) % TWO_32
				if sets then
					local differ = bit32.band(bit32.bxor(hi, high), bit32.bxor(hi, top))
					r[NZCV] = extract(top, 31)
					r[NZCV + 1] = if low == 0 and top == 0 then 1 else 0
					r[NZCV + 2] = if hi - high - borrow >= 0 then 1 else 0
					r[NZCV + 3] = extract(differ, 31)
				end
				r[d], r[d + 1] = low, top
				return nil
			end
		elseif sets then
			return nil
		elseif op == 4 then
			local without = source(rm)
			return function()
				local tag = tags.pick(r[without])
				r[2 * rd], r[2 * rd + 1] = r[n], withTag(r[n + 1], tag)
				return nil
			end
		elseif op == 5 then
			local mask = source(rm)
			return function()
				local bit = bit32.lshift(1, tagOf(r[n + 1]))
				r[d], r[d + 1] = bit32.bor(r[mask], bit), r[mask + 1]
				return nil
			end
		end
		return nil
	end

	local function zero(addr: number, bytes: number)
		buffer.fill(m, cpu.atStore(addr, 0, bytes), 0, bytes)
	end

	local function stepped(n: number, by: number)
		r[n], r[n + 1] = ArmState.add(r[n], r[n + 1], by % TWO_32, if by < 0 then ONES else 0)
	end

	local function store(code: number): Step?
		local op, mode, by = extract(code, 22, 2), extract(code, 10, 2), 16 * signed(code, 12, 9)
		local rt, n = extract(code, 0, 5), 2 * extract(code, 5, 5)
		if mode == 0 then
			if op ~= 1 then
				return nil
			end
			local t = target(rt)
			local old = source(rt)
			return function()
				local tag = tags.get((r[n] + by) % TWO_32)
				r[t], r[t + 1] = r[old], withTag(r[old + 1], tag)
				return nil
			end
		end
		local bytes, before = if op >= 2 then 32 else 16, if mode == 1 then 0 else by
		return function()
			local addr = (r[n] + before) % TWO_32
			tags.set(addr, tagOf(r[2 * rt + 1]), bytes)
			if op % 2 == 1 then
				zero(addr, bytes)
			end
			if mode ~= 2 then
				stepped(n, by)
			end
			return nil
		end
	end

	local function pair(code: number): Step?
		local mode, by = extract(code, 23, 2), 16 * signed(code, 15, 7)
		local n = 2 * extract(code, 5, 5)
		local t, u = source(extract(code, 0, 5)), source(extract(code, 10, 5))
		if mode == 0 then
			return nil
		end
		return function()
			local addr = (r[n] + (if mode == 1 then 0 else by)) % TWO_32
			tags.set(addr, tagOf(r[n + 1]), 16)
			local at = cpu.atStore(addr, 0, 16)
			buffer.writeu32(m, at, r[t])
			buffer.writeu32(m, at + 4, r[t + 1])
			buffer.writeu32(m, at + 8, r[u])
			buffer.writeu32(m, at + 12, r[u + 1])
			if mode ~= 2 then
				stepped(n, by)
			end
			return nil
		end
	end

	return function(code)
		local d, n = extract(code, 0, 5), extract(code, 5, 5)
		if bit32.band(code, 0xBFC0C000) == 0x91800000 then
			local by, step = 16 * extract(code, 16, 6), extract(code, 10, 4)
			by = if code >= 0xC0000000 then -by else by
			return function()
				local tag = tags.step(tagOf(r[2 * n + 1]), step)
				local lo, hi =
					ArmState.add(r[2 * n], r[2 * n + 1], by % TWO_32, if by < 0 then ONES else 0)
				r[2 * d], r[2 * d + 1] = lo, withTag(hi, tag)
				return nil
			end
		elseif bit32.band(code, 0xDFE00000) == 0x9AC00000 then
			return two(code)
		elseif bit32.band(code, 0xFF200000) == 0xD9200000 then
			return store(code)
		elseif bit32.band(code, 0xFE400000) == 0x68000000 then
			return pair(code)
		elseif bit32.band(code, 0xFFFFF0FF) == 0xD503409F then
			local off = extract(code, 8)
			return function()
				tags.mask(off)
				return nil
			end
		elseif bit32.band(code, 0xFFFFFFE0) == 0xD51B42E0 then
			local from = source(d)
			return function()
				tags.mask(extract(r[from], 25))
				return nil
			end
		elseif bit32.band(code, 0xFFFFFFE0) == 0xD53B42E0 then
			local to = target(d)
			return function()
				r[to], r[to + 1] = tags.masked() * 0x2000000, 0
				return nil
			end
		end
		local dc = bit32.band(code, 0xFFFFFFE0)
		if dc == 0xD50B7460 or dc == 0xD50B7480 then
			local at = source(d)
			return function()
				local addr = r[at] - r[at] % 64
				tags.set(addr, tagOf(r[at + 1]), 64)
				if dc == 0xD50B7480 then
					zero(addr, 64)
				end
				return nil
			end
		end
		return nil
	end
end

-- The registers whose tags an instruction's loads and stores are checked with.
local function bases(code: number): (number?, number?)
	local n = extract(code, 5, 5)
	if bit32.band(code, 0xFFFFFFE0) == 0xD50B7420 then
		return nil, extract(code, 0, 5)
	elseif extract(code, 27) == 0 or extract(code, 25) == 1 then
		return nil, nil
	elseif bit32.band(code, 0xFB200C00) == 0x19000400 then
		local fills = extract(code, 22, 2) == 3
		return if fills then nil else extract(code, 16, 5), extract(code, 0, 5)
	elseif extract(code, 28, 2) == 1 and extract(code, 24) == 0 then
		-- A literal.
		return nil, nil
	end
	if n == SP then
		-- A fixed distance from `sp` isn't checked.
		local group, low = extract(code, 28, 2), extract(code, 10, 2)
		local fixed = extract(code, 26) == 0 or extract(code, 23) == 0
		if group == 3 then
			fixed = extract(code, 24) == 1 or low == 0 or low == 2 - extract(code, 21)
		elseif group == 2 then
			fixed = extract(code, 23) == 0
		end
		if fixed then
			return nil, nil
		end
	end
	return n, n
end

--- A64's decoder with the tag instructions, where every access checks its tag.
function A64Tags.new(cpu: Cpu, tags: Tags.Tags): (code: number, pc: number) -> Step?
	local r = cpu.r
	local loads: number?, stores: number? = nil, nil
	local at, atStore = cpu.at, cpu.atStore
	local checked = table.clone(cpu)
	checked.at = function(base, offset, size)
		if loads then
			tags.check(base, offset, loads, size)
		end
		return at(base, offset, size)
	end
	checked.atStore = function(base, offset, size)
		if stores then
			tags.check(base, offset, stores, size)
		end
		return atStore(base, offset, size)
	end
	local span = cpu.span
	function checked.span(base, offset, size)
		return span(base, offset, size)
			and (not loads or tags.matches(base, offset, loads, size) == 1)
	end
	function checked.expect(high)
		loads, stores = high, high
	end
	local tagging, decode = decoder(cpu, tags), A64.new(checked)

	return function(code, pc)
		local alone = tagging(code)
		if alone then
			return alone
		end
		-- `setg` is `set` with this bit.
		local sets = bit32.band(code, 0xFFE00C00) == 0x1DC00400
		local step = decode(if sets then code - 0x04000000 else code, pc)
		if not step then
			return nil
		end
		local run = step
		local from, to = bases(code)
		if sets and extract(code, 14, 2) == 0 then
			local d, n = 2 * extract(code, 0, 5), 2 * extract(code, 5, 5)
			return function()
				tags.set(r[d], tagOf(r[d + 1]), r[n])
				return run()
			end
		end
		return function()
			loads = if from then r[2 * from + 1] else nil
			stores = if to then r[2 * to + 1] else nil
			return run()
		end
	end
end

return A64Tags
