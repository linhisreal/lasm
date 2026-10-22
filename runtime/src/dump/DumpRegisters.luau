--!strict
local DumpProgram = require("./DumpProgram")
local DumpText = require("./DumpText")

type Debug = DumpProgram.Debug
type Program = DumpProgram.Program
type State = DumpProgram.State
type Tint = DumpText.Tint

-- The first slot past the integer registers; aarch64's NZCV slots in between are skipped, as fused flag readers leave them stale.
local INTS: { [string]: number } = { aarch64 = 64, arm = 64 }

local DumpRegisters = {}

local function words(program: Program, slot: number): number
	if program.arch == "x86_64" then
		return if slot < 32 or (slot >= 260 and slot < 276) then 2 else 4
	elseif program.arch == "aarch64" then
		return if slot < 64 then 2 elseif slot >= 76 then 4 else 1
	elseif program.arch == "arm" then
		return if slot >= 76 then 2 else 1
	end
	return if slot < 32 then 1 else 2
end

local function sorted(map: { [number]: any }): { number }
	local keys = {}
	for key in map do
		table.insert(keys, key)
	end
	table.sort(keys)
	return keys
end

local function f32(word: number): string
	local b = buffer.create(4)
	buffer.writeu32(b, 0, word)
	local value = buffer.readf32(b, 0)
	for digits = 6, 9 do
		local text = string.format(`%.{digits}g`, value)
		buffer.writef32(b, 0, tonumber(text) :: number)
		if buffer.readf32(b, 0) == value then
			return text
		end
	end
	return tostring(value)
end

local function written(debug: Debug, block: number, pos: number?, slot: number): string
	local kind = "f64"
	local views = debug.floatViews
	local entries: { { any } } = if views then views[block] or {} else {}
	for _, entry in entries do
		if entry[2] == slot and (not pos or entry[1] < pos) then
			kind = entry[3]
		end
	end
	return kind
end

local function hexPair(lo: number, hi: number): string
	return if hi == 0 then string.format("0x%x", lo) else string.format("0x%x%08x", hi, lo)
end

local function hexWords(values: { number }): string
	local out = {}
	for _, v in values do
		table.insert(out, string.format("0x%08x", v))
	end
	return table.concat(out, " ")
end

local function floatText(kind: string, values: { number }, count: number): string
	if kind == "int" then
		return hexWords(values)
	elseif kind == "f32" then
		local lanes = {}
		for w = 1, if count == 2 then 1 else count do
			table.insert(lanes, f32(values[w]))
		end
		return table.concat(lanes, " ")
	end
	local exponent = bit32.extract(values[2], 20, 11)
	if exponent == 0 or exponent == 2047 then
		return hexWords(values)
	end
	local b = buffer.create(8)
	buffer.writeu32(b, 0, values[1])
	buffer.writeu32(b, 4, values[2])
	return tostring(buffer.readf64(b, 0))
end

local function flagsLine(flags: { any }, state: State, tint: Tint): string
	local word, shown = state.regs[flags[1]] or 0, {}
	for bit, name in flags[2] do
		local set = bit32.btest(word, bit32.lshift(1, bit - 1))
		table.insert(
			shown,
			if set
				then tint(DumpText.BOLD, string.upper(name))
				else tint(DumpText.DIM, string.lower(name))
		)
	end
	return `  flags  {table.concat(shown, " ")}`
end

function DumpRegisters.nonzero(
	program: Program,
	state: State,
	block: number,
	tint: Tint,
	hot: { [string]: boolean }
): ({ string }, { string })
	local debug = program.debug :: Debug
	local names: { [number]: string } = debug.names or {}
	local roles: { [number]: string } = debug.roles or {}
	local arm = program.arch == "aarch64" or program.arch == "arm"
	local ints: { { string } }, floats: { { string } } = {}, {}
	for _, slot in sorted(names) do
		local count = words(program, slot)
		local values = {}
		local any = false
		for w = 1, count do
			values[w] = state.regs[slot + w - 1] or 0
			any = any or values[w] ~= 0
		end
		-- Fused flag readers leave ARM's NZCV slots stale.
		if not any or (arm and slot >= 64 and slot < 68) then
			continue
		end
		if slot < (INTS[program.arch] or 32) or roles[slot] == "mask" then
			local lo, hi = values[1], values[2] or 0
			local small = if hi == 0 and lo < 1000000 then tostring(lo) else ""
			local target = if hi == 0 then DumpProgram.pointer(program, lo) else nil
			table.insert(ints, { names[slot], hexPair(lo, hi), target or small, roles[slot] or "" })
		else
			local kind = written(debug, block, state.pos, slot)
			table.insert(floats, { names[slot], floatText(kind, values, count) })
		end
	end

	local function name(cell: string): string
		return if hot[cell] then tint(DumpText.BOLD_RED, cell) else cell
	end

	local function value(cell: string): string
		return tint(DumpText.CYAN, cell)
	end

	local rows = DumpText.columns(ints, 2, 3, {
		name,
		value,
		function(cell)
			return if string.find(cell, "^%d+$") then cell else tint(DumpText.GREEN, cell)
		end,
		function(cell)
			return tint(DumpText.DIM, cell)
		end,
	})
	if debug.flags then
		table.insert(rows, flagsLine(debug.flags, state, tint))
	end
	return rows, DumpText.columns(floats, 2, 3, { name, value })
end

type StackRow = { row: { string }, zeros: number }

local function stackRows(
	program: Program,
	mem: buffer,
	name: string,
	at: number,
	memorySize: number
): { StackRow }
	local debug = program.debug :: Debug
	local size = if DumpProgram.PAIRED[program.arch] then 8 else 4
	local rows: { StackRow } = {}
	for k = 0, 7 do
		local addr = at + k * size
		if addr + size > memorySize then
			break
		end
		local lo = buffer.readu32(mem, addr)
		local hi = if size == 8 then buffer.readu32(mem, addr + 4) else 0
		local note = ""
		local call = if hi == 0 then DumpProgram.callBefore(program, debug, lo) else nil
		if call and debug.source then
			local target = DumpProgram.label(debug, lo)
			local line = debug.source[call]
			note = `return to {target or "?"}{if line > 0 then ` after line {line}` else ""}`
		elseif hi == 0 then
			note = DumpProgram.pointer(program, lo) or ""
		end
		local row = { `{name}+{k * size}`, hexPair(lo, hi), note }
		local last = rows[#rows]
		if lo == 0 and hi == 0 and last and last.zeros > 0 then
			last.zeros += 1
		elseif lo == 0 and hi == 0 then
			table.insert(rows, { row = row, zeros = 1 })
		else
			table.insert(rows, { row = row, zeros = 0 })
		end
	end
	return rows
end

function DumpRegisters.stack(
	program: Program,
	state: State,
	memorySize: number,
	tint: Tint
): { string }?
	local debug = program.debug :: Debug
	local mem = state.memory
	local sp: number? = nil
	for slot, role in debug.roles or {} do
		if role == "stack" then
			sp = slot
		end
	end
	if not mem or not sp then
		return nil
	end
	local at = state.regs[sp] or 0
	if at < program.dataBase or at >= memorySize then
		return nil
	end
	local name = debug.names and debug.names[sp] or "sp"
	local shown = {}
	for _, r in stackRows(program, mem, name, at, memorySize) do
		if r.zeros > 1 then
			table.insert(shown, { r.row[1], `… {r.zeros} zero words` })
		else
			table.insert(shown, r.row)
		end
	end
	return DumpText.columns(shown, 2, 3, {
		function(cell)
			return tint(DumpText.DIM, cell)
		end,
		function(cell)
			return if string.find(cell, "^…")
				then tint(DumpText.DIM, cell)
				else tint(DumpText.CYAN, cell)
		end,
		function(cell)
			return if string.find(cell, "^return to") then cell else tint(DumpText.GREEN, cell)
		end,
	})
end

return DumpRegisters
