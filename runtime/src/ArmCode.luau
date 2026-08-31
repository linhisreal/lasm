--!strict
-- Runs ARM machine code from memory, for code a program writes or changes itself.
local A32 = require("./A32")
local A32Vector = require("./A32Vector")
local A64 = require("./A64")
local A64Pointers = require("./A64Pointers")
local A64Tags = require("./A64Tags")
local Arm32 = require("./Arm32")
local ArmState = require("./ArmState")
local ScalableState = require("./ScalableState")
local Thumb = require("./Thumb")

type Step = ArmState.Step

local SLICE = 64
local IT = ArmState.IT

-- `starts` says whether an address holds an instruction; `at` gives the one running.
type Runner = { run: (number) -> number, starts: (number) -> boolean, at: () -> number }

local ArmCode = {}

-- What an instruction does depends on SME's mode and the lengths of vectors, which only change
-- between runs.
local function mode(cpu: ArmState.Cpu): number
	local now, lengths = cpu.r[ScalableState.SVCR] or 0, cpu.lengths
	return if lengths then now + 4 * lengths.normal + 0x10000 * lengths.streaming else now
end

local function unknown(code: number, pc: number, digits: string): never
	local text = "lasm: can't run the instruction 0x" .. digits .. " at 0x%08x"
	error(string.format(text, code, pc), 0)
end

-- Decoded once, and again when the word there has changed.
local function wide(cpu: ArmState.Cpu, decode: (number, number) -> Step?): Runner
	local m, at = cpu.m, cpu.at
	local seen: { [number]: { codes: { [number]: number }, steps: { [number]: Step } } } = {}
	local now = 0
	return {
		run = function(pc)
			local key = mode(cpu)
			local cache = seen[key] or { codes = {}, steps = {} }
			seen[key] = cache
			local codes, steps = cache.codes, cache.steps
			while true do
				now = pc
				local code = buffer.readu32(m, at(pc, 0, 4))
				if codes[pc] ~= code then
					codes[pc], steps[pc] = code, decode(code, pc) or unknown(code, pc, "%08x")
				end
				local to = steps[pc]()
				if to then
					return to
				end
				pc += 4
			end
		end,
		starts = function(pc)
			return pc % 4 == 0
				and pc + 4 <= buffer.len(m)
				and decode(buffer.readu32(m, pc), pc) ~= nil
		end,
		at = function()
			return now
		end,
	}
end

-- Thumb code is 2 or 4 bytes long, and an `it` block changes what follows it.
local function thumb(cpu: ArmState.Cpu, decode: (number, number, number) -> Step?): Runner
	local r, m, at = cpu.r, cpu.m, cpu.at
	local codes: { [number]: number } = {}
	local steps: { [number]: Step } = {}
	local now = 0
	local function fetch(pc: number): (number, number)
		local half = buffer.readu16(m, at(pc, 0, 2))
		if half < 0xE800 then
			return half, 2
		end
		return half * 0x10000 + buffer.readu16(m, at(pc, 2, 2)), 4
	end
	return {
		run = function(pc)
			pc -= 1
			while true do
				now = pc
				local code, size = fetch(pc)
				local state = r[IT]
				local key = state * 0x100000000 + code
				if codes[pc] ~= key then
					local step = decode(code, pc, state)
					if not step then
						unknown(code, pc, if size == 2 then "%04x" else "%08x")
					end
					codes[pc], steps[pc] = key, step
				end
				if state ~= 0 then
					r[IT] = if state % 8 == 0 then 0 else state - state % 32 + state * 2 % 32
				end
				local to = steps[pc]()
				if to then
					return to
				end
				pc += size
			end
		end,
		starts = function(pc)
			if pc + 3 > buffer.len(m) then
				return false
			end
			return decode((fetch(pc - 1)), pc - 1, 0) ~= nil
		end,
		at = function()
			return now
		end,
	}
end

local function decoder(cpu: ArmState.Cpu): (number, number) -> Step?
	local decode = if cpu.tags then A64Tags.new(cpu, cpu.tags) else A64.new(cpu)
	return if cpu.signed then A64Pointers.new(cpu.r, decode) else decode
end

--- Runs one AArch64 instruction that doesn't use its own address, given by its machine code.
function ArmCode.steps(cpu: ArmState.Cpu): (code: number) -> ()
	cpu.r[ArmState.ZERO], cpu.r[ArmState.ZERO + 1] = 0, 0
	local decode = decoder(cpu)
	local seen: { [number]: { [number]: Step } } = {}
	return function(code)
		local key = mode(cpu)
		local steps = seen[key] or {}
		seen[key] = steps
		local step = steps[code]
		if not step then
			step = decode(code, 0) or unknown(code, 0, "%08x")
			steps[code] = step
		end
		step()
	end
end

--- `run(pc)` goes on until a jump to an address `compiled` knows, the end of the program or a
--- slice of jumps, and gives the next address and how many jumps it made. With `isThumb` the
--- code is A32, or Thumb at an odd address and where `isThumb` says so.
function ArmCode.new(
	cpu: ArmState.Cpu,
	compiled: (number) -> boolean,
	isThumb: ((number) -> boolean)?
): {
	run: (number) -> (number?, number),
	starts: (number) -> boolean,
	at: () -> number,
}
	local r = cpu.r
	r[ArmState.ZERO], r[ArmState.ZERO + 1], r[IT] = 0, 0, 0
	local even: Runner, odd: Runner
	if isThumb then
		local core = Arm32.new(cpu)
		local vector = A32Vector.new(cpu, core)
		even = wide(cpu, A32.new(cpu, core, vector))
		odd = thumb(cpu, Thumb.new(cpu, core, vector))
	else
		even = wide(cpu, decoder(cpu))
		odd = even
	end
	-- lasm gives the address of Thumb code without the low bit.
	local function entered(pc: number): number
		return if isThumb and pc % 2 == 0 and isThumb(pc) then pc + 1 else pc
	end
	local evenRun, oddRun = even.run, odd.run
	local last = even

	return {
		run = function(pc)
			for turns = 1, SLICE do
				pc = entered(pc)
				if pc % 2 == 1 then
					last = odd
					pc = oddRun(pc)
				else
					last = even
					pc = evenRun(pc)
				end
				if pc == ArmState.ENDED then
					return nil, turns
				elseif pc == 0 or compiled(pc) then
					return pc, turns
				end
			end
			return pc, SLICE
		end,
		starts = function(pc)
			pc = entered(pc)
			return if pc % 2 == 1 then odd.starts(pc) else even.starts(pc)
		end,
		at = function()
			return last.at()
		end,
	}
end

return ArmCode
