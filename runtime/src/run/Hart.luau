--!strict
const Access = require("./Access")
const Arrivals = require("./Arrivals")
const CallRing = require("./CallRing")
const Loop = require("./Loop")
const Types = require("./Types")
const ArmState = require("@lasm/arm/ArmState")
const Sign = require("@lasm/arm/Sign")
const Tags = require("@lasm/arm/Tags")
const UnseenTypes = require("@lasm/arm/UnseenTypes")
const ScalableLengths = require("@lasm/arm/scalable/ScalableLengths")
const DumpProgram = require("@lasm/dump/DumpProgram")
const Int32 = require("@lasm/math/Int32")
const Int64 = require("@lasm/math/Int64")
const Simd = require("@lasm/math/Simd")
const Guards = require("@lasm/riscv/Guards")
const Syscalls = require("@lasm/system/Syscalls")
const CallContext = require("@lasm/system/calls/CallContext")

type Program = Types.Program
type Registers = { [number]: number }

-- What every thread of a program uses alike.
export type Machine = {
	program: Program,
	mem: buffer,
	access: Access.Access,
	-- Runs the thread elsewhere for a while, and says whether it did.
	elsewhere: ((hart: Hart) -> boolean)?,
	tags: Tags.Tags?,
	clock: () -> (number, number),
	-- One of the two: what system calls need, or what does them.
	syscalls: Syscalls.SyscallOptions?,
	sys: (() -> boolean)?,
	-- Starts a process from the thread that asks.
	fork: ((hart: Hart, entry: number, with: number, stack: number, here: boolean?) -> number)?,
	start: (
		(
			hart: Hart,
			entry: number,
			id: number,
			stack: number,
			own: number,
			monitor: number
		) -> number
	)?,
	-- Runs the handlers of the signals that have arrived for the thread, and says what they did.
	-- `after` comes with a system call that waits.
	arrive: ((hart: Hart, after: CallContext.After?) -> number)?,
	-- What a handler did that the thread's process was made in.
	back: ((did: number) -> ())?,
	-- `ArmState`'s, where the C library starting a thread puts its word.
	monitor: { at: number? }?,
	loop: Loop.Options,
	raise: (trap: DumpProgram.Trap) -> (),
	-- `CallContext`'s `log`, told where the thread is.
	log: (
		(
			pc: number,
			position: number?,
			number: number,
			args: { number },
			result: number?,
			handled: boolean
		) -> ()
	)?,
}

-- A thread: its registers, its own copy of the generated code, whose locals they are, and its loop.
export type Hart = {
	regs: Registers,
	rt: any,
	blocks: { [number]: Types.Block },
	loop: Loop.Loop,
	ring: CallRing.CallRing?,
	unseen: UnseenTypes.Unseen?,
	guards: Guards.Guards?,
	lengths: ScalableLengths.Lengths?,
	position: () -> number?,
	-- Whether it runs the program's first thread, whose end is the program's.
	main: boolean,
	-- For one that runs a signal's handler: what that did, once it is done.
	inner: boolean,
	returned: number?,
	-- What the system call it goes on with gives.
	answer: number?,
}

const function random(): (number, number)
	return math.random(0, 65535) * 65536 + math.random(0, 65535),
		math.random(0, 65535) * 65536 + math.random(0, 65535)
end

const function floats(program: Program): any
	if program.arch == "riscv32" then
		return require("@lasm/riscv/RiscvFloat")
	elseif program.arch == "x86_64" then
		return require("@lasm/math/Float")
	end
	return require("@lasm/arm/ArmFloat")
end

const function vectors(program: Program, regs: Registers, mem: buffer, access: Access.Access): any
	const at, atStore = access.at, access.atStore
	if program.arch == "x86_64" then
		const Tiles = require("@lasm/x86/Tiles")
		const all = Tiles.new(mem, at, atStore)
		if program.vector then
			const Avx512 = require("@lasm/x86/Avx512")
			for name, method in Avx512.new(mem, at, atStore) do
				all[name] = method
			end
		end
		return all
	elseif program.arch == "riscv32" and program.vector then
		const Vector = require("@lasm/riscv/Vector")
		return Vector.new(program.vector, mem, at, atStore, access.span)
	elseif program.resizes then
		return { clear = ScalableLengths.clearing(regs, program.vector or 16) }
	end
	return nil
end

const function leaveStreaming(
	sys: () -> boolean,
	regs: Registers,
	rt: any,
	vector: number
): () -> boolean
	-- Only code the compiler never saw can have entered streaming mode, which a call ends.
	return function()
		if regs[ScalableLengths.SVCR] % 2 == 1 then
			rt.save()
			ScalableLengths.clear(regs, vector)
			regs[ScalableLengths.SVCR] -= 1
			rt.load()
		end
		return sys()
	end
end

export function load(program: Program)
	-- An Actor may not load modules while it runs in parallel.
	floats(program)
	if program.arch == "x86_64" then
		require("@lasm/x86/Extended")
		require("@lasm/x86/Tiles")
		require("@lasm/x86/Avx512")
	elseif program.arch == "riscv32" then
		require("@lasm/riscv/Vector")
	else
		require("@lasm/arm/ArmCode")
		require("@lasm/arm/Unseen")
	end
end

export function new(
	machine: Machine,
	regs: Registers,
	entry: number,
	guards: Guards.Guards?,
	main: boolean,
	inner: boolean
): Hart
	const program, mem, access = machine.program, machine.mem, machine.access
	const tags = machine.tags
	const lengths = if program.arch == "aarch64" then
			ScalableLengths.lengths(regs, program.vector or 16)
		else
			nil
	local loop: Loop.Loop
	local hart: Hart
	local rt: any
	local unseen: UnseenTypes.Unseen? = nil
	const function position(): number?
		const now = rt.position :: (() -> number)?
		return if now then now() else nil
	end

	const function dispatcher(): () -> boolean
		const shared = machine.syscalls
		if not shared then
			return machine.sys :: () -> boolean
		end
		const calls = table.clone(shared)
		calls.lengths, calls.guards = lengths, guards
		const fork = machine.fork
		if fork then
			calls.fork = function(at, with, stack)
				return fork(hart, at, with, stack)
			end
			calls.copy = function(stack)
				return fork(hart, 0, 0, stack, true)
			end
		end
		const start = machine.start
		if start then
			calls.start = function(at, id, stack, own, monitor)
				if machine.monitor then
					machine.monitor.at = monitor
				end
				return start(hart, at, id, stack, own, monitor)
			end
		end
		calls.arrive = function(after: CallContext.After?)
			return if machine.arrive then
					machine.arrive(hart, after or CallContext.INTERRUPTED)
				else
					Arrivals.NOTHING
		end
		calls.ready = function()
			const self: Hart = hart
			const answer = self.answer
			self.answer = nil
			return answer
		end
		calls.returned = function(did)
			if inner then
				const self: Hart = hart
				self.returned = did
			elseif machine.back then
				machine.back(did)
			end
		end
		const log = machine.log
		if log then
			calls.log = function(number, args, result, handled)
				log(loop.pc(), position(), number, args, result, handled)
			end
		end
		calls.protect = access.protect
		return Syscalls.dispatcher(program.arch, regs, mem, calls)
	end
	local sys = dispatcher()
	const fp = floats(program)
	const cpu: ArmState.Cpu = {
		r = regs,
		m = mem,
		at = access.at,
		atStore = access.atStore,
		fp = fp,
		simd = Simd :: any,
		sys = sys,
		clock = machine.clock,
		tags = tags,
		signed = program.signed,
		span = access.span,
		stores = access.stores,
		za = program.za,
		lengths = if program.vector then lengths else nil,
		monitor = machine.monitor,
	}
	const step = if program.resizes then require("@lasm/arm/ArmCode").steps(cpu) else nil
	rt = {
		Extended = if program.arch == "x86_64" then require("@lasm/x86/Extended").new() else nil,
		Float = fp,
		Guards = guards,
		Int32 = Int32,
		Int64 = Int64,
		Simd = Simd,
		Tags = tags,
		Vector = vectors(program, regs, mem, access),
		at = access.at,
		atStore = access.atStore,
		clock = machine.clock,
		pointer = Sign.address,
		position = nil :: (() -> number)?,
		random = random,
		span = access.span,
		stores = access.stores,
		step = step,
	}
	if program.arch == "aarch64" and program.rewrites and not program.za then
		sys = leaveStreaming(sys, regs, rt, program.vector or 16)
		cpu.sys = sys
	end

	const blocks = program.blocks(regs, mem, sys, rt)
	const ring = if program.debug and program.debug.build == "debug" then
			CallRing.new(program, regs, blocks, position)
		else
			nil
	if program.rewrites then
		const arm = program.arch == "arm"
		const Unseen = require("@lasm/arm/Unseen")
		unseen = Unseen.new(arm, program.data, program.dataBase, program.rewrites, blocks, cpu, rt)
		access.watch(unseen :: UnseenTypes.Unseen)
	end
	const elsewhere = if inner then nil else machine.elsewhere
	const yield = machine.loop.yield
	const options = table.clone(machine.loop)
	options.yield = function()
		if not elsewhere or not elsewhere(hart) then
			yield()
		end
		if machine.arrive then
			machine.arrive(hart)
		end
	end
	loop = Loop.new(program, blocks, mem, entry, options, machine.raise, unseen, access.copied)
	hart = {
		regs = regs,
		rt = rt,
		blocks = blocks,
		loop = loop,
		ring = ring,
		unseen = unseen,
		guards = guards,
		lengths = lengths,
		position = position,
		main = main,
		inner = inner,
	}
	return hart
end
