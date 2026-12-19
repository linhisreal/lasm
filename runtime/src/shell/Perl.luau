--!strict
const Characters = require("./Characters")
const PerlSyntax = require("./PerlSyntax")

type Node = PerlSyntax.Node
-- What trying a way through the pattern gave: whether it matched, or the verb that ends it early.
type Outcome = boolean | string
-- Tries what is left of the pattern from a place in the text.
type Try = (at: number) -> Outcome
-- How often a repeat has gone round, and where the last time began.
type Turn = { count: number, from: number, held: { number? }, idle: boolean, outer: Turn? }
-- A call to a group, or to all of the pattern as 0, and what comes after it.
type Call = { to: number, back: Try, outer: Call? }
export type Options = PerlSyntax.Options
export type Perl = {
	-- Where the first match starts and ends, then the same for each group.
	find: (text: string, from: number) -> { number? }?,
	groups: number,
}

const FRAMES = 6000
const STEPS = 10000000
const VERBS = { commit = true, mark = true, prune = true, skip = true, ["then"] = true }
const TOO_LONG = "exceeded PCRE's backtracking limit"

const checks: { [string]: (text: string, at: number, from: number) -> boolean } = {
	start = function(_, at)
		return at == 1
	end,
	stop = function(text, at)
		return at == #text + 1
	end,
	last = function(text, at)
		return at == #text + 1 or at == #text and string.byte(text, at) == 10
	end,
	from = function(_, at, from)
		return at == from
	end,
	linestart = function(text, at)
		return at == 1 or at <= #text and string.byte(text, at - 1) == 10
	end,
	lineend = function(text, at)
		return at == #text + 1 or string.byte(text, at) == 10
	end,
}

const function lengths(node: Node): number?
	-- How many characters it always takes, if that never changes.
	const kind = node.kind
	if kind == "set" then
		return 1
	elseif kind == "text" then
		return utf8.len(node.text :: string) or #(node.text :: string)
	elseif kind == "check" or kind == "look" or kind == "keep" or kind == "verb" then
		return 0
	elseif kind == "group" or kind == "plain" or kind == "atomic" then
		return lengths(node.node :: Node)
	elseif kind == "repeat" then
		const one = lengths(node.node :: Node)
		return if one and node.least == node.most then one * (node.least :: number) else nil
	elseif kind == "sequence" then
		local sum = 0
		for _, part in node.list :: { Node } do
			const one = lengths(part)
			if not one then
				return nil
			end
			sum += one
		end
		return sum
	elseif kind == "choice" then
		const list = node.list :: { Node }
		const one = lengths(list[1])
		for _, other in list do
			if lengths(other) ~= one then
				return nil
			end
		end
		return one
	end
	return nil
end

const function needs(node: Node, into: { string })
	-- The texts that every match has in it.
	const kind = node.kind
	if kind == "text" then
		table.insert(into, node.text :: string)
	elseif kind == "sequence" then
		for _, part in node.list :: { Node } do
			needs(part, into)
		end
	elseif
		kind == "group"
		or kind == "plain"
		or kind == "atomic"
		or kind == "repeat"
		and node.least :: number > 0
	then
		needs(node.node :: Node, into)
	end
end

const function unchanged(before: { number? }, after: { number? }): boolean
	for k in after :: any do
		if before[k] ~= after[k] then
			return false
		end
	end
	return true
end

const function begins(node: Node): (string?, boolean, boolean)
	-- What a match must begin with, whether in any case, and whether what follows still tells.
	const kind = node.kind
	if kind == "text" then
		return Characters.at(node.text :: string, 1, true), false, false
	elseif kind == "set" and node.text then
		return node.text, true, false
	elseif kind == "group" or kind == "plain" or kind == "atomic" then
		return begins(node.node :: Node)
	elseif kind == "repeat" and node.least :: number > 0 then
		return begins(node.node :: Node)
	elseif kind == "sequence" then
		for _, part in node.list :: { Node } do
			const first, folds, on = begins(part)
			if not on then
				return first, folds, false
			end
		end
		return nil, false, true
	elseif kind == "if" and (node.test :: Node).kind == "never" then
		return nil, false, true
	elseif kind == "choice" or kind == "if" and #(node.list :: { Node }) == 2 then
		local same: string? = nil
		local fold, empty = false, true
		for i, part in node.list :: { Node } do
			const first, folds, on = begins(part)
			empty = empty and on
			if not first and not empty or i > 1 and (first ~= same or folds ~= fold) then
				return nil, false, false
			end
			same, fold = first, folds
		end
		return same, fold, empty
	elseif kind == "check" then
		const at = node.text
		return nil, false, at == "edge" or at == "inside"
	end
	return nil,
		false,
		kind == "keep" or kind == "look" or kind == "verb" and VERBS[node.text :: string] == true
end

const function build(pattern: string, options: Options): Perl
	const parsed = PerlSyntax.parse(pattern, options)
	const wide = options.wide or false
	const groups = parsed.groups
	local text, long, from = "", 0, 1
	local caps: { number? } = {}
	local kept: number? = nil
	local skipped = 1
	local steps = 0
	local call: Call? = nil
	local finished = 0
	-- Whether `(*ACCEPT)` ended the part that was run alone.
	local accepted = false

	const function count()
		steps += 1
		if steps > STEPS then
			error({ why = TOO_LONG }, 0)
		end
	end

	const function back(at: number): number
		-- Where the character before a place starts.
		at -= 1
		if wide then
			for size = 1, 3 do
				if at - size < 1 or (string.byte(text, at - size + 1) or 0) // 64 ~= 2 then
					break
				end
				const start = at - size
				if #Characters.at(text, start, true) == size + 1 then
					return start
				end
			end
		end
		return at
	end

	const wordly = Characters.escaped("w")
	const word = Characters.step(wordly, wide, false)
	const function edge(at: number): boolean
		const before = at > 1 and word(text, back(at)) ~= nil
		return before ~= (word(text, at) ~= nil)
	end

	-- One stack holds so many calls, so a long match goes on in another.
	const apart = math.max(FRAMES // (#pattern + 8), 10)
	local deep = 0
	const function deeper(run: Try, at: number): Outcome
		deep += 1
		local did: any
		if deep % apart == 0 then
			local ok
			ok, did = coroutine.resume(coroutine.create(run), at)
			if not ok then
				error(did, 0)
			end
		else
			did = run(at)
		end
		deep -= 1
		return did
	end

	const function finish(at: number): Outcome
		finished = at
		return true
	end

	const function returns(at: number): Outcome
		-- The end of a group that was called goes on after the call.
		const now = call :: Call
		const inner = caps
		call = now.outer
		const did = now.back(at)
		call, caps = now, inner
		return did
	end

	const function numbers(to: (number | string)?): { number }
		if type(to) == "number" then
			return if to <= groups then { to } else {}
		end
		return parsed.names[to :: string] or {}
	end

	const function set(to: (number | string)?): number?
		for _, n in numbers(to) do
			if caps[2 * n + 2] then
				return n
			end
		end
		return nil
	end

	local compile: (node: Node, after: Try) -> Try
	-- The choice that a `(*THEN)` goes on to the next part of, or 0 outside them all.
	local scope, scopes = 0, 0
	-- The groups around what is being compiled, and where each began.
	local around: { { number: number, starts: { number } } } = {}
	const called: { [number]: Try } = {}

	const function entry(to: number): Try
		-- A group as a call runs it. Compiled once, for it may call itself.
		return function(at: number): Outcome
			const known = called[to]
			if known then
				return known(at)
			end
			const outside, within = around, scope
			around, scope = {}, 0
			const body = if to == 0 then
					compile(parsed.node, returns)
				else
					compile(parsed.bodies[to], returns)
			around, scope = outside, within
			called[to] = body
			return body(at)
		end
	end

	const function alone(node: Node): (at: number) -> (Outcome, number)
		-- Runs a part to its own end, after which no other way through it is tried.
		const outside = around
		around = {}
		const body = compile(node, finish)
		around = outside
		return function(at: number): (Outcome, number)
			const outer = call
			call, accepted = nil, false
			const did = body(at)
			call = outer
			return did, finished
		end
	end

	const function single(node: Node, after: Try): Try
		-- A repeat of one character needs no turn for each.
		const step: PerlSyntax.Step = (node.node :: any).step
		const least, most = node.least :: number, node.most :: number
		if node.way == "lazy" then
			return function(at: number): Outcome
				local n = 0
				while true do
					if n >= least then
						count()
						const did = after(at)
						if did ~= false then
							return did
						end
					end
					const next = if n < most then step(text, at) else nil
					if not next then
						return false
					end
					at, n = next, n + 1
				end
			end
		end
		const holds = node.way == "possessive"
		return function(at: number): Outcome
			local n = 0
			while n < most do
				const next = step(text, at)
				if not next then
					break
				end
				at, n = next, n + 1
			end
			if n < least then
				return false
			elseif holds then
				return after(at)
			end
			while true do
				count()
				const did = after(at)
				if did ~= false or n == least then
					return did
				end
				at, n = back(at), n - 1
			end
		end
	end

	const function repeated(node: Node, after: Try): Try
		const least, most = node.least :: number, node.most :: number
		const lazy = node.way == "lazy"
		local turn: Turn? = nil
		local body: Try
		const function leave(at: number): Outcome
			-- What follows may come back to this repeat in an outer one's next turn.
			const own = turn :: Turn
			turn = own.outer
			const did = after(at)
			turn = own
			return did
		end
		const function again(at: number): Outcome
			const own = turn :: Turn
			turn = {
				count = own.count + 1,
				from = at,
				held = caps,
				idle = own.count > 0 and own.from == at and unchanged(own.held, caps),
				outer = own.outer,
			}
			const did = deeper(body, at)
			turn = own
			return did
		end
		const function choose(at: number): Outcome
			count()
			const own = turn :: Turn
			-- A turn that took nothing would go on for ever, or change nothing more.
			const idle = own.from == at and own.count > 0
			const stuck = idle and (most == math.huge or own.idle and unchanged(own.held, caps))
			if own.count < least then
				return again(at)
			elseif stuck or own.count >= most then
				return leave(at)
			end
			const did = if lazy then leave(at) else again(at)
			if did ~= false then
				return did
			end
			return if lazy then again(at) else leave(at)
		end
		body = compile(node.node :: Node, choose)
		return function(at: number): Outcome
			const outer = turn
			turn = { count = 0, from = 0, held = caps, idle = false, outer = outer }
			const did = choose(at)
			turn = outer
			return did
		end
	end

	const function look(node: Node, after: Try, tests: boolean?): Try
		const wanted = not node.negative
		local tries: { { run: (at: number) -> (Outcome, number), size: number } } = {}
		const inner = node.node :: Node
		const outside = scope
		scope = 0
		const list = if inner.kind == "choice" then inner.list :: { Node } else { inner }
		if node.behind then
			for _, one in list do
				const size = lengths(one)
				if not size then
					error({ why = "lookbehind assertion is not fixed length" }, 0)
				end
				table.insert(tries, { run = alone(one), size = size :: number })
			end
		else
			tries = { { run = alone(inner), size = 0 } }
		end
		scope = outside
		return function(at: number): Outcome
			const before = caps
			local found = false
			for _, try in tries do
				local start: number? = at
				for _ = 1, try.size do
					start = if start :: number > 1 then back(start :: number) else nil
					if not start then
						break
					end
				end
				if start then
					caps = table.clone(before)
					const did, stop = try.run(start)
					if did == true and (not node.behind or stop == at) then
						found, accepted = true, false
						break
					elseif type(did) == "string" and did ~= "then0" and wanted and not tests then
						-- The verb ends more than the look.
						caps = before
						return did
					end
				end
			end
			if not found or not wanted then
				caps = before
			end
			if found ~= wanted then
				return false
			end
			const did = after(at)
			caps = before
			return did
		end
	end

	const function choice(list: { Node }, after: Try): Try
		const ways: { Try } = {}
		const outside = scope
		scopes += 1
		scope = scopes
		const own = `then{scope}`
		for i, one in list do
			ways[i] = compile(one, after)
		end
		scope = outside
		return function(at: number): Outcome
			const before, from = caps, kept
			for _, way in ways do
				count()
				const did = way(at)
				if did ~= false and did ~= own then
					return did
				end
				caps, kept = before, from
			end
			return false
		end
	end

	const function branch(node: Node, after: Try): Try
		const list, test = node.list :: { Node }, node.test :: Node
		const yes = compile(list[1], after)
		const no = if list[2] then compile(list[2], after) else after
		if test.kind == "never" then
			return no
		elseif test.kind == "look" then
			-- The groups that the test sets stay set.
			const first = look(test, function(at: number): Outcome
				return yes(at)
			end, true)
			const opposite = table.clone(test)
			opposite.negative = not test.negative
			const second = look(opposite, no, true)
			return function(at: number): Outcome
				const did = first(at)
				return if did ~= false then did else second(at)
			end
		end
		return function(at: number): Outcome
			local holds
			if test.kind == "within" then
				const to = test.to
				holds = call ~= nil
					and (to == 0 or table.find(numbers(to), (call :: Call).to) ~= nil)
			else
				holds = set(test.to) ~= nil
			end
			return if holds then yes(at) else no(at)
		end
	end

	const function accept(at: number): Outcome
		if call then
			return returns(at)
		end
		accepted = true
		return finish(at)
	end

	const function verb(name: string): Try
		if name == "fail" then
			return function()
				return false
			end
		elseif name == "accept" then
			const open = table.clone(around)
			return function(at: number): Outcome
				const before = caps
				caps = table.clone(caps)
				for _, one in open do
					const n = one.number
					caps[2 * n + 1], caps[2 * n + 2] = one.starts[#one.starts], at
				end
				const did = accept(at)
				if did ~= true then
					caps = before
				end
				return did
			end
		end
		return function()
			return false
		end
	end

	compile = function(node: Node, after: Try): Try
		const kind = node.kind
		if kind == "text" then
			const wanted = node.text :: string
			const size = #wanted
			if size == 1 then
				const byte = string.byte(wanted)
				return function(at: number): Outcome
					return if string.byte(text, at) == byte then after(at + 1) else false
				end
			end
			return function(at: number): Outcome
				return if string.sub(text, at, at + size - 1) == wanted then
						after(at + size)
					else
						false
			end
		elseif kind == "set" then
			const step = node.step :: PerlSyntax.Step
			return function(at: number): Outcome
				const next = step(text, at)
				return if next then after(next) else false
			end
		elseif kind == "sequence" then
			const list = node.list :: { Node }
			for i = #list, 1, -1 do
				const one = list[i]
				if
					one.kind == "verb"
					and one.text ~= "fail"
					and one.text ~= "accept"
					and one.text ~= "mark"
				then
					-- Going back over one of these ends the attempt, or more.
					const name = if one.text == "then" then `then{scope}` else one.text :: string
					const rest = after
					after = function(at: number): Outcome
						const did = rest(at)
						if did ~= false then
							return did
						end
						skipped = at
						return name
					end
				else
					after = compile(one, after)
				end
			end
			return after
		elseif kind == "choice" then
			return choice(node.list :: { Node }, after)
		elseif kind == "plain" then
			return compile(node.node :: Node, after)
		elseif kind == "group" then
			const n = node.to :: number
			const starts: { number } = {}
			table.insert(around, { number = n, starts = starts })
			const body = compile(node.node :: Node, function(at: number): Outcome
				const before = caps
				const start = table.remove(starts) :: number
				caps = table.clone(caps)
				caps[2 * n + 1], caps[2 * n + 2] = start, at
				const did = after(at)
				if did == false then
					caps = before
				end
				table.insert(starts, start)
				return did
			end)
			table.remove(around)
			return function(at: number): Outcome
				table.insert(starts, at)
				const did = body(at)
				table.remove(starts)
				return did
			end
		elseif kind == "repeat" then
			const inner = node.node :: Node
			if
				inner.kind == "text"
				and #Characters.at(inner.text :: string, 1, wide) == #(inner.text :: string)
			then
				const code = Characters.code(inner.text :: string)
				const test = function(other: number): boolean
					return other == code
				end
				const same: Node = table.clone(node)
				same.node = { kind = "set", step = Characters.step(test, wide, false) }
				return single(same, after)
			elseif inner.kind == "set" then
				return single(node, after)
			elseif node.way == "possessive" then
				const held: Node = table.clone(node)
				held.way = "greedy"
				const whole: Node = { kind = "atomic", node = held }
				return compile(whole, after)
			end
			return repeated(node, after)
		elseif kind == "atomic" then
			const run = alone(node.node :: Node)
			return function(at: number): Outcome
				const before, from = caps, kept
				const did, stop = run(at)
				if did ~= true then
					return did
				end
				const rest = if accepted then accept(stop) else after(stop)
				if rest == false then
					caps, kept = before, from
				end
				return rest
			end
		elseif kind == "look" then
			return look(node, after)
		elseif kind == "check" then
			const name = node.text :: string
			if name == "edge" or name == "inside" then
				const wanted = name == "edge"
				return function(at: number): Outcome
					return if edge(at) == wanted then after(at) else false
				end
			end
			const check = checks[name]
			return function(at: number): Outcome
				return if check(text, at, from) then after(at) else false
			end
		elseif kind == "keep" then
			return function(at: number): Outcome
				const before = kept
				kept = at
				const did = after(at)
				if did == false then
					kept = before
				end
				return did
			end
		elseif kind == "back" then
			const to = node.to
			return function(at: number): Outcome
				const n = set(to)
				if not n then
					return false
				end
				const held = string.sub(
					text,
					caps[2 * n + 1] :: number,
					caps[2 * n + 2] :: number - 1
				)
				const again = string.sub(text, at, at + #held - 1)
				if again ~= held and not (node.fold and Characters.same(again, held, wide)) then
					return false
				end
				return after(at + #held)
			end
		elseif kind == "call" then
			const to = node.to :: number
			const run = entry(to)
			return function(at: number): Outcome
				count()
				const outer, before, from = call, caps, kept
				local left = false
				call = {
					to = to,
					back = function(stop)
						-- What the call set is as it was before.
						caps = before
						const did = after(stop)
						left = did ~= false
						return did
					end,
					outer = outer,
				}
				const did = deeper(run, at)
				call = outer
				if not left then
					-- A verb in the group ends the call and no more.
					caps, kept = before, from
					return false
				end
				return did
			end
		elseif kind == "if" then
			return branch(node, after)
		elseif kind == "verb" then
			return if node.text == "mark" then after else verb(node.text :: string)
		elseif kind == "newline" then
			return function(at: number): Outcome
				if string.sub(text, at, at + 1) == "\r\n" then
					return after(at + 2)
				end
				const next = Characters.step(Characters.escaped("v"), wide, false)(text, at)
				return if next then after(next) else false
			end
		end
		-- A character with the marks that follow it.
		const any = Characters.step(function()
			return true
		end, wide, false)
		const mark = Characters.step(Characters.property("M") :: Characters.Test, wide, false)
		return function(at: number): Outcome
			local stop = any(text, at)
			if not stop then
				return false
			end
			local next: number? = stop
			while next do
				stop = next
				next = mark(text, next)
			end
			return after(stop :: number)
		end
	end

	const root = compile(parsed.node, finish)
	if parsed.late then
		error({ why = parsed.late }, 0)
	end
	const front, folds = begins(parsed.node)
	const verbs = string.find(pattern, "(*", 1, true) ~= nil
	local first: string? = nil
	if string.find(pattern, "(*NO_START_OPT)", 1, true) then
		first = nil
	elseif front and not folds then
		-- PCRE2 looks for its first byte before it runs any verb.
		first = if verbs then string.sub(front, 1, 1) else front
	elseif front and string.find(front, "^%a$") then
		first = `[{string.lower(front)}{string.upper(front)}]`
	end
	const needed: { string } = {}
	if not verbs then
		needs(parsed.node, needed)
	end
	return {
		groups = groups,
		find = function(line, start)
			for _, part in needed do
				if not string.find(line, part, start, true) then
					return nil
				end
			end
			text, long, from = line, #line, start
			steps, deep = 0, 0
			while start <= long + 1 do
				if first then
					const next = string.find(text, first :: string, start, not folds)
					if not next then
						return nil
					end
					start = next
				end
				caps, kept, call = {}, nil, nil
				skipped = start
				const did = root(start)
				if did == true then
					caps[1], caps[2] = kept or start, finished
					return caps
				elseif did == "commit" then
					return nil
				elseif did == "skip" and skipped > start then
					start = skipped
				else
					start += if wide then math.max(#Characters.at(text, start, true), 1) else 1
				end
			end
			return nil
		end,
	}
end

const function guarded(act: () -> any): (any, string?)
	const ok, result: any = pcall(act)
	if ok then
		return result, nil
	elseif type(result) == "table" then
		return nil, result.why
	elseif string.find(tostring(result), "stack overflow", 1, true) then
		return nil, TOO_LONG
	end
	error(result, 0)
end

export function compile(pattern: string, options: Options): (Perl?, string?)
	const perl, why = guarded(function()
		return build(pattern, options)
	end)
	return perl, why
end

export function find(perl: Perl, text: string, from: number): ({ number? }?, string?)
	-- The match, or why it was given up.
	return guarded(function()
		return perl.find(text, from)
	end)
end
