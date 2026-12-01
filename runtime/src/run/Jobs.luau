--!strict
-- A stretch of a thread's code for another Luau VM to run, on a copy of the memory.
export type Job = {
	pc: number,
	-- The slots, as doubles.
	regs: buffer,
	memory: buffer,
	-- What the program's clock says, and how long the worker may take.
	elapsed: number,
	seconds: number,
}

-- `seconds` is how long it took, and `changes` holds an address, a word and the mask of its bytes that changed for each such word.
export type Done = { pc: number, regs: buffer, turns: number, seconds: number, changes: buffer }

-- `count` is how many can run at once, `run` gives `slot` a job and calls `done` with what came of
-- it, or with nil if the job failed.
export type Workers = {
	count: number,
	seconds: number?,
	run: (slot: number, job: Job, done: (result: Done?) -> ()) -> (),
}

local PAGE = 4096
local ENTRY = 12
local ALL = 0xFFFFFFFF

local Jobs = {}

function Jobs.pack(regs: { [number]: number }): buffer
	local count = #regs + 1
	local packed = buffer.create(8 * count)
	for slot = 0, count - 1 do
		buffer.writef64(packed, 8 * slot, regs[slot])
	end
	return packed
end

function Jobs.unpack(packed: buffer, regs: { [number]: number })
	for slot = 0, buffer.len(packed) // 8 - 1 do
		regs[slot] = buffer.readf64(packed, 8 * slot)
	end
end

function Jobs.compare(before: buffer, after: buffer): buffer
	local size = buffer.len(after)
	local changes, used = buffer.create(256 * ENTRY), 0
	for page = 0, size - 1, PAGE do
		local length = math.min(PAGE, size - page)
		if buffer.readstring(before, page, length) == buffer.readstring(after, page, length) then
			continue
		end
		if used + PAGE // 4 * ENTRY > buffer.len(changes) then
			local more = buffer.create(2 * buffer.len(changes) + PAGE // 4 * ENTRY)
			buffer.copy(more, 0, changes, 0, used)
			changes = more
		end
		for at = page, page + length - 4, 4 do
			local word = buffer.readu32(after, at)
			local differ = bit32.bxor(word, buffer.readu32(before, at))
			if differ ~= 0 then
				local mask = 0
				for shift = 0, 24, 8 do
					if bit32.extract(differ, shift, 8) ~= 0 then
						mask += bit32.lshift(0xFF, shift)
					end
				end
				buffer.writeu32(changes, used, at)
				buffer.writeu32(changes, used + 4, word)
				buffer.writeu32(changes, used + 8, mask)
				used += ENTRY
			end
		end
	end
	local exact = buffer.create(used)
	buffer.copy(exact, 0, changes, 0, used)
	return exact
end

function Jobs.apply(changes: buffer, mem: buffer)
	for at = 0, buffer.len(changes) - ENTRY, ENTRY do
		local addr = buffer.readu32(changes, at)
		local word, mask = buffer.readu32(changes, at + 4), buffer.readu32(changes, at + 8)
		if mask ~= ALL then
			-- The other bytes may have been changed by another thread meanwhile.
			local kept = bit32.band(buffer.readu32(mem, addr), bit32.bnot(mask))
			word = bit32.bor(bit32.band(word, mask), kept)
		end
		buffer.writeu32(mem, addr, word)
	end
end

return Jobs
