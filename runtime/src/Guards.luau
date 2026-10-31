--!strict
-- RISC-V's shadow stack and the switch for its landing pads, which a program turns on with prctl.
-- The stack is a part of memory that only these functions write.
local EINVAL, ENOSPC = -22, -28
local PAGE = 4096
local ENABLE, DISABLE, LOCK = 1, 2, 4
local GET_STACK, SET_STACK, LOCK_STACK = 74, 75, 76
local GET_PADS, SET_PADS = 80, 81

--- `push` and `pop` do nothing while the shadow stack is off. `pads` is 1 while jumps need one.
export type Guards = {
	push: (value: number) -> (),
	pop: (value: number) -> (),
	pointer: () -> number,
	get: () -> number,
	set: (pointer: number) -> (),
	swap: (addr: number, value: number) -> number,
	pads: () -> number,
	-- Does a map_shadow_stack call; `take` finds zeroed pages for it.
	map: (size: number, flags: number, take: (size: number) -> number) -> number,
	-- Makes pages the program gave back or mapped over ordinary memory again.
	release: (addr: number, size: number) -> (),
	-- Whether a write there would change a shadow stack that `map` made.
	owns: (addr: number, size: number) -> boolean,
	-- Does a prctl call; `store` checks an address to write to.
	control: (args: { number }, store: (addr: number, size: number) -> number) -> number,
}

local Guards = {}

function Guards.new(mem: buffer, base: number, size: number): Guards
	local top = base + size
	local on, locked, sp = false, false, 0
	local pads, padsLocked = false, false
	-- By page number, the shadow stacks that `map` made.
	local mapped: { [number]: true } = {}
	local self = {} :: Guards

	local function checked(addr: number): number
		local inside = addr >= base and addr + 4 <= top or mapped[addr // PAGE]
		if not inside or addr % 4 ~= 0 then
			error(string.format("lasm: no shadow stack at 0x%08x", addr), 0)
		end
		return addr
	end

	local function needed(what: string)
		if not on then
			error(`lasm: illegal instruction: {what} while the shadow stack is off`, 0)
		end
	end

	function self.push(value)
		if on then
			sp = checked((sp - 4) % 4294967296)
			buffer.writeu32(mem, sp, value)
		end
	end

	function self.pop(value)
		if on then
			local kept = buffer.readu32(mem, checked(sp))
			if kept ~= value then
				local text =
					"lasm: software check exception: return to 0x%08x, but the shadow stack has 0x%08x"
				error(string.format(text, value, kept), 0)
			end
			sp = (sp + 4) % 4294967296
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
		local old = buffer.readu32(mem, checked(addr))
		buffer.writeu32(mem, addr, value)
		return old
	end

	function self.pads()
		return if pads then 1 else 0
	end

	function self.map(length, flags, take)
		if flags > 1 then
			return EINVAL
		elseif flags == 1 and length < 4 then
			return ENOSPC
		elseif flags == 1 and length % 4 ~= 0 then
			return EINVAL
		end
		local addr = take(length)
		if addr >= buffer.len(mem) then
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
		local option, a, b = args[1], args[2], args[3]
		if args[4] ~= 0 or args[5] ~= 0 then
			return EINVAL
		elseif option == GET_PADS or option == SET_PADS then
			if a ~= 0 then
				return EINVAL
			elseif option == GET_PADS then
				local state = if pads then ENABLE else DISABLE
				buffer.writeu32(mem, store(b, 4), state + if padsLocked then LOCK else 0)
				return 0
			end
			local wanted = bit32.band(b, ENABLE + DISABLE)
			if padsLocked or wanted == 0 or wanted == ENABLE + DISABLE then
				return EINVAL
			end
			pads = wanted == ENABLE
			padsLocked = pads and bit32.btest(b, LOCK)
			return 0
		elseif b ~= 0 then
			return EINVAL
		elseif option == GET_STACK then
			buffer.writeu32(mem, store(a, 4), if on then ENABLE else 0)
			return 0
		elseif option == SET_STACK then
			if a > ENABLE or locked then
				return EINVAL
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
		return EINVAL
	end

	return self
end

return Guards
