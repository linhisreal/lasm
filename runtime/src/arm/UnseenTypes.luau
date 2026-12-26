--!strict
type Block = () -> (number?, number?)
export type Rewrites = {
	odd: { number },
	code: { [number]: { number } },
}
-- What a new process needs to know of its parent's code, whose bytes it has a copy of.
export type Copy = { base: number, past: number, by: number, aside: boolean }
export type State = {
	writable: { [number]: boolean },
	retired: { number },
	copy: Copy?,
}
export type Unseen = {
	-- Nil if there is no code there; `from` is the block that jumped.
	block: (pc: number, from: number) -> Block?,
	at: () -> number?,
	-- The instruction itself, where `at` has the entry before it.
	exact: () -> number?,
	-- An error came out of it.
	halt: () -> (),
	protect: (addr: number, size: number, write: boolean) -> (),
	copied: (by: number, base: number, size: number) -> (),
	changed: (addr: number, size: number) -> (),
	-- Whether a store to the program's code is allowed; retires the blocks it changes.
	store: (addr: number, size: number) -> boolean,
	state: () -> State,
	adopt: (state: State) -> (),
	-- Goes on in the copy of another, or in none.
	resume: (copy: Copy?) -> (),
}

return {}
