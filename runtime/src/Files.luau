--!strict
-- The files a program opens. They live in memory, in folders; the host gives the first ones and
-- gets them all back.
local Locales = require("./Locales")
local ZoneFiles = require("./ZoneFiles")

local ENOENT, EBADF, EACCES, EEXIST, ENOTDIR, EISDIR = -2, -9, -13, -17, -20, -21
local EINVAL, EMFILE, EFBIG, ESPIPE, ENOTEMPTY, EBUSY = -22, -24, -27, -29, -39, -16
local EPERM, EMLINK, ELOOP = -1, -31, -40
-- How many symbolic links a path may go through.
local MOST_LINKS = 40
local WRITES, BOTH = 1, 2
local CREATE, EXCLUSIVE, TRUNCATE, APPEND = 0x40, 0x80, 0x200, 0x400
-- AT_FDCWD.
local HERE = 0xFFFFFF9C
local READ, WRITE, SEARCH = 4, 2, 1
local FOLDER, REGULAR, TERMINAL, LINK = 0x4000, 0x8000, 0x2000, 0xA000
local MOST_OPEN = 1024
local LARGEST = 0x4000000

type Node = {
	-- What a folder holds; nil for a file.
	entries: { [string]: Node }?,
	parent: Node?,
	-- The path in a symbolic link.
	target: string?,
	-- What gives a time zone's file its bytes, until it is first used.
	fill: (() -> string)?,
	-- Whether it came with the runtime.
	system: boolean?,
	data: buffer,
	size: number,
	mode: number,
	id: number,
	changed: number,
	links: number,
}
type Open = { node: Node, at: number, reads: boolean, writes: boolean, appends: boolean }

export type Options = {
	stdout: (text: string) -> (),
	-- The next piece of the input, or nil or "" at its end.
	stdin: (() -> string?)?,
	files: { [string]: string }?,
	-- Seconds since 1970.
	now: (() -> number)?,
}

export type Status = { mode: number, size: number, id: number, links: number, changed: number }

--- Each call returns its result or a negative error number. `from` is the descriptor of the
--- folder a path starts in, the current one if left out.
export type Files = {
	open: (
		path: string,
		flags: number,
		mode: number?,
		from: number?,
		folder: boolean?,
		still: boolean?
	) -> number,
	close: (fd: number) -> number,
	copy: (fd: number, to: number?) -> number,
	read: (fd: number, mem: buffer, at: number, size: number) -> number,
	write: (fd: number, mem: buffer, at: number, size: number) -> number,
	seek: (fd: number, offset: number, whence: number) -> number,
	resize: (file: string | number, size: number) -> number,
	remove: (path: string, from: number?, folder: boolean?) -> number,
	rename: (from: string, to: string, a: number?, b: number?, flags: number?) -> number,
	make: (path: string, mode: number, from: number?) -> number,
	link: (from: string, to: string, a: number?, b: number?, follow: boolean?) -> number,
	symlink: (target: string, path: string, from: number?) -> number,
	-- The path in a symbolic link, or an error number.
	target: (path: string, from: number?) -> string | number,
	-- Writes entries as getdents64 does.
	list: (fd: number, mem: buffer, at: number, size: number) -> number,
	enter: (folder: string | number) -> number,
	-- The path of the current folder.
	current: () -> string?,
	permit: (file: string | number, mode: number, from: number?) -> number,
	allows: (path: string, wanted: number, from: number?) -> number,
	mask: (mode: number) -> number,
	-- `still` looks at a symbolic link itself and not at what it leads to.
	status: (file: string | number, from: number?, still: boolean?) -> (number, Status?),
	contents: () -> { [string]: string },
}

local Files = {}

function Files.new(options: Options): Files
	local count = 1
	local mask = 0x12
	local function make(parent: Node?, mode: number, entries: { [string]: Node }?): Node
		count += 1
		return {
			entries = entries,
			parent = parent,
			data = buffer.create(0),
			size = 0,
			mode = mode,
			id = count,
			changed = if options.now then options.now() else 0,
			links = 1,
		}
	end
	local function touch(node: Node)
		node.changed = if options.now then options.now() else 0
	end

	local root = make(nil, 0x1ED, {})
	local current = root
	for path, text in options.files or {} do
		local at = root
		local names = string.split(path, "/")
		for i, name in names do
			local entries = at.entries
			if name == "" or name == "." or not entries then
				continue
			end
			local last = i == #names
			local node = entries[name]
				or make(at, if last then 0x1A4 else 0x1ED, if last then nil else {})
			entries[name] = node
			at = node
		end
		at.data, at.size = buffer.fromstring(text), #text
	end
	local top = root.entries :: { [string]: Node }
	top.tmp = top.tmp or make(root, 0x3FF, {})

	-- Standard input and output stand in the table for no node.
	local opened: { [number]: Open | "in" | "out" } = { [0] = "in", [1] = "out", [2] = "out" }
	local typed, taken, ended = "", 0, false
	local self = {} :: Files

	-- Adds files that Linux has in a folder of /usr, where the host gave no such file.
	local function add(place: { string }, files: { [string]: () -> string })
		local function within(folder: Node, name: string, fill: (() -> string)?): Node
			local entries = folder.entries or {}
			local node = entries[name]
			if not node then
				node = make(folder, if fill then 0x124 else 0x16D, if fill then nil else {})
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

	local function may(node: Node, wanted: number): boolean
		return bit32.band(bit32.rshift(node.mode, 6), wanted) == wanted
	end

	-- The folder a path ends in, the name there, and what has it now; or an error number. A
	-- symbolic link at the end is followed, with `still` only if a slash comes after it, and with
	-- "never" not then either.
	local function find(
		path: string,
		from: number?,
		still: (boolean | "never")?
	): (number, Node, string, Node?)
		local at = current
		if not zones and string.find(path, "zoneinfo", 1, true) then
			zones = true
			add({ "usr", "share", "zoneinfo" }, ZoneFiles.files())
		elseif not locales and string.find(path, "locale", 1, true) then
			locales = true
			add({ "usr", "lib", "locale" }, Locales.files())
		end
		if string.sub(path, 1, 1) == "/" then
			at = root
		elseif path == "" then
			return ENOENT, at, "", nil
		elseif from and from ~= HERE then
			local open = opened[from]
			if not open then
				return EBADF, at, "", nil
			elseif type(open) == "string" or not open.node.entries then
				return ENOTDIR, at, "", nil
			end
			at = open.node
		end
		local folder, last, node = at, ".", at :: Node?
		local slash = string.sub(path, -1) == "/"
		local names, links = {}, 0
		local function push(more: string)
			local parts = string.split(more, "/")
			for i = #parts, 1, -1 do
				if parts[i] ~= "" then
					table.insert(names, parts[i])
				end
			end
		end
		push(path)
		while #names > 0 do
			local name = table.remove(names) :: string
			if not node then
				return ENOENT, folder, last, nil
			end
			local entries = node.entries
			if not entries then
				return ENOTDIR, folder, last, nil
			elseif not may(node, SEARCH) then
				return EACCES, folder, last, nil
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
					return ELOOP, folder, last, nil
				end
				slash = slash or #names == 0 and string.sub(target, -1) == "/"
				push(target)
				node = if string.sub(target, 1, 1) == "/" then root else folder
			end
		end
		if slash and node and not node.entries then
			return ENOTDIR, folder, last, nil
		end
		if node and node.fill then
			local text = node.fill()
			node.fill, node.data, node.size = nil, buffer.fromstring(text), #text
		end
		return 0, folder, last, node
	end

	-- A node by path or by descriptor.
	local function get(file: string | number, from: number?, still: boolean?): (number, Node?)
		if type(file) == "string" then
			local bad, _, _, node = find(file, from, still)
			return if bad == 0 and not node then ENOENT else bad, node
		end
		local open = opened[file]
		if not open then
			return EBADF, nil
		elseif type(open) == "string" then
			return 0, nil
		end
		return 0, open.node
	end

	local function free(first: number): number
		local fd = first
		while opened[fd] do
			fd += 1
		end
		return if fd >= MOST_OPEN then EMFILE else fd
	end

	local function grow(node: Node, size: number)
		if size > buffer.len(node.data) then
			local grown = buffer.create(math.max(size, 2 * buffer.len(node.data), 64))
			buffer.copy(grown, 0, node.data, 0, node.size)
			node.data = grown
		end
	end

	function self.open(path, flags, mode, from, folder, still)
		local way = flags % 4
		local new = bit32.btest(flags, CREATE) and bit32.btest(flags, EXCLUSIVE)
		local bad, parent, name, node = find(path, from, still or new)
		if bad ~= 0 then
			return bad
		elseif way == 3 then
			return EINVAL
		elseif node and new then
			return EEXIST
		elseif node and node.target then
			return if folder then ENOTDIR else ELOOP
		elseif not node and not bit32.btest(flags, CREATE) then
			return ENOENT
		end
		local fd = free(0)
		if fd < 0 then
			return fd
		end
		if not node then
			if string.sub(path, -1) == "/" then
				return EISDIR
			elseif not may(parent, WRITE) then
				return EACCES
			end
			local allowed = bit32.band(mode or 0x1B6, bit32.bnot(mask), 0xFFF)
			local made = make(parent, allowed, nil);
			(parent.entries :: any)[name] = made
			touch(parent)
			node = made
		else
			local writes = way ~= 0 or bit32.btest(flags, TRUNCATE)
			if node.entries and (writes or bit32.btest(flags, CREATE)) then
				return EISDIR
			elseif folder and not node.entries then
				return ENOTDIR
			elseif way ~= WRITES and not may(node, READ) or writes and not may(node, WRITE) then
				return EACCES
			elseif bit32.btest(flags, TRUNCATE) then
				node.data, node.size = buffer.create(0), 0
				touch(node)
			end
		end
		opened[fd] = {
			node = node :: Node,
			at = 0,
			reads = way ~= WRITES,
			writes = way == WRITES or way == BOTH,
			appends = bit32.btest(flags, APPEND),
		}
		return fd
	end

	function self.close(fd)
		if not opened[fd] then
			return EBADF
		end
		opened[fd] = nil
		return 0
	end

	function self.copy(fd, to)
		if not opened[fd] or to and to >= MOST_OPEN then
			return EBADF
		end
		local new = to or free(0)
		if new >= 0 then
			opened[new] = opened[fd]
		end
		return new
	end

	function self.read(fd, mem, at, size)
		local open = opened[fd]
		if open == "in" then
			if taken == #typed and not ended and size > 0 then
				typed, taken = if options.stdin then options.stdin() or "" else "", 0
				ended = typed == ""
			end
			local some = math.min(size, #typed - taken)
			if some > 0 then
				buffer.writestring(mem, at, string.sub(typed, taken + 1, taken + some))
				taken += some
			end
			return some
		elseif not open or open == "out" or not open.reads then
			return EBADF
		elseif open.node.entries then
			return EISDIR
		end
		local some = math.clamp(open.node.size - open.at, 0, size)
		if some > 0 then
			buffer.copy(mem, at, open.node.data, open.at, some)
			open.at += some
		end
		return some
	end

	function self.write(fd, mem, at, size)
		local open = opened[fd]
		if open == "out" then
			options.stdout(buffer.readstring(mem, at, size))
			return size
		elseif not open or open == "in" or not open.writes then
			return EBADF
		end
		local node = open.node
		local from = if open.appends then node.size else open.at
		if from + size > LARGEST then
			return EFBIG
		elseif size > 0 then
			grow(node, from + size)
			buffer.copy(node.data, from, mem, at, size)
			node.size = math.max(node.size, from + size)
			open.at = from + size
			touch(node)
		end
		return size
	end

	function self.seek(fd, offset, whence)
		local open = opened[fd]
		if not open then
			return EBADF
		elseif type(open) == "string" then
			return ESPIPE
		end
		local from = if whence == 0
			then 0
			elseif whence == 1 then open.at
			elseif whence == 2 then open.node.size
			else -math.huge
		if from + offset < 0 or from + offset > 0x7FFFFFFF then
			return EINVAL
		end
		open.at = from + offset
		return open.at
	end

	function self.resize(file, size)
		local bad, node = get(file)
		if bad ~= 0 then
			return bad
		elseif type(file) == "number" then
			local open = opened[file]
			if type(open) == "string" or not open.writes then
				return EINVAL
			end
		elseif node and node.entries then
			return EISDIR
		elseif node and not may(node, WRITE) then
			return EACCES
		end
		if not node or size < 0 then
			return EINVAL
		elseif size > LARGEST then
			return EFBIG
		end
		if size > node.size then
			grow(node, size)
		else
			-- What lies past the end has to read as zeros if the file grows again.
			buffer.fill(node.data, size, 0, node.size - size)
		end
		node.size = size
		touch(node)
		return 0
	end

	function self.remove(path, from, folder)
		local bad, parent, name, node = find(path, from, "never")
		if bad ~= 0 then
			return bad
		elseif not node then
			return ENOENT
		end
		local entries = node.entries
		if not folder and entries then
			return EISDIR
		elseif folder and not entries then
			return ENOTDIR
		elseif node == root then
			return EBUSY
		elseif name == "." then
			return EINVAL
		elseif name == ".." or entries and next(entries) then
			return ENOTEMPTY
		elseif not may(parent, WRITE) then
			return EACCES
		end
		(parent.entries :: any)[name] = nil
		node.links -= 1
		touch(node)
		touch(parent)
		return 0
	end

	function self.rename(from, to, a, b, flags)
		local bad, parent, name, node = find(from, a, "never")
		local worse, target, new, old = find(to, b, "never")
		if bad ~= 0 or worse ~= 0 then
			return if bad ~= 0 then bad else worse
		elseif not node then
			return ENOENT
		elseif (flags or 0) > 1 then
			return EINVAL
		elseif name == "." or name == ".." or new == "." or new == ".." then
			return EBUSY
		elseif old and flags == 1 then
			return EEXIST
		elseif node == old then
			return 0
		elseif not may(parent, WRITE) or not may(target, WRITE) then
			return EACCES
		end
		if node.entries then
			local above: Node? = target
			while above do
				if above == node then
					return EINVAL
				end
				above = above.parent
			end
			if old and not old.entries then
				return ENOTDIR
			elseif old and next(old.entries :: any) then
				return ENOTEMPTY
			end
		elseif old and old.entries then
			return EISDIR
		elseif string.sub(to, -1) == "/" then
			return ENOTDIR
		end
		if old then
			old.links -= 1
		end
		(parent.entries :: any)[name] = nil
		(target.entries :: any)[new] = node
		node.parent = target
		touch(parent)
		touch(target)
		return 0
	end

	function self.link(from, to, a, b, follow)
		local bad, _, _, node = find(from, a, not follow)
		local worse, parent, name, old = find(to, b, "never")
		if bad ~= 0 or worse ~= 0 then
			return if bad ~= 0 then bad else worse
		elseif not node or string.sub(to, -1) == "/" and not old then
			return ENOENT
		elseif old then
			return EEXIST
		elseif node.entries then
			return EPERM
		elseif node.links == 0 then
			return ENOENT
		elseif node.links >= 65000 then
			return EMLINK
		elseif not may(parent, WRITE) then
			return EACCES
		end
		(parent.entries :: any)[name] = node
		node.links += 1
		touch(node)
		touch(parent)
		return 0
	end

	function self.symlink(target, path, from)
		local bad, parent, name, old = find(path, from, "never")
		if target == "" then
			return ENOENT
		elseif bad ~= 0 then
			return bad
		elseif old then
			return EEXIST
		elseif string.sub(path, -1) == "/" then
			return ENOENT
		elseif not may(parent, WRITE) then
			return EACCES
		end
		local node = make(parent, 0x1FF, nil)
		node.target, node.size = target, #target;
		(parent.entries :: any)[name] = node
		touch(parent)
		return 0
	end

	function self.target(path, from)
		local bad, node = get(path, from, true)
		return if bad ~= 0 then bad elseif node and node.target then node.target else EINVAL
	end

	function self.make(path, mode, from)
		local bad, parent, name, node = find(path, from, "never")
		if bad ~= 0 then
			return bad
		elseif node then
			return EEXIST
		elseif not may(parent, WRITE) then
			return EACCES
		end
		local allowed = bit32.band(mode, bit32.bnot(mask), 0x3FF);
		(parent.entries :: any)[name] = make(parent, allowed, {})
		touch(parent)
		return 0
	end

	function self.list(fd, mem, at, size)
		local open = opened[fd]
		if not open then
			return EBADF
		elseif type(open) == "string" or not open.node.entries then
			return ENOTDIR
		end
		local node = open.node
		local entries = node.entries :: { [string]: Node }
		local names = {}
		for name in entries do
			table.insert(names, name)
		end
		table.sort(names)
		table.insert(names, 1, "..")
		table.insert(names, 1, ".")
		local used = 0
		while open.at < #names do
			local name = names[open.at + 1]
			local length = math.ceil((#name + 20) / 8) * 8
			if used + length > size then
				return if used == 0 then EINVAL else used
			end
			local entry = if name == "."
				then node
				elseif name == ".." then node.parent or node
				else entries[name]
			local to = at + used
			open.at += 1
			buffer.fill(mem, to, 0, length)
			buffer.writeu32(mem, to, entry.id)
			buffer.writeu32(mem, to + 8, open.at)
			buffer.writeu16(mem, to + 16, length)
			buffer.writeu8(mem, to + 18, if entry.entries then 4 elseif entry.target then 10 else 8)
			buffer.writestring(mem, to + 19, name)
			used += length
		end
		return used
	end

	function self.enter(folder)
		local bad, node = get(folder)
		if bad ~= 0 then
			return bad
		elseif not node or not node.entries then
			return ENOTDIR
		elseif not may(node, SEARCH) then
			return EACCES
		end
		current = node
		return 0
	end

	function self.current(): string?
		local path: string = ""
		local at = current
		while at.parent do
			if at.links == 0 then
				return nil
			end
			for name, node in at.parent.entries :: { [string]: Node } do
				if node == at then
					path = `/{name}{path}`
				end
			end
			at = at.parent
		end
		return if path == "" then "/" else path
	end

	function self.permit(file, mode, from)
		local bad, node = get(file, from)
		if bad == 0 and node then
			node.mode = mode % 0x1000
			touch(node)
		end
		return bad
	end

	function self.allows(path, wanted, from)
		local bad, node = get(path, from)
		if wanted > 7 then
			return EINVAL
		elseif bad ~= 0 or not node then
			return bad
		end
		return if may(node, wanted) then 0 else EACCES
	end

	function self.mask(mode)
		local old = mask
		mask = mode % 0x200
		return old
	end

	function self.status(file, from, still)
		local bad, node = get(file, from, still)
		if bad ~= 0 then
			return bad, nil
		elseif not node then
			return 0, { mode = TERMINAL + 0x190, size = 0, id = 1, links = 1, changed = 0 }
		end
		local links, kind = node.links, REGULAR
		if node.target then
			kind = LINK
		elseif node.entries then
			kind = FOLDER
			if links > 0 then
				links = 2
				for _, entry in node.entries do
					links += if entry.entries then 1 else 0
				end
			end
		end
		return 0,
			{
				mode = kind + node.mode,
				size = if node.entries then 4096 else node.size,
				id = node.id,
				links = links,
				changed = node.changed,
			}
	end

	function self.contents()
		local all = {}
		local function walk(node: Node, path: string)
			for name, entry in node.entries or {} do
				if entry.entries then
					walk(entry, `{path}{name}/`)
				elseif not entry.target and not entry.system then
					all[path .. name] = buffer.readstring(entry.data, 0, entry.size)
				end
			end
		end
		walk(root, "")
		return all
	end

	return self
end

return Files
