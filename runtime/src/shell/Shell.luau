--!strict
const Builtins = require("./Builtins")
const Patterns = require("./Patterns")
const Place = require("./Place")
const State = require("./State")
const Syntax = require("./Syntax")
const Words = require("./Words")
const Errno = require("@lasm/system/Errno")

type State = State.State

type Command = Syntax.Command

-- F_DUPFD_CLOEXEC, and where the shell keeps the descriptors that it puts back.
const COPY_SHUT, KEPT = 1030, 10
const CREATE, TRUNCATE, APPEND, EXCLUSIVE = 0x40, 0x200, 0x400, 0x80
-- What a pipe holds.
const PIPE = 0x10000
const ENDS = {
	[3] = "Quit",
	[4] = "Illegal instruction",
	[5] = "Trace/breakpoint trap",
	[6] = "Aborted",
	[7] = "Bus error",
	[8] = "Floating point exception",
	[9] = "Killed",
	[11] = "Segmentation fault",
	[15] = "Terminated",
}

export function new(at: Place.Place, from: State?): State
	const files = at.files
	const self: State = State.new(at, from)
	local words: Words.Words
	local run: (list: { Command }) -> number

	function self.complain(text: string)
		const front = if self.name == "" then "" else `{self.name}: {self.line}: `
		at.write(2, `{front}{text}\n`)
	end

	function self.fail(text: string, code: number?)
		self.complain(text)
		self.leave(code or 2)
	end

	function self.leave(code: number)
		const act = self.traps.EXIT
		if act then
			self.traps.EXIT = nil
			self.status = code
			self.source(act)
		end
		at.exit(code)
	end

	const function answer(how: number): number
		-- An exit code of what `wait` told.
		if how % 128 == 0 then
			return how // 256
		end
		const signal = how % 128
		if ENDS[signal] then
			at.write(2, ENDS[signal] .. "\n")
		end
		return 128 + signal
	end

	function self.await(id: number, stops: boolean?): number
		const known = self.jobs[id]
		if known then
			self.jobs[id] = nil
			return known
		end
		const ended, how = at.wait(id, false, stops)
		if ended == Errno.EINTR then
			local first = 64
			for signal in at.arrived do
				first = math.min(first, signal)
			end
			return 128 + first
		end
		self.children[id] = nil
		return if ended < 0 then 127 else answer(how)
	end

	const function child(body: (inner: State) -> number): number
		const id = at.fork(function(place)
			const inner = new(place, self)
			const code = body(inner)
			inner.leave(code)
			return code
		end)
		if id < 0 then
			self.fail("Cannot fork")
		end
		return id
	end

	const function capture(body: { Command }): string
		const input, output = files.pipe(false)
		if input < 0 or output < 0 then
			self.fail("Pipe call failed")
		end
		const id = child(function(inner)
			inner.place.files.close(input)
			if output ~= 1 then
				inner.place.files.copy(output, 1)
				inner.place.files.close(output)
			end
			return inner.run(body)
		end)
		files.close(output)
		const all = {}
		while true do
			const size, text = at.read(input)
			if size <= 0 then
				break
			end
			table.insert(all, (string.gsub(text, "%z", "")))
		end
		files.close(input)
		self.captured = self.await(id)
		return table.concat(all)
	end

	words = Words.new({
		get = self.get,
		set = self.set,
		parameters = function()
			return self.parameters
		end,
		capture = capture,
		list = function(folder)
			const found = Place.names(files, if folder == "" then "." else folder)
			return if type(found) == "number" then {} else found
		end,
		home = function(user)
			return if user == "" then self.get("HOME") else nil
		end,
		fail = function(text)
			self.fail(text)
		end,
		unset = function(name, text)
			self.fail(`{name}: {text}`)
		end,
		strict = function()
			return self.options.u
		end,
		literal = function()
			return self.options.f
		end,
	})
	self.words = words

	const function document(text: string): number
		const input, output = files.pipe(false)
		if #text < PIPE then
			at.write(output, text)
		else
			const id = at.fork(function(place)
				place.files.close(input)
				place.write(output, text)
				return 0
			end)
			self.children[id] = nil
		end
		files.close(output)
		return input
	end

	const function open(one: Syntax.Redirection): (number?, string?)
		-- The descriptor to put in place, or what to say.
		if one.act == "<<" then
			return document(words.text(one.word)), nil
		end
		const name = words.text(one.word)
		if one.act == "<&" or one.act == ">&" then
			if name == "-" then
				return -1, nil
			elseif not string.find(name, "^%d+$") then
				return nil, "Syntax error: Bad fd number"
			end
			const copy = files.control(tonumber(name) :: number, COPY_SHUT, KEPT)
			return if copy < 0 then nil else copy,
				if copy < 0 then `{name}: Bad file descriptor` else nil
		end
		local flags = 0
		if one.act == ">>" then
			flags = 1 + CREATE + APPEND
		elseif one.act == "<>" then
			flags = 2 + CREATE
		elseif one.act ~= "<" then
			flags = 1 + CREATE + TRUNCATE
			if one.act == ">" and self.options.C then
				const _, status = files.status(name)
				if status and status.mode // 0x1000 == 8 then
					return nil, `cannot create {name}: File exists`
				elseif not status then
					flags += EXCLUSIVE
				end
			end
		end
		const fd = files.open(name, flags, 0x1B6)
		if fd >= 0 then
			return fd, nil
		end
		const creates = flags >= CREATE
		const why = if fd == Errno.ENOENT then
				if creates then "Directory nonexistent" else "No such file"
			else
				Place.reason(fd)
		return nil, `cannot {if creates then "create" else "open"} {name}: {why}`
	end

	function self.redirect(list: { Syntax.Redirection }, keep: { [number]: number }?): boolean
		for _, one in list do
			const fd, why = open(one)
			if not fd then
				self.complain(why or "")
				return false
			end
			if keep and keep[one.fd] == nil then
				keep[one.fd] = files.control(one.fd, COPY_SHUT, KEPT)
			end
			if fd < 0 then
				files.close(one.fd)
			elseif fd ~= one.fd then
				files.copy(fd, one.fd)
				files.close(fd)
			end
		end
		return true
	end

	const function restore(kept: { [number]: number })
		for fd, copy in kept do
			if copy < 0 then
				files.close(fd)
			else
				files.copy(copy, fd)
				files.close(copy)
			end
		end
	end

	const function within(command: Command, act: () -> number): number
		-- Runs something in this shell with a command's redirections.
		if #command.redirections == 0 then
			return act()
		end
		const kept = {}
		const status = if self.redirect(command.redirections, kept) then act() else 2
		restore(kept)
		return status
	end

	function self.find(name: string): (string?, number)
		-- Where a program is, or the status to give.
		if string.find(name, "/", 1, true) then
			return name, 0
		end
		local refused = false
		for _, folder in string.split(self.get("PATH") or "", ":") do
			const path = if folder == "" then name else `{folder}/{name}`
			const _, status = files.status(path)
			if status and status.mode // 0x1000 == 8 then
				if files.allows(path, 1) == 0 then
					return path, 0
				end
				refused = true
			end
		end
		return nil, if refused then 126 else 127
	end

	const function script(path: string, args: { string })
		-- A file that isn't a program is run as commands by the same shell.
		const inner = new(at, nil)
		inner.name, inner.parameters = path, table.move(args, 2, #args, 1, {})
		inner.leave(inner.file(path))
	end

	function self.execute(args: { string }, front: string?)
		const path, missing = self.find(args[1])
		local code = missing
		if path then
			const bad = at.execute(path, args, self.environment())
			if bad == Errno.ENOEXEC then
				script(path, args)
			end
			code = if bad == Errno.ENOENT or bad == Errno.ENOTDIR then 127 else 126
		end
		self.fail(
			`{front or ""}{args[1]}: {if code == 127 then "not found" else "Permission denied"}`,
			code
		)
	end

	const function trace(args: { string }, assigned: { string })
		if self.options.x then
			const all = table.clone(assigned)
			table.move(args, 1, #args, #all + 1, all)
			at.write(2, `{self.get("PS4") or "+ "}{table.concat(all, " ")}\n`)
		end
	end

	const function call(body: Command, args: { string }): number
		const outer = self.parameters
		const outerLocals = self.locals
		self.parameters, self.locals = table.move(args, 2, #args, 1, {}), {}
		self.depth += 1
		if self.depth > 180 then
			self.fail("Maximum function recursion depth (180) reached")
		end
		local status = run({ body })
		self.depth -= 1
		for name, old in self.locals :: any do
			self.variables[name] = old or nil
		end
		self.parameters, self.locals = outer, outerLocals
		if self.jump == "return" then
			self.jump, status = nil, self.status
		end
		return status
	end

	const function assign(
		command: Command,
		exported: boolean,
		saved: { [string]: State.Variable | false }?
	): { string }
		const shown = {}
		for _, one in command.assignments do
			const value = words.text(one.word)
			if saved and saved[one.name] == nil then
				const old = self.variables[one.name]
				saved[one.name] = if old then table.clone(old) else false
			end
			self.set(one.name, value)
			if exported then
				self.variables[one.name].exported = true
			end
			table.insert(shown, `{one.name}={value}`)
		end
		return shown
	end

	const function simple(command: Command, final: boolean?): number
		self.captured = 0
		const args = words.fields(command.words)
		self.line = command.line
		const name = args[1]
		if not name then
			const good = within(command, function()
				return 0
			end)
			trace(args, assign(command, false))
			return if good ~= 0 then good else self.captured
		end
		const special = Builtins.special[name]
		const body = if special then nil else self.functions[name]
		const builtin = special or if body then nil else Builtins.usual[name]
		if not body and not builtin then
			const function start(inner: State): number
				if not inner.redirect(command.redirections) then
					return 2
				end
				const shown = inner.assign(command)
				inner.trace(args, shown)
				inner.execute(args)
				return 127
			end
			return if final and not next(self.traps) then start(self) else self.await(child(start))
		end
		if name == "exec" then
			trace(args, assign(command, true))
			if not self.redirect(command.redirections) then
				self.leave(2)
			end
			return (builtin :: any)(self, args)
		end
		const saved = {}
		const kept = {}
		if not self.redirect(command.redirections, kept) then
			restore(kept)
			if special then
				self.leave(2)
			end
			return 2
		end
		trace(args, assign(command, true, if special then nil else saved))
		const status = if body then call(body, args) else (builtin :: any)(self, args)
		for variable, old in saved do
			self.variables[variable] = old or nil
		end
		restore(kept)
		return status
	end

	self.assign = function(command)
		return assign(command, true)
	end
	self.trace = trace

	const function pipeline(command: Command): number
		const all = command.list
		if #all == 1 then
			return run(all)
		end
		const ids = {}
		local input: number? = nil
		for i, one in all do
			local from, to = -1, -1
			if i < #all then
				from, to = files.pipe(false)
			end
			const before = input
			ids[i] = child(function(inner)
				const its = inner.place.files
				if from >= 0 then
					its.close(from)
				end
				if before then
					its.copy(before, 0)
					its.close(before)
				end
				if to >= 0 and to ~= 1 then
					its.copy(to, 1)
					its.close(to)
				end
				return inner.finish({ one })
			end)
			if before then
				files.close(before)
			end
			if to >= 0 then
				files.close(to)
			end
			input = if from >= 0 then from else nil
		end
		local status = 0
		for _, id in ids do
			status = self.await(id)
		end
		return status
	end

	const function ends(): boolean
		-- Whether a loop stops, once its body ran.
		if self.jump ~= "break" and self.jump ~= "continue" then
			return self.jump ~= nil
		end
		self.count -= 1
		if self.count > 0 then
			return true
		end
		const stop = self.jump == "break"
		self.jump = nil
		return stop
	end

	const function loop(command: Command): number
		local status = 0
		self.loops += 1
		if command.kind == "for" then
			const list = if command.listed then
					words.fields(command.words)
				else
					table.clone(self.parameters)
			for _, value in list do
				self.set(command.name, value)
				status = run(command.list)
				if ends() then
					break
				end
			end
		else
			while true do
				at.turn()
				self.tested += 1
				const good = run(command.test :: { Command }) == 0
				self.tested -= 1
				if self.jump and ends() then
					break
				elseif good ~= (command.kind == "while") then
					break
				end
				status = run(command.list)
				if ends() then
					break
				end
			end
		end
		self.loops -= 1
		return if self.jump then self.status else status
	end

	const function choose(command: Command): number
		const text = words.text(command.words[1])
		for _, case in command.cases or {} do
			for _, pattern in case.patterns do
				if Patterns.matches(text, words.pattern(pattern)) then
					return run(case.body)
				end
			end
		end
		return 0
	end

	const function tested(list: { Command }): number
		self.tested += 1
		const status = run(list)
		self.tested -= 1
		return status
	end

	const function compound(command: Command): number
		const kind = command.kind
		if kind == "group" then
			return run(command.list)
		elseif kind == "if" then
			if tested(command.test :: { Command }) == 0 then
				return if self.jump then self.status else run(command.list)
			end
			return if self.jump then self.status elseif command.other then run(command.other) else 0
		elseif kind == "case" then
			return choose(command)
		end
		return loop(command)
	end

	const function one(command: Command): number
		const kind = command.kind
		if kind == "simple" then
			return simple(command)
		elseif kind == "and" or kind == "or" then
			const first = tested({ command.list[1] })
			if self.jump or (first == 0) ~= (kind == "and") then
				-- A failure that is tested doesn't end `set -e`.
				self.forgiven = true
				return first
			end
			return one(command.list[2])
		elseif kind == "pipeline" then
			const status = if command.negated then tested(command.list) else 0
			if not command.negated then
				return pipeline(command)
			end
			const last = if #command.list == 1 then status else pipeline(command)
			self.forgiven = true
			return if last == 0 then 1 else 0
		elseif kind == "subshell" then
			return self.await(child(function(inner)
				return if inner.redirect(command.redirections) then
						inner.finish(command.list)
					else
						2
			end))
		elseif kind == "background" then
			const id = child(function(inner)
				const null = inner.place.files.open("/dev/null", 0)
				if null > 0 then
					inner.place.files.copy(null, 0)
					inner.place.files.close(null)
				end
				return inner.finish(command.list)
			end)
			self.children[id] = true
			self.background = id
			return 0
		elseif kind == "function" then
			self.functions[command.name] = command.list[1]
			return 0
		end
		return within(command, function()
			return compound(command)
		end)
	end

	const function trapped()
		-- What the commands around see of a trap is only what it does on purpose.
		for signal, name in State.SIGNALS do
			const act = self.traps[name]
			if at.arrived[signal] then
				at.arrived[signal] = nil
				const status = self.status
				self.source(act or "")
				if self.jump then
					return
				end
				self.status = status
			end
		end
	end

	run = function(list)
		local status = 0
		for _, command in list do
			if self.options.n then
				continue
			end
			at.turn()
			self.forgiven = false
			status = one(command)
			if self.jump then
				return self.status
			end
			self.status = status
			if next(at.arrived) then
				const forgiven = self.forgiven
				trapped()
				if self.jump then
					return self.status
				end
				self.forgiven = forgiven
			end
			if status ~= 0 and self.options.e and self.tested == 0 and not self.forgiven then
				const kind = command.kind
				if
					kind == "simple"
					or kind == "pipeline"
					or kind == "subshell"
					or kind == "and"
					or kind == "or"
				then
					self.leave(status)
				end
			end
		end
		return status
	end
	self.run = run

	function self.finish(list)
		const last = list[#list]
		if not last or last.kind ~= "simple" or self.options.n then
			return run(list)
		end
		const status = run(table.move(list, 1, #list - 1, 1, {}))
		return if self.jump then status else simple(last, true)
	end

	function self.source(text: string): number
		const reader = Syntax.new(text, 1, function(line, why)
			self.line = line
			self.fail(why)
		end, self.aliases)
		local status = 0
		while not self.jump do
			const list = reader.next()
			if not list then
				break
			end
			status = run(list)
		end
		return if self.jump then self.status else status
	end

	function self.file(path: string): number
		const fd = files.open(path, 0)
		if fd < 0 then
			self.line = 0
			self.fail(
				`cannot open {path}: {if fd == Errno.ENOENT then
						"No such file"
					else
						Place.reason(fd)}`
			)
		end
		const text = self.slurp(fd)
		files.close(fd)
		return self.source(text)
	end

	function self.slurp(fd: number): string
		const all = {}
		while true do
			const size, text = at.read(fd)
			if size <= 0 then
				break
			end
			table.insert(all, text)
		end
		return table.concat(all)
	end

	return self
end

export function main(at: Place.Place): number
	const shell = new(at, nil)
	const args = at.args
	shell.name = args[1] or "sh"
	local k = 2
	local text: string? = nil
	local commands = false
	while args[k] and string.find(args[k], "^[-+]") and args[k] ~= "-" do
		const letters = args[k]
		k += 1
		if letters == "--" then
			break
		end
		for c in string.gmatch(string.sub(letters, 2), ".") do
			if c == "c" then
				commands = true
			elseif c == "o" then
				k += 1
			elseif State.OPTIONS[c] or c == "s" or c == "i" or c == "l" then
				shell.options[c] = string.sub(letters, 1, 1) == "-"
			else
				shell.line = 0
				shell.fail(`Illegal option -{c}`)
			end
		end
	end
	if args[k] == "-" then
		k += 1
	end
	if commands then
		text = args[k]
		if not text then
			shell.line = 0
			shell.fail("-c requires an argument")
		end
		k += 1
		if args[k] then
			shell.name = args[k]
			k += 1
		end
	elseif args[k] and not shell.options.s then
		const path = args[k]
		shell.name = path
		shell.parameters = table.move(args, k + 1, #args, 1, {})
		const outer = shell.name
		if at.files.allows(path, 4) ~= 0 then
			shell.name = args[1]
		end
		const status = shell.file(path)
		shell.name = outer
		shell.leave(status)
	end
	shell.parameters = table.move(args, k, #args, 1, {})
	const status = shell.source(text or shell.slurp(0))
	shell.leave(status)
	return status
end
