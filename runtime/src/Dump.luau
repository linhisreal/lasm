--!strict
-- Crash text for people: what happened, where, and how to learn more. See docs/dumps.md.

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
	-- The unmasked float exceptions raised, as IE DE ZE OE UE PE.
	exceptions: { string }?,
	message: string,
}

export type Access = { base: number?, index: number?, scale: number?, offset: number, set: number? }

-- Where each block's code came from; debug builds add the rest.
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
	calls: { [number]: boolean }?,
	divides: { [number]: { dividend: { number }, divisor: number?, set: number? } }?,
	floats: { [number]: { bits: number, args: { number } } }?,
	dataLabels: { [number]: string }?,
	-- Per block: the instruction, float register and kind ("f64", "f32" or "int") of each write.
	floatViews: { [number]: { { any } } }?,
	-- The slot that holds the flags, and each bit's name from bit 0.
	flags: { any }?,
}

-- Calls from one caller to one function in a row: the call's line, how many, the first call's
-- 1st argument and the last return value.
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
	ran: number,
	memory: buffer?,
}

type Program = {
	entry: number,
	rewrites: any?,
	rodata: { base: number, size: number }?,
	arch: "riscv32" | "x86_64" | "aarch64" | "arm",
	dataBase: number,
	data: string,
	bssSize: number,
	debug: Debug?,
}

local ARCH: { [string]: string } =
	{ riscv32 = "riscv32", x86_64 = "x86-64", aarch64 = "aarch64", arm = "armv7" }

-- How many slots from 0 hold two-word general registers, low word first.
local PAIRED: { [string]: number } = { x86_64 = 32, aarch64 = 64 }
-- The first slot past the integer registers; aarch64's NZCV slots in between are skipped, as fused flag readers leave them stale.
local INTS: { [string]: number } = { aarch64 = 64, arm = 64 }

local RED, BOLD_RED, YELLOW, DIM, BOLD, RESET =
	"\27[31m", "\27[1;31m", "\27[33m", "\27[2m", "\27[1m", "\27[0m"
local GREEN, BLUE, CYAN = "\27[32m", "\27[34m", "\27[36m"

-- Wraps text in a color code, or returns it as is for plain output.
type Tint = (code: string, text: string) -> string

local function hex(n: number): string
	return string.format("0x%08x", n)
end

local function verb(trap: Trap): string
	if trap.store == true then
		return "write"
	elseif trap.store == false then
		return "read"
	end
	return "access"
end

local EXCEPTIONS: { [string]: { name: string, bit: number } } = {
	IE = { name = "invalid operation", bit = 7 },
	DE = { name = "denormal operand", bit = 8 },
	ZE = { name = "divide by zero", bit = 9 },
	OE = { name = "overflow", bit = 10 },
	UE = { name = "underflow", bit = 11 },
	PE = { name = "inexact result", bit = 12 },
}

-- The read-only part of memory, by what it holds: for RISC-V only a shadow stack.
local function readOnlyPart(program: Program): string
	return if program.arch == "riscv32" then "the shadow stack" else "read-only data"
end

-- ARM programs that count bytes from pc have .text in memory, as the read-only part.
local function codeIsReadOnly(program: Program): boolean
	local ro, entry = program.rodata, program.entry
	return ro ~= nil and entry >= ro.base and entry < ro.base + ro.size
end

-- Code at run time is below the program's own if that isn't in memory.
local function isWritten(program: Program, block: number): boolean
	local debug = program.debug
	return debug ~= nil
		and debug.lines[block] == nil
		and block >= program.dataBase
		and block < 0x80000000
end

-- Memory the program limited itself, by the kind of trap.
local PAGES: { [string]: string } = {
	unmapped = "memory it gave back",
	noAccess = "memory with PROT_NONE",
	protected = "memory it made read-only",
}

local function happened(trap: Trap, program: Program, memorySize: number): string
	local kind, at = trap.kind, hex(trap.addr or 0)
	local access = `{trap.size or 0}-byte {verb(trap)}`
	if kind == "outOfBounds" then
		return `{access} at {at}, past the end of memory ({hex(memorySize)})`
	elseif kind == "belowData" then
		return `{access} at {at}, below the start of data`
	elseif kind == "readOnly" then
		local part = if codeIsReadOnly(program) then "read-only .text" else readOnlyPart(program)
		return `{access} at {at}, in {part}`
	elseif PAGES[kind] then
		return `{access} at {at}, in {PAGES[kind]}`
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
			table.insert(raised, `{EXCEPTIONS[code].name} ({code})`)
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

local function local_(name: string): boolean
	return string.sub(name, 1, 2) == ".L" or string.find(name, "^%d+$") ~= nil
end

-- The function a block belongs to and its address: the nearest label at or before it,
-- skipping `.L` and numeric labels when another exists.
local function label(debug: Debug, block: number): (string?, number)
	local best, name, any, anyName = -1, nil, -1, nil
	for at, text in debug.labels do
		if at <= block then
			if at > any then
				any, anyName = at, text
			end
			if at > best and not local_(text) then
				best, name = at, text
			end
		end
	end
	if name then
		return name, best
	end
	return anyName, any
end

local function span(first: number, last: number): string
	if first == last then
		return `line {first}`
	end
	return `lines {first}–{last}`
end

-- Width in characters, or in bytes for text that isn't valid UTF-8.
local function width(text: string): number
	return utf8.len(text) or #text
end

local function pad(text: string, size: number): string
	return text .. string.rep(" ", size - width(text))
end

local function widest(rows: { { string } }, column: number): number
	local most = 0
	for _, row in rows do
		if column < #row then
			most = math.max(most, width(row[column]))
		end
	end
	return most
end

-- Columns padded to the widest cell plus a gap (`first` after the first column), the last left as is.
local function columns(
	rows: { { string } },
	first: number,
	gap: number,
	tints: { [number]: (string) -> string }?
): { string }
	local out = {}
	for _, row in rows do
		local line = "  "
		for c, cell in row do
			local space = if c == 1 then first else gap
			local tinted = if tints and tints[c] and cell ~= "" then tints[c](cell) else cell
			line ..= if c == #row
				then tinted
				else tinted .. string.rep(" ", widest(rows, c) + space - width(cell))
		end
		table.insert(out, (string.gsub(line, "%s+$", "")))
	end
	return out
end

local function thousands(n: number): string
	local text = tostring(math.floor(n))
	local out = string.reverse((string.gsub(string.reverse(text), "(%d%d%d)", "%1,")))
	return (string.gsub(out, "^,", ""))
end

local function bytes(n: number): string
	if n == 1 then
		return "1 byte"
	elseif n < 1024 then
		return `{n} bytes`
	elseif n < 1048576 then
		return `{n // 1024} KiB`
	end
	return `{n // 1048576} MiB`
end

local function plain(lo: number, hi: number?): string
	if (hi or 0) == 0 then
		return if lo < 1000000 then tostring(lo) else string.format("0x%x", lo)
	end
	return string.format("0x%x%08x", hi :: number, lo)
end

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

local function source(
	debug: Debug,
	add: (string) -> (),
	first: number,
	last: number,
	mark: number?,
	tint: Tint
)
	local text = debug.text
	if not text then
		return
	end
	local digits = #tostring(last)
	local shown = false
	for at = first, last do
		local code = text[at]
		if code then
			if not shown then
				add("")
				shown = true
			end
			local number = `{string.rep(" ", digits - #tostring(at))}{at} │`
			if at == mark then
				add(`  {tint(RED, "▶")}  {tint(DIM, number)} {tint(BOLD, code)}`)
			elseif mark then
				add(tint(DIM, `     {number} {code}`))
			else
				add(`     {tint(DIM, number)} {code}`)
			end
		end
	end
end

local function divideWhy(program: Program, trap: Trap, state: State): { string }?
	local debug = program.debug :: Debug
	local dividend, divisor = trap.dividend, trap.divisor
	if not dividend or not divisor then
		return nil
	end
	local names: { [number]: string } = debug.names or {}
	local info = debug.divides and state.pos and debug.divides[state.pos]
	local function name(slot: number): string
		local full = names[slot] or `r{slot}`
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
	local left = math.max(width(top), width(below))
	local right = math.max(#dividend, #divisor)
	local kind = if trap.signed then "signed" else "unsigned"
	return {
		`  {kind} divide`,
		"",
		`      {pad(top, left)}  {pad(dividend, right)}  dividend`,
		`    ÷ {pad(below, left)}  {pad(divisor, right)}  {what}`,
	}
end

local function floatWhy(program: Program, trap: Trap, state: State): { string }?
	local debug = program.debug :: Debug
	local codes = trap.exceptions
	if not codes or #codes == 0 then
		return nil
	end
	local info = debug.floats and state.pos and debug.floats[state.pos]
	local names: { [number]: string } = debug.names or {}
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
		table.insert(rows, { names[slot] or `r{slot}`, tostring(value), bits })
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
		for _, line in columns(rows, 2, 2) do
			table.insert(out, `  {line}`)
		end
	end
	return out
end

local function why(
	program: Program,
	trap: Trap,
	state: State,
	memorySize: number,
	tint: Tint
): { string }?
	local debug = program.debug :: Debug
	local kind = trap.kind
	if kind == "divide" then
		return divideWhy(program, trap, state)
	elseif kind == "float" then
		return floatWhy(program, trap, state)
	end
	if kind ~= "outOfBounds" and kind ~= "belowData" and kind ~= "readOnly" and not PAGES[kind] then
		return nil
	end
	local access = debug.accesses and state.pos and debug.accesses[state.pos]
	if not access then
		return nil
	end
	local names = debug.names or {}
	local function name(slot: number): string
		return names[slot] or `r{slot}`
	end
	local terms: { { sign: string, value: number, what: string, formula: string, full: string? } } =
		{}
	local wide = false
	-- The register's value times scale: its low 32 bits, and all 64 in hex when the high half isn't 0.
	local function value(slot: number, scale: number): (number, string?)
		local lo = state.regs[slot] * scale
		local hi = if slot < (PAIRED[program.arch] or 0) then state.regs[slot + 1] or 0 else 0
		if hi == 0 then
			return lo, nil
		end
		wide = true
		local low = lo % 4294967296
		return low, string.format("%x%08x", (hi * scale + lo // 4294967296) % 4294967296, low)
	end
	if access.offset > 0 then
		table.insert(terms, {
			sign = "+",
			value = access.offset,
			what = "offset",
			formula = string.format("0x%06x", access.offset),
		})
	end
	if access.base then
		local base = access.base
		local what = if access.set then `{name(base)} (set on line {access.set})` else name(base)
		local low, full = value(base, 1)
		table.insert(
			terms,
			{ sign = "+", value = low, what = what, formula = name(base), full = full }
		)
	end
	if access.index then
		local index, scale = access.index, access.scale or 1
		local scaled = if scale == 1 then name(index) else `{name(index)} × {scale}`
		local low, full = value(index, scale)
		table.insert(
			terms,
			{ sign = "+", value = low, what = scaled, formula = scaled, full = full }
		)
	end
	if access.offset < 0 then
		table.insert(terms, {
			sign = "-",
			value = -access.offset,
			what = "offset",
			formula = string.format("0x%06x", -access.offset),
		})
	end
	local sum = 0
	for _, term in terms do
		sum += if term.sign == "-" then -term.value else term.value
	end
	local addr = trap.addr or -1
	if #terms == 0 or sum % 4294967296 ~= addr then
		return nil
	end
	local verdict
	if kind == "readOnly" then
		verdict = `inside {if codeIsReadOnly(program) then ".text" else readOnlyPart(program)}`
	elseif PAGES[kind] then
		verdict = `inside {PAGES[kind]}`
	elseif kind == "belowData" then
		verdict = `{bytes(program.dataBase - addr)} below the start of data`
	elseif addr >= memorySize then
		verdict = `{bytes(addr - memorySize)} past the end of memory`
	else
		verdict = "runs past the end of memory"
	end
	if sum < 0 and not wide then
		verdict = `{bytes(-sum)} below address 0, wrapped to the top`
	elseif wide or sum >= 4294967296 then
		verdict = `the low 32 bits; {verdict}`
	end
	local digits = 6
	for _, term in terms do
		digits = math.max(digits, #(term.full or string.format("%x", term.value)))
	end
	digits = math.max(digits, #string.format("%x", addr))
	local function number(n: number): string
		return string.format(`0x%0{digits}x`, n)
	end
	local formula = {}
	for k, term in terms do
		table.insert(formula, if k == 1 then term.formula else ` {term.sign} {term.formula}`)
	end
	local out = {}
	if #terms == 1 and terms[1].sign == "+" then
		table.insert(out, `  address = {terms[1].formula} = {number(addr)}, {verdict}`)
		table.insert(out, "")
	else
		table.insert(out, `  address = {table.concat(formula)}`)
		table.insert(out, "")
		for k, term in terms do
			local sign = if k == 1 then " " else term.sign
			local shown = if term.full
				then `0x{string.rep("0", digits - #term.full)}{term.full}`
				else number(term.value)
			table.insert(out, `    {sign} {shown}     {term.what}`)
		end
		table.insert(out, `    {string.rep("─", digits + 4)}`)
		table.insert(out, `      {number(addr)}     {verdict}`)
		table.insert(out, "")
	end

	local cells = 20
	local dataEnd = program.dataBase + #program.data + program.bssSize
	local stack = memorySize - 65536
	local bar, tinted, dataCell, stackCell = {}, {}, nil, nil
	for c = 0, cells - 1 do
		local lo, hi = c * memorySize / cells, (c + 1) * memorySize / cells
		local data = lo < dataEnd and hi > program.dataBase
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
			if data then tint(BLUE, "█") elseif top then tint(GREEN, "█") else tint(DIM, "░")
		)
	end
	local start = `  memory  {string.format("0x%06x", 0)} `
	local finish = ` {string.format("0x%06x", memorySize)}`
	local line = `{start}{table.concat(bar)}{finish}`
	local shown = `{start}{table.concat(tinted)}{finish}`
	local here = nil
	if addr >= memorySize then
		here = utf8.len(line) :: number + 5
		shown ..= ` {tint(DIM, "┄┄┄")} {tint(RED, `✕ {string.format("0x%06x", addr)}`)}`
	end
	table.insert(out, shown)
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
		caption = string.gsub(caption, "%^ data", tint(BLUE, "^ data"))
		caption = string.gsub(caption, "%^ stack", tint(GREEN, "^ stack"))
		caption = string.gsub(caption, "%^ here", tint(RED, "^ here"))
		table.insert(out, caption)
	end
	return out
end

-- Linux numbers of calls people expect and lasm doesn't have, by arch.
local MISSING: { [string]: { [number]: string } } = {
	x86_64 = {
		[41] = "socket",
		[56] = "clone",
		[57] = "fork",
		[435] = "clone3",
	},
	riscv32 = {
		[198] = "socket",
		[220] = "clone",
		[435] = "clone3",
	},
}

MISSING.aarch64 = MISSING.riscv32
MISSING.arm = {
	[2] = "fork",
	[120] = "clone",
	[281] = "socket",
	[435] = "clone3",
}

local function inCode(program: Program, addr: number): boolean
	local before, after = false, false
	for at in if program.debug then program.debug.lines else {} do
		before = before or at <= addr
		after = after or at >= addr
	end
	return before and after
end

-- The hint for the first rule that matches, or nil; no hint beats a wrong one.
local function hint(trap: Trap, state: State?, program: Program, memorySize: number): string?
	local kind, addr = trap.kind, trap.addr or 0
	local debug = program.debug
	local access = debug and debug.accesses and state and state.pos and debug.accesses[state.pos]
	local base = access and access.base
	local names = debug and debug.names or {}
	local baseName = base and (names[base] or `r{base}`)
	local baseValue = base and state and state.regs[base]
	local wide = base and state and base < (PAIRED[program.arch] or 0) and state.regs[base + 1] ~= 0
	local stack = base and debug and debug.roles and debug.roles[base] == "stack"
	if kind == "belowData" and baseValue == 0 and not wide then
		return `{baseName} is 0, a null pointer`
	elseif kind == "outOfBounds" and stack and addr >= memorySize and addr < memorySize + 64 then
		return `one pop or ret too many; the stack ends at {hex(memorySize)}`
	elseif kind == "readOnly" and codeIsReadOnly(program) then
		return `{hex(addr)} is in .text; make it writable with mprotect first, or put data in .data`
	elseif kind == "readOnly" then
		if program.arch == "riscv32" then
			return "only sspush and ssamoswap write the shadow stack"
		end
		return `{hex(addr)} is in .rodata; write to a copy in .data`
	elseif kind == "outOfBounds" and addr >= 0x80000000 and inCode(program, addr) then
		local fix = if program.arch == "aarch64" or program.arch == "arm"
			then "; build with --code-in-memory"
			else ""
		return `{hex(addr)} is an instruction, which lasm keeps out of memory{fix}`
	elseif
		kind == "outOfBounds"
		and access
		and baseValue
		and not wide
		and baseValue >= program.dataBase
		and baseValue < memorySize
		and math.abs(access.offset) >= memorySize
	then
		local dataEnd = program.dataBase + #program.data + program.bssSize
		local into = if baseValue < dataEnd
			then "data"
			elseif baseValue >= memorySize - 65536 then "the stack"
			else "memory"
		return `check the offset; {baseName} already points into {into}`
	elseif kind == "badJump" and addr >= program.dataBase and addr < memorySize then
		local arm = program.arch == "aarch64" or program.arch == "arm"
		return if program.rewrites
			then nil
			elseif
				arm
			then "lasm runs code a program writes only in memory from an mmap or mprotect with PROT_EXEC"
			else "lasm can't run code a program writes"
	elseif kind == "badJump" and addr >= 0x400000 and addr < 0x80000000 then
		return "a native ELF address; lasm code starts at 0x80000000"
	elseif
		kind == "divide"
		and program.arch == "x86_64"
		and trap.dividend
		and trap.divisor ~= "0x0"
	then
		local bits = trap.bits or 0
		if bits ~= 32 and bits ~= 64 then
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
	elseif
		kind == "float"
		and program.arch == "x86_64"
		and trap.exceptions
		and #trap.exceptions > 0
	then
		local code = trap.exceptions[1]
		local mask = `set MXCSR bit {EXCEPTIONS[code].bit} to mask {code}`
		if code == "ZE" then
			return `test the divisor for 0 first, or {mask}`
		end
		return `test the operands first, or {mask}`
	elseif kind == "syscall" then
		local name = (MISSING[program.arch] or {})[trap.number or -1]
		if name then
			return `{name} isn't in lasm; docs/runtime.md lists the calls it has`
		end
	end
	return nil
end

-- The calls as a tree: returned calls are leaves, the ones still running nest.
local function path(debug: Debug, block: number, state: State, tint: Tint): { string }
	local nodes: { { depth: number, text: string, line: string, status: string } } = {}
	local stack: { { label: string, node: number } } = {}
	local function root(name: string)
		table.insert(nodes, { depth = 0, text = name, line = "", status = "" })
		stack = { { label = name, node = #nodes } }
	end
	for _, call in state.ring do
		while #stack > 1 and stack[#stack].label ~= call.caller do
			table.remove(stack)
		end
		if #stack == 0 or stack[#stack].label ~= call.caller then
			root(call.caller)
		end
		local status = ""
		if call.returned then
			local returned = `returned {plain(call.ret or 0)}`
			status = if call.turns > 1
				then `{returned} ({thousands(call.turns)} calls)`
				else returned
		end
		table.insert(nodes, {
			depth = #stack,
			text = `{call.label}({plain(call.arg)})`,
			line = if call.line > 0 then `line {call.line}` else "",
			status = status,
		})
		if not call.returned then
			table.insert(stack, { label = call.label, node = #nodes })
		end
	end
	local name = label(debug, block) or "?"
	local line = state.pos and debug.source and debug.source[state.pos]
	local crashed = if line and line > 0 then `crashed at line {line}` else "crashed"
	local top = stack[#stack]
	if not top then
		root(name)
		nodes[#nodes].status = crashed
	elseif (top.label == name or line == 0) and top.node == #nodes then
		nodes[top.node].status = crashed
	elseif top.label == name or line == 0 then
		table.insert(nodes, { depth = #stack, text = "", line = "", status = crashed })
	else
		table.insert(nodes, { depth = #stack, text = name, line = "", status = crashed })
	end
	local rows = {}
	if state.cut then
		table.insert(rows, { "… older calls dropped", "", "" })
	end
	local open: { boolean } = {}
	for k, node in nodes do
		local last = true
		for later = k + 1, #nodes do
			if nodes[later].depth < node.depth then
				break
			elseif nodes[later].depth == node.depth then
				last = false
				break
			end
		end
		local tree = ""
		for level = 1, node.depth - 1 do
			tree ..= if open[level] then "│  " else "   "
		end
		if node.depth > 0 then
			tree ..= if last then "└─ " else "├─ "
			open[node.depth] = not last
		end
		table.insert(rows, { tree .. node.text, node.line, node.status })
	end
	return columns(rows, 3, 3, {
		function(cell)
			local tree, rest = string.match(cell, "^([│├└─ ]*)(.*)$")
			return tint(DIM, tree or "") .. (rest or cell)
		end,
		function(cell)
			return tint(DIM, cell)
		end,
		function(cell)
			return if string.find(cell, "^crashed") then tint(RED, cell) else cell
		end,
	})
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

-- The call that returns to `value`: 4 bytes before it, or a 2-byte Thumb one.
local function callBefore(debug: Debug, value: number): number?
	local lines, calls = debug.source, debug.calls or {}
	if lines and value >= 0x80000000 then
		return if lines[value - 4] then value - 4 else nil
	end
	local at = value - value % 2
	return if calls[at - 4] then at - 4 elseif calls[at - 2] then at - 2 else nil
end

local function pointer(program: Program, value: number): string?
	local labels = (program.debug :: Debug).dataLabels
	local dataEnd = program.dataBase + #program.data + program.bssSize
	if not labels or value < program.dataBase or value >= dataEnd then
		return nil
	end
	local debug = program.debug :: Debug
	if debug.source and debug.source[value] then
		local name, start = label(debug, value)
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

local function registers(
	program: Program,
	state: State,
	block: number,
	tint: Tint,
	hot: { [string]: boolean }
): ({ string }, { string })
	local debug = program.debug :: Debug
	local names, roles = debug.names or {}, debug.roles or {}
	local ints, floats = {}, {}
	for _, slot in sorted(names) do
		local count = words(program, slot)
		local values = {}
		local any = false
		for w = 0, count - 1 do
			values[w + 1] = state.regs[slot + w] or 0
			any = any or values[w + 1] ~= 0
		end
		local limit = INTS[program.arch] or 32
		if (program.arch == "aarch64" or program.arch == "arm") and slot >= 64 and slot < 68 then
			any = false
		end
		if any and (slot < limit or roles[slot] == "mask") then
			local lo, hi = values[1], values[2] or 0
			local text = if hi == 0
				then string.format("0x%x", lo)
				else string.format("0x%x%08x", hi, lo)
			local decimal = if hi ~= 0
				then ""
				else pointer(program, lo) or (if lo < 1000000 then tostring(lo) else "")
			table.insert(ints, { names[slot], text, decimal, roles[slot] or "" })
		elseif any and written(debug, block, state.pos, slot) == "f32" then
			local lanes = {}
			for w = 1, if count == 2 then 1 else count do
				table.insert(lanes, f32(values[w]))
			end
			table.insert(floats, { names[slot], table.concat(lanes, " ") })
		elseif any and written(debug, block, state.pos, slot) == "int" then
			local hexes = {}
			for _, v in values do
				table.insert(hexes, string.format("0x%08x", v))
			end
			table.insert(floats, { names[slot], table.concat(hexes, " ") })
		elseif any then
			local b = buffer.create(8)
			buffer.writeu32(b, 0, values[1])
			buffer.writeu32(b, 4, values[2])
			local exponent = bit32.extract(values[2], 20, 11)
			local view
			if exponent > 0 and exponent < 2047 then
				view = tostring(buffer.readf64(b, 0))
			else
				local hexes = {}
				for _, v in values do
					table.insert(hexes, string.format("0x%08x", v))
				end
				view = table.concat(hexes, " ")
			end
			table.insert(floats, { names[slot], view })
		end
	end
	local rows = columns(ints, 2, 3, {
		function(cell)
			return if hot[cell] then tint(BOLD_RED, cell) else cell
		end,
		function(cell)
			return tint(CYAN, cell)
		end,
		function(cell)
			return if string.find(cell, "^%d+$") then cell else tint(GREEN, cell)
		end,
		function(cell)
			return tint(DIM, cell)
		end,
	})
	local flags = debug.flags
	if flags then
		local word, shown = state.regs[flags[1]] or 0, {}
		for bit, name in flags[2] do
			local set = bit32.btest(word, bit32.lshift(1, bit - 1))
			table.insert(
				shown,
				if set then tint(BOLD, string.upper(name)) else tint(DIM, string.lower(name))
			)
		end
		table.insert(rows, `  flags  {table.concat(shown, " ")}`)
	end
	return rows,
		columns(floats, 2, 3, {
			function(cell)
				return if hot[cell] then tint(BOLD_RED, cell) else cell
			end,
			function(cell)
				return tint(CYAN, cell)
			end,
		})
end

-- Each call: its name and which argument words it reads, by its number in each arch.
local CALLS: { [string]: { [number]: string } } = {
	x86_64 = {
		[0] = "read",
		[1] = "write",
		[2] = "open",
		[3] = "close",
		[8] = "lseek",
		[9] = "mmap",
		[10] = "mprotect",
		[11] = "munmap",
		[12] = "brk",
		[21] = "access",
		[25] = "mremap",
		[32] = "dup",
		[33] = "dup2",
		[60] = "exit",
		[76] = "truncate",
		[77] = "ftruncate",
		[79] = "getcwd",
		[80] = "chdir",
		[81] = "fchdir",
		[82] = "rename",
		[83] = "mkdir",
		[84] = "rmdir",
		[86] = "link",
		[87] = "unlink",
		[88] = "symlink",
		[89] = "readlink",
		[90] = "chmod",
		[91] = "fchmod",
		[95] = "umask",
		[217] = "getdents64",
		[228] = "clock_gettime",
		[231] = "exit_group",
		[257] = "openat",
		[258] = "mkdirat",
		[263] = "unlinkat",
		[264] = "renameat",
		[265] = "linkat",
		[266] = "symlinkat",
		[267] = "readlinkat",
		[268] = "fchmodat",
		[269] = "faccessat",
		[292] = "dup3",
		[316] = "renameat2",
		[332] = "statx",
		[439] = "faccessat2",
		[0xFFE] = "arch_prctl",
	},
	riscv32 = {
		[17] = "getcwd",
		[23] = "dup",
		[24] = "dup3",
		[34] = "mkdirat",
		[35] = "unlinkat",
		[36] = "symlinkat",
		[37] = "linkat",
		[38] = "renameat",
		[45] = "truncate",
		[46] = "ftruncate",
		[48] = "faccessat",
		[49] = "chdir",
		[50] = "fchdir",
		[52] = "fchmod",
		[53] = "fchmodat",
		[56] = "openat",
		[57] = "close",
		[61] = "getdents64",
		[62] = "lseek",
		[63] = "read",
		[64] = "write",
		[78] = "readlinkat",
		[93] = "exit",
		[94] = "exit_group",
		[113] = "clock_gettime",
		[166] = "umask",
		[167] = "prctl",
		[214] = "brk",
		[215] = "munmap",
		[216] = "mremap",
		[222] = "mmap",
		[226] = "mprotect",
		[276] = "renameat2",
		[291] = "statx",
		[403] = "clock_gettime",
		[439] = "faccessat2",
		[453] = "map_shadow_stack",
	},
}

CALLS.aarch64 = CALLS.riscv32
CALLS.arm = {
	[1] = "exit",
	[3] = "read",
	[4] = "write",
	[5] = "open",
	[6] = "close",
	[9] = "link",
	[10] = "unlink",
	[12] = "chdir",
	[15] = "chmod",
	[19] = "lseek",
	[33] = "access",
	[38] = "rename",
	[39] = "mkdir",
	[40] = "rmdir",
	[41] = "dup",
	[45] = "brk",
	[60] = "umask",
	[63] = "dup2",
	[83] = "symlink",
	[85] = "readlink",
	[91] = "munmap",
	[92] = "truncate",
	[93] = "ftruncate",
	[94] = "fchmod",
	[125] = "mprotect",
	[133] = "fchdir",
	[140] = "_llseek",
	[163] = "mremap",
	[183] = "getcwd",
	[192] = "mmap",
	[217] = "getdents64",
	[248] = "exit_group",
	[263] = "clock_gettime",
	[322] = "openat",
	[323] = "mkdirat",
	[328] = "unlinkat",
	[329] = "renameat",
	[330] = "linkat",
	[331] = "symlinkat",
	[332] = "readlinkat",
	[333] = "fchmodat",
	[334] = "faccessat",
	[358] = "dup3",
	[382] = "renameat2",
	[397] = "statx",
	[439] = "faccessat2",
}

local BRIDGE: { [number]: string } = {
	[0x1000] = "wait",
	[0x1001] = "find",
	[0x1002] = "getnum",
	[0x1003] = "setnum",
	[0x1004] = "setvec3",
}

local ERRNO: { [number]: string } = {
	[2] = "ENOENT",
	[9] = "EBADF",
	[12] = "ENOMEM",
	[13] = "EACCES",
	[14] = "EFAULT",
	[16] = "EBUSY",
	[17] = "EEXIST",
	[20] = "ENOTDIR",
	[21] = "EISDIR",
	[22] = "EINVAL",
	[24] = "EMFILE",
	[27] = "EFBIG",
	[28] = "ENOSPC",
	[29] = "ESPIPE",
	[34] = "ERANGE",
	[38] = "ENOSYS",
	[39] = "ENOTEMPTY",
}

local function signed(n: number): number
	return if n >= 0x80000000 then n - 4294967296 else n
end

local ESCAPES = { ["\\"] = "\\\\", ['"'] = '\\"', ["\n"] = "\\n", ["\t"] = "\\t", ["\r"] = "\\r" }

-- Up to 24 characters of memory as a quoted string, or nil if it isn't all in memory.
local function quoted(mem: buffer, ptr: number, len: number?): string?
	local limit = len or 25
	local ok, raw = pcall(buffer.readstring, mem, ptr, math.min(limit, 25))
	if not ok then
		return nil
	end
	local text = raw :: string
	if not len then
		text = string.match(text, "^[^%z]*") :: string
	end
	local cut = #text > 24 or (len ~= nil and len > 24)
	text = string.sub(text, 1, 24)
	text = string.gsub(text, '[%c\\"]', function(c: string): string
		return ESCAPES[c] or string.format("\\x%02x", string.byte(c))
	end)
	return `"{text}{if cut then "…" else ""}"`
end

local function stream(fd: number): string
	if fd == 0 then
		return "stdin"
	elseif fd == 1 then
		return "stdout"
	elseif fd == 2 then
		return "stderr"
	end
	return `file {fd}`
end

local function f64(mem: buffer, ptr: number): string
	local ok, value = pcall(buffer.readf64, mem, ptr)
	return if ok then tostring(value) else "?"
end

-- The calls whose first or second argument is a path, or whose first is a file.
local PATHS = {
	open = true,
	unlink = true,
	readlink = true,
	access = true,
	chdir = true,
	chmod = true,
	mkdir = true,
	rmdir = true,
	truncate = true,
}
local PATHS_AT = {
	openat = true,
	unlinkat = true,
	readlinkat = true,
	faccessat = true,
	faccessat2 = true,
	fchmodat = true,
	mkdirat = true,
	statx = true,
}
local STREAMS = {
	lseek = true,
	_llseek = true,
	close = true,
	dup = true,
	fchdir = true,
	fchmod = true,
	ftruncate = true,
	getdents64 = true,
}

local function describe(name: string, args: { number }, mem: buffer): string
	local a1, a2, a3, a4 = args[1] or 0, args[2] or 0, args[3] or 0, args[4] or 0
	if name == "write" then
		return `{quoted(mem, a2, a3) or hex(a2)} to {stream(a1)}`
	elseif name == "read" then
		return `from {stream(a1)} into {hex(a2)}, up to {thousands(a3)} bytes`
	elseif PATHS[name] then
		return quoted(mem, a1) or hex(a1)
	elseif PATHS_AT[name] then
		return quoted(mem, a2) or hex(a2)
	elseif name == "rename" or name == "link" or name == "symlink" then
		return `{quoted(mem, a1) or hex(a1)} to {quoted(mem, a2) or hex(a2)}`
	elseif name == "renameat" or name == "renameat2" or name == "linkat" then
		return `{quoted(mem, a2) or hex(a2)} to {quoted(mem, a4) or hex(a4)}`
	elseif name == "symlinkat" then
		return `{quoted(mem, a1) or hex(a1)} to {quoted(mem, a3) or hex(a3)}`
	elseif STREAMS[name] then
		return stream(a1)
	elseif name == "dup2" or name == "dup3" then
		return `{stream(a1)} to {stream(a2)}`
	elseif name == "getcwd" then
		return `into {hex(a1)}, up to {thousands(a2)} bytes`
	elseif name == "umask" then
		return string.format("0%o", a1)
	elseif name == "exit" or name == "exit_group" then
		return `with code {signed(a1)}`
	elseif name == "brk" then
		return if a1 == 0 then "asks where the heap ends" else `to {hex(a1)}`
	elseif name == "mmap" or name == "map_shadow_stack" then
		return bytes(a2)
	elseif name == "munmap" or name == "mprotect" then
		return `{bytes(a2)} at {hex(a1)}`
	elseif name == "mremap" then
		return `{bytes(a2)} at {hex(a1)} to {bytes(a3)}`
	elseif name == "arch_prctl" then
		return ""
	elseif name == "prctl" then
		return `option {a1}`
	elseif name == "clock_gettime" then
		return `clock {a1} into {hex(a2)}`
	elseif name == "wait" then
		return `{thousands(a1)} ms`
	elseif name == "find" then
		return quoted(mem, a1, a2) or hex(a1)
	end
	local field = quoted(mem, a2, a3) or hex(a2)
	if name == "getnum" then
		return `{field} of handle {a1}`
	elseif name == "setnum" then
		return `{field} of handle {a1} to {f64(mem, a4)}`
	end
	return `{field} of handle {a1} to ({f64(mem, a4)}, {f64(mem, a4 + 8)}, {f64(mem, a4 + 16)})`
end

local function outcome(name: string, result: number): string
	if result >= 4294967296 - 4095 then
		local errno = 4294967296 - result
		return `error {ERRNO[errno] or errno}`
	elseif name == "write" or name == "read" then
		return if result == 0 and name == "read" then "0 bytes, end of file" else bytes(result)
	elseif name == "open" or name == "openat" or name == "dup" then
		return `file {result}`
	elseif name == "find" then
		return if result == 0 then "not found" else `handle {result}`
	elseif name == "brk" or name == "mmap" or name == "mremap" or name == "map_shadow_stack" then
		return hex(result)
	end
	return tostring(signed(result))
end

local Dump = {}

--- The location to add to a short error: `fib.s:32-35, print_u64`, or nil without a debug table.
--- A debug build passes `pos`, the running instruction, for the exact line.
function Dump.where(program: Program, block: number, pos: number?): string?
	local debug = program.debug
	if not debug then
		return nil
	end
	if isWritten(program, block) then
		return `code the program wrote, at {hex(block)}`
	end
	local range = debug.lines[block]
	local name = label(debug, block)
	local line = pos and debug.source and debug.source[pos]
	local place = if line and line > 0
		then `{debug.file}:{line}`
		elseif line == 0 or not range or range[1] == 0 then "built-in prelude"
		elseif range[1] == range[2] then `{debug.file}:{range[1]}`
		else `{debug.file}:{range[1]}-{range[2]}`
	return if name then `{place}, {name}` else place
end

--- The function a block belongs to and its address, for the debug call ring.
function Dump.owner(program: Program, block: number): (string?, number)
	local debug = program.debug
	if not debug then
		return nil, block
	end
	return label(debug, block)
end

--- One line of the system call log: where it was made, the call as a sentence, and the result.
function Dump.syscall(
	program: Program,
	block: number,
	pos: number?,
	number: number,
	args: { number },
	result: number?,
	handled: boolean,
	mem: buffer
): string
	local debug = program.debug
	local place = ""
	if debug then
		local line = pos and debug.source and debug.source[pos]
		local range = debug.lines[block]
		place = if line and line > 0
			then `line {line}`
			elseif line == 0 or not range or range[1] == 0 then "prelude"
			elseif range[1] == range[2] then `line {range[1]}`
			else `lines {range[1]}–{range[2]}`
	end
	local name = (CALLS[program.arch] or {})[number] or BRIDGE[number]
	local text, arrow
	if not handled or not name then
		name = "syscall"
		text = `{number}({args[1] or 0}, {args[2] or 0}, {args[3] or 0})`
		arrow = if handled and result then tostring(signed(result)) else "not supported"
	else
		text = describe(name, args, mem)
		arrow = if result then outcome(name, result) else nil
	end
	local line = pad(place, math.max(12, width(place) + 1)) .. pad(name, math.max(7, #name + 1))
	if arrow then
		line ..= pad(text, math.max(40, width(text) + 1)) .. `→ {arrow}`
	else
		line ..= text
	end
	return line
end

--- The summary printed after a run that finished: exit code, where it ended, and totals.
function Dump.exit(
	program: Program,
	result: { exitCode: number, turns: number, yields: number, written: number },
	from: number?
): string
	local debug = program.debug
	local where = ""
	if debug and from then
		local name = label(debug, from)
		local range = debug.lines[from]
		if range and range[2] > 0 then
			where = `, ended in {name or "code"} on line {range[2]}`
		elseif name then
			where = `, ended in {name}, in the built-in prelude`
		end
	end
	local totals = {
		`printed {bytes(result.written)}`,
		`ran {thousands(result.turns)} {if result.turns == 1 then "block" else "blocks"}`,
	}
	if result.yields > 0 then
		table.insert(
			totals,
			`yielded {thousands(result.yields)} {if result.yields == 1 then "time" else "times"}`
		)
	end
	return table.concat({
		`✓ {if debug then debug.file else "program"} finished  {ARCH[program.arch] or program.arch}`,
		"",
		`  exit code {result.exitCode}{where}`,
		`  {table.concat(totals, " · ")}`,
		"",
	}, "\n")
end

--- The full crash text for a trap in `block`. A debug build passes `state` for the exact line and the rest.
-- Words from the stack pointer up, with return addresses and data labels named.
local function stack(program: Program, state: State, memorySize: number, tint: Tint): { string }?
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
	local size = if PAIRED[program.arch] then 8 else 4
	if at < program.dataBase or at >= memorySize then
		return nil
	end
	local names = debug.names or {}
	local rows: { { row: { string }, zeros: number } } = {}
	for k = 0, 7 do
		local addr = at + k * size
		if addr + size > memorySize then
			break
		end
		local lo = buffer.readu32(mem, addr)
		local hi = if size == 8 then buffer.readu32(mem, addr + 4) else 0
		local note = ""
		local call = if hi == 0 then callBefore(debug, lo) else nil
		if call and debug.source then
			local name = label(debug, lo)
			local line = debug.source[call]
			note = `return to {name or "?"}{if line > 0 then ` after line {line}` else ""}`
		elseif hi == 0 then
			note = pointer(program, lo) or ""
		end
		local value = if hi == 0
			then string.format("0x%x", lo)
			else string.format("0x%x%08x", hi, lo)
		local row = { `{names[sp] or "sp"}+{k * size}`, value, note }
		local last = rows[#rows]
		if lo == 0 and hi == 0 and last and last.zeros > 0 then
			last.zeros += 1
		elseif lo == 0 and hi == 0 then
			table.insert(rows, { row = row, zeros = 1 })
		else
			table.insert(rows, { row = row, zeros = 0 })
		end
	end
	local shown = {}
	for _, r in rows do
		if r.zeros > 1 then
			table.insert(shown, { r.row[1], `… {r.zeros} zero words` })
		else
			table.insert(shown, r.row)
		end
	end
	return columns(shown, 2, 3, {
		function(cell)
			return tint(DIM, cell)
		end,
		function(cell)
			return if string.find(cell, "^…") then tint(DIM, cell) else tint(CYAN, cell)
		end,
		function(cell)
			return if string.find(cell, "^return to") then cell else tint(GREEN, cell)
		end,
	})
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
		return if color then `{code}{text}{RESET}` else text
	end
	local debug = program.debug
	local out = {}
	local function add(line: string)
		table.insert(out, line)
	end
	local detailed = debug and state and debug.build == "debug"
	local build = if detailed then " · debug build" else ""
	add(
		`✕ {if debug then debug.file else "program"} crashed  {ARCH[program.arch] or program.arch}{build}`
	)
	local because = if detailed then why(program, trap, state :: State, memorySize, tint) else nil
	local fix = hint(trap, state, program, memorySize)
	add("")
	add(`error: {happened(trap, program, memorySize)}`)
	if fix and because then
		table.insert(because, "")
		table.insert(because, `  hint: {fix}`)
	elseif fix then
		because = { `  hint: {fix}` }
	end
	if debug then
		local range = debug.lines[block]
		local name = label(debug, block)
		local pos = state and state.pos
		local line = detailed and pos and debug.source and debug.source[pos]
		local within = if name then `, in {name}` else ""
		if isWritten(program, block) then
			add(`  --> code the program wrote, at {hex(block)}`)
		elseif line == 0 or not range or range[1] == 0 then
			local ring = if detailed then (state :: State).ring else {}
			local caller = nil
			for k = #ring, 1, -1 do
				if not ring[k].returned and ring[k].line > 0 then
					caller = ring[k]
					break
				end
			end
			local from = if caller
				then `, called from line {caller.line}, in {caller.caller}`
				else ""
			add(`  --> {name or "?"} (prelude){from}`)
			if caller then
				source(debug, add, caller.line - 1, caller.line + 1, caller.line, tint)
			end
		elseif line then
			add(`  --> line {line}{within}`)
			source(debug, add, line - 1, line + 1, line, tint)
		else
			add(`  --> {span(range[1], range[2])}{within}`)
			source(debug, add, range[1], range[2], nil, tint)
		end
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
		section("backtrace", path(d, block, s, tint))
		local hot = {}
		for _, line in because or {} do
			for word in string.gmatch(line, "[%w_]+") do
				hot[word] = true
			end
		end
		local ints, floats = registers(program, s, block, tint, hot)
		section("registers (nonzero)", ints)
		section("float registers", floats)
		section("stack", stack(program, s, memorySize, tint))
	else
		section(nil, because)
		add("")
		add("note: build with --debug for the exact line, cause and backtrace")
	end
	add("")
	local text = table.concat(out, "\n")
	return if color then Dump.paint(text) else text
end

--- Colors a crash dump for a terminal, the way `lasm build` colors build errors.
function Dump.paint(text: string): string
	local out = {}
	for i, line in string.split(text, "\n") do
		if i == 1 then
			local head, rest = string.match(line, "^(.-)(  .*)$")
			line = if head then `{BOLD_RED}{head}{RESET}{DIM}{rest}{RESET}` else line
		elseif string.find(line, "^error:") then
			line = `{BOLD_RED}error:{RESET}{string.sub(line, 7)}`
		elseif string.find(line, "^note:") then
			line = `{DIM}{line}{RESET}`
		elseif line ~= "" and string.sub(line, 1, 1) ~= " " then
			line = `{BOLD}{line}{RESET}`
		else
			line = string.gsub(line, "^  %-%->", `  {DIM}-->{RESET}`)
			line = string.gsub(line, "^  hint:", `  {YELLOW}hint:{RESET}`)
		end
		table.insert(out, line)
	end
	return table.concat(out, "\n")
end

return Dump
