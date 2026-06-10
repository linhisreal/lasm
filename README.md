# lasm

Compiles RISC-V (RV32) and x86-64 assembly to Luau for Roblox. Rust compiler, Luau runtime.

## Build

Needs Rust and [Rokit](https://github.com/rojo-rbx/rokit).

```sh
rokit install
cargo build --release
./target/release/lasm build examples/riscv/*.s --arch riscv --out-dir build
lune run runtime/tests/run-program build/hello.luau
```

Studio: `rojo serve`, connect, Play. `ServerScriptService.RunPrograms` runs everything in `ReplicatedStorage.Lasm.Programs`.

## CLI

```
lasm build <INPUT>... --arch <riscv|x86-64> (-o <FILE> | --out-dir <DIR>)
    [--quiet] [--no-opt] [--no-comments] [--check-addresses] [--float-abi <ilp32|ilp32d>]
```

- `--no-opt` skips the IR cleanup passes.
- `--no-comments` drops source comments from the output.
- `--check-addresses` (x86-64) traps on addresses past 4 GiB instead of using the low 32 bits.
- `--float-abi` (RISC-V) picks how prelude float functions take arguments; guessed if unset.
- `run-program --profile` prints the ten hottest blocks.

## Runtime model

- Each block is a Luau function keyed by its address; it returns the next address.
- Registers are unsigned 32-bit numbers in Luau locals. x86-64 registers are two words, low first.
- Memory is one 1 MiB `buffer`. Data starts at `0x1000`, code at `0x80000000` (not in memory). Accesses below `0x1000` or past the end trap. x86-64 `.rodata` is read-only.
- Returning to address 0 exits: `a0` on RISC-V, low 32 bits of `rax` on x86-64.
- Floats are IEEE bit patterns. Common ops run inline on doubles; the rest go through `Float`. Integer vectors go through `Simd`, 64-bit math through `Int64`.
- The runtime yields every 10,000 blocks. Loops run up to 64 turns per call.

## Syscalls

RISC-V: number in `a7`, args `a0`–`a3`, `ecall`, result in `a0`.
x86-64: number in `rax`, args `rdi rsi rdx r10`, `syscall`, result in `rax`.

| RISC-V | x86-64 | Call | Arguments |
|---|---|---|---|
| 64 | 1 | `write` | fd (1 or 2), pointer, length |
| 93 | 60, 231 | `exit` | code |
| 0x1000 | 0x1000 | `wait` | milliseconds |
| 0x1001 | 0x1001 | `find` | path pointer, length; returns handle or 0 |
| 0x1002 | 0x1002 | `getnum` | handle, name pointer, name length, f64 out pointer |
| 0x1003 | 0x1003 | `setnum` | handle, name pointer, name length, f64 pointer |
| 0x1004 | 0x1004 | `setvec3` | handle, name pointer, name length, pointer to three f64s |

Paths start from `game`, e.g. `Workspace.LasmPart`.

## Supported

**RISC-V:** RV32IMAFDC, Zicsr, Zicntr, Zba, Zbb, Zbs, Zfa moves and rounding, common pseudos, `%hi`/`%lo`/`%pcrel_*`, numeric local labels. `clang -S` output builds as is (`ilp32` or `ilp32d`).

**x86-64:** AT&T and Intel syntax, `gcc -S` output from `-O0` to `-O3`. Integer, string, SSE to SSE4.2, AVX, AVX2, FMA3, AES-NI, PCLMULQDQ. MXCSR rounding and exceptions. Flags computed only where read.

**Prelude:** `memcpy memmove memset memcmp strlen`, stack protector, `sqrt fabs fmin fmax floor ceil trunc rint lrint fma`, `fe*` rounding and exception functions; RISC-V also libgcc's 64-bit divide and soft-float helpers. Linked only when referenced. No libc otherwise.

Bookkeeping directives (`.globl .type .size .file .loc .cfi_*` and similar) are ignored. Each instruction takes one 4-byte slot, so hand-computed code offsets can be wrong.

## Layout

```
crates/lasm-ir       IR, optimizer, error type
crates/lasm-asm      shared line type, directives, sections, prelude linking
crates/lasm-riscv    RISC-V parser and lowering
crates/lasm-x86      x86-64 parser and lowering
crates/lasm-codegen  IR to Luau
crates/lasm          CLI and end-to-end tests
runtime/             Luau runtime
studio/              Studio runner
tests/programs/      end-to-end programs with expected output
```

## Tests

```sh
cargo test --workspace
lune run runtime/tests/run-tests
stylua --check runtime studio
selene runtime
```
