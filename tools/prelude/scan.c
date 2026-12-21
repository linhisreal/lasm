#include "stream.h"

int isspace(int c);
void *realloc(void *p, size_t n);
void free(void *p);
extern __thread int __lasm_errno;

// The digits past `KEPT` can only break a tie, so one digit stands for them.
#if __LDBL_MANT_DIG__ == 53
enum { KEPT = 780, WORDS = 100 };
#else
enum { KEPT = 11570, WORDS = 1300 };
#endif

#if defined(__arm__) || defined(__aarch64__)
#define ARM
#endif

enum { ENDLESS = 0x7FFFFFFF };

// A binary format: the bits of its mantissa and the exponent of its smallest number.
typedef struct {
    int bits;
    int least;
    int most;
} format;

typedef struct {
    int n;
    u32 w[WORDS];
} big;

INLINE void scale(big *b, u32 by, u32 plus)
{
    u64 carry = plus;
    for (int i = 0; i < b->n; i++) {
        carry += (u64)b->w[i] * by;
        b->w[i] = carry;
        carry >>= 32;
    }
    if (carry)
        b->w[b->n++] = carry;
}

__attribute__((noinline)) void __lasm_fives(big *b, int n)
{
    for (; n >= 13; n -= 13)
        scale(b, 1220703125, 0);
    u32 last = 1;
    while (n--)
        last *= 5;
    scale(b, last, 0);
}

INLINE int length(const big *b) { return 32 * b->n - __builtin_clz(b->w[b->n - 1]); }

__attribute__((noinline)) void __lasm_raise(big *b, int by)
{
    int words = by / 32, left = by % 32;
    b->w[b->n] = 0;
    for (int i = b->n; i >= 0; i--)
        b->w[i + words] = b->w[i] << left | (left && i ? b->w[i - 1] >> (32 - left) : 0);
    for (int i = 0; i < words; i++)
        b->w[i] = 0;
    b->n += words + (b->w[b->n + words] != 0);
}

INLINE int step(big *a, const big *b, int n)
{
    // Both have room for `n` words.
    int i = n - 1;
    while (i > 0 && a->w[i] == b->w[i])
        i--;
    int fits = a->w[i] >= b->w[i];
    u32 borrow = 0, carry = 0;
    for (i = 0; i < n; i++) {
        u32 x = a->w[i];
        if (fits) {
            u64 left = (u64)x - b->w[i] - borrow;
            x = left;
            borrow = left >> 63;
        }
        a->w[i] = x << 1 | carry;
        carry = x >> 31;
    }
    return fits;
}

INLINE void raise_with(float a, float b)
{
    // Raises the processor's exceptions as the arithmetic would: inexact, and overflow or underflow.
    volatile float x = a, y = b;
    x = x * y;
}
#define HUGE 0x1p127f
#define TINY 0x1p-126f

INLINE int too_large(const format *f, u32 *m, int lean)
{
    // Infinity, or the largest number when rounding goes the other way.
    __lasm_errno = 34;
    raise_with(HUGE, HUGE);
    if (lean >= 0)
        return ENDLESS;
    for (int i = 0; i < 4; i++) {
        int bits = f->bits - 32 * i;
        m[i] = bits <= 0 ? 0 : bits >= 32 ? -1 : (1u << bits) - 1;
    }
    return f->most;
}
INLINE int too_small(const format *f, u32 *m, int lean)
{
    __lasm_errno = 34;
    raise_with(TINY, TINY);
    m[0] = lean > 0;
    return f->least;
}

__attribute__((noinline)) int __lasm_round(big *a, big *b, int e, const format *f, u32 *m, int lean)
{
    // The mantissa goes to `m`, and its exponent or `ENDLESS` comes back.
    int apart = length(a) - length(b);
    if (apart < 0)
        __lasm_raise(a, -apart);
    else
        __lasm_raise(b, apart);
    e += apart;
    int n = a->n > b->n ? a->n : b->n;
    while (a->n <= n)
        a->w[a->n++] = 0;
    while (b->n <= n)
        b->w[b->n++] = 0;
    n++;
    if (!step(a, b, n)) {
        step(a, b, n);
        e--;
    }
    // The first bit is 2^e, and one bit after those kept decides how to round.
    m[0] = m[1] = m[2] = m[3] = 0;
    int keep = f->bits, tiny = e < f->least;
    if (tiny)
        keep -= f->least - e;
    if (keep < 0)
        return too_small(f, m, lean);
    int half = 1;
    for (int i = 0; i < keep; i++) {
        m[3] = m[3] << 1 | m[2] >> 31;
        m[2] = m[2] << 1 | m[1] >> 31;
        m[1] = m[1] << 1 | m[0] >> 31;
        m[0] = m[0] << 1 | half;
        half = step(a, b, n);
    }
    int after = step(a, b, n);
    u32 rest = after;
    for (int i = 0; i < n; i++)
        rest |= a->w[i];
    int cut = half || rest;
    if (cut)
        raise_with(1 + 0x1p-20f, 1 + 0x1p-20f);
    if (lean ? lean > 0 && cut : half && (rest || m[0] & 1))
        for (int i = 0; i < 4 && !++m[i]; i++)
            ;
    int small = tiny;
#ifndef ARM
    // x86 and RISC-V ask whether it is still tiny when rounded with all its bits.
    if (m[(f->bits - 1) / 32] >> (f->bits - 1) % 32 & 1 && half && (lean > 0 ? rest : after))
        small = 0;
#endif
    if (small && cut) {
        __lasm_errno = 34;
        raise_with(TINY, TINY);
    }
    // A mantissa that got one bit more moves the exponent up when the two are added.
    if (e + (int)(m[f->bits / 32] >> f->bits % 32 & 1) > f->most)
        return too_large(f, m, lean);
    return tiny ? f->least : e;
}

enum { NOTHING, FINITE, INFINITE, NOT_A_NUMBER };

typedef struct {
    int kind;
    int minus;
    int e;
    u32 m[4];
    const char *end;
} number;

INLINE int lower(int c) { return c - 'A' < 26u ? c + 32 : c; }

INLINE int word(const char *s, const char *end, const char *name)
{
    int n = 0;
    while (name[n] && s + n < end && lower((u8)s[n]) == name[n])
        n++;
    return n;
}

#define AT(p) ((p) < stop ? (u8)*(p) : 0)

INLINE int digit_of(int c, int hex)
{
    if (c - '0' < 10u)
        return c - '0';
    return hex && lower(c) - 'a' < 6u ? lower(c) - 'a' + 10 : -1;
}

INLINE void payload(const char *s, const char *stop, u32 *m)
{
    u64 n = 0;
    int base = 10, full = 0;
    if (AT(s) == '0') {
        base = lower(AT(s + 1)) == 'x' ? 16 : 8;
        s += base == 16 ? 2 : 1;
        if (base == 16 && s == stop)
            return;
    }
    for (; s < stop; s++) {
        int d = digit_of(*(u8 *)s, 1);
        if (d < 0 || d >= base)
            return;
        full |= n > (-1ULL - d) / base;
        n = n * base + d;
    }
    if (full) {
        __lasm_errno = 34;
        n = -1;
    }
    m[0] = n;
    m[1] = n >> 32;
}

__attribute__((noinline)) int __lasm_next_is(const char *p, const char *stop, const char *text)
{
    int n = 0;
    while (text[n] && AT(p + n) == (u8)text[n])
        n++;
    return text[n] ? 0 : n;
}

__attribute__((noinline)) void __lasm_read(const char *s, const char *stop, const format *f, number *r)
{
    const char *p = s, *point = point_text();
    int point_size;
    r->kind = NOTHING;
    r->end = s;
    r->minus = AT(p) == '-';
    if (AT(p) == '-' || AT(p) == '+')
        p++;
    int n = word(p, stop, "infinity");
    if (n >= 3) {
        r->kind = INFINITE;
        r->end = p + (n == 8 ? 8 : 3);
        return;
    }
    if (word(p, stop, "nan") == 3) {
        r->kind = NOT_A_NUMBER;
        r->m[0] = r->m[1] = 0;
        r->end = p += 3;
        if (AT(p) == '(') {
            do
                p++;
            while (AT(p) == '_' || digit_of(AT(p), 0) >= 0 || lower(AT(p)) - 'a' < 26u);
            if (AT(p) == ')') {
                payload(r->end + 1, p, r->m);
                r->end = p + 1;
            }
        }
        return;
    }
    int hex = 0;
    if (AT(p) == '0' && lower(AT(p + 1)) == 'x') {
        hex = digit_of(AT(p + 2 + (AT(p + 2) == (u8)*point ? __lasm_next_is(p + 2, stop, point) : 0)), 1) >= 0;
        p += 2 * hex;
    }
    big a, b;
    a.n = 0;
    int any = 0, dot = 0, digits = 0, places = 0, more = 0;
    u32 part = 0, unit = 1;
    for (;; p++) {
        int c = AT(p);
        if (c == (u8)*point && !dot && (point_size = point[1] ? __lasm_next_is(p, stop, point) : 1)) {
            dot = 1;
            p += point_size - 1;
            continue;
        }
        int d = digit_of(c, hex);
        if (d < 0)
            break;
        any = 1;
        if (digits || d)
            digits++;
        if (digits > KEPT) {
            more |= d;
            places += !dot;
            continue;
        }
        places -= dot;
        part = part * (hex ? 16 : 10) + d;
        unit *= hex ? 16 : 10;
        if (unit == (hex ? 1u << 28 : 1000000000)) {
            scale(&a, unit, part);
            part = 0;
            unit = 1;
        }
    }
    if (!any)
        return;
    if (unit != 1)
        scale(&a, unit, part);
    if (more) {
        scale(&a, hex ? 16 : 10, 1);
        places--;
    }
    r->end = p;
    int e = 0;
    if (lower(AT(p)) == (hex ? 'p' : 'e')) {
        p++;
        int minus = AT(p) == '-', some = 0;
        if (minus || AT(p) == '+')
            p++;
        for (; digit_of(AT(p), 0) >= 0; p++) {
            some = 1;
            if (e < 100000000)
                e = e * 10 + *p - '0';
        }
        if (some)
            r->end = p;
        if (minus)
            e = -e;
    }
    r->kind = FINITE;
    r->e = f->least;
    r->m[0] = r->m[1] = r->m[2] = r->m[3] = 0;
    if (!a.n)
        return;
    b.n = b.w[0] = 1;
    int two = hex ? e + 4 * places : e + places;
    // Digits before the point, to give up on what is far out of range.
    int size = hex ? two / 4 + digits : two + digits;
    int lean = leaning(r->minus);
    if (size > f->most / 3) {
        r->e = too_large(f, r->m, lean);
        return;
    }
    if (size < f->least / 3 - 20) {
        r->e = too_small(f, r->m, lean);
        return;
    }
    if (!hex && two)
        __lasm_fives(two > 0 ? &a : &b, two > 0 ? two : -two);
    r->e = __lasm_round(&a, &b, two, f, r->m, lean);
}

const format __lasm_formats[4] = {
    { 24, -126, 127 },
    { 53, -1022, 1023 },
    { __LDBL_MANT_DIG__, __LDBL_MIN_EXP__ - 1, __LDBL_MAX_EXP__ - 1 },
    { 113, -16382, 16383 },
};

INLINE float to_float(const number *r)
{
    union {
        u32 u;
        float f;
    } v = { 0 };
    if (r->kind == INFINITE || r->kind == FINITE && r->e == ENDLESS)
        v.u = 0x7F800000;
    else if (r->kind == NOT_A_NUMBER)
        v.u = 0x7FC00000 | r->m[0] & 0x3FFFFF;
    else if (r->kind == FINITE)
        v.u = ((u32)(r->e + 126) << 23) + r->m[0];
    v.u |= (u32)r->minus << 31;
    return v.f;
}

INLINE double to_double(const number *r)
{
    union {
        u64 u;
        double d;
    } v = { 0 };
    if (r->kind == INFINITE || r->kind == FINITE && r->e == ENDLESS)
        v.u = 0x7FFULL << 52;
    else if (r->kind == NOT_A_NUMBER)
        v.u = 0xFFFULL << 51 | ((u64)r->m[1] << 32 | r->m[0]) & (1ULL << 51) - 1;
    else if (r->kind == FINITE)
        v.u = ((u64)(r->e + 1022) << 52) + ((u64)r->m[1] << 32 | r->m[0]);
    v.u |= (u64)r->minus << 63;
    return v.d;
}

#if __LDBL_MANT_DIG__ != 53
#if __LDBL_MANT_DIG__ == 64
typedef __float128 quad;
#else
typedef long double quad;
#endif
INLINE quad to_quad(const number *r)
{
    union {
        u32 w[4];
        quad d;
    } v = { { 0 } };
    u32 top = 0;
    if (r->kind == FINITE && r->e != ENDLESS) {
        for (int i = 0; i < 3; i++)
            v.w[i] = r->m[i];
        top = ((u32)(r->e + 16382) << 16) + r->m[3];
    } else if (r->kind) {
        top = 0x7FFF0000;
        if (r->kind == NOT_A_NUMBER) {
            top |= 0x8000;
            v.w[0] = r->m[0];
            v.w[1] = r->m[1];
        }
    }
    v.w[3] = top | (u32)r->minus << 31;
    return v.d;
}
#endif

INLINE long double to_long(const number *r)
{
#if __LDBL_MANT_DIG__ == 53
    return to_double(r);
#elif __LDBL_MANT_DIG__ == 64
    union {
        u32 w[4];
        long double d;
    } v = { { 0 } };
    u32 top = 0;
    if (r->kind == FINITE && r->e != ENDLESS)
        top = r->e + 16382;
    else if (r->kind)
        top = 0x7FFF;
    if (r->kind == FINITE && r->e != ENDLESS) {
        v.w[0] = r->m[0];
        v.w[1] = r->m[1] | r->m[2] << 31;
        top += (r->m[1] >> 31) + 2 * r->m[2];
    } else if (top) {
        v.w[0] = r->kind == NOT_A_NUMBER ? r->m[0] : 0;
        v.w[1] = r->kind == NOT_A_NUMBER ? 0xC0000000 | r->m[1] : 0x80000000;
    }
    v.w[2] = top | r->minus << 15;
    return v.d;
#else
    return to_quad(r);
#endif
}

#define NUMBER(type, name, which, make)                               \
    type name(const char *s, char **end)                              \
    {                                                                 \
        const char *from = s;                                         \
        while (isspace((u8)*from))                                    \
            from++;                                                   \
        number r;                                                     \
        __lasm_read(from, (const char *)-1, &__lasm_formats[which], &r); \
        if (end)                                                      \
            *end = (char *)(r.kind ? r.end : s);                      \
        return r.kind ? make(&r) : 0;                                 \
    }
NUMBER(float, strtof, 0, to_float)
NUMBER(double, strtod, 1, to_double)
NUMBER(long double, strtold, 2, to_long)
NUMBER(float, strtof32, 0, to_float)
NUMBER(double, strtof64, 1, to_double)
NUMBER(double, strtof32x, 1, to_double)
#if __LDBL_MANT_DIG__ != 53
NUMBER(long double, strtof64x, 2, to_long)
NUMBER(quad, strtof128, 3, to_quad)
#endif
#undef NUMBER

#define NAN(type, name, which, make)            \
    type name(const char *text)                 \
    {                                           \
        number r = { NOT_A_NUMBER };            \
        const char *stop = text;                \
        while (*stop)                           \
            stop++;                             \
        r.m[0] = r.m[1] = 0;                    \
        payload(text, stop, r.m);               \
        return make(&r);                        \
    }
NAN(float, nanf, 0, to_float)
NAN(double, nan, 1, to_double)
NAN(long double, nanl, 2, to_long)
#undef NAN
double atof(const char *s) { return strtod(s, 0); }

typedef struct {
    va_list args;
} list;

INLINE void put(void *to, u64 n, int size)
{
    if (size == 8)
        *(u64 *)to = n;
    else if (size == 4)
        *(u32 *)to = n;
    else if (size == 2)
        *(unsigned short *)to = n;
    else
        *(u8 *)to = n;
}

// At most one character past what is used is ever taken from a stream.
typedef __WCHAR_TYPE__ wchar;
size_t mbrtowc(wchar *to, const char *s, size_t n, void *state);
typedef struct source source;
struct source {
    const char *text;
    size_t at;
    size_t have;
    size_t room;
    void *file;
    int (*more)(source *);
    // Whether widths and `%n` count characters and not bytes.
    int wide;
};

INLINE int peek(source *s)
{
    if (s->more)
        return s->at < s->have ? (u8)s->text[s->at] : s->more(s);
    int c = (u8)s->text[s->at];
    return c ? c : -1;
}

INLINE void blanks(source *s)
{
    while (isspace(peek(s)))
        s->at++;
}

INLINE int near(source *s, size_t left)
{
    // 0 when `left` says that there may be no more.
    int c = left ? peek(s) : 0;
    return c < 0 ? 0 : lower(c);
}

#define TAKE() (left--, ++s->at)

__attribute__((noinline)) int __lasm_gap(source *s, size_t *left, const char *text)
{
    size_t start = s->at;
    if (!*text || near(s, *left) != (u8)*text)
        return 0;
    while (*text && near(s, *left) == (u8)*text) {
        text++;
        s->at++;
        --*left;
    }
    if (*text) {
        *left += s->at - start;
        s->at = start;
    }
    return !*text;
}

__attribute__((noinline)) int __lasm_own_digit(source *s, size_t *left)
{
    for (int d = 0; d < 10; d++)
        if (__lasm_gap(s, left, own_digit(d)))
            return 1;
    return 0;
}
__attribute__((noinline)) char *__lasm_plain(char *to, const char *from, const char *stop)
{
    while (from < stop) {
        int d = 0, size = 0;
        while (d < 10 && !(size = __lasm_next_is(from, stop, own_digit(d))))
            d++;
        *to++ = d < 10 ? '0' + d : *from;
        from += d < 10 ? size : 1;
    }
    return to;
}

__attribute__((noinline)) size_t __lasm_ungroup(char *to, const char *from, const char *stop, int checked)
{
    // Stops where the locale wouldn't have written them so.
    const char *between = between_text(), *sizes = groups_text();
    long more = 0;
    while (between[more])
        more++;
    if ((u8)*sizes - 1 >= 126u) {
        const char *p = from;
        while (p < stop && !__lasm_next_is(p, stop, between))
            p++;
        stop = p;
        checked = 0;
    }
    while (checked && stop > from) {
        // Finds the last group, then checks the ones before it.
        const char *p = stop, *size = sizes;
        long n = 0;
        while (p > from && !(p - from >= more && __lasm_next_is(p - more, stop, between))) {
            p--;
            n++;
        }
        if (p == from)
            break;
        if (n != *size) {
            stop = n > *size ? p + *size : p - more;
            continue;
        }
        const char *shorter = p - more;
        int right = 1;
        while (right && p > from) {
            p -= more;
            if (size[1])
                size++;
            // No more groups may follow a byte that is no size.
            int open = (u8)*size - 1 >= 126u;
            for (n = 0; p > from && !(p - from >= more && __lasm_next_is(p - more, stop, between)); n++)
                p--;
            right = p == from ? open || n <= *size : !open && n == *size;
        }
        if (right)
            break;
        stop = shorter;
    }
    size_t n = 0;
    while (from < stop) {
        int gap = __lasm_next_is(from, stop, between);
        if (gap)
            from += gap;
        else
            to[n++] = *from++;
    }
    return n;
}

__attribute__((noinline)) int __lasm_apart(source *s, size_t left, const char *between, int own, u64 most,
    u64 *value)
{
    // 4, with 1 if there are any digits and 2 if they are more than `most`.
    size_t from = s->at;
    // The first digit says whether they are the locale's own.
    own = own && digit_of(near(s, left), 0) < 0;
    while (digit_of(near(s, left), 0) >= 0 && (TAKE(), 1) || __lasm_gap(s, &left, between)
        || own && __lasm_own_digit(s, &left))
        ;
    char plain[s->at - from + 1], digits[s->at - from + 1];
    char *plain_end = __lasm_plain(plain, s->text + from, s->text + s->at);
    // As in glibc, only a separator of one byte has its places checked.
    size_t n = __lasm_ungroup(digits, plain, plain_end, !between[0] || !between[1]);
    int result = 4 | n != 0;
    u64 all = 0;
    for (size_t i = 0; i < n; i++) {
        u64 next;
        if (__builtin_mul_overflow(all, 10ULL, &next) || __builtin_add_overflow(next, (u64)(digits[i] - '0'), &next)
            || next > most)
            result |= 2;
        all = next;
    }
    *value = all;
    return result;
}

INLINE int whole(source *s, size_t left, int c, int size, int binary, const char *between, int own, u64 *value)
{
    int is_signed = c == 'd' || c == 'i', minus = near(s, left) == '-', some = 0, over = 0;
    u32 base = c == 'i' ? 0 : c == 'o' ? 8 : c == 'x' || c == 'p' ? 16 : c == 'b' ? 2 : 10;
    if (minus || near(s, left) == '+')
        TAKE();
    if (near(s, left) == '0') {
        some = 1;
        TAKE();
        int x = near(s, left);
        if (x == 'x' && (base == 0 || base == 16)) {
            base = 16;
            TAKE();
        } else if (x == 'b' && binary && (base == 0 || base == 2)) {
            base = 2;
            TAKE();
        } else if (!base) {
            base = 8;
        }
    }
    if (!base)
        base = 10;
    u64 n = 0, wide = size == 8 || sizeof(long) == 8 ? ~0ULL : 0xFFFFFFFF;
    u64 most = is_signed ? (wide >> 1) + minus : wide;
    int apart = (*between || own) && base == 10 ? __lasm_apart(s, left, between, own, most, &n) : 0;
    some |= apart & 1;
    over = apart >> 1 & 1;
    for (; !apart; TAKE()) {
        int d = digit_of(near(s, left), 1);
        if (d < 0 || d >= base)
            break;
        some = 1;
        u64 next;
        if (__builtin_mul_overflow(n, (u64)base, &next) || __builtin_add_overflow(next, (u64)d, &next)
            || next > most)
            over = 1;
        n = next;
    }
    if (over) {
        __lasm_errno = 34;
        n = most;
    }
    *value = minus && !(over && !is_signed) ? -n : n;
    return some;
}

INLINE size_t match(source *s, size_t left, const char *name)
{
    while (*name && near(s, left) == *name) {
        name++;
        TAKE();
    }
    return *name ? 0 : left + 1;
}

__attribute__((noinline)) int __lasm_among(source *s, size_t *left, const char *between, int own)
{
    return __lasm_gap(s, left, between) ? 1 : own && __lasm_own_digit(s, left) ? 2 : 0;
}

__attribute__((noinline)) int __lasm_float_text(source *s, size_t left, const char *between, int own, size_t *whole)
{
    // The exponent may lack its digits.
    int c = near(s, left);
    *whole = s->at;
    if (c == '-' || c == '+') {
        TAKE();
        c = near(s, left);
    }
    if (c == 'n')
        return match(s, left, "nan") != 0;
    if (c == 'i') {
        left = match(s, left, "inf");
        return left && (near(s, left - 1) != 'i' || match(s, left - 1, "inity"));
    }
    int hex = 0, some = 0, dot = 0;
    if (c == '0') {
        some = 1;
        TAKE();
        if (near(s, left) == 'x') {
            hex = 1;
            some = 0;
            TAKE();
        }
    }
    const char *point = point_text();
    int apart = *between || own, among;
    for (;;) {
        c = near(s, left);
        if (digit_of(c, hex) >= 0) {
            some = 1;
        } else if (c == (u8)*point && !dot && (!point[1] ? TAKE() : __lasm_gap(s, &left, point))) {
            dot = 1;
            *whole = s->at;
            continue;
        } else if (apart && !hex && (among = __lasm_among(s, &left, dot ? "" : between, own))) {
            some |= among > 1;
            continue;
        } else {
            break;
        }
        TAKE();
    }
    if (!dot)
        *whole = s->at;
    if (some && c == (hex ? 'p' : 'e')) {
        TAKE();
        c = near(s, left);
        if (c == '-' || c == '+')
            TAKE();
        while (digit_of(near(s, left), 0) >= 0 && (TAKE(), 1) || own && __lasm_own_digit(s, &left))
            ;
    }
    return some;
}

__attribute__((noinline)) void __lasm_ungrouped(const char *from, const char *whole, const char *end, const format *f, number *r)
{
    char text[end - from + 1], plain[end - from + 1];
    char *middle = __lasm_plain(plain, from, whole);
    end = __lasm_plain(middle, whole, end);
    from = plain;
    whole = middle;
    size_t n = 0;
    while (from < end && digit_of((u8)*from, 0) < 0)
        text[n++] = *from++;
    size_t point = 0;
    while (point_text()[point])
        point++;
    if (from < end && whole > from) {
        const char *stop = whole - from >= point && __lasm_next_is(whole - point, whole, point_text()) ? whole - point : whole;
        size_t digits = 0;
        for (const char *p = from; p < stop; p++)
            digits += digit_of((u8)*p, 0) >= 0;
        size_t some = __lasm_ungroup(text + n, from, stop, 1);
        n += some;
        // What follows digits in wrong groups doesn't count.
        from = some == digits ? stop : end;
    }
    while (from < end)
        text[n++] = *from++;
    __lasm_read(text, text + n, f, r);
}

INLINE void *target(list *l, int which)
{
    if (!which)
        return __builtin_va_arg(l->args, void *);
    list from;
    void *to;
    __builtin_va_copy(from.args, l->args);
    do
        to = __builtin_va_arg(from.args, void *);
    while (--which);
    return to;
}

INLINE int in_set(const char *f, const char *end, int c)
{
    // `f` is after the set's bracket.
    int not = *f == '^';
    f += not;
    for (const char *start = f; f < end; f++) {
        if (*f == '-' && f > start && f + 1 < end) {
            if ((u8)f[-1] <= c && c <= (u8)f[1])
                return !not;
        } else if ((u8)*f == c) {
            return !not;
        }
    }
    return not;
}

INLINE size_t counted(const source *s)
{
    size_t n = s->at;
    if (s->wide)
        for (size_t i = 0; i < s->at; i++)
            n -= (s->text[i] & 0xC0) == 0x80;
    return n;
}

__attribute__((noinline)) int __lasm_scan(source *s, const char *f, list *l, int binary)
{
    int done = 0;
    for (; *f; f++) {
        if (isspace((u8)*f)) {
            blanks(s);
            continue;
        }
        if (*f != '%') {
            int c = peek(s);
            if (c != (u8)*f)
                return c >= 0 || done ? done : -1;
            s->at++;
            continue;
        }
        f++;
        int skip = 0, size = 4, longer = 0, own = 0, which = 0, makes = 0;
        const char *after = f;
        while (*after - '0' < 10u)
            which = which * 10 + *after++ - '0';
        if (*after == '$')
            f = after + 1;
        else
            which = 0;
        const char *between = "";
        for (; *f == '*' || *f == '\'' || *f == 'I'; f++)
            if (*f == '*')
                skip = 1;
            else if (*f == 'I')
                own = 1;
            else
                between = between_text();
        size_t width = 0;
        while (*f - '0' < 10u)
            width = width * 10 + *f++ - '0';
        if (*f == 'm') {
            makes = !skip;
            f++;
        }
        for (;; f++) {
            if (*f == 'h')
                size /= 2;
            else if (*f == 'l')
                size = longer++ ? 8 : sizeof(long);
            else if (*f == 'z' || *f == 't')
                size = sizeof(long);
            else if (*f == 'j' || *f == 'q')
                size = 8;
            else if (*f == 'L')
                size = 16;
            else
                break;
        }
        int c = *f;
        if (c == 'n') {
            if (!skip)
                put(target(l, which), counted(s), size > 8 ? 8 : size);
            continue;
        }
        if (c == 'S' || c == 'C') {
            c += 32;
            longer = 1;
        }
        if (c != 'c' && c != '[')
            blanks(s);
        int next = peek(s);
        if (next < 0)
            return done ? done : -1;
        if (c == '%') {
            if (next != '%')
                return done;
            s->at++;
            continue;
        }
        size_t left = width ? width : c == 'c' ? 1 : ENDLESS;
        if (c == 'c' || c == 's' || c == '[') {
            char *to = skip ? 0 : target(l, which), *start = 0;
            char **made = (char **)to;
            size_t room = 0;
            if (makes)
                to = *made = 0;
            const char *set = f + 1;
            if (c == '[') {
                f = set + (*set == '^');
                do {
                    if (!*f)
                        return done;
                    f++;
                } while (*f != ']');
            }
            int some = 0;
            u32 state[2] = { 0, 0 };
            for (;; s->at++, some = 1) {
                next = peek(s);
                // The rest of a character comes with its first byte.
                int rest = s->wide && next >= 0 && (next & 0xC0) == 0x80;
                if (next < 0 || !rest && (!left || (c == 's' ? isspace(next) : c == '[' && !in_set(set, f, next))))
                    break;
                left -= !rest;
                if (skip)
                    continue;
                // The last one and a 0 after it may be wide.
                if (makes && to - start + 2 * sizeof(wchar) > room) {
                    room = room ? 2 * room : 100;
                    char *more = realloc(start, room);
                    if (!more) {
                        free(start);
                        return *made = 0, -1;
                    }
                    to = more + (to - start);
                    start = more;
                }
                if (!longer) {
                    *to++ = next;
                    continue;
                }
                char byte = next;
                long r = mbrtowc((wchar *)to, &byte, 1, state);
                if (r == -1) {
                    free(start);
                    return done ? done : -1;
                }
                if (r >= 0)
                    to += sizeof(wchar);
            }
            if (!some)
                return done;
            if (makes)
                *made = start;
            if (!skip && c != 'c') {
                if (longer)
                    *(wchar *)to = 0;
                else
                    *to = 0;
            }
            done += !skip;
            continue;
        }
        if (c - 'A' < 26u)
            c += 32;
        if (c == 'a' || c == 'e' || c == 'f' || c == 'g') {
            size_t from = s->at, whole;
            if (!__lasm_float_text(s, left, between, own, &whole))
                return done;
            if (skip)
                continue;
            number r;
            int kind = size == 16 ? 2 : longer != 0;
            if (*between || own)
                __lasm_ungrouped(s->text + from, s->text + whole, s->text + s->at, &__lasm_formats[kind], &r);
            else
                __lasm_read(s->text + from, s->text + s->at, &__lasm_formats[kind], &r);
            void *to = target(l, which);
            if (kind == 2)
                *(long double *)to = to_long(&r);
            else if (kind)
                *(double *)to = to_double(&r);
            else
                *(float *)to = to_float(&r);
            done++;
            continue;
        }
        if (c != 'd' && c != 'i' && c != 'u' && c != 'o' && c != 'x' && c != 'p' && c != 'b')
            return done;
        u64 value;
        if (c == 'p')
            size = sizeof(void *);
        if (!whole(s, left, c, size, binary, between, own, &value))
            return done;
        if (skip)
            continue;
        put(target(l, which), value, size > 8 ? 8 : size);
        done++;
    }
    return done;
}

int fgetc(void *file);
int ungetc(int c, void *file);

int __lasm_more(source *s)
{
    int c = fgetc(s->file);
    if (c < 0)
        return c;
    if (s->have == s->room) {
        size_t room = s->room ? 2 * s->room : 256;
        char *text = realloc((char *)s->text, room);
        if (!text) {
            ungetc(c, s->file);
            return -1;
        }
        s->text = text;
        s->room = room;
    }
    ((char *)s->text)[s->have++] = c;
    return c;
}

INLINE int from_string(const char *text, const char *format, list *l, int binary)
{
    source s;
    s.text = text;
    s.at = 0;
    s.more = 0;
    s.wide = 0;
    return __lasm_scan(&s, format, l, binary);
}

__attribute__((noinline)) int __lasm_scan_file(void *file, const char *format, list *l, int binary, int wide)
{
    source s = { 0, 0, 0, 0, file, __lasm_more, wide };
    int n = __lasm_scan(&s, format, l, binary);
    if (s.at < s.have)
        ungetc((u8)s.text[s.at], file);
    free((char *)s.text);
    return n;
}

#define LISTED(last, scan)                     \
    {                                          \
        list l;                                \
        __builtin_va_start(l.args, last);      \
        int n = scan;                          \
        __builtin_va_end(l.args);              \
        return n;                              \
    }
#define PASSED(scan)                           \
    {                                          \
        list l;                                \
        __builtin_va_copy(l.args, args);       \
        return scan;                           \
    }
#define SCAN(pre, binary)                                                       \
    int pre##vsscanf(const char *s, const char *format, va_list args)           \
        PASSED(from_string(s, format, &l, binary))                           \
    int pre##sscanf(const char *s, const char *format, ...)                     \
        LISTED(format, from_string(s, format, &l, binary))                 \
    int pre##vfscanf(void *file, const char *format, va_list args)              \
        PASSED(__lasm_scan_file(file, format, &l, binary, 0))                   \
    int pre##fscanf(void *file, const char *format, ...)                        \
        LISTED(format, __lasm_scan_file(file, format, &l, binary, 0))         \
    int pre##vscanf(const char *format, va_list args)                           \
        PASSED(__lasm_scan_file(stdin, format, &l, binary, 0))                      \
    int pre##scanf(const char *format, ...)                                     \
        LISTED(format, __lasm_scan_file(stdin, format, &l, binary, 0))
SCAN(, 0)
SCAN(__isoc99_, 0)
SCAN(__isoc23_, 1)

// The wide forms read the text and the format as UTF-8.
size_t wcsnrtombs(char *to, const wchar **from, size_t most, size_t room, void *state);

INLINE long narrowed(const wchar *s) { return wcsnrtombs(0, &s, -1, 0, 0); }

__attribute__((noinline)) int __lasm_scan_wide(void *file, const wchar *s, const wchar *format, list *l,
    int binary)
{
    long n = narrowed(format), size = s ? narrowed(s) : 0;
    if (n < 0 || size < 0)
        return -1;
    char f[n + 1];
    wcsnrtombs(f, &format, -1, n + 1, 0);
    if (!s)
        return __lasm_scan_file(file, f, l, binary, 1);
    char *text = realloc(0, size + 1);
    if (!text)
        return -1;
    wcsnrtombs(text, &s, -1, size + 1, 0);
    source from = { text, 0, 0, 0, 0, 0, 1 };
    int done = __lasm_scan(&from, f, l, binary);
    free(text);
    return done;
}
#define SCAN_WIDE(pre, binary)                                                  \
    int pre##vswscanf(const wchar *s, const wchar *format, va_list args)        \
        PASSED(__lasm_scan_wide(0, s, format, &l, binary))                      \
    int pre##swscanf(const wchar *s, const wchar *format, ...)                  \
        LISTED(format, __lasm_scan_wide(0, s, format, &l, binary))              \
    int pre##vfwscanf(void *file, const wchar *format, va_list args)            \
        PASSED(__lasm_scan_wide(file, 0, format, &l, binary))                   \
    int pre##fwscanf(void *file, const wchar *format, ...)                      \
        LISTED(format, __lasm_scan_wide(file, 0, format, &l, binary))           \
    int pre##vwscanf(const wchar *format, va_list args)                         \
        PASSED(__lasm_scan_wide(stdin, 0, format, &l, binary))                      \
    int pre##wscanf(const wchar *format, ...)                                   \
        LISTED(format, __lasm_scan_wide(stdin, 0, format, &l, binary))
SCAN_WIDE(, 0)
SCAN_WIDE(__isoc99_, 0)
SCAN_WIDE(__isoc23_, 1)
