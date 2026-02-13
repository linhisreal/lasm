// What lasm's RISC-V prelude provides, written apart from it so qemu can check the fixtures.
// Built with hardware F and D for either float ABI: see ../regen.sh.
typedef unsigned long long u64;
typedef long long i64;
typedef unsigned u32;
typedef __SIZE_TYPE__ size_t;

void *memcpy(void *dst, const void *src, size_t n)
{
    volatile char *d = dst;
    const char *s = src;
    while (n--)
        *d++ = *s++;
    return dst;
}

void *memmove(void *dst, const void *src, size_t n)
{
    volatile char *d = dst;
    const char *s = src;
    if (d < s) {
        while (n--)
            *d++ = *s++;
    } else {
        while (n--)
            d[n] = s[n];
    }
    return dst;
}

void *memset(void *dst, int c, size_t n)
{
    volatile char *d = dst;
    while (n--)
        *d++ = (char)c;
    return dst;
}

int memcmp(const void *a, const void *b, size_t n)
{
    const volatile unsigned char *x = a, *y = b;
    for (; n; n--, x++, y++)
        if (*x != *y)
            return *x - *y;
    return 0;
}

size_t strlen(const char *s)
{
    const volatile char *p = s;
    while (*p)
        p++;
    return (size_t)(p - s);
}

static long sys3(long n, long a, long b, long c)
{
    register long a0 __asm__("a0") = a;
    register long a1 __asm__("a1") = b;
    register long a2 __asm__("a2") = c;
    register long a7 __asm__("a7") = n;
    __asm__ volatile("ecall" : "+r"(a0) : "r"(a1), "r"(a2), "r"(a7) : "memory");
    return a0;
}

u32 __stack_chk_guard = 0x2f8e4b71;

void __stack_chk_fail(void)
{
    sys3(64, 2, (long)"stack smashing detected\n", 24);
    sys3(93, 134, 0, 0);
    __builtin_unreachable();
}

static u64 udiv(u64 n, u64 d, u64 *rem)
{
    u64 q = 0, r = 0;
    for (int i = 63; i >= 0; i--) {
        r = (r << 1) | ((n >> i) & 1);
        if (r >= d) {
            r -= d;
            q |= 1ULL << i;
        }
    }
    *rem = r;
    return q;
}

u64 __udivdi3(u64 n, u64 d) { u64 r; return udiv(n, d, &r); }
u64 __umoddi3(u64 n, u64 d) { u64 r; udiv(n, d, &r); return r; }

i64 __divdi3(i64 n, i64 d)
{
    u64 r, q = udiv(n < 0 ? -(u64)n : (u64)n, d < 0 ? -(u64)d : (u64)d, &r);
    return (n < 0) != (d < 0) ? -(i64)q : (i64)q;
}

i64 __moddi3(i64 n, i64 d)
{
    u64 r;
    udiv(n < 0 ? -(u64)n : (u64)n, d < 0 ? -(u64)d : (u64)d, &r);
    return n < 0 ? -(i64)r : (i64)r;
}

float __addsf3(float a, float b) { return a + b; }
float __subsf3(float a, float b) { return a - b; }
float __mulsf3(float a, float b) { return a * b; }
float __divsf3(float a, float b) { return a / b; }
double __adddf3(double a, double b) { return a + b; }
double __subdf3(double a, double b) { return a - b; }
double __muldf3(double a, double b) { return a * b; }
double __divdf3(double a, double b) { return a / b; }

#define COMPARE(T, S)                                                   \
    int __eq##S##2(T a, T b) { return a == b ? 0 : 1; }                 \
    int __ne##S##2(T a, T b) { return a == b ? 0 : 1; }                 \
    int __lt##S##2(T a, T b) { return a < b ? -1 : a == b ? 0 : 1; }    \
    int __le##S##2(T a, T b) { return a < b ? -1 : a == b ? 0 : 1; }    \
    int __gt##S##2(T a, T b) { return a > b ? 1 : a == b ? 0 : -1; }    \
    int __ge##S##2(T a, T b) { return a > b ? 1 : a == b ? 0 : -1; }    \
    int __unord##S##2(T a, T b) { return a != a || b != b; }
COMPARE(float, sf)
COMPARE(double, df)

int __fixsfsi(float a) { return (int)a; }
u32 __fixunssfsi(float a) { return (u32)a; }
int __fixdfsi(double a) { return (int)a; }
u32 __fixunsdfsi(double a) { return (u32)a; }
float __floatsisf(int a) { return (float)a; }
float __floatunsisf(u32 a) { return (float)a; }
double __floatsidf(int a) { return (double)a; }
double __floatunsidf(u32 a) { return (double)a; }
double __extendsfdf2(float a) { return a; }
float __truncdfsf2(double a) { return (float)a; }

static void raise_flags(u32 f) { __asm__ volatile("csrs fflags, %0" ::"r"(f)); }

static double round_to(double x, int mode)
{
    double r;
    switch (mode) {
    case 0: __asm__ volatile("froundnx.d %0, %1, rtz" : "=f"(r) : "f"(x)); break;
    case 1: __asm__ volatile("fround.d %0, %1, rdn" : "=f"(r) : "f"(x)); break;
    case 2: __asm__ volatile("fround.d %0, %1, rup" : "=f"(r) : "f"(x)); break;
    case 3: __asm__ volatile("fround.d %0, %1, rtz" : "=f"(r) : "f"(x)); break;
    default: __asm__ volatile("froundnx.d %0, %1" : "=f"(r) : "f"(x)); break;
    }
    return r;
}

static const double TWO32 = 4294967296.0;

// t is integral, 0 <= t < 2^64.
static u64 split(double t)
{
    double hi = round_to(t / TWO32, 1);
    double lo = t - hi * TWO32;
    return ((u64)(u32)hi << 32) | (u32)lo;
}

i64 __fixdfdi(double x)
{
    if (x != x || x >= 9223372036854775808.0) {
        raise_flags(16);
        return 0x7fffffffffffffffLL;
    }
    if (x < -9223372036854775808.0) {
        raise_flags(16);
        return (i64)0x8000000000000000ULL;
    }
    double t = round_to(x, 0);
    return t < 0 ? -(i64)split(-t) : (i64)split(t);
}

u64 __fixunsdfdi(double x)
{
    if (x != x || x >= 18446744073709551616.0) {
        raise_flags(16);
        return ~0ULL;
    }
    if (x <= -1.0) {
        raise_flags(16);
        return 0;
    }
    double t = round_to(x, 0);
    return t <= 0 ? 0 : split(t);
}

i64 __fixsfdi(float x) { return __fixdfdi(x); }
u64 __fixunssfdi(float x) { return __fixunsdfdi(x); }

static double exact(u64 m) { return (double)(u32)(m >> 32) * TWO32 + (double)(u32)m; }
double __floatundidf(u64 m) { return exact(m); }
double __floatdidf(i64 v) { return (double)(int)(v >> 32) * TWO32 + (double)(u32)v; }

// Round to odd at bit 11 so the double holds the sticky bit, then round once to float.
static float to_float(int neg, u64 m)
{
    double d = m >> 53 ? exact((m >> 11) | ((m & 2047) != 0)) * 2048.0 : exact(m);
    return (float)(neg ? -d : d);
}

float __floatundisf(u64 m) { return to_float(0, m); }
float __floatdisf(i64 v) { return to_float(v < 0, v < 0 ? -(u64)v : (u64)v); }

int fesetround(int mode)
{
    if ((u32)mode > 3)
        return 1;
    __asm__ volatile("fsrm %0" ::"r"(mode));
    return 0;
}

int fegetround(void)
{
    int mode;
    __asm__ volatile("frrm %0" : "=r"(mode));
    return mode;
}

int fetestexcept(int mask)
{
    int flags;
    __asm__ volatile("frflags %0" : "=r"(flags));
    return flags & mask;
}

int feclearexcept(int mask)
{
    __asm__ volatile("csrc fflags, %0" ::"r"(mask & 31));
    return 0;
}

double sqrt(double x) { return __builtin_sqrt(x); }
float sqrtf(float x) { return __builtin_sqrtf(x); }
double fabs(double x) { return __builtin_fabs(x); }
float fabsf(float x) { return __builtin_fabsf(x); }
double fmin(double a, double b) { return __builtin_fmin(a, b); }
double fmax(double a, double b) { return __builtin_fmax(a, b); }
float fminf(float a, float b) { return __builtin_fminf(a, b); }
float fmaxf(float a, float b) { return __builtin_fmaxf(a, b); }
double floor(double x) { return round_to(x, 1); }
double ceil(double x) { return round_to(x, 2); }
double trunc(double x) { return round_to(x, 3); }
double rint(double x) { return round_to(x, 4); }

long lrint(double x)
{
    long r;
    __asm__ volatile("fcvt.w.d %0, %1" : "=r"(r) : "f"(x));
    return r;
}

double fma(double a, double b, double c) { return __builtin_fma(a, b, c); }
float fmaf(float a, float b, float c) { return __builtin_fmaf(a, b, c); }
