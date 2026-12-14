--!strict
const Errno = require("@lasm/system/Errno")

const TWO_32 = 4294967296
const PAGE = 4096
const ENABLE, DISABLE, LOCK = 1, 2, 4
const GET_STACK, SET_STACK, LOCK_STACK = 74, 75, 76
const GET_PADS, SET_PADS = 80, 81

-- `push` and `pop` do nothing while the shadow stack is off. `pads` is 1 while jumps need one.
export type Guards = {
	push: (value: number) -> (),
	pop: (value: number) -> (),
	pointer: () -> number,
	get: () -> number,
	set: (pointer: number) -> (),
	swap: (addr: number, value: number) -> number,
	pads: () -> number,
	map: (size: number, flags: number, take: (size: number) -> number) -> number,
	-- Makes pages the program gave back or mapped over ordinary memory again.
	release: (addr: number, size: number) -> (),
	-- Whether a write there would change a shadow stack that `map` made.
	owns: (addr: number, size: number) -> boolean,
	control: (args: { number }, store: (addr: number, size: number) -> number) -> number,
	-- The same for a process that has a copy of the memory.
	fork: (mem: buffer) -> Guards,
	-- For a thread whose shadow stack is there.
	thread: (base: number, size: number) -> Guards,
}

type State = {
	on: boolean,
	locked: boolean,
	sp: number,
	pads: boolean,
	padsLocked: boolean,
	mapped: { [number]: true },
}

export function new(mem: buffer, base: number, size: number, from: State?): Guards
	const top = base + size
	local on, locked, sp = false, false, 0
	local pads, padsLocked = false, false
	const mapped: { [number]: true } = if from then from.mapped else {}
	if from then
		on, locked, sp, pads, padsLocked = from.on, from.locked, from.sp, from.pads, from.padsLocked
	end
	const self = {} :: Guards

	const function checked(addr: number): number
		const inside = addr >= base and addr + 4 <= top or mapped[addr // PAGE]
		if not inside or addr % 4 ~= 0 then
			error(string.format("lasm: no shadow stack at 0x%08x", addr), 0)
		end
		return addr
	end

	const function needed(what: string)
		if not on then
			error(`lasm: illegal instruction: {what} while the shadow stack is off`, 0)
		end
	end

	function self.push(value)
		if on then
			sp = checked((sp - 4) % TWO_32)
			buffer.writeu32(mem, sp, value)
		end
	end

	function self.pop(value)
		if on then
			const kept = buffer.readu32(mem, checked(sp))
			if kept ~= value then
				const text =
					"lasm: software check exception: return to 0x%08x, but the shadow stack has 0x%08x"
				error(string.format(text, value, kept), 0)
			end
			sp = (sp + 4) % TWO_32
		end
	end

	function self.pointer()
		return if on then sp else 0
	end

	function self.get()
		needed("a use of `ssp`")
		return sp
	end

	function self.set(pointer)
		needed("a use of `ssp`")
		sp = pointer - pointer % 4
	end

	function self.swap(addr, value)
		needed("`ssamoswap`")
		const old = buffer.readu32(mem, checked(addr))
		buffer.writeu32(mem, addr, value)
		return old
	end

	function self.pads()
		return if pads then 1 else 0
	end

	function self.map(length, flags, take)
		if flags > 1 then
			return Errno.EINVAL
		elseif flags == 1 and length < 4 then
			return Errno.ENOSPC
		elseif flags == 1 and length % 4 ~= 0 then
			return Errno.EINVAL
		end
		const addr = take(length)
		if addr < 0 then
			return addr
		end
		for page = addr // PAGE, (addr + length - 1) // PAGE do
			mapped[page] = true
		end
		if flags == 1 then
			-- The token that a switch to this stack swaps out: the address just above it.
			buffer.writeu32(mem, addr + length - 4, addr + length)
		end
		return addr
	end

	function self.release(addr, length)
		if next(mapped) then
			for page = addr // PAGE, (addr + length - 1) // PAGE do
				mapped[page] = nil
			end
		end
	end

	function self.owns(addr, length)
		return mapped[addr // PAGE] or mapped[(addr + length - 1) // PAGE] or false
	end

	function self.control(args, store)
		const option, a, b = args[1], args[2], args[3]
		if args[4] ~= 0 or args[5] ~= 0 then
			return Errno.EINVAL
		elseif option == GET_PADS or option == SET_PADS then
			if a ~= 0 then
				return Errno.EINVAL
			elseif option == GET_PADS then
				const state = if pads then ENABLE else DISABLE
				buffer.writeu32(mem, store(b, 4), state + if padsLocked then LOCK else 0)
				return 0
			end
			const wanted = bit32.band(b, ENABLE + DISABLE)
			if padsLocked or wanted == 0 or wanted == ENABLE + DISABLE then
				return Errno.EINVAL
			end
			pads = wanted == ENABLE
			padsLocked = pads and bit32.btest(b, LOCK)
			return 0
		elseif b ~= 0 then
			return Errno.EINVAL
		elseif option == GET_STACK then
			buffer.writeu32(mem, store(a, 4), if on then ENABLE else 0)
			return 0
		elseif option == SET_STACK then
			if a > ENABLE or locked then
				return Errno.EINVAL
			elseif a == ENABLE and not on then
				buffer.fill(mem, base, 0, size)
				sp = top
			end
			on = a == ENABLE
			return 0
		elseif option == LOCK_STACK and on and a == 0 then
			locked = true
			return 0
		end
		return Errno.EINVAL
	end

	const function state(pointer: number, pages: { [number]: true }): State
		return {
			on = on,
			locked = locked,
			sp = pointer,
			pads = pads,
			padsLocked = padsLocked,
			mapped = pages,
		}
	end

	function self.fork(copy)
		return new(copy, base, size, state(sp, table.clone(mapped)))
	end

	function self.thread(start, length)
		for page = start // PAGE, (start + length - 1) // PAGE do
			mapped[page] = true
		end
		return new(mem, start, length, state(start + length, mapped))
	end

	return self
end
