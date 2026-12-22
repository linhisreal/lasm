#!/bin/sh
# Assembles the instruction on each line of the .txt files again and rewrites the code before it.
# Needs GNU as for aarch64-linux-gnu and arm-linux-gnueabihf.
set -eu
cd "$(dirname "$0")"
work=$(mktemp -d)
trap 'rm -r "$work"' EXIT

regen() {
    name=$1 head=$2
    shift 2
    {
        printf '%b\n' "$head"
        sed 's/^[^ ]* //; s/^/.balign 4; /' "$name.txt" | tr ';' '\n'
    } > "$work/in.s"
    "$@" -aln="$work/list" -o "$work/out.o" "$work/in.s"
    # The listing has bytes in memory order; the code here is a word, or Thumb's halfwords.
    awk -v thumb="$([ "$name" = thumb ] && echo 1 || echo 0)" '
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

regen a64 '' aarch64-linux-gnu-as -march=armv8.5-a+lse
arch='.syntax unified\n.arch armv7ve\n.fpu neon-vfpv4'
regen a32 "$arch\n.arm" arm-linux-gnueabihf-as
regen thumb "$arch\n.thumb" arm-linux-gnueabihf-as
