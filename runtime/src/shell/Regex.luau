--!strict
const Groups = require("./Groups")

type Set = { [string]: boolean }
type Test = (char: string) -> boolean
type Captures = { [number]: number? }
type Node = Groups.Node
export type Options = {
	extended: boolean?,
	-- Whether the case of letters doesn't matter.
	fold: boolean?,
	-- Whether characters are UTF-8 and not bytes.
	wide: boolean?,
	-- Whether `^` and `$` are the ends of every line in the text.
	lines: boolean?,
	fixed: boolean?,
	words: boolean?,
	whole: boolean?,
	-- Whether a `)` without its `(` stands for itself.
	loose: boolean?,
	-- Whether a count that is wrong or repeats nothing is an error, as it is for `sed`.
	strict: boolean?,
}
export type Regex = {
	-- Where the leftmost longest match starts and ends, then the same for each group.
	-- An end is the place after the last character.
	find: (text: string, from: number, groups: boolean?) -> { number? }?,
	groups: number,
}

const BYTE, TEST, SPLIT, GO, OPEN, CLOSE, CHECK, BACK, DONE = 1, 2, 3, 4, 5, 6, 7, 8, 9
const LONGEST = 100000
-- Above this the groups are taken from the search itself.
const LARGE = 2000
const NONE: Captures = table.freeze({} :: Captures)
const MOST = 32767
const WIDE = "^[\xC2-\xF4][\x80-\xBF]+"
const CLASSES: { [string]: string } = {
	alnum = "%w",
	alpha = "%a",
	blank = "[ \t]",
	cntrl = "%c",
	digit = "%d",
	graph = "%g",
	lower = "%l",
	print = "[%g ]",
	punct = "%p",
	space = "%s",
	upper = "%u",
	xdigit = "%x",
}
const ESCAPES = { w = "^[%w_\x80-\xFF]", W = "^[^%w_\x80-\xFF]", s = "^%s", S = "^%S" }
const CHECKS = {
	["<"] = "wordstart",
	[">"] = "wordend",
	b = "wordedge",
	B = "notedge",
	["`"] = "start",
	["'"] = "stop",
}

const function word(text: string, at: number): boolean
	return at >= 1 and string.find(text, "^[%w_\x80-\xFF]", at) ~= nil
end

const checks: { [string]: (text: string, at: number) -> boolean } = {
	start = function(_, at)
		return at == 1
	end,
	stop = function(text, at)
		return at == #text + 1
	end,
	linestart = function(text, at)
		return at == 1 or string.byte(text, at - 1) == 10
	end,
	lineend = function(text, at)
		return at == #text + 1 or string.byte(text, at) == 10
	end,
	wordstart = function(text, at)
		return word(text, at) and not word(text, at - 1)
	end,
	wordend = function(text, at)
		return word(text, at - 1) and not word(text, at)
	end,
	wordedge = function(text, at)
		return word(text, at) ~= word(text, at - 1)
	end,
	notedge = function(text, at)
		return word(text, at) == word(text, at - 1)
	end,
	noword = function(text, at)
		return not word(text, at)
	end,
	nowordbefore = function(text, at)
		return not word(text, at - 1)
	end,
}

const function character(text: string, at: number, wide: boolean): string
	const long = if wide then string.match(text, WIDE, at) else nil
	if long then
		const first = string.byte(long)
		const size = if first >= 0xF0 then 4 elseif first >= 0xE0 then 3 else 2
		if #long >= size then
			return string.sub(long, 1, size)
		end
	end
	return string.sub(text, at, at)
end

const function parse(pattern: string, options: Options, groups: number): (Node, number, boolean)
	const extended, wide = options.extended or false, options.wide or false
	local at = 1
	local depth = 0
	local referred = false
	-- The groups that a back reference may be to, which aren't those in another choice.
	local closed: { [number]: boolean } = {}

	const function wrong(why: string): never
		error({ why = why }, 0)
	end

	const function peek(mark: string): boolean
		-- Whether an operator is next, which has a backslash in a basic expression.
		return string.sub(pattern, at, at + #mark - 1) == mark
	end
	const BEGIN, END = if extended then "(" else "\\(", if extended then ")" else "\\)"
	const OR = if extended then "|" else "\\|"
	const PLUS, MAYBE = if extended then "+" else "\\+", if extended then "?" else "\\?"
	const BRACE = if extended then "{" else "\\{"

	const function literal(text: string): Node
		const lower, upper = string.lower(text), string.upper(text)
		if options.fold and lower ~= upper then
			return {
				kind = "test",
				test = function(char)
					return char == lower or char == upper
				end,
			}
		end
		return { kind = "text", text = text }
	end

	const function bracket(): Node
		at += 1
		const negated = peek("^")
		if negated then
			at += 1
		end
		const singles: Set = {}
		const ranges: { { from: string, to: string } } = {}
		const classes: { string } = {}
		const from = at

		const function one(): string
			const mark = string.match(pattern, "^%[([.=])", at)
			if mark then
				const stop = string.find(pattern, mark .. "]", at + 2, true)
				if not stop then
					wrong("Unmatched [, [^, [:, [., or [=")
				end
				const name = string.sub(pattern, at + 2, stop :: number - 1)
				if #name ~= 1 and character(name, 1, wide) ~= name then
					wrong("Invalid collation character")
				end
				at = stop :: number + 2
				return name
			end
			const char = character(pattern, at, wide)
			at += #char
			return char
		end

		while true do
			if at > #pattern then
				wrong("Unmatched [, [^, [:, [., or [=")
			elseif peek("]") and at > from then
				at += 1
				break
			end
			const class = string.match(pattern, "^%[:([^:%]]*):%]", at)
			if class then
				if not CLASSES[class] then
					wrong("Invalid character class name")
				end
				const cased = options.fold and (class == "upper" or class == "lower")
				table.insert(classes, "^" .. if cased then "%a" else CLASSES[class])
				at += #class + 4
				continue
			end
			const first = one()
			if peek("-") and at < #pattern and string.sub(pattern, at + 1, at + 1) ~= "]" then
				at += 1
				const last = one()
				if last < first then
					wrong("Invalid range end")
				end
				table.insert(ranges, { from = first, to = last })
			else
				singles[first] = true
			end
		end

		const function has(char: string): boolean
			if singles[char] then
				return true
			end
			for _, range in ranges do
				-- One byte sorts before every longer character.
				if char >= range.from and char <= range.to then
					return true
				end
			end
			for _, class in classes do
				if string.find(char, class) then
					return true
				end
			end
			return false
		end
		return {
			kind = "test",
			test = function(char)
				local found = has(char)
				if not found and options.fold then
					found = has(string.lower(char)) or has(string.upper(char))
				end
				return found ~= negated
			end,
		}
	end

	const function interval(): (number?, number?)
		-- The counts in braces, or nothing if they stand for themselves.
		const start = at + #BRACE
		const low, comma, high, stop = string.match(
			pattern,
			"^(%d*)(,?)(%d*)" .. (if extended then "}" else "\\}") .. "()",
			start
		)
		if not stop or low == "" and comma == "" then
			if extended and not options.strict then
				return nil, nil
			end
			wrong(
				if string.find(pattern, if extended then "}" else "\\}", start, true) then
						"Invalid content of \\{\\}"
					else
						"Unmatched \\{"
			)
		end
		const least = tonumber(low) or 0
		const most = if comma == "" then least elseif high == "" then nil else tonumber(high)
		if least > MOST or (most or 0) > MOST then
			wrong("Regular expression too big")
		elseif most and most < least then
			wrong("Invalid content of \\{\\}")
		end
		at = tonumber(stop) :: number
		return least, most or math.huge
	end

	local choice: () -> Node

	const function atom(first: boolean): Node?
		-- The next piece, or nothing where a sequence ends.
		if at > #pattern or peek(OR) then
			return nil
		elseif peek(END) then
			if depth > 0 then
				return nil
			elseif not options.loose then
				wrong("Unmatched ) or \\)")
			end
		elseif peek(BEGIN) then
			at += #BEGIN
			groups += 1
			const own = groups
			depth += 1
			const inner = choice()
			depth -= 1
			if not peek(END) then
				wrong("Unmatched ( or \\(")
			end
			at += #END
			closed[own] = true
			return { kind = "group", number = own, node = inner }
		end
		const char = character(pattern, at, wide)
		if char == "[" then
			return bracket()
		elseif char == "." then
			at += 1
			return {
				kind = "test",
				test = function()
					return true
				end,
			}
		elseif char == "^" and (extended or first) then
			at += 1
			return { kind = "check", text = if options.lines then "linestart" else "start" }
		elseif char == "$" then
			const rest = string.sub(pattern, at + 1)
			if
				extended
				or rest == ""
				or string.sub(rest, 1, 2) == "\\|"
				or depth > 0
				and string.sub(rest, 1, 2) == "\\)"
			then
				at += 1
				return { kind = "check", text = if options.lines then "lineend" else "stop" }
			end
		elseif char == "\\" then
			const next = character(pattern, at + 1, wide)
			if next == "" then
				wrong("Trailing backslash")
			end
			at += 1 + #next
			if string.find(next, "^[1-9]$") then
				const number = tonumber(next) :: number
				if not closed[number] then
					wrong("Invalid back reference")
				end
				referred = true
				return { kind = "back", number = number }
			elseif ESCAPES[next] then
				const class = ESCAPES[next]
				return {
					kind = "test",
					test = function(char)
						return string.find(char, class) ~= nil
					end,
				}
			elseif CHECKS[next] then
				return { kind = "check", text = CHECKS[next] }
			end
			return literal(next)
		end
		at += #char
		return literal(char)
	end

	const function sequence(): Node
		const list: { Node } = {}
		local first = true
		while true do
			-- What repeats nothing stands for itself in a basic expression.
			if first and extended then
				while string.find(pattern, "^[*+?]", at) or peek(BRACE) and interval() do
					at += if string.find(pattern, "^[*+?]", at) then 1 else 0
				end
			end
			if first and not extended and options.strict and peek(BRACE) then
				wrong("Invalid preceding regular expression")
			end
			local node = atom(first)
			if not node then
				break
			end
			const anchor = node.kind == "check"
				and (node.text == "start" or node.text == "linestart")
				and string.sub(pattern, at - 1, at - 1) == "^"
			first = anchor
			while not anchor or extended do
				local least, most: number? = nil, nil
				if peek("*") then
					at += 1
					least, most = 0, math.huge
				elseif peek(PLUS) then
					at += #PLUS
					least, most = 1, math.huge
				elseif peek(MAYBE) then
					at += #MAYBE
					least, most = 0, 1
				elseif peek(BRACE) then
					least, most = interval()
				end
				if not least then
					break
				elseif node.kind == "repeat" and options.strict and not extended then
					wrong("Invalid preceding regular expression")
				elseif not anchor then
					node = { kind = "repeat", node = node, least = least, most = most }
				end
			end
			table.insert(list, node :: Node)
		end
		return { kind = "sequence", list = list }
	end

	choice = function()
		const before = table.clone(closed)
		const list: { Node } = { sequence() }
		const all = closed
		while peek(OR) do
			at += #OR
			closed = table.clone(before)
			table.insert(list, sequence())
			for group in closed do
				all[group] = true
			end
		end
		closed = all
		return if #list == 1 then list[1] else { kind = "choice", list = list } :: Node
	end

	if options.fixed then
		const list = {}
		while at <= #pattern do
			const char = character(pattern, at, wide)
			at += #char
			table.insert(list, literal(char))
		end
		return { kind = "sequence", list = list }, groups, false
	end
	const node = choice()
	return node, groups, referred
end

const function build(patterns: { string }, options: Options): Regex
	const act: { number } = {}
	const arg: { any } = {}
	const other: { number } = {}
	-- Where among the captures a loop keeps the place its turn began.
	const loop: { [number]: number } = {}
	local loops = 0
	-- The last of the groups inside each.
	const within: { [number]: number } = {}
	local inmost = 0
	const wide = options.wide or false
	local groups, referred = 0, false
	const all: { Node } = {}
	for _, pattern in patterns do
		local back
		all[#all + 1], groups, back = parse(pattern, options, groups)
		referred = referred or back
	end

	const function emit(kind: number, value: any, second: number?): number
		if #act >= LONGEST then
			error({ why = "Regular expression too big" }, 0)
		end
		table.insert(act, kind)
		table.insert(arg, value)
		table.insert(other, second or 0)
		return #act
	end

	-- `turn` is the split that a repeat's turn begins at, if it may be left out.
	local add: (node: Node, turn: number?) -> ()
	add = function(node, turn)
		const kind = node.kind
		if kind == "text" then
			for _, byte in { string.byte(node.text :: string, 1, -1) } do
				emit(BYTE, byte)
			end
		elseif kind == "test" then
			const known: { [string]: boolean } = {}
			const test = node.test :: Test
			emit(TEST, function(char: string): boolean
				local found = known[char]
				if found == nil then
					found = test(char)
					known[char] = found
				end
				return found
			end)
		elseif kind == "check" then
			emit(CHECK, checks[node.text :: string])
		elseif kind == "back" then
			emit(BACK, node.number)
		elseif kind == "group" then
			const n = node.number :: number
			emit(OPEN, n)
			add(node.node :: Node)
			if not within[n] then
				within[n] = math.max(n, inmost)
				inmost = within[n]
			end
			emit(CLOSE, n, turn)
		elseif kind == "sequence" then
			for _, one in node.list :: { Node } do
				add(one)
			end
		elseif kind == "choice" then
			const ends = {}
			const list = node.list :: { Node }
			for i, one in list do
				if i == #list then
					add(one)
					break
				end
				const split = emit(SPLIT, #act + 2)
				add(one)
				table.insert(ends, emit(GO, 0))
				other[split] = #act + 1
			end
			for _, place in ends do
				arg[place] = #act + 1
			end
		else
			const inner, least, most = node.node :: Node, node.least :: number, node.most :: number
			for _ = 1, least do
				add(inner)
			end
			if most == math.huge then
				loops += 1
				const split = emit(SPLIT, #act + 2)
				loop[split] = 2 * groups + 2 + loops
				add(inner, split)
				emit(GO, split)
				other[split] = #act + 1
				return
			end
			-- `a{0,2}` is `((a)?a)?`, as glibc has it, which settles what the groups hold.
			const splits = {}
			for _ = least + 1, most do
				table.insert(splits, emit(SPLIT, #act + 2))
			end
			for k = #splits, 1, -1 do
				add(inner, if k == #splits then splits[k] else nil)
				other[splits[k]] = #act + 1
			end
		end
	end

	const function guard(name: string)
		emit(CHECK, checks[name])
	end
	if options.whole then
		guard("start")
	elseif options.words then
		guard("nowordbefore")
	end
	add({ kind = "choice", list = all })
	if options.whole then
		guard("stop")
	elseif options.words then
		guard("noword")
	end
	emit(DONE, 0)

	const first = if act[1] == BYTE then string.char(arg[1]) else nil
	const anchored = act[1] == CHECK and arg[1] == checks.start
	local plain: string? = ""
	for k, kind in act do
		if kind == BYTE and plain then
			plain ..= string.char(arg[k])
		elseif kind ~= DONE then
			plain = nil
		end
	end
	const size = 2 * groups + 2

	local groupings: Groups.Groups? = nil
	const single = not referred and #all == 1 and #act < LARGE
	const filled = single and groups > 0 and not Groups.greedy(all[1])
	const twisted = single and options.strict and Groups.twists(all[1])
	-- GNU's sed then rules a line out by itself before it asks glibc.
	const ruled = twisted
		and (
			not wide
			or not string.find(patterns[1], "[.\x80-\xFF]")
				and not string.find(patterns[1], "%[^")
				and not string.find(patterns[1], "\\[bB<>wWsS]")
		)

	const function grouping(): Groups.Groups
		const made = groupings or Groups.new(all[1], groups, function(text, at)
			return character(text, at, wide)
		end, word)
		groupings = made
		return made
	end

	local search: (text: string, from: number, wanted: boolean?) -> { number? }?
	const function twist(text: string, from: number): { number? }?
		const reach = grouping().reach
		for start = from, #text + 1 do
			const stop = reach(text, start)
			if stop then
				return { start, stop }
			end
		end
		return nil
	end
	const function glibc(text: string, from: number): { number? }?
		const fill = grouping().fill
		while true do
			const found = if twisted then twist(text, from) else search(text, from)
			if not found then
				return nil
			end
			const start, stop = found[1] :: number, found[2] :: number
			const caps, more = fill(text, start, stop)
			if caps then
				caps[1], caps[2] = start, stop
				return caps
			elseif not more or start > #text then
				return nil
			end
			from = start + 1
		end
	end
	const function find(text: string, from: number, wanted: boolean?): { number? }?
		if ruled and from == 1 and not search(text, 1) then
			return nil
		elseif wanted and filled then
			return glibc(text, from)
		elseif twisted then
			return twist(text, from)
		end
		return search(text, from, wanted)
	end
	search = function(text: string, from: number, wanted: boolean?): { number? }?
		if plain then
			const a, b = string.find(text, plain, from, true)
			return if a then { a, b :: number + 1 } else nil
		end
		const long = #text
		const careful = referred or wanted and groups > 0
		-- A place in the program at a place in the text that led nowhere before does so again.
		const seen: { [any]: boolean } = {}
		const steps = #act + 1
		const places: { number }, spots: { number } = {}, {}
		const kept: { Captures }, pasts: { Captures } = {}, {}
		-- With a `\1`, what glibc would say the groups hold, which isn't always what they do.
		const shows: { Captures } = {}
		local start = from - 1
		while start <= long do
			start += 1
			if first then
				const next = string.find(text, first :: string, start, true)
				if not next then
					return nil
				end
				start = next
			elseif anchored and start > 1 then
				return nil
			end
			local best: Captures? = nil
			local furthest = 0
			local top = 1
			places[1], spots[1], kept[1], pasts[1] = 1, start, NONE, NONE
			shows[1] = NONE
			while top > 0 and furthest <= long do
				local pc, at = places[top], spots[top]
				-- `past` is what the groups held when one last took something.
				local caps, past, shown = NONE, NONE, NONE
				if careful then
					caps, past, shown = kept[top], pasts[top], shows[top]
				end
				top -= 1
				while true do
					const kind = act[pc]
					if kind == BYTE then
						if string.byte(text, at) ~= arg[pc] then
							break
						end
						at += 1
						pc += 1
					elseif kind == TEST then
						if at > long then
							break
						end
						const char = if wide then
								character(text, at, true)
							else
								string.sub(text, at, at)
						if not arg[pc](char) then
							break
						end
						at += #char
						pc += 1
					elseif kind == SPLIT then
						const own = if careful then loop[pc] else nil
						if own and caps[own] == at then
							-- A turn that took nothing is the last.
							pc = other[pc]
							continue
						end
						local key: any = at * steps + pc
						if referred then
							const parts: { any } = { key }
							for k = 3, size do
								parts[k - 1] = caps[k] or 0
							end
							key = table.concat(parts, ":")
						end
						if seen[key] then
							break
						end
						seen[key] = true
						top += 1
						places[top], spots[top] = other[pc], at
						if careful then
							kept[top], pasts[top], shows[top] = caps, past, shown
						end
						if own then
							caps = table.clone(caps)
							caps[own] = at
						end
						pc = arg[pc]
					elseif kind == GO then
						pc = arg[pc]
					elseif kind == OPEN then
						if careful then
							caps = table.clone(caps)
							caps[2 * arg[pc] + 1], caps[2 * arg[pc] + 2] = at, nil
							if referred then
								shown = table.clone(shown)
								shown[2 * arg[pc] + 1], shown[2 * arg[pc] + 2] = at, nil
							end
						end
						pc += 1
					elseif kind == CLOSE then
						if careful then
							const own = 2 * arg[pc] + 1
							const empty = caps[own] == at
							const split = other[pc]
							if referred then
								const taken = table.clone(caps)
								taken[own + 1] = at
								if empty and split ~= 0 and past[own] then
									shown = table.clone(shown)
									for k = own, 2 * within[arg[pc]] + 2 do
										shown[k] = past[k]
									end
								else
									shown = table.clone(shown)
									shown[own + 1] = at
									past = if empty then past else shown
								end
								caps = taken
								if empty and split ~= 0 then
									-- The turn took nothing, so go on as if it never began.
									const leave = other[split]
									local turn = top
									while places[turn] ~= leave or spots[turn] ~= at do
										turn -= 1
									end
									if kept[turn][own] then
										caps = kept[turn]
										-- A `\1` may only match what the empty turn took.
										top += 1
										places[top], spots[top] = pc + 1, at
										kept[top], pasts[top], shows[top] = taken, past, shown
										pc = leave
										continue
									end
								end
							elseif empty and split ~= 0 and past[own] then
								-- As in glibc, `(a?)*` keeps what its last full turn took.
								const now = caps
								caps = table.clone(past)
								for k = size + 1, size + loops do
									caps[k] = now[k]
								end
							else
								caps = table.clone(caps)
								caps[own + 1] = at
								past = if empty then past else caps
							end
						end
						pc += 1
					elseif kind == CHECK then
						if not arg[pc](text, at) then
							break
						end
						pc += 1
					elseif kind == BACK then
						const a, b = caps[2 * arg[pc] + 1], caps[2 * arg[pc] + 2]
						if not a or not b then
							break
						end
						const again, held =
							string.sub(text, at, at + b - a - 1),
							string.sub(text, a, b - 1)
						if
							again ~= held
							and not (options.fold and string.lower(again) == string.lower(held))
						then
							break
						end
						if shown[2 * arg[pc] + 1] ~= a or shown[2 * arg[pc] + 2] ~= b then
							shown = caps
						end
						at += b - a
						pc += 1
					else
						if at > furthest then
							best, furthest = if referred then shown else caps, at
						end
						break
					end
				end
			end
			if best then
				const found = table.clone(best :: Captures)
				found[1], found[2] = start, furthest
				return found
			end
		end
		return nil
	end
	return { find = find, groups = groups }
end

export function compile(patterns: { string }, options: Options): (Regex?, string?)
	-- What matches any of the patterns, or what is wrong with one.
	const ok, result: any = pcall(build, patterns, options)
	if ok then
		return result, nil
	elseif type(result) ~= "table" then
		error(result, 0)
	end
	return nil, result.why
end

export function named(variables: { string }): boolean
	-- Whether the environment asks for UTF-8.
	const held: { [string]: string } = {}
	for _, text in variables do
		const name, value = string.match(text, "^([%w_]+)=(.+)$")
		if name then
			held[name] = value :: string
		end
	end
	const locale = held.LC_ALL or held.LC_CTYPE or held.LANG or ""
	return string.find(string.upper(locale), "UTF%-?8") ~= nil
end
