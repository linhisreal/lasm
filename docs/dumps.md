# Dumps

Everything lasm prints about a program, such as build errors, uses one format, so a dump reads from top to bottom.

- The first line is a mark, the file and a plain verb, then the arch and build: `✕ fib.s didn't build  x86-64 · 2 problems`.
- Sections have plain headings and come in a fixed order. A section with nothing in it is left out.
- Source lines print as `NN │ text`, and `▶` marks the line the problem is on.
- Sentences describe what went wrong in terms of the program, not lasm's internals.
- An `Instead:` line appears only when lasm knows a substitute.
- Addresses and raw values are lowercase hex with `0x`. Counts are decimal.
- Color is used only on a terminal, and only when `NO_COLOR` is unset. The text reads the same without it.
- Output is the same every time for the same input: it has no times and no paths other than the one you passed.

## Crashes

When a program traps, `run-program` prints what happened and where:

```
✕ trap.s crashed  riscv32

What happened
  A word was accessed below the start of data, at 0x00000000.

Where
  somewhere in lines 5–11, in main

      5 │ li a0, 1
      ...
     11 │ lw a0, 0(zero)
```

A normal build knows which block failed, not which line in it, so it lists the block's lines.

A `--debug` build knows the line, and adds why the address was bad, the calls that led there and the nonzero registers:

```
✕ crash.s crashed  x86-64 · debug build

What happened
  A byte was written outside memory.

Where
  line 28, in print_u64

     27 │ leaq digits+23(%rip), %rsi
  ▶  28 │ movb $10, 0x200000(%rsi)
     29 │ movq %rdi, %rax

Why
  The address is 0x200000 + rsi:

      0x200000     the offset written in the line
    + 0x001017     rsi, set on line 27
    ──────────
      0x201017     1 MiB past the end of memory

  memory  0x000000 █░░░░░░░░░░░░░░░░░██ 0x100000   ✕ 0x201017
                   ^ data            ^ stack       ^ here

  Likely fix: the offset. rsi already points into data.

How it got there
  main        line 6    calls fib(10)
  fib                   ran 177 times, returned 55
  main        line 8    calls print_u64(55)
  print_u64   line 28   crashed

Registers  nonzero only
  rax  0x37      55     return value
  ...
  flags  zero, parity set · carry, sign, overflow clear

532 blocks ran
```

- For a bad address, Why appears only when the instruction's address arithmetic gives exactly the address that failed.
- For a divide error, Why shows the dividend and divisor, the registers that held them and the line that set the divisor:

```
Why
  The quotient of an unsigned divide doesn't fit in 32 bits:

      edx:eax  0x100000007  the dividend
    ÷ ecx      0x1          the divisor, set on line 5

  Likely fix: the dividend's high half, edx, isn't 0; clear it with xorl %edx, %edx before an unsigned divide.
```

- For a float exception, Why shows MXCSR and the operand registers as numbers and bits.
- On x86-64 the last row is the flags the last flag-setting instruction left, set ones first. A debug build saves them after every such instruction; a normal build doesn't pay for that.
- An address that went below 0 or past 4 GiB says so; lasm keeps its low 32 bits. A 64-bit x86 register shows all 64 bits.
- A crash in the prelude also shows the line of yours that called it.
- The memory bar has 20 cells: `█` for data and the top 64 KiB of stack, `░` for the rest.
- How it got there follows real calls and returns, not label changes. Calls from one caller to one function in a row share a line with a count, and so do a function's calls to itself. Only the first argument and the last return value are shown. It keeps the last 64 lines and says when older ones were left out.
- A Likely fix line appears only when one of a few rules matches: a null pointer, one pop too many (debug builds, off the stack pointer), a store into .rodata, an offset larger than memory, a native ELF jump target, a Linux call lasm doesn't have, an x86 divide whose rdx/edx wasn't cleared or sign-extended, or an x86 float exception (which MXCSR bit masks it). It sits under Why, or under What happened when there's no Why.
- A register that points into data shows `label+N` in place of its decimal value.
- A float register that isn't zero is read the way the last instruction before the crash in its block wrote it: f32 lanes after a single-precision op, hex words after a packed integer op, and otherwise a double when the low two words make a normal one, else hex words.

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
      7 │ jl 1f               │ return 0x80000014
        next: block 2
```

- listing: each block's source lines with the Luau they became. The heading says why the block starts there (the program starts here, a function calls it, a jump table points here, a call returns here, it's a jump target, or a branch falls through here). Code that belongs to no line, such as a loop's header, comes before the first line. The prelude and lasm's startup code come last, under `built-in prelude`.
- ir: the same layout with IR ops, registers by name and temps as `t170`.
- cfg: blocks by function, each as `address  lines  → targets  kept: reason`, then a Loops section for loops that run as one function or jump back to themselves.
- cfg-dot: Graphviz input. When it's the only view, the headline is a `//` comment.
- passes: op and block counts after each pass that changed something, then each changed block as `−` and `+` IR lines.
- data: the memory map, a hexdump of .data and .rodata with labels marked under their first byte, and the data symbols with their sizes and the source lines that name them. A size runs to the next label, so it can include padding.

With `--json`, the views come as `{"file","arch","views":{"listing":[…],"ir":[…],"cfg":[…],"cfg-dot":"…","passes":[…],"data":{"memory":[…],"symbols":[…]}}}`, keyed as in the text. `listing-ir` and `ir` give one `"ir"` key. A listing or IR block has `preamble` (code before its first source line), `lines` and `closing` (code after its last, such as a loop's close). A passes row has `changes`, each a block with its `diff` of `{"mark","op"}`, `before`/`after` op counts when too big to compare, or `removed`. A symbol has `lines`, the source lines that name it. An unknown `--only` label prints `{"file","arch","error"}` and exits 1.

## Build errors as JSON

`lasm build --json` prints:

```json
{"file":"fib.s","arch":"x86-64","problems":[{"line":3,"col":10,"title":"Unknown label on line 3","message":"undefined symbol `prnt` (lasm links no libc)","help":"did you mean `print` (line 30)?"}]}
```

`help` is `null` when there's no substitute. `col` counts characters from 1, and `line` is 0 for an error inside lasm's built-in prelude.
