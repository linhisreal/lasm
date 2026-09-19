#include "base.h"

// Text is UTF-8, whatever the locale.
typedef __WCHAR_TYPE__ wchar;
typedef u32 wint;
// A character that isn't whole yet: its bits so far, and how many bytes are missing.
typedef struct {
    u32 bits;
    u32 left;
} state;

extern int __lasm_errno;
void *malloc(size_t n);
void *memcpy(void *d, const void *s, size_t n);
void *memmove(void *d, const void *s, size_t n);
int fgetc(void *file);
int ungetc(int c, void *file);
size_t fwrite(const void *p, size_t size, size_t n, void *file);

enum { EILSEQ = 84 };
#define WEOF 0xFFFFFFFFu

state __lasm_wide_state;

size_t mbrtowc(wchar *to, const char *s, size_t n, state *st)
{
    if (!st)
        st = &__lasm_wide_state;
    if (!s) {
        s = "";
        n = 1;
        to = 0;
    }
    if (!n)
        return -2;
    size_t used = 0;
    u32 c = st->bits, left = st->left;
    if (!left) {
        u8 b = s[used++];
        if (b < 0x80) {
            if (to)
                *to = b;
            return b != 0;
        }
        left = b < 0xC2 ? 0 : b < 0xE0 ? 1 : b < 0xF0 ? 2 : b < 0xF5 ? 3 : 0;
        if (!left)
            goto bad;
        // How many bytes there are, so that one written too long is seen.
        c = (b & (0x3F >> left)) | left << 24;
    }
    while (left) {
        if (used == n) {
            st->bits = c;
            st->left = left;
            return -2;
        }
        u8 b = s[used++];
        u32 size = c >> 24;
        if (b >> 6 != 2)
            goto bad;
        c = size << 24 | (c & 0xFFFFFF) << 6 | (b & 63);
        left--;
        u32 bits = (c & 0xFFFFFF) << 6 * left;
        if (left + 1 == size
            && (size == 2 ? bits < 0x800 || bits >> 11 == 0x1B : size == 3 && (bits < 0x10000 || bits > 0x10FFFF)))
            goto bad;
    }
    st->bits = st->left = 0;
    if (to)
        *to = c & 0xFFFFFF;
    return used;
bad:
    st->bits = st->left = 0;
    __lasm_errno = EILSEQ;
    return -1;
}

size_t wcrtomb(char *to, wchar wide, state *st)
{
    u32 c = wide;
    if (!to)
        return 1;
    if (c < 0x80) {
        to[0] = c;
        return 1;
    }
    if (c > 0x10FFFF || c >> 11 == 0x1B) {
        __lasm_errno = EILSEQ;
        return -1;
    }
    int more = c < 0x800 ? 1 : c < 0x10000 ? 2 : 3;
    to[0] = 0xFF00 >> (more + 1) | c >> 6 * more;
    for (int i = 1; i <= more; i++)
        to[i] = 0x80 | (c >> 6 * (more - i) & 63);
    return more + 1;
}

size_t mbrlen(const char *s, size_t n, state *st) { return mbrtowc(0, s, n, st); }
int mbsinit(const state *st) { return !st || !st->left; }
size_t __ctype_get_mb_cur_max(void) { return 4; }

int mbtowc(wchar *to, const char *s, size_t n)
{
    state st = { 0, 0 };
    if (!s)
        return 0;
    long r = mbrtowc(to, s, n, &st);
    return r < 0 ? -1 : r;
}
int mblen(const char *s, size_t n) { return mbtowc(0, s, n); }
int wctomb(char *to, wchar c) { return to ? (int)wcrtomb(to, c, 0) : 0; }

size_t mbsnrtowcs(wchar *to, const char **from, size_t most, size_t room, state *st)
{
    const char *s = *from, *stop = s + most < s ? (const char *)-1 : s + most;
    size_t n = 0;
    for (; (!to || n < room) && s < stop; n++) {
        wchar c;
        long r = mbrtowc(&c, s, stop - s, st);
        if (r == -2) {
            s = stop;
            break;
        }
        if (r < 0) {
            if (to)
                *from = s;
            return -1;
        }
        if (to)
            to[n] = c;
        if (!r) {
            if (to)
                *from = 0;
            return n;
        }
        s += r;
    }
    if (to)
        *from = s;
    return n;
}
state __lasm_text_state;
size_t mbsrtowcs(wchar *to, const char **from, size_t room, state *st)
{
    return mbsnrtowcs(to, from, -1, room, st ? st : &__lasm_text_state);
}
size_t mbstowcs(wchar *to, const char *s, size_t room)
{
    state st = { 0, 0 };
    return mbsnrtowcs(to, &s, -1, room, &st);
}

size_t wcsnrtombs(char *to, const wchar **from, size_t most, size_t room, state *st)
{
    const wchar *s = *from;
    size_t n = 0;
    char buf[4];
    for (; most--; s++) {
        long r = wcrtomb(buf, *s, 0);
        if (r < 0) {
            if (to)
                *from = s;
            return -1;
        }
        if (to && n + r > room)
            break;
        for (long i = 0; to && i < r; i++)
            to[n + i] = buf[i];
        if (!*s) {
            if (to)
                *from = 0;
            return n;
        }
        n += r;
    }
    if (to)
        *from = s;
    return n;
}
size_t wcsrtombs(char *to, const wchar **from, size_t room, state *st)
{
    return wcsnrtombs(to, from, -1, room, st);
}
size_t wcstombs(char *to, const wchar *s, size_t room) { return wcsnrtombs(to, &s, -1, room, 0); }
wint btowc(int c) { return c >= 0 && c < 128 ? c : WEOF; }
int wctob(wint c) { return c < 128 ? (int)c : -1; }

size_t __mbstowcs_chk(wchar *to, const char *s, size_t n, size_t room) { return mbstowcs(to, s, n); }
size_t __wcstombs_chk(char *to, const wchar *s, size_t n, size_t room) { return wcstombs(to, s, n); }

size_t wcslen(const wchar *s)
{
    size_t n = 0;
    while (s[n])
        n++;
    return n;
}
size_t wcsnlen(const wchar *s, size_t most)
{
    size_t n = 0;
    while (n < most && s[n])
        n++;
    return n;
}
wchar *wmemcpy(wchar *d, const wchar *s, size_t n) { return memcpy(d, s, n * sizeof *d); }
wchar *wmemmove(wchar *d, const wchar *s, size_t n) { return memmove(d, s, n * sizeof *d); }
wchar *wmemset(wchar *d, wchar c, size_t n)
{
    for (size_t i = 0; i < n; i++)
        d[i] = c;
    return d;
}
wchar *wmemchr(const wchar *s, wchar c, size_t n)
{
    for (; n--; s++)
        if (*s == c)
            return (wchar *)s;
    return 0;
}
int wmemcmp(const wchar *a, const wchar *b, size_t n)
{
    for (; n--; a++, b++)
        if (*a != *b)
            return *a < *b ? -1 : 1;
    return 0;
}
wchar *wcpcpy(wchar *d, const wchar *s)
{
    while ((*d = *s++))
        d++;
    return d;
}
wchar *wcscpy(wchar *d, const wchar *s)
{
    wcpcpy(d, s);
    return d;
}
wchar *wcsncpy(wchar *d, const wchar *s, size_t n)
{
    size_t i = 0;
    for (; i < n && s[i]; i++)
        d[i] = s[i];
    for (; i < n; i++)
        d[i] = 0;
    return d;
}
wchar *wcscat(wchar *d, const wchar *s)
{
    wcpcpy(d + wcslen(d), s);
    return d;
}
wchar *wcsncat(wchar *d, const wchar *s, size_t n)
{
    wchar *to = d + wcslen(d);
    size_t some = wcsnlen(s, n);
    wmemcpy(to, s, some);
    to[some] = 0;
    return d;
}
int wcsncmp(const wchar *a, const wchar *b, size_t n)
{
    for (; n--; a++, b++) {
        if (*a != *b)
            return *a < *b ? -1 : 1;
        if (!*a)
            break;
    }
    return 0;
}
int wcscmp(const wchar *a, const wchar *b) { return wcsncmp(a, b, -1); }
wchar *wcschr(const wchar *s, wchar c)
{
    for (;; s++) {
        if (*s == c)
            return (wchar *)s;
        if (!*s)
            return 0;
    }
}
wchar *wcsrchr(const wchar *s, wchar c)
{
    const wchar *last = 0;
    for (;; s++) {
        if (*s == c)
            last = s;
        if (!*s)
            return (wchar *)last;
    }
}
size_t wcsspn(const wchar *s, const wchar *set)
{
    size_t n = 0;
    while (s[n] && wcschr(set, s[n]))
        n++;
    return n;
}
size_t wcscspn(const wchar *s, const wchar *set)
{
    size_t n = 0;
    while (s[n] && !wcschr(set, s[n]))
        n++;
    return n;
}
wchar *wcspbrk(const wchar *s, const wchar *set)
{
    s += wcscspn(s, set);
    return *s ? (wchar *)s : 0;
}
wchar *wcsstr(const wchar *s, const wchar *find)
{
    size_t n = wcslen(find);
    for (;; s++) {
        if (!wcsncmp(s, find, n))
            return (wchar *)s;
        if (!*s)
            return 0;
    }
}
wchar *wcstok(wchar *s, const wchar *set, wchar **rest)
{
    if (!s)
        s = *rest;
    if (!s)
        return 0;
    s += wcsspn(s, set);
    if (!*s) {
        *rest = 0;
        return 0;
    }
    wchar *end = s + wcscspn(s, set);
    *rest = *end ? end + 1 : 0;
    *end = 0;
    return s;
}
wchar *wcsdup(const wchar *s)
{
    size_t n = wcslen(s) + 1;
    wchar *d = malloc(n * sizeof *d);
    return d ? wmemcpy(d, s, n) : 0;
}

#include "wide_tables.h"

// Whether the locale's characters are more than ASCII.
extern int __lasm_utf8;

INLINE int is_digit(wint c) { return c - '0' < 10u; }
INLINE int is_letter(wint c) { return (c | 32) - 'a' < 26u; }

// Whether an odd number of the `n` edges are at or before the character.
__attribute__((noinline)) int __lasm_in_class(wint c, const u32 *edges, int n)
{
    int from = 0;
    if (!__lasm_utf8)
        return 0;
    while (from < n) {
        int middle = (from + n) / 2;
        if (edges[middle] <= c)
            from = middle + 1;
        else
            n = middle;
    }
    return from & 1;
}
__attribute__((noinline)) wint __lasm_other_case(wint c, const u32 *runs, int n)
{
    int from = 0, runs_end = n;
    if (!__lasm_utf8)
        return c;
    while (from < n) {
        int middle = (from + n) / 2;
        if (runs[4 * middle + 1] < c)
            from = middle + 1;
        else
            n = middle;
    }
    const u32 *run = runs + 4 * from;
    return from < runs_end && c >= run[0] && (c - run[0]) % run[2] == 0 ? c + run[3] : c;
}
#define IN(c, table) __lasm_in_class(c, table, sizeof table / sizeof *table)
#define OTHER(c, table) __lasm_other_case(c, table, sizeof table / (4 * sizeof *table))

// The capital i of Turkish has a dot too, and its small I has none.
wint towlower(wint c)
{
    if (c >= 128)
        return OTHER(c, __lasm_to_lower);
    return c - 'A' >= 26u ? c : c == 'I' && __lasm_alphabet == 1 ? 0x131 : c + 32;
}
wint towupper(wint c)
{
    if (c >= 128)
        return OTHER(c, __lasm_to_upper);
    return c - 'a' >= 26u ? c : c == 'i' && __lasm_alphabet == 1 ? 0x130 : c - 32;
}
int iswupper(wint c) { return c < 128 ? c - 'A' < 26u : IN(c, __lasm_wide_upper); }
int iswlower(wint c) { return c < 128 ? c - 'a' < 26u : IN(c, __lasm_wide_lower); }
int iswdigit(wint c) { return is_digit(c); }
int iswalpha(wint c) { return c < 128 ? is_letter(c) : IN(c, __lasm_wide_alpha); }
int iswalnum(wint c) { return is_digit(c) || iswalpha(c); }
int iswxdigit(wint c) { return is_digit(c) || (c | 32) - 'a' < 6u; }
// What ends a word: spaces, and in Ethiopic a mark of two dots, which is no blank.
int iswspace(wint c)
{
    if (c < 128 || !__lasm_utf8)
        return c == ' ' || c - 9 < 5u;
    return c == 0x1680 || c - 0x2000 < 11u && c != 0x2007 || c - 0x2028 < 2u || c == 0x205F || c == 0x3000
        || c == 0x1361 && __lasm_alphabet == 2;
}
int iswblank(wint c) { return c < 128 ? c == ' ' || c == 9 : iswspace(c) && c - 0x2028 >= 2u && c != 0x1361; }
int iswcntrl(wint c)
{
    return c < 32 || c == 127 || __lasm_utf8 && (c - 128 < 32u || c - 0x2028 < 2u);
}
int iswgraph(wint c) { return c < 128 ? c - 33 < 94u : IN(c, __lasm_wide_graph); }
int iswprint(wint c) { return c < 128 ? c - 32 < 95u : iswgraph(c) || iswblank(c); }
int iswpunct(wint c) { return iswgraph(c) && !iswalnum(c); }

int wcwidth(wchar c)
{
    if ((u32)c < 128)
        return c - 32 < 95u ? 1 : c ? -1 : 0;
    if (IN(c, __lasm_wide_none))
        return 0;
    return IN(c, __lasm_wide_double) ? 2 : iswprint(c) ? 1 : -1;
}
int wcswidth(const wchar *s, size_t n)
{
    int total = 0;
    for (; n-- && *s; s++) {
        int width = wcwidth(*s);
        if (width < 0)
            return -1;
        total += width;
    }
    return total;
}

const char __lasm_class_names[12][8] = { "alnum", "alpha", "blank", "cntrl", "digit", "graph", "lower",
    "print", "punct", "space", "upper", "xdigit" };
int strcmp(const char *a, const char *b);
unsigned long wctype(const char *name)
{
    for (int i = 0; i < 12; i++)
        if (!strcmp(name, __lasm_class_names[i]))
            return i + 1;
    return 0;
}
int iswctype(wint c, unsigned long kind)
{
    switch (kind) {
    case 1: return iswalnum(c);
    case 2: return iswalpha(c);
    case 3: return iswblank(c);
    case 4: return iswcntrl(c);
    case 5: return iswdigit(c);
    case 6: return iswgraph(c);
    case 7: return iswlower(c);
    case 8: return iswprint(c);
    case 9: return iswpunct(c);
    case 10: return iswspace(c);
    case 11: return iswupper(c);
    case 12: return iswxdigit(c);
    }
    return 0;
}
long wctrans(const char *name) { return strcmp(name, "tolower") ? strcmp(name, "toupper") ? 0 : 2 : 1; }
wint towctrans(wint c, long kind) { return kind == 1 ? towlower(c) : kind == 2 ? towupper(c) : c; }
int wcscasecmp(const wchar *a, const wchar *b)
{
    for (;; a++, b++) {
        wint x = towlower(*a), y = towlower(*b);
        if (x != y)
            return x < y ? -1 : 1;
        if (!x)
            return 0;
    }
}

// What a number can be made of, as bytes, for the functions that read one.
INLINE int numeric(wchar c)
{
    return c < 128 && (is_digit(c) || is_letter(c)) || iswspace(c) || c == '+' || c == '-' || c == '.' || c == '(' || c == ')' || c == '_';
}
// The bytes of the locale's decimal point if this is it and not one of the characters above.
INLINE size_t is_point(wchar c)
{
    wchar point = 0;
    if (!__lasm_rules[LC_NUMERIC] || c <= 0)
        return 0;
    long n = mbrtowc(&point, point_text(), 8, 0);
    return point == c ? n : 0;
}
#define NARROWED(type, name, narrow, extra, pass)         \
    type narrow(const char *, char **PASS_TYPES_##extra); \
    type name(const wchar *s, wchar **end PASS_ARGS_##extra) \
    {                                                     \
        size_t n = 0, dot = 0, more = 0;                  \
        while (numeric(s[n]) || !more && (more = is_point(s[n])) && (dot = n + 1)) \
            n++;                                          \
        char text[n + more + 1], *stop;                   \
        for (size_t i = 0; i < n; i++)                    \
            text[i + (dot && i >= dot ? more - 1 : 0)] = s[i]; \
        if (dot) {                                        \
            memcpy(text + dot - 1, point_text(), more);   \
            n += more - 1;                                \
        }                                                 \
        text[n] = 0;                                      \
        type r = narrow(text, &stop pass);                \
        if (end)                                          \
            *end = (wchar *)s + (stop - text)             \
                - (dot && stop - text >= dot ? more - 1 : 0); \
        return r;                                         \
    }
#define COMMA ,
#define PASS_TYPES_1 , int
#define PASS_ARGS_1 , int base
#define PASS_TYPES_0
#define PASS_ARGS_0
#define INTEGER(type, tail) \
    NARROWED(type, wcs##tail, str##tail, 1, COMMA base) \
    NARROWED(type, __isoc23_wcs##tail, __isoc23_str##tail, 1, COMMA base)
INTEGER(long, tol)
INTEGER(unsigned long, toul)
INTEGER(i64, toll)
INTEGER(u64, toull)
NARROWED(float, wcstof, strtof, 0, )
NARROWED(double, wcstod, strtod, 0, )
NARROWED(long double, wcstold, strtold, 0, )

wint fgetwc(void *file)
{
    state st = { 0, 0 };
    wchar c;
    for (;;) {
        int b = fgetc(file);
        if (b < 0) {
            if (st.left)
                __lasm_errno = EILSEQ;
            return WEOF;
        }
        char byte = b;
        long r = mbrtowc(&c, &byte, 1, &st);
        if (r >= 0)
            return c;
        if (r == -1)
            return WEOF;
    }
}
wint getwc(void *file) { return fgetwc(file); }
wint getwchar(void) { return fgetwc(0); }
wchar *fgetws(wchar *to, int room, void *file)
{
    int n = 0;
    while (n < room - 1) {
        wint c = fgetwc(file);
        if (c == WEOF)
            break;
        to[n++] = c;
        if (c == '\n')
            break;
    }
    if (!n)
        return 0;
    to[n] = 0;
    return to;
}
// Only a character of one byte can be put back.
wint ungetwc(wint c, void *file) { return c < 128 && ungetc(c, file) >= 0 ? c : WEOF; }

wint fputwc(wchar c, void *file)
{
    char buf[4];
    long n = wcrtomb(buf, c, 0);
    return n > 0 && fwrite(buf, 1, n, file) == n ? c : WEOF;
}
wint putwc(wchar c, void *file) { return fputwc(c, file); }
wint putwchar(wchar c) { return fputwc(c, (void *)1); }
int fputws(const wchar *s, void *file)
{
    char buf[256];
    while (s) {
        long n = wcsnrtombs(buf, &s, -1, sizeof buf, 0);
        if (n < 0 || fwrite(buf, 1, n, file) != n)
            return -1;
    }
    return 1;
}
int fwide(void *file, int mode) { return mode; }
