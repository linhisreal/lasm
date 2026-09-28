#!/bin/sh
# Regenerates the clang output next to each .c file, and each .out from a run under
# qemu-aarch64. Needs clang with the AArch64 target, ld.lld and qemu-aarch64.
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
            $flags -o "$out.tmp" "$src"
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
    qemu-aarch64 -cpu max,sve128=on,sve-default-vector-length=16 "$native/$name" > "$name.out" || true
done

# Loops on longer vectors, whose output is that of the same C on this machine.
cd ../long
for name in loops512 media512; do
    {
        echo "# exit: 0"
        echo "# vector-bits: 512"
        clang --target=aarch64-linux-gnu -S -O3 -ffast-math -march=armv8.2-a+sve2 -o - "$name.c"
    } > "$name.s"
    cc -O2 -ffast-math -o "$native/$name" "$name.c" -lm
    "$native/$name" > "$name.out"
done
