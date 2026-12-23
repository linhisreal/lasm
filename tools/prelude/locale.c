#include "base.h"

int strcmp(const char *a, const char *b);

// The C library's `struct lconv`, all of it for the C locale.
typedef struct {
    const char *point, *text[9];
    char number[14];
} conventions;
const conventions __lasm_conventions = {
    ".", { "", "", "", "", "", "", "", "", "" },
    { 127, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127 }
};
const conventions *localeconv(void) { return &__lasm_conventions; }

int __lasm_utf8;
// The kinds of rules set to C.UTF-8, a bit each. The text is UTF-8 in both locales.
int __lasm_locale;
enum { ALL = 6, EVERY = 0x1FBF };
char __lasm_locale_name[256];
char *strcpy(char *to, const char *from);
size_t strlen(const char *s);
char *getenv(const char *name);

const char __lasm_kinds[13][18] = { "LC_CTYPE", "LC_NUMERIC", "LC_TIME", "LC_COLLATE", "LC_MONETARY",
    "LC_MESSAGES", "LC_ALL", "LC_PAPER", "LC_NAME", "LC_ADDRESS", "LC_TELEPHONE", "LC_MEASUREMENT",
    "LC_IDENTIFICATION" };

INLINE char *locale_of(int kind)
{
    int set = __lasm_locale;
    if (kind != ALL)
        return set >> kind & 1 ? "C.UTF-8" : "C";
    if (!set || set == EVERY)
        return set ? "C.UTF-8" : "C";
    char *to = __lasm_locale_name;
    for (int i = 0; i < 13; i++) {
        if (i == ALL)
            continue;
        if (i)
            *to++ = ';';
        to += strlen(strcpy(to, __lasm_kinds[i]));
        *to++ = '=';
        to += strlen(strcpy(to, set >> i & 1 ? "C.UTF-8" : "C"));
    }
    return __lasm_locale_name;
}

// 1 for C.UTF-8, 0 for C and -1 for any other. No name at all is the environment's locale.
INLINE int locale_named(const char *name, int kind)
{
    if (!*name) {
        const char *set = getenv("LC_ALL");
        if (!set || !*set)
            set = getenv(__lasm_kinds[kind]);
        if (!set || !*set)
            set = getenv("LANG");
        name = set && *set ? set : "C.UTF-8";
    }
    if (!strcmp(name, "C") || !strcmp(name, "POSIX"))
        return 0;
    return strcmp(name, "C.UTF-8") && strcmp(name, "C.utf8") ? -1 : 1;
}

char *setlocale(int kind, const char *name)
{
    if ((unsigned)kind > 12)
        return 0;
    if (name) {
        int which = kind == ALL ? EVERY : 1 << kind;
        int utf8 = locale_named(name, kind);
        if (utf8 < 0)
            return 0;
        __lasm_locale = utf8 ? __lasm_locale | which : __lasm_locale & ~which;
        __lasm_utf8 = __lasm_locale & 1;
    }
    return locale_of(kind);
}

int strcoll(const char *a, const char *b) { return strcmp(a, b); }
