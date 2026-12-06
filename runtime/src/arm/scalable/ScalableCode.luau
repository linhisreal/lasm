--!strict
const FORMS = require("./ScalableForms")

const TWO_32 = 4294967296
const LANES = { "b", "h", "s", "d", "q" }
const BITS: { [string]: number } = { b = 8, h = 16, s = 32, d = 64, q = 128 }
const UPS: { [string]: number } = { T = 0, N = -1, O = -2, P = -3, W = 1, X = 2 }

-- `kind` is `z`, `p`, `r`, `f`, `v` for a NEON register, `imm`, `mem`, `za` or `zt`.
export type Operand = {
	kind: string,
	n: number,
	bits: number,
	count: number,
	step: number,
	index: number?,
	-- `m` or `z` after a predicate, `h` or `v` in a tile, or the kind of shift or extend.
	how: string?,
	lo: number,
	hi: number,
	value: number,
	by: number?,
	slices: number,
	base: Operand?,
	offset: Operand?,
	shift: number,
}

type Hole = (code: number) -> string?
type Part = string | Hole | number
type Row = { base: number, mask: number, sizes: string, parts: { Part } }

const extract = bit32.extract
const band, bnot, bor, bxor, countlz, lshift =
	bit32.band,
	bit32.bnot,
	bit32.bor,
	bit32.bxor,
	bit32.countlz,
	bit32.lshift

const function shown(x: number): string
	return string.format("%.17g", x)
end

const function pattern(field: number): string?
	local n, turn, size = extract(field, 12), extract(field, 6, 6), extract(field, 0, 6)
	const top = 31 - countlz(n * 64 + 63 - size)
	if top < 1 then
		return nil
	end
	const bits = 2 ^ top
	const ones = size % bits + 1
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

const SPECIAL: { [string]: (code: number) -> string? } = {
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
		const power = bxor(extract(code, 9, 3), 4) - 3
		const x = (16 + extract(code, 5, 4)) / 16 * 2 ^ power
		return shown(if extract(code, 12) == 1 then -x else x)
	end,
	wide5 = function(code)
		return shown(extract(code, 5, 8) * 256 ^ extract(code, 13))
	end,
	swide5 = function(code)
		const x = extract(code, 5, 8)
		return shown((if x > 127 then x - 256 else x) * 256 ^ extract(code, 13))
	end,
	mask5 = function(code)
		return pattern(extract(code, 5, 13))
	end,
}

const WIDTHS: { [string]: number } = { zero = 0, float5 = 8, wide5 = 9, swide5 = 9, mask5 = 13 }

const function hole(text: string): (Hole, number)
	const special = SPECIAL[text]
	if special then
		const count = WIDTHS[text] or 1
		return special, if count == 0 then 0 else lshift(2 ^ count - 1, 5)
	end
	const plus, sign, rest = string.match(text, "^(%d+)([%+%-])(.*)$")
	local body, times = string.match(rest or text, "^(.-)%*(%d+)$")
	body = body or rest or text
	local start, scale = tonumber(plus or 0) :: number, tonumber(times or 1) :: number
	if sign == "-" then
		scale = -scale
	end
	const signed = string.find(body, "s$") ~= nil
	const limited = string.find(body, "!$") ~= nil
	const runs: { { number } } = {}
	local total, mask = 0, 0
	for run in string.gmatch((string.gsub(body, "[s!]$", "")), "[^,]+") do
		const low, count = string.match(run, "^(%d+)%.?(%d*)$")
		const bits = if low then tonumber(if count == "" then 5 else count) :: number else 1
		table.insert(runs, { tonumber(low or -1) :: number, bits, total })
		if low then
			mask = bor(mask, lshift(2 ^ bits - 1, tonumber(low) :: number))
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
	end, mask
end

const function row(line: string): Row
	local code, sizes, text = string.match(line, "^(%x+) (%d*) ?(.*)$")
	const parts: { Part } = {}
	local free = if sizes == "" then 0 else 0xC00000
	local at = 1
	text = text or ""
	while true do
		const open = string.find(text, "[<%.]", at)
		if not open then
			break
		end
		if string.sub(text, open, open) == "<" then
			table.insert(parts, string.sub(text, at, open - 1))
			const close = string.find(text, ">", open, true) :: number
			const read, mask = hole(string.sub(text, open + 1, close - 1))
			free = bor(free, mask)
			table.insert(parts, read)
			at = close + 1
		else
			table.insert(parts, string.sub(text, at, open))
			const up = UPS[string.sub(text, open + 1, open + 1)]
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
		mask = bnot(free),
		sizes = sizes or "",
		parts = parts,
	}
end

const function render(form: Row, code: number): string?
	const out = {}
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

const function blank(kind: string, n: number): Operand
	const op: Operand = {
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

const function number(text: string?): number
	return tonumber(text or "0") or 0
end

local operand: (text: string) -> Operand

const function address(text: string): Operand
	const op = blank("mem", 0)
	const base, rest = string.match(text, "^([^,]+),? ?(.*)$")
	op.base = operand(base :: string)
	if rest ~= "" then
		const offset, how = string.match(rest :: string, "^([^,]+),? ?(.*)$")
		op.offset = operand(offset :: string)
		const kind, by = string.match(how :: string, "^(%a+) ?#?(%w*)$")
		op.how = kind
		op.shift = number(by)
	end
	return op
end

const function tile(text: string): Operand
	const op = blank("za", 0)
	const rows = string.match(text, "^za#(%d+)$")
	if rows then
		op.value = number(rows)
		return op
	end
	const n, way, lane = string.match(text, "^za(%d*)([hv]?)%.?(%a?)")
	op.n, op.bits = number(n), BITS[lane or ""] or 0
	op.how = if way == "" then nil else way
	const w, first, last = string.match(text, "%[w(%d+), (%d+):?(%d*)")
	if w then
		op.by, op.index = number(w), number(first)
		op.slices = if last == "" then 1 else number(last) - number(first) + 1
	end
	const group = string.match(text, "vgx(%d)")
	op.count = if group then number(group) else 1
	return op
end

function operand(text: string): Operand
	const first = string.sub(text, 1, 1)
	if first == "{" then
		const inner, count, step = string.match(text, "^{([^*]+)%*?(%d*)%+?(%d*)}$")
		const op = operand(inner :: string)
		op.count = if count == "" then 1 else number(count)
		op.step = if step == "" then 1 else number(step)
		return op
	elseif first == "[" then
		return address(string.sub(text, 2, -2))
	elseif string.sub(text, 1, 2) == "za" then
		return tile(text)
	elseif string.sub(text, 1, 2) == "zt" then
		const op = blank("zt", 0)
		op.index = tonumber(string.match(text, "%[(%d+)%]") or "") or nil
		return op
	elseif first == "z" then
		const n, lane, index = string.match(text, "^z(%d+)%.?(%a?)%[?(%d*)")
		const op = blank("z", number(n))
		op.bits = BITS[lane or ""] or 0
		op.index = if index == "" then nil else number(index)
		return op
	elseif first == "p" then
		const n, rest = string.match(text, "^pn?(%d+)(.*)$")
		const op = blank(if string.sub(text, 2, 2) == "n" then "pn" else "p", number(n))
		op.how = string.match(rest :: string, "^/(%a)")
		op.bits = BITS[string.match(rest :: string, "^%.(%a)") or ""] or 0
		const w, index = string.match(rest :: string, "%[w(%d+), (%d+)%]")
		op.by = if w then number(w) else nil
		op.index = tonumber(index or string.match(rest :: string, "%[(%d+)%]") or "") or nil
		return op
	elseif first == "x" or first == "w" then
		const op = blank("r", number(string.sub(text, 2)))
		op.bits = if first == "x" then 64 else 32
		return op
	elseif first == "v" and string.sub(text, 2, 2) ~= "l" then
		const n, lane = string.match(text, "^v(%d+)%.%d+(%a)$")
		const op = blank("v", number(n))
		op.bits = BITS[lane :: string]
		return op
	elseif BITS[first] then
		const op = blank("f", number(string.sub(text, 2)))
		op.bits = BITS[first]
		return op
	end
	const op = blank("imm", 0)
	const high, low = string.match(text, "^#M(%x%x%x%x%x%x%x%x)(%x+)$")
	if high then
		op.hi, op.lo = tonumber(high, 16) :: number, tonumber(low, 16) :: number
		return op
	end
	op.value = number(string.match(text, "(%-?[%d%.e%-]+)$"))
	op.lo = op.value % TWO_32
	op.hi = if op.value < 0 then 0xFFFFFFFF else 0
	return op
end

const function split(text: string): (string, { Operand })
	const name, rest = string.match(text, "^(%w+) ?(.*)$")
	const ops: { Operand } = {}
	local depth, from = 0, 1
	const all = (rest :: string) .. ","
	for at = 1, #all do
		const c = string.sub(all, at, at)
		if c == "[" or c == "{" then
			depth += 1
		elseif c == "]" or c == "}" then
			depth -= 1
		elseif c == "," and depth == 0 then
			const part = string.gsub(string.sub(all, from, at - 1), "^ ", "")
			if part ~= "" then
				table.insert(ops, operand(part))
			end
			from = at + 1
		end
	end
	return name :: string, ops
end

export function new(): (code: number) -> (string?, { Operand })
	-- By the top byte, which every form has whole.
	const lines: { [string]: { string } } = {}
	const function sorted()
		for line in string.gmatch(FORMS, "[^\n]+") do
			const key = string.sub(line, 1, 2)
			const group = lines[key] or {}
			lines[key] = group
			table.insert(group, line)
		end
	end

	const rows: { [string]: { Row } } = {}
	return function(code)
		if next(lines) == nil then
			sorted()
		end
		const key = string.format("%02x", code // 0x1000000)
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
			if band(code, form.mask) == form.base then
				const size = tostring(extract(code, 22, 2))
				if form.sizes == "" or string.find(form.sizes, size, 1, true) then
					local fixed = 0
					local mask = form.mask
					while mask > 0 do
						fixed += mask % 2
						mask //= 2
					end
					const text = if fixed > most then render(form, code) else nil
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
