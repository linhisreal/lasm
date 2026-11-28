#include "base.h"

int strcmp(const char *a, const char *b);
int strncmp(const char *a, const char *b, size_t n);
char *strcpy(char *to, const char *from);
char *stpcpy(char *to, const char *from);
size_t strlen(const char *s);
char *strchr(const char *s, int c);
char *strstr(const char *s, const char *find);
void *memcpy(void *to, const void *from, size_t n);
char *getenv(const char *name);
void free(void *p);
u8 *__lasm_whole_file(const char *path, long *size);
typedef __WCHAR_TYPE__ wchar;

extern int __lasm_errno;
const u32 *__lasm_rules[LC_KINDS];
int __lasm_alphabet;
// Whether characters are more than ASCII.
int __lasm_utf8;
// The name each kind of rule was set by, empty for "C".
enum { NAME = 32 };
char __lasm_locale_names[LC_KINDS][NAME];
char __lasm_locale_name[LC_KINDS * (NAME + 20)];

const char __lasm_kinds[LC_KINDS][18] = { "LC_CTYPE", "LC_NUMERIC", "LC_TIME", "LC_COLLATE", "LC_MONETARY",
    "LC_MESSAGES", "LC_ALL", "LC_PAPER", "LC_NAME", "LC_ADDRESS", "LC_TELEPHONE", "LC_MEASUREMENT",
    "LC_IDENTIFICATION" };

INLINE const char *name_of(int kind)
{
    const char *name = __lasm_locale_names[kind];
    return *name ? name : "C";
}
INLINE char *locale_of(int kind)
{
    if (kind != LC_ALL)
        return (char *)name_of(kind);
    int same = 1;
    for (int i = 1; i < LC_KINDS; i++)
        same &= i == LC_ALL || !strcmp(name_of(i), name_of(0));
    if (same)
        return (char *)name_of(0);
    char *to = __lasm_locale_name;
    for (int i = 0; i < LC_KINDS; i++) {
        if (i == LC_ALL)
            continue;
        if (i)
            *to++ = ';';
        to = stpcpy(to, __lasm_kinds[i]);
        *to++ = '=';
        to = stpcpy(to, name_of(i));
    }
    return __lasm_locale_name;
}

// Copies the name for a kind of rule: from the environment, or from a list of all kinds.
INLINE int locale_named(char *to, const char *name, int kind)
{
    if (!*name) {
        const char *set = getenv("LC_ALL");
        if (!set || !*set)
            set = getenv(__lasm_kinds[kind]);
        if (!set || !*set)
            set = getenv("LANG");
        name = set && *set ? set : "C.UTF-8";
    }
    size_t size = strlen(name);
    if (strchr(name, ';')) {
        size_t key = strlen(__lasm_kinds[kind]);
        while (strncmp(name, __lasm_kinds[kind], key) || name[key] != '=')
            if (!(name = strchr(name, ';')) || !*++name)
                return 0;
        name += key + 1;
        for (size = 0; name[size] && name[size] != ';';)
            size++;
    }
    if (size >= NAME)
        return 0;
    memcpy(to, name, size);
    to[size] = 0;
    if (!strcmp(to, "C") || !strcmp(to, "POSIX"))
        *to = 0;
    return 1;
}

// The locale's folder. The character set is written "utf8" there, in whatever way it was given.
__attribute__((noinline)) int __lasm_locale_folder(char *to, const char *name)
{
    to = stpcpy(to, "/usr/lib/locale/");
    for (; *name && *name != '.' && *name != '@'; name++) {
        if (*name == '/')
            return 0;
        *to++ = *name;
    }
    if (*name == '.') {
        const char *want = "utf8";
        for (name++; *name && *name != '@'; name++) {
            int c = *name | 32;
            if (c - 'a' < 26u || *name - '0' < 10u) {
                if (*want != (c - 'a' < 26u ? c : *name))
                    return 0;
                want++;
            }
        }
        if (*want)
            return 0;
        to = stpcpy(to, ".utf8");
    }
    if (strchr(name, '/'))
        return 0;
    strcpy(to, name);
    return 1;
}

INLINE int is_c(const char *name) { return !*name || !strcmp(name, "C.UTF-8") || !strcmp(name, "C.utf8"); }

INLINE const u32 *rules_of(const char *name, int kind)
{
    char path[2 * NAME + 40];
    if (!__lasm_locale_folder(path, name))
        return 0;
    char *end = path + strlen(path);
    *end++ = '/';
    end = stpcpy(end, __lasm_kinds[kind]);
    if (kind == LC_MESSAGES)
        strcpy(end, "/SYS_LC_MESSAGES");
    long size;
    const u32 *rules = (const u32 *)__lasm_whole_file(path, &size);
    if (rules && (size < 8 || size < 8 + 4 * (long)rules[1])) {
        free((void *)rules);
        return 0;
    }
    return rules;
}

INLINE int letters_of(const char *name)
{
    if (is_c(name))
        return 0;
    if (!strncmp(name, "tr_", 3) || !strncmp(name, "az_AZ", 5) || !strncmp(name, "crh_UA", 6)
        || !strncmp(name, "ku_TR", 5) || !strncmp(name, "tt_RU", 5) && strstr(name, "@iqtelif"))
        return 1;
    return strstr(name, "_ET") || strstr(name, "_ER") ? 2 : 0;
}

char *setlocale(int kind, const char *name)
{
    char names[LC_KINDS][NAME];
    const u32 *rules[LC_KINDS];
    if ((unsigned)kind >= LC_KINDS)
        return 0;
    if (!name)
        return locale_of(kind);
    int from = kind == LC_ALL ? 0 : kind, to = kind == LC_ALL ? LC_KINDS : kind + 1, at;
    for (at = from; at < to; at++) {
        rules[at] = 0;
        if (at == LC_ALL)
            continue;
        if (!locale_named(names[at], name, at))
            break;
        if (!is_c(names[at]) && !(rules[at] = rules_of(names[at], at)))
            break;
    }
    if (at < to) {
        while (at-- > from)
            free((void *)rules[at]);
        return 0;
    }
    for (at = from; at < to; at++) {
        if (at == LC_ALL)
            continue;
        free((void *)__lasm_rules[at]);
        __lasm_rules[at] = rules[at];
        strcpy(__lasm_locale_names[at], names[at]);
    }
    __lasm_utf8 = *__lasm_locale_names[LC_CTYPE] != 0;
    __lasm_alphabet = letters_of(__lasm_locale_names[LC_CTYPE]);
    return locale_of(kind);
}

// The C library's `struct lconv`.
typedef struct {
    const char *text[10];
    char number[14];
} conventions;
conventions __lasm_conventions;

INLINE const char *groups(const char *grouping) { return (u8)*grouping == 127 || (u8)*grouping == 255 ? "" : grouping; }

const conventions *localeconv(void)
{
    conventions *all = &__lasm_conventions;
    all->text[0] = point_text();
    for (int i = 1; i < 3; i++)
        all->text[i] = __lasm_rules[LC_NUMERIC] ? locale_text(LC_NUMERIC, i) : "";
    for (int i = 0; i < 7; i++)
        all->text[3 + i] = __lasm_rules[LC_MONETARY] ? locale_text(LC_MONETARY, i) : "";
    all->text[2] = groups(all->text[2]);
    all->text[7] = groups(all->text[7]);
    for (int i = 0; i < 14; i++) {
        int n = __lasm_rules[LC_MONETARY] ? *(const u8 *)locale_text(LC_MONETARY, i < 8 ? 7 + i : 8 + i) : 255;
        all->number[i] = n == 255 ? 127 : n;
    }
    return all;
}

const char __lasm_time_names[43][10] = { "Sun", "Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sunday", "Monday",
    "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday", "Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul",
    "Aug", "Sep", "Oct", "Nov", "Dec", "January", "February", "March", "April", "May", "June", "July",
    "August", "September", "October", "November", "December", "AM", "PM" };

// A text of LC_TIME, by its place in the file.
const char *__lasm_c_time_text(int item)
{
    // The names of months on their own are the usual ones.
    if (item >= 135)
        item -= 121;
    else if (item >= 111)
        item -= 85;
    if (item < 40)
        return __lasm_time_names[item];
    switch (item) {
    case 40: return "%a %b %e %H:%M:%S %Y";
    case 41: return "%m/%d/%y";
    case 42: return "%H:%M:%S";
    case 43: return "%I:%M:%S %p";
    case 108: return "%a %b %e %H:%M:%S %Z %Y";
    }
    return "";
}
const char *__lasm_time_text(int item)
{
    if (!__lasm_rules[LC_TIME])
        return __lasm_c_time_text(item);
    return item < __lasm_rules[LC_TIME][1] ? locale_text(LC_TIME, item) : "";
}

char *nl_langinfo(int item)
{
    unsigned kind = (unsigned)item >> 16;
    item &= 0xFFFF;
    if (kind >= LC_KINDS || kind == LC_ALL)
        return "";
    if (kind == LC_CTYPE && item == 14 && !__lasm_utf8)
        return "ANSI_X3.4-1968";
    if (kind == LC_CTYPE && item == 14)
        return "UTF-8";
    if (kind == LC_TIME)
        return (char *)__lasm_time_text(item);
    if (__lasm_rules[kind])
        return item < __lasm_rules[kind][1] ? (char *)locale_text(kind, item) : "";
    if (kind == LC_NUMERIC && !item)
        return ".";
    if (kind == LC_MESSAGES && item < 2)
        return item ? "^[nN]" : "^[yY]";
    return kind == LC_MONETARY && item == 15 ? "-" : "";
}

// The runtime knows how each locale sorts.
enum { COMPARE = 0xFFD, TRANSFORM = 0xFFC };

INLINE int sorts_as_c(void) { return !__lasm_rules[LC_COLLATE]; }
int strcoll(const char *a, const char *b)
{
    if (sorts_as_c())
        return strcmp(a, b);
    return call5(COMPARE, (long)__lasm_locale_names[LC_COLLATE], (long)a, (long)b, 1, 0);
}
size_t strxfrm(char *to, const char *s, size_t room)
{
    if (!sorts_as_c())
        return call5(TRANSFORM, (long)__lasm_locale_names[LC_COLLATE], (long)s, (long)to, room, 1);
    size_t n = strlen(s);
    if (room)
        memcpy(to, s, n < room ? n + 1 : room);
    return n;
}
int wcscmp(const wchar *a, const wchar *b);
size_t wcslen(const wchar *s);
int wcscoll(const wchar *a, const wchar *b)
{
    if (sorts_as_c())
        return wcscmp(a, b);
    return call5(COMPARE, (long)__lasm_locale_names[LC_COLLATE], (long)a, (long)b, 4, 0);
}
size_t wcsxfrm(wchar *to, const wchar *s, size_t room)
{
    if (!sorts_as_c())
        return call5(TRANSFORM, (long)__lasm_locale_names[LC_COLLATE], (long)s, (long)to, room, 4);
    size_t n = wcslen(s);
    if (room)
        memcpy(to, s, (n < room ? n + 1 : room) * sizeof *to);
    return n;
}

int snprintf(char *to, size_t size, const char *format, ...);
long __lasm_grouped(char *to, const char *digits, long n, const char *sizes, const char *between, int own);
typedef struct {
    va_list args;
} list;
typedef struct {
    char *at, *end;
} room;
INLINE long letters(const char *s)
{
    long n = 0;
    for (; *s; s++)
        n += (*s & 0xC0) != 0x80;
    return n;
}
__attribute__((noinline)) void __lasm_money_put(room *to, const char *s)
{
    for (; *s; s++, to->at++)
        if (to->at < to->end)
            *to->at = *s;
}
INLINE const char *money(int item) { return __lasm_rules[LC_MONETARY] ? locale_text(LC_MONETARY, item) : ""; }
INLINE int money_byte(int item, int usual)
{
    int n = __lasm_rules[LC_MONETARY] ? *(const u8 *)locale_text(LC_MONETARY, item) : 255;
    return n == 255 ? usual : n;
}
// How the sign and the name of the money stand around an amount.
typedef struct {
    const char *sign;
    int minus, first, space, place;
} shape;
INLINE void shape_of(shape *s, int minus, int international, int brackets)
{
    int from = (international ? 16 : 9) + 2 * minus;
    s->minus = minus;
    s->sign = money(5 + minus);
    if (minus && !*s->sign)
        s->sign = "-";
    s->first = money_byte(from, 1) != 0;
    s->space = money_byte(from + 1, 0);
    s->place = brackets ? 0 : money_byte((international ? 20 : 13) + minus, 1);
}
// The bytes before the amount.
INLINE long before_amount(const shape *s, long name)
{
    long n = s->place == 0 || s->place == 1 || s->first && s->place > 2 ? s->place ? (long)strlen(s->sign) : s->minus : 0;
    int space = s->place == 4 ? s->space : s->space == 1 || s->space && s->place % 2;
    return n + (s->first ? name + (space != 0) : 0);
}

long vstrfmon(char *to, size_t size, const char *f, va_list args)
{
    room o = { to, to + size };
    list l;
    __builtin_va_copy(l.args, args);
    for (; *f; f++) {
        char one[2] = { *f, 0 };
        if (*f != '%' || *++f == '%') {
            __lasm_money_put(&o, one);
            continue;
        }
        char fill = ' ';
        int grouped = 1, brackets = 0, named = 1, left = 0, is_long = 0;
        long width = 0, before = -1, after = -1;
        for (;; f++) {
            if (*f == '=' && f[1])
                fill = *++f;
            else if (*f == '^')
                grouped = 0;
            else if (*f == '(')
                brackets = 1;
            else if (*f == '!')
                named = 0;
            else if (*f == '-')
                left = 1;
            else if (*f != '+')
                break;
        }
        while (*f - '0' < 10u)
            width = width * 10 + *f++ - '0';
        if (*f == '#')
            for (before = 0, f++; *f - '0' < 10u;)
                before = before * 10 + *f++ - '0';
        if (*f == '.')
            for (after = 0, f++; *f - '0' < 10u;)
                after = after * 10 + *f++ - '0';
        if (*f == 'L') {
            is_long = 1;
            f++;
        }
        if (*f != 'i' && *f != 'n') {
            __lasm_errno = 22;
            return -1;
        }
        int international = *f == 'i', minus;
        if (after < 0)
            after = money_byte(international ? 7 : 8, 2);
        const char *format = is_long ? "%.*Lf" : "%.*f";
        long bytes;
        long double wide = 0;
        double amount = 0;
        if (is_long) {
            wide = __builtin_va_arg(l.args, long double);
            minus = __builtin_signbitl(wide) != 0;
            wide = minus ? -wide : wide;
            bytes = snprintf(0, 0, format, (int)after, wide);
        } else {
            amount = __builtin_va_arg(l.args, double);
            minus = __builtin_signbit(amount) != 0;
            amount = minus ? -amount : amount;
            bytes = snprintf(0, 0, format, (int)after, amount);
        }
        char digits[bytes + 1], text[5 * bytes + 1];
        if (is_long)
            snprintf(digits, bytes + 1, format, (int)after, wide);
        else
            snprintf(digits, bytes + 1, format, (int)after, amount);
        const char *sizes = grouped ? money(4) : "", *between = money(3), *point = money(2);
        long whole = after ? bytes - after - (long)strlen(point_text()) : bytes;
        int odd = *digits - '0' >= 10u;
        long shown = odd ? bytes : __lasm_grouped(text, digits, whole, sizes, between, 0);
        if (odd)
            strcpy(text, digits);
        text[shown] = 0;
        char symbol[8] = "", gap[2] = " ";
        const char *name = money(international ? 0 : 1);
        if (international && *name) {
            memcpy(symbol, name, 3);
            name = symbol;
            *gap = money(0)[3];
        }
        long length = strlen(name);
        if (!named)
            name = "";
        shape is, other;
        shape_of(&is, minus, international, brackets);
        shape_of(&other, !minus, international, brackets);
        char *start = o.at;
        long pad = 0;
        if (before >= 0) {
            for (long n = 1, all = before; n < all; n++)
                before += splits(sizes, n);
            pad = before_amount(&other, length) - before_amount(&is, length);
            while (pad-- > 0)
                __lasm_money_put(&o, " ");
        }
        if (is.place == 0 && minus)
            __lasm_money_put(&o, "(");
        if (is.first) {
            if (is.place == 1 || is.place == 3) {
                __lasm_money_put(&o, is.sign);
                if (is.space == 2)
                    __lasm_money_put(&o, " ");
            }
            __lasm_money_put(&o, name);
            if (is.place == 4) {
                if (named && is.space == 2)
                    __lasm_money_put(&o, gap);
                __lasm_money_put(&o, is.sign);
                if (is.space == 1)
                    __lasm_money_put(&o, " ");
            } else if (named && is.space == 1) {
                __lasm_money_put(&o, gap);
            }
        } else if (is.place == 1) {
            __lasm_money_put(&o, is.sign);
        }
        one[0] = fill;
        for (long blank = before - letters(text); blank > 0; blank--)
            __lasm_money_put(&o, one);
        __lasm_money_put(&o, text);
        if (after && !odd) {
            __lasm_money_put(&o, *point ? point : point_text());
            __lasm_money_put(&o, digits + bytes - after);
        }
        if (!is.first) {
            if (is.place == 3) {
                if (is.space == 1)
                    __lasm_money_put(&o, " ");
                __lasm_money_put(&o, is.sign);
            }
            if (named) {
                if (is.space == (is.place == 3 ? 2 : 1))
                    __lasm_money_put(&o, gap);
                __lasm_money_put(&o, name);
            }
            if (is.place == 4) {
                if (is.space == 2)
                    __lasm_money_put(&o, " ");
                __lasm_money_put(&o, is.sign);
            }
        }
        if (is.place == 2) {
            if (is.space == 2)
                __lasm_money_put(&o, " ");
            __lasm_money_put(&o, is.sign);
        }
        if (is.place == 0 && minus)
            __lasm_money_put(&o, ")");
        long blank = width - (o.at - start);
        if (blank > 0) {
            char *old = o.at;
            for (long i = 0; i < blank; i++)
                __lasm_money_put(&o, " ");
            if (!left && o.at <= o.end)
                for (; old > start; old--) {
                    old[blank - 1] = old[-1];
                    old[-1] = ' ';
                }
        }
        if (o.at >= o.end)
            break;
    }
    if (o.at >= o.end) {
        __lasm_errno = 7;
        return -1;
    }
    *o.at = 0;
    return o.at - to;
}
long strfmon(char *to, size_t size, const char *format, ...)
{
    va_list args;
    __builtin_va_start(args, format);
    long n = vstrfmon(to, size, format, args);
    __builtin_va_end(args);
    return n;
}
