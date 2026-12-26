#!/bin/sh
# There is no expected output from Linux: `runtime/tests/network.luau` is what answers.
set -e
cd "$(dirname "$0")"
stubs=$(mktemp -d)
trap 'rm -rf "$stubs"' EXIT
mkdir "$stubs/gnu" && touch "$stubs/gnu/stubs-soft.h"
gcc -S -w -O2 -o outside-x86-64.s outside.c
aarch64-linux-gnu-gcc -S -w -O2 -o outside-aarch64.s outside.c
arm-linux-gnueabihf-gcc -S -w -O2 -o outside-armv7.s outside.c
clang --target=riscv32-linux-gnu -march=rv32imafdc -mabi=ilp32d -I"$stubs" -I/usr/arm-linux-gnueabihf/include \
    -D_TIME_BITS=64 -D_FILE_OFFSET_BITS=64 -S -w -O2 -fno-pic -o - outside.c | sed -E 's/\b__(recv|send)msg64\b/\1msg/g' > outside-riscv.s
