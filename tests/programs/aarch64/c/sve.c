// flags: -march=armv8-a+sve2
#include <arm_sve.h>
#include "sys.h"

static void put(const char *name, long v)
{
    int n = 0;
    while (name[n])
        n++;
    print(name, n);
    print(v < 0 ? " -" : " ", v < 0 ? 2 : 1);
    print_num(v < 0 ? -(unsigned long)v : (unsigned long)v);
}

#define N 103

static int ints[N];
static short shorts[N];
static signed char bytes[N];
static float floats[N];
static double doubles[N];
static unsigned picks[N];

static void fill(void)
{
    unsigned x = 12345;
    for (int i = 0; i < N; i++) {
        x = x * 1103515245 + 12345;
        ints[i] = (int)x >> 8;
        shorts[i] = (short)(x >> 13);
        bytes[i] = (signed char)(x >> 21);
        floats[i] = (float)((int)(x >> 20) - 2048) / 16;
        doubles[i] = (double)((int)(x >> 12) - 524288) / 64;
        picks[i] = (x >> 9) % N;
    }
}

__attribute__((noinline)) static void saxpy(float *y, const float *x, float a, int n)
{
    for (int i = 0; i < n; i++)
        y[i] += a * x[i];
}

__attribute__((noinline)) static long above(const int *v, int n, int least)
{
    long sum = 0;
    for (int i = 0; i < n; i++)
        if (v[i] > least)
            sum += v[i];
    return sum;
}

__attribute__((noinline)) static int dot(const signed char *a, const signed char *b, int n)
{
    int sum = 0;
    for (int i = 0; i < n; i++)
        sum += a[i] * b[i];
    return sum;
}

__attribute__((noinline)) static double gather(const double *v, const unsigned *at, int n)
{
    double sum = 0;
    for (int i = 0; i < n; i++)
        sum += v[at[i]];
    return sum;
}

__attribute__((noinline)) static void scaled(int *out, const short *v, int n, int by)
{
    for (int i = 0; i < n; i++)
        out[i] = v[i] < 0 ? v[i] / by : v[i] * by;
}

__attribute__((noinline)) static unsigned long length(const char *s)
{
    unsigned long n = 0;
    svbool_t all = svptrue_b8();
    for (;;) {
        svsetffr();
        svuint8_t v = svldff1(all, (const unsigned char *)s + n);
        svbool_t seen = svrdffr_z(all);
        svbool_t zero = svcmpeq(seen, v, 0);
        if (svptest_any(all, zero))
            return n + svcntp_b8(all, svbrkb_z(all, zero));
        n += svcntp_b8(all, seen);
    }
}

__attribute__((noinline)) static int smallest(const int *v, int n)
{
    svint32_t least = svdup_s32(0x7fffffff);
    for (int i = 0; i < n; i += svcntw()) {
        svbool_t on = svwhilelt_b32(i, n);
        least = svmin_m(on, least, svld1(on, v + i));
    }
    return svminv(svptrue_b32(), least);
}

__attribute__((noinline)) static int squeezed(int *out, const int *v, int n)
{
    int kept = 0;
    for (int i = 0; i < n; i += svcntw()) {
        svbool_t on = svwhilelt_b32(i, n);
        svint32_t x = svld1(on, v + i);
        svbool_t odd = svcmpne(on, svand_x(on, x, 1), 0);
        svst1(svptrue_b32(), out + kept, svcompact(odd, x));
        kept += svcntp_b32(on, odd);
    }
    return kept;
}

__attribute__((noinline)) static float horner(float x)
{
    static const float c[] = {0.0083333f, 0.0416667f, 0.1666667f, 0.5f, 1, 1};
    svbool_t all = svptrue_b32();
    svfloat32_t v = svdup_f32(x), r = svdup_f32(c[0]);
    for (int i = 1; i < 6; i++)
        r = svmad_x(all, r, v, c[i]);
    return svaddv(all, r) / svcntw();
}

int main(void)
{
    static int work[N + 64];
    static float sums[N];
    static char text[80];
    fill();
    for (int i = 0; i < N; i++)
        sums[i] = i;
    saxpy(sums, floats, 0.5f, N);
    float all = 0;
    for (int i = 0; i < N; i++)
        all += sums[i];
    put("saxpy", (long)(all * 32));
    put("above", above(ints, N, 1000));
    put("dot", dot(bytes, bytes + 3, N - 3));
    put("gather", (long)(gather(doubles, picks, N) * 64));
    scaled(work, shorts, N, 7);
    long mixed = 0;
    for (int i = 0; i < N; i++)
        mixed = mixed * 31 + work[i];
    put("scaled", mixed);
    for (int i = 0; i < 71; i++)
        text[i] = 'a' + i % 26;
    put("length", length(text));
    put("length", length(text + 69));
    put("smallest", smallest(ints, N));
    int kept = squeezed(work, ints, N);
    mixed = 0;
    for (int i = 0; i < kept; i++)
        mixed = mixed * 31 + work[i];
    put("kept", kept);
    put("squeezed", mixed);
    put("horner", (long)(horner(0.75f) * 65536));
    return 0;
}
