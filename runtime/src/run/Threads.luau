--!strict
const Errno = require("@lasm/system/Errno")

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
	-- What it had in `own` when another one got its turn.
	kept: buffer?,
}

-- When a timer goes off, and how often after that.
export type Bell = { at: number, every: number }

export type Threads = {
	start: (id: number, monitor: number, body: () -> ()) -> (),
	-- Both return what the system call does. A wait that nobody is left to end is EDEADLK.
	wait: (at: number, value: number, past: number?) -> number,
	wake: (at: number, count: number) -> number,
	interrupt: (id: number) -> (),
	-- Ends every wait with SIGNALLED, so that each thread looks at what has arrived.
	signal: () -> (),
	sleep: (past: number) -> number,
	-- Calls something at a time, and every so often after it unless that is 0.
	ring: (at: number, every: number, act: () -> ()) -> (),
	bell: () -> Bell?,
	-- Calls it if it is time. False if there is nothing to come and nothing came.
	rings: () -> boolean,
	-- Gives the others a turn, and then the engine.
	pause: () -> (),
	switch: () -> (),
	-- Gives the engine a turn, but no other thread.
	hold: () -> (),
	-- Runs something that may suspend the caller, as Roblox's own functions do.
	outside: (act: () -> ...any) -> ...any,
	alone: () -> boolean,
	-- Which thread runs: 0 for the first, or the one that made this process.
	id: () -> number,
	-- Sets the thread aside until `back`, which `start` gets, is called.
	away: (start: (back: () -> ()) -> ()) -> (),
}

-- What a wait gives when a signal arrived, which no program sees.
export const SIGNALLED = -512
-- How many short turns go by before the engine gets one.
const SHORT_TURNS = 100

export function new(
	options: {
		mem: buffer,
		id: number,
		clock: () -> number,
		yield: () -> (),
		-- Whether the program ended while another thread ran, which the first has to know.
		ended: () -> boolean,
		stop: () -> (),
		-- Gives other processes a turn. False if no signal can come from any.
		expects: () -> boolean,
		-- Memory that every thread has for itself: SME's `za`.
		own: { base: number, size: number }?,
	}
): Threads
	const mem, clock, yield = options.mem, options.clock, options.yield
	const main: Thread = { id = options.id, result = 0, waits = false, long = false }
	const others: { Thread } = {}
	local current = main
	local cell: number? = nil
	local short = 0
	local bell: Bell? = nil
	local act: () -> ()

	const function clear()
		-- An exclusive store fails if another thread ran since the load.
		if cell then
			buffer.writeu32(mem, cell, 0)
		end
	end

	const function exchange(from: Thread, to: Thread)
		const own = options.own
		if own then
			const kept = from.kept or buffer.create(own.size)
			from.kept = kept
			buffer.copy(kept, 0, mem, own.base, own.size)
			if to.kept then
				buffer.copy(mem, own.base, to.kept)
			else
				buffer.fill(mem, own.base, 0, own.size)
			end
		end
	end

	const function wakeUp(thread: Thread, result: number)
		thread.waits, thread.at, thread.past, thread.result = false, nil, nil, result
	end

	const function late(thread: Thread)
		const past = thread.past
		if thread.waits and past and clock() >= past then
			wakeUp(thread, if thread.at then Errno.ETIMEDOUT else 0)
		end
	end

	const function rings(): boolean
		const due = bell
		if not due then
			return false
		end
		const now = clock()
		if now < due.at then
			return true
		end
		if due.every > 0 then
			-- Those that were missed count as one.
			due.at += due.every * (math.floor((now - due.at) / due.every) + 1)
		else
			bell = nil
		end
		act()
		return true
	end

	const function resume(thread: Thread)
		const co = thread.co :: thread
		clear()
		exchange(main, thread)
		current = thread
		local ok, err = coroutine.resume(co)
		while ok and thread.asked do
			const act = thread.asked :: () -> ...any
			thread.asked = nil
			current = main
			thread.answer = table.pack(act())
			current = thread
			ok, err = coroutine.resume(co)
		end
		current = main
		exchange(thread, main)
		clear()
		if coroutine.status(co) == "dead" then
			const place = table.find(others, thread)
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

	const function breathe()
		short = 0
		yield()
	end

	const function round(): boolean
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

	const function rest()
		-- Only the first thread gets here: the others run until it can go on.
		while main.waits do
			if round() then
				short += 1
				if short >= SHORT_TURNS then
					breathe()
				end
			else
				local dated = rings() or main.past ~= nil or main.away == true
				for _, thread in others do
					dated = dated or thread.past ~= nil or thread.away == true
				end
				if dated then
					breathe()
				elseif not options.expects() then
					wakeUp(main, Errno.EDEADLK)
					return
				end
			end
			late(main)
		end
	end

	const function rejoin(thread: Thread)
		if thread == main then
			rest()
		else
			coroutine.yield()
		end
	end

	const function suspend(at: number?, past: number?): number
		const thread = current
		thread.waits, thread.at, thread.past = true, at, past
		rejoin(thread)
		return thread.result
	end

	const function outside(act: () -> ...any): ...any
		const thread = current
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
			const co = coroutine.create(body)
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
			const function try(thread: Thread)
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
			if id == main.id and main.waits and not main.away then
				wakeUp(main, Errno.EINTR)
			end
		end,
		signal = function()
			const function stir(thread: Thread)
				if thread.waits and not thread.away then
					wakeUp(thread, SIGNALLED)
				end
			end
			stir(main)
			for _, thread in others do
				stir(thread)
			end
		end,
		ring = function(at, every, does)
			bell, act = if at > 0 then { at = at, every = every } else nil, does
		end,
		bell = function()
			return bell
		end,
		rings = rings,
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
			const thread = current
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
		id = function()
			return current.id
		end,
	}
end
