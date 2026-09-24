typedef unsigned char uint8_t;
#define N 1024
float fa[N], fb[N], fc[N];
double da[N], db[N];
int ia[N], ib[N];
uint8_t ba[N], bb[N];
short sa[N];
long la[N];
int idx[N];
static __attribute__((noinline)) float dot(void) {
    float s = 0;
    for (int i = 0; i < N; i++)
        s += fa[i] * fb[i];
    return s;
}
static __attribute__((noinline)) int isum(void) {
    int s = 0;
    for (int i = 0; i < N; i++)
        s += ia[i] * ib[i];
    return s;
}
static __attribute__((noinline)) int bsum(void) {
    int s = 0;
    for (int i = 0; i < N; i++)
        s += ba[i];
    return s;
}
static __attribute__((noinline)) void conv(void) {
    for (int i = 0; i < N; i++)
        fc[i] = ia[i] * 0.5f + 1;
}
static __attribute__((noinline)) void toint(void) {
    for (int i = 0; i < N; i++)
        ib[i] = (int)fa[i] & 255;
}
static __attribute__((noinline)) int cond(void) {
    int s = 0;
    for (int i = 0; i < N; i++)
        if (ia[i] > 5)
            s += ib[i];
    return s;
}
static __attribute__((noinline)) int mx(void) {
    int s = ia[0];
    for (int i = 0; i < N; i++)
        s = ia[i] > s ? ia[i] : s;
    return s;
}
static __attribute__((noinline)) void widen(void) {
    for (int i = 0; i < N; i++)
        la[i] = (long)ia[i] * 3 + sa[i];
}
static __attribute__((noinline)) void blend(void) {
    for (int i = 0; i < N; i++)
        bb[i] = (ba[i] * 3 + bb[i]) >> 2;
}
static __attribute__((noinline)) void gather(void) {
    for (int i = 0; i < N; i++)
        ib[i] = ia[idx[i]];
}
static __attribute__((noinline)) void clampf(void) {
    for (int i = 0; i < N; i++)
        fc[i] = fa[i] > 1 ? 1 : fa[i] < 0 ? 0 : fa[i];
}
static __attribute__((noinline)) void deint(void) {
    for (int i = 0; i < N / 2; i++) {
        fa[i] = fb[2 * i] * fb[2 * i] + fb[2 * i + 1] * fb[2 * i + 1];
    }
}
static __attribute__((noinline)) void sqd(void) {
    for (int i = 0; i < N; i++)
        db[i] = __builtin_sqrt(da[i]) / (da[i] + 1);
}
static __attribute__((noinline)) void iota(void) {
    for (int i = 0; i < N; i++) {
        ia[i] = (i * 7) ^ 3;
        ib[i] = i;
        fa[i] = i;
        fb[i] = i * 0.25f;
        da[i] = i;
        ba[i] = i;
        sa[i] = i;
        idx[i] = (i * 17) % N;
    }
}
int printf(const char *, ...);
int main() {
    iota();
    float f = 0;
    int s = 0;
    for (int t = 0; t < 2; t++) {
        f += dot();
        s += isum() + bsum() + cond() + mx();
        conv();
        toint();
        widen();
        blend();
        gather();
        clampf();
        sqd();
        deint();
    }
    printf("%g %d %g %d %ld %d %g %g\n", f, s, fc[5], ib[7], la[9], bb[11], db[3], fa[4]);
    return 0;
}
