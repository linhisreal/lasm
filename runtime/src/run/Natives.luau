--!strict
const Processes = require("./Processes")
const Threads = require("./Threads")
const Place = require("@lasm/shell/Place")
const Errno = require("@lasm/system/Errno")
const Files = require("@lasm/system/Files")

-- What `exec` hands to a new program besides the process itself.
export type Call = {
	args: { string },
	variables: { string },
	mask: { number },
	ignored: { [number]: boolean },
	bells: Threads.Bells,
	-- How long it ran before.
	spent: number?,
}
export type Origin = {
	id: number,
	parent: number,
	files: Files.Files,
	processes: Processes.Processes,
	started: number,
	began: number,
	call: Call,
}
type Runner = () -> (any, number)
export type Host = {
	opening: (outside: (act: () -> ...any) -> ...any) -> Files.Options,
	enter: (origin: any, path: string, args: { string }) -> (Runner?, number),
}

const SIGKILL, SIGPIPE, SIGSTOP = 9, 13, 19
const PIECE = 4096

local run: (
	origin: Origin,
	host: Host,
	from: Files.Files,
	replaced: boolean,
	body: (at: Place.Place) -> number
) -> () -> (number, Files.Files, any)

const function place(
	origin: Origin,
	files: Files.Files,
	threads: Threads.Threads,
	host: Host
): Place.Place
	const processes, call = origin.processes, origin.call
	const scratch = buffer.create(PIECE)
	const self = {} :: Place.Place
	self.files, self.id, self.parent = files, origin.id, origin.parent
	self.args, self.variables = call.args, call.variables
	self.ignored, self.caught, self.arrived = call.ignored, {}, {}

	const function take(signal: number): boolean
		if signal ~= SIGKILL and self.caught[signal] and not self.ignored[signal] then
			self.arrived[signal] = true
			return true
		end
		return signal ~= SIGKILL and self.ignored[signal] or Processes.IGNORED[signal] or false
	end
	processes.catches(origin.id, take, function(signal)
		error({ status = signal }, 0)
	end)

	for which, bell in call.bells do
		const signal = Threads.SIGNALS[which]
		threads.ring(which, bell.at, bell.every, function()
			if not take(signal) then
				error({ status = signal }, 0)
			end
		end)
	end

	self.outside = processes.outside
	function self.turn()
		threads.rings()
		threads.pause()
	end

	function self.time()
		return origin.began + os.clock() - origin.started
	end

	function self.sleep(seconds)
		threads.sleep(os.clock() - origin.started + seconds)
	end

	function self.read(fd, size)
		const n = processes.wait(threads, function()
			return files.read(fd, scratch, 0, math.min(size or PIECE, PIECE))
		end)
		return n, if n > 0 then buffer.readstring(scratch, 0, n) else ""
	end

	function self.write(fd, text)
		local done = 0
		while done < #text do
			const size = math.min(#text - done, PIECE)
			buffer.writestring(scratch, 0, string.sub(text, done + 1, done + size))
			const n = processes.wait(threads, function()
				return files.write(fd, scratch, 0, size)
			end)
			if n < 0 then
				if n == Errno.EPIPE and not take(SIGPIPE) then
					error({ status = SIGPIPE }, 0)
				end
				return n
			end
			done += n
		end
		return done
	end

	function self.fork(body)
		return processes.start(origin.id, function(id)
			const child = table.clone(origin)
			child.id, child.parent = id, origin.id
			child.call = table.clone(call)
			child.call.ignored = table.clone(call.ignored)
			child.call.bells, child.call.spent = {}, nil
			return run(child, host, files, false, body)
		end)
	end

	function self.wait(which, quick, stops)
		local status = 0
		const id = processes.wait(threads, function()
			const child, how = processes.ended(origin.id, which)
			status = how
			if child == 0 and stops and next(self.arrived) then
				return Errno.EINTR
			end
			return if child == 0 and not quick then nil else child
		end)
		return id, status
	end

	function self.kill(id, signal)
		if id == origin.id and signal ~= 0 and signal ~= SIGSTOP then
			if not take(signal) then
				error({ status = signal }, 0)
			end
			return 0
		end
		return processes.kill(id, signal)
	end

	function self.execute(path, args, variables)
		const next = table.clone(origin)
		next.files = files
		next.call = {
			args = args,
			variables = variables,
			mask = call.mask,
			ignored = self.ignored,
			bells = threads.bells(),
			spent = threads.spent(false),
		}
		const go, bad = host.enter(next, path, args)
		if go then
			error({ go = go }, 0)
		end
		return bad
	end

	function self.exit(code)
		error({ status = code % 256 * 256 }, 0)
	end

	return self
end

run = function(
	origin: Origin,
	host: Host,
	from: Files.Files,
	replaced: boolean,
	body: (at: Place.Place) -> number
)
	const processes = origin.processes
	const threads = Threads.new({
		mem = buffer.create(0),
		id = 0,
		clock = function()
			return os.clock() - origin.started
		end,
		yield = processes.pause,
		ended = function()
			return false
		end,
		stop = function()
		end,
		expects = function()
			return false
		end,
		spent = origin.call.spent,
	})
	processes.spends(origin.id, function()
		return threads.spent(false)
	end)
	const files = from.fork(host.opening(processes.outside), replaced)
	processes.leaving(origin.id, files.leave)
	const at = place(origin, files, threads, host)
	return function()
		-- A tool that ends early or runs another program says so with an error of its own.
		const ok, result: any = pcall(body, at)
		files.leave()
		if ok then
			return result % 256 * 256, files, nil
		elseif type(result) ~= "table" then
			error(result, 0)
		elseif result.go then
			const answer, status = (result.go :: Runner)()
			return status, files, answer
		end
		return result.status, files, nil
	end
end

export function prepare(
	tool: Place.Tool,
	origin: Origin,
	host: Host
): () -> (number, Files.Files, any)
	return run(origin, host, origin.files, true, tool)
end
