--!strict
local Access = require("./Access")
local Dump = require("../dump/Dump")
local Errno = require("../system/Errno")
local Faults = require("./Faults")
local Files = require("../system/Files")
local Guards = require("../riscv/Guards")
local Hart = require("./Hart")
local Int32 = require("../math/Int32")
local Memory = require("../system/Memory")
local Pages = require("../system/Pages")
local Printer = require("./Printer")
local Processes = require("./Processes")
local Rights = require("../system/Rights")
local Tags = require("../arm/Tags")
local Team = require("./Team")
local Threads = require("./Threads")
local Types = require("./Types")

type Program = Types.Program
type Registers = { [number]: number }

type Stop = { message: string, trap: Dump.Trap, block: number, pos: number?, hart: Hart.Hart }

-- What a new process gets from the one that made it.
type Birth = {
	id: number,
	mem: buffer,
	entry: number,
	with: number,
	stack: number,
	free: number,
	rights: Rights.Rights,
	pages: Pages.Pages?,
	files: Files.Files,
	handler: number,
	record: number,
	processes: Processes.Processes,
	started: number,
	began: number,
}

local TWO_32 = 4294967296
local DEFAULT_MEMORY = 0x100000
local DEFAULT_YIELD_EVERY = 10000
-- SIGABRT, for a process that lasm had to stop.
local ABORTED = 6
-- The upper half of the exit code of a child that a signal ended.
local SIGNALLED = 0x4C53
-- Roblox's own call to wait.
local WAIT = 0x1000
-- What the first thread stops with once another one ended the program.
local ENDED = {}

type Setup = {
	slots: number,
	sp: number,
	ra: number?,
	exit: number,
	-- Where `main` finds argc, argv and envp, and the size of a pointer.
	args: { number },
	pointer: number,
	-- What finds a thread's own variables.
	own: number,
}

-- x86-64 has no link register: main's return address 0 is the qword at the top of the stack.
local SETUPS: { [string]: Setup } = {
	riscv32 = {
		slots = 258,
		sp = 2,
		ra = 1,
		exit = 10,
		args = { 10, 11, 12 },
		pointer = 4,
		own = 4,
	},
	x86_64 = { slots = 260, sp = 8, exit = 0, args = { 14, 12, 4 }, pointer = 8, own = 256 },
	aarch64 = {
		slots = 292,
		sp = 62,
		ra = 60,
		exit = 0,
		args = { 0, 2, 4 },
		pointer = 8,
		own = 290,
	},
	-- A32 keeps rN in the slot A64 gives xN, and sp in A64's.
	arm = { slots = 204, sp = 62, ra = 28, exit = 0, args = { 0, 2, 4 }, pointer = 4, own = 32 },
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

local function bridged(
	bridge: { [number]: Types.Handler },
	threads: Threads.Threads,
	outside: (act: () -> ...any) -> ...any,
	alone: () -> boolean,
	clock: () -> number
): { [number]: Types.Handler }
	local calls: { [number]: Types.Handler } = {}
	for number, handler in bridge do
		calls[number] = function(args: { number }, mem, store): (boolean, number?)
			return outside(function()
				return handler(args, mem, store)
			end)
		end
	end
	local wait = calls[WAIT]
	if wait then
		-- The others run while one waits.
		calls[WAIT] = function(args: { number }, mem, store): (boolean, number?)
			if threads.alone() and alone() then
				return wait(args, mem, store)
			end
			threads.sleep(clock() + args[1] / 1000)
			return true, nil
		end
	end
	return calls
end

local function prepare(
	program: Program,
	opts: Types.RunOptions,
	birth: Birth?
): () -> (Types.RunResult?, number)
	local memorySize = opts.memorySize or DEFAULT_MEMORY
	local yieldEvery = opts.yieldEvery or DEFAULT_YIELD_EVERY
	if yieldEvery < 1 then
		error("lasm: yieldEvery must be at least 1", 3)
	end
	local setup = SETUPS[program.arch]
	if not setup then
		error(`lasm: unsupported arch {program.arch}`, 3)
	end

	local write, flush = opts.stdout, function() end
	if not write then
		write, flush = Printer.new()
	end
	local out = write :: (string) -> ()

	local fault: Dump.Trap? = nil
	local function raise(trap: Dump.Trap): ()
		fault = trap
		error(trap.message, 0)
	end

	local mem = if birth
		then birth.mem
		else Memory.new(memorySize, program.dataBase, program.data, program.bssSize)
	local regs = registers(program, setup, memorySize)
	local free = program.dataBase + #program.data + program.bssSize
	local given = arguments(program, opts.args)
	if birth then
		regs[setup.sp] = birth.stack
		regs[setup.args[1]], regs[setup.args[2]] = birth.with, birth.id
		free = birth.free
	elseif given then
		local argc, argv, envp = unpack(setup.args)
		regs[argc] = #given
		regs[argv], regs[envp], free = Memory.arguments(mem, free, given, setup.pointer)
	end
	local rodata = program.rodata
	local guards = if program.arch == "riscv32" and rodata
		then Guards.new(mem, rodata.base, rodata.size)
		else nil
	local access = Access.new(program, memorySize, guards, raise)
	local tags = if program.tags then Tags.new(memorySize, access.at, access.atStore) else nil
	local started, began = os.clock(), os.time()
	-- Where the C library takes over after a fault, and where it reads what happened.
	local handler, record = 0, 0
	if birth then
		access.rights.adopt(birth.rights.state())
		started, began, handler, record = birth.started, birth.began, birth.handler, birth.record
	end
	local function elapsed(): number
		return os.clock() - started
	end
	local function clock(): (number, number)
		local us = math.floor(elapsed() * 1e6)
		return us % TWO_32, us // TWO_32
	end

	local stopped: Stop? = nil
	local refused = false
	local exitCode: number? = nil
	local first: Hart.Hart

	local process = if birth then birth.id else 1
	local processes = if birth then birth.processes else Processes.new(opts.yield or function() end)
	local totals = processes.totals
	local threads = Threads.new({
		mem = mem,
		clock = elapsed,
		yield = processes.pause,
		ended = function(): boolean
			return exitCode ~= nil or stopped ~= nil
		end,
		stop = function()
			error(ENDED, 0)
		end,
	})
	local function outside(act: () -> ...any): ...any
		return threads.outside(function()
			return processes.outside(act)
		end)
	end
	local stdin = opts.stdin
	local open: Files.Options = {
		stdout = function(text: string)
			totals.written += #text
			outside(function()
				out(text)
			end)
		end,
		stdin = if stdin
			then function(): string?
				return outside(stdin)
			end
			else nil,
		files = opts.files,
		now = function(): number
			return os.time()
		end,
	}
	local files = if birth then birth.files.fork(open) else Files.new(open)
	local syscalls = opts.syscalls
	local function log(
		pc: number,
		position: number?,
		number: number,
		args: { number },
		result: number?,
		handled: boolean
	)
		-- The log must never turn into the program's own error.
		local ok, line =
			pcall(Dump.syscall, program, pc, position, number, args, result, handled, mem)
		local tell = syscalls
		if tell then
			outside(function()
				tell(if ok then line else `syscall {number}`)
			end)
		end
	end

	local workers = opts.workers
	local threaded = program.threads
	-- Workers know nothing of a program's own rules for its memory and code.
	local plain = threaded
		and not birth
		and not (program.tags or program.rewrites or program.protects or program.za)
		and not (program.resizes or guards or opts.profile)
		and not (program.debug and program.debug.build == "debug")
	local start: (number, number, number, number, number) -> number
	local fork: (number, number, number) -> number
	local pages: { made: Pages.Pages? } = {}
	local function top(): number
		return regs[setup.sp]
	end
	if birth and birth.pages then
		pages.made = birth.pages.fork(mem, top, access.rights)
	end
	local machine: Hart.Machine = {
		program = program,
		mem = mem,
		access = access,
		guards = guards,
		tags = tags,
		elsewhere = if workers and plain
			then Team.new({
				workers = workers,
				threads = threads,
				mem = mem,
				clock = elapsed,
				open = access.open,
			})
			else nil,
		clock = clock,
		raise = raise,
		log = if syscalls then log else nil,
		syscalls = {
			files = files,
			onExit = function(code)
				exitCode = code
			end,
			bridge = if opts.bridge
				then bridged(opts.bridge, threads, outside, processes.alone, elapsed)
				else nil,
			store = function(addr: number, size: number): number
				return access.atStore(addr, 0, size)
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
			resizes = program.resizes,
			free = free,
			stack = top,
			clock = elapsed,
			began = began,
			threads = threads,
			start = function(entry, id, stack, own, monitor)
				return start(entry, id, stack, own, monitor)
			end,
			processors = if workers and plain then workers.count + 1 else 1,
			pages = pages,
			id = process,
			processes = processes,
			fork = function(entry, with, stack)
				return fork(entry, with, stack)
			end,
		},
		loop = {
			yieldEvery = yieldEvery,
			yield = threads.pause,
			hold = threads.hold,
			library = if program.threads then program.threads.library else nil,
			maxTurns = opts.maxTurns,
			profile = opts.profile,
		},
	}

	local function play(hart: Hart.Hart)
		if hart.loop.go() and hart == first then
			-- Block 0 stores registers held in locals back into regs before the program ends.
			local exit = hart.blocks[0]
			if exit then
				exit()
			end
			exitCode = Int32.signed(regs[setup.exit])
		end
	end

	local function describe(hart: Hart.Hart, err: any): Stop
		local blamed = hart.loop.blamed()
		local message = tostring(err)
		return {
			message = message,
			trap = fault or classify(message),
			block = blamed or hart.loop.pc(),
			pos = if blamed then nil else hart.position(),
			hart = hart,
		}
	end

	-- Whether a handler of the program's own takes over.
	local function handled(hart: Hart.Hart, why: Stop): boolean
		local signal, code = Faults.signal(why.trap)
		-- A fault that comes before the handler has read about the last one is the handler's own.
		if handler == 0 or not signal or buffer.readu32(mem, record) ~= 0 then
			return false
		end
		local load, unseen = hart.rt.load :: (() -> ())?, hart.unseen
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

	local function live(hart: Hart.Hart)
		local last: Stop? = nil
		local ok, err = pcall(play, hart)
		while not ok and err ~= ENDED do
			local why = describe(hart, err)
			if not handled(hart, why) then
				stopped = if refused then last else why
				break
			end
			last = why
			ok, err = pcall(function()
				hart.loop.enter(handler)
				play(hart)
			end)
		end
		local spent, rests = hart.loop.totals()
		totals.turns += spent
		totals.yields += rests
	end

	start = function(entry, id, stack, own, monitor)
		-- Shadow stacks, `za` and code written at run time are kept for one thread only.
		if program.rewrites or program.za or guards and guards.pointer() ~= 0 then
			return Errno.EAGAIN
		end
		local theirs = registers(program, setup, stack)
		theirs[setup.sp], theirs[setup.own] = stack, own
		theirs[setup.args[1]] = id
		local hart = Hart.new(machine, theirs, entry)
		threads.start(id, monitor, function()
			live(hart)
		end)
		return 0
	end

	fork = function(entry, with, stack)
		if not threads.first() or program.rewrites or program.za or guards or tags then
			return Errno.EAGAIN
		end
		local copy = buffer.create(memorySize)
		buffer.copy(copy, 0, mem)
		return processes.start(process, function(child)
			-- What the two have in common is copied now, before the child's first turn.
			local go = prepare(program, opts, {
				id = child,
				mem = copy,
				entry = entry,
				with = with,
				stack = stack,
				free = free,
				rights = access.rights,
				pages = pages.made,
				files = files,
				handler = handler,
				record = record,
				processes = processes,
				started = started,
				began = began,
			})
			return function()
				local _, status = go()
				return status
			end
		end)
	end

	first = Hart.new(machine, regs, if birth then birth.entry else program.entry)
	if birth then
		processes.leaving(process, files.leave)
	end
	return function()
		live(first)
		files.leave()
		if not birth then
			processes.finish()
		end
		flush()
		if stopped then
			local why = stopped :: Stop
			local hart = why.hart
			local ring = hart.ring
			local state: Dump.State? = if hart.rt.position
				then {
					pos = why.pos,
					regs = hart.regs,
					ring = if ring then ring.calls else {},
					cut = ring ~= nil and ring.cut,
					memory = mem,
				}
				else nil
			local message, block = why.message, why.block
			local place = placed(program, block, why.pos)
			if place then
				outside(function()
					report(program, block, why.trap, state, memorySize, opts)
				end)
				message ..= ` ({place})`
			elseif not string.find(message, "lasm: jump to", 1, true) then
				message ..= string.format(" (in block 0x%08x)", block)
			end
			if birth then
				return nil, Faults.signal(why.trap) or ABORTED
			end
			error(message, 0)
		end

		local code = exitCode or 0
		local _, _, from = first.loop.totals()
		return {
			exitCode = code,
			turns = totals.turns,
			yields = totals.yields,
			written = totals.written,
			files = files.contents(),
			from = from,
		},
			if code // 0x10000 == SIGNALLED then code % 256 else code % 256 * 256
	end
end

local Run = {}

function Run.run(program: Program, options: Types.RunOptions?): Types.RunResult
	local result = prepare(program, options or {})()
	return result :: Types.RunResult
end

return Run
