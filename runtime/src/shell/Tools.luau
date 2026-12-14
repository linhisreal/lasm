--!strict
const Echo = require("./Echo")
const Place = require("./Place")
const Shell = require("./Shell")
const Test = require("./Test")
const Files = require("@lasm/system/Files")

type Place = Place.Place
export type Tool = (at: Place) -> number

const FOLDER, LINK, REGULAR, DEVICE, QUEUE = 4, 10, 8, 2, 1
const LETTERS = { [FOLDER] = "d", [LINK] = "l", [REGULAR] = "-", [DEVICE] = "c", [QUEUE] = "p" }
const MONTHS = string.split("Jan Feb Mar Apr May Jun Jul Aug Sep Oct Nov Dec", " ")
const HALF_YEAR = 15778476

const function kind(status: Files.Status?): number
	return if status then status.mode // 0x1000 else 0
end

const function short(text: string): string
	return string.match(string.gsub(text, "/+$", ""), "[^/]*$") or text
end

const function options(at: Place, known: string): ({ [string]: any }?, { string })
	-- The options before the names, and the names.
	const given: { [string]: any } = {}
	const names = {}
	local k, plain = 2, false
	const args = at.args
	while k <= #args do
		const arg = args[k]
		k += 1
		if plain or arg == "-" or string.sub(arg, 1, 1) ~= "-" then
			table.insert(names, arg)
			continue
		elseif arg == "--" then
			plain = true
			continue
		end
		local i = 2
		while i <= #arg do
			const c = string.sub(arg, i, i)
			const place = string.find(known, c, 1, true)
			if not place or c == ":" then
				at.write(2, `{short(args[1])}: invalid option -- '{c}'\n`)
				return nil, names
			elseif string.sub(known, place + 1, place + 1) == ":" then
				local value = string.sub(arg, i + 1)
				if value == "" then
					value = args[k] or ""
					k += 1
				end
				given[c] = value
				break
			end
			given[c] = true
			i += 1
		end
	end
	return given, names
end

const function complain(at: Place, text: string): number
	at.write(2, `{short(at.args[1])}: {text}\n`)
	return 1
end

const function confused(at: Place, text: string): number
	complain(at, text)
	at.write(2, `Try '{short(at.args[1])} --help' for more information.\n`)
	return 1
end

const function whole(at: Place, name: string, enough: ((text: string) -> boolean)?): string?
	-- All of a file, or of the input for "-", or as much as is wanted.
	local fd = 0
	if name ~= "-" then
		fd = at.files.open(name, 0)
		if fd < 0 then
			complain(at, `{name}: {Place.reason(fd)}`)
			return nil
		end
	end
	const all = {}
	while true do
		const size, text = at.read(fd)
		if size > 0 then
			table.insert(all, text)
		end
		if size <= 0 or enough and enough(text) then
			if size < 0 then
				complain(at, `{name}: {Place.reason(size)}`)
			end
			if fd ~= 0 then
				at.files.close(fd)
			end
			return if size < 0 then nil else table.concat(all)
		end
	end
end

const function lines(text: string): { string }
	const all = string.split(text, "\n")
	if all[#all] == "" then
		table.remove(all)
	end
	return all
end

const function cat(at: Place): number
	const given, names = options(at, "u")
	if not given then
		return 1
	end
	local status = 0
	for _, name in if #names > 0 then names else { "-" } do
		local fd = 0
		if name ~= "-" then
			fd = at.files.open(name, 0)
			if fd < 0 then
				status = complain(at, `{name}: {Place.reason(fd)}`)
				continue
			end
		end
		while true do
			const size, text = at.read(fd)
			if size < 0 then
				status = complain(at, `{name}: {Place.reason(size)}`)
			end
			if size <= 0 or at.write(1, text) < 0 then
				break
			end
		end
		if fd ~= 0 then
			at.files.close(fd)
		end
	end
	return status
end

const function rights(status: Files.Status): string
	const text = { LETTERS[kind(status)] or "?" }
	for shift = 6, 0, -3 do
		const three = bit32.extract(status.mode, shift, 3)
		table.insert(text, if three >= 4 then "r" else "-")
		table.insert(text, if three // 2 % 2 == 1 then "w" else "-")
		table.insert(text, if three % 2 == 1 then "x" else "-")
	end
	if bit32.btest(status.mode, 0x200) then
		text[10] = if text[10] == "x" then "t" else "T"
	end
	return table.concat(text)
end

const function listed(at: Place, path: string, name: string, given: { [string]: any }): string
	const _, status = at.files.status(path, nil, true)
	local mark = ""
	if given.F or given.p then
		const its = kind(status)
		if its == FOLDER then
			mark = "/"
		elseif given.F and status then
			mark = if its == LINK then
					"@"
				elseif its == QUEUE then
					"|"
				elseif bit32.btest(status.mode, 0x49) then
					"*"
				else
					""
		end
	end
	if not given.l or not status then
		return name .. mark
	end
	const time = os.date("!*t", status.written.seconds)
	const age = at.time() - status.written.seconds
	const past = if age > HALF_YEAR or age < -3600 then
			string.format(" %d", time.year)
		else
			string.format("%02d:%02d", time.hour, time.min)
	const target = if kind(status) == LINK then at.files.target(path) else nil
	const front = string.format(
		"%s %d 1000 1000 %d %s %2d %s ",
		rights(status),
		status.links,
		status.size,
		MONTHS[time.month],
		time.day,
		past
	)
	return front .. name .. (if target then ` -> {target}` else mark)
end

const function ls(at: Place): number
	const given, names = options(at, "aA1dlFpRrtS")
	if not given then
		return 2
	end
	local status = 0
	const files, folders = {}, {}

	const function order(all: { string }, front: string)
		const keys: { [string]: number } = {}
		if given.t or given.S then
			for _, name in all do
				const _, its = at.files.status(front .. name, nil, true)
				keys[name] = if not its then 0 elseif given.t then its.written.seconds else its.size
			end
		end
		table.sort(all, function(a, b)
			const x, y = keys[a] or 0, keys[b] or 0
			const before = if x ~= y then x > y else a < b
			return if given.r then a ~= b and not before else before
		end)
	end

	for _, name in if #names > 0 then names else { "." } do
		const bad, its = at.files.status(name, nil, given.d or given.l)
		if not its then
			complain(at, `cannot access '{name}': {Place.reason(bad)}`)
			status = 2
		elseif kind(its) == FOLDER and not given.d then
			table.insert(folders, name)
		else
			table.insert(files, name)
		end
	end
	order(files, "")
	order(folders, "")
	for _, name in files do
		at.write(1, listed(at, name, name, given) .. "\n")
	end
	local spoke = #files > 0
	const titled = #folders + #files > 1 or given.R
	const function show(folder: string)
		const found = Place.names(at.files, folder)
		if type(found) == "number" then
			complain(at, `cannot open directory '{folder}': {Place.reason(found)}`)
			status = 2
			return
		end
		if titled then
			at.write(1, `{if spoke then "\n" else ""}{folder}:\n`)
		end
		spoke = true
		const front = if string.sub(folder, -1) == "/" then folder else folder .. "/"
		const shown = {}
		for _, name in found do
			if given.a or given.A or string.sub(name, 1, 1) ~= "." then
				table.insert(shown, name)
			end
		end
		if given.a then
			table.insert(shown, ".")
			table.insert(shown, "..")
		end
		order(shown, front)
		if given.l then
			local blocks = 0
			for _, name in shown do
				const _, its = at.files.status(front .. name, nil, true)
				blocks += if its then math.ceil(its.size / 4096) * 4 else 0
			end
			at.write(1, `total {blocks}\n`)
		end
		for _, name in shown do
			at.write(1, listed(at, front .. name, name, given) .. "\n")
		end
		if given.R then
			for _, name in shown do
				const _, its = at.files.status(front .. name, nil, true)
				if kind(its) == FOLDER and name ~= "." and name ~= ".." then
					show(front .. name)
				end
			end
		end
	end
	for _, name in folders do
		show(name)
	end
	return status
end

const function clear(at: Place, path: string, given: { [string]: any }): number
	const bad, its = at.files.status(path, nil, true)
	if not its then
		return if given.f then 0 else complain(at, `cannot remove '{path}': {Place.reason(bad)}`)
	elseif kind(its) ~= FOLDER then
		const code = at.files.remove(path)
		return if code == 0 then 0 else complain(at, `cannot remove '{path}': {Place.reason(code)}`)
	elseif not (given.r or given.R) then
		return complain(at, `cannot remove '{path}': Is a directory`)
	end
	local status = 0
	const names = Place.names(at.files, path)
	for _, name in if type(names) == "table" then names else {} do
		status = math.max(status, clear(at, `{path}/{name}`, given))
	end
	const code = at.files.remove(path, nil, true)
	if code ~= 0 then
		return complain(at, `cannot remove '{path}': {Place.reason(code)}`)
	end
	return status
end

const function rm(at: Place): number
	const given, names = options(at, "rRfiv")
	if not given then
		return 1
	elseif #names == 0 and not given.f then
		return confused(at, "missing operand")
	end
	local status = 0
	for _, name in names do
		const last = short(name)
		if last == "." or last == ".." then
			status = complain(at, `refusing to remove '.' or '..' directory: skipping '{name}'`)
			continue
		end
		status = math.max(status, clear(at, name, given))
	end
	return status
end

const function copy(at: Place, from: string, to: string, given: { [string]: any }): number
	const files = at.files
	const bad, its = files.status(from, nil, given.P or given.d or given.a)
	if not its then
		return complain(at, `cannot stat '{from}': {Place.reason(bad)}`)
	elseif kind(its) == LINK then
		files.remove(to)
		files.symlink(files.target(from) :: string, to)
		return 0
	elseif kind(its) == FOLDER then
		if not (given.r or given.R or given.a) then
			return complain(at, `-r not specified; omitting directory '{from}'`)
		end
		const _, there = files.status(to)
		if not there then
			const code = files.make(to, its.mode % 0x1000)
			if code ~= 0 then
				return complain(at, `cannot create directory '{to}': {Place.reason(code)}`)
			end
		end
		local status = 0
		const names = Place.names(files, from)
		for _, name in if type(names) == "table" then names else {} do
			status = math.max(status, copy(at, `{from}/{name}`, `{to}/{name}`, given))
		end
		return status
	end
	const _, other = files.status(to)
	if other and other.id == its.id then
		return complain(at, `'{from}' and '{to}' are the same file`)
	end
	const input = files.open(from, 0)
	if input < 0 then
		return complain(at, `cannot open '{from}' for reading: {Place.reason(input)}`)
	end
	const output = files.open(to, 0x241, its.mode % 0x200)
	if output < 0 then
		files.close(input)
		return complain(at, `cannot create regular file '{to}': {Place.reason(output)}`)
	end
	local status = 0
	while true do
		const size, text = at.read(input)
		if size <= 0 then
			break
		end
		const code = at.write(output, text)
		if code < 0 then
			status = complain(at, `error writing '{to}': {Place.reason(code)}`)
			break
		end
	end
	files.close(input)
	files.close(output)
	if given.p or given.a then
		files.permit(to, its.mode % 0x1000)
		files.stamp(to, its.read, its.written)
	end
	return status
end

const function each(at: Place, names: { string }, act: (from: string, to: string) -> number): number
	-- The last name is a folder to put the others in, or the one new name.
	if #names == 0 then
		return confused(at, "missing file operand")
	elseif #names == 1 then
		return confused(at, `missing destination file operand after '{names[1]}'`)
	end
	const last = names[#names]
	const _, its = at.files.status(last)
	const inside = kind(its) == FOLDER
	if #names > 2 and not inside then
		return complain(
			at,
			`target '{last}': {if its then "Not a directory" else "No such file or directory"}`
		)
	end
	local status = 0
	for k = 1, #names - 1 do
		const front = if string.sub(last, -1) == "/" then last else last .. "/"
		status = math.max(status, act(names[k], if inside then front .. short(names[k]) else last))
	end
	return status
end

const function cp(at: Place): number
	const given, names = options(at, "rRfpaPd")
	return if given then
			each(at, names, function(from, to)
				return copy(at, from, to, given)
			end)
		else
			1
end

const function mv(at: Place): number
	const given, names = options(at, "fin")
	return if given then
			each(at, names, function(from, to)
				const _, there = at.files.status(to)
				if there and given.n then
					return 0
				end
				const code = at.files.rename(from, to)
				if code == -2 then
					return complain(at, `cannot stat '{from}': {Place.reason(code)}`)
				end
				return if code == 0 then
						0
					else
						complain(at, `cannot move '{from}' to '{to}': {Place.reason(code)}`)
			end)
		else
			1
end

const function mkdir(at: Place): number
	const given, names = options(at, "pm:")
	if not given then
		return 1
	elseif #names == 0 then
		return confused(at, "missing operand")
	end
	const mode = if given.m then tonumber(given.m, 8) else nil
	local status = 0
	for _, name in names do
		local code = 0
		if given.p then
			for stop in string.gmatch(name, "[^/]+()") do
				const part = string.sub(name, 1, (stop :: any) - 1)
				code = at.files.make(part, 0x1FF)
				if code == -17 then
					const _, its = at.files.status(part)
					code = if kind(its) == FOLDER then 0 else code
				end
				if code ~= 0 then
					break
				end
			end
		else
			code = at.files.make(name, 0x1FF)
		end
		if code ~= 0 then
			status = complain(at, `cannot create directory '{name}': {Place.reason(code)}`)
		elseif mode then
			at.files.permit(name, mode)
		end
	end
	return status
end

const function rmdir(at: Place): number
	const given, names = options(at, "p")
	if not given then
		return 1
	elseif #names == 0 then
		return confused(at, "missing operand")
	end
	local status = 0
	for _, name in names do
		local path = name
		while true do
			const code = at.files.remove(path, nil, true)
			if code ~= 0 then
				status = complain(at, `failed to remove '{path}': {Place.reason(code)}`)
			end
			const up = string.match(path, "^(.*[^/])/+[^/]+/*$")
			if code ~= 0 or not given.p or not up then
				break
			end
			path = up
		end
	end
	return status
end

const function touch(at: Place): number
	const given, names = options(at, "amc")
	if not given then
		return 1
	elseif #names == 0 then
		return confused(at, "missing file operand")
	end
	local status = 0
	for _, name in names do
		const _, its = at.files.status(name)
		local code = 0
		if its then
			code = at.files.stamp(
				name,
				if given.m then nil else "now",
				if given.a then nil else "now"
			)
		elseif not given.c then
			code = at.files.open(name, 0x41, 0x1B6)
			if code >= 0 then
				at.files.close(code)
				code = 0
			end
		end
		if code ~= 0 then
			status = complain(at, `cannot touch '{name}': {Place.reason(code)}`)
		end
	end
	return status
end

const function ends(front: boolean): Tool
	return function(at)
		-- `-5` is short for `-n 5`.
		const first = at.args[2]
		if first and string.find(first, "^%-%d+$") then
			at.args = table.clone(at.args)
			at.args[2] = "-n" .. string.sub(first, 2)
		end
		const given, names = options(at, "n:c:q")
		if not given then
			return 1
		end
		const text = given.c or given.n or "10"
		const sign, digits = string.match(text, "^([+-]?)(%d+)$")
		if not digits then
			return complain(
				at,
				`invalid number of {if given.c then "bytes" else "lines"}: '{text}'`
			)
		end
		const count = tonumber(digits) :: number
		local status = 0
		for i, name in if #names > 0 then names else { "-" } do
			local got = 0
			const content = whole(
				at,
				name,
				if front and sign ~= "-" then
						function(text)
							const _, newlines = string.gsub(text, "\n", "")
							got += if given.c then #text else newlines
							return got >= count
						end
					else
						nil
			)
			if not content then
				status = 1
				continue
			elseif #names > 1 and not given.q then
				at.write(1, `{if i > 1 then "\n" else ""}==> {name} <==\n`)
			end
			if given.c then
				const size = #content
				const from = if front then
						1
					elseif sign == "+" then
						count
					else
						math.max(1, size - count + 1)
				const to = if not front then size elseif sign == "-" then size - count else count
				at.write(1, string.sub(content, from, to))
				continue
			end
			const all = lines(content)
			const from = if front then
					1
				elseif sign == "+" then
					math.max(1, count)
				else
					math.max(1, #all - count + 1)
			const to = if not front then
					#all
				elseif sign == "-" then
					#all - count
				else
					math.min(count, #all)
			const part = table.concat(all, "\n", from, math.max(to, from - 1))
			if to >= from then
				const whole = to < #all or string.sub(content, -1) == "\n"
				at.write(1, part .. if whole then "\n" else "")
			end
		end
		return status
	end
end

const function wc(at: Place): number
	const given, names = options(at, "lwcm")
	if not given then
		return 1
	end
	const all = not (given.l or given.w or given.c or given.m)
	const rows: { { number | string } } = {}
	const total = { 0, 0, 0 }
	local status, wide = 0, 1
	for _, name in if #names > 0 then names else { "" } do
		const text = whole(at, if name == "" then "-" else name)
		if not text then
			status = 1
			continue
		end
		const _, newlines = string.gsub(text, "\n", "")
		const _, words = string.gsub(text, "%S+", "")
		const counts = { newlines, words, #text }
		for k, count in counts do
			total[k] += count
		end
		table.insert(rows, { newlines, words, #text, name })
	end
	if #names > 1 then
		table.insert(rows, { total[1], total[2], total[3], "total" })
	end
	const shown = {}
	for k, wanted in { all or given.l, all or given.w, all or given.c or given.m } do
		if wanted then
			table.insert(shown, k)
		end
	end
	if #shown > 1 or #rows > 1 then
		wide = #tostring(math.max(total[1], total[2], total[3]))
		if #names == 0 or table.find(names, "-") then
			wide = 7
		end
	end
	for _, row in rows do
		const parts = {}
		for _, k in shown do
			table.insert(parts, string.format(`%{wide}d`, row[k] :: number))
		end
		if row[4] ~= "" then
			table.insert(parts, row[4] :: string)
		end
		at.write(1, table.concat(parts, " ") .. "\n")
	end
	return status
end

const function sort(at: Place): number
	const given, names = options(at, "rnuo:")
	if not given then
		return 2
	end
	const all = {}
	for _, name in if #names > 0 then names else { "-" } do
		const text = whole(at, name)
		if not text then
			return 2
		end
		const some = lines(text)
		table.move(some, 1, #some, #all + 1, all)
	end
	const function value(text: string): number
		return tonumber(string.match(text, "^%s*(-?%d*%.?%d*)") or "") or 0
	end
	const function before(a: string, b: string): boolean
		if given.n then
			const x, y = value(a), value(b)
			if x ~= y then
				return x < y
			elseif given.u then
				return false
			end
		end
		return a < b
	end
	table.sort(all, function(a, b)
		return if given.r then before(b, a) else before(a, b)
	end)
	const kept = {}
	for _, line in all do
		const last = kept[#kept]
		if not given.u or not last or before(last, line) or before(line, last) then
			table.insert(kept, line)
		end
	end
	const text = table.concat(kept, "\n") .. if #kept > 0 then "\n" else ""
	if not given.o then
		at.write(1, text)
		return 0
	end
	const fd = at.files.open(given.o, 0x241, 0x1B6)
	if fd < 0 then
		complain(at, `open failed: {given.o}: {Place.reason(fd)}`)
		return 2
	end
	at.write(fd, text)
	return 0
end

const function tee(at: Place): number
	const given, names = options(at, "ai")
	if not given then
		return 1
	end
	const outputs = { 1 }
	local status = 0
	for _, name in names do
		const fd = at.files.open(name, if given.a then 0x441 else 0x241, 0x1B6)
		if fd < 0 then
			status = complain(at, `{name}: {Place.reason(fd)}`)
		else
			table.insert(outputs, fd)
		end
	end
	while true do
		const size, text = at.read(0)
		if size <= 0 then
			return status
		end
		for _, fd in outputs do
			at.write(fd, text)
		end
	end
end

const function sleep(at: Place): number
	local all = 0
	for k = 2, #at.args do
		const number, unit = string.match(at.args[k], "^(%d*%.?%d*)([smhd]?)$")
		const value = tonumber(number or "")
		if not value then
			return complain(at, `invalid time interval '{at.args[k]}'`)
		end
		all += value
			* (({ m = 60, h = 3600, d = 86400 } :: { [string]: number })[unit :: string] or 1)
	end
	if #at.args < 2 then
		return confused(at, "missing operand")
	end
	at.sleep(all)
	return 0
end

const function seq(at: Place): number
	const numbers = {}
	for k = 2, #at.args do
		const value = tonumber(at.args[k])
		if not value then
			return complain(at, `invalid floating point argument: '{at.args[k]}'`)
		end
		table.insert(numbers, value)
	end
	const count = #numbers
	if count == 0 or count > 3 then
		return complain(
			at,
			if count == 0 then "missing operand" else `extra operand '{at.args[5]}'`
		)
	end
	const first = if count > 1 then numbers[1] else 1
	const by = if count > 2 then numbers[2] else 1
	const last = numbers[count]
	if by == 0 then
		return complain(at, `invalid Zero increment value: '{at.args[3]}'`)
	end
	local digits = 0
	for k = 2, #at.args - (if count == 1 then 0 else 1) do
		digits = math.max(digits, #(string.match(at.args[k], "%.(%d*)$") or ""))
	end
	for k = 0, math.floor((last - first) / by + 1e-9) do
		if at.write(1, string.format(`%.{digits}f\n`, first + k * by)) < 0 then
			return 1
		end
		if k % 256 == 255 then
			at.turn()
		end
	end
	return 0
end

const function basename(at: Place): number
	const path, ending = at.args[2], at.args[3]
	if not path then
		return confused(at, "missing operand")
	end
	local name = if string.find(path, "^/+$") then "/" else short(path)
	if ending and #ending < #name and string.sub(name, -#ending) == ending then
		name = string.sub(name, 1, -#ending - 1)
	end
	at.write(1, name .. "\n")
	return 0
end

const function dirname(at: Place): number
	if not at.args[2] then
		return confused(at, "missing operand")
	end
	for k = 2, #at.args do
		const path = string.gsub(at.args[k], "(.)/+$", "%1")
		const front = string.match(path, "^(.*)/[^/]*$")
		const name = if not front then
				"."
			elseif string.find(front, "^/*$") then
				"/"
			else
				(string.gsub(front, "(.)/+$", "%1"))
		at.write(1, name .. "\n")
	end
	return 0
end

const function env(at: Place): number
	local list = table.clone(at.variables)
	local k = 2
	const function drop(name: string)
		for i = #list, 1, -1 do
			if string.sub(list[i], 1, #name + 1) == name .. "=" then
				table.remove(list, i)
			end
		end
	end
	while at.args[k] do
		const arg = at.args[k]
		if arg == "-i" or arg == "-" then
			list = {}
		elseif arg == "-u" then
			k += 1
			drop(at.args[k] or "")
		elseif string.find(arg, "=", 2, true) then
			drop(string.match(arg, "^[^=]*") :: string)
			table.insert(list, arg)
		else
			break
		end
		k += 1
	end
	const name = at.args[k]
	if not name then
		for _, one in list do
			at.write(1, one .. "\n")
		end
		return 0
	end
	const args = table.move(at.args, k, #at.args, 1, {})
	local folders = "/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin"
	for _, one in list do
		folders = string.match(one, "^PATH=(.*)$") or folders
	end
	local bad = -2
	for
		_, folder in if string.find(name, "/", 1, true) then { "" } else string.split(folders, ":")
	do
		const code = at.execute(if folder == "" then name else `{folder}/{name}`, args, list)
		bad = if code == -2 and bad ~= -2 then bad else code
	end
	at.write(2, `env: '{name}': {Place.reason(bad)}\n`)
	return if bad == -2 then 127 else 126
end

const function echo(at: Place): number
	const args = at.args
	local k, ends, escapes = 2, true, false
	while args[k] and string.find(args[k], "^%-[neE]+$") do
		ends = ends and not string.find(args[k], "n", 1, true)
		escapes = string.find(args[k], "e", 1, true) ~= nil
			or escapes and not string.find(args[k], "E", 1, true)
		k += 1
	end
	local text, stopped = table.concat(args, " ", k), false
	if escapes then
		text, stopped = Echo.unescape(text, false)
	end
	at.write(1, text .. if ends and not stopped then "\n" else "")
	return 0
end

const function printf(at: Place): number
	if not at.args[2] then
		return confused(at, "missing operand")
	end
	const text, wrong = Echo.format(table.move(at.args, 2, #at.args, 1, {}))
	at.write(1, text)
	return if wrong then complain(at, wrong) else 0
end

const function test(at: Place): number
	const args = table.move(at.args, 2, #at.args, 1, {})
	if short(at.args[1]) == "[" and table.remove(args) ~= "]" then
		complain(at, "missing ']'")
		return 2
	end
	const answer, wrong = Test.run(at, args)
	if wrong then
		complain(at, wrong)
		return 2
	end
	return if answer then 0 else 1
end

const function pwd(at: Place): number
	at.write(1, (at.files.current() or "/") .. "\n")
	return 0
end

const tools: { [string]: Tool } = {
	["["] = test,
	basename = basename,
	cat = cat,
	cp = cp,
	dirname = dirname,
	echo = echo,
	env = env,
	head = ends(true),
	ls = ls,
	mkdir = mkdir,
	mv = mv,
	printf = printf,
	pwd = pwd,
	rm = rm,
	rmdir = rmdir,
	seq = seq,
	sh = Shell.main,
	sleep = sleep,
	sort = sort,
	tail = ends(false),
	tee = tee,
	test = test,
	touch = touch,
	wc = wc,
	["false"] = function()
		return 1
	end,
	["true"] = function()
		return 0
	end,
}
return tools
