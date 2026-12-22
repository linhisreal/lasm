// exit: 0
#include "sys.h"

extern int bias;
int bias = 3;
int (*hook)(int);

#define C(n, k) case n: return x * k + bias;
#define F(n, k) C(n, k) C(n + 1, k + 7) C(n + 2, k + 1) C(n + 3, k + 9)
#define W(n, k) \
    case n: \
        x = x * k ^ 0x1234567; x += x << 5; x ^= x >> 7; x += bias; x *= 0x10001; \
        x ^= x >> 11; x += x << 3; x ^= k; x *= 0x9e3779b1; x ^= x >> 15; return x;
#define V(n, k) W(n, k) W(n + 1, k + 7) W(n + 2, k + 1) W(n + 3, k + 9)

__attribute__((noinline)) int small(int n, int x)
{
    switch (n) { F(0, 3) F(4, 5) }
    return -1;
}

__attribute__((noinline)) unsigned medium(int n, unsigned x)
{
    switch (n) { V(0, 3) V(4, 5) V(8, 11) V(12, 21) }
    return n;
}

__attribute__((noinline)) unsigned gaps(int n, unsigned x)
{
    switch (n) {
    case -7: x += 3;
    case -5: x *= 5;
    case -4: hook = 0;
    case -2: x ^= n; break;
    case 0: return medium(3, x);
    case 1: x -= bias;
    case 3: x = ~x;
    }
    return x;
}

#define T(n) W(n, 3) W(n + 1, 5) W(n + 2, 7) W(n + 3, 9) W(n + 4, 11) W(n + 5, 13)
#define U(n) T(n) T(n + 6) T(n + 12) T(n + 18) T(n + 24) T(n + 30)

__attribute__((noinline)) unsigned large(int n, unsigned x)
{
    switch (n) { U(100) U(136) U(172) U(208) }
    return 1;
}

static int twice(int x) { return 2 * x + bias; }

int main(void)
{
    unsigned h = 17;
    hook = twice;
    for (int n = -9; n < 260; n++) {
        h = h * 31 + small(n, h);
        h = h * 31 + medium(n, h);
        h = h * 31 + large(n, h);
        h += hook ? hook(n) : 5;
        h = h * 31 + gaps(n, h);
        if (n % 16 == 0)
            print_num(h);
    }
    print_num(h);
    return 0;
}
