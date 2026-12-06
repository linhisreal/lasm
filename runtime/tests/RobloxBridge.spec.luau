--!strict
const expect = require("./expect")
const Runtime = require("@lasm")

const function fakeInstance(children: { [string]: any }?): any
	const inst = { children = children or {} }
	function inst.FindFirstChild(self: any, name: string): any
		return self.children[name]
	end

	return inst
end

const function setup(): (any, any, buffer, { number })
	const part = fakeInstance()
	part.Transparency = 0
	const root = fakeInstance({ Workspace = fakeInstance({ Part = part }) })
	const waited: { number } = {}
	const bridge = Runtime.RobloxBridge.new({
		root = root,
		wait = function(seconds)
			table.insert(waited, seconds)
		end,
		vector3 = function(x, y, z)
			return { x = x, y = y, z = z }
		end,
	})
	const mem = buffer.create(256)
	return part, bridge, mem, waited
end

const function writeString(mem: buffer, at: number, text: string): (number, number)
	buffer.writestring(mem, at, text)
	return at, #text
end

const function find(bridge: any, mem: buffer, path: string): number
	const at, len = writeString(mem, 0, path)
	const _, handle = bridge[0x1001]({ at, len }, mem)
	return handle
end

const function property(mem: buffer, handle: number, name: string): { number }
	const at, len = writeString(mem, 64, name)
	return { handle, at, len, 128 }
end

return {
	find_walks_path = function()
		const _, bridge, mem = setup()
		expect.eq(find(bridge, mem, "Workspace.Part"), 1)
		expect.eq(find(bridge, mem, "Workspace.Missing"), 0)
	end,

	find_reuses_handles = function()
		const _, bridge, mem = setup()
		const first = find(bridge, mem, "Workspace.Part")
		expect.eq(find(bridge, mem, "Workspace.Part"), first)
		expect.eq(find(bridge, mem, "Workspace"), first + 1)
	end,

	setnum_sets_property = function()
		const part, bridge, mem = setup()
		const handle = find(bridge, mem, "Workspace.Part")
		buffer.writef64(mem, 128, 0.5)
		const keepGoing, result = bridge[0x1003](property(mem, handle, "Transparency"), mem)
		expect.eq(keepGoing, true)
		expect.eq(result, nil)
		expect.eq(part.Transparency, 0.5)
	end,

	getnum_writes_f64 = function()
		const part, bridge, mem = setup()
		part.Transparency = 0.25
		const handle = find(bridge, mem, "Workspace.Part")
		const stored = {}
		bridge[0x1002](property(mem, handle, "Transparency"), mem, function(addr, size)
			table.insert(stored, { addr, size })
			return addr
		end)
		expect.eq(buffer.readf64(mem, 128), 0.25)
		expect.eq(stored[1][1], 128)
		expect.eq(stored[1][2], 8)
	end,

	setvec3_uses_env_constructor = function()
		const part, bridge, mem = setup()
		const handle = find(bridge, mem, "Workspace.Part")
		buffer.writef64(mem, 128, 1)
		buffer.writef64(mem, 136, 2)
		buffer.writef64(mem, 144, 3)
		bridge[0x1004](property(mem, handle, "Position"), mem)
		expect.eq(part.Position.x, 1)
		expect.eq(part.Position.y, 2)
		expect.eq(part.Position.z, 3)
	end,

	wait_takes_milliseconds = function()
		const _, bridge, mem, waited = setup()
		bridge[0x1000]({ 250 }, mem)
		expect.eq(waited[1], 0.25)
	end,

	bad_handle_errors = function()
		const _, bridge, mem = setup()
		expect.errors(function()
			bridge[0x1003](property(mem, 7, "Transparency"), mem)
		end, "lasm: invalid instance handle 7")
	end,
}
