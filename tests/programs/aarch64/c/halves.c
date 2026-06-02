// flags: -march=armv8.2-a+fp16 -ffp-contract=off
#include "sys.h"

typedef _Float16 half;

static unsigned bits(half x)
{
    unsigned short r;
    __builtin_memcpy(&r, &x, 2);
    return r;
}

static half from(unsigned short b)
{
    half r;
    __builtin_memcpy(&r, &b, 2);
    return r;
}

__attribute__((noinline)) half poly(half x, half a, half b)
{
    // The casts drop the extra precision ARMv7 computes in.
    half square = (half)(x * x), scaled = (half)(square * a), ratio = (half)(x / b);
    return (half)((half)(scaled - ratio) + (half)1.5);
}
__attribute__((noinline)) half larger(half a, half b) { return a > b ? a : b; }

__attribute__((noinline)) void axpy(half *restrict y, const half *restrict x, half a, int n)
{
    for (int i = 0; i < n; i++)
        y[i] += (half)(a * x[i]);
}

__attribute__((noinline)) float sum(const half *x, int n)
{
    float s = 0;
    for (int i = 0; i < n; i++)
        s += x[i];
    return s;
}

__attribute__((noinline)) void whole(short *d, const half *x, int n)
{
    for (int i = 0; i < n; i++)
        d[i] = (short)x[i];
}

int main(void)
{
    static unsigned short table[24];
    static half out[24], small[23];
    static short ints[23];
    unsigned seed = 12345, word;
    for (int i = 0; i < 24; i++) {
        seed = seed * 1103515245 + 12345;
        table[i] = seed >> 15;
        if ((table[i] & 0x7C00) == 0x7C00)
            table[i] ^= 0x4000;
    }
    for (int i = 0; i < 24; i++) {
        half a = from(table[i]), b = from(table[(i + 7) % 24]), c = from(table[(i + 13) % 24]);
        print_num((unsigned)(bits(poly(a, b, c)) << 16 | bits(larger(a, b))));
        print_num((unsigned)((int)a));
        print_num((unsigned)((unsigned)(b < 0 ? -b : b)));
        print_num((unsigned)(bits((half)(int)(seed >> i)) << 16 | bits((half)((double)a * 3))));
        print_num((unsigned)((a < b) | (a == c) << 1 | (a >= c) << 2 | (a != b) << 3));
        out[i] = from(0x3C00 + i * 40);
    }
    axpy(out, (const half *)table, (half)0.25, 24);
    for (int i = 0; i < 24; i++)
        print_num((unsigned)(bits(out[i])));
    for (int i = 0; i < 23; i++)
        small[i] = (half)(i * 1.25f - 9);
    float s = sum(small, 23);
    __builtin_memcpy(&word, &s, 4);
    print_num((unsigned)(word));
    whole(ints, small, 23);
    for (int i = 0; i < 23; i++)
        print_num((unsigned)(ints[i]));
    return 0;
}
