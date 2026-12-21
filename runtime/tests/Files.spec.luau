--!strict
const expect = require("./expect")
const Files = require("@lasm/system/Files")

const CREATE, EXCLUSIVE, TRUNCATE, APPEND = 0x40, 0x80, 0x200, 0x400

const function made(files: { [string]: string }?, input: { string }?): (Files.Files, buffer)
	local at = 0
	return Files.new({
		stdout = function()
		end,
		stdin = function()
			at += 1
			return (input or {})[at]
		end,
		files = files,
	}), buffer.create(64)
end

return {
	timeZonesAreThereToRead = function()
		const files = made({ ["usr/share/zoneinfo/Mars/Olympus"] = "mine" })
		const mem = buffer.create(4096)
		local fd = files.open("/usr/share/zoneinfo/Asia/Tokyo", 0)
		const size = files.read(fd, mem, 0, buffer.len(mem)) :: number
		expect.eq(buffer.readstring(mem, 0, 5), "TZif2")
		expect.eq(string.sub(buffer.readstring(mem, 0, size), -7), "\nJST-9\n")
		expect.eq(files.open("/usr/share/zoneinfo/Asia/Tokyo", 1), -13)
		fd = files.open("/usr/share/zoneinfo/Mars/Olympus", 0)
		expect.eq(files.read(fd, mem, 0, 16), 4)
		local count = 0
		for path in files.contents() do
			expect.eq(path, "usr/share/zoneinfo/Mars/Olympus")
			count += 1
		end
		expect.eq(count, 1)
	end,
	["random devices give bytes that differ"] = function()
		for _, path in { "/dev/random", "/dev/urandom" } do
			const files, mem = made()
			const fd = files.open(path, 0)
			expect.eq(files.read(fd, mem, 0, 64), 64)
			const first = buffer.readstring(mem, 0, 64)
			files.read(fd, mem, 0, 64)
			expect.eq(buffer.readstring(mem, 0, 64) == first, false)
			expect.eq(files.write(files.open(path, 1), mem, 0, 8), 8)
		end
	end,
	["file 2 goes to stderr, and to stdout without it"] = function()
		for _, apart in { true, false } do
			const said: { string } = {}
			const files = Files.new({
				stdout = function(text)
					table.insert(said, `out {text}`)
				end,
				stderr = if apart then
						function(text)
							table.insert(said, `err {text}`)
						end
					else
						nil,
			})
			const mem = buffer.fromstring("ab")
			files.write(1, mem, 0, 1)
			files.write(2, mem, 1, 1)
			files.write(files.open("/dev/stderr", 1), mem, 0, 1)
			const other = if apart then "err" else "out"
			expect.eq(table.concat(said, "|"), `out a|{other} b|{other} a`)
		end
	end,
	["ready tells what a descriptor can do"] = function()
		const files, mem = made({ a = "x" })
		const READ, WRITE, BROKEN, HUNG_UP, INVALID = 1, 4, 8, 16, 32
		expect.eq(files.ready(0, READ + WRITE), READ)
		expect.eq(files.ready(1, READ + WRITE), WRITE)
		expect.eq(files.ready(9, READ), INVALID)
		expect.eq(files.ready(files.open("/a", 0), READ + WRITE), READ + WRITE)
		const from, to = files.pipe(false, false)
		expect.eq(files.ready(from, READ), 0)
		expect.eq(files.ready(to, WRITE), WRITE)
		files.write(to, mem, 0, 8)
		expect.eq(files.ready(from, READ), READ)
		files.close(to)
		expect.eq(files.ready(from, READ), READ + HUNG_UP)
		const second, last = files.pipe(false, false)
		files.close(second)
		expect.eq(files.ready(last, WRITE), WRITE + BROKEN)
	end,
	["a file is read from where the last read ended"] = function()
		const files, mem = made({ ["data/a.txt"] = "hello" })
		const fd = files.open("/data/./a.txt", 0)
		expect.eq(fd, 3)
		expect.eq(files.read(fd, mem, 0, 3), 3)
		expect.eq(files.read(fd, mem, 3, 60), 2)
		expect.eq(buffer.readstring(mem, 0, 5), "hello")
		expect.eq(files.read(fd, mem, 0, 60), 0)
		expect.eq(files.write(fd, mem, 0, 1), -9)
		expect.eq(files.close(fd), 0)
		expect.eq(files.close(fd), -9)
	end,

	["open's flags decide what happens to a file"] = function()
		const files, mem = made({ a = "12345" })
		buffer.writestring(mem, 0, "xyz")
		expect.eq(files.open("b", 1), -2)
		expect.eq(files.open("a", 1 + CREATE + EXCLUSIVE), -17)
		const fd = files.open("a", 1 + APPEND)
		expect.eq(files.write(fd, mem, 0, 2), 2)
		expect.eq(files.contents().a, "12345xy")
		expect.eq(files.open("a", 1 + TRUNCATE), 4)
		expect.eq(files.contents().a, "")
		expect.eq(files.open("b", 2 + CREATE), 5)
		expect.eq(files.contents().b, "")
	end,

	["writing past the end leaves zeros between"] = function()
		const files, mem = made()
		buffer.writestring(mem, 0, "ab")
		const fd = files.open("a", 2 + CREATE)
		expect.eq(files.seek(fd, 3, 0), 3)
		expect.eq(files.write(fd, mem, 0, 2), 2)
		expect.eq(files.contents().a, "\0\0\0ab")
		expect.eq(files.seek(fd, -1, 2), 4)
		expect.eq(files.seek(fd, -5, 1), -22)
		expect.eq(files.seek(0, 0, 0), -29)
	end,

	["a removed file can be used until it is closed"] = function()
		const files, mem = made({ a = "text", b = "old" })
		const fd = files.open("a", 0)
		expect.eq(files.rename("a", "b"), 0)
		expect.eq(files.contents().b, "text")
		expect.eq(files.remove("b"), 0)
		expect.eq(files.remove("b"), -2)
		expect.eq(files.read(fd, mem, 0, 9), 4)
		expect.eq(next(files.contents()), nil)
	end,

	["input comes in pieces and ends once"] = function()
		const files, mem = made(nil, { "one\n", "two" })
		expect.eq(files.read(0, mem, 0, 2), 2)
		expect.eq(files.read(0, mem, 0, 64), 2)
		expect.eq(files.read(0, mem, 0, 64), 3)
		expect.eq(files.read(0, mem, 0, 64), 0)
		expect.eq(files.read(0, mem, 0, 64), 0)
	end,

	["the host's files come with their folders"] = function()
		const files, mem = made({ ["/data/sub/a.txt"] = "1", ["b.txt"] = "2" })
		expect.eq(files.enter("data"), 0)
		expect.eq(files.current(), "/data")
		const fd = files.open("../data/sub/a.txt", 0)
		expect.eq(files.read(fd, mem, 0, 9), 1)
		expect.eq(files.open("sub/b", 0x41), 4)
		expect.eq(files.open("other/b", 0x41), -2)
		expect.eq(files.contents()["data/sub/b"], "")
		expect.eq(files.contents()["b.txt"], "2")
	end,

	["a list of entries goes on where the last one ended"] = function()
		const files, mem = made({ ["d/one"] = "", ["d/two"] = "" })
		const fd = files.open("d", 0)
		expect.eq(files.list(fd, mem, 0, 8), -22)
		expect.eq(files.list(fd, mem, 0, 56), 48)
		expect.eq(files.list(fd, mem, 0, 56), 48)
		expect.eq(buffer.readstring(mem, 19, 4), "one\0")
		expect.eq(buffer.readstring(mem, 43, 4), "two\0")
		expect.eq(files.list(fd, mem, 0, 56), 0)
	end,

	["a file that shrinks and grows has zeros at its end"] = function()
		const files = made({ a = "12345" })
		expect.eq(files.resize("a", 2), 0)
		expect.eq(files.resize("a", 4), 0)
		expect.eq(files.contents().a, "12\0\0")
	end,
	["a time given to a file stays until its text changes"] = function()
		const files, mem = made({ a = "text" })
		const time = { seconds = 1700000000, nanoseconds = 123456789 }
		expect.eq(files.stamp("/a", nil, time), 0)
		files.permit("/a", 0x180)
		local _, status: any = files.status("/a")
		expect.eq(status.written.nanoseconds, 123456789)
		expect.eq(status.read.seconds, 0)
		files.write(files.open("/a", 1), mem, 0, 1)
		_, status = files.status("/a")
		expect.eq(status.written.seconds, 0)
		expect.eq(files.stamp("/b", time, time), -2)
	end,
	["space counts a file with two names once"] = function()
		const files = made({ a = string.rep("x", 5000) })
		const _, before: any = files.space("/")
		files.link("/a", "/b")
		const _, after: any = files.space("/b")
		expect.eq(after.files, before.files)
		expect.eq(after.bytes, before.bytes)
		expect.eq((files.space("/none")), -2)
	end,
	["a pipe ends when nobody can write to it"] = function()
		const files, mem = made()
		const from, to = files.pipe(false)
		expect.eq(files.read(from, mem, 0, 4), nil)
		buffer.writestring(mem, 0, "hello")
		expect.eq(files.write(to, mem, 0, 5), 5)
		const child = files.fork({
			stdout = function()
			end
		})
		files.close(to)
		expect.eq(child.read(from, mem, 0, 3), 3)
		expect.eq(files.read(from, mem, 0, 9), 2)
		expect.eq(buffer.readstring(mem, 0, 2), "lo")
		expect.eq(files.read(from, mem, 0, 9), nil)
		expect.eq(files.seek(from, 0, 0), -29)
		child.leave()
		expect.eq(files.read(from, mem, 0, 9), 0)
	end,
	["a full pipe takes nothing until it is read"] = function()
		const files = made()
		const mem = buffer.create(100000)
		const from, to = files.pipe(false)
		expect.eq(files.write(to, mem, 0, 100000), 65536)
		expect.eq(files.write(to, mem, 0, 1), nil)
		files.read(from, mem, 0, 10)
		expect.eq(files.write(to, mem, 0, 11), nil)
		expect.eq(files.write(to, mem, 0, 10), 10)
		files.close(from)
		expect.eq(files.write(to, mem, 0, 1), -32)
	end,
}
