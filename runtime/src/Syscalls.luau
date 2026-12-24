--!strict
local Collate = require("./Collate")
local Files = require("./Files")
local Guards = require("./Guards")
local Int32 = require("./Int32")
local Locales = require("./Locales")
local Pages = require("./Pages")
local Rights = require("./Rights")
local ScalableState = require("./ScalableState")
local Tags = require("./Tags")

--- A syscall implementation. `args` holds the six argument registers as 32-bit values; only
--- the ones the syscall takes are current, since RISC-V programs sync just those.
--- `store(addr, size)` checks that the program may write there and returns `addr`. Returns
--- whether the program keeps running, and the result to write back (nil leaves it).
export type Handler = (
	args: { number },
	mem: buffer,
	store: (addr: number, size: number) -> number
) -> (boolean, number?)

export type SyscallOptions = {
	files: Files.Files,
	onExit: (code: number) -> (),
	bridge: { [number]: Handler }?,
	store: (addr: number, size: number) -> number,
	-- Called when the program sets whether it may write to a part of its memory.
	protect: ((addr: number, size: number, write: boolean) -> ())?,
	-- What each page allows.
	rights: Rights.Rights?,
	-- Memory tags, in a program that uses them.
	tags: Tags.Tags?,
	guards: Guards.Guards?,
	-- The bytes of SVE's vectors, on AArch64, and whether the program can change them.
	lengths: ScalableState.Lengths?,
	resizes: boolean?,
	-- Where memory the program doesn't use starts, and where its stack has come down to.
	free: number?,
	stack: (() -> number)?,
	-- Seconds since the program started.
	clock: () -> number,
	-- Called after each call with its number, argument words, result and whether lasm has it.
	log: ((number: number, args: { number }, result: number?, handled: boolean) -> ())?,
}

type Abi = {
	number: number,
	args: { number },
	-- The upper word of the address `write` takes, where addresses are 64-bit and may carry a tag.
	from: number?,
	result: number,
	resultHigh: number?,
	write: number,
	exits: { number },
	brk: number,
	map: number,
	unmap: number,
	remap: number,
	protect: number,
	control: number?,
	-- prctl again, for RISC-V: the shadow stack and landing pads.
	guards: number?,
	-- map_shadow_stack.
	shadow: number?,
	-- O_DIRECTORY.
	folder: number,
	-- What each call on files does, by its number.
	files: { [number]: string },
	-- clock_gettime by its number, and the bytes of the time it writes.
	clocks: { [number]: number },
	-- cacheflush, and x86-64's arch_prctl once its generated code has done the work.
	nothing: number?,
}

-- The C library's own calls for `strcoll` and `strxfrm` in a named locale.
local COMPARE, TRANSFORM = 0xFFD, 0xFFC
local ENOENT, EBADF, ENOMEM, EFAULT, EINVAL, ERANGE = 2, 9, 12, 14, 22, 34
-- AT_REMOVEDIR and AT_EMPTY_PATH.
local REMOVE_FOLDER, EMPTY_PATH = 0x200, 0x1000
-- AT_FDCWD, AT_SYMLINK_NOFOLLOW and AT_SYMLINK_FOLLOW.
local HERE, NO_FOLLOW, FOLLOW = 0xFFFFFF9C, 0x100, 0x400
-- The owner of every file, and the group.
local USER = 1000
-- PROT_WRITE.
local WRITE = 2
-- PROT_MTE.
local TAGGED = 0x20
-- PR_SET_TAGGED_ADDR_CTRL and PR_GET_TAGGED_ADDR_CTRL.
local SET_TAGS, GET_TAGS = 55, 56
-- PR_SVE_SET_VL and PR_SVE_GET_VL, then SME's.
local SVE_SET, SVE_GET, SME_SET, SME_GET = 50, 51, 63, 64
-- The longest vector that may be asked for.
local LONGEST = 8192
-- PR_SVE_VL_INHERIT and PR_SVE_SET_VL_ONEXEC.
local INHERIT, ON_EXEC = 0x20000, 0x40000
-- CLOCK_REALTIME, CLOCK_REALTIME_COARSE and CLOCK_TAI, and the last clock there is.
local DATES, LAST_CLOCK = { [0] = true, [5] = true, [11] = true }, 11
-- MAP_SHARED or MAP_PRIVATE, and MAP_ANONYMOUS.
local KIND, ANONYMOUS = 3, 0x20

local ABIS: { [string]: Abi } = {
	riscv32 = {
		number = 17,
		args = { 10, 11, 12, 13, 14, 15 },
		result = 10,
		write = 64,
		exits = { 93 },
		brk = 214,
		map = 222,
		unmap = 215,
		remap = 216,
		protect = 226,
		guards = 167,
		shadow = 453,
		folder = 0x10000,
		files = {
			[17] = "getcwd",
			[23] = "dup",
			[24] = "dup3",
			[34] = "mkdirat",
			[35] = "unlinkat",
			[36] = "symlinkat",
			[37] = "linkat",
			[45] = "truncate",
			[46] = "ftruncate",
			[48] = "faccessat",
			[49] = "chdir",
			[50] = "fchdir",
			[52] = "fchmod",
			[53] = "fchmodat",
			[56] = "openat",
			[57] = "close",
			[61] = "getdents64",
			[62] = "llseek",
			[63] = "read",
			[78] = "readlinkat",
			[166] = "umask",
			[276] = "renameat2",
			[291] = "statx",
			[439] = "faccessat",
		},
		clocks = { [403] = 16 },
	},
	x86_64 = {
		number = 0,
		args = { 14, 12, 4, 20, 16, 18 },
		result = 0,
		resultHigh = 1,
		write = 1,
		exits = { 60, 231 },
		brk = 12,
		map = 9,
		unmap = 11,
		remap = 25,
		protect = 10,
		folder = 0x10000,
		files = {
			[0] = "read",
			[2] = "open",
			[3] = "close",
			[8] = "lseek",
			[21] = "access",
			[32] = "dup",
			[33] = "dup2",
			[76] = "truncate",
			[77] = "ftruncate",
			[79] = "getcwd",
			[80] = "chdir",
			[81] = "fchdir",
			[82] = "rename",
			[83] = "mkdir",
			[84] = "rmdir",
			[86] = "link",
			[87] = "unlink",
			[88] = "symlink",
			[89] = "readlink",
			[90] = "chmod",
			[91] = "fchmod",
			[95] = "umask",
			[217] = "getdents64",
			[257] = "openat",
			[258] = "mkdirat",
			[263] = "unlinkat",
			[264] = "renameat",
			[265] = "linkat",
			[266] = "symlinkat",
			[267] = "readlinkat",
			[268] = "fchmodat",
			[269] = "faccessat",
			[292] = "dup3",
			[316] = "renameat2",
			[332] = "statx",
			[439] = "faccessat",
		},
		clocks = { [228] = 16 },
		nothing = 0xFFE,
	},
	-- AArch64 Linux uses the generic numbers, as RISC-V does: x8 holds it, x0 to x5 the arguments.
	aarch64 = {
		number = 16,
		args = { 0, 2, 4, 6, 8, 10 },
		from = 3,
		result = 0,
		resultHigh = 1,
		write = 64,
		exits = { 93, 94 },
		brk = 214,
		map = 222,
		unmap = 215,
		remap = 216,
		protect = 226,
		control = 167,
		folder = 0x4000,
		files = {
			[17] = "getcwd",
			[23] = "dup",
			[24] = "dup3",
			[34] = "mkdirat",
			[35] = "unlinkat",
			[36] = "symlinkat",
			[37] = "linkat",
			[38] = "renameat",
			[45] = "truncate",
			[46] = "ftruncate",
			[48] = "faccessat",
			[49] = "chdir",
			[50] = "fchdir",
			[52] = "fchmod",
			[53] = "fchmodat",
			[56] = "openat",
			[57] = "close",
			[61] = "getdents64",
			[62] = "lseek",
			[63] = "read",
			[78] = "readlinkat",
			[166] = "umask",
			[276] = "renameat2",
			[291] = "statx",
			[439] = "faccessat",
		},
		clocks = { [113] = 16 },
	},
	-- A32 Linux has its own numbers, in r7, with r0 to r5 the arguments.
	arm = {
		number = 14,
		args = { 0, 2, 4, 6, 8, 10 },
		result = 0,
		write = 4,
		exits = { 1, 248 },
		brk = 45,
		map = 192,
		unmap = 91,
		remap = 163,
		protect = 125,
		folder = 0x4000,
		files = {
			[3] = "read",
			[5] = "open",
			[6] = "close",
			[9] = "link",
			[10] = "unlink",
			[12] = "chdir",
			[15] = "chmod",
			[19] = "lseek",
			[33] = "access",
			[38] = "rename",
			[39] = "mkdir",
			[40] = "rmdir",
			[41] = "dup",
			[60] = "umask",
			[63] = "dup2",
			[83] = "symlink",
			[85] = "readlink",
			[92] = "truncate",
			[93] = "ftruncate",
			[94] = "fchmod",
			[133] = "fchdir",
			[140] = "llseek",
			[183] = "getcwd",
			[217] = "getdents64",
			[322] = "openat",
			[323] = "mkdirat",
			[328] = "unlinkat",
			[329] = "renameat",
			[330] = "linkat",
			[331] = "symlinkat",
			[332] = "readlinkat",
			[333] = "fchmodat",
			[334] = "faccessat",
			[358] = "dup3",
			[382] = "renameat2",
			[397] = "statx",
			[439] = "faccessat",
		},
		clocks = { [263] = 8, [403] = 16 },
		nothing = 0xF0002,
	},
}

local Syscalls = {}

local function linux(
	arch: string,
	abi: Abi,
	regs: { [number]: number },
	options: SyscallOptions
): { [number]: Handler }
	local tags, rights = options.tags, options.rights
	local function readable(addr: number, size: number): boolean
		if rights and rights.stops(addr, size, false) then
			return false
		end
		local high = if abi.from then regs[abi.from] else 0
		if tags then
			return tags.reaches(addr, high, size)
		end
		return high == 0
	end
	local handlers: { [number]: Handler } = {
		[abi.write] = function(args, mem)
			local fd, ptr, len = args[1], args[2], args[3]
			if not readable(ptr, len) then
				return true, -EFAULT % 4294967296
			end
			return true, options.files.write(fd, mem, ptr, len) % 4294967296
		end,
	}
	for _, number in abi.exits do
		handlers[number] = function(args)
			options.onExit(Int32.signed(args[1]))
			return false, nil
		end
	end
	if abi.nothing then
		handlers[abi.nothing] = function()
			return true, 0
		end
	end
	local function right(prot: number): Rights.Right?
		return if bit32.btest(prot, WRITE) then nil elseif prot % 8 == 0 then "none" else "read"
	end
	handlers[abi.protect] = function(args, mem)
		local addr, size = args[1], math.ceil(args[2] / 4096) * 4096
		if addr % 4096 ~= 0 then
			return true, -EINVAL % 4294967296
		elseif rights and size > 0 then
			for page = addr, math.min(addr + size, buffer.len(mem)) - 1, 4096 do
				if rights.get(page) == "gone" then
					return true, -ENOMEM % 4294967296
				end
			end
			rights.set(addr, size, right(args[3]))
		end
		if options.protect then
			options.protect(args[1], args[2], bit32.btest(args[3], WRITE))
		end
		if tags then
			tags.map(args[1], args[2], bit32.btest(args[3], TAGGED), false)
		end
		return true, 0
	end
	local guards = options.guards
	local pages: Pages.Pages? = nil
	local function memory(mem: buffer): Pages.Pages
		local made = pages
			or Pages.new(mem, options.free or 0, options.stack or function()
				return buffer.len(mem)
			end, rights)
		pages = made
		return made
	end
	-- Whether argument `i` is 4 GiB or more, which is more than there is.
	local function huge(i: number): boolean
		return abi.resultHigh ~= nil and regs[abi.args[i] + 1] ~= 0
	end
	handlers[abi.brk] = function(args, mem)
		return true, memory(mem).brk(if huge(1) then 0 else args[1])
	end
	handlers[abi.map] = function(args, mem)
		local size, flags = args[2], args[4]
		if not bit32.btest(flags, KIND) then
			return true, -EINVAL % 4294967296
		elseif not bit32.btest(flags, ANONYMOUS) then
			return true, -EBADF % 4294967296
		elseif huge(2) then
			return true, -ENOMEM % 4294967296
		end
		local addr = memory(mem).map(if huge(1) then 0 else args[1], size, flags, right(args[3]))
		if guards and addr < buffer.len(mem) then
			guards.release(addr, size)
		end
		if tags and addr < buffer.len(mem) then
			tags.map(addr, size, bit32.btest(args[3], TAGGED), true)
		end
		return true, addr
	end
	handlers[abi.unmap] = function(args, mem)
		if huge(2) then
			return true, -EINVAL % 4294967296
		end
		local result = memory(mem).unmap(args[1], args[2])
		if guards and result == 0 then
			guards.release(args[1], args[2])
		end
		return true, result
	end
	handlers[abi.remap] = function(args, mem)
		if huge(3) then
			return true, -ENOMEM % 4294967296
		end
		return true, memory(mem).remap(args[1], args[2], args[3], args[4], args[5])
	end
	local files = options.files
	local function path(mem: buffer, at: number): string?
		local last = at
		if rights and rights.stops(at, 1, false) then
			return nil
		end
		while last < buffer.len(mem) do
			if buffer.readu8(mem, last) == 0 then
				return buffer.readstring(mem, at, last - at)
			end
			last += 1
		end
		return nil
	end
	local function named(mem: buffer, at: number, act: (string) -> number): number
		local name = path(mem, at)
		return if name then act(name) else -EFAULT
	end
	local orders: Collate.Collate? = nil
	local function sorted(): Collate.Collate
		local made = orders or Collate.new()
		orders = made
		return made
	end
	-- The characters of a text, of `size` bytes each, or of UTF-8 for 1.
	local function characters(mem: buffer, at: number, size: number): { number }?
		local chars = {}
		if size == 1 then
			local text = path(mem, at)
			if not text then
				return nil
			end
			local from = 1
			while from <= #text do
				local good, bad = utf8.len(text, from)
				local to = if good then #text else (bad :: number) - 1
				for _, char in utf8.codes(string.sub(text, from, to)) do
					table.insert(chars, char)
				end
				if to < #text then
					-- A byte that is no character sorts as one that no locale has.
					table.insert(chars, 0xD800 + string.byte(text, to + 1))
				end
				from = to + 2
			end
			return chars
		end
		while at + 4 <= buffer.len(mem) do
			local char = buffer.readu32(mem, at)
			if char == 0 then
				return chars
			end
			table.insert(chars, char)
			at += 4
		end
		return nil
	end
	handlers[COMPARE] = function(args, mem)
		local order = Locales.order(path(mem, args[1]) or "")
		local a = characters(mem, args[2], args[4])
		local b = characters(mem, args[3], args[4])
		if not order or not a or not b then
			return true, -EFAULT % 4294967296
		end
		return true, sorted().compare(order, a, b, args[4] ~= 1) % 4294967296
	end
	handlers[TRANSFORM] = function(args, mem, store)
		local order = Locales.order(path(mem, args[1]) or "")
		local chars = characters(mem, args[2], args[5])
		if not order or not chars then
			return true, -EFAULT % 4294967296
		end
		local to, room, size = args[3], args[4], args[5]
		local key = sorted().key(order, chars, size ~= 1)
		if room > 0 then
			local shown = math.min(#key, room - 1)
			store(to, (shown + 1) * size)
			if size == 1 then
				buffer.writestring(mem, to, key, shown)
				buffer.writeu8(mem, to + shown, 0)
			else
				for i = 1, shown do
					buffer.writeu32(mem, to + 4 * i - 4, (string.byte(key, i)))
				end
				buffer.writeu32(mem, to + 4 * shown, 0)
			end
		end
		return true, #key
	end
	type Call = (args: { number }, mem: buffer, store: (number, number) -> number) -> number
	local calls: { [string]: Call } = {}
	-- A call on a path and the `-at` form, whose first argument is the folder it starts in.
	local function pair(name: string, act: (string, { number }, number?) -> number)
		calls[name] = function(args, mem)
			return named(mem, args[1], function(text)
				return act(text, args, nil)
			end)
		end
		calls[name .. "at"] = function(args, mem)
			return named(mem, args[2], function(text)
				return act(text, { args[2], args[3], args[4] }, args[1])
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
	function calls.link(args, mem)
		return calls.linkat({ HERE, args[1], HERE, args[2], 0 }, mem, options.store)
	end
	function calls.symlinkat(args, mem)
		return named(mem, args[1], function(target)
			return named(mem, args[3], function(name)
				return files.symlink(target, name, args[2])
			end)
		end)
	end
	function calls.symlink(args, mem)
		return calls.symlinkat({ args[1], HERE, args[2] }, mem, options.store)
	end
	function calls.readlinkat(args, mem, store)
		return named(mem, args[2], function(name)
			local target = files.target(name, args[1])
			if args[4] == 0 or args[4] >= 0x80000000 then
				return -EINVAL
			elseif type(target) == "number" then
				return target
			end
			local text = string.sub(target, 1, args[4])
			buffer.writestring(mem, store(args[3], #text), text)
			return #text
		end)
	end
	function calls.readlink(args, mem, store)
		return calls.readlinkat({ HERE, args[1], args[2], args[3] }, mem, store)
	end
	function calls.renameat(args, mem)
		return calls.renameat2({ args[1], args[2], args[3], args[4], 0 }, mem, options.store)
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
		return if args[1] == args[2] then -EINVAL else files.copy(args[1], args[2])
	end
	function calls.read(args, mem, store)
		local size = args[3]
		return files.read(args[1], mem, if size > 0 then store(args[2], size) else 0, size)
	end
	-- A signed argument that is a whole register wide.
	local function long(args: { number }, i: number): number
		local high = if abi.resultHigh then regs[abi.args[i] + 1] else nil
		return if high then Int32.signed(high) * 4294967296 + args[i] else Int32.signed(args[i])
	end
	function calls.lseek(args)
		return files.seek(args[1], long(args, 2), args[3])
	end
	function calls.llseek(args, mem, store)
		local offset = Int32.signed(args[2]) * 4294967296 + args[3]
		local result = files.seek(args[1], offset, args[5])
		if result < 0 then
			return result
		end
		local at = store(args[4], 8)
		buffer.writeu32(mem, at, result)
		buffer.writeu32(mem, at + 4, 0)
		return 0
	end
	-- RISC-V has only the call with a length of two words.
	local function length(args: { number }): number
		return if arch == "riscv32"
			then Int32.signed(args[3]) * 4294967296 + args[2]
			else long(args, 2)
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
			return -ENOENT
		elseif #name + 1 > args[2] then
			return -ERANGE
		end
		local at = store(args[1], #name + 1)
		buffer.writestring(mem, at, name .. "\0")
		return #name + 1
	end
	function calls.getdents64(args, mem, store)
		return files.list(args[1], mem, store(args[2], args[3]), args[3])
	end
	function calls.statx(args, mem, store)
		local name = path(mem, args[2])
		if not name then
			return -EFAULT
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
		for time = 64, 112, 16 do
			buffer.writeu32(mem, at + time, math.floor(status.changed))
			buffer.writeu32(mem, at + time + 8, math.floor(status.changed % 1 * 1e9))
		end
		return 0
	end
	for number, name in abi.files do
		local act = calls[name]
		handlers[number] = function(args, mem, store)
			return true, act(args, mem, store) % 4294967296
		end
	end
	local began = os.time()
	for number, size in abi.clocks do
		handlers[number] = function(args, mem, store)
			local which = args[1]
			if which > LAST_CLOCK then
				return true, -EINVAL % 4294967296
			end
			local now = options.clock()
			local seconds = math.floor(now)
			local at, half = store(args[2], size), size // 2
			buffer.fill(mem, at, 0, size)
			buffer.writeu32(mem, at, seconds + if DATES[which] then began else 0)
			buffer.writeu32(mem, at + half, math.floor((now - seconds) * 1e9))
			return true, 0
		end
	end
	if abi.shadow and guards then
		handlers[abi.shadow] = function(args, mem)
			if args[1] % 4096 ~= 0 or args[2] == 0 then
				return true, -EINVAL % 4294967296
			end
			local result = guards.map(args[2], args[3], function(size)
				return memory(mem).map(args[1], size, 0)
			end)
			return true, result % 4294967296
		end
	end
	if abi.guards and guards then
		handlers[abi.guards] = function(args, _, store)
			return true, guards.control(args, store) % 4294967296
		end
	end
	if abi.control then
		local inherits = { [SVE_GET] = 0, [SME_GET] = 0 }
		local lengths = options.lengths or ScalableState.lengths(regs, 16)
		local function now(get: number): number
			local size = if get == SVE_GET then lengths.normal else lengths.streaming
			return size + inherits[get]
		end
		local function lengthen(get: number, flags: number, high: number): number
			local old = now(get) - inherits[get]
			local asked = flags % 65536
			local unknown = bit32.band(flags - asked, bit32.bnot(INHERIT + ON_EXEC)) ~= 0
			if high ~= 0 or unknown or asked == 0 or asked > LONGEST or asked % 16 ~= 0 then
				return -EINVAL % 4294967296
			end
			-- The processor has the powers of two up to the longest.
			local size = math.min(2 ^ math.floor(math.log(asked, 2)), lengths.longest)
			local later = bit32.btest(flags, ON_EXEC)
			if size ~= old and not later then
				if not options.resizes then
					local text =
						"lasm: prctl asks for %d-bit vectors, but the program was built with"
					error(string.format(text .. " --vector-bits %d", size * 8, old * 8), 0)
				end
				lengths.set(get == SME_GET, size)
			end
			inherits[get] = bit32.band(flags, INHERIT)
			return size + inherits[get]
		end
		handlers[abi.control] = function(args: { number }): (boolean, number?)
			local option = args[1]
			if option == SVE_GET or option == SME_GET then
				return true, now(option)
			elseif option == SVE_SET or option == SME_SET then
				local get = if option == SVE_SET then SVE_GET else SME_GET
				return true, lengthen(get, args[2], regs[abi.args[2] + 1])
			elseif tags and option == SET_TAGS then
				tags.control(args[2])
				return true, 0
			elseif tags and option == GET_TAGS then
				return true, tags.control()
			end
			return true, -EINVAL % 4294967296
		end
	end
	return handlers
end

function Syscalls.dispatcher(
	arch: string,
	regs: { [number]: number },
	mem: buffer,
	options: SyscallOptions
): () -> boolean
	local abi = ABIS[arch]
	assert(abi, `lasm: unsupported arch {arch}`)
	local handlers = linux(arch, abi, regs, options)
	local bridge = options.bridge or {}
	local args = table.create(6, 0)
	local log = options.log
	return function()
		local number = regs[abi.number]
		if abi.resultHigh and regs[abi.number + 1] ~= 0 then
			error(`lasm: unknown syscall {number + regs[abi.number + 1] * 4294967296}`, 0)
		end
		local handler: Handler? = handlers[number] or bridge[number]
		for i, slot in abi.args do
			args[i] = regs[slot]
		end
		if not handler then
			if log then
				log(number, args, nil, false)
			end
			error(`lasm: unknown syscall {number}`, 0)
		end
		local keepGoing, result = handler(args, mem, options.store)
		if log then
			log(number, args, result, true)
		end
		if result then
			regs[abi.result] = result
			if abi.resultHigh then
				regs[abi.resultHigh] = if result >= 0x80000000 then 0xFFFFFFFF else 0
			end
		end
		return keepGoing
	end
end

return Syscalls
