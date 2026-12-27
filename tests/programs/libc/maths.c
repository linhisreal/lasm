#include "libc.h"

#define ONE(name) double name(double); float name##f(float);
#define TWO(name) double name(double, double); float name##f(float, float);
#define LIST(X) X(sin) X(cos) X(tan) X(asin) X(acos) X(atan) X(sinh) X(cosh) X(tanh) X(asinh) X(acosh) \
    X(atanh) X(exp) X(exp2) X(expm1) X(log) X(log2) X(log10) X(log1p) X(cbrt) X(sqrt) X(fabs)     \
    X(floor) X(ceil) X(trunc) X(round) X(rint) X(nearbyint) X(logb)
#define LIST2(X) X(pow) X(atan2) X(hypot) X(fmod) X(remainder) X(copysign) X(fmin) X(fmax) X(fdim) \
    X(nextafter)
LIST(ONE)
LIST2(TWO)
long lround(double);
i64 llround(double);
long lrint(double);
double frexp(double, int *);
double ldexp(double, int);
double modf(double, double *);
double fma(double, double, double);
int ilogb(double);
void sincos(double, double *, double *);

static const double values[] = { 0, -0.0, 0.3, -0.7, 1, 1.5, -2.5, 10, 1234.5678, -1e6, 1e22, 1e-9,
    710.5, -745, 1e300, 1e-310, __builtin_inf(), __builtin_nan("") };

static void show(double x)
{
    // A NaN's sign isn't the same everywhere.
    if (x != x)
        printf(" nan");
    else
        printf(" %.14g", x);
}

static void show_float(float x)
{
    // The last digit of a float function isn't the same everywhere either.
    x != x ? printf(" nan") : printf(" %.5g", x);
}

#define SHOW(name)                                        \
    printf(#name);                                        \
    for (int i = 0; i < 18; i++)                          \
        show(name(values[i]));                            \
    printf(" |");                                         \
    for (int i = 0; i < 9; i++)                           \
        show_float(name##f((float)values[i]));                  \
    puts("");
#define SHOW2(name)                                       \
    printf(#name);                                        \
    for (int i = 0; i < 18; i++)                          \
        show(name(values[i], values[(i * 7 + 3) % 18]));  \
    printf(" |");                                         \
    for (int i = 2; i < 8; i++)                           \
        show_float(name##f((float)values[i], (float)values[9 - i])); \
    puts("");

long double floorl(long double), ceill(long double), truncl(long double), roundl(long double);
long double fabsl(long double), sqrtl(long double), copysignl(long double, long double);

int main(void)
{
    LIST(SHOW)
    LIST2(SHOW2)
    int e;
    double whole, s, c, f = frexp(-1234.5, &e);
    printf("%g %d %g %d\n", f, e, ldexp(0.75, -1070), ilogb(1e-310));
    f = modf(-3.75, &whole);
    sincos(2.25, &s, &c);
    printf("%g %g %.14g %.14g\n", f, whole, s, c);
    printf("%ld %lld %ld %.17g\n", lround(-2.5), llround(1e15 + 0.5), lrint(2.5),
        fma(0.1, 10, -1));
    long double t = values[0] * 0 - 2.5L;
    printf("%Lg %Lg %Lg %Lg %Lg %Lg\n", floorl(t), ceill(t), truncl(t), roundl(t), fabsl(t),
        copysignl(sqrtl(t * t), t));
    return 0;
}
