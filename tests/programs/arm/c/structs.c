// exit: 0
// flags: -mfloat-abi=soft
#include "sys.h"

struct point {
    long x, y;
};

struct shape {
    struct point a, b;
    char name[16];
};

static struct shape shapes[2] = {
    { { 1, 2 }, { 3, 4 }, "first" },
    { { 5, 6 }, { 7, 8 }, "second" },
};

__attribute__((noinline)) static struct point swap(struct point p)
{
    return (struct point){ p.y, p.x };
}

__attribute__((noinline)) static void copy(void *dst, const void *src, unsigned long n)
{
    __builtin_memcpy(dst, src, n);
}

int main(void)
{
    struct shape s = shapes[1];
    s.a = swap(s.a);
    volatile unsigned long n = sizeof s;
    struct shape t;
    copy(&t, &s, n);
    print_num(t.a.x * 1000 + t.a.y * 100 + t.b.x * 10 + t.b.y);
    print(t.name, 6);
    print("\n", 1);
    return 0;
}
