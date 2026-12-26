--!strict
const DumpProgram = require("./DumpProgram")
const DumpText = require("./DumpText")
const Int32 = require("@lasm/math/Int32")
const Errno = require("@lasm/system/Errno")
const LinuxNumbers = require("@lasm/system/calls/LinuxNumbers")
const SyscallAbis = require("@lasm/system/calls/SyscallAbis")

type Program = DumpProgram.Program

const TWO_32 = 4294967296
-- What `int 0x80` has above the number of its call.
const OLDER = 0x80

const CALLS: { [string]: { [number]: string } } = {
	x86_64 = {
		[0] = "read",
		[1] = "write",
		[2] = "open",
		[3] = "close",
		[8] = "lseek",
		[9] = "mmap",
		[10] = "mprotect",
		[11] = "munmap",
		[12] = "brk",
		[21] = "access",
		[25] = "mremap",
		[32] = "dup",
		[33] = "dup2",
		[60] = "exit",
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
		[228] = "clock_gettime",
		[231] = "exit_group",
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
		[439] = "faccessat2",
		[0xFFE] = "arch_prctl",
	},
	riscv32 = {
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
		[64] = "write",
		[78] = "readlinkat",
		[93] = "exit",
		[94] = "exit_group",
		[113] = "clock_gettime",
		[166] = "umask",
		[167] = "prctl",
		[214] = "brk",
		[215] = "munmap",
		[216] = "mremap",
		[222] = "mmap",
		[226] = "mprotect",
		[276] = "renameat2",
		[291] = "statx",
		[403] = "clock_gettime",
		[439] = "faccessat2",
		[453] = "map_shadow_stack",
	},
}

CALLS.aarch64 = CALLS.riscv32
CALLS.arm = {
	[1] = "exit",
	[3] = "read",
	[4] = "write",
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
	[45] = "brk",
	[60] = "umask",
	[63] = "dup2",
	[83] = "symlink",
	[85] = "readlink",
	[91] = "munmap",
	[92] = "truncate",
	[93] = "ftruncate",
	[94] = "fchmod",
	[125] = "mprotect",
	[133] = "fchdir",
	[140] = "_llseek",
	[163] = "mremap",
	[183] = "getcwd",
	[192] = "mmap",
	[217] = "getdents64",
	[248] = "exit_group",
	[263] = "clock_gettime",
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
	[439] = "faccessat2",
}

const MISSING: { [string]: { [number]: string } } = {
	x86_64 = {
		[40] = "sendfile",
		[213] = "epoll_create",
		[283] = "timerfd_create",
		[284] = "eventfd",
		[290] = "eventfd2",
		[291] = "epoll_create1",
		[319] = "memfd_create",
	},
	riscv32 = {
		[19] = "eventfd2",
		[20] = "epoll_create1",
		[71] = "sendfile",
		[85] = "timerfd_create",
		[279] = "memfd_create",
	},
	arm = {
		[187] = "sendfile",
		[250] = "epoll_create",
		[350] = "timerfd_create",
		[351] = "eventfd",
		[356] = "eventfd2",
		[357] = "epoll_create1",
		[385] = "memfd_create",
	},
}
MISSING.aarch64 = MISSING.riscv32

const BRIDGE: { [number]: string } = {
	[0xFFB] = "sigaction",
	[0xFFC] = "strxfrm",
	[0xFFD] = "strcoll",
	[0x1000] = "wait",
	[0x1001] = "find",
	[0x1002] = "getnum",
	[0x1003] = "setnum",
	[0x1004] = "setvec3",
}

const ERRNO: { [number]: string } = {}
for name, number in Errno :: { [string]: number } do
	ERRNO[-number] = name
end

const ESCAPES = { ["\\"] = "\\\\", ['"'] = '\\"', ["\n"] = "\\n", ["\t"] = "\\t", ["\r"] = "\\r" }

const PATHS = {
	open = true,
	unlink = true,
	readlink = true,
	access = true,
	chdir = true,
	chmod = true,
	mkdir = true,
	rmdir = true,
	truncate = true,
}

const PATHS_AT = {
	openat = true,
	unlinkat = true,
	readlinkat = true,
	faccessat = true,
	faccessat2 = true,
	fchmodat = true,
	mkdirat = true,
	statx = true,
}

const FIELDS = { getnum = true, setnum = true, setvec3 = true }

const STREAMS = {
	lseek = true,
	_llseek = true,
	close = true,
	dup = true,
	fchdir = true,
	fchmod = true,
	ftruncate = true,
	getdents64 = true,
	fstat = true,
	fsync = true,
	fdatasync = true,
	bind = true,
	connect = true,
	listen = true,
	accept = true,
	accept4 = true,
	getsockname = true,
	getpeername = true,
	shutdown = true,
	setsockopt = true,
	getsockopt = true,
	sendmsg = true,
	recvmsg = true,
}

const function quoted(mem: buffer, ptr: number, len: number?): string?
	const limit = len or 25
	const ok, raw = pcall(buffer.readstring, mem, ptr, math.min(limit, 25))
	if not ok then
		return nil
	end
	local text = raw :: string
	if not len then
		text = string.match(text, "^[^%z]*") :: string
	end
	const cut = #text > 24 or (len ~= nil and len > 24)
	text = string.sub(text, 1, 24)
	text = string.gsub(text, '[%c\\"]', function(c: string): string
		return ESCAPES[c] or string.format("\\x%02x", string.byte(c))
	end)
	return `"{text}{if cut then "…" else ""}"`
end

const function stream(fd: number): string
	if fd == 0 then
		return "stdin"
	elseif fd == 1 then
		return "stdout"
	elseif fd == 2 then
		return "stderr"
	end
	return `file {fd}`
end

const function f64(mem: buffer, ptr: number): string
	const ok, value = pcall(buffer.readf64, mem, ptr)
	return if ok then tostring(value) else "?"
end

const function describe(name: string, args: { number }, mem: buffer): string
	const a1, a2, a3, a4 = args[1] or 0, args[2] or 0, args[3] or 0, args[4] or 0
	if name == "write" or name == "send" or name == "sendto" or name == "pwrite64" then
		return `{quoted(mem, a2, a3) or DumpText.hex(a2)} to {stream(a1)}`
	elseif name == "read" or name == "recv" or name == "recvfrom" or name == "pread64" then
		return `from {stream(a1)} into {DumpText.hex(a2)}, up to {DumpText.thousands(a3)} bytes`
	elseif PATHS[name] then
		return quoted(mem, a1) or DumpText.hex(a1)
	elseif PATHS_AT[name] then
		return quoted(mem, a2) or DumpText.hex(a2)
	elseif name == "rename" or name == "link" or name == "symlink" then
		return `{quoted(mem, a1) or DumpText.hex(a1)} to {quoted(mem, a2) or DumpText.hex(a2)}`
	elseif name == "renameat" or name == "renameat2" or name == "linkat" then
		return `{quoted(mem, a2) or DumpText.hex(a2)} to {quoted(mem, a4) or DumpText.hex(a4)}`
	elseif name == "symlinkat" then
		return `{quoted(mem, a1) or DumpText.hex(a1)} to {quoted(mem, a3) or DumpText.hex(a3)}`
	elseif STREAMS[name] then
		return stream(a1)
	elseif name == "dup2" or name == "dup3" then
		return `{stream(a1)} to {stream(a2)}`
	elseif name == "getcwd" then
		return `into {DumpText.hex(a1)}, up to {DumpText.thousands(a2)} bytes`
	elseif name == "umask" then
		return string.format("0%o", a1)
	elseif name == "exit" or name == "exit_group" then
		return `with code {Int32.signed(a1)}`
	elseif name == "brk" then
		return if a1 == 0 then "asks where the heap ends" else `to {DumpText.hex(a1)}`
	elseif name == "mmap" or name == "map_shadow_stack" then
		return DumpText.bytes(a2)
	elseif name == "munmap" or name == "mprotect" then
		return `{DumpText.bytes(a2)} at {DumpText.hex(a1)}`
	elseif name == "mremap" then
		return `{DumpText.bytes(a2)} at {DumpText.hex(a1)} to {DumpText.bytes(a3)}`
	elseif name == "arch_prctl" then
		return ""
	elseif name == "prctl" then
		return `option {a1}`
	elseif name == "clock_gettime" then
		return `clock {a1} into {DumpText.hex(a2)}`
	elseif name == "wait" then
		return `{DumpText.thousands(a1)} ms`
	elseif name == "find" then
		return quoted(mem, a1, a2) or DumpText.hex(a1)
	elseif not FIELDS[name] then
		return `{a1}, {a2}, {a3}`
	end
	const field = quoted(mem, a2, a3) or DumpText.hex(a2)
	if name == "getnum" then
		return `{field} of handle {a1}`
	elseif name == "setnum" then
		return `{field} of handle {a1} to {f64(mem, a4)}`
	end
	return `{field} of handle {a1} to ({f64(mem, a4)}, {f64(mem, a4 + 8)}, {f64(mem, a4 + 16)})`
end

const function outcome(name: string, result: number): string
	if result >= TWO_32 - 4095 then
		const errno = TWO_32 - result
		return `error {ERRNO[errno] or errno}`
	elseif name == "write" or name == "read" then
		return if result == 0 and name == "read" then
				"0 bytes, end of file"
			else
				DumpText.bytes(result)
	elseif name == "accept" or name == "accept4" then
		return `file {result}`
	elseif name == "open" or name == "openat" or name == "dup" or name == "socket" then
		return `file {result}`
	elseif name == "find" then
		return if result == 0 then "not found" else `handle {result}`
	elseif name == "brk" or name == "mmap" or name == "mremap" or name == "map_shadow_stack" then
		return DumpText.hex(result)
	end
	return tostring(Int32.signed(result))
end

const function named(arch: string, number: number): string?
	if number >= TWO_32 then
		number -= OLDER * TWO_32
		return SyscallAbis.i386.others[number] or CALLS.arm[number]
	end
	const name = LinuxNumbers[arch][number]
	return CALLS[arch][number] or BRIDGE[number] or if name == "none" then nil else name
end

export function missing(arch: string, number: number): string?
	return MISSING[arch][number]
end

export function line(
	program: Program,
	block: number,
	pos: number?,
	number: number,
	args: { number },
	result: number?,
	handled: boolean,
	mem: buffer
): string
	const debug = program.debug
	local place = ""
	if debug then
		const at = pos and debug.source and debug.source[pos]
		const range = debug.lines[block]
		place = if at and at > 0 then
				`line {at}`
			elseif at == 0 or not range or range[1] == 0 then
				"prelude"
			elseif range[1] == range[2] then
				`line {range[1]}`
			else
				`lines {range[1]}–{range[2]}`
	end
	const known = named(program.arch, number)
	const name = if handled and known then known else "syscall"
	local text, arrow
	if not handled or not known then
		text = `{number % TWO_32}({args[1] or 0}, {args[2] or 0}, {args[3] or 0})`
		arrow = if handled and result then tostring(Int32.signed(result)) else "not supported"
	else
		text = describe(name, args, mem)
		arrow = if result then outcome(name, result) else nil
	end
	local out = DumpText.pad(place, math.max(12, DumpText.width(place) + 1))
		.. DumpText.pad(name, math.max(7, #name + 1))
	if arrow then
		out ..= DumpText.pad(text, math.max(40, DumpText.width(text) + 1)) .. `→ {arrow}`
	else
		out ..= text
	end
	return out
end
