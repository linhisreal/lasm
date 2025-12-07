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

	local function property(args: { number }, mem: buffer): (any, string)
		return instance(args[1]), buffer.readstring(mem, args[2], args[3])
	end

	return {
		[0x1000] = function(args)
			env.wait(args[1] / 1000)
			return true, nil
		end,
		[0x1001] = function(args, mem)
			local node = env.root
			for name in string.gmatch(buffer.readstring(mem, args[1], args[2]), "[^%.]+") do
				node = node:FindFirstChild(name)
				if node == nil then
					break
				end
			end
			if node == nil then
				return true, 0
			elseif not handleOf[node] then
				table.insert(handles, node)
				handleOf[node] = #handles
			end
			return true, handleOf[node]
		end,
		[0x1002] = function(args, mem, store)
			local inst, name = property(args, mem)
			buffer.writef64(mem, store(args[4], 8), inst[name])
			return true, nil
		end,
		[0x1003] = function(args, mem)
			local inst, name = property(args, mem)
			inst[name] = buffer.readf64(mem, args[4])
			return true, nil
		end,
		[0x1004] = function(args, mem)
			local inst, name = property(args, mem)
			local at = args[4]
			inst[name] = env.vector3(
				buffer.readf64(mem, at),
				buffer.readf64(mem, at + 8),
				buffer.readf64(mem, at + 16)
			)
			return true, nil
		end,
	}
end

return RobloxBridge
