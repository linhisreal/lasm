--!strict
const Errno = require("./Errno")
const FileTree = require("./FileTree")
const Files = require("./Files")

type Own = FileTree.Own

const TWO_32 = 4294967296
const CAN_READ, CAN_WRITE = 1, 4
-- EPOLLERR and EPOLLHUP, which nobody has to ask for.
const ALWAYS = 0x18
const EDGE, ONCE = 0x80000000, 0x40000000
-- Those flags with EPOLLWAKEUP and EPOLLEXCLUSIVE.
const EVENTS = 0x0FFFFFFF
const ADD, REMOVE, CHANGE = 1, 2, 3
const SEMAPHORE = 1
-- How many `epoll`s may hold one another.
const DEEPEST = 5

type Item = {
	fd: number,
	open: Files.Which,
	events: number,
	lo: number,
	hi: number,
	off: boolean,
	-- What an edge is told by: what there was at the last report, and its moments.
	seen: number,
	arrived: number,
	filled: number,
	-- Since when it stands in line.
	since: number,
}
-- One that is ready: with what, since when, and its moments.
type Ready = { item: Item, is: number, from: number, edges: { number } }
export type Found = { events: number, lo: number, hi: number }

type Poll = { items: { Item } }
-- When it ends next, counted by the clock of the program, and how often after that.
type Timer = { real: boolean, at: number?, every: number, before: number }

export type Events = {
	counter: (lo: number, flags: number) -> number,
	poll: (flags: number) -> number,
	-- `epoll_ctl`.
	change: (fd: number, how: number, of: number, events: number, lo: number, hi: number) -> number,
	watched: (fd: number) -> (number, Poll?),
	-- What is ready, of which the next call tells again only what `epoll` does.
	collect: (poll: Poll, most: number) -> { Found },
	timer: (real: boolean, flags: number) -> number,
	-- Both give an error, or what is left and how often it ends.
	set: (fd: number, at: number, every: number, absolute: boolean) -> (number, number, number),
	left: (fd: number) -> (number, number, number),
}

export function new(host: Files.Host, clock: () -> number, began: number): Events
	const self = {} :: Events
	const opened, tables = host.opened, host.tables

	const function isOpen(open: Files.Which): boolean
		for each in tables do
			for _, other in each do
				if other == open then
					return true
				end
			end
		end
		return false
	end

	const function own(fd: number, kind: string): (number, Own?)
		const open = opened[fd]
		if not open then
			return Errno.EBADF, nil
		end
		const its = if type(open) == "string" then nil else open.node.own
		return if its and its.kind == kind then 0 else Errno.EINVAL, its
	end

	function self.counter(first, flags)
		local lo, hi = first, 0
		local arrived, filled = 0, 0
		return (
			host.put({
				kind = "counter",
				its = nil,
				read = function(size, quick)
					if size < 8 then
						return Errno.EINVAL, ""
					elseif lo + hi == 0 then
						return if quick then Errno.EAGAIN else nil, ""
					elseif bit32.btest(flags, SEMAPHORE) then
						hi -= if lo == 0 then 1 else 0
						lo = (lo - 1) % TWO_32
						return 8, string.pack("<I4I4", 1, 0)
					end
					const text = string.pack("<I4I4", lo, hi)
					lo, hi = 0, 0
					return 8, text
				end,
				write = function(text, quick)
					if #text < 8 then
						return Errno.EINVAL
					end
					const added = buffer.fromstring(text)
					const low, high = buffer.readu32(added, 0), buffer.readu32(added, 4)
					if low == TWO_32 - 1 and high == TWO_32 - 1 then
						return Errno.EINVAL
					end
					const sum = lo + low
					const above = hi + high + sum // TWO_32
					if above >= TWO_32 or above == TWO_32 - 1 and sum % TWO_32 == TWO_32 - 1 then
						filled = host.tick()
						return if quick then Errno.EAGAIN else nil
					end
					lo, hi = sum % TWO_32, above
					arrived = host.tick()
					return #text
				end,
				ready = function(wanted)
					const full = hi == TWO_32 - 1 and lo >= TWO_32 - 2
					const is = (if lo + hi > 0 then CAN_READ else 0) + if full then 0 else CAN_WRITE
					return bit32.band(wanted, is)
				end,
				edges = function()
					return arrived, filled, arrived
				end,
			}, flags)
		)
	end

	const function timed(its: Timer): number
		-- How often it has ended since it was read.
		const at, now = its.at, clock()
		if not at or now < at then
			return 0
		end
		return if its.every > 0 then (now - at) // its.every + 1 else 1
	end

	function self.timer(real, flags)
		const its: Timer = { real = real, at = nil, every = 0, before = 0 }
		return (
			host.put({
				kind = "timer",
				its = its,
				read = function(size: number, quick: boolean): (number?, string)
					if size < 8 then
						return Errno.EINVAL, ""
					end
					const times = timed(its)
					if times == 0 then
						return if quick then Errno.EAGAIN else nil, ""
					end
					its.before += times
					its.at = if its.every > 0 then (its.at :: number) + times * its.every else nil
					return 8, string.pack("<I4I4", times % TWO_32, times // TWO_32)
				end,
				write = function()
					return Errno.EINVAL
				end,
				ready = function(wanted)
					return bit32.band(wanted, if timed(its) > 0 then CAN_READ else 0)
				end,
				edges = function()
					return its.before + timed(its), 0, 0
				end,
				due = function()
					return its.at
				end,
			}, flags)
		)
	end

	function self.left(fd)
		const bad, timer = own(fd, "timer")
		if bad ~= 0 or not timer then
			return bad, 0, 0
		end
		const its = timer.its :: Timer
		const times = timed(its)
		if not its.at or times > 0 and its.every == 0 then
			return 0, 0, its.every
		end
		return 0, math.max(its.at + times * its.every - clock(), 1e-9), its.every
	end

	function self.set(fd, at, every, absolute)
		const bad, left, often = self.left(fd)
		if bad ~= 0 then
			return bad, 0, 0
		end
		const _, timer = own(fd, "timer")
		const its = (timer :: Own).its :: Timer
		its.every, its.before = every, host.tick()
		if at == 0 then
			its.at = nil
		elseif absolute then
			its.at = if its.real then at - began else at
		else
			its.at = clock() + at
		end
		return 0, left, often
	end

	const function look(item: Item): (number, number, number, number)
		-- What there is, and the moments.
		const is = host.ready(item.open, bit32.bor(bit32.band(item.events, EVENTS), ALWAYS))
		const arrived, filled, since = host.edges(item.open)
		return is, arrived, filled, since
	end

	const function tells(item: Item, is: number, arrived: number, filled: number): boolean
		if is == 0 or item.off then
			return false
		elseif not bit32.btest(item.events, EDGE) then
			return true
		end
		return bit32.band(is, bit32.bnot(item.seen)) ~= 0
			or arrived ~= item.arrived and bit32.btest(is, CAN_READ)
			or filled ~= item.filled and bit32.btest(is, CAN_WRITE)
	end

	const function watched(poll: Poll): { Item }
		for i = #poll.items, 1, -1 do
			if not isOpen(poll.items[i].open) then
				table.remove(poll.items, i)
			end
		end
		return poll.items
	end

	function self.poll(flags)
		const poll: Poll = { items = {} }
		return (
			host.put({
				kind = "poll",
				its = poll,
				read = function()
					return Errno.EINVAL, ""
				end,
				write = function()
					return Errno.EINVAL
				end,
				ready = function(wanted)
					for _, item in watched(poll) do
						const is, arrived, filled = look(item)
						if tells(item, is, arrived, filled) then
							return bit32.band(wanted, CAN_READ)
						end
					end
					return 0
				end,
				edges = function()
					local last = 0
					for _, item in poll.items do
						last = math.max(last, (host.edges(item.open)))
					end
					return last, 0, last
				end,
				due = function()
					-- A timer may be open here and nowhere else.
					local first: number? = nil
					for _, item in poll.items do
						const its = if type(item.open) == "string" then nil else item.open.node.own
						const time = if its and its.due then its.due() else nil
						first = if time and time < (first or math.huge) then time else first
					end
					return first
				end,
			}, flags)
		)
	end

	const function depth(poll: Poll, target: Poll): number
		-- More than any limit if `target` is somewhere in it.
		if poll == target then
			return math.huge
		end
		local most = 0
		for _, item in poll.items do
			const its = if type(item.open) == "string" then nil else item.open.node.own
			if its and its.kind == "poll" then
				most = math.max(most, 1 + depth(its.its, target))
			end
		end
		return most
	end

	function self.watched(fd)
		const bad, its = own(fd, "poll")
		return bad, if bad == 0 and its then its.its else nil
	end

	function self.change(fd, how, of, events, lo, hi)
		const target = opened[of]
		if not opened[fd] or not target then
			return Errno.EBADF
		end
		const node = if type(target) == "string" then nil else target.node
		if node and not node.pipe and not node.own then
			return Errno.EPERM
		end
		const bad, poll = self.watched(fd)
		if not poll or target == opened[fd] then
			return if bad ~= 0 then bad else Errno.EINVAL
		end
		const items = watched(poll)
		local place: number? = nil
		for i, item in items do
			if item.fd == of and item.open == target then
				place = i
			end
		end
		if how == ADD then
			if place then
				return Errno.EEXIST
			elseif node and node.own and node.own.kind == "poll" then
				const deep = depth(node.own.its, poll)
				if deep >= DEEPEST then
					return if deep == math.huge then Errno.ELOOP else Errno.EINVAL
				end
			end
			table.insert(items, {
				fd = of,
				open = target,
				events = events,
				lo = lo,
				hi = hi,
				off = false,
				seen = 0,
				arrived = -1,
				filled = -1,
				since = host.tick(),
			})
			return 0
		elseif how ~= REMOVE and how ~= CHANGE then
			return Errno.EINVAL
		elseif not place then
			return Errno.ENOENT
		elseif how == REMOVE then
			table.remove(items, place)
			return 0
		end
		const item = items[place :: number]
		item.events, item.lo, item.hi, item.off, item.seen = events, lo, hi, false, 0
		return 0
	end

	function self.collect(poll, most)
		const line: { Ready } = {}
		for _, item in watched(poll) do
			const is, arrived, filled, since = look(item)
			if tells(item, is, arrived, filled) then
				const from = math.max(item.since, since)
				table.insert(line, {
					item = item,
					is = is,
					from = from,
					edges = { arrived, filled }
				})
			else
				item.seen = bit32.band(item.seen, is)
			end
		end
		-- As in Linux, the first to get ready comes first.
		table.sort(line, function(a: Ready, b: Ready)
			return a.from < b.from
		end)
		const found: { Found } = {}
		for i = 1, math.min(most, #line) do
			const item, is, edges = line[i].item, line[i].is, line[i].edges
			table.insert(found, { events = is, lo = item.lo, hi = item.hi })
			item.seen, item.arrived, item.filled = is, edges[1], edges[2]
			item.off = bit32.btest(item.events, ONCE)
			item.since = host.tick()
		end
		return found
	end

	return self
end
