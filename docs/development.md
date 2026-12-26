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
runtime/src/run      the run loop, memory checks and the types of a program and its options
runtime/src/math     32-bit and 64-bit integers, floats, 128-bit vectors, crypto
runtime/src/system   memory, system calls, files, locales, time zones, the Roblox bridge
runtime/src/arm      what only ARM programs need; SVE and SME are in scalable/
runtime/src/riscv    what only RISC-V programs need
runtime/src/x86      what only x86-64 programs need
runtime/src/dump     crash dumps, the exit summary and the system call log
studio/              Studio runner
tools/exports/       larvae rule that turns `export` into a returned table
tools/prelude/       C source of the built-in library; build.py compiles it into each libc.s
tools/roblox/        runs the test programs in Roblox
tests/programs/      end-to-end programs with expected output
```

## Tests

```sh
cargo test --workspace
lune run runtime/tests/run-tests
instar format --check runtime studio tools
instar check runtime
instar lint runtime studio tools
```

## The runtime's Luau

Modules in `runtime/src` use `export function` and `export const`, `const` for anything never assigned again, and string requires: `./X` in the same folder, `@lasm/folder/X` elsewhere, `@self/X` in `init.luau`. [instar](https://github.com/instar-luau/instar) formats, checks and lints them.

`export` for values is still a Studio beta and Lune can't read it. [larvae](https://github.com/larvae-luau/larvae) therefore writes plain modules to `dist`, which Rojo, the tests and `run-program` use. Run `larvae process` after editing `runtime/src`; `cargo test` does it by itself. Files in `runtime/tests` aren't processed, so they don't use `export`.

## In Roblox

CI also runs the hand-written programs and the `-O2` builds of the C ones on Roblox's servers, with `tools/roblox/test.py`. It uploads the runtime and the programs as models to [Luau Execution](https://create.roblox.com/docs/cloud/reference/features/luau-execution) tasks, which never save the place. It needs `lasm` built with `--release`, `larvae process`, and `ROBLOX_API_KEY` (with the `universe.place.luau-execution-session:write` scope), `ROBLOX_UNIVERSE_ID` and `ROBLOX_PLACE_ID` in the environment. Threads run there without Actors.

Those servers run with the processor's flush-to-zero mode on, which Lune doesn't. `tests/programs/x86_64/c/tiny.c` has the small floats that show it.

## Generated files

These are written by scripts and never edited by hand.

| Script | Writes | Needs |
|---|---|---|
| `tools/prelude/build.py` | each `libc.s`, without what a hand-written `prelude.s` already has | clang, 18 or newer. The committed ones are from 18: 20's are up to 3% slower |
| `tools/prelude/*tables.py` | the header of the same name, on stdout | Python |
| `tools/zones/build.py` | `Zones.luau` and `ZoneSource.luau` in `runtime/src/system/data`, from this machine's time zone rules (now tzdata 2026e, public domain) | zic |
| `tools/locales/build.py` | `Locale*.luau` and `Collations*.luau` there, from this machine's glibc (now 2.39, whose locales claim no copyright) | localedef and its sources |
| `tools/charsets/build.py` | `Charsets*.luau` and `CharsetNames.luau` there, from this machine's glibc (now 2.39) | gcc, and a folder of compiled locales as its argument |
| `tools/syscalls/build.py` | `LinuxNumbers.luau` there, from the kernel's headers | gcc, and arm-linux-gnueabihf's headers |
| `tests/programs/libc/regen.sh` | the C library tests, checked against this machine's own | x86-64 with gcc, clang, arm-linux-gnueabihf-gcc, libquadmath, and clang-20 for `variadic.c` |
| `tests/programs/<arch>/c/regen.sh` | compiler output next to each `.c`, and its `.out` | gcc for x86-64; clang, ld.lld and qemu for the others, arm-linux-gnueabihf-gcc for ARM |
| `crates/lasm-arm/tests/encodings/regen.sh` | the machine code in each `.txt` | GNU as for both ARM targets |

The locales take ten minutes to compile. Give the script a folder to keep them in, or to use them
from. The `regen.sh` scripts of x86-64 and the C library take file names to do only those.
