#include "libc.h"

typedef __WCHAR_TYPE__ wchar;
typedef unsigned wint;
typedef struct file FILE;
char *setlocale(int, const char *);
FILE *fopen(const char *, const char *);
int fclose(FILE *);
int remove(const char *);
int fwprintf(FILE *, const wchar *, ...);
int fwscanf(FILE *, const wchar *, ...);
wint fgetwc(FILE *);
wchar *fgetws(wchar *, int, FILE *);
int fputws(const wchar *, FILE *);
wint fputwc(wchar, FILE *);
int swprintf(wchar *, size_t, const wchar *, ...);
int swscanf(const wchar *, const wchar *, ...);
int sscanf(const char *, const char *, ...);
size_t mbstowcs(wchar *, const char *, size_t);
size_t wcstombs(char *, const wchar *, size_t);
int mbtowc(wchar *, const char *, size_t);
int wctomb(char *, wchar);
size_t mbrtowc(wchar *, const char *, size_t, void *);
size_t wcslen(const wchar *);
wchar *wcscpy(wchar *, const wchar *);
wchar *wcscat(wchar *, const wchar *);
wchar *wcsncpy(wchar *, const wchar *, size_t);
int wcscmp(const wchar *, const wchar *);
wchar *wcschr(const wchar *, wchar);
wchar *wcsrchr(const wchar *, wchar);
wchar *wcsstr(const wchar *, const wchar *);
wchar *wcstok(wchar *, const wchar *, wchar **);
long wcstol(const wchar *, wchar **, int);
double wcstod(const wchar *, wchar **);
wint towupper(wint);
int iswalpha(wint);

int main(void)
{
    wchar w[64], v[64], *rest;
    char s[128];
    printf("%s\n", setlocale(6, "C.UTF-8"));
    int n = mbstowcs(w, "h\u00e9llo \u20ac \U0001F600", 64);
    printf("%d %x %x %x\n", n, w[1], w[6], w[8]);
    n = wcstombs(s, w, sizeof s);
    printf("%d %s %d\n", n, s, (int)wcslen(w));
    printf("%d %d %d %d\n", mbtowc(v, "\xc0\x80", 2), mbtowc(v, "\xed\xa0\x80", 3),
        mbtowc(v, "\xf4\x90\x80\x80", 4), mbtowc(v, "\xe2\x82", 2));
    unsigned long long state = 0;
    n = mbrtowc(v, "\xe2", 1, &state);
    printf("%d", n);
    n = mbrtowc(v, "\x82\xac", 2, &state);
    printf(" %d %x\n", n, v[0]);
    n = wctomb(s, 0xDFFF);
    printf("%d %d\n", n, wctomb(s, 0x7FF));

    wcscpy(v, L"one, two");
    wcscat(v, L";three");
    for (wchar *t = wcstok(v, L", ;", &rest); t; t = wcstok(0, L", ;", &rest))
        printf("[%ls]", t);
    printf(" %d %d %ls %ls\n", wcscmp(L"ab", L"b") < 0, wcschr(L"abc", 'x') == 0, wcsrchr(L"abab", 'a'),
        wcsstr(L"needle in hay", L"in"));
    n = wcstol(L" -0x1fz", &rest, 0);
    printf("%d %ls %g\n", n, rest, wcstod(L"2.5e3", 0));
    printf("%c %d\n", towupper('q'), iswalpha('1') != 0);

    printf("%d", printf("[%5ls|%-4lc|%.4ls|%.6ls|%S]", L"\u00e9", 0xE9, L"a\u20acb", L"a\u20ac\u20ac", w));
    puts("");
    printf("%d", swprintf(v, 64, L"[%5s|%-4lc|%.2ls|%.3s|%05d|%ls]", "\u00e9", 0xE9, L"\u20ac\u20ac\u20ac",
        "\u00e9\u00e9\u00e9\u00e9", -42, L"\u20ac"));
    printf(" %d %ls", (int)wcslen(v), v);
    printf(" %d\n", swprintf(v, 4, L"%d", 12345));

    int a = 0, b = 0;
    printf("%d", swscanf(L"12 \u20ac\u20ac\u20ac x 0x1f", L"%d %2ls%n%s %*c %i", &a, v, &n, s, &b));
    printf(" %d %ls %d %s %d\n", a, v, n, s, b);
    printf("%d", sscanf("\u00e9\u00e8 abc", "%ls %l[a-b]", w, v));
    printf(" %x %x %d %ls\n", w[0], w[1], (int)wcslen(w), v);

    FILE *f = fopen("lasm-wide.txt", "w");
    printf("%d", fwprintf(f, L"%ls %d %s\n", L"\u20ac", 7, "\u00e9"));
    fputws(L"two\u20ac 8", f);
    fputwc(0x1F600, f);
    fclose(f);
    f = fopen("lasm-wide.txt", "r");
    char *line = fgetws(v, 64, f) ? "read" : "none";
    printf(" %s %d %ls", line, (int)wcslen(v), v);
    n = fwscanf(f, L"%ls %d", w, &a);
    printf("%d %ls %d", n, w, a);
    n = fgetwc(f);
    printf(" %x", n);
    printf(" %d\n", fgetwc(f) == (wint)-1);
    fclose(f);
    remove("lasm-wide.txt");
    return 0;
}
