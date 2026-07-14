// vector: yes
// flags: -ffp-contract=off
#include "sys.h"

typedef unsigned char u8;
typedef unsigned short u16;
typedef unsigned int u32;
typedef unsigned long long u64;
typedef long long i64;

#define N 203

static u8 b1[N], b2[N], b3[N];
static short h1[N], h2[N], h3[N];
static int w1[N], w2[N], w3[N * 3];
static u64 d1[N], d2[N];
static float f1[N], f2[N], f3[N];
static double g1[N], g2[N];

static u32 seed = 12345;

static u32 next(void) {
    seed ^= seed << 13;
    seed ^= seed >> 17;
    seed ^= seed << 5;
    return seed;
}

static void hex(const char *name, u32 v) {
    char line[32];
    int n = 0;
    while (name[n]) {
        line[n] = name[n];
        n++;
    }
    line[n++] = ' ';
    for (int i = 28; i >= 0; i -= 4)
        line[n++] = "0123456789abcdef"[v >> i & 15];
    line[n++] = '\n';
    print(line, n);
}

static u32 hash(const void *p, int n) {
    const u8 *b = p;
    u32 h = 2166136261u;
    for (int i = 0; i < n; i++)
        h = (h ^ b[i]) * 16777619u;
    return h;
}

#define NOINLINE __attribute__((noinline))

NOINLINE static void fill(void) {
    for (int i = 0; i < N; i++) {
        b1[i] = next();
        b2[i] = next();
        h1[i] = next();
        h2[i] = next();
        w1[i] = next();
        w2[i] = next();
        d1[i] = (u64)next() << 32 | next();
        d2[i] = (u64)next() << 32 | next();
        f1[i] = (int)next() / 65536.0f;
        f2[i] = (int)next() / 1048576.0f;
        g1[i] = (int)next() / 1024.0;
        g2[i] = (int)next() / 3.0;
    }
}

NOINLINE static void bytes(int n) {
    for (int i = 0; i < n; i++) {
        int s = b1[i] + b2[i];
        b3[i] = s > 255 ? 255 : s;
    }
}

NOINLINE static void average(int n) {
    for (int i = 0; i < n; i++)
        b3[i] = (b1[i] + b2[i] + 1) >> 1;
}

NOINLINE static void halves(int n) {
    for (int i = 0; i < n; i++)
        h3[i] = (h1[i] * h2[i]) >> 15;
}

NOINLINE static int dot(int n) {
    int s = 0;
    for (int i = 0; i < n; i++)
        s += h1[i] * h2[i];
    return s;
}

NOINLINE static i64 wide(int n) {
    i64 s = 0;
    for (int i = 0; i < n; i++)
        s += (i64)w1[i] * w2[i];
    return s;
}

NOINLINE static void choose(int n) {
    for (int i = 0; i < n; i++)
        if (w1[i] > w2[i])
            w3[i] = w1[i] - w2[i];
        else if (w2[i] & 1)
            w3[i] = w2[i] / 7;
}

NOINLINE static void divide(int n) {
    for (int i = 0; i < n; i++)
        w3[i] = w1[i] / (w2[i] | 1) + w1[i] % (h1[i] | 1);
}

NOINLINE static void spread(int n) {
    for (int i = 0; i < n; i++) {
        w3[3 * i] = w1[i];
        w3[3 * i + 1] = w2[i];
        w3[3 * i + 2] = w1[i] ^ w2[i];
    }
}

NOINLINE static u32 collect(int n) {
    u32 a = 0, b = 0, c = 0;
    for (int i = 0; i < n; i++) {
        a += w3[3 * i];
        b ^= w3[3 * i + 1];
        c += w3[3 * i + 2] >> 3;
    }
    return a ^ b ^ c;
}

NOINLINE static u32 lookup(int n) {
    u32 s = 0;
    for (int i = 0; i < n; i++)
        s += w1[b1[i] % N];
    return s;
}

NOINLINE static void longs(int n) {
    for (int i = 0; i < n; i++)
        d2[i] = (d1[i] << (i & 63)) + (d2[i] >> 7) * 5;
}

NOINLINE static int largest(int n) {
    int m = -2147483647;
    for (int i = 0; i < n; i++)
        m = w1[i] > m ? w1[i] : m;
    return m;
}

NOINLINE static void backwards(int n) {
    for (int i = 0; i < n; i++)
        w3[i] = w1[n - 1 - i];
}

NOINLINE static int length(const char *s) {
    int n = 0;
    while (s[n])
        n++;
    return n;
}

NOINLINE static void floats(int n, float k) {
    for (int i = 0; i < n; i++)
        f3[i] = f1[i] * k + f2[i] / (f1[i] + 3.0f);
}

NOINLINE static void roots(int n) {
    for (int i = 0; i < n; i++)
        f3[i] = f1[i] < 0 ? -f1[i] : __builtin_sqrtf(f1[i]);
}

NOINLINE static double ordered(int n) {
    double s = 0;
    for (int i = 0; i < n; i++)
        s += g1[i] * g2[i];
    return s;
}

NOINLINE static void convert(int n) {
    for (int i = 0; i < n; i++) {
        w3[i] = (int)f1[i];
        g2[i] = f2[i] + w1[i];
        h3[i] = (short)(int)f2[i];
    }
}

int main(void) {
    fill();
    bytes(N);
    hex("bytes", hash(b3, sizeof b3));
    average(N - 5);
    hex("average", hash(b3, sizeof b3));
    halves(N);
    hex("halves", hash(h3, sizeof h3));
    hex("dot", dot(N));
    i64 s = wide(N);
    hex("wide", (u32)(s >> 32) ^ (u32)s);
    choose(N);
    hex("choose", hash(w3, sizeof w3));
    divide(N);
    hex("divide", hash(w3, sizeof w3));
    spread(N);
    hex("spread", hash(w3, sizeof w3));
    hex("collect", collect(N));
    hex("lookup", lookup(N));
    longs(N);
    hex("longs", hash(d2, sizeof d2));
    hex("largest", largest(N));
    backwards(N);
    hex("backwards", hash(w3, sizeof w3));
    hex("length", length("a string of forty-three characters, or so it is"));
    floats(N, 1.25f);
    hex("floats", hash(f3, sizeof f3));
    roots(N);
    hex("roots", hash(f3, sizeof f3));
    double o = ordered(N);
    hex("ordered", hash(&o, sizeof o));
    convert(N);
    hex("convert", hash(w3, sizeof w3) ^ hash(g2, sizeof g2) ^ hash(h3, sizeof h3));
    return 0;
}
