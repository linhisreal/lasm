--!strict
local Errno = require("../src/system/Errno")
local Pages = require("../src/system/Pages")
local Rights = require("../src/system/Rights")
local expect = require("./expect")

local PAGE = 4096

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
		expect.eq(pages.map(0, 0x2F000, 0x22), Errno.ENOMEM)
		expect.eq(pages.map(0, 0x2E000, 0x22), 0x2000)
		expect.eq(pages.map(0, 1, 0x22), Errno.ENOMEM)
		expect.eq(pages.brk(0x2001), 0x2000)
		expect.eq(made(0x12000).map(0, 1, 0x22), Errno.ENOMEM)
	end,

	["a fixed mapping can't cover the program's own data"] = function()
		local pages = made()
		expect.eq(pages.map(0x1000, 1, 0x32), Errno.ENOMEM)
		expect.eq(pages.map(0x2001, 1, 0x32), Errno.EINVAL)
		expect.eq(pages.map(0x2000, 1, 0x32), 0x2000)
	end,

	["a mapping that can't grow in place moves with what it holds"] = function()
		local pages, mem = made()
		local a = pages.map(0, PAGE, 0x22)
		local b = pages.map(a + PAGE, PAGE, 0x22)
		expect.eq(b, a + PAGE)
		buffer.writeu32(mem, a, 42)
		expect.eq(pages.remap(a, PAGE, 2 * PAGE, 0, 0), Errno.ENOMEM)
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
		expect.eq(pages.remap(a, PAGE, PAGE, 3, b), Errno.EFAULT)
		expect.eq(pages.remap(b, PAGE, PAGE, 2, a), Errno.EINVAL)
		expect.eq(pages.remap(b, PAGE, PAGE, 3, a + 1), Errno.EINVAL)
		expect.eq(pages.remap(b, 2 * PAGE, 2 * PAGE, 3, b + PAGE), Errno.EINVAL)
		expect.eq(pages.remap(b, PAGE, PAGE, 3, 0x1000), Errno.ENOMEM)
	end,

	["MREMAP_DONTUNMAP leaves zeros behind"] = function()
		local pages, mem = made()
		local a = pages.map(0, PAGE, 0x22)
		buffer.writeu32(mem, a, 42)
		local b = pages.remap(a, PAGE, PAGE, 5, 0)
		expect.eq(buffer.readu32(mem, b), 42)
		expect.eq(buffer.readu32(mem, a), 0)
		expect.eq(pages.remap(a, PAGE, 2 * PAGE, 5, 0), Errno.EINVAL)
		expect.eq(pages.map(a, PAGE, 0x100022), Errno.EEXIST)
	end,

	["pages remember what they allow until they are handed out again"] = function()
		local limit: number? = nil
		local mem = buffer.create(0x40000)
		local rights = Rights.new(0x40000, nil, nil, function(addr)
			limit = addr
		end)
		local pages = Pages.new(mem, 0x1234, function()
			return 0x40000
		end, rights)
		local a = pages.map(0, 2 * PAGE, 0x22, "read")
		expect.eq(limit, a)
		expect.eq((rights.stops(a + PAGE - 2, 4, false)), nil)
		expect.eq((rights.stops(a, 1, true)), "read")
		local b = pages.remap(a, 2 * PAGE, PAGE, 1, 0)
		expect.eq(rights.get(b + PAGE), "gone")
		local right, at = rights.stops(b + PAGE - 2, 4, false)
		expect.eq(right == "gone" and at == b + PAGE, true)
		expect.eq(pages.map(a, 2 * PAGE, 0x32), a)
		expect.eq(limit, nil)
		pages.brk(0x4000)
		pages.brk(0x2800)
		expect.eq(limit, 0x3000)
		pages.brk(0x4000)
		expect.eq(limit, nil)
	end,

	["the pages with .rodata keep their own rules"] = function()
		local rights = Rights.new(0x40000, { base = 0x2100, size = 0x1000 }, nil, function() end)
		rights.set(0x1000, 4 * PAGE, "none")
		expect.eq(rights.get(0x1000), "none")
		expect.eq(rights.get(0x3000), nil)
		expect.eq(rights.get(0x4000), "none")
	end,
} :: { [string]: () -> () }
