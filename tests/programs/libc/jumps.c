#include "libc.h"

typedef long long buffer[64];
int setjmp(buffer) __attribute__((returns_twice));
int _setjmp(buffer) __attribute__((returns_twice));
int __sigsetjmp(buffer, int) __attribute__((returns_twice));
_Noreturn void longjmp(buffer, int);
_Noreturn void _longjmp(buffer, int);
_Noreturn void siglongjmp(buffer, int);
_Noreturn void __longjmp_chk(buffer, int);

buffer outer, inner;
int depth;

__attribute__((noinline)) int climb(int n, volatile double *sum)
{
    char room[64];
    snprintf(room, sizeof room, "%d", n);
    *sum += room[0] - '0';
    if (n == 0)
        longjmp(outer, 42);
    return climb(n - 1, sum) + room[0];
}

__attribute__((noinline)) double keep(double a, double b, double c, double d, long e, long f, long g, long h)
{
    // Values a call must keep, in as many registers as there are.
    volatile double sum = 0;
    int got = _setjmp(outer);
    if (!got)
        climb(9, &sum);
    return a * 1 + b * 2 + c * 3 + d * 4 + e * 5 + f * 6 + g * 7 + h * 8 + got + sum;
}

__attribute__((noinline)) void fail(int code)
{
    depth++;
    if (code < 3)
        _longjmp(inner, code);
    longjmp(outer, code);
}

typedef void handler(int);
handler *signal(int, handler *);
int raise(int);
buffer around;
volatile int seen;
void leave(int which)
{
    seen++;
    siglongjmp(around, which);
}

int main(void)
{
    printf("%g\n", keep(1.5, 2.5, 3.5, 4.5, 5, 6, 7, 8));
    volatile int turns = 0;
    int got = setjmp(outer);
    printf("outer %d\n", got);
    if (got < 5) {
        int n = _setjmp(inner);
        turns++;
        printf("  inner %d turn %d\n", n, turns);
        fail(turns);
    }
    // A value of 0 comes back as 1.
    volatile int again = 0;
    got = setjmp(outer);
    if (!again++)
        longjmp(outer, 0);
    printf("%d %d %d\n", got, again, depth);
    // Leaving a handler this way takes its signal's block off again.
    signal(10, leave);
    int which = __sigsetjmp(around, 1);
    printf("signal %d seen %d\n", which, seen);
    if (seen < 3)
        raise(10);
    if (!__sigsetjmp(around, 0))
        __longjmp_chk(around, 7);
    puts("done");
    return 0;
}
