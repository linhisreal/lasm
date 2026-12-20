--!strict

-- Plain output gets the text as it is.
export type Tint = (code: string, text: string) -> string

local DumpText = {}

DumpText.RED = "\27[31m"
DumpText.BOLD_RED = "\27[1;31m"
DumpText.YELLOW = "\27[33m"
DumpText.DIM = "\27[2m"
DumpText.BOLD = "\27[1m"
DumpText.RESET = "\27[0m"
DumpText.GREEN = "\27[32m"
DumpText.BLUE = "\27[34m"
DumpText.CYAN = "\27[36m"

function DumpText.hex(n: number): string
	return string.format("0x%08x", n)
end

function DumpText.width(text: string): number
	-- Text that isn't valid UTF-8 counts in bytes.
	return utf8.len(text) or #text
end

function DumpText.pad(text: string, size: number): string
	return text .. string.rep(" ", size - DumpText.width(text))
end

local function widest(rows: { { string } }, column: number): number
	local most = 0
	for _, row in rows do
		if column < #row then
			most = math.max(most, DumpText.width(row[column]))
		end
	end
	return most
end

function DumpText.columns(
	rows: { { string } },
	first: number,
	gap: number,
	tints: { [number]: (string) -> string }?
): { string }
	local out = {}
	for _, row in rows do
		local line = "  "
		for c, cell in row do
			local space = if c == 1 then first else gap
			local tinted = if tints and tints[c] and cell ~= "" then tints[c](cell) else cell
			line ..= if c == #row
				then tinted
				else tinted .. string.rep(" ", widest(rows, c) + space - DumpText.width(cell))
		end
		table.insert(out, (string.gsub(line, "%s+$", "")))
	end
	return out
end

function DumpText.thousands(n: number): string
	local text = tostring(math.floor(n))
	local out = string.reverse((string.gsub(string.reverse(text), "(%d%d%d)", "%1,")))
	return (string.gsub(out, "^,", ""))
end

function DumpText.bytes(n: number): string
	if n == 1 then
		return "1 byte"
	elseif n < 1024 then
		return `{n} bytes`
	elseif n < 1048576 then
		return `{n // 1024} KiB`
	end
	return `{n // 1048576} MiB`
end

function DumpText.plain(lo: number, hi: number?): string
	if (hi or 0) == 0 then
		return if lo < 1000000 then tostring(lo) else string.format("0x%x", lo)
	end
	return string.format("0x%x%08x", hi :: number, lo)
end

return DumpText
