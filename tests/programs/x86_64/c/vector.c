// exit: 3
// flags: -mavx2 -frounding-math
#include <fenv.h>
#include <math.h>
#include "sys.h"

#define N 16

static volatile int seed = 7;
static double a[N], b[N], c[N];
static float f[N], g[N];
static int k[N];

static unsigned long bits(double d)
{
    union { double d; unsigned long u; } x = { d };
    return x.u;
}

static unsigned long mix(unsigned long h, unsigned long v)
{
    return (h ^ v) * 0x100000001b3UL;
}

int main(void)
{
    static const int modes[] = { FE_TONEAREST, FE_DOWNWARD, FE_UPWARD, FE_TOWARDZERO };
    unsigned x = seed;
    for (int i = 0; i < N; i++) {
        x = x * 1103515245u + 12345u;
        k[i] = (int)(x >> 16) % 101 - 50;
    }
    for (int i = 0; i < N; i++)
        f[i] = (float)k[i] / 3.0f;
    for (int i = 0; i < N; i++) {
        a[i] = k[i];
        b[i] = f[i];
    }
    for (int i = 0; i < N; i++) {
        c[i] = a[i] < b[i] ? a[i] * 0.1 : b[i] / 7.0;
        g[i] = (float)(c[i] + a[i]);
    }

    unsigned long h = 0xcbf29ce484222325UL;
    for (int i = 0; i < N; i++)
        h = mix(mix(h, bits(c[i])), bits(g[i]));
    print_num(h);

    for (int m = 0; m < 4; m++) {
        if (fesetround(modes[m]) != 0 || fegetround() != modes[m])
            return 1;
        unsigned long r = 0;
        for (int i = 0; i < N; i++) {
            r = mix(r, bits(rint(b[i])));
            r = mix(r, bits(b[i] / 3.0 + 0.1));
            r = mix(r, (unsigned long)lrint(b[i] * 1.5));
            r = mix(r, bits((float)(b[i] / 7.0)));
        }
        print_num(r);
    }
    fesetround(FE_TONEAREST);

    double fl = 0;
    for (int i = 0; i < N; i++)
        fl += floor(b[i]) + ceil(b[i]) + trunc(b[i]);
    print_num(bits(fl));
    return 3;
}
