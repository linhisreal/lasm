# Supported

`--arch` takes `riscv`, `x86-64`, `aarch64` (or `arm64`) and `armv7` (or `arm`). Output of `gcc -S` and `clang -S` builds as is.

An instruction lasm doesn't know is a build error with its line.

## RISC-V

RV32IMAFDC with these extensions:

| | |
|---|---|
| Counters and conditions | Zicsr, Zicntr, Zicond |
| Bits | Zba, Zbb, Zbc, Zbs |
| Crypto | Zbkb, Zbkc, Zbkx, Zkn, Zks |
| Floats | Zfa, Zfh, Zfbfmin |
| Compressed | Zcb, Zcmp, Zcmt |
| Atomics | Zabha, Zacas, Zalasr, Zawrs |
| Control flow | Zicfilp, Zicfiss, Zimop, Zcmop |
| Vectors | V, Zvfh, Zvfbfmin, Zvfbfwma, Zvbb, Zvbc, Zvkn, Zvks, Zvkg |

- The ABI is `ilp32`, `ilp32f` or `ilp32d`.
- Landing pads and the shadow stack do nothing until the program turns them on with `prctl`, as on Linux.
- Vector registers are 128 bits, up to 2048 with `--vector-bits`.
- Elements past `vl` and masked-off elements always keep their value, whatever `ta` and `ma` say.
- 64-bit vector indexes are build errors. RV32 doesn't have them.

## x86-64

AT&T and Intel syntax.

- Integer and string instructions, BMI1, BMI2, ADX, POPCNT, LZCNT
- x87 and MMX
- SSE to SSE4.2, AVX, AVX2, FMA3, F16C, AVX-VNNI
- AVX-512: F, CD, BW, DQ, VL, IFMA, VBMI, VBMI2, VNNI, BITALG, VPOPCNTDQ, VP2INTERSECT, BF16, FP16, and Xeon Phi's ER, PF, 4FMAPS and 4VNNIW
- AMX: tiles, int8, bf16, fp16, complex, fp8, tf32, transpose, movrs
- AES-NI, PCLMULQDQ, SHA, GFNI

What differs from a real processor:

- `fsin`, `fpatan`, `fyl2x` and the other x87 functions can be off by one in the last place. The rest of x87 is exact.
- An unmasked x87 exception stops the program at once, not at the next x87 instruction.
- `fnstenv` gives 0 for the addresses of the last instruction and its operand.
- `rdtsc` counts nanoseconds, in steps of Luau's clock.
- `rdrand` and `rdseed` use Luau's random numbers.
- Fences, cache and prefetch instructions do nothing.

## AArch64

- Integer, floating-point and NEON instructions, and the LSE atomics
- Armv8 extensions: CRC32, AES, SHA-1, SHA-2, SHA-512, SHA-3, SM3, SM4, dot products, matrix multiply, FCMA, BF16, FP16, CSSC, MOPS
- SVE, SVE2, SVE2.1, SME and SME2
- Pointer authentication and memory tagging

Good to know:

- An exclusive store fails only if another thread had a turn since the load.
- FPCR's trap enables read as 0.
- `cntvct_el0` counts microseconds since the program started.
- Pointers are signed with fixed keys, so every run gives the same signatures. A wrong or leftover signature stops the program.
- Tag checks cover memory from `mmap` or `mprotect` with `PROT_MTE`, once `prctl` turns them on. A mismatch stops the program at that access, in the asynchronous mode too.
- `.text` may hold strings, literal pools and offset tables.

### SVE and SME

- Vectors are 128 bits, up to 2048 with `--vector-bits`. Code that asks for the length needs no change.
- `ld1ro*`, `zip1` and its kind on `.q`, and `fmmla` on `.d` need 256 bits. `zip` and `uzp` on four `.q` vectors need 512.
- `prctl` changes the length to any power of two up to `--vector-bits`. At 256 bits this needs 50 or 63 moved into `x0` in the source.
- An instruction the current mode doesn't have, such as NEON in streaming mode, stops the program.
- A system call ends streaming mode and keeps ZA, as on Linux.

## AArch32

- A32 and Thumb-2 in unified syntax, alone or mixed, and compiler output for ARMv4T and up
- The DSP instructions, with the GE and Q flags
- VFP and NEON, half precision and BF16 included
- Armv8's CRC32, AES, SHA, dot products, `vcmla`, `vjcvt`, `lda` and `stl`
- Hard-float, softfp and soft-float code

Good to know:

- An exclusive store fails only if another thread had a turn since the load.
- NEON floats treat denormals as zero and return the default NaN, as on hardware.
- FPSCR's trap enables and vector length read as 0.
- A program that names FPSCR, other than in `vmrs apsr_nzcv, fpscr`, runs its floats slower, because each one then records its exceptions.
- The timer read with `mrrc p15, 1, r0, r1, c14` counts microseconds since the program started.
- Function addresses don't have the Thumb bit.

## ARM code as data

ARM programs, 32-bit and 64-bit, may count bytes from `pc`, read their own instructions, and write new ones.

| The program | What lasm does |
|---|---|
| does arithmetic on `pc` | gives each instruction the size GNU `as` would and keeps `.text` in memory |
| reads its own code | also puts the machine code there |
| calls a copy of its code | runs the original, if the copy is unchanged and has all it needs |
| writes code | interprets it, if `mmap` or `mprotect` was asked for `PROT_EXEC` |

- lasm finds reads of code by following addresses from code labels. If it misses one, the load stops the program. Build with `--code-in-memory` then.
- An address written as a plain number doesn't work, since lasm picks where code goes.
- Changed code needs `isb` before it runs, or the `cacheflush` system call on A32.
- `.text` is read-only until `mprotect` says otherwise.
- Interpreted code runs a few million instructions a second, much slower than compiled code.
- `.inst` works for any instruction lasm has.

## C library

lasm has its own, and links only the functions a program calls. It is the same on every architecture.

| | |
|---|---|
| Strings and memory | `<string.h>`, `<strings.h>`, `<ctype.h>`, `<fnmatch.h>`, `<glob.h>`, `<wordexp.h>`, `<libgen.h>` |
| Output and input | the `printf` and `scanf` families with `%1$s`, `%m` and `%ms`, `getline`, `fgets`, `puts` and the like, the `_unlocked` functions, `freopen`, `fmemopen`, `open_memstream`, `fopencookie` |
| Files and folders | `fopen` to `fclose`, `open` to `close`, `fcntl`, `pread`, `pwrite`, `stat`, `readdir`, `mkstemp`, `realpath`, `ftw`, `nftw`, `sendfile`, `splice`, `tee`, `copy_file_range`, `memfd_create`, links, `utimensat`, `statvfs` |
| Wide characters | `<wchar.h>` and `<wctype.h>`, in UTF-8 |
| Charsets | `iconv` between all of glibc's charsets but TSCII, with `//TRANSLIT` and `//IGNORE` |
| Sockets | TCP, UDP and Unix sockets between the program's own processes and threads, TCP to the outside through the host, `getaddrinfo`, `inet_pton` and the like |
| Time | `<time.h>` with `strptime`, and every zone of the tz database |
| Locales | the C locale and glibc's 326 UTF-8 ones |
| Translations | `gettext` and the like, from `.mo` files in UTF-8 that the program is given or writes |
| Math | `<math.h>` in `float`, `double` and `long double`, and `<fenv.h>` |
| Everything else | `malloc`, `qsort`, `strtol`, `strtod`, `rand`, `getenv`, `atexit` and the like |
| Complex numbers | `<complex.h>` in `float`, `double` and `long double` |
| Regular expressions | `<regex.h>`, with glibc's extensions and submatches |
| Command lines | `getopt`, `getopt_long` and `getopt_long_only` |
| Jumps and signals | `<setjmp.h>`, and `<signal.h>` for signals from the program itself, from other processes and from its faults, with `sigwait`, `sigtimedwait`, `sigsuspend` and `pause` |
| Searching | `<search.h>`: `tsearch`, `hsearch`, `lsearch` |
| Waiting | `poll`, `ppoll`, `select`, `pselect`, `epoll`, `eventfd`, `timerfd`, `alarm`, `ualarm`, `setitimer` |
| Messages | `<err.h>`, `syslog`, `error`, `perror`, `psignal`, `strsignal`, `strerror_r` |
| The system | `uname`, `gethostname`, `getuid`, `getpwuid`, `getgrgid`, `getrlimit`, `getrusage`, `fsync`, `flock` and the like, with fixed answers: user 1000, "user", on "roblox" |
| Memory and time | `mmap`, `munmap`, `mremap`, `mprotect`, `nanosleep`, `sleep`, `sysconf` |
| Processes | `fork`, `vfork`, `exec` in all its forms, `posix_spawn`, `system`, `popen`, `pthread_atfork`, `wait`, `waitpid`, `wait3`, `wait4`, `pipe`, `pipe2`, `kill`, `getpid`, `getppid` |
| Threads | `<pthread.h>`, `<threads.h>`, `<semaphore.h>`, and C++'s `<thread>`, `<mutex>`, `<condition_variable>`, `<future>`, `<atomic>`, `<latch>`, `<barrier>`, `<semaphore>` and `<stop_token>` |
| Compiler helpers | libgcc, the counts of `--coverage` from GCC and clang, the `_chk` functions, the stack protector, `-fsanitize=undefined`, `-finstrument-functions`, `-pg` with `gmon.out`, `__builtin_cpu_supports`, `target_clones`, `__aeabi_*`, outlined atomics |
| C++ | global objects and `static` ones in functions, `new` and `delete`, `typeid` and `dynamic_cast`, exceptions, and libstdc++: streams, strings, containers, locales, `<regex>`, `<format>`, `<random>`, `<charconv>`, `<memory_resource>`, `<filesystem>`, `<chrono>` with its time zones, `<strstream>` and the rest |

- Nothing is buffered. `getchar` makes a system call for each character.
- A timer of `setitimer` goes on after `exec`, but not in a child of `fork`. `ITIMER_VIRTUAL`, `ITIMER_PROF`, `clock` and `getrusage` count the time the program runs, without its waits. All of it is user time, so the two timers are the same.
- Sockets reach this machine (127.0.0.1, `::1`, paths and abstract names) and, for TCP, what the host's [`network`](runtime.md#outside-connections) offers. Without that any other address returns ENETUNREACH, and the only host names are `localhost` and the machine's own. Nothing outside can connect to a program. Descriptors can be sent over Unix sockets.
- `syslog` sends to `/dev/log`. Unless the program listens there, the runtime adds the message to `/var/log/syslog` in the program's files and gives it to the `syslog` option.
- `iconv` replaces characters under `//TRANSLIT` as the locale does. Errors may leave a few bytes more or fewer behind than glibc in broken ISO-2022 text.
- `-pg` looks at where the program is each `yieldEvery` blocks and counts the time since then in milliseconds. The counts of calls are exact. [Usage](usage.md#profiles) shows how to read them.
- `rand` and `random` give glibc's numbers.
- Environment variables start empty, so local time is UTC until `TZ` is set.
- `fork` copies the thread that calls it, as on Linux.
- A signal from another process, SIGCHLD included, runs the program's handler between two slices of its own code, or in the middle of a wait, which then goes on with `SA_RESTART` and returns EINTR without it. It never arrives inside the C library. Each handler running gets 64 KiB of the program's memory as its stack.
- `exec`, `posix_spawn`, `system` and `popen` run the programs the host gives in the `programs` run option, scripts, and lasm's own `/bin/sh`. [Runtime](runtime.md#other-programs) says what the shell can do. Without `programs`, a program can still run itself as `/proc/self/exe`.
- `strxfrm` sorts like glibc's but gives other bytes. `strerror` and the library's other messages stay in English.
- `long double` has each architecture's own format. Its functions are slower than the `double` ones.
- A call in a C++ program that catches gets a row in a table that says how to undo it, which makes the program bigger but not slower. An exception that nothing catches prints libstdc++'s message.
- libstdc++ is built from version 13's headers, which fall under GCC's Runtime Library Exception. Programs built with the strings from before C++11's ABI (`_GLIBCXX_USE_CXX11_ABI=0`) work too.
- A handler gets SIGSEGV for a bad address or jump, SIGFPE for a division by zero on x86-64 or a float exception the program asked for, SIGILL for an illegal instruction and SIGTRAP for a breakpoint. It may leave with `siglongjmp` or `exit`. If it returns, the program stops as it would have without it, since what failed can't be tried again. `sigaltstack` works. The context it gets has the exact address of the instruction, the registers (vector ones and the floating-point control and status included) and the signal mask. The condition flags are in it too, on AArch32 with the Q, GE and Thumb bits. A program that never calls `sigaction` isn't slowed by this.
- A write to a constant faults, unless `mprotect` made it writable first.
- AArch64 code built with `-mgeneral-regs-only` gets a C library that takes floating-point values in general registers. clang 19 and newer want `-mabi=aapcs-soft` next to it. clang 18 reads a `double` from the wrong place in a variadic function compiled that way, so a program's own `va_arg(args, double)` is wrong on a real processor too. Use a newer clang, or read the bits: `((union { long bits; double value; }){ va_arg(args, long) }).value`.
- `sleep` and the like call `yield` from the run options until the time has passed.

### Threads

- Threads take turns, and in Studio long calculations run in parallel in Actors. [Runtime](runtime.md#threads) says how.
- A thread's stack is 64 KiB unless its attributes say otherwise, and comes out of the program's memory. `memorySize` makes room for more.
- A wait that no other thread is left to end returns EDEADLK.
- Every thread has its own `errno`, thread-local variables, exceptions and signal mask. `uselocale` is for all threads.
- A thread notices a cancellation only where it waits or calls `pthread_testcancel`. Cancelling and `pthread_exit` run destructors and cleanup functions, but no `catch (...)`.
- A signal from `pthread_kill` runs its handler in the thread it was sent to.

## Assembler syntax

lasm follows GNU `as`:

- Macros: `.macro`, `.rept`, `.irp`, `.irpc`, `.altmacro`
- Conditions: `.if` and its variants, `.else`, `.error`
- Symbols: `.set`, `.equ`, `=`, quoted names, numeric local labels, `.weak` (0 when nothing defines it), `%gnu_indirect_function`, and `__start_x` and `__stop_x` around a section `x`
- Expressions in 64 bits, with GNU's precedence
- Data: integers up to `.octa`, LEB128, strings, `.fill`, and floats from half to x87's 80 bits
- Places: `.org`, subsections, `.pushsection`, `.popsection`, `.struct`
- Files: `.include` and `.incbin`, looked for beside the file that names them, beside the program, then in the current directory
- ARM register names: `.req`, `.unreq`, `.dn`, `.qn`

Directives for a linker or debugger, such as `.globl` and `.cfi_*`, are skipped.

`. - start` over code gives what the assembler would: GNU `as` 2.42 for x86-64, clang for RISC-V before the linker shortens anything.

A C name that is also a register name, such as `f1` or `lr`, is the symbol in calls, branch targets and data.
