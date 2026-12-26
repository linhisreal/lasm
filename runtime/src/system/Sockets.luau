--!strict
const Errno = require("./Errno")
const FileTree = require("./FileTree")
const Files = require("./Files")
const Network = require("./Network")

export const UNIX, INET, INET6 = 1, 2, 10
export const STREAM, DATAGRAM, PACKETS = 1, 2, 5
const PEEK, DONT_WAIT = 2, 0x40
-- What a socket holds that nobody has read yet.
const MOST = 212992
const CAN_READ, CAN_WRITE, WRONG, HUNG_UP, ENDED = 1, 4, 8, 16, 0x2000
const FIRST_PORT, LAST_PORT = 32768, 60999
const REUSE, REUSE_PORT = 2, 15
const WRITE, UNIX_MODE = 2, 0x1ED
const ANY, LOOP = "\0\0\0\0", "\127\0\0\1"
const ANY6, LOOP6 = string.rep("\0", 16), string.rep("\0", 15) .. "\1"
const MAPPED = string.rep("\0", 10) .. "\255\255"

type Node = FileTree.Node
type Table = Files.Table
export type Address = { host: string, port: number }
type Chunk = { text: string, at: number, from: string, carried: { number }? }

export type Socket = {
	family: number,
	kind: number,
	protocol: number,
	-- Its own address, and that of the other end, as the bytes of a `sockaddr`.
	name: string,
	peerName: string,
	at: Address?,
	path: Node?,
	-- What stands behind it outside, and whether that has said all it will.
	link: Network.Connection?,
	-- Whether what it is sent goes to the system's log.
	logs: boolean?,
	abstract: string?,
	peer: Socket?,
	-- For one that listens: the connections nobody has accepted.
	queue: { Socket }?,
	most: number,
	-- The listener that has this one in its queue.
	waiting: Socket?,
	inbox: { Chunk },
	size: number,
	deaf: boolean,
	mute: boolean,
	failed: number,
	-- For a connection made without waiting that `connect` hasn't confirmed, and a peer that is gone
	-- but has not been missed.
	pending: boolean,
	missed: boolean,
	owner: number,
	peerOwner: number,
	options: { [number]: string },
	limits: { receive: number?, send: number? },
	-- `FileTree.Own`'s moments.
	arrived: number,
	filled: number,
	since: number,
}

-- What processes have in common.
export type Shared = {
	bound: { Socket },
	-- What is on its way in a message, so that it stays open.
	carried: Table,
	count: number,
	port: number,
	log: Socket?,
	-- The ends that connections to the outside have here.
	links: { Socket },
	-- The addresses made up for names out there, and the names.
	names: { [string]: string },
	addresses: { [string]: string },
	named: number,
}

export type Received = { count: number, whole: number, from: string, carried: { number }? }

export type Sockets = {
	get: (fd: number) -> (number, Socket?),
	open: (family: number, kind: number, protocol: number, flags: number, owner: number) -> number,
	pair: (
		family: number,
		kind: number,
		protocol: number,
		flags: number,
		owner: number
	) -> (number, number),
	bind: (socket: Socket, name: string) -> number,
	listen: (socket: Socket, most: number) -> number,
	-- These four give nil if they have to wait.
	accept: (socket: Socket, quick: boolean, flags: number) -> (number?, Socket?),
	connect: (socket: Socket, name: string, quick: boolean) -> number?,
	send: (
		socket: Socket,
		text: string,
		to: string?,
		quick: boolean,
		carried: { number }?
	) -> number?,
	receive: (
		socket: Socket,
		most: number,
		flags: number,
		quick: boolean
	) -> (number?, string, Received?),
	-- Turns what a message carried into descriptors, or drops it.
	take: (carried: { number }, most: number, shuts: boolean) -> { number },
	quick: (fd: number, flags: number) -> boolean,
	shutdown: (socket: Socket, how: number) -> number,
	ready: (socket: Socket, wanted: number) -> number,
	error: (socket: Socket) -> number,
	-- The address of a name outside, and the name of such an address, if the host has a network.
	resolve: (name: string) -> string?,
	named: (at: string) -> string?,
}

const function encode(family: number, at: Address): string
	const port = string.pack(">I2", at.port)
	if family == INET then
		return string.pack("<I2", INET) .. port .. at.host .. string.rep("\0", 8)
	end
	const host = if #at.host == 4 then MAPPED .. at.host else at.host
	return string.pack("<I2", INET6) .. port .. "\0\0\0\0" .. host .. "\0\0\0\0"
end

const function kin(name: string): number
	const low, high = string.byte(name, 1, 2)
	return low + 256 * high
end

const function decode(family: number, name: string): (number, Address?)
	if #name < 2 then
		return Errno.EINVAL, nil
	end
	const its = kin(name)
	if its ~= family then
		return if family == INET6 or its ~= 0 then Errno.EAFNOSUPPORT else Errno.EINVAL, nil
	elseif #name < (if family == INET then 16 else 24) then
		return Errno.EINVAL, nil
	end
	const upper, lower = string.byte(name, 3, 4)
	const port = 256 * upper + lower
	if family == INET then
		return 0, { host = string.sub(name, 5, 8), port = port }
	end
	const host = string.sub(name, 9, 24)
	if string.sub(host, 1, 12) == MAPPED then
		return 0, { host = string.sub(host, 13), port = port }
	end
	return 0, { host = host, port = port }
end

const function spelled(host: string): string
	if #host == 4 then
		return string.format("%d.%d.%d.%d", string.byte(host, 1, 4))
	end
	const parts = {}
	for i = 1, 16, 2 do
		const upper, lower = string.byte(host, i, i + 1)
		table.insert(parts, string.format("%x", 256 * upper + lower))
	end
	return table.concat(parts, ":")
end

const function isAny(host: string): boolean
	return host == ANY or host == ANY6
end

const function isHere(host: string): boolean
	return isAny(host) or host == LOOP6 or #host == 4 and string.byte(host) == 127
end

const function covers(socket: Socket, host: string): boolean
	const own = (socket.at :: Address).host
	if own == host then
		return true
	elseif own == ANY6 then
		-- IPV6_V6ONLY.
		return #host == 16 or socket.options[26] == nil
	end
	return own == ANY and #host == 4
end

export function new(host: Files.Host): Sockets
	const common: Shared = host.common.sockets or {
		bound = {},
		carried = {},
		count = 0,
		port = FIRST_PORT,
		links = {},
		names = {},
		addresses = {},
		named = 0,
	}
	host.common.sockets = common
	const opened, tables = host.opened, host.tables
	tables[common.carried] = true

	const function used(socket: Socket): boolean
		if socket.logs or socket.link then
			return true
		end
		if socket.waiting then
			return used(socket.waiting)
		end
		for each in tables do
			for _, open in each do
				if type(open) ~= "string" and open.node.socket == socket then
					return true
				end
			end
		end
		return false
	end

	const function other(socket: Socket): Socket?
		const peer = socket.peer
		if not peer or used(peer) then
			return peer
		elseif peer.size > 0 and not socket.missed and socket.kind ~= DATAGRAM then
			-- It never read the last of what it was sent.
			socket.failed, socket.missed = Errno.ECONNRESET, true
		end
		return nil
	end

	const function bound(): { Socket }
		for i = #common.bound, 1, -1 do
			if not used(common.bound[i]) then
				table.remove(common.bound, i)
			end
		end
		return common.bound
	end

	const function fresh(family: number, kind: number, protocol: number, owner: number): Socket
		return {
			family = family,
			kind = kind,
			protocol = protocol,
			name = if family == UNIX then
					"\1\0"
				else
					encode(family, { host = if family == INET then ANY else ANY6, port = 0 }),
			peerName = "",
			most = 0,
			inbox = {},
			size = 0,
			deaf = false,
			mute = false,
			failed = 0,
			pending = false,
			missed = false,
			owner = owner,
			peerOwner = 0,
			options = {},
			limits = {},
			arrived = 0,
			filled = 0,
			since = 0,
		}
	end

	host.common.tidy = function()
		for i = #common.links, 1, -1 do
			const socket = common.links[i]
			const link = (socket.peer :: Socket).link :: Network.Connection
			if not used(socket) then
				table.remove(common.links, i)
				if link.close then
					link.close()
				end
			end
		end
	end

	const self = {} :: Sockets

	const function stir(socket: Socket, first: boolean)
		socket.arrived = host.tick()
		socket.since = if first then socket.arrived else socket.since
	end

	const function put(socket: Socket, chunk: Chunk)
		const link = socket.link
		if socket.logs then
			host.log(chunk.text)
			return
		elseif link then
			host.outside(function()
				link.send(chunk.text)
			end)
			return
		end
		stir(socket, #socket.inbox == 0)
		table.insert(socket.inbox, chunk)
		socket.size += #chunk.text
	end

	const function pull(socket: Socket)
		const peer = socket.peer
		const link = if peer then peer.link else nil
		if peer and link and not peer.mute and socket.size < MOST then
			const text = host.outside(link.receive)
			if not text then
				peer.mute = true
			elseif text ~= "" then
				put(socket, { text = text, at = 0, from = "" })
			end
		end
	end

	const function place(socket: Socket, fd: number, flags: number)
		const _, node = host.put({
			kind = "socket",
			its = socket,
			read = function(size, quick)
				const done, text = self.receive(socket, size, 0, quick)
				return done, text
			end,
			write = function(text, quick)
				return self.send(socket, text, nil, quick)
			end,
			ready = function(wanted)
				return self.ready(socket, wanted)
			end,
			due = function()
				const peer = socket.peer
				return if peer and peer.link and not peer.mute then 0 else nil
			end,
			edges = function()
				pull(socket)
				return socket.arrived, socket.filled, socket.since
			end,
		}, flags, fd)
		node.socket, node.mode = socket, 0x1FF
	end

	const function known(family: number, kind: number, protocol: number): number
		if family == UNIX then
			return if kind == STREAM or kind == DATAGRAM or kind == PACKETS then
					0
				else
					Errno.ESOCKTNOSUPPORT
		elseif family ~= INET and family ~= INET6 then
			return Errno.EAFNOSUPPORT
		elseif kind == 3 then
			return Errno.EPERM
		elseif kind ~= STREAM and kind ~= DATAGRAM then
			return Errno.ESOCKTNOSUPPORT
		end
		const usual = if kind == STREAM then 6 else 17
		return if protocol == 0 or protocol == usual then 0 else Errno.EPROTONOSUPPORT
	end

	const function join(a: Socket, b: Socket)
		a.peer, b.peer = b, a
		a.peerName, b.peerName = b.name, a.name
		a.peerOwner, b.peerOwner = b.owner, a.owner
	end

	const function claim(socket: Socket, at: Address): number
		const function taken(port: number): boolean
			for _, its in bound() do
				const theirs = its.at
				if
					not theirs
					or its == socket
					or its.kind ~= socket.kind
					or theirs.port ~= port
					or not (covers(its, at.host) or isAny(at.host) and #at.host >= #theirs.host)
				then
					continue
				end
				const shares = its.options[REUSE_PORT] and socket.options[REUSE_PORT]
				const again = its.options[REUSE] and socket.options[REUSE]
				if not shares and not (again and (its.kind == DATAGRAM or not its.queue)) then
					return true
				end
			end
			return false
		end
		local port = at.port
		if port == 0 then
			for _ = FIRST_PORT, LAST_PORT do
				port = common.port
				common.port = if port == LAST_PORT then FIRST_PORT else port + 1
				if not taken(port) then
					break
				end
			end
		elseif taken(port) then
			return Errno.EADDRINUSE
		end
		const own = { host = at.host, port = port }
		socket.at, socket.name = own, encode(socket.family, own)
		table.insert(common.bound, socket)
		return 0
	end

	const function usual(socket: Socket): number
		-- One without a name gets a port when it first needs one.
		if socket.family == UNIX or socket.at then
			return 0
		end
		return claim(socket, { host = if socket.family == INET then ANY else ANY6, port = 0 })
	end

	const function logger(): Socket
		-- What reads the system's log unless a program does.
		const log = common.log or fresh(UNIX, DATAGRAM, 0, 0)
		log.logs, log.name = true, "\1\0/dev/log\0"
		common.log = log
		return log
	end

	const function look(socket: Socket, name: string): (number, Socket?)
		if socket.family == UNIX then
			if #name < 2 or kin(name) ~= UNIX then
				return Errno.EINVAL, nil
			elseif string.byte(name, 3) == 0 then
				for _, its in bound() do
					if its.abstract == string.sub(name, 3) then
						return 0, its
					end
				end
				return Errno.ECONNREFUSED, nil
			end
			const path = string.match(name, "^[^%z]*", 3) or ""
			const bad, _, _, node = host.find(path, true)
			if path == "/dev/log" and bad == 0 and not node then
				return 0, logger()
			elseif bad ~= 0 or not node then
				return if bad ~= 0 then bad else Errno.ENOENT, nil
			end
			const its = node.socket
			return if its and used(its) then 0 else Errno.ECONNREFUSED, its
		end
		const bad, at = decode(socket.family, name)
		if not at then
			return bad, nil
		elseif not isHere(at.host) then
			return Errno.ENETUNREACH, nil
		end
		const wanted = if at.host == ANY then LOOP elseif at.host == ANY6 then LOOP6 else at.host
		for _, its in bound() do
			const theirs = its.at
			if
				theirs
				and theirs.port == at.port
				and its.kind == socket.kind
				and (its.queue or its.kind == DATAGRAM)
				and covers(its, wanted)
			then
				return 0, its
			end
		end
		return Errno.ECONNREFUSED, nil
	end

	const function connectsTo(name: string): string
		-- A name for any address means this machine.
		const family = kin(name)
		const _, at = decode(family, name)
		if at and isAny(at.host) then
			at.host = if at.host == ANY then LOOP else LOOP6
			return encode(family, at)
		end
		return if at then encode(family, at) else name
	end

	function self.get(fd)
		const open = opened[fd]
		if not open then
			return Errno.EBADF, nil
		end
		const socket = if type(open) == "string" then nil else open.node.socket
		return if socket then 0 else Errno.ENOTSOCK, socket
	end

	function self.quick(fd, flags)
		return bit32.btest(flags, DONT_WAIT) or (opened[fd] :: any).quick == true
	end

	function self.open(family, kind, protocol, flags, owner)
		const bad = known(family, kind, protocol)
		const fd = if bad ~= 0 then bad else host.free(0)
		if fd >= 0 then
			place(fresh(family, kind, protocol, owner), fd, flags)
		end
		return fd
	end

	function self.pair(family, kind, protocol, flags, owner)
		local bad = known(family, kind, protocol)
		if bad == 0 and family ~= UNIX then
			bad = Errno.EOPNOTSUPP
		end
		const from = if bad ~= 0 then bad else host.free(0)
		const to = if from < 0 then from else host.free(from + 1)
		if to < 0 then
			return to, to
		end
		const a, b = fresh(family, kind, protocol, owner), fresh(family, kind, protocol, owner)
		join(a, b)
		place(a, from, flags)
		place(b, to, flags)
		return from, to
	end

	function self.bind(socket, name)
		if socket.family ~= UNIX then
			const bad, at = decode(socket.family, name)
			if not at then
				return bad
			elseif socket.at then
				return Errno.EINVAL
			elseif not isHere(at.host) then
				return Errno.EADDRNOTAVAIL
			end
			return claim(socket, at)
		elseif #name < 2 or kin(name) ~= UNIX or socket.path or socket.abstract then
			return Errno.EINVAL
		elseif #name == 2 then
			common.count += 1
			name ..= string.format("\0%05x", common.count)
		end
		if string.byte(name, 3) == 0 then
			const abstract = string.sub(name, 3)
			for _, its in bound() do
				if its.abstract == abstract then
					return Errno.EADDRINUSE
				end
			end
			socket.abstract, socket.name = abstract, name
			table.insert(common.bound, socket)
			return 0
		end
		const path = string.match(name, "^[^%z]*", 3) or ""
		const bad, parent, last, node = host.find(path, false)
		if bad ~= 0 then
			return bad
		elseif node then
			return Errno.EADDRINUSE
		elseif not FileTree.may(parent, WRITE) then
			return Errno.EACCES
		end
		const made = host.make(parent, bit32.band(UNIX_MODE + 0x12, bit32.bnot(host.mask())), nil)
		made.socket = socket;
		(parent.entries :: any)[last] = made
		host.touch(parent)
		socket.path, socket.name = made, string.pack("<I2", UNIX) .. path .. "\0"
		return 0
	end

	function self.listen(socket, most)
		if socket.kind == DATAGRAM then
			return Errno.EOPNOTSUPP
		elseif socket.peer or socket.family == UNIX and not socket.path and not socket.abstract then
			return Errno.EINVAL
		end
		const bad = usual(socket)
		if bad ~= 0 then
			return bad
		end
		socket.queue, socket.most = socket.queue or {}, math.max(most, 0)
		return 0
	end

	function self.accept(socket, quick, flags)
		const queue = socket.queue
		if socket.kind == DATAGRAM then
			return Errno.EOPNOTSUPP, nil
		elseif not queue then
			return Errno.EINVAL, nil
		elseif #queue == 0 then
			return if quick then Errno.EAGAIN else nil, nil
		end
		const fd = host.free(0)
		if fd >= 0 then
			const next = table.remove(queue, 1) :: Socket
			next.waiting = nil
			place(next, fd, flags)
			return fd, next
		end
		return fd, nil
	end

	const function reach(socket: Socket, at: Address): number
		const network = host.network
		const where = spelled(at.host)
		if not network or socket.kind ~= STREAM then
			return Errno.ENETUNREACH
		end
		const link = host.outside(function()
			return network.connect(common.names[where] or where, at.port)
		end)
		if not link then
			return Errno.ECONNREFUSED
		end
		if not socket.at then
			claim(socket, { host = if #at.host == 4 then LOOP else LOOP6, port = 0 })
		end
		const far = fresh(socket.family, STREAM, socket.protocol, 0)
		join(socket, far)
		far.link, far.at = link, at
		socket.peerName = encode(socket.family, at)
		table.insert(common.links, socket)
		return 0
	end

	function self.resolve(name)
		if not host.network then
			return nil
		end
		const lower = string.lower(name)
		if not common.addresses[lower] then
			common.named += 1
			-- 198.18.0.0/15 is set aside for tests, so nothing real is there.
			const at = string.char(
				198,
				18 + common.named // 65536,
				common.named // 256 % 256,
				common.named % 256
			)
			common.addresses[lower], common.names[spelled(at)] = at, name
		end
		return common.addresses[lower]
	end

	function self.named(at)
		return common.names[spelled(at)]
	end

	function self.connect(socket, name, quick)
		if socket.kind == DATAGRAM then
			if #name >= 2 and kin(name) == 0 then
				socket.peer, socket.peerName = nil, ""
				return 0
			end
			const bad, peer = look(socket, name)
			if bad ~= 0 and (socket.family == UNIX or bad ~= Errno.ECONNREFUSED) then
				return bad
			end
			usual(socket)
			socket.peer = peer
			socket.peerName = if socket.family == UNIX then
					(peer :: Socket).name
				else
					connectsTo(name)
			const at = socket.at
			if at and isAny(at.host) then
				const _, its = decode(socket.family, socket.peerName)
				at.host = if its and #its.host == 4 then LOOP else LOOP6
				socket.name = encode(socket.family, at)
			end
			return 0
		elseif socket.queue then
			return if socket.family == UNIX then Errno.EINVAL else Errno.EISCONN
		elseif socket.peer then
			if socket.pending then
				socket.pending = false
				return 0
			end
			return Errno.EISCONN
		end
		const bad, listener = look(socket, name)
		if bad == Errno.ENETUNREACH then
			const _, at = decode(socket.family, name)
			return reach(socket, at :: Address)
		elseif bad ~= 0 then
			return bad
		elseif not listener or listener.kind ~= socket.kind then
			return if socket.family == UNIX then Errno.EPROTOTYPE else Errno.ECONNREFUSED
		end
		const queue = listener.queue
		if not queue then
			return Errno.ECONNREFUSED
		elseif #queue > listener.most then
			return if quick then Errno.EAGAIN else nil
		end
		const server = fresh(listener.family, socket.kind, socket.protocol, listener.owner)
		server.name = listener.name
		if socket.family ~= UNIX then
			const _, to = decode(socket.family, connectsTo(name))
			const target = to :: Address
			if not socket.at then
				claim(socket, { host = if #target.host == 4 then LOOP else LOOP6, port = 0 })
			end
			server.at = target
			server.name = encode(server.family, target)
		end
		join(socket, server)
		if socket.family ~= UNIX then
			socket.peerName = encode(socket.family, server.at :: Address)
			server.peerName = encode(server.family, socket.at :: Address)
		end
		for option, value in listener.options do
			server.options[option] = value
		end
		server.waiting = listener
		stir(listener, #queue == 0)
		table.insert(queue, server)
		if quick and socket.family ~= UNIX then
			socket.pending = true
			return Errno.EINPROGRESS
		end
		return 0
	end

	const function deliver(
		socket: Socket,
		text: string,
		name: string?,
		quick: boolean
	): (number?, Socket?)
		local to = other(socket)
		if name and socket.kind == DATAGRAM then
			const bad, its = look(socket, name)
			if bad == Errno.ECONNREFUSED and socket.family ~= UNIX then
				-- Nobody hears of a datagram to a port that nothing has.
				usual(socket)
				return #text, nil
			elseif bad ~= 0 or not its then
				return bad, nil
			elseif its.kind ~= DATAGRAM then
				return Errno.EPROTOTYPE, nil
			end
			to = its
		elseif socket.peerName == "" and not socket.peer then
			return Errno.EDESTADDRREQ, nil
		elseif not to and socket.family ~= UNIX then
			const bad, its = look(socket, socket.peerName)
			if bad ~= 0 then
				-- The answer that the port is closed comes with the next call.
				socket.failed = bad
				return #text, nil
			end
			to, socket.peer = its, its
		end
		if not to then
			return Errno.ECONNREFUSED, nil
		end
		usual(socket)
		if to.peerName ~= "" and to.peer ~= socket and to.peerName ~= socket.name then
			return if socket.family == UNIX then Errno.EPERM else #text, nil
		elseif to.size + #text > MOST or #to.inbox >= 512 then
			if socket.family ~= UNIX then
				return #text, nil
			end
			socket.filled = host.tick()
			return if quick then Errno.EAGAIN else nil, nil
		end
		return #text, to
	end

	const function carry(given: { number }?): { number }?
		if not given then
			return nil
		end
		const all = {}
		for _, fd in given do
			common.count += 1
			common.carried[common.count] = opened[fd]
			table.insert(all, common.count)
		end
		return all
	end

	const function from(socket: Socket): string
		const at = socket.at
		if at and isAny(at.host) then
			return encode(socket.family, {
				host = if at.host == ANY then LOOP else LOOP6,
				port = at.port
			})
		end
		return if #socket.name > 2 then socket.name else ""
	end

	function self.send(socket, text, to, quick, carried)
		const failed = socket.failed
		if failed ~= 0 then
			socket.failed = 0
			return failed
		elseif socket.mute then
			return Errno.EPIPE
		elseif socket.kind == DATAGRAM then
			if #text > (if socket.family == UNIX then MOST else 65507) then
				return Errno.EMSGSIZE
			end
			const done, its = deliver(socket, text, to, quick)
			if its then
				local name = from(socket)
				if name ~= "" and its.family ~= socket.family then
					const _, at = decode(socket.family, name)
					name = encode(its.family, at :: Address)
				end
				put(its, { text = text, at = 0, from = name, carried = carry(carried) })
			end
			return done
		elseif not socket.peer then
			return if socket.family == UNIX then Errno.ENOTCONN else Errno.EPIPE
		elseif to and socket.family == UNIX then
			return Errno.EISCONN
		end
		const peer = other(socket)
		if not peer or peer.deaf and socket.family == UNIX then
			if socket.failed ~= 0 then
				socket.failed = 0
				return Errno.ECONNRESET
			elseif socket.family ~= UNIX and not socket.missed then
				-- The other end answers the first of these, so only the next one fails.
				socket.missed = true
				return #text
			end
			return Errno.EPIPE
		end
		local some = math.min(#text, MOST - peer.size)
		if socket.kind == PACKETS then
			if #text > MOST then
				return Errno.EMSGSIZE
			end
			some = if some < #text or #peer.inbox >= 512 then 0 else some
		end
		if some < #text then
			socket.filled = host.tick()
		end
		if some == 0 and #text > 0 then
			return if quick then Errno.EAGAIN else nil
		elseif #text > 0 or socket.kind == PACKETS then
			put(peer, {
				text = if some < #text then string.sub(text, 1, some) else text,
				at = 0,
				from = "",
				carried = carry(carried),
			})
		end
		return some
	end

	const function gone(socket: Socket): boolean
		const peer = other(socket)
		return socket.deaf or not peer or peer.mute
	end

	function self.receive(socket, most, flags, quick)
		pull(socket)
		const peeks, inbox = bit32.btest(flags, PEEK), socket.inbox
		const stream = socket.kind == STREAM
		if stream or socket.kind == PACKETS then
			if not socket.peer then
				return if socket.family == UNIX then Errno.EINVAL else Errno.ENOTCONN, "", nil
			elseif stream and most == 0 then
				return 0, "", nil
			end
		end
		const first = inbox[1]
		if not first then
			const over = socket.kind ~= DATAGRAM and gone(socket)
			const failed = socket.failed
			if failed ~= 0 then
				socket.failed = 0
				return failed, "", nil
			elseif over or socket.deaf then
				return 0, "", nil
			end
			return if quick then Errno.EAGAIN else nil, "", nil
		elseif not stream then
			if not peeks then
				table.remove(inbox, 1)
				socket.size -= #first.text
			end
			const text = string.sub(first.text, 1, most)
			return #text, text, {
				count = #text,
				whole = #first.text,
				from = first.from,
				carried = if peeks then nil else first.carried,
			}
		end
		const parts, carried = {}, first.carried
		local left, read = most, 0
		for i, chunk in inbox do
			if left == 0 or i > 1 and (carried or chunk.carried) then
				break
			end
			const some = math.min(left, #chunk.text - chunk.at)
			table.insert(parts, string.sub(chunk.text, chunk.at + 1, chunk.at + some))
			left -= some
			if not peeks then
				chunk.at += some
				chunk.carried = nil
				read += if chunk.at == #chunk.text then 1 else 0
			end
		end
		if read > 0 then
			table.move(inbox, read + 1, #inbox + read, 1)
		end
		const text = table.concat(parts)
		if not peeks then
			socket.size -= #text
		end
		return #text, text, {
			count = #text,
			whole = #text,
			from = "",
			carried = if peeks then nil else carried,
		}
	end

	function self.take(carried, most, shuts)
		const all = {}
		for i, key in carried do
			const open = common.carried[key]
			common.carried[key] = nil
			const fd = if i <= most then host.free(0) else -1
			if fd >= 0 then
				opened[fd] = open
				host.shut[fd] = shuts or nil
				table.insert(all, fd)
			end
		end
		return all
	end

	function self.shutdown(socket, how)
		if how > 2 then
			return Errno.EINVAL
		elseif socket.queue then
			socket.queue = if how == 1 then socket.queue else nil
			return 0
		elseif not socket.peer and socket.peerName == "" then
			return Errno.ENOTCONN
		end
		socket.deaf = socket.deaf or how ~= 1
		socket.mute = socket.mute or how ~= 0
		return 0
	end

	function self.ready(socket, wanted)
		pull(socket)
		local is = 0
		const queue, full = socket.queue, #socket.inbox > 0
		if queue then
			is = if #queue > 0 then CAN_READ else 0
		elseif socket.kind == DATAGRAM then
			is = CAN_WRITE + (if full or socket.deaf or socket.failed ~= 0 then CAN_READ else 0)
			is += if socket.failed ~= 0 then WRONG else 0
		elseif not socket.peer then
			return bit32.band(wanted, CAN_WRITE) + HUNG_UP
		else
			const peer = other(socket)
			const over = gone(socket)
			is = if full or over then CAN_READ else 0
			is += if not peer or peer.size < MOST then CAN_WRITE else 0
			is += if over then ENDED else 0
			const unix = socket.family == UNIX and not peer
			is += if unix or over and socket.mute then HUNG_UP else 0
			is += if socket.failed ~= 0 then WRONG else 0
		end
		return bit32.band(is, bit32.bor(wanted, WRONG + HUNG_UP))
	end

	function self.error(socket)
		const failed = -socket.failed
		socket.failed = 0
		return failed
	end

	return self
end
