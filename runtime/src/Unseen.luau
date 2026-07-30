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
	-- What to run at an address no block starts at, or nil if there is no code there.
	block: (pc: number) -> Block?,
	-- The block of the program that the instruction being interpreted is from, or its own address.
	at: () -> number?,
	protect: (addr: number, size: number, write: boolean) -> (),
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

	local code = ArmCode.new(cpu, function(pc: number): boolean
		return (blocks[pc] or revive(pc)) ~= nil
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
		block = function(pc)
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
