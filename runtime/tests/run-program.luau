--!strict
const Network = require("./network")
const Workers = require("./workers")
const Runtime = require("@lasm")

const Dump = require("@lasm/dump/Dump")
const fs = require("@lune/fs")
const luau = require("@lune/luau")
const process = require("@lune/process")
const stdio = require("@lune/stdio")
const task = require("@lune/task")

local path: string?, profile: { [number]: number }? = nil, nil
local folder: string? = nil
local stats, syscalls, count = false, false, 0
local memory: number? = nil
local network: Runtime.Network? = nil
const args: { string } = {}
for _, arg in process.args do
	if arg == "--profile" then
		profile = {}
	elseif arg == "--stats" then
		stats = true
	elseif string.match(arg, "^%-%-workers=%d+$") then
		count = tonumber(string.sub(arg, 11)) :: number
	elseif string.match(arg, "^%-%-memory=%d+$") then
		memory = (tonumber(string.sub(arg, 10)) :: number) * 0x100000
	elseif string.find(arg, "^%-%-bin=") then
		folder = string.sub(arg, 7)
	elseif arg == "--syscalls" then
		syscalls = true
	elseif arg == "--network" then
		network = Network.new()
	elseif path then
		table.insert(args, arg)
	else
		path = arg
	end
end
if not path then
	stdio.ewrite(
		"usage: lune run runtime/tests/run-program <file.luau> [argument...] [--profile] [--stats] [--syscalls] [--workers=N] [--memory=MiB] [--bin=FOLDER] [--network]\n"
	)
	process.exit(2)
	return
end

const function colored(): boolean
	-- Lune can't ask whether stderr is a terminal, so on Linux look where fd 2 points.
	const env = process.env
	if env.NO_COLOR then
		return false
	elseif env.FORCE_COLOR then
		return true
	end
	const ok, result = pcall(process.exec, "sh", { "-c", 'readlink "/proc/$PPID/fd/2"' })
	return ok and string.find(result.stdout, "^/dev/pts/") ~= nil
		or ok and string.find(result.stdout, "^/dev/tty") ~= nil
end

const function load(file: string): any
	return luau.load(fs.readFile(file), { debugName = file })()
end

const program = load(path)
const programs = {}
for _, file in if folder then fs.readDir(folder) else {} do
	const name = string.match(file, "^(.+)%.luau$")
	if name then
		programs[`/bin/{name}`] = function()
			return load(`{folder}/{file}`)
		end
	end
end
local jobs, away = 0, 0
local reported = false
const color = colored()
const ok, result = pcall(Runtime.run, program, {
	stdout = stdio.write,
	stderr = stdio.ewrite,
	memorySize = memory,
	stdin = stdio.readLine,
	args = args,
	programs = programs,
	network = network,
	profile = profile,
	report = function(text: string)
		reported = true
		stdio.ewrite(text)
	end,
	color = color,
	yield = if count > 0 then task.wait else nil,
	workers = if count > 0 then
			Workers.new(program, count, function(turns)
				jobs += 1
				away += turns
			end)
		else
			nil,
	syscalls = if syscalls then
			function(text: string)
				stdio.ewrite(text .. "\n")
			end
		else
			nil,
})
if not ok then
	if not reported then
		stdio.ewrite(`{result}\n`)
	end
	process.exit(1)
	return
end
if stats then
	if count > 0 then
		stdio.ewrite(`{jobs} jobs did {away} of {result.turns} turns\n`)
	end
	stdio.ewrite(Dump.exit(program, result, result.from))
end
if profile then
	const hot: { { addr: number, turns: number } } = {}
	for addr, turns in profile do
		table.insert(hot, { addr = addr, turns = turns })
	end
	table.sort(hot, function(a, b)
		return a.turns > b.turns
	end)
	for i = 1, math.min(10, #hot) do
		stdio.ewrite(string.format("0x%08x %12d\n", hot[i].addr, hot[i].turns))
	end
end
process.exit(result.exitCode)
