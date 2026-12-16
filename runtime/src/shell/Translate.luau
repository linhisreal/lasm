--!strict
const Options = require("./Options")
const Place = require("./Place")

const ESCAPES = { a = 7, b = 8, f = 12, n = 10, r = 13, t = 9, v = 11, ["\\"] = 92 }
const CLASSES = {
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
const LONGS = {
	complement = "c",
	delete = "d",
	["squeeze-repeats"] = "s",
	["truncate-set1"] = "t",
}

-- A set in order, and what a `[c*]` in it repeats to make it long enough.
type Set = {
	bytes: { number },
	fill: number?,
	place: number,
	-- Where `[:upper:]` and `[:lower:]` are, and whether there is any other class.
	cases: { [number]: string },
	classes: boolean,
}

const function read(text: string, second: boolean, warn: (text: string) -> ()): (Set?, string?)
	-- A set of characters, or what is wrong with it.
	const set: Set = { bytes = {}, fill = nil, place = 0, cases = {}, classes = false }
	const bytes = set.bytes
	local at = 1

	const function one(): number
		const char = string.sub(text, at, at)
		if char ~= "\\" or at == #text then
			at += 1
			return (string.byte(char))
		end
		const octal = string.match(text, "^[0-7][0-7]?[0-7]?", at + 1)
		if octal then
			-- Three digits over a byte are two and one more character.
			const over = tonumber(octal, 8) :: number > 255
			const digits = if over then string.sub(octal, 1, 2) else octal
			if over then
				warn(
					`warning: the ambiguous octal escape \\{octal} is being\n\tinterpreted as the 2-byte sequence \\0{digits}, {string.sub(
						octal,
						3
					)}`
				)
			end
			at += 1 + #digits
			return tonumber(digits, 8) :: number
		end
		const next = string.sub(text, at + 1, at + 1)
		at += 2
		return ESCAPES[next] or string.byte(next)
	end

	const function shown(byte: number): string
		return if byte >= 32 and byte < 127 then
				string.char(byte)
			else
				string.format("\\%03o", byte)
	end

	while at <= #text do
		const class = string.match(text, "^%[:(.-):%]", at)
		if class then
			if not CLASSES[class] then
				return nil, `invalid character class '{class}'`
			end
			if class == "upper" or class == "lower" then
				set.cases[#bytes + 1] = class
			else
				set.classes = true
			end
			for byte = 0, 255 do
				if byte < 128 and string.find(string.char(byte), CLASSES[class]) then
					table.insert(bytes, byte)
				end
			end
			at += #class + 4
			continue
		end
		const equal = string.match(text, "^%[=(.-)=%]", at)
		if equal and #equal == 1 then
			table.insert(bytes, (string.byte(equal)))
			at += 5
			continue
		elseif equal and #equal > 1 then
			return nil, `{equal}: equivalence class operand must be a single character`
		end
		if string.sub(text, at, at) == "[" then
			const back = at
			at += 1
			if at <= #text then
				const byte = one()
				const count, stop = string.match(text, "^%*(%d*)%]()", at)
				if count then
					if not second then
						return nil, "the [c*] repeat construct may not appear in string1"
					end
					const base = if string.sub(count, 1, 1) == "0" then 8 else 10
					const many = tonumber(if count == "" then "0" else count, base) or 0
					at = tonumber(stop) :: number
					if many == 0 then
						if set.fill then
							return nil, "only one [c*] repeat construct may appear in string2"
						end
						set.fill, set.place = byte, #bytes + 1
					end
					for _ = 1, many do
						table.insert(bytes, byte)
					end
					continue
				end
				const odd = string.match(text, "^%*([^%]]*)%]", at)
				if odd and second then
					return nil, `invalid repeat count '{odd}' in [c*n] construct`
				end
			end
			at = back
		end
		const first = one()
		if string.sub(text, at, at) == "-" and at < #text then
			at += 1
			const last = one()
			if last < first then
				return nil,
					`range-endpoints of '{shown(first)}-{shown(
						last
					)}' are in reverse collating sequence order`
			end
			for byte = first, last do
				table.insert(bytes, byte)
			end
		else
			table.insert(bytes, first)
		end
	end
	return set, nil
end

export function run(at: Place.Place): number
	const given, names = Options.options(at, "cCdst", LONGS)
	if not given then
		at.write(2, "Try 'tr --help' for more information.\n")
		return 1
	end
	const least = if given.d == given.s then 2 else 1
	const most = if given.d and not given.s then 1 else 2
	const function operands(text: string, why: string?): number
		Options.complain(at, text)
		at.write(2, `{if why then why .. "\n" else ""}Try 'tr --help' for more information.\n`)
		return 1
	end
	if #names == 0 then
		return operands("missing operand")
	elseif #names < least then
		return operands(
			`missing operand after '{names[#names]}'`,
			if given.d then
					"Two strings must be given when both deleting and squeezing repeats."
				else
					"Two strings must be given when translating."
		)
	elseif #names > most then
		return operands(
			`extra operand '{names[most + 1]}'`,
			if most == 1 and #names == 2 then
					"Only one string may be given when deleting without squeezing repeats."
				else
					nil
		)
	end

	const function warn(text: string)
		Options.complain(at, text)
	end
	const first, wrong = read(names[1], false, warn)
	if not first then
		return Options.complain(at, wrong or "")
	end
	local second: Set? = nil
	if names[2] then
		const set, bad = read(names[2], true, warn)
		if not set then
			return Options.complain(at, bad or "")
		end
		second = set
	end
	const translates = not given.d and second ~= nil
	-- A set of everything but a class may only become one character.
	local narrow = false
	if given.c or given.C then
		const has: { [number]: boolean } = {}
		for _, byte in first.bytes do
			has[byte] = true
		end
		first.bytes = {}
		for byte = 0, 255 do
			if not has[byte] then
				table.insert(first.bytes, byte)
			end
		end
		if translates and (next(first.cases) or first.classes) then
			narrow = true
		end
	end

	const map: { [number]: string } = {}
	const squeezed: { [number]: boolean } = {}
	const deleted: { [number]: boolean } = {}
	if translates then
		const from, to = first.bytes, (second :: Set).bytes
		const target = second :: Set
		if target.classes then
			return Options.complain(
				at,
				"when translating, the only character classes that may appear in\nstring2 are 'upper' and 'lower'"
			)
		end
		if target.fill then
			for _ = #to + 1, #from do
				table.insert(to, target.place, target.fill)
			end
		end
		for place in target.cases do
			if not first.cases[place] then
				return Options.complain(at, "misaligned [:upper:] and/or [:lower:] construct")
			end
		end
		if #to == 0 and not given.t then
			return Options.complain(at, "when not truncating set1, string2 must be non-empty")
		elseif #to < #from and #to > 0 and target.cases[#to - 25] and not given.t then
			return Options.complain(
				at,
				"when translating with string1 longer than string2,\nthe latter string must not end with a character class"
			)
		end
		for k = 1, if narrow then #from else 0 do
			if (to[k] or to[#to]) ~= to[1] then
				return Options.complain(
					at,
					"when translating with complemented character classes,\nstring2 must map all characters in the domain to one"
				)
			end
		end
		for k, byte in from do
			if given.t and k > #to then
				break
			end
			const new = to[k] or to[#to]
			map[byte] = string.char(new)
		end
		if given.s then
			for _, byte in to do
				squeezed[byte] = true
			end
		end
	elseif given.d then
		for _, byte in first.bytes do
			deleted[byte] = true
		end
		for _, byte in if second then second.bytes else {} do
			squeezed[byte] = true
		end
	else
		for _, byte in first.bytes do
			squeezed[byte] = true
		end
	end

	const changed: { [string]: string } = {}
	for byte = 0, 255 do
		changed[string.char(byte)] = if deleted[byte] then "" else map[byte] or string.char(byte)
	end
	local last = -1
	while true do
		const size, text = at.read(0)
		if size < 0 then
			return Options.complain(at, `read error: {Place.reason(size)}`)
		elseif size == 0 then
			return 0
		end
		local done = string.gsub(text, ".", changed)
		if next(squeezed) then
			const kept = {}
			for k = 1, #done do
				const byte = string.byte(done, k)
				if byte ~= last or not squeezed[byte] then
					table.insert(kept, string.char(byte))
				end
				last = byte
			end
			done = table.concat(kept)
		end
		if done ~= "" and at.write(1, done) < 0 then
			return 1
		end
	end
end
