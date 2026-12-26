// exit: 4
// single: yes
// flags: -fno-math-errno
#include "libm.h"
#include "sys.h"

static volatile double dv[] = { 1.5, -2.25, 0.1, 1e10, 3.0, 0.0 };
static volatile float fv[] = { 0.1f, 2.5f, -7.75f, 1e-3f };
static volatile long long iv[] = { -7, (1LL << 53) | 1, 123456789 };

static unsigned long bits(double d)
{
    union { double d; unsigned long u; } x = { d };
    return x.u;
}

static unsigned fbits(float f)
{
    union { float f; unsigned u; } x = { f };
    return x.u;
}

static double poly(double x)
{
    return ((2.0 * x - 3.0) * x + 0.5) / 7.0;
}

static double scaled[8];

int main(void)
{
    double sum = 0;
    for (int i = 0; i < 5; i++)
        sum += dv[i] * dv[i];
    print_num(bits(sum));

    float fs = 0;
    for (int i = 0; i < 4; i++)
        fs += fv[i] / 3.0f;
    print_num(fbits(fs));

    print_num(bits(poly(dv[2])));
    print_num(bits(sqrt(dv[3])));
    print_num(fbits(sqrtf(fv[1])));
    print_num(bits(fabs(dv[1])));
    print_num(bits(fmin(dv[0], dv[1])));
    print_num(bits(fmax(dv[0], dv[1])));

    print_num((unsigned long)(long)(dv[3] / 3.0));
    print_num((unsigned long)(long)fv[2]);
    print_num((unsigned)(int)fv[1]);
    print_num(bits((double)iv[0]));
    print_num(fbits((float)iv[1]));
    print_num(bits((double)iv[2]));
    print_num(bits((double)fv[0]));
    print_num(fbits((float)dv[2]));

    for (int i = 0; i < 8; i++)
        scaled[i] = i * dv[0] + dv[4];
    print_num(bits(scaled[7]));

    int count = 0;
    for (int i = 0; i < 6; i++)
        if (dv[i] > 1.0)
            count++;
    double nan = dv[5] / dv[5];
    if (nan != nan)
        count++;
    if (nan > 0 || nan < 0 || nan == 0)
        count += 10;
    return count;
}
