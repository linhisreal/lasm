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

## Build errors as JSON

`lasm build --json` prints:

```json
{"file":"fib.s","arch":"x86-64","problems":[{"line":3,"col":10,"title":"Unknown label on line 3","message":"undefined symbol `prnt` (lasm links no libc)","help":"did you mean `print` (line 30)?"}]}
```

`help` is `null` when there's no substitute. `col` counts characters from 1, and `line` is 0 for an error inside lasm's built-in prelude.
