--!strict
local PAGE = 4096

-- `gone` was given back, `none` allows nothing and `read` no writes.
export type Right = "gone" | "none" | "read"
export type Rights = {
	set: (addr: number, size: number, right: Right?) -> (),
	get: (addr: number) -> Right?,
	stops: (addr: number, size: number, store: boolean) -> (Right?, number),
	-- What a new process starts with: each page's right, and whether constants have none of their own.
	state: () -> ({ [number]: Right }, boolean),
	adopt: (pages: { [number]: Right }, freed: boolean) -> (),
}

local Rights = {}

function Rights.new(
	memorySize: number,
	fixed: { base: number, size: number }?,
	constants: { base: number, size: number, free: () -> () }?,
	limited: (addr: number?) -> ()
): Rights
	-- The pages of `fixed` have their own rules and stay as they are.
	local pages: { [number]: Right } = {}
	local kept: { [number]: boolean } = {}
	if fixed then
		for page = fixed.base // PAGE, (fixed.base + fixed.size - 1) // PAGE do
			kept[page] = true
		end
	end

	local freed = false
	local function limit()
		local lowest: number? = nil
		for page in pages do
			lowest = math.min(lowest or page, page)
		end
		limited(if lowest then lowest * PAGE else nil)
	end

	return {
		set = function(addr, size, right)
			local own = constants
			if own and not freed and addr < own.base + own.size and right ~= "read" then
				-- From here the program says which of its constants can be written.
				freed = true
				for page = own.base // PAGE, (own.base + own.size) // PAGE - 1 do
					pages[page] = pages[page] or "read"
				end
				own.free()
			end
			for page = addr // PAGE, (math.min(addr + size, memorySize) - 1) // PAGE do
				if not kept[page] then
					pages[page] = right
				end
			end
			limit()
		end,
		get = function(addr)
			return pages[addr // PAGE]
		end,
		stops = function(addr, size, store)
			for page = addr // PAGE, (addr + size - 1) // PAGE do
				local right = pages[page]
				if right and (store or right ~= "read") then
					return right, math.max(addr, page * PAGE)
				end
			end
			return nil, addr
		end,
		state = function()
			return pages, freed
		end,
		adopt = function(given, open)
			pages, freed = table.clone(given), open
			if open and constants then
				constants.free()
			end
			limit()
		end,
	}
end

return Rights
