--!strict
export type Tint = (code: string, text: string) -> string

export const RED = "\27[31m"
export const BOLD_RED = "\27[1;31m"
export const YELLOW = "\27[33m"
export const DIM = "\27[2m"
export const BOLD = "\27[1m"
export const RESET = "\27[0m"
export const GREEN = "\27[32m"
export const BLUE = "\27[34m"
export const CYAN = "\27[36m"

export function hex(n: number): string
	return string.format("0x%08x", n)
end

export function width(text: string): number
	-- Text that isn't valid UTF-8 counts in bytes.
	return utf8.len(text) or #text
end

export function pad(text: string, size: number): string
	return text .. string.rep(" ", size - width(text))
end

const function widest(rows: { { string } }, column: number): number
	local most = 0
	for _, row in rows do
		if column < #row then
			most = math.max(most, width(row[column]))
		end
	end
	return most
end

export function columns(
	rows: { { string } },
	first: number,
	gap: number,
	tints: { [number]: (string) -> string }?
): { string }
	const out = {}
	for _, row in rows do
		local line = "  "
		for c, cell in row do
			const space = if c == 1 then first else gap
			const tinted = if tints and tints[c] and cell ~= "" then tints[c](cell) else cell
			line ..= if c == #row then
					tinted
				else
					tinted .. string.rep(" ", widest(rows, c) + space - width(cell))
		end
		table.insert(out, (string.gsub(line, "%s+$", "")))
	end
	return out
end

export function thousands(n: number): string
	const text = tostring(math.floor(n))
	const out = string.reverse((string.gsub(string.reverse(text), "(%d%d%d)", "%1,")))
	return (string.gsub(out, "^,", ""))
end

export function bytes(n: number): string
	if n == 1 then
		return "1 byte"
	elseif n < 1024 then
		return `{n} bytes`
	elseif n < 1048576 then
		return `{n // 1024} KiB`
	end
	return `{n // 1048576} MiB`
end

export function plain(lo: number, hi: number?): string
	if (hi or 0) == 0 then
		return if lo < 1000000 then tostring(lo) else string.format("0x%x", lo)
	end
	return string.format("0x%x%08x", hi :: number, lo)
end
