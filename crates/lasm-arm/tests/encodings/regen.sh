#!/bin/sh
# Assembles the instruction on each line of the .txt files again and rewrites the code before it.
# Needs GNU as for aarch64-linux-gnu and arm-linux-gnueabihf.
set -eu
cd "$(dirname "$0")"
work=$(mktemp -d)
trap 'rm -r "$work"' EXIT

regen() {
    name=$1 thumb=$2 head=$3
    shift 3
    {
        printf '%b\n' "$head"
        sed 's/^[^ ]* //; s/^/.balign 4; /' "$name.txt" | tr ';' '\n'
    } > "$work/in.s"
    "$@" -aln="$work/list" -o "$work/out.o" "$work/in.s"
    # The listing has bytes in memory order; the code here is a word, or Thumb's halfwords.
    awk -v thumb="$thumb" '
        $2 ~ /^[0-9a-f]+$/ && $3 ~ /^[0-9A-F]+$/ && $0 !~ /\.balign/ {
            b = tolower($3); code = ""
            for (k = 1; k < length(b); k += 2)
                code = thumb && k % 4 == 1 ? code substr(b, k + 2, 2) substr(b, k, 2) \
                    : thumb ? code : substr(b, k, 2) code
            sub(/^ *[0-9]+ [0-9a-f]+ [0-9A-F]+[ \t]*/, ""); sub(/^ /, "")
            print code, $0
        }' "$work/list" > "$work/new"
    cp "$work/new" "$name.txt"
}

regen a64 0 '' aarch64-linux-gnu-as -march=armv8.5-a+lse
regen a64_simd 0 '' aarch64-linux-gnu-as -march=armv8.5-a+fp16+fp16fml+crypto
arch='.syntax unified\n.arch armv7ve\n.fpu neon-vfpv4'
regen a32 0 "$arch\n.arm" arm-linux-gnueabihf-as
regen thumb 1 "$arch\n.thumb" arm-linux-gnueabihf-as
regen a32_dsp 0 "$arch\n.arm" arm-linux-gnueabihf-as
regen thumb_dsp 1 "$arch\n.thumb" arm-linux-gnueabihf-as
v8='-march=armv8.2-a+fp16fml+crypto'
regen a32_simd 0 '.syntax unified\n.arm' arm-linux-gnueabihf-as $v8
regen thumb_simd 1 '.syntax unified\n.thumb' arm-linux-gnueabihf-as $v8
regen a64_ext 0 '' aarch64-linux-gnu-as -march=armv8.5-a+crypto+sha3+sm4+fp16+dotprod+i8mm+rcpc
v86='.syntax unified\n.arch armv8.6-a\n.fpu crypto-neon-fp-armv8\n.arch_extension fp16'
v86="$v86\n.arch_extension dotprod\n.arch_extension i8mm"
regen a32_ext 0 "$v86\n.arm" arm-linux-gnueabihf-as
regen thumb_ext 1 "$v86\n.thumb" arm-linux-gnueabihf-as
v8='.syntax unified\n.arch armv8-a'
regen a32_v8 0 "$v8\n.arm" arm-linux-gnueabihf-as
regen thumb_v8 1 "$v8\n.thumb" arm-linux-gnueabihf-as
v9='.arch armv8.6-a+cssc+mops+pauth+memtag'
regen a64_v9 0 "$v9" aarch64-linux-gnu-as
bf='.syntax unified\n.arch armv8.6-a\n.fpu crypto-neon-fp-armv8'
regen a32_bf16 0 "$bf\n.arm" arm-linux-gnueabihf-as
regen thumb_bf16 1 "$bf\n.thumb" arm-linux-gnueabihf-as
regen a64_sve 0 '' aarch64-linux-gnu-as -march=armv9-a+sve2-aes+sve2-sha3+sve2-sm4+sve2-bitperm+f64mm+f32mm+i8mm+bf16+sme-f64f64+sme-i16i64
