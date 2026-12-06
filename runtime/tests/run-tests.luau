--!strict
const fs = require("@lune/fs")
const process = require("@lune/process")

-- Lune resolves fs paths from the working directory, so this runs from the repo root.
const dir = "runtime/tests"
local failures = 0
local total = 0

const names = fs.readDir(dir)
table.sort(names)
for _, file in names do
	const name = string.match(file, "^(.+)%.spec%.luau$")
	if name then
		const cases = (require)(`./{name}.spec`) :: { [string]: () -> () }
		const caseNames = {}
		for caseName in cases do
			table.insert(caseNames, caseName)
		end
		table.sort(caseNames)
		for _, caseName in caseNames do
			total += 1
			const ok, err = pcall(cases[caseName])
			if not ok then
				failures += 1
				print(`FAIL {name}.{caseName}: {err}`)
			end
		end
	end
end

print(`{total - failures}/{total} passed`)
process.exit(if failures > 0 then 1 else 0)
