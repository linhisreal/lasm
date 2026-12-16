--!strict
const Lines = require("./Lines")
const Options = require("./Options")
const Place = require("./Place")
const Regex = require("./Regex")
const Errno = require("@lasm/system/Errno")

type Place = Place.Place

const LONGS = {
	["after-context"] = "A",
	["basic-regexp"] = "G",
	["before-context"] = "B",
	["byte-offset"] = "b",
	context = "C",
	count = "c",
	["dereference-recursive"] = "R",
	["extended-regexp"] = "E",
	file = "f",
	["files-with-matches"] = "l",
	["files-without-match"] = "L",
	["fixed-strings"] = "F",
	["ignore-case"] = "i",
	["invert-match"] = "v",
	["line-number"] = "n",
	["line-regexp"] = "x",
	["max-count"] = "m",
	["no-filename"] = "h",
	["no-messages"] = "s",
	["null-data"] = "z",
	["only-matching"] = "o",
	["perl-regexp"] = "P",
	quiet = "q",
	recursive = "r",
	regexp = "e",
	silent = "q",
	text = "a",
	["with-filename"] = "H",
	["word-regexp"] = "w",
}
const USAGE =
	"Usage: grep [OPTION]... PATTERNS [FILE]...\nTry 'grep --help' for more information.\n"
const FOLDER = 4
const MOST = 100000

export function run(at: Place): number
	-- `-5` is short for `-C 5`.
	at.args = table.clone(at.args)
	for k, arg in at.args do
		if arg == "--" then
			break
		elseif k > 1 and string.find(arg, "^%-%d+$") then
			at.args[k] = "-C" .. string.sub(arg, 2)
		end
	end
	const given, names, order = Options.options(
		at,
		"A:B:C:EFGHLPRabce:f:hilm:noqrsvwxyz",
		LONGS,
		USAGE
	)
	if not given then
		return 2
	end
	const kinds = (if given.E then 1 else 0)
		+ (if given.F then 1 else 0)
		+ (if given.G then 1 else 0)
		+ (if given.P then 1 else 0)
	if kinds > 1 then
		Options.complain(at, "conflicting matchers specified")
		return 2
	end
	const files = at.files
	local failed = false
	local found = false

	const function complain(text: string)
		failed = true
		Options.complain(at, text)
	end

	const patterns: { string } = {}
	for _, option in order do
		if option.name == "e" then
			table.move(string.split(option.value, "\n"), 1, MOST, #patterns + 1, patterns)
		elseif option.name == "f" then
			const fd = if option.value == "-" then 0 else files.open(option.value, 0)
			if fd < 0 then
				complain(`{option.value}: {Place.reason(fd)}`)
				return 2
			end
			const lines = Lines.new(at, fd, function()
			end)
			while true do
				const line = lines.next()
				if not line then
					break
				end
				table.insert(patterns, line)
			end
		end
	end
	if not given.e and not given.f then
		const text = table.remove(names, 1)
		if not text then
			at.write(2, USAGE)
			return 2
		end
		table.move(string.split(text, "\n"), 1, MOST, 1, patterns)
	end
	const function count(name: string, problem: string): number?
		const text = given[name]
		if text and not string.find(text, "^%d+$") then
			complain(problem)
		end
		return tonumber(text)
	end
	const around = count("C", `{given.C}: invalid context length argument`)
	const after = count("A", `{given.A}: invalid context length argument`) or around or 0
	const before = count("B", `{given.B}: invalid context length argument`) or around or 0
	const limit = count("m", "invalid max count") or math.huge
	if failed then
		return 2
	end
	for _, pattern in patterns do
		if not given.F and not given.P and string.find(pattern, "^%[:.*:%]$") then
			complain("character class syntax is [[:space:]], not [:space:]")
			return 2
		end
	end
	const wide = Regex.named(at.variables)
	local input = ""
	const function perl(): (Regex.Regex?, string?)
		if #patterns > 1 then
			return nil, "the -P option only supports a single pattern"
		end
		local pattern = patterns[1] or ""
		if given.x then
			pattern = `^(?:{pattern})$`
		elseif given.w then
			pattern = `(?<!\\w)(?:{pattern})(?!\\w)`
		end
		const function load()
			-- Few need it, and loading takes a while.
			return require("./Perl")
		end
		const Perl: typeof(load()) = at.outside(load)
		const made, why = Perl.compile(pattern, {
			fold = given.i or given.y,
			wide = wide,
		})
		if not made then
			return nil, why
		end
		return {
			groups = made.groups,
			find = function(text, from)
				const match, bad = Perl.find(made, text, from)
				if bad then
					complain(`{input}: {bad}`)
					error({ status = 2 * 256 }, 0)
				end
				return match
			end,
		}, nil
	end
	local regex: Regex.Regex?, why: string? = nil, nil
	if given.P then
		regex, why = perl()
	else
		regex, why = Regex.compile(patterns, {
			extended = given.E,
			fixed = given.F,
			fold = given.i or given.y,
			wide = wide,
			words = given.w,
			whole = given.x,
			loose = given.E,
		})
	end
	if not regex and #patterns > 0 then
		complain(why or "")
		return 2
	end
	const find = if regex and #patterns > 0 then
			regex.find
		else
			function(): { number? }?
				return nil
			end
	const stop = if given.z then "\0" else "\n"
	const listed = given.l or given.L
	if (limit == 0 or #patterns == 0 and not given.v) and not given.L then
		return 1
	end

	const out: { string } = {}
	local held = 0
	const function flush()
		if held > 0 then
			at.write(1, table.concat(out))
			table.clear(out)
			held = 0
		end
	end
	const function say(text: string)
		table.insert(out, text)
		held += #text
		if held >= 4096 then
			flush()
		end
	end

	const recursive = given.r or given.R
	const named = given.H or not given.h and (#names > 1 or recursive)
	local separate = false

	const function search(fd: number, name: string)
		input = name
		const lines = Lines.new(at, fd, flush, stop)
		const kept: { { text: string, place: number } } = {}
		local number, reached, hits, owed = 0, 0, 0, 0
		local last = 0
		local binary = false

		const function front(mark: string, line: number, offset: number)
			if named then
				say(name .. mark)
			end
			if given.n then
				say(line .. mark)
			end
			if given.b then
				say(string.format("%d%s", offset, mark))
			end
		end
		const function show(text: string, mark: string, line: number, offset: number)
			if (after > 0 or before > 0) and separate and line ~= last + 1 then
				say("--\n")
			end
			separate = true
			last = line
			front(mark, line, offset)
			say(text .. stop)
		end

		while hits < limit or owed > 0 do
			const line = lines.next()
			if not line then
				break
			end
			number += 1
			const start = reached
			reached += #line + 1
			binary = binary
				or not given.a and not given.z and string.find(line, "\0", 1, true) ~= nil
			const over = hits >= limit
			local match = if over then nil else find(line, 1)
			if not over and (match ~= nil) ~= (given.v == true) then
				hits += 1
				found = true
				if given.q then
					break
				elseif listed then
					break
				elseif given.c then
					continue
				elseif binary then
					break
				end
				owed = after
				if given.o then
					-- With `-v` there is nothing to show.
					while match do
						const from, to = match[1] :: number, match[2] :: number
						if to > from then
							if
								(after > 0 or before > 0)
								and separate
								and number - before > last + after + 1
							then
								say("--\n")
							end
							separate, last = true, number
							front(":", number, start + from - 1)
							say(string.sub(line, from, to - 1) .. stop)
						end
						const next = math.max(to, from + 1)
						match = if next > #line then nil else find(line, next)
					end
					continue
				end
				for i, one in kept do
					show(one.text, "-", number - #kept + i - 1, one.place)
				end
				table.clear(kept)
				show(line, ":", number, start)
			elseif given.c or listed or given.o then
				continue
			elseif owed > 0 then
				owed -= 1
				show(line, "-", number, start)
			elseif before > 0 then
				table.insert(kept, { text = line, place = start })
				if #kept > before then
					table.remove(kept, 1)
				end
			end
		end
		if lines.bad then
			if not given.s then
				complain(`{name}: {Place.reason(lines.bad)}`)
			end
			failed = true
		elseif given.q then
			return
		elseif listed then
			if (hits > 0) == (given.l == true) then
				say(name .. "\n")
			end
		elseif given.c then
			say((if named then name .. ":" else "") .. hits .. "\n")
		elseif binary and hits > 0 then
			say(`grep: {name}: binary file matches\n`)
		end
	end

	const function visit(name: string, top: boolean)
		if name == "-" then
			search(0, "(standard input)")
			return
		end
		const bad, status = files.status(name, nil, not top and not given.R)
		if status and status.mode // 0x1000 == FOLDER then
			if not recursive then
				flush()
				if not given.s then
					complain(`{name}: {Place.reason(Errno.EISDIR)}`)
				end
				failed = true
				return
			end
			const inside = Place.names(files, name)
			if type(inside) == "number" then
				complain(`{name}: {Place.reason(inside)}`)
				return
			end
			for _, one in inside do
				visit(if string.sub(name, -1) == "/" then name .. one else `{name}/{one}`, false)
			end
			return
		elseif not top and status and status.mode // 0x1000 ~= 8 then
			return
		end
		const fd = if status then files.open(name, 0) else bad
		if fd < 0 then
			flush()
			if not given.s then
				complain(`{name}: {Place.reason(fd)}`)
			end
			failed = true
			return
		end
		search(fd, name)
		files.close(fd)
	end

	if #names == 0 and recursive then
		const inside = Place.names(files, ".")
		for _, one in if type(inside) == "table" then inside else {} do
			visit(one, false)
		end
	end
	for _, name in if #names == 0 and not recursive then { "-" } else names do
		visit(name, true)
		if found and given.q then
			return 0
		end
	end
	flush()
	return if failed then 2 elseif found then 0 else 1
end
