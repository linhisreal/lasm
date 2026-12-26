--!strict
const CallContext = require("./CallContext")
const FileCalls = require("./FileCalls")
const Int32 = require("@lasm/math/Int32")
const Arrivals = require("@lasm/run/Arrivals")
const Processes = require("@lasm/run/Processes")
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
const LAST_SIGNAL, KILL, STOP = 64, 9, 19
const STOPS = { [19] = true, [20] = true, [21] = true, [22] = true }
const DEFAULT, IGNORE = 0, 1
-- CLONE_VM and CLONE_VFORK.
const SHARES, UNTIL_DONE = 0x100, 0x4000
-- What a program that a signal ends leaves with, but for the signal.
const SIGNALLED = 0x4C530000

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

const function byName(context: CallContext.Context): { [string]: Call }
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
	calls.none = always(Errno.ENOSYS)
	for _, name in { "sync", "mlock", "munlock", "set_robust_list", "fadvise64", "setpgid" } do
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
	const function read(fd: number, into: buffer, at: number, size: number): number
		return files.read(fd, into, at, size) or context.wait(function()
			return files.read(fd, into, at, size)
		end)
	end
	function calls.readv(args, mem, store)
		const all, size = FileCalls.parts(context, mem, args[2], args[3])
		if not all then
			return size
		end
		const joined = buffer.create(size)
		const some = read(args[1], joined, 0, size)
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
		return read(args[1], mem, if size > 0 then store(args[2], size) else 0, size)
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
	function calls.clock_getres(args, mem, store)
		if args[1] > 11 then
			return Errno.EINVAL
		elseif args[2] ~= 0 then
			const at = store(args[2], span)
			buffer.fill(mem, at, 0, span)
			buffer.writeu32(mem, at + half, 1000)
		end
		return 0
	end
	function calls.times(args, mem, store)
		const spent = clock() * 100 // 1
		if args[1] ~= 0 then
			const at = store(args[1], 4 * word)
			buffer.fill(mem, at, 0, 4 * word)
			long(mem, at, spent)
		end
		return spent
	end
	function calls.getrusage(args, mem, store)
		const at = store(args[2], abi.usage)
		buffer.fill(mem, at, 0, abi.usage)
		if args[1] == 0 then
			when(mem, at, clock())
		end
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

	const function ring(left: number?, every: number): (number, number)
		-- Gives what the timer before had left, and how often it goes off.
		const before, now = threads.bell(), clock()
		if left then
			options.ring(if left > 0 then now + left else 0, every)
		end
		if not before then
			return 0, 0
		end
		return math.max(before.at - now, 1e-6), before.every
	end
	const function show(mem: buffer, at: number, left: number, every: number)
		when(mem, at, every)
		when(mem, at + span, left)
	end
	function calls.alarm(args)
		const left = ring(args[1], 0)
		return math.ceil(left - 0.5)
	end
	function calls.getitimer(args, mem, store)
		if args[1] ~= 0 then
			return Errno.EINVAL
		end
		show(mem, store(args[2], 2 * span), ring(nil, 0))
		return 0
	end
	function calls.setitimer(args, mem, store)
		local left, every: number = nil :: number?, 0
		if args[1] ~= 0 then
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
		const last, often = ring(left, every)
		if args[3] ~= 0 then
			show(mem, store(args[3], 2 * span), last, often)
		end
		return 0
	end
	function calls.pause()
		const function after(did: number): number?
			return if did > Arrivals.KEPT then Errno.EINTR else nil
		end
		return context.wait(function()
			return nil
		end, after)
	end

	function calls.rt_sigaction(args, mem, store)
		const signal, new, old = args[1], args[2], args[3]
		if
			signal == 0
			or signal > LAST_SIGNAL
			or new ~= 0
			and (signal == KILL or signal == STOP)
		then
			return Errno.EINVAL
		end
		-- RISC-V has no place for the function a handler returns to.
		const masks = if abi.machine == "riscv32" then 2 * word else 3 * word
		const actions, ignored = options.arrivals.actions, options.arrivals.ignored
		if new + masks + 8 > buffer.len(mem) then
			return Errno.EFAULT
		end
		const entry = if new ~= 0 then buffer.readu32(mem, new) else 0
		const flags = if new ~= 0 then buffer.readu32(mem, new + word) else 0
		const mask = { 0, 0 }
		if new ~= 0 then
			mask[1], mask[2] =
				buffer.readu32(mem, new + masks),
				buffer.readu32(mem, new + masks + 4)
		end
		if old ~= 0 then
			const before = actions[signal]
			const at = store(old, masks + 8)
			buffer.fill(mem, at, 0, masks + 8)
			buffer.writeu32(mem, at, if ignored[signal] then IGNORE else 0)
			if before then
				buffer.writeu32(mem, at, before.entry)
				buffer.writeu32(mem, at + word, before.flags)
				buffer.writeu32(mem, at + masks, before.mask[1])
				buffer.writeu32(mem, at + masks + 4, before.mask[2])
			end
		end
		if new ~= 0 then
			ignored[signal] = entry == IGNORE or nil
			actions[signal] = if entry == IGNORE or entry == DEFAULT then
					nil
				else
					{ entry = entry, flags = flags, mask = mask }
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

export function new(context: CallContext.Context): CallContext.Calls
	const calls = byName(context)
	const numbered = {}
	for number, name in context.abi.others do
		numbered[number] = calls[name]
	end
	return numbered
end

export function ending(context: CallContext.Context): { [number]: CallContext.Handler }
	const options, arrivals = context.options, context.options.arrivals
	const calls: { [string]: CallContext.Handler } = {}

	const function strike(signal: number): (boolean, number?)
		if STOPS[signal] then
			return true, Errno.EPERM
		elseif arrivals.take(signal, options.id) then
			-- Its handler runs before the call returns.
			options.arrive(function()
				return 0
			end)
			return true, 0
		elseif Processes.IGNORED[signal] then
			return true, 0
		end
		options.onExit(SIGNALLED + signal)
		return false, nil
	end

	const function send(who: number, signal: number): (boolean, number?)
		if signal > LAST_SIGNAL then
			return true, Errno.EINVAL
		elseif who == options.id or who == 0 and options.processes.alone() then
			if signal == 0 then
				return true, 0
			end
			return strike(signal)
		end
		return true, options.processes.kill(Int32.signed(who), signal)
	end
	function calls.kill(args)
		return send(args[1], args[2])
	end
	function calls.tkill(args)
		return send(args[1], args[2])
	end
	function calls.tgkill(args)
		return send(args[1], args[3])
	end
	function calls.rt_sigreturn()
		return false, nil
	end

	function calls.rt_sigprocmask(args, mem, store)
		const how, new, old, mask = args[1], args[2], args[3], arrivals.mask
		if math.max(new, old) + 8 > buffer.len(mem) then
			return true, Errno.EFAULT
		end
		const before = { mask[1] or 0, mask[2] or 0 }
		if new ~= 0 then
			if how > 2 then
				return true, Errno.EINVAL
			end
			for i, last in before do
				const given = buffer.readu32(mem, new + 4 * i - 4)
				mask[i] = if how == 0 then
						bit32.bor(last, given)
					elseif how == 1 then
						bit32.band(last, bit32.bnot(given))
					else
						given
			end
		end
		if old ~= 0 then
			const at = store(old, 8)
			buffer.writeu32(mem, at, before[1])
			buffer.writeu32(mem, at + 4, before[2])
		end
		options.arrive(function()
			return 0
		end)
		const signal = arrivals.due()
		if signal and not Processes.IGNORED[signal] then
			return strike(signal)
		end
		return true, 0
	end

	const numbered = {}
	for number, name in context.abi.others do
		numbered[number] = calls[name]
	end
	return numbered
end
