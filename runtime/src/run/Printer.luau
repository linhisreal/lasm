--!strict
local Printer = {}

function Printer.new(): ((text: string) -> (), () -> ())
	-- print() always ends the line, so hold partial writes until a newline arrives.
	local pending = ""
	local function write(text: string)
		pending ..= text
		while true do
			local newline = string.find(pending, "\n", 1, true)
			if not newline then
				break
			end
			print(string.sub(pending, 1, newline - 1))
			pending = string.sub(pending, newline + 1)
		end
	end

	local function flush()
		if pending ~= "" then
			print(pending)
			pending = ""
		end
	end

	return write, flush
end

return Printer
