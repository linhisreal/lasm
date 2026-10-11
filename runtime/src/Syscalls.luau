--!strict
local Int32 = require("./Int32")
local Pages = require("./Pages")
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
	-- The bytes of an SVE vector, on AArch64.
	vector: number?,
	-- Where memory the program doesn't use starts, and where its stack has come down to.
	free: number?,
	stack: (() -> number)?,
	-- Seconds since the program started.
	clock: () -> number,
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
	brk: number,
	map: number,
	unmap: number,
	remap: number,
	protect: number,
	control: number?,
	-- clock_gettime by its number, and the bytes of the time it writes.
	clocks: { [number]: number },
	-- cacheflush, and x86-64's arch_prctl once its generated code has done the work.
	nothing: number?,
}

local EBADF, ENOMEM, EFAULT, EINVAL = 9, 12, 14, 22
-- PROT_WRITE.
local WRITE = 2
-- PROT_MTE.
local TAGGED = 0x20
-- PR_SET_TAGGED_ADDR_CTRL and PR_GET_TAGGED_ADDR_CTRL.
local SET_TAGS, GET_TAGS = 55, 56
-- PR_SVE_SET_VL and PR_SVE_GET_VL, then SME's.
local SVE_SET, SVE_GET, SME_SET, SME_GET = 50, 51, 63, 64
-- The longest vector that may be asked for.
local LONGEST = 8192
-- PR_SVE_VL_INHERIT and PR_SVE_SET_VL_ONEXEC.
local INHERIT, ON_EXEC = 0x20000, 0x40000
-- CLOCK_REALTIME, CLOCK_REALTIME_COARSE and CLOCK_TAI, and the last clock there is.
local DATES, LAST_CLOCK = { [0] = true, [5] = true, [11] = true }, 11
-- MAP_SHARED or MAP_PRIVATE, and MAP_ANONYMOUS.
local KIND, ANONYMOUS = 3, 0x20

local ABIS: { [string]: Abi } = {
	riscv32 = {
		number = 17,
		args = { 10, 11, 12, 13, 14, 15 },
		result = 10,
		write = 64,
		exits = { 93 },
		brk = 214,
		map = 222,
		unmap = 215,
		remap = 216,
		protect = 226,
		clocks = { [403] = 16 },
	},
	x86_64 = {
		number = 0,
		args = { 14, 12, 4, 20, 16, 18 },
		result = 0,
		resultHigh = 1,
		write = 1,
		exits = { 60, 231 },
		brk = 12,
		map = 9,
		unmap = 11,
		remap = 25,
		protect = 10,
		clocks = { [228] = 16 },
		nothing = 0xFFE,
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
		brk = 214,
		map = 222,
		unmap = 215,
		remap = 216,
		protect = 226,
		control = 167,
		clocks = { [113] = 16 },
	},
	-- A32 Linux has its own numbers, in r7, with r0 to r5 the arguments.
	arm = {
		number = 14,
		args = { 0, 2, 4, 6, 8, 10 },
		result = 0,
		write = 4,
		exits = { 1, 248 },
		brk = 45,
		map = 192,
		unmap = 91,
		remap = 163,
		protect = 125,
		clocks = { [263] = 8, [403] = 16 },
		nothing = 0xF0002,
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
	if abi.nothing then
		handlers[abi.nothing] = function()
			return true, 0
		end
	end
	handlers[abi.protect] = function(args)
		if options.protect then
			options.protect(args[1], args[2], bit32.btest(args[3], WRITE))
		end
		if tags then
			tags.map(args[1], args[2], bit32.btest(args[3], TAGGED), false)
		end
		return true, 0
	end
	local pages: Pages.Pages? = nil
	local function memory(mem: buffer): Pages.Pages
		local made = pages
			or Pages.new(mem, options.free or 0, options.stack or function()
				return buffer.len(mem)
			end)
		pages = made
		return made
	end
	-- Whether argument `i` is 4 GiB or more, which is more than there is.
	local function huge(i: number): boolean
		return abi.resultHigh ~= nil and regs[abi.args[i] + 1] ~= 0
	end
	handlers[abi.brk] = function(args, mem)
		return true, memory(mem).brk(if huge(1) then 0 else args[1])
	end
	handlers[abi.map] = function(args, mem)
		local size, flags = args[2], args[4]
		if not bit32.btest(flags, KIND) then
			return true, -EINVAL % 4294967296
		elseif not bit32.btest(flags, ANONYMOUS) then
			return true, -EBADF % 4294967296
		elseif huge(2) then
			return true, -ENOMEM % 4294967296
		end
		local addr = memory(mem).map(if huge(1) then 0 else args[1], size, flags)
		if tags and addr < buffer.len(mem) then
			tags.map(addr, size, bit32.btest(args[3], TAGGED), true)
		end
		return true, addr
	end
	handlers[abi.unmap] = function(args, mem)
		if huge(2) then
			return true, -EINVAL % 4294967296
		end
		return true, memory(mem).unmap(args[1], args[2])
	end
	handlers[abi.remap] = function(args, mem)
		if huge(3) then
			return true, -ENOMEM % 4294967296
		end
		return true, memory(mem).remap(args[1], args[2], args[3], args[4])
	end
	local began = os.time()
	for number, size in abi.clocks do
		handlers[number] = function(args, mem, store)
			local which = args[1]
			if which > LAST_CLOCK then
				return true, -EINVAL % 4294967296
			end
			local now = options.clock()
			local seconds = math.floor(now)
			local at, half = store(args[2], size), size // 2
			buffer.fill(mem, at, 0, size)
			buffer.writeu32(mem, at, seconds + if DATES[which] then began else 0)
			buffer.writeu32(mem, at + half, math.floor((now - seconds) * 1e9))
			return true, 0
		end
	end
	if abi.control then
		local inherits = { [SVE_GET] = 0, [SME_GET] = 0 }
		local function lengthen(get: number, flags: number, high: number): number
			local vector = options.vector or 16
			local asked = flags % 65536
			local unknown = bit32.band(flags - asked, bit32.bnot(INHERIT + ON_EXEC)) ~= 0
			if high ~= 0 or unknown or asked == 0 or asked > LONGEST or asked % 16 ~= 0 then
				return -EINVAL % 4294967296
			elseif asked < vector and bit32.band(flags, ON_EXEC) == 0 then
				local text = "lasm: prctl asks for %d-bit vectors, but the program was built with"
				error(string.format(text .. " --vector-bits %d", asked * 8, vector * 8), 0)
			end
			inherits[get] = bit32.band(flags, INHERIT)
			return math.min(asked, vector) + inherits[get]
		end
		handlers[abi.control] = function(args: { number }): (boolean, number?)
			local option = args[1]
			if option == SVE_GET or option == SME_GET then
				return true, (options.vector or 16) + inherits[option]
			elseif option == SVE_SET or option == SME_SET then
				local get = if option == SVE_SET then SVE_GET else SME_GET
				return true, lengthen(get, args[2], regs[abi.args[2] + 1])
			elseif tags and option == SET_TAGS then
				tags.control(args[2])
				return true, 0
			elseif tags and option == GET_TAGS then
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
