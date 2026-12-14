--!strict
const Arithmetic = require("./Arithmetic")
const Patterns = require("./Patterns")
const Syntax = require("./Syntax")

type Word = Syntax.Word
type Part = Syntax.Part

-- What an expansion needs of the shell.
export type Shell = {
	get: (name: string) -> string?,
	set: (name: string, value: string) -> (),
	parameters: () -> { string },
	capture: (body: { Syntax.Command }) -> string,
	list: (folder: string) -> { string },
	home: (user: string) -> string?,
	-- Neither returns.
	fail: (text: string) -> (),
	unset: (name: string, text: string) -> (),
	-- `set -u` and `set -f`.
	strict: () -> boolean,
	literal: () -> boolean,
}

-- A field so far: its text, and as a pattern whose quoted characters are escaped.
type Field = { text: string, pattern: string }

export type Words = {
	fields: (words: { Word }) -> { string },
	-- One text, with neither splitting nor file names.
	text: (word: Word) -> string,
	pattern: (word: Word) -> string,
}

const SPECIAL = "^[@*#?$!%-]$"

const function remove(value: string, pattern: string, act: string): string
	-- The shortest or longest part at the start or the end that matches.
	const front, long = string.sub(act, 1, 1) == "#", #act == 2
	for k = 1, #value + 1 do
		const size = if long then #value - k + 1 else k - 1
		const part = if front then
				string.sub(value, 1, size)
			else
				string.sub(value, #value - size + 1)
		if Patterns.matches(part, pattern) then
			return if front then
					string.sub(value, size + 1)
				else
					string.sub(value, 1, #value - size)
		end
	end
	return value
end

export function new(shell: Shell): Words
	local expand: (word: Word, split: boolean, loose: boolean) -> { Field }

	const function joined(fields: { Field }, key: "text" | "pattern"): string
		const all = {}
		for _, field in fields do
			table.insert(all, if key == "text" then field.text else field.pattern)
		end
		return table.concat(all, " ")
	end

	const function math(part: Part): string
		const text = joined(expand(part.word :: Word, false, false), "text")
		return string.format("%d", Arithmetic.evaluate(text, shell, shell.fail))
	end

	const function plain(name: string): string?
		if name == "@" or name == "*" then
			const all = shell.parameters()
			if #all == 0 then
				return nil
			end
			const between = shell.get("IFS")
			return table.concat(all, if between then string.sub(between, 1, 1) else " ")
		elseif string.find(name, "^[1-9]%d*$") then
			return shell.parameters()[tonumber(name) :: number]
		end
		return shell.get(name)
	end

	expand = function(word: Word, split: boolean, loose: boolean): { Field }
		const fields: { Field } = {}
		local now: Field? = nil
		-- Whether white space ended the last field, which a separator after it belongs to.
		local soft = false

		const function add(text: string, pattern: string)
			const field = now or { text = "", pattern = "" }
			now = field
			field.text ..= text
			field.pattern ..= pattern
		end

		const function finish()
			table.insert(fields, now or { text = "", pattern = "" })
			now = nil
		end

		const function divide(text: string)
			const between = shell.get("IFS") or " \t\n"
			if not split or between == "" then
				if text ~= "" then
					add(text, text)
				end
				return
			end
			for c in string.gmatch(text, ".") do
				if not string.find(between, c, 1, true) then
					add(c, if c == "\\" then "\\\\" else c)
					soft = false
				elseif string.find(c, "%s") then
					if now then
						finish()
						soft = true
					end
				else
					if now or not soft then
						finish()
					end
					soft = false
				end
			end
		end

		const function value(text: string, quoted: boolean)
			if quoted then
				add(text, Patterns.escaped(text))
			else
				divide(text)
			end
		end

		const function each(quoted: boolean)
			for i, text in shell.parameters() do
				if i > 1 and (now or quoted) then
					finish()
				end
				value(text, quoted)
			end
		end

		const function inner(more: Word, quoted: boolean)
			const parts = expand(more, split and not quoted, not quoted)
			for i, field in parts do
				if i > 1 then
					finish()
				end
				add(field.text, field.pattern)
			end
		end

		const function variable(part: Part)
			const name, act, quoted = part.text, part.act, part.quoted
			if (name == "@" or name == "*" and not quoted) and not act and split then
				each(quoted)
				return
			end
			const held = plain(name)
			const special = string.find(name, SPECIAL) ~= nil
			if act == "length" then
				const count = if name == "@" or name == "*" then
						#shell.parameters()
					else
						#(held or "")
				value(string.format("%d", count), quoted)
				return
			end
			local how = act or ""
			local missing = held == nil
			if string.sub(how, 1, 1) == ":" then
				how = string.sub(how, 2)
				missing = missing or held == ""
			end
			if how == "-" and missing then
				inner(part.word :: Word, quoted)
			elseif how == "=" and missing then
				if special or string.find(name, "^%d") then
					shell.fail(`{name}: bad variable name`)
				end
				const text = joined(expand(part.word :: Word, false, false), "text")
				shell.set(name, text)
				value(text, quoted)
			elseif how == "?" and missing then
				const text = joined(expand(part.word :: Word, false, false), "text")
				shell.unset(name, if text == "" then "parameter not set or null" else text)
			elseif how == "+" then
				if not missing then
					inner(part.word :: Word, quoted)
				elseif quoted then
					add("", "")
				end
			else
				if held == nil and shell.strict() and not special then
					shell.unset(name, "parameter not set")
				end
				local text = held or ""
				if string.find(how, "^[#%%]") then
					text = remove(
						text,
						joined(expand(part.word :: Word, false, false), "pattern"),
						how
					)
				end
				value(text, quoted)
			end
		end

		for i, part in word do
			if part.kind == "text" then
				local text = part.text
				if part.quoted then
					add(text, Patterns.escaped(text))
					continue
				end
				const user, rest = string.match(text, "^~([%w_%-]*)(.*)$")
				const home = if
						i == 1
						and user
						and (string.find(rest :: string, "^/") or rest == "" and #word == 1)
					then
						shell.home(user :: string)
					else
						nil
				if home then
					add(home, Patterns.escaped(home))
					text = rest :: string
				end
				if loose then
					divide(text)
				elseif text ~= "" then
					add(
						text,
						if string.find(text, "\\", 1, true) then Patterns.escaped(text) else text
					)
				end
			elseif part.kind == "variable" then
				variable(part)
			elseif part.kind == "command" then
				const text = shell.capture(part.body or {})
				value((string.gsub(text, "\n+$", "")), part.quoted)
			else
				value(math(part), part.quoted)
			end
		end
		if now then
			table.insert(fields, now)
		end
		return fields
	end

	return {
		fields = function(words)
			const all = {}
			for _, word in words do
				for _, field in expand(word, true, false) do
					const found = if shell.literal() then
							{}
						else
							Patterns.paths(field.pattern, shell.list)
					if #found > 0 then
						table.move(found, 1, #found, #all + 1, all)
					else
						table.insert(all, field.text)
					end
				end
			end
			return all
		end,
		text = function(word)
			return joined(expand(word, false, false), "text")
		end,
		pattern = function(word)
			return joined(expand(word, false, false), "pattern")
		end,
	}
end
