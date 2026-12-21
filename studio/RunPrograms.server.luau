--!strict
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerStorage = game:GetService("ServerStorage")

local Lasm = ReplicatedStorage:WaitForChild("Lasm")
local Runtime = require(Lasm:WaitForChild("Runtime"))
local Programs = Lasm:WaitForChild("Programs")

local function child(parent: Instance, name: string): Instance
	local found = parent:FindFirstChild(name)
	if found then
		return found
	end
	local folder = Instance.new("Folder")
	folder.Name = name
	folder.Parent = parent
	return folder
end

-- Output gets the dump up to the end of Where and its last line; the whole dump goes to a StringValue.
local function report(name: string, text: string)
	local lines = string.split(text, "\n")
	local shown = 0
	for i, line in lines do
		local heading = i > 1 and line ~= "" and string.sub(line, 1, 1) ~= " "
		if heading and line ~= "What happened" and line ~= "Where" then
			break
		end
		print(`[lasm] {line}`)
		shown = i
	end
	local last = #lines
	while last > shown and lines[last] == "" do
		last -= 1
	end
	if last > shown then
		print(`[lasm] {lines[last]}`)
	end
	local dumps = child(child(ServerStorage, "lasm"), "dumps")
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

for _, module in Programs:GetChildren() do
	if not module:IsA("ModuleScript") then
		continue
	end
	task.spawn(function()
		local bridge = Runtime.RobloxBridge.new({
			root = game,
			wait = function(seconds)
				task.wait(seconds)
			end,
			vector3 = Vector3.new,
		})
		local result = Runtime.run(require(module), {
			bridge = bridge,
			yield = function()
				task.wait()
			end,
			report = function(text)
				report(module.Name, text)
			end,
		})
		print(`[lasm] {module.Name} exited with code {result.exitCode}`)
	end)
end
