--!strict
export function new(say: (line: string) -> ()): ((text: string) -> (), () -> ())
	-- `say` always ends the line, as print() does, so hold partial writes until a newline arrives.
	local pending = ""
	const function write(text: string)
		pending ..= text
		while true do
			const newline = string.find(pending, "\n", 1, true)
			if not newline then
				break
			end
			say(string.sub(pending, 1, newline - 1))
			pending = string.sub(pending, newline + 1)
		end
	end

	const function flush()
		if pending ~= "" then
			say(pending)
			pending = ""
		end
	end

	return write, flush
end
