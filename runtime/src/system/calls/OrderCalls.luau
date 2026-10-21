--!strict
local CallContext = require("./CallContext")
local Collate = require("../Collate")
local Errno = require("../Errno")
local Locales = require("../Locales")

-- The C library's own calls for `strcoll` and `strxfrm` in a named locale.
local COMPARE, TRANSFORM = 0xFFD, 0xFFC

local OrderCalls = {}

local function ofText(text: string): { number }
	local chars = {}
	local from = 1
	while from <= #text do
		local good, bad = utf8.len(text, from)
		local to = if good then #text else (bad :: number) - 1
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

local function ofWords(mem: buffer, at: number): { number }?
	local chars = {}
	while at + 4 <= buffer.len(mem) do
		local char = buffer.readu32(mem, at)
		if char == 0 then
			return chars
		end
		table.insert(chars, char)
		at += 4
	end
	return nil
end

local function writeKey(mem: buffer, at: number, key: string, shown: number, size: number)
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

function OrderCalls.new(context: CallContext.Context): CallContext.Calls
	local text = context.text
	local orders: Collate.Collate? = nil

	local function sorted(): Collate.Collate
		local made = orders or Collate.new()
		orders = made
		return made
	end

	local function characters(mem: buffer, at: number, size: number): { number }?
		if size ~= 1 then
			return ofWords(mem, at)
		end
		local bytes = text(mem, at)
		return if bytes then ofText(bytes) else nil
	end

	return {
		[COMPARE] = function(args, mem)
			local order = Locales.order(text(mem, args[1]) or "")
			local a = characters(mem, args[2], args[4])
			local b = characters(mem, args[3], args[4])
			if not order or not a or not b then
				return Errno.EFAULT
			end
			return sorted().compare(order, a, b, args[4] ~= 1)
		end,
		[TRANSFORM] = function(args, mem, store)
			local order = Locales.order(text(mem, args[1]) or "")
			local chars = characters(mem, args[2], args[5])
			if not order or not chars then
				return Errno.EFAULT
			end
			local to, room, size = args[3], args[4], args[5]
			local key = sorted().key(order, chars, size ~= 1)
			if room > 0 then
				local shown = math.min(#key, room - 1)
				store(to, (shown + 1) * size)
				writeKey(mem, to, key, shown, size)
			end
			return #key
		end,
	}
end

return OrderCalls
