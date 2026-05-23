--!strict
local Int32 = require("./Int32")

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
	-- Called after each call with its number, argument words, result and whether lasm has it.
	log: ((number: number, args: { number }, result: number?, handled: boolean) -> ())?,
}

type Abi = {
	number: number,
	args: { number },
	result: number,
	resultHigh: number?,
	write: number,
	exits: { number },
}

local EBADF = 9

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
		result = 0,
		resultHigh = 1,
		write = 64,
		exits = { 93, 94 },
	},
	-- A32 Linux has its own numbers, in r7, with r0 to r5 the arguments.
	arm = {
		number = 14,
		args = { 0, 2, 4, 6, 8, 10 },
		result = 0,
		write = 4,
		exits = { 1, 248 },
	},
}

local Syscalls = {}

local function linux(abi: Abi, options: SyscallOptions): { [number]: Handler }
	local handlers: { [number]: Handler } = {
		[abi.write] = function(args, mem)
			local fd, ptr, len = args[1], args[2], args[3]
			if fd ~= 1 and fd ~= 2 then
				return true, -EBADF % 4294967296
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
	local handlers = linux(abi, options)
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
