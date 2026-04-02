// exit: 0
// flags: -mpopcnt
#include "sys.h"

static volatile long long sa = -1234567890123LL, sb = 98765;
static volatile unsigned long long ua = 0xFEDCBA9876543210ULL, ub = 0x12345;
static volatile int si = -77;
static volatile unsigned ui = 0x80000001u;
static volatile double d = -3.75e10, big = 1e19;
static volatile float f = 123456.789f;

static unsigned long long h = 1469598103934665603ULL;

static void mix(unsigned long long v)
{
    h = (h ^ v) * 1099511628211ULL;
    print_num(v);
}

int main(void)
{
    mix(sa * sb);
    mix(sa / sb);
    mix(sa % sb);
    mix(ua / ub);
    mix(ua % ub);
    mix(ua * ub);
    mix(ua >> (si & 63));
    mix(sa >> 7);
    mix(ua << 13);
    mix(sa >> (ui & 31));
    mix(__builtin_clz(ui >> 3));
    mix(__builtin_ctz(ui << 4));
    mix(__builtin_popcount(ui ^ 0x12345678));
    mix(__builtin_popcountll(ua));
    mix(__builtin_clzll(ub));
    mix(__builtin_bswap32(ui));
    mix(__builtin_bswap64(ua));
    mix((unsigned long long)(long long)d);
    mix((unsigned long long)big);
    mix((unsigned)-d);
    mix((long long)f);
    mix((int)f);
    double x = (double)sa + (double)ua;
    mix((long long)(x / 1e6));
    float g = (float)ui + (float)si;
    mix((unsigned)g);
    mix((unsigned)(float)ua);
    mix(d < big);
    mix(f > d);
    mix(sa < (long long)si);
    mix(ua > (unsigned long long)sa);
    print_num(h);
    return 0;
}
