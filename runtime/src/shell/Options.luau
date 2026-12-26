--!strict
const Place = require("./Place")

type Place = Place.Place
export type Given = { [string]: any }
export type Order = { { name: string, value: string } }

export function short(text: string): string
	return string.match(string.gsub(text, "/+$", ""), "[^/]*$") or text
end

export function complain(at: Place, text: string): number
	at.write(2, `{short(at.args[1])}: {text}\n`)
	return 1
end

export function confused(at: Place, text: string): number
	complain(at, text)
	at.write(2, `Try '{short(at.args[1])} --help' for more information.\n`)
	return 1
end

export function options(
	at: Place,
	known: string,
	longs: { [string]: string }?,
	usage: string?
): (Given?, { string }, Order)
	-- The options before the names, the names, and the options with a value in their order.
	-- In `known` a letter with ":" takes a value, and one with "?" only a value right behind it.
	const given: Given = {}
	const names: { string }, order: Order = {}, {}
	local k, plain = 2, false
	const args = at.args

	const function refuse(text: string)
		complain(at, text)
		if usage then
			at.write(2, usage)
		end
	end

	const function take(letter: string, value: any)
		given[letter] = value
		if type(value) == "string" then
			table.insert(order, { name = letter, value = value })
		end
	end

	while k <= #args do
		const arg = args[k]
		k += 1
		if plain or arg == "-" or string.sub(arg, 1, 1) ~= "-" then
			table.insert(names, arg)
			continue
		elseif arg == "--" then
			plain = true
			continue
		end
		const long, equals, text = string.match(arg, "^%-%-([%w%-]+)(=?)(.*)$")
		if long and longs then
			const letter = longs[long]
			const place = if letter then string.find(known, letter, 1, true) else nil
			if not place then
				refuse(`unrecognized option '{arg}'`)
				return nil, names, order
			end
			const kind = string.sub(known, place :: number + 1, place :: number + 1)
			if kind == ":" and equals == "" then
				if not args[k] then
					refuse(`option '--{long}' requires an argument`)
					return nil, names, order
				end
				take(letter, args[k])
				k += 1
			else
				take(letter, if kind == ":" or kind == "?" then text else true)
			end
			continue
		end
		local i = 2
		while i <= #arg do
			const c = string.sub(arg, i, i)
			const place = string.find(known, c, 1, true)
			if not place or c == ":" or c == "?" then
				refuse(`invalid option -- '{c}'`)
				return nil, names, order
			end
			const kind = string.sub(known, place + 1, place + 1)
			if kind == ":" then
				local value = string.sub(arg, i + 1)
				if value == "" then
					if not args[k] and usage then
						refuse(`option requires an argument -- '{c}'`)
						return nil, names, order
					end
					value = args[k] or ""
					k += 1
				end
				take(c, value)
				break
			elseif kind == "?" then
				take(c, string.sub(arg, i + 1))
				break
			end
			given[c] = true
			i += 1
		end
	end
	return given, names, order
end
