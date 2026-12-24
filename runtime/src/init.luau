--!strict
local Float = require("@self/math/Float")
local Int32 = require("@self/math/Int32")
local Int64 = require("@self/math/Int64")
local Memory = require("@self/system/Memory")
local RobloxBridge = require("@self/system/RobloxBridge")
local Run = require("@self/run/Run")
local Simd = require("@self/math/Simd")
local Syscalls = require("@self/system/Syscalls")
local Types = require("@self/run/Types")

export type BridgeEnv = RobloxBridge.BridgeEnv
export type Handler = Types.Handler
export type Program = Types.Program
export type RunOptions = Types.RunOptions
export type RunResult = Types.RunResult

return {
	Float = Float,
	Int32 = Int32,
	Int64 = Int64,
	Memory = Memory,
	RobloxBridge = RobloxBridge,
	Simd = Simd,
	Syscalls = Syscalls,
	run = Run.run,
}
