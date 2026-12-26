--!strict
const Codec = require("./Codec")

const BAD, SHORT = Codec.BAD, Codec.SHORT
const LETTERS = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
const MINUS = string.byte("-")

-- In the state: 1 while in base 64, then how many bits are left over, those bits, and a first surrogate.
const INSIDE, COUNT, BITS, HIGH = 1, 2, 3, 4

const function set(text: string): { [number]: boolean }
	const all: { [number]: boolean } = {}
	for i = 1, #text do
		all[string.byte(text, i)] = true
	end
	return all
end

export function new(mail: boolean): Codec.Codec
	-- Mail folders have `&` for `+` and `,` for `/`.
	const letters = if mail then string.gsub(LETTERS, "/", ",") else LETTERS
	const mark = string.byte(if mail then "&" else "+")
	const values: { [number]: number } = {}
	for i = 1, 64 do
		values[string.byte(letters, i)] = i - 1
	end
	const reads: { [number]: boolean } = {}
	for byte = 32, 126 do
		reads[byte] = true
	end
	local writes = reads
	if not mail then
		reads[string.byte("\\")] = false
		reads[string.byte("~")] = false
		for _, byte in { 9, 10, 13 } do
			reads[byte] = true
		end
		writes = set(string.sub(LETTERS, 1, 62) .. "'(),-./:? \t\n\r")
	end
	reads[mark] = false
	writes[mark] = false

	const function leave(state: Codec.State, to: buffer, at: number): number
		if state[COUNT] > 0 then
			const last = state[BITS] * 2 ^ (6 - state[COUNT])
			buffer.writeu8(to, at, (string.byte(letters, last + 1)))
			at += 1
		end
		state[INSIDE], state[COUNT], state[BITS] = 0, 0, 0
		return at
	end

	const function unit(state: Codec.State, word: number, to: buffer, at: number): number
		local bits, count = state[BITS] * 65536 + word, state[COUNT] + 16
		while count >= 6 do
			count -= 6
			buffer.writeu8(to, at, (string.byte(letters, bits // 2 ^ count + 1)))
			bits %= 2 ^ count
			at += 1
		end
		state[BITS], state[COUNT] = bits, count
		return at
	end

	return {
		plain = false,
		read = function(mem, at, left, state)
			const byte = buffer.readu8(mem, at)
			if state[INSIDE] == 0 then
				if byte == mark then
					if left < 2 then
						return SHORT
					elseif buffer.readu8(mem, at + 1) == MINUS then
						return 2, mark
					end
					state[INSIDE], state[COUNT], state[BITS], state[HIGH] = 1, 0, 0, 0
					return 1
				elseif reads[byte] then
					return 1, byte
				end
				return BAD, 1
			end
			const value = values[byte]
			if not value then
				-- What is left over has to be fewer bits than a letter, all of them 0.
				if
					state[COUNT] >= 6
					or state[BITS] ~= 0
					or state[HIGH] ~= 0
					or byte ~= MINUS
					and (mail or not reads[byte])
				then
					state[INSIDE] = 0
					return BAD, 1
				end
				state[INSIDE] = 0
				return 1, if byte == MINUS then nil else byte
			end
			const bits, count = state[BITS] * 64 + value, state[COUNT] + 6
			if count < 16 then
				state[BITS], state[COUNT] = bits, count
				return 1
			end
			const word = bits // 2 ^ (count - 16)
			const high = state[HIGH]
			if high ~= 0 and word // 1024 ~= 0x37 then
				return BAD, 1
			end
			state[BITS], state[COUNT], state[HIGH] = bits % 2 ^ (count - 16), count - 16, 0
			if word // 1024 == 0x36 then
				state[HIGH] = word
				return 1
			end
			return 1, if high ~= 0 then 0x10000 + (high - 0xD800) * 1024 + word - 0xDC00 else word
		end,
		write = function(code, state, to, at)
			if writes[code] then
				if state[INSIDE] == 1 then
					at = leave(state, to, at)
					if mail or values[code] or code == MINUS then
						buffer.writeu8(to, at, MINUS)
						at += 1
					end
				end
				buffer.writeu8(to, at, code)
				return at + 1
			elseif code == mark and (mail or state[INSIDE] == 0) then
				if state[INSIDE] == 1 then
					at = leave(state, to, at)
					buffer.writeu8(to, at, MINUS)
					at += 1
				end
				buffer.writeu8(to, at, mark)
				buffer.writeu8(to, at + 1, MINUS)
				return at + 2
			elseif code > 0x10FFFF then
				return nil
			end
			if state[INSIDE] == 0 then
				state[INSIDE] = 1
				buffer.writeu8(to, at, mark)
				at += 1
			end
			if code >= 0x10000 then
				at = unit(state, 0xD800 + (code - 0x10000) // 1024, to, at)
				code = 0xDC00 + code % 1024
			end
			return unit(state, code, to, at)
		end,
		close = function(state, to, at)
			if state[INSIDE] == 0 then
				return at
			end
			at = leave(state, to, at)
			buffer.writeu8(to, at, MINUS)
			return at + 1
		end,
	}
end
