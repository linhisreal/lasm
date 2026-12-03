#include "base.h"

#define NAN_(x) ((x) != (x))
#define INFINITE_(x) (!NAN_(x) && NAN_((x) - (x)))

// C's Annex G: an infinite operand gives an infinite result, whatever the other parts say.
#define COMPLEX(type, multiply, divide, copysign, logb_of, scale)                              \
    _Complex type multiply(type a, type b, type c, type d)                                     \
    {                                                                                          \
        type ac = a * c, bd = b * d, ad = a * d, bc = b * c, x = ac - bd, y = ad + bc;          \
        if (NAN_(x) && NAN_(y)) {                                                              \
            int again = 0;                                                                     \
            if (INFINITE_(a) || INFINITE_(b)) {                                                \
                a = copysign(INFINITE_(a) ? 1 : 0, a);                                         \
                b = copysign(INFINITE_(b) ? 1 : 0, b);                                         \
                if (NAN_(c))                                                                   \
                    c = copysign(0, c);                                                        \
                if (NAN_(d))                                                                   \
                    d = copysign(0, d);                                                        \
                again = 1;                                                                     \
            }                                                                                  \
            if (INFINITE_(c) || INFINITE_(d)) {                                                \
                c = copysign(INFINITE_(c) ? 1 : 0, c);                                         \
                d = copysign(INFINITE_(d) ? 1 : 0, d);                                         \
                if (NAN_(a))                                                                   \
                    a = copysign(0, a);                                                        \
                if (NAN_(b))                                                                   \
                    b = copysign(0, b);                                                        \
                again = 1;                                                                     \
            }                                                                                  \
            if (!again && (INFINITE_(ac) || INFINITE_(bd) || INFINITE_(ad) || INFINITE_(bc))) { \
                if (NAN_(a))                                                                   \
                    a = copysign(0, a);                                                        \
                if (NAN_(b))                                                                   \
                    b = copysign(0, b);                                                        \
                if (NAN_(c))                                                                   \
                    c = copysign(0, c);                                                        \
                if (NAN_(d))                                                                   \
                    d = copysign(0, d);                                                        \
                again = 1;                                                                     \
            }                                                                                  \
            if (again) {                                                                       \
                x = (type)__builtin_inf() * (a * c - b * d);                                   \
                y = (type)__builtin_inf() * (a * d + b * c);                                   \
            }                                                                                  \
        }                                                                                      \
        _Complex type z;                                                                       \
        __real__ z = x;                                                                        \
        __imag__ z = y;                                                                        \
        return z;                                                                              \
    }                                                                                          \
    _Complex type divide(type a, type b, type c, type d)                                       \
    {                                                                                          \
        type p = c < 0 ? -c : c, q = d < 0 ? -d : d;                                           \
        type r = a < 0 ? -a : a, s = b < 0 ? -b : b;                                           \
        type wide = c, high = d;                                                               \
        int e = 0, f = 0;                                                                      \
        if (logb_of(p > q ? p : q, &e)) {                                                      \
            c = scale(c, -e);                                                                  \
            d = scale(d, -e);                                                                  \
        }                                                                                      \
        if (logb_of(r > s ? r : s, &f)) {                                                      \
            a = scale(a, -f);                                                                  \
            b = scale(b, -f);                                                                  \
        }                                                                                      \
        type under = c * c + d * d;                                                            \
        if (under != 0 && (NAN_(a - a) || NAN_(b - b))) {                                      \
            c = wide;                                                                          \
            d = high;                                                                          \
            if (!NAN_(a - a))                                                                  \
                a = copysign(0, a);                                                            \
            if (!NAN_(b - b))                                                                  \
                b = copysign(0, b);                                                            \
        }                                                                                      \
        type x = scale((a * c + b * d) / under, f - e);                                        \
        type y = scale((b * c - a * d) / under, f - e);                                        \
        if (NAN_(x) && NAN_(y)) {                                                              \
            if (under == 0 && (!NAN_(a) || !NAN_(b))) {                                        \
                x = copysign((type)__builtin_inf(), c) * a;                                    \
                y = copysign((type)__builtin_inf(), c) * b;                                    \
            } else if ((INFINITE_(a) || INFINITE_(b)) && !NAN_(c - c) && !NAN_(d - d)) {       \
                a = copysign(INFINITE_(a) ? 1 : 0, a);                                         \
                b = copysign(INFINITE_(b) ? 1 : 0, b);                                         \
                x = (type)__builtin_inf() * (a * wide + b * high);                             \
                y = (type)__builtin_inf() * (b * wide - a * high);                             \
            } else if ((INFINITE_(c) || INFINITE_(d)) && !NAN_(a - a) && !NAN_(b - b)) {       \
                c = copysign(INFINITE_(c) ? 1 : 0, c);                                         \
                d = copysign(INFINITE_(d) ? 1 : 0, d);                                         \
                x = 0 * (a * c + b * d);                                                       \
                y = 0 * (b * c - a * d);                                                       \
            }                                                                                  \
        }                                                                                      \
        _Complex type z;                                                                       \
        __real__ z = x;                                                                        \
        __imag__ z = y;                                                                        \
        return z;                                                                              \
    }

double scalbn(double x, int n);
double frexp(double x, int *e);
double hypot(double x, double y);
double atan2(double y, double x);

INLINE int exponent(double x, int *e)
{
    if (x == 0 || NAN_(x) || NAN_(x - x))
        return 0;
    frexp(x, e);
    return 1;
}
INLINE int plain(float x, int *e) { return 0; }
INLINE float same(float x, int n) { return x; }

COMPLEX(double, __muldc3, __divdc3, __builtin_copysign, exponent, scalbn)

// The quotient of floats is worked out in doubles, which need no scaling.
#define FLOATS(multiply, unused) COMPLEX(float, multiply, unused, __builtin_copysignf, plain, same)
FLOATS(__mulsc3, __lasm_divsc3)
_Complex float __divsc3(float a, float b, float c, float d) { return __divdc3(a, b, c, d); }

#if __LDBL_MANT_DIG__ == 113
long double scalbnl(long double x, int n);
long double frexpl(long double x, int *e);
INLINE int big_exponent(long double x, int *e)
{
    if (x == 0 || NAN_(x) || NAN_(x - x))
        return 0;
    frexpl(x, e);
    return 1;
}
COMPLEX(long double, __multc3, __divtc3, __builtin_copysignl, big_exponent, scalbnl)
#endif

#ifdef __x86_64__
#define L(...) __asm__(__VA_ARGS__)
long double sqrtl(long double x)
{
    L("fsqrt" : "+t"(x));
    return x;
}
long double fabsl(long double x)
{
    L("fabs" : "+t"(x));
    return x;
}
long double copysignl(long double x, long double y) { return __builtin_copysignl(x, y); }
INLINE long double whole(long double x, u32 mode)
{
    unsigned short old, new;
    L("fnstcw %0" : "=m"(old));
    new = (old & ~0xC00) | mode;
    L("fldcw %0" : : "m"(new));
    L("frndint" : "+t"(x));
    L("fldcw %0" : : "m"(old));
    return x;
}
long double floorl(long double x) { return whole(x, 0x400); }
long double ceill(long double x) { return whole(x, 0x800); }
long double truncl(long double x) { return whole(x, 0xC00); }
long double rintl(long double x)
{
    L("frndint" : "+t"(x));
    return x;
}
long double nearbyintl(long double x) { return rintl(x); }
long double roundl(long double x)
{
    long double t = truncl(x), left = x - t;
    if (left >= 0.5L || left <= -0.5L)
        t += __builtin_copysignl(1, x);
    return __builtin_copysignl(t, x);
}
long lroundl(long double x) { return (long)roundl(x); }
i64 llroundl(long double x) { return (i64)roundl(x); }
long lrintl(long double x) { return (long)rintl(x); }
i64 llrintl(long double x) { return (i64)rintl(x); }
long double fminl(long double x, long double y) { return NAN_(x) || y < x ? y : x; }
long double fmaxl(long double x, long double y) { return NAN_(x) || y > x ? y : x; }
long double fmodl(long double x, long double y)
{
    unsigned short status;
    do
        L("fprem; fnstsw %1" : "+t"(x), "=a"(status) : "u"(y) : "cc");
    while (status & 0x400);
    return x;
}
long double scalbnl(long double x, int n)
{
    L("fscale" : "+t"(x) : "u"((long double)n));
    return x;
}
long double ldexpl(long double x, int n) { return scalbnl(x, n); }
INLINE long double x87(long double x, long double y, int what)
{
    if (what)
        L("fyl2x" : "=t"(x) : "0"(x), "u"(y) : "st(1)");
    else
        L("fpatan" : "=t"(x) : "0"(x), "u"(y) : "st(1)");
    return x;
}
INLINE long double constant(int what)
{
    long double c;
    if (what)
        L("fldln2" : "=t"(c));
    else
        L("fldlg2" : "=t"(c));
    return c;
}
long double logl(long double x) { return x87(x, constant(1), 1); }
long double log10l(long double x) { return x87(x, constant(0), 1); }
long double log2l(long double x) { return x87(x, 1, 1); }
long double atanl(long double x) { return x87(1, x, 0); }
long double atan2l(long double y, long double x) { return x87(x, y, 0); }

INLINE int big_exponent(long double x, int *e)
{
    if (x == 0 || NAN_(x) || NAN_(x - x))
        return 0;
    union {
        long double x;
        unsigned short w[8];
    } u = { x };
    *e = u.w[4] - 16382;
    return 1;
}
COMPLEX(long double, __mulxc3, __divxc3, __builtin_copysignl, big_exponent, scalbnl)

long double __powixf2(long double x, int n)
{
    u32 m = n < 0 ? -(u32)n : (u32)n;
    long double r = m & 1 ? x : 1;
    while (m >>= 1) {
        x *= x;
        if (m & 1)
            r *= x;
    }
    return n < 0 ? 1 / r : r;
}
#endif

#ifdef __SIZEOF_INT128__
typedef __int128 i128;
typedef unsigned __int128 u128;

INLINE int zeros64(u64 x) { return __builtin_clzll(x); }

INLINE u64 step(u64 high, u64 low, u64 d, u64 *rest)
{
#ifdef __x86_64__
    u64 q;
    __asm__("divq %4" : "=a"(q), "=d"(*rest) : "0"(low), "1"(high), "r"(d) : "cc");
    return q;
#else
    // 128 by 64 bits, two 32-bit digits at a time; the top bit of d is set.
    u64 dh = d >> 32, dl = (u32)d;
    for (int i = 0; i < 2; i++) {
        u64 q = high / dh, r = high % dh, next = low >> 32;
        while (q >> 32 || q * dl > (r << 32 | next)) {
            q--;
            r += dh;
            if (r >> 32)
                break;
        }
        high = (high << 32 | next) - q * d;
        low = low << 32 | q;
    }
    *rest = high;
    return low;
#endif
}

u128 __udivmodti4(u128 n, u128 d, u128 *rest)
{
    u64 nh = n >> 64, nl = n, dh = d >> 64, dl = d, q0, q1 = 0, r;
    if (d > n) {
        if (rest)
            *rest = n;
        return 0;
    }
    if (!dh) {
        if (!dl)
            __builtin_trap();
        if (!nh) {
            if (rest)
                *rest = nl % dl;
            return nl / dl;
        }
        int s = zeros64(dl);
        dl <<= s;
        u64 top = s ? nh >> (64 - s) : 0;
        n <<= s;
        q1 = step(top, n >> 64, dl, &r);
        q0 = step(r, n, dl, &r);
        if (rest)
            *rest = r >> s;
        return (u128)q1 << 64 | q0;
    }
    int s = zeros64(dh);
    if (!s) {
        if (rest)
            *rest = n - d;
        return 1;
    }
    d <<= s;
    u64 top = nh >> (64 - s);
    n <<= s;
    q0 = step(top, n >> 64, d >> 64, &r);
    u128 low = (u128)q0 * (u64)d, left = (u128)r << 64 | (u64)n;
    if (low > left) {
        q0--;
        low -= d;
    }
    if (rest)
        *rest = (left - low) >> s;
    return q0;
}

u128 __udivti3(u128 n, u128 d) { return __udivmodti4(n, d, 0); }
u128 __umodti3(u128 n, u128 d)
{
    u128 r;
    __udivmodti4(n, d, &r);
    return r;
}
i128 __divti3(i128 n, i128 d)
{
    u128 q = __udivmodti4(n < 0 ? -(u128)n : n, d < 0 ? -(u128)d : d, 0);
    return (n < 0) != (d < 0) ? -q : q;
}
i128 __modti3(i128 n, i128 d)
{
    u128 r;
    __udivmodti4(n < 0 ? -(u128)n : n, d < 0 ? -(u128)d : d, &r);
    return n < 0 ? -r : r;
}
i128 __divmodti4(i128 n, i128 d, i128 *rest)
{
    i128 q = __divti3(n, d);
    *rest = n - q * d;
    return q;
}
i128 __multi3(i128 a, i128 b) { return a * b; }

double __floatuntidf(u128 a)
{
    u64 h = a >> 64, l = a;
    if (!h)
        return l;
    int s = zeros64(h);
    a <<= s;
    h = a >> 64;
    h |= (u64)a != 0;
    return scalbn(h, 64 - s);
}
double __floattidf(i128 a) { return a < 0 ? -__floatuntidf(-(u128)a) : __floatuntidf(a); }
float __floatuntisf(u128 a)
{
    u64 h = a >> 64, l = a;
    if (!h)
        return l;
    int s = zeros64(h);
    a <<= s;
    h = a >> 64;
    h |= (u64)a != 0;
    return (float)h * (float)scalbn(1, 64 - s);
}
float __floattisf(i128 a) { return a < 0 ? -__floatuntisf(-(u128)a) : __floatuntisf(a); }

u128 __fixunsdfti(double a)
{
    if (!(a >= 1))
        return 0;
    if (a >= 0x1p128)
        return ~(u128)0;
    u64 h = (u64)(a * 0x1p-64);
    return (u128)h << 64 | (u64)(a - (double)h * 0x1p64);
}
i128 __fixdfti(double a)
{
    double b = __builtin_fabs(a);
    if (b >= 0x1p127)
        return a > 0 ? (i128)(~(u128)0 >> 1) : (i128)((u128)1 << 127);
    u128 r = __fixunsdfti(b);
    return a < 0 ? -r : r;
}
u128 __fixunssfti(float a) { return __fixunsdfti(a); }
i128 __fixsfti(float a) { return __fixdfti(a); }
#ifdef __x86_64__
u128 __fixunsxfti(long double a)
{
    if (!(a >= 1))
        return 0;
    if (a >= 0x1p128L)
        return ~(u128)0;
    u64 h = (u64)(a * 0x1p-64L);
    return (u128)h << 64 | (u64)(a - (long double)h * 0x1p64L);
}
i128 __fixxfti(long double a)
{
    long double b = a < 0 ? -a : a;
    if (b >= 0x1p127L)
        return a > 0 ? (i128)(~(u128)0 >> 1) : (i128)((u128)1 << 127);
    u128 r = __fixunsxfti(b);
    return a < 0 ? -r : r;
}
long double __floatuntixf(u128 a)
{
    u64 h = a >> 64, l = a;
    if (!h)
        return l;
    int s = zeros64(h);
    a <<= s;
    u64 rest = a;
    h = a >> 64;
    if (rest > 1ULL << 63 || (rest == 1ULL << 63 && h & 1))
        return scalbnl((long double)h + 1, 64 - s);
    return scalbnl(h, 64 - s);
}
long double __floattixf(i128 a) { return a < 0 ? -__floatuntixf(-(u128)a) : __floatuntixf(a); }
#endif
#else
i64 __muldi3(i64 a, i64 b)
{
    u32 al = a, bl = b;
    u64 p = (u64)al * bl;
    return p + ((u64)((u32)((u64)a >> 32) * bl + al * (u32)((u64)b >> 32)) << 32);
}
INLINE i64 pair(u32 h, u32 l) { return (i64)((u64)h << 32 | l); }
i64 __ashldi3(i64 a, int n)
{
    u32 l = a, h = (u64)a >> 32;
    return n & 32 ? pair(l << (n & 31), 0) : n ? pair(h << n | l >> (32 - n), l << n) : a;
}
i64 __lshrdi3(i64 a, int n)
{
    u32 l = a, h = (u64)a >> 32;
    return n & 32 ? pair(0, h >> (n & 31)) : n ? pair(h >> n, l >> n | h << (32 - n)) : a;
}
i64 __ashrdi3(i64 a, int n)
{
    u32 l = a;
    int h = (u64)a >> 32;
    return n & 32 ? pair(h >> 31, h >> (n & 31)) : n ? pair(h >> n, l >> n | (u32)h << (32 - n)) : a;
}
int __cmpdi2(i64 a, i64 b) { return a < b ? 0 : a == b ? 1 : 2; }
int __ucmpdi2(u64 a, u64 b) { return a < b ? 0 : a == b ? 1 : 2; }
u32 __mulsi3(u32 a, u32 b)
{
    u32 r = 0;
    for (; b; b >>= 1, a <<= 1)
        if (b & 1)
            r += a;
    return r;
}
#endif
#ifdef __riscv
u32 __udivsi3(u32 a, u32 b) { return a / b; }
u32 __umodsi3(u32 a, u32 b) { return a % b; }
int __divsi3(int a, int b) { return a / b; }
int __modsi3(int a, int b) { return a % b; }
double __negdf2(double a) { return -a; }
float __negsf2(float a) { return -a; }
u64 __udivmoddi4(u64 n, u64 d, u64 *rest)
{
    u64 q = n / d;
    if (rest)
        *rest = n - q * d;
    return q;
}

#define ATOMIC(name, op)                                              \
    u64 __atomic_fetch_##name##_8(volatile void *at, u64 x, int order) \
    {                                                                 \
        u64 old = *(u64 *)at;                                         \
        *(u64 *)at = op;                                              \
        return old;                                                   \
    }
ATOMIC(add, old + x)
ATOMIC(sub, old - x)
ATOMIC(and, old & x)
ATOMIC(or, old | x)
ATOMIC(xor, old ^ x)
ATOMIC(nand, ~(old & x))
u64 __atomic_load_8(const volatile void *at, int order) { return *(const u64 *)at; }
void __atomic_store_8(volatile void *at, u64 x, int order) { *(u64 *)at = x; }
u64 __atomic_exchange_8(volatile void *at, u64 x, int order)
{
    u64 old = *(u64 *)at;
    *(u64 *)at = x;
    return old;
}
_Bool __atomic_compare_exchange_8(volatile void *at, void *want, u64 x, _Bool weak, int yes, int no)
{
    u64 old = *(u64 *)at, wanted = *(u64 *)want;
    if (old == wanted)
        *(u64 *)at = x;
    else
        *(u64 *)want = old;
    return old == wanted;
}
#endif

int __clzsi2(u32 x)
{
    int n = 0;
    for (int s = 16; s; s >>= 1)
        if (!(x >> (32 - s))) {
            n += s;
            x <<= s;
        }
    return n;
}
int __clzdi2(u64 x)
{
    u32 h = x >> 32;
    return h ? __clzsi2(h) : 32 + __clzsi2(x);
}
int __ctzsi2(u32 x) { return 31 - __clzsi2(x & -x); }
int __ctzdi2(u64 x)
{
    u32 l = x;
    return l ? __ctzsi2(l) : 32 + __ctzsi2(x >> 32);
}
int __ffsdi2(i64 x) { return x ? __ctzdi2(x) + 1 : 0; }
int __ffssi2(int x) { return x ? __ctzsi2(x) + 1 : 0; }
int ffs(int x) { return __ffssi2(x); }
int ffsll(i64 x) { return __ffsdi2(x); }
int ffsl(long x) { return __ffsdi2(x); }
int __popcountsi2(u32 x)
{
    x -= x >> 1 & 0x55555555;
    x = (x & 0x33333333) + (x >> 2 & 0x33333333);
    x = (x + (x >> 4)) & 0x0F0F0F0F;
    x += x >> 8;
    return (x + (x >> 16)) & 63;
}
int __popcountdi2(u64 x) { return __popcountsi2(x) + __popcountsi2(x >> 32); }
int __paritysi2(u32 x)
{
    x ^= x >> 16;
    x ^= x >> 8;
    x ^= x >> 4;
    return 0x6996 >> (x & 15) & 1;
}
int __paritydi2(u64 x) { return __paritysi2((u32)x ^ (u32)(x >> 32)); }
u32 __bswapsi2(u32 x) { return x >> 24 | (x >> 8 & 0xFF00) | (x & 0xFF00) << 8 | x << 24; }
u64 __bswapdi2(u64 x) { return (u64)__bswapsi2(x) << 32 | __bswapsi2(x >> 32); }

#ifndef __arm__
INLINE u32 from_float(float x)
{
    union {
        float f;
        u32 u;
    } v = { x };
    return v.u;
}
INLINE float to_float(u32 u)
{
    union {
        u32 u;
        float f;
    } v = { u };
    return v.f;
}
INLINE u64 from_double(double x)
{
    union {
        double d;
        u64 u;
    } v = { x };
    return v.u;
}

float __lasm_from_half(u32 h)
{
    u32 sign = (h & 0x8000) << 16, e = h >> 10 & 31, m = h & 1023;
    if (e == 31)
        return to_float(sign | 0x7F800000 | m << 13 | (m ? 1 << 22 : 0));
    if (e)
        return to_float(sign | (e + 112) << 23 | m << 13);
    float r = m * 0x1p-24f;
    return sign ? -r : r;
}

u32 __lasm_narrow(u64 u, int bits, int top)
{
    // `top` ends the exponents.
    u32 sign = (u32)(u >> 63) << 15;
    int e = (int)(u >> 52 & 0x7FF), bias = top >> 1;
    u64 m = u & 0xFFFFFFFFFFFFFULL;
    if (e == 0x7FF)
        return sign | top << bits | (m ? 1 << (bits - 1) | (u32)(m >> (52 - bits)) : 0);
    e += bias - 1023;
    if (e >= top)
        return sign | top << bits;
    m |= 1ULL << 52;
    int cut = 52 - bits;
    if (e <= 0) {
        cut += 1 - e;
        e = 0;
        if (cut > 54)
            cut = 54;
    }
    u64 rest = m & ((1ULL << cut) - 1), half = 1ULL << (cut - 1);
    u32 r = (u32)(m >> cut) + (e ? (e - 1) << bits : 0);
    r += rest > half || (rest == half && r & 1);
    return sign | r;
}

#if defined(__x86_64__) || defined(__riscv)
#define HALF(word) ((union { unsigned short u; _Float16 f; }) { (unsigned short)(word) }.f)
#define HALF_BITS(x) ((union { _Float16 f; unsigned short u; }) { x }.u)
float __extendhfsf2(_Float16 x) { return __lasm_from_half(HALF_BITS(x)); }
double __extendhfdf2(_Float16 x) { return __lasm_from_half(HALF_BITS(x)); }
_Float16 __truncsfhf2(float x) { return HALF(__lasm_narrow(from_double(x), 10, 31)); }
_Float16 __truncdfhf2(double x) { return HALF(__lasm_narrow(from_double(x), 10, 31)); }
int __eqhf2(_Float16 a, _Float16 b)
{
    return __lasm_from_half(HALF_BITS(a)) != __lasm_from_half(HALF_BITS(b));
}
int __nehf2(_Float16 a, _Float16 b) { return __eqhf2(a, b); }
#endif
#define BRAIN(word) ((union { unsigned short u; __bf16 f; }) { (unsigned short)(word) }.f)
#ifdef __x86_64__
long double __extendhfxf2(_Float16 x) { return __lasm_from_half(HALF_BITS(x)); }
INLINE u64 odd(long double x)
{
    // Rounded to odd, so that the second rounding is the only one that counts.
    double d = (double)x;
    u64 u = from_double(d);
    if (d == d && d != x && !(u & 1))
        u += (d < 0 ? d > x : d < x) ? 1 : -1;
    return u;
}
_Float16 __truncxfhf2(long double x) { return HALF(__lasm_narrow(odd(x), 10, 31)); }
__bf16 __truncxfbf2(long double x) { return BRAIN(__lasm_narrow(odd(x), 7, 255)); }
#endif
#if defined(__x86_64__) || defined(__aarch64__)
float __extendbfsf2(__bf16 x)
{
    u32 word = (u32)((union { __bf16 f; unsigned short u; }) { x }.u) << 16;
    return to_float((word & 0x7FFFFFFF) > 0x7F800000 ? word | 1 << 22 : word);
}
__bf16 __trunchfbf2(_Float16 x)
{
    return BRAIN(__lasm_narrow(from_double(__lasm_from_half((union { _Float16 f; unsigned short u; }) { x }.u)), 7, 255));
}
__bf16 __truncsfbf2(float x) { return BRAIN(__lasm_narrow(from_double(x), 7, 255)); }
__bf16 __truncdfbf2(double x) { return BRAIN(__lasm_narrow(from_double(x), 7, 255)); }
#endif
#endif

// glibc's tables for <ctype.h>, from -128 on.
#define ROW16(f, i)                                                                       \
    f(i), f(i + 1), f(i + 2), f(i + 3), f(i + 4), f(i + 5), f(i + 6), f(i + 7), f(i + 8), \
        f(i + 9), f(i + 10), f(i + 11), f(i + 12), f(i + 13), f(i + 14), f(i + 15)
#define ROW128(f, i)                                                                  \
    ROW16(f, i), ROW16(f, i + 16), ROW16(f, i + 32), ROW16(f, i + 48), ROW16(f, i + 64), \
        ROW16(f, i + 80), ROW16(f, i + 96), ROW16(f, i + 112)
#define UP(c) ((c) >= 'A' && (c) <= 'Z')
#define LOW(c) ((c) >= 'a' && (c) <= 'z')
#define DIGIT(c) ((c) >= '0' && (c) <= '9')
#define HEX(c) (DIGIT(c) || ((c) >= 'A' && (c) <= 'F') || ((c) >= 'a' && (c) <= 'f'))
#define WORD(c) (UP(c) || LOW(c) || DIGIT(c))
#define CLASS(c)                                                                             \
    (UP(c) << 8 | LOW(c) << 9 | (UP(c) || LOW(c)) << 10 | DIGIT(c) << 11 | HEX(c) << 12      \
        | (((c) >= 9 && (c) <= 13) || (c) == 32) << 13 | ((c) >= 32 && (c) < 127) << 14      \
        | ((c) > 32 && (c) < 127) << 15 | ((c) == 32 || (c) == 9) << 0                       \
        | (((c) >= 0 && (c) < 32) || (c) == 127) << 1                                        \
        | ((c) > 32 && (c) < 127 && !WORD(c)) << 2 | WORD(c) << 3)
#define DOWN(c) (UP(c) ? (c) + 32 : (c))
#define RAISE(c) (LOW(c) ? (c) - 32 : (c))
const unsigned short __lasm_class[384] = { [128] = ROW128(CLASS, 0) };
const int __lasm_lower[384] = { ROW128(DOWN, -128), ROW128(DOWN, 0), ROW128(DOWN, 128) };
const int __lasm_upper[384] = { ROW128(RAISE, -128), ROW128(RAISE, 0), ROW128(RAISE, 128) };
const unsigned short *__lasm_class_at;
const int *__lasm_lower_at, *__lasm_upper_at;
const unsigned short **__ctype_b_loc(void)
{
    __lasm_class_at = __lasm_class + 128;
    return &__lasm_class_at;
}
int __lasm_own_case[2][384];
INLINE const int *cased(const int *table, int own)
{
    if (__lasm_alphabet != 1)
        return table;
    int *to = __lasm_own_case[own == 'i'];
    for (int i = 0; i < 384; i++)
        to[i] = i == 128 + own ? own : table[i];
    return to;
}
const int **__ctype_tolower_loc(void)
{
    __lasm_lower_at = cased(__lasm_lower, 'I') + 128;
    return &__lasm_lower_at;
}
const int **__ctype_toupper_loc(void)
{
    __lasm_upper_at = cased(__lasm_upper, 'i') + 128;
    return &__lasm_upper_at;
}
