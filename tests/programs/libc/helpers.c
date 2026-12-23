#include "libc.h"

// The run that gives the expected output is native, whatever the architecture it stands for.
#ifdef REFERENCE
#define WIDE (REFERENCE == 64)
#define QUAD (REFERENCE != 33)
#define HALF (REFERENCE == 32)
#define X87 0
#else
#define WIDE (__SIZEOF_POINTER__ == 8)
#define QUAD (defined(__x86_64__) || __LDBL_MANT_DIG__ == 113)
#define HALF (defined(__x86_64__) || defined(__riscv))
#define X87 defined(__x86_64__)
#endif

// Keeps a value from the optimizer.
#define HIDE(x) ({ __typeof__(x) hidden = (x); __asm__ volatile("" : : "r"(&hidden) : "memory"); hidden; })

static void words(const char *name, const void *p, int bytes)
{
    printf("%s ", name);
    const unsigned char *b = p;
    while (bytes--)
        printf("%02x", b[bytes]);
    puts("");
}
#define SHOW(x) ({ __typeof__(x) shown = (x); words(#x, &shown, sizeof shown); })

static void bits(void)
{
    static const u64 values[] = { 1, 0x80, 0xF0F0F0F000000000, 0x8000000000000001, 0x123456789ABCDEF };
    for (int i = 0; i < 5; i++) {
        u64 x = HIDE(values[i]);
        printf("%d %d %d %d %d %llx\n", __builtin_clzll(x), __builtin_ctzll(x), __builtin_ffsll(x),
            __builtin_popcountll(x), __builtin_parityll(x), __builtin_bswap64(x));
        for (int n = 0; n < 64; n += 21)
            printf("%llx %llx %llx ", x << HIDE(n), x >> HIDE(n), (i64)x >> HIDE(n));
        printf("%llu %llu %lld %lld\n", x / HIDE(1000007ULL), x % HIDE(1000007ULL), (i64)x / HIDE(-77LL),
            (i64)x % HIDE(-77LL));
    }
    double p = __builtin_powi(HIDE(1.1), HIDE(-7));
    printf("%.15g\n", p);
}

#if WIDE
static void wide(void)
{
    unsigned __int128 a = (unsigned __int128)HIDE(0xFEDCBA9876543210ULL) << 64 | 0x0F1E2D3C4B5A6978;
    unsigned __int128 b[] = { 7, 0xFFFFFFFFFFFFFFFFULL, (unsigned __int128)1 << 64,
        (unsigned __int128)0x123456789ULL << 64 | 5, (unsigned __int128)0xF000000000000000ULL << 64 };
    for (int i = 0; i < 5; i++) {
        unsigned __int128 d = HIDE(b[i]);
        SHOW(a / d);
        SHOW(a % d);
        SHOW((__int128)a / -(__int128)d);
        SHOW((__int128)a % -(__int128)d);
    }
    SHOW((double)a);
    SHOW((float)(__int128)a);
    SHOW((__int128)HIDE(-1.5e30));
    SHOW((unsigned __int128)HIDE(3e38f));
}
#else
static void wide(void) { }
#endif

static void complexes(void)
{
    double _Complex a = 1.5 + 2i, b = 0.25 - 3i;
    float _Complex c = 1.5f + 2i, d = 0.25f - 3i;
    a = HIDE(a) * HIDE(b);
    b = HIDE(a) / HIDE(b);
    c = HIDE(c) * HIDE(d);
    d = HIDE(c) / HIDE(d);
    printf("%.14g %.14g %.14g %.14g\n", __real__ a, __imag__ a, __real__ b, __imag__ b);
    printf("%.6g %.6g %.6g %.6g\n", __real__ c, __imag__ c, __real__ d, __imag__ d);
    double _Complex huge = 1e300 + 1e300i;
    huge = HIDE(huge) / HIDE(huge);
    printf("%.14g %.14g\n", __real__ huge, __imag__ huge);
}

#if QUAD
#ifdef __x86_64__
typedef __float128 quad;
#else
typedef long double quad;
#endif
static void quads(void)
{
    quad one = HIDE((quad)1), three = HIDE((quad)3), third = one / three, n = HIDE((quad)-123456789);
    SHOW(third);
    SHOW(third + n);
    SHOW(third * n);
    SHOW(n - third);
    SHOW(n / third);
    SHOW((double)third);
    SHOW((float)(third * n));
    SHOW((int)n);
    SHOW((unsigned)HIDE(-n));
    SHOW((i64)(n * n));
    SHOW((u64)(n * n));
    SHOW((quad)HIDE(0.1));
    SHOW((quad)HIDE(-0.1f));
    SHOW((quad)HIDE(-5));
    SHOW((quad)HIDE(4000000000U));
    SHOW((quad)HIDE(-5000000000LL));
    SHOW((quad)HIDE(18446744073709551615ULL));
    printf("%d%d%d%d%d%d\n", third < one, third > one, third <= three, n >= one, third == one,
        n != n);
    quad tiny = HIDE((quad)0x1p-1000) * HIDE((quad)0x1p-1000);
    for (int i = 0; i < 15; i++)
        tiny *= HIDE((quad)0x1p-1000);
    SHOW(tiny);
}
#else
static void quads(void) { }
#endif

#if HALF
static void halves(void)
{
    _Float16 h = (_Float16)HIDE(0.1f), g = (_Float16)HIDE(65520.0), k = (_Float16)HIDE(3e-6);
    SHOW(h);
    SHOW(g);
    SHOW(k);
    SHOW((float)HIDE(h));
    SHOW((double)HIDE(k));
}
#else
static void halves(void) { }
#endif

#if X87
long double sqrtl(long double), floorl(long double), fmodl(long double, long double);
static void longs(void)
{
    long double x = HIDE(2.0L), r = sqrtl(x);
    printf("%.20Lg %.20Lg %.20Lg\n", r, floorl(r * 100), fmodl(HIDE(1e18L), r));
    long double _Complex c = 1.5L + 2i;
    c = HIDE(c) * HIDE(c);
    c = c / HIDE(x + 1i);
    printf("%.18Lg %.18Lg\n", __real__ c, __imag__ c);
}
#elif QUAD && defined(REFERENCE)
quad sqrtq(quad), floorq(quad), roundq(quad);
int quadmath_snprintf(char *, size_t, const char *, ...);
static void longs(void)
{
    char a[60], b[60], c[60];
    quad x = HIDE((quad)2), r = sqrtq(x);
    quadmath_snprintf(a, 60, "%.33Qg", r);
    quadmath_snprintf(b, 60, "%.20Qg", floorq(r * 100));
    quadmath_snprintf(c, 60, "%.20Qg", roundq(r * -100));
    printf("%s %s %s\n", a, b, c);
}
#elif QUAD
long double sqrtl(long double), floorl(long double), roundl(long double);
static void longs(void)
{
    long double x = HIDE(2.0L), r = sqrtl(x);
    printf("%.33Lg %.20Lg %.20Lg\n", r, floorl(r * 100), roundl(r * -100));
}
#else
static void longs(void) { }
#endif

static u64 shared = 5;
static unsigned small = 7;
static void atomics(void)
{
    u64 want = 6;
    printf("%llu ", (u64)__atomic_fetch_add(&shared, 1ULL << 33, __ATOMIC_SEQ_CST));
    printf("%llu ", (u64)__atomic_exchange_n(&shared, 6, __ATOMIC_ACQUIRE));
    printf("%d ", __atomic_compare_exchange_n(&shared, &want, 9, 0, __ATOMIC_SEQ_CST, 0));
    printf("%d ", __atomic_compare_exchange_n(&shared, &want, 10, 0, __ATOMIC_RELEASE, 0));
    printf("%llu %llu ", (u64)want, (u64)__atomic_load_n(&shared, __ATOMIC_RELAXED));
    unsigned before = __atomic_fetch_or(&small, 24, __ATOMIC_RELAXED);
    unsigned between = __atomic_fetch_and(&small, 28, __ATOMIC_ACQ_REL);
    printf("%u %u %u\n", before, between, small);
}

int main(void)
{
    bits();
    wide();
    complexes();
    quads();
    halves();
    longs();
    atomics();
    return 0;
}
