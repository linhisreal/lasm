--!strict
local DumpCalls = require("./DumpCalls")
local DumpProgram = require("./DumpProgram")
local DumpText = require("./DumpText")

type Debug = DumpProgram.Debug
type Program = DumpProgram.Program
type State = DumpProgram.State
type Trap = DumpProgram.Trap
type Tint = DumpText.Tint

local TWO_32 = 4294967296
local TEXT_BASE = 0x80000000
-- Addresses this close to the end of memory count as the stack.
local STACK = 0x10000

local DumpCause = {}

local function verb(trap: Trap): string
	if trap.store == true then
		return "write"
	elseif trap.store == false then
		return "read"
	end
	return "access"
end

function DumpCause.happened(trap: Trap, program: Program, memorySize: number): string
	local kind, at = trap.kind, DumpText.hex(trap.addr or 0)
	local access = `{trap.size or 0}-byte {verb(trap)}`
	if kind == "outOfBounds" then
		return `{access} at {at}, past the end of memory ({DumpText.hex(memorySize)})`
	elseif kind == "belowData" then
		return `{access} at {at}, below the start of data`
	elseif kind == "readOnly" then
		local part = if DumpProgram.codeIsReadOnly(program, trap.addr or 0)
			then "read-only .text"
			else DumpProgram.readOnlyPart(program, trap.addr or 0)
		return `{access} at {at}, in {part}`
	elseif DumpProgram.PAGES[kind] then
		return `{access} at {at}, in {DumpProgram.PAGES[kind]}`
	elseif kind == "badJump" then
		return `jump to {at}, which isn't code`
	elseif kind == "divide" then
		if trap.divisor == "0x0" then
			return "divide by zero"
		elseif trap.bits then
			return `quotient doesn't fit in {trap.bits} bits`
		end
		return "divide by zero, or the quotient doesn't fit"
	elseif kind == "float" then
		local raised = {}
		for _, code in trap.exceptions or {} do
			table.insert(raised, `{DumpProgram.EXCEPTIONS[code].name} ({code})`)
		end
		if #raised > 0 then
			return `unmasked floating-point {table.concat(raised, " and ")}`
		end
		return "unmasked floating-point exception"
	elseif kind == "syscall" then
		return `unknown system call {trap.number or 0}`
	elseif kind == "turns" then
		return `stopped after {trap.number or 0} blocks (maxTurns)`
	end
	return (string.gsub(trap.message, "^lasm: ", ""))
end

local function divideWhy(program: Program, trap: Trap, state: State): { string }?
	local debug = program.debug :: Debug
	local dividend, divisor = trap.dividend, trap.divisor
	if not dividend or not divisor then
		return nil
	end
	local info = debug.divides and state.pos and debug.divides[state.pos]
	local function name(slot: number): string
		local full = DumpProgram.slotName(debug, slot)
		if program.arch ~= "x86_64" or trap.bits ~= 32 or slot >= 32 then
			return full
		end
		return if string.find(full, "^r%d") then `{full}d` else (string.gsub(full, "^r", "e"))
	end

	local parts = {}
	for _, slot in if info then info.dividend else {} do
		table.insert(parts, name(slot))
	end
	local top = if #parts > 0 then table.concat(parts, ":") else "dividend"
	local below = if info and info.divisor then name(info.divisor) else "divisor"
	local what = "divisor"
	if info and info.divisor and info.set then
		what ..= ` (set on line {info.set})`
	elseif not (info and info.divisor) then
		what ..= " (memory or immediate)"
	end
	local left = math.max(DumpText.width(top), DumpText.width(below))
	local right = math.max(#dividend, #divisor)
	local kind = if trap.signed then "signed" else "unsigned"
	return {
		`  {kind} divide`,
		"",
		`      {DumpText.pad(top, left)}  {DumpText.pad(dividend, right)}  dividend`,
		`    ÷ {DumpText.pad(below, left)}  {DumpText.pad(divisor, right)}  {what}`,
	}
end

local function floatWhy(program: Program, trap: Trap, state: State): { string }?
	local debug = program.debug :: Debug
	local codes = trap.exceptions
	if not codes or #codes == 0 then
		return nil
	end
	local info = debug.floats and state.pos and debug.floats[state.pos]
	local size = if info then info.bits else 64
	local rows: { { string } } = {}
	for _, slot in if info then info.args else {} do
		local lo, hi = state.regs[slot] or 0, state.regs[slot + 1] or 0
		local b = buffer.create(8)
		buffer.writeu32(b, 0, lo)
		buffer.writeu32(b, 4, hi)
		local value: number = if size == 32 then buffer.readf32(b, 0) else buffer.readf64(b, 0)
		local bits: string = if size == 32
			then string.format("0x%08x", lo)
			else string.format("0x%08x%08x", hi, lo)
		table.insert(rows, { DumpProgram.slotName(debug, slot), tostring(value), bits })
	end
	local heading = ""
	if program.arch == "x86_64" then
		local mxcsr = bit32.bxor(state.regs[102] or 0, 0x1F80)
		heading = `MXCSR {string.format("0x%04x", mxcsr)} unmasks {table.concat(codes, " ")}`
	elseif #rows > 0 then
		heading = "operands"
	end
	if heading == "" then
		return nil
	end
	local out = { `  {heading}` }
	if #rows > 0 then
		table.insert(out, "")
		for _, line in DumpText.columns(rows, 2, 2) do
			table.insert(out, `  {line}`)
		end
	end
	return out
end

type Term = { sign: string, value: number, what: string, formula: string, full: string? }

local function terms(
	program: Program,
	access: DumpProgram.Access,
	state: State
): ({ Term }, boolean)
	local debug = program.debug
	local out: { Term } = {}
	local wide = false
	local function register(slot: number, scale: number, what: string, formula: string)
		local lo = state.regs[slot] * scale
		local hi = if slot < (DumpProgram.PAIRED[program.arch] or 0)
			then state.regs[slot + 1] or 0
			else 0
		local full: string? = nil
		if hi ~= 0 then
			wide = true
			local high = (hi * scale + lo // TWO_32) % TWO_32
			lo %= TWO_32
			full = string.format("%x%08x", high, lo)
		end
		table.insert(out, { sign = "+", value = lo, what = what, formula = formula, full = full })
	end

	local function offset(sign: string, value: number)
		local formula = string.format("0x%06x", value)
		table.insert(out, { sign = sign, value = value, what = "offset", formula = formula })
	end

	if access.offset > 0 then
		offset("+", access.offset)
	end
	if access.base then
		local name = DumpProgram.slotName(debug, access.base)
		local set = if access.set then ` (set on line {access.set})` else ""
		register(access.base, 1, name .. set, name)
	end
	if access.index then
		local name, scale = DumpProgram.slotName(debug, access.index), access.scale or 1
		local scaled = if scale == 1 then name else `{name} × {scale}`
		register(access.index, scale, scaled, scaled)
	end
	if access.offset < 0 then
		offset("-", -access.offset)
	end
	return out, wide
end

local function verdict(
	program: Program,
	kind: string,
	addr: number,
	sum: number,
	wide: boolean,
	memorySize: number
): string
	if sum < 0 and not wide then
		return `{DumpText.bytes(-sum)} below address 0, wrapped to the top`
	end
	local found
	if kind == "readOnly" then
		found = `inside {if DumpProgram.codeIsReadOnly(program, addr)
			then ".text"
			else DumpProgram.readOnlyPart(program, addr)}`
	elseif DumpProgram.PAGES[kind] then
		found = `inside {DumpProgram.PAGES[kind]}`
	elseif kind == "belowData" then
		found = `{DumpText.bytes(program.dataBase - addr)} below the start of data`
	elseif addr >= memorySize then
		found = `{DumpText.bytes(addr - memorySize)} past the end of memory`
	else
		found = "runs past the end of memory"
	end
	return if wide or sum >= TWO_32 then `the low 32 bits; {found}` else found
end

local function sumLines(parts: { Term }, addr: number, found: string): { string }
	local digits = math.max(6, #string.format("%x", addr))
	for _, term in parts do
		digits = math.max(digits, #(term.full or string.format("%x", term.value)))
	end

	local function number(n: number): string
		return string.format(`0x%0{digits}x`, n)
	end

	if #parts == 1 and parts[1].sign == "+" then
		return { `  address = {parts[1].formula} = {number(addr)}, {found}`, "" }
	end
	local formula = {}
	for k, term in parts do
		table.insert(formula, if k == 1 then term.formula else ` {term.sign} {term.formula}`)
	end
	local out = { `  address = {table.concat(formula)}`, "" }
	for k, term in parts do
		local sign = if k == 1 then " " else term.sign
		local shown = if term.full
			then `0x{string.rep("0", digits - #term.full)}{term.full}`
			else number(term.value)
		table.insert(out, `    {sign} {shown}     {term.what}`)
	end
	table.insert(out, `    {string.rep("─", digits + 4)}`)
	table.insert(out, `      {number(addr)}     {found}`)
	table.insert(out, "")
	return out
end

local function memoryMap(program: Program, addr: number, memorySize: number, tint: Tint): { string }
	local cells = 20
	local past = DumpProgram.dataEnd(program)
	local stack = memorySize - STACK
	local bar, tinted, dataCell, stackCell = {}, {}, nil, nil
	for c = 0, cells - 1 do
		local lo, hi = c * memorySize / cells, (c + 1) * memorySize / cells
		local data = lo < past and hi > program.dataBase
		local top = hi > stack
		if data and not dataCell then
			dataCell = c
		end
		if top and not stackCell then
			stackCell = c
		end
		table.insert(bar, if data or top then "█" else "░")
		table.insert(
			tinted,
			if data
				then tint(DumpText.BLUE, "█")
				elseif top then tint(DumpText.GREEN, "█")
				else tint(DumpText.DIM, "░")
		)
	end
	local start = `  memory  {string.format("0x%06x", 0)} `
	local finish = ` {string.format("0x%06x", memorySize)}`
	local line = `{start}{table.concat(bar)}{finish}`
	local shown = `{start}{table.concat(tinted)}{finish}`
	local here = nil
	if addr >= memorySize then
		here = utf8.len(line) :: number + 5
		shown ..= ` {tint(DumpText.DIM, "┄┄┄")} {tint(
			DumpText.RED,
			`✕ {string.format("0x%06x", addr)}`
		)}`
	end
	local caption = ""
	local function mark(col: number?, text: string)
		if col and col >= #caption + (if caption == "" then 0 else 1) then
			caption ..= string.rep(" ", col - #caption) .. text
		end
	end

	mark(dataCell and #start + dataCell, "^ data")
	mark(stackCell and #start + stackCell, "^ stack")
	mark(here, "^ here")
	if caption ~= "" then
		caption = string.gsub(caption, "%^ data", tint(DumpText.BLUE, "^ data"))
		caption = string.gsub(caption, "%^ stack", tint(DumpText.GREEN, "^ stack"))
		caption = string.gsub(caption, "%^ here", tint(DumpText.RED, "^ here"))
		return { shown, caption }
	end
	return { shown }
end

local function addressWhy(
	program: Program,
	trap: Trap,
	state: State,
	memorySize: number,
	tint: Tint
): { string }?
	local debug = program.debug :: Debug
	local access = debug.accesses and state.pos and debug.accesses[state.pos]
	if not access then
		return nil
	end
	local parts, wide = terms(program, access, state)
	local sum = 0
	for _, term in parts do
		sum += if term.sign == "-" then -term.value else term.value
	end
	local addr = trap.addr or -1
	if #parts == 0 or sum % TWO_32 ~= addr then
		return nil
	end
	local out = sumLines(parts, addr, verdict(program, trap.kind, addr, sum, wide, memorySize))
	for _, line in memoryMap(program, addr, memorySize, tint) do
		table.insert(out, line)
	end
	return out
end

function DumpCause.why(
	program: Program,
	trap: Trap,
	state: State,
	memorySize: number,
	tint: Tint
): { string }?
	local kind = trap.kind
	if kind == "divide" then
		return divideWhy(program, trap, state)
	elseif kind == "float" then
		return floatWhy(program, trap, state)
	elseif
		kind == "outOfBounds"
		or kind == "belowData"
		or kind == "readOnly"
		or DumpProgram.PAGES[kind]
	then
		return addressWhy(program, trap, state, memorySize, tint)
	end
	return nil
end

local function isArm(program: Program): boolean
	return program.arch == "aarch64" or program.arch == "arm"
end

local function divideHint(trap: Trap): string?
	local bits = trap.bits or 0
	if not trap.dividend or trap.divisor == "0x0" or (bits ~= 32 and bits ~= 64) then
		return nil
	end
	local digits = string.rep("0", 32 - #trap.dividend + 2) .. string.sub(trap.dividend, 3)
	local size = bits // 4
	local high = string.sub(digits, 33 - 2 * size, 32 - size)
	local low = string.sub(digits, 33 - size)
	local hi, lo = if bits == 64 then "rdx" else "edx", if bits == 64 then "rax" else "eax"
	local suffix = if bits == 64 then "q" else "l"
	if not trap.signed and string.find(high, "^0+$") == nil then
		return `{hi} isn't 0; xorl %edx, %edx before div{suffix}`
	end
	local negative = tonumber(string.sub(low, 1, 1), 16) :: number >= 8
	local sign = string.rep(if negative then "f" else "0", size)
	if trap.signed and high ~= sign then
		local op = if bits == 64 then "cqto" else "cltd"
		return `{hi} isn't the sign of {lo}; {op} before idiv{suffix}`
	end
	return nil
end

local function floatHint(trap: Trap): string?
	local code = (trap.exceptions or {})[1]
	if not code then
		return nil
	end
	local mask = `set MXCSR bit {DumpProgram.EXCEPTIONS[code].bit} to mask {code}`
	if code == "ZE" then
		return `test the divisor for 0 first, or {mask}`
	end
	return `test the operands first, or {mask}`
end

local function jumpHint(program: Program, addr: number, memorySize: number): string?
	if addr >= program.dataBase and addr < memorySize then
		if program.rewrites then
			return nil
		elseif isArm(program) then
			return "lasm runs code a program writes only in memory from an mmap or mprotect with PROT_EXEC"
		end
		return "lasm can't run code a program writes"
	elseif addr >= 0x400000 and addr < TEXT_BASE then
		return "a native ELF address; lasm code starts at 0x80000000"
	end
	return nil
end

local function readOnlyHint(program: Program, addr: number): string
	if DumpProgram.codeIsReadOnly(program, addr) then
		return `{DumpText.hex(addr)} is in .text; make it writable with mprotect first, or put data in .data`
	elseif addr >= (program.constants or 0) and program.arch == "riscv32" then
		return "only sspush and ssamoswap write the shadow stack"
	end
	return `{DumpText.hex(addr)} is in .rodata; write to a copy in .data`
end

local function boundsHint(
	program: Program,
	addr: number,
	below: boolean,
	state: State?,
	memorySize: number
): string?
	local debug = program.debug
	local access = debug and debug.accesses and state and state.pos and debug.accesses[state.pos]
	local base = access and access.base
	local value = base and state and state.regs[base]
	local wide = base
		and state
		and base < (DumpProgram.PAIRED[program.arch] or 0)
		and state.regs[base + 1] ~= 0
	if below then
		return if base
				and value == 0
				and not wide
			then `{DumpProgram.slotName(debug, base)} is 0, a null pointer`
			else nil
	end
	local stack = base and debug and debug.roles and debug.roles[base] == "stack"
	if stack and addr >= memorySize and addr < memorySize + 64 then
		return `one pop or ret too many; the stack ends at {DumpText.hex(memorySize)}`
	elseif addr >= TEXT_BASE and DumpProgram.inCode(program, addr) then
		local fix = if isArm(program) then "; build with --code-in-memory" else ""
		return `{DumpText.hex(addr)} is an instruction, which lasm keeps out of memory{fix}`
	elseif not access or not base or not value or wide then
		return nil
	elseif value < program.dataBase or value >= memorySize then
		return nil
	elseif math.abs(access.offset) < memorySize then
		return nil
	end
	local into = if value < DumpProgram.dataEnd(program)
		then "data"
		elseif value >= memorySize - STACK then "the stack"
		else "memory"
	return `check the offset; {DumpProgram.slotName(debug, base)} already points into {into}`
end

function DumpCause.hint(program: Program, trap: Trap, state: State?, memorySize: number): string?
	-- No hint beats a wrong one.
	local kind, addr = trap.kind, trap.addr or 0
	if kind == "belowData" or kind == "outOfBounds" then
		return boundsHint(program, addr, kind == "belowData", state, memorySize)
	elseif kind == "readOnly" then
		return readOnlyHint(program, addr)
	elseif kind == "badJump" then
		return jumpHint(program, addr, memorySize)
	elseif kind == "divide" and program.arch == "x86_64" then
		return divideHint(trap)
	elseif kind == "float" and program.arch == "x86_64" then
		return floatHint(trap)
	elseif kind == "syscall" then
		local name = DumpCalls.missing(program.arch, trap.number or -1)
		return if name then `{name} isn't in lasm; docs/runtime.md lists the calls it has` else nil
	end
	return nil
end

return DumpCause
