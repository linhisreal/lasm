--!strict
const CallContext = require("./CallContext")
const Int32 = require("@lasm/math/Int32")
const Errno = require("@lasm/system/Errno")

type Call = CallContext.Call

const USER, SAME = 1000, 0xFFFFFFFF
-- The versions of the capability calls, and how many words of 32 capabilities each has.
const VERSIONS, LATEST = { [0x19980330] = 1, [0x20071026] = 2, [0x20080522] = 2 }, 0x20080522
const MOST_NICE = 19
-- SCHED_OTHER, SCHED_BATCH and SCHED_IDLE have no priorities, and SCHED_FIFO and SCHED_RR do.
const PLAIN, TIMED = { [0] = true, [3] = true, [5] = true }, { [1] = true, [2] = true }
const HIGHEST = 99
-- What SCHED_OTHER gives a program before the next gets its turn.
const SLICE = 4000000

export function new(context: CallContext.Context): { [string]: Call }
	const abi, options = context.abi, context.options
	const word = if abi.resultHigh then 8 else 4
	const calls: { [string]: Call } = {}

	const function ours(count: number): Call
		return function(args)
			for i = 1, count do
				if args[i] ~= USER and args[i] ~= SAME then
					return Errno.EPERM
				end
			end
			return 0
		end
	end
	for _, name in { "setreuid", "setregid" } do
		calls[name] = ours(2)
	end
	for _, name in { "setresuid", "setresgid" } do
		calls[name] = ours(3)
	end
	for _, name in { "getresuid", "getresgid" } do
		calls[name] = function(args, mem, store)
			for i = 1, 3 do
				buffer.writeu32(mem, store(args[i], 4), USER)
			end
			return 0
		end
		calls[`{name}16`] = function(args, mem, store)
			for i = 1, 3 do
				buffer.writeu16(mem, store(args[i], 2), USER)
			end
			return 0
		end
	end
	for _, name in { "setfsuid", "setfsgid" } do
		calls[name] = function()
			return USER
		end
	end
	function calls.getgroups(args)
		return if Int32.signed(args[1]) < 0 then Errno.EINVAL else 0
	end

	const function known(mem: buffer, at: number, store: any): number?
		const words = VERSIONS[buffer.readu32(mem, store(at, 8))]
		if not words then
			buffer.writeu32(mem, at, LATEST)
		end
		return words
	end
	function calls.capget(args, mem, store)
		const words = known(mem, args[1], store)
		if args[2] == 0 then
			return 0
		elseif not words then
			return Errno.EINVAL
		end
		buffer.fill(mem, store(args[2], 12 * words), 0, 12 * words)
		return 0
	end
	function calls.capset(args, mem, store)
		const words = known(mem, args[1], store)
		if not words then
			return Errno.EINVAL
		elseif args[2] + 12 * words > buffer.len(mem) then
			return Errno.EFAULT
		end
		for at = args[2], args[2] + 12 * words - 4, 4 do
			if buffer.readu32(mem, at) ~= 0 then
				return Errno.EPERM
			end
		end
		return 0
	end

	const function another(id: number): boolean
		return id ~= 0 and id ~= options.id and options.processes.kill(id, 0) ~= 0
	end
	local nice = 0
	function calls.getpriority(args)
		if args[1] > 2 then
			return Errno.EINVAL
		end
		-- The C library turns it around, so that nothing looks like an error.
		return if args[1] == 0 and another(args[2]) then Errno.ESRCH else 20 - nice
	end
	function calls.setpriority(args)
		const wanted = math.clamp(Int32.signed(args[3]), -20, MOST_NICE)
		if args[1] > 2 then
			return Errno.EINVAL
		elseif args[1] == 0 and another(args[2]) then
			return Errno.ESRCH
		elseif wanted < nice then
			return Errno.EACCES
		end
		nice = wanted
		return 0
	end
	function calls.nice(args)
		const wanted = math.clamp(nice + Int32.signed(args[1]), -20, MOST_NICE)
		if wanted < nice then
			return Errno.EPERM
		end
		nice = wanted
		return 0
	end

	local policy = 0
	function calls.sched_get_priority_max(args)
		return if TIMED[args[1]] then HIGHEST elseif PLAIN[args[1]] then 0 else Errno.EINVAL
	end
	function calls.sched_get_priority_min(args)
		return if TIMED[args[1]] then 1 elseif PLAIN[args[1]] then 0 else Errno.EINVAL
	end
	function calls.sched_getscheduler(args)
		return if another(args[1]) then Errno.ESRCH else policy
	end
	function calls.sched_getparam(args, mem, store)
		if another(args[1]) then
			return Errno.ESRCH
		end
		buffer.writeu32(mem, store(args[2], 4), 0)
		return 0
	end
	const function schedule(id: number, which: number, mem: buffer, at: number): number
		if at + 4 > buffer.len(mem) then
			return Errno.EFAULT
		elseif another(id) then
			return Errno.ESRCH
		end
		const priority = buffer.readi32(mem, at)
		if TIMED[which] and priority >= 1 and priority <= HIGHEST then
			return Errno.EPERM
		elseif not PLAIN[which] or priority ~= 0 then
			return Errno.EINVAL
		end
		policy = which
		return 0
	end
	function calls.sched_setparam(args, mem)
		return schedule(args[1], policy, mem, args[2])
	end
	function calls.sched_setscheduler(args, mem)
		return schedule(args[1], args[2], mem, args[3])
	end
	const function interval(size: number): Call
		return function(args, mem, store)
			if another(args[1]) then
				return Errno.ESRCH
			end
			const at = store(args[2], size)
			buffer.fill(mem, at, 0, size)
			buffer.writeu32(mem, at + size // 2, SLICE)
			return 0
		end
	end
	calls.sched_rr_get_interval = interval(abi.span)
	calls.sched_rr_get_interval_time64 = interval(16)

	const all = 2 ^ math.min(options.processors, 32) - 1
	function calls.sched_getaffinity(args, mem, store)
		if args[2] % word ~= 0 or args[2] == 0 then
			return Errno.EINVAL
		elseif another(args[1]) then
			return Errno.ESRCH
		end
		buffer.fill(mem, store(args[3], word), 0, word)
		buffer.writeu32(mem, args[3], all)
		return word
	end
	function calls.sched_setaffinity(args, mem)
		if args[3] + 4 > buffer.len(mem) then
			return Errno.EFAULT
		elseif another(args[1]) then
			return Errno.ESRCH
		end
		const wanted = if args[2] >= 4 then
				buffer.readu32(mem, args[3])
			elseif args[2] > 0 then
				buffer.readu8(mem, args[3])
			else
				0
		return if bit32.btest(wanted, all) then 0 else Errno.EINVAL
	end
	function calls.getcpu(args, mem, store)
		for i = 1, 2 do
			if args[i] ~= 0 then
				buffer.writeu32(mem, store(args[i], 4), 0)
			end
		end
		return 0
	end
	return calls
end
