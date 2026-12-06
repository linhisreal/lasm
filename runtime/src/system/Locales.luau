--!strict
type Category = { file: string, code: number, items: number, charset: number, kinds: string }

const CATEGORIES: { Category } = {
	{ file = "LC_NUMERIC", code = 1, items = 6, charset = 5, kinds = "ttt" },
	{ file = "LC_MONETARY", code = 4, items = 46, charset = 45, kinds = "tttttttbbbbbbbbtbbbbbb" },
	{ file = "LC_MESSAGES", code = 5, items = 5, charset = 4, kinds = "tttt" },
	{ file = "LC_PAPER", code = 7, items = 3, charset = 2, kinds = "ww" },
	{ file = "LC_NAME", code = 8, items = 7, charset = 6, kinds = "tttttt" },
	{ file = "LC_ADDRESS", code = 9, items = 13, charset = 12, kinds = "ttttttwttttt" },
	{ file = "LC_TELEPHONE", code = 10, items = 5, charset = 4, kinds = "tttt" },
	{ file = "LC_MEASUREMENT", code = 11, items = 2, charset = 1, kinds = "b" },
	{ file = "LC_CTYPE", code = 0, items = 51, charset = 14, kinds = "" },
	{ file = "LC_TIME", code = 2, items = 159, charset = 110, kinds = "" },
}
const EMPTY: { Category } = {
	{ file = "LC_COLLATE", code = 3, items = 19, charset = 18, kinds = "" },
	{ file = "LC_IDENTIFICATION", code = 12, items = 16, charset = 15, kinds = "" },
}
const MAGIC: { [number]: number } = { [0] = 0x20090720, [3] = 0x20051017 }

const function times(index: number): { [number]: string }
	-- The texts are as tools/locales/build.py keeps them.
	const texts = string.split(require("./data/LocaleTimes")[index], "<")
	const items = {}
	for i = 0, 49 do
		items[i] = texts[i + 1] .. "\0"
	end
	for i = 0, 3 do
		items[103 + i] = string.char(tonumber(texts[51 + i]) :: number)
	end
	const _, eras = string.gsub(texts[45], "[^>]+", "")
	items[50] = string.pack("<I4", eras)
	items[108] = texts[55] .. "\0"
	for i = 0, 11 do
		-- The names of months on their own, mostly the usual ones.
		const name, short = texts[56 + i], texts[68 + i]
		items[111 + i] = if name == "=" then items[26 + i] else name .. "\0"
		items[135 + i] = if short == "=" then items[14 + i] else short .. "\0"
	end
	return items
end

const function file(category: Category, items: { [number]: string }): string
	items[category.charset] = "UTF-8\0"
	const count = category.items
	const code = category.code
	const starts, texts = {}, {}
	local at = 12 + 4 * count
	for i = 0, count - 1 do
		local text = items[i]
		if text then
			-- Lists of texts are told apart by a zero byte.
			text = string.gsub(text, ">", "\0")
			text ..= string.rep("\0", -#text % 4)
			table.insert(texts, text)
			table.insert(starts, string.pack("<I4", at))
			at += #text
		else
			table.insert(starts, string.pack("<I4", 8 + 4 * count))
		end
	end
	const magic = MAGIC[code] or bit32.bxor(0x20031115, code)
	return string.pack("<I4I4", magic, count)
		.. table.concat(starts)
		.. "\0\0\0\0"
		.. table.concat(texts)
end

const function fill(category: Category, index: number): string
	if category.file == "LC_TIME" then
		return file(category, times(index))
	end
	const LocaleText = require("./data/LocaleText")
	const items: { [number]: string } = {}
	if category.file == "LC_CTYPE" then
		for i, digit in string.split(LocaleText.LC_CTYPE[index], ">") do
			items[40 + i] = digit .. "\0"
		end
	end
	if category.kinds ~= "" then
		const texts = string.split((LocaleText :: any)[category.file][index], "<")
		for i, text in texts do
			const kind = string.sub(category.kinds, i, i)
			items[i - 1] = if kind == "t" then
					text .. "\0"
				elseif kind == "b" then
					string.char(tonumber(text) :: number)
				else
					string.pack("<I4", tonumber(text) :: number)
		end
	end
	return file(category, items)
end

const function names(name: string): { string }
	-- `hi_IN` comes without a suffix too where UTF-8 is the only choice.
	if string.find(name, ".utf8", 1, true) then
		return { name }
	end
	return { name, (string.gsub(name, "^([^@]+)", "%1.utf8")) }
end

export function files(): { [string]: () -> string }
	const all = {}
	const LocaleText = require("./data/LocaleText")
	for locale, row in LocaleText.locales :: { [string]: string } do
		const indexes = string.split(row, " ")
		for _, name in names(locale) do
			const function add(category: Category, index: number)
				local path = `{name}/{category.file}`
				if category.file == "LC_MESSAGES" then
					path ..= "/SYS_LC_MESSAGES"
				end
				all[path] = function()
					return fill(category, index)
				end
			end

			for i, category in CATEGORIES do
				add(category, tonumber(indexes[i]) :: number)
			end
			for _, category in EMPTY do
				add(category, 1)
			end
		end
	end
	return all
end

export function order(name: string): number?
	-- `name` is as a program gave it, so `de_DE.UTF-8` is `de_DE.utf8`.
	const locales = require("./data/LocaleText").locales :: { [string]: string }
	const place, rest = string.match(name, "^([^.@]*)%.?[^@]*(@?.*)$")
	if not place then
		return nil
	end
	const row = locales[name] or locales[`{place}{rest}`] or locales[`{place}.utf8{rest}`]
	return if row then tonumber(string.match(row, "%d+$")) else nil
end
