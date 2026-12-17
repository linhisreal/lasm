// exit: 0
// flags: -fno-math-errno
#include <fenv.h>
#include <math.h>
#include <xmmintrin.h>
#include "sys.h"

static volatile double zero = 0.0, one = 1.0, big = 1e308, small = 1e-300, third = 3.0;
static volatile double sink;
static volatile float fsink;

static void report(void)
{
    print_num(fetestexcept(FE_ALL_EXCEPT));
    feclearexcept(FE_ALL_EXCEPT);
}

int main(void)
{
    report();
    sink = one / zero;
    report();
    sink = zero / zero;
    report();
    sink = big * big;
    report();
    sink = small * small;
    report();
    sink = one / third;
    report();
    sink = sqrt(-one);
    report();
    fsink = (float)big;
    report();
    sink = lrint(big * 1e10);
    report();
    sink = one + one;
    report();

    _mm_setcsr(_mm_getcsr() | 0x8040);
    sink = small * 1e-20;
    print_num(sink == 0);
    report();
    sink = small * 1e-10 * 1e-10 / small;
    print_num(sink == 0);
    _mm_setcsr(_mm_getcsr() & ~0x8040);
    sink = small * 1e-20;
    print_num(sink == 0);
    report();
    return 0;
}
