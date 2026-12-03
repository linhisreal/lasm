typedef unsigned char uint8_t;
typedef signed char int8_t;
#define N 1000
#define LOOP static __attribute__((noinline))
int printf(const char *, ...);
uint8_t rgb[3 * N], pixels[4 * N], ba[N], bb[N], bc[N];
int8_t sa[N], sb[N];
short ha[N], hb[N], hc[N], pairs[2 * N];
unsigned ua[N];
float fa[N], fb[N];
double da[N];

LOOP void saturate(void) {
    for (int i = 0; i < N; i++) {
        int t = ba[i] + bb[i];
        bc[i] = t > 255 ? 255 : t;
    }
}
LOOP void average(void) {
    for (int i = 0; i < N; i++)
        bc[i] = (bc[i] + bb[i] + 1) >> 1;
}
LOOP unsigned difference(void) {
    unsigned s = 0;
    for (int i = 0; i < N; i++) {
        int t = ba[i] - bb[i];
        s += t < 0 ? -t : t;
    }
    return s;
}
LOOP int dot(void) {
    int s = 0;
    for (int i = 0; i < N; i++)
        s += sa[i] * sb[i];
    return s;
}
LOOP void gray(void) {
    for (int i = 0; i < N; i++)
        bc[i] = (rgb[3 * i] * 77 + rgb[3 * i + 1] * 150 + rgb[3 * i + 2] * 29) >> 8;
}
LOOP void expand(void) {
    for (int i = 0; i < N; i++) {
        pixels[4 * i] = rgb[3 * i + 2];
        pixels[4 * i + 1] = rgb[3 * i + 1];
        pixels[4 * i + 2] = rgb[3 * i];
        pixels[4 * i + 3] = 255;
    }
}
LOOP void fixed(void) {
    for (int i = 0; i < N; i++) {
        int t = (ha[i] * hb[i]) >> 15;
        hc[i] = t > 32767 ? 32767 : t;
    }
}
LOOP void swap(void) {
    for (int i = 0; i < N; i++) {
        short t = pairs[2 * i];
        pairs[2 * i] = pairs[2 * i + 1];
        pairs[2 * i + 1] = t;
    }
}
LOOP void widen(void) {
    for (int i = 0; i < N; i++)
        ua[i] = ba[i] * 3u + (unsigned short)ha[i];
}
LOOP void round_down(void) {
    for (int i = 0; i < N; i++)
        fb[i] = __builtin_floorf(fa[i]) + __builtin_fabsf(fa[i]);
}
LOOP void doubles(void) {
    for (int i = 0; i < N; i++)
        da[i] = fa[i] * 2.0 - 1.0;
}
LOOP int most(void) {
    int s = -128;
    for (int i = 0; i < N; i++)
        if (sa[i] > s)
            s = sa[i];
    return s;
}
LOOP void backwards(void) {
    for (int i = 0; i < N; i++)
        bb[i] = ba[N - 1 - i];
}
LOOP unsigned hash(const void *p, unsigned long n) {
    const uint8_t *b = p;
    unsigned h = 2166136261u;
    for (unsigned long i = 0; i < n; i++)
        h = (h ^ b[i]) * 16777619u;
    return h;
}

int main(void) {
    for (int i = 0; i < 3 * N; i++)
        rgb[i] = i * 37 + (i >> 5);
    for (int i = 0; i < N; i++) {
        ba[i] = i * 53 + (i >> 3);
        bb[i] = i * 91 + 7;
        sa[i] = i * 13;
        sb[i] = i * 29 - 3;
        ha[i] = i * 321 - 32768;
        hb[i] = i * 177;
        fa[i] = (i - 500) * 0.375f;
        pairs[2 * i] = i;
        pairs[2 * i + 1] = -i;
    }
    ha[5] = hb[5] = -32768;
    saturate();
    printf("saturate %08x\n", hash(bc, sizeof bc));
    average();
    printf("average %08x\n", hash(bc, sizeof bc));
    printf("difference %u\n", difference());
    printf("dot %d\n", dot());
    gray();
    printf("gray %08x\n", hash(bc, sizeof bc));
    expand();
    printf("expand %08x\n", hash(pixels, sizeof pixels));
    fixed();
    printf("fixed %08x\n", hash(hc, sizeof hc));
    swap();
    printf("swap %08x\n", hash(pairs, sizeof pairs));
    widen();
    printf("widen %08x\n", hash(ua, sizeof ua));
    round_down();
    printf("floor %08x\n", hash(fb, sizeof fb));
    doubles();
    printf("doubles %08x\n", hash(da, sizeof da));
    printf("most %d\n", most());
    backwards();
    printf("backwards %08x\n", hash(bb, sizeof bb));
    return 0;
}
