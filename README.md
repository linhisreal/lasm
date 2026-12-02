# lasm

lasm compiles assembly into Luau so it runs inside Roblox. The compiler is written in Rust. It turns a `.s` file into a Luau ModuleScript, and a small Luau runtime provides memory, registers, syscalls and calls into the game.

RISC-V (RV32IM) works today. x86-64 (AT&T and Intel syntax) and AArch64 are planned.

## Try it

You need Rust and [Rokit](https://github.com/rojo-rbx/rokit). `rokit install` fetches Rojo, Lune, StyLua and Selene at the versions in `rokit.toml`.

```sh
rokit install
cargo build --release
./target/release/lasm build examples/riscv/*.s --arch riscv --out-dir build
```

Run a program locally with Lune:

```sh
lune run runtime/tests/run-program build/hello.luau
```

Run it in Roblox Studio: start `rojo serve`, connect from the Rojo plugin and press Play. `ServerScriptService.RunPrograms` runs every module in `ReplicatedStorage.Lasm.Programs`. You should see `hello` in Output and `Workspace.LasmPart` blinking.

## CLI

```
lasm build <INPUT>... --arch riscv (-o <FILE> | --out-dir <DIR>)
```

Errors point at the source: `bad.s:2:18: error: immediate 5000 is outside -2048..=2047`.

## How a program runs

Each block of straight-line code becomes a Luau function keyed by its address. The runtime calls the block for the current address, and the block returns the next address. Luau has no `goto`, so this loop replaces it.

- Registers hold unsigned 32-bit numbers. Multiply and divide go through `Int32`, because products past 2^53 lose precision in doubles.
- Memory is one `buffer`, 1 MiB by default. Data starts at `0x1000`, and `sp` starts at the top. A load or store below `0x1000` (so a null pointer) or past the end of memory stops the program with the faulting address.
- Code addresses start at `0x80000000` and aren't backed by memory. Labels have real addresses, so `ret`, function pointers and jump tables work.
- `ra` starts at 0, so returning from `main` ends the program with `a0` as the exit code.
- The runtime yields every 10,000 blocks so a long loop doesn't trip Roblox's script timeout.

## Syscalls

Put the number in `a7` and the arguments in `a0`–`a3`, then `ecall`. Results come back in `a0`.

| Number | Call | Arguments |
|---|---|---|
| 64 | `write` | fd (1 or 2), pointer, length |
| 93 | `exit` | code |
| 0x1000 | `wait` | milliseconds |
| 0x1001 | `find` | path pointer, path length; returns a handle, or 0 if missing |
| 0x1002 | `getnum` | handle, name pointer, name length, pointer to write an f64 |
| 0x1003 | `setnum` | handle, name pointer, name length, pointer to an f64 |
| 0x1004 | `setvec3` | handle, name pointer, name length, pointer to three f64s |

Paths are dot-separated and start from `game`, for example `Workspace.LasmPart`.

## Supported RISC-V

All of RV32I and RV32M except `fence`, `ebreak` and CSR instructions, plus the common pseudo-instructions (`li`, `la`, `mv`, `call`, `ret`, `j`, `beqz` and friends). `%hi`/`%lo` relocations work. Symbols take a constant offset (`msg+4`, `%lo(table-8)`), and numeric local labels work the GNU way (`1:` defined as often as you like, referenced as `1b` or `1f`). Directives: `.text .data .rodata .bss .section .byte .half .word .ascii .asciz .string .zero .space .align .p2align .balign`.

Each source instruction takes one 4-byte slot, pseudo-instructions included. Code that computes offsets between instructions by hand can come out wrong.

## Layout

```
crates/lasm-ir       shared IR and error type
crates/lasm-riscv    RISC-V parser and lowering
crates/lasm-codegen  IR to Luau
crates/lasm          the CLI
runtime/             Luau runtime, used by generated modules
studio/              Studio script that runs the programs
tests/programs/      end-to-end programs and their expected output
```

## Tests

```sh
cargo test --workspace             # Rust tests and end-to-end programs (needs lune)
lune run runtime/tests/run-tests   # runtime unit tests
stylua --check runtime studio
selene runtime
```
