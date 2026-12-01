--!strict
local CallContext = require("./CallContext")
local Errno = require("../Errno")
local Pages = require("../Pages")
local Rights = require("../Rights")

local PAGE = 4096
-- PROT_WRITE and PROT_MTE.
local WRITE, TAGGED = 2, 0x20
-- MAP_SHARED or MAP_PRIVATE, and MAP_ANONYMOUS.
local KIND, ANONYMOUS = 3, 0x20

local MemoryCalls = {}

local function right(prot: number): Rights.Right?
	return if bit32.btest(prot, WRITE) then nil elseif prot % 8 == 0 then "none" else "read"
end

function MemoryCalls.new(context: CallContext.Context): CallContext.Calls
	local abi, options, huge = context.abi, context.options, context.huge
	local tags, rights, guards = options.tags, options.rights, options.guards
	local calls: CallContext.Calls = {}
	local pages = options.pages

	local function memory(mem: buffer): Pages.Pages
		local made = pages.made
			or Pages.new(mem, options.free or 0, options.stack or function()
				return buffer.len(mem)
			end, rights)
		pages.made = made
		return made
	end

	calls[abi.protect] = function(args, mem)
		local addr, size, prot = args[1], math.ceil(args[2] / PAGE) * PAGE, args[3]
		if addr % PAGE ~= 0 then
			return Errno.EINVAL
		elseif rights and size > 0 then
			for page = addr, math.min(addr + size, buffer.len(mem)) - 1, PAGE do
				if rights.get(page) == "gone" then
					return Errno.ENOMEM
				end
			end
			rights.set(addr, size, right(prot))
		end
		if options.protect then
			options.protect(addr, args[2], bit32.btest(prot, WRITE))
		end
		if tags then
			tags.map(addr, args[2], bit32.btest(prot, TAGGED), false)
		end
		return 0
	end

	calls[abi.brk] = function(args, mem)
		return memory(mem).brk(if huge(1) then 0 else args[1])
	end

	calls[abi.map] = function(args, mem)
		local size, prot, flags = args[2], args[3], args[4]
		if not bit32.btest(flags, KIND) then
			return Errno.EINVAL
		elseif not bit32.btest(flags, ANONYMOUS) then
			return Errno.EBADF
		elseif huge(2) then
			return Errno.ENOMEM
		end
		local addr = memory(mem).map(if huge(1) then 0 else args[1], size, flags, right(prot))
		if addr < 0 then
			return addr
		end
		if guards then
			guards.release(addr, size)
		end
		if tags then
			tags.map(addr, size, bit32.btest(prot, TAGGED), true)
		end
		return addr
	end

	calls[abi.unmap] = function(args, mem)
		if huge(2) then
			return Errno.EINVAL
		end
		local result = memory(mem).unmap(args[1], args[2])
		if guards and result == 0 then
			guards.release(args[1], args[2])
		end
		return result
	end

	calls[abi.remap] = function(args, mem)
		if huge(3) then
			return Errno.ENOMEM
		end
		return memory(mem).remap(args[1], args[2], args[3], args[4], args[5])
	end

	if abi.shadow and guards then
		calls[abi.shadow] = function(args, mem)
			if args[1] % PAGE ~= 0 or args[2] == 0 then
				return Errno.EINVAL
			end
			return guards.map(args[2], args[3], function(size)
				return memory(mem).map(args[1], size, 0)
			end)
		end
	end
	return calls
end

return MemoryCalls
