--!strict
-- What each page of memory allows, once a program gives some back or limits them with `mprotect`
-- or `mmap`.
local PAGE = 4096

--- `gone` was given back, `none` allows nothing and `read` no writes.
export type Right = "gone" | "none" | "read"
export type Rights = {
	-- nil allows everything again.
	set: (addr: number, size: number, right: Right?) -> (),
	get: (addr: number) -> Right?,
	-- What stops an access, and the first address it does so at.
	stops: (addr: number, size: number, store: boolean) -> (Right?, number),
}

local Rights = {}

--- `limited(addr)` is told the lowest address that doesn't allow everything, nil for none. The
--- pages of `fixed`, which has its own rules, stay as they are.
function Rights.new(
	memorySize: number,
	fixed: { base: number, size: number }?,
	limited: (addr: number?) -> ()
): Rights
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
