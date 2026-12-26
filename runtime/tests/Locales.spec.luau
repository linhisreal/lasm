--!strict
const expect = require("./expect")
const Collate = require("@lasm/system/Collate")
const Locales = require("@lasm/system/Locales")

const function chars(text: string): { number }
	const out = {}
	for _, char in utf8.codes(text) do
		table.insert(out, char)
	end
	return out
end

-- Two texts, then how glibc orders them: with strcoll, with wcscoll and by strxfrm.
type Case = { string | number }

return {
	sortsAsGlibcDoes = function()
		const orders = Collate.new(function(act)
			return act()
		end)
		const cases: { Case } = {
			{ "de_DE.utf8", "旟悶梼礲", "齅緝定瑸鮟腁", -1, -1, -1 },
			{ "de_DE.utf8", "イトゼ𤡞𧆔", "トイゼ𧆔𤡞", -1, -1, -1 },
			{ "cs_CZ.utf8", "ԨԅӺ", "ԨӂҴ", 1, 1, 1 },
			{ "cs_CZ.utf8", "3w Rヹメざ", "Lw Rヹメざ", 1, 1, 1 },
			{ "fr_CA.utf8", "ه", "ؕ", 1, 1, 1 },
			{ "fr_CA.utf8", "ۍۻ", "ۍۻ", 0, 0, 0 },
			{ "ja_JP.utf8", "ገ", "ج؛ዑሠ", -1, -1, -1 },
			{ "ja_JP.utf8", "6:t", "dk%", -1, -1, -1 },
			{ "th_TH.utf8", "ႀ", "ႜၰၗၮ", -1, -1, -1 },
			{ "th_TH.utf8", "̬́ͤ", "̓ͪ̑̅̕", -1, -1, -1 },
			{ "hu_HU.utf8", "ဝFၽ", "ဓFၽ", 1, 1, 1 },
			{ "hu_HU.utf8", "徻臙鏾缫缪蝴", "徻臙鏾缫砭姛", 1, 1, 1 },
			{ "km_KH", "៦៦ថ", "៦៦ថ", 0, 0, 0 },
			{ "km_KH", "ゃんゴ゜ぽ", "ペゅうぜみいみ", -1, -1, -1 },
			{ "sv_SE.utf8", "ψͳ", "ϮΩ", -1, -1, -1 },
			{ "sv_SE.utf8", "왱칏퇉죌얎볝", "왱퇉칏죌얎볝", 0, 0, 0 },
			{ "ja_JP.utf8", "ẩḕ٬", "ḕẩṍ", -1, 0, -1 },
			{ "ko_KR.utf8", "Ƣ𡗖Ɠ", "ƢƽŞ", 1, 0, 1 },
			{ "cmn_TW", "။့ၻ႑", "့။ၻ႑", 1, 1, -1 },
			{ "lo_LA", "̵̽៝", "̽៝ឮ", -1, 0, -1 },
			{ "hu_HU.utf8", "̓͏͌ͭ̄ͯ", "̓̔͌ͭ̄ͯ", 1, 1, -1 },
		}
		for _, case in cases do
			const name, a, b = case[1] :: string, case[2] :: string, case[3] :: string
			const order = Locales.order(name) :: number
			const x, y = orders.key(order, chars(a), false), orders.key(order, chars(b), false)
			const keys = if x < y then -1 elseif x > y then 1 else 0
			expect.eq(orders.compare(order, chars(a), chars(b), false), case[4], `{name} {a} {b}`)
			expect.eq(orders.compare(order, chars(a), chars(b), true), case[5], `{name} {a} {b}`)
			expect.eq(keys, case[6], `{name} {a} {b}`)
		end
	end,

	findsALocaleByAnyOfItsNames = function()
		const order = Locales.order("de_DE.utf8")
		expect.eq(Locales.order("de_DE.UTF-8"), order)
		expect.eq(Locales.order("hi_IN"), Locales.order("hi_IN.UTF-8"))
		expect.eq(Locales.order("xx_XX"), nil)
	end,

	aLocaleHasItsFiles = function()
		const files = Locales.files()
		const numbers = files["de_DE.utf8/LC_NUMERIC"]()
		expect.eq(string.unpack("<I4", numbers), 0x20031114)
		expect.eq(
			string.sub(numbers, (string.unpack("<I4", numbers, 9) :: any) + 1, -1),
			",\0\0\0.\0\0\0\3\0\0\0UTF-8\0\0\0"
		)
		expect.eq(
			files["hi_IN.utf8/LC_MESSAGES/SYS_LC_MESSAGES"](),
			files["hi_IN/LC_MESSAGES/SYS_LC_MESSAGES"]()
		)
		expect.eq(files["de_DE/LC_TIME"], nil)
	end,
}
