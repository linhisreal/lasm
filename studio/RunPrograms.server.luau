--!strict
const HttpService = game:GetService("HttpService")
const ReplicatedStorage = game:GetService("ReplicatedStorage")
const ServerStorage = game:GetService("ServerStorage")

const Lasm = ReplicatedStorage:WaitForChild("Lasm")
const Runtime = require(Lasm:WaitForChild("Runtime"))
const Programs = Lasm:WaitForChild("Programs")
-- How many Actors run a program's threads beside this one.
const WORKERS = 4
-- The attribute that says how many MiB a program gets, on its module or on this script for all of them.
const MEMORY = "Memory"

-- Sockets reach web servers when the game's settings allow HTTP requests.
const network = Runtime.http(function(request)
	return HttpService:RequestAsync(request :: any) :: any
end)

type Pool = { workers: any, close: () -> () }
type Reply = (result: any) -> ()

const home = script:GetActor()
const template = ServerStorage:FindFirstChild("LasmWorker")
const pools: { [string]: { actors: { Actor }, ready: number, waiting: { [number]: Reply } } } = {}

if home then
	home:BindToMessage("bound", function(name: string, slot: number)
		const pool = pools[name]
		if pool then
			pool.actors[slot]:SendMessage("load", Lasm.Runtime, Programs[name])
		end
	end)
	home:BindToMessage("ready", function(name: string)
		const pool = pools[name]
		if pool then
			pool.ready += 1
		end
	end)
	home:BindToMessage("done", function(name: string, slot: number, result: any)
		const pool = pools[name]
		const reply = pool and pool.waiting[slot]
		if reply then
			pool.waiting[slot] = nil
			reply(result or nil)
		end
	end)
end

const function hire(name: string): Pool?
	if not (home and template) then
		return nil
	end
	const pool = { actors = {}, ready = 0, waiting = {} }
	pools[name] = pool
	for slot = 1, WORKERS do
		const actor = template:Clone() :: Actor
		actor.Name = name
		actor:SetAttribute("Slot", slot)
		const from = Instance.new("ObjectValue")
		from.Name = "Home"
		from.Value = home
		from.Parent = actor
		pool.actors[slot] = actor
		actor.Parent = home.Parent
	end
	const started = os.clock()
	while pool.ready < WORKERS and os.clock() - started < 10 do
		task.wait()
	end
	const function close()
		pools[name] = nil
		for _, actor in pool.actors do
			actor:Destroy()
		end
	end
	if pool.ready < WORKERS then
		close()
		return nil
	end
	return {
		workers = {
			count = WORKERS,
			run = function(slot: number, job: any, done: Reply)
				pool.waiting[slot] = done
				pool.actors[slot]:SendMessage("job", job)
			end,
		},
		close = close,
	}
end

const function child(parent: Instance, name: string): Instance
	const found = parent:FindFirstChild(name)
	if found then
		return found
	end
	const folder = Instance.new("Folder")
	folder.Name = name
	folder.Parent = parent
	return folder
end

const function report(name: string, text: string)
	-- Output gets only the headline, the error and the place; a StringValue has the whole dump.
	for i, line in string.split(text, "\n") do
		if
			i > 1
			and line ~= ""
			and not string.find(line, "^error: ")
			and not string.find(line, "^  %-%->")
		then
			break
		end
		if line ~= "" then
			print(`[lasm] {line}`)
		end
	end
	const dumps = child(child(ServerStorage, "lasm"), "dumps")
	local value = dumps:FindFirstChild(name)
	if not (value and value:IsA("StringValue")) then
		if value then
			value:Destroy()
		end
		value = Instance.new("StringValue")
		value.Name = name
		value.Parent = dumps
	end
	(value :: StringValue).Value = text
	print(`[lasm] full dump: ServerStorage.lasm.dumps.{name}`)
end

-- Programs can run each other as `/bin/<name>`.
const commands: { [string]: () -> any } = {}
for _, module in Programs:GetChildren() do
	if module:IsA("ModuleScript") then
		commands[`/bin/{module.Name}`] = function()
			return require(module) :: any
		end
	end
end

for _, module in Programs:GetChildren() do
	if not module:IsA("ModuleScript") then
		continue
	end
	task.spawn(function()
		const bridge = Runtime.RobloxBridge.new({
			root = game,
			wait = function(seconds)
				task.wait(seconds)
			end,
			vector3 = Vector3.new,
		})
		const program = require(module)
		const pool = if program.threads then hire(module.Name) else nil
		const memory = module:GetAttribute(MEMORY) or script:GetAttribute(MEMORY)
		const out, endOut = Runtime.lines(print)
		const err, endErr = Runtime.lines(warn)
		const ok, result = pcall(Runtime.run, program, {
			stdout = out,
			stderr = err,
			memorySize = if type(memory) == "number" then math.round(memory * 64) * 0x4000 else nil,
			bridge = bridge,
			yield = function()
				task.wait()
			end,
			report = function(text)
				report(module.Name, text)
			end,
			network = network,
			workers = if pool then pool.workers else nil,
			programs = commands,
		})
		endOut()
		endErr()
		if pool then
			pool.close()
		end
		if not ok then
			error(result, 0)
		end
		print(`[lasm] {module.Name} exited with code {result.exitCode}`)
	end)
end
