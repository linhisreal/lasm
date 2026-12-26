--!strict
local Access = require("./Access")
local ArmCode = require("../arm/ArmCode")
local ArmFloat = require("../arm/ArmFloat")
local ArmState = require("../arm/ArmState")
local Avx512 = require("../x86/Avx512")
local CallRing = require("./CallRing")
local Dump = require("../dump/Dump")
local Extended = require("../x86/Extended")
local Faults = require("./Faults")
local Files = require("../system/Files")
local Float = require("../math/Float")
local Guards = require("../riscv/Guards")
local Int32 = require("../math/Int32")
local Int64 = require("../math/Int64")
local Loop = require("./Loop")
local Memory = require("../system/Memory")
local Printer = require("./Printer")
local RiscvFloat = require("../riscv/RiscvFloat")
local ScalableState = require("../arm/scalable/ScalableState")
local Sign = require("../arm/Sign")
local Simd = require("../math/Simd")
local Syscalls = require("../system/Syscalls")
local Tags = require("../arm/Tags")
local Tiles = require("../x86/Tiles")
local Types = require("./Types")
local Unseen = require("../arm/Unseen")
local Vector = require("../riscv/Vector")

type Program = Types.Program
type Registers = { [number]: number }

type Stop = { message: string, trap: Dump.Trap, block: number, pos: number? }

local TWO_32 = 4294967296
local DEFAULT_MEMORY = 0x100000
local DEFAULT_YIELD_EVERY = 10000

type Setup = {
	slots: number,
	sp: number,
	ra: number?,
	exit: number,
	-- Where `main` finds argc, argv and envp, and the size of a pointer.
	args: { number },
	pointer: number,
}

-- x86-64 has no link register: main's return address 0 is the qword at the top of the stack.
local SETUPS: { [string]: Setup } = {
	riscv32 = { slots = 258, sp = 2, ra = 1, exit = 10, args = { 10, 11, 12 }, pointer = 4 },
	x86_64 = { slots = 260, sp = 8, exit = 0, args = { 14, 12, 4 }, pointer = 8 },
	aarch64 = { slots = 292, sp = 62, ra = 60, exit = 0, args = { 0, 2, 4 }, pointer = 8 },
	-- A32 keeps rN in the slot A64 gives xN, and sp in A64's.
	arm = { slots = 204, sp = 62, ra = 28, exit = 0, args = { 0, 2, 4 }, pointer = 4 },
}

local function registers(program: Program, setup: Setup, memorySize: number): Registers
	local regs = {}
	local slots = setup.slots
	if program.vector then
		slots = math.max(slots, 16 * program.vector)
	end
	for i = 0, slots - 1 do
		regs[i] = 0
	end
	regs[setup.sp] = if setup.ra then memorySize else memorySize - 8
	return regs
end

local function arguments(program: Program, given: { string }?): { string }?
	-- A bad debug table must not stop a program.
	local debug: any = if type(program.debug) == "table" then program.debug else {}
	local labels = if type(debug.labels) == "table" then debug.labels else {}
	-- Linux starts `_start` with empty registers.
	if labels[program.entry] == "_start" then
		return nil
	end
	local file = if type(debug.file) == "string" then debug.file else "program"
	return { string.match(file, "([^/]+)%.%w+$") or file, unpack(given or {}) }
end

local function random(): (number, number)
	return math.random(0, 65535) * 65536 + math.random(0, 65535),
		math.random(0, 65535) * 65536 + math.random(0, 65535)
end

local function floats(program: Program): any
	if program.arch == "riscv32" then
		return RiscvFloat
	elseif program.arch == "x86_64" then
		return Float
	end
	return ArmFloat
end

local function vectors(program: Program, regs: Registers, mem: buffer, access: Access.Access): any
	local at, atStore = access.at, access.atStore
	if program.arch == "x86_64" then
		local all = Tiles.new(mem, at, atStore)
		if program.vector then
			for name, method in Avx512.new(mem, at, atStore) do
				all[name] = method
			end
		end
		return all
	elseif program.arch == "riscv32" and program.vector then
		return Vector.new(program.vector, mem, at, atStore, access.span)
	elseif program.resizes then
		return { clear = ScalableState.clearing(regs, program.vector or 16) }
	end
	return nil
end

local function classify(message: string): Dump.Trap
	if string.find(message, "lasm: divide error", 1, true) then
		local dividend, divisor, kind, bits =
			string.match(message, "divide error: (0x%x+) / (0x%x+), (%a+) (%d+)%-bit quotient")
		return {
			kind = "divide",
			dividend = dividend,
			divisor = divisor,
			signed = if kind then kind == "signed" else nil,
			bits = tonumber(bits),
			message = message,
		}
	elseif string.find(message, "lasm: floating-point exception", 1, true) then
		local exceptions = {}
		for code in string.gmatch(string.match(message, "exception: ([%u ]+)") or "", "%u%u") do
			table.insert(exceptions, code)
		end
		return { kind = "float", exceptions = exceptions, message = message }
	end
	local number = string.match(message, "lasm: unknown syscall (%d+)")
	if number then
		return { kind = "syscall", number = tonumber(number), message = message }
	end
	return { kind = "other", message = message }
end

local function placed(program: Program, block: number, pos: number?): string?
	-- An error while describing one must not replace it.
	local ok, where = pcall(Dump.where, program, block, pos)
	return if ok then where else nil
end

local function report(
	program: Program,
	block: number,
	trap: Dump.Trap,
	state: Dump.State?,
	memorySize: number,
	opts: Types.RunOptions
)
	if opts.report then
		local ok, dump = pcall(Dump.crash, program, block, trap, state, memorySize, opts.color)
		if ok then
			opts.report(dump)
		end
	end
end

local function leaveStreaming(
	sys: () -> boolean,
	regs: Registers,
	rt: any,
	vector: number
): () -> boolean
	-- Only code the compiler never saw can have entered streaming mode, which a call ends.
	return function()
		if regs[ScalableState.SVCR] % 2 == 1 then
			rt.save()
			ScalableState.clear(regs, vector)
			regs[ScalableState.SVCR] -= 1
			rt.load()
		end
		return sys()
	end
end

local Run = {}

function Run.run(program: Program, options: Types.RunOptions?): Types.RunResult
	local opts: Types.RunOptions = options or {}
	local memorySize = opts.memorySize or DEFAULT_MEMORY
	local yieldEvery = opts.yieldEvery or DEFAULT_YIELD_EVERY
	if yieldEvery < 1 then
		error("lasm: yieldEvery must be at least 1", 2)
	end
	local setup = SETUPS[program.arch]
	if not setup then
		error(`lasm: unsupported arch {program.arch}`, 2)
	end

	local write, flush = opts.stdout, function() end
	if not write then
		write, flush = Printer.new()
	end
	local out = write :: (string) -> ()
	local written = 0
	local files = Files.new({
		stdout = function(text: string)
			written += #text
			out(text)
		end,
		stdin = opts.stdin,
		files = opts.files,
		now = function(): number
			return os.time()
		end,
	})

	local fault: Dump.Trap? = nil
	local function raise(trap: Dump.Trap): ()
		fault = trap
		error(trap.message, 0)
	end

	local mem = Memory.new(memorySize, program.dataBase, program.data, program.bssSize)
	local regs = registers(program, setup, memorySize)
	local free = program.dataBase + #program.data + program.bssSize
	local given = arguments(program, opts.args)
	if given then
		local argc, argv, envp = unpack(setup.args)
		regs[argc] = #given
		regs[argv], regs[envp], free = Memory.arguments(mem, free, given, setup.pointer)
	end
	local rodata = program.rodata
	local guards = if program.arch == "riscv32" and rodata
		then Guards.new(mem, rodata.base, rodata.size)
		else nil
	local access = Access.new(program, memorySize, guards, raise)
	local at, atStore = access.at, access.atStore
	local tags = if program.tags then Tags.new(memorySize, at, atStore) else nil
	local lengths = if program.arch == "aarch64"
		then ScalableState.lengths(regs, program.vector or 16)
		else nil

	local started = os.clock()
	local function clock(): (number, number)
		local us = math.floor((os.clock() - started) * 1e6)
		return us % TWO_32, us // TWO_32
	end

	local rt: any
	local loop: Loop.Loop
	-- Where the C library takes over after a fault, and where it reads what happened.
	local handler, record = 0, 0
	local stopped: Stop? = nil
	local refused = false
	local unseen: Unseen.Unseen? = nil
	local exitCode: number? = nil
	local function position(): number?
		local now = rt.position :: (() -> number)?
		return if now then now() else nil
	end

	local syscalls = opts.syscalls
	local pause = opts.yield or function() end
	local function log(number: number, args: { number }, result: number?, handled: boolean)
		-- The log must never turn into the program's own error.
		local ok, line =
			pcall(Dump.syscall, program, loop.pc(), position(), number, args, result, handled, mem)
		if syscalls then
			syscalls(if ok then line else `syscall {number}`)
		end
	end

	local sys = Syscalls.dispatcher(program.arch, regs, mem, {
		log = if syscalls then log else nil,
		files = files,
		onExit = function(code)
			exitCode = code
		end,
		bridge = opts.bridge,
		store = function(addr: number, size: number): number
			return atStore(addr, 0, size)
		end,
		protect = function(addr: number, size: number, open: boolean)
			if unseen then
				unseen.protect(addr, size, open)
			end
		end,
		fault = function(entry: number, place: number)
			if entry == 0 then
				refused = true
				error("lasm: no handler took the fault", 0)
			end
			handler, record = entry, place
		end,
		rights = access.rights,
		tags = tags,
		guards = guards,
		lengths = lengths,
		resizes = program.resizes,
		free = free,
		stack = function(): number
			return regs[setup.sp]
		end,
		clock = function(): number
			return os.clock() - started
		end,
		yield = pause,
	})

	local cpu: ArmState.Cpu = {
		r = regs,
		m = mem,
		at = at,
		atStore = atStore,
		fp = ArmFloat :: any,
		simd = Simd :: any,
		sys = sys,
		clock = clock,
		tags = tags,
		signed = program.signed,
		span = access.span,
		stores = access.stores,
		za = program.za,
		lengths = if program.vector then lengths else nil,
	}
	local step: ((code: number) -> ())? = nil
	rt = {
		Extended = if program.arch == "x86_64" then Extended.new() else nil,
		Float = floats(program),
		Guards = guards,
		Int32 = Int32,
		Int64 = Int64,
		Simd = Simd,
		Tags = tags,
		Vector = vectors(program, regs, mem, access),
		at = at,
		atStore = atStore,
		clock = clock,
		pointer = Sign.address,
		position = nil :: (() -> number)?,
		random = random,
		span = access.span,
		step = function(code: number)
			local each = step or ArmCode.steps(cpu)
			step = each
			each(code)
		end,
	}
	if program.arch == "aarch64" and program.rewrites and not program.za then
		sys = leaveStreaming(sys, regs, rt, program.vector or 16)
		cpu.sys = sys
	end

	local blocks = program.blocks(regs, mem, sys, rt)
	local ring = if program.debug and program.debug.build == "debug"
		then CallRing.new(program, regs, blocks, position)
		else nil
	if program.rewrites then
		local arm = program.arch == "arm"
		local watch =
			Unseen.new(arm, program.data, program.dataBase, program.rewrites, blocks, cpu, rt)
		unseen = watch
		access.watch(watch)
	end
	loop = Loop.new(program, blocks, mem, {
		yieldEvery = yieldEvery,
		yield = pause,
		maxTurns = opts.maxTurns,
		profile = opts.profile,
	}, raise, unseen, access.copied)

	local function play()
		if loop.go() then
			-- Block 0 stores registers held in locals back into regs before the program ends.
			local exit = blocks[0]
			if exit then
				exit()
			end
			exitCode = Int32.signed(regs[setup.exit])
		end
	end

	local function describe(err: any): Stop
		local blamed = loop.blamed()
		local message = tostring(err)
		return {
			message = message,
			trap = fault or classify(message),
			block = blamed or loop.pc(),
			pos = if blamed then nil else position(),
		}
	end

	-- Whether a handler of the program's own takes over.
	local function handled(why: Stop): boolean
		local signal, code = Faults.signal(why.trap)
		-- A fault that comes before the handler has read about the last one is the handler's own.
		if handler == 0 or not signal or buffer.readu32(mem, record) ~= 0 then
			return false
		end
		local load = rt.load :: (() -> ())?
		if load and unseen and unseen.at() then
			load()
		end
		buffer.writeu32(mem, record, signal)
		buffer.writeu32(mem, record + 4, code)
		buffer.fill(mem, record + 8, 0, 2 * setup.pointer)
		buffer.writeu32(mem, record + 8, why.trap.addr or why.block)
		buffer.writeu32(mem, record + 8 + setup.pointer, why.block)
		fault = nil
		return true
	end

	local ok, err = pcall(play)
	while not ok do
		local why = describe(err)
		if not handled(why) then
			stopped = if refused then stopped else why
			break
		end
		stopped = why
		ok, err = pcall(function()
			loop.enter(handler)
			play()
		end)
	end
	flush()
	if not ok then
		local why = stopped :: Stop
		local state: Dump.State? = if rt.position
			then {
				pos = why.pos,
				regs = regs,
				ring = if ring then ring.calls else {},
				cut = ring ~= nil and ring.cut,
				memory = mem,
			}
			else nil
		local message, block = why.message, why.block
		local place = placed(program, block, why.pos)
		if place then
			report(program, block, why.trap, state, memorySize, opts)
			message ..= ` ({place})`
		elseif not string.find(message, "lasm: jump to", 1, true) then
			message ..= string.format(" (in block 0x%08x)", block)
		end
		error(message, 0)
	end

	local turns, yields, from = loop.totals()
	return {
		exitCode = exitCode or 0,
		turns = turns,
		yields = yields,
		written = written,
		files = files.contents(),
		from = from,
	}
end

return Run
