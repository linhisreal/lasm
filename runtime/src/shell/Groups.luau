--!strict
export type Node = {
	kind: string,
	text: string?,
	test: ((char: string) -> boolean)?,
	number: number?,
	list: { Node }?,
	node: Node?,
	least: number?,
	most: number?,
}
-- The length of what a node takes at a place.
type Takes = (text: string, at: number) -> number?
type Tree = {
	kind: string,
	left: Tree?,
	right: Tree?,
	takes: Takes?,
	number: number,
	rule: number,
	optional: boolean,
	copied: boolean,
	index: number,
	first: Tree,
	next: Tree?,
}
export type Groups = {
	-- Where the longest match from a place ends, for patterns that `twists` is about.
	reach: (text: string, start: number) -> number?,
	-- Nothing where glibc finds no way through, and then whether it looks further on.
	fill: (text: string, start: number, stop: number) -> ({ [number]: number? }?, boolean),
}

-- What must be around a place for a node to count there.
const WORD_BEFORE, NO_WORD_BEFORE, WORD_AFTER, NO_WORD_AFTER = 1, 2, 4, 8
const LINE_BEFORE, LINE_AFTER, TEXT_BEFORE, TEXT_AFTER = 16, 32, 64, 128
const BEFORE = WORD_BEFORE + NO_WORD_BEFORE + LINE_BEFORE + TEXT_BEFORE
const AFTER = WORD_AFTER + NO_WORD_AFTER + LINE_AFTER + TEXT_AFTER
const NEWLINE = 10
const RULES: { [string]: { number } } = {
	start = { TEXT_BEFORE },
	linestart = { LINE_BEFORE },
	stop = { TEXT_AFTER },
	lineend = { LINE_AFTER },
	wordstart = { NO_WORD_BEFORE + WORD_AFTER },
	wordend = { WORD_BEFORE + NO_WORD_AFTER },
	wordedge = { NO_WORD_BEFORE + WORD_AFTER, WORD_BEFORE + NO_WORD_AFTER },
	notedge = { WORD_BEFORE + WORD_AFTER, NO_WORD_BEFORE + NO_WORD_AFTER },
}

const function tree(kind: string, left: Tree?, right: Tree?): Tree
	const self = {
		kind = kind,
		left = left,
		right = right,
		number = 0,
		rule = 0,
		optional = false,
		copied = false,
		index = 0,
	} :: Tree
	self.first = self
	return self
end

const function duplicate(from: Tree): Tree
	-- A copy forgets that it was optional, which shows in what its group holds.
	const self = tree(
		from.kind,
		if from.left then duplicate(from.left) else nil,
		if from.right then duplicate(from.right) else nil
	)
	self.takes, self.number, self.rule, self.copied = from.takes, from.number, from.rule, true
	return self
end

const function joined(a: Tree?, b: Tree?): Tree?
	return if a and b then tree("join", a, b) else a or b
end

const function grown(node: Node, character: (string, number) -> string): Tree?
	const kind = node.kind
	if kind == "text" then
		const own = node.text :: string
		const self = tree("take")
		self.takes = function(text, at)
			return if string.sub(text, at, at + #own - 1) == own then #own else nil
		end
		return self
	elseif kind == "test" then
		const test = node.test :: (string) -> boolean
		const self = tree("take")
		self.takes = function(text, at)
			const char = character(text, at)
			return if char ~= "" and test(char) then #char else nil
		end
		return self
	elseif kind == "check" then
		const rules = RULES[node.text :: string]
		const one, two = tree("rule"), tree("rule")
		one.rule, two.rule = rules[1], rules[2] or 0
		return if rules[2] then tree("either", one, two) else one
	elseif kind == "group" then
		const self = tree("group", grown(node.node :: Node, character))
		self.number = node.number :: number
		return self
	elseif kind == "sequence" then
		local all: Tree? = nil
		for _, one in node.list :: { Node } do
			all = joined(all, grown(one, character))
		end
		return all
	elseif kind == "choice" then
		local all: Tree? = nil
		for i, one in node.list :: { Node } do
			const next = grown(one, character)
			all = if i == 1 then next else tree("either", all, next)
		end
		return all
	end

	local one = grown(node.node :: Node, character)
	const least, most = node.least :: number, node.most :: number
	if not one or most == 0 then
		return nil
	end
	local before: Tree? = nil
	if least > 0 then
		before = one
		for _ = 2, least do
			one = duplicate(one :: Tree)
			before = joined(before, one)
		end
		if least == most then
			return before
		end
		one = duplicate(one :: Tree)
	end
	const first = one :: Tree
	first.optional = first.kind == "group"
	local all = tree(if most == math.huge then "loop" else "either", first)
	if most ~= math.huge then
		-- `a{0,2}` is `((a)?a)?`.
		for _ = least + 2, most do
			one = duplicate(one :: Tree)
			all = tree("either", tree("join", all, one))
		end
	end
	return joined(before, all)
end

export function twists(node: Node, repeated: boolean?): boolean
	-- `^` and the like in what is repeated, whose copies glibc lets match elsewhere too.
	if node.kind == "check" then
		return repeated or false
	end
	for _, one in node.list or { node.node } do
		if twists(one, repeated or node.kind == "repeat") then
			return true
		end
	end
	return false
end

export function greedy(node: Node, inside: boolean?): boolean
	-- Without groups in what is repeated, glibc's way is the first one that a greedy search takes.
	const kind = node.kind
	if kind == "text" or kind == "test" then
		return node.text ~= ""
	elseif kind == "group" then
		return greedy(node.node :: Node, true)
	elseif kind == "repeat" then
		const own = (node.node :: Node).kind
		return own == "text" or own == "test"
	elseif kind == "check" then
		return false
	end
	const list = node.list :: { Node }
	for i, one in list do
		const edge = kind == "sequence"
			and not inside
			and (i == 1 and one.text == "start" or i == #list and one.text == "stop")
		if not edge and not greedy(one, inside or kind == "choice") then
			return false
		end
	end
	return #list > 0
end

export function new(
	node: Node,
	groups: number,
	character: (text: string, at: number) -> string,
	word: (text: string, at: number) -> boolean
): Groups
	-- What the groups hold depends on the order of glibc's own nodes, copies included.
	const same: { [number]: number } = {}
	const root = joined(grown(node, character), tree("end")) :: Tree

	const function unnest(at: Tree)
		-- A group that is all of another one has the same place.
		const inner = at.left
		if at.kind == "group" and inner and inner.kind == "group" then
			at.left = inner.left
			same[inner.number] = same[at.number] or at.number
		end
		if at.left then
			unnest(at.left)
		end
		if at.right then
			unnest(at.right)
		end
	end
	unnest(root)

	const function opened(at: Tree?): Tree?
		if not at then
			return nil
		end
		at.left, at.right = opened(at.left), opened(at.right)
		if at.kind ~= "group" then
			return at
		end
		const open, close = tree("open"), tree("close")
		open.number, close.number = at.number, at.number
		close.optional = at.optional
		return tree("join", open, joined(at.left, close))
	end
	opened(root)

	const kinds: { string }, takes: { Takes? }, numbers: { number } = {}, {}, {}
	const rules: { number }, optional: { boolean }, copied: { boolean } = {}, {}, {}
	const ways: { { number } }, nexts: { number }, sources: { number } = {}, {}, {}

	const function made(kind: string, number: number, take: Takes?): number
		table.insert(kinds, kind)
		const index = #kinds
		takes[index], numbers[index], rules[index] = take, number, 0
		optional[index], copied[index], ways[index], nexts[index] = false, false, {}, 0
		sources[index] = 0
		return index
	end

	const function numbered(at: Tree)
		if at.left then
			numbered(at.left)
		end
		if at.right then
			numbered(at.right)
		end
		if at.kind == "join" then
			const left = at.left :: Tree
			at.first, at.index = left.first, left.index
			return
		end
		at.index = made(at.kind, at.number, at.takes)
		rules[at.index], optional[at.index] = at.rule, at.optional
		copied[at.index] = at.copied
	end
	numbered(root)

	const function linked(at: Tree)
		const left, right, next = at.left, at.right, at.next
		if at.kind == "join" and left and right then
			left.next, right.next = right.first, next
		elseif at.kind == "loop" and left then
			left.next = at
		else
			if left then
				left.next = next
			end
			if right then
				right.next = next
			end
		end
		const after = if next then next.first.index else 0
		if at.kind == "loop" or at.kind == "either" then
			const a = if left then left.first.index else after
			const b = if right then right.first.index else after
			-- In order of number.
			ways[at.index] = if a == b then { a } else { math.min(a, b), math.max(a, b) }
		elseif at.kind == "take" then
			nexts[at.index] = after
		elseif at.kind ~= "join" and at.kind ~= "end" then
			ways[at.index] = { after }
		end
		if left then
			linked(left)
		end
		if right then
			linked(right)
		end
	end
	linked(root)

	const function copy(from: number, rule: number): number
		const index = made(kinds[from], numbers[from], takes[from])
		rules[index], optional[index] = bit32.bor(rule, rules[from]), optional[from]
		copied[index], sources[index] = true, from
		return index
	end

	const function add(index: number, way: number)
		const list = ways[index]
		if list[1] ~= way then
			table.insert(list, way)
			table.sort(list)
		end
	end

	const function known(from: number, rule: number): number?
		local index = #kinds
		while index > 1 and copied[index] do
			if sources[index] == from and rules[index] == rule then
				return index
			end
			index -= 1
		end
		return nil
	end

	local ruled: (from: number, to: number, top: number, rule: number) -> ()
	ruled = function(from, to, top, rule)
		-- What comes after `^` and the like without taking anything is copied to hold only there.
		while true do
			const all = table.clone(ways[from])
			if #all == 0 then
				nexts[to] = nexts[from]
				return
			end
			ways[to] = {}
			local way = all[1]
			if #all == 1 then
				if from == top and to ~= from then
					add(to, way)
					return
				end
				rule = bit32.bor(rule, rules[from])
			else
				local there = known(way, rule)
				if not there then
					there = copy(way, rule)
					ruled(way, there :: number, top, rule)
				end
				add(to, there :: number)
				way = all[2]
			end
			const next = copy(way, rule)
			add(to, next)
			from, to = way, next
		end
	end

	const reached: { [number]: { number } } = {}
	const settled: { [number]: boolean } = {}
	const function settle(index: number)
		if settled[index] then
			return
		end
		settled[index] = true
		const list = ways[index]
		if rules[index] ~= 0 and #list > 0 and not copied[list[1]] then
			ruled(index, index, index, rules[index])
		end
		for _, way in ways[index] do
			settle(way)
		end
	end
	local index = 1
	while index <= #kinds do
		settle(index)
		index += 1
	end

	const function closure(index: number): { number }
		-- Everything that can be reached from a node without taking anything.
		const old = reached[index]
		if old then
			return old
		end
		const all, seen = { index }, { [index] = true }
		local k = 1
		while all[k] do
			for _, way in ways[all[k]] do
				if not seen[way] then
					seen[way] = true
					table.insert(all, way)
				end
			end
			k += 1
		end
		reached[index] = all
		return all
	end

	const sourced: { { number } } = {}
	for from = 1, #kinds do
		sourced[from] = {}
	end
	for from, list in ways do
		for _, way in list do
			table.insert(sourced[way], from)
		end
	end
	const begin = root.first.index

	const function holds(text: string, at: number, rule: number): boolean
		if rule == 0 then
			return true
		end
		const before, after = word(text, at - 1), word(text, at)
		return not (
			bit32.btest(rule, WORD_BEFORE) and not before
			or bit32.btest(rule, NO_WORD_BEFORE) and before
			or bit32.btest(rule, WORD_AFTER) and not after
			or bit32.btest(rule, NO_WORD_AFTER) and after
			or bit32.btest(rule, TEXT_BEFORE) and at > 1
			or bit32.btest(rule, TEXT_AFTER) and at <= #text
			or bit32.btest(rule, LINE_BEFORE) and at > 1 and string.byte(text, at - 1) ~= NEWLINE
			or bit32.btest(rule, LINE_AFTER) and at <= #text and string.byte(text, at) ~= NEWLINE
		)
	end

	const size = 2 * groups + 2

	type States = { [number]: { [number]: boolean } }
	const function enter(states: States, text: string, at: number, index: number)
		const state = states[at] or {}
		states[at] = state
		for _, one in closure(index) do
			if holds(text, at, bit32.band(rules[one], BEFORE)) then
				state[one] = true
			end
		end
	end
	const function long(text: string, at: number, index: number): number?
		const take = takes[index]
		return if take and holds(text, at, bit32.band(rules[index], AFTER)) then
				take(text, at)
			else
				nil
	end
	const function halting(states: States, text: string, at: number): number?
		local halt: number? = nil
		for index in states[at] or {} do
			if
				kinds[index] == "end"
				and index < (halt or math.huge)
				and holds(text, at, bit32.band(rules[index], AFTER))
			then
				halt = index
			end
		end
		return halt
	end

	const function reach(text: string, start: number): number?
		-- Where the longest match from there ends.
		const states: States = {}
		enter(states, text, start, begin)
		local best: number? = nil
		local last = start
		local at = start
		while at <= last do
			best = if halting(states, text, at) then at else best
			for index in states[at] or {} do
				const size = long(text, at, index)
				if size then
					enter(states, text, at + size, nexts[index])
					last = math.max(last, at + size)
				end
			end
			states[at] = nil
			at += 1
		end
		return best
	end

	const function fill(
		text: string,
		start: number,
		stop: number
	): ({ [number]: number? }?, boolean)
		const states: States = {}
		enter(states, text, start, begin)
		for at = start, stop - 1 do
			for index in states[at] or {} do
				const size = long(text, at, index)
				if size and at + size <= stop then
					enter(states, text, at + size, nexts[index])
				end
			end
		end
		const halt = halting(states, text, stop)
		if not halt then
			return nil, true
		end

		-- Only the nodes that the match can end from are left.
		const left: { [number]: { [number]: boolean } } = {}
		for at = stop, start, -1 do
			const state = states[at]
			if not state then
				continue
			end
			const own: { [number]: boolean } = {}
			const list: { number } = {}
			if at == stop then
				own[halt], list[1] = true, halt
			else
				for index in state do
					const size = long(text, at, index)
					const past = if size then left[at + size] else nil
					if past and past[nexts[index]] then
						own[index] = true
						table.insert(list, index)
					end
				end
			end
			const seen = table.clone(own)
			local k = 1
			while list[k] do
				for _, from in sourced[list[k]] do
					if not seen[from] then
						seen[from] = true
						own[from] = state[from]
						table.insert(list, from)
					end
				end
				k += 1
			end
			left[at] = own
		end

		if not left[start][begin] then
			return nil, true
		end

		local caps: { [number]: number? } = {}
		local past: { [number]: number? } = {}
		local at, now = start, begin
		local via: { [number]: boolean } = {}
		local steps = 0
		while true do
			const kind, own = kinds[now], 2 * numbers[now] + 1
			if kind == "open" then
				caps[own], caps[own + 1] = at, nil
			elseif kind == "close" then
				if (caps[own] or 0) < at then
					caps[own + 1] = at
					past = table.clone(caps)
				elseif optional[now] and past[own] then
					-- A turn that took nothing leaves what the last full one took.
					caps = table.clone(past)
				else
					caps[own + 1] = at
				end
			end
			if at == stop and now == halt then
				break
			end
			steps += 1
			const take = takes[now]
			if take then
				at += take(text, at) or 1
				now = nexts[now]
				via, steps = {}, 0
				continue
			end
			via[now] = true
			local way: number? = nil
			for _, one in ways[now] do
				if left[at] and left[at][one] then
					if not way then
						way = one
					else
						way = if via[way] then one else way
						break
					end
				end
			end
			if not way or steps > 2 * #kinds then
				return nil, false
			end
			now = way
		end
		for inner, outer in same do
			caps[2 * inner + 1], caps[2 * inner + 2] = caps[2 * outer + 1], caps[2 * outer + 2]
		end
		for k = 3, size, 2 do
			if not caps[k + 1] then
				caps[k] = nil
			end
		end
		return caps, false
	end
	return { reach = reach, fill = fill }
end
