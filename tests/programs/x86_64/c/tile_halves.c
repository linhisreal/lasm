// flags: -mamx-tile -mamx-fp16 -mamx-complex
#include <immintrin.h>
#include <stdio.h>

// The AMX products few processors have. With -DMODEL -mfma -mf16c, which made the expected output,
// it does the same with scalar fused multiply-adds.
static unsigned seed = 99, a[256], b[256], c[256];
static unsigned next(void)
{
    seed = seed * 1664525 + 1013904223;
    return seed >> 8;
}

static unsigned half(int kind)
{
    static const unsigned short special[] = { 0, 0x8000, 1, 0x83FF, 0x400, 0x7BFF, 0xFBFF, 0x7C00, 0xFC00,
        0x7E01, 0xFD02, 0x7D03 };
    unsigned n = next();
    if (kind == 0)
        return (n & 0x83FF) | 0x3C00;
    if (kind == 1)
        return n & 0xFFFF;
    return n % 19 ? (n & 0x83FF) | 0x3C00 : special[n / 19 % 12];
}

#ifdef MODEL
static float fused(float x, float y, float z, int minus)
{
    __m128 p = _mm_set_ss(x), q = _mm_set_ss(y), r = _mm_set_ss(z);
    return _mm_cvtss_f32(minus ? _mm_fnmadd_ss(p, q, r) : _mm_fmadd_ss(p, q, r));
}
static float sum(float x, float y) { return _mm_cvtss_f32(_mm_add_ss(_mm_set_ss(x), _mm_set_ss(y))); }

static void multiply(int which)
{
    unsigned short *x = (void *)a, *y = (void *)b;
    float *z = (void *)c;
    int swap = which == 1;
    _mm_setcsr(0x9FC0);
    for (int at = 0; at < 256; at++) {
        float even = 0, odd = 0;
        for (int k = 0; k < 16; k++) {
            unsigned short *p = x + at / 16 * 32 + 2 * k, *q = y + 32 * k + at % 16 * 2;
            even = fused(_cvtsh_ss(p[0]), _cvtsh_ss(q[swap]), even, 0);
            odd = fused(_cvtsh_ss(p[1]), _cvtsh_ss(q[1 - swap]), odd, which == 2);
        }
        z[at] = sum(z[at], sum(even, odd));
    }
    _mm_setcsr(0x1F80);
}
#else
static void multiply(int which)
{
    _tile_loadd(1, a, 64);
    _tile_loadd(2, b, 64);
    _tile_loadd(0, c, 64);
    if (which == 0)
        _tile_dpfp16ps(0, 1, 2);
    else if (which == 1)
        _tile_cmmimfp16ps(0, 1, 2);
    else
        _tile_cmmrlfp16ps(0, 1, 2);
    _tile_stored(0, c, 64);
}
#endif

int main(void)
{
#ifndef MODEL
    unsigned char config[64] = { 1 };
    for (int i = 0; i < 3; i++) {
        config[16 + 2 * i] = 64;
        config[48 + i] = 16;
    }
    _tile_loadconfig(config);
#endif
    for (int i = 0; i < 24; i++) {
        for (int j = 0; j < 256; j++) {
            a[j] = half(i / 3 % 3) << 16;
            a[j] |= half(i / 3 % 3);
            b[j] = half(i / 3 % 3) << 16;
            b[j] |= half(i / 3 % 3);
            c[j] = i > 20 ? next() * 77773 : 0x3F800000 + next() % 4096;
        }
        multiply(i % 3);
        unsigned hash = 2166136261u;
        for (int j = 0; j < 256; j++)
            hash = (hash ^ c[j]) * 16777619u;
        printf("%d %08x %08x\n", i % 3, c[0], hash);
    }
    return 0;
}
