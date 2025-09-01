--!strict
local Runtime = require("../src")
local expect = require("./expect")

local Memory = Runtime.Memory

return {
	places_data = function()
		local mem = Memory.new(0x2000, 0x1000, "hi", 4)
		expect.eq(buffer.readstring(mem, 0x1000, 2), "hi")
		for addr = 0x1002, 0x1005 do
			expect.eq(buffer.readu8(mem, addr), 0)
		end
	end,
	too_small_errors = function()
		expect.errors(function()
			Memory.new(0x1001, 0x1000, "hi", 0)
		end, "lasm: program data (2 bytes) does not fit in 4097 bytes of memory")
	end,
}
