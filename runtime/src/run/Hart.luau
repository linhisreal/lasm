--!strict
local Access = require("./Access")
local ArmCode = require("../arm/ArmCode")
local ArmFloat = require("../arm/ArmFloat")
local ArmState = require("../arm/ArmState")
local Avx512 = require("../x86/Avx512")
local CallRing = require("./CallRing")
local Dump = require("../dump/Dump")
local Extended = require("../x86/Extended")
local Float = require("../math/Float")
local Guards = require("../riscv/Guards")
local Int32 = require("../math/Int32")
local Int64 = require("../math/Int64")
local Loop = require("./Loop")
local RiscvFloat = require("../riscv/RiscvFloat")
local ScalableState = require("../arm/scalable/ScalableState")
local Sign = require("../arm/Sign")
local Simd = require("../math/Simd")
local Syscalls = require("../system/Syscalls")
local Tags = require("../arm/Tags")
local Tiles = require("../x86/Tiles")
local Types = require("./Types")
local Unseen = require("../arm/Unseen")
local Vector = require("../riscv/Vector")

type Program = Types.Program
type Registers = { [number]: number }

-- What every thread of a program uses alike.
export type Machine = {
	program: Program,
	mem: buffer,
	access: Access.Access,
	guards: Guards.Guards?,
	-- Runs the thread elsewhere for a while, and says whether it did.
	elsewhere: ((hart: Hart) -> boolean)?,
	tags: Tags.Tags?,
	clock: () -> (number, number),
	-- One of the two: what system calls need, or what does them.
	syscalls: Syscalls.SyscallOptions?,
	sys: (() -> boolean)?,
	loop: Loop.Options,
	raise: (trap: Dump.Trap) -> (),
	-- `CallContext`'s `log`, told where the thread is.
	log: ((
		pc: number,
		position: number?,
		number: number,
		args: { number },
		result: number?,
		handled: boolean
	) -> ())?,
}

-- A thread: its registers, its own copy of the generated code, whose locals they are, and its loop.
export type Hart = {
	regs: Registers,
	rt: any,
	blocks: { [number]: Types.Block },
	loop: Loop.Loop,
	ring: CallRing.CallRing?,
	unseen: Unseen.Unseen?,
	lengths: ScalableState.Lengths?,
	position: () -> number?,
}

local function random(): (number, number)
	return math.random(0, 65535) * 65536 + math.random(0, 65535),
		math.random(0, 65535) * 65536 + math.random(0, 65535)
end

local function floats(program: Program): any
	if program.arch == "riscv32" then
		return RiscvFloat
	elseif program.arch == "x86_64" then
		return Float
	end
	return ArmFloat
end

local function vectors(program: Program, regs: Registers, mem: buffer, access: Access.Access): any
	local at, atStore = access.at, access.atStore
	if program.arch == "x86_64" then
		local all = Tiles.new(mem, at, atStore)
		if program.vector then
			for name, method in Avx512.new(mem, at, atStore) do
				all[name] = method
			end
		end
		return all
	elseif program.arch == "riscv32" and program.vector then
		return Vector.new(program.vector, mem, at, atStore, access.span)
	elseif program.resizes then
		return { clear = ScalableState.clearing(regs, program.vector or 16) }
	end
	return nil
end

local function leaveStreaming(
	sys: () -> boolean,
	regs: Registers,
	rt: any,
	vector: number
): () -> boolean
	-- Only code the compiler never saw can have entered streaming mode, which a call ends.
	return function()
		if regs[ScalableState.SVCR] % 2 == 1 then
			rt.save()
			ScalableState.clear(regs, vector)
			regs[ScalableState.SVCR] -= 1
			rt.load()
		end
		return sys()
	end
end

local Hart = {}

function Hart.new(machine: Machine, regs: Registers, entry: number): Hart
	local program, mem, access = machine.program, machine.mem, machine.access
	local tags = machine.tags
	local lengths = if program.arch == "aarch64"
		then ScalableState.lengths(regs, program.vector or 16)
		else nil
	local loop: Loop.Loop
	local rt: any
	local unseen: Unseen.Unseen? = nil
	local function position(): number?
		local now = rt.position :: (() -> number)?
		return if now then now() else nil
	end

	local function dispatcher(): () -> boolean
		local shared = machine.syscalls
		if not shared then
			return machine.sys :: () -> boolean
		end
		local calls = table.clone(shared)
		calls.lengths = lengths
		local log = machine.log
		if log then
			calls.log = function(number, args, result, handled)
				log(loop.pc(), position(), number, args, result, handled)
			end
		end
		calls.protect = function(addr: number, size: number, open: boolean)
			if unseen then
				unseen.protect(addr, size, open)
			end
		end
		return Syscalls.dispatcher(program.arch, regs, mem, calls)
	end
	local sys = dispatcher()
	local cpu: ArmState.Cpu = {
		r = regs,
		m = mem,
		at = access.at,
		atStore = access.atStore,
		fp = ArmFloat :: any,
		simd = Simd :: any,
		sys = sys,
		clock = machine.clock,
		tags = tags,
		signed = program.signed,
		span = access.span,
		stores = access.stores,
		za = program.za,
		lengths = if program.vector then lengths else nil,
	}
	local step: ((code: number) -> ())? = nil
	rt = {
		Extended = if program.arch == "x86_64" then Extended.new() else nil,
		Float = floats(program),
		Guards = machine.guards,
		Int32 = Int32,
		Int64 = Int64,
		Simd = Simd,
		Tags = tags,
		Vector = vectors(program, regs, mem, access),
		at = access.at,
		atStore = access.atStore,
		clock = machine.clock,
		pointer = Sign.address,
		position = nil :: (() -> number)?,
		random = random,
		span = access.span,
		stores = access.stores,
		step = function(code: number)
			local each = step or ArmCode.steps(cpu)
			step = each
			each(code)
		end,
	}
	if program.arch == "aarch64" and program.rewrites and not program.za then
		sys = leaveStreaming(sys, regs, rt, program.vector or 16)
		cpu.sys = sys
	end

	local blocks = program.blocks(regs, mem, sys, rt)
	local ring = if program.debug and program.debug.build == "debug"
		then CallRing.new(program, regs, blocks, position)
		else nil
	if program.rewrites then
		local arm = program.arch == "arm"
		unseen = Unseen.new(arm, program.data, program.dataBase, program.rewrites, blocks, cpu, rt)
		access.watch(unseen :: Unseen.Unseen)
	end
	local hart: Hart
	local options = machine.loop
	local elsewhere = machine.elsewhere
	if elsewhere then
		local yield = options.yield
		options = table.clone(options)
		options.yield = function()
			if not elsewhere(hart) then
				yield()
			end
		end
	end
	loop = Loop.new(program, blocks, mem, entry, options, machine.raise, unseen, access.copied)
	hart = {
		regs = regs,
		rt = rt,
		blocks = blocks,
		loop = loop,
		ring = ring,
		unseen = unseen,
		lengths = lengths,
		position = position,
	}
	return hart
end

return Hart
