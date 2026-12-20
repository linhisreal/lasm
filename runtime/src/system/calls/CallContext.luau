--!strict
local Errno = require("../Errno")
local Files = require("../Files")
local Guards = require("../../riscv/Guards")
local Rights = require("../Rights")
local ScalableState = require("../../arm/scalable/ScalableState")
local SyscallAbis = require("./SyscallAbis")
local Tags = require("../../arm/Tags")

-- Only the arguments a syscall takes are current, since RISC-V programs sync just those.
export type Handler = (
	args: { number },
	mem: buffer,
	store: (addr: number, size: number) -> number
) -> (boolean, number?)

export type SyscallOptions = {
	files: Files.Files,
	onExit: (code: number) -> (),
	bridge: { [number]: Handler }?,
	store: (addr: number, size: number) -> number,
	-- Called when the program sets whether it may write to a part of its memory.
	protect: ((addr: number, size: number, write: boolean) -> ())?,
	rights: Rights.Rights?,
	tags: Tags.Tags?,
	guards: Guards.Guards?,
	lengths: ScalableState.Lengths?,
	resizes: boolean?,
	-- Where memory the program doesn't use starts, and where its stack has come down to.
	free: number?,
	stack: (() -> number)?,
	-- Seconds since the program started.
	clock: () -> number,
	-- The last argument is whether lasm has the call.
	log: ((number: number, args: { number }, result: number?, handled: boolean) -> ())?,
}

-- Gives the result, or a negative error number.
export type Call = (
	args: { number },
	mem: buffer,
	store: (addr: number, size: number) -> number
) -> number

export type Calls = { [number]: Call }

export type Context = {
	abi: SyscallAbis.Abi,
	regs: { [number]: number },
	options: SyscallOptions,
	-- The upper word of an argument, or nil where arguments have only one.
	high: (i: number) -> number?,
	-- Whether an argument is 4 GiB or more, which is more memory than there is.
	huge: (i: number) -> boolean,
	-- The text at an address, or nil if it doesn't end within memory.
	text: (mem: buffer, at: number) -> string?,
	named: (mem: buffer, at: number, act: (path: string) -> number) -> number,
}

local CallContext = {}

function CallContext.new(
	abi: SyscallAbis.Abi,
	regs: { [number]: number },
	options: SyscallOptions
): Context
	local rights = options.rights

	local function high(i: number): number?
		return if abi.resultHigh then regs[abi.args[i] + 1] else nil
	end

	local function text(mem: buffer, at: number): string?
		if rights and rights.stops(at, 1, false) then
			return nil
		end
		for last = at, buffer.len(mem) - 1 do
			if buffer.readu8(mem, last) == 0 then
				return buffer.readstring(mem, at, last - at)
			end
		end
		return nil
	end

	return {
		abi = abi,
		regs = regs,
		options = options,
		high = high,
		huge = function(i)
			return (high(i) or 0) ~= 0
		end,
		text = text,
		named = function(mem, at, act)
			local path = text(mem, at)
			return if path then act(path) else Errno.EFAULT
		end,
	}
end

return CallContext
