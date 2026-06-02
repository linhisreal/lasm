#!/bin/sh
# Regenerates the clang output next to each .c file, soft-float and with F and D. Needs clang.
set -e
cd "$(dirname "$0")"
for src in *.c; do
    name=${src%.c}
    exit_line=$(head -n 1 "$src" | sed -n 's|^// exit: |# exit: |p')
    flags=$(sed -n 's|^// flags: ||p' "$src")
    for opt in O0 O1 O2 O3 Os; do
        for abi in soft fd; do
            case $abi in
            soft) target="-march=rv32imac -mabi=ilp32" suffix="" ;;
            fd) target="-march=rv32imafdc -mabi=ilp32d" suffix="-fd" ;;
            esac
            out="$name-$opt$suffix.s"
            clang --target=riscv32-unknown-elf $target -S "-$opt" -fno-pic $flags -o "$out.tmp" "$src"
            { [ -n "$exit_line" ] && echo "$exit_line"; cat "$out.tmp"; } > "$out"
            rm "$out.tmp"
        done
    done
done
