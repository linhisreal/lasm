// flags: -pg -no-pie
#include <fcntl.h>
#include <stdint.h>
#include <stdio.h>
#include <string.h>
#include <unistd.h>

extern "C" void _mcleanup(void);
static volatile unsigned work = 1;

__attribute__((noinline)) double mix(double a, int b, double c)
{
    work++;
    return a * b + c;
}
__attribute__((noinline)) void inner(int n)
{
    for (int i = 0; i < n; i++)
        work += i;
}
__attribute__((noinline)) void outer(int n)
{
    for (int i = 0; i < 3; i++)
        inner(n);
    work++;
}
__attribute__((noinline)) int many(const char *format, ...)
{
    __builtin_va_list list;
    __builtin_va_start(list, format);
    int sum = 0;
    for (; *format; format++)
        sum += *format == 'd' ? __builtin_va_arg(list, int) : (int)(__builtin_va_arg(list, double) * 10);
    __builtin_va_end(list);
    return sum;
}

static uintptr_t word(const unsigned char *&p)
{
    uintptr_t value;
    memcpy(&value, p, sizeof value);
    p += sizeof value;
    return value;
}
static unsigned half(const unsigned char *&p)
{
    unsigned value;
    memcpy(&value, p, sizeof value);
    p += sizeof value;
    return value;
}

int main()
{
    printf("%g %d\n", mix(1.5, 2, 0.25), many(work ? "dfdfdf" : "d", 1, 0.2, 3, 0.4, 5, 0.6));
    double sum = 0;
    for (int i = 0; i < 1000; i++)
        sum += mix(i, 2, 0.5);
    printf("%g\n", sum);
    for (int i = 0; i < 10; i++)
        outer(20000 + work % 2);
    chdir("/tmp");
    _mcleanup();

    static unsigned char all[1 << 17];
    int fd = open("gmon.out", O_RDONLY);
    long size = read(fd, all, sizeof all);
    close(fd);
    unlink("gmon.out");
    const unsigned char *p = all + 20;
    printf("%.4s %d\n", all, all[4]);
    unsigned calls[5] = {}, ticks = 0;
    const char *names[] = { "mix", "inner", "outer", "many" };
    uintptr_t starts[] = { (uintptr_t)mix, (uintptr_t)inner, (uintptr_t)outer, (uintptr_t)many, (uintptr_t)main };
    while (p < all + size) {
        int kind = *p++;
        if (kind == 0) {
            uintptr_t low = word(p), high = word(p);
            unsigned count = half(p), rate = half(p);
            printf("times: %d %d %.7s %c\n", low < high, rate >= 100, p, p[15]);
            p += 16;
            for (unsigned i = 0; i < count; i++, p += 2)
                ticks += p[0] | p[1] << 8;
        } else if (kind == 1) {
            uintptr_t from = word(p), to = word(p);
            unsigned count = half(p);
            int best = -1;
            for (int i = 0; i < 5; i++)
                if (starts[i] <= to && (best < 0 || starts[i] > starts[best]))
                    best = i;
            if (best >= 0)
                calls[best] += count;
        } else {
            printf("bad record %d\n", kind);
            break;
        }
    }
    printf("ticks: %d\n", ticks < 10000);
    for (int i = 0; i < 4; i++)
        printf("%s: %u\n", names[i], calls[i]);
    return 0;
}
