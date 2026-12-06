--!strict
const Errno = require("./Errno")
const Rights = require("./Rights")

const PAGE = 4096
const MAP_FIXED, MAP_FIXED_NOREPLACE = 0x10, 0x100000
-- MREMAP_MAYMOVE, MREMAP_FIXED and MREMAP_DONTUNMAP.
const MAYMOVE, FIXED, KEEP = 1, 2, 4
-- What is left for the stack to grow into.
const STACK = 0x10000

export type Pages = {
	brk: (addr: number) -> number,
	map: (addr: number, size: number, flags: number, right: Rights.Right?) -> number,
	unmap: (addr: number, size: number) -> number,
	remap: (addr: number, old: number, size: number, flags: number, to: number) -> number,
	-- The same record for a copy of the memory.
	fork: (mem: buffer, stack: () -> number, rights: Rights.Rights?) -> Pages,
}

const function up(size: number): number
	return math.ceil(size / PAGE) * PAGE
end

export function new(
	mem: buffer,
	free: number,
	stack: () -> number,
	rights: Rights.Rights?,
	copied: { heap: number, taken: { [number]: true } }?
): Pages
	const first = up(free)
	local heap = if copied then copied.heap else first
	const taken: { [number]: true } = if copied then copied.taken else {}

	const function last(): number
		return math.min(stack(), buffer.len(mem)) - STACK
	end

	const function empty(addr: number, size: number): boolean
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

	const function allow(addr: number, size: number, right: Rights.Right?)
		if rights then
			rights.set(addr, size, right)
		end
	end

	const function take(addr: number, size: number, right: Rights.Right?)
		allow(addr, size, right)
		buffer.fill(mem, addr, 0, size)
		for page = addr // PAGE, (addr + size - 1) // PAGE do
			taken[page] = true
		end
	end

	const function give(addr: number, size: number)
		allow(addr, size, "gone")
		for page = addr // PAGE, (addr + size - 1) // PAGE do
			taken[page] = nil
		end
	end

	const function find(size: number): number?
		const from = up(heap)
		const middle = up((from + last()) / 2)
		for _, start in { middle, from } do
			local run = start
			const past = last()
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

	const pages = {} :: Pages

	function pages.brk(addr)
		if addr < first or addr == heap then
			return heap
		end
		const old, top = up(heap), up(addr)
		if top > old then
			if not empty(old, top - old) then
				return heap
			end
			allow(old, top - old, nil)
			buffer.fill(mem, old, 0, top - old)
		elseif top < old then
			allow(top, old - top, "gone")
		end
		heap = addr
		return heap
	end

	function pages.map(addr, size, flags, right)
		size = up(size)
		if size == 0 then
			return Errno.EINVAL
		end
		const fixed = bit32.btest(flags, MAP_FIXED)
		const fresh = bit32.btest(flags, MAP_FIXED_NOREPLACE)
		if fixed or fresh then
			if addr % PAGE ~= 0 then
				return Errno.EINVAL
			elseif addr < up(heap) or addr + size > last() then
				return Errno.ENOMEM
			elseif fresh and not empty(addr, size) then
				return Errno.EEXIST
			end
			take(addr, size, right)
			return addr
		end
		const hint = up(addr)
		const place = if hint > 0 and empty(hint, size) then hint else find(size)
		if not place then
			return Errno.ENOMEM
		end
		take(place, size, right)
		return place
	end

	function pages.unmap(addr, size)
		if addr % PAGE ~= 0 or size == 0 then
			return Errno.EINVAL
		end
		give(addr, math.min(up(size), math.max(buffer.len(mem) - addr, 0)))
		return 0
	end

	const function move(from: number, to: number, old: number, size: number, flags: number): number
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
		const old, size = up(was), up(wanted)
		const fixed, keep = bit32.btest(flags, FIXED), bit32.btest(flags, KEEP)
		const moves = bit32.btest(flags, MAYMOVE)
		if addr % PAGE ~= 0 or old == 0 or size == 0 or flags > 7 then
			return Errno.EINVAL
		elseif (fixed or keep) and not moves or keep and old ~= size then
			return Errno.EINVAL
		elseif fixed and (to % PAGE ~= 0 or to < addr + old and addr < to + size) then
			return Errno.EINVAL
		elseif not taken[addr // PAGE] or not taken[(addr + old - 1) // PAGE] then
			return Errno.EFAULT
		elseif fixed then
			if to < up(heap) or to + size > last() then
				return Errno.ENOMEM
			end
			return move(addr, to, old, size, flags)
		elseif keep then
			const place = find(size)
			return if place then move(addr, place, old, size, flags) else Errno.ENOMEM
		elseif size <= old then
			if size < old then
				give(addr + size, old - size)
			end
			return addr
		elseif empty(addr + old, size - old) then
			take(addr + old, size - old, if rights then rights.get(addr) else nil)
			return addr
		elseif not moves then
			return Errno.ENOMEM
		end
		const place = find(size)
		if not place then
			return Errno.ENOMEM
		end
		return move(addr, place, old, size, flags)
	end

	function pages.fork(copy, sp, allowed)
		return new(copy, free, sp, allowed, { heap = heap, taken = table.clone(taken) })
	end

	return pages
end
