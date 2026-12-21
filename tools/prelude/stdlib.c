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

// Free ones are linked in the order of their addresses, so that neighbours join again.
typedef struct block {
    size_t size;
    struct block *next;
} block;

enum { HEAD = 16 };

block *__lasm_free;
char *__lasm_break;

INLINE block *head(void *p) { return (block *)((char *)p - HEAD); }

INLINE char *end_of(block *b) { return (char *)b + HEAD + b->size; }

__attribute__((noinline)) void __lasm_release(block *b)
{
    block *before = 0, *after = __lasm_free;
    while (after && after < b) {
        before = after;
        after = after->next;
    }
    b->next = after;
    if (after && end_of(b) == (char *)after) {
        b->size += HEAD + after->size;
        b->next = after->next;
    }
    if (!before) {
        __lasm_free = b;
    } else if (end_of(before) == (char *)b) {
        before->size += HEAD + b->size;
        before->next = b->next;
    } else {
        before->next = b;
    }
}

INLINE void split(block *b, size_t n)
{
    if (b->size - n < 2 * HEAD)
        return;
    block *rest = (block *)((char *)b + HEAD + n);
    rest->size = b->size - n - HEAD;
    b->size = n;
    __lasm_release(rest);
}

__attribute__((noinline)) int __lasm_grow(size_t n)
{
    if (!__lasm_break) {
        uptr at = call(SYS_BRK, 0, 0, 0);
        __lasm_break = (char *)((at + 15) & -(uptr)16);
    }
    size_t size = (n + HEAD + 0xFFFF) & -(size_t)0x10000;
    char *end = __lasm_break + size;
    if ((char *)call(SYS_BRK, (long)end, 0, 0) != end) {
        size = n + HEAD;
        end = __lasm_break + size;
        if ((char *)call(SYS_BRK, (long)end, 0, 0) != end)
            return 0;
    }
    block *b = (block *)__lasm_break;
    __lasm_break = end;
    b->size = size - HEAD;
    __lasm_release(b);
    return 1;
}

void *malloc(size_t n)
{
    if (n > 0x7FFFFFF0) {
        __lasm_errno = 12;
        return 0;
    }
    n = n ? (n + 15) & -(size_t)16 : 16;
    do {
        for (block **at = &__lasm_free; *at; at = &(*at)->next) {
            block *b = *at;
            if (b->size >= n) {
                *at = b->next;
                split(b, n);
                return (char *)b + HEAD;
            }
        }
    } while (__lasm_grow(n));
    __lasm_errno = 12;
    return 0;
}

void free(void *p)
{
    if (p)
        __lasm_release(head(p));
}

void *calloc(size_t n, size_t size)
{
    size_t all;
    if (__builtin_mul_overflow(n, size, &all))
        all = ~(size_t)0;
    void *p = malloc(all);
    return p ? memset(p, 0, all) : 0;
}

void *realloc(void *p, size_t n)
{
    if (!p)
        return malloc(n);
    if (!n) {
        free(p);
        return 0;
    }
    block *b = head(p);
    if (b->size >= n) {
        split(b, (n + 15) & -(size_t)16);
        return p;
    }
    void *q = malloc(n);
    if (q) {
        memcpy(q, p, b->size);
        free(p);
    }
    return q;
}

void *aligned_alloc(size_t to, size_t n)
{
    if (to <= 16)
        return malloc(n);
    char *p = malloc(n + to + 2 * HEAD);
    if (!p)
        return 0;
    if ((uptr)p % to) {
        char *q = (char *)(((uptr)p + 2 * HEAD + to - 1) & -(uptr)to);
        head(q)->size = end_of(head(p)) - q;
        head(p)->size = q - p - HEAD;
        free(p);
        p = q;
    }
    split(head(p), (n + 15) & -(size_t)16);
    return p;
}

void *memalign(size_t to, size_t n) { return aligned_alloc(to, n); }

int posix_memalign(void **at, size_t to, size_t n)
{
    void *p = aligned_alloc(to, n);
    if (!p)
        return 12;
    *at = p;
    return 0;
}

int abs(int a) { return a < 0 ? -(unsigned)a : a; }
long labs(long a) { return a < 0 ? -(unsigned long)a : a; }
i64 llabs(i64 a) { return a < 0 ? -(u64)a : a; }

void *reallocarray(void *p, size_t n, size_t size)
{
    size_t all;
    if (__builtin_mul_overflow(n, size, &all))
        all = ~(size_t)0;
    return realloc(p, all);
}
size_t malloc_usable_size(void *p) { return p ? head(p)->size : 0; }
int malloc_trim(size_t left) { return 0; }
int mallopt(int what, int value) { return 1; }
void *valloc(size_t n) { return aligned_alloc(4096, n); }
void *pvalloc(size_t n) { return aligned_alloc(4096, (n + 4095) & -(size_t)4096); }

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
