--!strict
local fs = require("@lune/fs")
local luau = require("@lune/luau")
local process = require("@lune/process")
local stdio = require("@lune/stdio")

local Dump = require("../src/dump/Dump")
local Runtime = require("../src")

local path: string?, profile: { [number]: number }? = nil, nil
local stats, syscalls = false, false
local args: { string } = {}
for _, arg in process.args do
	if arg == "--profile" then
		profile = {}
	elseif arg == "--stats" then
		stats = true
	elseif arg == "--syscalls" then
		syscalls = true
	elseif path then
		table.insert(args, arg)
	else
		path = arg
	end
end
if not path then
	stdio.ewrite(
		"usage: lune run runtime/tests/run-program <file.luau> [argument...] [--profile] [--stats] [--syscalls]\n"
	)
	process.exit(2)
	return
end

local function colored(): boolean
	-- Lune can't ask whether stderr is a terminal, so on Linux look where fd 2 points.
	local env = process.env
	if env.NO_COLOR then
		return false
	elseif env.FORCE_COLOR then
		return true
	end
	local ok, result = pcall(process.exec, "sh", { "-c", 'readlink "/proc/$PPID/fd/2"' })
	return ok and string.find(result.stdout, "^/dev/pts/") ~= nil
		or ok and string.find(result.stdout, "^/dev/tty") ~= nil
end

local program = luau.load(fs.readFile(path), { debugName = path })()
local reported = false
local color = colored()
local ok, result = pcall(Runtime.run, program, {
	stdout = stdio.write,
	stdin = stdio.readLine,
	args = args,
	profile = profile,
	report = function(text: string)
		reported = true
		stdio.ewrite(text)
	end,
	color = color,
	syscalls = if syscalls
		then function(text: string)
			stdio.ewrite(text .. "\n")
		end
		else nil,
})
if not ok then
	if not reported then
		stdio.ewrite(`{result}\n`)
	end
	process.exit(1)
	return
end
if stats then
	stdio.ewrite(Dump.exit(program, result, result.from))
end
if profile then
	local hot = {}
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
