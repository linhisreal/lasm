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

const SIGNED = { d = true, i = true }
const BASES = { o = 8, x = 16, X = 16 }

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

const function whole(
	flags: string,
	width: string,
	precision: string,
	kind: string,
	value: Arithmetic.Integer
): string
	-- An integer the way C prints it, since `string.format` has only a double's digits.
	const minus = SIGNED[kind] and value.high >= 0x80000000
	local text = Arithmetic.digits(
		if minus then Arithmetic.negative(value) else value,
		BASES[kind] or 10
	)
	const least = if precision == "" then 1 else tonumber(string.sub(precision, 2)) or 0
	if least == 0 and text == "0" then
		text = ""
	end
	local front = ""
	if SIGNED[kind] then
		front = if minus then
				"-"
			elseif string.find(flags, "+", 1, true) then
				"+"
			elseif string.find(flags, " ", 1, true) then
				" "
			else
				""
	elseif string.find(flags, "#", 1, true) then
		if kind == "o" and string.sub(text, 1, 1) ~= "0" then
			text = "0" .. text
		elseif (kind == "x" or kind == "X") and (value.low ~= 0 or value.high ~= 0) then
			front = "0x"
		end
	end
	text = string.rep("0", least - #text) .. text
	const room = tonumber(width) or 0
	if string.find(flags, "-", 1, true) or room < 0 then
		text = front .. text
		text ..= string.rep(" ", math.abs(room) - #text)
	elseif string.find(flags, "0", 1, true) and precision == "" then
		text = front .. string.rep("0", room - #front - #text) .. text
	else
		text = front .. text
		text = string.rep(" ", room - #text) .. text
	end
	return if kind == "X" then string.upper(text) else text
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

	const function integer(unsigned: boolean): Arithmetic.Integer
		const text = take()
		if not text then
			return { low = 0, high = 0 }
		elseif string.find(text, "^['\"]") then
			return { low = string.byte(text, 2) or 0, high = 0 }
		end
		local value, fits = Arithmetic.parse(text, unsigned)
		if not value and not string.find(text, "^%s*$") then
			const start = string.match(text, "^%s*[+-]?0[xX]%x+")
				or string.match(text, "^%s*[+-]?0[0-7]*")
				or string.match(text, "^%s*[+-]?%d+")
			wrong = `{text}: {if start then
					"not completely converted"
				else
					"expected numeric value"}`
			value, fits = Arithmetic.parse(start or "0", unsigned)
		end
		if not fits then
			wrong = `{text}: Numerical result out of range`
		end
		return value or { low = 0, high = 0 }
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
				width = Arithmetic.decimal(integer(false))
			end
			if precision == ".*" then
				precision = "." .. Arithmetic.decimal(integer(false))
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
					whole(
						flags :: string,
						width :: string,
						precision :: string,
						kind :: string,
						integer(not SIGNED[kind])
					)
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
