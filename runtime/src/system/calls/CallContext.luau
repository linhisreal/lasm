--!strict
const SyscallAbis = require("./SyscallAbis")
const Tags = require("@lasm/arm/Tags")
const ScalableLengths = require("@lasm/arm/scalable/ScalableLengths")
const Guards = require("@lasm/riscv/Guards")
const Arrivals = require("@lasm/run/Arrivals")
const Processes = require("@lasm/run/Processes")
const Threads = require("@lasm/run/Threads")
const Errno = require("@lasm/system/Errno")
const Files = require("@lasm/system/Files")
const Pages = require("@lasm/system/Pages")
const Rights = require("@lasm/system/Rights")

const TWO_32 = 4294967296

-- Only the arguments a syscall takes are current, since RISC-V programs sync just those.
export type Handler = (
	args: { number },
	mem: buffer,
	store: (addr: number, size: number) -> number
) -> (boolean, number?)

-- What an interrupted call gives; nil goes on with it, or makes it again in a new process.
export type After = (
	did: number,
	mem: buffer,
	store: (addr: number, size: number) -> number
) -> number?

export type SyscallOptions = {
	files: Files.Files,
	onExit: (code: number) -> (),
	-- Whether writing to a closed pipe ends the program, if its C library doesn't see to that.
	broken: () -> boolean,
	bridge: { [number]: Handler }?,
	store: (addr: number, size: number) -> number,
	protect: ((addr: number, size: number, write: boolean) -> ())?,
	-- Where a fault goes on, or 0 if nothing took the last one.
	fault: ((entry: number, record: number) -> ())?,
	-- Runs what may yield, as loading a module does, outside the coroutines of threads.
	outside: (act: () -> ...any) -> ...any,
	rights: Rights.Rights?,
	tags: Tags.Tags?,
	guards: Guards.Guards?,
	lengths: ScalableLengths.Lengths?,
	resizes: boolean?,
	free: number?,
	stack: (() -> number)?,
	clock: () -> number,
	-- The date the program started at.
	began: number,
	threads: Threads.Threads,
	-- Makes a thread and returns what the system call does.
	start: (entry: number, id: number, stack: number, own: number, monitor: number) -> number,
	-- This process, and what starts one like it and returns what the system call does.
	id: number,
	processes: Processes.Processes,
	fork: (entry: number, with: number, stack: number) -> number,
	-- The same for one that goes on here, on another stack unless that is 0.
	copy: (stack: number) -> number,
	parent: number,
	-- Runs another program in this one's place, or gives why it can't.
	execute: (path: string, args: { string }, variables: { string }, mask: { number }) -> number?,
	-- What the C library takes signals from outside with.
	watch: (entry: number) -> (),
	arrivals: Arrivals.Arrivals,
	-- A signal for one of its threads.
	direct: (thread: number, signal: number) -> (),
	-- SIGALRM at a time and every so often after it. 0 for no more.
	ring: (which: number, at: number, every: number) -> (),
	-- Where the code starts and ends.
	code: () -> (number, number),
	-- What is told now and then where the program is.
	sampler: { act: ((pc: number) -> ())? },
	-- What a handler did.
	returned: (did: number) -> (),
	-- A jump out of the handlers past the first `level`.
	leave: (level: number, entry: number, with: number, value: number) -> (),
	-- Runs the handlers of the signals that have arrived, and says what that did.
	arrive: (after: After?) -> number,
	-- What the call the process goes on with gives, once.
	ready: () -> number?,
	-- How many threads can run at the same time.
	processors: number,
	-- The memory calls' record of pages, which every thread's calls share.
	pages: { made: Pages.Pages? },
	-- The last argument is whether lasm has the call.
	log: ((number: number, args: { number }, result: number?, handled: boolean) -> ())?,
}

export type Call = (
	args: { number },
	mem: buffer,
	store: (addr: number, size: number) -> number
) -> number

export type Calls = { [number]: Call }

export type Context = {
	abi: SyscallAbis.Abi,
	regs: { [number]: number },
	options: SyscallOptions,
	high: (i: number) -> number?,
	huge: (i: number) -> boolean,
	text: (mem: buffer, at: number) -> string?,
	-- Seconds, or nil out of memory, and nanoseconds, `offset` past what argument `i` points to.
	moment: (mem: buffer, i: number, offset: number, size: number) -> (number?, number),
	-- Tries until there is a result or a signal ends the wait.
	wait: (try: () -> number?, after: ((did: number) -> number?)?) -> number,
	named: (mem: buffer, at: number, act: (path: string) -> number) -> number,
}

export function interrupted(did: number): number?
	return if did == Arrivals.ENDS then Errno.EINTR else nil
end

export const INTERRUPTED: After = function(did)
	return interrupted(did)
end

export function new(
	abi: SyscallAbis.Abi,
	regs: { [number]: number },
	options: SyscallOptions
): Context
	const rights = options.rights

	const function high(i: number): number?
		return if abi.resultHigh then regs[abi.args[i] + 1] else nil
	end

	const function text(mem: buffer, at: number): string?
		if rights and rights.stops(at, 1, false) then
			return nil
		end
		for last = at, buffer.len(mem) - 1 do
			if buffer.readu8(mem, last) == 0 then
				return buffer.readstring(mem, at, last - at)
			end
		end
		return nil
	end

	const function moment(mem: buffer, i: number, offset: number, size: number): (number?, number)
		const at = regs[abi.args[i]] + offset
		if (high(i) or 0) ~= 0 or at + size > buffer.len(mem) then
			return nil, 0
		elseif rights and rights.stops(at, size, false) then
			return nil, 0
		end
		local seconds = buffer.readi32(mem, at)
		if size == 16 then
			seconds = buffer.readi32(mem, at + 4) * TWO_32 + buffer.readu32(mem, at)
		end
		return seconds, buffer.readu32(mem, at + size // 2)
	end

	return {
		abi = abi,
		regs = regs,
		options = options,
		high = high,
		huge = function(i)
			return (high(i) or 0) ~= 0
		end,
		text = text,
		moment = moment,
		wait = function(try, after)
			const ended = after or interrupted
			const theirs: After = function(did)
				return ended(did)
			end
			return options.processes.wait(options.threads, function()
				return try() or ended(options.arrive(theirs))
			end)
		end,
		named = function(mem, at, act)
			const path = text(mem, at)
			return if path then act(path) else Errno.EFAULT
		end,
	}
end
