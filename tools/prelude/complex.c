#include "base.h"

#define KEEP __attribute__((noinline))
#define NAN(x) ((x) != (x))
#define FINITE(x) (!NAN((x) - (x)))
#define INFINITE(x) (!NAN(x) && !FINITE(x))

#define T double
#define F(name) name
#define K(number) number
#define DIGITS __DBL_MANT_DIG__
#define MOST __DBL_MAX_EXP__
#include "complex.h"

#define T long double
#define F(name) name##l
#define K(number) number##l
#define DIGITS __LDBL_MANT_DIG__
#define MOST __LDBL_MAX_EXP__
#include "complex.h"

float hypotf(float x, float y);
float atan2f(float y, float x);
float cabsf(float _Complex z) { return hypotf(__real__ z, __imag__ z); }
float cargf(float _Complex z) { return atan2f(__imag__ z, __real__ z); }
float crealf(float _Complex z) { return __real__ z; }
float cimagf(float _Complex z) { return __imag__ z; }
float _Complex conjf(float _Complex z) { return ~z; }
float _Complex cprojf(float _Complex z) { return cproj(z); }
float _Complex cpowf(float _Complex z, float _Complex n) { return cpow(z, n); }
#define FLOAT(name) float _Complex name##f(float _Complex z) { return name(z); }
FLOAT(cexp)
FLOAT(clog)
FLOAT(clog10)
FLOAT(csqrt)
FLOAT(csin)
FLOAT(ccos)
FLOAT(ctan)
FLOAT(csinh)
FLOAT(ccosh)
FLOAT(ctanh)
FLOAT(casin)
FLOAT(cacos)
FLOAT(catan)
FLOAT(casinh)
FLOAT(cacosh)
FLOAT(catanh)
