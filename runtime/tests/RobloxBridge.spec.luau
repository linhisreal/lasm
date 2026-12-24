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
	return part, bridge, mem, waited
end

local function writeString(mem: buffer, at: number, text: string): (number, number)
	buffer.writestring(mem, at, text)
	return at, #text
end

local function find(bridge: any, mem: buffer, path: string): number
	local at, len = writeString(mem, 0, path)
	local _, handle = bridge[0x1001]({ at, len }, mem)
	return handle
end

local function property(mem: buffer, handle: number, name: string): { number }
	local at, len = writeString(mem, 64, name)
	return { handle, at, len, 128 }
end

return {
	find_walks_path = function()
		local _, bridge, mem = setup()
		expect.eq(find(bridge, mem, "Workspace.Part"), 1)
		expect.eq(find(bridge, mem, "Workspace.Missing"), 0)
	end,

	find_reuses_handles = function()
		local _, bridge, mem = setup()
		local first = find(bridge, mem, "Workspace.Part")
		expect.eq(find(bridge, mem, "Workspace.Part"), first)
		expect.eq(find(bridge, mem, "Workspace"), first + 1)
	end,

	setnum_sets_property = function()
		local part, bridge, mem = setup()
		local handle = find(bridge, mem, "Workspace.Part")
		buffer.writef64(mem, 128, 0.5)
		local keepGoing, result = bridge[0x1003](property(mem, handle, "Transparency"), mem)
		expect.eq(keepGoing, true)
		expect.eq(result, nil)
		expect.eq(part.Transparency, 0.5)
	end,

	getnum_writes_f64 = function()
		local part, bridge, mem = setup()
		part.Transparency = 0.25
		local handle = find(bridge, mem, "Workspace.Part")
		local stored = {}
		bridge[0x1002](property(mem, handle, "Transparency"), mem, function(addr, size)
			table.insert(stored, { addr, size })
			return addr
		end)
		expect.eq(buffer.readf64(mem, 128), 0.25)
		expect.eq(stored[1][1], 128)
		expect.eq(stored[1][2], 8)
	end,

	setvec3_uses_env_constructor = function()
		local part, bridge, mem = setup()
		local handle = find(bridge, mem, "Workspace.Part")
		buffer.writef64(mem, 128, 1)
		buffer.writef64(mem, 136, 2)
		buffer.writef64(mem, 144, 3)
		bridge[0x1004](property(mem, handle, "Position"), mem)
		expect.eq(part.Position.x, 1)
		expect.eq(part.Position.y, 2)
		expect.eq(part.Position.z, 3)
	end,

	wait_takes_milliseconds = function()
		local _, bridge, mem, waited = setup()
		bridge[0x1000]({ 250 }, mem)
		expect.eq(waited[1], 0.25)
	end,

	bad_handle_errors = function()
		local _, bridge, mem = setup()
		expect.errors(function()
			bridge[0x1003](property(mem, 7, "Transparency"), mem)
		end, "lasm: invalid instance handle 7")
	end,
}
