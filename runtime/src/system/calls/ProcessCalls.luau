--!strict
const CallContext = require("./CallContext")
const Int32 = require("@lasm/math/Int32")
const Arrivals = require("@lasm/run/Arrivals")
const Errno = require("@lasm/system/Errno")

-- The C library's own call: a new process that starts in a function, or a signal for another one.
const OWN = 0xFF8
const KILL, EXECUTE, WATCH, RETURNED, LEAVE, AWAIT, DIRECT, RING = 1, 2, 3, 4, 5, 6, 7, 8
const FOREVER = 0xFFFFFFFF
const NO_WAIT = 1

export function new(context: CallContext.Context): CallContext.Calls
	const options, huge = context.options, context.huge
	const processes, threads, id = options.processes, options.threads, options.id

	const function await(least: number, seconds: number, nanoseconds: number): number
		-- Until something arrives that did so much, or the clock is there.
		const function after(did: number): number?
			return if did > Arrivals.KEPT then Errno.EINTR elseif did >= least then did else nil
		end
		const function arrived(): number?
			return after(options.arrive(after))
		end
		if seconds == FOREVER then
			return arrived() or processes.wait(threads, arrived)
		end
		const past = seconds + nanoseconds / 1e9
		while true do
			const did = arrived()
			if did then
				return did
			elseif threads.sleep(past) == 0 then
				return arrived() or Errno.EAGAIN
			end
		end
	end

	const wait: CallContext.Call = function(args, mem, store)
		const which, status, flags = Int32.signed(args[1]), args[2], args[3]
		const at = if huge(2) or status ~= 0 then store(status, 4) else nil
		const ended = context.wait(function()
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
		-- Its SIGCHLD has come before the call returns.
		options.arrive(function()
			return ended
		end)
		return ended
	end

	const calls: CallContext.Calls = {
		[OWN] = function(args)
			const what = args[1]
			if what == KILL then
				return processes.kill(args[2], args[3])
			elseif what == WATCH then
				options.watch(args[2])
				return 0
			elseif what == LEAVE then
				options.leave(args[2], args[3], args[4], args[5])
				return 0
			elseif what == AWAIT then
				return await(args[2], args[3], args[4])
			elseif what == DIRECT then
				options.direct(args[2], args[3])
				return 0
			elseif what == RING then
				options.ring(args[2] + args[3] / 1e6, args[4] + args[5] / 1e6)
				return 0
			end
			return options.fork(args[2], args[3], args[4])
		end,
		[context.abi.id] = function()
			return id
		end,
		[context.abi.parent] = function()
			return processes.parent(options.parent)
		end,
		[context.abi.wait] = wait,
	}
	for number, name in context.abi.others do
		if name == "waitpid" then
			calls[number] = function(args, mem, store)
				return wait({ args[1], args[2], args[3], 0 }, mem, store)
			end
		end
	end
	return calls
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
			elseif args[1] == RETURNED then
				context.options.returned(args[2])
				return false, nil
			end
			return own(args, mem, store)
		end,
		[context.abi.execute] = function(args: { number }, mem: buffer): (boolean, number?)
			return execute(mem, args[1], args[2], args[3], 0)
		end,
	}
end
