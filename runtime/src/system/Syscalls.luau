--!strict
local CallContext = require("./calls/CallContext")
local ControlCalls = require("./calls/ControlCalls")
local Errno = require("./Errno")
local FileCalls = require("./calls/FileCalls")
local Int32 = require("../math/Int32")
local MemoryCalls = require("./calls/MemoryCalls")
local OrderCalls = require("./calls/OrderCalls")
local ProcessCalls = require("./calls/ProcessCalls")
local SyscallAbis = require("./calls/SyscallAbis")
local ThreadCalls = require("./calls/ThreadCalls")

export type Handler = CallContext.Handler
export type SyscallOptions = CallContext.SyscallOptions

local TWO_32 = 4294967296
-- CLOCK_REALTIME, CLOCK_REALTIME_COARSE and CLOCK_TAI, and the last clock there is.
local DATES, LAST_CLOCK = { [0] = true, [5] = true, [11] = true }, 11
-- CLOCK_THREAD_CPUTIME_ID, which no thread can wait for.
local OWN_THREAD = 3

local Syscalls = {}

local function rest(
	context: CallContext.Context,
	fd: number,
	mem: buffer,
	addr: number,
	size: number,
	done: number
): number
	-- A pipe takes the rest when it has room.
	local files, processes = context.options.files, context.options.processes
	return processes.wait(context.options.threads, function()
		local some = files.write(fd, mem, addr + done, size - done)
		if some and some < 0 then
			return if done > 0 then done else some
		elseif some then
			processes.moved()
			done += some
		end
		return if done == size then size else nil
	end)
end

local function writes(context: CallContext.Context): CallContext.Call
	local abi, regs, options = context.abi, context.regs, context.options
	local tags, rights, files = options.tags, options.rights, options.files
	return function(args, mem)
		local fd, addr, size = args[1], args[2], args[3]
		if rights and rights.stops(addr, size, false) then
			return Errno.EFAULT
		end
		local high = if abi.from then regs[abi.from] else 0
		local reaches = if tags then tags.reaches(addr, high, size) else high == 0
		if not reaches then
			return Errno.EFAULT
		end
		local done = files.write(fd, mem, addr, size)
		if not done or done > 0 and done < size then
			done = rest(context, fd, mem, addr, size, done or 0)
		end
		return done :: number
	end
end

local function clocks(context: CallContext.Context, began: number): CallContext.Calls
	local calls: CallContext.Calls = {}
	for number, size in context.abi.clocks do
		calls[number] = function(args, mem, store)
			local which = args[1]
			if which > LAST_CLOCK then
				return Errno.EINVAL
			end
			local now = context.options.clock()
			local seconds = math.floor(now)
			local at, half = store(args[2], size), size // 2
			buffer.fill(mem, at, 0, size)
			buffer.writeu32(mem, at, seconds + if DATES[which] then began else 0)
			buffer.writeu32(mem, at + half, math.floor((now - seconds) * 1e9))
			return 0
		end
	end
	return calls
end

local function sleeps(context: CallContext.Context, began: number): CallContext.Calls
	local options = context.options
	local calls: CallContext.Calls = {}
	for number, form in context.abi.sleeps do
		local size, from = form.size, form.from
		calls[number] = function(args, mem)
			local which, flags = 1, 0
			if from == 3 then
				which, flags = args[1], args[2]
			end
			if which > LAST_CLOCK or which == OWN_THREAD then
				return Errno.EINVAL
			end
			local seconds, nanoseconds = context.moment(mem, from, 0, size)
			if not seconds then
				return Errno.EFAULT
			elseif seconds < 0 or nanoseconds >= 1e9 then
				return Errno.EINVAL
			end
			local wanted = seconds + nanoseconds / 1e9
			if flags % 2 == 0 then
				wanted += options.clock()
			elseif DATES[which] then
				wanted -= began
			end
			return options.threads.sleep(wanted)
		end
	end
	return calls
end

local function random(args: { number }, mem: buffer, store: (number, number) -> number): number
	local size, flags = args[2], args[3]
	if flags > 7 then
		return Errno.EINVAL
	end
	local at = store(args[1], size)
	for i = at, at + size - 1 do
		buffer.writeu8(mem, i, math.random(0, 255))
	end
	return size
end

local function linux(context: CallContext.Context): { [number]: Handler }
	local abi, options = context.abi, context.options
	local handlers: { [number]: Handler } = {}
	for _, calls in
		{
			{ [abi.write] = writes(context), [abi.random] = random },
			clocks(context, options.began),
			sleeps(context, options.began),
			ThreadCalls.new(context),
			ProcessCalls.new(context),
			ControlCalls.new(context),
			FileCalls.new(context),
			MemoryCalls.new(context),
			OrderCalls.new(context),
		}
	do
		for number, call in calls do
			handlers[number] = function(args, mem, store)
				return true, call(args, mem, store)
			end
		end
	end
	for number, handler in ThreadCalls.ending(handlers) do
		handlers[number] = handler
	end
	for _, number in abi.exits do
		handlers[number] = function(args)
			options.onExit(Int32.signed(args[1]))
			return false, nil
		end
	end
	if abi.nothing then
		handlers[abi.nothing] = function()
			return true, 0
		end
	end
	return handlers
end

function Syscalls.dispatcher(
	arch: string,
	regs: { [number]: number },
	mem: buffer,
	options: SyscallOptions
): () -> boolean
	local abi = SyscallAbis[arch]
	assert(abi, `lasm: unsupported arch {arch}`)
	local handlers = linux(CallContext.new(abi, regs, options))
	local bridge = options.bridge or {}
	local args = table.create(6, 0)
	local log = options.log
	return function()
		local number = regs[abi.number]
		if abi.resultHigh and regs[abi.number + 1] ~= 0 then
			error(`lasm: unknown syscall {number + regs[abi.number + 1] * TWO_32}`, 0)
		end
		local handler: Handler? = handlers[number] or bridge[number]
		for i, slot in abi.args do
			args[i] = regs[slot]
		end
		if not handler then
			if log then
				log(number, args, nil, false)
			end
			error(`lasm: unknown syscall {number}`, 0)
		end
		local keepGoing, result = handler(args, mem, options.store)
		if result then
			result %= TWO_32
		end
		if log then
			log(number, args, result, true)
		end
		if result then
			regs[abi.result] = result
			if abi.resultHigh then
				regs[abi.resultHigh] = if result >= 0x80000000 then 0xFFFFFFFF else 0
			end
		end
		return keepGoing
	end
end

return Syscalls
