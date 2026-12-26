--!strict
const CallContext = require("./CallContext")
const EventCalls = require("./EventCalls")
const FileCalls = require("./FileCalls")
const Int32 = require("@lasm/math/Int32")
const Arrivals = require("@lasm/run/Arrivals")
const Processes = require("@lasm/run/Processes")
const Errno = require("@lasm/system/Errno")

type Call = CallContext.Call

const LAST_SIGNAL, KILL, STOP = 64, 9, 19
const STOPS = { [19] = true, [20] = true, [21] = true, [22] = true }
const DEFAULT, IGNORE = 0, 1
-- SS_DISABLE, and SIGCHLD.
const NO_STACK, CHILD = 2, 17
const USER = 1000
-- What a program that a signal ends leaves with, but for the signal.
const SIGNALLED = 0x4C530000

export function new(context: CallContext.Context): { [string]: Call }
	const abi, options = context.abi, context.options
	const word = if abi.resultHigh then 8 else 4
	const calls: { [string]: Call } = {}

	function calls.pause()
		const function after(did: number): number?
			return if did > Arrivals.KEPT then Errno.EINTR else nil
		end
		return context.wait(function()
			return nil
		end, after)
	end

	function calls.rt_sigaction(args, mem, store)
		const signal, new, old = args[1], args[2], args[3]
		if
			signal == 0
			or signal > LAST_SIGNAL
			or new ~= 0
			and (signal == KILL or signal == STOP)
		then
			return Errno.EINVAL
		end
		-- RISC-V has no place for the function a handler returns to.
		const masks = if abi.machine == "riscv32" then 2 * word else 3 * word
		const actions, ignored = options.arrivals.actions, options.arrivals.ignored
		if new + masks + 8 > buffer.len(mem) then
			return Errno.EFAULT
		end
		const entry = if new ~= 0 then buffer.readu32(mem, new) else 0
		const flags = if new ~= 0 then buffer.readu32(mem, new + word) else 0
		const mask = { 0, 0 }
		if new ~= 0 then
			mask[1], mask[2] =
				buffer.readu32(mem, new + masks),
				buffer.readu32(mem, new + masks + 4)
		end
		if old ~= 0 then
			const before = actions[signal]
			const at = store(old, masks + 8)
			buffer.fill(mem, at, 0, masks + 8)
			buffer.writeu32(mem, at, if ignored[signal] then IGNORE else 0)
			if before then
				buffer.writeu32(mem, at, before.entry)
				buffer.writeu32(mem, at + word, before.flags)
				buffer.writeu32(mem, at + masks, before.mask[1])
				buffer.writeu32(mem, at + masks + 4, before.mask[2])
			end
		end
		if new ~= 0 then
			ignored[signal] = entry == IGNORE or nil
			actions[signal] = if entry == IGNORE or entry == DEFAULT then
					nil
				else
					{ entry = entry, flags = flags, mask = mask }
		end
		return 0
	end

	function calls.rt_sigpending(args, mem, store)
		const mask, words = options.arrivals.mask, { 0, 0 }
		for _, number in options.arrivals.pending() do
			const which, bit = (number - 1) // 32 + 1, bit32.lshift(1, (number - 1) % 32)
			words[which] = bit32.bor(words[which], bit32.band(mask[which] or 0, bit))
		end
		const at = store(args[1], 8)
		buffer.writeu32(mem, at, words[1])
		buffer.writeu32(mem, at + 4, words[2])
		return 0
	end
	function calls.rt_sigsuspend(args, mem, store)
		return EventCalls.masked(context, mem, args[1], function()
			return calls.pause(args, mem, store)
		end)
	end
	const function waits(size: number): Call
		return function(args, mem, store)
			const set, info = args[1], args[2]
			if set + 8 > buffer.len(mem) then
				return Errno.EFAULT
			end
			const wanted = { buffer.readu32(mem, set), buffer.readu32(mem, set + 4) }
			local past: number? = nil
			if args[3] ~= 0 then
				const seconds, part = context.moment(mem, 3, 0, size)
				if not seconds then
					return Errno.EFAULT
				elseif seconds < 0 or part >= 1e9 then
					return Errno.EINVAL
				end
				past = options.clock() + seconds + part / 1e9
			end
			local found: Arrivals.Signal? = nil
			const number = FileCalls.await(context, function()
				const signal = options.arrivals.claim(wanted)
				found = signal
				return if signal then signal.number else nil
			end, past) or Errno.EAGAIN
			const signal = found
			if signal and info ~= 0 then
				const at = store(info, 128)
				buffer.fill(mem, at, 0, 128)
				buffer.writeu32(mem, at, number)
				if number == CHILD then
					buffer.writeu32(mem, at + 8, if (signal.how or 0) % 128 == 0 then 1 else 2)
				end
				buffer.writeu32(mem, at + 8 + word, signal.who)
				buffer.writeu32(mem, at + 12 + word, USER)
			end
			return number
		end
	end
	calls.rt_sigtimedwait, calls.rt_sigtimedwait_time64 = waits(abi.span), waits(16)

	const stack = buffer.create(3 * word)
	buffer.writeu32(stack, word, NO_STACK)
	function calls.sigaltstack(args, mem, store)
		const new, old = args[1], args[2]
		if new + 3 * word > buffer.len(mem) then
			return Errno.EFAULT
		end
		const next = if new ~= 0 then buffer.readstring(mem, new, 3 * word) else nil
		if old ~= 0 then
			buffer.copy(mem, store(old, 3 * word), stack)
		end
		if next then
			buffer.writestring(stack, 0, next)
		end
		return 0
	end
	return calls
end

export function ending(context: CallContext.Context): { [string]: CallContext.Handler }
	const options, arrivals = context.options, context.options.arrivals
	const calls: { [string]: CallContext.Handler } = {}

	const function strike(signal: number): (boolean, number?)
		if STOPS[signal] then
			return true, Errno.EPERM
		elseif arrivals.take(signal, options.id) then
			-- Its handler runs before the call returns.
			options.arrive(function()
				return 0
			end)
			return true, 0
		elseif Processes.IGNORED[signal] then
			return true, 0
		end
		options.onExit(SIGNALLED + signal)
		return false, nil
	end

	const function send(who: number, signal: number): (boolean, number?)
		if signal > LAST_SIGNAL then
			return true, Errno.EINVAL
		elseif who == options.id or who == 0 and options.processes.alone() then
			if signal == 0 then
				return true, 0
			end
			return strike(signal)
		end
		return true, options.processes.kill(Int32.signed(who), signal)
	end
	function calls.kill(args)
		return send(args[1], args[2])
	end
	function calls.tkill(args)
		return send(args[1], args[2])
	end
	function calls.tgkill(args)
		return send(args[1], args[3])
	end
	function calls.rt_sigreturn()
		return false, nil
	end

	function calls.rt_sigprocmask(args, mem, store)
		const how, new, old, mask = args[1], args[2], args[3], arrivals.mask
		if math.max(new, old) + 8 > buffer.len(mem) then
			return true, Errno.EFAULT
		end
		const before = { mask[1] or 0, mask[2] or 0 }
		if new ~= 0 then
			if how > 2 then
				return true, Errno.EINVAL
			end
			for i, last in before do
				const given = buffer.readu32(mem, new + 4 * i - 4)
				mask[i] = if how == 0 then
						bit32.bor(last, given)
					elseif how == 1 then
						bit32.band(last, bit32.bnot(given))
					else
						given
			end
		end
		if old ~= 0 then
			const at = store(old, 8)
			buffer.writeu32(mem, at, before[1])
			buffer.writeu32(mem, at + 4, before[2])
		end
		options.arrive(function()
			return 0
		end)
		const signal = arrivals.due()
		if signal and not Processes.IGNORED[signal] then
			return strike(signal)
		end
		return true, 0
	end

	return calls
end
