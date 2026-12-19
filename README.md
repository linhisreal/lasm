# lasm

lasm turns RISC-V (RV32) and x86-64 assembly into Luau that runs in Roblox. The compiler is Rust and the runtime is Luau.

## Build

Needs Rust and [Rokit](https://github.com/rojo-rbx/rokit).

```sh
rokit install
cargo build --release
./target/release/lasm build examples/riscv/*.s --arch riscv --out-dir build
lune run runtime/tests/run-program build/hello.luau
```

In Studio, run `rojo serve`, connect and press Play. `ServerScriptService.RunPrograms` runs every program in `ReplicatedStorage.Lasm.Programs`.

## CLI

```
lasm build <INPUT>... --arch <riscv|x86-64> (-o <FILE> | --out-dir <DIR>)
    [--quiet] [--no-opt] [--no-comments] [--check-addresses] [--float-abi <ilp32|ilp32d>]
```

- `--no-opt` skips the IR cleanup passes.
- `--no-comments` drops source comments from the output.
- `--check-addresses` (x86-64) traps on addresses past 4 GiB instead of using the low 32 bits.
- `--float-abi` (RISC-V) sets how prelude float functions take arguments. Without it lasm guesses from the source.
- `run-program --profile` prints the ten hottest blocks.

## Runtime model

- Each block is a Luau function keyed by its address, and returns the address to run next.
- Registers are unsigned 32-bit numbers in Luau locals. x86-64 registers are two words, low first.
- Memory is one 1 MiB `buffer`. Data starts at `0x1000`, code at `0x80000000` (not in memory). Accesses below `0x1000` or past the end trap. x86-64 `.rodata` is read-only.
- Returning to address 0 exits: `a0` on RISC-V, low 32 bits of `rax` on x86-64.
- Floats are stored as IEEE bit patterns. Common float ops run inline on doubles and the rest call `Float`. Integer vector ops call `Simd` and 64-bit math calls `Int64`.
- The runtime yields every 10,000 blocks, and a loop runs at most 64 turns per call.

## Syscalls

On RISC-V the number goes in `a7` and arguments in `a0` to `a3`, then `ecall`; the result comes back in `a0`. On x86-64 the number goes in `rax` and arguments in `rdi rsi rdx r10`, then `syscall`; the result comes back in `rax`.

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

RISC-V: RV32IMAFDC, Zicsr, Zicntr, Zba, Zbb, Zbs, Zfa moves and rounding, common pseudos, `%hi`/`%lo`/`%pcrel_*`, numeric local labels. `clang -S` output builds as is (`ilp32` or `ilp32d`).

x86-64: AT&T and Intel syntax, and `gcc -S` output from `-O0` to `-O3`. Integer and string instructions, SSE to SSE4.2, AVX, AVX2, FMA3, AES-NI and PCLMULQDQ, with MXCSR rounding and exceptions. Flags are only computed where something reads them.

There is no libc. A small prelude has `memcpy memmove memset memcmp strlen`, the stack protector, `sqrt fabs fmin fmax floor ceil trunc rint lrint fma` and the `fe*` rounding and exception functions. RISC-V also gets libgcc's 64-bit divide and soft-float helpers. A prelude function is only linked if the program calls it.

Directives that only matter to a linker or debugger (`.globl .type .size .file .loc .cfi_*` and the like) are ignored. Every instruction takes 4 bytes, so code offsets you compute by hand can be off.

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
