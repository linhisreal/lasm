--!strict
const actor = script:GetActor() :: Actor
const home = (actor:WaitForChild("Home") :: ObjectValue).Value :: Actor
const slot = actor:GetAttribute("Slot")
local worker

actor:BindToMessage("load", function(runtime: ModuleScript, module: ModuleScript)
	-- Each VM loads its own copy, which only the serial phase may do.
	worker = (require :: any)(runtime).worker((require :: any)(module))
	home:SendMessage("ready", actor.Name, slot)
end)

actor:BindToMessageParallel("job", function(job)
	home:SendMessage("done", actor.Name, slot, worker(job) or false)
end)

home:SendMessage("bound", actor.Name, slot)
