--!strict
local Dump = require("../dump/Dump")
local Types = require("./Types")
local Unseen = require("../arm/Unseen")

type Copy = Types.Copy
type Program = Types.Program

export type Loop = {
	-- Runs until the program ends, and says whether it did so by returning from its entry.
	go: () -> boolean,
	pc: () -> number,
	-- The block to blame for an error, if not the one at `pc`: a bad jump is reported where it was made.
	blamed: () -> number?,
	totals: () -> (number, number, number),
}

local Loop = {}

local function original(program: Program, mem: buffer, addr: number): Copy?
	-- Thumb code is entered at an odd address.
	addr -= addr % 2
	for _, copy in program.copies or {} do
		local from, to = copy.base, addr + copy.base - copy.entry
		if to < program.dataBase or to + copy.size > buffer.len(mem) then
			continue
		end
		-- The bytes are compared each time, since they may change.
		local same = true
		for past = 0, copy.size - 2, 2 do
			if buffer.readu16(mem, from + past) ~= buffer.readu16(mem, to + past) then
				same = false
				break
			end
		end
		if same then
			return copy
		end
	end
	return nil
end

function Loop.new(
	program: Program,
	blocks: { [number]: Types.Block },
	mem: buffer,
	options: {
		yieldEvery: number,
		yield: () -> (),
		maxTurns: number?,
		profile: { [number]: number }?,
	},
	raise: (trap: Dump.Trap) -> (),
	unseen: Unseen.Unseen?,
	copied: (first: number, past: number) -> ()
): Loop
	local yieldEvery, yield = options.yieldEvery, options.yield
	local maxTurns = options.maxTurns
	local pc = program.entry
	local from = pc
	local jumpedFrom: number? = nil
	local total, yields = 0, 0

	local function find(): Types.Block
		local copy = original(program, mem, pc)
		if copy then
			local by = pc - pc % 2 - copy.entry
			if unseen then
				unseen.copied(by, copy.base, copy.size)
				copied(copy.base + by, copy.base + copy.size + by)
			end
			local block = blocks[copy.entry]
			if block then
				pc = copy.entry
				return block
			end
		end
		local block = if unseen then unseen.block(pc, from) else nil
		if not block then
			jumpedFrom = from
			raise({
				kind = "badJump",
				addr = pc,
				message = string.format("lasm: jump to 0x%08x, which is not an instruction", pc),
			})
		end
		return block :: Types.Block
	end

	local function go(): boolean
		-- maxTurns is checked where the yield countdown runs out, so the loop does no extra work for it.
		local period = if maxTurns then math.min(yieldEvery, maxTurns) else yieldEvery
		local profile = options.profile
		local left, used, sinceYield = period, 0, 0
		while pc ~= 0 do
			local block = blocks[pc] or find()
			-- A block that loops in its function says how many turns it ran.
			local nextPc, turns = block()
			if profile then
				-- Thumb code may be entered at an odd address.
				local entry = pc - pc % 2
				profile[entry] = (profile[entry] or 0) + (turns or 1)
			end
			left -= turns or 1
			from = pc
			if nextPc == nil then
				break
			end
			pc = nextPc
			if left <= 0 then
				used += period - left
				sinceYield += period - left
				if maxTurns and used >= maxTurns then
					pc = from
					raise({
						kind = "turns",
						number = maxTurns,
						message = `lasm: stopped after {maxTurns} blocks`,
					})
				end
				if sinceYield >= yieldEvery then
					yield()
					yields += 1
					sinceYield = 0
				end
				left = period
			end
		end
		total = used + period - left
		return pc == 0
	end

	return {
		go = go,
		pc = function()
			return pc
		end,
		blamed = function()
			return jumpedFrom or (if unseen then unseen.at() else nil)
		end,
		totals = function()
			return total, yields, from
		end,
	}
end

return Loop
