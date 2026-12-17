// exit: 0
#include "sys.h"

static int pick(int x)
{
    switch (x) {
    case 0: return 11;
    case 1: return 23;
    case 2: return 37;
    case 3: return 41;
    case 4: return 59;
    case 5: return 67;
    case 6: return 73;
    default: return -1;
    }
}

int main(void)
{
    volatile int n = 8;
    long total = 0;
    for (int i = 0; i < n; i++) {
        total += pick(i);
        print_num(total);
    }
    return 0;
}
