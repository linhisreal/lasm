--!strict
local PAGE = 4096

-- `gone` was given back, `none` allows nothing and `read` no writes.
export type Right = "gone" | "none" | "read"
export type Rights = {
	-- nil allows everything again.
	set: (addr: number, size: number, right: Right?) -> (),
	get: (addr: number) -> Right?,
	stops: (addr: number, size: number, store: boolean) -> (Right?, number),
}

local Rights = {}

function Rights.new(
	memorySize: number,
	fixed: { base: number, size: number }?,
	limited: (addr: number?) -> ()
): Rights
	-- The pages of `fixed` have their own rules and stay as they are.
	local pages: { [number]: Right } = {}
	local first = if fixed then fixed.base // PAGE else 1
	local last = if fixed then (fixed.base + fixed.size - 1) // PAGE else 0

	return {
		set = function(addr, size, right)
			for page = addr // PAGE, (math.min(addr + size, memorySize) - 1) // PAGE do
				if page < first or page > last then
					pages[page] = right
				end
			end
			local lowest: number? = nil
			for page in pages do
				lowest = math.min(lowest or page, page)
			end
			limited(if lowest then lowest * PAGE else nil)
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
	}
end

return Rights
