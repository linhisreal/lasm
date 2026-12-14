--!strict
const CallContext = require("./CallContext")
const Int32 = require("@lasm/math/Int32")
const Errno = require("@lasm/system/Errno")

-- The C library's own call: a new process that starts in a function, or a signal for another one.
const OWN = 0xFF8
const KILL, EXECUTE = 1, 2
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
		[context.abi.id] = function()
			return id
		end,
		[context.abi.parent] = function()
			return processes.parent(options.parent)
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

export function ending(context: CallContext.Context, calls: { [number]: CallContext.Handler })
	-- Like the end of a thread, a program that another one replaces gets no result.
	const own, text = calls[OWN], context.text
	const pointer = if context.abi.resultHigh then 8 else 4

	const function list(mem: buffer, at: number): { string }?
		const all: { string } = {}
		while at ~= 0 do
			if at + pointer > buffer.len(mem) then
				return nil
			end
			const word = buffer.readu32(mem, at)
			if word == 0 then
				break
			end
			const one = text(mem, word)
			if not one then
				return nil
			end
			table.insert(all, one)
			at += pointer
		end
		return all
	end

	const function execute(
		mem: buffer,
		path: number,
		argv: number,
		envp: number,
		mask: number
	): (boolean, number?)
		const name, args, variables = text(mem, path), list(mem, argv), list(mem, envp)
		if not name or not args or not variables then
			return true, Errno.EFAULT
		end
		const blocked = if mask == 0 then
				{ 0, 0 }
			else
				{ buffer.readu32(mem, mask), buffer.readu32(mem, mask + 4) }
		const bad = context.options.execute(name, args, variables, blocked)
		return bad ~= nil, bad
	end

	return {
		[OWN] = function(args: { number }, mem: buffer, store: any): (boolean, number?)
			if args[1] == EXECUTE then
				return execute(mem, args[2], args[3], args[4], args[5])
			end
			return own(args, mem, store)
		end,
		[context.abi.execute] = function(args: { number }, mem: buffer): (boolean, number?)
			return execute(mem, args[1], args[2], args[3], 0)
		end,
	}
end
