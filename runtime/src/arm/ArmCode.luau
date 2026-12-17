--!strict
const A32 = require("./A32")
const A32Vector = require("./A32Vector")
const A64 = require("./A64")
const A64Pointers = require("./A64Pointers")
const A64Tags = require("./A64Tags")
const Arm32 = require("./Arm32")
const ArmState = require("./ArmState")
const Thumb = require("./Thumb")
const ScalableState = require("./scalable/ScalableState")

type Step = ArmState.Step

const SLICE = 64
const IT = ArmState.IT

type Runner = { run: (number) -> number, starts: (number) -> boolean, at: () -> number }

const function mode(cpu: ArmState.Cpu): number
	-- What an instruction does depends on SME's mode and lengths, which change only between runs.
	const now, lengths = cpu.r[ScalableState.SVCR] or 0, cpu.lengths
	return if lengths then now + 4 * lengths.normal + 0x10000 * lengths.streaming else now
end

const function unknown(code: number, pc: number, digits: string): never
	const text = "lasm: can't run the instruction 0x" .. digits .. " at 0x%08x"
	error(string.format(text, code, pc), 0)
end

const function wide(cpu: ArmState.Cpu, decode: (number, number) -> Step?): Runner
	-- Decoded once, and again when the word there has changed.
	const m, at = cpu.m, cpu.at
	const seen: { [number]: { codes: { [number]: number }, steps: { [number]: Step } } } = {}
	local now = 0
	return {
		run = function(pc)
			const key = mode(cpu)
			const cache = seen[key] or { codes = {}, steps = {} }
			seen[key] = cache
			const codes, steps = cache.codes, cache.steps
			while true do
				now = pc
				const code = buffer.readu32(m, at(pc, 0, 4))
				if codes[pc] ~= code then
					codes[pc], steps[pc] = code, decode(code, pc) or unknown(code, pc, "%08x")
				end
				const to = steps[pc]()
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

const function thumb(cpu: ArmState.Cpu, decode: (number, number, number) -> Step?): Runner
	-- An `it` block changes what follows it.
	const r, m, at = cpu.r, cpu.m, cpu.at
	const codes: { [number]: number } = {}
	const steps: { [number]: Step } = {}
	local now = 0
	const function fetch(pc: number): (number, number)
		const half = buffer.readu16(m, at(pc, 0, 2))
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
				const code, size = fetch(pc)
				const state = r[IT]
				const key = state * 0x100000000 + code
				if codes[pc] ~= key then
					const step = decode(code, pc, state)
					if not step then
						unknown(code, pc, if size == 2 then "%04x" else "%08x")
					end
					codes[pc], steps[pc] = key, step
				end
				if state ~= 0 then
					r[IT] = if state % 8 == 0 then 0 else state - state % 32 + state * 2 % 32
				end
				const to = steps[pc]()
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

const function decoder(cpu: ArmState.Cpu): (number, number) -> Step?
	const decode = if cpu.tags then A64Tags.new(cpu, cpu.tags) else A64.new(cpu)
	return if cpu.signed then A64Pointers.new(cpu.r, decode) else decode
end

export function steps(cpu: ArmState.Cpu): (code: number) -> ()
	cpu.r[ArmState.ZERO], cpu.r[ArmState.ZERO + 1] = 0, 0
	const decode = decoder(cpu)
	const seen: { [number]: { [number]: Step } } = {}
	return function(code)
		const key = mode(cpu)
		const known = seen[key] or {}
		seen[key] = known
		local step = known[code]
		if not step then
			step = decode(code, 0) or unknown(code, 0, "%08x")
			known[code] = step
		end
		step()
	end
end

export function new(
	cpu: ArmState.Cpu,
	compiled: (number) -> boolean,
	isThumb: ((number) -> boolean)?
): {
	run: (number) -> (number?, number),
	starts: (number) -> boolean,
	at: () -> number,
	-- As `run` takes it, with the Thumb bit.
	exact: () -> number,
}
	const r = cpu.r
	r[ArmState.ZERO], r[ArmState.ZERO + 1], r[IT] = 0, 0, 0
	local even: Runner, odd: Runner
	if isThumb then
		const core = Arm32.new(cpu)
		const vector = A32Vector.new(cpu, core)
		even = wide(cpu, A32.new(cpu, core, vector))
		odd = thumb(cpu, Thumb.new(cpu, core, vector))
	else
		even = wide(cpu, decoder(cpu))
		odd = even
	end

	const function entered(pc: number): number
		-- lasm gives the address of Thumb code without the low bit.
		return if isThumb and pc % 2 == 0 and isThumb(pc) then pc + 1 else pc
	end

	const evenRun, oddRun = even.run, odd.run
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
		exact = function()
			return last.at() + if last == odd and odd ~= even then 1 else 0
		end,
	}
end
