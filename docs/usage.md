# Usage

## CLI

```
lasm build <INPUT>... --arch <riscv|x86-64|aarch64|armv7> (-o <FILE> | --out-dir <DIR>)
    [--quiet] [--no-opt] [--no-comments] [--check-addresses] [--debug] [--float-abi <ilp32|ilp32f|ilp32d>]
    [--vector-bits <128|256|512|1024|2048>] [--code-in-memory] [--symbols <FILE>] [--json]
```

- `--out-dir` writes `<name>.luau` for each input, and refuses two inputs with the same name.
- `--no-opt` skips the IR cleanup passes.
- `--no-comments` drops source comments from the output.
- `--check-addresses` (x86-64) traps on addresses past 4 GiB instead of using the low 32 bits.
- `--debug` builds a slower program whose crash dump shows the exact line, the address arithmetic, the calls and the registers.
- `--float-abi` (RISC-V) sets how prelude float functions take arguments. Without it lasm guesses from the source.
- `--vector-bits` (AArch64 and RISC-V) sets the size of an SVE or RISC-V vector, 128 bits unless given. Past 256 bits on AArch64 the runtime does each vector instruction, so C loops take up to three times as long as at 128.
- `--code-in-memory` (AArch64 and AArch32) keeps the machine code in memory. lasm does that by itself when it sees a program read its own code. Use it when a crash hint names it.
- `--symbols` also writes an ELF file with the address of each function, for `gprof` and `nm`.
- `--json` prints build errors as JSON on stdout instead of text on stderr.
- `run-program <file.luau> one two` passes `one` and `two` to the program in `argv`.
- `run-program --profile` prints the ten hottest blocks.
- `run-program --workers=3` runs threads as Actors would.
- `run-program --bin=FOLDER` lets the program run each `<name>.luau` in the folder as `/bin/<name>`.
- `run-program --network` lets sockets reach the test server in `runtime/tests/network.luau`.
- `run-program --syscalls` logs each system call as a line, and `--stats` prints a summary when the program finishes. Both write to stderr.

```
lasm dump <INPUT> --arch <riscv|x86-64|aarch64|armv7> [--show <views>] [--only <label>] [--no-opt] [--vector-bits <128|256|512|1024|2048>] [--code-in-memory] [--json]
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

## Profiles

A program built with `-pg` leaves `gmon.out` in its files when it exits, as on Linux. `gprof` needs that and the symbols:

```
gcc -O2 -pg -S sort.c
lasm build sort.s --arch x86-64 -o sort.luau --symbols sort.elf
```

Run it, write `result.files["gmon.out"]` to a file, and then `gprof sort.elf gmon.out`. An `x86-64` `gprof` reads the profiles of every architecture.

## Studio

Run `larvae process`, which writes the runtime to `dist`, then `rojo serve .larvae/build.project.json`. Connect in Studio and press Play. `ServerScriptService.Lasm.RunPrograms` runs every program in `ReplicatedStorage.Lasm.Programs`.

That script is in an Actor, and so is `ServerStorage.LasmWorker.RunJobs`. Programs that start threads get four copies of the second to run in. Without either Actor their threads take turns in one.

For a place file instead, build into `build` and open the result in Studio:

```
lasm build prog.s --arch x86-64 --out-dir build
larvae process
rojo build .larvae/build.project.json -o lasm.rbxl
```

What a program writes to `stderr` shows as a warning.

### Memory

A program has 1 MiB for its data, heap and stacks. When `malloc` returns null or the stack runs out, give it more: add a number attribute called `Memory`, in MiB, to the program's ModuleScript, or to `RunPrograms` for every program without one. A program that `exec` starts gets as much as the one that started it.

Outside Studio, `run-program` takes `--memory=16`.

### Big programs

Setting `Script.Source` takes up to 200,000 characters, which a program with much of the C++ library is over. Rojo's plugin and `rojo build` don't set it that way, so both take longer scripts. A plugin or command of your own has to use [`ScriptEditorService:UpdateSourceAsync`](https://create.roblox.com/docs/reference/engine/classes/ScriptEditorService), which only Studio has.

When a program crashes, Output shows the dump's first line, its `error:` line and where it happened, each starting with `[lasm]`. The full dump goes to the StringValue `ServerStorage.lasm.dumps.<module name>`, which replaces any earlier dump of that program.
