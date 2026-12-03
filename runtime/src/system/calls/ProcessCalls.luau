--!strict
local CallContext = require("./CallContext")
local Int32 = require("../../math/Int32")

-- The C library's own call: a new process that starts in a function, or a signal for another one.
local OWN = 0xFF8
local KILL = 1
local NO_WAIT = 1

local ProcessCalls = {}

function ProcessCalls.new(context: CallContext.Context): CallContext.Calls
	local options, huge = context.options, context.huge
	local processes, threads, id = options.processes, options.threads, options.id
	return {
		[OWN] = function(args)
			if args[1] == KILL then
				return processes.kill(args[2], args[3])
			end
			return options.fork(args[2], args[3], args[4])
		end,
		[context.abi.wait] = function(args, mem, store)
			local which, status, flags = Int32.signed(args[1]), args[2], args[3]
			local at = if huge(2) or status ~= 0 then store(status, 4) else nil
			local ended = processes.wait(threads, function()
				local child, how = processes.ended(id, which)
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

return ProcessCalls
