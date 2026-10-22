--!strict
local DumpCalls = require("./DumpCalls")
local DumpCause = require("./DumpCause")
local DumpProgram = require("./DumpProgram")
local DumpRegisters = require("./DumpRegisters")
local DumpText = require("./DumpText")
local DumpTrace = require("./DumpTrace")

export type Debug = DumpProgram.Debug
export type Kind = DumpProgram.Kind
export type State = DumpProgram.State
export type Trap = DumpProgram.Trap
export type Call = DumpProgram.Call
type Program = DumpProgram.Program
type Tint = DumpText.Tint

local Dump = {}

local function span(first: number, last: number): string
	if first == last then
		return `line {first}`
	end
	return `lines {first}–{last}`
end

function Dump.where(program: Program, block: number, pos: number?): string?
	-- A debug build passes `pos`, the running instruction, for the exact line.
	local debug = program.debug
	if not debug then
		return nil
	end
	if DumpProgram.isWritten(program, block) then
		return `code the program wrote, at {DumpText.hex(block)}`
	end
	local range = debug.lines[block]
	local name = DumpProgram.label(debug, block)
	local line = pos and debug.source and debug.source[pos]
	local place = if line and line > 0
		then `{debug.file}:{line}`
		elseif line == 0 or not range or range[1] == 0 then "built-in prelude"
		elseif range[1] == range[2] then `{debug.file}:{range[1]}`
		else `{debug.file}:{range[1]}-{range[2]}`
	return if name then `{place}, {name}` else place
end

Dump.owner = DumpProgram.owner

Dump.syscall = DumpCalls.line

function Dump.exit(
	program: Program,
	result: { exitCode: number, turns: number, yields: number, written: number },
	from: number?
): string
	local debug = program.debug
	local where = ""
	if debug and from then
		local name = DumpProgram.label(debug, from)
		local range = debug.lines[from]
		if range and range[2] > 0 then
			where = `, ended in {name or "code"} on line {range[2]}`
		elseif name then
			where = `, ended in {name}, in the built-in prelude`
		end
	end
	local totals = {
		`printed {DumpText.bytes(result.written)}`,
		`ran {DumpText.thousands(result.turns)} {if result.turns == 1 then "block" else "blocks"}`,
	}
	if result.yields > 0 then
		table.insert(
			totals,
			`yielded {DumpText.thousands(result.yields)} {if result.yields == 1
				then "time"
				else "times"}`
		)
	end
	return table.concat({
		`✓ {if debug then debug.file else "program"} finished  {DumpProgram.ARCH[program.arch] or program.arch}`,
		"",
		`  exit code {result.exitCode}{where}`,
		`  {table.concat(totals, " · ")}`,
		"",
	}, "\n")
end

local function userCall(ring: { DumpProgram.Call }): DumpProgram.Call?
	for k = #ring, 1, -1 do
		if not ring[k].returned and ring[k].line > 0 then
			return ring[k]
		end
	end
	return nil
end

local function location(
	program: Program,
	block: number,
	state: State?,
	detailed: boolean,
	add: (string) -> (),
	tint: Tint
)
	local debug = program.debug :: Debug
	local range = debug.lines[block]
	local name = DumpProgram.label(debug, block)
	local pos = state and state.pos
	local line = detailed and pos and debug.source and debug.source[pos]
	local within = if name then `, in {name}` else ""
	if DumpProgram.isWritten(program, block) then
		add(`  --> code the program wrote, at {DumpText.hex(block)}`)
	elseif line == 0 or not range or range[1] == 0 then
		local caller = if detailed then userCall((state :: State).ring) else nil
		local from = if caller then `, called from line {caller.line}, in {caller.caller}` else ""
		add(`  --> {name or "?"} (prelude){from}`)
		if caller then
			DumpTrace.source(debug, add, caller.line - 1, caller.line + 1, caller.line, tint)
		end
	elseif line then
		add(`  --> line {line}{within}`)
		DumpTrace.source(debug, add, line - 1, line + 1, line, tint)
	else
		add(`  --> {span(range[1], range[2])}{within}`)
		DumpTrace.source(debug, add, range[1], range[2], nil, tint)
	end
end

function Dump.crash(
	program: Program,
	block: number,
	trap: Trap,
	state: State?,
	memorySize: number,
	color: boolean?
): string
	local tint: Tint = function(code: string, text: string): string
		return if color then `{code}{text}{DumpText.RESET}` else text
	end
	local debug = program.debug
	local out = {}
	local function add(line: string)
		table.insert(out, line)
	end

	local detailed = debug ~= nil and state ~= nil and debug.build == "debug"
	local build = if detailed then " · debug build" else ""
	add(
		`✕ {if debug then debug.file else "program"} crashed  {DumpProgram.ARCH[program.arch] or program.arch}{build}`
	)
	local because = if detailed
		then DumpCause.why(program, trap, state :: State, memorySize, tint)
		else nil
	local fix = DumpCause.hint(program, trap, state, memorySize)
	add("")
	add(`error: {DumpCause.happened(trap, program, memorySize)}`)
	if fix and because then
		table.insert(because, "")
		table.insert(because, `  hint: {fix}`)
	elseif fix then
		because = { `  hint: {fix}` }
	end
	if debug then
		location(program, block, state, detailed, add, tint)
	end

	local function section(title: string?, lines: { string }?)
		if lines and #lines > 0 then
			add("")
			if title then
				add(title)
			end
			for _, line in lines do
				add(line)
			end
		end
	end

	if detailed then
		local s = state :: State
		local d = debug :: Debug
		section("cause", because)
		section("backtrace", DumpTrace.path(d, block, s, tint))
		local hot = {}
		for _, line in because or {} do
			for word in string.gmatch(line, "[%w_]+") do
				hot[word] = true
			end
		end
		local ints, floats = DumpRegisters.nonzero(program, s, block, tint, hot)
		section("registers (nonzero)", ints)
		section("float registers", floats)
		section("stack", DumpRegisters.stack(program, s, memorySize, tint))
	else
		section(nil, because)
		add("")
		add("note: build with --debug for the exact line, cause and backtrace")
	end
	add("")
	local text = table.concat(out, "\n")
	return if color then Dump.paint(text) else text
end

function Dump.paint(text: string): string
	-- The colors are those `lasm build` gives build errors.
	local out = {}
	for i, line in string.split(text, "\n") do
		if i == 1 then
			local head, rest = string.match(line, "^(.-)(  .*)$")
			line = if head
				then `{DumpText.BOLD_RED}{head}{DumpText.RESET}{DumpText.DIM}{rest}{DumpText.RESET}`
				else line
		elseif string.find(line, "^error:") then
			line = `{DumpText.BOLD_RED}error:{DumpText.RESET}{string.sub(line, 7)}`
		elseif string.find(line, "^note:") then
			line = `{DumpText.DIM}{line}{DumpText.RESET}`
		elseif line ~= "" and string.sub(line, 1, 1) ~= " " then
			line = `{DumpText.BOLD}{line}{DumpText.RESET}`
		else
			line = string.gsub(line, "^  %-%->", `  {DumpText.DIM}-->{DumpText.RESET}`)
			line = string.gsub(line, "^  hint:", `  {DumpText.YELLOW}hint:{DumpText.RESET}`)
		end
		table.insert(out, line)
	end
	return table.concat(out, "\n")
end

return Dump
