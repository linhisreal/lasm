# Dumps

Everything lasm prints about a program, such as build errors and crashes, uses one format.

- The first line is a mark, the file and a verb, then the arch and build: `✕ fib.s didn't build  x86-64 · 2 problems`.
- Each problem starts with `error:` and a `-->` line saying where. Source lines follow as `NN │ text`, with `▶` on the bad one.
- A `hint:` line appears only when lasm knows what to change.
- Sections have lowercase headings and come in a fixed order. An empty section is left out.
- Addresses and raw values are lowercase hex with `0x`. Counts are decimal.
- Color is used only on a terminal, and only when `NO_COLOR` is unset; `FORCE_COLOR` turns it on anywhere. `run-program` can only tell a terminal on Linux. Studio's Output gets plain text. The text reads the same without color. In a crash dump the bad line is bold and the lines around it dim, addresses are cyan, labels green, registers named in the cause bold red, and in the memory bar data is blue and stack green. `lasm dump` dims the gutter, colors addresses cyan and targets and labels green, and in `passes` added lines green and removed ones red.
- Output is the same every time for the same input: no times, and no paths but the one you passed.

## Build errors

```
✕ fib.s didn't build  x86-64 · 2 problems

error: undefined symbol `prnt` (not in lasm's C library either)
  --> line 3
    2 │ movq $10, %rdi
  ▶ 3 │ call prnt
    4 │ movq %rax, %rdi
  hint: did you mean `print` (line 30)?

error: unknown instruction `stc`
  --> line 8
  ...

ignored 7 no-op directives
```

The last line counts directives such as `.cfi_*`, `.file` and `.globl` that lasm skips.

## Crashes

When a program traps, `run-program` prints:

```
✕ trap.s crashed  riscv32

error: 4-byte access at 0x00000000, below the start of data
  --> lines 5–11, in main

      5 │ li a0, 1
      ...
     11 │ lw a0, 0(zero)

note: build with --debug for the exact line, cause and backtrace
```

A normal build knows which block failed, not which line in it, so it lists the block's lines.

A `--debug` build knows the line, and adds the cause, the backtrace, the registers and the stack:

```
✕ crash.s crashed  x86-64 · debug build

error: 1-byte write at 0x00201017, past the end of memory (0x00100000)
  --> line 28, in print_u64

     27 │ leaq digits+23(%rip), %rsi
  ▶  28 │ movb $10, 0x200000(%rsi)
     29 │ movq %rdi, %rax

cause
  address = 0x200000 + rsi

      0x200000     offset
    + 0x001017     rsi (set on line 27)
    ──────────
      0x201017     1 MiB past the end of memory

  memory  0x000000 █░░░░░░░░░░░░░░░░░██ 0x100000 ┄┄┄ ✕ 0x201017
                   ^ data            ^ stack         ^ here

  hint: check the offset; rsi already points into data

backtrace
  main
  ├─ fib(10)         line 6   returned 55 (177 calls)
  └─ print_u64(55)   line 8   crashed at line 28

registers (nonzero)
  rax  0x37      55          return value
  rsi  0x1017    digits+23   2nd argument
  ...
  flags  cf ZF sf of PF

stack
  rsp+0  0x80000014   return to main after line 8
  rsp+8  0x0
```

- For a bad address, cause shows the address arithmetic only when it gives exactly the address that failed. With one register and no offset it is one line: `address = rdi = 0x200000, 1 MiB past the end of memory`.
- For a divide error, cause shows the dividend and divisor and the registers that held them:

```
cause
  unsigned divide

      edx:eax  0x100000007  dividend
    ÷ ecx      0x1          divisor (set on line 5)

  hint: edx isn't 0; xorl %edx, %edx before divl
```

- For a float exception, cause shows MXCSR and the operand registers as numbers and bits.
- On x86-64, `flags` shows CF ZF SF OF PF as the last flag-setting instruction left them: upper case for set, lower case for clear. A debug build saves them after every such instruction; a normal build doesn't pay for that. AArch64 dumps leave NZCV out, since a fused compare and branch never writes it.
- `stack` shows up to 8 words from the stack pointer up, naming return addresses and data labels. A run of zero words is one row.
- An address that went below 0 or past 4 GiB says so; lasm keeps its low 32 bits. A 64-bit x86 register shows all 64 bits.
- A crash in the prelude names the prelude function and the line of yours that called it.
- The memory bar has 20 cells: `█` for data and the top 64 KiB of stack, `░` for the rest. An address past the end shows after `┄┄┄`.
- backtrace is a tree under the function the program started in, each call with the line it was made on. The crash is always the last row; a crash in a function after its calls returned gets a row of its own. It follows real calls and returns, not label changes. Calls from one caller to one function in a row share a line with a count, and so do a function's calls to itself. Only the first argument and the last return value are shown. It keeps the last 64 lines and says when older ones were dropped.
- A `hint:` appears only when one of a few rules matches: a null pointer, one pop too many (debug builds, off the stack pointer), a store into .rodata or .text, a read of an instruction that isn't in memory, an offset larger than memory, a native ELF jump target, a Linux call lasm doesn't have, an x86 divide whose rdx/edx wasn't cleared or sign-extended, or an x86 float exception (which MXCSR bit masks it).
- A register that points into data shows `label+N` in place of its decimal value.
- A float register that isn't zero is read the way the last instruction before the crash in its block wrote it: f32 lanes after a single-precision op, hex words after a packed integer op, and otherwise a double when the low two words make a normal one, else hex words. An AArch64 `v` register is all four words.

## Exit and system calls

`run-program --syscalls --stats` logs each call, then sums up the run:

```
lines 7–14  write  "hello\n" to stdout                     → 6 bytes
lines 7–14  exit   with code 0
✓ hello.s finished  riscv32

  exit code 0, ended in _start on line 14
  printed 6 bytes · ran 1 block
```

- A debug build gives the exact line; a normal build gives the block's lines.
- Strings show at most 24 characters, then `…`.
- A failed call ends in `→ error EBADF` (or the number), and a call lasm doesn't have prints as `syscall 9(0, 8192, 3)  → not supported`.

## Compile-time views

`lasm dump` prints one headline, then each view asked for:

```
fib.s compiled  x86-64 · -O2 · 16 lines → 6 blocks → 36 Luau ops

fib  block 1 of 4 · starts here because main calls it
      6 │ cmpq $2, %rdi       │
      7 │ jl 1f               │ return 0x80000013
        next: block 2
```

- listing: each block's source lines with the Luau they became. The heading says why the block starts there (the program starts here, a function calls it, a jump table points here, a call returns here, it's a jump target, or a branch falls through here). Code that belongs to no line, such as a loop's header, comes before the first line. The prelude and lasm's startup code come last, under `built-in prelude`.
- ir: the same layout with IR ops, registers by name and temps as `t170`.
- cfg: blocks by function, each as `address  lines  → targets  kept: reason`, then a Loops section for loops that run as one function or jump back to themselves.
- cfg-dot: Graphviz input. When it's the only view, the headline is a `//` comment.
- passes: op and block counts after each pass that changed something, with a bar for the op count, then each changed block as a diff: a header with the pass, function, block and `+N −N`, then the `−` and `+` IR lines with their old and new op numbers and two unchanged lines around each change. `⋯` marks lines left out.
- data: the memory map, a hexdump of .data and .rodata with labels marked under their first byte, and the data symbols with their sizes and the source lines that name them. A size runs to the next label, so it can include padding.

With `--json`, the views come as `{"file","arch","views":{"listing":[…],"ir":[…],"cfg":[…],"cfg-dot":"…","passes":[…],"data":{"memory":[…],"symbols":[…]}}}`, keyed as in the text. `listing-ir` and `ir` give one `"ir"` key. A listing or IR block has `preamble` (code before its first source line), `lines` and `closing` (code after its last, such as a loop's close). A passes row has `changes`, each a block with its `diff` of `{"mark","op"}`, `before`/`after` op counts when too big to compare, or `removed`. A symbol has `lines`, the source lines that name it. An unknown `--only` label prints `{"file","arch","error"}` and exits 1.

## Build errors as JSON

`lasm build --json` prints:

```json
{"file":"fib.s","arch":"x86-64","problems":[{"line":3,"col":10,"title":"Unknown label on line 3","message":"undefined symbol `prnt` (not in lasm's C library either)","help":"did you mean `print` (line 30)?"}]}
```

`help` is `null` when there's no substitute. `col` counts characters from 1, a problem in an included file has its name in `file`, and `line` is 0 for an error inside lasm's built-in prelude.
