--!strict
local Hart = require("./Hart")
local Jobs = require("./Jobs")
local Threads = require("./Threads")

-- A job that takes less of its time than this costs more than it saves.
local SHORT = 0.3
local LONGEST_STAY = 64
local SECONDS = 0.015

local Team = {}

-- Gives what a thread calls when it ran for a while without a word to the others: true if it went on
-- elsewhere and is back.
function Team.new(
	options: {
		workers: Jobs.Workers,
		threads: Threads.Threads,
		mem: buffer,
		clock: () -> number,
		-- Whether every page allows everything, which is all that workers know.
		open: () -> boolean,
	}
): (hart: Hart.Hart) -> boolean
	local workers, threads, mem = options.workers, options.threads, options.mem
	local busy: { [number]: boolean } = {}
	local stays: { [Hart.Hart]: { left: number, last: number } } = {}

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
		local save, load = hart.rt.save :: (() -> ())?, hart.rt.load :: (() -> ())?
		if save then
			save()
		end
		local result: Jobs.Done? = nil
		busy[slot] = true
		local seconds = workers.seconds or SECONDS
		threads.away(function(back)
			-- The others go on changing the memory while the job is on its way.
			local copy = buffer.create(buffer.len(mem))
			buffer.copy(copy, 0, mem)
			local job = {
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
		local done = result :: Jobs.Done
		Jobs.apply(done.changes, mem)
		Jobs.unpack(done.regs, hart.regs)
		if load then
			load()
		end
		hart.loop.move(done.pc, done.turns)
		stay.last = if done.seconds < SHORT * seconds
			then math.clamp(2 * stay.last, 1, LONGEST_STAY)
			else 0
		stay.left = stay.last
		return true
	end
end

return Team
