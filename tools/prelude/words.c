#include "stream.h"

size_t strlen(const char *s);
char *strchr(const char *s, int c);
char *strrchr(const char *s, int c);
int strcmp(const char *a, const char *b);
int strncasecmp(const char *a, const char *b, size_t n);
char *strerror(int n);
void *memcpy(void *to, const void *from, size_t n);
void *memmove(void *to, const void *from, size_t n);
size_t strlcpy(char *to, const char *from, size_t size);
int sprintf(char *to, const char *format, ...);
int fprintf(void *file, const char *format, ...);
size_t mbrtowc(__WCHAR_TYPE__ *to, const char *s, size_t n, void *state);

char *strcasestr(const char *s, const char *find)
{
    size_t n = strlen(find);
    for (;; s++) {
        if (!strncasecmp(s, find, n))
            return (char *)s;
        if (!*s)
            return 0;
    }
}
void *memccpy(void *to, const void *from, int c, size_t n)
{
    u8 *d = to;
    for (const u8 *s = from; n; n--)
        if ((*d++ = *s++) == (u8)c)
            return d;
    return 0;
}
char *index(const char *s, int c) { return strchr(s, c); }
char *rindex(const char *s, int c) { return strrchr(s, c); }
int isascii(int c) { return !(c & ~127); }
int toascii(int c) { return c & 127; }

INLINE int digit(int c) { return c - '0' < 10u; }
int strverscmp(const char *a, const char *b)
{
    // `from` is where the digits both have in common start, and `zeros` whether they are all 0.
    size_t i = 0, from = 0;
    int zeros = 1;
    for (; a[i] == b[i]; i++) {
        if (!a[i])
            return 0;
        if (!digit((u8)a[i]))
            from = i + 1, zeros = 1;
        else if (a[i] != '0')
            zeros = 0;
    }
    if ((u8)a[from] - '1' < 9u && (u8)b[from] - '1' < 9u) {
        size_t j = i;
        for (; digit((u8)a[j]); j++)
            if (!digit((u8)b[j]))
                return 1;
        if (digit((u8)b[j]))
            return -1;
    } else if (zeros && from < i && (digit((u8)a[i]) || digit((u8)b[i]))) {
        return (u8)(a[i] - '0') - (u8)(b[i] - '0');
    }
    return (u8)a[i] - (u8)b[i];
}
int versionsort64(const char **a, const char **b) { return strverscmp(*a + 19, *b + 19); }
#ifdef __arm__
int versionsort(const char **a, const char **b) { return strverscmp(*a + 11, *b + 11); }
#else
int versionsort(const char **a, const char **b) { return versionsort64(a, b); }
#endif

INLINE char *last_part(const char *path)
{
    char *last = strrchr(path, '/');
    return last ? last + 1 : (char *)path;
}
char *basename(const char *path) { return last_part(path); }
char *__xpg_basename(char *path)
{
    if (!path || !*path)
        return ".";
    size_t n = strlen(path);
    while (n > 1 && path[n - 1] == '/')
        path[--n] = 0;
    return n == 1 ? path : last_part(path);
}
char *dirname(char *path)
{
    size_t n = path ? strlen(path) : 0;
    // POSIX lets exactly two mean something else, which glibc keeps.
    if (n == 2 && path[0] == '/' && path[1] == '/')
        return path;
    while (n > 1 && path[n - 1] == '/')
        n--;
    while (n && path[n - 1] != '/')
        n--;
    if (!n)
        return ".";
    while (n > 1 && path[n - 1] == '/' && !(n == 2 && path[0] == '/' && path[2] != '/'))
        n--;
    path[n] = 0;
    return path;
}

const char __lasm_signals[] =
    "Hangup\0Interrupt\0Quit\0Illegal instruction\0Trace/breakpoint trap\0Aborted\0Bus error\0"
    "Floating point exception\0Killed\0User defined signal 1\0Segmentation fault\0User defined signal 2\0"
    "Broken pipe\0Alarm clock\0Terminated\0Stack fault\0Child exited\0Continued\0Stopped (signal)\0Stopped\0"
    "Stopped (tty input)\0Stopped (tty output)\0Urgent I/O condition\0CPU time limit exceeded\0"
    "File size limit exceeded\0Virtual timer expired\0Profiling timer expired\0Window changed\0I/O possible\0"
    "Power failure\0Bad system call";
char __lasm_signal_text[32];
const char *sigdescr_np(int signal)
{
    const char *text = __lasm_signals;
    if (signal < 1 || signal > 31)
        return 0;
    while (--signal)
        text += strlen(text) + 1;
    return text;
}
char *strsignal(int signal)
{
    const char *text = sigdescr_np(signal);
    if (text)
        return (char *)text;
    int queued = signal >= 34 && signal <= 64;
    sprintf(__lasm_signal_text, queued ? "Real-time signal %d" : "Unknown signal %d", queued ? signal - 34 : signal);
    return __lasm_signal_text;
}
void psignal(int signal, const char *s)
{
    int named = s && *s;
    fprintf(stderr, "%s%s%s\n", named ? s : "", named ? ": " : "", strsignal(signal));
}

extern const char __lasm_errors[];
char *strerror_r(int n, char *to, size_t size)
{
    char *text = strerror(n);
    // A text of the library's own is given as it is.
    if (text >= __lasm_errors && (n - 1u < 133) || !n)
        return text;
    if (size)
        strlcpy(to, text, size);
    return to;
}
int __xpg_strerror_r(int n, char *to, size_t size)
{
    size_t have = size ? strlcpy(to, strerror(n), size) : 0;
    int known = !n || n - 1u < 133 && n != 41 && n != 58;
    return !known ? 22 : !size || have >= size ? 34 : 0;
}

INLINE u32 taken(const char **s)
{
    __WCHAR_TYPE__ c = 0;
    long n = (u8)**s < 128 ? (c = (u8)**s, 1) : mbrtowc(&c, *s, 4, 0);
    if (n < 0)
        return *s += 1, 0xDC00 + (u8)(*s)[-1];
    *s += n ? n : 1;
    return c;
}
INLINE u32 folded(u32 c, int fold) { return fold && c - 'A' < 26u ? c + 32 : c; }
unsigned long wctype(const char *name);
int iswctype(unsigned c, unsigned long kind);
enum { WHOLE_PATH = 1, NO_ESCAPE = 2, DOTS = 4, LEADING = 8, FOLD = 16, EXTENDED = 32, NOT_IT = 1 };

NOINLINE int __lasm_fits_set(const char **pattern, u32 c, int flags)
{
    // -1 if what follows the bracket is no set at all.
    const char *p = *pattern;
    int not = *p == '!' || *p == '^', fits = 0, fold = flags & FOLD;
    p += not;
    c = folded(c, fold);
    for (const char *start = p; *p != ']' || p == start;) {
        if (!*p || *p == '/' && flags & WHOLE_PATH)
            return -1;
        if (*p == '[' && p[1] == ':') {
            char name[16];
            int n = 0;
            for (p += 2; *p && *p != ':' && n < 15; p++)
                name[n++] = *p;
            name[n] = 0;
            if (p[0] != ':' || p[1] != ']')
                return -1;
            p += 2;
            unsigned long kind = wctype(name);
            fits |= kind && (iswctype(c, kind) || fold && c - 'a' < 26u && iswctype(c - 32, kind));
            continue;
        }
        const char *before = p;
        int mark = *p == '[' && (p[1] == '=' || p[1] == '.') ? p[1] : 0;
        if (mark)
            p += 2;
        else if (*p == '\\' && !(flags & NO_ESCAPE) && p[1])
            p++;
        u32 low = folded(taken(&p), fold), high = low;
        if (mark && p[0] == mark && p[1] == ']')
            p += 2;
        else if (mark)
            p = before + 1;
        if (*p == '-' && p[1] && p[1] != ']') {
            p++;
            if (*p == '\\' && !(flags & NO_ESCAPE) && p[1])
                p++;
            high = folded(taken(&p), fold);
        }
        fits |= low <= c && c <= high;
    }
    *pattern = p + 1;
    return fits != not;
}
INLINE const char *closing(const char *p)
{
    // From after the parenthesis to after the one that closes it.
    for (int deep = 1; *p; p++) {
        if (*p == '\\' && p[1])
            p++;
        else if (*p == '(')
            deep++;
        else if (*p == ')' && !--deep)
            return p + 1;
    }
    return 0;
}
int __lasm_fits(const char *p, const char *stop, const char *s, const char *start, const char *end, int flags);
NOINLINE int __lasm_fits_group(int kind, const char *p, const char *after, const char *stop, const char *s,
    const char *start, const char *end, int flags)
{
    // Whether one of the parts fits some of the text and the rest of the pattern the rest.
    for (const char *to = s; to <= end; to++) {
        int any = 0;
        for (const char *from = p, *at = p; at < after; at++) {
            if (*at == '\\' && at[1])
                at++;
            else if (*at == '(' && at > p && strchr("?*+@!", at[-1]))
                at = closing(at + 1) - 1;
            else if (*at == '|' || at + 1 == after) {
                any |= __lasm_fits(from, at, s, start, to, flags & ~LEADING);
                from = at + 1;
            }
        }
        if (kind == '!' ? any : !any)
            continue;
        if (__lasm_fits(after, stop, to, start, end, flags))
            return 1;
        if ((kind == '*' || kind == '+') && to > s && __lasm_fits_group('*', p, after, stop, to, start, end, flags))
            return 1;
    }
    return kind != '!' && kind != '+' && kind != '@' && __lasm_fits(after, stop, s, start, end, flags);
}
INLINE int hidden(const char *s, const char *start, int flags)
{
    return flags & DOTS && *s == '.' && (s == start || flags & WHOLE_PATH && s[-1] == '/');
}
NOINLINE int __lasm_fits(const char *p, const char *stop, const char *s, const char *start, const char *end, int flags)
{
    // Where to go on when the text after the last `*` doesn't fit.
    const char *star = 0, *held = 0;
    for (;;) {
        const char *next = p;
        int ok = 0;
        if (p == stop) {
            if (s == end || flags & LEADING && *s == '/')
                return 1;
        } else if (flags & EXTENDED && p[1] == '(' && strchr("?*+@!", *p) && closing(p + 2)) {
            if (!hidden(s, start, flags) || *p == '@' || *p == '+')
                if (__lasm_fits_group(*p, p + 2, closing(p + 2), stop, s, start, end, flags))
                    return 1;
        } else if (*p == '*') {
            if (!hidden(s, start, flags)) {
                star = ++p;
                held = s;
                continue;
            }
        } else if (s < end) {
            const char *text = s;
            u32 c = taken(&text);
            int cut = c == '/' && flags & WHOLE_PATH || hidden(s, start, flags);
            if (*p == '?') {
                ok = !cut;
                next = p + 1;
            } else if (*p == '[' && (next = p + 1, ok = __lasm_fits_set(&next, c, flags)) >= 0) {
                ok = ok && !cut;
            } else {
                next = p;
                if (*p == '\\' && !(flags & NO_ESCAPE) && ++next == stop)
                    return 0;
                ok = folded(taken(&next), flags & FOLD) == folded(c, flags & FOLD);
            }
            if (ok) {
                p = next;
                s = text;
                continue;
            }
        }
        if (!star || held == end || *held == '/' && flags & WHOLE_PATH)
            return 0;
        taken(&held);
        p = star;
        s = held;
    }
}
int fnmatch(const char *pattern, const char *s, int flags)
{
    return !__lasm_fits(pattern, pattern + strlen(pattern), s, s, s + strlen(s), flags);
}
