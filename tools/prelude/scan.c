#include "base.h"

int isspace(int c);
extern int __lasm_errno;

// The digits past `KEPT` can only break a tie, so one digit stands for them.
#if __LDBL_MANT_DIG__ == 53
enum { KEPT = 780, WORDS = 100 };
#else
enum { KEPT = 11570, WORDS = 1300 };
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

// Takes `b` from `a` if it is no more than that, then doubles `a`. Both have room for `n` words.
INLINE int step(big *a, const big *b, int n)
{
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

// `a / b * 2^e` rounded to nearest: the mantissa in `m`, and its exponent or `ENDLESS`.
__attribute__((noinline)) int __lasm_round(big *a, big *b, int e, const format *f, u32 *m)
{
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
    if (keep < 0) {
        __lasm_errno = 34;
        return f->least;
    }
    int half = 1;
    for (int i = 0; i < keep; i++) {
        m[3] = m[3] << 1 | m[2] >> 31;
        m[2] = m[2] << 1 | m[1] >> 31;
        m[1] = m[1] << 1 | m[0] >> 31;
        m[0] = m[0] << 1 | half;
        half = step(a, b, n);
    }
    u32 rest = 0;
    for (int i = 0; i < n; i++)
        rest |= a->w[i];
    if (tiny && (half || rest))
        __lasm_errno = 34;
    if (half && (rest || m[0] & 1))
        for (int i = 0; i < 4 && !++m[i]; i++)
            ;
    // A mantissa that got one bit more moves the exponent up when the two are added.
    if (e + (int)(m[f->bits / 32] >> f->bits % 32 & 1) > f->most) {
        __lasm_errno = 34;
        return ENDLESS;
    }
    return tiny ? f->least : e;
}

enum { NOTHING, FINITE, INFINITE, NOT_A_NUMBER };

typedef struct {
    int kind;
    int minus;
    int e;
    u32 m[4];
    // `sscanf` also takes an exponent without digits, but no other part of a number.
    const char *end, *taken;
    int broken;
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

// Reads a number that ends before `stop`, or at the first character that can't be in one.
__attribute__((noinline)) void __lasm_read(const char *s, const char *stop, const format *f, number *r)
{
    const char *p = s;
    r->kind = NOTHING;
    r->end = s;
    r->broken = 0;
    r->minus = AT(p) == '-';
    if (AT(p) == '-' || AT(p) == '+')
        p++;
    int n = word(p, stop, "infinity");
    if (n >= 3) {
        r->kind = INFINITE;
        r->broken = n > 3 && n < 8;
        r->end = r->taken = p + (n == 8 ? 8 : 3);
        return;
    }
    if (word(p, stop, "nan") == 3) {
        r->kind = NOT_A_NUMBER;
        r->end = r->taken = p += 3;
        if (AT(p) == '(') {
            do
                p++;
            while (AT(p) == '_' || digit_of(AT(p), 0) >= 0 || lower(AT(p)) - 'a' < 26u);
            if (AT(p) == ')')
                r->end = r->taken = p + 1;
        }
        return;
    }
    int hex = 0;
    if (AT(p) == '0' && lower(AT(p + 1)) == 'x') {
        hex = digit_of(AT(p + (AT(p + 2) == '.' ? 3 : 2)), 1) >= 0;
        r->broken = !hex;
        p += 2 * hex;
    }
    big a, b;
    a.n = 0;
    int any = 0, dot = 0, digits = 0, places = 0, more = 0;
    u32 part = 0, unit = 1;
    for (;; p++) {
        int c = AT(p);
        if (c == '.' && !dot) {
            dot = 1;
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
    r->taken = p;
    r->kind = FINITE;
    r->e = f->least;
    r->m[0] = r->m[1] = r->m[2] = r->m[3] = 0;
    if (!a.n)
        return;
    b.n = b.w[0] = 1;
    int two = hex ? e + 4 * places : e + places;
    // Digits before the point, to give up on what is far out of range.
    int size = hex ? two / 4 + digits : two + digits;
    if (size > f->most / 3) {
        __lasm_errno = 34;
        r->e = ENDLESS;
        return;
    }
    if (size < f->least / 3 - 20) {
        __lasm_errno = 34;
        return;
    }
    if (!hex && two)
        __lasm_fives(two > 0 ? &a : &b, two > 0 ? two : -two);
    r->e = __lasm_round(&a, &b, two, f, r->m);
}

const format __lasm_formats[3] = {
    { 24, -126, 127 },
    { 53, -1022, 1023 },
    { __LDBL_MANT_DIG__, __LDBL_MIN_EXP__ - 1, __LDBL_MAX_EXP__ - 1 },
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
        v.u = 0x7FC00000;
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
        v.u = 0xFFFULL << 51;
    else if (r->kind == FINITE)
        v.u = ((u64)(r->e + 1022) << 52) + ((u64)r->m[1] << 32 | r->m[0]);
    v.u |= (u64)r->minus << 63;
    return v.d;
}

INLINE long double to_long(const number *r)
{
#if __LDBL_MANT_DIG__ == 53
    return to_double(r);
#else
    union {
        u32 w[4];
        long double d;
    } v = { { 0 } };
    u32 top = 0;
    if (r->kind == FINITE && r->e != ENDLESS)
        top = r->e + 16382;
    else if (r->kind)
        top = 0x7FFF;
#if __LDBL_MANT_DIG__ == 64
    if (r->kind == FINITE && r->e != ENDLESS) {
        v.w[0] = r->m[0];
        v.w[1] = r->m[1] | r->m[2] << 31;
        top += (r->m[1] >> 31) + 2 * r->m[2];
    } else if (top) {
        v.w[1] = r->kind == NOT_A_NUMBER ? 0xC0000000 : 0x80000000;
    }
    v.w[2] = top | r->minus << 15;
#else
    top <<= 16;
    if (r->kind == FINITE && r->e != ENDLESS) {
        for (int i = 0; i < 3; i++)
            v.w[i] = r->m[i];
        top += r->m[3];
    } else if (r->kind == NOT_A_NUMBER) {
        top |= 0x8000;
    }
    v.w[3] = top | (u32)r->minus << 31;
#endif
    return v.d;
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

// Reads an integer as `strtol` does and returns its end, or 0 if there is none.
INLINE const char *whole(const char *p, const char *stop, int c, int size, int binary, u64 *value)
{
    int is_signed = c == 'd' || c == 'i', minus = AT(p) == '-', some = 0, over = 0;
    u32 base = c == 'i' ? 0 : c == 'o' ? 8 : c == 'x' || c == 'p' ? 16 : c == 'b' ? 2 : 10;
    if (minus || AT(p) == '+')
        p++;
    if (AT(p) == '0') {
        int x = lower(AT(p + 1));
        some = 1;
        p++;
        if (x == 'x' && (base == 0 || base == 16)) {
            base = 16;
            p++;
        } else if (x == 'b' && binary && (base == 0 || base == 2)) {
            base = 2;
            p++;
        } else if (!base) {
            base = 8;
        }
    }
    if (!base)
        base = 10;
    u64 n = 0, wide = size == 8 || sizeof(long) == 8 ? ~0ULL : 0xFFFFFFFF;
    u64 most = is_signed ? (wide >> 1) + minus : wide;
    for (;; p++) {
        int d = digit_of(AT(p), 1);
        if (d < 0 || d >= base)
            break;
        some = 1;
        u64 next;
        if (__builtin_mul_overflow(n, (u64)base, &next) || __builtin_add_overflow(next, (u64)d, &next)
            || next > most)
            over = 1;
        n = next;
    }
    if (!some)
        return 0;
    if (over) {
        __lasm_errno = 34;
        n = most;
    }
    *value = minus && !(over && !is_signed) ? -n : n;
    return p;
}

// Whether `c` is in the set that starts at `f`, after its bracket.
INLINE int in_set(const char *f, const char *end, int c)
{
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

__attribute__((noinline)) int __lasm_scan(const char *s, const char *f, list *l, int binary)
{
    const char *p = s;
    int done = 0;
    for (; *f; f++) {
        if (isspace((u8)*f)) {
            while (isspace((u8)*p))
                p++;
            continue;
        }
        if (*f != '%') {
            if (*p != *f)
                return *p || done ? done : -1;
            p++;
            continue;
        }
        f++;
        int skip = *f == '*', size = 4, longer = 0;
        f += skip;
        size_t width = 0;
        while (*f - '0' < 10u)
            width = width * 10 + *f++ - '0';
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
                put(__builtin_va_arg(l->args, void *), p - s, size > 8 ? 8 : size);
            continue;
        }
        if (c != 'c' && c != '[')
            while (isspace((u8)*p))
                p++;
        if (!*p)
            return done ? done : -1;
        if (c == '%') {
            if (*p != '%')
                return done;
            p++;
            continue;
        }
        const char *stop = p + (width ? width : c == 'c' ? 1 : ENDLESS);
        if (stop < p)
            stop = (const char *)-1;
        if (c == 'c' || c == 's' || c == '[') {
            char *to = skip ? 0 : __builtin_va_arg(l->args, char *);
            const char *set = f + 1, *from = p;
            if (c == '[') {
                f = set + (*set == '^');
                do {
                    if (!*f)
                        return done;
                    f++;
                } while (*f != ']');
            }
            while (p < stop && *p && (c == 'c' || (c == 's' ? !isspace((u8)*p) : in_set(set, f, (u8)*p)))) {
                if (to)
                    *to++ = *p;
                p++;
            }
            if (p == from)
                return done;
            if (to && c != 'c')
                *to = 0;
            done += !skip;
            continue;
        }
        if (c - 'A' < 26u)
            c += 32;
        if (c == 'a' || c == 'e' || c == 'f' || c == 'g') {
            number r;
            int which = size == 16 ? 2 : longer != 0;
            __lasm_read(p, stop, &__lasm_formats[which], &r);
            if (!r.kind || r.broken)
                return done;
            p = r.taken;
            if (skip)
                continue;
            void *to = __builtin_va_arg(l->args, void *);
            if (which == 2)
                *(long double *)to = to_long(&r);
            else if (which)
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
        p = whole(p, stop, c, size, binary, &value);
        if (!p)
            return done;
        if (skip)
            continue;
        put(__builtin_va_arg(l->args, void *), value, size > 8 ? 8 : size);
        done++;
    }
    return done;
}

#define SCAN(name, scan, binary)                               \
    int name(const char *s, const char *format, va_list args)  \
    {                                                          \
        list l;                                                \
        __builtin_va_copy(l.args, args);                       \
        return __lasm_scan(s, format, &l, binary);             \
    }                                                          \
    int scan(const char *s, const char *format, ...)           \
    {                                                          \
        list l;                                                \
        __builtin_va_start(l.args, format);                    \
        int n = __lasm_scan(s, format, &l, binary);            \
        __builtin_va_end(l.args);                              \
        return n;                                              \
    }
SCAN(vsscanf, sscanf, 0)
SCAN(__isoc99_vsscanf, __isoc99_sscanf, 0)
SCAN(__isoc23_vsscanf, __isoc23_sscanf, 1)
