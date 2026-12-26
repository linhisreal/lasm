--!strict
-- What a reader says instead of how many bytes a character took.
export const BAD, SHORT = -1, -2

-- Up to four numbers that a charset keeps between characters. All are 0 at the start.
export type State = { number }

export type Codec = {
	-- How many bytes were read and up to two characters, or BAD with how many bytes to skip.
	read: (mem: buffer, at: number, left: number, state: State) -> (number, ...number?),
	-- Where the bytes of a character end, or nil if the charset has no such character.
	write: (code: number, state: State, to: buffer, at: number) -> number?,
	-- What is still kept when the text ends, or before anything is written.
	last: ((state: State) -> number?)?,
	close: ((state: State, to: buffer, at: number) -> number)?,
	open: ((state: State, to: buffer, at: number) -> number)?,
	-- Whether bytes under 128 are the same as in ASCII and never part of anything else.
	plain: boolean,
	-- Whether tags of languages are characters it lacks, where others drop them.
	tags: boolean?,
}

export function bytes(to: buffer, at: number, key: number): number
	-- The bytes of a number, the highest first.
	if key >= 0x1000000 then
		buffer.writeu8(to, at, key // 0x1000000)
		at += 1
	end
	if key >= 0x10000 then
		buffer.writeu8(to, at, key // 0x10000)
		at += 1
	end
	if key >= 0x100 then
		buffer.writeu8(to, at, key // 0x100)
		at += 1
	end
	buffer.writeu8(to, at, key)
	return at + 1
end
