--!strict
const CallContext = require("./CallContext")
const FileCalls = require("./FileCalls")
const Int32 = require("@lasm/math/Int32")
const Errno = require("@lasm/system/Errno")
const Files = require("@lasm/system/Files")

type Call = CallContext.Call
type Store = (addr: number, size: number) -> number

const TWO_32 = 4294967296
const USER, NOBODY = 1000, 0xFFFFFFFF
-- O_CREAT, O_WRONLY and O_TRUNC, and `fcntl`'s F_GETFL and F_SETFL.
const CREATE, GET_FLAGS, SET_FLAGS = 0x241, 3, 4
const QUICK = 0x800
-- FIONBIO.
const NO_WAITING = 0x5421
-- AT_SYMLINK_NOFOLLOW and AT_EMPTY_PATH.
const NO_FOLLOW, EMPTY_PATH = 0x100, 0x1000
const HERE = 0xFFFFFF9C
const PAGE = 4096
-- MADV_DONTNEED.
const FORGET = 4
-- RLIMIT_STACK and RLIMIT_NOFILE, and how many there are.
const STACK, OPEN, KINDS = 3, 7, 16
const TIMERS = 3
-- WNOHANG and WEXITED, and SIGCHLD.
const NO_WAIT, EXITED, CHILD = 1, 4, 17
-- PR_SET_NAME, PR_GET_NAME, PR_SET_PDEATHSIG and PR_GET_PDEATHSIG.
const SET_NAME, GET_NAME, PARENT_SIGNAL, GET_PARENT_SIGNAL, LONGEST_NAME = 15, 16, 1, 2, 15
-- What `prctl` only keeps, by what asks for it: PR_GET_DUMPABLE, PR_GET_KEEPCAPS,
-- PR_GET_NO_NEW_PRIVS and PR_GET_TIMERSLACK.
const ASKED, DEFAULTS = { [3] = 4, [7] = 8, [39] = 38, [30] = 29 }, { [3] = 1, [30] = 50000 }
const SETTINGS = { [1] = true, [4] = true, [8] = true, [29] = true, [38] = true }
-- CLONE_VM and CLONE_VFORK.
const SHARES, UNTIL_DONE = 0x100, 0x4000

type Layout = {
	size: number,
	links: number,
	mode: number,
	user: number,
	special: number,
	bytes: number,
	blocks: number,
	-- Where the three times start and how far apart their halves are.
	times: number,
	half: number,
	-- The file's number again.
	id: number,
}
const LAYOUTS: { [string]: Layout } = {
	x86_64 = {
		size = 144,
		links = 16,
		mode = 24,
		user = 28,
		special = 40,
		bytes = 48,
		blocks = 64,
		times = 72,
		half = 8,
		id = 8,
	},
	generic = {
		size = 128,
		links = 20,
		mode = 16,
		user = 24,
		special = 32,
		bytes = 48,
		blocks = 64,
		times = 72,
		half = 8,
		id = 8,
	},
	arm = {
		size = 104,
		links = 20,
		mode = 16,
		user = 24,
		special = 32,
		bytes = 48,
		blocks = 64,
		times = 72,
		half = 4,
		id = 96,
	},
	i386 = {
		size = 96,
		links = 20,
		mode = 16,
		user = 24,
		special = 32,
		bytes = 44,
		blocks = 56,
		times = 64,
		half = 4,
		id = 88,
	},
}

const function describe(mem: buffer, at: number, form: string, status: Files.Status)
	const its = LAYOUTS[form]
	buffer.fill(mem, at, 0, its.size)
	if its.half == 4 then
		buffer.writeu32(mem, at + 12, status.id)
	end
	buffer.writeu32(mem, at + its.id, status.id)
	buffer.writeu32(mem, at + its.links, status.links)
	buffer.writeu32(mem, at + its.mode, status.mode)
	buffer.writeu32(mem, at + its.user, USER)
	buffer.writeu32(mem, at + its.user + 4, USER)
	buffer.writeu32(mem, at + its.special, status.special or 0)
	buffer.writeu32(mem, at + its.bytes, status.size)
	-- The size of a block comes right after the 64-bit size.
	buffer.writeu32(mem, at + its.bytes + 8, PAGE)
	buffer.writeu32(mem, at + its.blocks, math.ceil(status.size / PAGE) * 8)
	const changed = { seconds = status.changed // 1, nanoseconds = status.changed % 1 * 1e9 // 1 }
	for i, moment in { status.read, status.written, changed } do
		const from = at + its.times + 2 * its.half * (i - 1)
		buffer.writeu32(mem, from, moment.seconds % TWO_32)
		if its.half == 8 then
			buffer.writei32(mem, from + 4, moment.seconds // TWO_32)
		end
		buffer.writeu32(mem, from + its.half, moment.nanoseconds)
	end
end

export function control(context: CallContext.Context): Call
	const kept: { [number]: number } = {}
	local name = "lasm"
	return function(args, mem, store)
		const option, value = args[1], args[2]
		if option == SET_NAME then
			const wanted = context.text(mem, value)
			name = string.sub(wanted or name, 1, LONGEST_NAME)
			return if wanted then 0 else Errno.EFAULT
		elseif option == GET_NAME then
			const at = store(value, LONGEST_NAME + 1)
			buffer.fill(mem, at, 0, LONGEST_NAME + 1)
			buffer.writestring(mem, at, name)
			return 0
		elseif option == GET_PARENT_SIGNAL then
			buffer.writeu32(mem, store(value, 4), kept[PARENT_SIGNAL] or 0)
			return 0
		elseif ASKED[option] then
			return kept[ASKED[option]] or DEFAULTS[option] or 0
		elseif SETTINGS[option] then
			kept[option] = value
			return 0
		end
		return Errno.EINVAL
	end
end

export function new(context: CallContext.Context): { [string]: Call }
	const abi, options = context.abi, context.options
	const files, threads, clock = options.files, options.threads, options.clock
	const named = context.named
	const word = if abi.resultHigh then 8 else 4
	const calls: { [string]: Call } = {}

	const function long(mem: buffer, at: number, value: number)
		buffer.writeu32(mem, at, value % TWO_32)
		if word == 8 then
			buffer.writeu32(mem, at + 4, value // TWO_32)
		end
	end

	-- A `struct timeval` of the kernel's.
	const span, half = abi.span, abi.span // 2
	const function when(mem: buffer, at: number, seconds: number)
		buffer.fill(mem, at, 0, span)
		buffer.writeu32(mem, at, seconds // 1)
		buffer.writeu32(mem, at + half, seconds % 1 * 1e6 // 1)
	end

	const function always(value: number): Call
		return function()
			return value
		end
	end
	for
		_, name in {
			"sync",
			"mlock",
			"mlock2",
			"mlockall",
			"munlock",
			"munlockall",
			"set_robust_list",
			"fadvise64",
			"setpgid",
			"ioprio_set",
		}
	do
		calls[name] = always(0)
	end
	for _, name in { "getuid", "geteuid", "getgid", "getegid" } do
		calls[name] = always(USER)
	end
	for _, name in { "getpgrp", "setsid" } do
		calls[name] = always(options.id)
	end
	for _, name in { "gettid", "set_tid_address" } do
		calls[name] = function()
			return options.id + threads.id()
		end
	end
	for _, name in { "getpgid", "getsid" } do
		calls[name] = function(args)
			return if args[1] == 0 then options.id else args[1]
		end
	end

	const function ours(user: number): boolean
		return user == USER or user == NOBODY
	end
	for _, name in { "setuid", "setgid" } do
		calls[name] = function(args)
			return if args[1] == USER then 0 else Errno.EPERM
		end
	end
	for _, name in { "chown", "lchown" } do
		calls[name] = function(args, mem)
			return named(mem, args[1], function(path)
				const bad = files.status(path, nil, name == "lchown")
				return if bad ~= 0 then
						bad
					elseif ours(args[2]) and ours(args[3]) then
						0
					else
						Errno.EPERM
			end)
		end
	end
	function calls.fchown(args)
		const bad = files.control(args[1], GET_FLAGS, 0)
		return if bad < 0 then bad elseif ours(args[2]) and ours(args[3]) then 0 else Errno.EPERM
	end
	for _, name in { "fsync", "fdatasync", "syncfs", "flock" } do
		calls[name] = function(args)
			return math.min(files.control(args[1], GET_FLAGS, 0), 0)
		end
	end
	function calls.msync(args)
		return if args[1] % PAGE ~= 0 then Errno.EINVAL else 0
	end
	function calls.madvise(args, mem, store)
		if args[1] % PAGE ~= 0 then
			return Errno.EINVAL
		elseif args[3] == FORGET and args[2] > 0 then
			buffer.fill(mem, store(args[1], args[2]), 0, args[2])
		end
		return 0
	end
	function calls.ioctl(args, mem)
		const flags = files.control(args[1], GET_FLAGS, 0)
		if flags < 0 then
			return flags
		elseif args[2] == NO_WAITING then
			const at = args[3]
			if at + 4 > buffer.len(mem) then
				return Errno.EFAULT
			end
			const wanted = if buffer.readu32(mem, at) == 0 then 0 else QUICK
			const others = bit32.band(flags, bit32.bnot(QUICK))
			return files.control(args[1], SET_FLAGS, others + wanted)
		end
		return Errno.ENOTTY
	end

	function calls.writev(args, mem)
		const all, size = FileCalls.parts(context, mem, args[2], args[3])
		if not all then
			return size
		end
		return FileCalls.write(context, args[1], FileCalls.joined(mem, all, size), 0, size)
	end
	function calls.readv(args, mem, store)
		const all, size = FileCalls.parts(context, mem, args[2], args[3])
		if not all then
			return size
		end
		const joined = buffer.create(size)
		const some = FileCalls.read(context, args[1], joined, 0, size)
		FileCalls.spread(joined, some, all, mem, store)
		return some
	end

	const function elsewhere(act: (args: { number }, mem: buffer, store: Store) -> number): Call
		return function(args, mem, store)
			-- 32-bit ARM passes a 64-bit argument in a pair that starts with an even register.
			const paired = abi.status == "arm"
			local offset = args[if paired then 5 else 4]
			const high = if word == 8 then context.high(4) else args[if paired then 6 else 5]
			offset += Int32.signed(high or 0) * TWO_32
			if offset < 0 then
				return Errno.EINVAL
			end
			const before = files.seek(args[1], 0, 1)
			if before < 0 then
				return before
			end
			files.seek(args[1], offset, 0)
			const done = act(args, mem, store)
			files.seek(args[1], before, 0)
			return done
		end
	end
	calls.pread64 = elsewhere(function(args, mem, store)
		const size = args[3]
		return FileCalls.read(
			context,
			args[1],
			mem,
			if size > 0 then store(args[2], size) else 0,
			size
		)
	end)
	calls.pwrite64 = elsewhere(function(args, mem)
		if args[2] + args[3] > buffer.len(mem) then
			return Errno.EFAULT
		end
		return FileCalls.write(context, args[1], mem, args[2], args[3])
	end)
	function calls.creat(args, mem)
		return named(mem, args[1], function(path)
			return files.open(path, CREATE, args[2])
		end)
	end

	const function tell(
		mem: buffer,
		store: Store,
		at: number,
		file: string | number,
		from: number?,
		still: boolean?
	): number
		const bad, status = files.status(file, from, still)
		if not status then
			return bad
		end
		describe(mem, store(at, LAYOUTS[abi.status].size), abi.status, status)
		return 0
	end
	for _, name in { "stat", "lstat" } do
		calls[name] = function(args, mem, store)
			return named(mem, args[1], function(path)
				return tell(mem, store, args[2], path, nil, name == "lstat")
			end)
		end
	end
	function calls.fstat(args, mem, store)
		return tell(mem, store, args[2], args[1])
	end
	function calls.newfstatat(args, mem, store)
		return named(mem, args[2], function(path)
			const flags = args[4]
			if path == "" and bit32.btest(flags, EMPTY_PATH) then
				return tell(mem, store, args[3], if args[1] == HERE then "." else args[1])
			end
			return tell(mem, store, args[3], path, args[1], bit32.btest(flags, NO_FOLLOW))
		end)
	end

	function calls.uname(args, mem, store)
		const at = store(args[1], 390)
		buffer.fill(mem, at, 0, 390)
		for i, value in { "Linux", "roblox", "6.8.0", "#1 lasm", abi.machine, "(none)" } do
			buffer.writestring(mem, at + 65 * (i - 1), value)
		end
		return 0
	end
	function calls.sysinfo(args, mem, store)
		const size = if word == 8 then 112 else 64
		const at, all = store(args[1], size), buffer.len(mem)
		buffer.fill(mem, at, 0, size)
		long(mem, at, clock() // 1)
		long(mem, at + 4 * word, all)
		-- The number of processes and the size of the unit follow two and four more words.
		buffer.writeu16(mem, at + 10 * word, 1)
		buffer.writeu32(mem, at + 13 * word, 1)
		return 0
	end

	function calls.time(args, mem, store)
		const now = (options.began + clock()) // 1
		if args[1] ~= 0 then
			long(mem, store(args[1], word), now)
		end
		return now
	end
	function calls.gettimeofday(args, mem, store)
		if args[1] ~= 0 then
			when(mem, store(args[1], span), options.began + clock())
		end
		if args[2] ~= 0 then
			buffer.fill(mem, store(args[2], 8), 0, 8)
		end
		return 0
	end
	const function precision(size: number): Call
		return function(args, mem, store)
			if args[1] > 11 then
				return Errno.EINVAL
			elseif args[2] ~= 0 then
				const at = store(args[2], size)
				buffer.fill(mem, at, 0, size)
				buffer.writeu32(mem, at + size // 2, 1000)
			end
			return 0
		end
	end
	calls.clock_getres, calls.clock_getres_time64 = precision(span), precision(16)
	function calls.times(args, mem, store)
		if args[1] ~= 0 then
			const at = store(args[1], 4 * word)
			buffer.fill(mem, at, 0, 4 * word)
			long(mem, at, threads.spent(false) * 100 // 1)
			long(mem, at + 2 * word, options.processes.children(options.id) * 100 // 1)
		end
		return clock() * 100 // 1
	end
	function calls.getrusage(args, mem, store)
		const at = store(args[2], abi.usage)
		buffer.fill(mem, at, 0, abi.usage)
		-- Of the process, of the thread, and otherwise of the children.
		when(
			mem,
			at,
			if args[1] < 2 then
					threads.spent(args[1] == 1)
				else
					options.processes.children(options.id)
		)
		long(mem, at + 2 * span, buffer.len(mem) // 1024)
		return 0
	end

	const function limit(mem: buffer, at: number, which: number, size: number)
		const value = if which == OPEN then 1024 elseif which == STACK then buffer.len(mem) else nil
		for i = 0, 1 do
			buffer.fill(mem, at + size * i, if value then 0 else 255, size)
			if value then
				buffer.writeu32(mem, at + size * i, value)
			end
		end
	end
	function calls.getrlimit(args, mem, store)
		if args[1] >= KINDS then
			return Errno.EINVAL
		end
		limit(mem, store(args[2], 2 * word), args[1], word)
		return 0
	end
	function calls.setrlimit(args)
		return if args[1] >= KINDS then Errno.EINVAL else 0
	end
	function calls.prlimit64(args, mem, store)
		if args[2] >= KINDS then
			return Errno.EINVAL
		elseif args[4] ~= 0 then
			limit(mem, store(args[4], 16), args[2], 8)
		end
		return 0
	end

	const function ring(which: number, left: number?, every: number): (number, number)
		-- Gives what the timer before had left, and how often it goes off.
		const before, now =
			threads.bells()[which],
			if which == 0 then clock() else threads.spent(false)
		-- `ring` changes the one there is.
		const at, often = if before then before.at else 0, if before then before.every else 0
		if left then
			options.ring(which, if left > 0 then now + left else 0, every)
		end
		if not before then
			return 0, 0
		end
		return math.max(at - now, 1e-6), often
	end
	const function show(mem: buffer, at: number, left: number, every: number)
		when(mem, at, every)
		when(mem, at + span, left)
	end
	function calls.alarm(args)
		const left = ring(0, args[1], 0)
		return math.ceil(left - 0.5)
	end
	function calls.getitimer(args, mem, store)
		if args[1] >= TIMERS then
			return Errno.EINVAL
		end
		show(mem, store(args[2], 2 * span), ring(args[1], nil, 0))
		return 0
	end
	function calls.setitimer(args, mem, store)
		local left, every: number = nil :: number?, 0
		if args[1] >= TIMERS then
			return Errno.EINVAL
		elseif args[2] ~= 0 then
			const times = {}
			for i = 0, 1 do
				const seconds, part = context.moment(mem, 2, span * i, span)
				if not seconds then
					return Errno.EFAULT
				elseif seconds < 0 or part >= 1e6 then
					return Errno.EINVAL
				end
				times[i] = seconds + part / 1e6
			end
			every, left = times[0], times[1]
		end
		const last, often = ring(args[1], left, every)
		if args[3] ~= 0 then
			show(mem, store(args[3], 2 * span), last, often)
		end
		return 0
	end
	function calls.mincore(args, mem, store)
		if args[1] % PAGE ~= 0 then
			return Errno.EINVAL
		elseif args[1] + args[2] > buffer.len(mem) then
			return Errno.ENOMEM
		end
		const pages = math.ceil(args[2] / PAGE)
		buffer.fill(mem, store(args[3], pages), 1, pages)
		return 0
	end
	function calls.personality(args)
		return if args[1] == 0 or args[1] == NOBODY then 0 else Errno.EINVAL
	end
	function calls.membarrier(args)
		-- MEMBARRIER_CMD_QUERY and MEMBARRIER_CMD_GLOBAL, for threads that take turns anyway.
		return if args[1] == 0 then 1 elseif args[1] == 1 then 0 else Errno.EINVAL
	end
	function calls.ioprio_get()
		return 0
	end
	function calls.unshare(args)
		return if args[1] == 0 then 0 else Errno.EPERM
	end
	calls.prctl = control(context)
	function calls.waitid(args, mem, store)
		const which, id, info, flags = args[1], args[2], args[3], args[4]
		if which > 1 or not bit32.btest(flags, EXITED) then
			return Errno.EINVAL
		end
		local how = 0
		const child = context.wait(function()
			const ended, status = options.processes.ended(options.id, if which == 1 then id else -1)
			how = status
			return if ended == 0 and not bit32.btest(flags, NO_WAIT) then nil else ended
		end)
		if child < 0 then
			return child
		elseif info ~= 0 then
			const at = store(info, 128)
			buffer.fill(mem, at, 0, 128)
			if child > 0 then
				const killed = how % 128 ~= 0
				buffer.writeu32(mem, at, CHILD)
				buffer.writeu32(mem, at + 8, if killed then 2 else 1)
				const more = at + 8 + word
				buffer.writeu32(mem, more, child)
				buffer.writeu32(mem, more + 4, USER)
				buffer.writeu32(mem, more + 8, if killed then how % 128 else how // 256)
			end
		end
		return 0
	end

	function calls.clone(args)
		const flags = args[1]
		-- One that shares memory with its maker is a thread, which only the C library starts.
		if bit32.btest(flags, SHARES) and not bit32.btest(flags, UNTIL_DONE) then
			return Errno.ENOSYS
		end
		return options.copy(args[2])
	end
	function calls.fork()
		return options.copy(0)
	end
	calls.vfork = calls.fork
	return calls
end
