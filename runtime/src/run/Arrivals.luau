--!strict
const Threads = require("./Threads")

-- A signal from outside the process, or for one thread of it.
export type Signal = {
	number: number,
	-- Who sent it, and for SIGCHLD how that process ended.
	who: number,
	how: number?,
	thread: number?,
	-- The threads that keep it out.
	seen: { [number]: boolean },
}

export type Arrivals = {
	-- Whether the process deals with it: if not, it does what it does by default.
	take: (number: number, who: number, how: number?) -> boolean,
	direct: (thread: number, number: number) -> (),
	-- The C library's function that a signal goes to.
	watch: (entry: number) -> (),
	watching: () -> number,
	-- Runs the handlers of what has arrived for the running thread, and says what that did.
	-- `handle` is told what those before did.
	arrive: (handle: (signal: Signal, most: number) -> number) -> number,
}

-- What came of a signal. The last two mean that a handler ran, and what a wait does then.
export const NOTHING, KEPT, STARTS_AGAIN, ENDS = 0, 1, 2, 3
const KILL, FIRST_QUEUED = 9, 32

export function new(
	threads: Threads.Threads,
	entry: number,
	ignored: { [number]: boolean },
	mask: { number }
): Arrivals
	const queue: { Signal } = {}

	const function add(signal: Signal)
		for i, other in queue do
			const same = other.number == signal.number and other.thread == signal.thread
			-- One that a thread has kept out is with the C library by now.
			if same and (signal.number < FIRST_QUEUED or next(other.seen)) then
				if not next(other.seen) then
					return
				end
				table.remove(queue, i)
				break
			end
		end
		table.insert(queue, signal)
		threads.signal()
	end

	return {
		take = function(number, who, how)
			if number == KILL then
				return false
			end
			const word = mask[(number - 1) // 32 + 1] or 0
			if entry == 0 and not bit32.btest(word, bit32.lshift(1, (number - 1) % 32)) then
				return ignored[number] or false
			end
			add({ number = number, who = who, how = how, seen = {} })
			return true
		end,
		direct = function(thread, number)
			add({ number = number, who = 0, thread = thread, seen = {} })
		end,
		watch = function(at)
			entry = at
		end,
		watching = function()
			return entry
		end,
		arrive = function(handle)
			local most = NOTHING
			const me = threads.id()
			local i = 1
			while entry ~= 0 and queue[i] do
				const signal = queue[i]
				if signal.seen[me] or signal.thread and signal.thread ~= me then
					i += 1
					continue
				end
				table.remove(queue, i)
				const did = handle(signal, most)
				if did == KEPT and not signal.thread then
					signal.seen[me] = true
					table.insert(queue, 1, signal)
				end
				most = math.max(most, did)
				-- More may have arrived meanwhile.
				i = 1
			end
			return most
		end,
	}
end
