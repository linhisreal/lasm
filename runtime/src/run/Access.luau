--!strict
local Dump = require("../dump/Dump")
local Guards = require("../riscv/Guards")
local Rights = require("../system/Rights")
local Types = require("./Types")
local Unseen = require("../arm/Unseen")

type Check = (base: number, offset: number, size: number) -> number
type Test = (base: number, offset: number, size: number) -> boolean

export type Access = {
	at: Check,
	atStore: Check,
	span: Test,
	stores: Test,
	rights: Rights.Rights,
	-- Programs that change their own code tell `unseen` what they store to.
	watch: (unseen: Unseen.Unseen) -> (),
	copied: (first: number, past: number) -> (),
	-- Whether every page allows everything.
	open: () -> boolean,
}

local TWO_32 = 4294967296

local Access = {}

function Access.new(
	program: Types.Program,
	memorySize: number,
	guards: Guards.Guards?,
	raise: (trap: Dump.Trap) -> ()
): Access
	-- Everything below the data base traps, so a null pointer fails instead of reading zeros.
	local lowest = program.dataBase
	local writable = math.max(lowest, program.constants or 0)
	local rodata = program.rodata
	local first = if rodata then rodata.base else 0
	local past = if rodata then rodata.base + rodata.size else 0
	local copyFirst, copyPast = 0, 0
	local unseen: Unseen.Unseen? = nil
	local tracking = program.debug ~= nil and program.debug.build == "debug"
	-- Then stores go through atStore, so at only loads.
	local loads = if rodata or tracking or program.constants or program.protects then false else nil
	-- Where the slower check of each page starts: at the first that doesn't allow everything.
	local limit = memorySize
	local rights = Rights.new(memorySize, rodata, {
		base = lowest,
		size = writable - lowest,
		free = function()
			writable = lowest
		end,
	}, function(addr)
		limit = addr or memorySize
	end)

	local function stop(kind: Dump.Kind, addr: number, size: number, store: boolean?, text: string)
		local message = string.format(text, addr)
		raise({ kind = kind, addr = addr, size = size, store = store, message = message })
	end

	local function readOnly(addr: number, size: number)
		stop("readOnly", addr, size, true, "lasm: write to read-only memory at 0x%08x")
	end

	local function outside(addr: number, size: number, store: boolean?)
		if addr < lowest or addr + size > memorySize then
			local kind: Dump.Kind = if addr < lowest then "belowData" else "outOfBounds"
			stop(kind, addr, size, store, "lasm: memory access at 0x%08x is out of bounds")
		end
		local right = rights.stops(addr, size, store == true)
		if right == "gone" then
			stop("unmapped", addr, size, store, "lasm: use of unmapped memory at 0x%08x")
		elseif right == "none" then
			stop("noAccess", addr, size, store, "lasm: use of PROT_NONE memory at 0x%08x")
		elseif right then
			stop("protected", addr, size, store, "lasm: write to read-only memory at 0x%08x")
		end
	end

	local function at(base: number, offset: number, size: number): number
		local addr = (base + offset) % TWO_32
		if addr < lowest or addr + size > limit then
			outside(addr, size, loads)
		end
		return addr
	end

	local function atStore(base: number, offset: number, size: number): number
		local addr = (base + offset) % TWO_32
		if addr < lowest or addr + size > limit then
			outside(addr, size, true)
		end
		if addr < writable then
			readOnly(addr, size)
		end
		if addr < past and addr + size > first then
			if unseen and unseen.store(addr, size) then
				return addr
			end
			readOnly(addr, size)
		end
		return addr
	end

	-- Without other read-only memory, a store costs no more than a load.
	local function atData(base: number, offset: number, size: number): number
		local addr = (base + offset) % TWO_32
		if addr < writable or addr + size > limit then
			outside(addr, size, true)
			if addr < writable then
				readOnly(addr, size)
			end
		end
		return addr
	end

	local function atCopy(base: number, offset: number, size: number): number
		local addr = atStore(base, offset, size)
		if addr < copyPast and addr + size > copyFirst and unseen then
			unseen.changed()
		end
		return addr
	end

	local function atGuarded(base: number, offset: number, size: number): number
		local addr = atStore(base, offset, size)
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
		atStore = if guards
			then atGuarded
			elseif program.rewrites and program.copies then atCopy
			elseif rodata then atStore
			else atData,
		span = function(base, offset, size)
			-- Codegen checks a block's accesses off one base at once and repeats the exact checks only on failure.
			local addr = (base + offset) % TWO_32
			return addr >= lowest
				and (
					addr + size <= limit
					or addr + size <= memorySize and not rights.stops(addr, size, false)
				)
		end,
		stores = function(base, offset, size)
			local addr = (base + offset) % TWO_32
			return addr >= writable
				and addr + size <= limit
				and (addr >= past or addr + size <= first)
				and (addr >= copyPast or addr + size <= copyFirst)
		end,
		rights = rights,
		watch = function(watcher)
			unseen = watcher
		end,
		copied = function(from, to)
			copyFirst, copyPast = from, to
		end,
	}
end

return Access
