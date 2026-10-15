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

return Memory
