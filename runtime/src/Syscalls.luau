--!strict
local Int32 = require("./Int32")
local Tags = require("./Tags")

--- A syscall implementation. `args` holds the six argument registers as 32-bit values; only
--- the ones the syscall takes are current, since RISC-V programs sync just those.
--- `store(addr, size)` checks that the program may write there and returns `addr`. Returns
--- whether the program keeps running, and the result to write back (nil leaves it).
export type Handler = (
	args: { number },
	mem: buffer,
	store: (addr: number, size: number) -> number
) -> (boolean, number?)

export type SyscallOptions = {
	stdout: (text: string) -> (),
	onExit: (code: number) -> (),
	bridge: { [number]: Handler }?,
	store: (addr: number, size: number) -> number,
	-- Called when the program sets whether it may write to a part of its memory.
	protect: ((addr: number, size: number, write: boolean) -> ())?,
	-- Memory tags, in a program that uses them.
	tags: Tags.Tags?,
	-- Where memory the program doesn't use starts, and where its stack has come down to.
	free: number?,
	stack: (() -> number)?,
	-- Called after each call with its number, argument words, result and whether lasm has it.
	log: ((number: number, args: { number }, result: number?, handled: boolean) -> ())?,
}

type Abi = {
	number: number,
	args: { number },
	-- The upper word of the address `write` takes, where addresses are 64-bit and may carry a tag.
	from: number?,
	result: number,
	resultHigh: number?,
	write: number,
	exits: { number },
	map: number?,
	protect: number?,
	control: number?,
	-- munmap and cacheflush, which have nothing to do here.
	nothing: { number }?,
}

local EBADF, ENOMEM, EFAULT, EINVAL = 9, 12, 14, 22
local PAGE = 4096
-- PROT_WRITE.
local WRITE = 2
-- PROT_MTE.
local TAGGED = 0x20
-- PR_SET_TAGGED_ADDR_CTRL and PR_GET_TAGGED_ADDR_CTRL.
local SET_TAGS, GET_TAGS = 55, 56
-- What mmap leaves for the stack to grow into.
local STACK = 0x10000

local ABIS: { [string]: Abi } = {
	riscv32 = {
		number = 17,
		args = { 10, 11, 12, 13, 14, 15 },
		result = 10,
		write = 64,
		exits = { 93 },
	},
	x86_64 = {
		number = 0,
		args = { 14, 12, 4, 20, 16, 18 },
		result = 0,
		resultHigh = 1,
		write = 1,
		exits = { 60, 231 },
	},
	-- AArch64 Linux uses the generic numbers, as RISC-V does: x8 holds it, x0 to x5 the arguments.
	aarch64 = {
		number = 16,
		args = { 0, 2, 4, 6, 8, 10 },
		from = 3,
		result = 0,
		resultHigh = 1,
		write = 64,
		exits = { 93, 94 },
		map = 222,
		protect = 226,
		control = 167,
		nothing = { 215 },
	},
	-- A32 Linux has its own numbers, in r7, with r0 to r5 the arguments.
	arm = {
		number = 14,
		args = { 0, 2, 4, 6, 8, 10 },
		result = 0,
		write = 4,
		exits = { 1, 248 },
		map = 192,
		protect = 125,
		nothing = { 91, 0xF0002 },
	},
}

local Syscalls = {}

local function linux(
	abi: Abi,
	regs: { [number]: number },
	options: SyscallOptions
): { [number]: Handler }
	local tags = options.tags
	local function readable(addr: number, size: number): boolean
		local high = if abi.from then regs[abi.from] else 0
		if tags then
			return tags.reaches(addr, high, size)
		end
		return high == 0
	end
	local handlers: { [number]: Handler } = {
		[abi.write] = function(args, mem)
			local fd, ptr, len = args[1], args[2], args[3]
			if fd ~= 1 and fd ~= 2 then
				return true, -EBADF % 4294967296
			elseif not readable(ptr, len) then
				return true, -EFAULT % 4294967296
			end
			options.stdout(buffer.readstring(mem, ptr, len))
			return true, len
		end,
	}
	for _, number in abi.exits do
		handlers[number] = function(args)
			options.onExit(Int32.signed(args[1]))
			return false, nil
		end
	end
	for _, number in abi.nothing or {} do
		handlers[number] = function()
			return true, 0
		end
	end
	if abi.protect then
		handlers[abi.protect] = function(args)
			if options.protect then
				options.protect(args[1], args[2], bit32.btest(args[3], WRITE))
			end
			if tags then
				tags.map(args[1], args[2], bit32.btest(args[3], TAGGED), false)
			end
			return true, 0
		end
	end
	if abi.map then
		local free = math.ceil((options.free or 0) / PAGE) * PAGE
		-- Only anonymous memory, wherever there is some; it isn't used again after munmap.
		handlers[abi.map] = function(args, mem)
			local size, flags = math.ceil(args[2] / PAGE) * PAGE, args[4]
			if size == 0 or bit32.band(flags, 0x10) ~= 0 then
				return true, -EINVAL % 4294967296
			elseif bit32.band(flags, 0x20) == 0 then
				return true, -EBADF % 4294967296
			end
			local stack = if options.stack then options.stack() else buffer.len(mem)
			if free + size > math.min(stack, buffer.len(mem)) - STACK then
				return true, -ENOMEM % 4294967296
			end
			free += size
			if tags then
				tags.map(free - size, size, bit32.btest(args[3], TAGGED), true)
			end
			return true, free - size
		end
	end
	if abi.control and tags then
		handlers[abi.control] = function(args: { number }): (boolean, number?)
			if args[1] == SET_TAGS then
				tags.control(args[2])
				return true, 0
			elseif args[1] == GET_TAGS then
				return true, tags.control()
			end
			return true, -EINVAL % 4294967296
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
	local abi = ABIS[arch]
	assert(abi, `lasm: unsupported arch {arch}`)
	local handlers = linux(abi, regs, options)
	local bridge = options.bridge or {}
	local args = table.create(6, 0)
	local log = options.log
	return function()
		local number = regs[abi.number]
		if abi.resultHigh and regs[abi.number + 1] ~= 0 then
			error(`lasm: unknown syscall {number + regs[abi.number + 1] * 4294967296}`, 0)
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
