--!strict
local Float = require("@self/Float")
local Int32 = require("@self/Int32")
local Int64 = require("@self/Int64")
local Memory = require("@self/Memory")
local RobloxBridge = require("@self/RobloxBridge")
local Run = require("@self/Run")
local Simd = require("@self/Simd")
local Syscalls = require("@self/Syscalls")

export type BridgeEnv = RobloxBridge.BridgeEnv
export type Handler = Run.Handler
export type Program = Run.Program
export type RunOptions = Run.RunOptions
export type RunResult = Run.RunResult

return {
	Float = Float,
	Int32 = Int32,
	Int64 = Int64,
	Memory = Memory,
	RobloxBridge = RobloxBridge,
	Simd = Simd,
	Syscalls = Syscalls,
	run = Run,
}
