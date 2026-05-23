// exit: 0
#include "sys.h"

__attribute__((noinline)) static unsigned long step(int op, unsigned long x)
{
    switch (op) {
    case 0: return x + 7;
    case 1: return x * 3;
    case 2: return x ^ 0x55;
    case 3: return x >> 1;
    case 4: return x - 11;
    case 5: return x << 2;
    case 6: return ~x & 0xffff;
    case 7: return x % 1000;
    case 8: return x + (x >> 3);
    case 9: return x | 0x100;
    case 10: return x * 5 + 1;
    case 11: return x & 0xfff;
    case 12: return x + 1234;
    case 13: return (x >> 2) + 99;
    case 14: return x * 7;
    case 15: return x - (x >> 4);
    default: return x;
    }
}

int main(void)
{
    volatile int n = 80;
    unsigned long x = 1;
    for (int i = 0; i < n; i++) {
        x = step(i % 17, x);
        if (i % 8 == 7)
            print_num(x);
    }
    return 0;
}
