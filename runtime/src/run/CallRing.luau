--!strict
local Dump = require("../dump/Dump")
local Types = require("./Types")

-- `call` is the row of the ring the frame counts in, and `outer` marks the frame that ends it.
type Frame = { label: string, back: number, call: Dump.Call, outer: boolean }

-- `cut` says older calls fell out.
export type CallRing = { calls: { Dump.Call }, cut: boolean }

local ROWS = 64
local DEEPEST = 4096

local CallRing = {}

local function slots(debug: Dump.Debug): (number, number)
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

function CallRing.new(
	program: Types.Program,
	regs: { [number]: number },
	blocks: { [number]: Types.Block },
	position: () -> number?
): CallRing
	local debug = program.debug :: Dump.Debug
	local arg, ret = slots(debug)
	local returns, source = debug.calls or {}, debug.source or {}
	local self: CallRing = { calls = {}, cut = false }
	local frames: { Frame } = {}

	local names: { [number]: string } = {}
	local function name(addr: number): string
		local found = names[addr]
		if not found then
			found = Dump.owner(program, addr) or string.format("0x%08x", addr)
			names[addr] = found
		end
		return found
	end

	local function row(callee: string, pos: number): Dump.Call
		local caller = name(pos)
		local last = self.calls[#self.calls]
		if last and last.returned and last.label == callee and last.caller == caller then
			last.turns += 1
			last.returned = false
			return last
		end
		local call: Dump.Call = {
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
		local pos = position()
		local back: number? = if pos then returns[pos] else nil
		if not pos or not back then
			return
		end
		local callee = name(addr)
		for k = #frames, 1, -1 do
			local call = frames[k].call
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

return CallRing
