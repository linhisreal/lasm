static inline long sys3(long n, long a, long b, long c)
{
    register long r7 __asm__("r7") = n;
    register long r0 __asm__("r0") = a;
    register long r1 __asm__("r1") = b;
    register long r2 __asm__("r2") = c;
    __asm__ volatile("svc #0" : "+r"(r0) : "r"(r7), "r"(r1), "r"(r2) : "memory");
    return r0;
}

static inline void print(const char *s, long n)
{
    sys3(4, 1, (long)s, n);
}

static inline void print_num(unsigned long long v)
{
    char buf[24];
    int i = 23;
    buf[i] = '\n';
    do {
        buf[--i] = '0' + v % 10;
        v /= 10;
    } while (v);
    print(buf + i, 24 - i);
}

#ifndef __clang__
static inline unsigned reverse_bits(unsigned x)
{
    unsigned r = 0;
    for (int i = 0; i < 32; i++)
        r = r << 1 | (x >> i & 1);
    return r;
}
#define __builtin_bitreverse32 reverse_bits
#endif
