#include "base.h"

#pragma STDC FENV_ACCESS ON

// `long double` where it is more than a `double`: x87's 64 bits, or binary128's 113.
#if __LDBL_MANT_DIG__ > 53
#include "real_tables.h"

#define BITS __LDBL_MANT_DIG__
#if BITS == 64
enum { N = 5 };
#else
enum { N = 7 };
#endif
enum { ENDLESS = 0x7FFF, LEAST = -16382 };

extern int signgam;
double log(double x);
double atan(double x);
long double sqrtl(long double x);
long double fabsl(long double x);
long double floorl(long double x);
long double truncl(long double x);
long double copysignl(long double x, long double y);

// `m / 2^(32 * N) * 2^e`. The top bit of `m` is set unless the number is 0.
typedef struct {
    int minus, e;
    u32 m[N];
} real;

typedef union {
    long double x;
    u32 w[4];
} shape;

#define KEEP __attribute__((noinline))

INLINE int biased(long double x)
{
    shape v = { x };
#if BITS == 64
    return v.w[2] & ENDLESS;
#else
    return v.w[3] >> 16 & ENDLESS;
#endif
}
INLINE int negative(long double x)
{
    shape v = { x };
#if BITS == 64
    return v.w[2] >> 15 & 1;
#else
    return v.w[3] >> 31;
#endif
}
INLINE int is_nan(long double x) { return x != x; }
INLINE int is_infinite(long double x) { return biased(x) == ENDLESS && !is_nan(x); }
INLINE int is_whole(long double x) { return biased(x) >= 16383 + BITS || truncl(x) == x; }
INLINE int is_odd(long double x) { return biased(x) < 16383 + BITS && !is_whole(x / 2); }
#define INFINITY __builtin_infl()

// Puts 32-bit words of a mantissa and an exponent together: `m` has its last bit at 2^(e - BITS + 1).
INLINE long double joined(int minus, int e, const u32 *m)
{
    shape v;
    u32 top;
#if BITS == 64
    top = e == LEAST && !(m[1] >> 31) ? 0 : e + 16383;
    v.w[0] = m[0];
    v.w[1] = m[1];
    v.w[2] = top | minus << 15;
#else
    top = e == LEAST && !(m[3] >> 16) ? 0 : e + 16383;
    v.w[0] = m[0];
    v.w[1] = m[1];
    v.w[2] = m[2];
    v.w[3] = m[3] & 0xFFFF | top << 16 | (u32)minus << 31;
#endif
    return v.x;
}

INLINE int is_zero(const real *a) { return !a->m[N - 1]; }

// Moves the mantissa up until its top bit is set.
KEEP void __lasm_real_settle(real *r)
{
    int words = 0;
    while (words < N && !r->m[N - 1 - words])
        words++;
    if (words == N) {
        r->e = 0;
        return;
    }
    int left = __builtin_clz(r->m[N - 1 - words]);
    for (int i = N - 1; i >= 0; i--) {
        u32 high = i >= words ? r->m[i - words] : 0, low = i > words ? r->m[i - words - 1] : 0;
        r->m[i] = left ? high << left | low >> (32 - left) : high;
    }
    r->e -= 32 * words + left;
}

KEEP void __lasm_real_of(real *r, long double x)
{
    shape v = { x };
    int e = biased(x);
    r->minus = negative(x);
    for (int i = 0; i < N; i++)
        r->m[i] = 0;
#if BITS == 64
    r->m[N - 2] = v.w[0];
    r->m[N - 1] = v.w[1];
    r->e = (e ? e : 1) - 16382;
#else
    r->m[N - 4] = v.w[0];
    r->m[N - 3] = v.w[1];
    r->m[N - 2] = v.w[2];
    r->m[N - 1] = v.w[3] & 0xFFFF | (e ? 0x10000 : 0);
    r->e = (e ? e : 1) - 16383 + 16;
#endif
    __lasm_real_settle(r);
}
#define of __lasm_real_of

KEEP void __lasm_real_whole(real *r, int n)
{
    r->minus = n < 0;
    r->e = 32;
    for (int i = 0; i < N - 1; i++)
        r->m[i] = 0;
    r->m[N - 1] = n < 0 ? -n : n;
    __lasm_real_settle(r);
}
#define whole __lasm_real_whole

INLINE void row(real *r, const u32 *from)
{
    r->minus = from[0];
    r->e = from[1];
    for (int i = 0; i < N; i++)
        r->m[i] = from[2 + 7 - N + i];
}
KEEP void __lasm_real_constant(real *r, int which) { row(r, __lasm_real_constants[which]); }
#define constant __lasm_real_constant

INLINE double approx(const real *a)
{
    double d = (a->m[N - 1] * 0x1p32 + a->m[N - 2]) * 0x1p-64;
    return a->minus ? -d : d;
}
// The nearest double or so of a number that is in a double's range.
INLINE double near(const real *a)
{
    double d = approx(a);
    int e = a->e;
    if (e < -900)
        return 0;
    union {
        u64 u;
        double d;
    } power = { (u64)(e + 1023) << 52 };
    return d * power.d;
}

KEEP void __lasm_real_add(real *r, const real *a, const real *b, int flip)
{
    if (is_zero(b)) {
        *r = *a;
        return;
    }
    if (is_zero(a)) {
        *r = *b;
        r->minus ^= flip;
        return;
    }
    real x = *a, y = *b;
    y.minus ^= flip;
    if (x.e < y.e) {
        real t = x;
        x = y;
        y = t;
    }
    int apart = x.e - y.e, words = apart / 32, left = apart % 32;
    for (int i = 0; i < N; i++) {
        u32 low = i + words < N ? y.m[i + words] : 0, high = i + words + 1 < N ? y.m[i + words + 1] : 0;
        y.m[i] = left ? low >> left | high << (32 - left) : low;
    }
    if (x.minus == y.minus) {
        u64 carry = 0;
        for (int i = 0; i < N; i++) {
            carry += (u64)x.m[i] + y.m[i];
            x.m[i] = carry;
            carry >>= 32;
        }
        if (carry) {
            for (int i = 0; i < N; i++)
                x.m[i] = x.m[i] >> 1 | (i < N - 1 ? x.m[i + 1] : 1) << 31;
            x.e++;
        }
        *r = x;
        return;
    }
    u32 borrow = 0;
    for (int i = 0; i < N; i++) {
        u64 left = (u64)x.m[i] - y.m[i] - borrow;
        x.m[i] = left;
        borrow = left >> 63;
    }
    if (borrow) {
        x.minus ^= 1;
        u64 carry = 1;
        for (int i = 0; i < N; i++) {
            carry += (u32)~x.m[i];
            x.m[i] = carry;
            carry >>= 32;
        }
    }
    __lasm_real_settle(&x);
    *r = x;
}
#define add(r, a, b) __lasm_real_add(r, a, b, 0)
#define sub(r, a, b) __lasm_real_add(r, a, b, 1)

// The words below the result's last but one are left out.
KEEP void __lasm_real_mul(real *r, const real *a, const real *b)
{
    u32 out[N + 2];
    u64 low = 0, high = 0;
    int minus = a->minus ^ b->minus, e = a->e + b->e;
    if (is_zero(a) || is_zero(b)) {
        whole(r, 0);
        return;
    }
    for (int k = N - 2; k < 2 * N - 1; k++) {
        for (int i = k < N ? 0 : k - N + 1; i < N && i <= k; i++) {
            u64 part = (u64)a->m[i] * b->m[k - i];
            low += (u32)part;
            high += part >> 32;
        }
        out[k - N + 2] = low;
        low = high + (low >> 32);
        high = 0;
    }
    out[N + 1] = low;
    int up = !(out[N + 1] >> 31);
    for (int i = 0; i < N; i++)
        r->m[i] = up ? out[i + 2] << 1 | out[i + 1] >> 31 : out[i + 2];
    r->minus = minus;
    r->e = e - up;
}
#define mul __lasm_real_mul

KEEP void __lasm_real_times(real *r, const real *a, u32 n)
{
    u64 carry = 0;
    if (is_zero(a) || !n) {
        whole(r, 0);
        return;
    }
    for (int i = 0; i < N; i++) {
        carry += (u64)a->m[i] * n;
        r->m[i] = carry;
        carry >>= 32;
    }
    r->minus = a->minus;
    r->e = a->e;
    u32 top = carry;
    if (top) {
        int right = 32 - __builtin_clz(top);
        for (int i = 0; i < N; i++) {
            u32 high = i < N - 1 ? r->m[i + 1] : top;
            r->m[i] = right == 32 ? high : r->m[i] >> right | high << (32 - right);
        }
        r->e += right;
    }
}
#define times __lasm_real_times

// `n` is less than 2^31.
KEEP void __lasm_real_part(real *r, const real *a, u32 n)
{
    u32 rest = 0;
    // One more word than is kept, so that no bit is lost at the end.
    u32 out[N + 1];
    for (int i = N; i >= 0; i--) {
        u64 now = (u64)rest << 32 | (i ? a->m[i - 1] : 0);
        out[i] = now / n;
        rest = now % n;
    }
    int left = __builtin_clz(out[N]);
    for (int i = 0; i < N; i++)
        r->m[i] = left ? out[i + 1] << left | out[i] >> (32 - left) : out[i + 1];
    r->minus = a->minus;
    r->e = a->e - left;
}
#define part __lasm_real_part

KEEP void __lasm_real_div(real *r, const real *a, const real *b)
{
    real by = *b, y, t, top = *a;
    int e = b->e;
    if (is_zero(a)) {
        *r = *a;
        return;
    }
    by.e = 0;
    of(&y, 1 / approx(&by));
    // Each step doubles the bits: 53, 106, 212, 424.
    for (int i = 0; i < (N > 6 ? 3 : 2); i++) {
        real two;
        whole(&two, 2);
        mul(&t, &by, &y);
        sub(&t, &two, &t);
        mul(&y, &y, &t);
    }
    y.e -= e;
    mul(r, &top, &y);
}
#define div __lasm_real_div

KEEP void __lasm_real_root(real *r, const real *a)
{
    real x = *a, y, t, three;
    if (is_zero(a)) {
        *r = *a;
        return;
    }
    int half = x.e >> 1;
    x.e &= 1;
    of(&y, 1 / __builtin_sqrt(near(&x)));
    whole(&three, 3);
    for (int i = 0; i < (N > 6 ? 3 : 2); i++) {
        mul(&t, &y, &y);
        mul(&t, &t, &x);
        sub(&t, &three, &t);
        mul(&y, &y, &t);
        y.e--;
    }
    mul(r, &x, &y);
    r->e += half;
}
#define root __lasm_real_root

INLINE void raise_with(float a, float b)
{
    volatile float x = a, y = b;
    x = x * y;
}

KEEP long double __lasm_real_round(const real *a, int hair)
{
    u32 m[4], spare[2], more = 0;
    int e = a->e - 1, keep = BITS, lean = leaning(a->minus);
    if (is_zero(a))
        return a->minus ? -0.0L : 0;
    if (e > 16383)
        goto large;
    if (e < LEAST) {
        keep -= LEAST - e;
        e = LEAST;
    }
    if (keep < 0) {
        raise_with(0x1p-126f, 0x1p-126f);
        for (int i = 0; i < 4; i++)
            m[i] = i ? 0 : lean > 0;
        return joined(a->minus, LEAST, m);
    }
    // `keep` bits go to `m` and the ones after them to the top of `spare`.
    int down = 32 * N - keep, words = down / 32, right = down % 32;
    for (int i = 0; i < 4; i++) {
        u32 low = i + words < N ? a->m[i + words] : 0, high = i + words + 1 < N ? a->m[i + words + 1] : 0;
        m[i] = right ? low >> right | high << (32 - right) : low;
    }
    int up = keep / 32, left = keep % 32;
    u32 next = 0;
    for (int i = 0; i < 2; i++) {
        int at = N - 1 - up - i;
        u32 high = at >= 0 ? a->m[at] : 0, low = at >= 1 ? a->m[at - 1] : 0;
        spare[i] = left ? high << left | low >> (32 - left) : high;
    }
    for (int i = 0; i < N && !hair; i++)
        more |= i < N - 2 - up ? a->m[i] : 0;
    int none = !(spare[0] | (hair ? spare[1] >> 24 : spare[1] | more));
    int full = hair && !~(spare[0] & (spare[1] >> 24 | ~255u));
    if (!none && !full) {
        raise_with(1 + 0x1p-20f, 1 + 0x1p-20f);
        if (keep < BITS)
            raise_with(0x1p-126f, 0x1p-126f);
    }
    // Halfway to a hair is halfway too, and goes to the even one.
    int half = hair && (spare[0] == 1u << 31 && !(spare[1] >> 24) || spare[0] == ~0u >> 1 && spare[1] >> 24 == 255);
    if (!lean && half ? m[0] & 1 : full || !none && (lean ? lean > 0 : spare[0] >> 31 && (hair || spare[0] << 1 | spare[1] | more | m[0] & 1))) {
        for (int i = 0; i < 4 && !++m[i]; i++)
            ;
#if BITS == 64
        if (m[2]) {
            m[2] = 0;
            m[1] = 1u << 31;
            e++;
        }
#else
        if (m[3] >> 17) {
            m[3] >>= 1;
            e++;
        }
#endif
    }
    if (e <= 16383)
        return joined(a->minus, e, m);
large:
    raise_with(0x1p127f, 0x1p127f);
    if (lean >= 0)
        return a->minus ? -INFINITY : INFINITY;
    return a->minus ? -__LDBL_MAX__ : __LDBL_MAX__;
}
// Rounds to a `long double`. What is a hair from one is that one: the hair is only what the
// arithmetic lost.
long double __lasm_real_take(const real *a) { return __lasm_real_round(a, 1); }
// The same for a number that has all its bits.
long double __lasm_real_exact(const real *a) { return __lasm_real_round(a, 0); }
#define take __lasm_real_take

// The logarithm of `1 + t` for a small `t`: twice the inverse hyperbolic tangent of t / (2 + t).
KEEP void __lasm_real_log_near(real *r, const real *t)
{
    real s, square, power, term;
    whole(&s, 2);
    add(&s, &s, t);
    div(&s, t, &s);
    mul(&square, &s, &s);
    power = s;
    for (int n = 3; !is_zero(&s); n += 2) {
        mul(&power, &power, &square);
        part(&term, &power, n);
        if (term.e < s.e - 32 * N)
            break;
        add(&s, &s, &term);
    }
    s.e += !is_zero(&s);
    *r = s;
}

// e^y is `(1 + r) * 2^k`.
KEEP int __lasm_real_grow(real *r, const real *y)
{
    real t, term;
    double times_ln2 = near(y) * 1.4426950408889634;
    int k = times_ln2 < 0 ? (int)(times_ln2 - 0.5) : (int)(times_ln2 + 0.5);
    t = *y;
    if (k) {
        constant(&term, LN2);
        times(&term, &term, k < 0 ? -k : k);
        term.minus = k < 0;
        sub(&t, &t, &term);
    }
    if (is_zero(&t)) {
        *r = t;
        return k;
    }
    t.e -= 8;
    real sum = t;
    term = t;
    for (int n = 2;; n++) {
        mul(&term, &term, &t);
        part(&term, &term, n);
        if (term.e < sum.e - 32 * N)
            break;
        add(&sum, &sum, &term);
    }
    // (1 + s)^2 - 1, eight times.
    for (int i = 0; i < 8; i++) {
        mul(&term, &sum, &sum);
        sum.e++;
        add(&sum, &sum, &term);
    }
    *r = sum;
    return k;
}
KEEP void __lasm_real_exp(real *r, const real *y)
{
    real one;
    int k = __lasm_real_grow(r, y);
    whole(&one, 1);
    add(r, r, &one);
    r->e += k;
}
#define exp_ __lasm_real_exp
KEEP void __lasm_real_exp_less(real *r, const real *y)
{
    real one;
    int k = __lasm_real_grow(r, y);
    if (!k)
        return;
    whole(&one, 1);
    add(r, r, &one);
    r->e += k;
    sub(r, r, &one);
}
#define expm1_ __lasm_real_exp_less

// A positive number is e^r * 2^k.
KEEP int __lasm_real_log_parts(real *r, const real *x)
{
    real m = *x, d, one, e;
    int k = x->e;
    m.e = 0;
    if (m.m[N - 1] < 0xB504F333) {
        k--;
        m.e = 1;
    }
    whole(&one, 1);
    sub(&d, &m, &one);
    if (d.e < -8) {
        __lasm_real_log_near(r, &d);
        return k;
    }
    double first = log(near(&m));
    of(&e, -first);
    exp_(&e, &e);
    mul(&e, &e, &m);
    sub(&e, &e, &one);
    __lasm_real_log_near(&d, &e);
    of(&e, first);
    add(r, &e, &d);
    return k;
}
KEEP void __lasm_real_log(real *r, const real *x)
{
    real by;
    int k = __lasm_real_log_parts(r, x);
    constant(&by, LN2);
    times(&by, &by, k < 0 ? -k : k);
    by.minus = k < 0;
    add(r, r, &by);
}
#define log_ __lasm_real_log
KEEP void __lasm_real_log_more(real *r, const real *t)
{
    real one;
    if (t->e < -8) {
        __lasm_real_log_near(r, t);
        return;
    }
    whole(&one, 1);
    add(&one, &one, t);
    log_(r, &one);
}
#define log1p_ __lasm_real_log_more

// Sine if `n` is 1 and cosine if it is 0, for an angle under a quarter of pi or so.
KEEP void __lasm_real_wave(real *r, const real *t, int n)
{
    real square, term, sum;
    if (n)
        term = *t;
    else
        whole(&term, 1);
    sum = term;
    mul(&square, t, t);
    square.minus = 1;
    for (n += 2; !is_zero(&square); n += 2) {
        mul(&term, &term, &square);
        part(&term, &term, n * (n - 1));
        if (term.e < sum.e - 32 * N)
            break;
        add(&sum, &sum, &term);
    }
    *r = sum;
}
#define wave __lasm_real_wave

KEEP void __lasm_real_atan(real *r, const real *x)
{
    real t = *x, first, square, power, term;
    int minus = t.minus, over = t.e > 0;
    if (is_zero(x)) {
        *r = t;
        return;
    }
    t.minus = 0;
    if (over) {
        whole(&first, 1);
        div(&t, &first, &t);
    }
    whole(&first, 0);
    if (t.e > -16) {
        real s, c;
        of(&first, atan(near(&t)));
        wave(&s, &first, 1);
        wave(&c, &first, 0);
        mul(&term, &t, &c);
        sub(&term, &term, &s);
        mul(&t, &t, &s);
        add(&t, &t, &c);
        div(&t, &term, &t);
    }
    if (!is_zero(&t)) {
        power = t;
        mul(&square, &t, &t);
        square.minus = 1;
        for (int n = 3;; n += 2) {
            mul(&power, &power, &square);
            part(&term, &power, n);
            if (term.e < t.e - 32 * N)
                break;
            add(&t, &t, &term);
        }
    }
    add(&t, &t, &first);
    if (over) {
        constant(&first, HALF_PI);
        sub(&t, &first, &t);
    }
    t.minus = minus;
    *r = t;
}
#define atan_ __lasm_real_atan

// The angle left after taking whole quarter turns, and how many of those there were.
KEEP int __lasm_real_turns(real *t, long double x)
{
    enum { M = 4, L = N + 9 };
    of(t, x);
    if (t->e < 0)
        return 0;
    u32 whole_x[M], out[L + M + 1];
    for (int i = 0; i < M; i++)
        whole_x[i] = t->m[N - M + i];
    // |x| is whole_x * 2^(e - 128). Bits of 2/pi that only make whole turns are skipped.
    int e = t->e - 128, from = e > 34 ? (e - 2) / 32 : 0;
    for (int i = 0; i <= L + M; i++)
        out[i] = 0;
    for (int i = 0; i < L; i++) {
        u64 carry = 0;
        u32 word = __lasm_real_two_over_pi[from + L - 1 - i];
        for (int j = 0; j < M; j++) {
            carry += (u64)word * whole_x[j] + out[i + j];
            out[i + j] = carry;
            carry >>= 32;
        }
        out[i + M] = carry;
    }
    int point = 32 * (from + L) - e, at = point / 32, bit = point % 32;
    int turns = (out[at] >> bit | (bit ? out[at + 1] << (32 - bit) : 0)) & 3;
    // The bits under the point, with the first at the top of `rest`.
    u32 rest[N + 5];
    for (int i = 0; i < N + 5; i++) {
        int k = at - (N + 4) + i;
        rest[i] = bit ? out[k] << (32 - bit) | out[k - 1] >> bit : out[k - 1];
    }
    int minus = rest[N + 4] >> 31;
    if (minus) {
        u64 carry = 1;
        for (int i = 0; i < N + 5; i++) {
            carry += (u32)~rest[i];
            rest[i] = carry;
            carry >>= 32;
        }
        turns++;
    }
    int skip = 0;
    while (skip < 5 && !rest[N + 4 - skip])
        skip++;
    for (int i = 0; i < N; i++)
        t->m[i] = rest[i + 5 - skip];
    // One more settled word, so that none of the kept ones is short of bits.
    int left = __builtin_clz(t->m[N - 1]);
    if (left)
        for (int i = N - 1; i >= 0; i--)
            t->m[i] = t->m[i] << left | (i + 5 - skip ? rest[i + 4 - skip] : 0) >> (32 - left);
    t->e = -32 * skip - left;
    int sign = t->minus;
    t->minus = minus;
    real half;
    constant(&half, HALF_PI);
    mul(t, t, &half);
    if (sign) {
        t->minus ^= 1;
        turns = -turns;
    }
    return turns & 3;
}

#define SPECIAL(x) (biased(x) == ENDLESS)

long double expl(long double x)
{
    real r;
    if (SPECIAL(x))
        return is_nan(x) ? x + x : x > 0 ? x : 0;
    of(&r, x);
    if (r.e > 15)
        r.e = 15;
    exp_(&r, &r);
    return take(&r);
}
long double expm1l(long double x)
{
    real r;
    if (SPECIAL(x))
        return is_nan(x) ? x + x : x > 0 ? x : -1;
    of(&r, x);
    if (r.e > 15)
        r.e = 15;
    if (r.minus && r.e > 9)
        r.e = 9;
    expm1_(&r, &r);
    return take(&r);
}
INLINE long double power_of(long double x, int base)
{
    real r, by;
    if (SPECIAL(x))
        return is_nan(x) ? x + x : x > 0 ? x : 0;
    of(&r, x);
    if (r.e > 15)
        r.e = 15;
    int k = base == LN2 ? (int)near(&r) : 0;
    whole(&by, k);
    sub(&r, &r, &by);
    constant(&by, base);
    mul(&r, &r, &by);
    exp_(&r, &r);
    r.e += k;
    return take(&r);
}
long double exp2l(long double x) { return power_of(x, LN2); }
long double exp10l(long double x) { return power_of(x, LN10); }
long double pow10l(long double x) { return power_of(x, LN10); }

INLINE int no_log(long double x, long double *r)
{
    if (is_nan(x) || x == INFINITY)
        return *r = x + x, 1;
    if (x > 0)
        return 0;
    *r = x == 0 ? -1 / (x * x) : (x - x) / 0.0L;
    return 1;
}
#if BITS != 64
long double logl(long double x)
{
    real r;
    long double edge;
    if (no_log(x, &edge))
        return edge;
    of(&r, x);
    log_(&r, &r);
    return take(&r);
}
long double log10l(long double x)
{
    real r, by;
    long double edge;
    if (no_log(x, &edge))
        return edge;
    of(&r, x);
    log_(&r, &r);
    constant(&by, LN10);
    div(&r, &r, &by);
    return take(&r);
}
long double log2l(long double x)
{
    real r, by;
    long double edge;
    if (no_log(x, &edge))
        return edge;
    of(&r, x);
    int k = __lasm_real_log_parts(&r, &r);
    constant(&by, LN2);
    div(&r, &r, &by);
    whole(&by, k);
    add(&r, &r, &by);
    return take(&r);
}
#endif
long double log1pl(long double x)
{
    real r;
    long double edge;
    if (x == 0)
        return x;
    if (no_log(1 + x, &edge))
        return is_nan(x) ? x + x : edge;
    of(&r, x);
    log1p_(&r, &r);
    return take(&r);
}

KEEP void __lasm_wave_of(long double x, long double *s, long double *c)
{
    real t, r;
    int turns = __lasm_real_turns(&t, x);
    if (s) {
        wave(&r, &t, !(turns & 1));
        r.minus ^= turns >> 1;
        *s = take(&r);
    }
    if (c) {
        wave(&r, &t, turns & 1);
        r.minus ^= turns == 1 || turns == 2;
        *c = take(&r);
    }
}
long double sinl(long double x)
{
    if (SPECIAL(x) || x == 0)
        return x == 0 ? x : x - x;
    __lasm_wave_of(x, &x, 0);
    return x;
}
long double cosl(long double x)
{
    if (SPECIAL(x))
        return x - x;
    __lasm_wave_of(x, 0, &x);
    return x;
}
void sincosl(long double x, long double *s, long double *c)
{
    if (SPECIAL(x) || x == 0) {
        *s = x == 0 ? x : x - x;
        *c = x == 0 ? 1 : x - x;
        return;
    }
    __lasm_wave_of(x, s, c);
}
long double tanl(long double x)
{
    real t, s, c;
    if (SPECIAL(x) || x == 0)
        return x == 0 ? x : x - x;
    int turns = __lasm_real_turns(&t, x);
    wave(&s, &t, 1);
    wave(&c, &t, 0);
    if (turns & 1) {
        div(&t, &c, &s);
        t.minus ^= 1;
    } else {
        div(&t, &s, &c);
    }
    return take(&t);
}

#if BITS != 64
long double atanl(long double x)
{
    real r;
    if (is_nan(x) || x == 0)
        return x + x;
    if (is_infinite(x)) {
        constant(&r, HALF_PI);
        r.minus = x < 0;
        return take(&r);
    }
    of(&r, x);
    atan_(&r, &r);
    return take(&r);
}
long double atan2l(long double y, long double x)
{
    real r, a, b;
    if (is_nan(x) || is_nan(y))
        return x + y;
    int minus = negative(y), back = negative(x);
    constant(&r, HALF_PI);
    if (y == 0 || is_infinite(x)) {
        if (is_infinite(y))
            times(&r, &r, back ? 3 : 1), r.e--;
        else if (back)
            r.e++;
        else
            return minus ? -0.0L : 0;
    } else if (x != 0 && !is_infinite(y)) {
        of(&a, y);
        of(&b, x);
        a.minus = b.minus = 0;
        div(&a, &a, &b);
        atan_(&a, &a);
        if (back) {
            r.e++;
            sub(&r, &r, &a);
        } else {
            r = a;
        }
    }
    r.minus = minus;
    return take(&r);
}
#endif
// Halves of the angle whose tangent is the root of (1 - x) / (1 + x).
INLINE void ends(real *less, real *more, long double x)
{
    real one, t;
    of(&t, x);
    whole(&one, 1);
    sub(less, &one, &t);
    add(more, &one, &t);
}
long double asinl(long double x)
{
    real a, b;
    if (is_nan(x) || x == 0)
        return x + x;
    if (!(fabsl(x) <= 1))
        return (x - x) / (x - x);
    ends(&a, &b, x);
    if (is_zero(&a) || is_zero(&b)) {
        constant(&a, HALF_PI);
        a.minus = x < 0;
        return take(&a);
    }
    mul(&b, &a, &b);
    root(&b, &b);
    of(&a, x);
    div(&a, &a, &b);
    atan_(&a, &a);
    return take(&a);
}
long double acosl(long double x)
{
    real a, b;
    if (is_nan(x))
        return x + x;
    if (!(fabsl(x) <= 1))
        return (x - x) / (x - x);
    if (x == 1)
        return 0;
    ends(&a, &b, x);
    if (is_zero(&b)) {
        constant(&a, HALF_PI);
    } else {
        div(&a, &a, &b);
        root(&a, &a);
        atan_(&a, &a);
    }
    a.e++;
    return take(&a);
}

// `s` is e^|x| - 1, and `t` its reverse, 1 - e^-|x|.
INLINE void growth(real *s, real *t, long double x)
{
    real one;
    of(s, fabsl(x));
    if (s->e > 15)
        s->e = 15;
    expm1_(s, s);
    whole(&one, 1);
    add(t, s, &one);
    div(t, s, t);
}
long double sinhl(long double x)
{
    real s, t;
    if (SPECIAL(x) || x == 0)
        return x + x;
    growth(&s, &t, x);
    add(&s, &s, &t);
    s.e--;
    s.minus = x < 0;
    return take(&s);
}
long double coshl(long double x)
{
    real s, t;
    if (SPECIAL(x))
        return is_nan(x) ? x + x : INFINITY;
    growth(&s, &t, x);
    sub(&s, &s, &t);
    s.e--;
    whole(&t, 1);
    add(&s, &s, &t);
    return take(&s);
}
long double tanhl(long double x)
{
    real s, two;
    if (is_nan(x) || x == 0)
        return x + x;
    if (fabsl(x) > 64)
        return x < 0 ? -1 : 1;
    of(&s, x);
    s.e++;
    expm1_(&s, &s);
    whole(&two, 2);
    add(&two, &two, &s);
    div(&s, &s, &two);
    return take(&s);
}
long double asinhl(long double x)
{
    real a, b, square, one;
    if (SPECIAL(x) || x == 0)
        return x + x;
    of(&a, fabsl(x));
    whole(&one, 1);
    mul(&square, &a, &a);
    add(&b, &square, &one);
    root(&b, &b);
    add(&b, &b, &one);
    div(&b, &square, &b);
    add(&a, &a, &b);
    log1p_(&a, &a);
    a.minus = x < 0;
    return take(&a);
}
long double acoshl(long double x)
{
    real t, r, one;
    if (is_nan(x) || x == INFINITY)
        return x + x;
    if (x < 1)
        return (x - x) / (x - x);
    of(&t, x);
    whole(&one, 1);
    sub(&t, &t, &one);
    mul(&r, &t, &t);
    one = t;
    one.e += !is_zero(&one);
    add(&r, &r, &one);
    root(&r, &r);
    add(&r, &r, &t);
    log1p_(&r, &r);
    return take(&r);
}
long double atanhl(long double x)
{
    real a, b;
    if (is_nan(x) || x == 0)
        return x + x;
    if (!(fabsl(x) < 1))
        return fabsl(x) == 1 ? x / 0.0L : (x - x) / (x - x);
    of(&a, fabsl(x));
    whole(&b, 1);
    sub(&b, &b, &a);
    div(&a, &a, &b);
    a.e++;
    log1p_(&a, &a);
    a.e--;
    a.minus = x < 0;
    return take(&a);
}

long double powl(long double x, long double y)
{
    real a, b;
    if (y == 0 || x == 1)
        return 1;
    if (is_nan(x) || is_nan(y))
        return x + y;
    int minus = negative(x) && is_whole(y) && is_odd(y);
    long double size = fabsl(x);
    if (is_infinite(y))
        return size == 1 ? 1 : (size > 1) == (y > 0) ? INFINITY : 0;
    if (x == 0 || is_infinite(x)) {
        long double r = (x == 0) == (y < 0) ? INFINITY : 0;
        if (x == 0 && y < 0)
            r = 1 / size;
        return minus ? -r : r;
    }
    if (x < 0 && !is_whole(y))
        return (x - x) / (x - x);
    of(&a, size);
    of(&b, y);
    log_(&a, &a);
    mul(&a, &a, &b);
    if (a.e > 15)
        a.e = 15;
    exp_(&a, &a);
    a.minus = minus;
    return take(&a);
}

long double cbrtl(long double x)
{
    real a, y, t, square;
    if (SPECIAL(x) || x == 0)
        return x + x;
    of(&a, fabsl(x));
    int third = a.e / 3 - (a.e % 3 < 0);
    a.e -= 3 * third;
    double d = near(&a), g = 1 + (d - 1) / 6;
    for (int i = 0; i < 7; i++)
        g -= (g - d / (g * g)) / 3;
    of(&y, g);
    for (int i = 0; i < 2; i++) {
        mul(&square, &y, &y);
        div(&t, &a, &square);
        sub(&t, &t, &y);
        part(&t, &t, 3);
        add(&y, &y, &t);
    }
    y.e += third;
    y.minus = x < 0;
    return take(&y);
}
long double hypotl(long double x, long double y)
{
    real a, b;
    if (is_infinite(x) || is_infinite(y))
        return INFINITY;
    if (is_nan(x) || is_nan(y))
        return x + y;
    of(&a, x);
    of(&b, y);
    mul(&a, &a, &a);
    mul(&b, &b, &b);
    add(&a, &a, &b);
    root(&a, &a);
    a.minus = 0;
    return take(&a);
}

// 1 minus the error function for `x` over 6: e^(-x^2) / sqrt(pi) over a continued fraction.
INLINE void tail(real *r, const real *x)
{
    real p0, p1, q0, q1, t;
    whole(&p0, 0);
    whole(&p1, 1);
    q0 = p1;
    q1 = *x;
    for (int k = 1; k <= 60; k++) {
        times(&t, &p0, k);
        t.e -= !is_zero(&t);
        p0 = p1;
        mul(&p1, &p1, x);
        add(&p1, &p1, &t);
        times(&t, &q0, k);
        t.e--;
        q0 = q1;
        mul(&q1, &q1, x);
        add(&q1, &q1, &t);
    }
    div(r, &p1, &q1);
}
// The error function, or 1 less it, of a number that isn't negative.
KEEP void __lasm_real_erf(real *r, const real *x, int rest)
{
    real square, sum, term, scale;
    double size = x->e > 8 ? 256 : near(x);
    if (size > 120) {
        whole(r, !rest);
        r->e = rest ? -40000 : 1;
        r->m[N - 1] = 1u << 31;
        return;
    }
    mul(&square, x, x);
    square.minus = 1;
    exp_(&scale, &square);
    constant(&term, INVERSE_ROOT_PI);
    mul(&scale, &scale, &term);
    if (size > 6) {
        tail(&sum, x);
        mul(r, &sum, &scale);
        if (rest)
            return;
        rest = 1;
    } else {
        sum = term = *x;
        square.minus = 0;
        square.e++;
        for (int n = 3; !is_zero(&term); n += 2) {
            mul(&term, &term, &square);
            part(&term, &term, n);
            if (term.e < sum.e - 32 * N)
                break;
            add(&sum, &sum, &term);
        }
        mul(r, &sum, &scale);
        r->e++;
    }
    if (rest) {
        whole(&term, 1);
        sub(r, &term, r);
    }
}
long double erfl(long double x)
{
    real r;
    if (is_nan(x) || x == 0)
        return x + x;
    if (is_infinite(x))
        return x < 0 ? -1 : 1;
    of(&r, fabsl(x));
    __lasm_real_erf(&r, &r, 0);
    r.minus = x < 0;
    return take(&r);
}
long double erfcl(long double x)
{
    real r, one;
    if (is_nan(x))
        return x + x;
    if (is_infinite(x))
        return x < 0 ? 2 : 0;
    of(&r, fabsl(x));
    __lasm_real_erf(&r, &r, x >= 0);
    if (x < 0) {
        whole(&one, 1);
        add(&r, &r, &one);
    }
    return take(&r);
}

// The logarithm of the gamma function of a positive number, by Stirling's series from 40 up.
KEEP void __lasm_real_gamma(real *r, const real *x)
{
    real z = *x, down, one, two, t, square, sum;
    whole(&one, 1);
    whole(&two, 2);
    for (int at = 1; at <= 2; at++) {
        // Next to 1 and 2 the result is so small that only a series has all its bits.
        sub(&t, &z, at == 1 ? &one : &two);
        if (is_zero(&t)) {
            *r = t;
            return;
        }
        if (t.e < -40) {
            constant(&sum, ZETA_5);
            for (int k = ZETA_4; k >= EULER; k--) {
                mul(&sum, &sum, &t);
                sum.minus ^= 1;
                constant(&square, k);
                add(&sum, &sum, &square);
            }
            sum.minus ^= 1;
            mul(&sum, &sum, &t);
            if (at == 2) {
                __lasm_real_log_near(&square, &t);
                add(&sum, &sum, &square);
            }
            *r = sum;
            return;
        }
    }
    down = one;
    if (z.e < 7)
        while (near(&z) < 40) {
            mul(&down, &down, &z);
            add(&z, &z, &one);
        }
    // (z - 1/2) log z - z + log(2 pi) / 2 + the series.
    log_(&t, &z);
    sum = one;
    sum.e--;
    sub(&sum, &z, &sum);
    mul(&sum, &sum, &t);
    sub(&sum, &sum, &z);
    constant(&t, HALF_LN_TAU);
    add(&sum, &sum, &t);
    div(&z, &one, &z);
    mul(&square, &z, &z);
    for (int k = 0; k < 30; k++) {
        row(&t, __lasm_real_stirling[k]);
        mul(&t, &t, &z);
        if (t.e < sum.e - 32 * N)
            break;
        add(&sum, &sum, &t);
        mul(&z, &z, &square);
    }
    if (down.e != 1 || down.m[N - 1] != 1u << 31) {
        log_(&t, &down);
        sub(&sum, &sum, &t);
    }
    *r = sum;
}
// The sine of `x` half turns, for a number that isn't whole.
INLINE void sine_of_turns(real *r, long double x)
{
    real t, pi;
    long double turns = floorl(x + 0.5L), left = x - turns;
    of(&t, left);
    constant(&pi, HALF_PI);
    pi.e++;
    mul(&t, &t, &pi);
    wave(r, &t, 1);
    r->minus ^= is_odd(turns);
}
// log |gamma| of a negative number that isn't whole, and the sign of gamma.
INLINE int mirrored(real *r, long double x)
{
    real s, t, one;
    if (x > -0x1p-120L) {
        of(&t, x);
        t.minus = 0;
        log_(r, &t);
        r->minus ^= 1;
        return 1;
    }
    sine_of_turns(&s, x);
    int minus = s.minus;
    s.minus = 0;
    log_(&s, &s);
    of(&t, x);
    whole(&one, 1);
    sub(&t, &one, &t);
    __lasm_real_gamma(&t, &t);
    constant(r, LN_PI);
    sub(r, r, &s);
    sub(r, r, &t);
    return minus;
}
long double lgammal_r(long double x, int *sign)
{
    real r;
    *sign = 1;
    if (SPECIAL(x))
        return x * x;
    if (x == 0) {
        *sign = negative(x) ? -1 : 1;
        return 1 / fabsl(x);
    }
    if (x < 0) {
        if (is_whole(x))
            return 1 / (x - x);
        if (mirrored(&r, x))
            *sign = -1;
        return take(&r);
    }
    of(&r, x);
    __lasm_real_gamma(&r, &r);
    return take(&r);
}
long double lgammal(long double x) { return lgammal_r(x, &signgam); }
long double gammal(long double x) { return lgammal_r(x, &signgam); }
long double tgammal(long double x)
{
    real r;
    int minus = 0;
    if (is_nan(x) || x == INFINITY)
        return x + x;
    if (x == 0)
        return 1 / x;
    if (x < 0 && is_whole(x))
        return (x - x) / (x - x);
    if (x < 0) {
        minus = mirrored(&r, x);
    } else {
        of(&r, x);
        __lasm_real_gamma(&r, &r);
    }
    if (r.e > 15)
        r.e = 15;
    exp_(&r, &r);
    r.minus = minus;
    return take(&r);
}

// J and Y of a whole order for a positive number: `out` gets orders 0 and 1.
// A series while its terms leave enough of the bits, and Hankel's expansion after it.
KEEP void __lasm_real_bessel(real *out, const real *x, int second)
{
    real t, sum, term, square, one;
    whole(&one, 1);
    if (x->e < 7 && near(x) < (N > 6 ? 56 : 40)) {
        real half = *x, logs;
        half.e--;
        mul(&square, &half, &half);
        square.minus = 1;
        if (second) {
            log_(&logs, &half);
            constant(&t, EULER);
            add(&logs, &logs, &t);
        }
        for (int order = 0; order < 2; order++) {
            // J is the sum of (-x^2/4)^k / (k! (k + n)!) * (x/2)^n. Y weighs each term with
            // 2 (log(x/2) + gamma) less the harmonic numbers of k and k + n, over pi.
            real other, harmonic, weighed;
            whole(&sum, 0);
            whole(&other, 0);
            whole(&harmonic, order);
            term = order ? half : one;
            for (int k = 0;; k++) {
                add(&sum, &sum, &term);
                if (second) {
                    mul(&weighed, &term, &harmonic);
                    add(&other, &other, &weighed);
                    part(&weighed, &one, k + 1);
                    add(&harmonic, &harmonic, &weighed);
                    part(&weighed, &one, k + 1 + order);
                    add(&harmonic, &harmonic, &weighed);
                }
                mul(&term, &term, &square);
                part(&term, &term, (k + 1) * (k + 1 + order));
                if (is_zero(&term) || term.e < -32 * N)
                    break;
            }
            if (second) {
                mul(&t, &sum, &logs);
                t.e++;
                sub(&sum, &t, &other);
                if (order) {
                    div(&t, &one, &half);
                    sub(&sum, &sum, &t);
                }
                constant(&t, HALF_PI);
                t.e++;
                div(&sum, &sum, &t);
            }
            out[order] = sum;
        }
        return;
    }
    // sqrt(2 / (pi x)) (P cos(x - pi/4 - n pi/2) - Q sin(..)), and the other way round for Y.
    real s, c, scale;
    int turns = __lasm_real_turns(&t, take(x));
    wave(&s, &t, 1);
    wave(&c, &t, 0);
    if (turns & 1) {
        t = s;
        s = c;
        c = t;
        c.minus ^= 1;
    }
    if (turns & 2) {
        s.minus ^= 1;
        c.minus ^= 1;
    }
    constant(&scale, HALF_PI);
    scale.e++;
    mul(&scale, &scale, x);
    root(&scale, &scale);
    div(&scale, &one, &scale);
    div(&square, &one, x);
    square.e -= 3;
    for (int order = 0; order < 2; order++) {
        real p[2];
        p[0] = one;
        whole(&p[1], 0);
        term = one;
        int last = 1 << 20;
        for (int k = 1;; k++) {
            int odd = (2 * k - 1) * (2 * k - 1), four = 4 * order;
            mul(&term, &term, &square);
            times(&term, &term, four > odd ? four - odd : odd - four);
            term.minus ^= four < odd;
            part(&term, &term, k);
            if (term.e < -32 * N || term.e > last)
                break;
            last = term.e;
            t = term;
            t.minus ^= k >> 1 & 1;
            add(&p[k & 1], &p[k & 1], &t);
        }
        // sqrt(2) times the cosine and the sine of x - pi/4 - n pi/2.
        real cosine, sine;
        add(&cosine, &c, &s);
        sub(&sine, &s, &c);
        if (order) {
            t = cosine;
            cosine = sine;
            sine = t;
            sine.minus ^= 1;
        }
        if (second) {
            mul(&t, &p[0], &sine);
            mul(&term, &p[1], &cosine);
            add(&t, &t, &term);
        } else {
            mul(&t, &p[0], &cosine);
            mul(&term, &p[1], &sine);
            sub(&t, &t, &term);
        }
        mul(&out[order], &t, &scale);
    }
}
INLINE int no_second(long double x, long double *r)
{
    if (is_nan(x))
        *r = x + x;
    else if (x == INFINITY)
        *r = 0;
    else if (x <= 0)
        *r = x == 0 ? -1 / (x * x) : (x - x) / 0.0L;
    else
        return 0;
    return 1;
}
KEEP long double __lasm_bessel_of(int n, long double x, int second)
{
    real two[2], a, r, t;
    int minus = n < 0 && n & 1;
    n = n < 0 ? -n : n;
    if (!second) {
        if (is_nan(x))
            return x + x;
        minus ^= negative(x) & n;
        if (x == 0 || is_infinite(x))
            return n || is_infinite(x) ? minus ? -0.0L : 0 : 1;
        x = fabsl(x);
    }
    of(&a, x);
    // Forward the recurrence is only good for J while the order is under `x`.
    if (n < 2 || second || a.e > 31 || n < near(&a)) {
        __lasm_real_bessel(two, &a, second);
        r = two[n > 0];
        for (int k = 1; k < n; k++) {
            div(&t, &r, &a);
            times(&t, &t, 2 * k);
            sub(&t, &t, &two[0]);
            two[0] = r;
            r = t;
            if (r.e > 20000)
                break;
        }
        r.minus ^= minus;
        return take(&r);
    }
    // Backward from an order whose J is 0 to all bits, scaled by J0 or J1 at the end.
    real above, now, kept;
    int from = n + 60 + (int)__builtin_sqrt(300.0 * n);
    whole(&above, 0);
    whole(&now, 1);
    whole(&kept, 0);
    __lasm_real_bessel(two, &a, 0);
    for (int k = from; k > 0; k--) {
        div(&t, &now, &a);
        times(&t, &t, 2 * k);
        sub(&t, &t, &above);
        above = now;
        now = t;
        if (k - 1 == n)
            kept = now;
    }
    int which = two[1].e > two[0].e;
    div(&r, &two[which], which ? &above : &now);
    mul(&r, &r, &kept);
    r.minus ^= minus;
    return take(&r);
}
long double j0l(long double x) { return __lasm_bessel_of(0, x, 0); }
long double j1l(long double x) { return __lasm_bessel_of(1, x, 0); }
long double jnl(int n, long double x) { return __lasm_bessel_of(n, x, 0); }
long double ynl(int n, long double x)
{
    long double edge;
    if (no_second(x, &edge))
        return x == 0 && n < 0 && n & 1 ? -edge : edge;
    return __lasm_bessel_of(n, x, 1);
}
long double y0l(long double x) { return ynl(0, x); }
long double y1l(long double x) { return ynl(1, x); }

// `x * 2^n`, rounded once.
KEEP long double __lasm_scaled(long double x, long n)
{
    real r;
    if (SPECIAL(x) || x == 0)
        return x + x;
    of(&r, x);
    r.e += n > 40000 ? 40000 : n < -40000 ? -40000 : (int)n;
    return __lasm_real_exact(&r);
}
#if BITS != 64
long double scalbnl(long double x, int n) { return __lasm_scaled(x, n); }
#endif
long double scalblnl(long double x, long n) { return __lasm_scaled(x, n); }
#if BITS != 64
long double ldexpl(long double x, int n) { return __lasm_scaled(x, n); }
#endif
long double frexpl(long double x, int *e)
{
    real r;
    *e = 0;
    if (SPECIAL(x) || x == 0)
        return x + x;
    of(&r, x);
    *e = r.e;
    r.e = 0;
    return take(&r);
}
int ilogbl(long double x)
{
    real r;
    if (x == 0 || is_nan(x))
#if defined(__x86_64__)
        return -2147483647 - 1;
#else
        return x == 0 ? -2147483647 : 2147483647;
#endif
    if (is_infinite(x))
        return 2147483647;
    of(&r, x);
    return r.e - 1;
}
long double logbl(long double x)
{
    if (x == 0)
        return -1 / fabsl(x);
    return SPECIAL(x) ? x * x : ilogbl(x);
}
long double significandl(long double x) { return SPECIAL(x) || x == 0 ? x : __lasm_scaled(x, -ilogbl(x)); }
long double modfl(long double x, long double *more)
{
    long double t = is_infinite(x) ? x : truncl(x);
    *more = t;
    return copysignl(is_infinite(x) ? 0 : x - t, x);
}
long double fdiml(long double x, long double y) { return __builtin_islessequal(x, y) ? 0 : x - y; }

// |x| less whole times |y|, the last bits of how many times, and whether half of `y` is less than,
// equal to (0) or more than (-1) what is left. Both are finite, and `y` not 0.
KEEP long double __lasm_left(long double x, long double y, u32 *times, int *half)
{
    real a, b;
    u64 high, low, by_high, by_low;
    of(&a, x);
    of(&b, y);
    u32 count = 0;
    int apart = a.e - b.e;
    *times = 0;
    *half = -1;
    if (apart < -1 || is_zero(&a))
        return fabsl(x);
    high = (u64)a.m[N - 1] << 32 | a.m[N - 2];
    low = (u64)a.m[N - 3] << 32 | a.m[N - 4];
    by_high = (u64)b.m[N - 1] << 32 | b.m[N - 2];
    by_low = (u64)b.m[N - 3] << 32 | b.m[N - 4];
    // One bit is free at the top of each.
    low = low >> 1 | high << 63;
    high >>= 1;
    by_low = by_low >> 1 | by_high << 63;
    by_high >>= 1;
    for (; apart >= 0; apart--) {
        count <<= 1;
        if (high > by_high || high == by_high && low >= by_low) {
            high -= by_high + (low < by_low);
            low -= by_low;
            count |= 1;
        }
        if (!apart)
            break;
        if (!(high | low)) {
            count = apart < 32 ? count << apart : 0;
            break;
        }
        high = high << 1 | low >> 63;
        low <<= 1;
    }
    *times = count;
    int shift = a.e >= b.e;
    u64 twice = shift ? high << 1 | low >> 63 : high, under = shift ? low << 1 : low;
    *half = twice > by_high || twice == by_high && under > by_low ? 1 : -(twice != by_high || under != by_low);
    if (!shift)
        return fabsl(x);
    for (int i = 0; i < N; i++)
        a.m[i] = 0;
    a.m[N - 1] = high >> 32;
    a.m[N - 2] = high;
    a.m[N - 3] = low >> 32;
    a.m[N - 4] = low;
    a.minus = 0;
    a.e = b.e + 1;
    __lasm_real_settle(&a);
    return take(&a);
}
#if BITS != 64
long double fmodl(long double x, long double y)
{
    u32 times;
    int half;
    if (y == 0 || SPECIAL(x) || is_nan(y))
        return x * y / (x * y);
    if (is_infinite(y))
        return x;
    return copysignl(__lasm_left(x, y, &times, &half), x);
}
#endif
long double remquol(long double x, long double y, int *quotient)
{
    u32 times;
    int half;
    if (y == 0 || SPECIAL(x) || is_nan(y))
        return x * y / (x * y);
    int minus = negative(x), other = negative(y);
    if (is_infinite(y)) {
        *quotient = 0;
        return x;
    }
    y = fabsl(y);
    long double r = __lasm_left(x, y, &times, &half);
    if (half > 0 || !half && times & 1) {
        r = r - y;
        times++;
    }
    times &= 7;
    *quotient = minus != other ? -(int)times : times;
    if (r == 0)
        r = 0;
    return minus ? -r : r;
}
long double remainderl(long double x, long double y)
{
    int times;
    return remquol(x, y, &times);
}
long double dreml(long double x, long double y) { return remainderl(x, y); }

// The next number after `x` on the way up, or down if `down` is set. Neither end is `x` itself.
KEEP long double __lasm_step(long double x, int down)
{
    shape v = { x };
    int words = BITS == 64 ? 2 : 4;
    if (x == 0) {
        v.x = 0;
        v.w[0] = 1;
        return down ? -v.x : v.x;
    }
    int less = negative(x) != down;
    for (int i = 0; i < words; i++) {
        u32 before = v.w[i];
        v.w[i] = less ? before - 1 : before + 1;
        if (less ? before : v.w[i])
            break;
    }
#if BITS == 64
    // The leading bit is written out: a carry leaves none, and a borrow may lose it.
    int e = v.w[2] & ENDLESS;
    if (!less && !v.w[0] && !v.w[1])
        v.w[1] = 1u << 31, v.w[2]++;
    else if (!less && !e && v.w[1] >> 31)
        v.w[2]++;
    else if (less && e && !(v.w[1] >> 31)) {
        v.w[2]--;
        if (e > 1)
            v.w[1] |= 1u << 31;
    }
#endif
    return v.x;
}
long double nextafterl(long double x, long double y)
{
    if (is_nan(x) || is_nan(y))
        return x + y;
    if (x == y)
        return y;
    long double r = __lasm_step(x, y < x);
    if (is_infinite(r))
        raise_with(0x1p127f, 0x1p127f);
    else if (!biased(r))
        raise_with(0x1p-126f, 0x1p-126f);
    return r;
}
long double nexttowardl(long double x, long double y) { return nextafterl(x, y); }
long double nextupl(long double x) { return is_nan(x) || x == INFINITY ? x + x : __lasm_step(x, 0); }
long double nextdownl(long double x) { return is_nan(x) || x == -INFINITY ? x + x : __lasm_step(x, 1); }
double nextafter(double x, double y);
float nextafterf(float x, float y);
double nexttoward(double x, long double y)
{
    if (is_nan(x) || is_nan(y))
        return x + y;
    return x == y ? (double)y : nextafter(x, x < y ? __builtin_inf() : -__builtin_inf());
}
float nexttowardf(float x, long double y)
{
    if (is_nan(x) || is_nan(y))
        return x + y;
    return x == y ? (float)y : nextafterf(x, x < y ? __builtin_inff() : -__builtin_inff());
}

// To the nearest whole number, or the way the processor rounds if `by_mode` is set.
KEEP long double __lasm_whole(long double x, int by_mode)
{
    if (biased(x) >= 16383 + BITS || x == 0)
        return SPECIAL(x) ? x + x : x;
    long double size = fabsl(x), down = floorl(size), rest = size - down;
    int lean = by_mode ? leaning(x < 0) : 0;
    if (by_mode == 2 && rest)
        raise_with(1 + 0x1p-20f, 1 + 0x1p-20f);
    if (lean ? lean > 0 && rest : rest > 0.5L || rest == 0.5L && is_odd(down))
        down += 1;
    return copysignl(down, x);
}
long double roundevenl(long double x) { return __lasm_whole(x, 0); }
#if BITS != 64
long double nearbyintl(long double x) { return __lasm_whole(x, 1); }
long double rintl(long double x) { return __lasm_whole(x, 2); }
#endif
long double roundl(long double x);
#if BITS != 64
long lrintl(long double x) { return (long)rintl(x); }
i64 llrintl(long double x) { return (i64)rintl(x); }
long lroundl(long double x) { return (long)roundl(x); }
i64 llroundl(long double x) { return (i64)roundl(x); }
long double fminl(long double x, long double y) { return is_nan(x) || y < x ? y : x; }
long double fmaxl(long double x, long double y) { return is_nan(x) || y > x ? y : x; }
#endif

// `x * y + z` rounded once. The product has two mantissas' bits, and the sum up to three.
long double fmal(long double x, long double y, long double z)
{
    enum { W = 12, HALF = 4 };
    real a, b, c;
    if (SPECIAL(x) || SPECIAL(y) || x == 0 || y == 0)
        return x * y + z;
    if (SPECIAL(z))
        return z + z;
    of(&a, x);
    of(&b, y);
    of(&c, z);
    u32 sum[W], other[W];
    for (int i = 0; i < W; i++)
        sum[i] = other[i] = 0;
    for (int i = 0; i < HALF; i++) {
        u64 carry = 0;
        for (int j = 0; j < HALF; j++) {
            carry += (u64)a.m[N - HALF + i] * b.m[N - HALF + j] + sum[W - 2 * HALF + i + j];
            sum[W - 2 * HALF + i + j] = carry;
            carry >>= 32;
        }
        sum[W - HALF + i] = carry;
    }
    for (int i = 0; i < HALF; i++)
        other[W - HALF + i] = c.m[N - HALF + i];
    int minus = a.minus ^ b.minus, e = a.e + b.e, flip = minus != c.minus;
    int apart = is_zero(&c) ? 1 << 20 : e - c.e;
    // The one with the smaller exponent moves down, and what falls off the end is one last bit.
    u32 *low = apart >= 0 ? other : sum;
    if (apart < 0) {
        e = c.e;
        apart = -apart;
    }
    // Room for a carry.
    apart++;
    u32 *high = low == sum ? other : sum;
    for (int turn = 0; turn < 2; turn++) {
        u32 *at = turn ? low : high;
        int by = turn ? apart : 1, words = by / 32, right = by % 32;
        u32 lost = 0;
        for (int i = 0; i < W && i < words; i++)
            lost |= at[i];
        if (right && words < W)
            lost |= at[words] << (32 - right);
        for (int i = 0; i < W; i++) {
            u32 one = i + words < W ? at[i + words] : 0, two = i + words + 1 < W ? at[i + words + 1] : 0;
            at[i] = right ? one >> right | two << (32 - right) : one;
        }
        at[0] |= lost != 0;
    }
    e++;
    u64 carry = flip;
    for (int i = 0; i < W; i++) {
        carry += (u64)sum[i] + (flip ? ~other[i] : other[i]);
        sum[i] = carry;
        carry >>= 32;
    }
    if (flip && !carry) {
        minus ^= 1;
        carry = 1;
        for (int i = 0; i < W; i++) {
            carry += (u32)~sum[i];
            sum[i] = carry;
            carry >>= 32;
        }
    }
    int skip = 0;
    while (skip < W && !sum[W - 1 - skip])
        skip++;
    if (skip == W)
        return x * y + z;
    // The top words, with all that is under them as one bit.
    for (int i = 0; i < N; i++)
        a.m[i] = W - N - skip + i >= 0 ? sum[W - N - skip + i] : 0;
    u32 rest = 0;
    for (int i = 0; i < W - N - skip; i++)
        rest |= sum[i];
    a.e = e - 32 * skip;
    a.minus = minus;
    __lasm_real_settle(&a);
    a.m[0] |= rest != 0;
    return __lasm_real_exact(&a);
}
#endif
