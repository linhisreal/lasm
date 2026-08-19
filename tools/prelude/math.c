#include "base.h"
#include "tables.h"

// Every function here works in pairs of doubles, a number and the rest of it, so the only
// rounding that counts is the last one.
typedef struct {
    double hi, lo;
} two;

double fabs(double x);
double sqrt(double x);
double rint(double x);
double floor(double x);
double ceil(double x);
double trunc(double x);

#define NOT (__builtin_nan(""))
#define INF (__builtin_inf())

INLINE u64 bits(double x)
{
    union {
        double d;
        u64 u;
    } v = { x };
    return v.u;
}

INLINE double from(u64 u)
{
    union {
        u64 u;
        double d;
    } v = { u };
    return v.d;
}

INLINE u32 bitsf(float x)
{
    union {
        float f;
        u32 u;
    } v = { x };
    return v.u;
}

INLINE float fromf(u32 u)
{
    union {
        u32 u;
        float f;
    } v = { u };
    return v.f;
}

INLINE double size(double x) { return __builtin_fabs(x); }
INLINE double sign_of(double x, double y) { return __builtin_copysign(x, y); }

INLINE two fast_sum(double a, double b)
{
    double s = a + b;
    return (two) { s, a - s + b };
}

INLINE two sum(double a, double b)
{
    double s = a + b, t = s - a;
    return (two) { s, a - (s - t) + (b - t) };
}

INLINE two product(double a, double b)
{
    double p = a * b, x = a * 134217729.0, y = b * 134217729.0;
    double ah = x - (x - a), bh = y - (y - b), al = a - ah, bl = b - bh;
    return (two) { p, ah * bh - p + ah * bl + al * bh + al * bl };
}

INLINE two times(two a, two b)
{
    two p = product(a.hi, b.hi);
    return fast_sum(p.hi, p.lo + (a.hi * b.lo + a.lo * b.hi));
}

INLINE two plus(two a, two b)
{
    two s = sum(a.hi, b.hi);
    return fast_sum(s.hi, s.lo + (a.lo + b.lo));
}

INLINE two over(two a, two b)
{
    double q = a.hi / b.hi;
    two p = product(q, b.hi);
    return fast_sum(q, (a.hi - p.hi - p.lo + a.lo - q * b.lo) / b.hi);
}

INLINE two root(two a)
{
    if (a.hi == 0)
        return a;
    double r = __builtin_sqrt(a.hi);
    two p = product(r, r);
    return fast_sum(r, (a.hi - p.hi - p.lo + a.lo) / (2 * r));
}

double scalbn(double x, int n)
{
    if (n > 1023) {
        x *= 0x1p1023;
        n = n > 2046 ? 1023 : n - 1023;
        if (n > 1023)
            n = 1023;
    } else if (n < -1022) {
        // One rounding only: the first step stays normal.
        x *= 0x1p-969;
        n += 969;
        if (n < -1022) {
            x *= 0x1p-969;
            n = n < -1991 ? -1022 : n + 969;
        }
    }
    return x * from((u64)(n + 1023) << 52);
}
double ldexp(double x, int n) { return scalbn(x, n); }
double scalbln(double x, long n)
{
    return scalbn(x, n > 9999 ? 9999 : n < -9999 ? -9999 : (int)n);
}
float scalbnf(float x, int n) { return (float)scalbn(x, n); }
float ldexpf(float x, int n) { return (float)scalbn(x, n); }

// 2^(k / 32 + ...) as a pair to be scaled by 2^n, for |a| < 750.
INLINE two exp_parts(two a, int *n)
{
    double k = __builtin_floor(a.hi * (32 * INVERSE_LN2_HIGH) + 0.5);
    int i = (int)k;
    two r = sum(a.hi - k * LN2_STEP_0, -k * LN2_STEP_1);
    r = fast_sum(r.hi, r.lo + (a.lo - k * LN2_STEP_2));
    double x = r.hi;
    double p = x * x * (0.5 + x * (1.0 / 6 + x * (1.0 / 24 + x * (1.0 / 120 + x * (1.0 / 720 + x * (1.0 / 5040))))));
    two t = { __lasm_exp_table[i & 31][0], __lasm_exp_table[i & 31][1] };
    two q = fast_sum(x, r.lo + p);
    *n = i >> 5;
    two s = product(t.hi, q.hi);
    two all = fast_sum(t.hi, s.hi);
    return (two) { all.hi, all.lo + (s.lo + t.lo + (t.hi * q.lo + t.lo * q.hi)) };
}

__attribute__((noinline)) double __lasm_exp(double hi, double lo)
{
    if (hi != hi)
        return hi;
    if (hi > 710)
        return INF;
    if (hi < -746)
        return 0;
    int n;
    two e = exp_parts((two) { hi, lo }, &n);
    if (n < -1021) {
        // The rest has to take part in the one rounding a tiny result gets.
        two s = fast_sum(e.hi, e.lo);
        double unit = from((u64)(-1074 - n + 52 + 1023) << 52);
        double whole = s.hi + unit;
        double left = s.hi - (whole - unit) + s.lo;
        double kept = whole - unit;
        double step = unit * 0x1p-52;
        if (left > step / 2)
            kept += step;
        else if (left < -step / 2)
            kept -= step;
        return scalbn(kept, n);
    }
    return scalbn(e.hi + e.lo, n);
}

double exp(double x) { return __lasm_exp(x, 0); }
double exp2(double x)
{
    if (size(x) > 1100)
        return __lasm_exp(x, 0);
    if (__builtin_floor(x) == x)
        return scalbn(1, (int)x);
    // The whole part goes into the exponent.
    double k = __builtin_floor(x + 0.5);
    two p = times((two) { x - k, 0 }, (two) { LN2_HIGH, LN2_LOW });
    return k > -1020 ? scalbn(__lasm_exp(p.hi, p.lo), (int)k)
        : ({ two q = times((two) { x, 0 }, (two) { LN2_HIGH, LN2_LOW }); __lasm_exp(q.hi, q.lo); });
}
double exp10(double x)
{
    if (size(x) > 400)
        return __lasm_exp(x * 3, 0);
    two p = times((two) { x, 0 }, (two) { LN10_HIGH, LN10_LOW });
    return __lasm_exp(p.hi, p.lo);
}

__attribute__((noinline)) two __lasm_expm1(double x)
{
    int n;
    two e = exp_parts((two) { x, 0 }, &n);
    double scale = from((u64)(n + 1023) << 52);
    two s = sum(e.hi * scale, -1);
    return fast_sum(s.hi, s.lo + e.lo * scale);
}

double expm1(double x)
{
    if (x != x || x == 0 || size(x) < 0x1p-54)
        return x;
    if (x > 709)
        return exp(x);
    if (x < -40)
        return -1;
    if (size(x) < 0.0054) {
        double z = x * x;
        two s = fast_sum(x, z / 2);
        return s.hi + (s.lo + z * x * (1.0 / 6 + x * (1.0 / 24 + x * (1.0 / 120 + x * (1.0 / 720 + x * (1.0 / 5040))))));
    }
    return __lasm_expm1(x).hi;
}

// The logarithm of hi + lo, for a positive finite `hi`.
__attribute__((noinline)) two __lasm_log(double hi, double lo)
{
    int e = 0;
    if (hi < 0x1p-1022) {
        hi *= 0x1p54;
        lo *= 0x1p54;
        e = -54;
    }
    u64 u = bits(hi);
    // The number becomes one from 180/256 up to 360/256.
    int shift = (int)((i64)(u - 0x3FE6800000000000ULL) >> 52);
    e += shift;
    double scale = from((u64)(1023 - shift) << 52);
    double m = from(u - ((u64)(i64)shift << 52));
    lo = shift > 1000 ? 0 : lo * scale;
    const double *row = __lasm_log_table[(int)(m * 256) - 180];
    double top = from(bits(m) & 0xFFFFFFFFF8000000ULL);
    two r = sum(top * row[0] - 1, (m - top) * row[0]);
    r = fast_sum(r.hi, r.lo + lo * row[0]);
    double x = r.hi;
    two square = product(x, x);
    double tail = x * square.hi * (1.0 / 3 - x * (1.0 / 4 - x * (1.0 / 5 - x * (1.0 / 6 - x * (1.0 / 7
        - x * (1.0 / 8 - x * (1.0 / 9)))))));
    // x^3 / 3 is close enough to the end of a double to need its own rest in `pow`.
    two s = sum(e * LN2_SHORT, row[1]);
    two t = sum(s.hi, r.hi);
    two v = sum(t.hi, -square.hi / 2);
    double rest = s.lo + t.lo + v.lo + (e * LN2_REST + row[2] + r.lo - x * r.lo - square.lo / 2);
    two w = sum(v.hi, tail);
    return fast_sum(w.hi, w.lo + rest);
}

INLINE int log_edge(double x, double *result)
{
    if (x > 0 && x < INF)
        return 0;
    *result = x == 0 ? -INF : x < 0 ? NOT : x;
    return 1;
}

double log(double x)
{
    double edge;
    return log_edge(x, &edge) ? edge : __lasm_log(x, 0).hi;
}

double log2(double x)
{
    double edge;
    if (log_edge(x, &edge))
        return edge;
    two l = times(__lasm_log(x, 0), (two) { INVERSE_LN2_HIGH, INVERSE_LN2_LOW });
    return l.hi;
}

double log10(double x)
{
    double edge;
    if (log_edge(x, &edge))
        return edge;
    return times(__lasm_log(x, 0), (two) { INVERSE_LN10_HIGH, INVERSE_LN10_LOW }).hi;
}

double log1p(double x)
{
    if (x != x || x == INF || size(x) < 0x1p-54)
        return x;
    if (x <= -1)
        return x == -1 ? -INF : NOT;
    two s = sum(1, x);
    return __lasm_log(s.hi, s.lo).hi;
}

double pow(double x, double y)
{
    if (y == 0 || x == 1)
        return 1;
    if (x != x || y != y)
        return x + y;
    double a = size(x);
    int whole = size(y) >= 0x1p53 || __builtin_trunc(y) == y;
    int odd = whole && size(y) < 0x1p53 && (i64)y & 1;
    if (size(y) == INF)
        return a == 1 ? 1 : (a > 1) == (y > 0) ? INF : 0;
    if (a == 0 || a == INF) {
        double r = (a == 0) == (y < 0) ? INF : 0;
        return odd ? sign_of(r, x) : r;
    }
    if (x < 0 && !whole)
        return NOT;
    double r;
    if (a == 1) {
        r = 1;
    } else if (size(y) > 0x1p65) {
        r = (a > 1) == (y > 0) ? INF : 0;
    } else {
        two p = times(__lasm_log(a, 0), (two) { y, 0 });
        r = __lasm_exp(p.hi, p.lo);
    }
    return odd && x < 0 ? -r : r;
}

double cbrt(double x)
{
    if (x == 0 || !(size(x) < INF))
        return x;
    two p = times(__lasm_log(size(x), 0), (two) { THIRD_HIGH, THIRD_LOW });
    return sign_of(__lasm_exp(p.hi, p.lo), x);
}

// e^x / 2, which can be a number where e^x isn't.
double __lasm_half_exp(double x)
{
    int n;
    two e = exp_parts((two) { x, 0 }, &n);
    return scalbn(e.hi + e.lo, n - 1);
}

double sinh(double x)
{
    double a = size(x);
    if (!(a < INF) || a < 0x1p-28)
        return x;
    if (a < 0.02) {
        double z = x * x;
        return x + x * z * (1.0 / 6 + z * (1.0 / 120 + z * (1.0 / 5040 + z * (1.0 / 362880))));
    }
    if (a > 40)
        return sign_of(a > 711 ? INF : __lasm_half_exp(a), x);
    two e = __lasm_expm1(a), one = plus(e, (two) { 1, 0 });
    return sign_of(plus(e, over(e, one)).hi / 2, x);
}

double cosh(double x)
{
    double a = size(x);
    if (!(a < INF))
        return a;
    if (a > 40)
        return a > 711 ? INF : __lasm_half_exp(a);
    int n;
    two e = exp_parts((two) { a, 0 }, &n);
    double scale = from((u64)(n + 1023) << 52);
    e = fast_sum(e.hi * scale, e.lo * scale);
    return plus(e, over((two) { 1, 0 }, e)).hi / 2;
}

double tanh(double x)
{
    double a = size(x);
    if (!(a < INF))
        return x != x ? x : sign_of(1, x);
    if (a < 0x1p-28)
        return x;
    if (a > 22)
        return sign_of(1, x);
    if (a < 0.01) {
        double z = x * x;
        return x - x * z * (1.0 / 3 - z * (2.0 / 15 - z * (17.0 / 315 - z * (62.0 / 2835))));
    }
    two e = __lasm_expm1(2 * a);
    return sign_of(over(e, plus(e, (two) { 2, 0 })).hi, x);
}

double asinh(double x)
{
    double a = size(x);
    if (!(a < INF) || a < 0x1p-28)
        return x;
    if (a > 0x1p28)
        return sign_of(plus(__lasm_log(a, 0), (two) { LN2_HIGH, LN2_LOW }).hi, x);
    if (a < 0.01) {
        double z = x * x;
        return x - x * z * (1.0 / 6 - z * (3.0 / 40 - z * (15.0 / 336 - z * (105.0 / 3456))));
    }
    two r = root(plus(product(a, a), (two) { 1, 0 }));
    two s = plus(r, (two) { a, 0 });
    return sign_of(__lasm_log(s.hi, s.lo).hi, x);
}

double acosh(double x)
{
    if (!(x >= 1))
        return x != x ? x : NOT;
    if (x == INF)
        return x;
    if (x > 0x1p28)
        return plus(__lasm_log(x, 0), (two) { LN2_HIGH, LN2_LOW }).hi;
    // log1p(t + sqrt(2 t + t^2)) with t = x - 1 keeps the small ones.
    double t = x - 1;
    two s = plus(root(plus(product(t, t), (two) { 2 * t, 0 })), (two) { t, 0 });
    two one = sum(1, s.hi);
    return __lasm_log(one.hi, one.lo + s.lo).hi;
}

double atanh(double x)
{
    double a = size(x);
    if (!(a < 1))
        return a == 1 ? sign_of(INF, x) : x != x ? x : NOT;
    if (a < 0x1p-28)
        return x;
    if (a < 0.01) {
        double z = x * x;
        return x + x * z * (1.0 / 3 + z * (1.0 / 5 + z * (1.0 / 7 + z * (1.0 / 9))));
    }
    two q = over(sum(1, a), sum(1, -a));
    return sign_of(__lasm_log(q.hi, q.lo).hi / 2, x);
}

// The angle less a whole number of quarter turns, whose last two bits come back.
__attribute__((noinline)) int __lasm_quarters(double x, two *r)
{
    double a = size(x);
    if (a <= 0.7853981633974483) {
        *r = (two) { x, 0 };
        return 0;
    }
    if (a < 0x1p20) {
        double k = __builtin_floor(x * (1 / HALF_PI_HIGH) + 0.5);
        two s = sum(x - k * HALF_PI_STEP_0, -k * HALF_PI_STEP_1);
        two p = product(k, HALF_PI_STEP_2);
        two t = sum(s.hi, -p.hi);
        *r = fast_sum(t.hi, t.lo + s.lo - p.lo);
        return (int)k & 3;
    }
    // x is m * 2^e; the bits of 2/pi that only add whole turns are skipped.
    u64 u = bits(a), m = (u & 0xFFFFFFFFFFFFFULL) | 1ULL << 52;
    int e = (int)(u >> 52) - 1075, skip = e > 2 ? (e - 2) / 32 : 0;
    u32 part[7], ml = (u32)m, mh = m >> 32;
    u64 carry = 0;
    u32 all[9];
    for (int i = 0; i < 7; i++)
        part[i] = skip + i < 38 ? __lasm_two_over_pi[skip + i] : 0;
    // all is m * part, its most significant word first; all[1] ends at 2^(e - 32 * skip).
    for (int i = 6; i >= 0; i--) {
        u64 t = (u64)part[i] * ml + carry;
        all[i + 2] = (u32)t;
        carry = t >> 32;
    }
    all[1] = (u32)carry;
    carry = 0;
    for (int i = 6; i >= 0; i--) {
        u64 t = (u64)part[i] * mh + all[i + 1] + carry;
        all[i + 1] = (u32)t;
        carry = t >> 32;
    }
    all[0] = (u32)carry;
    int left = e - 32 * skip + 32, word = left / 32, bit = left % 32;
    u32 w[5];
    for (int i = 0; i < 5; i++) {
        int at = word + i;
        u64 both = (u64)(at < 9 ? all[at] : 0) << 32 | (at + 1 < 9 ? all[at + 1] : 0);
        w[i] = (u32)(both << bit >> 32);
    }
    // w[0] is the whole part and the words after it the fraction.
    u32 k = w[0];
    int up = w[1] >> 31;
    if (up) {
        k++;
        for (int i = 1; i < 5; i++)
            w[i] = ~w[i];
    }
    two f = sum(w[1] * 0x1p-32, w[2] * 0x1p-64);
    f = plus(f, sum(w[3] * 0x1p-96, w[4] * 0x1p-128));
    f = times(f, (two) { HALF_PI_HIGH, HALF_PI_LOW });
    if (up != (x < 0))
        f = (two) { -f.hi, -f.lo };
    *r = f;
    return (x < 0 ? -k : k) & 3;
}

__attribute__((noinline)) double __lasm_sin(two r)
{
    double x = r.hi, z = x * x;
    double p = z * x * (-1.0 / 6 + z * (1.0 / 120 + z * (-1.0 / 5040 + z * (1.0 / 362880
        + z * (-1.0 / 39916800 + z * (1.0 / 6227020800.0 + z * (-1.0 / 1307674368000.0
        + z * (1.0 / 355687428096000.0))))))));
    return x + (p + r.lo * (1 - z / 2));
}

__attribute__((noinline)) double __lasm_cos(two r)
{
    double x = r.hi, z = x * x;
    double p = z * z * (1.0 / 24 + z * (-1.0 / 720 + z * (1.0 / 40320 + z * (-1.0 / 3628800
        + z * (1.0 / 479001600 + z * (-1.0 / 87178291200.0 + z * (1.0 / 20922789888000.0)))))));
    two s = fast_sum(1, -z / 2);
    return s.hi + (s.lo + p - x * r.lo);
}

double sin(double x)
{
    if (!(size(x) < INF))
        return x != x ? x : NOT;
    if (size(x) < 0x1p-27)
        return x;
    two r;
    int k = __lasm_quarters(x, &r);
    double s = k & 1 ? __lasm_cos(r) : __lasm_sin(r);
    return k & 2 ? -s : s;
}

double cos(double x)
{
    if (!(size(x) < INF))
        return x != x ? x : NOT;
    two r;
    int k = __lasm_quarters(x, &r) + 1;
    double s = k & 1 ? __lasm_cos(r) : __lasm_sin(r);
    return k & 2 ? -s : s;
}

void sincos(double x, double *s, double *c)
{
    if (!(size(x) < INF)) {
        *s = *c = x != x ? x : NOT;
        return;
    }
    two r;
    int k = __lasm_quarters(x, &r);
    double a = size(x) < 0x1p-27 ? x : __lasm_sin(r), b = __lasm_cos(r);
    double t = k & 1 ? b : a, u = k & 1 ? a : b;
    *s = k & 2 ? -t : t;
    *c = (k + 1) & 2 ? -u : u;
}

double tan(double x)
{
    if (!(size(x) < INF))
        return x != x ? x : NOT;
    if (size(x) < 0x1p-27)
        return x;
    two r;
    int k = __lasm_quarters(x, &r);
    // Both series again, as pairs, so that the quotient is rounded once.
    double y = r.hi, z = y * y;
    two square = product(y, y);
    double p = z * y * (1.0 / 120 + z * (-1.0 / 5040 + z * (1.0 / 362880 + z * (-1.0 / 39916800
        + z * (1.0 / 6227020800.0 + z * (-1.0 / 1307674368000.0 + z * (1.0 / 355687428096000.0)))))));
    two cube = times(square, (two) { y, 0 });
    two sixth = over(cube, (two) { -6, 0 });
    two s = plus((two) { y, r.lo * (1 - z / 2) }, plus(sixth, (two) { p * z, 0 }));
    double q = z * z * (1.0 / 24 + z * (-1.0 / 720 + z * (1.0 / 40320 + z * (-1.0 / 3628800
        + z * (1.0 / 479001600 + z * (-1.0 / 87178291200.0 + z * (1.0 / 20922789888000.0)))))));
    two c = plus(sum(1, -square.hi / 2), (two) { q, -square.lo / 2 - y * r.lo });
    return k & 1 ? -over(c, s).hi : over(s, c).hi;
}

// The angle whose tangent is q, from 0 to a quarter turn.
__attribute__((noinline)) two __lasm_atan(two q)
{
    int inverse = q.hi > 1;
    if (inverse)
        q = over((two) { 1, 0 }, q);
    int i = (int)(q.hi * 16 + 0.5);
    double c = i / 16.0;
    two t = q;
    if (i)
        t = over(plus(q, (two) { -c, 0 }), plus((two) { 1, 0 }, (two) { q.hi * c, q.lo * c }));
    double x = t.hi, z = x * x;
    double p = x * z * (-1.0 / 3 + z * (1.0 / 5 + z * (-1.0 / 7 + z * (1.0 / 9 + z * (-1.0 / 11)))));
    two s = plus((two) { __lasm_atan_table[i][0], __lasm_atan_table[i][1] }, fast_sum(x, p + t.lo));
    if (inverse)
        s = plus((two) { HALF_PI_HIGH, HALF_PI_LOW }, (two) { -s.hi, -s.lo });
    return s;
}

double atan(double x)
{
    double a = size(x);
    if (x != x || a < 0x1p-27)
        return x;
    if (a > 0x1p60)
        return sign_of(HALF_PI_HIGH, x);
    return sign_of(__lasm_atan((two) { a, 0 }).hi, x);
}

INLINE two angle(two y, two x)
{
    return y.hi > x.hi * 0x1p60 ? (two) { HALF_PI_HIGH, HALF_PI_LOW } : __lasm_atan(over(y, x));
}

double atan2(double y, double x)
{
    if (x != x || y != y)
        return x + y;
    double a = size(y), b = size(x);
    int back = __builtin_signbit(x);
    if (a == 0)
        return back ? sign_of(PI_HIGH, y) : y;
    if (b == 0)
        return sign_of(HALF_PI_HIGH, y);
    if (a == INF || b == INF) {
        double r = a != INF ? 0 : b != INF ? HALF_PI_HIGH : HALF_PI_HIGH / 2;
        if (back)
            r = a != INF ? PI_HIGH : b != INF ? r : 3 * (HALF_PI_HIGH / 2);
        return sign_of(r, y);
    }
    // Away from the ends, so that the quotient's rest can be worked out.
    if (a > 0x1p500 || b > 0x1p500) {
        a *= 0x1p-600;
        b *= 0x1p-600;
    } else if (a < 0x1p-400 || b < 0x1p-400) {
        a *= 0x1p500;
        b *= 0x1p500;
    }
    if (a < b * 0x1p-60)
        return back ? sign_of(PI_HIGH, y) : y / x;
    two r = angle((two) { a, 0 }, (two) { b, 0 });
    if (back)
        r = plus((two) { PI_HIGH, PI_LOW }, (two) { -r.hi, -r.lo });
    return sign_of(r.hi, y);
}

double asin(double x)
{
    double a = size(x);
    if (!(a <= 1))
        return x != x ? x : NOT;
    if (a < 0x1p-27)
        return x;
    two rest = plus((two) { 1, 0 }, (two) { -product(a, a).hi, -product(a, a).lo });
    return sign_of(angle((two) { a, 0 }, root(rest)).hi, x);
}

double acos(double x)
{
    double a = size(x);
    if (!(a <= 1))
        return x != x ? x : NOT;
    if (a < 0x1p-60)
        return HALF_PI_HIGH;
    two rest = a > 0.5 ? times(sum(1, -a), sum(1, a))
        : plus((two) { 1, 0 }, (two) { -product(a, a).hi, -product(a, a).lo });
    two r = angle(root(rest), (two) { a, 0 });
    if (x < 0)
        r = plus((two) { PI_HIGH, PI_LOW }, (two) { -r.hi, -r.lo });
    return r.hi;
}

double hypot(double x, double y)
{
    double a = size(x), b = size(y);
    if (a == INF || b == INF)
        return INF;
    if (a != a || b != b)
        return a + b;
    if (a < b) {
        double t = a;
        a = b;
        b = t;
    }
    if (b <= a * 0x1p-60)
        return a + b;
    double scale = 1;
    if (a > 0x1p500) {
        scale = 0x1p600;
        a *= 0x1p-600;
        b *= 0x1p-600;
    } else if (b < 0x1p-400) {
        scale = 0x1p-600;
        a *= 0x1p600;
        b *= 0x1p600;
    }
    return root(plus(product(a, a), product(b, b))).hi * scale;
}

float hypotf(float x, float y)
{
    if (size(x) == INF || size(y) == INF)
        return INF;
    return (float)__builtin_sqrt((double)x * x + (double)y * y);
}

INLINE double remainder_of(double x, double y, int near, int *quotient)
{
    if (x != x || y != y)
        return x + y;
    double b = size(y);
    if (size(x) == INF || b == 0)
        return NOT;
    u64 a = bits(x) & ~0ULL >> 1, d = bits(b), q = 0;
    if (b < INF && a >= (near ? 0 : d)) {
        int ea = a >> 52, ed = d >> 52;
        u64 m = a & 0xFFFFFFFFFFFFFULL, n = d & 0xFFFFFFFFFFFFFULL;
        m = ea ? m | 1ULL << 52 : (ea = 1, m);
        n = ed ? n | 1ULL << 52 : (ed = 1, n);
        for (; m && !(m >> 52); ea--)
            m <<= 1;
        for (; !(n >> 52); ed--)
            n <<= 1;
        if (ea < ed) {
            // Only the nearest multiple can be another one than 0.
            if (near && ea + 1 >= ed && 2 * size(x) > b) {
                q = 1;
                *quotient = q;
                return sign_of(1, x) * (size(x) - b);
            }
            *quotient = 0;
            return x;
        }
        for (;;) {
            q <<= 1;
            if (m >= n) {
                m -= n;
                q |= 1;
            }
            if (ea == ed)
                break;
            m <<= 1;
            ea--;
        }
        int minus = 0;
        if (near && (2 * m > n || (2 * m == n && q & 1))) {
            m = n - m;
            q++;
            minus = 1;
        }
        double r = scalbn(m, ed - 1075);
        *quotient = (int)(q & 0x7FFFFFFF);
        return sign_of(1, x) * (minus ? -r : r);
    }
    *quotient = 0;
    return x;
}

double fmod(double x, double y)
{
    int q;
    return remainder_of(x, y, 0, &q);
}

double remquo(double x, double y, int *quotient)
{
    int q = 0;
    double r = remainder_of(x, y, 1, &q);
    q &= 7;
    *quotient = __builtin_signbit(x) != __builtin_signbit(y) ? -q : q;
    return r;
}

double remainder(double x, double y)
{
    int q;
    return remquo(x, y, &q);
}
double drem(double x, double y) { return remainder(x, y); }

double frexp(double x, int *e)
{
    *e = 0;
    if (x == 0 || !(size(x) < INF))
        return x;
    if (size(x) < 0x1p-1022) {
        x *= 0x1p54;
        *e = -54;
    }
    u64 u = bits(x);
    *e += (int)(u >> 52 & 0x7FF) - 1022;
    return from((u & ~(0x7FFULL << 52)) | 1022ULL << 52);
}
float frexpf(float x, int *e) { return (float)frexp(x, e); }

int ilogb(double x)
{
    if (x == 0)
#ifdef __x86_64__
        return -2147483647 - 1;
#else
        return -2147483647;
#endif
    if (!(size(x) < INF))
#ifdef __x86_64__
        return x != x ? -2147483647 - 1 : 2147483647;
#else
        return 2147483647;
#endif
    int e;
    frexp(x, &e);
    return e - 1;
}
int ilogbf(float x) { return ilogb(x); }
double logb(double x)
{
    return x == 0 ? -INF : !(size(x) < INF) ? x * x : ilogb(x);
}
float logbf(float x) { return (float)logb(x); }

double modf(double x, double *whole)
{
    *whole = size(x) < 0x1p52 ? __builtin_trunc(x) : x;
    return x != x ? x : size(x) == INF ? sign_of(0, x) : sign_of(x - *whole, x);
}
float modff(float x, float *whole)
{
    double w;
    float r = (float)modf(x, &w);
    *whole = (float)w;
    return r;
}

double copysign(double x, double y) { return sign_of(x, y); }
float copysignf(float x, float y) { return __builtin_copysignf(x, y); }
double fdim(double x, double y) { return x != x || y != y ? x + y : x > y ? x - y : 0; }
float fdimf(float x, float y) { return x != x || y != y ? x + y : x > y ? x - y : 0; }

double nextafter(double x, double y)
{
    if (x != x || y != y)
        return x + y;
    if (x == y)
        return y;
    if (x == 0)
        return sign_of(0x1p-1074, y);
    return from(bits(x) + ((x < y) == (x > 0) ? 1 : -1));
}
float nextafterf(float x, float y)
{
    if (x != x || y != y)
        return x + y;
    if (x == y)
        return y;
    if (x == 0)
        return __builtin_copysignf(0x1p-149f, y);
    return fromf(bitsf(x) + ((x < y) == (x > 0) ? 1 : -1));
}

double round(double x)
{
    if (!(size(x) < 0x1p52))
        return x;
    double t = __builtin_trunc(x);
    return sign_of(size(x - t) >= 0.5 ? t + sign_of(1, x) : t, x);
}
float roundf(float x) { return (float)round(x); }
double roundeven(double x)
{
    if (!(size(x) < 0x1p52))
        return x;
    double t = __builtin_trunc(x), left = size(x - t), half = t / 2;
    int up = left > 0.5 || (left == 0.5 && __builtin_trunc(half) != half);
    return sign_of(up ? t + sign_of(1, x) : t, x);
}
float roundevenf(float x) { return (float)roundeven(x); }
double nearbyint(double x) { return rint(x); }
float floorf(float x) { return (float)floor(x); }
float ceilf(float x) { return (float)ceil(x); }
float truncf(float x) { return (float)trunc(x); }
float rintf(float x) { return (float)rint(x); }
float nearbyintf(float x) { return (float)rint(x); }
long lround(double x) { return (long)round(x); }
long lroundf(float x) { return (long)round(x); }
i64 llround(double x) { return (i64)round(x); }
i64 llroundf(float x) { return (i64)round(x); }
long lrint(double x) { return (long)rint(x); }
long lrintf(float x) { return (long)rint(x); }
i64 llrint(double x) { return (i64)rint(x); }
i64 llrintf(float x) { return (i64)rint(x); }

double __powidf2(double x, int n)
{
    u32 m = n < 0 ? -(u32)n : (u32)n;
    double r = m & 1 ? x : 1;
    while (m >>= 1) {
        x *= x;
        if (m & 1)
            r *= x;
    }
    return n < 0 ? 1 / r : r;
}
float __powisf2(float x, int n)
{
    u32 m = n < 0 ? -(u32)n : (u32)n;
    float r = m & 1 ? x : 1;
    while (m >>= 1) {
        x *= x;
        if (m & 1)
            r *= x;
    }
    return n < 0 ? 1 / r : r;
}

// The trapezoid rule for erfc's integral, with steps of a half. Exact to a double from 1/2 on.
__attribute__((noinline)) double __lasm_erfc(double x)
{
    two square = product(x, x);
    double rest = 0;
    for (int n = 11; n >= 0; n--)
        rest += __lasm_erfc_steps[n] / ((n + 1) * (n + 1) * 0.25 + square.hi);
    two all = plus(over((two) { 1, 0 }, square), (two) { 2 * rest, 0 });
    all = times(all, over((two) { x / 2, 0 }, (two) { PI_HIGH, PI_LOW }));
    int n;
    two e = exp_parts((two) { -square.hi, -square.lo }, &n);
    all = times(all, e);
    if (x > 6)
        return scalbn(all.hi, n);
    double scale = from((u64)(n + 1023) << 52);
    double turn = exp(4 * PI_HIGH * x);
    return sum(all.hi * scale, -2 / (turn - 1)).hi + all.lo * scale;
}

// For |x| < 1.
__attribute__((noinline)) two __lasm_erf(double x)
{
    double z = x * x, term = 1, rest = 0;
    double power[19];
    for (int n = 1; n < 19; n++) {
        term *= -z / n;
        power[n] = term / (2 * n + 1);
    }
    for (int n = 18; n; n--)
        rest += power[n];
    two first = over((two) { 2 * x, 0 }, (two) { ROOT_PI_HIGH, ROOT_PI_LOW });
    two more = product(first.hi, rest);
    return plus(first, more);
}

double erf(double x)
{
    double a = size(x);
    if (x != x)
        return x;
    if (a < 0.5)
        return a < 0x1p-1000 ? x * (2 / ROOT_PI_HIGH) : __lasm_erf(x).hi;
    return sign_of(a > 6 ? 1 : 1 - __lasm_erfc(a), x);
}

double erfc(double x)
{
    if (x != x)
        return x;
    if (size(x) < 0.5)
        return plus((two) { 1, 0 }, __lasm_erf(-x)).hi;
    if (x > 27.3)
        return 0;
    return x > 0 ? __lasm_erfc(x) : x < -6 ? 2 : 2 - __lasm_erfc(-x);
}

// Stirling's series for the logarithm of gamma, from 15 on.
__attribute__((noinline)) two __lasm_stirling(two x)
{
    double y = 1 / x.hi, z = y * y;
    double tail = y * z * (-1.0 / 360 + z * (1.0 / 1260 + z * (-1.0 / 1680 + z * (1.0 / 1188
        + z * (-691.0 / 360360 + z * (1.0 / 156 + z * (-3617.0 / 122400)))))));
    two all = times(__lasm_log(x.hi, x.lo), plus(x, (two) { -0.5, 0 }));
    all = plus(all, (two) { -x.hi, -x.lo });
    all = plus(all, (two) { HALF_LOG_TAU_HIGH, HALF_LOG_TAU_LOW });
    two first = over((two) { 1, 0 }, times(x, (two) { 12, 0 }));
    return plus(all, plus(first, (two) { tail, 0 }));
}

// x (x + 1) (x + 2) ... up to 15, which `x` becomes.
INLINE two climb(two *x)
{
    two all = { 1, 0 };
    while (x->hi < 15) {
        all = times(all, *x);
        *x = plus(*x, (two) { 1, 0 });
    }
    return all;
}

// The sine of pi x, for an `x` that isn't whole.
INLINE double sine_of_turns(double x)
{
    double whole = rint(x), part = x - whole, a = size(part);
    two pi = { PI_HIGH, PI_LOW };
    double s = a > 0.25 ? __lasm_cos(times(pi, (two) { 0.5 - a, 0 })) : __lasm_sin(times(pi, (two) { a, 0 }));
    int odd = whole / 2 != __builtin_floor(whole / 2);
    return (part < 0) != odd ? -s : s;
}

double tgamma(double x)
{
    double a = size(x);
    if (x != x || x == INF)
        return x;
    if (a < 0x1p-54)
        return 1 / x;
    if (__builtin_floor(x) == x && x < 25) {
        if (x < 0)
            return NOT;
        two all = { 1, 0 };
        for (int n = 2; n < x; n++)
            all = times(all, (two) { n, 0 });
        return all.hi;
    }
    if (x > 172)
        return INF;
    if (x < -184)
        return sine_of_turns(x) < 0 ? -0.0 : 0;
    two up = x < 0 ? sum(1, -x) : (two) { x, 0 };
    two below = climb(&up), log = __lasm_stirling(up);
    int n;
    two e = over(exp_parts(log, &n), below);
    if (x > 0)
        return scalbn(e.hi, n);
    // Gamma of x times gamma of 1 - x is pi / sin(pi x).
    two s = times(e, (two) { sine_of_turns(x), 0 });
    return scalbn(over((two) { PI_HIGH, PI_LOW }, s).hi, -n);
}

int signgam;

double lgamma_r(double x, int *sign)
{
    double a = size(x);
    *sign = x < 0 || (x == 0 && bits(x) >> 63) ? -1 : 1;
    if (x != x || a == INF)
        return x * x;
    if (a < 0x1p-54)
        return a == 0 ? INF : -log(a);
    if (x > 0x1p60)
        return x * (log(x) - 1);
    if (x < 0) {
        if (__builtin_floor(x) == x) {
            *sign = 1;
            return INF;
        }
        double s = sine_of_turns(x);
        *sign = s < 0 ? -1 : 1;
        two up = sum(1, -x), below = climb(&up);
        two q = over(times((two) { PI_HIGH, PI_LOW }, below), (two) { size(s), 0 });
        two log = __lasm_stirling(up);
        return plus(__lasm_log(q.hi, q.lo), (two) { -log.hi, -log.lo }).hi;
    }
    // Near 1 and 2 the result is next to nothing, and the series is short.
    double t = x < 1.5 ? x - 1 : x - 2;
    if (size(t) < 0x1p-9) {
        two rest = product(t, EULER_HIGH);
        rest.lo += t * EULER_LOW;
        double more = t * t * (0.8224670334241132 + t * (-0.40068563438653143 + t * (0.27058080842778454
            + t * (-0.20738555102867398 + t * 0.1695571769974082))));
        two one = fast_sum(-rest.hi, -rest.lo + more);
        if (x < 1.5)
            return one.hi;
        return t == 0 ? 0 : plus(one, ({ two l = sum(1, t); __lasm_log(l.hi, l.lo); })).hi;
    }
    two up = { x, 0 }, below = climb(&up), log = __lasm_stirling(up);
    if (x >= 15)
        return log.hi;
    below = __lasm_log(below.hi, below.lo);
    return plus(log, (two) { -below.hi, -below.lo }).hi;
}

double lgamma(double x) { return lgamma_r(x, &signgam); }

INLINE two divided(two a, double by) { return over(a, (two) { by, 0 }); }

// J of order 0 or 1, or Y if `second`, for x > 0. Pairs leave enough digits where the series'
// terms cancel, and from 25 on the asymptotic series is exact to a double.
__attribute__((noinline)) double __lasm_bessel(double x, int order, int second)
{
    if (x < 25) {
        two half = { x / 2, 0 }, square = product(half.hi, half.hi);
        two term = order ? half : (two) { 1, 0 }, all = term, other = { 0, 0 }, turns = { 0, 0 };
        if (order)
            other = term;
        for (int k = 1; k < 90; k++) {
            term = divided(times(term, square), -(double)k * (k + order));
            all = plus(all, term);
            // With H the harmonic numbers: H(k) for order 0, H(k) + H(k + 1) for order 1.
            turns = plus(turns, divided((two) { 1, 0 }, k));
            two h = order ? plus(plus(turns, turns), divided((two) { 1, 0 }, k + 1)) : turns;
            if (second)
                other = plus(other, times(term, h));
            if (size(term.hi) < 0x1p-110)
                break;
        }
        if (!second)
            return all.hi;
        two log = plus(__lasm_log(x / 2, 0), (two) { EULER_HIGH, EULER_LOW });
        all = times(all, log);
        if (order) {
            other = plus(divided(other, 2), divided((two) { 1, 0 }, x));
        }
        all = plus(all, (two) { -other.hi, -other.lo });
        return over(all, (two) { HALF_PI_HIGH, HALF_PI_LOW }).hi;
    }
    double p = 1, q = 0, term = 1;
    if (x < 0x1p60)
        for (int k = 1; k < 60; k++) {
            double odd = 2 * k - 1, next = term * (4 * order - odd * odd) / (8 * k * x);
            if (size(next) > size(term) || size(next) < 0x1p-60)
                break;
            term = next;
            if (k & 1)
                q += k & 2 ? -term : term;
            else
                p += k & 2 ? -term : term;
        }
    double s, c;
    sincos(x, &s, &c);
    // The angle is an eighth of a turn less than x, or three eighths.
    double a = order ? s - c : c + s, b = order ? -(s + c) : s - c;
    double wave = second ? p * b + q * a : p * a - q * b;
    return wave * (1 / ROOT_PI_HIGH) / sqrt(x);
}

double j0(double x)
{
    double a = size(x);
    if (!(a < INF))
        return x != x ? x : 0;
    return __lasm_bessel(a, 0, 0);
}
double j1(double x)
{
    double a = size(x);
    if (!(a < INF))
        return x != x ? x : sign_of(0, x);
    if (a < 0x1p-27)
        return x / 2;
    double r = __lasm_bessel(a, 1, 0);
    return x < 0 ? -r : r;
}

INLINE int no_bessel(double x, double *result)
{
    if (x > 0 && x < INF)
        return 0;
    *result = x == 0 ? -INF : x == INF ? 0 : x < 0 ? NOT : x;
    return 1;
}

double y0(double x)
{
    double edge;
    return no_bessel(x, &edge) ? edge : __lasm_bessel(x, 0, 1);
}
double y1(double x)
{
    double edge;
    if (no_bessel(x, &edge))
        return edge;
    return x < 0x1p-54 ? -1 / (HALF_PI_HIGH * x) : __lasm_bessel(x, 1, 1);
}

double jn(int n, double x)
{
    if (x != x)
        return x;
    // J(-n, x) is J(n, -x).
    if (n < 0) {
        n = -n;
        x = -x;
    }
    if (n < 2)
        return n ? j1(x) : j0(x);
    double a = size(x), r;
    if (a == 0 || a == INF)
        return n & 1 ? sign_of(0, x) : 0;
    if (n <= a) {
        double before = __lasm_bessel(a, 0, 0), now = __lasm_bessel(a, 1, 0);
        for (int k = 1; k < n; k++) {
            double next = 2 * k / a * now - before;
            before = now;
            now = next;
        }
        r = now;
    } else {
        // The ratio J(n) / J(n - 1) as a continued fraction, then down to an order that is known.
        double top = 2.0 / a, down = 0;
        for (int k = n + 60 + (int)(2 * sqrt(40.0 * n)); k >= n; k--)
            down = 1 / (k * top - down);
        double above = down, now = 1, log = 0;
        for (int k = n - 1; k > 0; k--) {
            double below = k * top * now - above;
            above = now;
            now = below;
            if (now > 0x1p300 || now < -0x1p300) {
                now *= 0x1p-300;
                above *= 0x1p-300;
                log++;
            }
        }
        // `now` stands for J0 and `above` for J1; the greater one gives the scale.
        double zero = __lasm_bessel(a, 0, 0), one = a < 0x1p-27 ? a / 2 : __lasm_bessel(a, 1, 0);
        r = down * (size(zero) >= size(one) ? zero / now : one / above);
        for (; log > 0 && r; log--)
            r *= 0x1p-300;
    }
    return x < 0 && n & 1 ? -r : r;
}

double yn(int n, double x)
{
    double edge;
    int minus = n < 0 && n & 1;
    if (n < 0)
        n = -n;
    if (no_bessel(x, &edge))
        return x == 0 && minus ? -edge : edge;
    double before = y0(x), now = y1(x);
    if (!n)
        return before;
    for (int k = 1; k < n && now > -INF; k++) {
        double next = 2 * k / x * now - before;
        before = now;
        now = next;
    }
    return minus ? -now : now;
}
float jnf(int n, float x) { return (float)jn(n, x); }
float ynf(int n, float x) { return (float)yn(n, x); }

#define FLOAT(name) \
    float name##f(float x) { return (float)name(x); }
#define FLOAT2(name) \
    float name##f(float x, float y) { return (float)name(x, y); }
FLOAT(exp)
FLOAT(exp2)
FLOAT(exp10)
FLOAT(expm1)
FLOAT(log)
FLOAT(log2)
FLOAT(log10)
FLOAT(log1p)
FLOAT(cbrt)
FLOAT(sinh)
FLOAT(cosh)
FLOAT(tanh)
FLOAT(asinh)
FLOAT(acosh)
FLOAT(atanh)
FLOAT(sin)
FLOAT(cos)
FLOAT(tan)
FLOAT(asin)
FLOAT(acos)
FLOAT(atan)
FLOAT(erf)
FLOAT(erfc)
FLOAT(tgamma)
FLOAT(lgamma)
FLOAT(j0)
FLOAT(j1)
FLOAT(y0)
FLOAT(y1)
FLOAT2(atan2)
FLOAT2(pow)
FLOAT2(fmod)
FLOAT2(remainder)
float remquof(float x, float y, int *q) { return (float)remquo(x, y, q); }
void sincosf(float x, float *s, float *c)
{
    double a, b;
    sincos(x, &a, &b);
    *s = (float)a;
    *c = (float)b;
}

float sqrtf(float x) { return __builtin_sqrtf(x); }
float fabsf(float x) { return __builtin_fabsf(x); }
#ifdef __aarch64__
float fminf(float x, float y) { return __builtin_fminf(x, y); }
float fmaxf(float x, float y) { return __builtin_fmaxf(x, y); }
float fmaf(float x, float y, float z) { return __builtin_fmaf(x, y, z); }
#endif

#ifdef __arm__
// `long double` is `double` here.
#define ONE(name) \
    double name(double); \
    double name##l(double x) { return name(x); }
#define TWO(name) \
    double name(double, double); \
    double name##l(double x, double y) { return name(x, y); }
#define TO(type, name) \
    type name(double); \
    type name##l(double x) { return name(x); }
#define SCALE(name, type) \
    double name(double, type); \
    double name##l(double x, type n) { return name(x, n); }
ONE(acos) ONE(acosh) ONE(asin) ONE(asinh) ONE(atan) ONE(atanh) ONE(cbrt) ONE(ceil) ONE(cos)
ONE(cosh) ONE(erf) ONE(erfc) ONE(exp) ONE(exp10) ONE(exp2) ONE(expm1) ONE(fabs) ONE(floor) ONE(log) ONE(log10)
ONE(lgamma) ONE(log1p) ONE(log2) ONE(logb) ONE(nearbyint) ONE(rint) ONE(round) ONE(roundeven) ONE(sin)
ONE(sinh) ONE(sqrt) ONE(tan) ONE(tanh) ONE(tgamma) ONE(trunc)
TWO(atan2) TWO(copysign) TWO(fdim) TWO(fmax) TWO(fmin) TWO(fmod) TWO(hypot) TWO(nextafter)
TWO(pow) TWO(remainder)
TO(int, ilogb) TO(long, lrint) TO(long, lround) TO(long long, llrint) TO(long long, llround)
SCALE(ldexp, int) SCALE(scalbn, int) SCALE(scalbln, long) SCALE(frexp, int *) SCALE(modf, double *)
ONE(j0) ONE(j1) ONE(y0) ONE(y1)
double jnl(int n, double x) { return jn(n, x); }
double ynl(int n, double x) { return yn(n, x); }
double nexttoward(double x, double y) { return nextafter(x, y); }
double nexttowardl(double x, double y) { return nextafter(x, y); }
float nexttowardf(float x, double y)
{
    if (x != x || y != y)
        return x + y;
    return x == y ? (float)y : nextafterf(x, x < y ? __builtin_inff() : -__builtin_inff());
}
double remquol(double x, double y, int *q) { return remquo(x, y, q); }
void sincosl(double x, double *s, double *c) { sincos(x, s, c); }
double lgammal_r(double x, int *sign) { return lgamma_r(x, sign); }
double fma(double, double, double);
double fmal(double x, double y, double z) { return fma(x, y, z); }
#endif
