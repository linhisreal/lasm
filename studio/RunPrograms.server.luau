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

-- Output gets the headline, the error and where it happened; the whole dump goes to a StringValue.
local function report(name: string, text: string)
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
