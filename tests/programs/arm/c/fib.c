// exit: 0
#include "sys.h"

static long fib(long n)
{
    return n < 2 ? n : fib(n - 1) + fib(n - 2);
}

int main(void)
{
    print_num(fib(20));
    return 0;
}
