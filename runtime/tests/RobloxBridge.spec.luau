--!strict
local Runtime = require("../src")
local expect = require("./expect")

local function fakeInstance(children: { [string]: any }?): any
	local inst = { children = children or {} }
	function inst.FindFirstChild(self: any, name: string): any
		return self.children[name]
	end
	return inst
end

local function setup()
	local part = fakeInstance()
	part.Transparency = 0
	local root = fakeInstance({ Workspace = fakeInstance({ Part = part }) })
	local waited = {}
	local bridge = Runtime.RobloxBridge.new({
		root = root,
		wait = function(seconds)
			table.insert(waited, seconds)
		end,
		vector3 = function(x, y, z)
			return { x = x, y = y, z = z }
		end,
	})
	local mem = buffer.create(256)
	local regs: { [number]: number } = {}
	for i = 0, 31 do
		regs[i] = 0
	end
	return part, bridge, mem, regs, waited
end

local function writeString(mem: buffer, at: number, text: string): (number, number)
	buffer.writestring(mem, at, text)
	return at, #text
end

local function find(bridge: any, mem: buffer, regs: { [number]: number }, path: string): number
	regs[10], regs[11] = writeString(mem, 0, path)
	bridge[0x1001](regs, mem)
	return regs[10]
end

return {
	find_walks_path = function()
		local _, bridge, mem, regs = setup()
		expect.eq(find(bridge, mem, regs, "Workspace.Part"), 1)
		expect.eq(find(bridge, mem, regs, "Workspace.Missing"), 0)
	end,

	find_reuses_handles = function()
		local _, bridge, mem, regs = setup()
		local first = find(bridge, mem, regs, "Workspace.Part")
		expect.eq(find(bridge, mem, regs, "Workspace.Part"), first)
		expect.eq(find(bridge, mem, regs, "Workspace"), first + 1)
	end,

	setnum_sets_property = function()
		local part, bridge, mem, regs = setup()
		local handle = find(bridge, mem, regs, "Workspace.Part")
		buffer.writef64(mem, 128, 0.5)
		regs[10] = handle
		regs[11], regs[12] = writeString(mem, 64, "Transparency")
		regs[13] = 128
		bridge[0x1003](regs, mem)
		expect.eq(part.Transparency, 0.5)
	end,

	getnum_writes_f64 = function()
		local part, bridge, mem, regs = setup()
		part.Transparency = 0.25
		regs[10] = find(bridge, mem, regs, "Workspace.Part")
		regs[11], regs[12] = writeString(mem, 64, "Transparency")
		regs[13] = 128
		bridge[0x1002](regs, mem)
		expect.eq(buffer.readf64(mem, 128), 0.25)
	end,

	setvec3_uses_env_constructor = function()
		local part, bridge, mem, regs = setup()
		regs[10] = find(bridge, mem, regs, "Workspace.Part")
		regs[11], regs[12] = writeString(mem, 64, "Position")
		buffer.writef64(mem, 128, 1)
		buffer.writef64(mem, 136, 2)
		buffer.writef64(mem, 144, 3)
		regs[13] = 128
		bridge[0x1004](regs, mem)
		expect.eq(part.Position.x, 1)
		expect.eq(part.Position.y, 2)
		expect.eq(part.Position.z, 3)
	end,

	wait_takes_milliseconds = function()
		local _, bridge, mem, regs, waited = setup()
		regs[10] = 250
		bridge[0x1000](regs, mem)
		expect.eq(waited[1], 0.25)
	end,

	bad_handle_errors = function()
		local _, bridge, mem, regs = setup()
		regs[10] = 7
		regs[11], regs[12] = writeString(mem, 64, "Transparency")
		expect.errors(function()
			bridge[0x1003](regs, mem)
		end, "lasm: invalid instance handle 7")
	end,
}
