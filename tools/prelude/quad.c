#include "quad.h"

// The sign of a sum that is 0 with terms of different signs.
INLINE u64 zero_sum(void) { return __lasm_rounding() == 1 ? TOP : 0; }

__attribute__((noinline)) quad __lasm_quad_sum(pair a, pair b)
{
    if (special(a) || special(b)) {
        if (not_a_number(a) || not_a_number(b))
            return either_nan(a, b);
        if (special(a) && special(b) && a.hi != b.hi)
            return invalid();
        return special(a) ? quad_of(a.hi, a.lo) : quad_of(b.hi, b.lo);
    }
    if (is_zero(a) && is_zero(b))
        return quad_of(a.hi == b.hi ? a.hi : zero_sum(), 0);
    parts x = unpack(a), y = unpack(b);
    if (is_zero(a))
        return quad_of(b.hi, b.lo);
    if (is_zero(b))
        return quad_of(a.hi, a.lo);
    if (x.e < y.e || (x.e == y.e && below(x.m, y.m))) {
        parts t = x;
        x = y;
        y = t;
    }
    // Two spare bits: one for a carry out, and one so that a borrow leaves the rounding bit.
    pair big = shr_sticky(x.m, 2), small = shr_sticky(y.m, 2);
    int apart = x.e - y.e;
    small = shr_sticky(small, apart > 128 ? 128 : apart);
    pair r = x.sign == y.sign ? add(big, small) : sub(big, small);
    if (!(r.hi | r.lo))
        return quad_of(zero_sum(), 0);
    return normalize(x.sign, x.e + 2, r);
}

quad __addtf3(quad a, quad b)
{
    return __lasm_quad_sum(bits(a), bits(b));
}

quad __subtf3(quad a, quad b)
{
    pair y = bits(b);
    if (not_a_number(y))
        return __lasm_quad_sum(bits(a), y);
    y.hi ^= TOP;
    return __lasm_quad_sum(bits(a), y);
}

quad __multf3(quad a, quad b)
{
    pair x = bits(a), y = bits(b);
    u64 sign = (x.hi ^ y.hi) & TOP;
    if (special(x) || special(y)) {
        if (not_a_number(x) || not_a_number(y))
            return either_nan(x, y);
        if (is_zero(x) || is_zero(y))
            return invalid();
        return quad_of(sign | INFINITE, 0);
    }
    if (is_zero(x) || is_zero(y))
        return quad_of(sign, 0);
    parts p = unpack(x), q = unpack(y);
    pair high = multiply(p.m.hi, q.m.hi), low = multiply(p.m.lo, q.m.lo);
    pair one = multiply(p.m.hi, q.m.lo), two = multiply(p.m.lo, q.m.hi);
    pair middle = add(one, two);
    u64 carry = below(middle, one);
    middle = add(middle, (pair) { 0, low.hi });
    carry += below(middle, (pair) { 0, low.hi });
    high = add(high, (pair) { carry, middle.hi });
    high.lo |= (middle.lo | low.lo) != 0;
    return normalize(sign, p.e + q.e - BIAS + 1, high);
}

INLINE quad by_zero(u64 sign)
{
    __lasm_flag(BY_ZERO);
    return quad_of(sign | INFINITE, 0);
}

quad __divtf3(quad a, quad b)
{
    pair x = bits(a), y = bits(b);
    u64 sign = (x.hi ^ y.hi) & TOP;
    if (special(x) || special(y)) {
        if (not_a_number(x) || not_a_number(y))
            return either_nan(x, y);
        if (special(x) && special(y))
            return invalid();
        return quad_of(special(x) ? sign | INFINITE : sign, 0);
    }
    if (is_zero(y))
        return is_zero(x) ? invalid() : by_zero(sign);
    if (is_zero(x))
        return quad_of(sign, 0);
    parts p = unpack(x), q = unpack(y);
    pair n = shr_sticky(p.m, 1), d = shr_sticky(q.m, 1), r = { 0, 0 };
    int e = p.e - q.e + BIAS;
    if (below(n, d)) {
        n = shl(n, 1);
        e--;
    }
    for (int i = 127; i >= 12; i--) {
        if (!below(n, d)) {
            n = sub(n, d);
            if (i >= 64)
                r.hi |= 1ULL << (i - 64);
            else
                r.lo |= 1ULL << i;
        }
        n = shl(n, 1);
    }
    r.lo |= (n.hi | n.lo) != 0;
    return __lasm_quad_pack(sign, e, r);
}

quad __negtf2(quad a)
{
    pair x = bits(a);
    return quad_of(x.hi ^ TOP, x.lo);
}

// -1, 0 or 1, or 2 if either is a NaN, which is an exception if `loud`.
INLINE int order(quad a, quad b, int loud)
{
    pair x = bits(a), y = bits(b);
    if (not_a_number(x) || not_a_number(y)) {
        if (loud || signals(x) || signals(y))
            __lasm_flag(WRONG);
        return 2;
    }
    if (is_zero(x) && is_zero(y))
        return 0;
    int negative = (x.hi & TOP) != 0;
    if (negative != ((y.hi & TOP) != 0))
        return negative ? -1 : 1;
    if (x.hi == y.hi && x.lo == y.lo)
        return 0;
    return below(x, y) != negative ? -1 : 1;
}

#ifdef __x86_64__
typedef long result;
#else
typedef int result;
#endif
result __eqtf2(quad a, quad b) { return order(a, b, 0) != 0; }
result __netf2(quad a, quad b) { return order(a, b, 0) != 0; }
result __lttf2(quad a, quad b) { return order(a, b, 1); }
result __letf2(quad a, quad b) { return order(a, b, 1); }
result __gttf2(quad a, quad b)
{
    int o = order(a, b, 1);
    return o == 2 ? -1 : o;
}
result __getf2(quad a, quad b)
{
    int o = order(a, b, 1);
    return o == 2 ? -1 : o;
}
result __unordtf2(quad a, quad b) { return order(a, b, 0) == 2; }

quad __extenddftf2(double a)
{
    union {
        double d;
        u64 u;
    } x = { a };
    u64 sign = x.u & TOP, m = x.u << 12 >> 12;
    int e = x.u >> 52 & 0x7FF;
    if (e == 0x7FF && m && !(m >> 51))
        __lasm_flag(WRONG);
    if (e == 0x7FF)
        return quad_of(sign | INFINITE | m >> 4 | (m ? HIDDEN >> 1 : 0), m << 60);
    if (e)
        return quad_of(sign | (u64)(e + BIAS - 1023) << 48 | m >> 4, m << 60);
    return normalize(sign, BIAS - 1022 + 11, (pair) { m, 0 });
}

quad __extendsftf2(float a)
{
    union {
        float f;
        u32 u;
    } x = { a };
    u64 sign = (u64)(x.u >> 31) << 63, m = x.u & 0x7FFFFF;
    int e = x.u >> 23 & 0xFF;
    if (e == 0xFF && m && !(m >> 22))
        __lasm_flag(WRONG);
    if (e == 0xFF)
        return quad_of(sign | INFINITE | m << 25 | (m ? HIDDEN >> 1 : 0), 0);
    if (e)
        return quad_of(sign | (u64)(e + BIAS - 127) << 48 | m << 25, 0);
    return normalize(sign, BIAS - 126 + 8, (pair) { m << 32, 0 });
}

// The bits of a narrower format with `p` bits of fraction and exponents up to `top`.
INLINE u64 narrow(pair a, int p, int top)
{
    int bias = top >> 1;
    u64 limit = (u64)top << p;
    if (signals(a))
        __lasm_flag(WRONG);
    if (not_a_number(a))
        return limit | 1ULL << (p - 1) | (a.hi << 16 | a.lo >> 48) >> (64 - p);
    if (special(a))
        return limit;
    parts x = unpack(a);
    u64 m = x.m.hi | (x.m.lo != 0);
    int e = x.e - BIAS + bias, lean = leaning(x.sign != 0), tiny = e <= 0;
    u64 half = 1ULL << (62 - p);
    if (!m)
        return 0;
    if (e == 0 && m >> (63 - p) == (2ULL << p) - 1)
        tiny = STILL_TINY(1, lean, m & (2 * half - 1), half);
    if (e >= top) {
    large:
        __lasm_flag(OVERFLOW | INEXACT);
        return limit - (lean < 0);
    }
    if (e <= 0) {
        int n = 1 - e;
        m = n > 63 ? 1 : m >> n | (m << (64 - n) != 0);
        e = 0;
    }
    u64 r = m >> (63 - p), rest = m & (2 * half - 1);
    if (e)
        r += ((u64)e << p) - (1ULL << p);
    r += rounds_up(lean, rest, half, r);
    if (r == limit)
        goto large;
    cut(tiny, rest);
    return r;
}

double __trunctfdf2(quad a)
{
    pair x = bits(a);
    union {
        u64 u;
        double d;
    } r = { narrow(x, 52, 0x7FF) | (x.hi & TOP) };
    return r.d;
}

float __trunctfsf2(quad a)
{
    pair x = bits(a);
    union {
        u32 u;
        float f;
    } r = { (u32)narrow(x, 23, 0xFF) | (u32)(x.hi >> 63) << 31 };
    return r.f;
}

quad __floatunditf(u64 a) { return normalize(0, BIAS + 127, (pair) { 0, a }); }
quad __floatditf(i64 a)
{
    u64 m = a < 0 ? -(u64)a : (u64)a;
    return normalize(a < 0 ? TOP : 0, BIAS + 127, (pair) { 0, m });
}
quad __floatunsitf(u32 a) { return normalize(0, BIAS + 127, (pair) { 0, a }); }
quad __floatsitf(int a)
{
    u64 m = a < 0 ? -(u64)a : (u64)a;
    return normalize(a < 0 ? TOP : 0, BIAS + 127, (pair) { 0, m });
}

// The whole part, up to 2^width - 1, or 2^(width - 1) when signed.
INLINE u64 whole(quad a, int width, int is_signed)
{
    pair x = bits(a);
    parts p = unpack(x);
    int e = p.e - BIAS;
    u64 most = ~0ULL >> (64 - width), least = 1ULL << (width - 1);
    u64 high = is_signed ? least - 1 : most, low = is_signed ? least : 0;
    if (e < 0) {
        cut(0, p.m.hi);
        return 0;
    }
    u64 m = e < 64 ? p.m.hi >> (63 - e) : 0;
    if (p.sign && !is_signed || e >= width - is_signed) {
        if (!(is_signed && p.sign && e == width - 1 && m == least))
            __lasm_flag(WRONG);
        else
            cut(0, p.m.hi << 1 << e | p.m.lo);
        return p.sign ? low : high;
    }
    cut(0, p.m.hi << 1 << e | p.m.lo);
    return p.sign ? -m : m;
}

int __fixtfsi(quad a) { return (int)whole(a, 32, 1); }
i64 __fixtfdi(quad a) { return (i64)whole(a, 64, 1); }
u32 __fixunstfsi(quad a) { return (u32)whole(a, 32, 0); }
u64 __fixunstfdi(quad a) { return whole(a, 64, 0); }

#if defined(__SIZEOF_INT128__)
quad __floatuntitf(unsigned __int128 a)
{
    return normalize(0, BIAS + 127, (pair) { (u64)(a >> 64), (u64)a });
}
quad __floattitf(__int128 a)
{
    unsigned __int128 m = a < 0 ? -(unsigned __int128)a : (unsigned __int128)a;
    return normalize(a < 0 ? TOP : 0, BIAS + 127, (pair) { (u64)(m >> 64), (u64)m });
}
INLINE unsigned __int128 whole128(quad a, int is_signed)
{
    pair x = bits(a);
    parts p = unpack(x);
    int e = p.e - BIAS;
    unsigned __int128 least = (unsigned __int128)1 << 127, m = p.m.hi;
    if (e < 0) {
        cut(0, p.m.hi);
        return 0;
    }
    m = m << 64 | p.m.lo;
    if (p.sign && !is_signed || e >= 128 - is_signed) {
        if (!(is_signed && p.sign && e == 127 && m == least))
            __lasm_flag(WRONG);
        return p.sign ? is_signed ? least : 0 : is_signed ? least - 1 : ~(unsigned __int128)0;
    }
    cut(0, (u64)(m << 1 << e >> 64) | (u64)(m << 1 << e));
    m >>= 127 - e;
    return p.sign ? -m : m;
}
__int128 __fixtfti(quad a) { return (__int128)whole128(a, 1); }
unsigned __int128 __fixunstfti(quad a) { return whole128(a, 0); }
#endif

#ifdef __x86_64__
typedef struct {
    u64 m;
    unsigned short e;
} extended;
quad __extendxftf2(long double a)
{
    union {
        long double x;
        extended p;
    } u = { a };
    u64 sign = (u64)(u.p.e >> 15) << 63;
    int e = u.p.e & SPECIAL;
    if (e == SPECIAL && u.p.m << 1 && !(u.p.m << 1 >> 63))
        __lasm_flag(WRONG);
    if (e == SPECIAL)
        return quad_of(sign | INFINITE | u.p.m << 1 >> 16 | (u.p.m << 1 ? HIDDEN >> 1 : 0), u.p.m << 49);
    return normalize(sign, e ? e : 1, (pair) { u.p.m, 0 });
}
long double __trunctfxf2(quad a)
{
    pair x = bits(a);
    unsigned short sign = x.hi >> 63 << 15;
    union {
        extended p;
        long double x;
    } r = { { 0, sign } };
    if (signals(x))
        __lasm_flag(WRONG);
    if (special(x)) {
        r.p.e |= SPECIAL;
        r.p.m = TOP | (not_a_number(x) ? TOP >> 1 | x.hi << 16 >> 1 | x.lo >> 49 : 0);
        return r.x;
    }
    parts p = unpack(x);
    int lean = leaning(sign), tiny = p.e <= 0;
    if (p.e == 0 && p.m.hi == ~0ULL)
        tiny = STILL_TINY(1, lean, p.m.lo, TOP);
    if (p.e <= 0) {
        p.m = shr_sticky(p.m, 1 - p.e > 128 ? 128 : 1 - p.e);
        p.e = 0;
    }
    u64 m = p.m.hi;
    if (rounds_up(lean, p.m.lo, TOP, m)) {
        if (!++m) {
            m = TOP;
            p.e++;
        }
    }
    // Rounding up to the least normal number.
    if (!p.e && m >> 63)
        p.e = 1;
    if (p.e >= SPECIAL) {
        __lasm_flag(OVERFLOW | INEXACT);
        p.e = SPECIAL - (lean < 0);
        m = lean < 0 ? ~0ULL : TOP;
    } else {
        cut(tiny, p.m.lo);
    }
    r.p.e |= p.e;
    r.p.m = m;
    return r.x;
}
#else
long double fabsl(long double a)
{
    pair x = bits(a);
    return quad_of(x.hi & ~TOP, x.lo);
}
long double copysignl(long double a, long double b)
{
    pair x = bits(a);
    return quad_of((x.hi & ~TOP) | (bits(b).hi & TOP), x.lo);
}

// Cuts the fraction off, and adds one to the size first where `up` says how.
INLINE quad to_whole(quad a, int mode)
{
    pair x = bits(a), one = { 0, 0 };
    int e = (int)(x.hi >> 48 & SPECIAL) - BIAS;
    if (special(x))
        return not_a_number(x) ? quiet(x) : a;
    if (e >= 112)
        return a;
    u64 sign = x.hi & TOP;
    if (e < 0) {
        int away = !is_zero(x) && (mode == 1 ? !sign : mode == 2 ? sign != 0 : mode == 3 && e == -1);
        return quad_of(sign | (away ? (u64)BIAS << 48 : 0), 0);
    }
    pair unit = shl((pair) { 0, 1 }, 112 - e), rest = sub(unit, (pair) { 0, 1 });
    if (mode == 3)
        one = shl((pair) { 0, 1 }, 111 - e);
    else if (mode == (sign ? 2 : 1))
        one = rest;
    x = add(x, one);
    return quad_of(x.hi & ~rest.hi, x.lo & ~rest.lo);
}
long double truncl(long double a) { return to_whole(a, 0); }
long double ceill(long double a) { return to_whole(a, 1); }
long double floorl(long double a) { return to_whole(a, 2); }
long double roundl(long double a) { return to_whole(a, 3); }

long double sqrtl(long double a)
{
    pair x = bits(a);
    if (not_a_number(x))
        return quiet(x);
    if (is_zero(x) || x.hi == INFINITE)
        return a;
    if (x.hi & TOP)
        return invalid();
    parts p = unpack(x);
    int e = p.e - BIAS;
    // The square root's 114 bits and a last one for what is left, a bit at a time.
    pair n = shr_sticky(p.m, e & 1 ? 0 : 1), root = { 0, 0 }, left = { 0, 0 };
    for (int i = 0; i < 115; i++) {
        left = shl(left, 2);
        left.lo |= n.hi >> 62;
        n = shl(n, 2);
        pair next = shl(root, 2);
        next.lo |= 1;
        root = shl(root, 1);
        if (!below(left, next)) {
            left = sub(left, next);
            root.lo |= 1;
        }
    }
    root = shl(root, 13);
    root.lo |= (left.hi | left.lo) != 0;
    return __lasm_quad_pack(0, (e - (e & 1)) / 2 + BIAS, root);
}
#endif
