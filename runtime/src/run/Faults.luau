--!strict
const DumpProgram = require("@lasm/dump/DumpProgram")

type Trap = DumpProgram.Trap

const SIGILL, SIGTRAP, SIGFPE, SIGSEGV = 4, 5, 8, 11
const FLOATS = { DE = 5, IE = 7, ZE = 3, OE = 4, UE = 5, PE = 6 }
const MESSAGES: { { any } } = {
	{ "has tag", SIGSEGV, 9 },
	{ "4 GiB", SIGSEGV, 1 },
	{ "signature", SIGSEGV, 1 },
	{ "software check", SIGSEGV, 10 },
	{ "no shadow stack", SIGSEGV, 1 },
	{ "illegal", SIGILL, 1 },
	{ "`udf", SIGILL, 1 },
	{ "breakpoint", SIGTRAP, 1 },
	{ "ebreak", SIGTRAP, 1 },
	{ "`brk", SIGTRAP, 1 },
	{ "`bkpt", SIGTRAP, 1 },
}
const MEMORY = {
	badJump = 1,
	outOfBounds = 1,
	belowData = 1,
	unmapped = 1,
	readOnly = 2,
	noAccess = 2,
	protected = 2,
}

export function signal(trap: Trap): (number?, number)
	-- The signal and its `si_code` that Linux gives for what stopped the program.
	const memory = MEMORY[trap.kind]
	if memory then
		return SIGSEGV, memory
	elseif trap.kind == "divide" then
		return SIGFPE, 1
	elseif trap.kind == "float" then
		return SIGFPE, FLOATS[(trap.exceptions or {})[1]] or 7
	elseif trap.kind == "other" then
		for _, row in MESSAGES do
			if string.find(trap.message, row[1], 1, true) then
				return row[2], row[3]
			end
		end
	end
	return nil, 0
end
