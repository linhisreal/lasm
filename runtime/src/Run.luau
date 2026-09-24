--!strict
local ArmCode = require("./ArmCode")
local ArmState = require("./ArmState")
local Avx512 = require("./Avx512")
local Extended = require("./Extended")
local Files = require("./Files")
local Float = require("./Float")
local Guards = require("./Guards")
local Int32 = require("./Int32")
local Int64 = require("./Int64")
local Rights = require("./Rights")
local RiscvFloat = require("./RiscvFloat")
local ArmFloat = require("./ArmFloat")
local Simd = require("./Simd")
local Dump = require("./Dump")
local Memory = require("./Memory")
local ScalableState = require("./ScalableState")
local Sign = require("./Sign")
local Syscalls = require("./Syscalls")
local Tags = require("./Tags")
local Tiles = require("./Tiles")
local Unseen = require("./Unseen")
local Vector = require("./Vector")

export type Handler = Syscalls.Handler

-- Where each block's code came from, for crash dumps; generated code never reads it.
export type Debug = Dump.Debug

type Copy = { entry: number, base: number, size: number }
export type Program = {
	arch: "riscv32" | "x86_64" | "aarch64" | "arm",
	entry: number,
	dataBase: number,
	data: string,
	bssSize: number,
	rodata: { base: number, size: number }?,
	-- Set if it may make memory read-only, so its stores are checked for that.
	protects: boolean?,
	-- The bytes of an SVE vector if they aren't 16, or of a RISC-V one if there are any.
	-- 64 in x86-64 programs with AVX-512.
	vector: number?,
	-- Whether SVE and SME instructions run through `rt.step`, so that `prctl` may change the length
	-- of vectors.
	resizes: boolean?,
	-- Where SME's `za` is, for instructions that run at run time.
	za: number?,
	-- Whether the program uses memory tags.
	tags: boolean?,
	-- Whether the program signs pointers.
	signed: boolean?,
	-- For each entry into the code, the bytes a copy has to match to be run as the original.
	copies: { Copy }?,
	-- For a program that may run code it writes, or change its own.
	rewrites: Unseen.Rewrites?,
	debug: Debug?,
	blocks: (
		regs: { [number]: number },
		mem: buffer,
		sys: () -> boolean,
		rt: any
	) -> { [number]: () -> (number?, number?) },
}

export type RunOptions = {
	memorySize: number?,
	stdout: ((text: string) -> ())?,
	-- The next piece of the input, or nil or "" at its end.
	stdin: (() -> string?)?,
	-- The files the program can open, by path.
	files: { [string]: string }?,
	yieldEvery: number?,
	yield: (() -> ())?,
	bridge: { [number]: Handler }?,
	profile: { [number]: number }?,
	report: ((text: string) -> ())?,
	color: boolean?,
	maxTurns: number?,
	syscalls: ((text: string) -> ())?,
}

export type RunResult = {
	exitCode: number,
	turns: number,
	yields: number,
	written: number,
	-- The files as the program left them.
	files: { [string]: string },
	-- The block the program ended in.
	from: number?,
}

local DEFAULT_MEMORY = 0x100000
local DEFAULT_YIELD_EVERY = 10000

-- The code whose copy is at `addr`, comparing the bytes anew each time since they may change.
local function original(program: Program, mem: buffer, addr: number): Copy?
	-- Thumb code is entered at an odd address.
	addr -= addr % 2
	for _, copy in program.copies or {} do
		local from, to = copy.base, addr + copy.base - copy.entry
		if to < program.dataBase or to + copy.size > buffer.len(mem) then
			continue
		end
		local same = true
		for past = 0, copy.size - 2, 2 do
			if buffer.readu16(mem, from + past) ~= buffer.readu16(mem, to + past) then
				same = false
				break
			end
		end
		if same then
			return copy
		end
	end
	return nil
end

type Setup = { slots: number, sp: number, ra: number?, exit: number }

-- x86-64 has no link register: main's return address 0 is the qword at the top of the stack.
local SETUPS: { [string]: Setup } = {
	riscv32 = { slots = 258, sp = 2, ra = 1, exit = 10 },
	x86_64 = { slots = 260, sp = 8, exit = 0 },
	aarch64 = { slots = 292, sp = 62, ra = 60, exit = 0 },
	-- A32 keeps rN in the slot A64 gives xN, and sp in A64's.
	arm = { slots = 204, sp = 62, ra = 28, exit = 0 },
}

-- print() always ends the line, so hold partial writes until a newline arrives.
local function linePrinter(): ((text: string) -> (), () -> ())
	local pending = ""
	local function write(text: string)
		pending ..= text
		while true do
			local newline = string.find(pending, "\n", 1, true)
			if not newline then
				break
			end
			print(string.sub(pending, 1, newline - 1))
			pending = string.sub(pending, newline + 1)
		end
	end
	local function flush()
		if pending ~= "" then
			print(pending)
			pending = ""
		end
	end
	return write, flush
end

local function classify(message: string): Dump.Trap
	if string.find(message, "lasm: divide error", 1, true) then
		local dividend, divisor, kind, bits =
			string.match(message, "divide error: (0x%x+) / (0x%x+), (%a+) (%d+)%-bit quotient")
		return {
			kind = "divide",
			dividend = dividend,
			divisor = divisor,
			signed = if kind then kind == "signed" else nil,
			bits = tonumber(bits),
			message = message,
		}
	elseif string.find(message, "lasm: floating-point exception", 1, true) then
		local exceptions = {}
		for code in string.gmatch(string.match(message, "exception: ([%u ]+)") or "", "%u%u") do
			table.insert(exceptions, code)
		end
		return { kind = "float", exceptions = exceptions, message = message }
	end
	local number = string.match(message, "lasm: unknown syscall (%d+)")
	if number then
		return { kind = "syscall", number = tonumber(number), message = message }
	end
	return { kind = "other", message = message }
end

local function run(program: Program, options: RunOptions?): RunResult
	local opts: RunOptions = options or {}
	local memorySize = opts.memorySize or DEFAULT_MEMORY
	local yieldEvery = opts.yieldEvery or DEFAULT_YIELD_EVERY
	if yieldEvery < 1 then
		error("lasm: yieldEvery must be at least 1", 2)
	end
	local yield = opts.yield or function() end
	local out, flush = opts.stdout, function() end
	if not out then
		out, flush = linePrinter()
	end
	local write = out :: (string) -> ()
	local written = 0
	local function stdout(text: string)
		written += #text
		write(text)
	end

	local files = Files.new({
		stdout = stdout,
		stdin = opts.stdin,
		files = opts.files,
		now = function(): number
			return os.time()
		end,
	})
	local mem = Memory.new(memorySize, program.dataBase, program.data, program.bssSize)
	local setup = SETUPS[program.arch]
	if not setup then
		error(`lasm: unsupported arch {program.arch}`, 2)
	end
	local regs: { [number]: number } = {}
	local slots = setup.slots
	if program.vector then
		-- What is past the first 128 bits of a vector comes after all else.
		slots = math.max(slots, 16 * program.vector)
	end
	for i = 0, slots - 1 do
		regs[i] = 0
	end
	regs[setup.sp] = if setup.ra then memorySize else memorySize - 8

	-- Everything below the data base traps, so a null pointer fails instead of reading zeros.
	local lowest = program.dataBase
	local fault: Dump.Trap? = nil
	local rodata = program.rodata
	local tracking = program.debug ~= nil and (program.debug :: Dump.Debug).build == "debug"
	-- Then stores go through atStore, so at only loads.
	local loads = if rodata or tracking or program.protects then false else nil
	-- Where the slower check of each page starts: at the first that doesn't allow everything.
	local limit = memorySize
	local rights = Rights.new(memorySize, rodata, function(addr)
		limit = addr or memorySize
	end)
	local function stop(kind: Dump.Kind, addr: number, size: number, store: boolean?, text: string)
		local message = string.format(text, addr)
		fault = { kind = kind, addr = addr, size = size, store = store, message = message }
		error(message, 0)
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
		local addr = (base + offset) % 4294967296
		if addr < lowest or addr + size > limit then
			outside(addr, size, loads)
		end
		return addr
	end
	-- Codegen checks a block's accesses off one base at once and repeats the exact checks only on failure.
	local function span(base: number, offset: number, size: number): boolean
		local addr = (base + offset) % 4294967296
		return addr >= lowest
			and (
				addr + size <= limit
				or addr + size <= memorySize and not rights.stops(addr, size, false)
			)
	end
	local unseen: Unseen.Unseen? = nil
	local first = if rodata then rodata.base else 0
	local past = if rodata then rodata.base + rodata.size else 0
	local function atStore(base: number, offset: number, size: number): number
		local addr = (base + offset) % 4294967296
		if addr < lowest or addr + size > limit then
			outside(addr, size, true)
		end
		if addr < past and addr + size > first then
			if unseen and unseen.store(addr, size) then
				return addr
			end
			stop("readOnly", addr, size, true, "lasm: write to read-only memory at 0x%08x")
		end
		return addr
	end
	local exitCode: number? = nil
	local pc = program.entry
	local rt: any
	local syscalls = opts.syscalls
	local log = if syscalls
		then function(number: number, args: { number }, result: number?, handled: boolean)
			local position = rt.position :: (() -> number)?
			local pos = if position then position() else nil
			-- The log must never turn into the program's own error.
			local ok, line =
				pcall(Dump.syscall, program, pc, pos, number, args, result, handled, mem)
			syscalls(if ok then line else `syscall {number}`)
		end
		else nil
	-- Where the copy that ran last is, in programs that may change it as it runs.
	local copyFirst, copyPast = 0, 0
	if program.rewrites and program.copies then
		local plain = atStore
		function atStore(base: number, offset: number, size: number): number
			local addr = plain(base, offset, size)
			if addr < copyPast and addr + size > copyFirst and unseen then
				unseen.changed()
			end
			return addr
		end
	end
	local function stores(base: number, offset: number, size: number): boolean
		local addr = (base + offset) % 4294967296
		return addr >= lowest
			and addr + size <= limit
			and (addr >= past or addr + size <= first)
			and (addr >= copyPast or addr + size <= copyFirst)
	end
	local tags = if program.tags then Tags.new(memorySize, at, atStore) else nil
	local guards = if program.arch == "riscv32" and program.rodata
		then Guards.new(mem, program.rodata.base, program.rodata.size)
		else nil
	if guards then
		local plain = atStore
		function atStore(base: number, offset: number, size: number): number
			local addr = plain(base, offset, size)
			if guards.owns(addr, size) then
				stop("readOnly", addr, size, true, "lasm: write to read-only memory at 0x%08x")
			end
			return addr
		end
	end
	local started = os.clock()
	local lengths = if program.arch == "aarch64"
		then ScalableState.lengths(regs, program.vector or 16)
		else nil
	local sys = Syscalls.dispatcher(program.arch, regs, mem, {
		log = log,
		files = files,
		onExit = function(code)
			exitCode = code
		end,
		bridge = opts.bridge,
		store = function(addr: number, size: number): number
			return atStore(addr, 0, size)
		end,
		protect = function(addr: number, size: number, open: boolean)
			if unseen then
				unseen.protect(addr, size, open)
			end
		end,
		rights = rights,
		tags = tags,
		guards = guards,
		lengths = lengths,
		resizes = program.resizes,
		free = program.dataBase + #program.data + program.bssSize,
		stack = function(): number
			return regs[setup.sp]
		end,
		clock = function(): number
			return os.clock() - started
		end,
	})
	local function clock(): (number, number)
		local us = math.floor((os.clock() - started) * 1e6)
		return us % 4294967296, us // 4294967296
	end
	local function random(): (number, number)
		return math.random(0, 65535) * 65536 + math.random(0, 65535),
			math.random(0, 65535) * 65536 + math.random(0, 65535)
	end
	local function vectors(): { [string]: (...number) -> ...number }
		local all = Tiles.new(mem, at, atStore)
		if program.vector then
			for name, method in Avx512.new(mem, at, atStore) do
				all[name] = method
			end
		end
		return all
	end
	rt = {
		Float = if program.arch == "riscv32"
			then RiscvFloat
			elseif program.arch == "aarch64" or program.arch == "arm" then ArmFloat
			else Float,
		Int32 = Int32,
		Int64 = Int64,
		Simd = Simd,
		at = at,
		atStore = atStore,
		span = span,
		clock = clock,
		Guards = guards,
		Extended = if program.arch == "x86_64" then Extended.new() else nil,
		Vector = if program.arch == "riscv32" and program.vector
			then Vector.new(program.vector, mem, at, atStore, span)
			elseif program.arch == "x86_64" then vectors()
			elseif program.resizes then {
				clear = ScalableState.clearing(regs, program.vector or 16),
			}
			else nil,
		random = random,
		Tags = tags,
		pointer = Sign.address,
		position = nil :: (() -> number)?,
	}
	local function cpu(): ArmState.Cpu
		return {
			r = regs,
			m = mem,
			at = at,
			atStore = atStore,
			fp = ArmFloat :: any,
			simd = Simd :: any,
			sys = sys,
			clock = clock,
			tags = tags,
			signed = program.signed,
			span = span,
			stores = stores,
			za = program.za,
			lengths = if program.vector then lengths else nil,
		}
	end
	local step: ((code: number) -> ())? = nil
	function rt.step(code: number)
		local each = step or ArmCode.steps(cpu())
		step = each
		each(code)
	end
	local dispatch = sys
	if program.arch == "aarch64" and program.rewrites and not program.za then
		-- Only code the compiler never saw can have entered streaming mode, which a call ends.
		function sys(): boolean
			if regs[ScalableState.SVCR] % 2 == 1 then
				rt.save()
				ScalableState.clear(regs, program.vector or 16)
				regs[ScalableState.SVCR] -= 1
				rt.load()
			end
			return dispatch()
		end
	end
	local blocks = program.blocks(regs, mem, sys, rt)
	local ring: { Dump.Call } = {}
	local ran = 0
	local cut = false
	-- Only debug builds pay for the call ring: each block is wrapped, so the run loop stays the same.
	if tracking then
		local arg, ret = 0, 0
		for slot, role in (program.debug :: Dump.Debug).roles or {} do
			if string.find(role, "1st argument", 1, true) then
				arg = slot
			end
			if string.find(role, "return value", 1, true) == 1 then
				ret = slot
			end
		end
		local debug = program.debug :: Dump.Debug
		local calls, source = debug.calls or {}, debug.source or {}
		local names: { [number]: string } = {}
		local function name(addr: number): string
			local found = names[addr]
			if not found then
				found = Dump.owner(program, addr) or string.format("0x%08x", addr)
				names[addr] = found
			end
			return found
		end
		-- The call stack: each frame's function, where it returns to, and the ring row it counts in.
		local frames: { { label: string, back: number, call: Dump.Call, outer: boolean } } = {}
		local function enter(addr: number)
			local top = frames[#frames]
			if top and addr == top.back then
				table.remove(frames)
				if top.outer then
					top.call.returned = true
					top.call.ret = regs[ret]
				end
				return
			end
			local position = rt.position :: (() -> number)?
			local pos = if position then position() else nil
			local back: number? = if pos then calls[pos] else nil
			if not pos or not back then
				return
			end
			local callee = name(addr)
			for k = #frames, 1, -1 do
				if frames[k].label == callee then
					frames[k].call.turns += 1
					table.insert(
						frames,
						{ label = callee, back = back, call = frames[k].call, outer = false }
					)
					return
				end
			end
			local caller = name(pos)
			local last = ring[#ring]
			local call: Dump.Call
			if last and last.returned and last.label == callee and last.caller == caller then
				last.turns += 1
				last.returned = false
				call = last
			else
				call = {
					label = callee,
					caller = caller,
					line = source[pos] or 0,
					turns = 1,
					arg = regs[arg],
					returned = false,
				} :: Dump.Call
				table.insert(ring, call)
				if #ring > 64 then
					table.remove(ring, 1)
					cut = true
				end
			end
			table.insert(frames, { label = callee, back = back, call = call, outer = true })
			if #frames > 4096 then
				table.remove(frames, 1)
			end
		end
		for addr, block in blocks do
			if addr ~= 0 then
				blocks[addr] = function(): (number?, number?)
					enter(addr)
					local nextPc, turns = block()
					ran += turns or 1
					return nextPc, turns
				end
			end
		end
	end

	if program.rewrites then
		local arm = program.arch == "arm"
		unseen =
			Unseen.new(arm, program.data, program.dataBase, program.rewrites, blocks, cpu(), rt)
	end

	local beyond: (number, number) -> (() -> (number?, number?))? = if unseen
		then (unseen :: Unseen.Unseen).block
		else function()
			return nil
		end

	-- A bad jump is reported in the block that made it, not at its target.
	local jumpedFrom: number? = nil
	local maxTurns = opts.maxTurns
	local total, yields, from = 0, 0, pc
	local ok, err = pcall(function()
		local profile = opts.profile
		-- maxTurns is checked where the yield countdown runs out, so the loop does no extra work for it.
		local period = if maxTurns then math.min(yieldEvery, maxTurns) else yieldEvery
		local left, used, sinceYield = period, 0, 0
		while pc ~= 0 do
			local block = blocks[pc]
			if not block then
				local copy = original(program, mem, pc)
				if copy then
					local by = pc - pc % 2 - copy.entry
					local watch = unseen
					if watch then
						watch.copied(by, copy.base, copy.size)
						copyFirst, copyPast = copy.base + by, copy.base + copy.size + by
					end
					if blocks[copy.entry] then
						pc = copy.entry
						block = blocks[pc]
					end
				end
			end
			if not block then
				block = beyond(pc, from)
			end
			if not block then
				local message =
					string.format("lasm: jump to 0x%08x, which is not an instruction", pc)
				fault = { kind = "badJump", addr = pc, message = message }
				jumpedFrom = from
				error(message, 0)
			end
			-- A block that loops in its function says how many turns it ran.
			local nextPc, turns = block()
			if profile then
				-- Thumb code may be entered at an odd address.
				local entry = pc - pc % 2
				profile[entry] = (profile[entry] or 0) + (turns or 1)
			end
			left -= turns or 1
			if nextPc == nil then
				used += period - left
				left = period
				from = pc
				break
			end
			from = pc
			pc = nextPc
			if left <= 0 then
				used += period - left
				sinceYield += period - left
				if maxTurns and used >= maxTurns then
					local message = `lasm: stopped after {maxTurns} blocks`
					fault = { kind = "turns", number = maxTurns, message = message }
					pc = from
					error(message, 0)
				end
				if sinceYield >= yieldEvery then
					yield()
					yields += 1
					sinceYield = 0
				end
				left = period
			end
		end
		total = used + period - left
		if pc ~= 0 then
			return
		end
		-- Block 0 stores registers held in locals back into regs before the program ends.
		local exit = blocks[0]
		if exit then
			exit()
		end
		exitCode = Int32.signed(regs[setup.exit])
	end)
	flush()
	if not ok then
		local message = tostring(err)
		local unseenAt = if unseen then unseen.at() else nil
		local block = jumpedFrom or unseenAt or pc
		local position = rt.position
		local pos = if position and not jumpedFrom and not unseenAt then position() else nil
		local found, where = pcall(Dump.where, program, block, pos)
		if found and where then
			local report = opts.report
			if report then
				local state: Dump.State? = if position
					then { pos = pos, regs = regs, ring = ring, cut = cut, ran = ran, memory = mem }
					else nil
				local made, dump = pcall(
					Dump.crash,
					program,
					block,
					fault or classify(message),
					state,
					memorySize,
					opts.color
				)
				if made then
					report(dump)
				end
			end
			message ..= ` ({where})`
		elseif not string.find(message, "lasm: jump to", 1, true) then
			message ..= string.format(" (in block 0x%08x)", pc)
		end
		error(message, 0)
	end
	return {
		exitCode = exitCode or 0,
		turns = total,
		yields = yields,
		written = written,
		files = files.contents(),
		from = from,
	}
end

return run
