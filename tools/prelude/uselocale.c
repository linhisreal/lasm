#include "base.h"

void *malloc(size_t n);
void free(void *p);
char *strcpy(char *to, const char *from);
void *memcpy(void *to, const void *from, size_t n);
int strcmp(const char *a, const char *b);
char *setlocale(int kind, const char *name);

enum { NAME = 32, NO_ENTRY = 2, INVALID = 22 };
extern __thread int __lasm_errno;
extern int __lasm_utf8;
extern char __lasm_locale_names[LC_KINDS][NAME];
extern const unsigned short __lasm_class[384];
extern const int __lasm_lower[384], __lasm_upper[384];

// Begins like glibc's, whose tables `isalpha_l` and the like read by themselves.
typedef struct {
    const u32 *rules[LC_KINDS];
    const unsigned short *class;
    const int *lower, *upper;
    int alphabet, utf8;
    char names[LC_KINDS][NAME];
} *locale_t;
__typeof__(*(locale_t)0) __lasm_c_locale = { .class = __lasm_class + 128, .lower = __lasm_lower + 128, .upper = __lasm_upper + 128 };
__typeof__(*(locale_t)0) __lasm_program_locale;
locale_t __lasm_locale_in_use = &__lasm_program_locale;
#define EVERYWHERE ((locale_t)-1)

INLINE void keep(locale_t l)
{
    memcpy(l->rules, __lasm_rules, sizeof l->rules);
    memcpy(l->names, __lasm_locale_names, sizeof l->names);
    l->alphabet = __lasm_alphabet;
    l->utf8 = __lasm_utf8;
}
INLINE void load(locale_t l)
{
    memcpy(__lasm_rules, l->rules, sizeof l->rules);
    memcpy(__lasm_locale_names, l->names, sizeof l->names);
    __lasm_alphabet = l->alphabet;
    __lasm_utf8 = l->utf8;
}
INLINE int is_c(void)
{
    long any = __lasm_alphabet | __lasm_utf8;
    for (int i = 0; i < LC_KINDS; i++)
        any |= (long)__lasm_rules[i];
    return !any;
}
locale_t uselocale(locale_t l)
{
    locale_t old = __lasm_locale_in_use;
    locale_t told = old == &__lasm_program_locale ? EVERYWHERE : old;
    if (l == EVERYWHERE)
        l = &__lasm_program_locale;
    // Most programs never leave the C locale, and each number a C++ stream prints comes by here.
    if (!l || l == old || l == &__lasm_c_locale && is_c())
        return told;
    keep(old);
    load(l);
    __lasm_locale_in_use = l;
    return told;
}
locale_t __uselocale(locale_t l) { return uselocale(l); }

INLINE locale_t fresh(void)
{
    locale_t l = malloc(sizeof *l);
    if (l)
        *l = __lasm_c_locale;
    return l;
}
locale_t newlocale(int mask, const char *name, locale_t base)
{
    if (!name || mask & ~((1 << LC_KINDS) - 1)) {
        __lasm_errno = INVALID;
        return 0;
    }
    locale_t l = base && base != &__lasm_c_locale ? base : fresh();
    if (!l)
        return 0;
    locale_t old = uselocale(l);
    int done = 1;
    for (int i = 0; i < LC_KINDS && done; i++)
        if (i != LC_ALL && (mask >> i & 1 || mask >> LC_ALL & 1))
            done = setlocale(i, name) != 0;
    keep(l);
    uselocale(old);
    if (done)
        return l;
    if (l != base) {
        for (int i = 0; i < LC_KINDS; i++)
            free((void *)l->rules[i]);
        free(l);
    }
    __lasm_errno = NO_ENTRY;
    return 0;
}
locale_t duplocale(locale_t from)
{
    locale_t l = fresh();
    if (!l)
        return 0;
    // One kind may have a name of its own, and each copy has its own rules to free.
    locale_t old = uselocale(from);
    char names[LC_KINDS][NAME];
    memcpy(names, __lasm_locale_names, sizeof names);
    uselocale(l);
    for (int i = 0; i < LC_KINDS; i++)
        if (i != LC_ALL && *names[i])
            setlocale(i, names[i]);
    keep(l);
    uselocale(old);
    return l;
}
void freelocale(locale_t l)
{
    if (!l || l == &__lasm_c_locale || l == EVERYWHERE)
        return;
    for (int i = 0; i < LC_KINDS; i++)
        free((void *)l->rules[i]);
    free(l);
}
locale_t __newlocale(int mask, const char *name, locale_t base) { return newlocale(mask, name, base); }
locale_t __duplocale(locale_t l) { return duplocale(l); }
void __freelocale(locale_t l) { freelocale(l); }

typedef __WCHAR_TYPE__ wchar;
#define PLACED(type, name, params, args)                                                                      \
    type name params;                                                                                          \
    __attribute__((noinline)) type name##_l(P params, locale_t l)                                              \
    {                                                                                                          \
        locale_t old = uselocale(l);                                                                           \
        type done = name args;                                                                                 \
        uselocale(old);                                                                                        \
        return done;                                                                                           \
    }                                                                                                          \
    type __##name##_l(P params, locale_t l) { return name##_l(A args, l); }
#define P(...) __VA_ARGS__
#define A(...) __VA_ARGS__
#define PLACED1(type, name, a) PLACED_(type, name, (a x), (x))
#define PLACED2(type, name, a, b) PLACED_(type, name, (a x, b y), (x, y))
#define PLACED3(type, name, a, b, c) PLACED_(type, name, (a x, b y, c z), (x, y, z))
#define PLACED4(type, name, a, b, c, d) PLACED_(type, name, (a x, b y, c z, d w), (x, y, z, w))
#define PLACED_(type, name, params, args) PLACED(type, name, params, args)

PLACED1(char *, nl_langinfo, int)
PLACED2(int, strcoll, const char *, const char *)
PLACED3(size_t, strxfrm, char *, const char *, size_t)
PLACED4(size_t, strftime, char *, size_t, const char *, const void *)
PLACED2(double, strtod, const char *, char **)
PLACED2(float, strtof, const char *, char **)
PLACED2(long double, strtold, const char *, char **)
PLACED2(int, strcasecmp, const char *, const char *)
PLACED3(int, strncasecmp, const char *, const char *, size_t)
PLACED2(int, wcscoll, const wchar *, const wchar *)
PLACED3(size_t, wcsxfrm, wchar *, const wchar *, size_t)
PLACED1(int, tolower, int)
PLACED1(int, toupper, int)
PLACED2(int, iswctype, unsigned, unsigned long)
PLACED1(unsigned, towlower, unsigned)
PLACED1(unsigned, towupper, unsigned)
PLACED1(int, isalnum, int)
PLACED1(int, isalpha, int)
PLACED1(int, isblank, int)
PLACED1(int, iscntrl, int)
PLACED1(int, isdigit, int)
PLACED1(int, isgraph, int)
PLACED1(int, islower, int)
PLACED1(int, isprint, int)
PLACED1(int, ispunct, int)
PLACED1(int, isspace, int)
PLACED1(int, isupper, int)
PLACED1(int, isxdigit, int)
PLACED1(int, iswalnum, unsigned)
PLACED1(int, iswalpha, unsigned)
PLACED1(int, iswblank, unsigned)
PLACED1(int, iswcntrl, unsigned)
PLACED1(int, iswdigit, unsigned)
PLACED1(int, iswgraph, unsigned)
PLACED1(int, iswlower, unsigned)
PLACED1(int, iswprint, unsigned)
PLACED1(int, iswpunct, unsigned)
PLACED1(int, iswspace, unsigned)
PLACED1(int, iswupper, unsigned)
PLACED1(int, iswxdigit, unsigned)

typedef __WCHAR_TYPE__ wide;
int mbtowc(wide *to, const char *from, size_t n);
size_t wcsftime(wide *to, size_t room, const wide *format, const void *t)
{
    size_t done = 0;
    for (const wide *f = format; *f;) {
        if (*f != '%') {
            if (done >= room)
                return 0;
            to[done++] = *f++;
            continue;
        }
        // One date at a time, as the text between them need not fit the locale's bytes.
        char one[40], made[1024];
        int n = 0;
        one[n++] = *f++;
        while (n < 38 && ((unsigned)(*f - '0') < 10 || *f == '-' || *f == '_' || *f == '^' || *f == '#' || *f == 'E' || *f == 'O'))
            one[n++] = *f++;
        if (*f && *f < 128)
            one[n++] = *f++;
        one[n] = 0;
        size_t size = strftime(made, sizeof made, one, t);
        for (size_t i = 0; i < size;) {
            wide c;
            int bytes = mbtowc(&c, made + i, size - i);
            if (bytes < 1) {
                c = (u8)made[i];
                bytes = 1;
            }
            if (done >= room)
                return 0;
            to[done++] = c;
            i += bytes;
        }
    }
    if (done >= room)
        return 0;
    to[done] = 0;
    return done;
}
PLACED4(size_t, wcsftime, wide *, size_t, const wide *, const void *)
