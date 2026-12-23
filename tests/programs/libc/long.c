#include "libc.h"

typedef long double big;
#define ONE(name) big name(big);
#define TWO(name) big name(big, big);
#define EACH(X) \
    X(expl) X(expm1l) X(exp2l) X(logl) X(log2l) X(log10l) X(log1pl) X(sinl) X(cosl) X(tanl) X(asinl) X(acosl) \
    X(atanl) X(sinhl) X(coshl) X(tanhl) X(asinhl) X(acoshl) X(atanhl) X(cbrtl) X(erfl) X(erfcl) X(tgammal) \
    X(lgammal) X(sqrtl) X(j0l) X(j1l) X(y0l) X(y1l) X(rintl) X(nearbyintl) X(roundl) X(roundevenl) X(logbl)
#define PAIRS(X) \
    X(atan2l) X(powl) X(hypotl) X(fmodl) X(remainderl) X(fdiml) X(fminl) X(fmaxl) X(copysignl)
EACH(ONE)
PAIRS(TWO)
big jnl(int, big);
big ynl(int, big);
big fmal(big, big, big);
big frexpl(big, int *);
big modfl(big, big *);
big ldexpl(big, int);
big scalblnl(big, long);
big remquol(big, big, int *);
void sincosl(big, big *, big *);
big nextafterl(big, big);
double nexttoward(double, big);
float nexttowardf(float, big);
int ilogbl(big);
long lroundl(big);
long lrintl(big);
extern int signgam;

#define NAME(name) { #name, name },
static const struct {
    const char *name;
    big (*f)(big);
} one[] = { EACH(NAME) };
static const struct {
    const char *name;
    big (*f)(big, big);
} two[] = { PAIRS(NAME) };

static void put(big x)
{
    if (x != x)
        printf(" nan");
    else
        printf(" %.13Lg", x);
}

int main(void)
{
    static const big in[] = { 0.0L, -0.0L, 0.375L, -0.75L, 1, 1.0625L, -2.5L, 7.25L, 20.5L, 0x1p-70L, 1.0L / 0.0L };
    enum { N = sizeof in / sizeof *in };
    for (int i = 0; i < sizeof one / sizeof *one; i++) {
        printf("%s", one[i].name);
        for (int k = 0; k < N; k++)
            put(one[i].f(in[k]));
        printf("\n");
    }
    for (int i = 0; i < sizeof two / sizeof *two; i++) {
        printf("%s", two[i].name);
        for (int k = 0; k < N; k++)
            put(two[i].f(in[k], in[(k * 3 + 5) % N]));
        printf("\n");
    }
    // gcc works out calls on constants by itself.
    volatile big x = 41.5L, y = 3, z = 7.25L, unit = 1;
    int e, q;
    big more, s, c;
    lgammal(-unit / 2);
    printf("signgam %d\n", signgam);
    put(frexpl(-x, &e));
    put(modfl(-x, &more));
    put(more);
    printf(" %d %d", e, ilogbl(y / 8));
    put(ldexpl(y / 2, -900));
    put(scalblnl(y / 2, 100));
    put(remquol(x, y, &q));
    printf(" %d\n", q);
    sincosl(100000 * unit, &s, &c);
    put(s);
    put(c);
    put(sinl(ldexpl(unit, 1000)));
    put(jnl(3, z));
    put(jnl(20, z));
    put(ynl(4, z));
    put(ynl(-3, 60.5L));
    printf(" %d %d\n", nextafterl(unit, 2) > 1, nextafterl(nextafterl(unit, 2), 0) == 1);
    printf("%a %a\n", nexttoward(unit, 2), nexttowardf(unit, 0.5L));
    // One rounding: the product alone would lose the part that is left.
    printf("%d %ld %ld\n", fmal(unit + 0x1p-40L, unit - 0x1p-40L, -1) == -0x1p-80L, lroundl(-y / 2), lrintl(y / 2));
    return 0;
}
