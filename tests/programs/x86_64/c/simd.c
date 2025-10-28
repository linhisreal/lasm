// exit: 5
// flags: -mavx2 -ftree-vectorize -fvect-cost-model=dynamic
#include <immintrin.h>
#include "sys.h"

#define N 64

static unsigned char px[N], py[N];
static short sw[N];
static int si[N], sj[N];
static volatile unsigned seed = 99;

static unsigned long mix(unsigned long h, unsigned long v)
{
    return (h ^ v) * 0x100000001b3UL;
}

static unsigned long fold(__m256i v)
{
    unsigned long out[4];
    _mm256_storeu_si256((__m256i *)out, v);
    return mix(mix(mix(mix(0, out[0]), out[1]), out[2]), out[3]);
}

int main(void)
{
    unsigned x = seed;
    for (int i = 0; i < N; i++) {
        x = x * 1664525u + 1013904223u;
        px[i] = x >> 24;
        py[i] = x >> 16;
        sw[i] = (short)(x >> 8);
        si[i] = (int)x >> 7;
    }

    for (int i = 0; i < N; i++) {
        int s = px[i] + py[i];
        px[i] = s > 255 ? 255 : s;
        sj[i] = (si[i] < 0 ? -si[i] : si[i]) + (sw[i] >> 3) * 5;
        si[i] = si[i] > sj[i] ? si[i] : sj[i];
    }

    unsigned long h = 0xcbf29ce484222325UL;
    unsigned sum = 0;
    for (int i = 0; i < N; i++) {
        sum += px[i] * py[i];
        h = mix(h, (unsigned)si[i] ^ (unsigned)sj[i]);
    }
    h = mix(h, sum);
    print_num(h);

    __m128i a = _mm_loadu_si128((const __m128i *)px);
    __m128i b = _mm_loadu_si128((const __m128i *)py);
    __m128i c = _mm_shuffle_epi8(a, _mm_and_si128(b, _mm_set1_epi8(0x8f)));
    __m128i d = _mm_packus_epi16(_mm_maddubs_epi16(a, b), _mm_sad_epu8(a, b));
    __m128i e = _mm_blendv_epi8(c, d, _mm_cmpgt_epi8(a, b));
    unsigned long g = 0;
    g = mix(g, _mm_movemask_epi8(e));
    g = mix(g, _mm_testz_si128(a, b) + 2 * _mm_testc_si128(c, d));
    g = mix(g, _mm_extract_epi16(_mm_minpos_epu16(b), 0));
    g = mix(g, _mm_cvtsi128_si64(_mm_hadds_epi16(a, e)));
    print_num(g);

    __m256i v = _mm256_loadu_si256((const __m256i *)si);
    __m256i w = _mm256_loadu_si256((const __m256i *)sj);
    __m256i idx = _mm256_and_si256(w, _mm256_set1_epi32(7));
    __m256i r = _mm256_permutevar8x32_epi32(v, idx);
    r = _mm256_add_epi64(r, _mm256_mul_epu32(v, w));
    r = _mm256_xor_si256(r, _mm256_srav_epi32(v, idx));
    r = _mm256_alignr_epi8(r, _mm256_unpackhi_epi16(v, w), 5);
    r = _mm256_sub_epi8(r, _mm256_abs_epi8(_mm256_packs_epi32(v, w)));
    print_num(fold(r));

    __m128 f = _mm_cvtepi32_ps(_mm_loadu_si128((const __m128i *)si));
    __m128 fd = _mm_dp_ps(f, _mm_hadd_ps(f, f), 0xf3);
    __m256 fp = _mm256_permutevar_ps(_mm256_cvtepi32_ps(w), idx);
    print_num(fold(_mm256_castps_si256(fp)) ^ (unsigned)_mm_movemask_ps(fd) ^ (unsigned)_mm_extract_ps(fd, 1));
    return 5;
}
