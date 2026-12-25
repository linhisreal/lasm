// exit: 134
int printf(const char *, ...);
int fflush(void *);
#if __SIZEOF_POINTER__ == 8 && !defined(NARROW)
#define WIDE
#endif
#define SAME(type, name, format)                                                  \
    type __addv##name##3(type, type), __subv##name##3(type, type);                \
    type __mulv##name##3(type, type), __negv##name##2(type), __absv##name##2(type); \
    type __mulo##name##4(type, type, int *);                                      \
    __attribute__((noinline)) void name(type a, type b)                           \
    {                                                                             \
        int over = 5;                                                             \
        printf(format " " format " " format " ", __addv##name##3(a / 2, b / 2), __subv##name##3(a / 2, b / 2), \
               __mulv##name##3(a / 65536 / (sizeof(type) == 8 ? 65536 : 1), b % 1000));                     \
        printf(format " " format " ", __negv##name##2(a / 3), __absv##name##2(b / 3)); \
        type low = __mulo##name##4(a, b, &over);                                  \
        printf(format " %d\n", low, over);                                        \
    }
typedef long long i64;
SAME(int, si, "%d")
SAME(i64, di, "%lld")
int __clrsbsi2(int), __clrsbdi2(i64);
i64 __negdi2(i64);
#ifdef WIDE
typedef __int128 i128;
typedef unsigned __int128 u128;
i128 __ashlti3(i128, int), __ashrti3(i128, int), __lshrti3(i128, int), __negti2(i128), __muloti4(i128, i128, int *);
i128 __addvti3(i128, i128), __subvti3(i128, i128), __mulvti3(i128, i128), __negvti2(i128), __absvti2(i128);
int __cmpti2(i128, i128), __ucmpti2(u128, u128), __clzti2(u128), __ctzti2(u128), __ffsti2(u128);
int __popcountti2(u128), __parityti2(u128), __clrsbti2(i128);
static void show(i128 x) { printf("%llx:%llx ", (i64)(x >> 64), (i64)x); }
__attribute__((noinline)) void ti(i128 a, i128 b, int by)
{
    int over = 5;
    show(__ashlti3(a, by)), show(__ashrti3(a, by)), show(__lshrti3(a, by)), show(__negti2(a));
    show(__addvti3(a / 2, b / 2)), show(__subvti3(a / 2, b / 2)), show(__mulvti3(a >> 64, b >> 100));
    show(__negvti2(a / 3)), show(__absvti2(b / 3)), show(__muloti4(a, b, &over));
    printf("%d %d %d %d %d %d", over, __cmpti2(a, b), __ucmpti2(a, b), __popcountti2(a), __parityti2(a), __clrsbti2(a));
    if (a)
        printf(" %d %d %d", __clzti2(a), __ctzti2(a), __ffsti2(a));
    printf("\n");
}
#endif
#ifdef NATIVE
int __mulosi4(int a, int b, int *over) { *over = __builtin_mul_overflow(a, b, &a); return a; }
i64 __mulodi4(i64 a, i64 b, int *over) { *over = __builtin_mul_overflow(a, b, &a); return a; }
int __clrsbsi2(int a) { return __builtin_clrsb(a); }
i64 __negdi2(i64 a) { return -a; }
#ifdef WIDE
i128 __muloti4(i128 a, i128 b, int *over) { *over = __builtin_mul_overflow(a, b, &a); return a; }
#endif
#endif
int main(void)
{
    static const i64 v[] = { 0, 1, -1, 7, 0x7FFFFFFF, -0x80000000ll, 0x123456789ABCDEFll, 0x7FFFFFFFFFFFFFFFll, -0x7FFFFFFFFFFFFFFFll - 1, 46341, -65536 };
    enum { N = sizeof v / sizeof *v };
    for (int i = 0; i < N; i++)
        for (int k = 0; k < N; k += 2) {
            si(v[i], v[k]), di(v[i], v[k]);
#ifdef WIDE
            ti((i128)v[i] << 60 ^ v[k], (i128)v[k] << (i * 6) ^ v[i], (i * 13 + k * 31) & 127);
#endif
        }
    for (int i = 0; i < N; i++)
        printf("%d %d %lld\n", __clrsbsi2(v[i]), __clrsbdi2(v[i]), __negdi2(v[i] / 2));
    fflush(0);
    return __mulvsi3(1 << 30, 2);
}
