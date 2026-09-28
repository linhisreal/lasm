// flags: -march=sapphirerapids -mprefer-vector-width=512
#include <immintrin.h>
#include "sys.h"

#define N 200

static volatile unsigned seed = 9;
static int a[N], b[N], at[N];
static unsigned char bytes[N], other[N];
static unsigned short words[N];
static unsigned long longs[N];
static float f[N], g[N];
static double d[N];
static _Float16 h[N];

static unsigned long sum_bits(const void *p, unsigned long n)
{
    const unsigned char *c = p;
    unsigned long s = 0xcbf29ce484222325UL;
    for (unsigned long i = 0; i < n; i++)
        s = (s ^ c[i]) * 0x100000001b3UL;
    return s;
}

__attribute__((noinline)) static int below(const int *p, int n, int limit)
{
    int count = 0;
    for (int i = 0; i < n; i++)
        count += p[i] < limit;
    return count;
}

__attribute__((noinline)) static int keep_even(int *out, const int *in, int n)
{
    int kept = 0;
    for (int i = 0; i < n; i += 16) {
        __mmask16 on = n - i >= 16 ? 0xFFFF : (1 << (n - i)) - 1;
        __m512i v = _mm512_maskz_loadu_epi32(on, in + i);
        __mmask16 even = _mm512_mask_testn_epi32_mask(on, v, _mm512_set1_epi32(1));
        _mm512_mask_compressstoreu_epi32(out + kept, even, v);
        kept += __builtin_popcount(even);
    }
    return kept;
}

__attribute__((noinline)) static float dot(const float *x, const float *y, int n)
{
    __m512 s = _mm512_setzero_ps();
    for (int i = 0; i < n; i += 16) {
        __mmask16 on = n - i >= 16 ? 0xFFFF : (1 << (n - i)) - 1;
        s = _mm512_mask3_fmadd_ps(_mm512_maskz_loadu_ps(on, x + i), _mm512_maskz_loadu_ps(on, y + i), s, on);
    }
    return _mm512_reduce_add_ps(s);
}

int main(void)
{
    unsigned x = seed;
    for (int i = 0; i < N; i++) {
        x = x * 1103515245u + 12345u;
        a[i] = (int)(x >> 8) % 1000 - 500;
        at[i] = (x >> 16) % N;
        bytes[i] = x >> 11;
        words[i] = x >> 13;
        longs[i] = (unsigned long)x * x;
    }
    for (int i = 0; i < N; i++) {
        b[i] = a[at[i]] > 0 ? a[at[i]] * 3 : a[i] >> 2;
        other[i] = bytes[i] > 100 ? bytes[i] - 100 : bytes[i] ^ 0x5A;
        words[i] = words[i] > 9000 ? words[i] / 3 : words[i] * 7;
        longs[i] = longs[i] * 0x9E3779B97F4A7C15UL ^ longs[i] >> 29;
        f[i] = a[i] / 8.0f;
    }
    for (int i = 0; i < N; i++) {
        g[i] = f[i] < 0 ? -f[i] : f[i] * 0.5f + 1;
        d[i] = (double)longs[i] / 3.0;
        h[i] = (_Float16)f[i] * (_Float16)1.5 + (_Float16)a[i];
    }
    print_num(sum_bits(b, sizeof b));
    print_num(sum_bits(other, sizeof other));
    print_num(sum_bits(words, sizeof words));
    print_num(sum_bits(longs, sizeof longs));
    print_num(sum_bits(g, sizeof g));
    print_num(sum_bits(d, sizeof d));
    print_num(sum_bits(h, sizeof h));
    print_num(below(a, N, 17));
    int kept = keep_even(b, a, N);
    print_num(kept);
    print_num(sum_bits(b, sizeof(int) * kept));
    print_num((unsigned long)(dot(f, g, N) + 100000));
    return 0;
}
