--!strict
const Jobs = require("./Jobs")
const UnseenTypes = require("@lasm/arm/UnseenTypes")
const DumpProgram = require("@lasm/dump/DumpProgram")
const Network = require("@lasm/system/Network")
const Syscalls = require("@lasm/system/Syscalls")

export type Handler = Syscalls.Handler
export type Debug = DumpProgram.Debug

export type Block = () -> (number?, number?)

export type Copy = { entry: number, base: number, size: number }
export type Program = {
	arch: "riscv32" | "x86_64" | "aarch64" | "arm",
	entry: number,
	dataBase: number,
	data: string,
	bssSize: number,
	-- Where the constants at the start of the data end.
	constants: number?,
	rodata: { base: number, size: number }?,
	-- Set if it may make memory read-only, so its stores are checked for that.
	protects: boolean?,
	-- Where a program keeps what `exec` hands on.
	inherits: {
		environ: number?,
		process: number?,
		parent: number?,
		mask: number?,
		actions: number?,
		broken: number?,
		timer: number?,
	}?,
	-- Set if a handler may look at the registers after a fault.
	faults: boolean?,
	-- For such programs, where ARM's Thumb code is: a start and an end for each piece.
	odd: { number }?,
	vector: number?,
	-- SVE and SME instructions run through `rt.step`, so that `prctl` may change the length.
	resizes: boolean?,
	za: number?,
	tags: boolean?,
	signed: boolean?,
	-- For each entry into the code, the bytes a copy has to match to be run as the original.
	copies: { Copy }?,
	-- For a program that may run code it writes, or change its own.
	rewrites: UnseenTypes.Rewrites?,
	-- Where the C library's code begins, if the program starts threads or may catch signals.
	library: number?,
	threads: {
		-- The blocks that other threads may have to know about at once.
		syncs: { number },
	}?,
	debug: Debug?,
	blocks: (
		regs: { [number]: number },
		mem: buffer,
		sys: () -> boolean,
		rt: any
	) -> { [number]: Block },
}

export type RunOptions = {
	memorySize: number?,
	stdout: ((text: string) -> ())?,
	-- What a program writes to file 2, which goes to `stdout` without this.
	stderr: ((text: string) -> ())?,
	-- A line for the system's log, and how urgent it is: 0 to 7, 0 most of all.
	syslog: ((text: string, level: number) -> ())?,
	-- The next piece of the input, or nil or "" at its end.
	stdin: (() -> string?)?,
	-- What answers outside, for sockets.
	network: Network.Network?,
	files: { [string]: string }?,
	-- What `argv` holds after the program's name.
	args: { string }?,
	yieldEvery: number?,
	yield: (() -> ())?,
	bridge: { [number]: Handler }?,
	profile: { [number]: number }?,
	report: ((text: string) -> ())?,
	color: boolean?,
	maxTurns: number?,
	syscalls: ((text: string) -> ())?,
	-- Other Luau VMs for threads to run in.
	workers: Jobs.Workers?,
	-- What the program can run, by path, and its environment.
	programs: { [string]: Program | () -> Program }?,
	env: { [string]: string }?,
}

export type RunResult = {
	exitCode: number,
	turns: number,
	yields: number,
	written: number,
	files: { [string]: string },
	from: number?,
}

return {}
