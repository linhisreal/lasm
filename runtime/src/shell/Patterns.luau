--!strict
-- What `[:name:]` stands for in Luau's own patterns.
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

const function bracket(pattern: string, from: number, char: string): (boolean, number?)
	-- Whether `char` is in the set at `from`, and where the set ends if it is one.
	local at = from + 1
	const negated = string.find(string.sub(pattern, at, at), "[!^]") ~= nil
	if negated then
		at += 1
	end
	local found, first = false, true
	while true do
		local c = string.sub(pattern, at, at)
		if c == "" then
			return false, nil
		elseif c == "]" and not first then
			return found ~= negated, at + 1
		end
		first = false
		const class = string.match(pattern, "^%[:(%l+):%]", at)
		if class then
			found = found
				or CLASSES[class] ~= nil and string.find(char, `^{CLASSES[class]}$`) ~= nil
			at += #class + 4
			continue
		end
		if c == "\\" then
			at += 1
			c = string.sub(pattern, at, at)
		end
		at += 1
		local last = c
		if
			string.sub(pattern, at, at) == "-"
			and not string.find(string.sub(pattern, at + 1, at + 1), "^%]?$")
		then
			at += 1
			if string.sub(pattern, at, at) == "\\" then
				at += 1
			end
			last = string.sub(pattern, at, at)
			at += 1
		end
		found = found or char >= c and char <= last
	end
end

export function matches(text: string, pattern: string): boolean
	-- Whether the whole of `text` matches; a backslash makes the next character plain.
	local at, k = 1, 1
	local starAt: number?, starFrom = nil, 0
	while at <= #text do
		const c = string.sub(pattern, k, k)
		const char = string.sub(text, at, at)
		local good, next = false, k + 1
		if c == "*" then
			starAt, starFrom = k + 1, at
			k += 1
			continue
		elseif c == "?" then
			good = true
		elseif c == "[" then
			const inside, past = bracket(pattern, k, char)
			good, next = if past then inside else char == "[", past or k + 1
		elseif c == "\\" and k < #pattern then
			good, next = string.sub(pattern, k + 1, k + 1) == char, k + 2
		else
			good = c == char
		end
		if good then
			at, k = at + 1, next
		elseif starAt then
			starFrom += 1
			at, k = starFrom, starAt
		else
			return false
		end
	end
	return string.find(string.sub(pattern, k), "^%**$") ~= nil
end

export function plain(pattern: string): string
	return (string.gsub(pattern, "\\(.)", "%1"))
end

export function escaped(text: string): string
	return (string.gsub(text, "[%*%?%[%]\\]", "\\%0"))
end

export function paths(pattern: string, list: (folder: string) -> { string }): { string }
	-- The paths that match, in order; none if the pattern has nothing special or no file fits.
	if not string.find(pattern, "[%*%?%[]") then
		return {}
	end
	const start = string.match(pattern, "^/*") :: string
	local found = { start }
	const parts = string.split(string.sub(pattern, #start + 1), "/")
	for i, part in parts do
		const past = {}
		const last = i == #parts
		for _, path in found do
			if part == "" or not string.find(part, "[%*%?%[]") then
				const name = path .. plain(part)
				-- A plain name must be there too, unless it is a folder on the way.
				const folder, base = string.match(name, "^(.-)([^/]*)$")
				const there = part == ""
					or base == "."
					or base == ".."
					or table.find(list(folder :: string), base :: string) ~= nil
				if there then
					table.insert(past, if last then name else name .. "/")
				end
				continue
			end
			const hidden = string.find(part, "^\\?%.") ~= nil
			const names = list(path)
			for _, name in names do
				if (hidden or string.sub(name, 1, 1) ~= ".") and matches(name, part) then
					table.insert(past, if last then path .. name else path .. name .. "/")
				end
			end
		end
		found = past
	end
	table.sort(found)
	return found
end
