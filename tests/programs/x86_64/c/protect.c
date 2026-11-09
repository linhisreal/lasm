int printf(const char *, ...);
static long call(long n, long a, long b, long c, long d) {
    register long r10 __asm__("r10") = d;
    register long r8 __asm__("r8") = -1;
    register long r9 __asm__("r9") = 0;
    long r;
    __asm__ volatile("syscall" : "=a"(r) : "a"(n), "D"(a), "S"(b), "d"(c), "r"(r10), "r"(r8), "r"(r9)
                     : "rcx", "r11", "memory");
    return r;
}
#define P 4096
static char page[2 * P] __attribute__((aligned(P)));
int main(void) {
    char *a = (char *)call(9, 0, 4 * P, 3, 0x22);
    for (int i = 0; i < 4 * P; i++) a[i] = i / P + 'a';
    printf("%ld\n", call(10, (long)a + 1, P, 1, 0));
    printf("%ld\n", call(10, (long)a + P, P, 0, 0));
    printf("%ld\n", call(1, 1, (long)a + P, 3, 0));
    printf("%ld\n", call(10, (long)a + P, P, 1, 0));
    printf("%c%c%c\n", a[P - 1], a[P], a[2 * P]);
    printf("%ld\n", call(11, (long)a + 2 * P, P, 0, 0));
    printf("%ld %ld\n", call(10, (long)a, 3 * P, 3, 0), call(10, (long)a + 3 * P, 5, 3, 0));
    printf("%ld\n", call(10, (long)a + P, 1, 3, 0));
    a[P] = 'z';
    printf("%d\n", call(9, (long)a + 2 * P, P, 1, 0x32) == (long)a + 2 * P);
    printf("%d %c\n", a[2 * P], a[P]);
    printf("%ld\n", call(10, (long)page, 1, 1, 0));
    page[P] = 7;
    printf("%d\n", page[0] + page[P]);
    return 0;
}
