# lasm

Compiles RISC-V (RV32) and x86-64 assembly to Luau that runs in Roblox.

```sh
rokit install
cargo build --release
./target/release/lasm build examples/riscv/*.s --arch riscv --out-dir build
lune run runtime/tests/run-program build/hello.luau
```

Needs Rust and [Rokit](https://github.com/rojo-rbx/rokit).

- [Usage](docs/usage.md): CLI flags and running in Studio
- [Runtime](docs/runtime.md): how programs run, and the syscalls
- [Supported](docs/supported.md): instructions, syntax and prelude
- [Dumps](docs/dumps.md): the format of build errors and other output
- [Development](docs/development.md): layout and tests

## Credits

thx to my buddy for providing an entire list of bs assembly programs, fuck you
