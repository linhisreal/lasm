# Runtime

- Each block is a Luau function keyed by its address, and returns the address to run next.
- Registers are unsigned 32-bit numbers in Luau locals. x86-64 and AArch64 registers are two words, low first. AArch32's `rN` is the low word of AArch64's `xN`.
- A divide that traps raises `lasm: divide error: <dividend> / <divisor>, <signed|unsigned> <bits>-bit quotient`, in hex. An unmasked float exception raises `lasm: floating-point exception: <codes>`, from IE DE ZE OE UE PE.
- Memory is one 1 MiB `buffer`. Data starts at `0x1000`, code at `0x80000000` (not in memory). Accesses below `0x1000` or past the end trap. x86-64 `.rodata` is read-only.
- ARM code that does arithmetic on `pc`, AArch64 code with data in `.text`, and code that reads its own instructions are laid out at the end of the data image instead, with the sizes and machine code GNU `as` gives them. That part of memory is read-only.
- `copies`, in ARM programs that read their own code and jump through registers, lists for each entry the bytes its code covers. A jump to memory that isn't an instruction runs the entry whose bytes are the same there; the runtime compares them at every such jump.
- `rewrites`, in ARM programs that may run code they write, has `code`, the bytes each entry runs as pairs of first address and end, `odd`, the ranges of Thumb code, and `za`, where SME's `za` is, with `zt0` after it, if the program uses them. `Unseen.luau` takes a block out of use when a store changes its bytes and runs such code with `ArmCode.luau`. If such code turns streaming mode on in a program without `za`, the program's own code is interpreted too until it ends, so that NEON stops it. `blocks` then also sets `rt.save` and `rt.load`, which move registers between its locals and `r`.
- `tags` is true in AArch64 programs that use memory tags. Then `rt.Tags` keeps a tag for every 16 bytes, and generated code calls `tags.check` before each load and store.
- `signed` is true in AArch64 programs that sign pointers. Generated code then calls `rt.pointer` where the upper word of an address isn't zero, and that stops the program if bits 55:32 of the sum are set.
- `vector`, in AArch64 programs with SVE vectors longer than 128 bits, is their size in bytes, 32 to 256. Registers then take 16 slots for each byte instead of 290. With `resizes`, for vectors over 256 bits and programs that change their length with `prctl`, generated code calls `rt.step(code)` for each SVE and SME instruction: it runs the machine instruction `code` on `r`, where the registers it names were stored before the call and are read back after it. `za` is then the address of SME's storage. In x86-64 programs that use AVX-512 it is 64: registers take 1024 slots instead of 260, and `rt.Vector` (`Avx512.luau`) has a function for each kind of lane-by-lane work. x86-64 programs find AMX's tiles there too, as the `tile_` functions (`Tiles.luau`). In RISC-V programs that use vectors it is 16 to 256, and `rt.Vector` (`Vector.luau`) holds the vector registers, `vl` and `vtype`, made anew for each run. Generated code calls one of its functions for each vector instruction.
- Returning to address 0 exits: `a0` on RISC-V, low 32 bits of `rax` on x86-64, low 32 bits of `x0` on AArch64, `r0` on AArch32.
- Floats are stored as IEEE bit patterns. Common float ops run inline on doubles and the rest call `Float`. RISC-V programs get `RiscvFloat`, which gives the canonical NaN. AArch64 and AArch32 programs get `ArmFloat`: a NaN result is the first signaling NaN operand quieted, else the first quiet one, else the positive default NaN; `min` and `max` return a NaN operand, and with bit 6 of the control word a number beats a quiet NaN (`fminnm`, `fmaxnm`). x86-64 programs keep the x87 and MMX registers in `rt.Extended`, made anew for each run, and `Extended.luau` works on them with 64-bit mantissas. Integer vector ops call `Simd` and 64-bit math calls `Int64`.
- The runtime yields every 10,000 blocks, and a loop runs at most 64 turns per call.
- Each module carries a `debug` table: the file name, each block's first and last source line, the source text (left out with `--no-comments`) and the text labels. Generated code never reads it; crash dumps do.
- When a program traps, `Runtime.run` passes a crash dump to `report(text)` if you gave one, then raises a short error that ends with the file, lines and label, such as `(fib.s:32-35, print_u64)`. Set `color` to get it with terminal colors. `maxTurns` stops a program after that many blocks.
- `syscalls(text)` in the run options gets one line per system call, and the result has `turns`, `yields`, `written` (bytes printed) and `from` (the block the program ended in) next to `exitCode`.
- Files live in memory. `files` in the run options gives the first ones, as text by path, and `files` in the result holds all of them as the program left them. Folders on the way to a first file exist from the start, as does `/tmp`, and the program starts in `/`. It owns every file and is not root, so a file's mode is checked as on Linux. There are no links. `stdin()` in the options returns the next piece of the input, and nil or "" at its end; without it the input is empty.
- A `--debug` build keeps every register in `r`, sets `rt.position()` to the running instruction, and adds `build = "debug"`, `source` (address → line), `calls` (addresses of call instructions), `roles`, `names` (a register's first slot → its name) `accesses` (address → `{ base, index, scale, offset, set }`), `divides` (address → `{ dividend, divisor, set }`, register slots) `floats` (address → `{ bits, args }`, the operand registers' first slots), `dataLabels` (address → name) and `floatViews` (block → `{ instruction, register slot, "f64" | "f32" | "int" }` for each float register an instruction writes) and, on x86-64, `flags` (`{ slot, bit names }`, the saved CF ZF SF OF PF that every flag-setting instruction writes in a debug build) to `debug`. It skips the optimizer and loop regions, so the runtime sees every call. Its crash dump names the exact line and adds the cause, the backtrace, the registers and the stack.

## Syscalls

On RISC-V the number goes in `a7` and arguments in `a0` to `a3`, then `ecall`; the result comes back in `a0`. On x86-64 the number goes in `rax` and arguments in `rdi rsi rdx r10`, then `syscall`; the result comes back in `rax`. `int 0x80` takes the i386 number (`write` = 4, `exit` = 1 or 252, `brk` = 45, `munmap` = 91, `mprotect` = 125, `mremap` = 163, `mmap2` = 192) in `eax` and arguments in `ebx ecx edx esi edi ebp`. AArch64 uses the RISC-V numbers: the number goes in `x8` and arguments in `x0` to `x3`, then `svc #0`; the result comes back in `x0`. AArch32 uses its own Linux numbers: the number goes in `r7` and arguments in `r0` to `r3`, then `svc #0`; the result comes back in `r0`.

| RISC-V, AArch64 | x86-64 | AArch32 | Call | Arguments |
|---|---|---|---|---|
| 64 | 1 | 4 | `write` | fd, pointer, length |
| 63 | 0 | 3 | `read` | fd, pointer, length; 0 is the input, from `stdin` in the run options |
| 56 | 257 | 322 | `openat` | folder, path, flags, mode; the lowest free fd |
| | 2 | 5 | `open` | path, flags |
| 57 | 3 | 6 | `close` | fd |
| 62 on AArch64 | 8 | 19 | `lseek` | fd, offset, whence |
| 62 on RISC-V | | 140 | `llseek` | fd, high and low half of the offset, pointer to the 64-bit result, whence |
| 35 | 263 | 328 | `unlinkat` | folder, path, flags (0x200 removes a folder) |
| | 87 | 10 | `unlink` | path |
| 276, and 38 on AArch64 | 264, 316 | 329, 382 | `renameat`, `renameat2` | folder, path, new folder, new path |
| | 82 | 38 | `rename` | path, new path |
| 37 | 265 | 330 | `linkat` | folder, path, new folder, new path, flags (0x400 follows a symbolic link) |
| | 86 | 9 | `link` | path, new path |
| 36 | 266 | 331 | `symlinkat` | the path to put in the link, folder, path |
| | 88 | 83 | `symlink` | the path to put in the link, path |
| 78 | 267 | 332 | `readlinkat` | folder, path, buffer, length |
| | 89 | 85 | `readlink` | path, buffer, length |
| 34 | 258 | 323 | `mkdirat` | folder, path, mode |
| 61 | 217 | 217 | `getdents64` | folder, buffer, length; entries come in the order of their names |
| 291 | 332 | 397 | `statx` | folder, path, flags, mask (ignored), buffer |
| 48, 439 | 269, 439 | 334, 439 | `faccessat`, `faccessat2` | folder, path, mode |
| 53, 52 | 268, 91 | 333, 94 | `fchmodat`, `fchmod` | folder and path, or fd; mode |
| 45, 46 | 76, 77 | 92, 93 | `truncate`, `ftruncate` | path or fd, length (two registers on RISC-V) |
| 49, 50 | 80, 81 | 12, 133 | `chdir`, `fchdir` | path or fd |
| 17 | 79 | 183 | `getcwd` | buffer, length |
| 23, 24 | 32, 292 | 41, 358 | `dup`, `dup3` | fd, new fd |
| 166 | 95 | 60 | `umask` | mode |
| | 83, 84, 21, 90, 33 | 39, 40, 33, 15, 63 | `mkdir`, `rmdir`, `access`, `chmod`, `dup2` | as on Linux |
| 93 (and 94 on AArch64) | 60, 231 | 1, 248 | `exit` | code |
| 214 | 12 | 45 | `brk` | the new end of the heap, or 0 to ask; the heap starts after .bss |
| 222 | 9 | 192 | `mmap` | address, length, ignored, flags; anonymous memory only, in whole pages |
| 215 | 11 | 91 | `munmap` | address, length; the pages are handed out again, and using them before that stops the program |
| 216 | 25 | 163 | `mremap` | address, old length, new length, flags (`MREMAP_MAYMOVE`, `MREMAP_FIXED` and `MREMAP_DONTUNMAP`), new address |
| 226 | 10 | 125 | `mprotect` | address, length, protection: with `PROT_NONE` any use of the pages stops the program, without `PROT_WRITE` any store does (`mmap` takes the same); on ARM also whether `.text` may be written, in programs with `rewrites` |
| 167 on AArch64 | | | `prctl` | 50, 51, 63 and 64 set and read the SVE and SME vector lengths. A program without `resizes` stops if it asks for another one. 55 and 56 are the tagged address mode, in programs that use memory tags. Others return EINVAL |
| 167 on RISC-V | | | `prctl` | 74, 75 and 76 read, set and lock the shadow stack (64 KiB), 80 and 81 read and set landing pads, with Linux's arguments. Others return EINVAL. The program has to name the number 167 |
| 453 on RISC-V | | | `map_shadow_stack` | address, length, flags (1 stores a token at the top). The program has to name `prctl`'s number too |
| 113 on AArch64, 403 on RISC-V | 228 | 263, 403 | `clock_gettime` | clock, pointer to seconds and nanoseconds, which are 64-bit each except for 263. Clocks 0, 5 and 11 give the date, the others the time since the program started |
| | | 0xF0002 | `cacheflush` | does nothing and returns 0 |
| | 158 | | `arch_prctl` | moves or reads the bases of `%fs` and `%gs`, and grants AMX's tiles (0x1023 with 18), unless the number is a constant that is not 158 |
| 0xFFC | 0xFFC | 0xFFC | `strxfrm` | locale name, text, buffer, its length, bytes of a character (1 for UTF-8, 4 for `wchar_t`); for the C library, as the next one |
| 0xFFD | 0xFFD | 0xFFD | `strcoll` | locale name, two texts, bytes of a character; returns -1, 0 or 1 |
| 0x1000 | 0x1000 | 0x1000 | `wait` | milliseconds |
| 0x1001 | 0x1001 | 0x1001 | `find` | path pointer, length; returns handle or 0 |
| 0x1002 | 0x1002 | 0x1002 | `getnum` | handle, name pointer, name length, f64 out pointer |
| 0x1003 | 0x1003 | 0x1003 | `setnum` | handle, name pointer, name length, f64 pointer |
| 0x1004 | 0x1004 | 0x1004 | `setvec3` | handle, name pointer, name length, pointer to three f64s |

The memory calls share what lies between .bss and 64 KiB below the stack pointer. The heap grows up from the start, and mappings go in the upper half first. New memory is zero. Memory it gave back, or limited with `mprotect`, stops the program when used against that; a call that reads such memory gives EFAULT. After that, accesses above the first such page take a slower check. Nothing stops a program from using memory it never asked for.

Paths start from `game`, e.g. `Workspace.LasmPart`.
