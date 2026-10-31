--!strict
local Pages = require("../src/Pages")
local expect = require("./expect")

local PAGE = 4096
local ENOMEM, EFAULT, EINVAL = 4294967296 - 12, 4294967296 - 14, 4294967296 - 22

local function made(stack: number?): (Pages.Pages, buffer)
	local mem = buffer.create(0x40000)
	return Pages.new(mem, 0x1234, function()
		return stack or 0x40000
	end), mem
end

return {
	["the heap starts on a page and stops where the stack's room begins"] = function()
		local pages = made()
		expect.eq(pages.brk(0), 0x2000)
		expect.eq(pages.brk(0x30000), 0x30000)
		expect.eq(pages.brk(0x30001), 0x30000)
		expect.eq(pages.brk(0x1FFF), 0x30000)
		expect.eq(pages.brk(0x2000), 0x2000)
	end,

	["pages a mapping gives back are used again, and are zero"] = function()
		local pages, mem = made()
		local a = pages.map(0, 5 * PAGE, 0x22)
		buffer.fill(mem, a, 7, 5 * PAGE)
		expect.eq(pages.unmap(a, 5 * PAGE), 0)
		local b = pages.map(0, 5 * PAGE, 0x22)
		expect.eq(b, a)
		expect.eq(buffer.readu32(mem, b + PAGE), 0)
	end,

	["a mapping that fits nowhere gives ENOMEM"] = function()
		local pages = made()
		expect.eq(pages.map(0, 0x2F000, 0x22), ENOMEM)
		expect.eq(pages.map(0, 0x2E000, 0x22), 0x2000)
		expect.eq(pages.map(0, 1, 0x22), ENOMEM)
		expect.eq(pages.brk(0x2001), 0x2000)
		expect.eq(made(0x12000).map(0, 1, 0x22), ENOMEM)
	end,

	["a fixed mapping can't cover the program's own data"] = function()
		local pages = made()
		expect.eq(pages.map(0x1000, 1, 0x32), ENOMEM)
		expect.eq(pages.map(0x2001, 1, 0x32), EINVAL)
		expect.eq(pages.map(0x2000, 1, 0x32), 0x2000)
	end,

	["a mapping that can't grow in place moves with what it holds"] = function()
		local pages, mem = made()
		local a = pages.map(0, PAGE, 0x22)
		local b = pages.map(a + PAGE, PAGE, 0x22)
		expect.eq(b, a + PAGE)
		buffer.writeu32(mem, a, 42)
		expect.eq(pages.remap(a, PAGE, 2 * PAGE, 0, 0), ENOMEM)
		local c = pages.remap(a, PAGE, 2 * PAGE, 1, 0)
		expect.eq(c ~= a and buffer.readu32(mem, c) == 42, true)
		expect.eq(pages.map(0, PAGE, 0x22), a)
	end,

	["a mapping moves to the address asked for, over what was there"] = function()
		local pages, mem = made()
		local a = pages.map(0x4000, 2 * PAGE, 0x32)
		local b = pages.map(0x8000, 2 * PAGE, 0x32)
		buffer.writeu32(mem, a, 1)
		buffer.writeu32(mem, a + PAGE, 2)
		buffer.writeu32(mem, b + PAGE, 3)
		expect.eq(pages.remap(a, 2 * PAGE, PAGE, 3, b), b)
		expect.eq(buffer.readu32(mem, b), 1)
		expect.eq(buffer.readu32(mem, b + PAGE), 3)
		expect.eq(pages.remap(a, PAGE, PAGE, 3, b), EFAULT)
		expect.eq(pages.remap(b, PAGE, PAGE, 2, a), EINVAL)
		expect.eq(pages.remap(b, PAGE, PAGE, 3, a + 1), EINVAL)
		expect.eq(pages.remap(b, 2 * PAGE, 2 * PAGE, 3, b + PAGE), EINVAL)
		expect.eq(pages.remap(b, PAGE, PAGE, 3, 0x1000), ENOMEM)
	end,

	["MREMAP_DONTUNMAP leaves zeros behind"] = function()
		local pages, mem = made()
		local a = pages.map(0, PAGE, 0x22)
		buffer.writeu32(mem, a, 42)
		local b = pages.remap(a, PAGE, PAGE, 5, 0)
		expect.eq(buffer.readu32(mem, b), 42)
		expect.eq(buffer.readu32(mem, a), 0)
		expect.eq(pages.remap(a, PAGE, 2 * PAGE, 5, 0), EINVAL)
		expect.eq(pages.map(a, PAGE, 0x100022), 4294967296 - 17)
	end,
} :: { [string]: () -> () }
