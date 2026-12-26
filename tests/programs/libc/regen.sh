#!/bin/sh
set -e
cd "$(dirname "$0")"
native=$(mktemp -d)
trap 'rm -rf "$native"' EXIT
# The time zones as the runtime has them.
zic -b slim -d "$native/zones" /usr/share/zoneinfo/tzdata.zi
# The locales that the program uses.
locales() {
    mkdir "$native/locales"
    grep -o '"[a-z]*_[A-Z]*\(.UTF-8\)\?"' "$src" | tr -d '"' | sort -u | while read -r name; do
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
# Nothing packages the C++ headers for rv32 or soft floats, and these have the same sizes.
arm=/usr/arm-linux-gnueabihf/include
mkdir -p "$native/stubs/gnu" && touch "$native/stubs/gnu/stubs-soft.h"
headers="-nostdinc++ -isystem $native/stubs -isystem $arm/c++/13 -isystem $arm/c++/13/arm-linux-gnueabihf -isystem $arm"
linux="-D__linux__ -D__gnu_linux__ -D__unix__ -D_GNU_SOURCE -D_TIME_BITS=64 -D_FILE_OFFSET_BITS=64"
# glibc's own names NEON types, which clang refuses without float registers.
mkdir -p "$native/general/bits" && echo '#include <bits/libm-simd-decl-stubs.h>' > "$native/general/bits/math-vector.h"
mkdir -p "$native/riscv/sys"
cat > "$native/riscv/sys/syscall.h" << 'END'
#define __BITS_PER_LONG 32
#define __ASM_GENERIC_BITS_PER_LONG
#define _ASM_X86_BITSPERLONG_H
#include "/usr/include/asm-generic/unistd.h"
#define SYS_futex 422
END
# RISC-V has no older functions with 32-bit times, so these have their plain names.
plain() {
    sed -E 's/\b__(pthread_[a-z_]+|sem_[a-z_]+|nanosleep|sigtimedwait|[gs]etitimer|getrusage|clock_gettime|time|gettimeofday|gmtime|localtime|mktime|select|timerfd_[gs]ettime|[gs]etsockopt|sendmsg|recvmsg)64\b/\1/g;
        s/\b__(clock_nanosleep|epoll_pwait2|fcntl|[lf]?stat64|nftw64|ftw64|glob64|globfree64)_time64\b/\1/g;
        s/\b__(gm|local)time64_r\b/\1time_r/g'
}
# The counts are compared through the file that `gcov` reads, whose name comes from the compiler.
coverage() {
    sed "s|\"[^\"]*[.]gcda|\"/tmp/lasm/coverage.gcda|" | keep "$1"
}
for src in ${*:-*.c *.cpp}; do
    name=${src%.c*}
    rm -rf "$native/locales"
    if [ "$name" = coverage ]; then
        gcc -S -w -O1 --coverage -o "$native/run.s" "$src"
        coverage ../x86_64/libc/coverage.s < "$native/run.s"
        gcc --coverage -o "$native/run" ../x86_64/libc/coverage.s
        "$native/run" > ../x86_64/libc/coverage.out
        rm -rf /tmp/lasm
        for arch in aarch64-linux-gnu arm-linux-gnueabihf; do
            $arch-gcc -S -w -O1 --coverage -o "$native/run.s" "$src"
            coverage "../${arch%%-*}/libc/coverage.s" < "$native/run.s"
            cp ../x86_64/libc/coverage.out "../${arch%%-*}/libc/"
        done
        # clang counts other edges and has no runtime here, so `llvm-cov gcov` was used to check this one's .out.
        clang --target=$riscv -march=rv32imac -mabi=ilp32 -S -w -O1 --coverage -o "$native/run.s" "$src"
        coverage ../riscv/libc/coverage.s < "$native/run.s"
        continue
    fi
    plus= link= gnu=gcc soft= bare= free=-ffreestanding
    if [ "$src" != "$name.c" ]; then
        plus=++ link=-lstdc++ gnu=g++ soft=$headers bare="-isystem $native/riscv $headers $linux" free=
    fi
    flags=$(sed -n '1s|^// flags: ||p' "$src")
    # Clang counts calls for Linux only.
    riscv=riscv32-unknown-elf
    [ "$name" != profile ] || riscv=riscv32-linux-gnu
    for arch in x86_64 riscv aarch64 arm; do
        mkdir -p "../$arch/libc"
        define=
        case $name-$arch in
        helpers-aarch64) define="-DREFERENCE=64" ;;
        helpers-riscv) define="-DREFERENCE=32" ;;
        helpers-arm) define="-DREFERENCE=33" ;;
        raw_more-riscv | raw_more-aarch64) define="-DNEWER" ;;
        overflow-riscv | overflow-arm) define="-DNARROW" ;;
        esac
        run="env TZ=UTC0 TZDIR=$native/zones LANG=C.UTF-8 $user ./run"
        case $name in
        late | locales | translations | charsets)
            [ -e "$native/locales" ] || locales
            run="env TZ=UTC0 LOCPATH=$native/locales $user ./run"
            ;;
        esac
        # libstdc++ 13 gets some times wrong ("-0:16:8" loses its minus), so this runs with the file lasm uses.
        if [ "$name" = zones_cpp ]; then
            clang++ -std=gnu++20 -w -O1 -fno-access-control -c -o "$native/zones.o" ../../../tools/prelude/plus/zones.cpp
            link="$native/zones.o -lstdc++"
        fi
        $gnu -O1 -w -fno-builtin -DNATIVE $define $flags -o "$native/run" "$src" $link -lquadmath -lm
        input=/dev/null
        [ ! -e "$name.in" ] || input=$PWD/$name.in
        (cd "$native" && $run) < "$input" > "../$arch/libc/$name.out" || true
    done
    $gnu -S -w -O2 $flags -o - "$src" | keep "../x86_64/libc/$name.s"
    clang$plus --target=aarch64-linux-gnu -moutline-atomics -w -S -O2 -fno-pic -ffp-contract=off $flags -o - "$src" |
        keep "../aarch64/libc/$name.s"
    case $name in
    maths | stdio | scan | long | streams)
        clang$plus --target=aarch64-linux-gnu -mgeneral-regs-only -isystem "$native/general" -w -S -O2 -fno-pic -ffp-contract=off $flags -o - "$src" |
            keep "../aarch64/libc/$name-general.s"
        ;;
    variadic)
        # Older versions of clang get a program's own functions wrong.
        clang-20 --target=aarch64-linux-gnu -mgeneral-regs-only -mabi=aapcs-soft -w -S -O2 -fno-pic -o - "$src" |
            keep "../aarch64/libc/$name-general.s"
        ;;
    esac
    clang$plus $bare --target=$riscv -march=rv32imac -mabi=ilp32 -w -S -O2 $flags -o - "$src" |
        plain | keep "../riscv/libc/$name.s"
    clang$plus $bare --target=$riscv -march=rv32imafdc -mabi=ilp32d -w -S -O2 -ffp-contract=off $flags -o - "$src" |
        plain | keep "../riscv/libc/$name-fd.s"
    arm-linux-gnueabihf-$gnu -S -w -O2 -march=armv7-a+vfpv3-d16 $free -fno-stack-protector $flags -o - "$src" |
        keep "../arm/libc/$name.s"
    clang$plus $soft --target=armv7a-linux-gnueabi -mfloat-abi=soft -w -S -O2 $flags -o - "$src" |
        keep "../arm/libc/$name-soft.s"
done
