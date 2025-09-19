--!strict
local Int32 = require("./Int32")

export type Handler = (regs: { [number]: number }, mem: buffer) -> boolean

export type SyscallOptions = {
	stdout: (text: string) -> (),
	onExit: (code: number) -> (),
	bridge: { [number]: Handler }?,
}

local EBADF = 9

local Syscalls = {}

local function linuxRiscv(options: SyscallOptions): { [number]: Handler }
	return {
		[64] = function(regs, mem)
			local fd, ptr, len = regs[10], regs[11], regs[12]
			if fd ~= 1 and fd ~= 2 then
				regs[10] = -EBADF % 4294967296
				return true
			end
			options.stdout(buffer.readstring(mem, ptr, len))
			regs[10] = len
			return true
		end,
		[93] = function(regs)
			options.onExit(Int32.signed(regs[10]))
			return false
		end,
	}
end

function Syscalls.dispatcher(
	arch: string,
	regs: { [number]: number },
	mem: buffer,
	options: SyscallOptions
): () -> boolean
	assert(arch == "riscv32", `lasm: unsupported arch {arch}`)
	local linux = linuxRiscv(options)
	local bridge = options.bridge or {}
	return function()
		local number = regs[17]
		local handler: Handler? = linux[number] or bridge[number]
		if not handler then
			error(`lasm: unknown syscall {number}`, 0)
		end
		return handler(regs, mem)
	end
end

return Syscalls
