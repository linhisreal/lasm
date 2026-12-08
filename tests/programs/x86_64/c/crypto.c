// exit: 3
// flags: -maes -mpclmul -msse4.2
#include <wmmintrin.h>
#include <nmmintrin.h>
#include "sys.h"

#define EXPAND(k, rcon) expand(k, _mm_aeskeygenassist_si128(k, rcon))

static __m128i expand(__m128i k, __m128i assist)
{
    assist = _mm_shuffle_epi32(assist, 0xff);
    k = _mm_xor_si128(k, _mm_slli_si128(k, 4));
    k = _mm_xor_si128(k, _mm_slli_si128(k, 4));
    k = _mm_xor_si128(k, _mm_slli_si128(k, 4));
    return _mm_xor_si128(k, assist);
}

int main(void)
{
    static const unsigned char key_bytes[16] = {0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15};
    static const unsigned char plain[16] = {0x00, 0x11, 0x22, 0x33, 0x44, 0x55, 0x66, 0x77,
                                            0x88, 0x99, 0xaa, 0xbb, 0xcc, 0xdd, 0xee, 0xff};
    __m128i k[11];
    k[0] = _mm_loadu_si128((const __m128i *)key_bytes);
    k[1] = EXPAND(k[0], 0x01);
    k[2] = EXPAND(k[1], 0x02);
    k[3] = EXPAND(k[2], 0x04);
    k[4] = EXPAND(k[3], 0x08);
    k[5] = EXPAND(k[4], 0x10);
    k[6] = EXPAND(k[5], 0x20);
    k[7] = EXPAND(k[6], 0x40);
    k[8] = EXPAND(k[7], 0x80);
    k[9] = EXPAND(k[8], 0x1b);
    k[10] = EXPAND(k[9], 0x36);

    __m128i block = _mm_xor_si128(_mm_loadu_si128((const __m128i *)plain), k[0]);
    for (int i = 1; i < 10; i++)
        block = _mm_aesenc_si128(block, k[i]);
    block = _mm_aesenclast_si128(block, k[10]);
    print_num((unsigned)_mm_cvtsi128_si32(block));
    print_num((unsigned)_mm_extract_epi32(block, 3));

    __m128i back = _mm_xor_si128(block, k[10]);
    for (int i = 9; i > 0; i--)
        back = _mm_aesdec_si128(back, _mm_aesimc_si128(k[i]));
    back = _mm_aesdeclast_si128(back, k[0]);
    int same = _mm_movemask_epi8(_mm_cmpeq_epi8(back, _mm_loadu_si128((const __m128i *)plain))) == 0xffff;
    print_num(same);

    __m128i p = _mm_clmulepi64_si128(_mm_set_epi64x(0, 0x87), k[10], 0x10);
    print_num((unsigned long)_mm_cvtsi128_si64(p));

    const char *text = "123456789";
    unsigned crc = ~0u;
    for (int i = 0; text[i]; i++)
        crc = _mm_crc32_u8(crc, (unsigned char)text[i]);
    crc = ~crc;
    print_num(crc);
    return crc & 7;
}
