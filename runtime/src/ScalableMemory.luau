--!strict
-- SVE's interpreted loads and stores, which touch memory only for the lanes that are on.
local ArmState = require("./ArmState")
local ScalableCode = require("./ScalableCode")
local ScalableState = require("./ScalableState")
local Sign = require("./Sign")

type Step = ArmState.Step
type Operand = ScalableCode.Operand
type Lane = ScalableState.Lane

local TWO_32 = 4294967296
local SP = 31
local FFR, PART = ScalableState.FFR, ScalableState.PART
-- Where a predicate is made for loads that repeat 16 or 32 bytes.
local REPEATED = 489
local SIZES: { [string]: number } = { b = 1, h = 2, w = 4, d = 8, q = 16 }

--- Where an instruction's lanes are.
export type Place = {
	-- The address of number `n` of a row, or of lane `n`.
	spot: (n: number) -> number,
	-- Stops the program if the base every lane shares isn't an address.
	checkRow: () -> (),
	checkLane: (n: number) -> (),
	-- Sets the tag of lane `n`'s own address as the one its access is checked with.
	tagLane: (n: number) -> (),
	-- Whether lane `n`'s address has something in its upper bits.
	strays: (n: number) -> boolean,
}

local ScalableMemory = {}

function ScalableMemory.new(state: ScalableState.State)
	local r, cpu = state.r, state.cpu
	local slot = state.slot
	local SIZE = state.size
	local signed, expect = cpu.signed == true, cpu.expect

	local function nothing() end

	-- `size` is a number's bytes, and `row` how many `mul vl` counts.
	local function place(mem: Operand, bits: number, size: number, row: number): Place
		local base, offset = mem.base :: Operand, mem.offset
		local tag = expect or nothing
		local x = if base.kind == "r" then slot(base, true) else 0
		if base.kind == "z" or offset and offset.kind == "z" then
			local vectors = if base.kind == "z" then base else offset :: Operand
			-- A lane of 128 bits takes its address from the lower half.
			local index = state.lane(slot(vectors), math.min(bits, 64), false)
			local apart = math.max(bits // 64, 1)
			local name, how, by = "z" .. vectors.n, mem.how, mem.shift
			local from = if base.kind == "z"
					and offset
					and offset.kind == "r"
				then slot(offset)
				else x
			local fixed = if base.kind == "z"
					and offset
					and offset.kind == "imm"
				then offset
				else nil
			local none = base.kind == "z" and not offset
			local function parts(n: number): (number, number, number, number)
				local lo, hi = index(n * apart)
				if how == "sxtw" then
					hi = bit32.arshift(lo, 31)
				elseif how == "uxtw" then
					hi = 0
				end
				if none then
					return 0, 0, lo, hi
				elseif fixed then
					return fixed.lo, fixed.hi, lo, hi
				end
				return r[from], r[from + 1], lo, hi
			end
			return {
				spot = function(n)
					local lo, _, at = parts(n)
					return (lo + at * 2 ^ by) % TWO_32
				end,
				checkRow = nothing,
				tagLane = if expect and base.kind == "z"
					then function(n)
						local lo, hi, at, high = parts(n)
						local _, sum = ArmState.add(lo, hi, at, high)
						tag(sum)
					end
					else nothing,
				checkLane = if signed
					then function(n)
						local lo, hi, at, high = parts(n)
						Sign.address(lo, hi, at, high, by, name)
					end
					else nothing,
				strays = function(n)
					if not signed then
						return false
					end
					local lo, hi, at, high = parts(n)
					local _, top = ArmState.shl(at, high, by)
					local _, sum = ArmState.add(lo, hi, at * 2 ^ by % TWO_32, top)
					return sum % 0x1000000 ~= 0
				end,
			}
		end
		local name = if base.n == SP then "sp" else "x" .. base.n
		local by, across = 0, nil :: number?
		local shift = if mem.how == "lsl" then mem.shift else 0
		if offset and offset.kind == "imm" then
			by = offset.value * (if mem.how == "mul" then row else 1)
		elseif offset then
			across = slot(offset)
		end
		return {
			spot = function(n)
				local index = if across then r[across] * 2 ^ shift else by
				return (r[x] + index + n * size) % TWO_32
			end,
			checkRow = if signed
				then function()
					local low, high = 0, 0
					if across then
						low, high = r[across], r[across + 1]
					end
					Sign.address(r[x], r[x + 1], low, high, shift, name)
				end
				else nothing,
			checkLane = nothing,
			tagLane = nothing,
			strays = function()
				return signed and r[x + 1] % 0x1000000 ~= 0
			end,
		}
	end

	-- Sets the tag the next accesses are checked with.
	local function tagged(mem: Operand): () -> ()
		local base = mem.base :: Operand
		local offset = mem.offset
		-- A fixed distance from `sp` isn't checked.
		local fixed = not offset or offset.kind == "imm"
		if not expect or base.kind ~= "r" or base.n == SP and fixed then
			return nothing
		end
		local tag, high = expect, slot(base, true) + 1
		return function()
			tag(r[high])
		end
	end

	-- Whether any lane is on.
	local function anyOf(on: number, bits: number): () -> boolean
		local mask = state.read(on, bits)
		return function()
			return state.ends(mask) ~= nil
		end
	end

	--- `step` once the base is found to be good where any lane is on.
	local function guarded(mem: Operand, at: Place, on: number?, bits: number, step: Step): Step
		local tag, some = tagged(mem), if on then anyOf(on, bits) else nil
		return function()
			tag()
			if not some or some() then
				at.checkRow()
			end
			return step()
		end
	end

	local memory = { place = place, guarded = guarded }

	--- The lanes a load reads, `per` numbers apart from number `first`.
	function memory.loads(at: Place, size: number, signs: boolean, per: number, first: number): Lane
		local read = ArmState.loader(cpu, size, signs)
		return function(k)
			at.checkLane(k)
			at.tagLane(k)
			return read(at.spot(k * per + first), 0)
		end
	end

	--- Stores the lanes of the register at slot `from` that are on.
	function memory.store(
		at: Place,
		size: number,
		on: number,
		bits: number,
		per: number,
		first: number,
		lane: Lane
	)
		local write = ArmState.storer(cpu, size)
		for k = 0, 8 * SIZE // bits - 1 do
			if state.isOn(on, bits, k) then
				at.checkLane(k)
				at.tagLane(k)
				local lo, hi = lane(k)
				write(at.spot(k * per + first), 0, lo, hi)
			end
		end
	end

	--- Four words at `base`.
	function memory.loadRow(base: number): (number, number, number, number)
		local m, from = cpu.m, cpu.at(base, 0, 16)
		return buffer.readu32(m, from),
			buffer.readu32(m, from + 4),
			buffer.readu32(m, from + 8),
			buffer.readu32(m, from + 12)
	end

	function memory.storeRow(base: number, a: number, b: number, c: number, d: number)
		local m, to = cpu.m, cpu.atStore(base, 0, 16)
		buffer.writeu32(m, to, a)
		buffer.writeu32(m, to + 4, b)
		buffer.writeu32(m, to + 8, c)
		buffer.writeu32(m, to + 12, d)
	end

	-- `ldr` and `str` of a whole vector or predicate register.
	local function wholeRegister(loads: boolean, reg: Operand, mem: Operand): Step
		local to = slot(reg)
		if reg.kind == "p" then
			local size = math.min(SIZE // 8, 4)
			local at = place(mem, 0, size, SIZE // 8)
			local read, write = ArmState.loader(cpu, size, false), ArmState.storer(cpu, size)
			return guarded(mem, at, nil, 8, function()
				for w = 0, state.past, PART do
					if loads then
						r[to + w] = read(at.spot(w // PART), 0)
					else
						write(at.spot(w // PART), 0, r[to + w], 0)
					end
				end
				return nil
			end)
		end
		local at = place(mem, 0, 16, SIZE)
		return guarded(mem, at, nil, 8, function()
			for part = 0, SIZE // 16 - 1 do
				local v = to + part * PART
				if loads then
					r[v], r[v + 1], r[v + 2], r[v + 3] = memory.loadRow(at.spot(part))
				else
					memory.storeRow(at.spot(part), r[v], r[v + 1], r[v + 2], r[v + 3])
				end
			end
			return nil
		end)
	end

	-- `ldff1` traps only at its first lane and `ldnf1` never does: what can't be read ends the load
	-- and is noted in `ffr`.
	local function whileItWorks(
		first: boolean,
		d: Operand,
		p: Operand,
		at: Place,
		size: number,
		signs: boolean
	): Step
		local bits, on = d.bits, slot(p)
		local read = ArmState.loader(cpu, size, signs)
		local seen, failed = false, false
		local step = state.put(slot(d), bits, on, true, function(k)
			local addr = at.spot(k)
			at.tagLane(k)
			if first and not seen then
				at.checkLane(k)
			elseif not failed then
				failed = at.strays(k) or not state.readable(addr, size)
				if failed then
					for w = 0, state.past, PART do
						r[FFR + w] = bit32.band(r[FFR + w], state.lowest(k * bits // 8, w))
					end
				end
			end
			seen = true
			if failed then
				return 0, 0
			end
			return read(addr, 0)
		end)
		return function()
			seen, failed = false, false
			return step()
		end
	end

	-- Registers whose lanes take 128 bits, which a smaller number fills with zeros.
	local function wholeLanes(
		loads: boolean,
		reg: Operand,
		on: number,
		at: Place,
		size: number
	): Step
		local read, write = ArmState.loader(cpu, size % 16, false), ArmState.storer(cpu, size % 16)
		return function()
			local to, lane = slot(reg), 0
			for k = 0, reg.count * SIZE // 16 - 1 do
				lane = k // reg.count
				if k % reg.count == 0 then
					to = slot(reg) + lane * PART
					if state.isOn(on, 128, lane) then
						at.checkLane(lane)
						at.tagLane(lane)
					end
				end
				if not state.isOn(on, 128, lane) then
					if loads then
						r[to], r[to + 1], r[to + 2], r[to + 3] = 0, 0, 0, 0
					end
				elseif size == 16 and loads then
					r[to], r[to + 1], r[to + 2], r[to + 3] = memory.loadRow(at.spot(k))
				elseif size == 16 then
					memory.storeRow(at.spot(k), r[to], r[to + 1], r[to + 2], r[to + 3])
				elseif loads then
					local lo, hi = read(at.spot(lane), 0)
					r[to], r[to + 1], r[to + 2], r[to + 3] = lo, hi, 0, 0
				else
					write(at.spot(lane), 0, r[to], r[to + 1])
				end
				to = ScalableState.after(to)
			end
			return nil
		end
	end

	--- The step for a load or store, if it is one.
	function memory.step(name: string, ops: { Operand }): Step?
		if string.sub(name, 1, 3) == "prf" then
			return function()
				return nil
			end
		end
		local reg, mem = ops[1], ops[#ops]
		if not mem or mem.kind ~= "mem" or reg.kind ~= "z" and reg.kind ~= "p" then
			return nil
		elseif name == "ldr" or name == "str" then
			return wholeRegister(name == "ldr", reg, mem)
		end
		local way, fault, count, repeats, sign, letter =
			string.match(name, "^([ls][dt])([fn]?[ft]?)(%d)(r?[qo]?)(s?)([bhwdq])$")
		if not way or #ops ~= 3 then
			return nil
		end
		local regs, size, bits = tonumber(count) :: number, SIZES[letter :: string], reg.bits
		local p, on = ops[2], slot(ops[2])
		local at = place(mem, bits, size, SIZE // (bits // 8) * size)
		if bits == 128 then
			return guarded(mem, at, on, bits, wholeLanes(way == "ld", reg, on, at, size))
		elseif repeats == "ro" and SIZE == 16 then
			return nil
		elseif repeats == "rq" and SIZE > 16 or repeats == "ro" and SIZE > 32 then
			local row = if repeats == "rq" then 16 else 32
			at = place(mem, bits, size, row)
			local lane, part = memory.loads(at, size, false, 1, 0), 8 * row // bits
			local step = state.put(slot(reg), bits, REPEATED, true, function(k)
				return lane(k % part)
			end)
			local run = guarded(mem, at, REPEATED, bits, step)
			return function()
				local mask = if row == 16 then r[on] % 0x10000 * 0x10001 else r[on]
				for w = 0, state.past, PART do
					r[REPEATED + w] = mask
				end
				return run()
			end
		elseif repeats == "r" then
			at = place(mem, bits, size, size)
			local lane, lo, hi = memory.loads(at, size, sign == "s", 0, 0), 0, 0
			local step = state.put(slot(reg), bits, on, true, function()
				return lo, hi
			end)
			local some = anyOf(on, bits)
			return guarded(mem, at, on, bits, function()
				if some() then
					lo, hi = lane(0)
				end
				return step()
			end)
		elseif fault == "ff" or fault == "nf" then
			local step = whileItWorks(fault == "ff", reg, p, at, size, sign == "s")
			if fault == "nf" then
				local tag = tagged(mem)
				return function()
					tag()
					return step()
				end
			end
			return guarded(mem, at, on, bits, step)
		end
		local steps: { Step } = {}
		local d = slot(reg)
		for k = 0, regs - 1 do
			if way == "ld" then
				table.insert(
					steps,
					state.put(d, bits, on, true, memory.loads(at, size, sign == "s", regs, k))
				)
			else
				local lane = state.lane(d, bits, false)
				table.insert(steps, function()
					memory.store(at, size, on, bits, regs, k, lane)
					return nil
				end)
			end
			d = ScalableState.after(d)
		end
		return guarded(mem, at, on, bits, function()
			for _, step in steps do
				step()
			end
			return nil
		end)
	end

	return memory
end

export type Memory = typeof(ScalableMemory.new((nil :: any) :: ScalableState.State))

return ScalableMemory
