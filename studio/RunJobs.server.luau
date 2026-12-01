--!strict
-- This VM's own copy of the runtime and the program. Only the serial phase may load them.
local actor = script:GetActor() :: Actor
local home = (actor:WaitForChild("Home") :: ObjectValue).Value :: Actor
local slot = actor:GetAttribute("Slot")
local worker

actor:BindToMessage("load", function(runtime: ModuleScript, module: ModuleScript)
	worker = (require :: any)(runtime).worker((require :: any)(module))
	home:SendMessage("ready", actor.Name, slot)
end)

actor:BindToMessageParallel("job", function(job)
	home:SendMessage("done", actor.Name, slot, worker(job) or false)
end)

home:SendMessage("bound", actor.Name, slot)
