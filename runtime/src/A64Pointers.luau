--!strict
-- The check of an address's upper bits that programs with signed pointers make, one instruction at
-- a time.
local ArmState = require("./ArmState")
local Sign = require("./Sign")

local ONES = 0xFFFFFFFF
local SP = 31

type Step = ArmState.Step

local extract = bit32.extract

local A64Pointers = {}

local function name(n: number): string
	return if n == SP then "sp" else "x" .. n
end

-- Checks the address a load or store makes with its base register; nil if it has none to check.
local function access(r: { number }, code: number): (() -> ())?
	if extract(code, 27) == 0 or extract(code, 25) == 1 then
		return nil
	end
	local n, m = extract(code, 5, 5), extract(code, 16, 5)
	local group, size = extract(code, 28, 2), extract(code, 30, 2)
	local vector, low = extract(code, 26), extract(code, 10, 2)
	if bit32.band(code, 0xFB200C00) == 0x19000400 then
		-- `cpy` and `set`, which touch nothing once no bytes are left.
		local to = extract(code, 0, 5)
		local from = if extract(code, 22, 2) == 3 then nil else m
		return function()
			if r[2 * n] ~= 0 then
				Sign.address(r[2 * to], r[2 * to + 1], 0, 0, 0, name(to))
				if from then
					Sign.address(r[2 * from], r[2 * from + 1], 0, 0, 0, name(from))
				end
			end
		end
	elseif group == 1 and extract(code, 24) == 0 then
		-- A literal.
		return nil
	elseif group == 3 then
		local across = extract(code, 24) == 0 and extract(code, 21) == 1
		local prefetch = vector == 0 and size == 3 and extract(code, 22, 2) == 2
		if prefetch and (not across or low == 2) then
			return nil
		elseif across and low == 2 then
			local option = extract(code, 13, 3)
			local scale = if vector == 1 and extract(code, 23) == 1 then 4 else size
			local by = if extract(code, 12) == 1 then scale else 0
			local index = if m == 31 then ArmState.ZERO else 2 * m
			return function()
				local lo = r[index]
				local hi = if option % 4 == 3
					then r[index + 1]
					elseif option == 6 and lo >= 0x80000000 then ONES
					else 0
				Sign.address(r[2 * n], r[2 * n + 1], lo, hi, by, name(n))
			end
		elseif across and low % 2 == 1 then
			-- `ldraa` checks a signature itself.
			return nil
		end
	end
	return function()
		Sign.address(r[2 * n], r[2 * n + 1], 0, 0, 0, name(n))
	end
end

-- Whether an instruction puts another register in `sp`.
local function stacks(code: number): boolean
	if extract(code, 0, 5) ~= SP or extract(code, 31) == 0 then
		return false
	elseif bit32.band(code, 0x5F800000) == 0x11000000 then
		return extract(code, 29) == 0 and extract(code, 5, 5) ~= SP
	elseif bit32.band(code, 0x1F800000) == 0x12000000 then
		return extract(code, 29, 2) ~= 3
	end
	return bit32.band(code, 0x3FE00000) == 0x0B200000
end

--- `decode` with the checks in front of its steps.
function A64Pointers.new(
	r: { number },
	decode: (code: number, pc: number) -> Step?
): (code: number, pc: number) -> Step?
	return function(code, pc)
		local step = decode(code, pc)
		if not step then
			return nil
		end
		local run = step
		local check = access(r, code)
		if bit32.band(code, 0xFF9FFC1F) == 0xD61F0000 then
			local n = extract(code, 5, 5)
			function check()
				Sign.address(r[2 * n], r[2 * n + 1], 0, 0, 0, name(n))
			end
		elseif bit32.band(code, 0xFFFFFFE0) == 0xD50B7420 then
			local n = extract(code, 0, 5)
			function check()
				Sign.address(r[2 * n], r[2 * n + 1], 0, 0, 0, name(n))
			end
		elseif stacks(code) then
			return function()
				local to = run()
				Sign.address(r[62], r[63], 0, 0, 0, "sp")
				return to
			end
		end
		if not check then
			return run
		end
		local first = check
		return function()
			first()
			return run()
		end
	end
end

return A64Pointers
