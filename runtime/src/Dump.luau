--!strict
-- Crash text for people: what happened, where, and how to learn more. See docs/dumps.md.

export type Trap = {
	kind: "outOfBounds"
		| "belowData"
		| "readOnly"
		| "badJump"
		| "divide"
		| "float"
		| "syscall"
		| "turns"
		| "other",
	addr: number?,
	size: number?,
	store: boolean?,
	number: number?,
	message: string,
}

type Debug = {
	file: string,
	lines: { [number]: { number } },
	text: { [number]: string }?,
	labels: { [number]: string },
}

type Program = { arch: "riscv32" | "x86_64", debug: Debug? }

local ARCH: { [string]: string } = { riscv32 = "riscv32", x86_64 = "x86-64" }

local function hex(n: number): string
	return string.format("0x%08x", n)
end

local function noun(size: number?): string
	if size == 1 then
		return "byte"
	elseif size == 4 then
		return "word"
	end
	return `{size or 0}-byte value`
end

local function verb(trap: Trap): string
	if trap.store == true then
		return "written"
	elseif trap.store == false then
		return "read"
	end
	return "accessed"
end

local function happened(trap: Trap, memorySize: number): string
	local kind = trap.kind
	if kind == "outOfBounds" then
		return `A {noun(trap.size)} was {verb(trap)} outside memory, at {hex(trap.addr or 0)} (memory ends at {hex(
			memorySize
		)}).`
	elseif kind == "belowData" then
		return `A {noun(trap.size)} was {verb(trap)} below the start of data, at {hex(
			trap.addr or 0
		)}.`
	elseif kind == "readOnly" then
		return `A {noun(trap.size)} was written to read-only data, at {hex(trap.addr or 0)}.`
	elseif kind == "badJump" then
		return `The program jumped to {hex(trap.addr or 0)}, which isn't code.`
	elseif kind == "divide" then
		return "Divided by zero, or the result didn't fit."
	elseif kind == "float" then
		return "A floating-point exception the program unmasked happened."
	elseif kind == "syscall" then
		return `The program made system call {trap.number or 0}, which lasm doesn't have.`
	elseif kind == "turns" then
		return `Stopped after {trap.number or 0} blocks (maxTurns).`
	end
	local message = string.gsub(trap.message, "^lasm: ", "")
	return `The program raised an error: {message}`
end

-- The nearest label at or before the block, or nil if none.
local function label(debug: Debug, block: number): string?
	local best, name = -1, nil
	for at, text in debug.labels do
		if at <= block and at > best then
			best, name = at, text
		end
	end
	return name
end

local function span(first: number, last: number): string
	if first == last then
		return `line {first}`
	end
	return `lines {first}–{last}`
end

local Dump = {}

--- The location to add to a short error: `fib.s:32-35, print_u64`, or nil without a debug table.
function Dump.where(program: Program, block: number): string?
	local debug = program.debug
	if not debug then
		return nil
	end
	local range = debug.lines[block]
	local name = label(debug, block)
	local place = if not range or range[1] == 0
		then "built-in prelude"
		elseif range[1] == range[2] then `{debug.file}:{range[1]}`
		else `{debug.file}:{range[1]}-{range[2]}`
	return if name then `{place}, {name}` else place
end

--- The full crash text for a trap in `block`.
function Dump.crash(
	program: Program,
	block: number,
	trap: Trap,
	_state: any,
	memorySize: number
): string
	local debug = program.debug
	local out = {}
	local function add(line: string)
		table.insert(out, line)
	end
	add(
		`✕ {if debug then debug.file else "program"} crashed  {ARCH[program.arch] or program.arch}`
	)
	add("")
	add("What happened")
	add(`  {happened(trap, memorySize)}`)
	if debug then
		local range = debug.lines[block]
		local name = label(debug, block)
		add("")
		add("Where")
		if not range or range[1] == 0 then
			add(
				if name then `  in {name}, in the built-in prelude` else "  in the built-in prelude"
			)
		else
			local first, last = range[1], range[2]
			add(`  somewhere in {span(first, last)}{if name then `, in {name}` else ""}`)
			local text = debug.text
			if text then
				local width = #tostring(last)
				local shown = false
				for line = first, last do
					local source = text[line]
					if source then
						if not shown then
							add("")
							shown = true
						end
						add(`  {string.rep(" ", 3 + width - #tostring(line))}{line} │ {source}`)
					end
				end
			end
		end
	end
	add("")
	add("For the exact line, the cause and the calls, run again with --debug.")
	add("")
	return table.concat(out, "\n")
end

return Dump
