--!strict
const Runtime = require("@lasm")
const task = require("@lune/task")

const Workers = {}

function Workers.new(program: Runtime.Program, count: number, ran: (turns: number) -> ())
	-- Each job is answered later, as an Actor would.
	const workers = {}
	return {
		count = count,
		run = function(slot: number, job: Runtime.Job, done: (result: Runtime.JobDone?) -> ())
			const worker = workers[slot] or Runtime.worker(program)
			workers[slot] = worker
			task.delay(0, function()
				const result = worker(job)
				if result then
					ran(result.turns)
				end
				done(result)
			end)
		end,
	}
end

return Workers
