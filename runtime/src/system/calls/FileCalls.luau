--!strict
const CallContext = require("./CallContext")
const Int32 = require("@lasm/math/Int32")
const Arrivals = require("@lasm/run/Arrivals")
const Errno = require("@lasm/system/Errno")
const Files = require("@lasm/system/Files")

type Call = CallContext.Call

const TWO_32 = 4294967296
-- AT_REMOVEDIR and AT_EMPTY_PATH.
const REMOVE_FOLDER, EMPTY_PATH = 0x200, 0x1000
-- AT_FDCWD, AT_SYMLINK_NOFOLLOW and AT_SYMLINK_FOLLOW.
const HERE, NO_FOLLOW, FOLLOW = 0xFFFFFF9C, 0x100, 0x400
const USER = 1000
-- O_NONBLOCK.
const QUICK = 0x800
-- O_CLOEXEC.
const SHUT = 0x80000
-- UTIME_NOW and UTIME_OMIT.
const NOW, OMIT = 0x3FFFFFFF, 0x3FFFFFFE
const MOST_POLLED, MOST_PARTS = 1024, 1024
-- How long a `poll` with a time limit waits before it looks again.
const GLANCE, SOON = 0.01, 0.0005
const AGAIN = -math.huge
-- What a program that SIGPIPE ends leaves with, and MSG_NOSIGNAL.
const BROKEN, NO_SIGNAL = 0x4C53000D, 0x4000
-- What `statfs` tells: a tmpfs of 1 GiB.
const TMPFS, BLOCK, BLOCKS = 0x1021994, 4096, 262144

const function writeStatus(mem: buffer, at: number, status: Files.Status)
	buffer.fill(mem, at, 0, 256)
	-- STATX_BASIC_STATS and STATX_BTIME.
	buffer.writeu32(mem, at, 0xFFF)
	buffer.writeu32(mem, at + 4, 4096)
	buffer.writeu32(mem, at + 16, status.links)
	buffer.writeu32(mem, at + 20, USER)
	buffer.writeu32(mem, at + 24, USER)
	buffer.writeu16(mem, at + 28, status.mode)
	buffer.writeu32(mem, at + 32, status.id)
	buffer.writeu32(mem, at + 40, status.size)
	buffer.writeu32(mem, at + 48, math.ceil(status.size / 4096) * 8)
	const special = status.special or 0
	buffer.writeu32(mem, at + 128, special // 256)
	buffer.writeu32(mem, at + 132, special % 256)
	for time = 80, 96, 16 do
		buffer.writeu32(mem, at + time, math.floor(status.changed))
		buffer.writeu32(mem, at + time + 8, math.floor(status.changed % 1 * 1e9))
	end
	for time, moment in { [64] = status.read, [112] = status.written } do
		buffer.writeu32(mem, at + time, moment.seconds % TWO_32)
		buffer.writei32(mem, at + time + 4, math.floor(moment.seconds / TWO_32))
		buffer.writeu32(mem, at + time + 8, moment.nanoseconds)
	end
end

const function writeSpace(mem: buffer, at: number, space: Files.Space, word: number)
	const free = math.max(0, BLOCKS - space.bytes / BLOCK)
	-- struct statfs64 with 32-bit words, and struct statfs with 64-bit ones.
	buffer.fill(mem, at, 0, if word == 8 then 120 else 84)
	buffer.writeu32(mem, at, TMPFS)
	buffer.writeu32(mem, at + word, BLOCK)
	for i, count in { BLOCKS, free, free, BLOCKS, BLOCKS - space.files } do
		buffer.writeu32(mem, at + 2 * word + 8 * i - 8, count)
	end
	-- The size of a name and of a block follow the volume's number.
	const rest = at + 2 * word + 48
	buffer.writeu32(mem, rest, 255)
	buffer.writeu32(mem, rest + word, BLOCK)
end

const function rest(
	context: CallContext.Context,
	fd: number,
	mem: buffer,
	addr: number,
	size: number,
	done: number
): number
	-- A pipe takes the rest when it has room.
	const files, processes = context.options.files, context.options.processes
	return context.wait(function()
		const some = files.write(fd, mem, addr + done, size - done)
		if some and some < 0 then
			return if done > 0 then done else some
		elseif some then
			processes.moved()
			done += some
		end
		return if done == size then size else nil
	end, function(did)
		return if did > Arrivals.KEPT and done > 0 then done else CallContext.interrupted(did)
	end)
end

export function write(
	context: CallContext.Context,
	fd: number,
	mem: buffer,
	addr: number,
	size: number
): number
	const done = context.options.files.write(fd, mem, addr, size)
	if not done or done > 0 and done < size then
		return rest(context, fd, mem, addr, size, done or 0)
	end
	return done
end

export function breaking(
	options: CallContext.SyscallOptions,
	call: Call,
	flags: number
): CallContext.Handler
	-- `flags` is the argument that may say that there is no SIGPIPE, if there is one.
	return function(args, mem, store)
		const result = call(args, mem, store)
		const told = flags > 0 and bit32.btest(args[flags], NO_SIGNAL)
		if result == Errno.EPIPE and not told and options.broken() then
			options.onExit(BROKEN)
			return false, nil
		end
		return true, result
	end
end

export function await(
	context: CallContext.Context,
	try: () -> number?,
	past: number?,
	after: ((did: number) -> number?)?
): number?
	-- Without a time limit there is always a result. Nothing tells when a timer is ready.
	const options = context.options
	const files, clock = options.files, options.clock
	const ending = after or CallContext.interrupted
	const function ended(did: number): number?
		return ending(did)
	end
	while true do
		const result = try()
		if result then
			return result
		end
		const due, now = files.due(), clock()
		if not past and not due then
			const later = context.wait(function()
				-- Another thread may have set a timer meanwhile.
				return try() or if files.due() then AGAIN else nil
			end, ended)
			if later ~= AGAIN then
				return later
			end
		elseif past and now >= past then
			return nil
		end
		const stopped = ended(options.arrive(ended))
		if stopped then
			return stopped
		end
		const next = now + math.min(GLANCE, math.max((due or math.huge) - now, SOON))
		options.threads.sleep(math.min(past or next, next))
	end
end

export function read(
	context: CallContext.Context,
	fd: number,
	mem: buffer,
	at: number,
	size: number
): number
	const files = context.options.files
	return files.read(fd, mem, at, size) or await(context, function()
		return files.read(fd, mem, at, size)
	end) :: number
end

export type Part = { at: number, size: number }

export function parts(
	context: CallContext.Context,
	mem: buffer,
	list: number,
	count: number
): ({ Part }?, number)
	-- Without parts the number is an error, otherwise how many bytes they have.
	const word = if context.abi.resultHigh then 8 else 4
	if count > MOST_PARTS then
		return nil, Errno.EINVAL
	elseif list + 2 * word * count > buffer.len(mem) then
		return nil, Errno.EFAULT
	end
	const all: { Part }, rights = {}, context.options.rights
	local whole = 0
	for i = 0, count - 1 do
		const place = list + 2 * word * i
		const at, size = buffer.readu32(mem, place), buffer.readu32(mem, place + word)
		if size > 0 then
			if at + size > buffer.len(mem) or rights and rights.stops(at, size, false) then
				return nil, Errno.EFAULT
			end
			table.insert(all, { at = at, size = size })
			whole += size
		end
	end
	return all, whole
end

export function joined(mem: buffer, all: { Part }, whole: number): buffer
	const one = buffer.create(whole)
	local at = 0
	for _, part in all do
		buffer.copy(one, at, mem, part.at, part.size)
		at += part.size
	end
	return one
end

export function spread(
	one: buffer,
	size: number,
	all: { Part },
	mem: buffer,
	store: (addr: number, size: number) -> number
)
	local at = 0
	for _, part in all do
		const some = math.min(part.size, size - at)
		if some > 0 then
			buffer.copy(mem, store(part.at, some), one, at, some)
			at += some
		end
	end
end

const function byName(context: CallContext.Context): { [string]: Call }
	const abi, files, clock = context.abi, context.options.files, context.options.clock
	const named, text = context.named, context.text
	const calls: { [string]: Call } = {}

	const function long(args: { number }, i: number): number
		const high = context.high(i)
		return if high then Int32.signed(high) * TWO_32 + args[i] else Int32.signed(args[i])
	end

	const function length(args: { number }): number
		return if abi.longLengths then Int32.signed(args[3]) * TWO_32 + args[2] else long(args, 2)
	end

	const function pair(name: string, act: (string, { number }, number?) -> number)
		calls[name] = function(args, mem)
			return named(mem, args[1], function(path)
				return act(path, args, nil)
			end)
		end
		calls[name .. "at"] = function(args, mem)
			-- The first argument is the folder the path starts in.
			return named(mem, args[2], function(path)
				return act(path, { args[2], args[3], args[4] }, args[1])
			end)
		end
	end

	pair("open", function(name, args, from)
		-- O_NOFOLLOW is the bit after O_DIRECTORY.
		const flags, folder = args[2], abi.folder
		const still = bit32.btest(flags, 2 * folder)
		return files.open(name, flags, args[3], from, bit32.btest(flags, folder), still)
	end)

	pair("mkdir", function(name, args, from)
		return files.make(name, args[2], from)
	end)

	pair("chmod", function(name, args, from)
		return files.permit(name, args[2], from)
	end)

	pair("access", function(name, args, from)
		return files.allows(name, args[2], from)
	end)

	pair("unlink", function(name, args, from)
		return files.remove(name, from, from ~= nil and bit32.btest(args[2], REMOVE_FOLDER))
	end)

	calls.fchmodat, calls.faccessat = calls.chmodat, calls.accessat

	function calls.rmdir(args, mem)
		return named(mem, args[1], function(name)
			return files.remove(name, nil, true)
		end)
	end

	function calls.rename(args, mem)
		return named(mem, args[1], function(from)
			return named(mem, args[2], function(to)
				return files.rename(from, to)
			end)
		end)
	end

	function calls.renameat2(args, mem)
		return named(mem, args[2], function(from)
			return named(mem, args[4], function(to)
				return files.rename(from, to, args[1], args[3], args[5])
			end)
		end)
	end

	function calls.linkat(args, mem)
		return named(mem, args[2], function(from)
			return named(mem, args[4], function(to)
				return files.link(from, to, args[1], args[3], bit32.btest(args[5], FOLLOW))
			end)
		end)
	end

	function calls.link(args, mem, store)
		return calls.linkat({ HERE, args[1], HERE, args[2], 0 }, mem, store)
	end

	function calls.symlinkat(args, mem)
		return named(mem, args[1], function(target)
			return named(mem, args[3], function(name)
				return files.symlink(target, name, args[2])
			end)
		end)
	end

	function calls.symlink(args, mem, store)
		return calls.symlinkat({ args[1], HERE, args[2] }, mem, store)
	end

	function calls.readlinkat(args, mem, store)
		return named(mem, args[2], function(name)
			const target = files.target(name, args[1])
			if args[4] == 0 or args[4] >= 0x80000000 then
				return Errno.EINVAL
			elseif type(target) == "number" then
				return target
			end
			const part = string.sub(target, 1, args[4])
			buffer.writestring(mem, store(args[3], #part), part)
			return #part
		end)
	end

	function calls.readlink(args, mem, store)
		return calls.readlinkat({ HERE, args[1], args[2], args[3] }, mem, store)
	end

	function calls.renameat(args, mem, store)
		return calls.renameat2({ args[1], args[2], args[3], args[4], 0 }, mem, store)
	end

	function calls.close(args)
		return files.close(args[1])
	end

	function calls.dup(args)
		return files.copy(args[1])
	end

	function calls.dup2(args)
		return files.copy(args[1], args[2])
	end

	function calls.dup3(args)
		if args[1] == args[2] then
			return Errno.EINVAL
		end
		return files.copy(args[1], args[2], bit32.btest(args[3], SHUT))
	end

	function calls.fcntl(args)
		return files.control(args[1], args[2], args[3])
	end

	function calls.read(args, mem, store)
		const size = args[3]
		const at = if size > 0 then store(args[2], size) else 0
		return read(context, args[1], mem, at, size)
	end

	const function ended(did: number): number?
		-- No handler lets `poll` go on.
		return if did > Arrivals.KEPT then Errno.EINTR else nil
	end

	const function poll(args: { number }, mem: buffer, store: any, past: number?): number
		const list, count = args[1], args[2]
		if count > MOST_POLLED then
			return Errno.EINVAL
		end
		const at = if count > 0 then store(list, 8 * count) else 0
		const function look(): number
			local found = 0
			for one = at, at + 8 * count - 8, 8 do
				const fd = buffer.readi32(mem, one)
				const ready = if fd < 0 then 0 else files.ready(fd, buffer.readu16(mem, one + 4))
				buffer.writeu16(mem, one + 6, ready)
				found += if ready > 0 then 1 else 0
			end
			return found
		end
		return await(context, function()
			const found = look()
			return if found > 0 then found else nil
		end, past, ended) or 0
	end

	const function polls(size: number): Call
		return function(args, mem, store)
			local past: number? = nil
			if args[3] ~= 0 then
				const seconds, nanoseconds = context.moment(mem, 3, 0, size)
				if not seconds then
					return Errno.EFAULT
				elseif seconds < 0 or nanoseconds >= 1e9 then
					return Errno.EINVAL
				end
				past = clock() + seconds + nanoseconds / 1e9
			end
			return poll(args, mem, store, past)
		end
	end
	calls.ppoll, calls.ppoll32 = polls(16), polls(8)

	function calls.poll(args, mem, store)
		const most = Int32.signed(args[3])
		const past = if most < 0 then nil else clock() + most / 1000
		return poll(args, mem, store, past)
	end

	function calls.pipe2(args, mem, store)
		const at = store(args[1], 8)
		const from, to = files.pipe(bit32.btest(args[2], QUICK), bit32.btest(args[2], SHUT))
		if from < 0 or to < 0 then
			return math.min(from, to)
		end
		buffer.writeu32(mem, at, from)
		buffer.writeu32(mem, at + 4, to)
		return 0
	end

	function calls.pipe(args, mem, store)
		return calls.pipe2({ args[1], 0 }, mem, store)
	end

	function calls.lseek(args)
		return files.seek(args[1], long(args, 2), args[3])
	end

	function calls.llseek(args, mem, store)
		const offset = Int32.signed(args[2]) * TWO_32 + args[3]
		const result = files.seek(args[1], offset, args[5])
		if result < 0 then
			return result
		end
		const at = store(args[4], 8)
		buffer.writeu32(mem, at, result)
		buffer.writeu32(mem, at + 4, 0)
		return 0
	end

	function calls.truncate(args, mem)
		return named(mem, args[1], function(name)
			return files.resize(name, length(args))
		end)
	end

	function calls.ftruncate(args)
		return files.resize(args[1], length(args))
	end

	function calls.chdir(args, mem)
		return named(mem, args[1], files.enter)
	end

	function calls.fchdir(args)
		return files.enter(args[1])
	end

	function calls.fchmod(args)
		return files.permit(args[1], args[2])
	end

	function calls.umask(args)
		return files.mask(args[1])
	end

	function calls.getcwd(args, mem, store)
		const name = files.current()
		if not name then
			return Errno.ENOENT
		elseif #name + 1 > args[2] then
			return Errno.ERANGE
		end
		const at = store(args[1], #name + 1)
		buffer.writestring(mem, at, name .. "\0")
		return #name + 1
	end

	function calls.getdents64(args, mem, store)
		return files.list(args[1], mem, store(args[2], args[3]), args[3])
	end

	function calls.statx(args, mem, store)
		const name = text(mem, args[2])
		if not name then
			return Errno.EFAULT
		end
		local bad, status
		if name == "" and bit32.btest(args[3], EMPTY_PATH) then
			bad, status = files.status(args[1])
		else
			bad, status = files.status(name, args[1], bit32.btest(args[3], NO_FOLLOW))
		end
		if not status then
			return bad
		end
		const at = store(args[5], 256)
		writeStatus(mem, at, status)
		return 0
	end

	const function stamp(size: number): Call
		return function(args, mem)
			const name = if args[2] == 0 then "" else text(mem, args[2])
			if not name then
				return Errno.EFAULT
			end
			const times: { any } = { "now", "now" }
			if args[3] ~= 0 then
				for i = 1, 2 do
					const seconds, nanoseconds = context.moment(mem, 3, (i - 1) * size, size)
					if not seconds then
						return Errno.EFAULT
					elseif nanoseconds > NOW or nanoseconds < OMIT and nanoseconds >= 1e9 then
						return Errno.EINVAL
					end
					times[i] = if nanoseconds == NOW then
							"now"
						elseif nanoseconds == OMIT then
							nil
						else
							{ seconds = seconds, nanoseconds = nanoseconds }
				end
			end
			if args[2] == 0 or name == "" and bit32.btest(args[4], EMPTY_PATH) then
				return files.stamp(args[1], times[1], times[2])
			end
			const still = bit32.btest(args[4], NO_FOLLOW)
			return files.stamp(name, times[1], times[2], args[1], still)
		end
	end
	calls.utimensat, calls.utimensat32 = stamp(16), stamp(8)

	-- 32-bit programs pass the size of the structure before its address.
	const word = if abi.resultHigh then 8 else 4
	const function tell(file: string | number, args: { number }, mem: buffer, store: any): number
		const bad, space = files.space(file)
		if not space then
			return bad
		end
		const size = if word == 8 then 120 else 84
		writeSpace(mem, store(args[if word == 8 then 2 else 3], size), space, word)
		return 0
	end
	function calls.statfs(args, mem, store)
		return named(mem, args[1], function(name)
			return tell(name, args, mem, store)
		end)
	end
	function calls.fstatfs(args, mem, store)
		return tell(args[1], args, mem, store)
	end

	return calls
end

export function new(context: CallContext.Context): CallContext.Calls
	const calls = byName(context)
	const numbered = {}
	for number, name in context.abi.files do
		numbered[number] = calls[name]
	end
	return numbered
end
