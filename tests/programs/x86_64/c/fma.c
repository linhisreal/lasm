// exit: 3
// flags: -mfma -mavx2 -ffp-contract=off -ftree-vectorize
#include <fenv.h>
#include <immintrin.h>
#include <math.h>
#include <string.h>
#include "sys.h"

#define N 32

static double xs[N], ys[N], zs[N];
static float fs[N], gs[N];
static volatile double tenth = 0.1;

static unsigned long bits(double d)
{
    unsigned long u;
    memcpy(&u, &d, sizeof u);
    return u;
}

static unsigned long mix(unsigned long h, unsigned long v)
{
    return (h ^ v) * 0x100000001b3UL;
}

int main(void)
{
    for (int i = 0; i < N; i++) {
        xs[i] = tenth * (i + 1) - 1.5;
        ys[i] = 1.0 / (i + 3);
        zs[i] = -xs[i] * ys[i];
        fs[i] = (float)xs[i];
        gs[i] = (float)ys[i] * 3.0f;
    }

    unsigned long h = 0xcbf29ce484222325UL;
    for (int i = 0; i < N; i++) {
        double p = fma(fma(fma(xs[i], 0.25, 0.5), xs[i], -1.0), xs[i], ys[i]);
        h = mix(h, bits(p));
        h = mix(h, bits(fma(xs[i], ys[i], zs[i])));
    }
    print_num(h);

    float acc = 0;
    for (int i = 0; i < N; i++) {
        fs[i] = fmaf(fs[i], gs[i], -fs[i]);
        zs[i] = fma(xs[i], ys[i], zs[i] * 0.5);
    }
    for (int i = 0; i < N; i++) {
        acc = fmaf(fs[i], fs[i], acc);
    }
    unsigned long g = 0;
    for (int i = 0; i < N; i++) {
        unsigned u;
        memcpy(&u, &fs[i], sizeof u);
        g = mix(g, u);
    }
    for (int i = 0; i < N; i++)
        g = mix(g, bits(zs[i]));
    print_num(mix(g, bits(acc)));

    __m256d a = _mm256_loadu_pd(xs), b = _mm256_loadu_pd(ys), c = _mm256_loadu_pd(zs);
    __m256d r = _mm256_fmaddsub_pd(a, b, c);
    r = _mm256_fnmadd_pd(r, b, _mm256_fmsubadd_pd(a, r, c));
    __m128 s = _mm_fnmsub_ss(_mm_loadu_ps(fs), _mm_loadu_ps(gs), _mm_set1_ps(0.3f));
    double out[4];
    _mm256_storeu_pd(out, r);
    unsigned long k = mix(mix(bits(out[0]), bits(out[1])), mix(bits(out[2]), bits(out[3])));
    k = mix(k, bits(_mm_cvtss_f32(s)));
    for (int m = 0; m < 4; m++) {
        static const int modes[] = {FE_TONEAREST, FE_DOWNWARD, FE_UPWARD, FE_TOWARDZERO};
        fesetround(modes[m]);
        k = mix(k, bits(fma(tenth, 10.0, -1.0)));
        k = mix(k, bits(fma(tenth, tenth, 1e-17)));
    }
    fesetround(FE_TONEAREST);
    print_num(k);
    return 3;
}
