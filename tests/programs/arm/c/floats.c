// exit: 0
// flags: -fno-math-errno
#include "sys.h"

static unsigned long long bits64(double x)
{
    union { double d; unsigned long long u; } v = { x };
    return v.u;
}

static unsigned long long bits32(float x)
{
    union { float f; unsigned int u; } v = { x };
    return v.u;
}

static volatile double vd[] = { 1.5, -2.25, 0.1, 1e300, -0.0, 3.0, 2.5, -2.5, 1e19, -1e19, 4e9 };
static volatile float vf[] = { 1.5f, -2.25f, 0.1f, 3e38f, -0.0f, 3.0f, 2.5f, -7.75f };
static volatile long long vl[] = { -5, 9007199254740993LL, -1 };
static volatile unsigned long long vu[] = { 18446744073709551615ULL, 9223372036854775809ULL };

int main(void)
{
    double a = vd[0], b = vd[1], c = vd[2], big = vd[3], nz = vd[4], three = vd[5];
    float fa = vf[0], fb = vf[1], fc = vf[2], fbig = vf[3];
    volatile double inf = big * big;
    double nan = inf - inf;

    print_num(bits64(a + b));
    print_num(bits64(a - c));
    print_num(bits64(a * c));
    print_num(bits64(c / three));
    print_num(bits64(a * b + c));
    print_num(bits64(-(a * b) - c));
    print_num(bits64(__builtin_sqrt(three)));
    print_num(bits64(__builtin_fabs(b)));
    print_num(bits64(-nz));
    print_num(bits64(big * big));
    print_num(bits64(nan));
    print_num(bits32(fa + fb));
    print_num(bits32(fa * fc - fb));
    print_num(bits32(fc / 3.0f));
    print_num(bits32(fbig * 10.0f));
    print_num(bits32(__builtin_sqrtf(fc)));

    print_num(bits64((double)fc));
    print_num(bits32((float)c));
    print_num(bits32((float)big));
    print_num(bits64((double)vl[0]));
    print_num(bits64((double)vl[1]));
    print_num(bits32((float)vl[1]));
    print_num(bits64((double)vu[0]));
    print_num(bits64((double)vu[1]));
    print_num(bits32((float)vu[1]));
    print_num(bits64((double)(unsigned)vl[2]));
    print_num(bits32((float)(int)vl[0]));

    print_num((unsigned long long)(long long)b);
    print_num((unsigned long long)(int)vd[7]);
    print_num((unsigned long long)(long long)vd[8]);
    print_num((unsigned long long)(long long)vd[9]);
    print_num((unsigned long long)vd[8]);
    print_num((unsigned)vd[10]);
    print_num((unsigned long long)(int)fb);
    print_num((unsigned long long)(long long)vf[7]);
    print_num((unsigned long long)__builtin_llround(vd[6]));
    print_num((unsigned long long)__builtin_llround(vd[7]));

    print_num(bits64(__builtin_floor(b)));
    print_num(bits64(__builtin_ceil(b)));
    print_num(bits64(__builtin_trunc(b)));
    print_num(bits64(__builtin_round(vd[6])));
    print_num(bits64(__builtin_rint(vd[6])));
    print_num(bits32(__builtin_floorf(fb)));
    print_num(bits64(__builtin_fmin(a, b)));
    print_num(bits64(__builtin_fmax(nan, b)));
    print_num(bits32(__builtin_fminf(fa, fb)));

    int flags = 0;
    flags |= (a < b) << 0;
    flags |= (a > b) << 1;
    flags |= (a <= a) << 2;
    flags |= (a >= b) << 3;
    flags |= (a == a) << 4;
    flags |= (a != b) << 5;
    flags |= (nan < a) << 6;
    flags |= (nan > a) << 7;
    flags |= (nan == nan) << 8;
    flags |= (nan != nan) << 9;
    flags |= !(nan >= a) << 10;
    flags |= (fa < fb) << 11;
    flags |= (fb <= fa) << 12;
    flags |= (nz == 0.0) << 13;
    print_num(flags);

    double sum = 0;
    float fsum = 0;
    for (int i = 1; i <= 100; i++) {
        sum += 1.0 / i;
        fsum += fc * i;
    }
    print_num(bits64(sum));
    print_num(bits32(fsum));
    print_num(bits64(a > c ? a : c));
    print_num(bits32(fa < fb ? fa : fb));
    return 0;
}
