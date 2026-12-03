--!strict
local Errno = require("./Errno")
local FileTree = require("./FileTree")

local WRITES, BOTH = 1, 2
local CREATE, EXCLUSIVE, TRUNCATE, APPEND = 0x40, 0x80, 0x200, 0x400
-- AT_FDCWD.
local HERE = 0xFFFFFF9C
local READ, WRITE, SEARCH = 4, 2, 1
local FOLDER, REGULAR, TERMINAL, LINK = 0x4000, 0x8000, 0x2000, 0xA000
local MOST_OPEN = 1024
local LARGEST = 0x4000000

type Node = FileTree.Node
type Open = { node: Node, at: number, reads: boolean, writes: boolean, appends: boolean }

export type Options = {
	stdout: (text: string) -> (),
	-- The next piece of the input, or nil or "" at its end.
	stdin: (() -> string?)?,
	files: { [string]: string }?,
	now: (() -> number)?,
}

type Moment = FileTree.Moment
export type Status = {
	mode: number,
	size: number,
	id: number,
	links: number,
	changed: number,
	read: Moment,
	written: Moment,
}
export type Space = { bytes: number, files: number }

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
	target: (path: string, from: number?) -> string | number,
	list: (fd: number, mem: buffer, at: number, size: number) -> number,
	enter: (folder: string | number) -> number,
	current: () -> string?,
	permit: (file: string | number, mode: number, from: number?) -> number,
	allows: (path: string, wanted: number, from: number?) -> number,
	mask: (mode: number) -> number,
	status: (file: string | number, from: number?, still: boolean?) -> (number, Status?),
	-- "now" is the time it is, and nil leaves the one there was.
	stamp: (
		file: string | number,
		read: (Moment | "now")?,
		written: (Moment | "now")?,
		from: number?,
		still: boolean?
	) -> number,
	space: (file: string | number) -> (number, Space?),
	contents: () -> { [string]: string },
}

local Files = {}

local function moment(time: number): Moment
	return { seconds = math.floor(time), nanoseconds = math.floor(time % 1 * 1e9) }
end

local function statusOf(node: Node): Status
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
	return {
		mode = kind + node.mode,
		size = if node.entries then 4096 else node.size,
		id = node.id,
		links = links,
		changed = node.changed,
		read = if node.given then node.given.read else moment(node.modified),
		written = if node.given then node.given.written else moment(node.modified),
	}
end

function Files.new(options: Options): Files
	local tree = FileTree.new(options.files or {}, options.now or function()
		return 0
	end)
	local root, make, touch, may = tree.root, tree.make, tree.touch, FileTree.may
	local current = root
	local mask = 0x12

	-- Standard input and output stand in the table for no node.
	local opened: { [number]: Open | "in" | "out" } = { [0] = "in", [1] = "out", [2] = "out" }
	local typed, taken, ended = "", 0, false
	local self = {} :: Files

	local function find(
		path: string,
		from: number?,
		still: (boolean | "never")?
	): (number, Node, string, Node?)
		if string.sub(path, 1, 1) == "/" then
			return tree.find(path, root, still)
		elseif path == "" then
			return Errno.ENOENT, current, "", nil
		elseif not from or from == HERE then
			return tree.find(path, current, still)
		end
		local open = opened[from]
		if not open then
			return Errno.EBADF, current, "", nil
		elseif type(open) == "string" or not open.node.entries then
			return Errno.ENOTDIR, current, "", nil
		end
		return tree.find(path, open.node, still)
	end

	local function get(file: string | number, from: number?, still: boolean?): (number, Node?)
		if type(file) == "string" then
			local bad, _, _, node = find(file, from, still)
			return if bad == 0 and not node then Errno.ENOENT else bad, node
		end
		local open = opened[file]
		if not open then
			return Errno.EBADF, nil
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
		return if fd >= MOST_OPEN then Errno.EMFILE else fd
	end

	function self.open(path, flags, mode, from, folder, still)
		local way = flags % 4
		local new = bit32.btest(flags, CREATE) and bit32.btest(flags, EXCLUSIVE)
		local bad, parent, name, node = find(path, from, still or new)
		if bad ~= 0 then
			return bad
		elseif way == 3 then
			return Errno.EINVAL
		elseif node and new then
			return Errno.EEXIST
		elseif node and node.target then
			return if folder then Errno.ENOTDIR else Errno.ELOOP
		elseif not node and not bit32.btest(flags, CREATE) then
			return Errno.ENOENT
		end
		local fd = free(0)
		if fd < 0 then
			return fd
		end
		if not node then
			if string.sub(path, -1) == "/" then
				return Errno.EISDIR
			elseif not may(parent, WRITE) then
				return Errno.EACCES
			end
			local allowed = bit32.band(mode or 0x1B6, bit32.bnot(mask), 0xFFF)
			local made = make(parent, allowed, nil);
			(parent.entries :: any)[name] = made
			touch(parent)
			node = made
		else
			local writes = way ~= 0 or bit32.btest(flags, TRUNCATE)
			if node.entries and (writes or bit32.btest(flags, CREATE)) then
				return Errno.EISDIR
			elseif folder and not node.entries then
				return Errno.ENOTDIR
			elseif way ~= WRITES and not may(node, READ) or writes and not may(node, WRITE) then
				return Errno.EACCES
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
			return Errno.EBADF
		end
		opened[fd] = nil
		return 0
	end

	function self.copy(fd, to)
		if not opened[fd] or to and to >= MOST_OPEN then
			return Errno.EBADF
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
			return Errno.EBADF
		elseif open.node.entries then
			return Errno.EISDIR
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
			return Errno.EBADF
		end
		local node = open.node
		local from = if open.appends then node.size else open.at
		if from + size > LARGEST then
			return Errno.EFBIG
		elseif size > 0 then
			FileTree.grow(node, from + size)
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
			return Errno.EBADF
		elseif type(open) == "string" then
			return Errno.ESPIPE
		end
		local from = if whence == 0
			then 0
			elseif whence == 1 then open.at
			elseif whence == 2 then open.node.size
			else -math.huge
		if from + offset < 0 or from + offset > 0x7FFFFFFF then
			return Errno.EINVAL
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
				return Errno.EINVAL
			end
		elseif node and node.entries then
			return Errno.EISDIR
		elseif node and not may(node, WRITE) then
			return Errno.EACCES
		end
		if not node or size < 0 then
			return Errno.EINVAL
		elseif size > LARGEST then
			return Errno.EFBIG
		end
		if size > node.size then
			FileTree.grow(node, size)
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
			return Errno.ENOENT
		end
		local entries = node.entries
		if not folder and entries then
			return Errno.EISDIR
		elseif folder and not entries then
			return Errno.ENOTDIR
		elseif node == root then
			return Errno.EBUSY
		elseif name == "." then
			return Errno.EINVAL
		elseif name == ".." or entries and next(entries) then
			return Errno.ENOTEMPTY
		elseif not may(parent, WRITE) then
			return Errno.EACCES
		end
		(parent.entries :: any)[name] = nil
		node.links -= 1
		node.changed = tree.now()
		touch(parent)
		return 0
	end

	function self.rename(from, to, a, b, flags)
		local bad, parent, name, node = find(from, a, "never")
		local worse, target, new, old = find(to, b, "never")
		if bad ~= 0 or worse ~= 0 then
			return if bad ~= 0 then bad else worse
		elseif not node then
			return Errno.ENOENT
		elseif (flags or 0) > 1 then
			return Errno.EINVAL
		elseif name == "." or name == ".." or new == "." or new == ".." then
			return Errno.EBUSY
		elseif old and flags == 1 then
			return Errno.EEXIST
		elseif node == old then
			return 0
		elseif not may(parent, WRITE) or not may(target, WRITE) then
			return Errno.EACCES
		end
		if node.entries then
			local above: Node? = target
			while above do
				if above == node then
					return Errno.EINVAL
				end
				above = above.parent
			end
			if old and not old.entries then
				return Errno.ENOTDIR
			elseif old and next(old.entries :: any) then
				return Errno.ENOTEMPTY
			end
		elseif old and old.entries then
			return Errno.EISDIR
		elseif string.sub(to, -1) == "/" then
			return Errno.ENOTDIR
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
			return Errno.ENOENT
		elseif old then
			return Errno.EEXIST
		elseif node.entries then
			return Errno.EPERM
		elseif node.links == 0 then
			return Errno.ENOENT
		elseif node.links >= 65000 then
			return Errno.EMLINK
		elseif not may(parent, WRITE) then
			return Errno.EACCES
		end
		(parent.entries :: any)[name] = node
		node.links += 1
		node.changed = tree.now()
		touch(parent)
		return 0
	end

	function self.symlink(target, path, from)
		local bad, parent, name, old = find(path, from, "never")
		if target == "" then
			return Errno.ENOENT
		elseif bad ~= 0 then
			return bad
		elseif old then
			return Errno.EEXIST
		elseif string.sub(path, -1) == "/" then
			return Errno.ENOENT
		elseif not may(parent, WRITE) then
			return Errno.EACCES
		end
		local node = make(parent, 0x1FF, nil)
		node.target, node.size = target, #target;
		(parent.entries :: any)[name] = node
		touch(parent)
		return 0
	end

	function self.target(path, from)
		local bad, node = get(path, from, true)
		return if bad ~= 0 then bad elseif node and node.target then node.target else Errno.EINVAL
	end

	function self.make(path, mode, from)
		local bad, parent, name, node = find(path, from, "never")
		if bad ~= 0 then
			return bad
		elseif node then
			return Errno.EEXIST
		elseif not may(parent, WRITE) then
			return Errno.EACCES
		end
		local allowed = bit32.band(mode, bit32.bnot(mask), 0x3FF);
		(parent.entries :: any)[name] = make(parent, allowed, {})
		touch(parent)
		return 0
	end

	function self.list(fd, mem, at, size)
		local open = opened[fd]
		if not open then
			return Errno.EBADF
		elseif type(open) == "string" or not open.node.entries then
			return Errno.ENOTDIR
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
				return if used == 0 then Errno.EINVAL else used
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
			return Errno.ENOTDIR
		elseif not may(node, SEARCH) then
			return Errno.EACCES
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
			node.changed = tree.now()
		end
		return bad
	end

	function self.allows(path, wanted, from)
		local bad, node = get(path, from)
		if wanted > 7 then
			return Errno.EINVAL
		elseif bad ~= 0 or not node then
			return bad
		end
		return if may(node, wanted) then 0 else Errno.EACCES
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
			return 0,
				{
					mode = TERMINAL + 0x190,
					size = 0,
					id = 1,
					links = 1,
					changed = 0,
					read = moment(0),
					written = moment(0),
				}
		end
		return 0, statusOf(node)
	end

	function self.stamp(file, read, written, from, still)
		local bad, node = get(file, from, still)
		if bad ~= 0 or not node then
			return bad
		end
		local time = tree.now()
		local old = statusOf(node)
		local function pick(new: (Moment | "now")?, before: Moment): Moment
			return if not new then before elseif type(new) == "string" then moment(time) else new
		end
		node.given = { read = pick(read, old.read), written = pick(written, old.written) }
		node.changed = time
		return 0
	end

	function self.space(file)
		local bad = get(file)
		if bad ~= 0 then
			return bad, nil
		end
		local bytes, count = 0, 0
		local seen: { [Node]: boolean } = {}
		local function walk(node: Node)
			if seen[node] or node.system then
				return
			end
			seen[node] = true
			bytes += math.ceil(node.size / 4096) * 4096
			count += 1
			for _, entry in node.entries or {} do
				walk(entry)
			end
		end
		walk(root)
		return 0, { bytes = bytes, files = count }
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
