// exit: 0
// flags: -mavx2
#include <immintrin.h>
#include "sys.h"

static const int table[32] = {
    3, 141, 59, 26, 53, 58, 97, 93, 23, 84, 62, 64, 33, 83, 27, 95,
    2, 88, 41, 97, 16, 93, 99, 37, 51, 5, 82, 9, 74, 94, 45, 92,
};
static const double weights[8] = {0.5, 1.25, 2.0, 0.75, 1.5, 3.0, 0.25, 1.0};

int main(void)
{
    __m256i idx = _mm256_setr_epi32(31, 0, 7, 12, 3, 28, 19, 5);
    __m256i picked = _mm256_i32gather_epi32(table, idx, 4);
    __m256i big = _mm256_cmpgt_epi32(picked, _mm256_set1_epi32(50));
    __m256i only_big = _mm256_mask_i32gather_epi32(_mm256_set1_epi32(-1), table, idx, big, 4);
    __m256d w = _mm256_i64gather_pd(weights, _mm256_setr_epi64x(6, 1, 5, 3), 8);

    int out[8];
    _mm256_maskstore_epi32(out, _mm256_set1_epi32(-1), picked);
    long sum = 0;
    for (int i = 0; i < 8; i++)
        sum += out[i];
    print_num(sum);

    _mm256_maskstore_epi32(out, big, _mm256_set1_epi32(0));
    __m256i kept = _mm256_maskload_epi32(out, _mm256_cmpeq_epi32(_mm256_setzero_si256(), _mm256_setzero_si256()));
    _mm256_storeu_si256((__m256i *)out, kept);
    for (int i = 0; i < 8; i++)
        print_num((unsigned)out[i]);
    _mm256_storeu_si256((__m256i *)out, only_big);
    for (int i = 0; i < 8; i++)
        print_num((unsigned)out[i]);

    double ws[4];
    _mm256_storeu_pd(ws, w);
    print_num((unsigned long)((ws[0] + ws[1] + ws[2] + ws[3]) * 100));

    unsigned char bytes[16] = {0};
    __m128i data = _mm_set1_epi8(7);
    __m128i mask = _mm_setr_epi8(-1, 0, -1, 0, 0, 0, -1, -1, 0, 0, 0, 0, 0, 0, 0, -1);
    _mm_maskmoveu_si128(data, mask, (char *)bytes);
    unsigned long packed = 0;
    for (int i = 0; i < 16; i++)
        packed = packed * 2 + (bytes[i] == 7);
    print_num(packed);
    return 0;
}
