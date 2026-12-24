--!strict
-- How strings sort in each locale, with glibc's rules: a character has weights on up to four
-- levels, and the first level that differs decides. See tools/locales/build.py for the tables.
local Packed = require("./Packed")

type Shape = { rule: number, first: number, middle: { { number } }, last: number }
-- What tells an entry from the one before it. `key` is all of the sequence but its last character.
type Token = { shape: number, key: { number }, step: number, first: { number }, last: { number } }
-- Characters `by` apart that share a token. `first` and `last` are the weights before the run.
type Run = { from: number, by: number, count: number, token: Token, first: number, last: number }
type Weights = { rule: number, levels: { { number } } }
type Entry = { rule: number, levels: { string } }
type Sequence = { after: { number }, weights: Weights }
type Sequences = { { after: { number }, entry: Entry } }
type Order = {
	parent: Order?,
	levels: number,
	rules: { { number } },
	shapes: { Shape },
	runs: { Run },
	own: { [number]: Weights },
	-- Characters with one weight, on the first level: 4 times the weight, plus the rule.
	plain: { [number]: number },
	starts: { [number]: { Sequence } },
	gone: { [string]: boolean },
	entries: { [number]: Entry },
	sequences: { [number]: Sequences },
}

-- Weights that are in no parent stand between two that are, this far apart.
local STEP = 131072
local UNKNOWN = 0x110000
local BACKWARD, POSITION = 2, 4

local function line(index: number): string
	local all = require("./CollationsA") .. require("./CollationsB") .. require("./CollationsC")
	local LocaleText = require("./LocaleText")
	local at = 1
	for place, size in string.split(LocaleText.orders, " ") do
		if place == index then
			return string.sub(all, at, at + (tonumber(size) :: number) - 1)
		end
		at += tonumber(size) :: number
	end
	error(`lasm: no order {index}`)
end

local function numbers(take: () -> number, count: number): { number }
	local out = table.create(count, 0)
	for i = 1, count do
		out[i] = take()
	end
	return out
end

local function tokenOf(take: () -> number, shapes: { Shape }): Token
	local shape = take()
	local key = numbers(take, take())
	local step = Packed.signed(take())
	local function steps(count: number): { number }
		local out = numbers(take, count)
		for i, n in out do
			out[i] = Packed.signed(n)
		end
		return out
	end
	local sizes = shapes[shape + 1]
	return {
		shape = shape,
		key = key,
		step = step,
		first = steps(sizes.first),
		last = steps(sizes.last),
	}
end

-- Calls `each` with every token and how many entries in a row have it.
local function unfold(take: () -> number, shapes: { Shape }, each: (Token, number) -> ())
	local listed = {}
	for i = 1, take() do
		listed[i] = tokenOf(take, shapes)
	end
	for _ = 1, take() do
		local n = take()
		local token = listed[n // 2] or tokenOf(take, shapes)
		each(token, if n % 2 == 1 then take() else 1)
	end
end

local function sum(steps: { number }): number
	local total = 0
	for _, step in steps do
		total += step
	end
	return total
end

-- The weights an entry has, told from `first` and `last`, or from those `old` has.
local function weights(
	order: Order,
	token: Token,
	first: number,
	last: number,
	old: Weights?
): (Weights, number, number)
	local shape = order.shapes[token.shape + 1]
	local function level(steps: { number }, before: number, had: { number }?): ({ number }, number)
		local out = table.create(#steps, 0)
		for i, step in steps do
			before = (if had and #had == #steps then had[i] * STEP else before) + step
			out[i] = before
		end
		return out, before
	end
	local one, four
	one, first = level(token.first, first, old and old.levels[1])
	four, last = level(token.last, last, old and old.levels[4])
	local levels = { one, shape.middle[1], shape.middle[2], four }
	return { rule = shape.rule, levels = levels }, first, last
end

-- The weights of one character, where `order` itself gives them.
local function found(order: Order, char: number): Weights?
	local own, plain = order.own[char], order.plain[char]
	if own then
		return own
	elseif plain then
		return { rule = plain % 4, levels = { { plain // 4 }, {}, {}, {} } }
	end
	local runs = order.runs
	local low, high = 1, #runs
	while low < high do
		local middle = (low + high + 1) // 2
		if runs[middle].from <= char then
			low = middle
		else
			high = middle - 1
		end
	end
	local run = runs[low]
	if not run or char < run.from then
		return nil
	end
	local place = (char - run.from) / run.by
	if place >= run.count or place % 1 ~= 0 then
		return nil
	end
	local token = run.token
	local first, last = run.first + place * sum(token.first), run.last + place * sum(token.last)
	return (weights(order, token, first, last))
end

local function sequence(order: Order, char: number, after: { number }): Weights?
	for _, one in order.starts[char] or {} do
		if table.concat(one.after, " ") == table.concat(after, " ") then
			return one.weights
		end
	end
	return nil
end

local NONE: Shape = { rule = 0, first = 0, middle = { {}, {} }, last = 0 }

local function load(orders: { [number]: Order }, index: number): Order
	local known = orders[index]
	if known then
		return known
	end
	local take = Packed.reader(line(index))
	local order: Order = {
		parent = if take() == 1 then load(orders, 1) else nil,
		levels = take(),
		rules = {},
		shapes = {},
		runs = {},
		own = {},
		plain = {},
		starts = {},
		gone = {},
		entries = {},
		sequences = {},
	}
	orders[index] = order
	if order.levels == 0 then
		return order
	end
	order.rules = { numbers(take, order.levels), numbers(take, order.levels) }
	local before = 0
	unfold(take, { NONE }, function(token, count)
		for _ = 1, count do
			before += token.step
			local key = table.clone(token.key)
			table.insert(key, before)
			order.gone[table.concat(key, " ")] = true
		end
	end)
	for _ = 1, take() do
		local rule, weight, count = take(), take(), take()
		local char = 0
		for place = 0, count - 1 do
			char += Packed.signed(take())
			order.plain[char] = 4 * (weight + place) + rule
		end
	end
	for i = 1, take() do
		local rule, first = take(), take()
		local two = numbers(take, take())
		local three = numbers(take, take())
		order.shapes[i] = { rule = rule, first = first, middle = { two, three }, last = take() }
	end
	local parent = order.parent
	local first, last = 0, 0
	before = 0
	unfold(take, order.shapes, function(token, count)
		if not parent and #token.key == 0 then
			local from = before + token.step
			table.insert(order.runs, {
				from = from,
				by = math.max(token.step, 1),
				count = count,
				token = token,
				first = first,
				last = last,
			})
			before += count * token.step
			first += count * sum(token.first)
			last += count * sum(token.last)
			return
		end
		for _ = 1, count do
			before += token.step
			local start = token.key[1]
			local after = table.move(token.key, 2, #token.key, 1, {})
			table.insert(after, before)
			local old: Weights? = nil
			if parent then
				old = if start then sequence(parent, start, after) else found(parent, before)
			end
			local made
			made, first, last = weights(order, token, first, last, old)
			if start then
				local list = order.starts[start] or {}
				order.starts[start] = list
				table.insert(list, { after = after, weights = made })
			else
				order.own[before] = made
			end
		end
	end)
	return order
end

-- A weight as bytes that sort as it does, none of them below 2.
local function encoded(order: Order, made: Weights, scale: number): Entry
	local levels = table.create(order.levels, "")
	for i = 1, order.levels do
		local out = {}
		for _, weight in made.levels[i] do
			local n = weight * scale
			if order.parent then
				table.insert(out, utf8.char(n // STEP + 1) .. utf8.char(n % STEP + 1))
			else
				table.insert(out, utf8.char(n + 1))
			end
		end
		levels[i] = table.concat(out)
	end
	return { rule = made.rule, levels = levels }
end

local function entry(order: Order, char: number): Entry
	local known = order.entries[char]
	if known then
		return known
	end
	local own, parent = found(order, char), order.parent
	local made: Entry
	if own then
		made = encoded(order, own, 1)
	else
		local old = if parent and not order.gone[`{char}`] then found(parent, char) else nil
		made = if old then encoded(order, old, STEP) else entry(order, UNKNOWN)
	end
	order.entries[char] = made
	return made
end

-- The sequences that start with a character and have weights of their own, the longest first.
local function sequences(order: Order, char: number): Sequences
	local known = order.sequences[char]
	if known then
		return known
	end
	local out: Sequences = {}
	local seen = {}
	local function add(from: Order, scale: number)
		for _, one in from.starts[char] or {} do
			local name = `{char} {table.concat(one.after, " ")}`
			if not seen[name] and not (from ~= order and order.gone[name]) then
				seen[name] = true
				table.insert(out, { after = one.after, entry = encoded(order, one.weights, scale) })
			end
		end
	end
	add(order, 1)
	if order.parent then
		add(order.parent, STEP)
	end
	table.sort(out, function(a: any, b: any): boolean
		return #a.after > #b.after
	end)
	order.sequences[char] = out
	return out
end

-- glibc sorts strings of bytes by looking up each byte of a character that is in no table.
local function bytes(char: number): number
	return if char < 0x80 then 1 elseif char < 0x800 then 2 elseif char < 0x10000 then 3 else 4
end

local function entries(order: Order, chars: { number }, wide: boolean): { Entry }
	local out = {}
	local at = 1
	while at <= #chars do
		local char = chars[at]
		local made: Entry? = nil
		for _, one in sequences(order, char) do
			local same = true
			for i, after in one.after do
				if chars[at + i] ~= after then
					same = false
					break
				end
			end
			if same then
				made = one.entry
				at += #one.after
				break
			end
		end
		made = made or entry(order, char)
		table.insert(out, made :: Entry)
		if not wide and char >= 0x80 and char < UNKNOWN and made == entry(order, UNKNOWN) then
			for _ = 2, bytes(char) do
				table.insert(out, made :: Entry)
			end
		end
		at += 1
	end
	return out
end

local function key(order: Order, chars: { number }, wide: boolean): string
	if order.levels == 0 then
		return utf8.char(table.unpack(chars))
	end
	local read = entries(order, chars, wide)
	local out: { string } = {}
	for level = 1, order.levels do
		if level > 1 then
			table.insert(out, "\1")
		end
		local size = #out
		local backwards: { string } = {}
		local function flush()
			for i = #backwards, 1, -1 do
				table.insert(out, backwards[i])
			end
			table.clear(backwards)
		end
		local skipped = 1
		for _, one in read do
			local rule, made = order.rules[one.rule + 1][level], one.levels[level]
			if bit32.btest(rule, BACKWARD) then
				if made ~= "" then
					table.insert(backwards, made)
				end
				continue
			end
			flush()
			if bit32.btest(rule, POSITION) then
				if made == "" then
					skipped += 1
					continue
				end
				table.insert(out, utf8.char(skipped))
				skipped = 1
			end
			table.insert(out, made)
		end
		flush()
		if level > 1 and level == order.levels and #out == size then
			table.remove(out)
		end
	end
	return table.concat(out)
end

type Walk = { read: { Entry }, seen: number }

-- The entries of a string in the order `strcoll` compares them on one level: a function that gives
-- the next one with a weight there, and how far it is from the one before. Runs that sort
-- backwards come last first. When an entry without a weight comes just before such a run, glibc
-- reads as many entries as the run has from that entry on, and so does this.
local function walk(order: Order, text: Walk, level: number): () -> (number, string)
	local read = text.read
	local at, kept, count = 1, 1, 0
	-- Where the run being read backwards starts, -1 for none.
	local first, left, from, saved, now = -1, 0, 1, 0, 0
	return function()
		local distance = 0
		while true do
			distance += 1
			if first >= 0 then
				if left > first then
					now = from + left - first - 1
					left -= 1
					at = kept
				elseif count < text.seen then
					now, first = saved, -1
				else
					return distance, ""
				end
			else
				local start, before = text.seen, now
				while at <= #read do
					before, now = now, at
					at += 1
					count = text.seen
					text.seen += 1
					if not bit32.btest(order.rules[read[now].rule + 1][level], BACKWARD) then
						break
					end
					count += 1
				end
				if start > count or start == count and count == text.seen then
					return distance, ""
				elseif start < count then
					first, left = start, count
					from, kept = kept, at
					if text.seen > count then
						left -= 1
						saved, now = now, before
					end
					left = math.max(left - 1, start)
				end
			end
			local made = read[now].levels[level]
			if made ~= "" then
				kept = at
				return distance, made
			end
		end
	end
end

local function sign(a: any, b: any): number
	return if a < b then -1 elseif a > b then 1 else 0
end

local function compare(order: Order, a: { number }, b: { number }, wide: boolean): number
	if order.levels == 0 or #a == 0 or #b == 0 then
		for i, char in a do
			if char ~= b[i] then
				return if b[i] and char < b[i] then -1 else 1
			end
		end
		return if #a < #b then -1 else 0
	end
	local one = { read = entries(order, a, wide), seen = 0 }
	local two = { read = entries(order, b, wide), seen = 0 }
	for level = 1, order.levels do
		local nextOne, nextTwo = walk(order, one, level), walk(order, two, level)
		if bit32.btest(order.rules[one.read[1].rule + 1][level], POSITION) then
			while true do
				local far, made = nextOne()
				local farther, other = nextTwo()
				if made == "" or other == "" then
					if made ~= other then
						return if made == "" then -1 else 1
					end
					break
				elseif far ~= farther or made ~= other then
					return if far ~= farther then sign(far, farther) else sign(made, other)
				end
			end
		else
			local function all(following: () -> (number, string)): string
				local out = {}
				while true do
					local _, made = following()
					if made == "" then
						return table.concat(out)
					end
					table.insert(out, made)
				end
			end
			local result = sign(all(nextOne), all(nextTwo))
			if result ~= 0 then
				return result
			end
		end
	end
	return 0
end

export type Collate = {
	-- What `strxfrm` makes of characters in an order: strings that compare byte by byte as the
	-- locale sorts them. `wide` is for `wchar_t`.
	key: (index: number, chars: { number }, wide: boolean) -> string,
	-- What `strcoll` finds: -1, 0 or 1.
	compare: (index: number, a: { number }, b: { number }, wide: boolean) -> number,
}

--- The orders of the locales. Each is unpacked when it is first used.
local function new(): Collate
	local orders: { [number]: Order } = {}
	return {
		key = function(index, chars, wide)
			return key(load(orders, index), chars, wide)
		end,
		compare = function(index, a, b, wide)
			return compare(load(orders, index), a, b, wide)
		end,
	}
end

return { new = new }
