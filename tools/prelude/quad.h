// IEEE binary128 on integers: `long double` on AArch64 and RISC-V, and
// `__float128` on x86-64.
#ifdef __x86_64__
typedef __float128 quad;
#else
typedef long double quad;
#endif

typedef unsigned u32;
typedef unsigned long long u64;
typedef long long i64;
typedef struct {
    u64 hi, lo;
} pair;

#define TOP (1ULL << 63)
#define HIDDEN (1ULL << 48)
#define SPECIAL 0x7FFF
#define BIAS 16383
#define INFINITE ((u64)SPECIAL << 48)

#define INLINE static inline __attribute__((always_inline))

INLINE pair bits(quad x)
{
    union {
        quad q;
        u64 w[2];
    } u = { x };
    return (pair) { u.w[1], u.w[0] };
}

INLINE quad quad_of(u64 hi, u64 lo)
{
    union {
        u64 w[2];
        quad q;
    } u = { { lo, hi } };
    return u.q;
}

INLINE pair shl(pair a, int n)
{
    if (n == 0)
        return a;
    if (n >= 64)
        return (pair) { a.lo << (n - 64), 0 };
    return (pair) { a.hi << n | a.lo >> (64 - n), a.lo << n };
}

// What falls off the end stays as a last bit that is set.
INLINE pair shr_sticky(pair a, int n)
{
    if (n == 0)
        return a;
    if (n >= 128)
        return (pair) { 0, (a.hi | a.lo) != 0 };
    if (n >= 64) {
        u64 lost = a.lo | (n > 64 ? a.hi << (128 - n) : 0);
        return (pair) { 0, a.hi >> (n - 64) | (lost != 0) };
    }
    return (pair) { a.hi >> n, a.hi << (64 - n) | a.lo >> n | (a.lo << (64 - n) != 0) };
}

INLINE pair add(pair a, pair b)
{
    u64 lo = a.lo + b.lo;
    return (pair) { a.hi + b.hi + (lo < a.lo), lo };
}

INLINE pair sub(pair a, pair b)
{
    return (pair) { a.hi - b.hi - (a.lo < b.lo), a.lo - b.lo };
}

INLINE int below(pair a, pair b)
{
    return a.hi != b.hi ? a.hi < b.hi : a.lo < b.lo;
}

INLINE int zeros(u64 x)
{
    int n = 0;
    for (int step = 32; step; step >>= 1)
        if (!(x >> (64 - step))) {
            n += step;
            x <<= step;
        }
    return n + !x;
}

INLINE int zeros_of(pair a)
{
    return a.hi ? zeros(a.hi) : 64 + zeros(a.lo);
}

INLINE pair multiply(u64 a, u64 b)
{
    u64 al = (u32)a, ah = a >> 32, bl = (u32)b, bh = b >> 32;
    u64 low = al * bl, x = ah * bl, y = al * bh;
    u64 middle = (low >> 32) + (u32)x + (u32)y;
    return (pair) { ah * bh + (x >> 32) + (y >> 32) + (middle >> 32), middle << 32 | (u32)low };
}

// Both do nothing in a program that never names the floating-point environment: see fenv.c.
int __lasm_rounding(void);
void __lasm_flag(int which);
enum { WRONG = 1, BY_ZERO = 2, OVERFLOW = 4, UNDERFLOW = 8, INEXACT = 16 };

// 1 for away from zero, -1 for to it, 0 for the nearest.
INLINE int leaning(int minus)
{
    int way = __lasm_rounding();
    return !way ? 0 : way == 3 || (way == 1) != !!minus ? -1 : 1;
}

// Whether what is cut off `m` rounds it up. `rest` is out of `2 * half`.
INLINE int rounds_up(int lean, u64 rest, u64 half, u64 m)
{
    return lean ? lean > 0 && rest : rest > half || (rest == half && m & 1);
}

// Raises what goes with a cut number, which is tiny if its exponent field was 0 before rounding.
// x86 and RISC-V ask whether it is still tiny when rounded with all its bits.
INLINE void cut(int tiny, u64 rest)
{
    if (rest)
        __lasm_flag(tiny ? UNDERFLOW | INEXACT : INEXACT);
}
#ifdef __aarch64__
#define STILL_TINY(small, lean, rest, half) 1
#else
#define STILL_TINY(small, lean, rest, half) (!(small) || !rounds_up(lean, rest, half, 1))
#endif

// `m` has its leading one at bit 127 (or is 0) and stands for `m * 2^(e - BIAS - 127)`.
__attribute__((noinline)) quad __lasm_quad_pack(u64 sign, int e, pair m)
{
    if (!(m.hi | m.lo))
        return quad_of(sign, 0);
    int lean = leaning(sign != 0), tiny = e <= 0;
    if (e < SPECIAL && e == 0 && m.hi == ~0ULL && m.lo >> 15 == ~0ULL >> 15)
        tiny = STILL_TINY(1, lean, m.lo & 0x7FFF, 0x4000);
    if (e >= SPECIAL) {
    large:
        __lasm_flag(OVERFLOW | INEXACT);
        return lean < 0 ? quad_of(sign | INFINITE - 1, ~0ULL) : quad_of(sign | INFINITE, 0);
    }
    if (e <= 0) {
        m = shr_sticky(m, 1 - e > 128 ? 128 : 1 - e);
        e = 0;
    }
    pair r = { m.hi >> 15, m.hi << 49 | m.lo >> 15 };
    u64 rest = m.lo & 0x7FFF;
    if (e)
        r.hi += ((u64)e << 48) - HIDDEN;
    if (rounds_up(lean, rest, 0x4000, r.lo))
        r = add(r, (pair) { 0, 1 });
    if (r.hi == INFINITE)
        goto large;
    cut(tiny, rest);
    return quad_of(r.hi | sign, r.lo);
}

INLINE quad normalize(u64 sign, int e, pair m)
{
    if (!(m.hi | m.lo))
        return quad_of(sign, 0);
    int n = zeros_of(m);
    return __lasm_quad_pack(sign, e - n, shl(m, n));
}

typedef struct {
    u64 sign;
    int e;
    pair m;
} parts;

// A finite number's exponent and its significand with the leading one at bit 127.
INLINE parts unpack(pair a)
{
    parts p = { a.hi & TOP, (int)(a.hi >> 48 & SPECIAL), { a.hi & (HIDDEN - 1), a.lo } };
    if (p.e) {
        p.m.hi |= HIDDEN;
        p.m = shl(p.m, 15);
    } else if (p.m.hi | p.m.lo) {
        int n = zeros_of(p.m);
        p.m = shl(p.m, n);
        p.e = 16 - n;
    }
    return p;
}

INLINE int special(pair a)
{
    return (a.hi >> 48 & SPECIAL) == SPECIAL;
}

INLINE int not_a_number(pair a)
{
    u64 hi = a.hi & ~TOP;
    return hi > INFINITE || (hi == INFINITE && a.lo);
}

INLINE int signals(pair a) { return not_a_number(a) && !(a.hi & HIDDEN >> 1); }

INLINE int is_zero(pair a)
{
    return !(a.hi << 1 | a.lo);
}

#ifdef __x86_64__
#define INVALID quad_of(0xFFFF800000000000ULL, 0)
#else
#define INVALID quad_of(0x7FFF800000000000ULL, 0)
#endif

INLINE quad invalid(void)
{
    __lasm_flag(WRONG);
    return INVALID;
}

INLINE quad quiet(pair a)
{
    if (signals(a))
        __lasm_flag(WRONG);
#ifdef __riscv
    return INVALID;
#else
    return quad_of(a.hi | HIDDEN >> 1, a.lo);
#endif
}

// Each target's libgcc has its own rule for which of two NaNs comes back.
INLINE quad either_nan(pair a, pair b)
{
    if (signals(a) || signals(b))
        __lasm_flag(WRONG);
    if (!not_a_number(b))
        return quiet(a);
    if (!not_a_number(a))
        return quiet(b);
#ifdef __x86_64__
    pair x = { a.hi & (HIDDEN - 1), a.lo }, y = { b.hi & (HIDDEN - 1), b.lo };
    return quiet(below(x, y) ? b : a);
#else
    return quiet(a.hi & HIDDEN >> 1 && !(b.hi & HIDDEN >> 1) ? b : a);
#endif
}
