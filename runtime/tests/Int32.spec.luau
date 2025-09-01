--!strict
local Runtime = require("../src")
local expect = require("./expect")

local Int32 = Runtime.Int32

return {
	mul = function()
		expect.eq(Int32.mul(0xFFFFFFFF, 0xFFFFFFFF), 1)
		expect.eq(Int32.mul(0x10000, 0x10000), 0)
		expect.eq(Int32.mul(123456789, 987654321), 0xFBFF5385)
	end,
	mulh = function()
		expect.eq(Int32.mulh(0xFFFFFFFF, 0xFFFFFFFF), 0)
		expect.eq(Int32.mulh(0x80000000, 0x80000000), 0x40000000)
	end,
	mulhu = function()
		expect.eq(Int32.mulhu(0xFFFFFFFF, 0xFFFFFFFF), 0xFFFFFFFE)
	end,
	mulhsu = function()
		expect.eq(Int32.mulhsu(0xFFFFFFFF, 0xFFFFFFFF), 0xFFFFFFFF)
	end,
	div = function()
		expect.eq(Int32.div(0xFFFFFFF9, 2), 0xFFFFFFFD)
		expect.eq(Int32.div(5, 0), 0xFFFFFFFF)
		expect.eq(Int32.div(0x80000000, 0xFFFFFFFF), 0x80000000)
	end,
	divu = function()
		expect.eq(Int32.divu(5, 0), 0xFFFFFFFF)
		expect.eq(Int32.divu(0xFFFFFFFF, 2), 0x7FFFFFFF)
		expect.eq(Int32.divu(0xFFFFFFFF, 0xFFFFFFFE), 1)
	end,
	rem = function()
		expect.eq(Int32.rem(0xFFFFFFF9, 2), 0xFFFFFFFF)
		expect.eq(Int32.rem(5, 0), 5)
		expect.eq(Int32.rem(0x80000000, 0xFFFFFFFF), 0)
	end,
	remu = function()
		expect.eq(Int32.remu(5, 0), 5)
		expect.eq(Int32.remu(7, 3), 1)
	end,
	signed = function()
		expect.eq(Int32.signed(0xFFFFFFFF), -1)
		expect.eq(Int32.signed(0x7FFFFFFF), 0x7FFFFFFF)
	end,
}
