// exit: 0
#include <errno.h>
#include <iconv.h>
#include <locale.h>
#include <stdio.h>
#include <string.h>
#include <string>

static void hex(const std::string &s)
{
    for (unsigned char c : s)
        printf("%02x", c);
}
static std::string convert(const char *to, const char *from, std::string text, size_t room = 200)
{
    iconv_t cd = iconv_open(to, from);
    if (cd == (iconv_t)-1) {
        printf("%s from %s: error %d\n", to, from, errno);
        return "";
    }
    std::string all;
    char *in = text.data();
    size_t left = text.size(), done;
    char some[256];
    int calls = 0, error = 0;
    do {
        char *out = some;
        size_t space = room;
        errno = 0;
        done = iconv(cd, &in, &left, &out, &space);
        error = done == (size_t)-1 ? errno : 0;
        all.append(some, out - some);
        calls++;
    } while (error == E2BIG && calls < 50);
    char *out = some;
    size_t space = sizeof some;
    iconv(cd, 0, 0, &out, &space);
    all.append(some, out - some);
    iconv_close(cd);
    printf("%s from %s: ", to, from);
    hex(all);
    printf(" (%d, left %zu, error %d)\n", (int)done, left, error);
    return all;
}

int main()
{
    const char *all[] = {
        "SJIS", "CP932", "EUC-JP", "EUC-JP-MS", "ISO-2022-JP", "ISO-2022-JP-2", "ISO-2022-JP-3", "EUC-JISX0213",
        "SHIFT_JISX0213", "EUC-KR", "UHC", "CP949", "JOHAB", "ISO-2022-KR", "GB2312", "GBK", "GB18030", "BIG5",
        "BIG5-HKSCS", "EUC-TW", "ISO-2022-CN-EXT", "UTF-7", "UTF-7-IMAP", "CP1255", "CP1258", "TCVN", "IBM037", "IBM1390",
        "ISO_6937", "MACINTOSH", "KOI8-R",
    };
    const char *texts[] = { "Aé~1\\", "日本語テキスト、ﾃｽﾄ", "한국어 가각힣", "简体中文", "繁體中文，臺灣", "Tiếng Việt", "שָׁלוֹם", "Привет" };
    for (const char *name : all)
        for (const char *text : texts) {
            // Glibc writes the first one's header again for each character it replaces, and replaces none in the second.
            const char *how = strcmp(name, "ISO-2022-KR") && strcmp(name, "IBM1390") ? "//TRANSLIT" : "";
            std::string there = convert((name + std::string(how)).c_str(), "UTF-8", text);
            if (!there.empty() && strncmp(name, "IBM13", 5) && strncmp(name, "ISO-2022-CN", 11))
                convert("UTF-8", name, there, 7);
        }
    convert("UTF-8", "SJIS", "\x82");
    convert("UTF-8", "SJIS", "a\xff" "b");
    convert("UTF-8//IGNORE", "EUC-JP", "a\xa4\x20" "b\xa4\xa2");
    convert("UTF-8", "GB18030", "\x81\x30\x81\x30\x94\x39\xda\x33");
    convert("ASCII", "UTF-8", "日");
    convert("EUC-XX", "UTF-8", "");
    for (const char *name : { "C", "de_DE.UTF-8", "da_DK.UTF-8", "ja_JP.UTF-8", "ko_KR.UTF-8", "tr_TR.UTF-8" }) {
        printf("%s %d\n", name, setlocale(LC_ALL, name) != 0);
        convert("ASCII//TRANSLIT", "UTF-8", "Äpfel, Öl für 5 € – „Straße“ Å æ ½ …");
        convert("EUC-KR//TRANSLIT", "UTF-8", "뷁 ① ㎏");
        convert("SJIS//TRANSLIT", "UTF-8", "剥头 ‘x’");
    }
}
