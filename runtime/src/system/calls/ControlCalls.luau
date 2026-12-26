--!strict
const CallContext = require("./CallContext")
const ScalableLengths = require("@lasm/arm/scalable/ScalableLengths")
const Errno = require("@lasm/system/Errno")

-- PR_SET_TAGGED_ADDR_CTRL and PR_GET_TAGGED_ADDR_CTRL.
const SET_TAGS, GET_TAGS = 55, 56
-- PR_SVE_SET_VL and PR_SVE_GET_VL, then SME's.
const SVE_SET, SVE_GET, SME_SET, SME_GET = 50, 51, 63, 64
-- PR_SVE_VL_INHERIT and PR_SVE_SET_VL_ONEXEC.
const INHERIT, ON_EXEC = 0x20000, 0x40000
const LONGEST = 8192
-- The C library's, from `sigaction`.
const FAULT = 0xFFB

-- PR_GET_SHADOW_STACK_STATUS to PR_SET_INDIR_BR_LP_STATUS.
const FIRST_GUARD, LAST_GUARD = 74, 81

const function rest(context: CallContext.Context): CallContext.Call
	-- Most programs that name `prctl` want nothing of these.
	local plain: CallContext.Call? = nil
	return function(args, mem, store)
		const call: CallContext.Call = plain or context.options.outside(function()
			return require("./LinuxCalls").control(context)
		end)
		plain = call
		return call(args, mem, store)
	end
end

const function arm(context: CallContext.Context): CallContext.Call
	const regs, options = context.regs, context.options
	const tags = options.tags
	const lengths = options.lengths or ScalableLengths.lengths(regs, 16)
	const inherits = { [SVE_GET] = 0, [SME_GET] = 0 }

	const function size(get: number): number
		return if get == SVE_GET then lengths.normal else lengths.streaming
	end

	const function lengthen(get: number, flags: number, high: number): number
		const old = size(get)
		const asked = flags % 65536
		const unknown = bit32.band(flags - asked, bit32.bnot(INHERIT + ON_EXEC)) ~= 0
		if high ~= 0 or unknown or asked == 0 or asked > LONGEST or asked % 16 ~= 0 then
			return Errno.EINVAL
		end
		-- The processor has the powers of two up to the longest.
		const new = math.min(2 ^ math.floor(math.log(asked, 2)), lengths.longest)
		if new ~= old and not bit32.btest(flags, ON_EXEC) then
			if not options.resizes then
				const wanted = `prctl asks for {new * 8}-bit vectors`
				error(`lasm: {wanted}, but the program was built with --vector-bits {old * 8}`, 0)
			end
			lengths.set(get == SME_GET, new)
		end
		inherits[get] = bit32.band(flags, INHERIT)
		return new + inherits[get]
	end

	const others = rest(context)
	return function(args, mem, store)
		const option = args[1]
		if option == SVE_GET or option == SME_GET then
			return size(option) + inherits[option]
		elseif option == SVE_SET or option == SME_SET then
			const get = if option == SVE_SET then SVE_GET else SME_GET
			return lengthen(get, args[2], context.high(2) or 0)
		elseif tags and option == SET_TAGS then
			tags.control(args[2])
			return 0
		elseif tags and option == GET_TAGS then
			return tags.control()
		end
		return others(args, mem, store)
	end
end

export function new(context: CallContext.Context): CallContext.Calls
	const abi, guards = context.abi, context.options.guards
	const calls: CallContext.Calls = {}
	if abi.guards and guards then
		const others = rest(context)
		calls[abi.guards] = function(args, mem, store)
			if args[1] >= FIRST_GUARD and args[1] <= LAST_GUARD then
				return guards.control(args, store)
			end
			return others(args, mem, store)
		end
	end
	if abi.control then
		calls[abi.control] = arm(context)
	end
	const fault = context.options.fault
	if fault then
		calls[FAULT] = function(args)
			fault(args[1], args[2])
			return 0
		end
	end
	return calls
end
