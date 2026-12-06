--!strict
const Packed = require("./Packed")

const TWO_32 = 4294967296

const reader, signed = Packed.reader, Packed.signed

const function unpacked(text: string, steps: { number }): string
	const packed, letters, rule = string.match(text, "^(%S+) ([^|]*)|(.*)$")
	const take = reader(packed :: string)
	const version = string.char(48 + take())
	const changes, kinds = take(), take()
	const types = {}
	for i = 1, kinds do
		const offset, name = signed(take()), take()
		types[i] = string.pack(">i4BB", offset, name % 2, name // 2)
	end
	local time, times, used = 0, table.create(changes, ""), table.create(changes, "")
	for i = 1, changes do
		time += steps[take() + 1]
		times[i] = string.pack(">i4I4", time // TWO_32, time % TWO_32)
		used[i] = string.char(take())
	end
	const names = string.gsub(letters :: string, " ", "\0") .. "\0"
	const function head(...: number): string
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

export function files(): { [string]: () -> string }
	const Zones = require("./data/Zones")
	const steps: { number } = {}
	const all = {}
	for list, text in Zones.zones do
		for name in string.gmatch(list, "%S+") do
			all[name] = function()
				if #steps == 0 then
					const take = reader(Zones.steps)
					for i = 1, Zones.count do
						steps[i] = signed(take())
					end
				end
				return unpacked(text, steps)
			end
		end
	end
	all["tzdata.zi"] = function()
		return require("./data/ZoneSource")
	end
	return all
end
