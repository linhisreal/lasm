# lasm

lasm compiles assembly into Luau so it runs inside Roblox. The compiler is written in Rust. It turns a `.s` file into a Luau ModuleScript, and a small Luau runtime provides memory, registers, syscalls and calls into the game.

RISC-V (RV32IM) and x86-64 (AT&T and Intel syntax, including `gcc -S` output) work today. AArch64 is planned.

## Try it

You need Rust and [Rokit](https://github.com/rojo-rbx/rokit). `rokit install` fetches Rojo, Lune, StyLua and Selene at the versions in `rokit.toml`.

```sh
rokit install
cargo build --release
./target/release/lasm build examples/riscv/*.s --arch riscv --out-dir build
```

The same examples exist for x86-64: build `examples/x86_64/*.s` with `--arch x86-64` instead.

Run a program locally with Lune:

```sh
lune run runtime/tests/run-program build/hello.luau
```

Add `--profile` to print the ten blocks that ran the most turns, by address, to stderr. From Luau, pass a table as `profile` in the run options and `Runtime.run` fills it with the turns each block address ran.

Run it in Roblox Studio: start `rojo serve`, connect from the Rojo plugin and press Play. `ServerScriptService.RunPrograms` runs every module in `ReplicatedStorage.Lasm.Programs`. You should see `hello` in Output and `Workspace.LasmPart` blinking.

## CLI

```
lasm build <INPUT>... --arch <riscv|x86-64> (-o <FILE> | --out-dir <DIR>) [--quiet] [--no-opt] [--no-comments] [--check-addresses] [--float-abi <ilp32|ilp32d>]
```

Each build prints one line to stderr, such as `sum-O2.s -> sum-O2.luau: 51 instructions, 9 blocks, 292 lines, 10 KB (13 KB before cleanup), 4 ms`. `--quiet` turns it off.

x86-64 memory operands use the low 32 bits of their address, which is all a 1 MiB memory needs. `--check-addresses` makes an operand whose full 64-bit address is past 4 GiB stop the program (`lasm: memory address past 4 GiB at 0x8000000c`, the instruction's address) instead of wrapping. It checks that the base (plus index) fits in 32 signed bits, which with memory of at most 1 GiB is enough, and only once per block for a base register that doesn't change; at `-O2` that costs a few percent, at `-O0` up to about a fifth.

The compiler cleans up the generated code: it folds constants, forwards copies and drops writes nothing reads. `--no-opt` skips that. The output is commented with a map of the text labels, each with its address range and the loop function it runs in, and then with each block's labels and each source instruction. An instruction that became one line of Luau has it at the end of that line (`a0 = 1 -- hello.s:7  li a0, 1`); any other gets a line of its own with its address and a short note on what it does (`-- 0x80000010 hello.s:11  ecall  syscall a7`). `--no-comments` leaves those out.

Errors point at the source: `bad.s:2:18: error: immediate 5000 is outside -2048..=2047`.

## How a program runs

Each block of straight-line code becomes a Luau function keyed by its address. The runtime calls the block for the current address, and the block returns the next address. Luau has no `goto`, so this loop replaces it. Registers live in Luau locals shared by every block, named after the ISA (`a0`, `rax_lo`); they are copied to the runtime's register table around each syscall, and block `0`, which the runtime calls when the program returns to address 0, copies back the exit register.

- Registers hold unsigned 32-bit numbers. An x86-64 register is two of them, low word first. Generated code multiplies itself, 128-bit products included, in 16-bit halves so no partial product passes 2^53, and compares signed words by flipping their sign bit; divides and shifts by a register count go through `Int32` and `Int64`. Floats stay in registers as their IEEE bit patterns; `Float` decodes them, does the math in a double and rounds the result back, so `float` results match hardware. Without MXCSR, generated code does add, subtract, multiply, divide, square root, min, max, compare, integer conversion, truncation and f32/f64 conversion itself on Luau doubles, keeps an f64 result as a double until something else reads its words (across the turns of a loop too), and calls `Float` only when a result is NaN. FMA runs on doubles too when an exact error term shows the result is correctly rounded, and otherwise multiplies and adds exactly on wide integers and rounds once. Integer vector lanes go through `Simd`. NaN payloads pass through as on x86. A program that touches MXCSR runs its float ops under its control word, so the rounding modes, flush-to-zero, denormals-are-zero and the exception flags match hardware, and an unmasked exception stops the program. In round-to-nearest with every exception masked, f64 add, subtract, multiply, divide and square root still run on doubles when operands and result are far from the subnormal and overflow ranges, and an exact error term sets the inexact flag; anything else goes through `Float` exactly, which is slower.
- Memory is one `buffer`, 1 MiB by default. Data starts at `0x1000`, and `sp` starts at the top. A load or store below `0x1000` (so a null pointer) or past the end of memory stops the program with the faulting address. On x86-64, .rodata is read-only: a store into it stops the program, as it would segfault on hardware, and the optimizer folds loads from it into constants. RISC-V treats `.rodata` as data.
- Code addresses start at `0x80000000` and aren't backed by memory. Labels have real addresses, so `ret`, function pointers and jump tables work.
- RISC-V: `ra` starts at 0, so returning from `main` ends the program with `a0` as the exit code.
- x86-64: `rsp` starts 8 bytes below the top, pointing at a zero return address, so `ret` from `main` ends the program with the low 32 bits of `rax` as a signed exit code. A program with `_start` begins 8 bytes lower, 16-byte aligned, at a zero `argc`, as on Linux.
- The runtime yields every 10,000 blocks so a long loop doesn't trip Roblox's script timeout. A loop runs in one function for up to 64 turns per call, and each turn counts as a block. Entered at its first block, a loop runs as plain Luau: branches that meet again become `if`/`else`, the jump back is `continue`, and a turn is one pass. Jumping into any other block of a loop enters that same function, which runs one block per turn until it reaches the first again. Only blocks that can be entered that way get an entry: one jumped to from outside the loop, or one whose address the program takes (a jump table, a function pointer, a return address). An error names the block the runtime last called, which for a loop or for code after a branch is where that block starts.

## Syscalls

RISC-V: put the number in `a7` and the arguments in `a0`–`a3`, then `ecall`. Results come back in `a0`.

x86-64: put the number in `rax` and the arguments in `rdi`, `rsi`, `rdx`, `r10`, then `syscall`. Results come back in `rax`.

| RISC-V | x86-64 | Call | Arguments |
|---|---|---|---|
| 64 | 1 | `write` | fd (1 or 2), pointer, length |
| 93 | 60, 231 | `exit` | code |
| 0x1000 | 0x1000 | `wait` | milliseconds |
| 0x1001 | 0x1001 | `find` | path pointer, path length; returns a handle, or 0 if missing |
| 0x1002 | 0x1002 | `getnum` | handle, name pointer, name length, pointer to write an f64 |
| 0x1003 | 0x1003 | `setnum` | handle, name pointer, name length, pointer to an f64 |
| 0x1004 | 0x1004 | `setvec3` | handle, name pointer, name length, pointer to three f64s |

Paths are dot-separated and start from `game`, for example `Workspace.LasmPart`. A handler in the `bridge` run option is called as `handler(args, mem, store)`; `store(addr, size)` checks that the program may write there and returns `addr`.

## Supported RISC-V

All of RV32I and RV32M, plus the common pseudo-instructions (`li`, `la`, `lla`, `mv`, `call`, `tail`, `ret`, `j`, `jump`, `beqz` and friends, `sltz`, `sgtz`, and `lw`/`sw` with a symbol).
- `fence`, `fence.i`, `fence.tso`, `pause` and `wfi` do nothing; `ebreak` and `unimp` stop the program with an error.
- A: `lr.w`, `sc.w` (succeeds at the address the last `lr.w` reserved, once) and every `amo*.w`, with or without `.aq`/`.rl`.
- Zba, Zbb and Zbs: `sh1add sh2add sh3add`, `andn orn xnor clz ctz cpop min max minu maxu sext.b sext.h zext.b zext.h rol ror rori orc.b rev8`, `bset bclr binv bext` and their `i` forms.
- Zicsr and Zicntr: the `csr*` instructions and `rdcycle`/`rdtime`/`rdinstret` (and their `h` forms). `rdtime` reads microseconds since the program started. `rdcycle` and `rdinstret` count the instructions run before them as the assembler would emit them before linker relaxation (`la`, `call`, `tail`, a load or store of a symbol, and an `li` that needs `lui` and `addi` count two), as if each took a cycle; only a program that reads them pays for the counting, three operations per block run.
- C: the `c.` mnemonics, each expanded to the instruction it stands for.
- F and D: loads and stores, arithmetic, `fsqrt fmin fmax`, the four fused multiply-adds, sign injection (`fmv fneg fabs`), `feq flt fle` (and `fgt fge`), `fclass`, every `fcvt` and `fmv.x.w`/`fmv.w.x`, with static rounding modes, plus Zfa's `fmvh.x.d` and `fmvp.d.x`. Results follow RISC-V: a NaN result is the canonical NaN, `fmin`/`fmax` return the number when one operand is NaN and order -0 below +0, conversions to integers saturate, and f32 values are NaN-boxed: an f32 operand whose high word isn't all ones reads as the canonical NaN, except in the moves and stores (`fmv.x.w`, `fsw`). A program that reads or writes `fflags`, `frm` or `fcsr` (or uses `frflags`, `fsrm` and the other pseudos) gets the dynamic rounding mode and the exception flags; others round to nearest and skip tracking.
- Zfa: `fround` and `froundnx`, besides the two moves above.
- `clang -S` output for RV32 builds as is, soft-float (`ilp32`) or with F and D (`ilp32d`). `memcpy memmove memset memcmp strlen`, the stack protector's `__stack_chk_guard` and `__stack_chk_fail`, libgcc's 64-bit divides and soft-float helpers (`__adddf3`, `__fixdfdi`, `__floatundisf`, the comparisons and the rest), `sqrt fabs fmin fmax floor ceil trunc rint lrint fma` with their `f` forms, and `fesetround fegetround fetestexcept feclearexcept` link a small built-in version when called or referenced. The float functions take their arguments in float registers when the program uses any, or its `.attribute arch` has F or D, and in integer registers otherwise; `--float-abi ilp32` or `ilp32d` picks one, as an `-march=rv32imafd -mabi=ilp32` build needs. Soft-float helpers round by `frm` and raise the flags as the F and D instructions do.

`%hi`/`%lo` and `%pcrel_hi`/`%pcrel_lo` relocations work. Symbols take a constant offset (`msg+4`, `%lo(table-8)`), and numeric local labels work the GNU way (`1:` defined as often as you like, referenced as `1b` or `1f`). Directives: `.text .data .rodata .bss .section .byte .half .word .quad .float .single .double .ascii .asciz .string .zero .space .comm .lcomm .align .p2align .balign` and their aliases; bookkeeping directives that `clang -S` emits (`.type .size .file .attribute .addrsig .cfi_*` and the like) are ignored, and note and debug sections are dropped.

Each source instruction takes one 4-byte slot, pseudo-instructions included. Code that computes offsets between instructions by hand can come out wrong.

## Supported x86-64

AT&T syntax by default; `.intel_syntax noprefix` switches to Intel and `.att_syntax` switches back. The output of `gcc -S` at `-O0` to `-O3` and `-Os` builds as is, in either syntax.

- Integer instructions: `mov` and its sign and zero extensions, `lea`, `add sub adc sbb and or xor not neg inc dec cmp test`, `imul mul div idiv`, the shifts and rotates, `bts btr btc` with an immediate bit, `popcnt`, `crc32`, `cbw` to `cqo`, `push pop xchg leave`, `call jmp ret`, and every `jcc`, `setcc` and `cmovcc`. Dividing by zero, or a quotient that doesn't fit, stops the program with "divide error".
- String instructions `movs stos lods cmps scas`, alone or with `rep`, `repe` and `repne`. `std` makes them walk backward and `cld` forward again.
- SSE floats: `add sub mul div min max sqrt` in their `sd ss pd ps` forms, `and andn or xor` in `pd ps` forms and `pand pandn por pxor`, the moves `movsd movss movapd movupd movaps movups movdqa movdqu movq movd`, the shuffles `unpcklpd unpckhpd unpcklps unpckhps movlhps movhlps shufps shufpd pshufd movddup movshdup movsldup`, scalar and packed conversions (`cvtsi2sd`, `cvttsd2si`, `cvtdq2pd`, `cvtps2pd`, `cvttps2dq` and the rest), `ucomisd ucomiss comisd comiss`, `cmpsd cmpss cmppd cmpps` with an immediate or a named predicate (`cmpltsd`), `roundsd roundss roundpd roundps`, `rcpps rcpss rsqrtps rsqrtss` (bit for bit what Intel CPUs return), and `ldmxcsr stmxcsr` for the rounding mode, FTZ, DAZ, exception flags and masks.
- AVX: the `v` forms of all of the above on `xmm` and `ymm` registers, with three operands and the 32 compare predicates, plus `vzeroupper vzeroall`, `vbroadcastss vbroadcastsd vbroadcastf128`, `vextractf128 vinsertf128 vperm2f128` and `vpermilps vpermilpd vpermpd`. A VEX instruction on `xmm` zeroes the upper half of its `ymm`; a legacy SSE one keeps it.
- Integer SIMD from SSE2 to SSE4.1 and AVX2 on `xmm` and `ymm`: add, subtract and their saturating forms, the multiplies (`pmullw pmulld pmulhw pmulhuw pmulhrsw pmuludq pmuldq pmaddwd pmaddubsw`), compares, min and max, `pabs psign pavg psadbw`, shifts by an immediate, a register or per element (`vpsllvd` and friends), byte shifts, `pack* punpck* pshufb palignr pshuflw pshufhw`, horizontal adds, `pmovsx* pmovzx*`, blends, `pinsr* pextr*`, `pmovmskb movmskps movmskpd`, `ptest vtestps vtestpd`, `phminposuw`, `mpsadbw`, the SSE4.2 string compares `pcmpestri pcmpestrm pcmpistri pcmpistrm` (with `jcc` on the flags they set), the AES rounds `aesenc aesenclast aesdec aesdeclast aesimc aeskeygenassist` and `pclmulqdq` (with VAES and VPCLMULQDQ on `ymm`), `vpbroadcast*`, the masked moves `maskmovdqu vmaskmovps vmaskmovpd vpmaskmovd vpmaskmovq` and the AVX2 gathers `vgatherdps vgatherdpd vgatherqps vgatherqpd vpgatherdd vpgatherdq vpgatherqd vpgatherqq` (masked-out elements never touch memory), `vpermd vpermps` and register-controlled `vpermilps vpermilpd`. Also `haddps hsubps addsubps dpps insertps extractps` and their `pd` forms, and the non-temporal moves.
- FMA3: `vfmadd vfmsub vfnmadd vfnmsub` in their 132, 213 and 231 orders for `sd ss pd ps`, and `vfmaddsub vfmsubadd` for `pd ps`.
- `memcpy memmove memset memcmp strlen __stack_chk_fail`, the `__*_chk` variants, `sqrt fabs fmin fmax` with their `f` forms, `floor ceil trunc rint lrint`, `fma fmaf` and `fesetround fegetround fetestexcept feclearexcept` link a small built-in version when called or referenced. Any other undefined symbol is an error; lasm links no libc.
- Data: `.byte .short .long .quad` and their aliases, `.float .single .double` with decimal literals (`1.5`, `-2e-3`), `.ascii .asciz .string`, `.zero .skip .space` and the alignments.
- `%fs:N` addresses a 64-byte block, so GCC's stack protector works. `@PLT` is ignored and `@GOTPCREL` loads give the symbol's address.
- Flags are computed only where something reads them. A read after a label or `call` sees flags saved for it: in a program with such a read, every instruction whose flags can reach a label, jump, `call` or `ret` packs CF, ZF, SF, OF and PF into a word. A read the producer's inputs and result can't answer in straight-line code (CF after `inc`, `dec` or a shift, anything after `mul`, rotates or `bts`) uses that word too. `mul` and `imul` save CF and OF, shifts save every flag, rotates and `bts btr btc` save CF and keep the rest, and `inc` and `dec` keep CF. Flags after `div` are undefined on x86 and are saved clear.

## Layout

```
crates/lasm-ir       shared IR and error type
crates/lasm-asm      line type and assembler groundwork every ISA parses into
crates/lasm-riscv    RISC-V parser and lowering
crates/lasm-x86      x86-64 parser (AT&T and Intel) and lowering
crates/lasm-codegen  IR to Luau
crates/lasm          the CLI
runtime/             Luau runtime, used by generated modules
studio/              Studio script that runs the programs
tests/programs/      end-to-end programs and their expected output; x86_64/c holds C sources and their gcc output
```

## Tests

```sh
cargo test --workspace             # Rust tests and end-to-end programs (needs lune)
lune run runtime/tests/run-tests   # runtime unit tests
stylua --check runtime studio
selene runtime
```
