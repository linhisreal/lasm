--!strict
local fs = require("@lune/fs")
local process = require("@lune/process")

-- Lune resolves fs paths from the working directory, so this runs from the repo root.
local dir = "runtime/tests"
local failures = 0
local total = 0

local names = fs.readDir(dir)
table.sort(names)
for _, file in names do
	local name = string.match(file, "^(.+)%.spec%.luau$")
	if name then
		local cases = (require)(`./{name}.spec`) :: { [string]: () -> () }
		local caseNames = {}
		for caseName in cases do
			table.insert(caseNames, caseName)
		end
		table.sort(caseNames)
		for _, caseName in caseNames do
			total += 1
			local ok, err = pcall(cases[caseName])
			if not ok then
				failures += 1
				print(`FAIL {name}.{caseName}: {err}`)
			end
		end
	end
end

print(`{total - failures}/{total} passed`)
process.exit(if failures > 0 then 1 else 0)
