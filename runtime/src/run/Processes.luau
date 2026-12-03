--!strict
local Errno = require("../system/Errno")
local Threads = require("./Threads")

type Process = {
	id: number,
	parent: number,
	co: thread,
	body: (() -> number)?,
	-- What `wait` tells, once it ended.
	status: number?,
	leave: (() -> ())?,
}

export type Processes = {
	-- Makes a process that runs when the others wait or have had their turn.
	-- `prepare` is called at once, and what it returns runs and gives the status.
	start: (parent: number, prepare: (id: number) -> () -> number) -> number,
	-- What to call when a process ends early.
	leaving: (id: number, leave: () -> ()) -> (),
	-- A child of `parent` that ended and how, 0 if none has yet, or an error.
	ended: (parent: number, which: number) -> (number, number),
	kill: (id: number, signal: number) -> number,
	pause: () -> (),
	-- Runs something that may suspend the caller where the engine allows that.
	outside: (act: () -> ...any) -> ...any,
	-- Tries until there is a result, and runs the other processes meanwhile.
	wait: (threads: Threads.Threads, try: () -> number?) -> number,
	moved: () -> (),
	alone: () -> boolean,
	-- Lets the children that are left run to their end.
	finish: () -> (),
	totals: { turns: number, yields: number, written: number },
}

local FIRST = 1
-- SIGCHLD, SIGCONT, SIGURG and SIGWINCH end no process, and the four stops can't be done.
local IGNORED = { [17] = true, [18] = true, [23] = true, [28] = true }
local STOPS = { [19] = true, [20] = true, [21] = true, [22] = true }

local Processes = {}

function Processes.new(yield: () -> ()): Processes
	-- Every process but the first is a coroutine that the first one resumes.
	local others: { Process } = {}
	local current = FIRST
	local last = FIRST
	local progress = false
	local rounds = false

	local function resume(process: Process)
		local answer: { [any]: any } = table.pack(process.body)
		while true do
			current = process.id
			local ok, what: any = coroutine.resume(process.co, table.unpack(answer, 1, answer.n))
			current = FIRST
			if not ok then
				error(what, 0)
			elseif type(what) == "function" then
				answer = table.pack((what :: () -> ...any)())
			else
				if coroutine.status(process.co) == "dead" then
					progress = true
				elseif what == "turn" then
					progress = true
					yield()
				end
				return
			end
		end
	end

	local function round(): boolean
		progress = false
		rounds = true
		for _, process in table.clone(others) do
			if not process.status then
				resume(process)
			end
		end
		rounds = false
		return progress
	end

	local function rest(): boolean
		if current == FIRST then
			return round()
		end
		coroutine.yield("wait")
		return true
	end

	local function find(id: number): Process?
		for _, process in others do
			if process.id == id then
				return process
			end
		end
		return nil
	end

	return {
		start = function(parent, prepare)
			last += 1
			local id = last
			local process = { id = id, parent = parent } :: Process
			process.co = coroutine.create(function(body: () -> number)
				process.status = body()
			end)
			table.insert(others, process)
			process.body = prepare(id)
			return id
		end,
		leaving = function(id, leave)
			local process = find(id)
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
						return process.id, process.status
					end
				end
			end
			return if any then 0 else Errno.ECHILD, 0
		end,
		kill = function(id, signal)
			local process = find(id)
			if id == FIRST or STOPS[signal] then
				return Errno.EPERM
			elseif not process then
				return Errno.ESRCH
			elseif signal > 64 then
				return Errno.EINVAL
			elseif signal > 0 and not IGNORED[signal] and not process.status then
				process.status = signal
				coroutine.close(process.co)
				if process.leave then
					process.leave()
				end
			end
			return 0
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
				local result = try()
				if result then
					progress = true
					return result
				elseif idle == 2 and threads.alone() then
					return Errno.EDEADLK
				elseif not threads.alone() then
					threads.switch()
				end
				idle = if threads.outside(rest) then 0 else math.min(idle + 1, 2)
			end
		end,
		alone = function()
			return #others == 0
		end,
		moved = function()
			progress = true
		end,
		finish = function()
			local more = true
			while more do
				more = round()
			end
		end,
		totals = { turns = 0, yields = 0, written = 0 },
	}
end

return Processes
