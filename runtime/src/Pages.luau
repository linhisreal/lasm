--!strict
-- The memory between a program's data and its stack, as `brk`, `mmap` and their kind hand it out.

local Rights = require("./Rights")

local PAGE = 4096
local ENOMEM, EFAULT, EEXIST, EINVAL = 12, 14, 17, 22
local MAP_FIXED, MAP_FIXED_NOREPLACE = 0x10, 0x100000
-- MREMAP_MAYMOVE, MREMAP_FIXED and MREMAP_DONTUNMAP.
local MAYMOVE, FIXED, KEEP = 1, 2, 4
-- What is left for the stack to grow into.
local STACK = 0x10000

export type Pages = {
	-- Moves the end of the heap, and gives where it is now.
	brk: (addr: number) -> number,
	-- `right` limits what the new pages allow.
	map: (addr: number, size: number, flags: number, right: Rights.Right?) -> number,
	unmap: (addr: number, size: number) -> number,
	-- `to` is the new address, if the flags ask for one.
	remap: (addr: number, old: number, size: number, flags: number, to: number) -> number,
}

local function failed(errno: number): number
	return 4294967296 - errno
end

local function up(size: number): number
	return math.ceil(size / PAGE) * PAGE
end

local Pages = {}

--- `free` is where the program's own data ends, and `stack` gives how low its stack is.
--- `rights` is told what the pages allow.
function Pages.new(mem: buffer, free: number, stack: () -> number, rights: Rights.Rights?): Pages
	local first = up(free)
	local heap = first
	-- By page number, what `map` handed out.
	local taken: { [number]: true } = {}

	local function last(): number
		return math.min(stack(), buffer.len(mem)) - STACK
	end

	local function empty(addr: number, size: number): boolean
		if addr < up(heap) or addr + size > last() then
			return false
		end
		for page = addr // PAGE, (addr + size - 1) // PAGE do
			if taken[page] then
				return false
			end
		end
		return true
	end

	local function allow(addr: number, size: number, right: Rights.Right?)
		if rights then
			rights.set(addr, size, right)
		end
	end

	local function take(addr: number, size: number, right: Rights.Right?)
		allow(addr, size, right)
		buffer.fill(mem, addr, 0, size)
		for page = addr // PAGE, (addr + size - 1) // PAGE do
			taken[page] = true
		end
	end

	local function give(addr: number, size: number)
		allow(addr, size, "gone")
		for page = addr // PAGE, (addr + size - 1) // PAGE do
			taken[page] = nil
		end
	end

	-- The upper half first, so the heap can grow.
	local function find(size: number): number?
		local from = up(heap)
		local middle = up((from + last()) / 2)
		for _, start in { middle, from } do
			local run = start
			local past = last()
			local addr = start
			while addr < past do
				if taken[addr // PAGE] then
					run = addr + PAGE
				end
				addr += PAGE
				if addr - run >= size and addr <= past then
					return run
				end
			end
		end
		return nil
	end

	local pages = {} :: Pages

	function pages.brk(addr)
		if addr < first or addr == heap then
			return heap
		end
		local old, new = up(heap), up(addr)
		if new > old then
			if not empty(old, new - old) then
				return heap
			end
			allow(old, new - old, nil)
			buffer.fill(mem, old, 0, new - old)
		elseif new < old then
			allow(new, old - new, "gone")
		end
		heap = addr
		return heap
	end

	function pages.map(addr, size, flags, right)
		size = up(size)
		if size == 0 then
			return failed(EINVAL)
		end
		local fixed = bit32.btest(flags, MAP_FIXED)
		local new = bit32.btest(flags, MAP_FIXED_NOREPLACE)
		if fixed or new then
			if addr % PAGE ~= 0 then
				return failed(EINVAL)
			elseif addr < up(heap) or addr + size > last() then
				return failed(ENOMEM)
			elseif new and not empty(addr, size) then
				return failed(EEXIST)
			end
			take(addr, size, right)
			return addr
		end
		local hint = up(addr)
		local place = if hint > 0 and empty(hint, size) then hint else find(size)
		if not place then
			return failed(ENOMEM)
		end
		take(place, size, right)
		return place
	end

	function pages.unmap(addr, size)
		if addr % PAGE ~= 0 or size == 0 then
			return failed(EINVAL)
		end
		give(addr, math.min(up(size), math.max(buffer.len(mem) - addr, 0)))
		return 0
	end

	local function move(from: number, to: number, old: number, size: number, flags: number): number
		take(to, size, if rights then rights.get(from) else nil)
		buffer.copy(mem, to, mem, from, math.min(old, size))
		if bit32.btest(flags, KEEP) then
			buffer.fill(mem, from, 0, old)
		else
			give(from, old)
		end
		return to
	end

	function pages.remap(addr, was, wanted, flags, to)
		local old, size = up(was), up(wanted)
		local fixed, keep = bit32.btest(flags, FIXED), bit32.btest(flags, KEEP)
		local moves = bit32.btest(flags, MAYMOVE)
		if addr % PAGE ~= 0 or old == 0 or size == 0 or flags > 7 then
			return failed(EINVAL)
		elseif (fixed or keep) and not moves or keep and old ~= size then
			return failed(EINVAL)
		elseif fixed and (to % PAGE ~= 0 or to < addr + old and addr < to + size) then
			return failed(EINVAL)
		elseif not taken[addr // PAGE] or not taken[(addr + old - 1) // PAGE] then
			return failed(EFAULT)
		elseif fixed then
			if to < up(heap) or to + size > last() then
				return failed(ENOMEM)
			end
			return move(addr, to, old, size, flags)
		elseif keep then
			local place = find(size)
			return if place then move(addr, place, old, size, flags) else failed(ENOMEM)
		elseif size <= old then
			if size < old then
				give(addr + size, old - size)
			end
			return addr
		elseif empty(addr + old, size - old) then
			take(addr + old, size - old, if rights then rights.get(addr) else nil)
			return addr
		elseif not moves then
			return failed(ENOMEM)
		end
		local place = find(size)
		if not place then
			return failed(ENOMEM)
		end
		return move(addr, place, old, size, flags)
	end

	return pages
end

return Pages
