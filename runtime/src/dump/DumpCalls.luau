--!strict
const DumpProgram = require("./DumpProgram")
const DumpText = require("./DumpText")
const Int32 = require("@lasm/math/Int32")
const Errno = require("@lasm/system/Errno")
const LinuxNumbers = require("@lasm/system/calls/LinuxNumbers")

type Program = DumpProgram.Program

const TWO_32 = 4294967296
-- What `int 0x80` has above the number of its call.
const OLDER = 0x80

-- What the later forms of a call are described as.
const SAME = {
	mmap2 = "mmap",
	llseek = "lseek",
	_llseek = "lseek",
	truncate64 = "truncate",
	ftruncate64 = "ftruncate",
	fcntl64 = "fcntl",
	clock_gettime64 = "clock_gettime",
}

const BRIDGE: { [number]: string } = {
	[0xFFE] = "arch_prctl",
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
		arch = "i386"
		number -= OLDER * TWO_32
	end
	const name = BRIDGE[number] or LinuxNumbers.names(arch)[number]
	return if name then SAME[name] or name else nil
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
