--!strict
export function new(size: number, dataBase: number, data: string, bssSize: number): buffer
	const programSize = #data + bssSize
	if dataBase + programSize > size then
		error(`lasm: program data ({programSize} bytes) does not fit in {size} bytes of memory`, 2)
	end
	const mem = buffer.create(size)
	buffer.writestring(mem, dataBase, data)
	return mem
end

export function arguments(
	mem: buffer,
	free: number,
	args: { string },
	variables: { string },
	pointer: number
): (number, number, number)
	const argv = (free + 15) // 16 * 16
	-- The environment follows the null that ends `argv`.
	const envp = argv + (#args + 1) * pointer
	local at = envp + (#variables + 1) * pointer
	local last = at
	for _, list in { args, variables } do
		for _, text in list do
			last += #text + 1
		end
	end
	if last > buffer.len(mem) then
		error(`lasm: the arguments do not fit in {buffer.len(mem)} bytes of memory`, 2)
	end
	const function put(first: number, list: { string })
		for i, text in list do
			buffer.writeu32(mem, first + (i - 1) * pointer, at)
			buffer.writestring(mem, at, text)
			at += #text + 1
		end
	end
	put(argv, args)
	put(envp, variables)
	return argv, envp, last
end
