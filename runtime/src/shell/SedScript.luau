--!strict
const Regex = require("./Regex")

export type Address = {
	kind: "line" | "last" | "regex" | "step" | "more" | "multiple",
	number: number,
	step: number,
	-- Nothing stands for the last one used.
	regex: Regex.Regex?,
}
-- A piece of a replacement: a text, a group (0 is the whole match) or a change of case.
export type Piece = { text: string?, group: number?, case: string? }
export type Command = {
	name: string,
	from: Address?,
	to: Address?,
	negated: boolean,
	text: string,
	number: number?,
	-- For `{`, `b`, `t` and `T`: where to go on.
	target: number,
	regex: Regex.Regex?,
	pieces: { Piece },
	all: boolean,
	prints: boolean,
	runs: boolean,
	map: { [string]: string },
	-- The line that ends a range that began, and whether one did.
	open: boolean,
	used: boolean,
	stop: number?,
}
export type Chunk = { text: string, file: string? }

const COMMANDS = "={}abcdDeFgGhHilnNpPqQrRstTvwWxyz:#"
const CODES = { a = "\a", f = "\f", n = "\n", r = "\r", t = "\t", v = "\v" }

export function parse(
	chunks: { Chunk },
	extended: boolean,
	wide: boolean
): ({ Command }?, string?, number)
	-- The commands, or what is wrong and the status for it.
	const starts: { number } = {}
	local script = ""
	for _, chunk in chunks do
		table.insert(starts, #script + 1)
		script ..= chunk.text .. "\n"
	end
	local at = 1

	const function wrong(why: string, place: number?): never
		-- `place` counts from the start of the whole script, 0 for none.
		const spot = place or at - 1
		local which = 1
		for k, start in starts do
			if start <= math.max(math.min(spot, #script - 1), 1) then
				which = k
			end
		end
		const chunk = chunks[which]
		const inside = math.min(spot - starts[which] + 1, #chunk.text)
		if chunk.file then
			const _, line = string.gsub(
				string.sub(chunk.text, 1, math.max(inside - 1, 0)),
				"\n",
				""
			)
			error({ why = `file {chunk.file} line {line + 1}: {why}` }, 0)
		end
		error({ why = `-e expression #{which}, char {math.max(inside, 0)}: {why}` }, 0)
	end

	const function char(): string
		return string.sub(script, at, at)
	end

	const function blanks(also: string?)
		at = string.find(script, `[^ \t\r\f\v{also or ""}]`, at) or #script + 1
	end

	const function digits(): number?
		const text = string.match(script, "^%d+", at)
		at += #(text or "")
		return tonumber(text)
	end

	const function code(text: string, from: number): (string?, number)
		-- The character that an escape at `from`, after its backslash, stands for, and its length.
		const c = string.sub(text, from, from)
		if CODES[c] then
			return CODES[c], 1
		elseif c == "c" and from < #text then
			const key = string.byte(string.upper(string.sub(text, from + 1, from + 1)))
			return string.char(bit32.bxor(key, 0x40) % 256), 2
		end
		const form = if c == "d" then
				"^%d%d?%d?"
			elseif c == "o" then
				"^[0-7][0-7]?[0-7]?"
			elseif c == "x" then
				"^%x%x?"
			else
				nil
		const found = if form then string.match(text, form, from + 1) else nil
		if not found then
			return nil, 0
		end
		const base = if c == "d" then 10 elseif c == "o" then 8 else 16
		return string.char((tonumber(found, base) or 0) % 256), 1 + #found
	end

	const function part(mark: string, regex: boolean, what: string): string
		-- What is up to the next delimiter, with the escaped ones plain.
		const out: { string } = {}
		local inside = 0
		while true do
			const c = char()
			if c == "" or at >= #script or c == "\n" and regex and inside == 0 then
				wrong(what)
			elseif inside > 0 then
				-- A set, where the delimiter is a character like any other.
				const class = string.match(script, "^%[([:.=])", at)
				const stop = if class then string.find(script, class .. "]", at + 2, true) else nil
				if stop then
					table.insert(out, string.sub(script, at, stop + 1))
					at = stop + 2
					continue
				elseif c == "]" and at > inside then
					inside = 0
				elseif c == "\\" and string.sub(script, at + 1, at + 1) ~= "]" then
					const new, size = code(script, at + 1)
					if new then
						table.insert(out, new)
						at += 1 + size
						continue
					end
				end
			elseif c == mark then
				at += 1
				return table.concat(out)
			elseif c == "\\" then
				const next = string.sub(script, at + 1, at + 1)
				if next == mark then
					table.insert(out, if regex then mark else (if mark == "&" then "\\&" else mark))
					at += 2
					continue
				elseif not regex then
					table.insert(out, c .. next)
					at += 2
					continue
				end
				const new, size = code(script, at + 1)
				if new then
					const special = string.find(new, "^[%*%.%[%]\\%^%$]$")
						or extended and string.find(new, "^[%+%?%(%){}|]$")
					table.insert(out, if special and next ~= "n" then "\\" .. new else new)
					at += 1 + size
				else
					table.insert(out, c .. next)
					at += 2
				end
				continue
			elseif regex and c == "[" then
				-- A `]` right after the start belongs to the set.
				inside = at + 1 + (if string.sub(script, at + 1, at + 1) == "^" then 1 else 0)
				if inside > at + 1 then
					table.insert(out, c)
					at += 1
				end
				table.insert(out, char())
				at += 1
				continue
			end
			table.insert(out, c)
			at += 1
		end
	end

	const function compiled(text: string, fold: boolean, lines: boolean): Regex.Regex?
		if text == "" then
			return nil
		end
		const regex, why = Regex.compile({ text }, {
			extended = extended,
			fold = fold,
			lines = lines,
			strict = true,
			wide = wide,
		})
		if not regex then
			wrong(why or "")
		end
		return regex
	end

	const function address(second: boolean): Address?
		const c = char()
		const new: Address = { kind = "line", number = 0, step = 0, regex = nil }
		if string.find(c, "^%d$") then
			new.number = digits() or 0
			blanks()
			if char() == "~" and not second then
				at += 1
				blanks()
				new.step = digits() or 0
				new.kind = if new.step > 0 then "step" else "line"
			end
		elseif c == "$" then
			at += 1
			new.kind = "last"
		elseif second and (c == "+" or c == "~") then
			at += 1
			new.kind = if c == "+" then "more" else "multiple"
			new.number = digits() or wrong("expected newer version of sed")
		elseif c == "/" or c == "\\" then
			at += 1
			if c == "\\" then
				at += 1
			end
			const mark = string.sub(script, at - 1, at - 1)
			const text = part(mark, true, "unterminated address regex")
			local fold, lines = false, false
			while true do
				blanks()
				if char() == "I" then
					fold = true
				elseif char() == "M" then
					lines = true
				else
					break
				end
				at += 1
			end
			new.kind, new.regex = "regex", compiled(text, fold, lines)
		else
			return nil
		end
		return new
	end

	const function pieces(text: string): { Piece }
		const all: { Piece } = {}
		local plain = ""
		const function add(piece: Piece)
			if plain ~= "" then
				table.insert(all, { text = plain })
				plain = ""
			end
			table.insert(all, piece)
		end
		local k = 1
		while k <= #text do
			const c = string.sub(text, k, k)
			const next = string.sub(text, k + 1, k + 1)
			k += 1
			if c == "&" then
				add({ group = 0 })
			elseif c ~= "\\" or next == "" then
				plain ..= c
			else
				const new, size = code(text, k)
				if string.find(next, "^%d$") then
					add({ group = tonumber(next) })
					k += 1
				elseif string.find(next, "^[LUElu]$") then
					add({ case = next })
					k += 1
				elseif new then
					plain ..= new
					k += size
				else
					plain ..= next
					k += 1
				end
			end
		end
		if plain ~= "" then
			table.insert(all, { text = plain })
		end
		return all
	end

	const function finish()
		-- What may be after a command.
		blanks()
		const c = char()
		if c == ";" or c == "\n" then
			at += 1
		elseif c ~= "" and c ~= "}" and c ~= "#" then
			wrong("extra characters after command", at)
		end
	end

	const function insertion(name: string): string
		blanks()
		if at >= #script then
			wrong("expected \\ after `a', `c' or `i'")
		end
		if char() == "\\" then
			const rest = string.match(script, "^\\[ \t]*\n()", at)
			if rest then
				at = tonumber(rest) :: number
				if at > #script then
					return ""
				end
			else
				at += 1
			end
		elseif char() == "\n" then
			wrong("expected \\ after `a', `c' or `i'")
		end
		const out = {}
		while true do
			const c = char()
			at += 1
			if c == "\\" then
				const new, size = code(script, at)
				if new and char() ~= "\n" then
					table.insert(out, new)
					at += size
				else
					table.insert(out, char())
					at += 1
				end
			elseif c == "\n" or c == "" then
				return table.concat(out) .. "\n"
			else
				table.insert(out, c)
			end
		end
	end

	const function file(): string
		blanks()
		const text = string.match(script, "^[^\n]*", at) or ""
		if text == "" then
			wrong("missing filename in r/R/w/W commands")
		end
		at += #text + 1
		return text
	end

	const function substitution(new: Command)
		const mark = char()
		at += 1
		const missing = "unterminated `s' command"
		const text = part(mark, true, missing)
		new.pieces = pieces(part(mark, false, missing))
		local fold, lines = false, false
		while true do
			const c = char()
			at += 1
			if c == "g" then
				if new.all then
					wrong("multiple `g' options to `s' command")
				end
				new.all = true
			elseif c == "p" then
				if new.prints then
					wrong("multiple `p' options to `s' command")
				end
				new.prints = true
			elseif c == "e" then
				new.runs = true
			elseif c == "i" or c == "I" then
				fold = true
			elseif c == "m" or c == "M" then
				lines = true
			elseif string.find(c, "^%d$") then
				at -= 1
				if new.number then
					wrong("multiple number options to `s' command", at)
				end
				new.number = digits()
				if new.number == 0 then
					wrong("number option to `s' command may not be zero")
				end
			elseif c == "w" then
				new.text = file()
				break
			elseif c == "}" or c == "#" then
				at -= 1
				break
			elseif c == "\n" or c == ";" or c == "" then
				break
			elseif not string.find(c, "^%s$") then
				wrong("unknown option to `s'")
			end
		end
		const back = at
		new.regex = compiled(text, fold, lines)
		at = back
		for _, piece in new.pieces do
			const group = piece.group
			if group and new.regex and group > new.regex.groups then
				at = if string.sub(script, at - 1, at - 1) == "\n" then at - 1 else at
				wrong(`invalid reference \\{group} on \`s' command's RHS`)
			end
		end
	end

	const function mapping(new: Command)
		const mark = char()
		at += 1
		const missing = "unterminated `y' command"
		const function characters(text: string): { string }
			const all = {}
			local k = 1
			while k <= #text do
				local c: string = string.sub(text, k, k)
				k += 1
				if c == "\\" then
					const known, size = code(text, k)
					const next = string.sub(text, k, k)
					if known then
						c = known
						k += size
					elseif next == "\\" then
						k += 1
					end
				elseif wide then
					const more = string.match(text, "^[\x80-\xBF]+", k)
					if more and string.byte(c) >= 0xC2 then
						c = c :: string .. more
						k += #more
					end
				end
				table.insert(all, c)
			end
			return all
		end
		const from = characters(part(mark, false, missing))
		const to = characters(part(mark, false, missing))
		if #from ~= #to then
			wrong("strings for `y' command are different lengths")
		end
		for k, c in from do
			new.map[c] = new.map[c] or to[k]
		end
		finish()
	end

	const all: { Command } = {}
	const blocks: { number } = {}
	const labels: { [string]: number } = {}

	const function command()
		const new: Command = {
			name = "",
			from = address(false),
			to = nil,
			negated = false,
			text = "",
			number = nil,
			target = 0,
			regex = nil,
			pieces = {},
			all = false,
			prints = false,
			runs = false,
			map = {},
			open = false,
			used = false,
			stop = nil,
		}
		blanks()
		const first = new.from
		if first and char() == "," then
			at += 1
			blanks()
			new.to = address(true)
			if not new.to then
				at += 1
				wrong("unexpected `,'")
			end
			blanks()
		end
		if first and first.kind == "line" and first.number == 0 then
			if not new.to or (new.to :: Address).kind ~= "regex" then
				wrong("invalid usage of line address 0", at)
			end
			new.open, new.used = true, true
		end
		while char() == "!" do
			at += 1
			if new.negated then
				wrong("multiple `!'s")
			end
			new.negated = true
			blanks()
		end
		const name = char()
		at += 1
		if name == "\n" or name == "" then
			at -= 1
			wrong("missing command")
		elseif not string.find(COMMANDS, name, 1, true) then
			wrong(`unknown command: \`{name}'`)
		elseif name == "#" then
			if first then
				wrong("comments don't accept any addresses")
			end
			at = (string.find(script, "\n", at, true) or #script) + 1
			return
		end
		if new.to and (name == "q" or name == "Q") then
			wrong("command only uses one address")
		end
		new.name = name
		table.insert(all, new)
		if name == "{" then
			table.insert(blocks, #all)
		elseif name == "}" then
			if first then
				wrong("} doesn't want any addresses")
			end
			const start = table.remove(blocks)
			if not start then
				wrong("unexpected `}'")
			end
			all[start :: number].target = #all
			finish()
		elseif name == ":" then
			if first then
				wrong(": doesn't want any addresses")
			end
			blanks()
			const label = string.match(script, "^[^%s;]+", at)
			if not label then
				wrong('":" lacks a label')
			end
			labels[label :: string] = #all
			at += #(label :: string)
			at = (string.find(script, "[\n;]", at) or #script) + 1
		elseif name == "b" or name == "t" or name == "T" then
			blanks()
			new.text = string.match(script, "^[^%s;]*", at) or ""
			at += #new.text
			finish()
		elseif name == "a" or name == "i" or name == "c" then
			new.text = insertion(name)
		elseif name == "e" then
			blanks()
			new.text = string.match(script, "^[^\n]*", at) or ""
			at += #new.text + 1
		elseif string.find(name, "^[rRwW]$") then
			new.text = file()
		elseif name == "s" then
			substitution(new)
		elseif name == "y" then
			mapping(new)
		else
			if string.find(name, "^[qQlL]$") then
				blanks()
				new.number = digits()
			elseif name == "v" then
				at = string.find(script, "[\n;]", at) or #script
			end
			finish()
		end
	end

	const function read(): { Command }
		while true do
			blanks("\n;")
			if at > #script then
				break
			end
			command()
		end
		if #blocks > 0 then
			wrong("unmatched `{'", starts[1] - 1)
		end
		for _, one in all do
			if string.find(one.name, "^[btT]$") then
				if one.text ~= "" and not labels[one.text] then
					error({ why = `can't find label for jump to \`{one.text}'`, status = 4 }, 0)
				end
				one.target = labels[one.text] or #all
			end
		end
		return all
	end

	const ok, result: any = pcall(read)
	if ok then
		return result, nil, 0
	elseif type(result) ~= "table" then
		error(result, 0)
	end
	return nil, result.why, result.status or 1
end
