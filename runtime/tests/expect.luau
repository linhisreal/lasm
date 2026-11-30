--!strict
local function show(value: any): string
	if type(value) == "number" and value == math.floor(value) and value >= 0 then
		return string.format("0x%X", value)
	end
	return tostring(value)
end

local function expectEq(actual: any, expected: any, label: string?)
	if actual ~= expected then
		error(`{label or "value"}: expected {show(expected)}, got {show(actual)}`, 2)
	end
end

local function expectError(fn: () -> (), fragment: string)
	local ok, err = pcall(fn)
	if ok then
		error(`expected an error containing "{fragment}"`, 2)
	end
	if not string.find(tostring(err), fragment, 1, true) then
		error(`expected an error containing "{fragment}", got: {err}`, 2)
	end
end

return {
	eq = expectEq,
	errors = expectError,
}
