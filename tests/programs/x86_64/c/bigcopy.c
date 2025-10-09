// exit: 0
#include "sys.h"

struct big {
    long v[40];
};

static struct big g = { { 3, 1, 4, 1, 5, 9, 2, 6, 5, 3, 5, 8, 9, 7, 9, 3, 2, 3, 8, 4 } };

__attribute__((noinline)) static long ends(struct big b)
{
    return b.v[0] * 100 + b.v[19] * 10 + b.v[39];
}

int main(void)
{
    struct big copy = g;
    copy.v[39] = 7;
    print_num(ends(copy));
    print_num(ends(g));
    return 0;
}
