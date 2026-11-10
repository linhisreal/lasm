--!strict
-- Runs what the compiler didn't see: code a program wrote, and its own code once changed.
local ArmCode = require("./ArmCode")
local ArmState = require("./ArmState")
local ScalableState = require("./ScalableState")

type Block = () -> (number?, number?)
export type Rewrites = {
	-- Where Thumb code is, as pairs of its first address and the one past it.
	odd: { number },
	-- The bytes each entry runs, as such pairs.
	code: { [number]: { number } },
	-- Where SME's `za` is, if the program uses it.
	za: number?,
}
export type Unseen = {
	-- What to run at an address no block starts at, or nil if there is no code there. `from` is
	-- the block that jumped.
	block: (pc: number, from: number) -> Block?,
	-- The block of the program that the instruction being interpreted is from, or its own address.
	at: () -> number?,
	protect: (addr: number, size: number, write: boolean) -> (),
	-- Called when a copy starts, `by` past its original, which runs the blocks of the original from `base` on, and
	-- when it is stored to.
	copied: (by: number, base: number, size: number) -> (),
	changed: () -> (),
	-- Whether a store to the program's code is allowed; retires the blocks it changes.
	store: (addr: number, size: number) -> boolean,
}

local PAGE = 4096
local LINE = 64

local Unseen = {}

--- `data` is what memory held at `base` when the program was compiled. `rt` may hold `save` and
--- `load`, which move registers between the blocks' locals and `cpu.r`.
function Unseen.new(
	arm: boolean,
	data: string,
	base: number,
	rewrites: Rewrites,
	blocks: { [number]: Block },
	cpu: ArmState.Cpu,
	rt: any
): Unseen
	local mem = cpu.m
	local writable: { [number]: boolean } = {}
	local retired: { [number]: Block } = {}
	-- The blocks set aside in streaming mode, which only code the compiler never saw can start.
	local held: { [number]: Block } = {}
	local streaming = false
	-- The entries that run any of the bytes in each line.
	local lines: { [number]: { number } } = {}

	local function isThumb(addr: number): boolean
		for k = 1, #rewrites.odd, 2 do
			if addr >= rewrites.odd[k] and addr < rewrites.odd[k + 1] then
				return true
			end
		end
		return false
	end

	-- Thumb code gets here at an odd address, even with a `b` to A32 code, for which a linker
	-- would put in a change of mode.
	local function set(entry: number, block: Block?)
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
				local entries = lines[line] or {}
				lines[line] = entries
				if entries[#entries] ~= entry then
					table.insert(entries, entry)
				end
			end
		end
	end

	-- Brings a block back once its bytes are what it was compiled from.
	local function revive(pc: number): Block?
		local entry = if arm then pc - pc % 2 else pc
		local block = retired[entry]
		if not block then
			return nil
		end
		local code = rewrites.code[entry]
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

	-- The copy that ran last. Once it changes, `aside` has the blocks it ran and `by` gives its own
	-- addresses from theirs.
	local copy: { base: number, past: number, by: number, aside: { [number]: Block }? }? = nil

	local function inCopy(pc: number): boolean
		return copy ~= nil and copy.aside ~= nil and pc >= copy.base and pc < copy.past
	end

	local function restore()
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

	local function afterCall(pc: number): boolean
		if arm and (pc % 2 == 1 or isThumb(pc)) then
			local at = pc - pc % 2
			local first, second = buffer.readu16(mem, at - 4), buffer.readu16(mem, at - 2)
			return first // 0x800 == 0x1E and second // 0x4000 == 3 or second // 0x80 == 0x8F
		end
		local word = buffer.readu32(mem, pc - 4)
		if not arm then
			return word // 0x4000000 == 0x25 or bit32.band(word, 0xFEFFF000) == 0xD63F0000
		end
		return word // 0x1000000 % 16 == 11
			or word // 0x2000000 == 0x7D
			or bit32.band(word, 0x0FFFFFF0) == 0x012FFF30
	end

	local code = ArmCode.new(cpu, function(pc: number): boolean
		return inCopy(pc) or (blocks[pc] or revive(pc)) ~= nil
	end, if arm then isThumb else nil)

	-- The blocks don't check the mode, so while it's on the interpreter, which does, runs them.
	local function follow()
		local now = not arm and not rewrites.za and (cpu.r[ScalableState.SVCR] or 0) % 2 == 1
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
	local function interpret(): (number?, number?)
		running = true
		local save, load = rt.save :: (() -> ())?, rt.load :: (() -> ())?
		if save then
			save()
		end
		local to, turns = code.run(target)
		follow()
		if load then
			load()
		end
		running = false
		return to, turns
	end

	return {
		block = function(pc, from)
			if copy and inCopy(pc) then
				if inCopy(from) or afterCall(pc) then
					local odd = arm and pc % 2 == 0 and isThumb(pc)
					pc += copy.by + (if odd then 1 else 0)
				else
					restore()
					return blocks[pc]
				end
			end
			local found = revive(pc)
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
					local within = pc >= ranges[k] and pc < ranges[k + 1]
					if within and entry <= pc and (not from or entry > from) then
						from = entry
					end
				end
			end
			return from or pc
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
		changed = function()
			if not copy or copy.aside then
				return
			end
			local aside = {}
			for entry in rewrites.code do
				local block = blocks[entry]
				if block and entry >= copy.base and entry < copy.past then
					aside[entry] = block
					set(entry, nil)
				end
			end
			copy.aside = aside
		end,
		store = function(addr, size)
			local past = addr + size
			for page = addr // PAGE, (past - 1) // PAGE do
				if not writable[page] then
					return false
				end
			end
			for line = addr // LINE, (past - 1) // LINE do
				for _, entry in lines[line] or {} do
					local ranges = rewrites.code[entry]
					for k = 1, #ranges, 2 do
						local block = blocks[entry] or held[entry]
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

return Unseen
