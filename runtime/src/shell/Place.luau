--!strict
const Errno = require("@lasm/system/Errno")
const Files = require("@lasm/system/Files")

-- A process that runs Luau instead of a compiled program.
export type Place = {
	files: Files.Files,
	id: number,
	parent: number,
	args: { string },
	variables: { string },
	-- The signals it and its children ignore.
	ignored: { [number]: boolean },
	-- The signals that do nothing but get into `arrived`.
	caught: { [number]: boolean },
	arrived: { [number]: boolean },
	turn: () -> (),
	-- Runs what may suspend the caller, such as `require`, where the engine allows that.
	outside: (act: () -> ...any) -> ...any,
	-- Seconds since 1970.
	time: () -> number,
	sleep: (seconds: number) -> (),
	-- The bytes there were, or an error, and the text.
	read: (fd: number, size: number?) -> (number, string),
	write: (fd: number, text: string) -> number,
	-- Both give what the system calls do.
	fork: (body: (at: Place) -> number) -> number,
	-- `stops` makes a caught signal end the wait.
	wait: (which: number, quick: boolean?, stops: boolean?) -> (number, number),
	kill: (id: number, signal: number) -> number,
	-- Comes back only with an error.
	execute: (path: string, args: { string }, variables: { string }) -> number,
	exit: (code: number) -> (),
}
export type Tool = (at: Place) -> number

const TEXTS = {
	[Errno.EPERM] = "Operation not permitted",
	[Errno.ENOENT] = "No such file or directory",
	[Errno.E2BIG] = "Argument list too long",
	[Errno.ENOEXEC] = "Exec format error",
	[Errno.EBADF] = "Bad file descriptor",
	[Errno.EACCES] = "Permission denied",
	[Errno.EBUSY] = "Device or resource busy",
	[Errno.EEXIST] = "File exists",
	[Errno.ENOTDIR] = "Not a directory",
	[Errno.EISDIR] = "Is a directory",
	[Errno.EINVAL] = "Invalid argument",
	[Errno.EMFILE] = "Too many open files",
	[Errno.EFBIG] = "File too large",
	[Errno.ENOSPC] = "No space left on device",
	[Errno.EPIPE] = "Broken pipe",
	[Errno.ENOTEMPTY] = "Directory not empty",
	[Errno.ELOOP] = "Too many levels of symbolic links",
}

export function reason(code: number): string
	return TEXTS[code] or `Error {-code}`
end

export function names(files: Files.Files, folder: string): { string } | number
	-- The names in a folder, in order, or an error.
	const fd = files.open(folder, 0, nil, nil, true)
	if fd < 0 then
		return fd
	end
	const all: { string } = {}
	const mem = buffer.create(4096)
	while true do
		const size = files.list(fd, mem, 0, 4096)
		if size <= 0 then
			break
		end
		local at = 0
		while at < size do
			const length = buffer.readu16(mem, at + 16)
			const text = buffer.readstring(mem, at + 19, length - 19)
			const name = string.match(text, "^[^%z]*") :: string
			if name ~= "." and name ~= ".." then
				table.insert(all, name)
			end
			at += length
		end
	end
	files.close(fd)
	return all
end
