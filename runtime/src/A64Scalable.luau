--!strict
-- SVE and SME, one instruction at a time, and what each mode of the CPU refuses.
local ArmState = require("./ArmState")
local ArmVector = require("./ArmVector")
local ScalableCode = require("./ScalableCode")
local ScalableFloats = require("./ScalableFloats")
local ScalableGroups = require("./ScalableGroups")
local ScalableLanes = require("./ScalableLanes")
local ScalableMemory = require("./ScalableMemory")
local ScalableMoves = require("./ScalableMoves")
local ScalablePredicates = require("./ScalablePredicates")
local ScalableState = require("./ScalableState")
local ScalableTiles = require("./ScalableTiles")
local ScalableWhole = require("./ScalableWhole")

type Step = ArmState.Step
type Operand = ScalableCode.Operand

local SVCR, TPIDR2 = ScalableState.SVCR, ScalableState.TPIDR2
local STREAMING, STORAGE = ScalableTiles.STREAMING, ScalableTiles.STORAGE
local BOTH = STREAMING + STORAGE

local extract = bit32.extract

-- SVE instructions streaming mode lacks, with those that take a lane's address from a vector.
local OUTSIDE: { [string]: boolean } = {}
for _, name in
	string.split(
		"adr bdep bext bgrp bfmmla compact fadda fexpa fmmla ftmad ftsmul ftssel histcnt histseg "
			.. "match nmatch smmla ummla usmmla aesd aese aesimc aesmc rax1 sm4e sm4ekey rdffr rdffrs "
			.. "setffr wrffr",
		" "
	)
do
	OUTSIDE[name] = true
end

-- These do to each 128 bits what the plain ones do to the register.
local ALIASES: { [string]: string } = {
	tblq = "tbl",
	tbxq = "tbx",
	uzpq1 = "uzp1",
	uzpq2 = "uzp2",
	zipq1 = "zip1",
	zipq2 = "zip2",
	dupq = "dup",
	extq = "ext",
}

-- Moves that stay within each 128 bits.
local OWN: { [string]: boolean } = { histseg = true, revd = true }

-- What SVE2.1 took from SME2's instructions on groups of vectors.
local SHARED: { [string]: boolean } = {
	sqcvtn = true,
	uqcvtn = true,
	sqcvtun = true,
	sqrshrn = true,
	uqrshrn = true,
	sqrshrun = true,
}

-- Masks and values of the NEON instructions streaming mode has: moves out of lane 0, and the
-- scalar reciprocal steps.
local VECTOR_MOVES = {
	{ 0xBFFFFC00, 0x0E012C00 },
	{ 0xBFFFFC00, 0x0E022C00 },
	{ 0xFFFFFC00, 0x4E042C00 },
	{ 0xFFFFFC00, 0x0E013C00 },
	{ 0xFFFFFC00, 0x0E023C00 },
	{ 0xFFFFFC00, 0x0E043C00 },
	{ 0xFFFFFC00, 0x4E083C00 },
}
local SCALAR_STEPS = {
	{ 0xFF20DC00, 0x5E20DC00 },
	{ 0xFF60DC00, 0x5E401C00 },
	{ 0xDFBFDC00, 0x5EA1D800 },
	{ 0xDFFFDC00, 0x5EF9D800 },
}

local A64Scalable = {}

local function isOneOf(code: number, forms: { { number } }): boolean
	for _, form in forms do
		if bit32.band(code, form[1]) == form[2] then
			return true
		end
	end
	return false
end

-- Whether streaming mode lacks an instruction outside SVE: NEON but for those above, and `fjcvtzs`.
local function isFixed(code: number): boolean
	if bit32.band(code, 0x9E000000) == 0x0E000000 then
		return not isOneOf(code, VECTOR_MOVES)
	elseif bit32.band(code, 0xDE000000) == 0x5E000000 then
		return not isOneOf(code, SCALAR_STEPS)
	end
	return bit32.band(code, 0xBE000000) == 0x0C000000
		or bit32.band(code, 0xFF000000) == 0xCE000000
		or bit32.band(code, 0xFFFFFC00) == 0x1E7E0000
end

-- Whether an instruction on floats and NEON's registers has no such register to write.
local function onlyReads(code: number): boolean
	local low, op = extract(code, 10, 6), extract(code, 16, 3)
	if bit32.band(code, 0x5F200000) == 0x1E200000 then
		-- `fccmp`, `fcmp`, then conversions and moves to a general register.
		return low % 4 == 1 or low == 8 or low == 0 and op ~= 2 and op ~= 3 and op ~= 7
	elseif bit32.band(code, 0x5F200000) == 0x1E000000 then
		return op // 2 % 2 == 0
	end
	-- `smov` and `umov`.
	local kind = bit32.band(code, 0xBFE0FC00)
	return kind == 0x0E002C00 or kind == 0x0E003C00
end

-- How many registers `ld1` to `ld4` fill, from their `opcode` bits.
local FILLS = { [0] = 4, [2] = 4, [4] = 3, [6] = 3, [7] = 1, [8] = 2, [10] = 2 }

-- What stops the program at an instruction the current mode has no use for.
local function refusal(name: string, ops: { Operand }, mode: number): string?
	local tile, byLane, quads = false, false, false
	local lookup, strided = false, false
	for _, op in ops do
		tile = tile or op.kind == "za"
		lookup = lookup or op.kind == "zt"
		strided = strided or op.kind == "z" and op.step > 1
		quads = quads or op.kind == "z" and op.bits == 128
		if op.kind == "mem" then
			local base, offset = op.base :: Operand, op.offset
			byLane = byLane or base.kind == "z" or offset ~= nil and offset.kind == "z"
		end
	end
	local first, second = ops[1], ops[2]
	if lookup and string.sub(name, 1, 4) ~= "luti" then
		return if mode >= STORAGE then nil else `lasm: \`{name}\` needs \`za\` on (\`smstart za\`)`
	elseif tile or lookup then
		if
			name == "zero" and not first.by
			or (name == "ldr" or name == "str") and first.bits == 0
		then
			return if mode >= STORAGE
				then nil
				else `lasm: \`{name}\` needs \`za\` on (\`smstart za\`)`
		elseif mode ~= BOTH then
			return `lasm: \`{name}\` needs streaming mode and \`za\` (\`smstart\`)`
		end
		return nil
	end
	local groups = strided
	if first and first.kind == "z" and ops[#ops].kind ~= "mem" then
		local narrows = string.find(name, "cvt") or string.find(name, "shr")
		groups = first.count > 1
			or narrows ~= nil
				and second.kind == "z"
				and second.count > 1
				and not (SHARED[name] and second.count == 2)
	end
	if groups and mode % 2 ~= STREAMING then
		return `lasm: \`{name}\` needs streaming mode (\`smstart sm\`)`
	end
	local start = string.sub(name, 1, 5)
	local outside = OUTSIDE[name]
		or byLane
		or string.sub(name, 1, 5) == "pmull" and quads
		or start == "ldff1"
		or start == "ldnf1"
		or start == "ld1ro"
		or name == "ld1q"
		or name == "st1q"
		or string.sub(name, 1, 6) == "ldnt1s"
	if outside and mode % 2 == STREAMING then
		return `lasm: \`{name}\` is illegal in streaming mode`
	end
	return nil
end

local function stop(message: string): Step
	return function()
		error(message, 0)
	end
end

type Decode = (name: string, ops: { Operand }) -> Step?
type Core = { decode: Decode, tiles: ScalableTiles.Tiles, clearUpper: (d: number) -> () }

-- The instructions as they work on vectors of `size` bytes.
local function core(
	cpu: ArmState.Cpu,
	vector: ArmVector.Vector,
	size: number,
	m: buffer,
	za: number
): Core
	local r = cpu.r
	local state = ScalableState.new(cpu, vector, size)
	local memory = ScalableMemory.new(state)
	local tiles = ScalableTiles.new(state, memory, m, za)
	local floats = ScalableFloats.new(state)
	local predicates, steps = ScalablePredicates.new(state)
	local moves, integers = ScalableMoves.new(state), ScalableLanes.new(state)

	local function single(name: string, ops: { Operand }): Step?
		return predicates(name, ops) or floats(name, ops) or moves(name, ops) or integers(name, ops)
	end

	-- Each 128 bits of a longer vector do by themselves what most instructions do.
	local parts: { (name: string, ops: { Operand }, moves: boolean) -> Step? } = {}
	for k = 0, if size > 16 then size // 16 - 1 else -1 do
		local part = ScalableState.new(cpu, vector, size, k)
		local floatsOf, movesOf, integersOf =
			ScalableFloats.new(part), ScalableMoves.new(part), ScalableLanes.new(part)
		table.insert(parts, function(name, ops, isMove)
			if isMove then
				return movesOf(name, ops)
			end
			return floatsOf(name, ops) or integersOf(name, ops)
		end)
	end

	local function parted(name: string, ops: { Operand }, isMove: boolean): Step?
		local each: { Step } = {}
		for _, decodePart in parts do
			local step = decodePart(name, ops, isMove)
			if not step then
				return nil
			end
			table.insert(each, step)
		end
		local on: { number } = {}
		for _, op in ops do
			if op.kind == "p" then
				table.insert(on, state.slot(op))
			end
		end
		return function()
			for k, step in each do
				for _, p in on do
					local word = r[p + (k - 1) // 2 * ScalableState.PART]
					r[p + ScalableState.COPY] = if k % 2 == 1
						then word % 0x10000
						else word // 0x10000
				end
				step()
			end
			return nil
		end
	end

	local function long(name: string, ops: { Operand }): Step?
		local first, second = ops[1], ops[2]
		if first and first.kind == "z" and second then
			local step = if OWN[name] then nil else predicates(name, ops) or moves(name, ops)
			if step then
				return step
			elseif name == "fmmla" and first.bits == 64 then
				return floats(name, ops)
			elseif string.find(name, "^[su]unpk") then
				return integers(name, ops)
			end
			return parted(name, ops, OWN[name] == true)
		end
		return single(name, ops)
	end
	local one = if size > 16 then long else single
	local quick = ScalableWhole.new(state, memory)
	local groups = ScalableGroups.new(state, memory, tiles, function(name, ops)
		local step = one(name, ops)
		return if step then quick(name, ops, step) else nil
	end, steps)

	return {
		tiles = tiles,
		clearUpper = state.clearUpper,
		decode = function(name, ops)
			local plain = ALIASES[name]
			if plain then
				return if size > 16 then parted(plain, ops, true) else single(plain, ops)
			end
			local step = groups(name, ops)
				or tiles.step(name, ops)
				or memory.step(name, ops)
				or one(name, ops)
			return if step then quick(name, ops, step) else step
		end,
	}
end

-- Whether an instruction works on SME's length outside streaming mode too.
local function isStreaming(name: string, ops: { Operand }): boolean
	for _, op in ops do
		if op.kind == "za" or op.kind == "zt" then
			return true
		end
	end
	return string.find(name, "s[vp]l$") ~= nil
end

function A64Scalable.new(cpu: ArmState.Cpu, vector: ArmVector.Vector)
	local r = cpu.r
	local lengths = cpu.lengths or { normal = 16, streaming = 16, longest = 16 }
	local longest = lengths.longest
	local own = cpu.za == nil
	local m = if own then buffer.create(longest * longest + ScalableTiles.ZT0) else cpu.m
	local za = if own then 0 else cpu.za :: number
	local decode = ScalableCode.new()
	local cores: { [number]: Core } = {}
	local function of(size: number): Core
		local found = cores[size] or core(cpu, vector, size, m, za)
		cores[size] = found
		return found
	end
	local clearUpper = of(longest).clearUpper

	local function enter(which: number, on: number)
		of(lengths.streaming).tiles.enter(which, on)
	end

	local scalable = {}

	--- What an instruction outside SVE does in streaming mode, if that stops the program.
	function scalable.refuses(code: number, pc: number): Step?
		if r[SVCR] % 2 == STREAMING and isFixed(code) then
			local text = "lasm: the instruction 0x%08x at 0x%08x is illegal in streaming mode"
			return stop(string.format(text, code, pc))
		end
		return nil
	end

	--- The step for an SVE or SME instruction, for the mode the CPU is in now.
	function scalable.decode(code: number): Step?
		local name, ops = decode(code)
		if not name then
			return nil
		end
		local refused = refusal(name, ops, r[SVCR])
		if refused then
			return stop(refused)
		end
		local streaming = r[SVCR] % 2 == STREAMING or isStreaming(name, ops)
		return of(if streaming then lengths.streaming else lengths.normal).decode(name, ops)
	end

	--- Zeros what is past the 128 bits of vector `n`.
	function scalable.clearUpper(n: number)
		clearUpper(ArmState.VECTORS + 4 * (n % 32))
	end

	--- `step`, which writes `count` registers from `first` on. What is past their 128 bits becomes 0.
	function scalable.clearing(step: Step, first: number, count: number): Step
		if longest == 16 then
			return step
		end
		return function()
			local to = step()
			for k = 0, count - 1 do
				scalable.clearUpper(first + k)
			end
			return to
		end
	end

	--- The same for an instruction on floats or NEON's registers.
	function scalable.neon(code: number, step: Step?): Step?
		if not step or longest == 16 or onlyReads(code) then
			return step
		end
		return scalable.clearing(step, extract(code, 0, 5), 1)
	end

	--- The same for `ld1` to `ld4` and the stores like them.
	function scalable.structure(code: number, step: Step?): Step?
		if not step or extract(code, 22) == 0 then
			return step
		end
		local count = if extract(code, 24) == 0
			then FILLS[extract(code, 12, 4)] or 0
			else 2 * extract(code, 13) + extract(code, 21) + 1
		return scalable.clearing(step, extract(code, 0, 5), count)
	end

	--- Linux ends streaming mode at a system call and keeps `za`.
	function scalable.leave()
		enter(STREAMING, 0)
	end

	--- `smstart`, `smstop` and moves to and from SME's registers. The code after a change of mode is
	--- decoded again.
	function scalable.system(code: number, pc: number): Step?
		local t = extract(code, 0, 5)
		if bit32.band(code, 0xFFFFF8FF) == 0xD503407F and extract(code, 9, 2) > 0 then
			local which, on = extract(code, 9, 2), extract(code, 8) == 1
			return function()
				enter(which, if on then which else 0)
				return pc + 4
			end
		end
		local from, to =
			if t == 31 then ArmState.ZERO else 2 * t, if t == 31 then ArmState.NONE else 2 * t
		local register = bit32.band(code, 0xFFFFFFE0)
		if register == 0xD53B4240 then
			return function()
				r[to], r[to + 1] = r[SVCR], 0
				return nil
			end
		elseif register == 0xD51B4240 then
			return function()
				enter(BOTH, r[from] % 4)
				return pc + 4
			end
		elseif register == 0xD53BD0A0 then
			return function()
				r[to], r[to + 1] = r[TPIDR2], r[TPIDR2 + 1]
				return nil
			end
		elseif register == 0xD51BD0A0 then
			return function()
				r[TPIDR2], r[TPIDR2 + 1] = r[from], r[from + 1]
				return nil
			end
		end
		return nil
	end

	return scalable
end

return A64Scalable
