--!strict
type Variables = { get: (name: string) -> string?, set: (name: string, value: string) -> () }

const TWO_32 = 4294967296
const LEVELS = {
	["||"] = 1,
	["&&"] = 2,
	["|"] = 3,
	["^"] = 4,
	["&"] = 5,
	["=="] = 6,
	["!="] = 6,
	["<"] = 7,
	[">"] = 7,
	["<="] = 7,
	[">="] = 7,
	["<<"] = 8,
	[">>"] = 8,
	["+"] = 9,
	["-"] = 9,
	["*"] = 10,
	["/"] = 10,
	["%"] = 10,
}

const function whole(x: number): number
	return if x < 0 then math.ceil(x) else math.floor(x)
end

const function bits(a: number, b: number, act: (number, number) -> number): number
	const high = act(math.floor(a / TWO_32) % TWO_32, math.floor(b / TWO_32) % TWO_32)
	const low = act(a % TWO_32, b % TWO_32)
	return (if high >= TWO_32 / 2 then high - TWO_32 else high) * TWO_32 + low
end

export function number(text: string): number?
	const sign, digits = string.match(text, "^%s*([+-]?)(%w+)%s*$")
	if not digits then
		return if string.find(text, "^%s*$") then 0 else nil
	end
	const base = if string.find(digits, "^0[xX]") then
			16
		elseif string.find(digits, "^0") then
			8
		else
			10
	local value = 0
	for c in string.gmatch(if base == 16 then string.sub(digits, 3) else digits, ".") do
		const digit = tonumber(c, 16)
		if not digit or digit >= base then
			return nil
		end
		value = value * base + digit
	end
	return if sign == "-" then -value else value
end

export function evaluate(text: string, variables: Variables, fail: (why: string) -> ()): number
	-- `fail` gets why an expression is wrong, and doesn't return.
	local at = 1
	const function wrong(why: string): any
		fail(`arithmetic expression: {why}: "{text}"`)
		error("unreachable", 0)
	end

	const function peek(): string
		at = string.find(text, "%S", at) or #text + 1
		return string.match(text, "^<<=", at)
			or string.match(text, "^>>=", at)
			or string.match(text, "^&&", at)
			or string.match(text, "^||", at)
			or string.match(text, "^<<", at)
			or string.match(text, "^>>", at)
			or string.match(text, "^[=!<>%*/%%%+%-&|^]=", at)
			or string.match(text, "^[%a_][%w_]*", at)
			or string.match(text, "^%w+", at)
			or string.sub(text, at, at)
	end

	const function eat(what: string): boolean
		if peek() == what then
			at += #what
			return true
		end
		return false
	end

	const function operate(act: string, a: number, b: number): number
		if act == "+" then
			return a + b
		elseif act == "-" then
			return a - b
		elseif act == "*" then
			return a * b
		elseif act == "/" or act == "%" then
			if b == 0 then
				return wrong("division by zero")
			end
			const quotient = whole(a / b)
			return if act == "/" then quotient else a - quotient * b
		elseif act == "<<" then
			return a * 2 ^ (b % 64)
		elseif act == ">>" then
			return math.floor(a / 2 ^ (b % 64))
		elseif act == "&" then
			return bits(a, b, bit32.band)
		elseif act == "|" then
			return bits(a, b, bit32.bor)
		elseif act == "^" then
			return bits(a, b, bit32.bxor)
		end
		const truth = if act == "==" then
				a == b
			elseif act == "!=" then
				a ~= b
			elseif act == "<" then
				a < b
			elseif act == ">" then
				a > b
			elseif act == "<=" then
				a <= b
			else
				a >= b
		return if truth then 1 else 0
	end

	const function get(name: string): number
		const value = number(variables.get(name) or "")
		if not value then
			fail(`Illegal number: {variables.get(name)}`)
		end
		return value or 0
	end

	local assignment: (skip: boolean) -> number

	const function primary(skip: boolean): number
		const now = peek()
		if now == "(" then
			at += 1
			const value = assignment(skip)
			if not eat(")") then
				wrong('expecting ")"')
			end
			return value
		elseif now == "!" or now == "~" or now == "-" or now == "+" then
			at += 1
			const value = primary(skip)
			return if now == "!" then
					if value == 0 then 1 else 0
				elseif now == "~" then
					-value - 1
				elseif now == "-" then
					-value
				else
					value
		elseif string.find(now, "^%d") then
			at += #now
			return number(now) or wrong("expecting EOF")
		elseif string.find(now, "^[%a_]") then
			at += #now
			return if skip then 0 else get(now)
		end
		return wrong("expecting primary")
	end

	const function binary(level: number, skip: boolean): number
		local left = primary(skip)
		while true do
			const act = peek()
			const own = LEVELS[act]
			if not own or own < level then
				return left
			end
			at += #act
			if act == "&&" or act == "||" then
				const known = (left == 0) == (act == "&&")
				const right = binary(own + 1, skip or known)
				left = if known then if act == "&&" then 0 else 1 elseif right ~= 0 then 1 else 0
			else
				const right = binary(own + 1, skip)
				left = if skip then 0 else operate(act, left, right)
			end
		end
	end

	assignment = function(skip)
		const name = peek()
		if string.find(name, "^[%a_]") then
			const back = at
			at += #name
			const act = peek()
			if
				act == "="
				or #act > 1
				and string.find(act, "^[%*/%%%+%-&|^<>]+=$")
				and not LEVELS[act]
			then
				at += #act
				local value = assignment(skip)
				if act ~= "=" and not skip then
					value = operate(string.sub(act, 1, -2), get(name), value)
				end
				if not skip then
					variables.set(name, string.format("%d", value))
				end
				return value
			end
			at = back
		end
		const test = binary(1, skip)
		if not eat("?") then
			return test
		end
		const yes = assignment(skip or test == 0)
		if not eat(":") then
			wrong('expecting ":"')
		end
		const no = assignment(skip or test ~= 0)
		return if test ~= 0 then yes else no
	end

	if peek() == "" then
		return 0
	end
	const value = assignment(false)
	if peek() ~= "" then
		wrong("expecting EOF")
	end
	return value
end
