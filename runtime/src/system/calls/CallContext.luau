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
	broken: () -> boolean,
	bridge: { [number]: Handler }?,
	store: (addr: number, size: number) -> number,
	protect: ((addr: number, size: number, write: boolean) -> ())?,
	-- Where a fault goes on, or 0 if nothing took the last one.
	fault: ((entry: number, record: number) -> ())?,
	outside: (act: () -> ...any) -> ...any,
	rights: Rights.Rights?,
	tags: Tags.Tags?,
	guards: Guards.Guards?,
	lengths: ScalableLengths.Lengths?,
	resizes: boolean?,
	free: number?,
	stack: (() -> number)?,
	clock: () -> number,
	began: number,
	threads: Threads.Threads,
	start: (entry: number, id: number, stack: number, own: number, monitor: number) -> number,
	id: number,
	processes: Processes.Processes,
	fork: (entry: number, with: number, stack: number) -> number,
	copy: (stack: number) -> number,
	parent: number,
	execute: (path: string, args: { string }, variables: { string }, mask: { number }) -> number?,
	watch: (entry: number) -> (),
	arrivals: Arrivals.Arrivals,
	direct: (thread: number, signal: number) -> (),
	-- SIGALRM at a time and every so often after it. 0 for no more.
	ring: (which: number, at: number, every: number) -> (),
	code: () -> (number, number),
	sampler: { act: ((pc: number) -> ())? },
	returned: (did: number) -> (),
	leave: (level: number, entry: number, with: number, value: number) -> (),
	arrive: (after: After?) -> number,
	ready: () -> number?,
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
	-- Nil if it is out of memory.
	moment: (mem: buffer, i: number, offset: number, size: number) -> (number?, number),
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
