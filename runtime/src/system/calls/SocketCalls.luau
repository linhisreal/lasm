--!strict
const CallContext = require("./CallContext")
const FileCalls = require("./FileCalls")
const Int32 = require("@lasm/math/Int32")
const Arrivals = require("@lasm/run/Arrivals")
const Errno = require("@lasm/system/Errno")
const Sockets = require("@lasm/system/Sockets")

type Call = CallContext.Call
type Store = (addr: number, size: number) -> number
type Socket = Sockets.Socket

const LONGEST_NAME = 128
-- MSG_CTRUNC, MSG_TRUNC, MSG_WAITALL and MSG_CMSG_CLOEXEC.
const CUT_CONTROL, CUT, WHOLE, SHUTS = 8, 0x20, 0x100, 0x40000000
const PEEK = 2
-- MSG_WAITFORONE and MSG_DONTWAIT.
const ONE, QUICK = 0x10000, 0x40
-- SOL_SOCKET, IPPROTO_IP, IPPROTO_TCP and IPPROTO_IPV6.
const SOCKET, LEVELS = 1, { [0] = true, [6] = true, [41] = true }
const SEND_ROOM, RECEIVE_ROOM, TYPE, ERROR, LINGER, WHO, LISTENS, PROTOCOL, FAMILY =
	7,
	8,
	3,
	4,
	13,
	17,
	30,
	38,
	39
-- SO_RCVTIMEO and SO_SNDTIMEO, and those with 64-bit times.
const RECEIVE_LIMITS, SEND_LIMITS = { [20] = true, [66] = true }, { [21] = true, [67] = true }
const USER = 1000
-- What `socketcall` takes first.
const OLDER = {
	"socket",
	"bind",
	"connect",
	"listen",
	"accept",
	"getsockname",
	"getpeername",
	"socketpair",
	"send",
	"recv",
	"sendto",
	"recvfrom",
	"shutdown",
	"setsockopt",
	"getsockopt",
	"sendmsg",
	"recvmsg",
	"accept4",
}

const function after(did: number): number?
	return if did > Arrivals.KEPT then Errno.EINTR else nil
end

const function word32(value: number): string
	return string.pack("<I4", value)
end

export function new(context: CallContext.Context): { [string]: Call }
	const abi, options = context.abi, context.options
	const files, processes, clock = options.files, options.processes, options.clock
	const sockets = Sockets.new(files.host)
	const word = if abi.resultHigh then 8 else 4
	const calls: { [string]: Call } = {}

	const function on(act: (Socket, { number }, buffer, Store) -> number): Call
		return function(args, mem, store)
			const bad, socket = sockets.get(args[1])
			return if socket then act(socket, args, mem, store) else bad
		end
	end

	const function bytes(mem: buffer, at: number, size: number): string?
		const rights = options.rights
		if at + size > buffer.len(mem) or rights and size > 0 and rights.stops(at, size, false) then
			return nil
		end
		return buffer.readstring(mem, at, size)
	end

	const function answer(
		name: string,
		mem: buffer,
		store: Store,
		at: number,
		length: number
	): number
		-- The whole length comes back even if there was less room.
		if at == 0 then
			return 0
		end
		const place = store(length, 4)
		const room = buffer.readu32(mem, place)
		if room >= 0x80000000 then
			return Errno.EINVAL
		end
		const part = string.sub(name, 1, room)
		if #part > 0 then
			buffer.writestring(mem, store(at, #part), part)
		end
		buffer.writeu32(mem, place, #name)
		return 0
	end

	const function patiently(limit: number?, try: () -> number?): number
		const past = if limit then clock() + limit else nil
		-- One with a limit isn't made again after a signal.
		return FileCalls.await(context, try, past, if limit then after else nil) or Errno.EAGAIN
	end

	function calls.socket(args)
		return sockets.open(args[1], args[2] % 16, args[3], args[2], options.id)
	end
	function calls.socketpair(args, mem, store)
		const at = store(args[4], 8)
		const from, to = sockets.pair(args[1], args[2] % 16, args[3], args[2], options.id)
		if from < 0 then
			return from
		end
		buffer.writeu32(mem, at, from)
		buffer.writeu32(mem, at + 4, to)
		return 0
	end
	calls.bind = on(function(socket, args, mem)
		const name = if args[3] > LONGEST_NAME then nil else bytes(mem, args[2], args[3])
		return if name then sockets.bind(socket, name) else Errno.EFAULT
	end)
	calls.listen = on(function(socket, args)
		return sockets.listen(socket, Int32.signed(args[2]))
	end)
	const function accept(flags: number?): Call
		return on(function(socket, args, mem, store)
			local next: Socket? = nil
			const quick = sockets.quick(args[1], 0)
			const fd = patiently(socket.limits.receive, function()
				const result, its = sockets.accept(socket, quick, flags or args[4])
				next = its
				return result
			end)
			if next then
				answer(next.peerName, mem, store, args[2], args[3])
			end
			return fd
		end)
	end
	calls.accept, calls.accept4 = accept(0), accept(nil)
	calls.connect = on(function(socket, args, mem)
		const name = if args[3] > LONGEST_NAME then nil else bytes(mem, args[2], args[3])
		if not name then
			return Errno.EFAULT
		elseif #name < 2 then
			return Errno.EINVAL
		end
		return patiently(socket.limits.send, function()
			return sockets.connect(socket, name, sockets.quick(args[1], 0))
		end)
	end)

	const function send(
		fd: number,
		socket: Socket,
		text: string,
		flags: number,
		to: string?,
		carried: { number }?
	): number
		const quick = sockets.quick(fd, flags)
		local done = 0
		local left, given = text, carried
		const result = patiently(socket.limits.send, function()
			const some = sockets.send(socket, left, to, quick, given)
			if some and some < 0 then
				return if done > 0 then done else some
			elseif some then
				processes.moved()
				done += some
				given = nil
				left = string.sub(left, some + 1)
			end
			return if some and (left == "" or quick) then done else nil
		end)
		return if result < 0 and done > 0 then done else result
	end
	calls.sendto = on(function(socket, args, mem)
		const text = bytes(mem, args[2], args[3])
		const to = if args[5] ~= 0 then
				bytes(mem, args[5], math.min(args[6], LONGEST_NAME))
			else
				nil
		if not text or args[5] ~= 0 and not to then
			return Errno.EFAULT
		end
		return send(args[1], socket, text, args[4], to, nil)
	end)
	function calls.send(args, mem, store)
		return calls.sendto({ args[1], args[2], args[3], args[4], 0, 0 }, mem, store)
	end

	const function receive(
		fd: number,
		socket: Socket,
		size: number,
		flags: number
	): (number, string, Sockets.Received?)
		const quick = sockets.quick(fd, flags)
		const whole = bit32.btest(flags, WHOLE) and socket.kind == Sockets.STREAM
		const parts = {}
		local about: Sockets.Received? = nil
		local got = 0
		const result = patiently(socket.limits.receive, function()
			const some, text, its = sockets.receive(socket, size - got, flags, quick)
			if some and some > 0 then
				got += some
				table.insert(parts, text)
				about = about or its
				if whole and got < size and not bit32.btest(flags, PEEK) then
					processes.moved()
					return nil
				end
			elseif some and got > 0 then
				return got
			end
			about = about or its
			return if some and some > 0 then got else some
		end)
		return if result < 0 and got > 0 then got else result, table.concat(parts), about
	end
	calls.recvfrom = on(function(socket, args, mem, store)
		const flags = args[4]
		const some, text, about = receive(args[1], socket, args[3], flags)
		if some > 0 then
			buffer.writestring(mem, store(args[2], #text), text)
		end
		if some >= 0 and args[5] ~= 0 then
			answer(if about then about.from else "", mem, store, args[5], args[6])
		end
		if about and about.carried then
			sockets.take(about.carried, 0, false)
		end
		return if some >= 0 and about and bit32.btest(flags, CUT) then about.whole else some
	end)
	function calls.recv(args, mem, store)
		return calls.recvfrom({ args[1], args[2], args[3], args[4], 0, 0 }, mem, store)
	end

	-- A `struct msghdr`, and how far the data of a `struct cmsghdr` is from its start.
	const HEADER, FLAGS = 7 * word, 6 * word
	const BEFORE = word + 8
	const function rights(mem: buffer, at: number, size: number): (number, { number }?)
		-- Only descriptors can be sent.
		local all: { number }? = nil
		const last = at + size
		while at + BEFORE <= last do
			const length = buffer.readu32(mem, at)
			if length < BEFORE or at + length > last then
				return Errno.EINVAL, nil
			end
			const level, kind = buffer.readu32(mem, at + word), buffer.readu32(mem, at + word + 4)
			if level == SOCKET and kind == 1 then
				const list = all or {}
				all = list
				for one = at + BEFORE, at + length - 4, 4 do
					const fd = buffer.readu32(mem, one)
					if files.control(fd, 3, 0) < 0 then
						return Errno.EBADF, nil
					end
					table.insert(list, fd)
				end
			end
			at += math.ceil(length / word) * word
		end
		return 0, all
	end
	calls.sendmsg = on(function(socket, args, mem)
		const at = args[2]
		if at + HEADER > buffer.len(mem) then
			return Errno.EFAULT
		end
		const name, length = buffer.readu32(mem, at), buffer.readu32(mem, at + word)
		const list, count = buffer.readu32(mem, at + 2 * word), buffer.readu32(mem, at + 3 * word)
		const control, more = buffer.readu32(mem, at + 4 * word), buffer.readu32(mem, at + 5 * word)
		const all, size = FileCalls.parts(context, mem, list, count)
		if not all then
			return size
		elseif control + more > buffer.len(mem) then
			return Errno.EFAULT
		end
		const bad, carried = rights(mem, control, if control == 0 then 0 else more)
		if bad ~= 0 then
			return bad
		end
		const to = if name ~= 0 then bytes(mem, name, math.min(length, LONGEST_NAME)) else nil
		const text = buffer.tostring(FileCalls.joined(mem, all, size))
		return send(args[1], socket, text, args[3], to, carried)
	end)
	calls.recvmsg = on(function(socket, args, mem, store)
		const at, flags = store(args[2], HEADER), args[3]
		const name = buffer.readu32(mem, at)
		const list, count = buffer.readu32(mem, at + 2 * word), buffer.readu32(mem, at + 3 * word)
		const control, room = buffer.readu32(mem, at + 4 * word), buffer.readu32(mem, at + 5 * word)
		const all, size = FileCalls.parts(context, mem, list, count)
		if not all then
			return size
		end
		const some, text, about = receive(args[1], socket, size, flags)
		if some < 0 then
			return some
		end
		FileCalls.spread(buffer.fromstring(text), #text, all, mem, store)
		local told = if about and about.whole > #text then CUT else 0
		if name ~= 0 then
			answer(if about then about.from else "", mem, store, name, at + word)
		end
		local used = 0
		const carried = if about then about.carried else nil
		if carried then
			const most = if control == 0 then 0 else math.max(0, (room - BEFORE) // 4)
			const fds = sockets.take(carried, most, bit32.btest(flags, SHUTS))
			if #fds < #carried then
				told += CUT_CONTROL
			end
			if #fds > 0 then
				const length = BEFORE + 4 * #fds
				used = math.min(math.ceil(length / word) * word, room)
				const place = store(control, used)
				buffer.fill(mem, place, 0, used)
				buffer.writeu32(mem, place, length)
				buffer.writeu32(mem, place + word, SOCKET)
				buffer.writeu32(mem, place + word + 4, 1)
				for i, fd in fds do
					buffer.writeu32(mem, place + BEFORE + 4 * i - 4, fd)
				end
			end
		end
		buffer.writeu32(mem, at + 5 * word, used)
		buffer.writeu32(mem, at + FLAGS, told)
		return if about and bit32.btest(flags, CUT) then about.whole else some
	end)

	calls.getsockname = on(function(socket, args, mem, store)
		return answer(socket.name, mem, store, args[2], args[3])
	end)
	calls.getpeername = on(function(socket, args, mem, store)
		if socket.peerName == "" then
			return Errno.ENOTCONN
		end
		return answer(socket.peerName, mem, store, args[2], args[3])
	end)
	calls.shutdown = on(function(socket, args)
		const bad = sockets.shutdown(socket, args[2])
		processes.moved()
		return bad
	end)

	calls.setsockopt = on(function(socket, args, mem)
		const level, option = args[2], args[3]
		const value = bytes(mem, args[4], math.min(args[5], LONGEST_NAME))
		if not value then
			return Errno.EFAULT
		elseif level ~= SOCKET then
			if not LEVELS[level] or socket.family == Sockets.UNIX then
				return Errno.EOPNOTSUPP
			end
			-- IPV6_V6ONLY is the one that matters here.
			if level == 41 and option == 26 then
				socket.options[26] = if #value >= 4 and value ~= word32(0) then value else nil
			end
			socket.options[256 * level + option] = value
			return 0
		elseif RECEIVE_LIMITS[option] or SEND_LIMITS[option] then
			const longer = #value >= 16
			if #value < 8 then
				return Errno.EINVAL
			end
			const from = buffer.fromstring(value)
			const seconds = buffer.readu32(from, 0)
				+ buffer.readu32(from, if longer then 8 else 4) / 1e6
			const limit = if seconds > 0 then seconds else nil
			if RECEIVE_LIMITS[option] then
				socket.limits.receive = limit
			else
				socket.limits.send = limit
			end
			socket.options[option] = value
			return 0
		elseif #value < 4 then
			return Errno.EINVAL
		elseif
			option == TYPE
			or option == ERROR
			or option >= LISTENS
			and option <= FAMILY
			and option ~= 31
		then
			return Errno.ENOPROTOOPT
		end
		if option == SEND_ROOM or option == RECEIVE_ROOM then
			const size = buffer.readu32(buffer.fromstring(value), 0)
			socket.options[option] = word32(math.clamp(2 * size, 2304, 425984))
			return 0
		end
		-- One that is turned off is as if it was never given.
		socket.options[option] = if value == word32(0) then nil else value
		return 0
	end)
	calls.getsockopt = on(function(socket, args, mem, store)
		const level, option = args[2], args[3]
		local value: string? = nil
		if level == SOCKET then
			if option == TYPE then
				value = word32(socket.kind)
			elseif option == ERROR then
				value = word32(sockets.error(socket))
				socket.pending = false
			elseif option == LISTENS then
				value = word32(if socket.queue then 1 else 0)
			elseif option == FAMILY then
				value = word32(socket.family)
			elseif option == PROTOCOL then
				const usual = if socket.kind == Sockets.STREAM then 6 else 17
				value = word32(if socket.family == Sockets.UNIX then 0 else usual)
			elseif option == WHO then
				const known = socket.peerOwner > 0
				const user = if known then USER else 0xFFFFFFFF
				value = word32(socket.peerOwner) .. word32(user) .. word32(user)
			elseif option == LINGER then
				value = socket.options[option] or string.rep("\0", 8)
			elseif RECEIVE_LIMITS[option] or SEND_LIMITS[option] then
				value = socket.options[option]
					or string.rep("\0", if option > 60 then 16 else abi.span)
			elseif option == SEND_ROOM or option == RECEIVE_ROOM then
				value = socket.options[option] or word32(212992)
			end
			value = value or socket.options[option] or word32(0)
		elseif LEVELS[level] and socket.family ~= Sockets.UNIX then
			value = socket.options[256 * level + option] or word32(0)
		end
		if value == nil then
			return Errno.EOPNOTSUPP
		end
		const place = store(args[5], 4)
		const part = string.sub(value :: string, 1, buffer.readu32(mem, place))
		if #part > 0 then
			buffer.writestring(mem, store(args[4], #part), part)
		end
		buffer.writeu32(mem, place, #part)
		return 0
	end)

	-- Each entry of a list is a `struct msghdr` and how much was sent or received.
	const ENTRY = HEADER + word
	function calls.sendmmsg(args, mem, store)
		for i = 0, args[3] - 1 do
			const at = args[2] + ENTRY * i
			const done = calls.sendmsg({ args[1], at, args[4] }, mem, store)
			if done < 0 then
				return if i > 0 then i else done
			end
			buffer.writeu32(mem, store(at + HEADER, 4), done)
		end
		return args[3]
	end
	const function gathers(size: number): Call
		return function(args, mem, store)
			local past: number? = nil
			if args[5] ~= 0 then
				const seconds, part = context.moment(mem, 5, 0, size)
				if not seconds then
					return Errno.EFAULT
				end
				past = clock() + seconds + part / 1e9
			end
			const quick = bit32.btest(args[4], ONE)
			for i = 0, args[3] - 1 do
				const at = args[2] + ENTRY * i
				const flags = bit32.band(args[4], bit32.bnot(ONE))
					+ if quick and i > 0 then QUICK else 0
				const done = calls.recvmsg({ args[1], at, flags }, mem, store)
				if done < 0 then
					return if i > 0 then i else done
				end
				buffer.writeu32(mem, store(at + HEADER, 4), done)
				-- Linux looks at the time only between messages too.
				if past and clock() >= past then
					return i + 1
				end
			end
			return args[3]
		end
	end
	calls.recvmmsg, calls.recvmmsg_time64 = gathers(abi.span), gathers(16)

	function calls.lasm_resolve(args, mem, store)
		-- The C library's own: 0 finds the address of a name, and 1 the name of an address.
		if args[1] == 0 then
			const name = context.text(mem, args[2])
			const at = if name then sockets.resolve(name) else nil
			if not at then
				return Errno.ENOENT
			end
			buffer.writestring(mem, store(args[3], 4), at)
			return 0
		end
		const name = sockets.named(bytes(mem, args[2], 4) or "")
		if not name or #name >= args[4] then
			return Errno.ENOENT
		end
		buffer.writestring(mem, store(args[3], #name + 1), name .. "\0")
		return 0
	end

	function calls.socketcall(args, mem, store)
		const act = calls[OLDER[args[1]] or ""]
		if not act then
			return Errno.EINVAL
		elseif args[2] + 24 > buffer.len(mem) then
			return Errno.EFAULT
		end
		const its = {}
		for i = 0, 5 do
			its[i + 1] = buffer.readu32(mem, args[2] + 4 * i)
		end
		return act(its, mem, store)
	end
	return calls
end
