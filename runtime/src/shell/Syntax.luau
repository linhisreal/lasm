--!strict
export type Part = {
	kind: Kind,
	quoted: boolean,
	-- The text, or a variable's name.
	text: string,
	-- What a `${}` does with the word after it, or "length".
	act: string?,
	word: Word?,
	body: { Command }?,
}
type Kind = "text" | "variable" | "command" | "math"
export type Word = { Part }
export type Redirection = { fd: number, act: string, word: Word }
export type Command = {
	kind: "simple"
		| "pipeline"
		| "and"
		| "or"
		| "group"
		| "subshell"
		| "if"
		| "while"
		| "until"
		| "for"
		| "case"
		| "function"
		| "background",
	line: number,
	redirections: { Redirection },
	assignments: { { name: string, word: Word } },
	words: { Word },
	-- The commands inside, the first two of `and` and `or` being its sides.
	list: { Command },
	test: { Command }?,
	other: { Command }?,
	name: string,
	negated: boolean?,
	-- Whether `for` has a list of its own.
	listed: boolean?,
	cases: { { patterns: { Word }, body: { Command } } }?,
}

type Token = {
	kind: "word" | "operator" | "line" | "end",
	text: string,
	word: Word,
	plain: boolean
}
type Waiting = { redirection: Redirection, stop: string, tabs: boolean, raw: boolean }

export type Reader = {
	-- The next line's commands, or nil at the end.
	next: () -> { Command }?,
}

const OPERATORS = {
	"<<-",
	"&&",
	"||",
	";;",
	"<<",
	">>",
	"<&",
	">&",
	"<>",
	">|",
	"&",
	"|",
	";",
	"<",
	">",
	"(",
	")",
}
const REDIRECTIONS: { [string]: number } = {
	["<"] = 0,
	[">"] = 1,
	[">>"] = 1,
	[">|"] = 1,
	["<>"] = 0,
	["<&"] = 0,
	[">&"] = 1,
	["<<"] = 0,
	["<<-"] = 0,
}
export const RESERVED: { [string]: boolean } = {}
for
	_, word in string.split("if then else elif fi do done case esac while until for { } ! in", " ")
do
	RESERVED[word] = true
end

const function part(kind: Kind, quoted: boolean, text: string): Part
	return { kind = kind, quoted = quoted, text = text }
end

export function new(
	source: string,
	first: number,
	fail: (line: number, text: string) -> (),
	aliases: { [string]: string }
): Reader
	local at, line = 1, first
	local held: Token? = nil
	local waiting: { Waiting } = {}
	local parse: (stops: { [string]: boolean }?, one: boolean?) -> { Command }
	local token: () -> Token
	local take: () -> Token

	const function bad(text: string): any
		fail(line, `Syntax error: {text}`)
		error("unreachable", 0)
	end

	const function unexpected(got: Token, wanted: string?): any
		const name = if got.kind == "end" then
				"end of file"
			elseif got.kind == "line" then
				"newline"
			elseif got.kind == "word" and not got.plain then
				"word"
			else
				`"{got.text}"`
		return bad(`{name} unexpected{if wanted then ` (expecting "{wanted}")` else ""}`)
	end

	const function char(offset: number?): string
		const k = at + (offset or 0)
		return string.sub(source, k, k)
	end

	const function step(): string
		const c = char()
		at += 1
		if c == "\n" then
			line += 1
		end
		return c
	end

	const function text(word: Word, more: string, quoted: boolean)
		const last = word[#word]
		if last and last.kind == "text" and last.quoted == quoted then
			last.text ..= more
		else
			table.insert(word, part("text", quoted, more))
		end
	end

	local dollar: (word: Word, quoted: boolean) -> ()
	local ticks: (word: Word, quoted: boolean) -> ()

	const function quotes(word: Word, stop: string?, document: boolean?)
		-- Up to `stop`, as between double quotes. Inside a here-document quotes are plain.
		while true do
			const c = char()
			if c == "" then
				if stop then
					bad("Unterminated quoted string")
				end
				return
			elseif c == stop then
				step()
				return
			elseif c == "\\" then
				const next = char(1)
				step()
				if next == "\n" then
					step()
				elseif
					next ~= ""
					and string.find("$`\\" .. (if document then "" else '"'), next, 1, true)
				then
					text(word, step(), true)
				else
					text(word, "\\", true)
				end
			elseif c == "$" then
				dollar(word, true)
			elseif c == "`" then
				ticks(word, true)
			else
				text(word, step(), true)
			end
		end
	end

	const function double(word: Word)
		step()
		if char() == '"' then
			text(word, "", true)
		end
		quotes(word, '"')
	end

	const function single(word: Word)
		step()
		text(word, "", true)
		while char() ~= "'" do
			if char() == "" then
				bad("Unterminated quoted string")
			end
			text(word, step(), true)
		end
		step()
	end

	const function braced(quoted: boolean): Word
		-- A word inside `${}`, up to the brace.
		const word: Word = {}
		while char() ~= "}" do
			const c = char()
			if c == "" then
				bad('Missing "}"')
			elseif c == "'" and not quoted then
				single(word)
			elseif c == '"' then
				double(word)
			elseif c == "\\" then
				step()
				if char() == "\n" then
					step()
				elseif quoted and not string.find('$`"\\}', char(), 1, true) then
					text(word, "\\", true)
				else
					text(word, step(), true)
				end
			elseif c == "$" then
				dollar(word, quoted)
			elseif c == "`" then
				ticks(word, quoted)
			else
				text(word, step(), quoted)
			end
		end
		step()
		return word
	end

	ticks = function(word: Word, quoted: boolean)
		step()
		const from = line
		local inner = ""
		while char() ~= "`" do
			local c = step()
			if c == "" then
				bad("EOF in backquote substitution")
			elseif
				c == "\\"
				and string.find("$`\\" .. (if quoted then '"' else ""), char(), 1, true)
			then
				c = step()
			end
			inner ..= c
		end
		step()
		const reader = new(inner, from, fail, aliases)
		const body = {}
		while true do
			const some = reader.next()
			if not some then
				break
			end
			table.move(some, 1, #some, #body + 1, body)
		end
		const made = part("command", quoted, "")
		made.body = body
		table.insert(word, made)
	end

	const function math(word: Word, quoted: boolean)
		at += 3
		const inner: Word = {}
		local depth = 0
		while true do
			const c = char()
			if c == "" then
				bad("Missing '))'")
			elseif c == ")" and depth == 0 then
				if char(1) ~= ")" then
					bad("Missing '))'")
				end
				at += 2
				break
			elseif c == "$" then
				dollar(inner, true)
			elseif c == "`" then
				ticks(inner, true)
			elseif c == '"' then
				step()
			elseif c == "\\" and char(1) == "\n" then
				at += 2
				line += 1
			else
				depth += if c == "(" then 1 elseif c == ")" then -1 else 0
				text(inner, step(), true)
			end
		end
		const made = part("math", quoted, "")
		made.word = inner
		table.insert(word, made)
	end

	dollar = function(word: Word, quoted: boolean)
		const next = char(1)
		if next == "(" then
			if char(2) == "(" then
				const before, from = at, line
				const arithmetic = string.match(source, "^%b()", at + 1)
				if arithmetic and string.sub(arithmetic, -2) == "))" then
					math(word, quoted)
					return
				end
				at, line = before, from
			end
			at += 2
			const outer, outerWaiting = held, waiting
			held, waiting = nil, {}
			const body = parse({ [")"] = true })
			const close = take()
			if close.text ~= ")" or close.kind ~= "operator" then
				unexpected(close, ")")
			end
			held, waiting = outer, outerWaiting
			const made = part("command", quoted, "")
			made.body = body
			table.insert(word, made)
			return
		end
		const name = string.match(source, "^[%a_][%w_]*", at + 1)
			or string.match(source, "^[%d@*#?$!%-]", at + 1)
		if name then
			at += 1 + #name
			table.insert(word, part("variable", quoted, name))
			return
		elseif next ~= "{" then
			step()
			text(word, "$", quoted)
			return
		end
		at += 2
		local act: string? = nil
		if char() == "#" and char(1) ~= "}" and not string.find(char(1), "[%%:=+-]") then
			act = "length"
			step()
		end
		const inside = string.match(source, "^[%a_][%w_]*", at)
			or string.match(source, "^%d+", at)
			or string.match(source, "^[@*#?$!%-]", at)
		if not inside then
			fail(line, "Bad substitution")
			return
		end
		at += #inside
		const made = part("variable", quoted, inside)
		made.act = act
		if char() == "}" then
			step()
		else
			const how = string.match(source, "^:?[%-=?+]", at)
				or string.match(source, "^%%%%?", at)
				or string.match(source, "^##?", at)
			if not how or act then
				fail(line, "Bad substitution")
				return
			end
			at += #how
			made.act = how
			const pattern = string.find(how, "[#%%]") ~= nil
			made.word = braced(quoted and not pattern)
		end
		table.insert(word, made)
	end

	const function documents()
		-- The bodies of here-documents start after the line that names them.
		const now = waiting
		waiting = {}
		for _, one in now do
			const lines = {}
			const from = line
			while at <= #source do
				const stop = string.find(source, "\n", at, true) or #source + 1
				local content = string.sub(source, at, stop - 1)
				at = stop + 1
				line += 1
				if one.tabs then
					content = string.gsub(content, "^\t+", "")
				end
				if content == one.stop then
					break
				end
				table.insert(lines, content .. "\n")
			end
			const body = table.concat(lines)
			const word: Word = {}
			if one.raw then
				text(word, body, true)
			else
				const outer, outerAt, outerLine = source, at, line
				source, at, line = body, 1, from
				quotes(word, nil, true)
				source, at, line = outer, outerAt, outerLine
			end
			one.redirection.word = word
		end
	end

	const function readWord(): Token
		const word: Word = {}
		local plain = true
		const from = at
		while true do
			const c = char()
			if c == "" or string.find(c, "[ \t\n;&|<>()]") then
				break
			elseif c == "\\" then
				if char(1) == "\n" then
					at += 2
					line += 1
				elseif char(1) == "" then
					step()
					text(word, "\\", false)
				else
					plain = false
					step()
					text(word, step(), true)
				end
			elseif c == "'" then
				plain = false
				single(word)
			elseif c == '"' then
				plain = false
				double(word)
			elseif c == "$" then
				plain = false
				dollar(word, false)
			elseif c == "`" then
				plain = false
				ticks(word, false)
			else
				text(word, step(), false)
			end
		end
		const whole = if plain and word[1] then word[1].text else string.sub(source, from, at - 1)
		return { kind = "word", text = whole, word = word, plain = plain }
	end

	const function scan(): Token
		while true do
			const c = char()
			if c == " " or c == "\t" then
				step()
			elseif c == "\\" and char(1) == "\n" then
				at += 2
				line += 1
			elseif c == "#" then
				at = string.find(source, "\n", at, true) or #source + 1
			else
				break
			end
		end
		const c = char()
		if c == "" then
			return { kind = "end", text = "", word = {}, plain = true }
		elseif c == "\n" then
			step()
			documents()
			return { kind = "line", text = "\n", word = {}, plain = true }
		end
		for _, operator in OPERATORS do
			if string.sub(source, at, at + #operator - 1) == operator then
				at += #operator
				return { kind = "operator", text = operator, word = {}, plain = true }
			end
		end
		return readWord()
	end

	token = function(): Token
		const now = held or scan()
		held = now
		return now
	end

	take = function(): Token
		const now = token()
		held = nil
		return now
	end

	const function lines()
		while token().kind == "line" do
			take()
		end
	end

	const function reserved(): string?
		const now = token()
		return if now.kind == "word" and now.plain and RESERVED[now.text] then now.text else nil
	end

	const function expect(word: string)
		if reserved() ~= word then
			unexpected(token(), word)
		end
		take()
	end

	-- How much of the source is left once each alias being read ends.
	const reading: { [string]: number } = {}
	const function alias(): boolean
		-- Puts an alias's text in place of its name, and says whether the next word can be one too.
		local more = false
		while true do
			const now = token()
			const value = if now.kind == "word" and now.plain then aliases[now.text] else nil
			const left = #source - at + 1
			const past = reading[now.text]
			-- An alias isn't one inside its own text.
			if not value or past and left + #now.text > past then
				return more
			end
			reading[now.text] = left
			source, at, held = value .. string.sub(source, at), 1, nil
			more = more or string.find(value, "[ \t]$") ~= nil
		end
	end

	const function command(kind: any): Command
		return {
			kind = kind,
			line = line,
			redirections = {},
			assignments = {},
			words = {},
			list = {},
			name = "",
		}
	end

	const function redirect(into: Command): boolean
		const now = token()
		local fd: number? = nil
		if now.kind == "word" and now.plain and string.find(now.text, "^%d$") then
			if not string.find(char(), "[<>]") then
				return false
			end
			take()
			fd = tonumber(now.text)
		end
		const operator = token()
		const usual = if operator.kind == "operator" then REDIRECTIONS[operator.text] else nil
		if not usual then
			return false
		end
		take()
		const target = token()
		if target.kind ~= "word" then
			unexpected(target)
		end
		take()
		const one = { fd = fd or usual, act = operator.text, word = target.word }
		if string.sub(operator.text, 1, 2) == "<<" then
			local stop = ""
			local raw = false
			for _, part in target.word do
				stop ..= part.text
				raw = raw or part.quoted
			end
			one.act = "<<"
			table.insert(waiting, {
				redirection = one,
				stop = stop,
				tabs = operator.text == "<<-",
				raw = raw
			})
		end
		table.insert(into.redirections, one)
		return true
	end

	const function redirections(into: Command)
		local more = true
		while more do
			more = redirect(into)
		end
	end

	const function stopped(names: { string }): { [string]: boolean }
		const all = {}
		for _, name in names do
			all[name] = true
		end
		return all
	end

	const function branch(into: Command)
		into.test = parse(stopped({ "then" }))
		expect("then")
		into.list = parse(stopped({ "elif", "else", "fi" }))
		const how = reserved()
		if how == "elif" then
			take()
			const inner = command("if")
			branch(inner)
			into.other = { inner }
			return
		elseif how == "else" then
			take()
			into.other = parse(stopped({ "fi" }))
		end
		expect("fi")
	end

	const function body(into: Command)
		lines()
		expect("do")
		into.list = parse(stopped({ "done" }))
		expect("done")
	end

	const function choices(into: Command)
		const cases = {}
		into.cases = cases
		lines()
		expect("in")
		lines()
		while reserved() ~= "esac" do
			if token().text == "(" and token().kind == "operator" then
				take()
			end
			const patterns = {}
			repeat
				const one = take()
				if one.kind ~= "word" then
					unexpected(one, if one.kind == "end" then ")" else nil)
				end
				table.insert(patterns, one.word)
				const after = take()
				if after.kind ~= "operator" or after.text ~= "|" and after.text ~= ")" then
					unexpected(after, ")")
				end
			until after.text == ")"
			table.insert(cases, { patterns = patterns, body = parse(stopped({ ";;", "esac" })) })
			if token().text == ";;" then
				take()
				lines()
			elseif reserved() ~= "esac" then
				unexpected(token(), ";;")
			end
		end
		take()
	end

	const function compound(): Command?
		const now = token()
		if now.kind == "operator" and now.text == "(" then
			take()
			const made = command("subshell")
			made.list = parse(stopped({ ")" }))
			const close = take()
			if close.kind ~= "operator" or close.text ~= ")" then
				unexpected(close, ")")
			end
			return made
		end
		const word = reserved()
		if not word then
			return nil
		elseif word == "{" then
			take()
			const made = command("group")
			made.list = parse(stopped({ "}" }))
			expect("}")
			return made
		elseif word == "if" then
			take()
			const made = command("if")
			branch(made)
			return made
		elseif word == "while" or word == "until" then
			take()
			const made = command(word)
			made.test = parse(stopped({ "do" }))
			body(made)
			return made
		elseif word == "for" then
			take()
			const made = command("for")
			const name = take()
			if name.kind ~= "word" or not string.find(name.text, "^[%a_][%w_]*$") then
				bad("Bad for loop variable")
			end
			made.name = name.text
			lines()
			if reserved() == "in" then
				take()
				made.listed = true
				while token().kind == "word" do
					table.insert(made.words, take().word)
				end
				if token().text ~= ";" and token().kind ~= "line" then
					unexpected(token())
				end
				take()
			elseif token().text == ";" then
				take()
			end
			body(made)
			return made
		elseif word == "case" then
			take()
			const made = command("case")
			const subject = take()
			if subject.kind ~= "word" then
				unexpected(subject)
			end
			made.words = { subject.word }
			choices(made)
			return made
		end
		return unexpected(now)
	end

	const function simple(): Command
		const made = command("simple")
		const start = token()
		local more = false
		while true do
			if more or #made.words == 0 then
				more = alias()
			end
			const now = token()
			if redirect(made) then
				continue
			elseif now.kind ~= "word" then
				break
			end
			take()
			const lead = now.word[1]
			const name = if
					#made.words == 0
					and lead
					and lead.kind == "text"
					and not lead.quoted
				then
					string.match(lead.text, "^([%a_][%w_]*)=")
				else
					nil
			if name then
				const value = table.clone(now.word)
				const rest = table.clone(lead)
				rest.text = string.sub(rest.text, #name + 2)
				value[1] = rest
				table.insert(made.assignments, { name = name, word = value })
			else
				table.insert(made.words, now.word)
			end
			if
				#made.words == 1
				and #made.assignments == 0
				and now.plain
				and token().text == "("
			then
				take()
				if take().text ~= ")" then
					bad('word unexpected (expecting ")")')
				end
				lines()
				const inner = compound()
				if not inner then
					unexpected(token())
				end
				redirections(inner :: Command)
				const defined = command("function")
				defined.name = now.text
				defined.list = { inner :: Command }
				return defined
			end
		end
		if #made.words + #made.assignments + #made.redirections == 0 then
			unexpected(start)
		end
		return made
	end

	const function pipeline(): Command
		local negated = false
		while reserved() == "!" do
			take()
			negated = not negated
		end
		const all = {}
		while true do
			alias()
			const made = compound()
			if made then
				redirections(made)
				table.insert(all, made)
			else
				table.insert(all, simple())
			end
			if token().text ~= "|" or token().kind ~= "operator" then
				break
			end
			take()
			lines()
		end
		if #all == 1 and not negated then
			return all[1]
		end
		const made = command("pipeline")
		made.list, made.negated = all, negated
		return made
	end

	const function chain(): Command
		local left = pipeline()
		while token().kind == "operator" and (token().text == "&&" or token().text == "||") do
			const kind = if take().text == "&&" then "and" else "or"
			lines()
			const made = command(kind)
			made.line = left.line
			made.list = { left, pipeline() }
			left = made
		end
		return left
	end

	parse = function(stops: { [string]: boolean }?, one: boolean?): { Command }
		-- `one` reads no further than the end of a line.
		const all = {}
		while true do
			if not one then
				lines()
			end
			const now = token()
			if
				now.kind == "end"
				or stops
				and (now.kind == "operator" or reserved())
				and stops[now.text]
			then
				break
			end
			const made = chain()
			const after = token()
			if after.kind == "operator" and after.text == "&" then
				take()
				const aside = command("background")
				aside.list = { made }
				table.insert(all, aside)
			else
				table.insert(all, made)
				if after.kind == "operator" and after.text == ";" then
					take()
				elseif after.kind ~= "line" then
					const ends = after.kind == "end"
						or stops and (after.kind == "operator" or reserved()) and stops[after.text]
					if not ends then
						unexpected(after)
					end
				end
			end
			if one and (token().kind == "line" or token().kind == "end") then
				take()
				break
			end
		end
		if stops and #all == 0 and not (stops[")"] or stops[";;"]) then
			unexpected(token())
		end
		return all
	end

	return {
		next = function()
			lines()
			if token().kind == "end" then
				return nil
			end
			return parse(nil, true)
		end,
	}
end
