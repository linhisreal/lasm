#!/bin/sh
# Regenerates the clang output next to each .c file, and each .out from a native run. Needs
# clang with the AArch64 target, and gcc on x86-64 for the native run.
# Vectorizing is off until lasm has NEON, and jump tables until it has their `>>` expressions.
set -e
cd "$(dirname "$0")"
native=$(mktemp -d)
trap 'rm -rf "$native"' EXIT
sed -e 's|^    register long x8 .*|    long r;|' -e '/register long x[012]/d' \
    -e 's|__asm__ volatile("svc #0".*|__asm__ volatile("syscall" : "=a"(r) : "a"(n == 64 ? 1 : n), "D"(a), "S"(b), "d"(c) : "rcx", "r11", "memory");|' \
    -e 's|return x0;|return r;|' sys.h > "$native/sys.h"
for src in *.c; do
    name=${src%.c}
    exit_line=$(head -n 1 "$src" | sed -n 's|^// exit: |# exit: |p')
    flags=$(sed -n 's|^// flags: ||p' "$src")
    for opt in O0 O1 O2 O3 Os; do
        out="$name-$opt.s"
        clang --target=aarch64-linux-gnu -S "-$opt" -fno-pic -ffreestanding -fno-builtin \
            -fno-vectorize -fno-slp-vectorize -fno-jump-tables $flags -o "$out.tmp" "$src"
        { [ -n "$exit_line" ] && echo "$exit_line"; cat "$out.tmp"; } > "$out"
        rm "$out.tmp"
    done
    cp "$src" "$native/$src"
    gcc -O1 -ffreestanding -nostdlib -static -fno-stack-protector \
        -fno-tree-loop-distribute-patterns -o "$native/$name" -Wl,-e,start -x c - <<C
#include "$native/$src"
void *memcpy(void *d, const void *s, unsigned long n)
{
    char *a = d;
    const char *b = s;
    while (n--)
        *a++ = *b++;
    return d;
}
void *memset(void *d, int c, unsigned long n)
{
    char *a = d;
    while (n--)
        *a++ = (char)c;
    return d;
}
__attribute__((force_align_arg_pointer)) void start(void) { long code = main(); sys3(60, code, 0, 0); }
C
    "$native/$name" > "$name.out" || true
done
