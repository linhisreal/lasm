--!strict
local Errno = require("../src/system/Errno")
local Jobs = require("../src/run/Jobs")
local Threads = require("../src/run/Threads")
local expect = require("./expect")

local WORD, CELL = 64, 128

local function world()
	local mem = buffer.create(256)
	local now, yields = 0, 0
	local threads = Threads.new({
		mem = mem,
		clock = function()
			return now
		end,
		yield = function()
			yields += 1
			now += 1
		end,
		ended = function()
			return false
		end,
		stop = function() end,
	})
	return threads, mem, function()
		return yields
	end
end

return {
	["a wait ends when another thread wakes it"] = function()
		local threads, mem = world()
		local order = {}
		threads.start(1, CELL, function()
			table.insert(order, "thread")
			buffer.writeu32(mem, WORD, 1)
			expect.eq(threads.wake(WORD, 1), 1)
		end)
		expect.eq(threads.wait(WORD, 0, nil), 0)
		table.insert(order, "main")
		expect.eq(table.concat(order, " "), "thread main")
		expect.eq(threads.wait(WORD, 0, nil), Errno.EAGAIN)
	end,
	["a wait that nobody can end is a deadlock"] = function()
		local threads = world()
		expect.eq(threads.wait(WORD, 0, nil), Errno.EDEADLK)
	end,
	["a wait and a sleep end in time"] = function()
		local threads, _, yields = world()
		expect.eq(threads.wait(WORD, 0, 5), Errno.ETIMEDOUT)
		expect.eq(yields(), 5)
		expect.eq(threads.sleep(7), 0)
		expect.eq(yields(), 7)
	end,
	["a switch ends an exclusive access"] = function()
		local threads, mem = world()
		threads.start(1, CELL, function() end)
		buffer.writeu32(mem, CELL, 77)
		threads.switch()
		expect.eq(buffer.readu32(mem, CELL), 0)
		expect.eq(threads.alone(), true)
	end,
	["a thread away leaves the others their turns"] = function()
		local threads = world()
		local back: () -> ()
		threads.start(1, CELL, function()
			threads.switch()
			back()
		end)
		threads.away(function(done)
			back = done
		end)
		threads.switch()
		expect.eq(threads.alone(), true)
	end,
	["a job's changes leave the bytes beside them alone"] = function()
		local before, after, mem = buffer.create(9000), buffer.create(9000), buffer.create(9000)
		buffer.writeu8(after, 1, 5)
		buffer.writeu32(after, 8192, 0xAABBCCDD)
		buffer.writeu8(mem, 0, 9)
		buffer.writeu8(mem, 100, 3)
		local changes = Jobs.compare(before, after)
		expect.eq(buffer.len(changes), 24)
		Jobs.apply(changes, mem)
		expect.eq(buffer.readu32(mem, 0), 0x509)
		expect.eq(buffer.readu8(mem, 100), 3)
		expect.eq(buffer.readu32(mem, 8192), 0xAABBCCDD)
	end,
}
