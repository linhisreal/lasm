--!strict
const Place = require("./Place")
const Syntax = require("./Syntax")
const Words = require("./Words")

export type Variable = { value: string?, exported: boolean, fixed: boolean }
export type State = {
	place: Place.Place,
	-- `$$`, which subshells share.
	id: number,
	name: string,
	line: number,
	status: number,
	-- The status of the last command substitution.
	captured: number,
	background: number?,
	parameters: { string },
	variables: { [string]: Variable },
	functions: { [string]: Syntax.Command },
	aliases: { [string]: string },
	options: { [string]: boolean },
	traps: { [string]: string },
	-- Children in the background, and how those that `wait` met early ended.
	children: { [number]: boolean },
	jobs: { [number]: number },
	-- What a function has to put back.
	locals: { [string]: Variable | false }?,
	depth: number,
	loops: number,
	-- What the commands around have to do: leave `count` loops or a function.
	jump: ("break" | "continue" | "return")?,
	count: number,
	-- How many conditions are being tested, where `set -e` does nothing.
	tested: number,
	forgiven: boolean,
	-- Where `getopts` is inside a word.
	optionIndex: number,
	optionLetter: number,
	words: Words.Words,
	get: (name: string) -> string?,
	set: (name: string, value: string) -> (),
	environment: () -> { string },
	complain: (text: string) -> (),
	fail: (text: string, code: number?) -> (),
	leave: (code: number) -> (),
	await: (id: number, stops: boolean?) -> number,
	redirect: (list: { Syntax.Redirection }, keep: { [number]: number }?) -> boolean,
	find: (name: string) -> (string?, number),
	execute: (args: { string }, front: string?) -> (),
	assign: (command: Syntax.Command) -> { string },
	trace: (args: { string }, assigned: { string }) -> (),
	run: (list: { Syntax.Command }) -> number,
	-- Runs what a child has to run, its last command in the child itself.
	finish: (list: { Syntax.Command }) -> number,
	source: (text: string) -> number,
	file: (path: string) -> number,
	slurp: (fd: number) -> string,
}

export const OPTIONS: { [string]: string } = {
	a = "allexport",
	b = "notify",
	C = "noclobber",
	e = "errexit",
	f = "noglob",
	m = "monitor",
	n = "noexec",
	u = "nounset",
	v = "verbose",
	x = "xtrace",
}
export const SIGNALS: { [number]: string } = {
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
const PATH = "/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin"

const function copied<T>(list: { [any]: T }): { [any]: T }
	const all = {}
	for key, value in list do
		all[key] = if type(value) == "table" then table.clone(value :: any) else value
	end
	return all :: any
end

const function start(at: Place.Place): { [string]: Variable }
	const all: { [string]: Variable } = {}
	for _, text in at.variables do
		const name, value = string.match(text, "^([%a_][%w_]*)=(.*)$")
		if name then
			all[name] = { value = value, exported = true, fixed = false }
		end
	end
	const own: { [string]: string } = {
		IFS = " \t\n",
		OPTIND = "1",
		PATH = PATH,
		PPID = tostring(at.parent),
		PS1 = "$ ",
		PS2 = "> ",
		PS4 = "+ ",
	}
	for name, value in own do
		if not all[name] or name == "IFS" or name == "PPID" or name == "OPTIND" then
			all[name] = { value = value, exported = false, fixed = false }
		end
	end
	const here = at.files.current() or "/"
	const known = all.PWD
	const _, a = at.files.status(".")
	const _, b = at.files.status(if known then known.value or "" else "")
	if not (a and b and a.id == b.id) then
		all.PWD = { value = here, exported = known ~= nil, fixed = false }
	end
	return all
end

export function new(at: Place.Place, from: State?): State
	const self = {} :: State
	self.place = at
	self.id = if from then from.id else at.id
	self.name = if from then from.name else ""
	self.line = if from then from.line else 1
	self.status = if from then from.status else 0
	self.captured = 0
	self.background = if from then from.background else nil
	self.parameters = if from then table.clone(from.parameters) else {}
	self.variables = if from then copied(from.variables) else start(at)
	self.functions = if from then table.clone(from.functions) else {}
	self.aliases = if from then table.clone(from.aliases) else {}
	self.options = if from then table.clone(from.options) else {}
	self.traps = {}
	-- What is ignored stays so, and the rest does what it did before.
	for name, act in if from then from.traps else {} do
		if act == "" then
			self.traps[name] = act
		end
	end
	self.children, self.jobs = {}, {}
	self.locals = nil
	self.depth = if from then from.depth else 0
	self.loops, self.count = 0, 0
	self.tested = if from then from.tested else 0
	self.forgiven = false
	self.optionIndex, self.optionLetter = 0, 1

	function self.get(name)
		if name == "?" then
			return tostring(self.status)
		elseif name == "$" then
			return tostring(self.id)
		elseif name == "#" then
			return tostring(#self.parameters)
		elseif name == "!" then
			return if self.background then tostring(self.background) else nil
		elseif name == "0" then
			return self.name
		elseif name == "-" then
			const letters = {}
			for letter, on in self.options do
				if on then
					table.insert(letters, letter)
				end
			end
			table.sort(letters)
			return table.concat(letters)
		elseif name == "LINENO" and not self.variables.LINENO then
			return tostring(self.line)
		end
		const variable = self.variables[name]
		return if variable then variable.value else nil
	end

	function self.set(name, value)
		const variable = self.variables[name]
		if not variable then
			self.variables[name] = {
				value = value,
				exported = self.options.a or false,
				fixed = false
			}
			return
		elseif variable.fixed then
			self.fail(`{name}: is read only`)
		end
		variable.value = value
		variable.exported = variable.exported or self.options.a or false
	end

	function self.environment()
		const all = {}
		for name, variable in self.variables do
			if variable.exported and variable.value then
				table.insert(all, `{name}={variable.value}`)
			end
		end
		table.sort(all)
		return all
	end

	return self
end
