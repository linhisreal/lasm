--!strict
const CallContext = require("./CallContext")
const FileCalls = require("./FileCalls")
const Int32 = require("@lasm/math/Int32")
const Arrivals = require("@lasm/run/Arrivals")
const Errno = require("@lasm/system/Errno")
const Events = require("@lasm/system/Events")

type Call = CallContext.Call
type Asked = { fd: number, set: number, at: number }
type Store = (addr: number, size: number) -> number

const TWO_32 = 4294967296
const SHUT, QUICK, SEMAPHORE = 0x80000, 0x800, 1
-- EPOLL_CTL_DEL, the only operation without an event.
const REMOVE = 2
-- CLOCK_REALTIME and CLOCK_REALTIME_ALARM, and the other clocks a timer may go by.
const REAL, OTHERS = { [0] = true, [8] = true }, { [1] = true, [7] = true, [9] = true }
const ABSOLUTE, CANCELS = 1, 2
-- What `poll` calls the three sets of `select`, and which answers count for each.
const ASKS, MEANS = { 1, 4, 2 }, { 0x19, 0xC, 2 }
const INVALID, MOST_SELECTED = 32, 1024
-- MFD_CLOEXEC and MFD_ALLOW_SEALING.
const MEMORY_SHUT, SEALING = 1, 2
-- What one step of a copy moves.
const PIECE = 65536
const LARGEST = 0x7FFFF000

const function after(did: number): number?
	return if did > Arrivals.KEPT then Errno.EINTR else nil
end

export function masked(
	context: CallContext.Context,
	mem: buffer,
	at: number,
	act: () -> number
): number
	-- Another set of blocked signals for as long as a call waits.
	const mask = context.options.arrivals.mask
	if at == 0 then
		return act()
	elseif at + 8 > buffer.len(mem) then
		return Errno.EFAULT
	end
	const lo, hi = mask[1], mask[2]
	mask[1], mask[2] = buffer.readu32(mem, at), buffer.readu32(mem, at + 4)
	const result = act()
	mask[1], mask[2] = lo, hi
	return result
end

export function new(context: CallContext.Context): { [string]: Call }
	const abi, options = context.abi, context.options
	const files, clock = options.files, options.clock
	const events = Events.new(files.host, clock, options.began)
	const word, span = if abi.resultHigh then 8 else 4, abi.span
	const calls: { [string]: Call } = {}

	function calls.eventfd2(args)
		const flags = args[2]
		if bit32.band(flags, bit32.bnot(SHUT + QUICK + SEMAPHORE)) ~= 0 then
			return Errno.EINVAL
		end
		return events.counter(args[1], flags)
	end
	function calls.eventfd(args)
		return events.counter(args[1], 0)
	end

	-- Only x86 packs the 64 bits of data right behind the events.
	const packed = abi.arch == "x86_64" or abi.arch == "i386"
	const data, entry = if packed then 4 else 8, if packed then 12 else 16
	function calls.epoll_create1(args)
		return if bit32.band(args[1], bit32.bnot(SHUT)) ~= 0 then
				Errno.EINVAL
			else
				events.poll(args[1])
	end
	function calls.epoll_create(args)
		return if Int32.signed(args[1]) <= 0 then Errno.EINVAL else events.poll(0)
	end
	function calls.epoll_ctl(args, mem)
		const at = args[4]
		if args[2] == REMOVE then
			return events.change(args[1], REMOVE, args[3], 0, 0, 0)
		elseif at == 0 or at + entry > buffer.len(mem) then
			return Errno.EFAULT
		end
		const lo, hi = buffer.readu32(mem, at + data), buffer.readu32(mem, at + data + 4)
		return events.change(args[1], args[2], args[3], buffer.readu32(mem, at), lo, hi)
	end
	const function wait(
		args: { number },
		mem: buffer,
		store: Store,
		past: number?,
		mask: number
	): number
		const most = Int32.signed(args[3])
		const bad, poll = events.watched(args[1])
		if most <= 0 or not poll then
			return if bad ~= 0 then bad else Errno.EINVAL
		end
		return masked(context, mem, mask, function()
			return FileCalls.await(context, function()
				const found = events.collect(poll, most)
				if #found == 0 then
					return nil
				end
				const at = store(args[2], entry * #found)
				for i, one in found do
					const to = at + entry * (i - 1)
					buffer.writeu32(mem, to, one.events)
					buffer.writeu32(mem, to + data, one.lo)
					buffer.writeu32(mem, to + data + 4, one.hi)
				end
				return #found
			end, past, after) or 0
		end)
	end
	const function within(milliseconds: number): number?
		const most = Int32.signed(milliseconds)
		return if most < 0 then nil else clock() + most / 1000
	end
	function calls.epoll_wait(args, mem, store)
		return wait(args, mem, store, within(args[4]), 0)
	end
	function calls.epoll_pwait(args, mem, store)
		return wait(args, mem, store, within(args[4]), args[5])
	end
	const function limit(mem: buffer, i: number, at: number, size: number): (number, number?)
		-- An error, or until when, if there is a limit at all.
		if at == 0 then
			return 0, nil
		end
		const seconds, part = context.moment(mem, i, 0, size)
		if not seconds then
			return Errno.EFAULT, nil
		elseif seconds < 0 or part >= 1e9 then
			return Errno.EINVAL, nil
		end
		return 0, clock() + seconds + part / 1e9
	end
	function calls.epoll_pwait2(args, mem, store)
		const bad, past = limit(mem, 4, args[4], 16)
		return if bad ~= 0 then bad else wait(args, mem, store, past, args[5])
	end

	function calls.timerfd_create(args)
		const which, flags = args[1], args[2]
		if
			not REAL[which]
			and not OTHERS[which]
			or bit32.band(flags, bit32.bnot(SHUT + QUICK)) ~= 0
		then
			return Errno.EINVAL
		end
		return events.timer(REAL[which] == true, flags)
	end
	const function show(
		mem: buffer,
		store: Store,
		to: number,
		size: number,
		left: number,
		every: number
	)
		const at = store(to, 2 * size)
		buffer.fill(mem, at, 0, 2 * size)
		for i, time in { every, left } do
			const place = at + size * (i - 1)
			buffer.writeu32(mem, place, time // 1)
			buffer.writeu32(mem, place + size // 2, time % 1 * 1e9 // 1)
		end
	end
	const function timers(size: number): (Call, Call)
		const function set(args: { number }, mem: buffer, store: Store): number
			const times: { [number]: number } = {}
			if bit32.band(args[2], bit32.bnot(ABSOLUTE + CANCELS)) ~= 0 then
				return Errno.EINVAL
			end
			for i = 0, 1 do
				const seconds, part = context.moment(mem, 3, size * i, size)
				if not seconds then
					return Errno.EFAULT
				elseif seconds < 0 or part >= 1e9 then
					return Errno.EINVAL
				end
				times[i] = seconds + part / 1e9
			end
			const absolute = bit32.btest(args[2], ABSOLUTE)
			const bad, left, every = events.set(args[1], times[1], times[0], absolute)
			if bad == 0 and args[4] ~= 0 then
				show(mem, store, args[4], size, left, every)
			end
			return bad
		end
		return set, function(args, mem, store)
			const bad, left, every = events.left(args[1])
			if bad == 0 then
				show(mem, store, args[2], size, left, every)
			end
			return bad
		end
	end
	calls.timerfd_settime, calls.timerfd_gettime = timers(span)
	calls.timerfd_settime64, calls.timerfd_gettime64 = timers(16)

	const function select(args: { number }, mem: buffer, store: Store, past: number?): number
		const count = Int32.signed(args[1])
		if count < 0 then
			return Errno.EINVAL
		end
		const most = math.min(count, MOST_SELECTED)
		const size = math.ceil(most / (8 * word)) * word
		const asked: { Asked } = {}
		const sets: { [number]: number } = {}
		for set = 1, 3 do
			const at = args[1 + set]
			if at == 0 or size == 0 then
				continue
			end
			sets[set] = store(at, size)
			for fd = 0, most - 1 do
				const byte = at + fd // 8
				if bit32.btest(buffer.readu8(mem, byte), bit32.lshift(1, fd % 8)) then
					if files.ready(fd, 0) == INVALID then
						return Errno.EBADF
					end
					table.insert(asked, { fd = fd, set = set, at = byte })
				end
			end
		end
		local ready: { Asked } = {}
		const found = FileCalls.await(context, function()
			ready = {}
			for _, one in asked do
				if bit32.btest(files.ready(one.fd, ASKS[one.set]), MEANS[one.set]) then
					table.insert(ready, one)
				end
			end
			return if #ready > 0 then #ready else nil
		end, past, after) or 0
		if found >= 0 then
			for _, at in sets do
				buffer.fill(mem, at, 0, size)
			end
			for _, one in ready do
				const bit = bit32.lshift(1, one.fd % 8)
				buffer.writeu8(mem, one.at, bit32.bor(buffer.readu8(mem, one.at), bit))
			end
		end
		return found
	end
	const function remains(
		mem: buffer,
		store: Store,
		to: number,
		size: number,
		past: number?,
		unit: number
	)
		-- Linux itself, unlike the C library, tells how much time was left.
		if past then
			const at, left = store(to, size), math.max(past - clock(), 0)
			buffer.fill(mem, at, 0, size)
			buffer.writeu32(mem, at, left // 1)
			buffer.writeu32(mem, at + size // 2, left % 1 * unit // 1)
		end
	end
	function calls.select(args, mem, store)
		local past: number? = nil
		if args[5] ~= 0 then
			const seconds, part = context.moment(mem, 5, 0, span)
			if not seconds then
				return Errno.EFAULT
			elseif seconds < 0 or part >= 0x80000000 then
				return Errno.EINVAL
			end
			past = clock() + seconds + part / 1e6
		end
		const found = select(args, mem, store, past)
		remains(mem, store, args[5], span, past, 1e6)
		return found
	end
	const function selects(size: number): Call
		return function(args, mem, store)
			const bad, past = limit(mem, 5, args[5], size)
			if bad ~= 0 then
				return bad
			elseif args[6] + 2 * word > buffer.len(mem) then
				return Errno.EFAULT
			end
			const mask = if args[6] == 0 then 0 else buffer.readu32(mem, args[6])
			const found = masked(context, mem, mask, function()
				return select(args, mem, store, past)
			end)
			remains(mem, store, args[5], size, past, 1e9)
			return found
		end
	end
	calls.pselect6, calls.pselect6_time64 = selects(span), selects(16)

	const function place(mem: buffer, at: number, size: number): number?
		-- The offset that an argument points to.
		if at + size > buffer.len(mem) then
			return nil
		end
		const high = if size == 8 then buffer.readi32(mem, at + 4) else 0
		return high * TWO_32 + buffer.readu32(mem, at)
	end
	const function move(
		mem: buffer,
		store: Store,
		from: { fd: number, at: number, size: number },
		to: { fd: number, at: number, size: number },
		count: number
	): number
		-- An offset that was given moves instead of the file's own.
		const ends = { from, to }
		const starts: { [number]: number } = {}
		for i, one in ends do
			if one.at ~= 0 then
				const offset = place(mem, one.at, one.size)
				if not offset then
					return Errno.EFAULT
				elseif offset < 0 then
					return Errno.EINVAL
				end
				const before = files.seek(one.fd, 0, 1)
				if before < 0 then
					return before
				end
				starts[i] = before
				files.seek(one.fd, offset, 0)
			end
		end
		local done, bad = 0, 0
		const piece = buffer.create(math.min(PIECE, count))
		const steady = files.seek(from.fd, 0, 1) >= 0
		while done < count do
			const size = math.min(PIECE, count - done)
			const some = FileCalls.read(context, from.fd, piece, 0, size)
			if some <= 0 then
				bad = some
				break
			end
			const put = FileCalls.write(context, to.fd, piece, 0, some)
			done += math.max(put, 0)
			if put < some then
				if steady then
					files.seek(from.fd, math.max(put, 0) - some, 1)
				end
				bad = math.min(put, 0)
				break
			elseif not steady then
				-- A pipe gives what it has, once.
				break
			end
		end
		for i, one in ends do
			const before = starts[i]
			if before then
				const now = files.seek(one.fd, 0, 1)
				const at = store(one.at, one.size)
				buffer.writeu32(mem, at, now % TWO_32)
				if one.size == 8 then
					buffer.writeu32(mem, at + 4, now // TWO_32)
				end
				files.seek(one.fd, before, 0)
			end
		end
		return if done > 0 then done else bad
	end
	const function long(args: { number }, i: number): number
		return math.min(if context.huge(i) then LARGEST else args[i], LARGEST)
	end
	const function plain(fd: number): boolean
		const bad, status = files.status(fd)
		return bad == 0 and status ~= nil and status.mode // 0x1000 == 8
	end
	const function sends(size: number): Call
		return function(args, mem, store)
			const from, to = files.control(args[2], 3, 0), files.control(args[1], 3, 0)
			if from < 0 or to < 0 or from % 4 == 1 or to % 4 == 0 then
				return Errno.EBADF
			elseif not plain(args[2]) or bit32.btest(to, 0x400) then
				return Errno.EINVAL
			end
			const source = { fd = args[2], at = args[3], size = size }
			return move(mem, store, source, { fd = args[1], at = 0, size = 8 }, long(args, 4))
		end
	end
	calls.sendfile, calls.sendfile64 = sends(word), sends(8)
	function calls.copy_file_range(args, mem, store)
		const from, to = files.control(args[1], 3, 0), files.control(args[3], 3, 0)
		if from < 0 or to < 0 or from % 4 == 1 or to % 4 == 0 or bit32.btest(to, 0x400) then
			return Errno.EBADF
		elseif args[6] ~= 0 or not plain(args[1]) or not plain(args[3]) then
			return Errno.EINVAL
		end
		const source = { fd = args[1], at = args[2], size = 8 }
		return move(mem, store, source, { fd = args[3], at = args[4], size = 8 }, long(args, 5))
	end
	const function queue(fd: number): boolean
		const _, status = files.status(fd)
		return status ~= nil and status.mode // 0x1000 == 1
	end
	function calls.splice(args, mem, store)
		const from, to = files.control(args[1], 3, 0), files.control(args[3], 3, 0)
		if from < 0 or to < 0 or from % 4 == 1 or to % 4 == 0 then
			return Errno.EBADF
		elseif not queue(args[1]) and not queue(args[3]) or bit32.btest(to, 0x400) then
			return Errno.EINVAL
		elseif queue(args[1]) and args[2] ~= 0 or queue(args[3]) and args[4] ~= 0 then
			return Errno.ESPIPE
		elseif bit32.btest(args[6], 2) and files.ready(args[1], 1) == 0 then
			-- SPLICE_F_NONBLOCK.
			return Errno.EAGAIN
		end
		const source = { fd = args[1], at = args[2], size = 8 }
		const count = math.min(long(args, 5), PIECE)
		return move(mem, store, source, { fd = args[3], at = args[4], size = 8 }, count)
	end
	function calls.tee(args)
		if not queue(args[1]) or not queue(args[2]) then
			return Errno.EINVAL
		end
		const from = files.host.opened[args[1]] :: any
		const text = FileCalls.await(context, function()
			const ready = files.ready(args[1], 1)
			return if ready ~= 0 then
					ready
				elseif bit32.btest(args[4], 2) then
					Errno.EAGAIN
				else
					nil
		end) :: number
		if text < 0 then
			return text
		end
		const copy = buffer.fromstring(string.sub(from.node.pipe, 1, long(args, 3)))
		return FileCalls.write(context, args[2], copy, 0, buffer.len(copy))
	end
	function calls.vmsplice(args, mem, store)
		if not queue(args[1]) then
			return Errno.EBADF
		end
		const all, size = FileCalls.parts(context, mem, args[2], args[3])
		if not all then
			return size
		elseif files.control(args[1], 3, 0) % 4 == 1 then
			return FileCalls.write(context, args[1], FileCalls.joined(mem, all, size), 0, size)
		end
		const joined = buffer.create(size)
		const some = FileCalls.read(context, args[1], joined, 0, size)
		FileCalls.spread(joined, some, all, mem, store)
		return some
	end

	function calls.memfd_create(args, mem)
		const flags = args[2]
		return context.named(mem, args[1], function(name)
			if #name > 249 or bit32.band(flags, bit32.bnot(0x1F)) ~= 0 then
				return Errno.EINVAL
			end
			const shut = if bit32.btest(flags, MEMORY_SHUT) then SHUT else 0
			const fd, node = files.host.put(nil, shut)
			-- Without MFD_ALLOW_SEALING it can't be sealed any more.
			node.mode, node.seals = 0x1FF, if bit32.btest(flags, SEALING) then 0 else 1
			node.links = 0
			return fd
		end)
	end
	return calls
end
