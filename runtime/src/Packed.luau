--!strict
-- Numbers as tools/zones/build.py and tools/locales/build.py pack them: base 45, the low digits
-- first, with 45 added to each digit that has more after it.
local DIGITS: { [number]: number } = {}
do
	local count = 0
	for byte = 33, 126 do
		if not string.find('"\\`{', string.char(byte), 1, true) then
			DIGITS[byte] = count
			count += 1
		end
	end
end

--- Reads the numbers in `text` from `from` on, one a call.
local function reader(text: string, from: number?): () -> number
	local at = (from or 1) - 1
	return function()
		local total, unit = 0, 1
		while true do
			at += 1
			local digit = DIGITS[string.byte(text, at)]
			total += digit % 45 * unit
			if digit < 45 then
				return total
			end
			unit *= 45
		end
	end
end

local function signed(n: number): number
	return if n % 2 == 0 then n / 2 else -(n + 1) / 2
end

return { reader = reader, signed = signed }
