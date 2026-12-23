#!/bin/sh
# Regenerates the clang output next to each .c file, soft-float and with F and D, and with V
# if it says `// vector: yes`. Needs clang.
# With qemu-riscv32 and ld.lld on PATH it also runs every build against qemu/ref.c and
# rewrites each .out, failing if the builds disagree or exit with another code.
set -e
cd "$(dirname "$0")"
qemu=
if command -v qemu-riscv32 >/dev/null && command -v ld.lld >/dev/null; then
    qemu=$(mktemp -d)
    trap 'rm -rf "$qemu"' EXIT
    for abi in ilp32 ilp32d; do
        clang --target=riscv32-unknown-elf -march=rv32imafd_zicsr_zfa -mabi=$abi -O2 \
            -ffreestanding -fno-builtin -fno-math-errno -ffp-contract=off \
            -c qemu/ref.c -o "$qemu/ref-$abi.o"
    done
fi
for src in *.c; do
    name=${src%.c}
    exit_line=$(head -n 1 "$src" | sed -n 's|^// exit: |# exit: |p')
    flags=$(sed -n 's|^// flags: ||p' "$src")
    vector=$(sed -n 's|^// vector: yes$|v|p' "$src")
    for opt in O0 O1 O2 O3 Os; do
        for abi in soft fd $vector; do
            case $abi in
            soft) march=rv32imac mabi=ilp32 suffix="" ;;
            fd) march=rv32imafdc mabi=ilp32d suffix="-fd" ;;
            v) march=rv32gcv mabi=ilp32d suffix="-v" ;;
            esac
            target="-march=$march -mabi=$mabi"
            out="$name-$opt$suffix.s"
            clang --target=riscv32-unknown-elf $target -S "-$opt" -fno-pic $flags -o "$out.tmp" "$src"
            { [ -n "$exit_line" ] && echo "$exit_line"; cat "$out.tmp"; } > "$out"
            rm "$out.tmp"
            [ -n "$qemu" ] || continue
            clang --target=riscv32-unknown-elf -march=${march}_zicsr -mabi=$mabi -c "$out" -o "$qemu/p.o"
            clang --target=riscv32-unknown-elf -march=${march}_zicsr -mabi=$mabi -c qemu/start.s -o "$qemu/s.o"
            ld.lld -static -e _start "$qemu/s.o" "$qemu/p.o" "$qemu/ref-$mabi.o" -o "$qemu/p.elf"
            code=0
            qemu-riscv32 -cpu rv32,v=true,vext_spec=v1.0 "$qemu/p.elf" > "$qemu/$out.out" 2>&1 || code=$?
            want=$(echo "$exit_line" | sed -n 's|^# exit: ||p')
            if [ "$code" != "${want:-0}" ]; then
                echo "$out: qemu exited $code, expected ${want:-0}" >&2
                exit 1
            fi
            first="$qemu/$name-O0.s.out"
            if ! cmp -s "$first" "$qemu/$out.out"; then
                echo "$out: qemu output differs from $name-O0.s" >&2
                exit 1
            fi
        done
    done
    [ -z "$qemu" ] || cp "$qemu/$name-O0.s.out" "$name.out"
done
