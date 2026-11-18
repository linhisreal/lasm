--!strict
-- The files of /usr/share/zoneinfo, unpacked from Zones.luau when a program opens one.
local DIGITS: { [number]: number } = {}
do
	local count = 0
	for byte = 33, 126 do
		if not string.find('"\\`{', string.char(byte), 1, true) then
			DIGITS[byte] = count
			count += 1
		end
	end
end

-- Reads the numbers tools/zones/build.py packs, one a call.
local function reader(text: string): () -> number
	local at = 0
	return function()
		local total, unit = 0, 1
		while true do
			at += 1
			local digit = DIGITS[string.byte(text, at)]
			total += digit % 45 * unit
			if digit < 45 then
				return total
			end
			unit *= 45
		end
	end
end

local function signed(n: number): number
	return if n % 2 == 0 then n / 2 else -(n + 1) / 2
end

local function unpacked(text: string, steps: { number }): string
	local packed, letters, rule = string.match(text, "^(%S+) ([^|]*)|(.*)$")
	local take = reader(packed :: string)
	local version = string.char(48 + take())
	local changes, kinds = take(), take()
	local types = {}
	for i = 1, kinds do
		local offset, name = signed(take()), take()
		types[i] = string.pack(">i4BB", offset, name % 2, name // 2)
	end
	local time, times, used = 0, table.create(changes, ""), table.create(changes, "")
	for i = 1, changes do
		time += steps[take() + 1]
		times[i] = string.pack(">i4I4", time // 4294967296, time % 4294967296)
		used[i] = string.char(take())
	end
	local names = string.gsub(letters :: string, " ", "\0") .. "\0"
	local function head(...: number): string
		return "TZif" .. version .. string.rep("\0", 15) .. string.pack(">I4I4I4I4I4I4", ...)
	end
	return table.concat({
		-- The part for programs that read only 32-bit times is empty.
		head(0, 0, 0, 0, 1, 1) .. string.rep("\0", 7),
		head(0, 0, 0, changes, kinds, #names),
		table.concat(times),
		table.concat(used),
		table.concat(types),
		names,
		`\n{rule}\n`,
	})
end

--- What gives each file's bytes, by its path in the folder.
local function files(): { [string]: () -> string }
	local Zones = require("./Zones")
	local steps: { number } = {}
	local all = {}
	for list, text in Zones.zones do
		for name in string.gmatch(list, "%S+") do
			all[name] = function()
				if #steps == 0 then
					local take = reader(Zones.steps)
					for i = 1, Zones.count do
						steps[i] = signed(take())
					end
				end
				return unpacked(text, steps)
			end
		end
	end
	return all
end

return { files = files }
