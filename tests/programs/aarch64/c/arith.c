// exit: 0
#include "sys.h"

static volatile unsigned long long values[] = {
    0, 1, 7, 0x8000000000000000ULL, 0xFEDCBA9876543210ULL, 0x00F0000000000F00ULL, 0xFFFFFFFFULL,
    0xFFFFFFFFFFFFFFFFULL, 1000000007ULL,
};
static volatile unsigned small[] = { 0, 1, 0x80000000u, 0x12345678u, 0xF0F0u, 0xFFFFFFFFu };

static unsigned long long h = 1469598103934665603ULL;

static void mix(unsigned long long v)
{
    h = (h ^ v) * 1099511628211ULL;
}

int main(void)
{
    int n = sizeof values / sizeof values[0];
    for (int i = 0; i < n; i++) {
        unsigned long long v = values[i];
        unsigned long long w = values[(i + 3) % n];
        long long sv = (long long)v, sw = (long long)w;
        unsigned s = small[i % 6], t = small[(i + 1) % 6];
        int k = (int)(w & 63);
        mix(v ? __builtin_clzll(v) : 64);
        mix(v ? __builtin_ctzll(v) : 64);
        mix(s ? __builtin_clz(s) : 32);
        mix(s ? __builtin_ctz(s) : 32);
        mix(v + w);
        mix(v - w);
        mix(v * w);
        mix(w ? v / w : 1);
        mix(w ? v % w : 2);
        mix(sw && !(sv == (long long)0x8000000000000000ULL && sw == -1) ? (unsigned long long)(sv / sw) : 3);
        mix(sw && !(sv == (long long)0x8000000000000000ULL && sw == -1) ? (unsigned long long)(sv % sw) : 4);
        mix(t ? s / t : 5);
        mix(t ? s % t : 6);
        mix((int)t && !((int)s == (int)0x80000000 && (int)t == -1) ? (unsigned)((int)s / (int)t) : 7);
        mix(v << k);
        mix(v >> k);
        mix((unsigned long long)(sv >> k));
        mix(s << (k & 31));
        mix(s >> (k & 31));
        mix((unsigned)((int)s >> (k & 31)));
        mix(v >> 13 | v << 51);
        mix(__builtin_bswap64(v));
        mix(__builtin_bswap32(s));
        unsigned __int128 p = (unsigned __int128)v * w;
        mix((unsigned long long)(p >> 64));
        __int128 q = (__int128)sv * sw;
        mix((unsigned long long)((unsigned __int128)q >> 64));
        mix((unsigned long long)s * t);
        mix((unsigned long long)((long long)(int)s * (int)t));
        mix(v < w);
        mix(sv < sw);
        mix(v >= w);
        mix(sv >= sw);
        mix(s < t);
        mix((int)s < (int)t);
        mix(v == w ? 11 : 13);
        mix((v & 0xFF0) >> 4);
        mix((unsigned long long)(signed char)v);
        mix((unsigned long long)(short)v);
        mix((unsigned long long)(int)v);
        print_num(h);
    }
    return 0;
}
