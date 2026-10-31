--!strict
local Memory = {}

function Memory.new(size: number, dataBase: number, data: string, bssSize: number): buffer
	local programSize = #data + bssSize
	if dataBase + programSize > size then
		error(`lasm: program data ({programSize} bytes) does not fit in {size} bytes of memory`, 2)
	end
	local mem = buffer.create(size)
	buffer.writestring(mem, dataBase, data)
	return mem
end

function Memory.arguments(
	mem: buffer,
	free: number,
	args: { string },
	pointer: number
): (number, number, number)
	local argv = (free + 15) // 16 * 16
	-- An empty environment follows the null that ends `argv`.
	local envp = argv + (#args + 1) * pointer
	local at = envp + pointer
	local last = at
	for _, text in args do
		last += #text + 1
	end
	if last > buffer.len(mem) then
		error(`lasm: the arguments do not fit in {buffer.len(mem)} bytes of memory`, 2)
	end
	for i, text in args do
		buffer.writeu32(mem, argv + (i - 1) * pointer, at)
		buffer.writestring(mem, at, text)
		at += #text + 1
	end
	return argv, envp, last
end

return Memory
