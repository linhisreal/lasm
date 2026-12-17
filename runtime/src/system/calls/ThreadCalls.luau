--!strict
const CallContext = require("./CallContext")
const Arrivals = require("@lasm/run/Arrivals")
const Threads = require("@lasm/run/Threads")
const Errno = require("@lasm/system/Errno")

const TWO_32 = 4294967296
-- FUTEX_CLOCK_REALTIME, and the operations without it and FUTEX_PRIVATE_FLAG.
const REAL = 256
const WAIT, WAKE, WAIT_UNTIL, WAKE_ANY = 0, 1, 9, 10
-- The C library's own: one starts a thread, the other ends or interrupts one or counts processors.
const START, OTHER = 0xFFA, 0xFF9
const END, INTERRUPT = 0, 1

export function new(context: CallContext.Context): CallContext.Calls
	const options, huge = context.options, context.huge
	const threads = options.threads
	const calls: CallContext.Calls = {}

	const function wait(at: number, value: number, past: number?): number
		const function after(did: number): number?
			-- Linux doesn't start a wait with an end again.
			return if past and did > Arrivals.KEPT then
					Errno.EINTR
				else
					CallContext.interrupted(did)
		end
		-- One that came before ends the wait as well.
		local result = Threads.SIGNALLED
		while result == Threads.SIGNALLED do
			result = after(options.arrive(after)) or threads.wait(at, value, past)
		end
		return result
	end

	for number, size in context.abi.futexes do
		calls[number] = function(args, mem)
			const at, what, value, time = args[1], args[2], args[3], args[4]
			const operation = what % 128
			if huge(1) or at % 4 ~= 0 or at + 4 > buffer.len(mem) then
				return Errno.EFAULT
			elseif operation == WAKE or operation == WAKE_ANY then
				return threads.wake(at, value)
			elseif operation ~= WAIT and operation ~= WAIT_UNTIL then
				return Errno.ENOSYS
			elseif time == 0 then
				return wait(at, value, nil)
			elseif huge(4) or time + size > buffer.len(mem) then
				return Errno.EFAULT
			end
			const seconds = buffer.readu32(mem, time)
			const high = if size == 16 then buffer.readi32(mem, time + 4) else 0
			local past = seconds + high * TWO_32 + buffer.readu32(mem, time + size // 2) / 1e9
			if operation == WAIT then
				past += options.clock()
			elseif bit32.btest(what, REAL) then
				past -= options.began
			end
			return wait(at, value, past)
		end
	end
	calls[context.abi.switch] = function()
		threads.switch()
		return 0
	end
	calls[START] = function(args)
		return options.start(args[1], args[2], args[3], args[4], args[5])
	end
	calls[OTHER] = function(args)
		if args[1] == INTERRUPT then
			threads.interrupt(args[2])
			return 0
		end
		return options.processors
	end
	return calls
end

export function ending(handlers: { [number]: CallContext.Handler })
	-- A thread's end has no result: it stops the loop that runs the thread.
	const other = handlers[OTHER]
	return {
		[OTHER] = function(args: { number }, mem: buffer, store: any): (boolean, number?)
			if args[1] == END then
				return false, nil
			end
			return other(args, mem, store)
		end,
	}
end
