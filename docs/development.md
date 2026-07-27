# Development

## Layout

```
crates/lasm-ir       IR, optimizer, error type
crates/lasm-asm      shared line type, directives, sections, prelude linking
crates/lasm-riscv    RISC-V parser and lowering
crates/lasm-x86      x86-64 parser and lowering
crates/lasm-arm      ARM: AArch64 parser and lowering in a64/, condition codes in common/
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
