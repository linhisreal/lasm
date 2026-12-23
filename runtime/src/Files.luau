--!strict
-- The files a program opens. They live in memory, by path; the host gives the first ones and gets
-- them all back.
local EBADF, EEXIST, ENOENT, EINVAL, EMFILE, EFBIG = 9, 17, 2, 22, 24, 27
local WRITES, READS_TOO = 1, 2
local CREATE, EXCLUSIVE, TRUNCATE, APPEND = 0x40, 0x80, 0x200, 0x400
local MOST_OPEN = 1024
local LARGEST = 0x4000000

type File = { data: buffer, size: number }
type Open = { file: File, at: number, reads: boolean, writes: boolean, appends: boolean }

export type Options = {
	stdout: (text: string) -> (),
	-- The next piece of the input, or nil or "" at its end.
	stdin: (() -> string?)?,
	files: { [string]: string }?,
}

--- Each call returns its result or a negative error number.
export type Files = {
	open: (path: string, flags: number) -> number,
	close: (fd: number) -> number,
	read: (fd: number, mem: buffer, at: number, size: number) -> number,
	write: (fd: number, mem: buffer, at: number, size: number) -> number,
	seek: (fd: number, offset: number, whence: number) -> number,
	remove: (path: string) -> number,
	rename: (from: string, to: string) -> number,
	contents: () -> { [string]: string },
}

local Files = {}

-- There are no folders: a path is a name, with its empty and `.` parts left out.
local function named(path: string): string
	local parts = {}
	for part in string.gmatch(path, "[^/]+") do
		if part ~= "." then
			table.insert(parts, part)
		end
	end
	return table.concat(parts, "/")
end

function Files.new(options: Options): Files
	local files: { [string]: File } = {}
	for path, text in options.files or {} do
		files[named(path)] = { data = buffer.fromstring(text), size = #text }
	end
	local opened: { [number]: Open | "in" | "out" } = { [0] = "in", [1] = "out", [2] = "out" }
	local typed, taken, ended = "", 0, false
	local self = {} :: Files

	local function resize(file: File, size: number)
		if size > buffer.len(file.data) then
			local grown = buffer.create(math.max(size, 2 * buffer.len(file.data), 64))
			buffer.copy(grown, 0, file.data, 0, file.size)
			file.data = grown
		end
	end

	function self.open(path, flags)
		local name, way = named(path), flags % 4
		local file = files[name]
		if name == "" or way == 3 then
			return if path == "" then -ENOENT else -EINVAL
		elseif file and bit32.btest(flags, CREATE) and bit32.btest(flags, EXCLUSIVE) then
			return -EEXIST
		elseif not file and not bit32.btest(flags, CREATE) then
			return -ENOENT
		end
		local fd = 0
		while opened[fd] do
			fd += 1
		end
		if fd >= MOST_OPEN then
			return -EMFILE
		end
		if not file then
			file = { data = buffer.create(0), size = 0 }
			files[name] = file
		elseif bit32.btest(flags, TRUNCATE) then
			file.data, file.size = buffer.create(0), 0
		end
		opened[fd] = {
			file = file,
			at = 0,
			reads = way ~= WRITES,
			writes = way == WRITES or way == READS_TOO,
			appends = bit32.btest(flags, APPEND),
		}
		return fd
	end

	function self.close(fd)
		if not opened[fd] then
			return -EBADF
		end
		opened[fd] = nil
		return 0
	end

	function self.read(fd, mem, at, size)
		local open = opened[fd]
		if open == "in" then
			if taken == #typed and not ended and size > 0 then
				typed, taken = if options.stdin then options.stdin() or "" else "", 0
				ended = typed == ""
			end
			local some = math.min(size, #typed - taken)
			if some > 0 then
				buffer.writestring(mem, at, string.sub(typed, taken + 1, taken + some))
				taken += some
			end
			return some
		elseif not open or open == "out" or not open.reads then
			return -EBADF
		end
		local some = math.clamp(open.file.size - open.at, 0, size)
		if some > 0 then
			buffer.copy(mem, at, open.file.data, open.at, some)
			open.at += some
		end
		return some
	end

	function self.write(fd, mem, at, size)
		local open = opened[fd]
		if open == "out" then
			options.stdout(buffer.readstring(mem, at, size))
			return size
		elseif not open or open == "in" or not open.writes then
			return -EBADF
		end
		local file = open.file
		local from = if open.appends then file.size else open.at
		if from + size > LARGEST then
			return -EFBIG
		elseif size > 0 then
			resize(file, from + size)
			buffer.copy(file.data, from, mem, at, size)
			file.size = math.max(file.size, from + size)
			open.at = from + size
		end
		return size
	end

	function self.seek(fd, offset, whence)
		local open = opened[fd]
		if not open then
			return -EBADF
		elseif open == "in" or open == "out" then
			-- ESPIPE, as for a pipe.
			return -29
		end
		local from = if whence == 0
			then 0
			elseif whence == 1 then open.at
			elseif whence == 2 then open.file.size
			else -math.huge
		if from + offset < 0 or from + offset > 0x7FFFFFFF then
			return -EINVAL
		end
		open.at = from + offset
		return open.at
	end

	function self.remove(path)
		local name = named(path)
		if not files[name] then
			return -ENOENT
		end
		files[name] = nil
		return 0
	end

	function self.rename(from, to)
		local file = files[named(from)]
		if not file or named(to) == "" then
			return -ENOENT
		end
		files[named(from)] = nil
		files[named(to)] = file
		return 0
	end

	function self.contents()
		local all = {}
		for name, file in files do
			all[name] = buffer.readstring(file.data, 0, file.size)
		end
		return all
	end

	return self
end

return Files
