--!strict
local DumpProgram = require("./DumpProgram")
local DumpText = require("./DumpText")

type Debug = DumpProgram.Debug
type Program = DumpProgram.Program
type State = DumpProgram.State
type Tint = DumpText.Tint

local DumpTrace = {}

function DumpTrace.source(
	debug: Debug,
	add: (string) -> (),
	first: number,
	last: number,
	mark: number?,
	tint: Tint
)
	local text = debug.text
	if not text then
		return
	end
	local digits = #tostring(last)
	local shown = false
	for at = first, last do
		local code = text[at]
		if code then
			if not shown then
				add("")
				shown = true
			end
			local number = `{string.rep(" ", digits - #tostring(at))}{at} │`
			if at == mark then
				add(
					`  {tint(DumpText.RED, "▶")}  {tint(DumpText.DIM, number)} {tint(
						DumpText.BOLD,
						code
					)}`
				)
			elseif mark then
				add(tint(DumpText.DIM, `     {number} {code}`))
			else
				add(`     {tint(DumpText.DIM, number)} {code}`)
			end
		end
	end
end

type Node = { depth: number, text: string, line: string, status: string }

local function callTree(debug: Debug, block: number, state: State): { Node }
	-- Returned calls are leaves; the ones still running nest.
	local nodes: { Node } = {}
	local stack: { { label: string, node: number } } = {}
	local function root(name: string)
		table.insert(nodes, { depth = 0, text = name, line = "", status = "" })
		stack = { { label = name, node = #nodes } }
	end

	for _, call in state.ring do
		while #stack > 1 and stack[#stack].label ~= call.caller do
			table.remove(stack)
		end
		if #stack == 0 or stack[#stack].label ~= call.caller then
			root(call.caller)
		end
		local status = ""
		if call.returned then
			local returned = `returned {DumpText.plain(call.ret or 0)}`
			status = if call.turns > 1
				then `{returned} ({DumpText.thousands(call.turns)} calls)`
				else returned
		end
		table.insert(nodes, {
			depth = #stack,
			text = `{call.label}({DumpText.plain(call.arg)})`,
			line = if call.line > 0 then `line {call.line}` else "",
			status = status,
		})
		if not call.returned then
			table.insert(stack, { label = call.label, node = #nodes })
		end
	end
	local name = DumpProgram.label(debug, block) or "?"
	local line = state.pos and debug.source and debug.source[state.pos]
	local crashed = if line and line > 0 then `crashed at line {line}` else "crashed"
	local top = stack[#stack]
	if not top then
		root(name)
		nodes[#nodes].status = crashed
	elseif (top.label == name or line == 0) and top.node == #nodes then
		nodes[top.node].status = crashed
	elseif top.label == name or line == 0 then
		table.insert(nodes, { depth = #stack, text = "", line = "", status = crashed })
	else
		table.insert(nodes, { depth = #stack, text = name, line = "", status = crashed })
	end
	return nodes
end

local function drawn(nodes: { Node }): { { string } }
	local rows = {}
	local open: { boolean } = {}
	for k, node in nodes do
		local last = true
		for later = k + 1, #nodes do
			if nodes[later].depth < node.depth then
				break
			elseif nodes[later].depth == node.depth then
				last = false
				break
			end
		end
		local tree = ""
		for level = 1, node.depth - 1 do
			tree ..= if open[level] then "│  " else "   "
		end
		if node.depth > 0 then
			tree ..= if last then "└─ " else "├─ "
			open[node.depth] = not last
		end
		table.insert(rows, { tree .. node.text, node.line, node.status })
	end
	return rows
end

function DumpTrace.path(debug: Debug, block: number, state: State, tint: Tint): { string }
	local rows = drawn(callTree(debug, block, state))
	if state.cut then
		table.insert(rows, 1, { "… older calls dropped", "", "" })
	end
	return DumpText.columns(rows, 3, 3, {
		function(cell)
			local tree, rest = string.match(cell, "^([│├└─ ]*)(.*)$")
			return tint(DumpText.DIM, tree or "") .. (rest or cell)
		end,
		function(cell)
			return tint(DumpText.DIM, cell)
		end,
		function(cell)
			return if string.find(cell, "^crashed") then tint(DumpText.RED, cell) else cell
		end,
	})
end

return DumpTrace
