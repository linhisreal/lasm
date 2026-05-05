// exit: 0
// flags: -msse2
#include <xmmintrin.h>
#include "sys.h"

static __m128 rsqrt_nr(__m128 x)
{
    __m128 y = _mm_rsqrt_ps(x);
    __m128 yy = _mm_mul_ps(_mm_mul_ps(x, y), y);
    return _mm_mul_ps(_mm_mul_ps(_mm_set1_ps(0.5f), y), _mm_sub_ps(_mm_set1_ps(3.0f), yy));
}

static __m128 rcp_nr(__m128 x)
{
    __m128 y = _mm_rcp_ps(x);
    return _mm_sub_ps(_mm_add_ps(y, y), _mm_mul_ps(_mm_mul_ps(x, y), y));
}

int main(void)
{
    __m128 xs = _mm_setr_ps(3.0f, 1.0f, -2.5f, 0.125f);
    __m128 ys = _mm_setr_ps(4.0f, 1.0f, 6.0f, 9.0f);
    __m128 zs = _mm_setr_ps(0.0f, 1.0f, 0.5f, -7.0f);
    __m128 len2 = _mm_add_ps(_mm_add_ps(_mm_mul_ps(xs, xs), _mm_mul_ps(ys, ys)), _mm_mul_ps(zs, zs));
    __m128 inv = rsqrt_nr(len2);
    float out[4], raw[4], q[4];
    _mm_storeu_ps(out, _mm_mul_ps(ys, inv));
    _mm_storeu_ps(raw, _mm_rsqrt_ps(len2));
    _mm_storeu_ps(q, _mm_mul_ps(_mm_set1_ps(100.0f), rcp_nr(_mm_setr_ps(3.0f, 7.0f, 0.25f, 1e6f))));
    for (int i = 0; i < 4; i++) {
        unsigned bits;
        __builtin_memcpy(&bits, &raw[i], 4);
        print_num(bits);
        print_num((unsigned)(out[i] * 1e6f));
        __builtin_memcpy(&bits, &q[i], 4);
        print_num(bits);
    }
    return 0;
}
