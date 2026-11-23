#include "base.h"

typedef unsigned short part;

part __lasm_dice[3], __lasm_dice_before[3];
u64 __lasm_dice_times = 0x5DEECE66D;
u32 __lasm_dice_plus = 0xB;

INLINE u64 joined(const part *x) { return x[0] | (u64)x[1] << 16 | (u64)x[2] << 32; }
INLINE void split(part *x, u64 n)
{
    x[0] = n;
    x[1] = n >> 16;
    x[2] = n >> 32;
}
__attribute__((noinline)) u64 __lasm_roll(part *x)
{
    u64 n = joined(x) * __lasm_dice_times + __lasm_dice_plus;
    split(x, n);
    return n & 0xFFFFFFFFFFFF;
}
INLINE void usual(void)
{
    __lasm_dice_times = 0x5DEECE66D;
    __lasm_dice_plus = 0xB;
}

double erand48(part *x)
{
    u64 n = __lasm_roll(x);
    return (u32)(n >> 24) * 0x1p-24 + ((u32)n & 0xFFFFFF) * 0x1p-48;
}
long nrand48(part *x) { return (u32)(__lasm_roll(x) >> 17); }
long jrand48(part *x) { return (int)(__lasm_roll(x) >> 16); }
double drand48(void) { return erand48(__lasm_dice); }
long lrand48(void) { return nrand48(__lasm_dice); }
long mrand48(void) { return jrand48(__lasm_dice); }

void srand48(long seed)
{
    split(__lasm_dice, (u64)(u32)seed << 16 | 0x330E);
    usual();
}
part *seed48(part *x)
{
    split(__lasm_dice_before, joined(__lasm_dice));
    split(__lasm_dice, joined(x));
    usual();
    return __lasm_dice_before;
}
void lcong48(part *x)
{
    split(__lasm_dice, joined(x));
    __lasm_dice_times = joined(x + 3);
    __lasm_dice_plus = x[6];
}

int rand_r(u32 *seed)
{
    u32 x = *seed, r = 0;
    for (int i = 0; i < 3; i++) {
        x = x * 1103515245 + 12345;
        r = r << 10 ^ (x >> 16) % (i ? 1024 : 2048);
    }
    *seed = x;
    return r;
}
