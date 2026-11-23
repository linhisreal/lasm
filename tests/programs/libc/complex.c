#include "libc.h"

#define ONE(name)                                  \
    double _Complex name(double _Complex);         \
    float _Complex name##f(float _Complex);        \
    long double _Complex name##l(long double _Complex);
#define ALL(X)                                                                                     \
    X(cexp) X(clog) X(csqrt) X(csin) X(ccos) X(ctan) X(csinh) X(ccosh) X(ctanh) X(casin) X(cacos)  \
        X(catan) X(casinh) X(cacosh) X(catanh) X(conj) X(cproj)
ALL(ONE)
double cabs(double _Complex), carg(double _Complex), creal(double _Complex), cimag(double _Complex);
float cabsf(float _Complex), cargf(float _Complex), crealf(float _Complex), cimagf(float _Complex);
long double cabsl(long double _Complex), cargl(long double _Complex);
double _Complex cpow(double _Complex, double _Complex);
float _Complex cpowf(float _Complex, float _Complex);
long double _Complex cpowl(long double _Complex, long double _Complex);

#define ENTRY(name) { #name, name, name##f, name##l },
struct {
    const char *name;
    double _Complex (*plain)(double _Complex);
    float _Complex (*narrow)(float _Complex);
    long double _Complex (*wide)(long double _Complex);
} all[] = { ALL(ENTRY) };

void show(const char *name, int digits, double _Complex z)
{
    double x = __real__ z, y = __imag__ z;
    // The sign of a NaN is up to the processor.
    x = x != x ? __builtin_nan("") : x;
    y = y != y ? __builtin_nan("") : y;
    printf(" %s(%.*g, %.*g)", name, digits, __builtin_fabs(x) != __builtin_fabs(x) ? __builtin_fabs(x) : x, digits,
           __builtin_fabs(y) != __builtin_fabs(y) ? __builtin_fabs(y) : y);
}

int main(void)
{
    double inf = __builtin_inf(), nan = __builtin_nan("");
    double points[][2] = {
        { 0.5, 0.25 }, { -1.5, 2 }, { 3, -4 }, { -0.6, -0.8000001 }, { 1e-9, 1 }, { 710, 1 }, { -2, 0.0 },
        { -2, -0.0 }, { 0.0, -0.0 }, { 1, 0.0 }, { 1e200, -1e200 }, { inf, 1 }, { -inf, inf }, { 0.0, nan }, { nan, 0.0 },
    };
    for (int i = 0; i < sizeof points / sizeof *points; i++) {
        double _Complex z;
        __real__ z = points[i][0];
        __imag__ z = points[i][1];
        show("", 6, z);
        printf(" %.12g %.12g %g %g\n", cabs(z), carg(z) != carg(z) ? 0 : carg(z), creal(z) != creal(z) ? 0 : creal(z),
               cimag(z) != cimag(z) ? 0 : cimag(z));
        for (int k = 0; k < sizeof all / sizeof *all; k++) {
            show(all[k].name, 12, all[k].plain(z));
            show("", 5, all[k].narrow(z));
            show("", 12, all[k].wide(z));
            puts("");
        }
    }
    double _Complex a = 1.5 + 2.5i, b = -0.5 + 1i;
    show("cpow", 11, cpow(a, b));
    show("", 5, cpowf(a, b));
    show("", 11, cpowl(a, b));
    long double _Complex wide = 1.5L + 2.5iL, by = 3 - 1e300iL;
    show("\n", 12, wide * (0.1L + 3iL));
    show("", 12, wide / by);
    show("", 12, wide / (by * 1e300L * 1e300L));
    printf("\n%g %g %g %.12g\n", cabsf(3 + 4i), cargf(1i), crealf(a) + cimagf(a), (double)(cabsl(a) + cargl(b)));
    return 0;
}
