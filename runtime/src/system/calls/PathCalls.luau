--!strict
const CallContext = require("./CallContext")
const FileCalls = require("./FileCalls")
const Int32 = require("@lasm/math/Int32")
const Errno = require("@lasm/system/Errno")
const FileTree = require("@lasm/system/FileTree")

type Call = CallContext.Call

const TWO_32 = 4294967296
const SAME = 0xFFFFFFFF
const USER = 1000
-- AT_SYMLINK_NOFOLLOW and AT_EMPTY_PATH.
const NO_FOLLOW, EMPTY_PATH = 0x100, 0x1000
-- O_CREAT with O_EXCL and O_WRONLY.
const FRESH = 0xC1
const PLAIN = 8
-- FALLOC_FL_KEEP_SIZE, FALLOC_FL_PUNCH_HOLE and FALLOC_FL_ZERO_RANGE.
const KEEP, HOLE, ZERO = 1, 2, 0x10
-- CLOSE_RANGE_CLOEXEC, and `fcntl`'s F_GETFL and F_SETFD.
const ONLY_MARK, GET_FLAGS, MARK = 4, 3, 2
const MOST_OPEN = 1024
-- struct open_how.
const HOW = 24

export function new(context: CallContext.Context): { [string]: Call }
	const abi, files, named = context.abi, context.options.files, context.named
	const word = if abi.resultHigh then 8 else 4
	const calls: { [string]: Call } = {}

	const function long(args: { number }, i: number): (number, number)
		-- A 64-bit argument and which comes next: 32-bit ARM starts a pair at an even register.
		if word == 8 then
			return Int32.signed(context.high(i) or 0) * TWO_32 + args[i], i + 1
		end
		i += if abi.status == "arm" and i % 2 == 0 then 1 else 0
		return Int32.signed(args[i + 1] or 0) * TWO_32 + args[i], i + 2
	end

	const function stamped(
		size: number,
		unit: number,
		act: (args: { number }) -> (number, number, number?)
	)
		return function(args: { number }, mem: buffer): number
			const path, times, from = act(args)
			return named(mem, path, function(name)
				if times == 0 then
					return files.stamp(name, "now", "now", from)
				elseif times + 2 * size > buffer.len(mem) then
					return Errno.EFAULT
				end
				const all: { FileTree.Moment } = {}
				for i = 0, 1 do
					const at = times + size * i
					const part = if unit == 0 then 0 else buffer.readi32(mem, at + size // 2)
					if part < 0 or part >= 1000000 then
						return Errno.EINVAL
					end
					const high = if size == 16 or size == 8 and unit == 0 and word == 8 then
							buffer.readi32(mem, at + 4)
						else
							0
					const seconds = if high == 0 and word == 4 and size // 2 == 4 then
							buffer.readi32(mem, at)
						else
							high * TWO_32 + buffer.readu32(mem, at)
					table.insert(all, { seconds = seconds, nanoseconds = part * 1000 })
				end
				return files.stamp(name, all[1], all[2], from)
			end)
		end
	end
	calls.utime = stamped(word, 0, function(args)
		return args[1], args[2], nil
	end)
	calls.utimes = stamped(abi.span, 1, function(args)
		return args[1], args[2], nil
	end)
	calls.futimesat = stamped(abi.span, 1, function(args)
		return args[2], args[3], args[1]
	end)

	const function make(mem: buffer, path: number, mode: number, from: number?): number
		return named(mem, path, function(name)
			const kind = mode // 0x1000 % 16
			if kind ~= 0 and kind ~= PLAIN then
				-- What Linux says where a file system has no such files.
				return Errno.EPERM
			end
			const fd = files.open(name, FRESH, mode % 0x1000, from)
			return if fd < 0 then fd else files.close(fd)
		end)
	end
	function calls.mknod(args, mem)
		return make(mem, args[1], args[2], nil)
	end
	function calls.mknodat(args, mem)
		return make(mem, args[2], args[3], args[1])
	end

	function calls.fchownat(args, mem)
		return named(mem, args[2], function(path)
			const flags = args[5]
			const same = path == "" and bit32.btest(flags, EMPTY_PATH)
			const bad = if same then
					math.min(files.control(args[1], GET_FLAGS, 0), 0)
				else
					(files.status(path, args[1], bit32.btest(flags, NO_FOLLOW)))
			for i = 3, 4 do
				if bad == 0 and args[i] ~= USER and args[i] ~= SAME then
					return Errno.EPERM
				end
			end
			return bad
		end)
	end
	function calls.fchmodat2(args, mem)
		return named(mem, args[2], function(path)
			if bit32.btest(args[4], NO_FOLLOW) then
				const bad, status = files.status(path, args[1], true)
				if status and status.mode // 0x1000 == 10 then
					return Errno.EOPNOTSUPP
				elseif bad ~= 0 then
					return bad
				end
			end
			return files.permit(path, args[3], args[1])
		end)
	end
	function calls.openat2(args, mem)
		const at = args[3]
		if args[4] < HOW then
			return Errno.EINVAL
		elseif at + HOW > buffer.len(mem) then
			return Errno.EFAULT
		end
		const flags, mode = buffer.readu32(mem, at), buffer.readu32(mem, at + 8)
		const folder = bit32.btest(flags, abi.folder)
		return named(mem, args[2], function(path)
			return files.open(
				path,
				flags,
				mode,
				args[1],
				folder,
				bit32.btest(flags, 2 * abi.folder)
			)
		end)
	end
	function calls.close_range(args)
		if args[2] < args[1] or bit32.band(args[3], bit32.bnot(ONLY_MARK + 2)) ~= 0 then
			return Errno.EINVAL
		end
		for fd = args[1], math.min(args[2], MOST_OPEN - 1) do
			if args[3] >= ONLY_MARK then
				files.control(fd, MARK, 1)
			else
				files.close(fd)
			end
		end
		return 0
	end

	function calls.getdents(args, mem, store)
		-- The older form has the kind of a file in the last byte.
		const room = args[3]
		const some = buffer.create(room)
		const size = files.list(args[1], some, 0, room)
		if size <= 0 then
			return size
		end
		const to = store(args[2], size)
		local from, at = 0, to
		while from < size do
			const length, kind = buffer.readu16(some, from + 16), buffer.readu8(some, from + 18)
			const text = buffer.readstring(some, from + 19, length - 19)
			const name = string.match(text, "^[^%z]*") or ""
			const shorter = math.ceil((2 * word + 2 + #name + 2) / word) * word
			buffer.fill(mem, at, 0, shorter)
			buffer.writeu32(mem, at, buffer.readu32(some, from))
			buffer.writeu32(mem, at + word, buffer.readu32(some, from + 8))
			buffer.writeu16(mem, at + 2 * word, shorter)
			buffer.writestring(mem, at + 2 * word + 2, name)
			buffer.writeu8(mem, at + shorter - 1, kind)
			from += length
			at += shorter
		end
		return at - to
	end

	const function known(act: (args: { number }, mem: buffer) -> number, result: number): Call
		return function(args, mem)
			const bad = act(args, mem)
			return if bad < 0 then bad else result
		end
	end
	const function open(args: { number }): number
		return files.control(args[1], GET_FLAGS, 0)
	end
	const function there(still: boolean): (args: { number }, mem: buffer) -> number
		return function(args, mem)
			return named(mem, args[1], function(path)
				return (files.status(path, nil, still))
			end)
		end
	end
	const looks: { [string]: (args: { number }, mem: buffer) -> number } = {
		[""] = there(false),
		l = there(true),
		f = open
	}
	for prefix, act in looks do
		-- No file has attributes of its own, nor can have any.
		calls[`{prefix}setxattr`] = known(act, Errno.EOPNOTSUPP)
		calls[`{prefix}getxattr`] = known(act, Errno.EOPNOTSUPP)
		calls[`{prefix}removexattr`] = known(act, Errno.EOPNOTSUPP)
		calls[`{prefix}listxattr`] = known(act, 0)
	end
	for _, name in { "readahead", "sync_file_range" } do
		calls[name] = known(open, 0)
	end

	function calls.fallocate(args, mem)
		const mode = args[2]
		const offset, next = long(args, 3)
		const size = long(args, next)
		const flags = files.control(args[1], GET_FLAGS, 0)
		if flags < 0 or flags % 4 == 0 then
			return Errno.EBADF
		elseif offset < 0 or size <= 0 then
			return Errno.EINVAL
		end
		const bad, status = files.status(args[1])
		if bad ~= 0 or not status or status.mode // 0x1000 ~= PLAIN then
			return if bad ~= 0 then bad else Errno.ESPIPE
		elseif bit32.band(mode, bit32.bnot(KEEP + HOLE + ZERO)) ~= 0 then
			return Errno.EOPNOTSUPP
		elseif bit32.btest(mode, HOLE) and not bit32.btest(mode, KEEP) then
			return Errno.EOPNOTSUPP
		end
		if bit32.btest(mode, HOLE + ZERO) then
			const count = math.clamp(status.size - offset, 0, size)
			const before = files.seek(args[1], 0, 1)
			files.seek(args[1], offset, 0)
			files.write(args[1], buffer.create(count), 0, count)
			files.seek(args[1], before, 0)
		end
		if not bit32.btest(mode, KEEP) and offset + size > status.size then
			return files.resize(args[1], offset + size)
		end
		return 0
	end

	const function vectors(writes: boolean, flagged: boolean): Call
		return function(args, mem, store)
			const all, size = FileCalls.parts(context, mem, args[2], args[3])
			if not all then
				return size
			end
			-- The offset is in two halves, of which 64-bit programs use the first.
			const offset = if word == 8 then
					Int32.signed(context.high(4) or 0) * TWO_32 + args[4]
				else
					Int32.signed(args[5]) * TWO_32 + args[4]
			const before = files.seek(args[1], 0, 1)
			const own = flagged and offset == -1
			if not own then
				if offset < 0 then
					return Errno.EINVAL
				elseif before < 0 then
					return before
				end
				files.seek(args[1], offset, 0)
			end
			local done
			if writes then
				const text = FileCalls.joined(mem, all, size)
				done = FileCalls.write(context, args[1], text, 0, size)
			else
				const text = buffer.create(size)
				done = FileCalls.read(context, args[1], text, 0, size)
				FileCalls.spread(text, done, all, mem, store)
			end
			if not own then
				files.seek(args[1], before, 0)
			end
			return done
		end
	end
	calls.preadv, calls.pwritev = vectors(false, false), vectors(true, false)
	calls.preadv2, calls.pwritev2 = vectors(false, true), vectors(true, true)
	return calls
end
