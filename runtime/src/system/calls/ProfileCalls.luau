--!strict
const CallContext = require("./CallContext")
const Errno = require("@lasm/system/Errno")

-- The C library's own call for `profil` and `-pg`.
const OWN, SAMPLE = 0xFF6, 0
const FULL = 0xFFFF
const WHOLE = 0x10000

export function new(context: CallContext.Context): CallContext.Calls
	const options = context.options
	const word = if context.abi.resultHigh then 8 else 4

	return {
		[OWN] = function(args, mem, store)
			if args[1] ~= SAMPLE then
				const at = store(args[2], 2 * word)
				buffer.fill(mem, at, 0, 2 * word)
				const low, high = options.code()
				buffer.writeu32(mem, at, low)
				buffer.writeu32(mem, at + word, high)
				return 0
			end
			const size, from, scale, rate = args[3], args[4], args[5], args[6]
			if size == 0 then
				options.sampler.act = nil
				return 0
			elseif args[2] + size > buffer.len(mem) then
				return Errno.EFAULT
			end
			const counts = store(args[2], size)
			local last, rest = options.threads.spent(false), 0
			options.sampler.act = function(pc: number)
				-- All the time since the one before goes to where the program is now.
				const now = options.threads.spent(false)
				rest += (now - last) * rate
				last = now
				const ticks = rest // 1
				rest -= ticks
				const at = counts + (pc - from) // 2 * scale // WHOLE * 2
				if ticks > 0 and at >= counts and at + 2 <= counts + size then
					buffer.writeu16(mem, at, math.min(buffer.readu16(mem, at) + ticks, FULL))
				end
			end
			return 0
		end,
	}
end
