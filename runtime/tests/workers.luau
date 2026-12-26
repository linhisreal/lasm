--!strict
const Runtime = require("@lasm")
const task = require("@lune/task")

const Workers = {}

function Workers.new(program: Runtime.Program, count: number, ran: (turns: number) -> ())
	-- Each job is answered later, as an Actor would.
	const workers = {}
	for slot = 1, count do
		workers[slot] = Runtime.worker(program)
	end
	return {
		count = count,
		run = function(slot: number, job: Runtime.Job, done: (result: Runtime.JobDone?) -> ())
			task.delay(0, function()
				const result = workers[slot](job)
				if result then
					ran(result.turns)
				end
				done(result)
			end)
		end,
	}
end

return Workers
