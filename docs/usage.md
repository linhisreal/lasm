# Usage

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

## Studio

In Studio, run `rojo serve`, connect and press Play. `ServerScriptService.RunPrograms` runs every program in `ReplicatedStorage.Lasm.Programs`.
