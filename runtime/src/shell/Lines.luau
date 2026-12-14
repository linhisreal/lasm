--!strict
const Place = require("./Place")

-- What reads a file line by line.
export type Lines = {
	-- The next line without its end, and whether it had one.
	next: () -> (string?, boolean),
	-- Whether there are no more.
	over: () -> boolean,
	-- The error that stopped it.
	bad: number?,
}

export function new(at: Place.Place, fd: number, wait: () -> (), mark: string?): Lines
	-- `wait` is called before each read, since that may take a while.
	const stop = mark or "\n"
	const self = { bad = nil } :: Lines
	local held, from, ended = "", 1, false

	const function more()
		-- A line in many pieces is put together once.
		const parts = { string.sub(held, from) }
		from = 1
		repeat
			wait()
			const size, text = at.read(fd)
			if size <= 0 then
				ended = true
				self.bad = if size < 0 then size else nil
				break
			end
			table.insert(parts, text)
		until string.find(text, stop, 1, true)
		held = table.concat(parts)
	end

	function self.next(): (string?, boolean)
		local place = string.find(held, stop, from, true)
		if not place and not ended then
			more()
			place = string.find(held, stop, from, true)
		end
		if place then
			const line = string.sub(held, from, place - 1)
			from = place + 1
			return line, true
		elseif from > #held then
			return nil, false
		end
		const line = string.sub(held, from)
		from = #held + 1
		return line, false
	end

	function self.over()
		if from > #held and not ended then
			more()
		end
		return from > #held
	end

	return self
end
