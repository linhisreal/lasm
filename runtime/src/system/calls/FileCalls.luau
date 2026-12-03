--!strict
local CallContext = require("./CallContext")
local Errno = require("../Errno")
local Files = require("../Files")
local Int32 = require("../../math/Int32")

type Call = CallContext.Call

local TWO_32 = 4294967296
-- AT_REMOVEDIR and AT_EMPTY_PATH.
local REMOVE_FOLDER, EMPTY_PATH = 0x200, 0x1000
-- AT_FDCWD, AT_SYMLINK_NOFOLLOW and AT_SYMLINK_FOLLOW.
local HERE, NO_FOLLOW, FOLLOW = 0xFFFFFF9C, 0x100, 0x400
local USER = 1000
-- O_NONBLOCK.
local QUICK = 0x800
-- UTIME_NOW and UTIME_OMIT.
local NOW, OMIT = 0x3FFFFFFF, 0x3FFFFFFE
-- What `statfs` tells: a tmpfs of 1 GiB.
local TMPFS, BLOCK, BLOCKS = 0x1021994, 4096, 262144

local FileCalls = {}

local function writeStatus(mem: buffer, at: number, status: Files.Status)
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

local function writeSpace(mem: buffer, at: number, space: Files.Space, word: number)
	local free = math.max(0, BLOCKS - space.bytes / BLOCK)
	-- struct statfs64 with 32-bit words, and struct statfs with 64-bit ones.
	buffer.fill(mem, at, 0, if word == 8 then 120 else 84)
	buffer.writeu32(mem, at, TMPFS)
	buffer.writeu32(mem, at + word, BLOCK)
	for i, count in { BLOCKS, free, free, BLOCKS, BLOCKS - space.files } do
		buffer.writeu32(mem, at + 2 * word + 8 * i - 8, count)
	end
	-- The size of a name and of a block follow the volume's number.
	local rest = at + 2 * word + 48
	buffer.writeu32(mem, rest, 255)
	buffer.writeu32(mem, rest + word, BLOCK)
end

local function byName(context: CallContext.Context): { [string]: Call }
	local abi, files = context.abi, context.options.files
	local processes, threads = context.options.processes, context.options.threads
	local named, text = context.named, context.text
	local calls: { [string]: Call } = {}

	local function long(args: { number }, i: number): number
		local high = context.high(i)
		return if high then Int32.signed(high) * TWO_32 + args[i] else Int32.signed(args[i])
	end

	local function length(args: { number }): number
		return if abi.longLengths then Int32.signed(args[3]) * TWO_32 + args[2] else long(args, 2)
	end

	local function pair(name: string, act: (string, { number }, number?) -> number)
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
		local flags, folder = args[2], abi.folder
		local still = bit32.btest(flags, 2 * folder)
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
			local target = files.target(name, args[1])
			if args[4] == 0 or args[4] >= 0x80000000 then
				return Errno.EINVAL
			elseif type(target) == "number" then
				return target
			end
			local part = string.sub(target, 1, args[4])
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
		return if args[1] == args[2] then Errno.EINVAL else files.copy(args[1], args[2])
	end

	function calls.read(args, mem, store)
		local size = args[3]
		local at = if size > 0 then store(args[2], size) else 0
		return files.read(args[1], mem, at, size)
			or processes.wait(threads, function()
				return files.read(args[1], mem, at, size)
			end)
	end

	function calls.pipe2(args, mem, store)
		local at = store(args[1], 8)
		local from, to = files.pipe(bit32.btest(args[2], QUICK))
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
		local offset = Int32.signed(args[2]) * TWO_32 + args[3]
		local result = files.seek(args[1], offset, args[5])
		if result < 0 then
			return result
		end
		local at = store(args[4], 8)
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
		local name = files.current()
		if not name then
			return Errno.ENOENT
		elseif #name + 1 > args[2] then
			return Errno.ERANGE
		end
		local at = store(args[1], #name + 1)
		buffer.writestring(mem, at, name .. "\0")
		return #name + 1
	end

	function calls.getdents64(args, mem, store)
		return files.list(args[1], mem, store(args[2], args[3]), args[3])
	end

	function calls.statx(args, mem, store)
		local name = text(mem, args[2])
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
		local at = store(args[5], 256)
		writeStatus(mem, at, status)
		return 0
	end

	local function stamp(size: number): Call
		return function(args, mem)
			local name = if args[2] == 0 then "" else text(mem, args[2])
			if not name then
				return Errno.EFAULT
			end
			local times: { any } = { "now", "now" }
			if args[3] ~= 0 then
				for i = 1, 2 do
					local seconds, nanoseconds = context.moment(mem, 3, (i - 1) * size, size)
					if not seconds then
						return Errno.EFAULT
					elseif nanoseconds > NOW or nanoseconds < OMIT and nanoseconds >= 1e9 then
						return Errno.EINVAL
					end
					times[i] = if nanoseconds == NOW
						then "now"
						elseif nanoseconds == OMIT then nil
						else { seconds = seconds, nanoseconds = nanoseconds }
				end
			end
			if args[2] == 0 or name == "" and bit32.btest(args[4], EMPTY_PATH) then
				return files.stamp(args[1], times[1], times[2])
			end
			local still = bit32.btest(args[4], NO_FOLLOW)
			return files.stamp(name, times[1], times[2], args[1], still)
		end
	end
	calls.utimensat, calls.utimensat32 = stamp(16), stamp(8)

	-- 32-bit programs pass the size of the structure before its address.
	local word = if abi.resultHigh then 8 else 4
	local function tell(file: string | number, args: { number }, mem: buffer, store: any): number
		local bad, space = files.space(file)
		if not space then
			return bad
		end
		local size = if word == 8 then 120 else 84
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

function FileCalls.new(context: CallContext.Context): CallContext.Calls
	local calls = byName(context)
	local numbered = {}
	for number, name in context.abi.files do
		numbered[number] = calls[name]
	end
	return numbered
end

return FileCalls
