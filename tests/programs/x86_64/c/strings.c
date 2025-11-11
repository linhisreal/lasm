// exit: 3
// flags: -msse4.2
#include <nmmintrin.h>
#include "sys.h"

static const char text[64] __attribute__((aligned(16))) =
    "The quick brown fox jumps over the lazy dog, then naps.";

static __m128i load(const char *p)
{
    return _mm_loadu_si128((const __m128i *)p);
}

static unsigned long length(const char *s)
{
    const __m128i zero = _mm_setzero_si128();
    unsigned long n = 0;
    for (;;) {
        int i = _mm_cmpistri(zero, load(s + n), _SIDD_CMP_EQUAL_EACH);
        if (_mm_cmpistrz(zero, load(s + n), _SIDD_CMP_EQUAL_EACH))
            return n + i;
        n += 16;
    }
}

static long find_any(const char *s, const char *set)
{
    __m128i chars = load(set);
    for (unsigned long n = 0;; n += 16) {
        __m128i block = load(s + n);
        if (_mm_cmpistrc(chars, block, _SIDD_CMP_EQUAL_ANY))
            return n + _mm_cmpistri(chars, block, _SIDD_CMP_EQUAL_ANY);
        if (_mm_cmpistrz(chars, block, _SIDD_CMP_EQUAL_ANY))
            return -1;
    }
}

static long find(const char *s, const char *needle)
{
    __m128i want = load(needle);
    for (unsigned long n = 0;; n += 8) {
        int i = _mm_cmpistri(want, load(s + n), _SIDD_CMP_EQUAL_ORDERED);
        if (i < 16 && _mm_cmpistrc(want, load(s + n), _SIDD_CMP_EQUAL_ORDERED) && i < 8)
            return n + i;
        if (_mm_cmpistrz(want, load(s + n), _SIDD_CMP_EQUAL_ORDERED))
            return -1;
    }
}

static int letters(const char *s, int len)
{
    __m128i range = load("azAZ\0\0\0\0\0\0\0\0\0\0\0\0");
    __m128i mask = _mm_cmpestrm(range, 4, load(s), len, _SIDD_CMP_RANGES | _SIDD_BIT_MASK);
    return __builtin_popcount(_mm_cvtsi128_si32(mask) & 0xFFFF);
}

static int differ(const char *a, const char *b)
{
    return _mm_cmpestri(load(a), 16, load(b), 16, _SIDD_CMP_EQUAL_EACH | _SIDD_NEGATIVE_POLARITY);
}

int main(void)
{
    static const char sets[2][16] = { "xz", "!?" };
    static const char needles[2][16] = { "lazy", "cat" };
    print_num(length(text));
    print_num(find_any(text, sets[0]) + 1);
    print_num(find_any(text, sets[1]) + 1);
    print_num(find(text, needles[0]) + 1);
    print_num(find(text, needles[1]) + 1);
    print_num(letters(text + 4, 12));
    print_num(differ("same prefix: abc", "same prefix: abd"));
    return differ("abc", "abd") == 2 ? 3 : 0;
}
