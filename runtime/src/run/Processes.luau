--!strict
const Threads = require("./Threads")
const Errno = require("@lasm/system/Errno")

type Process = {
	id: number,
	parent: number,
	co: thread,
	body: (() -> number)?,
	-- What `wait` tells, once it ended.
	status: number?,
	leave: (() -> ())?,
}
-- Whether the process deals with a signal itself.
type Take = (signal: number, who: number, how: number?) -> boolean

export type Processes = {
	-- `prepare` is called at once, and what it returns runs in turns and gives the status.
	start: (parent: number, prepare: (id: number) -> () -> number) -> number,
	-- What to call when a process ends early.
	leaving: (id: number, leave: () -> ()) -> (),
	-- A child of `parent` that ended and how, 0 if none has yet, or an error.
	ended: (parent: number, which: number) -> (number, number),
	-- 0 for all the others.
	kill: (id: number, signal: number) -> number,
	-- `take` is asked first about a signal, and `die` ends the first process in its own turn.
	catches: (id: number, take: Take?, die: ((signal: number) -> ())?) -> (),
	-- Gives the others two turns, and says whether any of them did something.
	stirs: () -> boolean,
	pause: () -> (),
	-- Runs something that may suspend the caller where the engine allows that.
	outside: (act: () -> ...any) -> ...any,
	-- Tries until there is a result, and runs the other processes meanwhile.
	wait: (threads: Threads.Threads, try: () -> number?) -> number,
	moved: () -> (),
	alone: () -> boolean,
	-- 1 once the one asked about ended.
	parent: (id: number) -> number,
	-- Lets the children that are left run to their end.
	finish: () -> (),
	-- `spent` tells how long the process ran.
	spends: (id: number, spent: () -> number) -> (),
	-- The same for the children it has waited for, and theirs.
	children: (id: number) -> number,
	totals: { turns: number, yields: number, written: number },
}

const FIRST = 1
-- SIGCHLD, SIGCONT, SIGURG and SIGWINCH end no process, and the four stops can't be done.
export const IGNORED: { [number]: boolean } = { [17] = true, [18] = true, [23] = true, [28] = true }
const CHILD = 17
const STOPS = { [19] = true, [20] = true, [21] = true, [22] = true }

export function new(yield: () -> ()): Processes
	-- Every process but the first is a coroutine that the first one resumes.
	const others: { Process } = {}
	local current = FIRST
	local last = FIRST
	local progress = false
	-- Whether one that waits has a timer, which will end that.
	local dated = false
	local rounds = false
	const takes: { [number]: Take? } = {}
	const spenders: { [number]: () -> number } = {}
	const children: { [number]: number } = {}
	local doomed: number? = nil
	local finish: ((signal: number) -> ())? = nil

	const function gone(process: Process)
		takes[process.id] = nil
		const take = takes[process.parent]
		if take then
			take(CHILD, process.id, process.status)
		end
	end

	const function resume(process: Process)
		local answer: { [any]: any } = table.pack(process.body)
		while true do
			current = process.id
			const ok, what: any = coroutine.resume(process.co, table.unpack(answer, 1, answer.n))
			current = FIRST
			if not ok then
				error(what, 0)
			elseif type(what) == "function" then
				answer = table.pack((what :: () -> ...any)())
			else
				if coroutine.status(process.co) == "dead" then
					progress = true
					gone(process)
				elseif what == "turn" then
					progress = true
					yield()
				end
				return
			end
		end
	end

	const function round(): boolean
		progress, dated = false, false
		rounds = true
		for _, process in table.clone(others) do
			if not process.status then
				resume(process)
			end
		end
		rounds = false
		const signal = doomed
		if signal and finish then
			doomed = nil
			finish(signal)
		end
		if dated and not progress then
			yield()
			progress = true
		end
		return progress
	end

	const function rest(): boolean
		if current == FIRST then
			return round()
		end
		coroutine.yield("wait")
		return true
	end

	const function find(id: number): Process?
		for _, process in others do
			if process.id == id then
				return process
			end
		end
		return nil
	end

	const function kill(id: number, signal: number): number
		const process = find(id)
		if signal > 64 then
			return Errno.EINVAL
		elseif not process and (id ~= FIRST or not finish) then
			return Errno.ESRCH
		elseif signal == 0 then
			return 0
		elseif STOPS[signal] then
			return Errno.EPERM
		elseif process and process.status then
			return 0
		end
		const take = takes[id]
		if take and take(signal, current) then
			progress = true
		elseif not IGNORED[signal] then
			progress = true
			if not process then
				doomed = signal
				return 0
			end
			process.status = signal
			gone(process)
			coroutine.close(process.co)
			if process.leave then
				process.leave()
			end
		end
		return 0
	end

	return {
		start = function(parent, prepare)
			last += 1
			progress = true
			const id = last
			const process = { id = id, parent = parent } :: Process
			process.co = coroutine.create(function(body: () -> number)
				process.status = body()
			end)
			table.insert(others, process)
			process.body = prepare(id)
			return id
		end,
		leaving = function(id, leave)
			const process = find(id)
			if process then
				process.leave = leave
			end
		end,
		ended = function(parent, which)
			local any = false
			for i, process in others do
				if process.parent == parent and (which < 1 or process.id == which) then
					any = true
					if process.status then
						table.remove(others, i)
						const spent = spenders[process.id]
						const all = (if spent then spent() else 0) + (children[process.id] or 0)
						children[parent] = (children[parent] or 0) + all
						return process.id, process.status
					end
				end
			end
			return if any then 0 else Errno.ECHILD, 0
		end,
		kill = function(id, signal)
			if id > 0 then
				return kill(id, signal)
			end
			const from = current
			local worst = if #others == 0 then Errno.ESRCH else 0
			for _, process in table.clone(others) do
				if process.id ~= from then
					worst = math.min(worst, kill(process.id, signal))
				end
			end
			if from ~= FIRST then
				kill(FIRST, signal)
			end
			return worst
		end,
		catches = function(id, take, die)
			takes[id] = take
			if id == FIRST then
				finish = die
			end
		end,
		stirs = function()
			-- One may wait for another that comes later.
			for _ = 1, 2 do
				if rest() then
					return true
				end
			end
			return false
		end,
		pause = function()
			if current ~= FIRST then
				coroutine.yield("turn")
				return
			end
			yield()
			if not rounds and #others > 0 then
				round()
			end
		end,
		outside = function(act)
			if current == FIRST then
				return act()
			end
			return coroutine.yield(act)
		end,
		wait = function(threads, try)
			local idle = 0
			while true do
				const result = try()
				if result then
					progress = true
					threads.running(true)
					return result
				end
				threads.running(false)
				const due = threads.rings()
				if due and current ~= FIRST then
					dated = true
				elseif idle == 2 and threads.alone() then
					if not due then
						return Errno.EDEADLK
					end
					threads.hold()
				end
				if not threads.alone() then
					threads.switch()
				end
				idle = if threads.outside(rest) then 0 else math.min(idle + 1, 2)
			end
		end,
		parent = function(id)
			if id <= FIRST then
				return id
			end
			const process = find(id)
			return if process and not process.status then id else FIRST
		end,
		alone = function()
			return #others == 0
		end,
		moved = function()
			progress = true
		end,
		finish = function()
			-- The first process has ended, so no signal reaches it.
			takes[FIRST], finish = nil, nil
			local more = true
			while more do
				more = round()
			end
		end,
		spends = function(id, spent)
			spenders[id] = spent
		end,
		children = function(id)
			return children[id] or 0
		end,
		totals = { turns = 0, yields = 0, written = 0 },
	}
end
