// flags: -mfma -ffp-contract=off
#include <math.h>
#include <stdio.h>
#include <string.h>

static unsigned long long seed = 88172645463325252ull;

static unsigned long long next(void)
{
    seed ^= seed << 13;
    seed ^= seed >> 7;
    return seed ^= seed << 17;
}

static double wide(void)
{
    static const short powers[] = {0, 0, 1, 2, 30, 53, 54, 511, 512, 520, 969, 1022, 1023, 1024, 1076, 1534};
    unsigned long long r = next();
    unsigned long long bits = (unsigned long long)powers[r >> 60] << 52 | (r << 63);
    if (r & 2)
        bits |= next() >> 12;
    else if (r & 4)
        bits |= r >> 5 & 7;
    double x;
    memcpy(&x, &bits, 8);
    return x;
}

static float narrow(void)
{
    static const unsigned char powers[] = {0, 0, 1, 2, 12, 24, 25, 63, 64, 70, 103, 126, 127, 128, 151, 190};
    unsigned long long r = next();
    unsigned bits = (unsigned)powers[r >> 60] << 23 | (unsigned)(r << 31);
    if (r & 2)
        bits |= next() >> 41;
    else if (r & 4)
        bits |= r >> 5 & 7;
    float x;
    memcpy(&x, &bits, 4);
    return x;
}

static unsigned long long sums[10];

static void wides(int op, double x)
{
    unsigned long long bits;
    memcpy(&bits, &x, 8);
    sums[op] = sums[op] * 31 + bits;
}

static void narrows(int op, float x)
{
    unsigned bits;
    memcpy(&bits, &x, 4);
    sums[op] = sums[op] * 31 + bits;
}

int main(void)
{
    for (int i = 0; i < 3000; i++) {
        double a = wide(), b = wide(), c = wide();
        wides(0, a + b);
        wides(1, a - b);
        wides(2, a * b);
        if (b != 0)
            wides(3, a / b);
        wides(4, __builtin_fma(a, b, c));
        narrows(5, (float)a);
        float x = narrow(), y = narrow(), z = narrow();
        narrows(6, x + y);
        narrows(7, x * y - z);
        if (y != 0)
            narrows(8, x / y);
        narrows(9, __builtin_fmaf(x, -y, z));
        if (a < b)
            sums[5] += 7;
    }
    for (int op = 0; op < 10; op++)
        printf("%d %016llx\n", op, sums[op]);
    double least = 0x1p-1022;
    printf("%g %g %g\n", least / 4, 5e-324 * 3, least - 0x1.8p-1022);
    float small = 0x1p-126f;
    printf("%g %g\n", small / 2, (double)(float)(least * 0x1p1022 * 1e-40));
    return 0;
}
