#include "base.h"

_Noreturn void abort(void);

#define OVERFLOWS(type, name)                       \
    type __addv##name##3(type a, type b)            \
    {                                               \
        if (__builtin_add_overflow(a, b, &a))       \
            abort();                                \
        return a;                                   \
    }                                               \
    type __subv##name##3(type a, type b)            \
    {                                               \
        if (__builtin_sub_overflow(a, b, &a))       \
            abort();                                \
        return a;                                   \
    }                                               \
    type __mulv##name##3(type a, type b)            \
    {                                               \
        if (__builtin_mul_overflow(a, b, &a))       \
            abort();                                \
        return a;                                   \
    }                                               \
    type __negv##name##2(type a)                    \
    {                                               \
        if (__builtin_sub_overflow((type)0, a, &a)) \
            abort();                                \
        return a;                                   \
    }                                               \
    type __absv##name##2(type a)                    \
    {                                               \
        if (a < 0 && __builtin_sub_overflow((type)0, a, &a)) \
            abort();                                \
        return a;                                   \
    }

OVERFLOWS(int, si)
OVERFLOWS(i64, di)
int __mulosi4(int a, int b, int *over)
{
    *over = __builtin_mul_overflow(a, b, &a);
    return a;
}
i64 __mulodi4(i64 a, i64 b, int *over)
{
    *over = __builtin_mul_overflow(a, b, &a);
    return a;
}

i64 __negdi2(i64 a) { return -a; }
int __clrsbsi2(int a) { return __builtin_clrsb(a); }
int __clrsbdi2(i64 a) { return __builtin_clrsbll(a); }

#ifdef __SIZEOF_INT128__
typedef __int128 i128;
typedef unsigned __int128 u128;
#define LOW(a) ((u64)(a))
#define HIGH(a) ((u64)((u128)(a) >> 64))
#define PAIR(low, high) ((u128)(high) << 64 | (low))

OVERFLOWS(i128, ti)
i128 __muloti4(i128 a, i128 b, int *over)
{
    u128 x = a < 0 ? -(u128)a : a, y = b < 0 ? -(u128)b : b;
    u128 most = ((u128)-1 >> 1) + ((a < 0) != (b < 0));
    *over = x && y > most / x;
    return (u128)a * (u128)b;
}

i128 __ashlti3(i128 a, int by)
{
    if (by & 64)
        return PAIR(0, LOW(a) << (by & 63));
    return by & 63 ? PAIR(LOW(a) << by, HIGH(a) << by | LOW(a) >> (64 - by)) : a;
}
i128 __lshrti3(i128 a, int by)
{
    if (by & 64)
        return HIGH(a) >> (by & 63);
    return by & 63 ? PAIR(LOW(a) >> by | HIGH(a) << (64 - by), HIGH(a) >> by) : a;
}
i128 __ashrti3(i128 a, int by)
{
    i64 high = HIGH(a);
    if (by & 64)
        return high >> (by & 63);
    return by & 63 ? PAIR(LOW(a) >> by | HIGH(a) << (64 - by), (u64)(high >> by)) : a;
}
i128 __negti2(i128 a) { return -a; }
int __cmpti2(i128 a, i128 b) { return a < b ? 0 : a > b ? 2 : 1; }
int __ucmpti2(u128 a, u128 b) { return a < b ? 0 : a > b ? 2 : 1; }
int __clzti2(u128 a) { return HIGH(a) ? __builtin_clzll(HIGH(a)) : 64 + __builtin_clzll(LOW(a)); }
int __ctzti2(u128 a) { return LOW(a) ? __builtin_ctzll(LOW(a)) : 64 + __builtin_ctzll(HIGH(a)); }
int __ffsti2(u128 a) { return a ? 1 + (LOW(a) ? __builtin_ctzll(LOW(a)) : 64 + __builtin_ctzll(HIGH(a))) : 0; }
int __popcountti2(u128 a) { return __builtin_popcountll(LOW(a)) + __builtin_popcountll(HIGH(a)); }
int __parityti2(u128 a) { return __builtin_parityll(LOW(a) ^ HIGH(a)); }
int __clrsbti2(i128 a)
{
    u128 x = a < 0 ? ~a : a;
    return (HIGH(x) ? __builtin_clzll(HIGH(x)) : LOW(x) ? 64 + __builtin_clzll(LOW(x)) : 128) - 1;
}
#endif
