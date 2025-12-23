// exit: 0
// flags: -fno-math-errno
#include <fenv.h>
#include <math.h>
#include <xmmintrin.h>
#include "sys.h"

static volatile double a = 1.5, b = 2.0, c = 3.0, d = 0.1, e = 0.2, big = 1e16, one = 1.0;
static volatile double two25 = 2.25, two = 2.0, tiny = 1e-300, neg = -0.5;
static volatile double sink;

static void report(void)
{
    print_num(fetestexcept(FE_ALL_EXCEPT));
    feclearexcept(FE_ALL_EXCEPT);
}

static void run(void)
{
    sink = a * b;
    report();
    sink = c / b;
    report();
    sink = a + neg;
    report();
    sink = a - b;
    report();
    sink = sqrt(two25);
    report();
    sink = one / c;
    report();
    sink = d + e;
    report();
    sink = big + one;
    report();
    sink = d * e;
    report();
    sink = sqrt(two);
    report();
    sink = big - one;
    report();
    sink = tiny * tiny;
    report();
    sink = tiny / big;
    report();
    sink = a * tiny;
    report();
    double s = 0;
    for (int i = 1; i <= 50; i++)
        s += i * 0.5;
    print_num((unsigned long)s);
    report();
    for (int i = 1; i <= 50; i++)
        s += one / i;
    print_num((unsigned long)s);
    report();
}

int main(void)
{
    feclearexcept(FE_ALL_EXCEPT);
    run();
    _mm_setcsr(_mm_getcsr() | 0x8040);
    run();
    _mm_setcsr(_mm_getcsr() & ~0x8040);
    fesetround(FE_UPWARD);
    run();
    fesetround(FE_TONEAREST);
    return 0;
}
