--!strict
const Characters = require("./Characters")

-- A step over one character: where it ends, or nothing if it isn't one of those.
export type Step = (text: string, at: number) -> number?
export type Node = {
	kind: string,
	-- The bytes of a `text`, or what a `check` or `verb` is called.
	text: string?,
	step: Step?,
	list: { Node }?,
	node: Node?,
	-- What a group, a reference or a call is to: a number, or a name until all are known.
	to: (number | string)?,
	-- Whether case doesn't matter to a reference.
	fold: boolean?,
	least: number?,
	most: number?,
	-- How a repeat goes: "greedy", "lazy" or "possessive".
	way: string?,
	-- Whether a look is behind, and whether what it looks for must not be there.
	behind: boolean?,
	negative: boolean?,
	test: Node?,
}
export type Options = { fold: boolean?, wide: boolean? }
export type Flags = { i: boolean, m: boolean, s: boolean, x: boolean, n: boolean }
export type Parsed = {
	node: Node,
	groups: number,
	names: { [string]: { number } },
	-- The body of each group, for calls.
	bodies: { [number]: Node },
	-- What is wrong with it once nothing else is.
	late: string?,
}

const MOST = 65535
const CHECKS = { A = "start", Z = "last", z = "stop", G = "from", b = "edge", B = "inside" }
const CONTROLS = { a = "\a", e = "\27", f = "\f", n = "\n", r = "\r", t = "\t" }
const ASKED: { [string]: boolean } = {
	UTF = true,
	UTF8 = true,
	UCP = true,
	NO_AUTO_POSSESS = true,
	NO_DOTSTAR_ANCHOR = true,
	NO_JIT = true,
	NO_START_OPT = true,
}
const VERBS = {
	ACCEPT = "accept",
	COMMIT = "commit",
	F = "fail",
	FAIL = "fail",
	PRUNE = "prune",
	SKIP = "skip",
	THEN = "then",
}

export function parse(pattern: string, options: Options): Parsed
	const wide = options.wide or false
	local at = 1
	local groups = 0
	const names: { [string]: { number } } = {}
	const bodies: { [number]: Node } = {}
	const MISSING = "reference to non-existent subpattern"
	-- Each part that names a group, and where it is.
	const calls: { { node: Node, at: number } } = {}
	const backs: { { node: Node, at: number } } = {}
	local late: { why: string, at: number }? = nil
	local looks = 0
	local quoted = false
	local flags: Flags = { i = options.fold or false, m = false, s = false, x = false, n = false }

	const function wrong(why: string): never
		error({ why = why }, 0)
	end

	const function later(why: string, place: number)
		-- PCRE2 finds these after all others, and then the first in the pattern.
		if not late or place < late.at then
			late = { why = why, at = place }
		end
	end

	const function peek(mark: string): boolean
		return string.sub(pattern, at, at + #mark - 1) == mark
	end

	const function eat(form: string): string?
		-- What the pattern has here, if it is of that form.
		const found = string.match(pattern, "^" .. form, at)
		if found then
			const _, stop = string.find(pattern, "^" .. form, at)
			at = stop :: number + 1
		end
		return found
	end

	const function step(test: Characters.Test): Node
		const folds = flags.i
		return { kind = "set", step = Characters.step(test, wide, folds) }
	end

	const function literal(char: string): Node
		if flags.i and Characters.cased(char, wide) then
			const code = Characters.code(char)
			const node = step(function(other)
				return other == code
			end)
			node.text = char
			return node
		end
		return { kind = "text", text = char }
	end

	const function property(negated: boolean): Characters.Test
		-- After `\p` or `\P`.
		const name = eat("{([^}]*)}") or eat(".")
		if not name then
			wrong("malformed \\P or \\p sequence")
		end
		local text = name :: string
		if string.sub(text, 1, 1) == "^" then
			negated = not negated
			text = string.sub(text, 2)
		end
		const test = Characters.property(text)
		if not test then
			wrong("unknown property after \\P or \\p")
		end
		return function(code)
			return (test :: Characters.Test)(code) ~= negated
		end
	end

	const function number(): number?
		-- A character given by its number, after a backslash.
		if peek("x") then
			at += 1
			const long = eat("{%s*(%x+)%s*}")
			if long then
				return tonumber(long, 16)
			end
			return tonumber(eat("%x%x?") or "0", 16)
		elseif peek("o{") then
			at += 1
			const digits = eat("{([0-7]+)}")
			if not digits then
				wrong("missing opening brace after \\o")
			end
			return tonumber(digits :: string, 8)
		elseif peek("0") then
			return tonumber(eat("[0-7][0-7]?[0-7]?") :: string, 8)
		elseif peek("c") then
			at += 1
			const char = eat("[ -~]")
			if not char then
				wrong("\\c at end of pattern")
			end
			return bit32.bxor(string.byte(string.upper(char :: string)), 64)
		end
		const control = eat("[aefnrt]")
		return if control then string.byte(CONTROLS[control]) else nil
	end

	const function class(): Characters.Test?
		-- `\d` and the like.
		const letter = eat("[dDwWsShHvVN]")
		if letter then
			return Characters.escaped(letter)
		elseif eat("p") then
			return property(false)
		elseif eat("P") then
			return property(true)
		end
		return nil
	end

	const function bracket(): Node
		at += 1
		const negated = eat("%^") ~= nil
		const tests: { Characters.Test } = {}
		const from = at
		local quoting = false

		const function one(): number?
			-- The next character, or nothing after a whole class.
			if not quoting and peek("\\") then
				at += 1
				const test = class()
				if test then
					table.insert(tests, test)
					return nil
				elseif eat("b") then
					return 8
				end
				const digits = eat("[1-7][0-7]?[0-7]?")
				const code = if digits then tonumber(digits, 8) else number()
				if code then
					return code
				elseif at > #pattern then
					wrong("\\ at end of pattern")
				end
				const char = eat("%w")
				if char then
					wrong("unrecognized character follows \\")
				end
			end
			const char = Characters.at(pattern, at, wide)
			at += #char
			return Characters.code(char)
		end

		while true do
			if eat("\\E") then
				quoting = false
				continue
			elseif not quoting and eat("\\Q") then
				quoting = true
				continue
			elseif at > #pattern then
				wrong("missing terminating ] for character class")
			elseif not quoting and peek("]") and at > from then
				at += 1
				break
			end
			const no, name = string.match(pattern, "^%[:(%^?)(%a+):%]", at)
			if name and not quoting then
				const test = Characters.class(name :: string, flags.i)
				if not test then
					wrong("unknown POSIX class name")
				end
				const wanted = no == ""
				table.insert(tests, function(code)
					return (test :: Characters.Test)(code) == wanted
				end)
				at += #(name :: string) + #(no :: string) + 4
				continue
			end
			const first = one()
			const dash = first and not quoting and peek("-") and at < #pattern
			if dash and string.sub(pattern, at + 1, at + 1) ~= "]" then
				at += 1
				const last = one()
				if not last then
					wrong("invalid range in character class")
				elseif (last :: number) < (first :: number) then
					wrong("range out of order in character class")
				end
				table.insert(tests, function(code)
					return code >= (first :: number) and code <= (last :: number)
				end)
			elseif first then
				table.insert(tests, function(code)
					return code == first
				end)
			end
		end
		const all = Characters.any(tests, flags.i, wide)
		return step(function(code)
			return all(code) ~= negated
		end)
	end

	const function name(open: string, close: string): string?
		return eat(`{open}([%a_][%w_]*){close}`)
	end

	const function reference(): Node?
		-- `\1`, `\g{-1}`, `\k<name>`, or a call as `\g<1>`.
		const function back(to: number | string): Node
			const node: Node = { kind = "back", to = to, fold = flags.i }
			table.insert(backs, { node = node, at = at })
			return node
		end
		const digits = string.match(pattern, "^[1-9]%d*", at)
		if digits then
			const n = tonumber(digits) :: number
			if n < 10 or n <= groups then
				at += #digits
				return back(n)
			end
			const octal = eat("[1-3][0-7][0-7]") or eat("[1-7][0-7]?")
			if octal then
				return literal(Characters.char(tonumber(octal, 8) :: number, wide))
			end
			at += #digits
			return back(n)
		elseif eat("k") then
			const to = name("{", "}") or name("<", ">") or name("'", "'")
			if not to then
				wrong("\\k is not followed by a braced, angle-bracketed, or quoted name")
			end
			return back(to :: string)
		elseif eat("g") then
			const called = eat("<([^>]+)>") or eat("'([^']+)'")
			if called then
				const sign = string.match(called, "^[+-]")
				const n = tonumber(called)
				const to = if n and sign == "-" then
						groups + 1 + n
					elseif n and sign == "+" then
						groups + n
					else
						n or called
				const call: Node = { kind = "call", to = to }
				table.insert(calls, { node = call, at = at })
				return call
			end
			const to = eat("{([^}]+)}") or eat("[+-]?%d+")
			if not to then
				wrong(
					"\\g is not followed by a braced, angle-bracketed, or quoted name/number or by a plain number"
				)
			end
			const text = to :: string
			const n = tonumber(text)
			if n and string.find(text, "^-") then
				if groups + 1 + n < 1 then
					wrong(MISSING)
				end
				return back(groups + 1 + n)
			end
			return back(if n and string.find(text, "^+") then groups + n else n or text)
		end
		return nil
	end

	local choice: (reset: boolean?) -> Node

	const function close()
		if not eat("%)") then
			wrong("missing closing parenthesis")
		end
	end

	const function inner(kind: string): Node
		const before = table.clone(flags)
		const node: Node = { kind = kind, node = choice() }
		close()
		flags = before
		return node
	end

	const function capture(called: string?): Node
		groups += 1
		const own = groups
		if called then
			const same = names[called] or {}
			names[called] = same
			if #same > 0 and not table.find(same, own) then
				wrong("two named subpatterns have the same name (PCRE2_DUPNAMES not set)")
			end
			table.insert(same, own)
		end
		const node = inner("group")
		node.to = own
		bodies[own] = bodies[own] or node
		return node
	end

	const function look(): Node?
		const mark = eat("%?<?[=!]")
		if not mark then
			return nil
		end
		looks += 1
		const node = inner("look")
		looks -= 1
		node.behind = string.find(mark, "<", 1, true) ~= nil
		node.negative = string.find(mark, "!", 1, true) ~= nil
		return node
	end

	const function conditional(): Node
		-- `(?(1)yes|no)`, after the second parenthesis.
		local test: Node? = nil
		const digits = eat("([+-]?%d+)%)")
		if digits then
			const n = tonumber(digits) :: number
			const sign = string.sub(digits, 1, 1)
			test = {
				kind = "set?",
				to = if sign == "-" then groups + 1 + n elseif sign == "+" then groups + n else n,
			}
		elseif eat("DEFINE%)") then
			test = { kind = "never" }
		elseif peek("?") then
			test = look()
			if not test then
				wrong("assertion expected after (?( or (?(?C)")
			end
		else
			const recursed = eat("R(%d*)%)") or (if eat("R&") then eat("([%w_]+)%)") else nil)
			if recursed then
				test = {
					kind = "within",
					to = if recursed == "" then 0 else tonumber(recursed) or recursed,
				}
			else
				const to = eat("<([%w_]+)>%)") or eat("'([%w_]+)'%)") or eat("([%w_]+)%)")
				if not to then
					wrong("missing closing parenthesis for condition")
				end
				test = { kind = "set?", to = to :: string }
			end
		end
		if test and (test.kind == "set?" or test.kind == "within") then
			table.insert(calls, { node = test :: Node, at = at })
		end
		const before = table.clone(flags)
		const branches = choice()
		flags = before
		close()
		const list = if branches.kind == "choice" then branches.list :: { Node } else { branches }
		if #list > 2 then
			wrong("conditional subpattern contains more than two branches")
		end
		const node: Node = { kind = "if", test = test :: any, list = list :: any }
		return node
	end

	const function verb(): Node
		const what = string.match(pattern, "^%*([%u]*)", at) :: string
		const stop = string.find(pattern, ")", at, true)
		if not stop then
			wrong("missing closing parenthesis")
		end
		const rest = string.sub(pattern, at + 1 + #what, stop :: number - 1)
		at = stop :: number + 1
		const known = VERBS[what]
		if known and (rest == "" or string.sub(rest, 1, 1) == ":") and what ~= "" then
			return { kind = "verb", text = known }
		elseif what == "MARK" or what == "" and string.sub(rest, 1, 1) == ":" then
			return { kind = "verb", text = "mark" }
		end
		return wrong("(*VERB) not recognized or malformed")
	end

	const function switch(): Node?
		-- `(?i)` holds until the group ends, and `(?i:...)` for what is in it.
		const text = string.match(pattern, "^%?([imsxnJU^-]*)[:)]", at)
		if not text then
			return nil
		end
		at += 1 + #text
		const before = table.clone(flags)
		const now = table.clone(flags) :: any
		local on = true
		for letter in string.gmatch(text, ".") do
			if letter == "-" then
				on = false
			elseif letter == "^" then
				now.i, now.m, now.s, now.x, now.n = false, false, false, false, false
			else
				now[letter] = on
			end
		end
		flags = now
		if eat("%)") then
			return { kind = "sequence", list = {} }
		end
		at += 1
		const node = choice()
		flags = before
		close()
		return node
	end

	const function call(to: number | string): Node
		if not eat("%)") then
			wrong("(?R (recursive pattern call) must be followed by a closing parenthesis")
		end
		const node: Node = { kind = "call", to = to }
		table.insert(calls, { node = node, at = at })
		return node
	end

	const function group(): Node?
		at += 1
		if peek("*") then
			return verb()
		elseif not peek("?") then
			return if flags.n then inner("plain") else capture(nil)
		elseif eat("%?#") then
			const stop = string.find(pattern, ")", at, true)
			if not stop then
				wrong("missing ) after (?# comment")
			end
			at = stop :: number + 1
			return nil
		elseif eat("%?>") then
			return inner("atomic")
		elseif eat("%?|") then
			const before = table.clone(flags)
			const node = choice(true)
			flags = before
			close()
			return node
		elseif eat("%?%(") then
			return conditional()
		end
		const looks = look()
		if looks then
			return looks
		end
		local called = name("%?P?<", ">") or name("%?'", "'")
		if called then
			return capture(called)
		end
		called = name("%?P=", "%)")
		if called then
			const node: Node = { kind = "back", to = called, fold = flags.i }
			table.insert(backs, { node = node, at = at })
			return node
		end
		called = name("%?P>", "") or name("%?&", "")
		if called then
			return call(called)
		elseif eat("%?R") then
			return call(0)
		end
		const digits = eat("%?([+-]?%d+)")
		if digits then
			const n = tonumber(digits) :: number
			const sign = string.sub(digits, 1, 1)
			return call(
				if sign == "-" then groups + 1 + n elseif sign == "+" then groups + n else n
			)
		end
		if string.find(pattern, "^%?P?<%d", at) or string.find(pattern, "^%?'%d", at) then
			wrong("subpattern name must start with a non-digit")
		elseif string.find(pattern, "^%?P?<[%a_]", at) or string.find(pattern, "^%?'[%a_]", at) then
			wrong("syntax error in subpattern name (missing terminator?)")
		end
		return switch() or wrong("unrecognized character after (? or (?-")
	end

	const function skip()
		-- What `(?x)` lets a pattern have between its parts.
		while flags.x and not quoted do
			if not eat("%s+") and not eat("#[^\n]*\n?") then
				break
			end
		end
	end

	const function escape(): Node
		at += 1
		if at > #pattern then
			wrong("\\ at end of pattern")
		end
		const check = eat("[AZzGbB]")
		if check then
			return { kind = "check", text = CHECKS[check] }
		elseif eat("K") then
			if looks > 0 then
				later(
					"\\K is not allowed in lookarounds (but see PCRE2_EXTRA_ALLOW_LOOKAROUND_BSK)",
					at
				)
			end
			return { kind = "keep" }
		elseif eat("R") then
			return { kind = "newline" }
		elseif eat("X") then
			return { kind = "cluster" }
		end
		const test = class()
		if test then
			return step(test)
		end
		const node = reference()
		if node then
			return node
		end
		const code = number()
		if code then
			if code > 0x10FFFF or not wide and code > 255 then
				wrong("character code point value in \\x{} or \\o{} is too large")
			end
			return literal(Characters.char(code, wide))
		elseif string.find(pattern, "^%w", at) then
			wrong("unrecognized character follows \\")
		end
		const char = Characters.at(pattern, at, wide)
		at += #char
		return literal(char)
	end

	const function atom(): Node?
		const char = Characters.at(pattern, at, wide)
		if char == "(" then
			return group() or { kind = "sequence", list = {} }
		elseif char == "[" then
			return bracket()
		elseif char == "\\" then
			return escape()
		end
		at += #char
		if char == "." then
			const all = flags.s
			return step(function(code)
				return all or code ~= 10
			end)
		elseif char == "^" then
			return { kind = "check", text = if flags.m then "linestart" else "start" }
		elseif char == "$" then
			return { kind = "check", text = if flags.m then "lineend" else "stop" }
		elseif char == "*" or char == "+" or char == "?" then
			wrong("quantifier does not follow a repeatable item")
		end
		return literal(char)
	end

	const function times(): (number?, number)
		skip()
		const mark = eat("[*+?]")
		if mark then
			return if mark == "+" then 1 else 0, if mark == "?" then 1 else math.huge
		end
		const low, comma, high = string.match(pattern, "^{ *(%d+) *(,?) *(%d*) *}", at)
		if not low then
			return nil, 0
		end
		eat("{[^}]*}")
		const least = tonumber(low) :: number
		const most = if comma == "" then least else tonumber(high) or math.huge
		if least > MOST or most > MOST and most < math.huge then
			wrong("number too big in {} quantifier")
		elseif most < least then
			wrong("numbers out of order in {} quantifier")
		end
		return least, most
	end

	const function repeated(node: Node): Node
		const least, most = times()
		if not least then
			return node
		end
		const way = if eat("%+") then "possessive" elseif eat("%?") then "lazy" else "greedy"
		if times() or node.kind == "keep" or node.kind == "verb" and node.text ~= "accept" then
			wrong("quantifier does not follow a repeatable item")
		elseif node.kind ~= "check" then
			return { kind = "repeat", node = node, least = least, most = most, way = way }
		end
		return if least == 0 then { kind = "sequence", list = {} } else node
	end

	const function sequence(): Node
		const list: { Node } = {}
		while true do
			if eat("\\E") then
				quoted = false
				continue
			elseif quoted and at <= #pattern then
				const char = Characters.at(pattern, at, wide)
				at += #char
				const after = eat("\\E")
				quoted = not after
				const node = literal(char)
				table.insert(list, if after then repeated(node) else node)
				continue
			elseif eat("\\Q") then
				quoted = true
				continue
			end
			skip()
			if at > #pattern or peek("|") or peek(")") then
				break
			end
			const node = repeated(atom() :: Node)
			table.insert(list, node)
		end
		return { kind = "sequence", list = list }
	end

	choice = function(reset)
		const from, most = groups, { groups }
		const list = { sequence() }
		while peek("|") do
			at += 1
			table.insert(most, groups)
			if reset then
				groups = from
			end
			table.insert(list, sequence())
		end
		groups = math.max(groups, unpack(most))
		return if #list == 1 then list[1] else { kind = "choice", list = list } :: Node
	end

	while true do
		-- What a pattern may ask of the engine first.
		const asked = string.match(pattern, "^%(%*([%u%d_]+)%)", at)
		if not asked or not ASKED[asked] then
			break
		end
		at += #(asked :: string) + 3
	end
	const node = choice()
	if at <= #pattern then
		wrong("unmatched closing parenthesis")
	end
	const function found(to: any): number?
		const n = if type(to) == "string" then (names[to] or {})[1] else to
		return if n and n <= groups and n >= 0 then n else nil
	end
	for _, one in calls do
		const to = found(one.node.to)
		if to == nil then
			later(MISSING, one.at)
			one.node.kind, one.node.text = "verb", "fail"
		elseif one.node.kind == "call" then
			one.node.to = to
		end
	end
	for _, one in backs do
		if not found(one.node.to) then
			later(MISSING, one.at)
		end
	end
	const why = if late then (late :: { why: string }).why else nil
	return { node = node, groups = groups, names = names, bodies = bodies, late = why }
end
