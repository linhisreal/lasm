--!strict
const Packed = require("@lasm/system/Packed")

export type Stretch = { at: number, code: number, count: number }

-- A key is the bytes of a character as one number, the first byte highest.
export type Table = {
	kind: number,
	parents: { number },
	decode: { [number]: number },
	encode: { [number]: number },
	-- Keys that mean two characters, and the key of a pair by its first and then its second.
	doubles: { [number]: { number } },
	pairs: { [number]: { [number]: number } },
	-- Composed characters by their base and then their mark.
	marks: { [number]: { [number]: number } },
	-- Bytes whose character may still get a mark, and characters that may start a pair.
	holds: { [number]: true },
	waits: { [number]: true },
	-- Keys that more bytes follow, and wrong ones of which two bytes are skipped.
	leads: { [number]: true },
	skips: { [number]: true },
	-- Characters of four bytes in the order of these: where a stretch starts, its first and its size.
	far: { Stretch },
	-- What other tables repeat.
	flat: { number },
}

const GAP, UP, AGAIN = 0, 1, 2

const made: { [number]: Table } = {}

const function row(id: number): string
	const first = require("@lasm/system/data/CharsetsA")
	return first[id] or require("@lasm/system/data/CharsetsB")[id - #first]
end

const function ranges(take: () -> number, scale: number?): { [number]: true }
	const all: { [number]: true } = {}
	local at = 0
	for _ = 1, take() do
		at += take()
		for _ = 1, take() do
			all[at * (scale or 1)] = true
			at += 1
		end
	end
	return all
end

const function put(all: { [number]: { [number]: number } }, a: number, b: number, value: number)
	const under = all[a] or {}
	under[b] = value
	all[a] = under
end

const function unpack(id: number, load: (id: number) -> Table): Table
	const take = Packed.reader(row(id))
	const kind = take()
	const history: { number } = {}
	const parents = {}
	for i = 1, take() do
		parents[i] = take()
		const parent = load(parents[i]).flat
		table.move(parent, 1, #parent, #history + 1, history)
	end
	const own = #history
	const decode: { [number]: number } = {}
	const encode: { [number]: number } = {}
	const leads: { [number]: true } = {}

	const function fill(count: number)
		-- The packing is that of tools/charsets/build.py.
		const last = #history + count
		local before = 0
		while #history < last do
			const word = take()
			const how, size = word % 4, word // 4
			const at = #history
			if how == GAP then
				for i = at + 1, at + size do
					history[i] = 0
				end
				continue
			elseif how == UP then
				const from = before + Packed.signed(take())
				for i = 1, size do
					history[at + i] = from + i - 1
				end
			elseif how == AGAIN then
				const back = take()
				for i = at + 1, at + size do
					history[i] = history[i - back]
				end
			else
				for i = at + 1, at + size do
					before += Packed.signed(take())
					history[i] = before
				end
			end
			const now = history[#history]
			before = if now ~= 0 then now else before
		end
	end

	for _ = 1, take() do
		const size, prefix = take(), take()
		const a, b, c, d = take(), take(), take(), take()
		local at = #history
		const pair = size > 0 or b > 0
		fill((b - a + 1) * (d - c + 1))
		if size > 0 then
			leads[prefix] = true
			leads[prefix // 256] = true
		end
		for first = a, b do
			const above = (prefix * 256 + first) * 256
			for second = c, d do
				at += 1
				const code = history[at]
				if code ~= 0 or not pair and second == 0 then
					const key = if pair then above + second else second
					decode[key] = code
					encode[code] = encode[code] or key
					if pair then
						leads[above // 256] = true
					end
				end
			end
		end
	end

	const doubles: { [number]: { number } } = {}
	const pairs: { [number]: { [number]: number } } = {}
	for _ = 1, take() do
		const key, first, second = take(), take(), take()
		doubles[key] = { first, second }
		put(pairs, first, second, key)
	end
	local code = 0
	for _ = 1, take() do
		code += take()
		const key, count = take(), take()
		for i = 0, count - 1 do
			encode[code + i] = if key == 0 then nil else key + i
		end
	end
	const marks: { [number]: { [number]: number } } = {}
	for _ = 1, take() do
		put(marks, take(), take(), take())
	end
	const holds, waits = ranges(take), ranges(take)
	for lead in ranges(take) do
		leads[lead] = true
	end
	const skips = ranges(take)
	const far = {}
	local at = 0
	for _ = 1, take() do
		at += take()
		const from, count = take(), take()
		table.insert(far, { at = at, code = from, count = count })
		at += count
	end
	return {
		kind = kind,
		parents = parents,
		decode = decode,
		encode = encode,
		doubles = doubles,
		pairs = pairs,
		marks = marks,
		holds = holds,
		waits = waits,
		leads = leads,
		skips = skips,
		far = far,
		flat = table.move(history, own + 1, #history, 1, {}),
	}
end

export function load(id: number): Table
	const known = made[id] or unpack(id, load)
	made[id] = known
	return known
end
