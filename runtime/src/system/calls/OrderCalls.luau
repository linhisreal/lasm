--!strict
const CallContext = require("./CallContext")
const Collate = require("@lasm/system/Collate")
const Errno = require("@lasm/system/Errno")
const Locales = require("@lasm/system/Locales")

-- The C library's own calls for `strcoll` and `strxfrm` in a named locale.
const COMPARE, TRANSFORM = 0xFFD, 0xFFC

const function ofText(text: string): { number }
	const chars = {}
	local from = 1
	while from <= #text do
		const good, bad = utf8.len(text, from)
		const to = if good then #text else (bad :: number) - 1
		for _, char in utf8.codes(string.sub(text, from, to)) do
			table.insert(chars, char)
		end
		if to < #text then
			-- A byte that is no character sorts as one that no locale has.
			table.insert(chars, 0xD800 + string.byte(text, to + 1))
		end
		from = to + 2
	end
	return chars
end

const function ofWords(mem: buffer, at: number): { number }?
	const chars = {}
	while at + 4 <= buffer.len(mem) do
		const char = buffer.readu32(mem, at)
		if char == 0 then
			return chars
		end
		table.insert(chars, char)
		at += 4
	end
	return nil
end

const function writeKey(mem: buffer, at: number, key: string, shown: number, size: number)
	if size == 1 then
		buffer.writestring(mem, at, key, shown)
		buffer.writeu8(mem, at + shown, 0)
		return
	end
	for i = 1, shown do
		buffer.writeu32(mem, at + 4 * i - 4, (string.byte(key, i)))
	end
	buffer.writeu32(mem, at + 4 * shown, 0)
end

export function new(context: CallContext.Context): CallContext.Calls
	const text = context.text
	const outside = context.options.outside
	local orders: Collate.Collate? = nil
	const known: { [string]: number } = {}

	const function named(name: string): number?
		const order: number? = known[name] or outside(function()
			return Locales.order(name)
		end)
		if order then
			known[name] = order
		end
		return order
	end

	const function sorted(): Collate.Collate
		const made = orders or Collate.new(outside)
		orders = made
		return made
	end

	const function characters(mem: buffer, at: number, size: number): { number }?
		if size ~= 1 then
			return ofWords(mem, at)
		end
		const bytes = text(mem, at)
		return if bytes then ofText(bytes) else nil
	end

	return {
		[COMPARE] = function(args, mem)
			const order = named(text(mem, args[1]) or "")
			const a = characters(mem, args[2], args[4])
			const b = characters(mem, args[3], args[4])
			if not order or not a or not b then
				return Errno.EFAULT
			end
			return sorted().compare(order, a, b, args[4] ~= 1)
		end,
		[TRANSFORM] = function(args, mem, store)
			const order = named(text(mem, args[1]) or "")
			const chars = characters(mem, args[2], args[5])
			if not order or not chars then
				return Errno.EFAULT
			end
			const to, room, size = args[3], args[4], args[5]
			const key = sorted().key(order, chars, size ~= 1)
			if room > 0 then
				const shown = math.min(#key, room - 1)
				store(to, (shown + 1) * size)
				writeKey(mem, to, key, shown, size)
			end
			return #key
		end,
	}
end
