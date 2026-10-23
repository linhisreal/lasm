#include "libc.h"

#define ONE(name) double name(double); float name##f(float);
ONE(erf) ONE(erfc) ONE(tgamma) ONE(lgamma)
double lgamma_r(double, int *);

static const double values[] = { 0, -0.0, 0.25, -0.4, 0.5, 0.75, 1, 1.001, 1.5, 2, -2.3, 3.75, 5, 6.5, 12.3, 27,
    30, 170.5, 171.7, -5.5, -40.25, -185.5, 1e-20, 1e10, -3, __builtin_inf(), __builtin_nan("") };

#define SHOW(name)                                         \
    printf(#name);                                         \
    for (int i = 0; i < sizeof values / sizeof *values; i++) { \
        double x = name(values[i]);                        \
        x != x ? printf(" nan") : printf(" %.14g", x);     \
        float y = name##f((float)values[i]);               \
        y != y ? printf("/nan") : printf("/%.5g", y);      \
    }                                                      \
    puts("");

int main(void)
{
    SHOW(erf) SHOW(erfc) SHOW(tgamma) SHOW(lgamma)
    int a, b, c;
    lgamma_r(-0.5, &a), lgamma_r(-1.5, &b), lgamma_r(4, &c);
    printf("%d %d %d\n", a, b, c);
    return 0;
}
