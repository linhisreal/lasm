--!strict
const ArmState = require("./ArmState")
const Sign = require("./Sign")

const ONES = 0xFFFFFFFF
const SP = 31

type Step = ArmState.Step

const extract = bit32.extract
const band = bit32.band

const function name(n: number): string
	return if n == SP then "sp" else "x" .. n
end

const function access(r: { number }, code: number): (() -> ())?
	if extract(code, 27) == 0 or extract(code, 25) == 1 then
		return nil
	end
	const n, m = extract(code, 5, 5), extract(code, 16, 5)
	const group, size = extract(code, 28, 2), extract(code, 30, 2)
	const vector, low = extract(code, 26), extract(code, 10, 2)
	if band(code, 0xFB200C00) == 0x19000400 then
		-- `cpy` and `set`, which touch nothing once no bytes are left.
		const to = extract(code, 0, 5)
		const from = if extract(code, 22, 2) == 3 then nil else m
		return function()
			if r[2 * n] ~= 0 then
				Sign.address(r[2 * to], r[2 * to + 1], 0, 0, 0, name(to))
				if from then
					Sign.address(r[2 * from], r[2 * from + 1], 0, 0, 0, name(from))
				end
			end
		end
	elseif group == 1 and extract(code, 24) == 0 then
		return nil
	elseif group == 3 then
		const across = extract(code, 24) == 0 and extract(code, 21) == 1
		const prefetch = vector == 0 and size == 3 and extract(code, 22, 2) == 2
		if prefetch and (not across or low == 2) then
			return nil
		elseif across and low == 2 then
			const option = extract(code, 13, 3)
			const scale = if vector == 1 and extract(code, 23) == 1 then 4 else size
			const by = if extract(code, 12) == 1 then scale else 0
			const index = if m == 31 then ArmState.ZERO else 2 * m
			return function()
				const lo = r[index]
				const hi = if option % 4 == 3 then
						r[index + 1]
					elseif option == 6 and lo >= 0x80000000 then
						ONES
					else
						0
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

const function stacks(code: number): boolean
	if extract(code, 0, 5) ~= SP or extract(code, 31) == 0 then
		return false
	elseif band(code, 0x5F800000) == 0x11000000 then
		return extract(code, 29) == 0 and extract(code, 5, 5) ~= SP
	elseif band(code, 0x1F800000) == 0x12000000 then
		return extract(code, 29, 2) ~= 3
	end
	return band(code, 0x3FE00000) == 0x0B200000
end

export function new(
	r: { number },
	decode: (code: number, pc: number) -> Step?
): (code: number, pc: number) -> Step?
	return function(code, pc)
		const step = decode(code, pc)
		if not step then
			return nil
		end
		const run = step
		local check = access(r, code)
		if band(code, 0xFF9FFC1F) == 0xD61F0000 then
			const n = extract(code, 5, 5)
			function check()
				Sign.address(r[2 * n], r[2 * n + 1], 0, 0, 0, name(n))
			end
		elseif band(code, 0xFFFFFFE0) == 0xD50B7420 then
			const n = extract(code, 0, 5)
			function check()
				Sign.address(r[2 * n], r[2 * n + 1], 0, 0, 0, name(n))
			end
		elseif stacks(code) then
			return function()
				const to = run()
				Sign.address(r[62], r[63], 0, 0, 0, "sp")
				return to
			end
		end
		if not check then
			return run
		end
		const first = check
		return function()
			first()
			return run()
		end
	end
end
