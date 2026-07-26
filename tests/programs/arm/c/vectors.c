// exit: 0
// flags: -ffp-contract=off
#include "sys.h"

#define N 203

static int a[N], b[N], c[N];
static short s[N], t[N];
static unsigned char u[N], w[N];
static long long l[N];
static float f[N], g[N];
static double d[N];

static unsigned long long hash(const void *p, unsigned long long n)
{
    const unsigned char *q = p;
    unsigned long long h = 1469598103934665603UL;
    for (unsigned long long i = 0; i < n; i++)
        h = (h ^ q[i]) * 1099511628211UL;
    return h;
}

__attribute__((noinline)) static void fill(int seed)
{
    unsigned x = seed;
    for (int i = 0; i < N; i++) {
        x = x * 1103515245u + 12345u;
        a[i] = (int)(x >> 8) - (1 << 22);
        b[i] = (int)(x % 1000) - 500;
        s[i] = (short)(x >> 3);
        t[i] = (short)(x >> 11);
        u[i] = (unsigned char)(x >> 5);
        w[i] = (unsigned char)(x >> 17);
        l[i] = (long long)x * 7919 - (1LL << 40);
        f[i] = (float)(int)(x % 2001 - 1000) / 8.0f;
        g[i] = (float)(int)(x % 777) * 0.25f;
        d[i] = (double)(int)(x % 4097) / 16.0;
    }
}

__attribute__((noinline)) static void arith(void)
{
    for (int i = 0; i < N; i++)
        c[i] = a[i] + b[i] * 3 - (a[i] >> 2);
    for (int i = 0; i < N; i++)
        s[i] = (short)(s[i] * t[i] + 5);
    for (int i = 0; i < N; i++)
        u[i] = (unsigned char)(u[i] + w[i]);
    for (int i = 0; i < N; i++)
        l[i] = l[i] * 3 + (l[i] >> 5);
    for (int i = 0; i < N; i++)
        f[i] = f[i] * g[i] + 1.5f;
    for (int i = 0; i < N; i++)
        d[i] = d[i] * 0.5 - d[i] / 4.0;
}

__attribute__((noinline)) static void logic(void)
{
    for (int i = 0; i < N; i++)
        c[i] = (a[i] & 0xff0f) | (b[i] ^ 0x55);
    for (int i = 0; i < N; i++)
        a[i] = a[i] > b[i] ? a[i] : b[i];
    for (int i = 0; i < N; i++)
        b[i] = b[i] < 0 ? -b[i] : b[i];
    for (int i = 0; i < N; i++)
        u[i] = u[i] > w[i] ? u[i] - w[i] : w[i] - u[i];
    for (int i = 0; i < N; i++)
        t[i] = (short)(t[i] == s[i] ? 1 : t[i] << 1);
    for (int i = 0; i < N; i++)
        f[i] = f[i] < g[i] ? g[i] : f[i];
}

__attribute__((noinline)) static void widen(void)
{
    for (int i = 0; i < N; i++)
        c[i] = s[i] * t[i];
    for (int i = 0; i < N; i++)
        s[i] = (short)(u[i] + w[i]);
    for (int i = 0; i < N; i++)
        l[i] = (long long)a[i] * b[i];
    for (int i = 0; i < N; i++)
        d[i] = f[i];
    for (int i = 0; i < N; i++)
        a[i] = (int)g[i];
    for (int i = 0; i < N; i++)
        g[i] = (float)b[i];
    for (int i = 0; i < N; i++)
        u[i] = (unsigned char)(c[i] >> 4);
}

__attribute__((noinline)) static void reduce(void)
{
    long long sum = 0;
    int max = -2147483647, min = 2147483647;
    unsigned bytes = 0;
    unsigned char top = 0;
    float fs = 0;
    for (int i = 0; i < N; i++) {
        sum += a[i];
        max = a[i] > max ? a[i] : max;
        min = b[i] < min ? b[i] : min;
    }
    for (int i = 0; i < N; i++) {
        bytes += u[i];
        top = u[i] > top ? u[i] : top;
    }
    for (int i = 0; i < N; i++)
        fs += f[i] * g[i];
    int count = 0;
    for (int i = 0; i < N; i++)
        count += a[i] == c[i];
    print_num(sum);
    print_num(max);
    print_num(min);
    print_num(bytes);
    print_num(top);
    union { float x; unsigned v; } bits = { fs };
    print_num(bits.v);
    print_num(count);
}

__attribute__((noinline)) static void shuffle(void)
{
    for (int i = 0; i < N / 2; i++) {
        int x = a[i];
        a[i] = a[N - 1 - i];
        a[N - 1 - i] = x;
    }
    for (int i = 0; i < N / 2; i++) {
        unsigned char x = u[i];
        u[i] = u[N - 1 - i];
        u[N - 1 - i] = x;
    }
    for (int i = 0; i < N / 2; i++) {
        c[i] = a[2 * i] + a[2 * i + 1];
        t[i] = (short)(s[2 * i] - s[2 * i + 1]);
    }
}

static void report(void)
{
    print_num(hash(a, sizeof a));
    print_num(hash(b, sizeof b));
    print_num(hash(c, sizeof c));
    print_num(hash(s, sizeof s));
    print_num(hash(t, sizeof t));
    print_num(hash(u, sizeof u));
    print_num(hash(w, sizeof w));
    print_num(hash(l, sizeof l));
    print_num(hash(f, sizeof f));
    print_num(hash(g, sizeof g));
    print_num(hash(d, sizeof d));
}

int main(void)
{
    fill(7);
    arith();
    report();
    logic();
    report();
    widen();
    report();
    reduce();
    shuffle();
    report();
    return 0;
}
