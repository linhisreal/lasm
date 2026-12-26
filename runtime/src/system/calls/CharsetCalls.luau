--!strict
const CallContext = require("./CallContext")
const Errno = require("@lasm/system/Errno")

-- The C library's own call for `iconv`.
const OWN, OPEN = 0xFF7, 0
const TWO_32 = 4294967296
const ROOM = 0x7FFFFFFF

export function new(context: CallContext.Context): CallContext.Calls
	const text = context.text
	const word = if context.abi.resultHigh then 8 else 4

	const function size(mem: buffer, at: number): number
		-- A program may say that there is room without end.
		const high = if word == 8 then buffer.readu32(mem, at + 4) else 0
		return if high ~= 0 then ROOM else math.min(buffer.readu32(mem, at), ROOM)
	end
	const function less(mem: buffer, at: number, by: number)
		const low = buffer.readu32(mem, at)
		buffer.writeu32(mem, at, (low - by) % TWO_32)
		if low < by then
			buffer.writeu32(mem, at + 4, buffer.readu32(mem, at + 4) - 1)
		end
	end

	const function load()
		-- Few of the programs that make a rare call convert text, and its tables are large.
		return require("@lasm/system/charsets/Charsets")
	end
	local loaded: typeof(load())? = nil

	return {
		[OWN] = function(args, mem, store)
			const outside = context.options.outside
			const Charsets: typeof(load()) = loaded or outside(load)
			loaded = Charsets
			const at = store(args[2], Charsets.SIZE)
			if args[1] == OPEN then
				const to, from = text(mem, args[3]), text(mem, args[4])
				if not to or not from then
					return Errno.EFAULT
				end
				return outside(function()
					return Charsets.open(mem, at, to, from, args[5] ~= 0)
				end)
			end
			const all = args[3]
			const function given(i: number): number
				return buffer.readu32(mem, all + word * i)
			end
			const from, left, to, room = given(0), given(1), given(2), given(3)
			const locale = text(mem, given(4)) or "C"
			const out = if to ~= 0 then buffer.readu32(mem, store(to, word)) else 0
			const work = { at = 0, left = 0, to = out, room = 0, error = 0 }
			if out ~= 0 then
				work.room = math.min(size(mem, store(room, word)), buffer.len(mem) - out)
				if work.room > 0 then
					store(out, 1)
				end
			end
			const space = work.room
			local changed = 0
			if from == 0 or buffer.readu32(mem, from) == 0 then
				Charsets.finish(mem, at, work, locale)
			else
				work.at = buffer.readu32(mem, store(from, word))
				work.left = size(mem, store(left, word))
				if work.at + work.left > buffer.len(mem) then
					return Errno.EFAULT
				end
				const before = work.left
				changed = Charsets.convert(mem, at, work, locale)
				buffer.writeu32(mem, from, work.at)
				less(mem, left, before - work.left)
			end
			if out ~= 0 then
				buffer.writeu32(mem, to, work.to)
				less(mem, room, space - work.room)
			end
			return if work.error ~= 0 then work.error else changed
		end,
	}
end
