--!strict
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Lasm = ReplicatedStorage:WaitForChild("Lasm")
local Runtime = require(Lasm:WaitForChild("Runtime"))
local Programs = Lasm:WaitForChild("Programs")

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
		})
		print(`[lasm] {module.Name} exited with code {result.exitCode}`)
	end)
end
