--!strict
local Errno = require("./Errno")
local Locales = require("./Locales")
local ZoneFiles = require("./ZoneFiles")

local MOST_LINKS = 40
local SEARCH = 1
local FILE, FOLDER, SHARED, READ_FILE, READ_FOLDER = 0x1A4, 0x1ED, 0x3FF, 0x124, 0x16D

export type Moment = { seconds: number, nanoseconds: number }
export type Node = {
	entries: { [string]: Node }?,
	parent: Node?,
	target: string?,
	fill: (() -> string)?,
	system: boolean?,
	data: buffer,
	size: number,
	mode: number,
	id: number,
	changed: number,
	modified: number,
	-- The times a program gave the file, exact to the nanosecond.
	given: { read: Moment, written: Moment }?,
	links: number,
	-- What was written to a pipe and not read yet.
	pipe: string?,
}

export type FileTree = {
	root: Node,
	make: (parent: Node?, mode: number, entries: { [string]: Node }?) -> Node,
	touch: (node: Node) -> (),
	now: () -> number,
	-- `still` follows a link at the end only before a slash, and "never" not even then.
	find: (path: string, start: Node, still: (boolean | "never")?) -> (number, Node, string, Node?),
}

local FileTree = {}

function FileTree.may(node: Node, wanted: number): boolean
	return bit32.band(bit32.rshift(node.mode, 6), wanted) == wanted
end

function FileTree.grow(node: Node, size: number)
	if size > buffer.len(node.data) then
		local grown = buffer.create(math.max(size, 2 * buffer.len(node.data), 64))
		buffer.copy(grown, 0, node.data, 0, node.size)
		node.data = grown
	end
end

local function push(names: { string }, path: string)
	local parts = string.split(path, "/")
	for i = #parts, 1, -1 do
		if parts[i] ~= "" then
			table.insert(names, parts[i])
		end
	end
end

function FileTree.new(given: { [string]: string }, now: () -> number): FileTree
	local count = 1

	local function make(parent: Node?, mode: number, entries: { [string]: Node }?): Node
		count += 1
		local time = now()
		return {
			entries = entries,
			parent = parent,
			data = buffer.create(0),
			size = 0,
			mode = mode,
			id = count,
			changed = time,
			modified = time,
			links = 1,
		}
	end

	local root = make(nil, FOLDER, {})
	local top = root.entries :: { [string]: Node }

	for path, text in given do
		local at = root
		local names = string.split(path, "/")
		for i, name in names do
			local entries = at.entries
			if name == "" or name == "." or not entries then
				continue
			end
			local last = i == #names
			local node = entries[name]
				or make(at, if last then FILE else FOLDER, if last then nil else {})
			entries[name] = node
			at = node
		end
		at.data, at.size = buffer.fromstring(text), #text
	end
	top.tmp = top.tmp or make(root, SHARED, {})

	local function add(place: { string }, files: { [string]: () -> string })
		local function within(folder: Node, name: string, fill: (() -> string)?): Node
			local entries = folder.entries or {}
			local node = entries[name]
			-- A file the host gave stays as it is.
			if not node then
				node =
					make(folder, if fill then READ_FILE else READ_FOLDER, if fill then nil else {})
				node.system, node.fill = true, fill
				entries[name] = node
			end
			return node
		end

		local folder = root
		for _, name in place do
			folder = within(folder, name)
		end
		for path, fill in files do
			local at = folder
			local names = string.split(path, "/")
			for i, name in names do
				at = within(at, name, if i == #names then fill else nil)
			end
		end
	end

	local zones, locales = false, false
	local function mount(path: string)
		if not zones and string.find(path, "zoneinfo", 1, true) then
			zones = true
			add({ "usr", "share", "zoneinfo" }, ZoneFiles.files())
		elseif not locales and string.find(path, "locale", 1, true) then
			locales = true
			add({ "usr", "lib", "locale" }, Locales.files())
		end
	end

	local function find(
		path: string,
		start: Node,
		still: (boolean | "never")?
	): (number, Node, string, Node?)
		mount(path)
		local folder, last, node = start, ".", start :: Node?
		local slash = string.sub(path, -1) == "/"
		local names, links = {}, 0
		push(names, path)
		while #names > 0 do
			local name = table.remove(names) :: string
			if not node then
				return Errno.ENOENT, folder, last, nil
			end
			local entries = node.entries
			if not entries then
				return Errno.ENOTDIR, folder, last, nil
			elseif not FileTree.may(node, SEARCH) then
				return Errno.EACCES, folder, last, nil
			end
			folder, last = node, name
			if name == ".." then
				node = node.parent or node
			elseif name ~= "." then
				node = entries[name]
			end
			local target = node and node.target
			if target and (#names > 0 or not still or slash and still ~= "never") then
				links += 1
				if links > MOST_LINKS then
					return Errno.ELOOP, folder, last, nil
				end
				slash = slash or #names == 0 and string.sub(target, -1) == "/"
				push(names, target)
				node = if string.sub(target, 1, 1) == "/" then root else folder
			end
		end
		if slash and node and not node.entries then
			return Errno.ENOTDIR, folder, last, nil
		end
		if node and node.fill then
			local text = node.fill()
			node.fill, node.data, node.size = nil, buffer.fromstring(text), #text
		end
		return 0, folder, last, node
	end

	return {
		root = root,
		make = make,
		now = now,
		touch = function(node)
			local time = now()
			node.changed, node.modified, node.given = time, time, nil
		end,
		find = find,
	}
end

return FileTree
