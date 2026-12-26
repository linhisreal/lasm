--!strict
const Access = require("./Access")
const Arrivals = require("./Arrivals")
const Faults = require("./Faults")
const Hart = require("./Hart")
const Images = require("./Images")
const Interrupted = require("./Interrupted")
const Natives = require("./Natives")
const Printer = require("./Printer")
const Processes = require("./Processes")
const Team = require("./Team")
const Threads = require("./Threads")
const Types = require("./Types")
const Tags = require("@lasm/arm/Tags")
const ScalableLengths = require("@lasm/arm/scalable/ScalableLengths")
const DumpProgram = require("@lasm/dump/DumpProgram")
const Int32 = require("@lasm/math/Int32")
const Guards = require("@lasm/riscv/Guards")
const Errno = require("@lasm/system/Errno")
const Files = require("@lasm/system/Files")
const Memory = require("@lasm/system/Memory")
const Pages = require("@lasm/system/Pages")
const Rights = require("@lasm/system/Rights")
const CallContext = require("@lasm/system/calls/CallContext")
const MemoryCalls = require("@lasm/system/calls/MemoryCalls")

type Program = Types.Program
type Registers = { [number]: number }

type Stop = {
	message: string,
	trap: DumpProgram.Trap,
	block: number,
	pos: number?,
	hart: Hart.Hart
}

-- What a process gets from the one that made it, or a program from the one it takes the place of.
type Origin = {
	id: number,
	parent: number,
	files: Files.Files,
	processes: Processes.Processes,
	started: number,
	began: number,
	birth: Birth?,
	call: Natives.Call?,
}

-- The rest for a new process, which goes on with a copy of the memory.
type Inner = { hart: Hart.Hart?, stack: number }
-- What a handler interrupted: `hart`, or what a process made in the handler has of it.
type Under = {
	hart: Hart.Hart?,
	kept: Interrupted.Kept?,
	after: CallContext.After?,
	did: number,
}
type Birth = {
	mem: buffer,
	monitor: { at: number? },
	entry: number,
	with: number,
	stack: number,
	-- For one that goes on at the system call that made it.
	here: Interrupted.Kept?,
	-- The thread that goes on in it, and where the first one's stack ends if that isn't it.
	hart: Hart.Hart,
	thread: number,
	top: number?,
	-- The handlers it is in.
	under: { Under },
	inners: { Inner },
	guards: Guards.Guards?,
	tags: Tags.Tags?,
	free: number,
	rights: Rights.Rights,
	pages: Pages.Pages?,
	handler: number,
	record: number,
	watch: number,
	ignored: { [number]: boolean },
	mask: { number },
	actions: { [number]: Arrivals.Action },
}

const TWO_32 = 4294967296
const DEFAULT_MEMORY = 0x100000
const DEFAULT_YIELD_EVERY = 10000
-- SIGABRT, for a process that lasm had to stop.
const ABORTED = 6
-- The upper half of the exit code of a child that a signal ended.
const SIGNALLED = 0x4C53
const SIGPIPE = 13
-- No instruction has more bytes.
const LONGEST = 16
-- The registers that `fault` in signals.c has room for.
const SEEN = 204
-- The bytes of a `struct sigaction`; its first word is 1 for a signal that is ignored.
const ACTIONS = { [8] = 152, [4] = 140 }
const SIGNALS, IGNORED = 64, 1
-- The bytes of SME2's `zt0`, which comes after `za`.
const TABLE = 64
-- Roblox's own call to wait.
const WAIT = 0x1000
-- What the first thread stops with once another one ended the program.
const ENDED = {}
-- What a jump out of a signal's handler throws.
const LEFT = {}
-- What the return from a handler throws in a process made in it.
const BACK = {}
const HANDLER_STACK = 0x10000
-- What the C library is told about a signal next to its number.
const AGAIN, DIRECT, ENDED_CHILD = 0x100, 0x200, 0x400
-- SA_RESETHAND, SA_NODEFER and SA_RESTART.
const ONCE, OPEN, RESTARTS = 0x80000000, 0x40000000, 0x10000000
-- The bytes a handler finds its second and third argument in, and those of the second.
const ABOUT, INFO = 1152, 128
-- x86-64's direction flag.
const DIRECTION = 169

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
const SETUPS: { [string]: Setup } = {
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

const function registers(program: Program, setup: Setup, memorySize: number): Registers
	const regs = {}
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

const function arguments(program: Program, given: { string }?): { string }?
	-- A bad debug table must not stop a program.
	const debug: any = if type(program.debug) == "table" then program.debug else {}
	const labels = if type(debug.labels) == "table" then debug.labels else {}
	-- Linux starts `_start` with empty registers.
	if labels[program.entry] == "_start" then
		return nil
	end
	const file = if type(debug.file) == "string" then debug.file else "program"
	return { string.match(file, "([^/]+)%.%w+$") or file, unpack(given or {}) }
end

const function classify(message: string): DumpProgram.Trap
	if string.find(message, "lasm: divide error", 1, true) then
		const dividend, divisor, kind, bits = string.match(
			message,
			"divide error: (0x%x+) / (0x%x+), (%a+) (%d+)%-bit quotient"
		)
		return {
			kind = "divide",
			dividend = dividend,
			divisor = divisor,
			signed = if kind then kind == "signed" else nil,
			bits = tonumber(bits),
			message = message,
		}
	elseif string.find(message, "lasm: floating-point exception", 1, true) then
		const exceptions = {}
		for code in string.gmatch(string.match(message, "exception: ([%u ]+)") or "", "%u%u") do
			table.insert(exceptions, code)
		end
		return { kind = "float", exceptions = exceptions, message = message }
	end
	const number = string.match(message, "lasm: unknown syscall (%d+)")
	if number then
		return { kind = "syscall", number = tonumber(number), message = message }
	end
	return { kind = "other", message = message }
end

const function placed(program: Program, block: number, pos: number?): string?
	-- An error while describing one must not replace it.
	const Dump = require("@lasm/dump/Dump")
	const ok, where = pcall(Dump.where, program, block, pos)
	return if ok then where else nil
end

const function report(
	program: Program,
	block: number,
	trap: DumpProgram.Trap,
	state: DumpProgram.State?,
	memorySize: number,
	opts: Types.RunOptions
)
	if opts.report then
		const Dump = require("@lasm/dump/Dump")
		const ok, dump = pcall(Dump.crash, program, block, trap, state, memorySize, opts.color)
		if ok then
			opts.report(dump)
		end
	end
end

const function bridged(
	bridge: { [number]: Types.Handler },
	threads: Threads.Threads,
	outside: (act: () -> ...any) -> ...any,
	alone: () -> boolean,
	clock: () -> number
): { [number]: Types.Handler }
	const calls: { [number]: Types.Handler } = {}
	for number, handler in bridge do
		calls[number] = function(args: { number }, mem, store): (boolean, number?)
			return outside(function()
				return handler(args, mem, store)
			end)
		end
	end
	const wait = calls[WAIT]
	if wait then
		calls[WAIT] = function(args: { number }, mem, store): (boolean, number?)
			-- The others run while one waits.
			if threads.alone() and alone() then
				return wait(args, mem, store)
			end
			threads.sleep(clock() + args[1] / 1000)
			return true, nil
		end
	end
	return calls
end

const function variables(env: { [string]: string }?): { string }
	const list = {}
	for name, value in env or {} do
		table.insert(list, `{name}={value}`)
	end
	table.sort(list)
	return list
end

const function opening(
	opts: Types.RunOptions,
	totals: { written: number },
	outside: (act: () -> ...any) -> ...any
): Files.Options
	const out, stdin = opts.stdout :: (string) -> (), opts.stdin
	const function writer(to: (text: string) -> ()): (text: string) -> ()
		return function(text)
			totals.written += #text
			outside(function()
				to(text)
			end)
		end
	end
	return {
		stdout = writer(out),
		stderr = writer(opts.stderr or out),
		stdin = if stdin then
				function(): string?
					return outside(stdin)
				end
			else
				nil,
		syslog = if opts.syslog then
				function(text, level)
					outside(function()
						const tell = opts.syslog :: (string, number) -> ()
						tell(text, level)
					end)
				end
			else
				nil,
		network = opts.network,
		outside = outside,
		files = opts.files,
		programs = opts.programs,
		now = function(): number
			return os.time()
		end,
	}
end

const function keep(mem: buffer, at: number, bell: Threads.Bell)
	for i, seconds in { bell.at, bell.every } do
		const us = math.round(seconds * 1e6)
		buffer.writeu32(mem, at + 8 * i - 8, us % TWO_32)
		buffer.writeu32(mem, at + 8 * i - 4, us // TWO_32)
	end
end

const function inherit(program: Program, mem: buffer, pointer: number, origin: Origin, envp: number)
	-- Where the C library of a new program keeps what outlives the old one.
	const places, call = program.inherits, origin.call
	if not places or not call then
		return
	end
	const function put(at: number?, value: number)
		if at then
			buffer.writeu32(mem, at, value)
		end
	end
	put(places.environ, envp)
	put(places.process, origin.id)
	put(places.parent, origin.parent)
	put(places.mask, call.mask[1])
	put(if places.mask then places.mask + 4 else nil, call.mask[2])
	for signal in call.ignored do
		put(if places.actions then places.actions + signal * ACTIONS[pointer] else nil, IGNORED)
	end
	if places.timer then
		for which, bell in call.bells do
			keep(mem, places.timer + 16 * which, bell)
		end
	end
end

type Runner = () -> (Types.RunResult?, number)
type Enter = (image: Images.Image, opts: Types.RunOptions, origin: Origin) -> Runner
local enter: Enter

const function prepare(program: Program, opts: Types.RunOptions, origin: Origin?): Runner
	const birth = if origin then origin.birth else nil
	const call = if origin then origin.call else nil
	const memorySize = opts.memorySize or DEFAULT_MEMORY
	const yieldEvery = opts.yieldEvery or DEFAULT_YIELD_EVERY
	if yieldEvery < 1 then
		error("lasm: yieldEvery must be at least 1", 3)
	end
	const setup = SETUPS[program.arch]
	if not setup then
		error(`lasm: unsupported arch {program.arch}`, 3)
	end

	local fault: DumpProgram.Trap? = nil
	const function raise(trap: DumpProgram.Trap): ()
		fault = trap
		error(trap.message, 0)
	end

	const mem = if birth then
			birth.mem
		else
			Memory.new(memorySize, program.dataBase, program.data, program.bssSize)
	const regs = if birth then
			table.clone(birth.hart.regs)
		else
			registers(program, setup, memorySize)
	local free = program.dataBase + #program.data + program.bssSize
	const given = if call then call.args else arguments(program, opts.args)
	if birth and birth.here then
		free = birth.free
	elseif birth then
		regs[setup.sp] = birth.stack
		regs[setup.args[1]], regs[setup.args[2]] = birth.with, (origin :: Origin).id
		if setup.pointer == 8 then
			regs[setup.sp + 1], regs[setup.args[1] + 1], regs[setup.args[2] + 1] = 0, 0, 0
		end
		free = birth.free
	elseif given then
		const argc, argv, envp = unpack(setup.args)
		regs[argc] = #given
		regs[argv], regs[envp], free = Memory.arguments(
			mem,
			free,
			given,
			if call then call.variables else variables(opts.env),
			setup.pointer
		)
		const environ = if program.inherits then program.inherits.environ else nil
		if environ and opts.env then
			buffer.writeu32(mem, environ, regs[envp])
		end
		if origin then
			inherit(program, mem, setup.pointer, origin, regs[envp])
		end
	end
	const rodata = program.rodata
	const guards = if birth and birth.guards then
			birth.guards.fork(mem)
		elseif program.arch == "riscv32" and rodata then
			Guards.new(mem, rodata.base, rodata.size)
		else
			nil
	const access = Access.new(program, memorySize, guards, raise)
	const tags = if birth and birth.tags then
			birth.tags.fork(access.at, access.atStore)
		elseif program.tags then
			Tags.new(memorySize, access.at, access.atStore)
		else
			nil
	local started, began = os.clock(), os.time()
	-- Where the C library takes over after a fault, and where it reads what happened.
	local handler, record = 0, 0
	if birth then
		access.rights.adopt(birth.rights.state())
		handler, record = birth.handler, birth.record
	end
	if origin then
		started, began = origin.started, origin.began
	end
	const function elapsed(): number
		return os.clock() - started
	end
	const function clock(): (number, number)
		const us = math.floor(elapsed() * 1e6)
		return us % TWO_32, us // TWO_32
	end

	local stopped: Stop? = nil
	local refused = false
	local exitCode: number? = nil
	local replaced: Runner? = nil
	local first: Hart.Hart

	const process = if origin then origin.id else 1
	const parent = if origin then origin.parent else 0
	const processes = if origin then
			origin.processes
		else
			Processes.new(opts.yield or function()
			end)
	const totals = processes.totals
	const longest = program.vector or 16
	const monitor: { at: number? } = if birth then table.clone(birth.monitor) else {}
	local arrivals: Arrivals.Arrivals
	const threads = Threads.new({
		mem = mem,
		own = if program.za then { base = program.za, size = longest * longest + TABLE } else nil,
		id = if birth then birth.thread else 0,
		clock = elapsed,
		yield = processes.pause,
		ended = function(): boolean
			return exitCode ~= nil or stopped ~= nil or replaced ~= nil
		end,
		stop = function()
			error(ENDED, 0)
		end,
		expects = function()
			return arrivals.watching() ~= 0 and processes.stirs()
		end,
		spent = if call then call.spent else nil,
	})
	arrivals = Arrivals.new(
		threads,
		if birth then birth.watch else 0,
		if call then call.ignored elseif birth then table.clone(birth.ignored) else {},
		if call then call.mask elseif birth then table.clone(birth.mask) else {}
	)
	if birth then
		for signal, action in birth.actions do
			arrivals.actions[signal] = action
		end
	end
	const function ring(which: number, at: number, every: number)
		const signal = Threads.SIGNALS[which]
		threads.ring(which, at, every, function()
			-- After `exec` there may be no handler.
			if not arrivals.take(signal, 0) then
				exitCode = SIGNALLED * 0x10000 + signal
				error(ENDED, 0)
			end
		end)
	end
	if call then
		for which, bell in call.bells do
			ring(which, bell.at, bell.every)
		end
	end
	processes.spends(process, function()
		return threads.spent(false)
	end)
	const function outside(act: () -> ...any): ...any
		return threads.outside(function()
			return processes.outside(act)
		end)
	end
	const open = opening(opts, totals, outside)
	const files = if origin then origin.files.fork(open, call ~= nil) else Files.new(open)
	const syscalls = opts.syscalls
	const sentence = if syscalls then require("@lasm/dump/Dump").syscall else nil
	const function log(
		pc: number,
		position: number?,
		number: number,
		args: { number },
		result: number?,
		handled: boolean
	)
		-- The log must never turn into the program's own error.
		const ok, line = pcall(
			sentence :: any,
			program,
			pc,
			position,
			number,
			args,
			result,
			handled,
			mem
		)
		const tell = syscalls
		if tell then
			outside(function()
				tell(if ok then line else `syscall {number}`)
			end)
		end
	end

	const workers = opts.workers
	const threaded = program.threads
	const library = program.library
	-- Workers know nothing of a program's own rules for its memory and code.
	const plain = threaded
		and not origin
		and not (program.tags or program.rewrites or program.protects or program.za)
		and not (program.resizes or guards or opts.profile)
		and not (program.debug and program.debug.build == "debug")
	-- Where a jump out of a signal's handler goes on.
	local leaving: { level: number, entry: number, with: number, value: number }? = nil
	-- For each thread how many handlers it is in, and what each of them runs on.
	const levels: { [number]: number } = {}
	const inners: { [number]: { Inner } } = {}
	const unders: { [number]: { Under } } = {}
	local ended = Arrivals.NOTHING
	if birth then
		levels[birth.thread], inners[birth.thread] = #birth.under, birth.inners
		unders[birth.thread] = birth.under
	end
	local deliver: (Hart.Hart, Arrivals.Signal, CallContext.After?, number) -> number
	local start: (Hart.Hart, number, number, number, number, number) -> number
	local fork: (Hart.Hart, number, number, number, boolean?) -> number
	const pages: { made: Pages.Pages? } = {}
	const function top(): number
		if birth and birth.top then
			return birth.top
		end
		const under = unders[0]
		const kept = if under and (levels[0] or 0) > 0 then under[1].kept else nil
		return if kept then kept.regs[setup.sp] else regs[setup.sp]
	end
	if birth and birth.pages then
		pages.made = birth.pages.fork(mem, top, access.rights)
	end
	const function store(addr: number, size: number): number
		return access.atStore(addr, 0, size)
	end
	const sampler: { act: ((pc: number) -> ())? } = {}
	const machine: Hart.Machine = {
		program = program,
		mem = mem,
		access = access,
		tags = tags,
		monitor = monitor,
		elsewhere = if workers and plain then
				Team.new({
					workers = workers,
					threads = threads,
					mem = mem,
					clock = elapsed,
					open = access.open,
				})
			else
				nil,
		clock = clock,
		raise = raise,
		log = if syscalls then log else nil,
		syscalls = {
			files = files,
			broken = function()
				if not call or call.ignored[SIGPIPE] then
					return false
				end
				const own = if program.inherits then program.inherits.broken else nil
				return not own or buffer.readu32(mem, own) == 0
			end,
			onExit = function(code)
				exitCode = code
			end,
			bridge = if opts.bridge then
					bridged(opts.bridge, threads, outside, processes.alone, elapsed)
				else
					nil,
			store = store,
			outside = outside,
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
			start = function()
				-- `Hart` puts its own here, as for `fork`.
				return Errno.EAGAIN
			end,
			processors = if workers and plain then workers.count + 1 else 1,
			pages = pages,
			id = process,
			parent = parent,
			processes = processes,
			fork = function()
				return Errno.EAGAIN
			end,
			copy = function()
				return Errno.EAGAIN
			end,
			watch = arrivals.watch,
			arrivals = arrivals,
			direct = arrivals.direct,
			ring = ring,
			code = function()
				local low, high = math.huge, 0
				for at in first.blocks do
					if at > 0 then
						low, high = math.min(low, at), math.max(high, at)
					end
				end
				return low, high + LONGEST
			end,
			sampler = sampler,
			arrive = function()
				return Arrivals.NOTHING
			end,
			returned = function()
			end,
			ready = function()
				return nil
			end,
			leave = function(level, entry, with, value)
				leaving = { level = level, entry = entry, with = with, value = value }
				error(LEFT, 0)
			end,
			execute = function(path, args, list, mask)
				const image, bad = Images.find(files, outside(Images.tools), opts.programs or {}, {
					program = program
				}, path, args)
				if not image then
					return bad
				end
				local size = 0
				for _, texts in { image.args, list } do
					for _, text in texts do
						size += #text + 1 + setup.pointer
					end
				end
				if size > memorySize // 4 then
					return Errno.E2BIG
				end
				const ignored = table.clone(arrivals.ignored)
				const actions = if program.inherits then program.inherits.actions else nil
				for signal = 1, SIGNALS do
					const at = if actions then actions + signal * ACTIONS[setup.pointer] else nil
					if at and buffer.readu32(mem, at) == IGNORED then
						ignored[signal] = true
					end
				end
				replaced = (enter :: Enter)(image, opts, {
					id = process,
					parent = parent,
					files = files,
					processes = processes,
					started = started,
					began = began,
					call = {
						args = image.args,
						variables = list,
						mask = mask,
						ignored = ignored,
						bells = threads.bells(),
						spent = threads.spent(false),
					},
				})
				return nil
			end,
		},
		fork = function(hart, entry, with, stack, here)
			return fork(hart, entry, with, stack, here)
		end,
		start = function(hart, entry, id, stack, own, monitor)
			return start(hart, entry, id, stack, own, monitor)
		end,
		arrive = function(hart, after)
			threads.rings()
			return arrivals.arrive(function(signal, most)
				const ran = threads.running(true)
				const did = deliver(hart, signal, after, most)
				threads.running(ran)
				return did
			end)
		end,
		back = function(did)
			ended = did
			error(BACK, 0)
		end,
		loop = {
			yieldEvery = yieldEvery,
			yield = threads.pause,
			hold = threads.hold,
			library = library,
			past = if library and rodata and library < rodata.base + rodata.size then
					rodata.base + rodata.size
				else
					nil,
			maxTurns = opts.maxTurns,
			profile = opts.profile,
			sampler = sampler,
		},
	}

	const function play(hart: Hart.Hart)
		if hart.loop.go() and hart.main then
			-- Block 0 stores registers held in locals back into regs before the program ends.
			const exit = hart.blocks[0]
			if exit then
				exit()
			end
			exitCode = Int32.signed(hart.regs[setup.exit])
		end
	end

	const function describe(hart: Hart.Hart, err: any): Stop
		const blamed = hart.loop.blamed()
		const message = tostring(err)
		return {
			message = message,
			trap = fault or classify(message),
			block = blamed or hart.loop.pc(),
			pos = if blamed then nil else hart.position(),
			hart = hart,
		}
	end

	const function handled(hart: Hart.Hart, why: Stop): boolean
		const signal, code = Faults.signal(why.trap)
		-- A fault that comes before the handler has read about the last one is the handler's own.
		if handler == 0 or not signal or buffer.readu32(mem, record) ~= 0 then
			return false
		end
		const load, unseen = hart.rt.load :: (() -> ())?, hart.unseen
		if load and unseen and unseen.at() then
			load()
			unseen.halt()
		elseif program.faults then
			hart.rt.save()
		end
		if program.faults then
			for slot = 0, SEEN - 1 do
				buffer.writeu32(mem, record + 8 + 2 * setup.pointer + 4 * slot, hart.regs[slot])
			end
		end
		buffer.writeu32(mem, record, signal)
		buffer.writeu32(mem, record + 4, code)
		buffer.fill(mem, record + 8, 0, 2 * setup.pointer)
		buffer.writeu32(mem, record + 8, why.trap.addr or why.block)
		-- A jump that went wrong has already been made.
		local at = (if why.trap.kind == "badJump" then why.trap.addr else why.pos) or why.block
		const odd = program.odd or {}
		for k = 1, #odd, 2 do
			if at >= odd[k] and at < odd[k + 1] and at % 2 == 0 then
				at += 1
			end
		end
		buffer.writeu32(mem, record + 8 + setup.pointer, at)
		fault = nil
		return true
	end

	const function sync(hart: Hart.Hart, way: string)
		const act = hart.rt[way] :: (() -> ())?
		-- Until it returns, the interpreter's registers are the ones that count.
		if act and not (way == "save" and hart.unseen and hart.unseen.at()) then
			act()
		end
	end

	const function enter(hart: Hart.Hart, stack: number, entry: number, args: { number })
		-- Goes on in a function, with the other registers as they are.
		sync(hart, "save")
		const last, own = if setup.ra then stack else stack - 8, hart.regs
		own[setup.sp] = last
		if setup.ra then
			own[setup.ra] = 0
		else
			buffer.fill(mem, last, 0, 8)
		end
		for i, value in args do
			own[setup.args[i]] = value
		end
		if setup.pointer == 8 then
			for _, slot in { setup.sp, setup.ra or setup.sp, unpack(setup.args) } do
				own[slot + 1] = 0
			end
		end
		sync(hart, "load")
		if hart.unseen then
			hart.unseen.halt()
		end
		hart.loop.move(entry, 0)
	end

	const function lose()
		if monitor.at then
			buffer.writeu32(mem, monitor.at, 0)
		end
	end

	const function back(hart: Hart.Hart)
		-- Goes on with what the handler interrupted in the process that made this one.
		const id = threads.id()
		const level = levels[id]
		const under = unders[id][level]
		const kept, after = under.kept, under.after
		levels[id] = level - 1
		lose()
		if kept then
			Interrupted.take(hart, kept)
			if kept.copy then
				access.copied(kept.copy.base, kept.copy.past)
			end
		end
		if after then
			hart.answer = after(math.max(ended, under.did), mem, store)
		end
	end

	const function live(hart: Hart.Hart, level: number)
		local last: Stop? = nil
		const spentBefore, restsBefore = hart.loop.totals()
		local ok, err = pcall(play, hart)
		while not ok and err ~= ENDED do
			const target = leaving
			if err == LEFT and target then
				if target.level < level then
					error(LEFT, 0)
				end
				leaving = nil
				const id = threads.id()
				levels[id] = target.level
				const stack = inners[id][target.level + 1].stack
				enter(hart, stack, target.entry, { target.with, target.value })
				ok, err = pcall(play, hart)
				continue
			end
			if err == BACK then
				ok, err = pcall(function()
					back(hart)
					play(hart)
				end)
				continue
			end
			const why = describe(hart, err)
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
		const spent, rests = hart.loop.totals()
		totals.turns += spent - spentBefore
		totals.yields += rests - restsBefore
	end

	const function map(size: number): number
		return MemoryCalls.record(machine.syscalls :: any, mem).map(0, size, 0)
	end

	const function adopt(hart: Hart.Hart, from: Hart.Hart)
		if hart.unseen and from.unseen then
			const state = from.unseen.state()
			-- The copies it runs are its own.
			state.copy = nil
			hart.unseen.adopt(state)
		end
		if hart.lengths and from.lengths then
			hart.lengths.normal, hart.lengths.streaming =
				from.lengths.normal,
				from.lengths.streaming
		end
	end

	const function another(hart: Hart.Hart, own: { Inner }, level: number): (Hart.Hart, number)
		const inner = own[level]
		local stack = if inner then inner.stack else 0
		if not inner then
			const base = map(HANDLER_STACK)
			if base < 0 then
				error("lasm: no memory left for a signal handler's stack", 0)
			end
			stack = base + HANDLER_STACK
		end
		const its = if inner then inner.hart else nil
		const now = its
			or Hart.new(machine, table.clone(hart.regs), 0, hart.guards, hart.main, true)
		own[level] = { hart = now, stack = stack }
		return now, stack
	end

	const function answer(
		now: Hart.Hart,
		stack: number,
		signal: Arrivals.Signal,
		action: Arrivals.Action,
		level: number
	): number
		const number, flags, id = signal.number, action.flags, threads.id()
		if bit32.btest(flags, ONCE) then
			arrivals.actions[number] = nil
		end
		const mask = arrivals.mask
		const before = { mask[1] or 0, mask[2] or 0 }
		for i = 1, 2 do
			mask[i] = bit32.bor(before[i], action.mask[i])
		end
		if not bit32.btest(flags, OPEN) then
			const word = (number - 1) // 32 + 1
			mask[word] = bit32.bor(mask[word], bit32.lshift(1, (number - 1) % 32))
		end
		-- A siginfo_t, and a ucontext_t that says nothing.
		const about = stack - ABOUT
		buffer.fill(mem, about, 0, ABOUT)
		buffer.writeu32(mem, about, number)
		buffer.writeu32(mem, about + (if setup.pointer == 8 then 16 else 12), signal.who)
		-- What it returns to is where it stops, not the program's end.
		now.main = false
		enter(now, about, action.entry, { number, about, about + INFO })
		lose()
		live(now, level)
		lose()
		if exitCode or stopped or replaced then
			error(ENDED, 0)
		end
		mask[1], mask[2] = before[1], before[2]
		levels[id] = level - 1
		return if bit32.btest(flags, RESTARTS) then Arrivals.STARTS_AGAIN else Arrivals.ENDS
	end

	deliver = function(
		hart: Hart.Hart,
		signal: Arrivals.Signal,
		after: CallContext.After?,
		most: number
	): number
		-- The handler gets registers of its own, so the interrupted code can be anywhere.
		const id = threads.id()
		const own: { Inner } = inners[id] or {}
		const level = (levels[id] or 0) + 1
		inners[id], levels[id] = own, level
		const under = unders[id] or {}
		unders[id], under[level] =
			under,
			{
				hart = hart :: Hart.Hart?,
				kept = nil :: Interrupted.Kept?,
				after = after,
				did = most,
			}
		const now, stack = another(hart, own, level)
		sync(hart, "save")
		for slot, value in hart.regs do
			now.regs[slot] = value
		end
		if program.arch == "x86_64" then
			now.regs[DIRECTION] = 0
		elseif program.arch == "aarch64" then
			now.regs[ScalableLengths.SVCR] = 0
		end
		sync(now, "load")
		adopt(now, hart)
		const action = if arrivals.watching() == 0 then arrivals.actions[signal.number] else nil
		if action then
			return answer(now, stack, signal, action, level)
		end
		const flags = (if next(signal.seen) then AGAIN else 0)
			+ (if signal.thread then DIRECT else 0)
			+ (if signal.how then ENDED_CHILD else 0)
		enter(now, stack, arrivals.watching(), {
			signal.number + flags,
			signal.who,
			signal.how or 0,
		})
		lose()
		now.returned = nil
		live(now, level)
		lose()
		const did = now.returned
		if did == nil then
			-- The handler ended the thread or the program.
			error(ENDED, 0)
		end
		levels[id] = level - 1
		return did
	end

	start = function(from: Hart.Hart, entry, id, stack, own, monitor)
		const theirs = registers(program, setup, stack)
		theirs[setup.sp], theirs[setup.own] = stack, own
		theirs[setup.args[1]] = id
		local shadow = 0
		local kept = from.guards
		if kept and rodata then
			shadow = map(rodata.size)
			if shadow < 0 then
				return Errno.EAGAIN
			end
			kept = kept.thread(shadow, rodata.size)
		end
		const hart = Hart.new(machine, theirs, entry, kept, false, false)
		adopt(hart, from)
		threads.start(id, monitor, function()
			live(hart, 0)
			if hart.unseen then
				access.forget(hart.unseen)
			end
			for _, inner in inners[id] or {} do
				if inner.hart and inner.hart.unseen then
					access.forget(inner.hart.unseen)
				end
				const stack = inner.stack - HANDLER_STACK
				MemoryCalls.record(machine.syscalls :: any, mem).unmap(stack, HANDLER_STACK)
			end
			inners[id], levels[id], unders[id] = nil, nil, nil
			if shadow > 0 and rodata and kept then
				kept.release(shadow, rodata.size)
				MemoryCalls.record(machine.syscalls :: any, mem).unmap(shadow, rodata.size)
			end
		end)
		return 0
	end

	fork = function(hart: Hart.Hart, entry, with, stack, here)
		sync(hart, "save")
		const kept = if here then Interrupted.keep(hart) else nil
		if kept and stack ~= 0 then
			kept.regs[setup.sp] = stack
			if setup.pointer == 8 then
				kept.regs[setup.sp + 1] = 0
			end
		end
		const id = threads.id()
		const under: { Under }, places: { Inner } = {}, {}
		for level = 1, levels[id] or 0 do
			const from = unders[id][level]
			const other = from.hart
			under[level] = {
				hart = nil :: Hart.Hart?,
				kept = if other then Interrupted.keep(other) else from.kept,
				after = from.after,
				did = from.did,
			}
			places[level] = { hart = nil :: Hart.Hart?, stack = inners[id][level].stack }
		end
		const copy = buffer.create(memorySize)
		buffer.copy(copy, 0, mem)
		if program.inherits and program.inherits.timer then
			keep(copy, program.inherits.timer, { at = 0, every = 0 })
		end
		return processes.start(process, function(child)
			-- What the two have in common is copied now, before the child's first turn.
			const its: Birth = {
				mem = copy,
				monitor = monitor,
				entry = entry,
				with = with,
				stack = stack,
				here = kept,
				hart = hart,
				thread = id,
				top = if id == 0 then nil else top(),
				under = under,
				inners = places,
				guards = hart.guards,
				tags = tags,
				free = free,
				rights = access.rights,
				pages = pages.made,
				handler = handler,
				record = record,
				watch = arrivals.watching(),
				ignored = arrivals.ignored,
				mask = arrivals.mask,
				actions = arrivals.actions,
			}
			const go = prepare(program, opts, {
				id = child,
				parent = process,
				files = files,
				processes = processes,
				started = started,
				began = began,
				birth = its,
			})
			return function()
				const _, status = go()
				return status
			end
		end)
	end

	const function make(): Hart.Hart
		return Hart.new(
			machine,
			regs,
			if birth then birth.entry else program.entry,
			guards,
			true,
			false
		)
	end
	-- A child finds its modules loaded, but what `exec` runs may be the first to need some.
	first = if birth then make() else outside(make)
	processes.leaving(process, files.leave)
	processes.catches(process, arrivals.take, function(signal)
		exitCode = SIGNALLED * 0x10000 + signal
		error(ENDED, 0)
	end)
	if birth then
		const from = birth.hart
		if first.unseen and from.unseen then
			const state = from.unseen.state()
			first.unseen.adopt(state)
			if state.copy then
				access.copied(state.copy.base, state.copy.past)
			end
		end
		if first.lengths and from.lengths then
			first.lengths.normal, first.lengths.streaming =
				from.lengths.normal,
				from.lengths.streaming
		end
		if first.rt.Extended then
			first.rt.Extended.setcontrol(from.rt.Extended.control())
		end
		if birth.here then
			Interrupted.take(first, birth.here)
			first.answer = 0
		end
	end
	return function()
		live(first, 0)
		files.leave()
		if replaced then
			return replaced()
		elseif process == 1 then
			processes.finish()
		end
		if stopped then
			const why = stopped :: Stop
			const hart = why.hart
			const ring = hart.ring
			const state: DumpProgram.State? = if hart.rt.position and not program.faults then
					{
						pos = why.pos,
						regs = hart.regs,
						ring = if ring then ring.calls else {},
						cut = ring ~= nil and ring.cut,
						memory = mem,
					}
				else
					nil
			local message, block = why.message, why.block
			const place: string? = outside(function()
				return placed(program, block, why.pos)
			end)
			if place then
				outside(function()
					report(program, block, why.trap, state, memorySize, opts)
				end)
				message ..= ` ({place})`
			elseif not string.find(message, "lasm: jump to", 1, true) then
				message ..= string.format(" (in block 0x%08x)", block)
			end
			if process ~= 1 then
				return nil, Faults.signal(why.trap) or ABORTED
			end
			error(message, 0)
		end

		const code = exitCode or 0
		const _, _, from = first.loop.totals()
		return {
			exitCode = if code // 0x10000 == SIGNALLED then 128 + code % 128 else code,
			turns = totals.turns,
			yields = totals.yields,
			written = totals.written,
			files = files.contents(),
			from = from,
		}, if code // 0x10000 == SIGNALLED then code % 256 else code % 256 * 256
	end
end

enter = function(image: Images.Image, opts: Types.RunOptions, origin: Origin)
	if image.program then
		return prepare(image.program, opts, origin)
	end
	const go = Natives.prepare(image.tool :: any, origin :: any, {
		opening = function(outside)
			return opening(opts, origin.processes.totals, outside)
		end,
		enter = function(from, path, args)
			const next, bad = Images.find(from.files, Images.tools(), opts.programs or {}, {
				tool = image.tool
			}, path, args)
			if not next then
				return nil, bad
			end
			from.call.args = next.args
			return (enter :: Enter)(next, opts, from), 0
		end,
	})
	return function()
		const status, files, result = go()
		if result then
			return result, status
		end
		if origin.id == 1 then
			origin.processes.finish()
		end
		const totals = origin.processes.totals
		return {
			exitCode = if status % 256 == 0 then status // 256 else 128 + status % 128,
			turns = totals.turns,
			yields = totals.yields,
			written = totals.written,
			files = files.contents(),
		}, status
	end
end

export function run(program: Program, options: Types.RunOptions?): Types.RunResult
	local opts: Types.RunOptions = options or {}
	if opts.stdout then
		const result = prepare(program, opts)()
		return result :: Types.RunResult
	end
	local flush
	opts = table.clone(opts)
	opts.stdout, flush = Printer.new(print)
	const ok, result = pcall(prepare(program, opts))
	flush()
	if not ok then
		error(result, 0)
	end
	return result :: Types.RunResult
end
