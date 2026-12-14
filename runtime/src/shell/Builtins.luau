--!strict
const Echo = require("./Echo")
const Place = require("./Place")
const State = require("./State")
const Syntax = require("./Syntax")
const Test = require("./Test")

type State = State.State
type Builtin = (shell: State, args: { string }) -> number

const SIGNALS = {
	[0] = "EXIT",
	"HUP",
	"INT",
	"QUIT",
	"ILL",
	"TRAP",
	"ABRT",
	"BUS",
	"FPE",
	"KILL",
	"USR1",
	"SEGV",
	"USR2",
	"PIPE",
	"ALRM",
	"TERM",
	"STKFLT",
	"CHLD",
	"CONT",
	"STOP",
	"TSTP",
	"TTIN",
	"TTOU",
	"URG",
	"XCPU",
	"XFSZ",
	"VTALRM",
	"PROF",
	"WINCH",
	"IO",
	"PWR",
	"SYS",
}
const NAME = "^[%a_][%w_]*$"
const usual: { [string]: Builtin } = {}
const special: { [string]: Builtin } = {}

const function quoted(text: string): string
	return "'" .. string.gsub(text, "'", "'\"'\"'") .. "'"
end

const function signal(text: string): number?
	const number = tonumber(text)
	if number and SIGNALS[number] then
		return number
	end
	const name = string.gsub(string.upper(text), "^SIG", "")
	for k, one in SIGNALS do
		if one == name then
			return k
		end
	end
	return nil
end

const function sorted(shell: State, keep: (State.Variable) -> boolean): { string }
	const names = {}
	for name, variable in shell.variables do
		if keep(variable) then
			table.insert(names, name)
		end
	end
	table.sort(names)
	return names
end

const function number(shell: State, name: string, text: string?, usually: number): number
	if not text then
		return usually
	elseif not string.find(text, "^%d+$") then
		shell.fail(`{name}: Illegal number: {text}`)
	end
	return tonumber(text) :: number
end

special[":"] = function()
	return 0
end
usual["true"] = special[":"]
usual["false"] = function()
	return 1
end

function special.exit(shell: State, args: { string })
	shell.leave(number(shell, "exit", args[2], shell.status) % 256)
	return 0
end

special["return"] = function(shell: State, args: { string })
	shell.status = number(shell, "return", args[2], shell.status)
	shell.jump = "return"
	return shell.status
end

const function leave(kind: "break" | "continue"): Builtin
	return function(shell: State, args: { string })
		const count = number(shell, kind, args[2], 1)
		if count == 0 then
			shell.fail(`{kind}: Illegal number: 0`)
		elseif shell.loops > 0 then
			shell.jump, shell.count, shell.status = kind, math.min(count, shell.loops), 0
		end
		return 0
	end
end
special["break"], special.continue = leave("break"), leave("continue")

function special.eval(shell: State, args: { string })
	return shell.source(table.concat(args, " ", 2))
end

special["."] = function(shell: State, args: { string })
	local path = args[2]
	if not path then
		return 0
	elseif not string.find(path, "/", 1, true) then
		for _, folder in string.split(shell.get("PATH") or "", ":") do
			const full = if folder == "" then path else `{folder}/{path}`
			if shell.place.files.allows(full, 4) == 0 then
				path = full
				break
			end
		end
	end
	if shell.place.files.allows(path, 4) ~= 0 then
		shell.fail(
			`.: {if path == args[2] then "cannot open " else ""}{args[2]}{if path == args[2] then
					": No such file"
				else
					": not found"}`
		)
	end
	const status = shell.file(path)
	if shell.jump == "return" then
		shell.jump = nil
		return shell.status
	end
	return status
end

function special.exec(shell: State, args: { string })
	if args[2] then
		shell.execute(table.move(args, 2, #args, 1, {}), "exec: ")
	end
	return 0
end

const function declare(
	word: string,
	mark: (State.Variable) -> (),
	has: (State.Variable) -> boolean
): Builtin
	return function(shell: State, args: { string })
		if not args[2] or args[2] == "-p" then
			for _, name in sorted(shell, has) do
				const value = shell.variables[name].value
				shell.place.write(1, `{word} {name}{if value then "=" .. quoted(value) else ""}\n`)
			end
			return 0
		end
		for k = 2, #args do
			const name, value = string.match(args[k], "^([^=]*)=?(.*)$")
			if not string.find(name :: string, NAME) then
				shell.fail(`{word}: {name}: bad variable name`)
			end
			if string.find(args[k], "=", 1, true) then
				shell.set(name :: string, value :: string)
			end
			const variable: State.Variable = shell.variables[name :: string] or {
				exported = false,
				fixed = false
			}
			shell.variables[name :: string] = variable
			mark(variable)
		end
		return 0
	end
end
special.export = declare("export", function(variable)
	variable.exported = true
end, function(variable)
	return variable.exported
end)
special.readonly = declare("readonly", function(variable)
	variable.fixed = true
end, function(variable)
	return variable.fixed
end)

function special.unset(shell: State, args: { string })
	local k, functions = 2, false
	while args[k] == "-f" or args[k] == "-v" do
		functions = args[k] == "-f"
		k += 1
	end
	for i = k, #args do
		const name = args[i]
		if functions then
			shell.functions[name] = nil
			continue
		elseif not string.find(name, NAME) then
			shell.fail(`unset: {name}: bad variable name`)
		end
		const variable = shell.variables[name]
		if variable and variable.fixed then
			shell.fail(`unset: {name}: is read only`)
		end
		shell.variables[name] = nil
	end
	return 0
end

function special.shift(shell: State, args: { string })
	const count = number(shell, "shift", args[2], 1)
	if count > #shell.parameters then
		shell.fail("shift: can't shift that many")
	end
	shell.parameters = table.move(shell.parameters, count + 1, #shell.parameters, 1, {})
	return 0
end

function special.set(shell: State, args: { string })
	if not args[2] then
		for
			_, name in sorted(shell, function(variable)
				return variable.value ~= nil
			end)
		do
			shell.place.write(1, `{name}={quoted(shell.variables[name].value or "")}\n`)
		end
		return 0
	end
	local k = 2
	while args[k] do
		const sign, letters = string.match(args[k], "^([-+])(.*)$")
		if not sign then
			break
		end
		k += 1
		if letters == "-" or letters == "" then
			if letters == "-" or args[k] then
				shell.parameters = table.move(args, k, #args, 1, {})
			end
			return 0
		elseif letters == "o" then
			const wanted = args[k]
			k += 1
			if not wanted then
				for letter, name in State.OPTIONS do
					shell.place.write(
						1,
						`{string.format("%-15s", name)} {if shell.options[letter] then
								"on"
							else
								"off"}\n`
					)
				end
				return 0
			end
			local found = false
			for letter, name in State.OPTIONS do
				if name == wanted then
					shell.options[letter], found = sign == "-", true
				end
			end
			if not found then
				shell.fail(`set: Illegal option {sign}o {wanted}`)
			end
		else
			for c in string.gmatch(letters :: string, ".") do
				if not State.OPTIONS[c] then
					shell.fail(`set: Illegal option {sign}{c}`)
				end
				shell.options[c] = sign == "-"
			end
		end
	end
	if args[k] then
		shell.parameters = table.move(args, k, #args, 1, {})
	end
	return 0
end

function special.trap(shell: State, args: { string })
	if not args[2] then
		for k = 1, #SIGNALS + 1 do
			const name = SIGNALS[k - 1]
			const act = shell.traps[name]
			if act then
				shell.place.write(1, `trap -- {quoted(act)} {name}\n`)
			end
		end
		return 0
	end
	local k = if args[2] == "--" then 3 else 2
	const act = args[k]
	const resets = not args[k + 1] or act == "-"
	if args[k + 1] then
		k += 1
	end
	for i = k, #args do
		const which = signal(args[i])
		if not which then
			shell.complain(`trap: {args[i]}: bad trap`)
			return 1
		end
		shell.traps[SIGNALS[which]] = if resets then nil else act
		shell.place.ignored[which] = if act == "" and not resets then true else nil
	end
	return 0
end

function special.times(shell: State)
	shell.place.write(1, "0m0.000000s 0m0.000000s\n0m0.000000s 0m0.000000s\n")
	return 0
end

usual["local"] = function(shell: State, args: { string })
	const locals = shell.locals
	if not locals then
		shell.fail("local: not in a function")
		return 2
	end
	for k = 2, #args do
		const name, value = string.match(args[k], "^([^=]*)=?(.*)$")
		if not string.find(name :: string, NAME) then
			shell.fail(`local: {name}: bad variable name`)
		end
		const old = shell.variables[name :: string]
		if locals[name :: string] == nil then
			locals[name :: string] = if old then table.clone(old) else false
		end
		if string.find(args[k], "=", 1, true) then
			shell.set(name :: string, value :: string)
		end
	end
	return 0
end

function usual.echo(shell: State, args: { string })
	const ends = args[2] == "-n"
	const text, stopped = Echo.unescape(table.concat(args, " ", if ends then 3 else 2), false)
	if shell.place.write(1, text .. if ends or stopped then "" else "\n") < 0 then
		shell.complain("echo: echo: I/O error")
		return 1
	end
	return 0
end

function usual.printf(shell: State, args: { string })
	const first = if args[2] == "--" then 3 else 2
	if not args[first] then
		shell.fail("printf: usage: printf format [arg ...]")
	end
	const text, wrong = Echo.format(table.move(args, first, #args, 1, {}))
	if wrong then
		shell.complain(`printf: {wrong}`)
	end
	shell.place.write(1, text)
	return if wrong then 1 else 0
end

const function test(shell: State, args: { string }): number
	const answer, wrong = Test.run(shell.place, args)
	if wrong then
		shell.complain(`{args[0] or "test"}: {wrong}`)
		return 2
	end
	return if answer then 0 else 1
end
function usual.test(shell: State, args: { string })
	return test(shell, table.move(args, 2, #args, 1, {}))
end
usual["["] = function(shell: State, args: { string })
	const inner: any = table.move(args, 2, #args - 1, 1, {})
	inner[0] = "["
	if args[#args] ~= "]" then
		shell.complain("[: missing ]")
		return 2
	end
	return test(shell, inner)
end

const function tidy(path: string): string
	const parts = {}
	for part in string.gmatch(path, "[^/]+") do
		if part == ".." then
			table.remove(parts)
		elseif part ~= "." then
			table.insert(parts, part)
		end
	end
	return "/" .. table.concat(parts, "/")
end

function usual.cd(shell: State, args: { string })
	local k = 2
	while args[k] == "-L" or args[k] == "-P" or args[k] == "--" do
		k += 1
	end
	const wanted = args[k] or shell.get("HOME") or ""
	local shows = wanted == "-"
	const target = if shows then shell.get("OLDPWD") or shell.get("PWD") or "" else wanted
	const files = shell.place.files
	const here = shell.get("PWD") or files.current() or "/"
	local tries = { target }
	const roams = target ~= ""
		and not string.find(target, "^%.?%.?/")
		and target ~= "."
		and target ~= ".."
	if roams and shell.get("CDPATH") then
		tries = {}
		for _, folder in string.split(shell.get("CDPATH") :: string, ":") do
			table.insert(tries, if folder == "" then target else `{folder}/{target}`)
		end
		table.insert(tries, target)
	end
	for _, path in tries do
		const full = tidy(if string.sub(path, 1, 1) == "/" then path else `{here}/{path}`)
		if path == "" or files.enter(full) == 0 or files.enter(path) == 0 then
			shows = shows or path ~= target
			shell.set("OLDPWD", here)
			shell.set("PWD", if path == "" then here else full)
			if shows then
				shell.place.write(1, full .. "\n")
			end
			return 0
		end
	end
	shell.complain(`cd: can't cd to {target}`)
	return 2
end

function usual.pwd(shell: State, args: { string })
	const physical = args[2] == "-P"
	shell.place.write(
		1,
		`{(if physical then nil else shell.get("PWD")) or shell.place.files.current() or "/"}\n`
	)
	return 0
end

function usual.read(shell: State, args: { string })
	local k, raw = 2, false
	while args[k] and string.find(args[k], "^%-.") do
		if args[k] == "-r" then
			raw = true
		elseif args[k] == "-p" then
			k += 1
			shell.place.write(2, args[k] or "")
		elseif args[k] ~= "--" then
			shell.fail(`read: Illegal option {args[k]}`)
		end
		k += 1
	end
	if not args[k] then
		shell.fail("read: arg count")
	end
	-- Each character, and whether a backslash made it plain.
	const chars: { { text: string, plain: boolean } } = {}
	local ended = true
	while true do
		local size, c = shell.place.read(0, 1)
		if size <= 0 then
			break
		elseif c == "\n" then
			ended = false
			break
		elseif c == "\\" and not raw then
			size, c = shell.place.read(0, 1)
			if size > 0 and c ~= "\n" then
				table.insert(chars, { text = c, plain = true })
			end
			continue
		elseif c ~= "\0" then
			table.insert(chars, { text = c, plain = false })
		end
	end
	const between = shell.get("IFS") or " \t\n"
	const function parts(i: number): boolean
		return not chars[i].plain and string.find(between, chars[i].text, 1, true) ~= nil
	end
	const function blank(i: number): boolean
		return chars[i] ~= nil and parts(i) and string.find(chars[i].text, "%s") ~= nil
	end
	local i = 1
	while blank(i) do
		i += 1
	end
	const function join(from: number, to: number): string
		const text = {}
		for n = from, to do
			table.insert(text, chars[n].text)
		end
		return table.concat(text)
	end
	for n = k, #args do
		const from = i
		if n == #args then
			local last = #chars
			while last >= from and blank(last) do
				last -= 1
			end
			-- One field with a separator after it is only the field.
			if last >= from and parts(last) then
				local only = true
				for m = from, last - 1 do
					only = only and not parts(m)
				end
				last -= if only then 1 else 0
			end
			shell.set(args[n], join(from, last))
			break
		end
		while chars[i] and not parts(i) do
			i += 1
		end
		shell.set(args[n], join(from, i - 1))
		while blank(i) do
			i += 1
		end
		if chars[i] and parts(i) then
			i += 1
			while blank(i) do
				i += 1
			end
		end
	end
	return if ended then 1 else 0
end

function usual.wait(shell: State, args: { string })
	local status = 0
	if not args[2] then
		for id in table.clone(shell.children) do
			shell.await(id)
		end
		return 0
	end
	for k = 2, #args do
		const id = tonumber((string.gsub(args[k], "^%%", "")))
		status = if id and (shell.children[id] or shell.jobs[id]) then shell.await(id) else 127
	end
	return status
end

function usual.kill(shell: State, args: { string })
	local which, k = 15, 2
	if args[2] == "-l" then
		if args[3] then
			const code = tonumber(args[3]) or 0
			shell.place.write(1, `{SIGNALS[code % 128] or code}\n`)
			return 0
		end
		for _, name in SIGNALS do
			if name ~= "EXIT" then
				shell.place.write(1, name .. "\n")
			end
		end
		return 0
	elseif args[2] and string.find(args[2], "^%-.") and args[2] ~= "--" then
		const text = if args[2] == "-s" then args[3] or "" else string.sub(args[2], 2)
		const found = signal(text)
		if not found then
			shell.fail(`kill: Illegal option {args[2]}`)
		end
		which, k = found :: number, if args[2] == "-s" then 4 else 3
	elseif args[2] == "--" then
		k = 3
	end
	local status = 0
	for i = k, #args do
		const id = tonumber(args[i])
		if not id then
			shell.fail(`kill: Illegal number: {args[i]}`)
			continue
		end
		if id == shell.id or id == shell.place.id then
			const act = shell.traps[SIGNALS[which] or ""]
			if act then
				shell.source(act)
				continue
			end
		end
		const bad = shell.place.kill(id, which)
		if bad ~= 0 then
			shell.complain(`kill: {Place.reason(bad)}`)
			status = 1
		end
	end
	return status
end

function usual.umask(shell: State, args: { string })
	const files = shell.place.files
	if args[2] and string.find(args[2], "^[0-7]+$") then
		files.mask(tonumber(args[2], 8) :: number)
		return 0
	elseif args[2] then
		shell.fail(`umask: Illegal number: {args[2]}`)
	end
	const now = files.mask(0)
	files.mask(now)
	shell.place.write(1, string.format("%04o\n", now))
	return 0
end

function usual.getopts(shell: State, args: { string })
	const wanted, name = args[2], args[3]
	if not wanted or not name then
		shell.fail("getopts: Usage: getopts optstring var [arg]")
	end
	const list = if args[4] then table.move(args, 4, #args, 1, {}) else shell.parameters
	-- `OPTIND` can't tell which letter of a word comes next.
	local index = tonumber(shell.get("OPTIND")) or 1
	local letter = if shell.optionIndex == index then shell.optionLetter else 1
	const quiet = string.sub(wanted, 1, 1) == ":"
	const word = list[if letter == 1 then index else index - 1]
	if letter == 1 then
		if not word or not string.find(word, "^%-.") then
			shell.set(name, "?")
			return 1
		elseif word == "--" then
			shell.set("OPTIND", tostring(index + 1))
			shell.set(name, "?")
			return 1
		end
		letter = 2
	end
	-- A word's place is past it as soon as it is being read.
	index += if letter == 2 then 1 else 0
	const c = string.sub(word, letter, letter)
	const at = if c == ":" then nil else string.find(wanted, c, 1, true)
	letter += 1
	shell.variables.OPTARG = nil
	local result = c
	const last = letter > #word
	if not at then
		result = "?"
		if quiet then
			shell.set("OPTARG", c)
		else
			shell.place.write(2, `Illegal option -{c}\n`)
		end
	elseif string.sub(wanted, at + 1, at + 1) == ":" then
		if not last then
			shell.set("OPTARG", string.sub(word, letter))
		elseif list[index] then
			shell.set("OPTARG", list[index])
			index += 1
		elseif quiet then
			result = ":"
			shell.set("OPTARG", c)
		else
			result = "?"
			shell.place.write(2, `No arg for -{c} option\n`)
		end
		letter = #word + 1
	end
	if letter > #word then
		letter = 1
	end
	shell.optionIndex, shell.optionLetter = index, letter
	shell.set("OPTIND", tostring(index))
	shell.set(name, result)
	return 0
end

const function kind(shell: State, name: string): (string?, string?)
	-- What a name runs, as `type` and as `command -v` say it.
	const alias = shell.aliases[name]
	if Syntax.RESERVED[name] then
		return "is a shell keyword", name
	elseif alias then
		return `is an alias for {alias}`, `alias {name}={quoted(alias)}`
	end
	if special[name] then
		return "is a special shell builtin", name
	elseif shell.functions[name] then
		return "is a shell function", name
	elseif usual[name] then
		return "is a shell builtin", name
	end
	const path = shell.find(name)
	if path and shell.place.files.allows(path, 1) == 0 then
		return `is {path}`, path
	end
	return nil, nil
end

function usual.type(shell: State, args: { string })
	local status = 0
	for k = 2, #args do
		const text = kind(shell, args[k])
		shell.place.write(1, `{args[k]}{if text then " " .. text else ": not found"}\n`)
		status = if text then status else 127
	end
	return status
end

function usual.command(shell: State, args: { string })
	if args[2] == "-v" or args[2] == "-V" then
		const text, short = kind(shell, args[3] or "")
		if args[2] == "-V" then
			shell.place.write(1, `{args[3]}{if text then " " .. text else ": not found"}\n`)
		elseif short then
			shell.place.write(1, short .. "\n")
		end
		return if text then 0 else 127
	end
	const first = if args[2] == "-p" or args[2] == "--" then 3 else 2
	const rest = table.move(args, first, #args, 1, {})
	const act = special[rest[1] or ""] or usual[rest[1] or ""]
	if not rest[1] then
		return 0
	elseif act then
		return act(shell, rest)
	end
	return shell.await(shell.place.fork(function(at)
		const outer = shell.place
		shell.place = at
		const bad = at.execute(shell.find(rest[1]) or rest[1], rest, shell.environment())
		shell.place = outer
		at.write(
			2,
			`{shell.name}: {shell.line}: {rest[1]}: {if bad == -13 then
					"Permission denied"
				else
					"not found"}\n`
		)
		return if bad == -13 then 126 else 127
	end))
end

function usual.alias(shell: State, args: { string })
	local status = 0
	const names = table.move(args, 2, #args, 1, {})
	if #names == 0 then
		for name in shell.aliases do
			table.insert(names, name)
		end
		table.sort(names)
	end
	for _, text in names do
		const name, value = string.match(text, "^(.[^=]*)=(.*)$")
		if name then
			shell.aliases[name] = value
		elseif shell.aliases[text] then
			shell.place.write(1, `{text}={quoted(shell.aliases[text])}\n`)
		else
			shell.place.write(2, `alias: {text} not found\n`)
			status = 1
		end
	end
	return status
end

function usual.unalias(shell: State, args: { string })
	local status = 0
	for k = 2, #args do
		if args[k] == "-a" then
			table.clear(shell.aliases)
			break
		elseif shell.aliases[args[k]] then
			shell.aliases[args[k]] = nil
		else
			shell.place.write(2, `unalias: {args[k]} not found\n`)
			status = 1
		end
	end
	return status
end

function usual.hash()
	return 0
end

function usual.ulimit(shell: State, args: { string })
	if string.sub(args[#args], 1, 1) == "-" or #args == 1 then
		shell.place.write(1, "unlimited\n")
	end
	return 0
end

return { special = special, usual = usual }
