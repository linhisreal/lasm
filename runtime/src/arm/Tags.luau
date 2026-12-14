--!strict
const TWO_32 = 4294967296
const GRANULE = 16
const PLAIN = 0

export type Tags = {
	check: (base: number, offset: number, high: number, size: number) -> (),
	-- 1 if `check` would go on and 0 if it would stop the program.
	matches: (base: number, offset: number, high: number, size: number) -> number,
	-- Linux checks tags in its synchronous mode only, and whatever `tco` says.
	reaches: (addr: number, high: number, size: number) -> boolean,
	get: (addr: number) -> number,
	set: (addr: number, tag: number, bytes: number) -> (),
	pick: (mask: number) -> number,
	step: (tag: number, by: number) -> number,
	masked: () -> number,
	mask: (off: number) -> (),
	map: (addr: number, size: number, tagged: boolean, fresh: boolean) -> (),
	-- Bit 0 allows tagged addresses, 1-2 turn checks on, 3-18 are the tags `irg` may pick.
	control: (word: number?) -> number,
	-- The same for a new process, which has its own checks of addresses.
	fork: (at: Check, atStore: Check) -> Tags,
}

type Check = (base: number, offset: number, size: number) -> number
type State = { tags: buffer, word: number, off: number, start: number, noise: number }

export function new(size: number, at: Check, atStore: Check, from: State?): Tags
	const tags = buffer.create(math.ceil(size / GRANULE))
	local word, off, left = 0, 0, 0xFFFF
	local start, noise = 0, 0xACE1
	local checks = false

	const function choose(value: number)
		word = value
		left = bit32.bxor(bit32.extract(value, 3, 16), 0xFFFF)
		checks = off == 0 and bit32.extract(word, 1, 2) ~= 0
	end

	if from then
		buffer.copy(tags, 0, from.tags)
		off, start, noise = from.off, from.start, from.noise
		choose(from.word)
	end

	const function step(tag: number, by: number): number
		if left == 0xFFFF then
			return 0
		end

		const function skip()
			while bit32.btest(left, bit32.lshift(1, tag)) do
				tag = (tag + 1) % 16
			end
		end

		if by == 0 then
			skip()
		end
		for _ = 1, by do
			tag = (tag + 1) % 16
			skip()
		end
		return tag
	end

	const function mismatch(addr: number, tag: number, bytes: number): number?
		for k = addr // GRANULE, (addr + bytes - 1) // GRANULE do
			const held = buffer.readu8(tags, k)
			if held ~= tag and held ~= PLAIN then
				return held
			end
		end
		return nil
	end

	const function tested(
		base: number,
		offset: number,
		high: number,
		bytes: number
	): (number, number, number?)
		const addr = (base + offset) % TWO_32
		const tag = GRANULE + bit32.extract(high, 24, 4)
		if not checks or bytes == 0 or addr + bytes > size then
			return addr, tag, nil
		end
		return addr, tag, mismatch(addr, tag, bytes)
	end

	return {
		matches = function(base, offset, high, bytes)
			const _, _, held = tested(base, offset, high, bytes)
			return if held then 0 else 1
		end,
		check = function(base, offset, high, bytes)
			const addr, tag, held = tested(base, offset, high, bytes)
			if held then
				error(
					string.format(
						"lasm: the pointer to 0x%08x has tag %d, but the memory there has tag %d",
						addr,
						tag - GRANULE,
						held - GRANULE
					),
					0
				)
			end
		end,
		reaches = function(addr, high, bytes)
			if high % 0x1000000 ~= 0 or high ~= 0 and word % 2 == 0 then
				return false
			elseif bit32.extract(word, 1, 2) ~= 1 or bytes == 0 or addr + bytes > size then
				return true
			end
			return mismatch(addr, GRANULE + bit32.extract(high, 24, 4), bytes) == nil
		end,
		get = function(addr)
			const held = buffer.readu8(tags, at(addr, 0, 1) // GRANULE)
			return if held == PLAIN then 0 else held - GRANULE
		end,
		set = function(addr, tag, bytes)
			if bytes == 0 then
				return
			elseif addr % GRANULE ~= 0 or bytes % GRANULE ~= 0 then
				error(string.format("lasm: storing a tag at 0x%08x, not 16-byte aligned", addr), 0)
			end
			const first = atStore(addr, 0, bytes) // GRANULE
			for k = first, first + bytes // GRANULE - 1 do
				if buffer.readu8(tags, k) ~= PLAIN then
					buffer.writeu8(tags, k, GRANULE + tag)
				end
			end
		end,
		pick = function(mask)
			local by = 0
			for bit = 0, 3 do
				const top = bit32.extract(
					bit32.bxor(
						noise,
						bit32.rshift(noise, 2),
						bit32.rshift(noise, 3),
						bit32.rshift(noise, 5)
					),
					0
				)
				noise = noise // 2 + top * 0x8000
				by += top * 2 ^ bit
			end
			const before = left
			left = bit32.bor(left, mask % 0x10000)
			start = step(start, by)
			left = before
			return start
		end,
		step = step,
		masked = function()
			return off
		end,
		mask = function(value)
			off = value % 2
			checks = off == 0 and bit32.extract(word, 1, 2) ~= 0
		end,
		map = function(addr, bytes, tagged, fresh)
			for k = addr // GRANULE, math.ceil((addr + bytes) / GRANULE) - 1 do
				if fresh or buffer.readu8(tags, k) == PLAIN then
					buffer.writeu8(tags, k, if tagged then GRANULE else PLAIN)
				end
			end
		end,
		control = function(value)
			if value then
				choose(value)
			end
			return word
		end,
		fork = function(theirs, theirStores)
			return new(size, theirs, theirStores, {
				tags = tags,
				word = word,
				off = off,
				start = start,
				noise = noise
			})
		end,
	}
end
