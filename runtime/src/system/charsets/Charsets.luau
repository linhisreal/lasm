--!strict
const Codec = require("./Codec")
const Iso2022 = require("./Iso2022")
const Spellings = require("./Spellings")
const TableCodecs = require("./TableCodecs")
const Tables = require("./Tables")
const UnicodeCodecs = require("./UnicodeCodecs")
const Utf7 = require("./Utf7")
const Errno = require("@lasm/system/Errno")
const CharsetNames = require("@lasm/system/data/CharsetNames")

type Charset = {
	codec: Codec.Codec,
	-- For the charsets of Unicode: how large a unit is, whether a mark tells the order of its bytes,
	-- and what reads the other order.
	unit: number,
	marked: boolean,
	turned: Codec.Codec?,
	-- For wide characters as a program has them, a mark is written before anything is read.
	own: boolean,
}

-- What a program's memory keeps of a conversion, in bytes: the two charsets, how to treat what the
-- second lacks, then what changes on the way.
export const SIZE = 64
const FROM, TO, HOW, TURNED, UNREAD, UNWRITTEN, READER, WRITER = 0, 4, 8, 12, 16, 20, 24, 40
const WORDS = 4
const REPLACES, SKIPS = 1, 2

const BAD, SHORT = Codec.BAD, Codec.SHORT
const MARK, TURNED_MARK = 0xFEFF, { [2] = 0xFFFE, [4] = 0xFFFE0000 }
-- Tags of languages, which no other charset has and glibc drops.
const TAGS, LAST_TAG = 0xE0000, 0xE007F
const LONGEST = 1024
-- The one table that is only a part of others.
const UNNAMED = "ISO-IR-165"

const ascii, utf8 = UnicodeCodecs.ascii, UnicodeCodecs.utf8
const utf16, utf32 = UnicodeCodecs.utf16, UnicodeCodecs.utf32

const function plain(codec: Codec.Codec, own: boolean?): Charset
	return { codec = codec, unit = 0, marked = false, own = own or false }
end
const function marked(codec: Codec.Codec, turned: Codec.Codec, unit: number): Charset
	return { codec = codec, unit = unit, marked = true, turned = turned, own = false }
end

const UNICODE: { { names: string, charset: Charset } } = {
	{
		names = "ASCII US-ASCII US ANSI_X3.4-1968 ANSI_X3.4-1986 ANSI_X3.4 ISO_646.IRV:1991 ISO-IR-6 ISO646-US CP367 IBM367 CSASCII 646",
		charset = plain(ascii),
	},
	{
		names = "UTF-8 UTF8 ISO-IR-193 ISO-10646/UTF-8 ISO-10646/UTF8",
		charset = plain(utf8),
	},
	{ names = "UTF-16 UTF16", charset = marked(utf16(false, true), utf16(true, true), 2) },
	{ names = "UTF-16LE UTF16LE", charset = plain(utf16(false, true)) },
	{ names = "UTF-16BE UTF16BE", charset = plain(utf16(true, true)) },
	{ names = "UTF-32 UTF32", charset = marked(utf32(false, false), utf32(true, false), 4) },
	{ names = "UTF-32LE UTF32LE", charset = plain(utf32(false, false)) },
	{ names = "UTF-32BE UTF32BE", charset = plain(utf32(true, false)) },
	{
		names = "UNICODE CSUNICODE",
		charset = marked(utf16(false, false), utf16(true, false), 2),
	},
	{
		names = "UCS-2 UCS2 UCS-2LE UNICODELITTLE ISO-10646/UCS2",
		charset = plain(utf16(false, false)),
	},
	{ names = "UCS-2BE UNICODEBIG", charset = plain(utf16(true, false)) },
	{
		names = "UCS-4 UCS4 UCS-4BE CSUCS4 ISO-10646 10646-1:1993 10646-1:1993/UCS4 ISO-10646/UCS4",
		charset = plain(utf32(true, true)),
	},
	{ names = "UCS-4LE", charset = plain(utf32(false, true)) },
	{ names = "WCHAR_T INTERNAL", charset = plain(utf32(false, true, true), true) },
}
const PLAIN_ASCII, PLAIN_UTF8 = 1, 2

const numbers: { [string]: number } = {}
const made: { [number]: Charset } = {}
const scratch = buffer.create(LONGEST)

const function number(name: string): number?
	if not next(numbers) then
		for i, one in UNICODE do
			for alias in string.gmatch(one.names, "%S+") do
				numbers[alias] = i
			end
		end
		for i, names in CharsetNames.names do
			for alias in string.gmatch(names, "%S+") do
				numbers[string.upper(alias)] = #UNICODE + i
			end
		end
	end
	return numbers[name]
end

const function codec(id: number): Codec.Codec
	const all = Tables.load(id)
	const kind = all.kind
	if kind < 2 then
		return TableCodecs.new(all)
	elseif kind > 7 then
		return Utf7.new(kind == 9)
	end
	const parts: { [string]: Tables.Table } = {}
	for _, parent in all.parents do
		const name = string.match(CharsetNames.names[parent], "^%S+") or UNNAMED
		parts[name] = Tables.load(parent)
	end
	if kind == 5 then
		return Iso2022.korean(parts)
	elseif kind > 5 then
		return Iso2022.chinese(kind == 7, parts)
	end
	return Iso2022.japanese(kind - 1, parts)
end

const function charset(id: number): Charset
	const known = made[id]
		or if id <= #UNICODE then UNICODE[id].charset else plain(codec(id - #UNICODE))
	made[id] = known
	return known
end

const function parse(text: string, wide: boolean): (number?, number)
	-- Only ISO 10646 has names with a slash, and one or two more may end any name.
	local how = 0
	const upper = string.upper(text)
	const name = string.match(upper, "^(.-)//") or upper
	const rest = string.sub(upper, #name + 1)
	for word in string.gmatch(rest, "[^/,]+") do
		how = bit32.bor(
			how,
			if word == "TRANSLIT" then REPLACES elseif word == "IGNORE" then SKIPS else 0
		)
	end
	const bare = string.gsub(name, "/+$", "")
	if bare == "" then
		return if wide then PLAIN_UTF8 else PLAIN_ASCII, how
	end
	return number(bare), how
end

const function reset(mem: buffer, at: number)
	buffer.fill(mem, at + TURNED, 0, SIZE - TURNED)
	const from = charset(buffer.readu32(mem, at + FROM))
	const to = charset(buffer.readu32(mem, at + TO))
	buffer.writeu32(mem, at + UNREAD, if from.marked then 1 else 0)
	buffer.writeu32(mem, at + UNWRITTEN, if to.marked or to.codec.open then 1 else 0)
end

export function open(mem: buffer, at: number, to: string, from: string, wide: boolean): number
	const target, how = parse(to, wide)
	const source = parse(from, wide)
	if not target or not source then
		return Errno.EINVAL
	end
	buffer.writeu32(mem, at + FROM, source)
	buffer.writeu32(mem, at + TO, target)
	buffer.writeu32(mem, at + HOW, how)
	reset(mem, at)
	return 0
end

const function load(mem: buffer, at: number): Codec.State
	const state = table.create(WORDS, 0)
	for i = 1, WORDS do
		state[i] = buffer.readu32(mem, at + 4 * i - 4)
	end
	return state
end
const function save(mem: buffer, at: number, state: Codec.State)
	for i = 1, WORDS do
		buffer.writeu32(mem, at + 4 * i - 4, state[i])
	end
end

const function start(to: Charset, state: Codec.State, at: number): number
	return if to.codec.open then
			to.codec.open(state, scratch, at)
		else
			to.codec.write(MARK, state, scratch, at) :: number
end

const function spell(
	code: number,
	locale: string,
	to: Codec.Codec,
	state: Codec.State,
	at: number
): number?
	-- The first way to write a character of which the charset has every letter.
	const all = Spellings.of(locale)
	const before = table.clone(state)
	for _, choices in { all[code] or {}, all[0] or {} } do
		for _, word in choices do
			local now: number? = at
			for _, letter in word do
				now = if now then to.write(letter, state, scratch, now) else nil
			end
			if now then
				return now
			end
			table.move(before, 1, WORDS, 1, state)
		end
	end
	return nil
end

-- A conversion: what is read and written, both moved on by `convert`. `error` is 0 when all went well.
export type Work = { at: number, left: number, to: number, room: number, error: number }

export function finish(mem: buffer, at: number, work: Work, locale: string)
	-- Writes what the charsets still keep, and starts anew.
	const from = charset(buffer.readu32(mem, at + FROM)).codec
	const to = charset(buffer.readu32(mem, at + TO))
	const reading, writing = load(mem, at + READER), load(mem, at + WRITER)
	if work.to ~= 0 then
		local size = 0
		const held = if from.last then from.last(reading) else nil
		if (held or to.codec.open) and buffer.readu32(mem, at + UNWRITTEN) == 1 then
			size = start(to, writing, 0)
		end
		if held then
			const replaces = bit32.btest(buffer.readu32(mem, at + HOW), REPLACES)
			size = to.codec.write(held, writing, scratch, size)
				or (if replaces then spell(held, locale, to.codec, writing, size) else nil)
				or size
		end
		if to.codec.close then
			size = to.codec.close(writing, scratch, size)
		end
		if size > work.room then
			work.error = Errno.E2BIG
			return
		end
		buffer.copy(mem, work.to, scratch, 0, size)
		work.to += size
		work.room -= size
	end
	reset(mem, at)
end

export function convert(mem: buffer, at: number, work: Work, locale: string): number
	const source = charset(buffer.readu32(mem, at + FROM))
	const target = charset(buffer.readu32(mem, at + TO))
	const how = buffer.readu32(mem, at + HOW)
	const replaces, skips = bit32.btest(how, REPLACES), bit32.btest(how, SKIPS)
	local turned = buffer.readu32(mem, at + TURNED) == 1
	local unread = buffer.readu32(mem, at + UNREAD) == 1
	local unwritten = buffer.readu32(mem, at + UNWRITTEN) == 1
	const reading, writing = load(mem, at + READER), load(mem, at + WRITER)
	const before = table.create(2 * WORDS, 0)
	const from, to = if turned and source.turned then source.turned else source.codec, target.codec
	local read = from.read
	const write = to.write
	const both = from.plain and to.plain
	local s, left, out, room = work.at, work.left, work.to, work.room
	local changed, skipped, failure = 0, false, 0

	-- After a failure all that was read since the last character that went out is read again.
	local safe, emitted = s, true
	const function undo(why: number)
		table.move(before, WORDS + 1, 2 * WORDS, 1, writing)
		table.move(before, 1, WORDS, 1, reading)
		failure = why
		left += s - safe
		s = safe
	end
	const function put(size: number): boolean
		if size > room then
			undo(Errno.E2BIG)
			return false
		end
		buffer.copy(mem, out, scratch, 0, size)
		out += size
		room -= size
		return true
	end

	if unwritten and source.own then
		if put(start(target, writing, 0)) then
			unwritten = false
		end
	end
	while left > 0 and failure == 0 do
		if both and room > 0 then
			const byte = buffer.readu8(mem, s)
			if byte < 128 then
				buffer.writeu8(mem, out, byte)
				s += 1
				out += 1
				left -= 1
				room -= 1
				emitted = true
				continue
			end
		end
		if emitted then
			table.move(reading, 1, WORDS, 1, before)
			safe, emitted = s, false
		end
		table.move(writing, 1, WORDS, WORDS + 1, before)
		if unread and left >= source.unit then
			unread = false
			const unit = if source.unit == 2 then buffer.readu16(mem, s) else buffer.readu32(mem, s)
			if unit == MARK or unit == TURNED_MARK[source.unit] then
				turned = unit ~= MARK
				read = if turned and source.turned then source.turned.read else read
				s += source.unit
				left -= source.unit
				continue
			end
		end
		const took, first, second = read(mem, s, left, reading)
		if took == SHORT then
			failure = Errno.EINVAL
			break
		elseif took == BAD then
			if not skips then
				failure = Errno.EILSEQ
				break
			end
			skipped = true
			const size = math.min(first :: number, left)
			s += size
			left -= size
			continue
		end
		local size = 0
		for i = 1, 2 do
			const code = if i == 1 then first else second
			if not code then
				continue
			end
			const after = write(code, writing, scratch, size)
			if after then
				size = after
			elseif to.tags or code < TAGS or code > LAST_TAG then
				const spelt = if replaces then spell(code, locale, to, writing, size) else nil
				if spelt then
					size = spelt
					changed += 1
				elseif skips then
					skipped = true
				else
					undo(Errno.EILSEQ)
					break
				end
			end
		end
		if failure ~= 0 then
			break
		end
		if unwritten and size > 0 then
			-- The mark goes out along with the first character, or alone if only it fits.
			const mark = start(target, writing, size) - size
			if mark > room then
				undo(Errno.E2BIG)
				break
			end
			buffer.copy(mem, out, scratch, size, mark)
			out += mark
			room -= mark
			unwritten = false
		end
		if not put(size) then
			break
		end
		emitted = first ~= nil
		s += took
		left -= took
	end

	buffer.writeu32(mem, at + TURNED, if turned then 1 else 0)
	buffer.writeu32(mem, at + UNREAD, if unread then 1 else 0)
	buffer.writeu32(mem, at + UNWRITTEN, if unwritten then 1 else 0)
	save(mem, at + READER, reading)
	save(mem, at + WRITER, writing)
	work.at, work.left, work.to, work.room = s, left, out, room
	work.error = if failure == 0 and skipped then Errno.EILSEQ else failure
	return changed
end
