--!strict
const Types = require("./Types")
const UnseenTypes = require("@lasm/arm/UnseenTypes")
const DumpProgram = require("@lasm/dump/DumpProgram")
const Guards = require("@lasm/riscv/Guards")
const Rights = require("@lasm/system/Rights")

type Check = (base: number, offset: number, size: number) -> number
type Test = (base: number, offset: number, size: number) -> boolean

export type Access = {
	at: Check,
	atStore: Check,
	span: Test,
	stores: Test,
	rights: Rights.Rights,
	-- Programs that change their own code tell each thread's `unseen` what they store to.
	watch: (unseen: UnseenTypes.Unseen) -> (),
	forget: (unseen: UnseenTypes.Unseen) -> (),
	protect: (addr: number, size: number, write: boolean) -> (),
	copied: (first: number, past: number) -> (),
	-- Whether every page allows everything.
	open: () -> boolean,
}

const TWO_32 = 4294967296

export function new(
	program: Types.Program,
	memorySize: number,
	guards: Guards.Guards?,
	raise: (trap: DumpProgram.Trap) -> ()
): Access
	-- Everything below the data base traps, so a null pointer fails instead of reading zeros.
	const lowest = program.dataBase
	local writable = math.max(lowest, program.constants or 0)
	const rodata = program.rodata
	const first = if rodata then rodata.base else 0
	const past = if rodata then rodata.base + rodata.size else 0
	local copyFirst, copyPast = 0, 0
	const watchers: { UnseenTypes.Unseen } = {}
	const tracking = program.debug ~= nil and program.debug.build == "debug"
	-- Then stores go through atStore, so at only loads.
	const loads = if rodata or tracking or program.constants or program.protects then false else nil
	-- Where the slower check of each page starts: at the first that doesn't allow everything.
	local limit = memorySize
	const rights = Rights.new(memorySize, rodata, {
		base = lowest,
		size = writable - lowest,
		free = function()
			writable = lowest
		end,
	}, function(addr)
		limit = addr or memorySize
	end)

	const function stop(
		kind: DumpProgram.Kind,
		addr: number,
		size: number,
		store: boolean?,
		text: string
	)
		const message = string.format(text, addr)
		raise({ kind = kind, addr = addr, size = size, store = store, message = message })
	end

	const function readOnly(addr: number, size: number)
		stop("readOnly", addr, size, true, "lasm: write to read-only memory at 0x%08x")
	end

	const function changes(addr: number, size: number): boolean
		for _, watcher in watchers do
			if not watcher.store(addr, size) then
				return false
			end
		end
		return #watchers > 0
	end

	const function outside(addr: number, size: number, store: boolean?)
		if addr < lowest or addr + size > memorySize then
			const kind: DumpProgram.Kind = if addr < lowest then "belowData" else "outOfBounds"
			stop(kind, addr, size, store, "lasm: memory access at 0x%08x is out of bounds")
		end
		const right = rights.stops(addr, size, store == true)
		if right == "gone" then
			stop("unmapped", addr, size, store, "lasm: use of unmapped memory at 0x%08x")
		elseif right == "none" then
			stop("noAccess", addr, size, store, "lasm: use of PROT_NONE memory at 0x%08x")
		elseif right then
			stop("protected", addr, size, store, "lasm: write to read-only memory at 0x%08x")
		end
	end

	const function at(base: number, offset: number, size: number): number
		const addr = (base + offset) % TWO_32
		if addr < lowest or addr + size > limit then
			outside(addr, size, loads)
		end
		return addr
	end

	const function atStore(base: number, offset: number, size: number): number
		const addr = (base + offset) % TWO_32
		if addr < lowest or addr + size > limit then
			outside(addr, size, true)
		end
		if addr < writable then
			readOnly(addr, size)
		end
		if addr < past and addr + size > first then
			if changes(addr, size) then
				return addr
			end
			readOnly(addr, size)
		end
		return addr
	end

	const function atData(base: number, offset: number, size: number): number
		-- Without other read-only memory, a store costs no more than a load.
		const addr = (base + offset) % TWO_32
		if addr < writable or addr + size > limit then
			outside(addr, size, true)
			if addr < writable then
				readOnly(addr, size)
			end
		end
		return addr
	end

	const function atCopy(base: number, offset: number, size: number): number
		const addr = atStore(base, offset, size)
		if addr < copyPast and addr + size > copyFirst then
			for _, watcher in watchers do
				watcher.changed(addr, size)
			end
		end
		return addr
	end

	const function atGuarded(base: number, offset: number, size: number): number
		const addr = atStore(base, offset, size)
		if (guards :: Guards.Guards).owns(addr, size) then
			readOnly(addr, size)
		end
		return addr
	end

	return {
		open = function()
			return limit == memorySize
		end,
		at = at,
		atStore = if guards then
				atGuarded
			elseif program.rewrites and program.copies then
				atCopy
			elseif rodata then
				atStore
			else
				atData,
		span = function(base, offset, size)
			-- Codegen repeats a block's exact checks only when this one fails.
			const addr = (base + offset) % TWO_32
			return addr >= lowest
				and (
					addr + size <= limit
					or addr + size <= memorySize and not rights.stops(addr, size, false)
				)
		end,
		stores = function(base, offset, size)
			const addr = (base + offset) % TWO_32
			return addr >= writable
				and addr + size <= limit
				and (addr >= past or addr + size <= first)
				and (addr >= copyPast or addr + size <= copyFirst)
		end,
		rights = rights,
		watch = function(watcher)
			table.insert(watchers, watcher)
		end,
		forget = function(watcher)
			const place = table.find(watchers, watcher)
			if place then
				table.remove(watchers, place)
			end
		end,
		protect = function(addr, size, write)
			for _, watcher in watchers do
				watcher.protect(addr, size, write)
			end
		end,
		copied = function(from, to)
			-- Other threads may run copies of their own, so the range covers them all.
			if #watchers > 1 and copyPast > 0 then
				from, to = math.min(from, copyFirst), math.max(to, copyPast)
			end
			copyFirst, copyPast = from, to
		end,
	}
end
