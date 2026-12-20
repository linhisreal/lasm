--!strict

export type Kind =
	"outOfBounds"
	| "belowData"
	| "readOnly"
	| "unmapped"
	| "noAccess"
	| "protected"
	| "badJump"
	| "divide"
	| "float"
	| "syscall"
	| "turns"
	| "other"

export type Trap = {
	kind: Kind,
	addr: number?,
	size: number?,
	store: boolean?,
	number: number?,
	-- A divide error's operands in hex, from its message.
	dividend: string?,
	divisor: string?,
	signed: boolean?,
	bits: number?,
	-- As IE DE ZE OE UE PE.
	exceptions: { string }?,
	message: string,
}

export type Access = { base: number?, index: number?, scale: number?, offset: number, set: number? }

export type Debug = {
	file: string,
	lines: { [number]: { number } },
	text: { [number]: string }?,
	labels: { [number]: string },
	build: "debug"?,
	source: { [number]: number }?,
	roles: { [number]: string }?,
	names: { [number]: string }?,
	accesses: { [number]: Access }?,
	calls: { [number]: number }?,
	divides: { [number]: { dividend: { number }, divisor: number?, set: number? } }?,
	floats: { [number]: { bits: number, args: { number } } }?,
	dataLabels: { [number]: string }?,
	-- Per block: the instruction, float register and kind ("f64", "f32" or "int") of each write.
	floatViews: { [number]: { { any } } }?,
	-- The slot that holds the flags, and each bit's name from bit 0.
	flags: { any }?,
}

-- `arg` is of the first call and `ret` of the last.
export type Call = {
	label: string,
	caller: string,
	line: number,
	turns: number,
	arg: number,
	ret: number?,
	returned: boolean,
}

-- `cut` says older calls fell out of the ring.
export type State = {
	pos: number?,
	regs: { [number]: number },
	ring: { Call },
	cut: boolean,
	memory: buffer?,
}

export type Program = {
	entry: number,
	rewrites: any?,
	rodata: { base: number, size: number }?,
	arch: "riscv32" | "x86_64" | "aarch64" | "arm",
	dataBase: number,
	data: string,
	bssSize: number,
	debug: Debug?,
}

local DumpProgram = {}

DumpProgram.ARCH = {
	riscv32 = "riscv32",
	x86_64 = "x86-64",
	aarch64 = "aarch64",
	arm = "armv7",
} :: { [string]: string }

-- How many slots from 0 hold two-word general registers, low word first.
DumpProgram.PAIRED = { x86_64 = 32, aarch64 = 64 } :: { [string]: number }

DumpProgram.EXCEPTIONS = {
	IE = { name = "invalid operation", bit = 7 },
	DE = { name = "denormal operand", bit = 8 },
	ZE = { name = "divide by zero", bit = 9 },
	OE = { name = "overflow", bit = 10 },
	UE = { name = "underflow", bit = 11 },
	PE = { name = "inexact result", bit = 12 },
} :: { [string]: { name: string, bit: number } }

-- Memory the program limited itself, by the kind of trap.
DumpProgram.PAGES = {
	unmapped = "memory it gave back",
	noAccess = "memory with PROT_NONE",
	protected = "memory it made read-only",
} :: { [string]: string }

function DumpProgram.dataEnd(program: Program): number
	return program.dataBase + #program.data + program.bssSize
end

function DumpProgram.slotName(debug: Debug?, slot: number): string
	return debug and debug.names and debug.names[slot] or `r{slot}`
end

function DumpProgram.readOnlyPart(program: Program): string
	-- RISC-V has only a shadow stack there.
	return if program.arch == "riscv32" then "the shadow stack" else "read-only data"
end

function DumpProgram.codeIsReadOnly(program: Program): boolean
	-- ARM programs that count bytes from pc have .text in memory.
	local ro, entry = program.rodata, program.entry
	return ro ~= nil and entry >= ro.base and entry < ro.base + ro.size
end

function DumpProgram.isWritten(program: Program, block: number): boolean
	-- Code at run time is below the program's own if that isn't in memory.
	local debug = program.debug
	return debug ~= nil
		and debug.lines[block] == nil
		and block >= program.dataBase
		and block < 0x80000000
end

function DumpProgram.inCode(program: Program, addr: number): boolean
	local before, after = false, false
	for at in if program.debug then program.debug.lines else {} do
		before = before or at <= addr
		after = after or at >= addr
	end
	return before and after
end

local function isLocal(name: string): boolean
	return string.sub(name, 1, 2) == ".L" or string.find(name, "^%d+$") ~= nil
end

function DumpProgram.label(debug: Debug, block: number): (string?, number)
	-- Skips `.L` and numeric labels when another exists.
	local best, name, any, anyName = -1, nil, -1, nil
	for at, text in debug.labels do
		if at <= block then
			if at > any then
				any, anyName = at, text
			end
			if at > best and not isLocal(text) then
				best, name = at, text
			end
		end
	end
	if name then
		return name, best
	end
	return anyName, any
end

function DumpProgram.owner(program: Program, block: number): (string?, number)
	local debug = program.debug
	if not debug then
		return nil, block
	end
	return DumpProgram.label(debug, block)
end

function DumpProgram.callBefore(program: Program, debug: Debug, value: number): number?
	-- Bit 0 is set in Thumb code.
	local back = if program.arch == "arm" then value - value % 2 else value
	for at, after in debug.calls or {} do
		if after == back then
			return at
		end
	end
	return nil
end

function DumpProgram.pointer(program: Program, value: number): string?
	local labels = (program.debug :: Debug).dataLabels
	if not labels or value < program.dataBase or value >= DumpProgram.dataEnd(program) then
		return nil
	end
	local debug = program.debug :: Debug
	if debug.source and debug.source[value] then
		local name, start = DumpProgram.label(debug, value)
		return if name and start < value then `{name}+{value - start}` else name
	end
	local best: number? = nil
	for at in labels do
		if at <= value and (not best or at > best) then
			best = at
		end
	end
	if not best then
		return nil
	end
	local name = labels[best]
	return if value == best then name else `{name}+{value - best}`
end

return DumpProgram
