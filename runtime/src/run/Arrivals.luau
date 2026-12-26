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

-- What a program that makes the system calls itself gave `rt_sigaction`.
export type Action = { entry: number, mask: { number }, flags: number }

export type Arrivals = {
	-- Those, by signal, and what such a program and the ones it starts ignore and keep out.
	actions: { [number]: Action },
	ignored: { [number]: boolean },
	mask: { number },
	-- One that was kept out, no longer is and does what it does by default.
	due: () -> number?,
	-- What waits to be let in, and the first of some signals, which is then gone.
	pending: () -> { number },
	claim: (wanted: { number }) -> Signal?,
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
	const actions: { [number]: Action } = {}

	const function blocked(number: number): boolean
		const word = mask[(number - 1) // 32 + 1] or 0
		return bit32.btest(word, bit32.lshift(1, (number - 1) % 32))
	end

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
		actions = actions,
		ignored = ignored,
		mask = mask,
		due = function()
			for i, signal in queue do
				const number = signal.number
				if entry == 0 and not blocked(number) and not actions[number] then
					table.remove(queue, i)
					return number
				end
			end
			return nil
		end,
		pending = function()
			const numbers = {}
			for _, signal in queue do
				table.insert(numbers, signal.number)
			end
			return numbers
		end,
		claim = function(wanted)
			for i, signal in queue do
				const bit = bit32.lshift(1, (signal.number - 1) % 32)
				if bit32.btest(wanted[(signal.number - 1) // 32 + 1], bit) then
					return table.remove(queue, i)
				end
			end
			return nil
		end,
		take = function(number, who, how)
			if number == KILL then
				return false
			end
			if entry == 0 and not blocked(number) and not actions[number] then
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
			while queue[i] do
				const signal = queue[i]
				const number = signal.number
				if
					signal.seen[me]
					or signal.thread
					and signal.thread ~= me
					or blocked(number)
					or entry == 0
					and not actions[number]
				then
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
