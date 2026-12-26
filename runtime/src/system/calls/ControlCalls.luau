--!strict
local CallContext = require("./CallContext")
local Errno = require("../Errno")
local ScalableState = require("../../arm/scalable/ScalableState")

-- PR_SET_TAGGED_ADDR_CTRL and PR_GET_TAGGED_ADDR_CTRL.
local SET_TAGS, GET_TAGS = 55, 56
-- PR_SVE_SET_VL and PR_SVE_GET_VL, then SME's.
local SVE_SET, SVE_GET, SME_SET, SME_GET = 50, 51, 63, 64
-- PR_SVE_VL_INHERIT and PR_SVE_SET_VL_ONEXEC.
local INHERIT, ON_EXEC = 0x20000, 0x40000
local LONGEST = 8192
-- The C library's, from `sigaction`.
local FAULT = 0xFFB

local ControlCalls = {}

local function arm(context: CallContext.Context): CallContext.Call
	local regs, options = context.regs, context.options
	local tags = options.tags
	local lengths = options.lengths or ScalableState.lengths(regs, 16)
	local inherits = { [SVE_GET] = 0, [SME_GET] = 0 }

	local function size(get: number): number
		return if get == SVE_GET then lengths.normal else lengths.streaming
	end

	local function lengthen(get: number, flags: number, high: number): number
		local old = size(get)
		local asked = flags % 65536
		local unknown = bit32.band(flags - asked, bit32.bnot(INHERIT + ON_EXEC)) ~= 0
		if high ~= 0 or unknown or asked == 0 or asked > LONGEST or asked % 16 ~= 0 then
			return Errno.EINVAL
		end
		-- The processor has the powers of two up to the longest.
		local new = math.min(2 ^ math.floor(math.log(asked, 2)), lengths.longest)
		if new ~= old and not bit32.btest(flags, ON_EXEC) then
			if not options.resizes then
				local wanted = `prctl asks for {new * 8}-bit vectors`
				error(`lasm: {wanted}, but the program was built with --vector-bits {old * 8}`, 0)
			end
			lengths.set(get == SME_GET, new)
		end
		inherits[get] = bit32.band(flags, INHERIT)
		return new + inherits[get]
	end

	return function(args)
		local option = args[1]
		if option == SVE_GET or option == SME_GET then
			return size(option) + inherits[option]
		elseif option == SVE_SET or option == SME_SET then
			local get = if option == SVE_SET then SVE_GET else SME_GET
			return lengthen(get, args[2], context.high(2) or 0)
		elseif tags and option == SET_TAGS then
			tags.control(args[2])
			return 0
		elseif tags and option == GET_TAGS then
			return tags.control()
		end
		return Errno.EINVAL
	end
end

function ControlCalls.new(context: CallContext.Context): CallContext.Calls
	local abi, guards = context.abi, context.options.guards
	local calls: CallContext.Calls = {}
	if abi.guards and guards then
		calls[abi.guards] = function(args, _, store)
			return guards.control(args, store)
		end
	end
	if abi.control then
		calls[abi.control] = arm(context)
	end
	local fault = context.options.fault
	if fault then
		calls[FAULT] = function(args)
			fault(args[1], args[2])
			return 0
		end
	end
	return calls
end

return ControlCalls
