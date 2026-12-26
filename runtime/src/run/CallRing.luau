--!strict
const Types = require("./Types")
const DumpProgram = require("@lasm/dump/DumpProgram")

type Frame = { label: string, back: number, call: DumpProgram.Call, outer: boolean }

export type CallRing = { calls: { DumpProgram.Call }, cut: boolean }

const ROWS = 64
const DEEPEST = 4096

const function slots(debug: DumpProgram.Debug): (number, number)
	local arg, ret = 0, 0
	for slot, role in debug.roles or {} do
		if string.find(role, "1st argument", 1, true) then
			arg = slot
		end
		if string.find(role, "return value", 1, true) == 1 then
			ret = slot
		end
	end
	return arg, ret
end

export function new(
	program: Types.Program,
	regs: { [number]: number },
	blocks: { [number]: Types.Block },
	position: () -> number?
): CallRing
	const debug = program.debug :: DumpProgram.Debug
	const arg, ret = slots(debug)
	const returns, source = debug.calls or {}, debug.source or {}
	const self: CallRing = { calls = {}, cut = false }
	const frames: { Frame } = {}

	const names: { [number]: string } = {}
	const function name(addr: number): string
		local found = names[addr]
		if not found then
			found = DumpProgram.owner(program, addr) or string.format("0x%08x", addr)
			names[addr] = found
		end
		return found
	end

	const function row(callee: string, pos: number): DumpProgram.Call
		const caller = name(pos)
		const last = self.calls[#self.calls]
		if last and last.returned and last.label == callee and last.caller == caller then
			last.turns += 1
			last.returned = false
			return last
		end
		const call: DumpProgram.Call = {
			label = callee,
			caller = caller,
			line = source[pos] or 0,
			turns = 1,
			arg = regs[arg],
			returned = false,
		}
		table.insert(self.calls, call)
		if #self.calls > ROWS then
			table.remove(self.calls, 1)
			self.cut = true
		end
		return call
	end

	const function enter(addr: number)
		const top = frames[#frames]
		if top and addr == top.back then
			table.remove(frames)
			if top.outer then
				top.call.returned = true
				top.call.ret = regs[ret]
			end
			return
		end
		const pos = position()
		const back: number? = if pos then returns[pos] else nil
		if not pos or not back then
			return
		end
		const callee = name(addr)
		for k = #frames, 1, -1 do
			const call = frames[k].call
			if frames[k].label == callee then
				call.turns += 1
				table.insert(frames, { label = callee, back = back, call = call, outer = false })
				return
			end
		end
		table.insert(frames, { label = callee, back = back, call = row(callee, pos), outer = true })
		if #frames > DEEPEST then
			table.remove(frames, 1)
		end
	end

	-- Only debug builds pay for this: each block is wrapped, so the run loop stays the same.
	for addr, block in blocks do
		if addr ~= 0 then
			blocks[addr] = function(): (number?, number?)
				enter(addr)
				return block()
			end
		end
	end
	return self
end
