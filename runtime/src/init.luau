--!strict
local Int32 = require("@self/Int32")
local Memory = require("@self/Memory")
local Run = require("@self/Run")
local Syscalls = require("@self/Syscalls")

export type Handler = Run.Handler
export type Program = Run.Program
export type RunOptions = Run.RunOptions
export type RunResult = Run.RunResult

return {
	Int32 = Int32,
	Memory = Memory,
	Syscalls = Syscalls,
	run = Run,
}
