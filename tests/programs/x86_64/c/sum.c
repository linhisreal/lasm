// exit: 4
#include "sys.h"

static long long values[] = { 5, -7, 1LL << 40, 123456789, -1 };

int main(void)
{
    long long total = 0;
    unsigned count = sizeof values / sizeof values[0];
    for (unsigned i = 0; i < count; i++)
        total += values[i];
    print_num((unsigned long)total);
    unsigned big = 0;
    for (unsigned i = 0; i < count; i++)
        if ((unsigned long long)values[i] > 1000u)
            big++;
    return big;
}
