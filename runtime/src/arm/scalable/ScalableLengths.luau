--!strict
const ArmState = require("@lasm/arm/ArmState")

const VECTORS = ArmState.VECTORS
export const PREDICATES = 270
export const FFR = 286
export const SVCR = 287
export const TPIDR2 = 288
-- `tpidr_el0`, which programs without SVE have too.
export const TPIDR = 290
export const PART = 256
export const COPY = 220

export function clearing(r: { [number]: number }, size: number): (n: number) -> ()
	return function(n)
		for part = 1, size // 16 - 1 do
			const at = VECTORS + 4 * n + part * PART
			r[at], r[at + 1], r[at + 2], r[at + 3] = 0, 0, 0, 0
		end
	end
end

export function shorten(r: { [number]: number }, size: number)
	for part = 1, size // 16 - 1 do
		for at = VECTORS + part * PART, VECTORS + part * PART + 127 do
			r[at] = 0
		end
	end
	for w = 0, size * 8 - 1, PART do
		for at = PREDICATES, FFR do
			r[at + w] = 0
		end
	end
end

export function clear(r: { [number]: number }, size: number)
	for at = VECTORS, VECTORS + 127 do
		r[at] = 0
	end
	shorten(r, size)
	-- Every exception counts as raised.
	r[ArmState.FPSR] = 0x0800003F
end

export function lengths(r: { [number]: number }, longest: number)
	const held = { normal = longest, streaming = longest, longest = longest }

	function held.set(streaming: boolean, size: number)
		-- A new length clears what it leaves undefined, and SME's turns `za` off.
		if streaming and size ~= held.streaming then
			held.streaming = size
			r[SVCR] = 0
		elseif not streaming and size ~= held.normal then
			held.normal = size
			shorten(r, longest)
		end
	end

	return held
end

export type Lengths = typeof(lengths({}, 16))
