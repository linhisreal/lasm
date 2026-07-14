#include "sys.h"

#define OUT static __attribute__((noinline))
typedef long double L;

OUT void hex(L x)
{
    union { L l; unsigned char b[16]; } u;
    char t[21];
    u.l = x;
    for (int i = 0; i < 10; i++) {
        t[2 * i] = "0123456789abcdef"[u.b[9 - i] >> 4];
        t[2 * i + 1] = "0123456789abcdef"[u.b[9 - i] & 15];
    }
    t[20] = '\n';
    print(t, 21);
}

OUT L poly(L x, const L *c, int n)
{
    L r = 0;
    for (int i = n - 1; i >= 0; i--)
        r = r * x + c[i];
    return r;
}

OUT L root(L x)
{
    L r = x;
    for (int i = 0; i < 40; i++)
        r = (r + x / r) / 2;
    return r;
}

OUT L sum(int n, ...)
{
    __builtin_va_list a;
    L s = 0;
    __builtin_va_start(a, n);
    while (n--)
        s += __builtin_va_arg(a, L);
    __builtin_va_end(a);
    return s;
}

OUT L pick(L a, L b) { return a < b ? a : b; }
OUT int order(L a, L b) { return a < b ? -1 : a > b ? 1 : a == b ? 0 : 2; }
OUT long whole(L a) { return (long)a; }
OUT unsigned long uwhole(L a) { return (unsigned long)a; }
OUT L fromu(unsigned long a) { return a; }
OUT double narrow(L a) { return a; }

int main(void)
{
    static const L c[5] = {1.0L, -0.5L, 0.3333333333333333333L, -0.25L, 0.2L};
    L f = 1;
    hex(poly(0.7L, c, 5));
    hex(root(2.0L));
    hex(sum(4, 1.1L, 2.2L, -3.3L, 1e4000L));
    hex(pick(1.5L, -2.5L));
    hex(order(1.0L, 2.0L) * 100 + order(2.0L, 1.0L) * 10 + order(3.0L, 3.0L));
    hex(order(__builtin_nanl(""), 1));
    hex(whole(-12345678901.75L));
    hex(uwhole(1.5e19L));
    hex(fromu(0xfffffffffffffff5ul));
    hex(narrow(1.0L / 3));
    hex(__builtin_fabsl(root(root(3)) - 7.25L));
    for (int i = 1; i < 200; i++)
        f *= i;
    hex(f);
    return 0;
}
