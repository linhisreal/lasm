#!/bin/sh
# Regenerates the clang and GCC output next to each .c file, and each .out from a run under
# qemu-arm. Needs clang with the ARM target, ld.lld, arm-linux-gnueabihf-gcc and qemu-arm. The native build gets its own
# division and memory helpers, so lasm's prelude is checked against separate code.
set -e
cd "$(dirname "$0")"
native=$(mktemp -d)
trap 'rm -rf "$native"' EXIT
target="--target=armv7a-linux-gnueabihf -mcpu=cortex-a15 -marm"
cat > "$native/helpers.s" <<'S'
    .syntax unified
    .arm
    .global __aeabi_uldivmod, __aeabi_ldivmod
__aeabi_uldivmod:
    push {r11, lr}
    sub sp, sp, #16
    add r12, sp, #8
    str r12, [sp]
    bl ref_udivmod
    ldr r2, [sp, #8]
    ldr r3, [sp, #12]
    add sp, sp, #16
    pop {r11, pc}
__aeabi_ldivmod:
    push {r11, lr}
    sub sp, sp, #16
    add r12, sp, #8
    str r12, [sp]
    bl ref_sdivmod
    ldr r2, [sp, #8]
    ldr r3, [sp, #12]
    add sp, sp, #16
    pop {r11, pc}
S
half() {
    arm-linux-gnueabihf-gcc -S -ffreestanding -fno-builtin -fno-stack-protector \
        -fomit-frame-pointer -ffp-contract=off -mfp16-format=ieee $2 -o "halves-$1.s" halves.c
}
half gcc-O0 "-O0 -march=armv8.2-a+fp16+simd -marm"
half gcc-O2 "-O2 -march=armv8.2-a+fp16+simd -marm"
half gcc-O3 "-O3 -march=armv8.2-a+fp16+simd -marm"
half gcc-thumb-Os "-Os -march=armv8.2-a+fp16+simd -mthumb"
half gcc-v7-O2 "-O2 -march=armv7-a -mfpu=neon-fp16 -marm"
half gcc-helpers-O2 "-O2 -march=armv7-a -mfpu=neon -marm"
arm-linux-gnueabihf-gcc -O1 -static -ffreestanding -fno-builtin -fomit-frame-pointer \
    -march=armv8.2-a+fp16+simd -marm -ffp-contract=off \
    -o "$native/halves" halves.c
qemu-arm -cpu max "$native/halves" > halves.out
for src in *.c; do
    name=${src%.c}
    [ "$name" = halves ] && continue
    exit_line=$(head -n 1 "$src" | sed -n 's|^// exit: |# exit: |p')
    flags=$(sed -n 's|^// flags: ||p' "$src")
    emit() {
        clang $target -S -ffreestanding -fno-builtin $flags -o "$1.tmp" "$src" $2
        { [ -n "$exit_line" ] && echo "$exit_line"; cat "$1.tmp"; } > "$1"
        rm "$1.tmp"
    }
    for opt in O0 O1 O2 O3 Os; do
        emit "$name-$opt.s" "-$opt"
    done
    for opt in O0 O2 Os; do
        emit "$name-thumb-$opt.s" "-$opt -mthumb -fomit-frame-pointer"
    done
    if [ "$name" = floats ]; then
        for opt in O1 Os; do
            emit "$name-soft-$opt.s" "-$opt -mfloat-abi=soft"
        done
    fi
    gcc_emit() {
        arm-linux-gnueabihf-gcc -S -ffreestanding -fno-builtin -fno-stack-protector \
            -fomit-frame-pointer $flags $2 -o "$1.tmp" "$src"
        { [ -n "$exit_line" ] && echo "$exit_line"; cat "$1.tmp"; } > "$1"
        rm "$1.tmp"
    }
    v7="-march=armv7-a+neon -mfpu=neon-vfpv4"
    gcc_emit "$name-gcc-O2.s" "-O2 $v7 -marm"
    gcc_emit "$name-gcc-thumb-Os.s" "-Os $v7 -mthumb"
    case $name in
    jumps | switch | tables)
        gcc_emit "$name-gcc-pic-O2.s" "-O2 $v7 -mthumb -fPIC"
        gcc_emit "$name-gcc-v4-O1.s" "-O1 -march=armv4t -marm -mfloat-abi=soft"
        gcc_emit "$name-gcc-thumb1-O2.s" "-O2 -march=armv6s-m -mthumb -mfloat-abi=soft"
        ;;
    esac
    clang $target -O1 -ffreestanding -nostdlib -static -fuse-ld=lld -fno-builtin $flags \
        -o "$native/$name" -Wl,-e,start "$native/helpers.s" -x c - <<C
#include "$PWD/$src"
typedef unsigned long long u64;
u64 ref_udivmod(u64 n, u64 d, u64 *rem)
{
    u64 q = 0, r = 0;
    for (int i = 63; i >= 0; i--) {
        r = r << 1 | (n >> i & 1);
        if (r >= d) {
            r -= d;
            q |= 1ULL << i;
        }
    }
    *rem = r;
    return q;
}
long long ref_sdivmod(long long n, long long d, long long *rem)
{
    u64 r, q = ref_udivmod(n < 0 ? -(u64)n : n, d < 0 ? -(u64)d : d, &r);
    *rem = n < 0 ? -(long long)r : (long long)r;
    return (n < 0) != (d < 0) ? -(long long)q : (long long)q;
}
static void ref_copy(volatile char *d, const volatile char *s, unsigned n)
{
    while (n--)
        *d++ = *s++;
}
static void ref_fill(volatile char *d, int c, unsigned n)
{
    while (n--)
        *d++ = (char)c;
}
void __aeabi_memcpy(void *d, const void *s, unsigned n) { ref_copy(d, s, n); }
void __aeabi_memcpy4(void *d, const void *s, unsigned n) { ref_copy(d, s, n); }
void __aeabi_memcpy8(void *d, const void *s, unsigned n) { ref_copy(d, s, n); }
void __aeabi_memset(void *d, unsigned n, int c) { ref_fill(d, c, n); }
void __aeabi_memclr(void *d, unsigned n) { ref_fill(d, 0, n); }
void __aeabi_memclr4(void *d, unsigned n) { ref_fill(d, 0, n); }
void __aeabi_memclr8(void *d, unsigned n) { ref_fill(d, 0, n); }
void *memcpy(void *d, const void *s, unsigned n) { ref_copy(d, s, n); return d; }
void *memset(void *d, int c, unsigned n) { ref_fill(d, c, n); return d; }
#define BASE __attribute__((pcs("aapcs")))
BASE double __aeabi_ul2d(u64 x) { return (unsigned)(x >> 32) * 4294967296.0 + (unsigned)x; }
BASE double __aeabi_l2d(long long x) { return (int)(x >> 32) * 4294967296.0 + (unsigned)x; }
BASE float __aeabi_ul2f(u64 x)
{
    if (x >> 53)
        x = x >> 11 << 11 | (u64)((x & 2047) != 0) << 11;
    return (float)__aeabi_ul2d(x);
}
BASE float __aeabi_l2f(long long x)
{
    return x < 0 ? -__aeabi_ul2f(-(u64)x) : __aeabi_ul2f(x);
}
BASE u64 __aeabi_d2ulz(double x)
{
    if (!(x > 0))
        return 0;
    if (x >= 18446744073709551616.0)
        return ~0ULL;
    unsigned hi = (unsigned)(x / 4294967296.0);
    return (u64)hi << 32 | (unsigned)(x - hi * 4294967296.0);
}
BASE long long __aeabi_d2lz(double x)
{
    if (x >= 9223372036854775808.0)
        return 0x7FFFFFFFFFFFFFFFLL;
    if (x <= -9223372036854775808.0)
        return -0x7FFFFFFFFFFFFFFFLL - 1;
    return x < 0 ? -(long long)__aeabi_d2ulz(-x) : (long long)__aeabi_d2ulz(x);
}
BASE long long __aeabi_f2lz(float x) { return __aeabi_d2lz(x); }
BASE u64 __aeabi_f2ulz(float x) { return __aeabi_d2ulz(x); }
double trunc(double x)
{
    if (!(__builtin_fabs(x) < 4503599627370496.0))
        return x;
    return __builtin_copysign((double)(long long)x, x);
}
double floor(double x) { double t = trunc(x); return t > x ? t - 1 : t; }
double ceil(double x) { double t = trunc(x); return t < x ? __builtin_copysign(t + 1, x) : t; }
double round(double x)
{
    double t = trunc(x), left = __builtin_fabs(x - t);
    return left >= 0.5 ? t + __builtin_copysign(1, x) : t;
}
double rint(double x)
{
    double big = __builtin_copysign(4503599627370496.0, x);
    volatile double y = x + big;
    return __builtin_fabs(x) < 4503599627370496.0 ? __builtin_copysign(y - big, x) : x;
}
float floorf(float x) { return (float)floor(x); }
long long llround(double x) { return (long long)round(x); }
double fmin(double a, double b) { return a != a ? b : b != b ? a : a < b ? a : b; }
double fmax(double a, double b) { return a != a ? b : b != b ? a : a > b ? a : b; }
float fminf(float a, float b) { return (float)fmin(a, b); }
void start(void) { long code = main(); sys3(1, code, 0, 0); }
C
    qemu-arm "$native/$name" > "$name.out" || true
done
