--!strict
const Place = require("./Place")

const UNARY = "^%-[bcdefghknoprstuwxzLOGS]$"
const BINARY = {
	["="] = true,
	["=="] = true,
	["!="] = true,
	["<"] = true,
	[">"] = true,
	["-eq"] = true,
	["-ne"] = true,
	["-lt"] = true,
	["-le"] = true,
	["-gt"] = true,
	["-ge"] = true,
	["-nt"] = true,
	["-ot"] = true,
	["-ef"] = true,
}
const KINDS = { b = 0x6000, c = 0x2000, d = 0x4000, f = 0x8000, p = 0x1000, S = 0xC000 }
const RIGHTS = { r = 4, w = 2, x = 1 }

export function run(at: Place.Place, args: { string }): (boolean?, string?)
	-- What `test` and `[` decide, or nil and what is wrong.
	const files = at.files
	local k = 1
	local wrong: string? = nil

	const function complain(text: string): boolean
		wrong = wrong or text
		return false
	end

	const function number(text: string): number
		const digits = string.match(text, "^%s*([+-]?%d+)%s*$")
		if not digits then
			complain(`Illegal number: {text}`)
		end
		return tonumber(digits or "0") or 0
	end

	const function unary(act: string, text: string): boolean
		const letter = string.sub(act, 2)
		if letter == "n" then
			return text ~= ""
		elseif letter == "z" then
			return text == ""
		elseif letter == "t" then
			const _, status = files.status(number(text))
			return status ~= nil and status.mode // 0x1000 == 2
		elseif letter == "o" then
			return false
		elseif RIGHTS[letter] then
			return files.allows(text, RIGHTS[letter]) == 0
		elseif letter == "L" or letter == "h" then
			const _, status = files.status(text, nil, true)
			return status ~= nil and status.mode // 0x1000 == 10
		end
		const _, status = files.status(text)
		if not status then
			return false
		elseif KINDS[letter] then
			return status.mode // 0x1000 * 0x1000 == KINDS[letter]
		elseif letter == "s" then
			return status.size > 0
		elseif letter == "u" or letter == "g" or letter == "k" then
			return bit32.btest(
				status.mode,
				if letter == "u" then 0x800 elseif letter == "g" then 0x400 else 0x200
			)
		end
		return true
	end

	const function newer(a: string, b: string): boolean
		const _, one = files.status(a)
		const _, other = files.status(b)
		if not one or not other then
			return false
		end
		const x, y = one.written, other.written
		return x.seconds > y.seconds or x.seconds == y.seconds and x.nanoseconds > y.nanoseconds
	end

	const function binary(act: string, a: string, b: string): boolean
		if act == "=" or act == "==" then
			return a == b
		elseif act == "!=" then
			return a ~= b
		elseif act == "<" then
			return a < b
		elseif act == ">" then
			return a > b
		elseif act == "-nt" then
			return newer(a, b)
		elseif act == "-ot" then
			return newer(b, a)
		elseif act == "-ef" then
			const _, one = files.status(a)
			const _, other = files.status(b)
			return one ~= nil and other ~= nil and one.id == other.id
		end
		const x, y = number(a), number(b)
		return if act == "-eq" then
				x == y
			elseif act == "-ne" then
				x ~= y
			elseif act == "-lt" then
				x < y
			elseif act == "-le" then
				x <= y
			elseif act == "-gt" then
				x > y
			else
				x >= y
	end

	local either: () -> boolean

	const function primary(): boolean
		const now = args[k]
		if not now then
			return complain("argument expected")
		elseif BINARY[args[k + 1] or ""] and args[k + 2] then
			k += 3
			return binary(args[k - 2], now, args[k - 1])
		elseif now == "!" and args[k + 1] then
			k += 1
			return not primary()
		elseif now == "(" and args[k + 1] then
			k += 1
			const value = either()
			if args[k] ~= ")" then
				return complain("closing paren expected")
			end
			k += 1
			return value
		elseif string.find(now, UNARY) and args[k + 1] then
			k += 2
			return unary(now, args[k - 1])
		end
		k += 1
		return now ~= ""
	end

	const function both(): boolean
		local value = primary()
		while args[k] == "-a" do
			k += 1
			const more = primary()
			value = value and more
		end
		return value
	end

	either = function()
		local value = both()
		while args[k] == "-o" do
			k += 1
			const more = both()
			value = value or more
		end
		return value
	end

	if #args == 0 then
		return false, nil
	end
	const value = either()
	if not wrong and k <= #args then
		wrong = `{args[k - 1]}: unexpected operator`
	end
	if wrong then
		return nil, wrong
	end
	return value, nil
end
