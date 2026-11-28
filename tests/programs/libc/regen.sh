#!/bin/sh
# Compiles the C files here for each architecture into ../<arch>/libc. Each .out comes from a run
# against this machine's own C library and libgcc. Needs an x86-64 machine with gcc, clang with
# the other targets, arm-linux-gnueabihf-gcc and libquadmath. Give it file names to do only those.
set -e
cd "$(dirname "$0")"
native=$(mktemp -d)
trap 'rm -rf "$native"' EXIT
# The time zones as the runtime has them.
zic -b slim -d "$native/zones" /usr/share/zoneinfo/tzdata.zi
# The locales that locales.c uses.
locales() {
    mkdir "$native/locales"
    grep -o '"[a-z]*_[A-Z]*\(.UTF-8\)\?"' locales.c | tr -d '"' | sort -u | while read -r name; do
        [ ! -e "/usr/share/i18n/locales/${name%.*}" ] ||
            localedef --no-archive -i "${name%.*}" -f UTF-8 "$native/locales/${name%.UTF-8}$(echo "$name" | sed -n 's/.*[.]UTF-8/.utf8/p')"
    done
}
# Root may do anything to a file, so run as another user.
user=
if [ "$(id -u)" = 0 ]; then
    user="setpriv --reuid=1000 --regid=1000 --clear-groups"
    chown 1000 "$native"
fi
keep() {
    { sed -n '1s|^// exit: |# exit: |p' "$src"; cat; } > "$1"
}
for src in ${*:-*.c}; do
    name=${src%.c}
    flags=$(sed -n '1s|^// flags: ||p' "$src")
    for arch in x86_64 riscv aarch64 arm; do
        mkdir -p "../$arch/libc"
        define=
        case $name-$arch in
        helpers-aarch64) define="-DREFERENCE=64" ;;
        helpers-riscv) define="-DREFERENCE=32" ;;
        helpers-arm) define="-DREFERENCE=33" ;;
        esac
        run="env TZ=UTC0 TZDIR=$native/zones LANG=C.UTF-8 $user ./run"
        if [ "$name" = locales ]; then
            [ -e "$native/locales" ] || locales
            run="env TZ=UTC0 LOCPATH=$native/locales $user ./run"
        fi
        # Where there is no shell.
        if [ "$name" = process ]; then
            define=-static
            mkdir -p "$native/root" && chown 1000 "$native/root"
            run="env -i /usr/sbin/chroot --userspec=1000 root /run"
        fi
        gcc -O1 -w -fno-builtin -DNATIVE $define -o "$native/run" "$src" -lquadmath -lm
        [ "$name" != process ] || cp "$native/run" "$native/root/run"
        input=/dev/null
        [ ! -e "$name.in" ] || input=$PWD/$name.in
        (cd "$native" && $run) < "$input" > "../$arch/libc/$name.out" || true
    done
    gcc -S -w -O2 $flags -o - "$src" | keep "../x86_64/libc/$name.s"
    clang --target=aarch64-linux-gnu -moutline-atomics -w -S -O2 -fno-pic -ffp-contract=off $flags -o - "$src" |
        keep "../aarch64/libc/$name.s"
    clang --target=riscv32-unknown-elf -march=rv32imac -mabi=ilp32 -w -S -O2 $flags -o - "$src" |
        keep "../riscv/libc/$name.s"
    clang --target=riscv32-unknown-elf -march=rv32imafdc -mabi=ilp32d -w -S -O2 -ffp-contract=off $flags -o - "$src" |
        keep "../riscv/libc/$name-fd.s"
    arm-linux-gnueabihf-gcc -S -w -O2 -march=armv7-a+vfpv3-d16 -ffreestanding -fno-stack-protector $flags -o - "$src" |
        keep "../arm/libc/$name.s"
    clang --target=armv7a-linux-gnueabi -mfloat-abi=soft -w -S -O2 $flags -o - "$src" |
        keep "../arm/libc/$name-soft.s"
done
