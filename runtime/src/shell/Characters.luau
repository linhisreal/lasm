--!strict
-- Whether a character is one of some, given its number.
export type Test = (code: number) -> boolean

const ASCII: { [string]: string } = {
	alnum = "%w",
	alpha = "%a",
	blank = "[ \t]",
	cntrl = "%c",
	digit = "%d",
	graph = "%g",
	lower = "%l",
	print = "[%g ]",
	punct = "%p",
	space = "%s",
	upper = "%u",
	xdigit = "%x",
}
-- First and last of each run past ASCII that isn't letters.
const SPACES = {
	0x85,
	0x85,
	0xA0,
	0xA0,
	0x1680,
	0x1680,
	0x2000,
	0x200A,
	0x2028,
	0x2029,
	0x202F,
	0x202F,
	0x205F,
	0x205F,
	0x3000,
	0x3000
}
const PUNCTUATION = {
	0xA1,
	0xA1,
	0xA7,
	0xA7,
	0xAB,
	0xAB,
	0xB6,
	0xB7,
	0xBB,
	0xBB,
	0xBF,
	0xBF,
	0x2010,
	0x2027,
	0x2030,
	0x205E,
	0x3001,
	0x3003,
	0x3008,
	0x3011,
	0x3014,
	0x301F,
	0xFF01,
	0xFF0F
}
const SYMBOLS = {
	0xA2,
	0xA6,
	0xA8,
	0xA9,
	0xAC,
	0xAC,
	0xAE,
	0xB1,
	0xB4,
	0xB4,
	0xB8,
	0xB8,
	0xD7,
	0xD7,
	0xF7,
	0xF7,
	0x20A0,
	0x20CF,
	0x2100,
	0x2101,
	0x2190,
	0x245F,
	0x2500,
	0x2775,
	0x2794,
	0x2BFF,
	0x1F000,
	0x1FAFF
}
const MARKS = {
	0x300,
	0x36F,
	0x483,
	0x489,
	0x591,
	0x5BD,
	0x64B,
	0x65F,
	0x1AB0,
	0x1AFF,
	0x1DC0,
	0x1DFF,
	0x20D0,
	0x20FF,
	0xFE00,
	0xFE0F,
	0xFE20,
	0xFE2F
}
const NUMBERS = {
	0xB2,
	0xB3,
	0xB9,
	0xB9,
	0xBC,
	0xBE,
	0x660,
	0x669,
	0x6F0,
	0x6F9,
	0x966,
	0x96F,
	0x2070,
	0x2079,
	0x2080,
	0x2089,
	0x2150,
	0x218B,
	0x2460,
	0x249B,
	0xFF10,
	0xFF19
}
const DIGITS = { 0x660, 0x669, 0x6F0, 0x6F9, 0x966, 0x96F, 0xFF10, 0xFF19 }
const SCRIPTS: { [string]: { number } } = {
	arabic = { 0x600, 0x604, 0x606, 0x6FF, 0x750, 0x77F, 0x8A0, 0x8FF },
	cyrillic = { 0x400, 0x52F, 0x1C80, 0x1C88, 0x2DE0, 0x2DFF, 0xA640, 0xA69F },
	greek = {
		0x370,
		0x373,
		0x375,
		0x377,
		0x37A,
		0x37D,
		0x384,
		0x3E1,
		0x3F0,
		0x3FF,
		0x1F00,
		0x1FFE
	},
	han = {
		0x2E80,
		0x2FD5,
		0x3005,
		0x3005,
		0x3007,
		0x3007,
		0x3400,
		0x4DBF,
		0x4E00,
		0x9FFF,
		0xF900,
		0xFAD9,
		0x20000,
		0x323AF
	},
	hangul = { 0x1100, 0x11FF, 0x3131, 0x318E, 0xAC00, 0xD7A3 },
	hebrew = { 0x591, 0x5F4 },
	hiragana = { 0x3041, 0x3096, 0x309D, 0x309F },
	katakana = { 0x30A1, 0x30FA, 0x30FD, 0x30FF, 0x31F0, 0x31FF, 0xFF66, 0xFF9D },
	latin = {
		0x41,
		0x5A,
		0x61,
		0x7A,
		0xAA,
		0xAA,
		0xBA,
		0xBA,
		0xC0,
		0xD6,
		0xD8,
		0xF6,
		0xF8,
		0x2B8,
		0x1E00,
		0x1EFF
	},
	thai = { 0xE01, 0xE3A, 0xE40, 0xE5B },
}

const function within(runs: { number }, code: number): boolean
	for i = 1, #runs, 2 do
		if code >= runs[i] and code <= runs[i + 1] then
			return true
		end
	end
	return false
end

const function other(code: number): number
	-- The same letter in the other case, or the letter itself.
	if code < 0x80 then
		if code >= 65 and code <= 90 then
			return code + 32
		end
		return if code >= 97 and code <= 122 then code - 32 else code
	elseif code >= 0xC0 and code <= 0xDE and code ~= 0xD7 then
		return code + 32
	elseif code >= 0xE0 and code <= 0xFE and code ~= 0xF7 then
		return code - 32
	elseif code >= 0x100 and code <= 0x137 or code >= 0x14A and code <= 0x177 then
		return if code == 0x130 or code == 0x131 then code else bit32.bxor(code, 1)
	elseif code >= 0x139 and code <= 0x148 or code >= 0x179 and code <= 0x17E then
		return if code % 2 == 1 then code + 1 else code - 1
	elseif code >= 0x391 and code <= 0x3AB and code ~= 0x3A2 then
		return code + 32
	elseif code >= 0x3B1 and code <= 0x3CB and code ~= 0x3C2 then
		return code - 32
	elseif code >= 0x410 and code <= 0x42F then
		return code + 32
	elseif code >= 0x430 and code <= 0x44F then
		return code - 32
	elseif code >= 0x400 and code <= 0x40F then
		return code + 80
	elseif code >= 0x450 and code <= 0x45F then
		return code - 80
	elseif code >= 0x460 and code <= 0x481 or code >= 0x48A and code <= 0x4BF then
		return bit32.bxor(code, 1)
	elseif code >= 0x1E00 and code <= 0x1E95 or code >= 0x1EA0 and code <= 0x1EFF then
		return bit32.bxor(code, 1)
	end
	return code
end

const function upper(code: number): boolean
	return other(code) > code or code >= 0x139 and code <= 0x148 and code % 2 == 1
end

const function lower(code: number): boolean
	return other(code) < code or code == 0xDF or code == 0x3C2 or code == 0x131
end

const function ascii(form: string): Test
	return function(code)
		return code < 0x80 and string.find(string.char(code), form) ~= nil
	end
end

const function letter(code: number): boolean
	if code < 0x80 then
		return code >= 65 and code <= 90 or code >= 97 and code <= 122
	end
	return code >= 0xAA
		and not within(SPACES, code)
		and not within(PUNCTUATION, code)
		and not within(SYMBOLS, code)
		and not within(MARKS, code)
		and not within(NUMBERS, code)
		and (code < 0xD800 or code >= 0xF900)
end

const function numeral(code: number): boolean
	return code >= 48 and code <= 57 or within(NUMBERS, code)
end

const function space(code: number): boolean
	return code == 32 or code >= 9 and code <= 13 or code >= 0x80 and within(SPACES, code)
end

const function either(a: Test, b: Test): Test
	return function(code)
		return a(code) or b(code)
	end
end

const function runs(list: { number }): Test
	return function(code)
		return within(list, code)
	end
end

const function mark(code: number): boolean
	return within(MARKS, code)
end

const function digit(code: number): boolean
	return code >= 48 and code <= 57 or within(DIGITS, code)
end

const function symbol(code: number): boolean
	return code < 0x80 and string.find(string.char(code), "[$+<=>^`|~]") ~= nil
		or within(SYMBOLS, code)
end

const function punctuation(code: number): boolean
	return code < 0x80 and string.find(string.char(code), "%p") ~= nil and not symbol(code)
		or within(PUNCTUATION, code)
end

const function separator(code: number): boolean
	return code == 32 or code ~= 0x85 and within(SPACES, code)
end

const PROPERTIES: { [string]: Test } = {
	any = function()
		return true
	end,
	c = function(code)
		return code < 32 or code >= 127 and code < 0xA0 or code >= 0xD800 and code < 0xF900
	end,
	cc = function(code)
		return code < 32 or code >= 127 and code < 0xA0
	end,
	l = letter,
	["l&"] = function(code)
		return upper(code) or lower(code)
	end,
	ll = lower,
	lu = upper,
	m = mark,
	mn = mark,
	n = numeral,
	nd = digit,
	p = punctuation,
	s = symbol,
	xan = either(letter, numeral),
	xps = space,
	xsp = space,
	xwd = function(code)
		return code == 95 or letter(code) or numeral(code)
	end,
	sc = function(code)
		return code == 36 or code >= 0xA2 and code <= 0xA5 or code >= 0x20A0 and code <= 0x20CF
	end,
	z = separator,
	zs = separator,
}

export function property(name: string): Test?
	const key = string.lower((string.gsub(name, "[%s_-]", "")))
	const script = SCRIPTS[key]
	return PROPERTIES[key] or if script then runs(script) else nil
end

const HORIZONTAL = {
	9,
	9,
	32,
	32,
	0xA0,
	0xA0,
	0x1680,
	0x1680,
	0x180E,
	0x180E,
	0x2000,
	0x200A,
	0x202F,
	0x202F,
	0x205F,
	0x205F,
	0x3000,
	0x3000
}
const VERTICAL = { 10, 13, 0x85, 0x85, 0x2028, 0x2029 }

const function feed(code: number): boolean
	return code == 10
end

-- As for GNU grep, only the spaces across and down reach past ASCII.
const ESCAPED: { [string]: Test } = {
	d = ascii("%d"),
	h = runs(HORIZONTAL),
	n = feed,
	s = ascii("%s"),
	v = runs(VERTICAL),
	w = ascii("[%w_]"),
}

export function escaped(letter: string): Test
	-- What `\d` or, in upper case, `\D` stands for.
	const test = ESCAPED[string.lower(letter)]
	if string.upper(letter) == letter then
		return function(code)
			return not test(code)
		end
	end
	return test
end

export function class(name: string, fold: boolean): Test?
	if fold and (name == "upper" or name == "lower") then
		name = "alpha"
	end
	const form = if name == "word" then "[%w_]" elseif name == "ascii" then "." else ASCII[name]
	return if form then ascii(form) else nil
end

export function at(text: string, place: number, wide: boolean): string
	-- The character there. A byte that is no part of one stands alone.
	const first = string.byte(text, place)
	if wide and first and first >= 0xC2 and first <= 0xF4 then
		const size = if first >= 0xF0 then 4 elseif first >= 0xE0 then 3 else 2
		const char = string.match(text, "^[\xC2-\xF4][\x80-\xBF]+", place)
		if char and #char >= size then
			return string.sub(char, 1, size)
		end
	end
	return string.sub(text, place, place)
end

export function code(char: string): number
	return if #char > 1 then utf8.codepoint(char) else string.byte(char)
end

export function char(number: number, wide: boolean): string
	return if wide then utf8.char(number) else string.char(number)
end

export function cased(text: string, wide: boolean): boolean
	const number = code(text)
	return (wide or number < 0x80) and other(number) ~= number
end

export function any(tests: { Test }, fold: boolean, wide: boolean): Test
	const function has(code: number): boolean
		for _, test in tests do
			if test(code) then
				return true
			end
		end
		return false
	end
	if not fold then
		return has
	end
	return function(code)
		return has(code) or (wide or code < 0x80) and has(other(code))
	end
end

export function same(a: string, b: string, wide: boolean): boolean
	-- Whether two texts differ only in the case of their letters.
	if string.lower(a) == string.lower(b) then
		return true
	elseif not wide or #a ~= #b then
		return false
	end
	local i = 1
	while i <= #a do
		const x, y = at(a, i, true), at(b, i, true)
		if x ~= y and (#x ~= #y or #x == 1 and string.lower(x) ~= string.lower(y)) then
			return false
		elseif x ~= y and #x > 1 and other(code(x)) ~= code(y) then
			return false
		end
		i += #x
	end
	return true
end

export function step(test: Test, wide: boolean, fold: boolean): (string, number) -> number?
	-- Where the character at a place ends, if it is one of those.
	const known: { [number]: boolean } = {}
	const function is(code: number): boolean
		local found = known[code]
		if found == nil then
			found = test(code) or fold and (wide or code < 0x80) and test(other(code))
			known[code] = found
		end
		return found
	end
	return function(text, place)
		const first = string.byte(text, place)
		if not first then
			return nil
		elseif first < 0x80 or not wide then
			return if is(first) then place + 1 else nil
		end
		-- A byte that isn't part of a character matches nothing.
		const whole = at(text, place, true)
		return if #whole > 1 and is(utf8.codepoint(whole)) then place + #whole else nil
	end
end
