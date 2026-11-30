--!strict
local fs = require("@lune/fs")
local luau = require("@lune/luau")
local process = require("@lune/process")
local stdio = require("@lune/stdio")

local Runtime = require("../src")

local path = process.args[1]
if not path then
	stdio.ewrite("usage: lune run runtime/tests/run-program <file.luau>\n")
	process.exit(2)
end

local program = luau.load(fs.readFile(path), { debugName = path })()
local result = Runtime.run(program, { stdout = stdio.write })
process.exit(result.exitCode)
