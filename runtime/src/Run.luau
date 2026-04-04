--!strict
local Int32 = require("./Int32")
local Int64 = require("./Int64")
local Memory = require("./Memory")
local Syscalls = require("./Syscalls")

export type Handler = Syscalls.Handler

export type Program = {
	arch: "riscv32",
	entry: number,
	dataBase: number,
	data: string,
	bssSize: number,
	blocks: (
		regs: { [number]: number },
		mem: buffer,
		sys: () -> boolean,
		rt: any
	) -> { [number]: () -> number? },
}

export type RunOptions = {
	memorySize: number?,
	stdout: ((text: string) -> ())?,
	yieldEvery: number?,
	yield: (() -> ())?,
	bridge: { [number]: Handler }?,
}

export type RunResult = {
	exitCode: number,
}

local DEFAULT_MEMORY = 0x100000
local DEFAULT_YIELD_EVERY = 10000
local SP, RA, A0 = 2, 1, 10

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
	local regs: { [number]: number } = {}
	for i = 0, 31 do
		regs[i] = 0
	end
	regs[SP] = memorySize
	regs[RA] = 0

	local exitCode: number? = nil
	local sys = Syscalls.dispatcher(program.arch, regs, mem, {
		stdout = stdout :: (string) -> (),
		onExit = function(code)
			exitCode = code
		end,
		bridge = opts.bridge,
	})
	-- Everything below the data base traps, so a null pointer fails instead of reading zeros.
	local lowest = program.dataBase
	local function at(addr: number, size: number): number
		if addr < lowest or addr + size > memorySize then
			error(string.format("lasm: memory access at 0x%08x is out of bounds", addr), 0)
		end
		return addr
	end
	local blocks = program.blocks(regs, mem, sys, { Int32 = Int32, Int64 = Int64, at = at })

	local pc = program.entry
	local ok, err = pcall(function()
		local dispatches = 0
		while pc ~= 0 do
			local block = blocks[pc]
			if not block then
				error(string.format("lasm: jump to 0x%08x, which is not an instruction", pc), 0)
			end
			local nextPc = block()
			if nextPc == nil then
				return
			end
			pc = nextPc
			dispatches += 1
			if dispatches % yieldEvery == 0 then
				yield()
			end
		end
		-- Returning from main lands on address 0, which ra starts at.
		exitCode = Int32.signed(regs[A0])
	end)
	flush()
	if not ok then
		local message = tostring(err)
		if not string.find(message, "lasm: jump to", 1, true) then
			message ..= string.format(" (in block 0x%08x)", pc)
		end
		error(message, 0)
	end
	return { exitCode = exitCode or 0 }
end

return run
