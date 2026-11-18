// exit: 0
// single: yes
// flags: -ffp-contract=off -fno-math-errno
#include "libm.h"
#include "sys.h"

#define N 600

static unsigned long long state = 0x9E3779B97F4A7C15ULL;
static double as[N], bs[N], cs[N];
static float fa[N], fb[N], fc[N];

static unsigned long long next(void)
{
    state ^= state << 13;
    state ^= state >> 7;
    state ^= state << 17;
    return state;
}

static double pick(int spread)
{
    unsigned long long u = next();
    unsigned long long e = 1023 + (u >> 56) % (2 * spread) - spread;
    unsigned long long bits = (u & 0x800FFFFFFFFFFFFFUL) | e << 52;
    double d;
    memcpy(&d, &bits, sizeof d);
    return d;
}

static unsigned long long mix(unsigned long long h, unsigned long long v)
{
    return (h ^ v) * 0x100000001b3ULL;
}

static unsigned long long bits(double d)
{
    unsigned long long u;
    memcpy(&u, &d, sizeof u);
    return u;
}

int main(void)
{
    for (int i = 0; i < N; i++) {
        as[i] = pick(40);
        bs[i] = pick(40);
        cs[i] = i % 3 == 0 ? -as[i] * bs[i] : pick(i % 3 == 1 ? 4 : 90);
        fa[i] = (float)pick(20);
        fb[i] = (float)pick(20);
        fc[i] = i % 2 ? (float)pick(50) : -fa[i] * fb[i];
    }
    unsigned long long h = 0xcbf29ce484222325ULL;
    for (int i = 0; i < N; i++) {
        h = mix(h, bits(fma(as[i], bs[i], cs[i])));
        h = mix(h, bits(fma(-as[i], bs[i], cs[i])));
        h = mix(h, bits(fma(as[i], bs[i], 0.0)));
        float f = fmaf(fa[i], fb[i], fc[i]);
        unsigned u;
        memcpy(&u, &f, sizeof u);
        h = mix(h, u);
    }
    print_num(h);
    for (int i = 0; i < N; i++)
        cs[i] = fma(as[i], bs[i], cs[i] * 0.5);
    unsigned long long g = 0;
    for (int i = 0; i < N; i++)
        g = mix(g, bits(cs[i]));
    print_num(g);
    return 0;
}
