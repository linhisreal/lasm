#include "libc.h"

// The locales here, each compiled by regen.sh for the run on this machine.
static const char *const names[] = { "de_DE.UTF-8", "en_US.utf8", "fr_FR.UTF-8", "tr_TR.UTF-8", "hi_IN", "ja_JP.UTF-8",
    "th_TH.UTF-8", "sv_SE.UTF-8", "ps_AF.UTF-8", "de_CH.UTF-8", "am_ET", "xx_XX.UTF-8", "de_DE.latin1" };
enum { NAMES = sizeof names / sizeof *names };

typedef __WCHAR_TYPE__ wchar;
struct tm {
    int sec, min, hour, day, month, year, weekday, yearday, dst;
#ifndef __riscv
    long offset;
    const char *zone;
#endif
};
struct lconv {
    char *text[10];
    char number[14];
};
char *setlocale(int, const char *);
struct lconv *localeconv(void);
char *nl_langinfo(int);
size_t strftime(char *, size_t, const char *, const struct tm *);
char *asctime(const struct tm *);
long strfmon(char *, size_t, const char *, ...);
int strcoll(const char *, const char *);
size_t strxfrm(char *, const char *, size_t);
int wcscoll(const wchar *, const wchar *);
size_t mbstowcs(wchar *, const char *, size_t);
int swprintf(wchar *, size_t, const wchar *, ...);
int sscanf(const char *, const char *, ...);
double strtod(const char *, char **);
double wcstod(const wchar *, wchar **);
int toupper(int);
int tolower(int);
unsigned towupper(unsigned);
unsigned towlower(unsigned);
int iswspace(unsigned);
int strcasecmp(const char *, const char *);
int setenv(const char *, const char *, int);

static void numbers(void)
{
    char text[200], rest[40] = "", *end;
    wchar wide[200], *wide_end;
    int n = 0;
    double d = 0;
    printf("%.2f %8.3e %a %g|", 1234.5, 1234.5, 1.5, 0.25);
    printf("%'d|%'15d|%'-15d|%'015d|%'.9d|%'llu|", 1234567, -1234567, 1234567, 1234567, 1234567, ~0ULL);
    printf("%'.2f|%'16.2f|%'016.2f|%'.0f|%'g|%'.9g\n", 1234567.891, 1234567.891, -1234567.891, 1e20, 1234.0, 1234567.0);
    swprintf(wide, 200, L"%'12d|%'014d|%.1f", 1234567, 1234567, 2.5);
    printf("%ls|", wide);
    sprintf(text, "%'d %'.3f", 7654321, 7654.125);
    printf("%d ", sscanf(text, "%'d %'lf", &n, &d));
    printf("%d %.3f|", n, d);
    sprintf(text, "-12%s5e2x", localeconv()->text[0]);
    d = strtod(text, &end);
    printf("%g %s|", d, end);
    mbstowcs(wide, text, 200);
    d = wcstod(wide, &wide_end);
    printf("%g %d|", d, (int)(wide_end - wide));
    n = sscanf("1,23,456.5 1.234", "%'d%39s", (int *)wide, rest);
    printf("%d %d %s|", n, *(int *)wide, rest);
    printf("%Id|%'I14d|%I06d|%I.2f|%'I012.1f|", 1234567890, -1234567, 42, 12.5, 1234.5);
    n = 0;
    printf("%d ", sscanf("\u096a\u0968 \u0967.\u096b", "%Id %If", &n, (float *)wide));
    printf("%d\n", n);
}

static void money(void)
{
    static const char *const formats[] = { "%n", "%i", "%!n", "%=*#10n", "%(n", "%^n", "%-22n|", "%22n", "%(#5i", "%.0n" };
    char text[200];
    for (int i = 0; i < sizeof formats / sizeof *formats; i++) {
        long n = strfmon(text, sizeof text, formats[i], 1234567.891);
        printf("%ld %s;", n, text);
        n = strfmon(text, sizeof text, formats[i], -1234.5);
        printf("%ld %s;", n, text);
    }
    struct lconv *all = localeconv();
    puts("");
    for (int i = 0; i < 10; i++)
        if (i != 2 && i != 7)
            printf("%s,", all->text[i]);
    for (int i = 0; i < 14; i++)
        // An amount that isn't given is the largest `char`, which differs between processors.
        printf("%d ", all->number[i] == (char)-1 || all->number[i] == 127 ? -1 : all->number[i]);
    puts("");
}

static void dates(void)
{
    static const struct tm days[] = { { 9, 5, 15, 14, 8, 119, 6, 256, 0 }, { 0, 0, 3, 7, 0, 89, 6, 6, 0 },
        { 59, 59, 23, 1, 4, 24, 4, 121, 0 } };
    char text[600];
    for (int i = 0; i < 3; i++) {
        strftime(text, sizeof text, "%c|%x|%X|%r|%p|%P|%A %a %B %b %^b %#p|%12A|%OB %Ob", &days[i]);
        puts(text);
        strftime(text, sizeof text, "%Ec|%Ex|%EX|%EC|%Ey|%EY|%-Ey|%-EY|%Od|%Om|%Oy|%OH|%5OM|%Ed|%OY", &days[i]);
        puts(text);
    }
    printf("%s", asctime(&days[0]));
    static const int items[] = { 14, 0x10000, 0x10001, 0x50000, 0x50001, 0x4000F, 0x20002, 0x20028, 0x20029, 0x2002B,
        0x2002C, 0x2006C, 0x2006F, 0x60000 };
    for (int i = 0; i < sizeof items / sizeof *items; i++)
        printf("%s;", nl_langinfo(items[i]));
    puts("");
}

static void letters(void)
{
    unsigned sum = 0;
    for (unsigned c = 0; c < 0x1400; c++)
        sum = sum * 31 + towupper(c) + 3 * towlower(c) + 5 * !!iswspace(c);
    for (int c = 0; c < 256; c++)
        sum = sum * 31 + toupper(c) + 3 * tolower(c);
    printf("%x %x %d %d\n", sum, towupper('i'), strcasecmp("TITLE", "title") == 0, strcasecmp("Name", "nAME"));
}

static void sorted(void)
{
    static const char *const words[] = { "cote", "c\u00f4te", "cot\u00e9", "C\u00f4t\u00e9", "zebra", "Zebra",
        "\u00e5ngstr\u00f6m", "angle", "\u00f1u", "nz", "ch", "cz", "\u00f6", "oz", "a-b", "ab", "a b", "\u00c6", "ae",
        "\u00df", "ss", "I", "\u0131", "i", "1", "10", "2", "\u4e2d", "\u0e40\u0e01", "\u0e01", "\u0915", "\u12a0", "" };
    enum { WORDS = sizeof words / sizeof *words };
    const char *s[WORDS];
    char keys[2][300];
    wchar wide[2][20];
    int wrong = 0;
    for (int i = 0; i < WORDS; i++) {
        int at = i;
        for (; at && strcoll(s[at - 1], words[i]) > 0; at--)
            s[at] = s[at - 1];
        s[at] = words[i];
    }
    for (int i = 0; i < WORDS; i++) {
        printf("%s ", s[i]);
        size_t n = strxfrm(keys[i & 1], s[i], sizeof keys[0]);
        mbstowcs(wide[i & 1], s[i], 20);
        wrong += strlen(keys[i & 1]) != n || strxfrm(0, s[i], 0) != n;
        if (i)
            wrong += strcmp(keys[~i & 1], keys[i & 1]) > 0 || wcscoll(wide[~i & 1], wide[i & 1]) > 0;
    }
    printf("%d\n", wrong);
}

int main(void)
{
    for (int i = 0; i < NAMES; i++) {
        const char *name = setlocale(6, names[i]);
        printf("== %s\n", name ? name : "none");
        if (!name)
            continue;
        numbers();
        money();
        dates();
        letters();
        sorted();
    }
    setlocale(6, "C");
    printf("%s %s\n", setlocale(1, "de_DE.UTF-8"), setlocale(3, "sv_SE.utf8"));
    printf("%.1f %d %s\n", 0.5, strcoll("z", "\u00e4") < 0, setlocale(6, 0));
    char all[400];
    sprintf(all, "%s", setlocale(6, 0));
    setlocale(6, "C");
    printf("%.1f %d\n", 0.5, setlocale(6, all) != 0);
    printf("%.1f %d %s\n", 0.5, setlocale(6, "LC_CTYPE=C;LC_TIME=C") == 0, setlocale(1, 0));
    setenv("LC_ALL", "", 1);
    setenv("LANG", "fr_FR.UTF-8", 1);
    setenv("LC_NUMERIC", "en_US.UTF-8", 1);
    printf("%s\n", setlocale(6, ""));
    return 0;
}
