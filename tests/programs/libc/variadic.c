#include "libc.h"

// Functions of the program's own that take any number of arguments.
typedef __builtin_va_list list;
#define NOINLINE __attribute__((noinline))

NOINLINE double sum(int n, ...)
{
    list args;
    double total = 0;
    __builtin_va_start(args, n);
    for (int i = 0; i < n; i++)
        total += __builtin_va_arg(args, double);
    __builtin_va_end(args);
    return total;
}

NOINLINE double mixed(const char *kinds, list args)
{
    double total = 0;
    for (int place = 1; *kinds; kinds++, place *= 3)
        total += place * (*kinds == 'd' ? __builtin_va_arg(args, double) : *kinds == 'l' ? __builtin_va_arg(args, long long) : __builtin_va_arg(args, int));
    return total;
}

NOINLINE double told(const char *kinds, ...)
{
    list args, again;
    __builtin_va_start(args, kinds);
    __builtin_va_copy(again, args);
    double total = mixed(kinds, args) - 2 * mixed(kinds, again);
    __builtin_va_end(again);
    __builtin_va_end(args);
    return total;
}

int main(void)
{
    printf("%.3f\n", sum(3, 1.5, 2.25, -4.125));
    printf("%.3f\n", sum(12, 1., 2., 3., 4., 5., 6., 7., 8., 9., 10., 11., 12.5));
    printf("%.3f\n", told("idld", 1, 2.5, 3LL, 4.5));
    printf("%.3f\n", told("ddididlldidd", 1.5, 2.5, 3, 4.5, 5, 6.5, 7LL, 8LL, 9.5, 10, 11.5, 12.25));
    return 0;
}
