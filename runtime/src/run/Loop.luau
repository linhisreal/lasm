--!strict
const Types = require("./Types")
const UnseenTypes = require("@lasm/arm/UnseenTypes")
const DumpProgram = require("@lasm/dump/DumpProgram")

type Copy = Types.Copy
type Program = Types.Program

export type Loop = {
	go: () -> boolean,
	-- Where `go` carries on after an error.
	enter: (addr: number) -> (),
	-- Goes on at `addr`, after so many turns run elsewhere.
	move: (addr: number, turns: number) -> (),
	pc: () -> number,
	-- The block to blame if not the one at `pc`: a bad jump is reported where it was made.
	blamed: () -> number?,
	totals: () -> (number, number, number),
}

export type Options = {
	yieldEvery: number,
	-- The engine's turn and other threads', and the engine's alone.
	yield: () -> (),
	hold: () -> (),
	-- Where the C library starts, inside which no other thread gets a turn.
	library: number?,
	-- Where it ends, which code made at run time comes after.
	past: number?,
	maxTurns: number?,
	profile: { [number]: number }?,
	sampler: { act: ((pc: number) -> ())? },
}

const FAULT_TURNS = 1000

const function stopped(turns: number): DumpProgram.Trap
	return { kind = "turns", number = turns, message = `lasm: stopped after {turns} blocks` }
end

const function original(program: Program, mem: buffer, addr: number): Copy?
	-- Thumb code is entered at an odd address.
	addr -= addr % 2
	for _, copy in program.copies or {} do
		const from, to = copy.base, addr + copy.base - copy.entry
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

export function new(
	program: Program,
	blocks: { [number]: Types.Block },
	mem: buffer,
	start: number,
	options: Options,
	raise: (trap: DumpProgram.Trap) -> (),
	unseen: UnseenTypes.Unseen?,
	copied: (first: number, past: number) -> ()
): Loop
	const yieldEvery, yield, hold = options.yieldEvery, options.yield, options.hold
	const library, past = options.library or math.huge, options.past or math.huge
	const maxTurns, sampler = options.maxTurns, options.sampler
	local pc = start
	local from = pc
	local jumpedFrom: number? = nil
	local total, yields = 0, 0
	local used, sinceYield = 0, 0

	const function find(): Types.Block
		const copy = original(program, mem, pc)
		if copy then
			const by = pc - pc % 2 - copy.entry
			if unseen then
				unseen.copied(by, copy.base, copy.size)
				copied(copy.base + by, copy.base + copy.size + by)
			end
			const block = blocks[copy.entry]
			if block then
				pc = copy.entry
				return block
			end
		end
		const block = if unseen then unseen.block(pc, from) else nil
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

	const function go(): boolean
		-- `maxTurns` is checked only when a yield is due, to keep the loop fast.
		const period = if maxTurns then math.min(yieldEvery, maxTurns) else yieldEvery
		const profile = options.profile
		local slice = period
		local left = slice
		while pc ~= 0 do
			const block = blocks[pc] or find()
			const nextPc, turns = block()
			if profile then
				-- Thumb code may be entered at an odd address.
				const entry = pc - pc % 2
				profile[entry] = (profile[entry] or 0) + (turns or 1)
			end
			left -= turns or 1
			from = pc
			if nextPc == nil then
				break
			end
			pc = nextPc
			if left <= 0 then
				used += slice - left
				total = used
				sinceYield += slice - left
				const sample = if slice == period then sampler.act else nil
				if sample then
					sample(pc)
				end
				if maxTurns and used >= maxTurns then
					pc = from
					raise(stopped(maxTurns))
				end
				slice = period
				if sinceYield >= yieldEvery then
					if pc < library or pc >= past then
						yield()
						yields += 1
						sinceYield = 0
					else
						slice = 1
						if sinceYield >= 2 * yieldEvery then
							hold()
							yields += 1
							sinceYield = yieldEvery
						end
					end
				end
				left = slice
			end
		end
		used += slice - left
		total = used
		return pc == 0
	end

	return {
		go = go,
		enter = function(addr: number)
			pc, jumpedFrom = addr, nil
			-- How far an interrupted `go` came is lost, so a fault counts as some turns of its own.
			used += FAULT_TURNS
			sinceYield += FAULT_TURNS
			if maxTurns and used >= maxTurns then
				raise(stopped(maxTurns))
			elseif sinceYield >= yieldEvery then
				yield()
				yields += 1
				sinceYield = 0
			end
		end,
		move = function(addr, turns)
			pc, jumpedFrom = addr, nil
			used += turns
		end,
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
