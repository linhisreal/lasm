--!strict
const Errno = require("./Errno")
const CallContext = require("./calls/CallContext")
const ControlCalls = require("./calls/ControlCalls")
const FileCalls = require("./calls/FileCalls")
const LinuxCalls = require("./calls/LinuxCalls")
const MemoryCalls = require("./calls/MemoryCalls")
const OrderCalls = require("./calls/OrderCalls")
const ProcessCalls = require("./calls/ProcessCalls")
const SocketCalls = require("./calls/SocketCalls")
const SyscallAbis = require("./calls/SyscallAbis")
const ThreadCalls = require("./calls/ThreadCalls")
const Int32 = require("@lasm/math/Int32")
const Arrivals = require("@lasm/run/Arrivals")
const Threads = require("@lasm/run/Threads")

export type Handler = CallContext.Handler
export type SyscallOptions = CallContext.SyscallOptions

const TWO_32 = 4294967296
-- CLOCK_REALTIME, CLOCK_REALTIME_COARSE and CLOCK_TAI, and the last clock there is.
const DATES, LAST_CLOCK = { [0] = true, [5] = true, [11] = true }, 11
-- CLOCK_THREAD_CPUTIME_ID, which no thread can wait for.
const OWN_THREAD = 3
-- What a program that SIGPIPE ends leaves with.
const BROKEN = 0x4C53000D
-- MSG_NOSIGNAL, and the argument it comes in.
const NO_SIGNAL, QUIET = 0x4000, { send = 4, sendto = 4, sendmsg = 3 }
-- What `int 0x80` puts above the number of the call.
const OLDER = 0x80

const function writes(context: CallContext.Context): CallContext.Call
	const abi, regs, options = context.abi, context.regs, context.options
	const tags, rights = options.tags, options.rights
	return function(args, mem)
		const fd, addr, size = args[1], args[2], args[3]
		if rights and rights.stops(addr, size, false) then
			return Errno.EFAULT
		end
		const high = if abi.from then regs[abi.from] else 0
		const reaches = if tags then tags.reaches(addr, high, size) else high == 0
		if not reaches then
			return Errno.EFAULT
		end
		return FileCalls.write(context, fd, mem, addr, size)
	end
end

const function clocks(context: CallContext.Context, began: number): CallContext.Calls
	const calls: CallContext.Calls = {}
	for number, size in context.abi.clocks do
		calls[number] = function(args, mem, store)
			const which = args[1]
			if which > LAST_CLOCK then
				return Errno.EINVAL
			end
			const now = context.options.clock()
			const seconds = math.floor(now)
			const at, half = store(args[2], size), size // 2
			buffer.fill(mem, at, 0, size)
			buffer.writeu32(mem, at, seconds + if DATES[which] then began else 0)
			buffer.writeu32(mem, at + half, math.floor((now - seconds) * 1e9))
			return 0
		end
	end
	return calls
end

const function sleeps(context: CallContext.Context, began: number): CallContext.Calls
	const options = context.options
	const calls: CallContext.Calls = {}
	for number, form in context.abi.sleeps do
		const size, from = form.size, form.from
		calls[number] = function(args, mem, store)
			local which, flags = 1, 0
			if from == 3 then
				which, flags = args[1], args[2]
			end
			if which > LAST_CLOCK or which == OWN_THREAD then
				return Errno.EINVAL
			end
			const seconds, nanoseconds = context.moment(mem, from, 0, size)
			if not seconds then
				return Errno.EFAULT
			elseif seconds < 0 or nanoseconds >= 1e9 then
				return Errno.EINVAL
			end
			const relative = flags % 2 == 0
			local wanted = seconds + nanoseconds / 1e9
			if relative then
				wanted += options.clock()
			elseif DATES[which] then
				wanted -= began
			end
			const left = args[from + 1]
			const function interrupted(its: buffer, storing: (number, number) -> number): number
				if relative and left ~= 0 then
					const at, more = storing(left, size), math.max(wanted - options.clock(), 0)
					buffer.fill(its, at, 0, size)
					buffer.writeu32(its, at, more // 1)
					buffer.writeu32(its, at + size // 2, more % 1 * 1e9 // 1)
				end
				return Errno.EINTR
			end
			const function after(
				did: number,
				its: buffer,
				storing: (number, number) -> number
			): number?
				return if did > Arrivals.KEPT then interrupted(its, storing) else nil
			end
			-- One that came before ends the wait as well.
			local result = Threads.SIGNALLED
			while result == Threads.SIGNALLED do
				result = if options.arrive(after) > Arrivals.KEPT then
						Errno.EINTR
					else
						options.threads.sleep(wanted)
			end
			return if result == Errno.EINTR then interrupted(mem, store) else result
		end
	end
	return calls
end

const function random(args: { number }, mem: buffer, store: (number, number) -> number): number
	const size, flags = args[2], args[3]
	if flags > 7 then
		return Errno.EINVAL
	end
	const at = store(args[1], size)
	for i = at, at + size - 1 do
		buffer.writeu8(mem, i, math.random(0, 255))
	end
	return size
end

const function linux(context: CallContext.Context): { [number]: Handler }
	const abi, options = context.abi, context.options
	const handlers: { [number]: Handler } = {}
	for
		_, calls in {
			{ [abi.write] = writes(context), [abi.random] = random },
			clocks(context, options.began),
			sleeps(context, options.began),
			ThreadCalls.new(context),
			ProcessCalls.new(context),
			ControlCalls.new(context),
			FileCalls.new(context),
			MemoryCalls.new(context),
			OrderCalls.new(context),
			LinuxCalls.new(context),
			SocketCalls.new(context),
		}
	do
		for number, call in calls do
			handlers[number] = function(args, mem, store)
				return true, call(args, mem, store)
			end
		end
	end
	for number, handler in ThreadCalls.ending(handlers) do
		handlers[number] = handler
	end
	for number, handler in ProcessCalls.ending(context, handlers) do
		handlers[number] = handler
	end
	for number, handler in LinuxCalls.ending(context) do
		handlers[number] = handler
	end
	for number, handler in handlers do
		const name = abi.others[number]
		const quiet = QUIET[name or ""]
		if number == abi.write or name == "writev" or name == "pwrite64" or quiet then
			handlers[number] = function(args, mem, store)
				const goes, result = handler(args, mem, store)
				const told = quiet and bit32.btest(args[quiet], NO_SIGNAL)
				if result == Errno.EPIPE and not told and options.broken() then
					options.onExit(BROKEN)
					return false, nil :: number?
				end
				return goes, result :: number?
			end
		end
	end
	for _, number in abi.exits do
		handlers[number] = function(args)
			options.onExit(Int32.signed(args[1]))
			return false, nil
		end
	end
	if abi.nothing then
		handlers[abi.nothing] = function()
			return true, 0
		end
	end
	return handlers
end

export function dispatcher(
	arch: string,
	regs: { [number]: number },
	mem: buffer,
	options: SyscallOptions
): () -> boolean
	const abi = SyscallAbis[arch]
	assert(abi, `lasm: unsupported arch {arch}`)
	const handlers = linux(CallContext.new(abi, regs, options))
	const bridge = options.bridge or {}
	const args = table.create(6, 0)
	const log = options.log
	local older: { [number]: Handler }? = nil
	return function()
		const number = regs[abi.number]
		const high = if abi.resultHigh then regs[abi.number + 1] else 0
		local handler: Handler? = handlers[number] or bridge[number]
		local slots = abi.args
		if high == OLDER and arch == "x86_64" then
			const its = SyscallAbis.i386
			const all = older or linux(CallContext.new(its, regs, options))
			older, handler, slots = all, all[number], its.args
		elseif high ~= 0 then
			error(`lasm: unknown syscall {number + high * TWO_32}`, 0)
		end
		for i, slot in slots do
			args[i] = regs[slot]
		end
		if not handler then
			if log then
				log(number + high * TWO_32, args, nil, false)
			end
			error(`lasm: unknown syscall {number}`, 0)
		end
		local keepGoing, result = true, options.ready()
		if not result then
			keepGoing, result = handler(args, mem, options.store)
		end
		if result then
			result %= TWO_32
		end
		if log then
			log(number + high * TWO_32, args, result, true)
		end
		if result then
			regs[abi.result] = result
			if abi.resultHigh then
				regs[abi.resultHigh] = if result >= 0x80000000 then 0xFFFFFFFF else 0
			end
		end
		return keepGoing
	end
end
