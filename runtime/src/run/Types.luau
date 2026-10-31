--!strict
local Dump = require("../dump/Dump")
local Syscalls = require("../system/Syscalls")
local Unseen = require("../arm/Unseen")

export type Handler = Syscalls.Handler
export type Debug = Dump.Debug

export type Block = () -> (number?, number?)

export type Copy = { entry: number, base: number, size: number }
export type Program = {
	arch: "riscv32" | "x86_64" | "aarch64" | "arm",
	entry: number,
	dataBase: number,
	data: string,
	bssSize: number,
	rodata: { base: number, size: number }?,
	-- Set if it may make memory read-only, so its stores are checked for that.
	protects: boolean?,
	vector: number?,
	-- SVE and SME instructions run through `rt.step`, so that `prctl` may change the length.
	resizes: boolean?,
	za: number?,
	tags: boolean?,
	signed: boolean?,
	-- For each entry into the code, the bytes a copy has to match to be run as the original.
	copies: { Copy }?,
	-- For a program that may run code it writes, or change its own.
	rewrites: Unseen.Rewrites?,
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
	-- The next piece of the input, or nil or "" at its end.
	stdin: (() -> string?)?,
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
