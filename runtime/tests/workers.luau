--!strict
local task = require("@lune/task")

local Runtime = require("../src")

local Workers = {}

-- Runs jobs in this VM, each answered later, as an Actor would.
function Workers.new(program: Runtime.Program, count: number, ran: (turns: number) -> ())
	local workers = {}
	return {
		count = count,
		run = function(slot: number, job: Runtime.Job, done: (result: Runtime.JobDone?) -> ())
			local worker = workers[slot] or Runtime.worker(program)
			workers[slot] = worker
			task.delay(0, function()
				local result = worker(job)
				if result then
					ran(result.turns)
				end
				done(result)
			end)
		end,
	}
end

return Workers
