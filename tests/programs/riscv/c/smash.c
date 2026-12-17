// exit: 134
// flags: -fstack-protector-strong
#include "sys.h"

__attribute__((noinline)) static void fill(volatile char *p, int n)
{
    for (int i = 0; i < n; i++)
        p[i] = 'x';
}

__attribute__((noinline)) static int victim(int n)
{
    char buf[8];
    fill(buf, n);
    return buf[0];
}

int main(void)
{
    print("before\n", 7);
    victim(32);
    print("after\n", 6);
    return 0;
}
