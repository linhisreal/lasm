--!strict
export const Float = require("@self/math/Float")
export const Int32 = require("@self/math/Int32")
export const Int64 = require("@self/math/Int64")
const Jobs = require("@self/run/Jobs")
export const Memory = require("@self/system/Memory")
export const RobloxBridge = require("@self/system/RobloxBridge")
const Printer = require("@self/run/Printer")
const Run = require("@self/run/Run")
const Network = require("@self/system/Network")
export const Simd = require("@self/math/Simd")
export const Syscalls = require("@self/system/Syscalls")
const Types = require("@self/run/Types")
const Worker = require("@self/run/Worker")

export type BridgeEnv = RobloxBridge.BridgeEnv
export type Handler = Types.Handler
export type Job = Jobs.Job
export type JobDone = Jobs.Done
export type Network = Network.Network
export type Connection = Network.Connection
export type Program = Types.Program
export type RunOptions = Types.RunOptions
export type RunResult = Types.RunResult

export const http = Network.http
export const lines = Printer.new
export const run = Run.run
export const worker = Worker.new
