--!strict
local Float = require("@self/math/Float")
local Int32 = require("@self/math/Int32")
local Int64 = require("@self/math/Int64")
local Memory = require("@self/system/Memory")
local RobloxBridge = require("@self/system/RobloxBridge")
local Run = require("@self/run/Run")
local Simd = require("@self/math/Simd")
local Syscalls = require("@self/system/Syscalls")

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
