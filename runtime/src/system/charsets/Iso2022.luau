--!strict
const Codec = require("./Codec")
const Tables = require("./Tables")

const BAD, SHORT = Codec.BAD, Codec.SHORT
const ESCAPE, OUT, IN = 0x1B, 0x0E, 0x0F

-- A set of characters that escape sequences choose. Its keys have no high bits.
type Set = {
	mark: string,
	size: number,
	read: (key: number) -> ...number?,
	write: (code: number) -> number?,
}
-- What the 2004 edition of JIS X 0213 added.
const ADDED: { [number]: true } = {
	[0x2E21] = true,
	[0x2F7E] = true,
	[0x4F7E] = true,
	[0x7427] = true,
	[0x7E7A] = true,
	[0x7E7B] = true,
	[0x7E7C] = true,
	[0x7E7D] = true,
	[0x7E7E] = true,
}
type Parts = { [string]: Tables.Table }

const function within(all: Tables.Table, mark: string, prefix: number): Set
	-- Keys of two bytes with their high bits set, after a prefix.
	const above = prefix * 65536
	return {
		mark = mark,
		size = 2,
		read = function(key)
			const whole = above + key + 0x8080
			const double = all.doubles[whole]
			if double then
				return double[1], double[2]
			end
			return all.decode[whole]
		end,
		write = function(code)
			const key = all.encode[code]
			if not key or key // 65536 ~= prefix or key % 65536 < 0xA1A1 then
				return nil
			end
			return key % 65536 - 0x8080
		end,
	}
end

const ascii: Set = {
	mark = "\x1B(B",
	size = 1,
	read = function(key)
		return key
	end,
	write = function(code)
		return if code < 128 then code else nil
	end,
}
const roman: Set = {
	mark = "\x1B(J",
	size = 1,
	read = function(key)
		return if key == 0x5C then 0xA5 elseif key == 0x7E then 0x203E else key
	end,
	write = function(code)
		if code == 0xA5 then
			return 0x5C
		elseif code == 0x203E then
			return 0x7E
		end
		return if code < 128 and code ~= 0x5C and code ~= 0x7E then code else nil
	end,
}
const kana: Set = {
	mark = "\x1B(I",
	size = 1,
	read = function(key)
		return if key > 0x20 and key < 0x60 then 0xFF40 + key else nil
	end,
	write = function(code)
		return if code > 0xFF60 and code < 0xFFA0 then code - 0xFF40 else nil
	end,
}

const function upper(mark: string, all: Tables.Table?): Set
	-- The upper half of an ISO 8859 charset, used for one character at a time.
	return {
		mark = mark,
		size = 1,
		read = function(key)
			return if all then all.decode[key + 128] else key + 128
		end,
		write = function(code)
			const key = if all then all.encode[code] else if code < 256 then code else nil
			return if key and key >= 128 then key - 128 else nil
		end,
	}
end

const function text(to: buffer, at: number, mark: string): number
	buffer.writestring(to, at, mark)
	return at + #mark
end

const function key(to: buffer, at: number, size: number, value: number): number
	if size == 2 then
		buffer.writeu8(to, at, value // 256)
		at += 1
	end
	buffer.writeu8(to, at, value % 256)
	return at + 1
end

-- In the state: the set in use and the one that ESC N takes a character from, 0 for none.
const SET, OTHER = 1, 2

export function japanese(version: number, parts: Parts): Codec.Codec
	const euc = parts["EUC-JP"]
	const kanji = within(euc, "\x1B$B", 0)
	const sets = {
		ascii,
		kanji,
		{ mark = "\x1B$@", size = 2, read = kanji.read, write = kanji.write },
		roman
	}
	const others: { Set } = {}
	-- Which is tried first when the one in use lacks a character.
	local order = { ascii, roman, kanji }
	if version == 2 then
		const west, greek = upper("\x1B.A"), upper("\x1B.F", parts["ISO-8859-7"])
		others[1], others[2] = west, greek
		const known = within(euc, "\x1B$(D", 0x8F)
		const more: Set = {
			mark = known.mark,
			size = 2,
			read = known.read,
			write = function(code)
				-- Its own tilde, which EUC-JP has no use for.
				return if code == 0x7E then 0x2237 else known.write(code)
			end,
		}
		const chinese, korean =
			within(parts["EUC-CN"], "\x1B$A", 0),
			within(parts["EUC-KR"], "\x1B$(C", 0)
		for _, one in { more, chinese, korean } do
			table.insert(sets, one)
		end
		order = { ascii, roman, kanji, more, west, greek, chinese, korean, kana }
		table.insert(sets, kana)
	elseif version == 3 then
		const wide = within(parts["EUC-JISX0213"], "\x1B$(Q", 0)
		const last = within(parts["EUC-JISX0213"], "\x1B$(P", 0x8F)
		const older: Set = {
			mark = "\x1B$(O",
			size = 2,
			read = wide.read,
			write = function(code)
				const found = wide.write(code)
				return if found and not ADDED[found] then found else nil
			end,
		}
		for _, one in { kana, older, last, wide } do
			table.insert(sets, one)
		end
		order = { ascii, roman, kanji, older, last, wide, kana }
	else
		table.insert(sets, kana)
	end
	const places: { [any]: number } = {}
	for i, one in sets do
		places[one] = i
	end

	return {
		plain = false,
		tags = version == 1,
		read = function(mem, at, left, state)
			const byte = buffer.readu8(mem, at)
			if byte >= 128 then
				return BAD, 1
			elseif byte == ESCAPE then
				const longer = left > 2
					and buffer.readu8(mem, at + 1) == 0x24
					and buffer.readu8(mem, at + 2) == 0x28
				if left < 3 or longer and left < 4 then
					return SHORT
				end
				const start = buffer.readstring(mem, at, math.min(left, 4))
				for i, one in sets do
					if string.sub(start, 1, #one.mark) == one.mark then
						state[SET] = i - 1
						return #one.mark
					end
				end
				for i, one in others do
					if string.sub(start, 1, #one.mark) == one.mark then
						state[OTHER] = i
						return #one.mark
					end
				end
				if buffer.readu8(mem, at + 1) == 0x4E and #others > 0 then
					const found, last = others[state[OTHER]], buffer.readu8(mem, at + 2)
					const code = if found then (found.read(last)) else nil
					if code and last < 128 then
						return 3, code
					end
					return BAD, 1
				end
			end
			if byte == 10 or byte == 13 then
				state[OTHER] = 0
			end
			const set = sets[state[SET] + 1]
			if byte <= 0x20 or byte == 127 or set == ascii then
				return 1, byte
			elseif left < set.size then
				return SHORT
			end
			const whole = if set.size == 2 then byte * 256 + buffer.readu8(mem, at + 1) else byte
			const code, second = set.read(whole)
			if code and whole % 256 < 128 then
				return set.size, code, second
			end
			return BAD, 1
		end,
		write = function(code, state, to, at)
			const set = sets[state[SET] + 1]
			local found = if set == roman and (code < 0x20 or code == 127) then
					nil
				else
					set.write(code)
			if found then
				if code == 10 or code == 13 then
					state[OTHER] = 0
				end
				return key(to, at, set.size, found)
			end
			const other = others[state[OTHER]]
			found = if other and code >= 128 then other.write(code) else nil
			if other and found then
				at = text(to, at, "\x1BN")
				return key(to, at, 1, found)
			end
			for _, one in order do
				found = one.write(code)
				if not found then
					continue
				end
				at = text(to, at, one.mark)
				const place = places[one]
				if place then
					state[SET] = place - 1
				else
					state[OTHER] = table.find(others, one) :: number
					at = text(to, at, "\x1BN")
				end
				if code == 10 or code == 13 then
					state[OTHER] = 0
				end
				return key(to, at, one.size, found)
			end
			return nil
		end,
		close = function(state, to, at)
			state[OTHER] = 0
			if state[SET] == 0 then
				return at
			end
			state[SET] = 0
			return text(to, at, ascii.mark)
		end,
	}
end

export function korean(parts: Parts): Codec.Codec
	const HEADER = "\x1B$)C"
	const set = within(parts["EUC-KR"], HEADER, 0)
	return {
		plain = false,
		read = function(mem, at, left, state)
			const byte = buffer.readu8(mem, at)
			if byte >= 128 then
				return BAD, 1
			elseif byte == ESCAPE then
				const some = buffer.readstring(mem, at, math.min(left, 4))
				if some == HEADER then
					return 4
				elseif string.sub(HEADER, 1, #some) == some then
					return SHORT
				end
			elseif byte == OUT or byte == IN then
				state[SET] = if byte == OUT then 1 else 0
				return 1
			end
			if state[SET] == 0 or byte < 0x21 or byte == 127 then
				return 1, byte
			elseif left < 2 then
				return SHORT
			end
			const code = set.read(byte * 256 + buffer.readu8(mem, at + 1))
			if code then
				return 2, code
			end
			return BAD, 1
		end,
		write = function(code, state, to, at)
			const found = if code < 128 then code else set.write(code)
			if not found then
				return nil
			end
			const wide = if code < 128 then 0 else 1
			if wide ~= state[SET] then
				state[SET] = wide
				buffer.writeu8(to, at, if wide == 1 then OUT else IN)
				at += 1
			end
			return key(to, at, wide + 1, found)
		end,
		open = function(_, to, at)
			return text(to, at, HEADER)
		end,
		close = function(state, to, at)
			if state[SET] == 0 then
				return at
			end
			state[SET] = 0
			buffer.writeu8(to, at, IN)
			return at + 1
		end,
	}
end

-- For Chinese: whether SO is in effect, and the sets that SO, ESC N and ESC O take characters from.
const SHIFTED, FIRST, SECOND, THIRD = 1, 2, 3, 4

export function chinese(extended: boolean, parts: Parts): Codec.Codec
	const taiwan = parts["EUC-TW"]
	const firsts: { Set } = {
		within(parts["EUC-CN"], "\x1B$)A", 0),
		within(taiwan, "\x1B$)G", 0),
	}
	const seconds, thirds: { Set } = { within(taiwan, "\x1B$*H", 0x8EA2) }, {}
	if extended then
		const latin = parts["ISO-IR-165"]
		table.insert(firsts, 2, {
			mark = "\x1B$)E",
			size = 2,
			read = function(whole: number)
				return latin.decode[whole]
			end,
			write = function(code: number)
				return latin.encode[code]
			end,
		})
		for i = 3, 7 do
			table.insert(thirds, within(taiwan, `\x1B$+{string.char(0x46 + i)}`, 0x8EA0 + i))
		end
	end
	const groups = { [FIRST] = firsts, [SECOND] = seconds, [THIRD] = thirds }

	return {
		plain = false,
		read = function(mem, at, left, state)
			const byte = buffer.readu8(mem, at)
			if byte >= 128 then
				return BAD, 1
			elseif byte == ESCAPE then
				if left < 2 then
					return SHORT
				end
				const second = buffer.readu8(mem, at + 1)
				if second == 0x24 then
					if left < 3 then
						return SHORT
					end
					const third = buffer.readu8(mem, at + 2)
					if third == 0x29 or third == 0x2A or extended and third == 0x2B then
						if left < 4 then
							return SHORT
						end
						const mark = buffer.readstring(mem, at, 4)
						for place, sets in groups do
							for i, one in sets do
								if one.mark == mark then
									state[place] = i
									return 4
								end
							end
						end
					end
				elseif second == 0x4E or extended and second == 0x4F then
					const place = if second == 0x4E then SECOND else THIRD
					if left < 4 then
						return SHORT
					elseif not extended and state[place] == 0 then
						state[place] = 1
					end
					const set = groups[place][state[place]]
					const whole = buffer.readu8(mem, at + 2) * 256 + buffer.readu8(mem, at + 3)
					const code = if set then (set.read(whole)) else nil
					if code then
						return 4, code
					end
					return BAD, 1
				end
			elseif byte == OUT or byte == IN then
				if byte == OUT and state[FIRST] == 0 then
					if extended then
						return BAD, 1
					end
					state[FIRST] = 1
				end
				state[SHIFTED] = if byte == OUT then 1 else 0
				return 1
			end
			if state[SHIFTED] == 0 or byte == 10 then
				if byte == 10 then
					state[FIRST], state[SECOND], state[THIRD] = 0, 0, 0
				end
				return 1, byte
			elseif left < 2 then
				return SHORT
			end
			const set = firsts[state[FIRST]]
			const code = if set then (set.read(byte * 256 + buffer.readu8(mem, at + 1))) else nil
			if code then
				return 2, code
			end
			return BAD, 1
		end,
		write = function(code, state, to, at)
			if code < 128 then
				if state[SHIFTED] == 1 then
					state[SHIFTED] = 0
					buffer.writeu8(to, at, IN)
					at += 1
				end
				if code == 10 then
					state[FIRST], state[SECOND], state[THIRD] = 0, 0, 0
				end
				buffer.writeu8(to, at, code)
				return at + 1
			end
			local place, index, found = 0, 0, nil :: number?
			const current = firsts[state[FIRST]]
			if current then
				found = current.write(code)
				place, index = FIRST, state[FIRST]
			end
			if not found then
				for _, group in { FIRST, SECOND, THIRD } do
					for i, set in groups[group] do
						found = set.write(code)
						if found then
							place, index = group, i
							break
						end
					end
					if found then
						break
					end
				end
			end
			if not found then
				return nil
			end
			const set = groups[place][index]
			if state[place] ~= index then
				state[place] = index
				at = text(to, at, set.mark)
			end
			if place ~= FIRST then
				at = text(to, at, if place == SECOND then "\x1BN" else "\x1BO")
			elseif state[SHIFTED] == 0 then
				state[SHIFTED] = 1
				buffer.writeu8(to, at, OUT)
				at += 1
			end
			return key(to, at, 2, found)
		end,
		close = function(state, to, at)
			const used = state[SHIFTED] + state[FIRST] + state[SECOND] + state[THIRD]
			state[SHIFTED], state[FIRST], state[SECOND], state[THIRD] = 0, 0, 0, 0
			if used == 0 then
				return at
			end
			buffer.writeu8(to, at, IN)
			return at + 1
		end,
	}
end
