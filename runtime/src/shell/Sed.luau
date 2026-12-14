--!strict
const Lines = require("./Lines")
const Options = require("./Options")
const Place = require("./Place")
const Regex = require("./Regex")
const SedScript = require("./SedScript")

type Command = SedScript.Command
type Address = SedScript.Address
type Output = { fd: number, held: { string }, size: number, open: boolean }

const LONGS = {
	["expression"] = "e",
	["file"] = "f",
	["in-place"] = "i",
	["line-length"] = "l",
	["null-data"] = "z",
	["quiet"] = "n",
	["regexp-extended"] = "E",
	["separate"] = "s",
	["silent"] = "n",
	["unbuffered"] = "u",
	["posix"] = "p",
}
const USAGE = "Usage: sed [OPTION]... {script-only-if-no-other-script} [input-file]...\n"
const WRITES = 0x241

const function visible(text: string, width: number): string
	-- What `l` prints.
	const names: { [string]: string } = {
		["\a"] = "\\a",
		["\b"] = "\\b",
		["\f"] = "\\f",
		["\n"] = "\\n",
		["\r"] = "\\r",
		["\t"] = "\\t",
		["\v"] = "\\v",
		["\\"] = "\\\\",
	}
	const out = {}
	local column = 0
	for c in string.gmatch(text, ".") do
		const byte = string.byte(c)
		const shown: string = names[c]
			or if byte < 32 or byte >= 127 then string.format("\\%03o", byte) else c
		if width > 1 and column + #shown > width - 1 then
			table.insert(out, "\\\n")
			column = 0
		end
		table.insert(out, shown)
		column += #shown
	end
	return table.concat(out) .. "$\n"
end

export function run(at: Place.Place): number
	const given, names, order = Options.options(at, "nEre:f:i?l:suzp", LONGS, USAGE)
	if not given then
		return 1
	end
	const files = at.files
	const wide = Regex.named(at.variables)
	const chunks: { SedScript.Chunk } = {}
	for _, option in order do
		if option.name == "e" then
			table.insert(chunks, { text = option.value, file = nil })
		elseif option.name == "f" then
			const fd = if option.value == "-" then 0 else files.open(option.value, 0)
			if fd < 0 then
				Options.complain(at, `couldn't open file {option.value}: {Place.reason(fd)}`)
				return 1
			end
			const all = {}
			while true do
				const size, text = at.read(fd)
				if size <= 0 then
					break
				end
				table.insert(all, text)
			end
			table.insert(chunks, {
				text = (string.gsub(table.concat(all), "\n$", "")),
				file = option.value,
			})
		end
	end
	if #chunks == 0 then
		const text = table.remove(names, 1)
		if not text then
			at.write(2, USAGE)
			return 1
		end
		table.insert(chunks, { text = text, file = nil })
	end
	const commands, why, code = SedScript.parse(chunks, given.E or given.r or false, wide)
	if not commands then
		Options.complain(at, why or "")
		return code
	end
	const quiet = given.n or string.find(chunks[1].text .. "\n", "^#n\n") ~= nil
	const stop = if given.z then "\0" else "\n"
	const separate = given.s or given.i ~= nil

	const outputs: { [string]: Output } = {}
	const function output(fd: number): Output
		return { fd = fd, held = {}, size = 0, open = false }
	end
	const main = output(1)
	outputs["/dev/stdout"] = main
	outputs["/dev/stderr"] = output(2)
	local out = main

	const function flush(one: Output)
		if one.size > 0 then
			at.write(one.fd, table.concat(one.held))
			table.clear(one.held)
			one.size = 0
		end
	end
	const function flushed()
		flush(main)
		flush(out)
	end
	const function say(one: Output, text: string, ends: boolean?)
		-- A line whose end was missing gets it once something follows.
		if one.open then
			table.insert(one.held, stop)
			one.open = false
		end
		table.insert(one.held, text)
		one.size += #text + 1
		if ends then
			table.insert(one.held, stop)
		elseif ends == false then
			one.open = true
		end
		if one.size >= 4096 or given.u then
			flush(one)
		end
	end
	const function target(name: string): Output?
		if not outputs[name] then
			const fd = files.open(name, WRITES, 0x1B6)
			if fd < 0 then
				Options.complain(at, `couldn't open file {name}: {Place.reason(fd)}`)
				return nil
			end
			outputs[name] = output(fd)
		end
		return outputs[name]
	end
	for _, one in commands do
		if
			(one.name == "w" or one.name == "W" or one.name == "s")
			and one.text ~= ""
			and not target(one.text)
		then
			return 4
		end
	end

	-- The input.
	local status = 0
	local which = 0
	local lines: Lines.Lines? = nil
	local fd = 0
	local name = "-"
	local number = 0
	const sources = if #names > 0 then names else { "-" }

	const function finish()
		if lines and lines.bad then
			flushed()
			Options.complain(at, `read error on {name}: {Place.reason(lines.bad)}`)
			at.exit(4)
		end
		if fd > 0 then
			files.close(fd)
		end
		lines, fd = nil, 0
		if given.i and out ~= main then
			flush(out)
			files.close(out.fd)
			const suffix = given.i
			if suffix ~= "" then
				const base = Options.short(name)
				const backup = if string.find(suffix, "*", 1, true) then
						(string.gsub(suffix, "%*", (string.gsub(base, "%%", "%%%%"))))
					else
						base .. suffix
				files.rename(name, string.sub(name, 1, #name - #base) .. backup)
			end
			files.rename(name .. ".lasm", name)
			out = main
		end
	end

	const function open(): boolean
		-- Goes to the next file that can be read.
		while which < #sources do
			which += 1
			name = sources[which]
			if name == "-" and not given.i then
				lines = Lines.new(at, 0, flushed, stop)
				return true
			end
			fd = files.open(name, 0)
			if fd < 0 then
				flushed()
				Options.complain(at, `can't read {name}: {Place.reason(fd)}`)
				status = 2
				continue
			end
			const _, about = files.status(name)
			if given.i and about and about.mode // 0x1000 ~= 8 then
				Options.complain(at, `couldn't edit {name}: not a regular file`)
				status = 4
				files.close(fd)
				continue
			end
			lines = Lines.new(at, fd, flushed, stop)
			if given.i then
				const to = files.open(
					name .. ".lasm",
					WRITES,
					if about then about.mode % 0x1000 else 0x1B6
				)
				if to < 0 then
					Options.complain(at, `couldn't open temporary file {name}: {Place.reason(to)}`)
					status = 4
					files.close(fd)
					continue
				end
				out = output(to)
			end
			if separate then
				number = 0
				for _, one in commands do
					const from = one.from
					one.open = from ~= nil and from.kind == "line" and from.number == 0
					one.used = one.open
				end
			end
			return true
		end
		return false
	end

	const function last(): boolean
		while true do
			if lines and not (lines :: Lines.Lines).over() then
				return false
			elseif lines and separate then
				return true
			end
			if lines then
				-- The name stays that of the line that is being worked on.
				const before = name
				finish()
				if not open() then
					name = before
					return true
				end
			elseif not open() then
				return true
			end
		end
	end

	local space, ended = "", true
	const appended: { { text: string?, file: string?, line: boolean? } } = {}
	const readers: { [string]: Lines.Lines | false } = {}

	const function append()
		for _, one in appended do
			if one.text then
				say(out, one.text)
				continue
			end
			const path = one.file :: string
			if one.line then
				if readers[path] == nil then
					const from = files.open(path, 0)
					readers[path] = if from < 0 then
							false
						else
							Lines.new(at, from, function()
							end, stop)
				end
				const reader = readers[path]
				const line = if reader then reader.next() else nil
				if line then
					say(out, line, true)
				end
				continue
			end
			const from = if path == "/dev/stdin" then 0 else files.open(path, 0)
			while from >= 0 do
				const size, text = at.read(from)
				if size <= 0 then
					if from > 0 then
						files.close(from)
					end
					break
				end
				say(out, text)
			end
		end
		table.clear(appended)
	end

	const function next(): string?
		-- The next line, if there is one.
		while true do
			if lines then
				const line, full = (lines :: Lines.Lines).next()
				if line then
					ended = full
					number += 1
					return line
				end
				finish()
			end
			if not open() then
				return nil
			end
		end
	end

	local recent: Regex.Regex? = nil
	const function find(regex: Regex.Regex?, from: number, groups: boolean): { number? }?
		const now = regex or recent
		if not now then
			flushed()
			Options.complain(at, "-e expression #1, char 0: no previous regular expression")
			at.exit(1)
		end
		recent = now
		return (now :: Regex.Regex).find(space, from, groups)
	end

	const function meets(one: Address): boolean
		if one.kind == "line" then
			return number == one.number
		elseif one.kind == "last" then
			return last()
		elseif one.kind == "step" then
			return number >= one.number and (number - one.number) % one.step == 0
		end
		return find(one.regex, 1, false) ~= nil
	end

	const function chosen(one: Command): boolean
		const from, to = one.from, one.to
		if not from then
			return true
		elseif not to then
			return meets(from)
		elseif one.open then
			if to.kind == "regex" then
				one.open = not meets(to)
				return true
			elseif to.kind == "last" then
				one.open = not last()
				return true
			end
			const limit = one.stop or to.number
			one.open = number < limit
			return to.kind ~= "line" or number <= limit
		elseif from.kind == "line" then
			-- A line that was read with another one still starts the range, once.
			const late = number > from.number and not one.used
			if
				number ~= from.number
				and not (late and (to.kind ~= "line" or number <= to.number))
			then
				return false
			end
			one.used = true
		elseif not meets(from) then
			return false
		end
		if to.kind == "line" then
			one.stop = to.number
		elseif to.kind == "more" then
			one.stop = number + to.number
		elseif to.kind == "multiple" then
			one.stop = if to.number == 0 then number else (number // to.number + 1) * to.number
		elseif to.kind == "last" then
			one.open = not last()
			return true
		else
			one.open = true
			return true
		end
		one.open = number < one.stop :: number
		return true
	end

	const function built(pieces: { SedScript.Piece }, match: { number? }): string
		const parts = {}
		local all: string?, once: string? = nil, nil
		for _, piece in pieces do
			if piece.case then
				if string.find(piece.case, "^[lu]$") then
					once = piece.case
				else
					all = if piece.case == "E" then nil else piece.case
					once = nil
				end
				continue
			end
			local text = piece.text
			const group = piece.group
			if group then
				const a, b = match[2 * group + 1], match[2 * group + 2]
				text = if a and b then string.sub(space, a, b - 1) else ""
			end
			local new = text or ""
			if all then
				new = if all == "U" then string.upper(new) else string.lower(new)
			end
			if once and new ~= "" then
				const front = string.sub(new, 1, 1)
				new = (if once == "u" then string.upper(front) else string.lower(front))
					.. string.sub(new, 2)
				once = nil
			end
			table.insert(parts, new)
		end
		return table.concat(parts)
	end

	const function substitute(one: Command): boolean
		const wanted = one.number or 1
		local grouped = false
		for _, piece in one.pieces do
			grouped = grouped or (piece.group or 0) > 0
		end
		const parts = {}
		local from, seen, before = 1, 0, 0
		local changed = false
		while from <= #space + 1 do
			const match = find(one.regex, from, grouped)
			if not match then
				break
			end
			const a, b = match[1] :: number, match[2] :: number
			table.insert(parts, string.sub(space, from, a - 1))
			if a == b and a == before then
				table.insert(parts, string.sub(space, a, a))
				from = a + 1
				continue
			end
			before = b
			seen += 1
			const replaces = seen >= wanted
			if replaces then
				table.insert(parts, built(one.pieces, match))
				changed = true
			else
				table.insert(parts, string.sub(space, a, b - 1))
			end
			from = b
			if replaces and not one.all then
				break
			elseif a == b then
				table.insert(parts, string.sub(space, a, a))
				from = b + 1
			end
		end
		if changed then
			table.insert(parts, string.sub(space, from))
			space = table.concat(parts)
		end
		return changed
	end

	const function result(command: string): string
		-- What a command prints.
		flushed()
		const from, to = files.pipe(false)
		const id = at.fork(function(place)
			place.files.close(from)
			place.files.copy(to, 1)
			place.files.close(to)
			return -place.execute("/bin/sh", { "sh", "-c", command }, place.variables)
		end)
		files.close(to)
		const all = {}
		while true do
			const size, text = at.read(from)
			if size <= 0 then
				break
			end
			table.insert(all, text)
		end
		files.close(from)
		at.wait(id)
		return table.concat(all)
	end

	local hold, holds = "", true
	local again = false
	while true do
		if not again then
			const line = next()
			if not line then
				break
			end
			space = line
		end
		again = false
		local changed = false
		local shows = not quiet
		local leave: number? = nil
		local k = 1
		at.turn()
		while k <= #commands do
			const one = commands[k]
			const act = one.name
			k += 1
			if act == "}" or act == ":" then
				continue
			elseif chosen(one) == one.negated then
				if act == "{" then
					k = one.target + 1
				end
				continue
			end
			if act == "s" then
				if substitute(one) then
					changed = true
					if one.runs then
						space = string.gsub(result(space), stop .. "$", "")
					end
					if one.prints then
						say(out, space, ended)
					end
					if one.text ~= "" then
						say(target(one.text) :: Output, space, ended)
					end
				end
			elseif act == "p" then
				say(out, space, ended)
			elseif act == "d" then
				shows = false
				break
			elseif act == "b" or act == "t" or act == "T" then
				if act == "b" or changed == (act == "t") then
					k = one.target + 1
				end
				if act ~= "b" then
					changed = false
				end
			elseif act == "n" or act == "N" then
				if last() and (which >= #sources or not separate) then
					-- With nothing to read the program ends, and `N` still shows what it has.
					leave = 0
					break
				end
				if act == "n" and not quiet then
					say(out, space, ended)
				end
				const before = space
				append()
				space = next() or ""
				if act == "N" then
					space = before .. stop .. space
				end
			elseif act == "D" then
				const place = string.find(space, stop, 1, true)
				shows = false
				if place then
					space = string.sub(space, place + 1)
					again = true
				end
				break
			elseif act == "P" then
				const place = string.find(space, stop, 1, true)
				say(out, string.sub(space, 1, (place or 0) - 1), if place then true else ended)
			elseif act == "g" then
				space, ended = hold, holds
			elseif act == "G" then
				space ..= stop .. hold
				ended = holds
			elseif act == "h" then
				hold, holds = space, ended
			elseif act == "H" then
				hold ..= stop .. space
				holds = ended
			elseif act == "x" then
				space, hold = hold, space
				ended, holds = holds, ended
			elseif act == "y" then
				space = string.gsub(
					space,
					if wide then "[%z\x01-\x7F\xC2-\xF4][\x80-\xBF]*" else ".",
					one.map
				)
			elseif act == "a" then
				table.insert(appended, { text = one.text })
			elseif act == "e" then
				if one.text ~= "" then
					say(out, result(one.text))
				else
					space = string.gsub(result(space), stop .. "$", "")
				end
			elseif act == "i" then
				say(out, one.text)
			elseif act == "c" then
				if not one.to or not one.open or one.negated then
					say(out, one.text)
				end
				shows = false
				break
			elseif act == "r" then
				table.insert(appended, { file = one.text })
			elseif act == "R" then
				table.insert(appended, { file = one.text, line = true })
			elseif act == "w" then
				say(target(one.text) :: Output, space, ended)
			elseif act == "W" then
				const place = string.find(space, stop, 1, true)
				say(target(one.text) :: Output, string.sub(space, 1, (place or 0) - 1), true)
			elseif act == "=" then
				say(out, `{number}\n`)
			elseif act == "l" then
				say(out, visible(space, one.number or tonumber(given.l) or 70))
			elseif act == "F" then
				say(out, name .. "\n")
			elseif act == "z" then
				space = ""
			elseif act == "q" or act == "Q" then
				leave = one.number or 0
				shows = shows and act == "q"
				if act == "Q" then
					table.clear(appended)
				end
				break
			end
		end
		if shows then
			say(out, space, ended)
		end
		append()
		if leave then
			if given.i and lines then
				-- The rest of a file that is edited stays as it is.
				while leave do
					const line, full = lines.next()
					if not line then
						break
					end
					say(out, line, full)
				end
			end
			finish()
			for _, other in outputs do
				flush(other)
			end
			return if leave == 0 then status else leave
		end
	end
	for _, one in outputs do
		flush(one)
	end
	return status
end
