--!strict
const Arithmetic = require("./Arithmetic")

const ESCAPES = {
	a = "\a",
	b = "\b",
	f = "\f",
	n = "\n",
	r = "\r",
	t = "\t",
	v = "\v",
	["\\"] = "\\",
}

export function unescape(text: string, format: boolean): (string, boolean)
	-- The text with its escapes done, and whether `\c` ended the output.
	local out, at = {}, 1
	while at <= #text do
		const stop = string.find(text, "\\", at, true)
		if not stop then
			break
		end
		table.insert(out, string.sub(text, at, stop - 1))
		const next = string.sub(text, stop + 1, stop + 1)
		at = stop + 2
		const octal = string.match(
			text,
			if format then "^[0-7][0-7]?[0-7]?" else "^0[0-7]?[0-7]?[0-7]?",
			stop + 1
		)
		if octal then
			at = stop + 1 + #octal
			table.insert(out, string.char((tonumber(octal, 8) or 0) % 256))
		elseif next == "c" and not format then
			return table.concat(out), true
		elseif ESCAPES[next] then
			table.insert(out, ESCAPES[next])
		elseif format and next == '"' then
			table.insert(out, '"')
		else
			table.insert(out, "\\" .. next)
		end
	end
	table.insert(out, string.sub(text, at))
	return table.concat(out), false
end

export function format(args: { string }): (string, string?)
	-- What `printf` prints, and what went wrong.
	const pattern = args[1]
	local used, wrong = 1, nil :: string?
	const out = {}

	const function take(): string?
		used += 1
		return args[used]
	end

	const function integer(): number
		const text = take()
		if not text then
			return 0
		elseif string.find(text, "^['\"]") then
			return string.byte(text, 2) or 0
		end
		const value = Arithmetic.number(text)
		if not value then
			const start = string.match(text, "^%s*[+-]?%d+")
			wrong = `{text}: {if start then
					"not completely converted"
				else
					"expected numeric value"}`
			return tonumber(start or "0") or 0
		end
		return value
	end

	repeat
		const before = used
		local at = 1
		while at <= #pattern do
			const stop = string.find(pattern, "%", at, true)
			table.insert(out, (unescape(string.sub(pattern, at, (stop or 0) - 1), true)))
			if not stop then
				break
			end
			local flags, width, precision, kind = string.match(
				pattern,
				"^%%([-+ #0]*)(%*?%d*)(%.?%*?%d*)[hlLqjzt]*(.)",
				stop
			)
			if not kind then
				return table.concat(out), "%: missing conversion specifier"
			end
			at = (
				string.find(
					pattern,
					kind :: string,
					stop + 1 + #(flags :: string) + #(width :: string) + #(precision :: string),
					true
				)
				:: number
			)
				+ 1
			if width == "*" then
				width = tostring(integer())
			end
			if precision == ".*" then
				precision = "." .. tostring(integer())
			end
			const form = `%{flags}{width}{precision}`
			if kind == "%" then
				table.insert(out, "%")
			elseif kind == "s" then
				table.insert(out, string.format(form .. "s", take() or ""))
			elseif kind == "b" then
				const text, ends = unescape(take() or "", false)
				table.insert(out, string.format(form .. "s", text))
				if ends then
					return table.concat(out), wrong
				end
			elseif kind == "c" then
				table.insert(out, string.format(form .. "s", string.sub(take() or "", 1, 1)))
			elseif string.find(kind :: string, "[diouxX]") then
				table.insert(
					out,
					string.format(form .. (if kind == "u" then "d" else kind :: string), integer())
				)
			elseif string.find(kind :: string, "[eEfFgG]") then
				const text = take()
				const value = tonumber(text or "0")
				if not value then
					wrong = `{text}: expected numeric value`
				end
				table.insert(
					out,
					string.format(form .. string.gsub(kind :: string, "F", "f"), value or 0)
				)
			else
				return table.concat(out), `%{kind}: invalid directive`
			end
		end
	until used >= #args or used == before
	return table.concat(out), wrong
end
