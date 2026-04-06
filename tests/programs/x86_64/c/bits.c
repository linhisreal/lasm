// exit: 0
// flags: -mbmi -mbmi2 -mlzcnt -mpopcnt -madx
#include "sys.h"

static volatile unsigned long long values[] = {
    0, 1, 0x8000000000000000ULL, 0xFEDCBA9876543210ULL, 0x00F0000000000F00ULL, 0xFFFFFFFFULL,
};
static volatile unsigned small[] = { 0, 1, 0x80000000u, 0x12345678u, 0xF0F0u };

static unsigned long long h = 1469598103934665603ULL;

static void mix(unsigned long long v)
{
    h = (h ^ v) * 1099511628211ULL;
}

static unsigned long long rotr(unsigned long long v, int n)
{
    return v >> n | v << (64 - n);
}

int main(void)
{
    int n = sizeof values / sizeof values[0];
    for (int i = 0; i < n; i++) {
        unsigned long long v = values[i];
        unsigned long long w = values[(i + 1) % n];
        unsigned s = small[i % 5];
        int k = (int)(w & 63);
        mix(v ? __builtin_clzll(v) : 64);
        mix(v ? __builtin_ctzll(v) : 64);
        mix(s ? __builtin_clz(s) : 32);
        mix(~v & w);
        mix(v & -v);
        mix(v ^ (v - 1));
        mix(v & (v - 1));
        mix(v << k);
        mix(v >> k);
        mix((unsigned long long)((long long)v >> k));
        mix(rotr(v, 13));
        mix(__builtin_ia32_pdep_di(v, w));
        mix(__builtin_ia32_pext_di(v, w));
        mix(__builtin_ia32_pdep_si(s, 0xFF00FF0u));
        mix(__builtin_ia32_pext_si(s, 0xFF00FF0u));
        mix(__builtin_ia32_bzhi_di(v, (unsigned)k + 3));
        mix(__builtin_ia32_bextr_u64(v, (unsigned)(k | 0x1000)));
        mix((unsigned long long)(((unsigned __int128)w << 64 | v) >> (k | 1)));
        mix((unsigned long long)((((unsigned __int128)v << 64 | w) << (k | 1)) >> 64));
        if ((v >> (k & 63)) & 1)
            mix(7);
        mix(__builtin_bswap64(v));
        mix(__builtin_popcountll(v));
        unsigned __int128 p = (unsigned __int128)v * w;
        mix((unsigned long long)p);
        mix((unsigned long long)(p >> 64));
        unsigned long long sum;
        unsigned char c = __builtin_ia32_addcarryx_u64(0, v, w, &sum);
        c = __builtin_ia32_addcarryx_u64(c, sum, v, &sum);
        mix(sum + c);
        print_num(h);
    }
    return 0;
}
