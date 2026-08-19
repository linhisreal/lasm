#include "libc.h"

double strtod(const char *, char **);
float strtof(const char *, char **);
double nan(const char *);
float nanf(const char *);
int fegetround(void);
int fesetround(int);
int feclearexcept(int);
int feraiseexcept(int);
int fetestexcept(int);
int fegetenv(void *);
int fesetenv(const void *);
int feholdexcept(void *);
int feupdateenv(const void *);
int fegetexceptflag(void *, int);
int fesetexceptflag(const void *, int);

#if defined(__x86_64__)
enum { INVALID = 1, BY_ZERO = 4, OVERFLOW = 8, UNDERFLOW = 16, INEXACT = 32, ALL = 61 };
static const int modes[] = { 0, 0x400, 0x800, 0xC00 };
#elif defined(__riscv)
enum { INEXACT = 1, UNDERFLOW = 2, OVERFLOW = 4, BY_ZERO = 8, INVALID = 16, ALL = 31 };
static const int modes[] = { 0, 2, 3, 1 };
#else
enum { INVALID = 1, BY_ZERO = 2, OVERFLOW = 4, UNDERFLOW = 8, INEXACT = 16, ALL = 31 };
static const int modes[] = { 0, 0x800000, 0x400000, 0xC00000 };
#endif
static const char *names[] = { "nearest", "down", "up", "zero" };

static void flags(const char *what)
{
    int on = fetestexcept(ALL);
    printf("%s:%s%s%s%s%s\n", what, on & INVALID ? " invalid" : "", on & BY_ZERO ? " by zero" : "",
        on & OVERFLOW ? " overflow" : "", on & UNDERFLOW ? " underflow" : "", on & INEXACT ? " inexact" : "");
    feclearexcept(ALL);
}

static u64 bits(double d)
{
    union {
        double d;
        u64 u;
    } v = { d };
    return v.u;
}
static unsigned bits32(float f)
{
    union {
        float f;
        unsigned u;
    } v = { f };
    return v.u;
}

static void of_long(void)
{
    volatile long double one = 1, three = 3, zero = 0, r;
    volatile long double third[4];
    for (int m = 0; m < 4; m++) {
        fesetround(modes[m]);
        third[m] = one / three;
        r = one - one;
        printf("%d", __builtin_signbit(r) != 0);
    }
    fesetround(modes[0]);
    printf(" %d %d %d\n", third[1] < third[2], third[3] == third[1], third[0] == third[1] || third[0] == third[2]);
    flags("a third");
    r = one / zero;
    flags("over 0");
    r = zero / zero;
    flags("0 / 0");
    r = one + three;
    flags("exact");
}

int main(void)
{
    static const char *in[] = { "0.1", "-0.1", "0.5", "1e400", "-1e400", "1e-400", "-1e-400", "1e-310", "3.5e38",
        "16777217", "9007199254740993", "nan(123)", "-nan(0x7ffff)", "nan(077)", "nan(12z)" };
    static const double out[] = { 0.125, -0.125, 2.5, -2.5, 1e-9, -1e-9, 999.96, 0x1.8p3 };
    for (int m = 0; m < 4; m++) {
        printf("%s %d", names[m], fesetround(modes[m]));
        printf(" %d\n", fegetround() == modes[m]);
        for (int i = 0; i < sizeof in / sizeof *in; i++) {
            double d = strtod(in[i], 0);
            float f = strtof(in[i], 0);
            printf("%s %016llx %08x\n", in[i], bits(d), bits32(f));
        }
        for (int i = 0; i < sizeof out / sizeof *out; i++)
            printf("%.2f %.0f %.1e %.3g %.0a\n", out[i], out[i], out[i], out[i], out[i]);
        feclearexcept(ALL);
        strtod("0.5", 0);
        flags("0.5");
        strtod("0.1", 0);
        flags("0.1");
        strtod("1e999", 0);
        flags("1e999");
        strtod("1e-999", 0);
        flags("1e-999");
    }
    fesetround(modes[0]);
    printf("%d\n", fesetround(5) != 0);
    printf("%016llx %016llx %08x\n", bits(nan("")), bits(nan("0x55")), bits32(nanf("9")));

    long long kept[8], flag[2];
    feraiseexcept(INVALID | BY_ZERO);
    fegetexceptflag(flag, BY_ZERO);
    flags("raised");
    fesetexceptflag(flag, INVALID | BY_ZERO);
    flags("set");
    feraiseexcept(OVERFLOW | INEXACT);
    fesetround(modes[2]);
    feholdexcept(kept);
    flags("held");
    feraiseexcept(BY_ZERO);
    fesetround(modes[1]);
    feupdateenv(kept);
    printf("%d\n", fegetround() == modes[2]);
    flags("updated");
    fegetenv(kept);
    fesetenv((void *)-1);
    printf("%d\n", fegetround() == modes[0]);
    fesetenv(kept);
    printf("%d\n", fegetround() == modes[2]);
    flags("done");
    of_long();
    return 0;
}
