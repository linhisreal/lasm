#!/bin/sh
# Regenerates the gcc output next to each .c file. Needs gcc on x86-64. Give it
# file names to do only those.
set -e
cd "$(dirname "$0")"
for src in ${*:-*.c}; do
    name=${src%.c}
    exit_line=$(head -n 1 "$src" | sed -n 's|^// exit: |# exit: |p')
    flags=$(sed -n 's|^// flags: ||p' "$src")
    for opt in O0 O1 O2 O3 Os; do
        for syntax in att intel; do
            suffix=""
            [ "$syntax" = intel ] && suffix="-intel"
            out="$name-$opt$suffix.s"
            gcc -S "-$opt" "-masm=$syntax" $flags -o "$out.tmp" "$src"
            { [ -n "$exit_line" ] && echo "$exit_line"; cat "$out.tmp"; } > "$out"
            rm "$out.tmp"
        done
    done
done
