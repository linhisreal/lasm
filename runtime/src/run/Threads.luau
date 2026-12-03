--!strict
local Errno = require("../system/Errno")

-- What a thread waits for. The first one runs outside any coroutine, so `id` 0 has no `co`.
type Thread = {
	id: number,
	co: thread?,
	-- The futex it waits on, until when, and what the wait returned.
	at: number?,
	past: number?,
	result: number,
	waits: boolean,
	-- Whether it runs elsewhere meanwhile.
	away: boolean?,
	-- Whether its last turn was a whole one.
	long: boolean,
	-- What it wants done where the engine may suspend it, and what came of that.
	asked: (() -> ...any)?,
	answer: { [any]: any }?,
}

export type Threads = {
	start: (id: number, monitor: number, body: () -> ()) -> (),
	-- Both return what the system call does. A wait that nobody is left to end is EDEADLK.
	wait: (at: number, value: number, past: number?) -> number,
	wake: (at: number, count: number) -> number,
	interrupt: (id: number) -> (),
	sleep: (past: number) -> number,
	-- Gives the others a turn, and then the engine.
	pause: () -> (),
	switch: () -> (),
	-- Gives the engine a turn, but no other thread.
	hold: () -> (),
	-- Runs something that may suspend the caller, as Roblox's own functions do.
	outside: (act: () -> ...any) -> ...any,
	alone: () -> boolean,
	-- Whether the first thread runs.
	first: () -> boolean,
	-- Sets the thread aside until `back`, which `start` gets, is called.
	away: (start: (back: () -> ()) -> ()) -> (),
}

-- How many short turns go by before the engine gets one.
local SHORT_TURNS = 100

local Threads = {}

function Threads.new(
	options: {
		mem: buffer,
		clock: () -> number,
		yield: () -> (),
		-- Whether the program ended while another thread ran, which the first one has to hear about.
		ended: () -> boolean,
		stop: () -> (),
	}
): Threads
	local mem, clock, yield = options.mem, options.clock, options.yield
	local main: Thread = { id = 0, result = 0, waits = false, long = false }
	local others: { Thread } = {}
	local current = main
	local cell: number? = nil
	local short = 0

	local function clear()
		-- An exclusive store fails if another thread ran since the load.
		if cell then
			buffer.writeu32(mem, cell, 0)
		end
	end

	local function wakeUp(thread: Thread, result: number)
		thread.waits, thread.at, thread.past, thread.result = false, nil, nil, result
	end

	local function late(thread: Thread)
		local past = thread.past
		if thread.waits and past and clock() >= past then
			wakeUp(thread, if thread.at then Errno.ETIMEDOUT else 0)
		end
	end

	local function resume(thread: Thread)
		local co = thread.co :: thread
		clear()
		current = thread
		local ok, err = coroutine.resume(co)
		while ok and thread.asked do
			local act = thread.asked :: () -> ...any
			thread.asked = nil
			current = main
			thread.answer = table.pack(act())
			current = thread
			ok, err = coroutine.resume(co)
		end
		current = main
		clear()
		if coroutine.status(co) == "dead" then
			local place = table.find(others, thread)
			if place then
				table.remove(others, place)
			end
		end
		if not ok then
			error(err, 0)
		elseif options.ended() then
			options.stop()
		end
	end

	local function breathe()
		short = 0
		yield()
	end

	local function round(): boolean
		local ran = false
		for _, thread in table.clone(others) do
			late(thread)
			if not thread.waits then
				resume(thread)
				ran = true
				if thread.long then
					thread.long = false
					breathe()
				end
			end
		end
		return ran
	end

	local function rest()
		-- Only the first thread gets here: the others run until it can go on.
		while main.waits do
			if round() then
				short += 1
				if short >= SHORT_TURNS then
					breathe()
				end
			else
				local dated = main.past ~= nil or main.away == true
				for _, thread in others do
					dated = dated or thread.past ~= nil or thread.away == true
				end
				if not dated then
					wakeUp(main, Errno.EDEADLK)
					return
				end
				breathe()
			end
			late(main)
		end
	end

	local function rejoin(thread: Thread)
		if thread == main then
			rest()
		else
			coroutine.yield()
		end
	end

	local function suspend(at: number?, past: number?): number
		local thread = current
		thread.waits, thread.at, thread.past = true, at, past
		rejoin(thread)
		return thread.result
	end

	local function outside(act: () -> ...any): ...any
		local thread = current
		if thread == main then
			return act()
		end
		thread.asked = act
		coroutine.yield()
		return table.unpack(thread.answer :: { [any]: any })
	end

	return {
		start = function(id, monitor, body)
			cell = monitor
			local co = coroutine.create(body)
			table.insert(others, { id = id, co = co, result = 0, waits = false, long = false })
		end,
		wait = function(at, value, past)
			if buffer.readu32(mem, at) ~= value then
				return Errno.EAGAIN
			end
			return suspend(at, past)
		end,
		wake = function(at, count)
			local woken = 0
			local function try(thread: Thread)
				if woken < count and thread.waits and thread.at == at then
					wakeUp(thread, 0)
					woken += 1
				end
			end
			try(main)
			for _, thread in others do
				try(thread)
			end
			return woken
		end,
		interrupt = function(id)
			for _, thread in others do
				if thread.id == id and thread.waits and not thread.away then
					wakeUp(thread, Errno.EINTR)
				end
			end
			if id == 0 and main.waits and not main.away then
				wakeUp(main, Errno.EINTR)
			end
		end,
		sleep = function(past)
			if past <= clock() then
				return 0
			end
			return suspend(nil, past)
		end,
		pause = function()
			if current ~= main then
				current.long = true
				coroutine.yield()
			else
				breathe()
				round()
			end
		end,
		switch = function()
			if current ~= main then
				coroutine.yield()
			elseif round() then
				short += 1
				if short >= SHORT_TURNS then
					breathe()
				end
			end
		end,
		hold = function()
			outside(breathe)
		end,
		outside = outside,
		away = function(start)
			local thread = current
			thread.waits, thread.away = true, true
			start(function()
				thread.away = false
				wakeUp(thread, 0)
			end)
			if thread.waits then
				rejoin(thread)
			end
		end,
		alone = function()
			return #others == 0
		end,
		first = function()
			return current == main
		end,
	}
end

return Threads
