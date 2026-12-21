--!strict
type Test = { name: string, exit: number, out: string, stdin: string? }
type Outcome = { name: string, seconds: number, fault: string? }

const started = os.clock()
const input = (... :: any).BinaryInput :: buffer
const SerializationService = game:GetService("SerializationService")
const model = SerializationService:DeserializeInstancesAsync(input)[1] :: any
model.Parent = game:GetService("ReplicatedStorage")
const Runtime = require(model.Runtime) :: any
const tests = require(model.Tests) :: { Test }

local rested = os.clock()
const function rest()
	-- Roblox stops a script that runs for long without waiting.
	if os.clock() - rested > 0.5 then
		task.wait()
		rested = os.clock()
	end
end

const function shown(text: string): string
	return string.format("%q", if #text > 300 then string.sub(text, -300) else text)
end

const function run(test: Test): string?
	const out: { string } = {}
	local stdin = test.stdin
	const ok, result = pcall(function()
		return Runtime.run(require(model.Programs[test.name]) :: any, {
			stderr = function()
			end,
			stdout = function(text: string)
				table.insert(out, text)
			end,
			stdin = function(): string?
				const text = stdin
				stdin = nil
				return text
			end,
			report = function()
			end,
			yield = rest,
		})
	end)
	const text = table.concat(out)
	const exit = if ok then result.exitCode % 256 else 1
	const why = if ok then "" else ` ({result})`
	if exit ~= test.exit then
		return `exit code {exit}, expected {test.exit}{why}`
	elseif text ~= test.out then
		return `printed {shown(text)}, expected {shown(test.out)}{why}`
	end
	return nil
end

const outcomes: { Outcome } = {}
for _, test in tests do
	-- A task ends after 300 seconds, and what is left goes into the next one.
	if #outcomes > 0 and os.clock() - started > 200 then
		break
	end
	print(test.name)
	task.wait()
	rested = os.clock()
	const from = os.clock()
	const fault = run(test)
	table.insert(outcomes, {
		name = test.name,
		seconds = os.clock() - from,
		-- The outcome is sent as JSON, which only takes valid UTF-8.
		fault = if fault then (string.gsub(fault, "[^\n -~]", "?")) else nil,
	})
end
return outcomes
