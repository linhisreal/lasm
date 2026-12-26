--!strict
const Errno = require("./Errno")
const FileTree = require("./FileTree")
const Network = require("./Network")

const WRITES, BOTH = 1, 2
const CREATE, EXCLUSIVE, TRUNCATE, APPEND, QUICK = 0x40, 0x80, 0x200, 0x400, 0x800
-- O_CLOEXEC.
const SHUT = 0x80000
-- The commands of `fcntl`.
const COPY, GET_SHUT, SET_SHUT, GET_FLAGS, SET_FLAGS = 0, 1, 2, 3, 4
const GET_LOCK, SET_LOCK, WAIT_LOCK, COPY_SHUT = 5, 6, 7, 1030
-- AT_FDCWD.
const HERE = 0xFFFFFF9C
const READ, WRITE, SEARCH = 4, 2, 1
const FOLDER, REGULAR, TERMINAL, LINK, QUEUE = 0x4000, 0x8000, 0x2000, 0xA000, 0x1000
const SOCKET = 0xC000
-- 256 times the major number, and the minor one.
const NUMBERS = { null = 0x103, zero = 0x105, full = 0x107, random = 0x108, urandom = 0x109 }
const TTY = 0x8800
-- The bytes a pipe holds, and how many go in as one.
const PIPE, TOGETHER = 0x10000, 4096
const MOST_OPEN = 1024
-- What opens as a copy of a descriptor.
const SAME = { ["/dev/stdin"] = 0, ["/dev/stdout"] = 1, ["/dev/stderr"] = 2 }
-- What `poll` tells.
const CAN_READ, CAN_WRITE, BROKEN, HUNG_UP, INVALID = 1, 4, 8, 16, 32
-- POLLRDNORM and POLLWRNORM, which mean the same as the first two.
const NORMAL_READ, NORMAL_WRITE = 0x40, 0x100
-- F_SEAL_SHRINK, F_SEAL_GROW and F_SEAL_WRITE, and the commands for seals.
const NO_SHRINKING, NO_GROWING, NO_WRITING, NO_SEALING = 2, 4, 8, 1
const ADD_SEALS, GET_SEALS = 1033, 1034
const LARGEST = 0x4000000

type Node = FileTree.Node
export type Open = {
	node: Node,
	at: number,
	reads: boolean,
	writes: boolean,
	appends: boolean,
	-- O_NONBLOCK, for a pipe or a socket.
	quick: boolean?,
}
export type Which = Open | "in" | "out" | "err"
export type Table = { [number]: Which }
-- The descriptors that a program run by `exec` doesn't get.
type Shut = { [number]: boolean }
-- What processes have in common, and what a new one gets a copy of.
type Family = {
	tree: FileTree.FileTree,
	input: { typed: string, taken: number, ended: boolean },
	tables: { [Table]: true },
	opened: Table,
	shut: Shut,
	current: Node,
	mask: number,
	common: Common,
}
-- Counts what happens to pipes and the like, and has what sockets share once there are any.
export type Common = { moments: number, sockets: any, tidy: (() -> ())? }

-- What the modules for other kinds of descriptors work with.
export type Host = {
	opened: Table,
	tables: { [Table]: true },
	shut: Shut,
	common: Common,
	free: (first: number) -> number,
	-- A descriptor for something without a name, at the first number that is free or a given one.
	put: (own: FileTree.Own?, flags: number, fd: number?) -> (number, Node),
	make: (parent: Node?, mode: number, entries: { [string]: Node }?) -> Node,
	touch: (node: Node) -> (),
	mask: () -> number,
	find: (path: string, last: boolean) -> (number, Node, string, Node?),
	network: Network.Network?,
	-- Runs what may suspend the program.
	outside: (act: () -> ...any) -> ...any,
	-- Keeps a message that a program sent to the system's log.
	log: (text: string) -> (),
	ready: (open: Which, wanted: number) -> number,
	edges: (open: Which) -> (number, number, number),
	-- The next moment.
	tick: () -> number,
}

export type Options = {
	stdout: (text: string) -> (),
	stderr: ((text: string) -> ())?,
	-- What programs send to the system's log, and how urgent it is: 0 to 7, 0 most of all.
	syslog: ((text: string, level: number) -> ())?,
	-- The next piece of the input, or nil or "" at its end.
	stdin: (() -> string?)?,
	network: Network.Network?,
	outside: ((act: () -> ...any) -> ...any)?,
	files: { [string]: string }?,
	programs: { [string]: any }?,
	now: (() -> number)?,
}

type Moment = FileTree.Moment
export type Status = {
	mode: number,
	size: number,
	id: number,
	links: number,
	-- The device's number, for one.
	special: number?,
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
	copy: (fd: number, to: number?, shut: boolean?) -> number,
	-- `fcntl`.
	control: (fd: number, command: number, value: number) -> number,
	-- Both give nil if a pipe has nothing to read or no room yet.
	read: (fd: number, mem: buffer, at: number, size: number) -> number?,
	write: (fd: number, mem: buffer, at: number, size: number) -> number?,
	-- What `poll` says of a descriptor: 1 to read, 4 to write, and what is wrong.
	ready: (fd: number, wanted: number) -> number,
	pipe: (quick: boolean, shut: boolean?) -> (number, number),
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
	-- What an executable file holds.
	program: (path: string) -> (number, string),
	host: Host,
	-- When something here gets ready by itself.
	due: () -> number?,
	-- `replaced` is for a program that `exec` runs in this one's place.
	fork: (options: Options, replaced: boolean?) -> Files,
	-- Closes what a process that ends had open.
	leave: () -> (),
}

const function moment(time: number): Moment
	return { seconds = math.floor(time), nanoseconds = math.floor(time % 1 * 1e9) }
end

const function statusOf(node: Node): Status
	local links, kind = node.links, REGULAR
	if node.pipe then
		kind = QUEUE
	elseif node.socket then
		kind = SOCKET
	elseif node.device then
		kind = TERMINAL
	elseif node.target then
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
		special = if node.device then NUMBERS[node.device] else nil,
		changed = node.changed,
		read = if node.given then node.given.read else moment(node.modified),
		written = if node.given then node.given.written else moment(node.modified),
	}
end

export function new(options: Options, family: Family?): Files
	const tree = if family then
			family.tree
		else
			FileTree.new(options.files or {}, options.programs or {}, options.now or function()
				return 0
			end)
	const root, make, touch, may = tree.root, tree.make, tree.touch, FileTree.may
	local current = if family then family.current else root
	local mask = if family then family.mask else 0x12

	-- Standard input and output stand in the table for no node.
	const opened: Table = if family then family.opened else { [0] = "in", [1] = "out", [2] = "err" }
	const shut: Shut = if family then table.clone(family.shut) else {}
	const input = if family then family.input else { typed = "", taken = 0, ended = false }
	const tables: { [Table]: true } = if family then family.tables else {}
	tables[opened] = true
	const self = {} :: Files

	const function find(
		path: string,
		from: number?,
		still: (boolean | "never")?
	): (number, Node, string, Node?)
		if string.sub(path, 1, 1) == "/" then
			return tree.find(path, root, still, self.host.outside)
		elseif path == "" then
			return Errno.ENOENT, current, "", nil
		elseif not from or from == HERE then
			return tree.find(path, current, still, self.host.outside)
		end
		const open = opened[from]
		if not open then
			return Errno.EBADF, current, "", nil
		elseif type(open) == "string" or not open.node.entries then
			return Errno.ENOTDIR, current, "", nil
		end
		return tree.find(path, open.node, still, self.host.outside)
	end

	const function get(file: string | number, from: number?, still: boolean?): (number, Node?)
		if type(file) == "string" then
			const bad, _, _, node = find(file, from, still)
			return if bad == 0 and not node then Errno.ENOENT else bad, node
		end
		const open = opened[file]
		if not open then
			return Errno.EBADF, nil
		elseif type(open) == "string" then
			return 0, nil
		end
		return 0, open.node
	end

	const function free(first: number): number
		local fd = first
		while opened[fd] do
			fd += 1
		end
		return if fd >= MOST_OPEN then Errno.EMFILE else fd
	end

	const common: Common = if family then family.common else { moments = 0, sockets = nil }
	const function tidy()
		if common.tidy then
			common.tidy()
		end
	end
	const function tick(): number
		common.moments += 1
		return common.moments
	end

	function self.open(path, flags, mode, from, folder, still)
		const same = SAME[path] or tonumber(string.match(path, "^/dev/fd/(%d+)$") or "")
		if same then
			return self.copy(same, nil, bit32.btest(flags, SHUT))
		end
		const way = flags % 4
		const fresh = bit32.btest(flags, CREATE) and bit32.btest(flags, EXCLUSIVE)
		local bad, parent, name, node = find(path, from, still or fresh)
		if bad ~= 0 then
			return bad
		elseif way == 3 then
			return Errno.EINVAL
		elseif node and fresh then
			return Errno.EEXIST
		elseif node and node.socket then
			return Errno.ENXIO
		elseif node and node.target then
			return if folder then Errno.ENOTDIR else Errno.ELOOP
		elseif not node and not bit32.btest(flags, CREATE) then
			return Errno.ENOENT
		end
		const fd = free(0)
		if fd < 0 then
			return fd
		end
		if not node then
			if string.sub(path, -1) == "/" then
				return Errno.EISDIR
			elseif not may(parent, WRITE) then
				return Errno.EACCES
			end
			const allowed = bit32.band(mode or 0x1B6, bit32.bnot(mask), 0xFFF)
			const made = make(parent, allowed, nil);
			(parent.entries :: any)[name] = made
			touch(parent)
			node = made
		else
			const writes = way ~= 0 or bit32.btest(flags, TRUNCATE)
			if node.entries and (writes or bit32.btest(flags, CREATE)) then
				return Errno.EISDIR
			elseif folder and not node.entries then
				return Errno.ENOTDIR
			elseif way ~= WRITES and not may(node, READ) or writes and not may(node, WRITE) then
				return Errno.EACCES
			elseif bit32.btest(flags, TRUNCATE) and not node.device then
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
		shut[fd] = bit32.btest(flags, SHUT) or nil
		return fd
	end

	function self.close(fd)
		if not opened[fd] then
			return Errno.EBADF
		end
		opened[fd], shut[fd] = nil, nil
		tidy()
		return 0
	end

	function self.copy(fd, to, shuts)
		if not opened[fd] or to and to >= MOST_OPEN then
			return Errno.EBADF
		end
		const copy = to or free(0)
		if copy >= 0 then
			opened[copy] = opened[fd]
			tidy()
			if copy ~= fd then
				shut[copy] = shuts or nil
			end
		end
		return copy
	end

	function self.control(fd, command, value)
		const open = opened[fd]
		if not open then
			return Errno.EBADF
		elseif command == COPY or command == COPY_SHUT then
			if value >= MOST_OPEN then
				return Errno.EINVAL
			end
			const copy = free(value)
			return if copy < 0 then copy else self.copy(fd, copy, command == COPY_SHUT)
		elseif command == GET_SHUT then
			return if shut[fd] then 1 else 0
		elseif command == SET_SHUT then
			shut[fd] = value % 2 == 1 or nil
			return 0
		elseif command == GET_FLAGS then
			if type(open) == "string" then
				return BOTH
			end
			const way = if open.reads and open.writes then
					BOTH
				elseif open.writes then
					WRITES
				else
					0
			return way + (if open.appends then APPEND else 0) + if open.quick then QUICK else 0
		elseif command == SET_FLAGS then
			if type(open) ~= "string" then
				open.appends = bit32.btest(value, APPEND)
				open.quick = bit32.btest(value, QUICK)
			end
			return 0
		elseif command == SET_LOCK or command == WAIT_LOCK then
			return 0
		elseif command == ADD_SEALS or command == GET_SEALS then
			const seals = if type(open) == "string" then nil else open.node.seals
			if not seals then
				return Errno.EINVAL
			elseif command == GET_SEALS then
				return seals
			elseif bit32.btest(seals, NO_SEALING) then
				return Errno.EPERM
			end
			(open :: Open).node.seals = bit32.bor(seals, value)
			return 0
		end
		return if command == GET_LOCK then Errno.ENOSYS else Errno.EINVAL
	end

	function self.pipe(quick, shuts)
		const from = free(0)
		const to = if from < 0 then from else free(from + 1)
		if to < 0 then
			return to, to
		end
		const node = make(nil, 0x180, nil)
		node.pipe = ""
		for fd, writes in { [from] = false, [to] = true } do
			opened[fd] = {
				node = node,
				at = 0,
				reads = not writes,
				writes = writes,
				appends = false,
				quick = quick,
			}
			shut[fd] = shuts or nil
		end
		return from, to
	end

	const function held(node: Node, writes: boolean): boolean
		for each in tables do
			for _, open in each do
				if type(open) ~= "string" and open.node == node and open.writes == writes then
					return true
				end
			end
		end
		return false
	end

	const function drain(open: Open, mem: buffer, at: number, size: number): number?
		const text = open.node.pipe :: string
		if text == "" and size > 0 and held(open.node, true) then
			return if open.quick then Errno.EAGAIN else nil
		end
		const some = math.min(size, #text)
		buffer.writestring(mem, at, text, some)
		open.node.pipe = string.sub(text, some + 1)
		return some
	end

	const function fill(open: Open, mem: buffer, at: number, size: number): number?
		const text = open.node.pipe :: string
		if not held(open.node, false) then
			return Errno.EPIPE
		end
		-- Few bytes go in together or not at all.
		const some = math.min(size, PIPE - #text)
		if some < size then
			open.node.filled = tick()
		end
		if some < size and (some == 0 or size <= TOGETHER) then
			return if open.quick then Errno.EAGAIN else nil
		end
		open.node.arrived = tick()
		open.node.since = if text == "" then open.node.arrived else open.node.since
		open.node.pipe = text .. buffer.readstring(mem, at, some)
		return some
	end

	const function state(open: Which, wanted: number): number
		if type(open) == "string" then
			return bit32.band(wanted, if open == "in" then CAN_READ else CAN_WRITE)
		elseif open.node.own then
			return open.node.own.ready(wanted)
		end
		const text = open.node.pipe
		if not text then
			return bit32.band(wanted, CAN_READ + CAN_WRITE)
		elseif open.writes then
			const room = if #text <= PIPE - TOGETHER then CAN_WRITE else 0
			return bit32.band(wanted, room) + (if held(open.node, false) then 0 else BROKEN)
		end
		return bit32.band(wanted, if text == "" then 0 else CAN_READ)
			+ (if held(open.node, true) then 0 else HUNG_UP)
	end

	const function ready(open: Which, wanted: number): number
		if bit32.band(wanted, NORMAL_READ + NORMAL_WRITE) == 0 then
			return state(open, wanted)
		end
		const reads = bit32.btest(wanted, NORMAL_READ)
		const writes = bit32.btest(wanted, NORMAL_WRITE)
		const more = (if reads then CAN_READ else 0) + if writes then CAN_WRITE else 0
		const is = state(open, bit32.bor(wanted, more))
		const both = (if reads and bit32.btest(is, CAN_READ) then NORMAL_READ else 0)
			+ if writes and bit32.btest(is, CAN_WRITE) then NORMAL_WRITE else 0
		const only = bit32.band(more, bit32.bnot(wanted))
		return bit32.bor(bit32.band(is, bit32.bnot(only)), both)
	end

	function self.ready(fd, wanted)
		const open = opened[fd]
		return if open then ready(open, wanted) else INVALID
	end

	function self.due()
		local first: number? = nil
		for _, open in opened do
			const own = if type(open) == "string" then nil else open.node.own
			const time = if own and own.due then own.due() else nil
			if time and (not first or time < first) then
				first = time
			end
		end
		return first
	end

	const function folder(parent: Node, name: string): Node
		const entries = parent.entries :: { [string]: Node }
		if not entries[name] then
			entries[name] = make(parent, 0x1ED, {})
		end
		return entries[name]
	end

	const function log(message: string)
		local level, text = string.match(message, "^<(%d+)>([^%z]*)")
		text = string.gsub(text or message, "[%z\n]+$", "")
		const when, rest = string.match(text, "^(%a%a%a [%d ]%d %d%d:%d%d:%d%d )(.*)$")
		-- Without a date the text comes from a program that has none, and the date is now.
		const now = if options.now then options.now() else 0
		const date = when or string.gsub(os.date("!%b %d %H:%M:%S ", now), " 0", "  ", 1)
		const line = `{date}lasm {rest or text}`
		const at = folder(folder(root, "var"), "log")
		const entries = at.entries
		if entries then
			const node = entries.syslog or make(at, 0x1A4, nil)
			entries.syslog = node
			if not node.entries and node.size + #line < LARGEST then
				FileTree.grow(node, node.size + #line + 1)
				buffer.writestring(node.data, node.size, `{line}\n`)
				node.size += #line + 1
				touch(node)
			end
		end
		if options.syslog then
			options.syslog(line, (tonumber(level) or 13) % 8)
		end
	end

	self.host = {
		log = log,
		network = options.network,
		outside = options.outside or function(act: () -> ...any): ...any
			return act()
		end,
		opened = opened,
		tables = tables,
		shut = shut,
		common = common,
		free = free,
		put = function(own: FileTree.Own?, flags: number, given: number?)
			const fd = given or free(0)
			const node = make(nil, 0x180, nil)
			if fd >= 0 then
				node.own = own
				opened[fd] = {
					node = node,
					at = 0,
					reads = true,
					writes = true,
					appends = false,
					quick = bit32.btest(flags, QUICK),
				}
				shut[fd] = bit32.btest(flags, SHUT) or nil
			end
			return fd, node
		end,
		make = make,
		touch = touch,
		mask = function()
			return mask
		end,
		find = function(path, last)
			return find(path, nil, if last then nil else "never")
		end,
		ready = ready,
		edges = function(open: Which)
			if type(open) == "string" then
				return 0, 0, 0
			elseif open.node.own then
				return open.node.own.edges()
			end
			const node = open.node
			return node.arrived or 0, node.filled or 0, node.since or 0
		end,
		tick = tick,
	}

	function self.read(fd, mem, at, size)
		const open = opened[fd]
		if open == "in" then
			if input.taken == #input.typed and not input.ended and size > 0 then
				input.typed, input.taken = if options.stdin then options.stdin() or "" else "", 0
				input.ended = input.typed == ""
			end
			const some = math.min(size, #input.typed - input.taken)
			if some > 0 then
				const from = input.taken
				buffer.writestring(mem, at, string.sub(input.typed, from + 1, from + some))
				input.taken += some
			end
			return some
		elseif not open or type(open) == "string" or not open.reads then
			return Errno.EBADF
		elseif open.node.entries then
			return Errno.EISDIR
		elseif open.node.pipe then
			return drain(open, mem, at, size)
		elseif open.node.own then
			const done, text = open.node.own.read(size, open.quick == true)
			buffer.writestring(mem, at, text)
			return done
		elseif open.node.device then
			if open.node.device == "null" then
				return 0
			elseif open.node.device == "random" or open.node.device == "urandom" then
				for i = 0, size - 1 do
					buffer.writeu8(mem, at + i, math.random(0, 255))
				end
				return size
			end
			buffer.fill(mem, at, 0, size)
			return size
		end
		const some = math.clamp(open.node.size - open.at, 0, size)
		if some > 0 then
			buffer.copy(mem, at, open.node.data, open.at, some)
			open.at += some
		end
		return some
	end

	function self.write(fd, mem, at, size)
		const open = opened[fd]
		if open == "out" or open == "err" then
			const write = if open == "err" then options.stderr or options.stdout else options.stdout
			write(buffer.readstring(mem, at, size))
			return size
		elseif not open or open == "in" or not open.writes then
			return Errno.EBADF
		end
		const node = open.node
		if node.pipe then
			return fill(open, mem, at, size)
		elseif node.own then
			return node.own.write(buffer.readstring(mem, at, size), open.quick == true)
		elseif node.device then
			return if node.device == "full" and size > 0 then Errno.ENOSPC else size
		end
		const from = if open.appends then node.size else open.at
		if from + size > LARGEST then
			return Errno.EFBIG
		elseif size > 0 then
			const seals = node.seals or 0
			if
				bit32.btest(seals, NO_WRITING)
				or bit32.btest(seals, NO_GROWING)
				and from + size > node.size
			then
				return Errno.EPERM
			end
			FileTree.grow(node, from + size)
			buffer.copy(node.data, from, mem, at, size)
			node.size = math.max(node.size, from + size)
			open.at = from + size
			touch(node)
		end
		return size
	end

	function self.seek(fd, offset, whence)
		const open = opened[fd]
		if not open then
			return Errno.EBADF
		elseif type(open) == "string" or open.node.pipe or open.node.own then
			return Errno.ESPIPE
		end
		const from = if whence == 0 then
				0
			elseif whence == 1 then
				open.at
			elseif whence == 2 then
				open.node.size
			else
				-math.huge
		if from + offset < 0 or from + offset > 0x7FFFFFFF then
			return Errno.EINVAL
		end
		open.at = from + offset
		return open.at
	end

	function self.resize(file, size)
		const bad, node = get(file)
		if bad ~= 0 then
			return bad
		elseif type(file) == "number" then
			const open = opened[file]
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
		const seals = node.seals or 0
		if
			bit32.btest(seals, NO_GROWING)
			and size > node.size
			or bit32.btest(seals, NO_SHRINKING)
			and size < node.size
		then
			return Errno.EPERM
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
		const bad, parent, name, node = find(path, from, "never")
		if bad ~= 0 then
			return bad
		elseif not node then
			return Errno.ENOENT
		end
		const entries = node.entries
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
		const bad, parent, name, node = find(from, a, "never")
		const worse, target, called, old = find(to, b, "never")
		if bad ~= 0 or worse ~= 0 then
			return if bad ~= 0 then bad else worse
		elseif not node then
			return Errno.ENOENT
		elseif (flags or 0) > 1 then
			return Errno.EINVAL
		elseif name == "." or name == ".." or called == "." or called == ".." then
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
		(target.entries :: any)[called] = node
		node.parent = target
		touch(parent)
		touch(target)
		return 0
	end

	function self.link(from, to, a, b, follow)
		const bad, _, _, node = find(from, a, not follow)
		const worse, parent, name, old = find(to, b, "never")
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
		const bad, parent, name, old = find(path, from, "never")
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
		const node = make(parent, 0x1FF, nil)
		node.target, node.size = target, #target;
		(parent.entries :: any)[name] = node
		touch(parent)
		return 0
	end

	function self.target(path, from)
		const bad, node = get(path, from, true)
		return if bad ~= 0 then bad elseif node and node.target then node.target else Errno.EINVAL
	end

	function self.make(path, mode, from)
		const bad, parent, name, node = find(path, from, "never")
		if bad ~= 0 then
			return bad
		elseif node then
			return Errno.EEXIST
		elseif not may(parent, WRITE) then
			return Errno.EACCES
		end
		const allowed = bit32.band(mode, bit32.bnot(mask), 0x3FF);
		(parent.entries :: any)[name] = make(parent, allowed, {})
		touch(parent)
		return 0
	end

	function self.list(fd, mem, at, size)
		const open = opened[fd]
		if not open then
			return Errno.EBADF
		elseif type(open) == "string" or not open.node.entries then
			return Errno.ENOTDIR
		end
		const node = open.node
		const entries = node.entries :: { [string]: Node }
		const names = {}
		for name in entries do
			table.insert(names, name)
		end
		table.sort(names)
		table.insert(names, 1, "..")
		table.insert(names, 1, ".")
		local used = 0
		while open.at < #names do
			const name = names[open.at + 1]
			const length = math.ceil((#name + 20) / 8) * 8
			if used + length > size then
				return if used == 0 then Errno.EINVAL else used
			end
			const entry = if name == "." then
					node
				elseif name == ".." then
					node.parent or node
				else
					entries[name]
			const to = at + used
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
		const bad, node = get(folder)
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
		const bad, node = get(file, from)
		if bad == 0 and node then
			node.mode = mode % 0x1000
			node.changed = tree.now()
		end
		return bad
	end

	function self.allows(path, wanted, from)
		const bad, node = get(path, from)
		if wanted > 7 then
			return Errno.EINVAL
		elseif bad ~= 0 or not node then
			return bad
		end
		return if may(node, wanted) then 0 else Errno.EACCES
	end

	function self.mask(mode)
		const old = mask
		mask = mode % 0x200
		return old
	end

	function self.status(file, from, still)
		const bad, node = get(file, from, still)
		if bad ~= 0 then
			return bad, nil
		elseif not node then
			return 0, {
				mode = TERMINAL + 0x190,
				special = TTY,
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
		const bad, node = get(file, from, still)
		if bad ~= 0 or not node then
			return bad
		end
		const time = tree.now()
		const old = statusOf(node)
		const function pick(wanted: (Moment | "now")?, before: Moment): Moment
			return if not wanted then
					before
				elseif type(wanted) == "string" then
					moment(time)
				else
					wanted
		end
		node.given = { read = pick(read, old.read), written = pick(written, old.written) }
		node.changed = time
		return 0
	end

	function self.space(file)
		const bad = get(file)
		if bad ~= 0 then
			return bad, nil
		end
		local bytes, count = 0, 0
		const seen: { [Node]: boolean } = {}
		const function walk(node: Node)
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
		const all = {}
		const function walk(node: Node, path: string)
			for name, entry in node.entries or {} do
				if entry.entries then
					walk(entry, `{path}{name}/`)
				elseif not entry.target and not entry.system and not entry.socket then
					all[path .. name] = buffer.readstring(entry.data, 0, entry.size)
				end
			end
		end

		walk(root, "")
		return all
	end

	function self.program(path)
		const bad, node = get(path)
		if bad ~= 0 or not node then
			return bad, ""
		elseif node.entries or node.device or not may(node, SEARCH) then
			return Errno.EACCES, ""
		end
		return 0, buffer.readstring(node.data, 0, node.size)
	end

	function self.fork(given, replaced)
		const kept = table.clone(opened)
		if replaced then
			for fd in shut do
				kept[fd] = nil
			end
		end
		return new(given, {
			tree = tree,
			input = input,
			tables = tables,
			opened = kept,
			shut = if replaced then {} else shut,
			current = current,
			mask = mask,
			common = common,
		})
	end

	function self.leave()
		tables[opened] = nil
		tidy()
	end

	return self
end
