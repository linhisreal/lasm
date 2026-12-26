#include "stream.h"

void *memcpy(void *d, const void *s, size_t n);
void *memset(void *d, int c, size_t n);
size_t strlen(const char *s);
int fprintf(void *file, const char *format, ...);
int isspace(int c);

_Noreturn void _exit(int code)
{
    for (;;)
        call(SYS_EXIT, code, 0, 0);
}

_Noreturn void _Exit(int code) { _exit(code); }

hooks __lasm_hooks, *__lasm_last_hooks = &__lasm_hooks;

int __cxa_atexit(hook *f, void *with, void *library);
int atexit(void (*f)(void)) { return __cxa_atexit((hook *)f, 0, 0); }

void (*__lasm_on_end)(void);
_Noreturn void exit(int code)
{
    if (__lasm_on_end)
        __lasm_on_end();
    // A function that runs here may add more.
    for (hooks *last; last = __lasm_last_hooks, last->count || last->before;) {
        if (last->count) {
            last->count--;
            last->of[last->count].run(last->of[last->count].with);
        } else {
            __lasm_last_hooks = last->before;
        }
    }
    _exit(code);
}

void (*__lasm_on_abort)(void);
_Noreturn void abort(void)
{
    if (__lasm_on_abort)
        __lasm_on_abort();
    // A shell's number for a program that SIGABRT ended.
    _exit(ended_by(6));
}

_Noreturn void __assert_fail(const char *what, const char *file, unsigned line, const char *f)
{
    fprintf(stderr, "%s:%u: %s: Assertion `%s' failed.\n", file, line, f, what);
    abort();
}

__thread int __lasm_errno;
int *__errno_location(void) { return &__lasm_errno; }
int *__errno(void) { return &__lasm_errno; }

int abs(int a) { return a < 0 ? -(unsigned)a : a; }
long labs(long a) { return a < 0 ? -(unsigned long)a : a; }
i64 llabs(i64 a) { return a < 0 ? -(u64)a : a; }

#define DIVIDE(type, name, both)                                         \
    typedef struct {                                                     \
        type quot, rem;                                                  \
    } both;                                                              \
    both name(type a, type b) { return (both) { a / b, a % b }; }
DIVIDE(int, div, two_ints)
DIVIDE(long, ldiv, two_longs)
DIVIDE(i64, lldiv, two_wide)
DIVIDE(i64, imaxdiv, two_widest)
i64 imaxabs(i64 a) { return llabs(a); }

// Unlike `exit`, only what `at_quick_exit` was given runs, and nothing else.
void (*__lasm_quick[32])(void);
int __lasm_quick_count;
int at_quick_exit(void (*f)(void))
{
    if (__lasm_quick_count == 32)
        return -1;
    __lasm_quick[__lasm_quick_count++] = f;
    return 0;
}
int __cxa_at_quick_exit(void (*f)(void), void *library) { return at_quick_exit(f); }
_Noreturn void quick_exit(int code)
{
    while (__lasm_quick_count)
        __lasm_quick[--__lasm_quick_count]();
    _exit(code);
}

enum { SIGNED = 1, BINARY = 2 };

u64 __lasm_number(const char *s, char **end, int base, u64 most, int how)
{
    const char *p = s;
    int is_signed = how & SIGNED;
    while (isspace((u8)*p))
        p++;
    int minus = *p == '-', any = 0, over = 0;
    if (*p == '-' || *p == '+')
        p++;
    if ((base == 0 || base == 16) && *p == '0' && (p[1] | 32) == 'x') {
        int c = (u8)p[2];
        if (c - '0' < 10u || (c | 32) - 'a' < 6u) {
            p += 2;
            base = 16;
        }
    }
    if (how & BINARY && (base == 0 || base == 2) && *p == '0' && (p[1] | 32) == 'b'
        && p[2] - '0' < 2u) {
        p += 2;
        base = 2;
    }
    if (!base)
        base = *p == '0' ? 8 : 10;
    u64 n = 0;
    for (;; p++) {
        int c = (u8)*p;
        u32 digit = c - '0' < 10u ? c - '0' : (c | 32) - 'a' < 26u ? (c | 32) - 'a' + 10 : 99;
        if (digit >= (u32)base)
            break;
        any = 1;
        u64 next;
        over |= __builtin_mul_overflow(n, (u64)base, &next) || __builtin_add_overflow(next, digit, &n);
    }
    if (end)
        *end = (char *)(any ? p : s);
    u64 limit = is_signed ? most + minus : most;
    if (over || n > limit) {
        __lasm_errno = 34;
        return is_signed && minus ? -limit : limit;
    }
    return minus ? -n : n;
}

#define NUMBER(name, isoc23, type, most, how)            \
    type name(const char *s, char **end, int base)       \
    {                                                    \
        return __lasm_number(s, end, base, most, how);   \
    }                                                    \
    type isoc23(const char *s, char **end, int base)     \
    {                                                    \
        return __lasm_number(s, end, base, most, how | BINARY); \
    }
NUMBER(strtoll, __isoc23_strtoll, i64, ~0ULL >> 1, SIGNED)
NUMBER(strtoull, __isoc23_strtoull, u64, ~0ULL, 0)
NUMBER(strtoimax, __isoc23_strtoimax, i64, ~0ULL >> 1, SIGNED)
NUMBER(strtoumax, __isoc23_strtoumax, u64, ~0ULL, 0)
i64 strtoq(const char *s, char **end, int base) { return strtoll(s, end, base); }
u64 strtouq(const char *s, char **end, int base) { return strtoull(s, end, base); }
NUMBER(strtol, __isoc23_strtol, long, (unsigned long)-1 >> 1, SIGNED)
NUMBER(strtoul, __isoc23_strtoul, unsigned long, (unsigned long)-1, 0)
int atoi(const char *s) { return strtol(s, 0, 10); }
long atol(const char *s) { return strtol(s, 0, 10); }
i64 atoll(const char *s) { return strtoll(s, 0, 10); }

// glibc's numbers: x[i] = x[i - 3] + x[i - 31], begun by a multiplicative generator.
u32 __lasm_random[31];
u32 __lasm_random_at;

int rand(void);
void srand(unsigned seed)
{
    int x = seed ? seed : 1;
    for (int i = 0; i < 31; i++) {
        __lasm_random[i] = x;
        x = (i64)x * 16807 % 2147483647;
        if (x < 0)
            x += 2147483647;
    }
    __lasm_random_at = 3;
    for (int i = 0; i < 310; i++)
        rand();
}

int rand(void)
{
    if (!__lasm_random[0] && !__lasm_random[1])
        srand(1);
    u32 i = __lasm_random_at;
    u32 x = __lasm_random[i] += __lasm_random[i < 3 ? i + 28 : i - 3];
    __lasm_random_at = i == 30 ? 0 : i + 1;
    return x >> 1;
}

long random(void) { return rand(); }
void srandom(unsigned seed) { srand(seed); }
