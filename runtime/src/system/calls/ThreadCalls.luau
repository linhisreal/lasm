--!strict
local CallContext = require("./CallContext")
local Errno = require("../Errno")

local TWO_32 = 4294967296
-- FUTEX_CLOCK_REALTIME, and the operations without it and FUTEX_PRIVATE_FLAG.
local REAL = 256
local WAIT, WAKE, WAIT_UNTIL, WAKE_ANY = 0, 1, 9, 10
-- The C library's own: one starts a thread, the other ends or interrupts one or counts processors.
local START, OTHER = 0xFFA, 0xFF9
local END, INTERRUPT = 0, 1

local ThreadCalls = {}

function ThreadCalls.new(context: CallContext.Context): CallContext.Calls
	local options, huge = context.options, context.huge
	local threads = options.threads
	local calls: CallContext.Calls = {}
	for number, size in context.abi.futexes do
		calls[number] = function(args, mem)
			local at, what, value, time = args[1], args[2], args[3], args[4]
			local operation = what % 128
			if huge(1) or at % 4 ~= 0 or at + 4 > buffer.len(mem) then
				return Errno.EFAULT
			elseif operation == WAKE or operation == WAKE_ANY then
				return threads.wake(at, value)
			elseif operation ~= WAIT and operation ~= WAIT_UNTIL then
				return Errno.ENOSYS
			elseif time == 0 then
				return threads.wait(at, value, nil)
			elseif huge(4) or time + size > buffer.len(mem) then
				return Errno.EFAULT
			end
			local seconds = buffer.readu32(mem, time)
			local high = if size == 16 then buffer.readi32(mem, time + 4) else 0
			local past = seconds + high * TWO_32 + buffer.readu32(mem, time + size // 2) / 1e9
			if operation == WAIT then
				past += options.clock()
			elseif bit32.btest(what, REAL) then
				past -= options.began
			end
			return threads.wait(at, value, past)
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

function ThreadCalls.ending(handlers: { [number]: CallContext.Handler })
	-- A thread's end has no result: it stops the loop that runs the thread.
	local other = handlers[OTHER]
	return {
		[OTHER] = function(args: { number }, mem: buffer, store: any): (boolean, number?)
			if args[1] == END then
				return false, nil
			end
			return other(args, mem, store)
		end,
	}
end

return ThreadCalls
