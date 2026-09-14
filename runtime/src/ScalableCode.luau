--!strict
-- Reads SVE and SME machine code with the table of forms.
local FORMS = require("./ScalableForms")

local LANES = { "b", "h", "s", "d", "q" }
local BITS: { [string]: number } = { b = 8, h = 16, s = 32, d = 64, q = 128 }
local UPS: { [string]: number } = { T = 0, N = -1, O = -2, P = -3, W = 1, X = 2 }

--- An operand. `kind` says which fields it has: `z` and `p` registers, `r` and `f` ones, `v`
--- for a NEON register, `imm`, `mem` with a `base`, `za` and `zt`.
export type Operand = {
	kind: string,
	n: number,
	-- Bits in a lane, 0 if the text names none.
	bits: number,
	-- How many registers a list has, and how far apart.
	count: number,
	step: number,
	-- One lane, or a tile's or a predicate's first slice.
	index: number?,
	-- `m` or `z` after a predicate, `h` or `v` in a tile, or the kind of shift or extend.
	how: string?,
	-- A constant, in two words.
	lo: number,
	hi: number,
	value: number,
	-- The register that picks a slice, and how many slices.
	by: number?,
	slices: number,
	base: Operand?,
	offset: Operand?,
	shift: number,
}

type Hole = (code: number) -> string?
type Part = string | Hole | number
type Row = { base: number, mask: number, sizes: string, parts: { Part } }

local extract = bit32.extract

local ScalableCode = {}

local function shown(x: number): string
	return string.format("%.17g", x)
end

-- The 64-bit pattern `N:immr:imms` stands for.
local function pattern(field: number): string?
	local n, turn, size = extract(field, 12), extract(field, 6, 6), extract(field, 0, 6)
	local top = 31 - bit32.countlz(n * 64 + 63 - size)
	if top < 1 then
		return nil
	end
	local bits = 2 ^ top
	local ones = size % bits + 1
	turn %= bits
	if ones == bits then
		return nil
	end
	local lo, hi = 0, 0
	for bit = 0, 63 do
		if (bit + turn) % bits < ones then
			if bit < 32 then
				lo += 2 ^ bit
			else
				hi += 2 ^ (bit - 32)
			end
		end
	end
	return string.format("M%08x%08x", hi, lo)
end

local SPECIAL: { [string]: (code: number) -> string? } = {
	zero = function()
		return "0"
	end,
	half5 = function(code)
		return if extract(code, 5) == 1 then "1" else "0.5"
	end,
	half1 = function(code)
		return if extract(code, 5) == 1 then "2" else "0.5"
	end,
	one5 = function(code)
		return if extract(code, 5) == 1 then "1" else "0"
	end,
	float5 = function(code)
		local power = bit32.bxor(extract(code, 9, 3), 4) - 3
		local x = (16 + extract(code, 5, 4)) / 16 * 2 ^ power
		return shown(if extract(code, 12) == 1 then -x else x)
	end,
	wide5 = function(code)
		return shown(extract(code, 5, 8) * 256 ^ extract(code, 13))
	end,
	swide5 = function(code)
		local x = extract(code, 5, 8)
		return shown((if x > 127 then x - 256 else x) * 256 ^ extract(code, 13))
	end,
	mask5 = function(code)
		return pattern(extract(code, 5, 13))
	end,
}

local WIDTHS: { [string]: number } = { zero = 0, float5 = 8, wide5 = 9, swide5 = 9, mask5 = 13 }

-- A number in a form, and the bits it takes.
local function hole(text: string): (Hole, number)
	local special = SPECIAL[text]
	if special then
		local count = WIDTHS[text] or 1
		return special, if count == 0 then 0 else bit32.lshift(2 ^ count - 1, 5)
	end
	local plus, sign, rest = string.match(text, "^(%d+)([%+%-])(.*)$")
	local body, times = string.match(rest or text, "^(.-)%*(%d+)$")
	body = body or rest or text
	local start, scale = tonumber(plus or 0) :: number, tonumber(times or 1) :: number
	if sign == "-" then
		scale = -scale
	end
	local signed = string.find(body, "s$") ~= nil
	local limited = string.find(body, "!$") ~= nil
	local runs: { { number } } = {}
	local total, mask = 0, 0
	for run in string.gmatch((string.gsub(body, "[s!]$", "")), "[^,]+") do
		local low, count = string.match(run, "^(%d+)%.?(%d*)$")
		local bits = if low then tonumber(if count == "" then 5 else count) :: number else 1
		table.insert(runs, { tonumber(low or -1) :: number, bits, total })
		if low then
			mask = bit32.bor(mask, bit32.lshift(2 ^ bits - 1, tonumber(low) :: number))
		end
		total += bits
	end
	return function(code)
		local x = 0
		for _, run in runs do
			if run[1] >= 0 then
				x += extract(code, run[1], run[2]) * 2 ^ run[3]
			end
		end
		if limited and x == 31 then
			return nil
		elseif signed and x >= 2 ^ (total - 1) then
			x -= 2 ^ total
		end
		return shown(start + scale * x)
	end,
		mask
end

local function row(line: string): Row
	local code, sizes, text = string.match(line, "^(%x+) (%d*) ?(.*)$")
	local parts: { Part } = {}
	local free = if sizes == "" then 0 else 0xC00000
	local at = 1
	text = text or ""
	while true do
		local open = string.find(text, "[<%.]", at)
		if not open then
			break
		end
		if string.sub(text, open, open) == "<" then
			table.insert(parts, string.sub(text, at, open - 1))
			local close = string.find(text, ">", open, true) :: number
			local read, mask = hole(string.sub(text, open + 1, close - 1))
			free = bit32.bor(free, mask)
			table.insert(parts, read)
			at = close + 1
		else
			table.insert(parts, string.sub(text, at, open))
			local up = UPS[string.sub(text, open + 1, open + 1)]
			at = open + 1
			if up then
				table.insert(parts, up)
				at += 1
			end
		end
	end
	table.insert(parts, string.sub(text, at))
	return {
		base = tonumber(code, 16) :: number,
		mask = bit32.bnot(free),
		sizes = sizes or "",
		parts = parts,
	}
end

local function render(form: Row, code: number): string?
	local out = {}
	for _, part in form.parts do
		local text: string?
		if type(part) == "string" then
			text = part
		elseif type(part) == "number" then
			text = LANES[extract(code, 22, 2) + part + 1]
		else
			text = part(code)
		end
		if not text then
			return nil
		end
		table.insert(out, text)
	end
	return table.concat(out)
end

local function new(kind: string, n: number): Operand
	local op: Operand = {
		kind = kind,
		n = n,
		bits = 0,
		count = 1,
		step = 1,
		lo = 0,
		hi = 0,
		value = 0,
		slices = 1,
		shift = 0,
	}
	return op
end

local function number(text: string?): number
	return tonumber(text or "0") or 0
end

local operand: (text: string) -> Operand

local function address(text: string): Operand
	local op = new("mem", 0)
	local base, rest = string.match(text, "^([^,]+),? ?(.*)$")
	op.base = operand(base :: string)
	if rest ~= "" then
		local offset, how = string.match(rest :: string, "^([^,]+),? ?(.*)$")
		op.offset = operand(offset :: string)
		local kind, by = string.match(how :: string, "^(%a+) ?#?(%w*)$")
		op.how = kind
		op.shift = number(by)
	end
	return op
end

local function tile(text: string): Operand
	local op = new("za", 0)
	local rows = string.match(text, "^za#(%d+)$")
	if rows then
		op.value = number(rows)
		return op
	end
	local n, way, lane = string.match(text, "^za(%d*)([hv]?)%.?(%a?)")
	op.n, op.bits = number(n), BITS[lane or ""] or 0
	op.how = if way == "" then nil else way
	local w, first, last = string.match(text, "%[w(%d+), (%d+):?(%d*)")
	if w then
		op.by, op.index = number(w), number(first)
		op.slices = if last == "" then 1 else number(last) - number(first) + 1
	end
	local group = string.match(text, "vgx(%d)")
	op.count = if group then number(group) else 1
	return op
end

-- One operand from its text.
function operand(text: string): Operand
	local first = string.sub(text, 1, 1)
	if first == "{" then
		local inner, count, step = string.match(text, "^{([^*]+)%*?(%d*)%+?(%d*)}$")
		local op = operand(inner :: string)
		op.count = if count == "" then 1 else number(count)
		op.step = if step == "" then 1 else number(step)
		return op
	elseif first == "[" then
		return address(string.sub(text, 2, -2))
	elseif string.sub(text, 1, 2) == "za" then
		return tile(text)
	elseif string.sub(text, 1, 2) == "zt" then
		local op = new("zt", 0)
		op.index = tonumber(string.match(text, "%[(%d+)%]") or "") or nil
		return op
	elseif first == "z" then
		local n, lane, index = string.match(text, "^z(%d+)%.?(%a?)%[?(%d*)")
		local op = new("z", number(n))
		op.bits = BITS[lane or ""] or 0
		op.index = if index == "" then nil else number(index)
		return op
	elseif first == "p" then
		local n, rest = string.match(text, "^pn?(%d+)(.*)$")
		local op = new(if string.sub(text, 2, 2) == "n" then "pn" else "p", number(n))
		op.how = string.match(rest :: string, "^/(%a)")
		op.bits = BITS[string.match(rest :: string, "^%.(%a)") or ""] or 0
		local w, index = string.match(rest :: string, "%[w(%d+), (%d+)%]")
		op.by = if w then number(w) else nil
		op.index = tonumber(index or string.match(rest :: string, "%[(%d+)%]") or "") or nil
		return op
	elseif first == "x" or first == "w" then
		local op = new("r", number(string.sub(text, 2)))
		op.bits = if first == "x" then 64 else 32
		return op
	elseif first == "v" and string.sub(text, 2, 2) ~= "l" then
		local n, lane = string.match(text, "^v(%d+)%.%d+(%a)$")
		local op = new("v", number(n))
		op.bits = BITS[lane :: string]
		return op
	elseif BITS[first] then
		local op = new("f", number(string.sub(text, 2)))
		op.bits = BITS[first]
		return op
	end
	local op = new("imm", 0)
	local high, low = string.match(text, "^#M(%x%x%x%x%x%x%x%x)(%x+)$")
	if high then
		op.hi, op.lo = tonumber(high, 16) :: number, tonumber(low, 16) :: number
		return op
	end
	op.value = number(string.match(text, "(%-?[%d%.e%-]+)$"))
	op.lo = op.value % 4294967296
	op.hi = if op.value < 0 then 0xFFFFFFFF else 0
	return op
end

--- `add z<1>.s, p<0>/m, ...` taken apart; commas in brackets don't count.
local function split(text: string): (string, { Operand })
	local name, rest = string.match(text, "^(%w+) ?(.*)$")
	local ops: { Operand } = {}
	local depth, from = 0, 1
	local all = (rest :: string) .. ","
	for at = 1, #all do
		local c = string.sub(all, at, at)
		if c == "[" or c == "{" then
			depth += 1
		elseif c == "]" or c == "}" then
			depth -= 1
		elseif c == "," and depth == 0 then
			local part = string.gsub(string.sub(all, from, at - 1), "^ ", "")
			if part ~= "" then
				table.insert(ops, operand(part))
			end
			from = at + 1
		end
	end
	return name :: string, ops
end

--- Gives a function that takes an instruction apart: its name and operands, or nil if the table
--- doesn't have it.
function ScalableCode.new(): (code: number) -> (string?, { Operand })
	-- By the top byte, which every form has whole.
	local lines: { [string]: { string } } = {}
	local function sorted()
		for line in string.gmatch(FORMS, "[^\n]+") do
			local key = string.sub(line, 1, 2)
			local group = lines[key] or {}
			lines[key] = group
			table.insert(group, line)
		end
	end
	local rows: { [string]: { Row } } = {}
	return function(code)
		if next(lines) == nil then
			sorted()
		end
		local key = string.format("%02x", code // 0x1000000)
		local group = rows[key]
		if not group then
			group = {}
			for _, line in lines[key] or {} do
				table.insert(group, row(line))
			end
			rows[key] = group
		end
		local best: string?, most = nil, -1
		for _, form in group do
			if bit32.band(code, form.mask) == form.base then
				local size = tostring(extract(code, 22, 2))
				if form.sizes == "" or string.find(form.sizes, size, 1, true) then
					local fixed = 0
					local mask = form.mask
					while mask > 0 do
						fixed += mask % 2
						mask //= 2
					end
					local text = if fixed > most then render(form, code) else nil
					if text then
						best, most = text, fixed
					end
				end
			end
		end
		if not best then
			return nil, {}
		end
		return split(best)
	end
end

return ScalableCode
