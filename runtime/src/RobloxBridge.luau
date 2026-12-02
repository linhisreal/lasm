--!strict
local Syscalls = require("./Syscalls")

type Handler = Syscalls.Handler

-- Roblox globals come in through env so the runtime still loads in Lune, where they don't exist.
export type BridgeEnv = {
	root: any,
	wait: (seconds: number) -> (),
	vector3: (x: number, y: number, z: number) -> any,
}

local RobloxBridge = {}

function RobloxBridge.new(env: BridgeEnv): { [number]: Handler }
	local handles: { any } = {}
	local handleOf: { [any]: number } = {}

	local function instance(handle: number): any
		local inst = handles[handle]
		if inst == nil then
			error(`lasm: invalid instance handle {handle}`, 0)
		end
		return inst
	end

	local function property(regs: { [number]: number }, mem: buffer): (any, string)
		return instance(regs[10]), buffer.readstring(mem, regs[11], regs[12])
	end

	return {
		[0x1000] = function(regs)
			env.wait(regs[10] / 1000)
			return true
		end,
		[0x1001] = function(regs, mem)
			local node = env.root
			for name in string.gmatch(buffer.readstring(mem, regs[10], regs[11]), "[^%.]+") do
				node = node:FindFirstChild(name)
				if node == nil then
					break
				end
			end
			if node == nil then
				regs[10] = 0
			elseif handleOf[node] then
				regs[10] = handleOf[node]
			else
				table.insert(handles, node)
				handleOf[node] = #handles
				regs[10] = #handles
			end
			return true
		end,
		[0x1002] = function(regs, mem)
			local inst, name = property(regs, mem)
			buffer.writef64(mem, regs[13], inst[name])
			return true
		end,
		[0x1003] = function(regs, mem)
			local inst, name = property(regs, mem)
			inst[name] = buffer.readf64(mem, regs[13])
			return true
		end,
		[0x1004] = function(regs, mem)
			local inst, name = property(regs, mem)
			local at = regs[13]
			inst[name] = env.vector3(
				buffer.readf64(mem, at),
				buffer.readf64(mem, at + 8),
				buffer.readf64(mem, at + 16)
			)
			return true
		end,
	}
end

return RobloxBridge
