--!strict
export function new(): ((text: string) -> (), () -> ())
	-- print() always ends the line, so hold partial writes until a newline arrives.
	local pending = ""
	const function write(text: string)
		pending ..= text
		while true do
			const newline = string.find(pending, "\n", 1, true)
			if not newline then
				break
			end
			print(string.sub(pending, 1, newline - 1))
			pending = string.sub(pending, newline + 1)
		end
	end

	const function flush()
		if pending ~= "" then
			print(pending)
			pending = ""
		end
	end

	return write, flush
end
