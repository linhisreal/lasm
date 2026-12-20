# Development

## Layout

```
crates/lasm-ir       IR, optimizer, error type
crates/lasm-asm      shared line type, directives, sections, prelude linking
crates/lasm-riscv    RISC-V parser and lowering
crates/lasm-x86      x86-64 parser and lowering
crates/lasm-arm      ARM: AArch64 parser and lowering in a64/, AArch32 in a32/
crates/lasm-codegen  IR to Luau
crates/lasm          CLI and end-to-end tests
runtime/             Luau runtime
studio/              Studio runner
tools/prelude/       C source of the built-in library; build.py compiles it into each libc.s
tests/programs/      end-to-end programs with expected output
```

## Tests

```sh
cargo test --workspace
lune run runtime/tests/run-tests
stylua --check runtime studio
selene runtime
```

## Generated files

These are written by scripts and never edited by hand.

| Script | Writes | Needs |
|---|---|---|
| `tools/prelude/build.py` | each `libc.s`, without what a hand-written `prelude.s` already has | clang |
| `tools/prelude/*tables.py` | the header of the same name, on stdout | Python |
| `tools/zones/build.py` | `Zones.luau`, from this machine's time zone rules (now tzdata 2026e, public domain) | zic |
| `tools/locales/build.py` | `Locale*.luau` and `Collations*.luau`, from this machine's glibc (now 2.39, whose locales claim no copyright) | localedef and its sources |
| `tests/programs/libc/regen.sh` | the C library tests, checked against this machine's own | x86-64 with gcc, clang, arm-linux-gnueabihf-gcc, libquadmath |
| `tests/programs/<arch>/c/regen.sh` | compiler output next to each `.c`, and its `.out` | gcc for x86-64; clang, ld.lld and qemu for the others, arm-linux-gnueabihf-gcc for ARM |
| `crates/lasm-arm/tests/encodings/regen.sh` | the machine code in each `.txt` | GNU as for both ARM targets |

The locales take ten minutes to compile. Give the script a folder to keep them in, or to use them
from. The `regen.sh` scripts of x86-64 and the C library take file names to do only those.
