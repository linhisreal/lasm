--!strict
const Hart = require("./Hart")
const Jobs = require("./Jobs")
const Threads = require("./Threads")

-- A job that takes less of its time than this costs more than it saves.
const SHORT = 0.3
const LONGEST_STAY = 64
const SECONDS = 0.015

export function new(
	options: {
		workers: Jobs.Workers,
		threads: Threads.Threads,
		mem: buffer,
		clock: () -> number,
		-- Whether every page allows everything, which is all that workers know.
		open: () -> boolean,
	}
): (hart: Hart.Hart) -> boolean
	-- What this returns gives true if the thread went on elsewhere and is back.
	const workers, threads, mem = options.workers, options.threads, options.mem
	const busy: { [number]: boolean } = {}
	const stays: { [Hart.Hart]: { left: number, last: number } } = {}

	return function(hart)
		local stay = stays[hart]
		if not stay then
			stay = { left = 0, last = 0 }
			stays[hart] = stay
		end
		if stay.left > 0 then
			stay.left -= 1
			return false
		end
		local slot = 1
		while busy[slot] do
			slot += 1
		end
		if slot > workers.count or threads.alone() or not options.open() then
			return false
		end
		const save, load = hart.rt.save :: (() -> ())?, hart.rt.load :: (() -> ())?
		if save then
			save()
		end
		local result: Jobs.Done? = nil
		busy[slot] = true
		const seconds = workers.seconds or SECONDS
		threads.away(function(back)
			-- The others go on changing the memory while the job is on its way.
			const copy = buffer.create(buffer.len(mem))
			buffer.copy(copy, 0, mem)
			const job = {
				pc = hart.loop.pc(),
				regs = Jobs.pack(hart.regs),
				memory = copy,
				elapsed = options.clock(),
				seconds = seconds,
			}
			workers.run(slot, job, function(done)
				result = done
				busy[slot] = nil
				back()
			end)
		end)
		if not result then
			-- What went wrong there goes wrong here as well, with a report.
			stay.left = LONGEST_STAY
			return false
		end
		const done = result :: Jobs.Done
		options.threads.used(done.seconds)
		Jobs.apply(done.changes, mem)
		Jobs.unpack(done.regs, hart.regs)
		if load then
			load()
		end
		hart.loop.move(done.pc, done.turns)
		stay.last = if done.seconds < SHORT * seconds then
				math.clamp(2 * stay.last, 1, LONGEST_STAY)
			else
				0
		stay.left = stay.last
		return true
	end
end
