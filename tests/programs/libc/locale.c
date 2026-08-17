#include "libc.h"

typedef __WCHAR_TYPE__ wchar;
char *setlocale(int, const char *);
char *getenv(const char *);
int setenv(const char *, const char *, int);
int unsetenv(const char *);
int putenv(char *);
int iswalpha(unsigned);
int iswupper(unsigned);
int iswlower(unsigned);
int iswalnum(unsigned);
int iswdigit(unsigned);
int iswspace(unsigned);
int iswblank(unsigned);
int iswcntrl(unsigned);
int iswgraph(unsigned);
int iswprint(unsigned);
int iswpunct(unsigned);
int iswxdigit(unsigned);
unsigned towupper(unsigned);
unsigned towlower(unsigned);
int wcwidth(wchar);
int wcswidth(const wchar *, size_t);
int wcscasecmp(const wchar *, const wchar *);
unsigned long wctype(const char *);
int iswctype(unsigned, unsigned long);

static const unsigned picked[] = { 0, 9, ' ', '0', 'A', 'z', '~', 127, 0x85, 0xA0, 0xAA, 0xC9, 0xDF, 0xE9,
    0xFF, 0x130, 0x131, 0x178, 0x1C4, 0x1C5, 0x1C6, 0x300, 0x391, 0x3C2, 0x3C9, 0x416, 0x436, 0x5D0, 0x660,
    0x10A0, 0x1E9E, 0x2007, 0x2009, 0x2028, 0x20AC, 0x2160, 0x2C00, 0x3000, 0x4E2D, 0xA64A, 0xAC00, 0xE000,
    0xFFFE, 0x10400, 0x10428, 0x1D400, 0x1E943, 0x1F600, 0x20000, 0x110000 };

static void classes(void)
{
    u64 sum = 0;
    for (int i = 0; i < sizeof picked / sizeof *picked; i++) {
        unsigned c = picked[i];
        int is = !!iswalpha(c) | !!iswupper(c) << 1 | !!iswlower(c) << 2 | !!iswalnum(c) << 3 |
                 !!iswdigit(c) << 4 | !!iswspace(c) << 5 | !!iswblank(c) << 6 | !!iswcntrl(c) << 7 |
                 !!iswgraph(c) << 8 | !!iswprint(c) << 9 | !!iswpunct(c) << 10 | !!iswxdigit(c) << 11;
        printf("%x %x %x %x %d\n", c, is, towupper(c), towlower(c), wcwidth(c));
    }
    for (unsigned c = 0; c < 0x250; c++)
        sum = sum * 31 + !!iswctype(c, wctype("upper")) * 3 + !!iswctype(c, wctype("punct")) + towupper(c);
    printf("%d %llx\n", iswctype('a', wctype("none")), sum);
    printf("%d", wcscasecmp(L"\u00c9T\u00c9", L"\u00e9t\u00e9") == 0);
    printf(" %d\n", wcswidth(L"a\u4e2de\u0301", 9));
}

static void environment(void)
{
    static char own[] = "OWN=first";
    printf("%d", setenv("LASM_A", "one", 0));
    printf(" %s", getenv("LASM_A"));
    printf(" %d", setenv("LASM_A", "two", 0));
    printf(" %s", getenv("LASM_A"));
    printf(" %d", setenv("LASM_A", "three", 1));
    printf(" %s\n", getenv("LASM_A"));
    printf("%d", setenv("a=b", "", 1));
    printf(" %d", getenv("LASM") == 0);
    putenv(own);
    own[4] = 'F';
    printf(" %s", getenv("OWN"));
    printf(" %d", unsetenv("LASM_A"));
    printf(" %d", getenv("LASM_A") == 0);
    printf(" %s\n", getenv("OWN"));
}

int main(void)
{
    environment();
    printf("%s", setlocale(6, 0));
    printf(" %d\n", setlocale(6, "xx_XX") == 0);
    classes();
    printf("%s", setlocale(0, "C.UTF-8"));
    printf(" %s\n", setlocale(6, 0));
    classes();
    printf("%s", setlocale(6, "C.utf8") ? "set" : "not");
    printf(" %s\n", setlocale(1, "C"));
    setenv("LC_ALL", "C", 1);
    printf("%s", setlocale(6, ""));
    unsetenv("LC_ALL");
    setenv("LANG", "C.UTF-8", 1);
    printf(" %s\n", setlocale(6, ""));
    return 0;
}
