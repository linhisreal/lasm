--!strict
local Float = require("./Float")
local Int32 = require("./Int32")
local Int64 = require("./Int64")
local RiscvFloat = require("./RiscvFloat")
local Simd = require("./Simd")
local Dump = require("./Dump")
local Memory = require("./Memory")
local Syscalls = require("./Syscalls")

export type Handler = Syscalls.Handler

-- Where each block's code came from, for crash dumps; generated code never reads it.
export type Debug = {
	file: string,
	lines: { [number]: { number } },
	text: { [number]: string }?,
	labels: { [number]: string },
}

export type Program = {
	arch: "riscv32" | "x86_64",
	entry: number,
	dataBase: number,
	data: string,
	bssSize: number,
	rodata: { base: number, size: number }?,
	debug: Debug?,
	blocks: (
		regs: { [number]: number },
		mem: buffer,
		sys: () -> boolean,
		rt: any
	) -> { [number]: () -> (number?, number?) },
}

export type RunOptions = {
	memorySize: number?,
	stdout: ((text: string) -> ())?,
	yieldEvery: number?,
	yield: (() -> ())?,
	bridge: { [number]: Handler }?,
	profile: { [number]: number }?,
	report: ((text: string) -> ())?,
	maxTurns: number?,
}

export type RunResult = {
	exitCode: number,
}

local DEFAULT_MEMORY = 0x100000
local DEFAULT_YIELD_EVERY = 10000
type Setup = { slots: number, sp: number, ra: number?, exit: number }

-- x86-64 has no link register: main's return address 0 is the qword at the top of the stack.
local SETUPS: { [string]: Setup } = {
	riscv32 = { slots = 102, sp = 2, ra = 1, exit = 10 },
	x86_64 = { slots = 170, sp = 8, exit = 0 },
}

-- print() always ends the line, so hold partial writes until a newline arrives.
local function linePrinter(): ((text: string) -> (), () -> ())
	local pending = ""
	local function write(text: string)
		pending ..= text
		while true do
			local newline = string.find(pending, "\n", 1, true)
			if not newline then
				break
			end
			print(string.sub(pending, 1, newline - 1))
			pending = string.sub(pending, newline + 1)
		end
	end
	local function flush()
		if pending ~= "" then
			print(pending)
			pending = ""
		end
	end
	return write, flush
end

local function classify(message: string): Dump.Trap
	if string.find(message, "lasm: divide error", 1, true) then
		return { kind = "divide", message = message }
	elseif string.find(message, "lasm: floating-point exception", 1, true) then
		return { kind = "float", message = message }
	end
	local number = string.match(message, "lasm: unknown syscall (%d+)")
	if number then
		return { kind = "syscall", number = tonumber(number), message = message }
	end
	return { kind = "other", message = message }
end

local function run(program: Program, options: RunOptions?): RunResult
	local opts: RunOptions = options or {}
	local memorySize = opts.memorySize or DEFAULT_MEMORY
	local yieldEvery = opts.yieldEvery or DEFAULT_YIELD_EVERY
	if yieldEvery < 1 then
		error("lasm: yieldEvery must be at least 1", 2)
	end
	local yield = opts.yield or function() end
	local stdout, flush = opts.stdout, function() end
	if not stdout then
		stdout, flush = linePrinter()
	end

	local mem = Memory.new(memorySize, program.dataBase, program.data, program.bssSize)
	local setup = SETUPS[program.arch]
	if not setup then
		error(`lasm: unsupported arch {program.arch}`, 2)
	end
	local regs: { [number]: number } = {}
	for i = 0, setup.slots - 1 do
		regs[i] = 0
	end
	regs[setup.sp] = if setup.ra then memorySize else memorySize - 8

	-- Everything below the data base traps, so a null pointer fails instead of reading zeros.
	local lowest = program.dataBase
	local fault: Dump.Trap? = nil
	local rodata = program.rodata
	-- With .rodata, stores go through atStore, so at only loads.
	local loads = if rodata then false else nil
	local function outside(addr: number, size: number, store: boolean?): never
		local message = string.format("lasm: memory access at 0x%08x is out of bounds", addr)
		local kind = if addr < lowest then "belowData" else "outOfBounds"
		fault = { kind = kind, addr = addr, size = size, store = store, message = message }
		error(message, 0)
	end
	local function at(base: number, offset: number, size: number): number
		local addr = (base + offset) % 4294967296
		if addr < lowest or addr + size > memorySize then
			outside(addr, size, loads)
		end
		return addr
	end
	-- Codegen checks a block's accesses off one base at once and repeats the exact checks only on failure.
	local function span(base: number, offset: number, size: number): boolean
		local addr = (base + offset) % 4294967296
		return addr >= lowest and addr + size <= memorySize
	end
	local atStore = at
	if rodata then
		local first, past = rodata.base, rodata.base + rodata.size
		atStore = function(base: number, offset: number, size: number): number
			local addr = (base + offset) % 4294967296
			if addr < lowest or addr + size > memorySize then
				outside(addr, size, true)
			elseif addr < past and addr + size > first then
				local message = string.format("lasm: write to read-only memory at 0x%08x", addr)
				fault =
					{ kind = "readOnly", addr = addr, size = size, store = true, message = message }
				error(message, 0)
			end
			return addr
		end
	end
	local exitCode: number? = nil
	local sys = Syscalls.dispatcher(program.arch, regs, mem, {
		stdout = stdout :: (string) -> (),
		onExit = function(code)
			exitCode = code
		end,
		bridge = opts.bridge,
		store = function(addr: number, size: number): number
			return atStore(addr, 0, size)
		end,
	})
	local started = os.clock()
	local function clock(): (number, number)
		local us = math.floor((os.clock() - started) * 1e6)
		return us % 4294967296, us // 4294967296
	end
	local blocks = program.blocks(regs, mem, sys, {
		Float = if program.arch == "riscv32" then RiscvFloat else Float,
		Int32 = Int32,
		Int64 = Int64,
		Simd = Simd,
		at = at,
		atStore = atStore,
		span = span,
		clock = clock,
	})

	local pc = program.entry
	-- A bad jump is reported in the block that made it, not at its target.
	local jumpedFrom: number? = nil
	local maxTurns = opts.maxTurns
	local ok, err = pcall(function()
		local profile = opts.profile
		-- maxTurns is checked where the yield countdown runs out, so the loop does no extra work for it.
		local period = if maxTurns then math.min(yieldEvery, maxTurns) else yieldEvery
		local left, used, sinceYield = period, 0, 0
		local from = pc
		while pc ~= 0 do
			local block = blocks[pc]
			if not block then
				local message =
					string.format("lasm: jump to 0x%08x, which is not an instruction", pc)
				fault = { kind = "badJump", addr = pc, message = message }
				jumpedFrom = from
				error(message, 0)
			end
			-- A block that loops in its function says how many turns it ran.
			local nextPc, turns = block()
			if profile then
				profile[pc] = (profile[pc] or 0) + (turns or 1)
			end
			if nextPc == nil then
				return
			end
			left -= turns or 1
			from = pc
			pc = nextPc
			if left <= 0 then
				used += period - left
				sinceYield += period - left
				if maxTurns and used >= maxTurns then
					local message = `lasm: stopped after {maxTurns} blocks`
					fault = { kind = "turns", number = maxTurns, message = message }
					error(message, 0)
				end
				if sinceYield >= yieldEvery then
					yield()
					sinceYield = 0
				end
				left = period
			end
		end
		-- Block 0 stores registers held in locals back into regs before the program ends.
		local exit = blocks[0]
		if exit then
			exit()
		end
		exitCode = Int32.signed(regs[setup.exit])
	end)
	flush()
	if not ok then
		local message = tostring(err)
		local block = jumpedFrom or pc
		local where = Dump.where(program, block)
		if where then
			local report = opts.report
			if report then
				report(Dump.crash(program, block, fault or classify(message), nil, memorySize))
			end
			message ..= ` ({where})`
		elseif not string.find(message, "lasm: jump to", 1, true) then
			message ..= string.format(" (in block 0x%08x)", pc)
		end
		error(message, 0)
	end
	return { exitCode = exitCode or 0 }
end

return run
