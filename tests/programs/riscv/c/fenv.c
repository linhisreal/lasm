// exit: 0
// flags: -fno-math-errno
#include "libm.h"
#include "sys.h"

static volatile double zero = 0.0, one = 1.0, big = 1e308, small = 1e-300, third = 3.0, half = 0.5;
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

    fesetround(FE_UPWARD);
    print_num(fegetround() == FE_UPWARD);
    sink = one / third;
    report();
    print_num(lrint(half * 5));
    fesetround(FE_DOWNWARD);
    print_num(lrint(-half * 5));
    fesetround(FE_TOWARDZERO);
    print_num(lrint(half * 5));
    fesetround(FE_TONEAREST);
    print_num(lrint(half * 5));
    report();
    return 0;
}
