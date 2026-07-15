#include "sys.h"

#if defined(__x86_64__)
enum { BRK = 12, MAP = 9, UNMAP = 11, REMAP = 25, PROTECT = 10 };
#elif defined(__arm__)
enum { BRK = 45, MAP = 192, UNMAP = 91, REMAP = 163, PROTECT = 125 };
#else
enum { BRK = 214, MAP = 222, UNMAP = 215, REMAP = 216, PROTECT = 226 };
#endif

static __attribute__((noinline)) long sys6(long n, long a, long b, long c, long d, long e, long f)
{
#if defined(__x86_64__)
    register long r10 __asm__("r10") = d;
    register long r8 __asm__("r8") = e;
    register long r9 __asm__("r9") = f;
    long r;
    __asm__ volatile("syscall" : "=a"(r) : "a"(n), "D"(a), "S"(b), "d"(c), "r"(r10), "r"(r8), "r"(r9)
                     : "rcx", "r11", "memory");
    return r;
#elif defined(__aarch64__)
    register long x8 __asm__("x8") = n;
    register long x0 __asm__("x0") = a;
    register long x1 __asm__("x1") = b;
    register long x2 __asm__("x2") = c;
    register long x3 __asm__("x3") = d;
    register long x4 __asm__("x4") = e;
    register long x5 __asm__("x5") = f;
    __asm__ volatile("svc #0" : "+r"(x0) : "r"(x8), "r"(x1), "r"(x2), "r"(x3), "r"(x4), "r"(x5)
                     : "memory");
    return x0;
#elif defined(__arm__)
    register long r7 __asm__("r7") = n;
    register long r0 __asm__("r0") = a;
    register long r1 __asm__("r1") = b;
    register long r2 __asm__("r2") = c;
    register long r3 __asm__("r3") = d;
    register long r4 __asm__("r4") = e;
    register long r5 __asm__("r5") = f;
    __asm__ volatile("svc #0" : "+r"(r0) : "r"(r7), "r"(r1), "r"(r2), "r"(r3), "r"(r4), "r"(r5)
                     : "memory");
    return r0;
#else
    register long a7 __asm__("a7") = n;
    register long a0 __asm__("a0") = a;
    register long a1 __asm__("a1") = b;
    register long a2 __asm__("a2") = c;
    register long a3 __asm__("a3") = d;
    register long a4 __asm__("a4") = e;
    register long a5 __asm__("a5") = f;
    __asm__ volatile("ecall" : "+r"(a0) : "r"(a7), "r"(a1), "r"(a2), "r"(a3), "r"(a4), "r"(a5)
                     : "memory");
    return a0;
#endif
}

enum { PAGE = 4096, SHARED = 1, PRIVATE = 2, FIXED = 0x10, ANONYMOUS = 0x20, NOREPLACE = 0x100000 };

static char *map(char *at, long size, long flags)
{
    return (char *)sys6(MAP, (long)at, size, 3, flags, -1, 0);
}

static char *brk(char *to)
{
    return (char *)sys3(BRK, (long)to, 0, 0);
}

static unsigned sum(const char *p, long n)
{
    unsigned s = 0;
    for (long i = 0; i < n; i++)
        s = s * 31 + (unsigned char)p[i];
    return s;
}

static void fill(char *p, long n, int seed)
{
    for (long i = 0; i < n; i++)
        p[i] = (char)(seed + i * 7);
}

struct block {
    struct block *next;
    long size;
};

static struct block *unused;

static void *take(long size)
{
    size = (size + 15) & -16;
    for (struct block **p = &unused; *p; p = &(*p)->next)
        if ((*p)->size >= size) {
            struct block *b = *p;
            *p = b->next;
            return b + 1;
        }
    struct block *b = (struct block *)brk(0);
    if (brk((char *)(b + 1) + size) != (char *)(b + 1) + size)
        return 0;
    b->size = size;
    return b + 1;
}

static void give(void *p)
{
    struct block *b = (struct block *)p - 1;
    b->next = unused;
    unused = b;
}

static void heap(void)
{
    char *start = brk(0);
    print_num((unsigned long)start % PAGE);
    print_num(brk(start + 10000) - start);
    print_num(sum(start, 10000));
    fill(start, 10000, 3);
    print_num(sum(start, 10000));
    print_num(brk(start + 5000) - start);
    print_num(brk(start + 20000) - start);
    print_num(sum(start, 5000));
    print_num(sum(start + 8192, 20000 - 8192));
    print_num(brk((char *)PAGE) - start);
    print_num(brk(start) - start);
    unsigned total = 0;
    char *kept[8] = { 0 };
    for (int i = 0; i < 400; i++) {
        int at = i * 5 % 8;
        long size = 40 + i * 37 % 500;
        if (kept[at])
            give(kept[at]);
        kept[at] = take(size);
        fill(kept[at], size, i);
        total += sum(kept[at], size);
    }
    print_num(total);
}

int main(void)
{
    char *a = map(0, 3 * PAGE, PRIVATE | ANONYMOUS);
    print_num((unsigned long)a % PAGE);
    print_num(sum(a, 3 * PAGE));
    fill(a, 3 * PAGE, 1);
    print_num(sys3(UNMAP, (long)a + PAGE, 1, 0));
    print_num(map(a + PAGE, PAGE, PRIVATE | ANONYMOUS | FIXED) - a);
    print_num(sum(a, 3 * PAGE));
    print_num(-(long)map(a + PAGE, PAGE, PRIVATE | ANONYMOUS | NOREPLACE));
    print_num(-(long)map(a + 1, PAGE, PRIVATE | ANONYMOUS | FIXED));
    print_num(-(long)map(0, 0, PRIVATE | ANONYMOUS));
    print_num(-(long)map(0, PAGE, ANONYMOUS));
    print_num(-(long)map(0, PAGE, PRIVATE));
    print_num(-sys3(UNMAP, (long)a + 1, PAGE, 0));
    print_num(-sys3(UNMAP, (long)a, 0, 0));
    print_num(sys3(PROTECT, (long)a, PAGE, 1));
    print_num(sys3(PROTECT, (long)a, PAGE, 3));
    heap();

    unsigned total = 0;
    for (int i = 0; i < 40; i++) {
        char *p = map(0, 100000, SHARED | ANONYMOUS);
        total += sum(p, 100) + sum(p + 99000, 1000);
        fill(p, 100, i);
        fill(p + 99000, 1000, i);
        total += sum(p, 100000);
        print_num(sys3(UNMAP, (long)p, 100000, 0));
    }
    print_num(total);

    char *r = map(0, 2 * PAGE, PRIVATE | ANONYMOUS);
    fill(r, 2 * PAGE, 9);
    unsigned before = sum(r, 2 * PAGE);
    r = (char *)sys6(REMAP, (long)r, 2 * PAGE, 20 * PAGE, 1, 0, 0);
    print_num(sum(r, 2 * PAGE) == before);
    print_num(sum(r + 2 * PAGE, 18 * PAGE));
    print_num((char *)sys6(REMAP, (long)r, 20 * PAGE, PAGE, 0, 0, 0) - r);
    print_num(sum(r, PAGE));
    print_num(sum(a, 3 * PAGE));
    return 0;
}
