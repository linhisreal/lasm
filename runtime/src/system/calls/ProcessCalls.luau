--!strict
const CallContext = require("./CallContext")
const Int32 = require("@lasm/math/Int32")

-- The C library's own call: a new process that starts in a function, or a signal for another one.
const OWN = 0xFF8
const KILL = 1
const NO_WAIT = 1

export function new(context: CallContext.Context): CallContext.Calls
	const options, huge = context.options, context.huge
	const processes, threads, id = options.processes, options.threads, options.id
	return {
		[OWN] = function(args)
			if args[1] == KILL then
				return processes.kill(args[2], args[3])
			end
			return options.fork(args[2], args[3], args[4])
		end,
		[context.abi.wait] = function(args, mem, store)
			const which, status, flags = Int32.signed(args[1]), args[2], args[3]
			const at = if huge(2) or status ~= 0 then store(status, 4) else nil
			const ended = processes.wait(threads, function()
				const child, how = processes.ended(id, which)
				if child == 0 and not bit32.btest(flags, NO_WAIT) then
					return nil
				elseif child > 0 and at then
					buffer.writeu32(mem, at, how)
				end
				return child
			end)
			if ended > 0 and args[4] ~= 0 then
				buffer.fill(mem, store(args[4], context.abi.usage), 0, context.abi.usage)
			end
			return ended
		end,
	}
end
