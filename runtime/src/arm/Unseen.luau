--!strict
const ArmCode = require("./ArmCode")
const ArmState = require("./ArmState")
const ScalableState = require("./scalable/ScalableState")

type Block = () -> (number?, number?)
export type Rewrites = {
	odd: { number },
	code: { [number]: { number } },
}
-- What a new process needs to know of its parent's code, whose bytes it has a copy of.
export type Copy = { base: number, past: number, by: number, aside: boolean }
export type State = {
	writable: { [number]: boolean },
	retired: { number },
	copy: Copy?,
}
export type Unseen = {
	-- Nil if there is no code there; `from` is the block that jumped.
	block: (pc: number, from: number) -> Block?,
	at: () -> number?,
	-- The instruction itself, where `at` has the entry before it.
	exact: () -> number?,
	-- An error came out of it.
	halt: () -> (),
	protect: (addr: number, size: number, write: boolean) -> (),
	copied: (by: number, base: number, size: number) -> (),
	changed: (addr: number, size: number) -> (),
	-- Whether a store to the program's code is allowed; retires the blocks it changes.
	store: (addr: number, size: number) -> boolean,
	state: () -> State,
	adopt: (state: State) -> (),
	-- Goes on in the copy of another, or in none.
	resume: (copy: Copy?) -> (),
}

const PAGE = 4096
const LINE = 64

export function new(
	arm: boolean,
	data: string,
	base: number,
	rewrites: Rewrites,
	blocks: { [number]: Block },
	cpu: ArmState.Cpu,
	rt: any
): Unseen
	const mem = cpu.m
	const writable: { [number]: boolean } = {}
	const retired: { [number]: Block } = {}
	-- The blocks set aside in streaming mode, which only code the compiler never saw can start.
	const held: { [number]: Block } = {}
	local streaming = false
	const lines: { [number]: { number } } = {}

	const function isThumb(addr: number): boolean
		for k = 1, #rewrites.odd, 2 do
			if addr >= rewrites.odd[k] and addr < rewrites.odd[k + 1] then
				return true
			end
		end
		return false
	end

	const function set(entry: number, block: Block?)
		-- A `b` from Thumb to A32 code comes with an odd address, where a linker changes the mode.
		blocks[entry] = block
		if arm then
			blocks[entry + 1] = block
		end
	end

	for entry, code in rewrites.code do
		if arm and blocks[entry] then
			set(entry, blocks[entry])
		end
		for k = 1, #code, 2 do
			for line = code[k] // LINE, (code[k + 1] - 1) // LINE do
				const entries = lines[line] or {}
				lines[line] = entries
				if entries[#entries] ~= entry then
					table.insert(entries, entry)
				end
			end
		end
	end

	const function revive(pc: number): Block?
		const entry = if arm then pc - pc % 2 else pc
		const block = retired[entry]
		if not block then
			return nil
		end
		const code = rewrites.code[entry]
		for k = 1, #code, 2 do
			for addr = code[k], code[k + 1] - 1 do
				if buffer.readu8(mem, addr) ~= string.byte(data, addr - base + 1) then
					return nil
				end
			end
		end
		retired[entry] = nil
		if streaming then
			held[entry] = block
			return nil
		end
		set(entry, block)
		return block
	end

	-- Once it changes, `aside` has the blocks it ran, and `by` gives its addresses from theirs.
	local copy: { base: number, past: number, by: number, aside: { [number]: Block }? }? = nil

	const function inCopy(pc: number): boolean
		return copy ~= nil and copy.aside ~= nil and pc >= copy.base and pc < copy.past
	end

	const function restore()
		if copy and copy.aside then
			for entry, block in copy.aside do
				if streaming then
					held[entry] = block
				else
					set(entry, block)
				end
			end
			copy.aside = nil
		end
	end

	const function afterCall(pc: number): boolean
		if arm and (pc % 2 == 1 or isThumb(pc)) then
			const at = pc - pc % 2
			const first, second = buffer.readu16(mem, at - 4), buffer.readu16(mem, at - 2)
			return first // 0x800 == 0x1E and second // 0x4000 == 3 or second // 0x80 == 0x8F
		end
		const word = buffer.readu32(mem, pc - 4)
		if not arm then
			return word // 0x4000000 == 0x25 or bit32.band(word, 0xFEFFF000) == 0xD63F0000
		end
		return word // 0x1000000 % 16 == 11
			or word // 0x2000000 == 0x7D
			or bit32.band(word, 0x0FFFFFF0) == 0x012FFF30
	end

	const code = ArmCode.new(cpu, function(pc: number): boolean
		return inCopy(pc) or (blocks[pc] or revive(pc)) ~= nil
	end, if arm then isThumb else nil)

	const function follow()
		-- The blocks don't check the mode, so while it's on the interpreter, which does, runs them.
		const now = not arm and not cpu.za and (cpu.r[ScalableState.SVCR] or 0) % 2 == 1
		if now == streaming then
			return
		end
		streaming = now
		if now then
			for entry in rewrites.code do
				held[entry], blocks[entry] = blocks[entry], nil
			end
		else
			for entry, block in held do
				blocks[entry] = block
			end
			table.clear(held)
		end
	end

	local target, running = 0, false
	const function interpret(): (number?, number?)
		running = true
		const save, load = rt.save :: (() -> ())?, rt.load :: (() -> ())?
		if save then
			save()
		end
		const to, turns = code.run(target)
		follow()
		if load then
			load()
		end
		running = false
		return to, turns
	end

	const function setAside()
		if not copy or copy.aside then
			return
		end
		const aside = {}
		for entry in rewrites.code do
			const block = blocks[entry]
			if block and entry >= copy.base and entry < copy.past then
				aside[entry] = block
				set(entry, nil)
			end
		end
		copy.aside = aside
	end

	const function resume(its: Copy?)
		restore()
		copy = if its then { base = its.base, past = its.past, by = its.by, aside = nil } else nil
		if its and its.aside then
			setAside()
		end
		follow()
	end

	return {
		block = function(pc, from)
			if copy and inCopy(pc) then
				if inCopy(from) or afterCall(pc) then
					const odd = arm and pc % 2 == 0 and isThumb(pc)
					pc += copy.by + (if odd then 1 else 0)
				else
					restore()
					return blocks[pc]
				end
			end
			const found = revive(pc)
			if found then
				return found
			end
			target = pc
			return if code.starts(pc) then interpret else nil
		end,
		at = function()
			if not running then
				return nil
			end
			local pc, from = code.at(), nil
			for entry, ranges in rewrites.code do
				for k = 1, #ranges, 2 do
					const within = pc >= ranges[k] and pc < ranges[k + 1]
					if within and entry <= pc and (not from or entry > from) then
						from = entry
					end
				end
			end
			return from or pc
		end,
		exact = function()
			return if running then code.exact() else nil
		end,
		halt = function()
			running = false
		end,
		protect = function(addr, size, write)
			for page = addr // PAGE, (addr + size - 1) // PAGE do
				writable[page] = write
			end
		end,
		copied = function(by, start, size)
			restore()
			copy = { base = start, past = start + size, by = by, aside = nil }
		end,
		changed = function(addr, size)
			if copy and addr < copy.past + copy.by and addr + size > copy.base + copy.by then
				setAside()
			end
		end,
		state = function()
			const entries = {}
			for entry in retired do
				table.insert(entries, entry)
			end
			const now = copy
			return {
				writable = writable,
				retired = entries,
				copy = if now then
						{
							base = now.base,
							past = now.past,
							by = now.by,
							aside = now.aside ~= nil,
						}
					else
						nil,
			}
		end,
		adopt = function(state)
			for page, write in state.writable do
				writable[page] = write
			end
			for _, entry in state.retired do
				retired[entry] = blocks[entry]
				set(entry, nil)
			end
			resume(state.copy)
		end,
		resume = resume,
		store = function(addr, size)
			const past = addr + size
			for page = addr // PAGE, (past - 1) // PAGE do
				if not writable[page] then
					return false
				end
			end
			for line = addr // LINE, (past - 1) // LINE do
				for _, entry in lines[line] or {} do
					const ranges = rewrites.code[entry]
					for k = 1, #ranges, 2 do
						const block = blocks[entry] or held[entry]
						if block and addr < ranges[k + 1] and past > ranges[k] then
							retired[entry], held[entry] = block, nil
							set(entry, nil)
						end
					end
				end
			end
			return true
		end,
	}
end
