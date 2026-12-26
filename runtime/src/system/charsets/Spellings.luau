--!strict
const Packed = require("@lasm/system/Packed")
const CharsetNames = require("@lasm/system/data/CharsetNames")

-- What to write for characters that a charset lacks, the best first. Entry 0 is for any other.
export type Spellings = { [number]: { { number } } }

const HANGUL, SYLLABLES = 0xAC00, 11172

const made: { [number]: Spellings } = {}
const places: { [string]: number } = {}

const function hangul(all: Spellings, take: () -> number)
	const letters = {}
	for i = 1, 68 do
		letters[i] = take()
	end
	for i = 0, SYLLABLES - 1 do
		const word = { letters[i // 588 + 1], letters[i // 28 % 21 + 20] }
		if i % 28 > 0 then
			word[3] = letters[i % 28 + 41]
		end
		all[HANGUL + i] = { word }
	end
end

const function load(id: number): Spellings
	const known = made[id]
	if known then
		return known
	end
	const take = Packed.reader(CharsetNames.spellings[id])
	const parent = take()
	const all: Spellings = if parent > 0 then table.clone(load(parent)) else {}
	local code, last = 0, 0
	for _ = 1, take() do
		code += take()
		const choices = {}
		for i = 1, take() do
			const word = {}
			for j = 1, take() do
				last += Packed.signed(take())
				word[j] = last
			end
			choices[i] = word
		end
		all[code] = if #choices > 0 then choices else nil
	end
	if take() == 1 then
		hangul(all, take)
	end
	made[id] = all
	return all
end

export function of(locale: string): Spellings
	if not next(places) then
		for id, names in CharsetNames.locales do
			for name in string.gmatch(names, "%S+") do
				places[name] = id
			end
		end
	end
	-- `de_DE.UTF-8` is `de_DE.utf8`, and a program may leave the charset out.
	const place, rest = string.match(locale, "^([^.@]*)%.?[^@]*(@?.*)$")
	return load(
		places[locale] or places[`{place}.utf8{rest}`] or places[`{place}{rest}`] or places.C
	)
end
