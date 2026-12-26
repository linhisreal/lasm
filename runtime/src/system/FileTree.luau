--!strict
const Errno = require("./Errno")
const Locales = require("./Locales")
const ZoneFiles = require("./ZoneFiles")

const MOST_LINKS = 40
const SEARCH = 1
const FILE, FOLDER, SHARED, READ_FILE, READ_FOLDER = 0x1A4, 0x1ED, 0x3FF, 0x124, 0x16D
const PROGRAM, DEVICE = 0x1ED, 0x1B6
-- What a file with one of the host's programs or lasm's own tools holds, before its name.
export const HOSTED, TOOL = "\127ELF lasm program ", "\127ELF lasm tool "
-- Those tools, `env` also where scripts look for it.
const TOOLS = string.split(
	"[ basename cat cp dirname echo env false grep head ls mkdir mv printf pwd rm rmdir sed seq sh sleep sort tail tee test touch tr true wc yes",
	" "
)

export type Moment = { seconds: number, nanoseconds: number }
type Device = "null" | "zero" | "full" | "random" | "urandom"
const DEVICES: { Device } = { "null", "zero", "full", "random", "urandom" }

-- What a descriptor without a file does: a socket, an event counter, a timer or an `epoll`.
export type Own = {
	-- Both give nil if they have to wait.
	read: (size: number, quick: boolean) -> (number?, string),
	write: (text: string, quick: boolean) -> number?,
	ready: (wanted: number) -> number,
	-- When something last arrived, when it last had no room, and since when there is something.
	edges: () -> (number, number, number),
	-- The time at which it will be ready without anyone's doing.
	due: (() -> number?)?,
	-- What the calls made for it work on.
	kind: string,
	its: any,
}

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
	device: Device?,
	-- A `Sockets.Socket`, whose module needs this one.
	socket: any,
	own: Own?,
	-- The same three moments for a pipe.
	arrived: number?,
	filled: number?,
	since: number?,
	-- What may no longer be done to a file of `memfd_create`.
	seals: number?,
}

export type FileTree = {
	root: Node,
	make: (parent: Node?, mode: number, entries: { [string]: Node }?) -> Node,
	touch: (node: Node) -> (),
	now: () -> number,
	-- `still` follows a link at the end only before a slash, and "never" not even then.
	find: (
		path: string,
		start: Node,
		still: (boolean | "never")?,
		outside: (act: () -> ...any) -> ...any
	) -> (number, Node, string, Node?),
}

export function may(node: Node, wanted: number): boolean
	return bit32.band(bit32.rshift(node.mode, 6), wanted) == wanted
end

export function grow(node: Node, size: number)
	if size > buffer.len(node.data) then
		const grown = buffer.create(math.max(size, 2 * buffer.len(node.data), 64))
		buffer.copy(grown, 0, node.data, 0, node.size)
		node.data = grown
	end
end

const function push(names: { string }, path: string)
	const parts = string.split(path, "/")
	for i = #parts, 1, -1 do
		if parts[i] ~= "" then
			table.insert(names, parts[i])
		end
	end
end

export function new(
	given: { [string]: string },
	programs: { [string]: any },
	now: () -> number
): FileTree
	local count = 1

	const function make(parent: Node?, mode: number, entries: { [string]: Node }?): Node
		count += 1
		const time = now()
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

	const root = make(nil, FOLDER, {})
	const top = root.entries :: { [string]: Node }

	const function put(path: string, text: string, mode: number): Node
		local at = root
		const names = string.split(path, "/")
		for i, name in names do
			const entries = at.entries
			if name == "" or name == "." or not entries then
				continue
			end
			const last = i == #names
			const node = entries[name]
				or make(at, if last then mode else FOLDER, if last then nil else {})
			entries[name] = node
			at = node
		end
		at.data, at.size = buffer.fromstring(text), #text
		return at
	end

	for path, text in given do
		put(path, text, FILE)
	end
	for path in programs do
		put(path, HOSTED .. path, PROGRAM).system = true
	end
	top.tmp = top.tmp or make(root, SHARED, {})

	const function within(folder: Node, name: string, fill: (() -> string)?): Node
		const entries = folder.entries or {}
		local node = entries[name]
		-- A file the host gave stays as it is.
		if not node then
			node = make(folder, if fill then READ_FILE else READ_FOLDER, if fill then nil else {})
			node.system, node.fill = true, fill
			entries[name] = node
		end
		return node
	end

	const function add(place: { string }, files: { [string]: () -> string })
		local folder = root
		for _, name in place do
			folder = within(folder, name)
		end
		for path, fill in files do
			local at = folder
			const names = string.split(path, "/")
			for i, name in names do
				at = within(at, name, if i == #names then fill else nil)
			end
		end
	end

	const function tools(place: { string }, names: { string })
		const files = {}
		for _, name in names do
			files[name] = function()
				return TOOL .. name
			end
		end
		add(place, files)
		local folder = root
		for _, name in place do
			folder = within(folder, name)
		end
		for _, name in names do
			const node = within(folder, name)
			if node.system then
				node.mode = READ_FOLDER
			end
		end
	end

	const function devices()
		add({ "dev" }, {})
		const folder = top.dev
		const entries = folder.entries :: { [string]: Node }
		for _, kind: Device in DEVICES do
			const name: string = kind
			if not entries[name] then
				const node = make(folder, DEVICE, nil)
				node.system, node.device = true, kind
				entries[name] = node
			end
		end
	end

	local zones, locales, commands, special = false, false, false, false
	const function mount(path: string, outside: (act: () -> ...any) -> ...any)
		if not commands and (string.find(path, "^/+bin") or string.find(path, "^/+usr/+bin")) then
			commands = true
			tools({ "bin" }, TOOLS)
			tools({ "usr", "bin" }, { "env" })
		elseif not special and string.find(path, "^/+dev") then
			special = true
			devices()
		end
		if not zones and string.find(path, "zoneinfo", 1, true) then
			zones = true
			add({ "usr", "share", "zoneinfo" }, outside(ZoneFiles.files))
		elseif not locales and string.find(path, "locale", 1, true) then
			locales = true
			add({ "usr", "lib", "locale" }, outside(Locales.files))
		end
	end

	const function find(
		path: string,
		start: Node,
		still: (boolean | "never")?,
		outside: (act: () -> ...any) -> ...any
	): (number, Node, string, Node?)
		if still ~= "never" then
			mount(
				if start == root and string.sub(path, 1, 1) ~= "/" then "/" .. path else path,
				outside
			)
		end
		local folder, last, node = start, ".", start :: Node?
		local slash = string.sub(path, -1) == "/"
		local names, links = {}, 0
		push(names, path)
		while #names > 0 do
			const name = table.remove(names) :: string
			if not node then
				return Errno.ENOENT, folder, last, nil
			end
			const entries = node.entries
			if not entries then
				return Errno.ENOTDIR, folder, last, nil
			elseif not may(node, SEARCH) then
				return Errno.EACCES, folder, last, nil
			end
			folder, last = node, name
			if name == ".." then
				node = node.parent or node
			elseif name ~= "." then
				node = entries[name]
			end
			const target = node and node.target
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
			const text: string = outside(node.fill)
			node.fill, node.data, node.size = nil, buffer.fromstring(text), #text
		end
		return 0, folder, last, node
	end

	return {
		root = root,
		make = make,
		now = now,
		touch = function(node)
			const time = now()
			node.changed, node.modified, node.given = time, time, nil
			-- A file a program wrote is its own.
			node.system = nil
		end,
		find = find,
	}
end
