#!/bin/sh
# Regenerates the clang output next to each .c file, and each .out from a run under qemu-arm.
# Needs clang with the ARM target, ld.lld and qemu-arm. The native build gets its own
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
for src in *.c; do
    name=${src%.c}
    exit_line=$(head -n 1 "$src" | sed -n 's|^// exit: |# exit: |p')
    flags=$(sed -n 's|^// flags: ||p' "$src")
    for opt in O0 O1 O2 O3 Os; do
        out="$name-$opt.s"
        clang $target -S "-$opt" -ffreestanding -fno-builtin $flags -o "$out.tmp" "$src"
        { [ -n "$exit_line" ] && echo "$exit_line"; cat "$out.tmp"; } > "$out"
        rm "$out.tmp"
    done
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
void start(void) { long code = main(); sys3(1, code, 0, 0); }
C
    qemu-arm "$native/$name" > "$name.out" || true
done
