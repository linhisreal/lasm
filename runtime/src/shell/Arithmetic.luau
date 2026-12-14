--!strict
const Int64 = require("@lasm/math/Int64")

type Variables = { get: (name: string) -> string?, set: (name: string, value: string) -> () }

export type Integer = { low: number, high: number }

const TWO_32, ONES, SIGN = 0x100000000, 0xFFFFFFFF, 0x80000000
const ZERO: Integer, ONE: Integer = { low = 0, high = 0 }, { low = 1, high = 0 }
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

export function less(a: Integer, b: Integer): boolean
	const x, y = bit32.bxor(a.high, SIGN), bit32.bxor(b.high, SIGN)
	return x < y or x == y and a.low < b.low
end

const function made(low: number, high: number): Integer
	return { low = low, high = high }
end

const function zero(a: Integer): boolean
	return a.low == 0 and a.high == 0
end

const function add(a: Integer, b: Integer): Integer
	const low = a.low + b.low
	return made(low % TWO_32, (a.high + b.high + low // TWO_32) % TWO_32)
end

const function flipped(a: Integer): Integer
	return made(bit32.bnot(a.low), bit32.bnot(a.high))
end

export function negative(a: Integer): Integer
	return add(flipped(a), ONE)
end

const function shifted(a: Integer, by: number, left: boolean): Integer
	const n = by % 32
	if left then
		if by >= 32 then
			return made(0, bit32.lshift(a.low, n))
		end
		const over = if n == 0 then 0 else bit32.rshift(a.low, 32 - n)
		return made(bit32.lshift(a.low, n), bit32.bor(bit32.lshift(a.high, n), over))
	end
	const high = bit32.arshift(a.high, n)
	if by >= 32 then
		return made(high, bit32.arshift(a.high, 31))
	end
	const over = if n == 0 then 0 else bit32.lshift(a.high, 32 - n)
	return made(bit32.bor(bit32.rshift(a.low, n), over), high)
end

const function divided(a: Integer, b: Integer): (Integer, Integer)
	-- The one quotient that doesn't fit wraps around.
	if b.low == ONES and b.high == ONES then
		return negative(a), ZERO
	end
	const sign = if a.high >= SIGN then ONES else 0
	const qlo, qhi, rlo, rhi = Int64.divs(a.low, a.high, sign, sign, b.low, b.high, 64)
	return made(qlo, qhi), made(rlo, rhi)
end

export function digits(a: Integer, base: number): string
	-- An unsigned number.
	const all = {}
	local low, high = a.low, a.high
	repeat
		-- Halves of a word, so that nothing goes over what a double holds.
		const top = high % base * 0x10000 + low // 0x10000
		const rest = top % base * 0x10000 + low % 0x10000
		high //= base
		low = top // base * 0x10000 + rest // base
		const digit = rest % base
		table.insert(all, string.sub("0123456789abcdef", digit + 1, digit + 1))
	until low == 0 and high == 0
	return string.reverse(table.concat(all))
end

export function decimal(a: Integer): string
	return if a.high >= SIGN then "-" .. digits(negative(a), 10) else digits(a, 10)
end

export function parse(text: string, unsigned: boolean?): (Integer?, boolean)
	-- The number in a whole text as C reads it, and whether it fits; if not, the nearest that does.
	const sign, body = string.match(text, "^%s*([+-]?)(%w+)%s*$")
	if not body then
		return nil, true
	end
	const base = if string.find(body, "^0[xX]%x") then
			16
		elseif string.find(body, "^0") then
			8
		else
			10
	local low, high = 0, 0
	for c in string.gmatch(if base == 16 then string.sub(body, 3) else body, ".") do
		const digit = tonumber(c, 16)
		if not digit or digit >= base then
			return nil, true
		end
		low = low * base + digit
		high = high * base + low // TWO_32
		low %= TWO_32
		-- Once it's too large it stays so.
		high = math.min(high, TWO_32)
	end
	const minus = sign == "-"
	if
		high >= TWO_32
		or not unsigned
		and high >= SIGN
		and not (minus and high == SIGN and low == 0)
	then
		return if unsigned then
				made(ONES, ONES)
			elseif minus then
				made(0, SIGN)
			else
				made(ONES, SIGN - 1),
			false
	end
	const value = made(low, high)
	return if minus then negative(value) else value, true
end

export function evaluate(text: string, variables: Variables, fail: (why: string) -> ()): string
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

	const function operate(act: string, a: Integer, b: Integer): Integer
		if act == "+" then
			return add(a, b)
		elseif act == "-" then
			return add(a, negative(b))
		elseif act == "*" then
			const low, high = Int64.mulu(a.low, a.high, b.low, b.high)
			return made(low, high)
		elseif act == "/" or act == "%" then
			if zero(b) then
				return wrong("division by zero")
			end
			const quotient, rest = divided(a, b)
			return if act == "/" then quotient else rest
		elseif act == "<<" or act == ">>" then
			return shifted(a, b.low % 64, act == "<<")
		elseif act == "&" then
			return made(bit32.band(a.low, b.low), bit32.band(a.high, b.high))
		elseif act == "|" then
			return made(bit32.bor(a.low, b.low), bit32.bor(a.high, b.high))
		elseif act == "^" then
			return made(bit32.bxor(a.low, b.low), bit32.bxor(a.high, b.high))
		end
		const same = a.low == b.low and a.high == b.high
		const truth = if act == "==" then
				same
			elseif act == "!=" then
				not same
			elseif act == "<" then
				less(a, b)
			elseif act == ">" then
				less(b, a)
			elseif act == "<=" then
				not less(b, a)
			else
				not less(a, b)
		return if truth then ONE else ZERO
	end

	const function get(name: string): Integer
		const held = variables.get(name) or ""
		const value, fits = parse(held)
		if string.find(held, "^%s*$") then
			return ZERO
		elseif not value or not fits then
			fail(`Illegal number: {held}`)
		end
		return value or ZERO
	end

	local assignment: (skip: boolean) -> Integer

	const function primary(skip: boolean): Integer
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
					if zero(value) then ONE else ZERO
				elseif now == "~" then
					flipped(value)
				elseif now == "-" then
					negative(value)
				else
					value
		elseif string.find(now, "^%d") then
			at += #now
			const value = parse(now)
			return value or wrong("expecting EOF")
		elseif string.find(now, "^[%a_]") then
			at += #now
			return if skip then ZERO else get(now)
		end
		return wrong("expecting primary")
	end

	const function binary(level: number, skip: boolean): Integer
		local left = primary(skip)
		while true do
			const act = peek()
			const own = LEVELS[act]
			if not own or own < level then
				return left
			end
			at += #act
			if act == "&&" or act == "||" then
				const known = zero(left) == (act == "&&")
				const right = binary(own + 1, skip or known)
				left = if known then
						if act == "&&" then ZERO else ONE
					elseif zero(right) then
						ZERO
					else
						ONE
			else
				const right = binary(own + 1, skip)
				left = if skip then ZERO else operate(act, left, right)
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
					variables.set(name, decimal(value))
				end
				return value
			end
			at = back
		end
		const test = binary(1, skip)
		if not eat("?") then
			return test
		end
		const yes = assignment(skip or zero(test))
		if not eat(":") then
			wrong('expecting ":"')
		end
		const no = assignment(skip or not zero(test))
		return if zero(test) then no else yes
	end

	if peek() == "" then
		return "0"
	end
	const value = assignment(false)
	if peek() ~= "" then
		wrong("expecting EOF")
	end
	return decimal(value)
end
