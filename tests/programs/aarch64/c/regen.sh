#!/bin/sh
# Regenerates the clang output next to each .c file, and each .out from a run under
# qemu-aarch64. Needs clang with the AArch64 target, ld.lld and qemu-aarch64.
# Vectorizing is off until lasm has NEON.
set -e
cd "$(dirname "$0")"
native=$(mktemp -d)
trap 'rm -rf "$native"' EXIT
for src in *.c; do
    name=${src%.c}
    exit_line=$(head -n 1 "$src" | sed -n 's|^// exit: |# exit: |p')
    flags=$(sed -n 's|^// flags: ||p' "$src")
    for opt in O0 O1 O2 O3 Os; do
        out="$name-$opt.s"
        clang --target=aarch64-linux-gnu -S "-$opt" -fno-pic -ffreestanding -fno-builtin \
            -fno-vectorize -fno-slp-vectorize $flags -o "$out.tmp" "$src"
        { [ -n "$exit_line" ] && echo "$exit_line"; cat "$out.tmp"; } > "$out"
        rm "$out.tmp"
    done
    clang --target=aarch64-linux-gnu -O1 -ffreestanding -nostdlib -static -fuse-ld=lld \
        -fno-pic -fno-builtin $flags -o "$native/$name" -Wl,-e,start -x c - <<C
#include "$PWD/$src"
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
void start(void) { long code = main(); sys3(93, code, 0, 0); }
C
    qemu-aarch64 "$native/$name" > "$name.out" || true
done
