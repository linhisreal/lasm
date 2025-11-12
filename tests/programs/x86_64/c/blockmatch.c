// exit: 4
// flags: -msse4.1
#include <smmintrin.h>
#include "sys.h"

static const unsigned char frame[64] = {
    12, 200, 37, 91, 5, 140, 66, 18, 250, 3, 77, 129, 44, 190, 8, 61,
    99, 23, 180, 7, 151, 32, 210, 88, 14, 170, 55, 239, 2, 120, 73, 46,
    133, 9, 222, 64, 17, 101, 245, 30, 158, 81, 6, 197, 49, 113, 26, 166,
    71, 235, 4, 143, 58, 189, 11, 97, 214, 35, 124, 79, 162, 1, 207, 52,
};

int main(void)
{
    static const unsigned char block[4] = {148, 35, 210, 84};
    __m128i pattern = _mm_cvtsi32_si128(*(const int *)block);
    unsigned best = ~0u, at = 0;
    for (int base = 0; base + 11 <= 64; base += 8) {
        __m128i window = _mm_loadu_si128((const __m128i *)(frame + base));
        __m128i sad = _mm_mpsadbw_epu8(window, pattern, 0);
        __m128i min = _mm_minpos_epu16(sad);
        unsigned cost = _mm_extract_epi16(min, 0);
        if (cost < best) {
            best = cost;
            at = base + _mm_extract_epi16(min, 1);
        }
    }
    print_num(at);
    print_num(best);
    return at % 8;
}
