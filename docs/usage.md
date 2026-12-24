# Usage

## CLI

```
lasm build <INPUT>... --arch <riscv|x86-64|aarch64> (-o <FILE> | --out-dir <DIR>)
    [--quiet] [--no-opt] [--no-comments] [--check-addresses] [--debug] [--float-abi <ilp32|ilp32d>]
    [--vector-bits <128|256|512|1024|2048>] [--code-in-memory] [--json]
```

- `--no-opt` skips the IR cleanup passes.
- `--no-comments` drops source comments from the output.
- `--check-addresses` (x86-64) traps on addresses past 4 GiB instead of using the low 32 bits.
- `--debug` builds a slower program whose crash dump shows the exact line, the address arithmetic, the calls and the registers.
- `--float-abi` (RISC-V) sets how prelude float functions take arguments. Without it lasm guesses from the source.
- `--vector-bits` (AArch64 and RISC-V) sets the size of an SVE or RISC-V vector, 128 bits unless given. On AArch64 it is the streaming vector length too, and the longest that `prctl` can ask for. SVE and SME code is compiled for 128 and 256 bits; above that the runtime does each of those instructions, so a longer vector isn't faster. Compiled C loops take up to about three times as long at 512 bits as at 128.
- `--code-in-memory` (AArch64 and AArch32) keeps the machine code in memory, as real programs have it. lasm does that by itself when it sees a program load from its own code; this is for programs that hide the address too well, which stop with a hint that names this option.
- `--json` prints build errors as JSON on stdout instead of text on stderr.
- `run-program --profile` prints the ten hottest blocks.
- `run-program --syscalls` logs each system call as a line, and `--stats` prints a summary when the program finishes. Both write to stderr.

```
lasm dump <INPUT> --arch <riscv|x86-64|aarch64> [--show <views>] [--only <label>] [--no-opt] [--vector-bits <128|256|512|1024|2048>] [--code-in-memory] [--json]
```

- `--show` takes a comma-separated list of `listing`, `ir`, `cfg`, `cfg-dot`, `passes` and `data`, printed in that order. The default is `listing`. `listing-ir` is the same as `ir`.
- `--only` keeps the blocks from a label to the next label (for a function, the next one that is not a local label like `.L2` or `1:`), and every block of a loop one of them is in. It doesn't change `data`.
- `--no-opt` shows the program before the cleanup passes.
- `--json` prints the views as one JSON object on stdout, and an `--only` error as JSON too.
- A program that doesn't build gets the same report as `lasm build`.

## Build errors

A failed build lists every instruction that didn't compile, up to 20, each with the lines around it and, when lasm knows one, a hint:

```
✕ fib.s didn't build  x86-64 · 2 problems

error: undefined symbol `prnt` (not in lasm's C library either)
  --> line 3
    2 │ movq $10, %rdi
  ▶ 3 │ call prnt
    4 │ movq %rax, %rdi
  hint: did you mean `print` (line 30)?
```

Bad directives and sections are listed with the rest. A dim last line counts the no-op directives lasm skips (`.cfi_*`, `.file`, `.globl` and the like). The format is described in [dumps.md](dumps.md).

## Studio

In Studio, run `rojo serve`, connect and press Play. `ServerScriptService.RunPrograms` runs every program in `ReplicatedStorage.Lasm.Programs`.

When a program crashes, Output shows the dump's first line, its `error:` line and where it happened, each starting with `[lasm]`. The full dump goes to the StringValue `ServerStorage.lasm.dumps.<module name>`, which replaces any earlier dump of that program.
