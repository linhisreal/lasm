#include "libc.h"

static void rest(char *to, const char *format, ...)
{
    va_list args;
    __builtin_va_start(args, format);
    int n = vsnprintf(to, 12, format, args);
    __builtin_va_end(args);
    printf("%d [%s]\n", n, to);
}

int main(void)
{
    static const char *const ints[] = { "[%d]", "[%8d]", "[%-8d]", "[%08d]", "[%+d]", "[% d]",
        "[%.5d]", "[%10.4d]", "[%u]", "[%x]", "[%#X]", "[%#o]", "[%hhd]", "[%hu]" };
    static const int values[] = { 0, 1, -1, 42, -12345, 2147483647, -2147483647 - 1 };
    for (int i = 0; i < 14; i++) {
        for (int j = 0; j < 7; j++)
            printf(ints[i], values[j]);
        putchar('\n');
    }
    static const char *const floats[] = { "[%f]", "[%.0f]", "[%12.3f]", "[%-12.1f]", "[%+012.2f]",
        "[%e]", "[%.12e]", "[%g]", "[%.3g]", "[%#.9g]", "[%.17g]", "[%a]", "[%.2A]", "[%G]" };
    static const double doubles[] = { 0, -0.0, 1, 0.1, 2.5, 3.5, -1.0 / 3, 1e10, 123456789.125, 1e-5,
        6.02214076e23, 5e-324, 1.7976931348623157e308, __builtin_inf(), -__builtin_inf(), 0.0001,
        999999.5, 9.995 };
    for (int i = 0; i < 14; i++) {
        for (int j = 0; j < 18; j++)
            printf(floats[i], doubles[j]);
        putchar('\n');
    }
    printf("%lld %llu %llx %zu %ld %p\n", -9223372036854775807LL - 1, 18446744073709551615ULL,
        0x123456789ABCDEFULL, (size_t)77, 88L, (void *)0x1234);
    printf("%s|%10s|%-10s|%.2s|%c|%%|%*d|%-*d|%.*f\n", "abc", "abc", "abc", "abc", 'x', 5, 7, 5, 7, 2,
        3.14159);
    // Enough arguments that some are on the stack.
    printf("%d %f %d %f %d %f %d %f %d %f %d %f %d %f %d %f %d %f %d %f\n", 1, 1.5, 2, 2.5, 3, 3.5, 4,
        4.5, 5, 5.5, 6, 6.5, 7, 7.5, 8, 8.5, 9, 9.5, 10, 10.5);
    char to[64];
    rest(to, "%s and %d", "some", 1234567);
    rest(to, "%d", 5);
    printf("%d\n", snprintf(0, 0, "%s", "counted"));
    int n;
    printf("1234%n", &n);
    printf(" %d\n", n);
    puts("a line longer than the buffer that printf collects its output in, so that it goes out on "
         "its own: ....................................................................................."
         ".........................................................................................");
    return 0;
}
