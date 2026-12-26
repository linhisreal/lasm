# Runtime

A built program is a Luau module that returns a table. `Runtime.run(program, options)` runs it.

## How a program runs

- Each block of code is a Luau function that returns the address to run next.
- Registers are unsigned 32-bit numbers in Luau locals. A 64-bit register is two of them, low word first.
- Floats are stored as IEEE bits. Most float instructions run on Luau's doubles, and the rest go through `Float.luau` or its RISC-V and ARM versions.
- Memory is one `buffer`, 1 MiB unless `memorySize` says otherwise. Data starts at `0x1000` and code at `0x80000000`, outside memory. An access below `0x1000` or past the end stops the program, or calls its SIGSEGV handler if it set one. `.rodata` comes first in it and is read-only.
- Some ARM programs have their code in memory too, after the data. [Supported](supported.md#arm-code-as-data) says which.
- `main` gets `argc`, `argv` and `envp`, which is empty unless `env` is given, kept after `.bss`. `argv[0]` is the name of the source file without `.s`. A program that starts at `_start` gets nothing.
- Constructors (`.preinit_array`, then `.init_array` by priority) run before `main`. When it returns or calls `exit`, `atexit` functions and then `.fini_array` run. A program with its own `_start` has to do that itself, between `__init_array_start` and `__init_array_end`.
- Returning to address 0 exits with the value in `a0`, `rax`, `x0` or `r0`.
- Roblox's servers turn a floating-point result too small to be a normal number into 0. The runtime works those results out itself, so programs get the same ones everywhere.
- The runtime yields every 10,000 blocks so that Studio doesn't freeze. A loop counts each turn as a block.

## Options

| Option | |
|---|---|
| `stdout(text)` | gets what the program prints |
| `stderr(text)` | gets what it writes to file 2, which goes to `stdout` without this |
| `syslog(text, level)` | gets the lines for the system's log, and how urgent each is: 0 to 7, 0 most of all |
| `stdin()` | returns the next piece of input, nil or "" at the end |
| `network` | what TCP sockets reach outside, as [below](#outside-connections) |
| `files` | the first files, as text by path |
| `args` | the arguments after the program's name |
| `env` | environment variables, as text by name |
| `programs` | other programs it can run, by path: compiled modules, or functions that return one |
| `memorySize` | bytes of memory; `run-program --memory=N` and the `Memory` attribute in [Studio](usage.md#memory) give it in MiB |
| `yieldEvery`, `yield()` | how often to yield, and how |
| `maxTurns` | stops the program after this many blocks |
| `report(text)` | gets the crash dump; `color` adds terminal colors |
| `syscalls(text)` | gets one line per system call |
| `profile` | a table that gets the turns of each block |
| `bridge` | handlers for more system calls, by number |
| `workers` | other Luau VMs for threads to run in, as below |

The result has `exitCode`, `turns`, `yields`, `written` (bytes printed), `files` as the program left them, and `from`, the block it ended in.

`Runtime.lines(say)` makes a `stdout` or `stderr` out of a function that takes whole lines, such as `print` or `warn`. It returns that and a function to call at the end, for a last line without a newline.

A crash raises a short error that ends with the place, such as `(fib.s:32-35, print_u64)`.

## Threads

Threads share the memory. Each has its own registers and its own copy of the generated functions, and runs until it waits or has done `yieldEvery` blocks. It never loses its turn inside the C library, so the library needs no locks of its own. In programs that use them, a thread also has its own SME storage and mode, and its own RISC-V shadow stack, which `mmap`'s memory pays for.

With `workers`, a thread that ran `yieldEvery` blocks goes on in another Luau VM:

1. The worker gets the registers and a copy of the memory.
2. It runs until its time is up or it comes to a block that other threads may have to know about: an atomic instruction, a fence, a system call or a library function with variables of its own. The program's `threads.syncs` lists them.
3. It answers with the registers and the bytes that changed. The runtime puts these into the shared memory and runs that block itself.

So a program without data races does the same with and without workers. One that computes for a long time between locks gains the most. A thread whose jobs end early stays where it is for a while. Programs with `mprotect`, memory tags, SME, code made at run time or a `--debug` build don't use workers.

`workers` has `count`, `seconds` (how long a job may take, 0.015 unless given) and `run(slot, job, done)`, which has to give the job to the worker of that slot and call `done` with the answer, or with nil if it failed. A worker is what `Runtime.worker(program)` returns: a function from a job to an answer. Jobs and answers are tables of numbers and buffers, so `Actor:SendMessage` can carry them. `studio/RunPrograms.server.luau` and `studio/RunJobs.server.luau` do it with four Actors.

## Processes

A child of `fork` is a coroutine with a copy of the memory, its own registers and its own functions. It shares open files, their positions and pipes with its parent. The processes take turns: one runs until it waits for a pipe or a child, or has done `yieldEvery` blocks. After the first process ends, the runtime finishes the others before `run` returns.

A wait that no process is left to end returns EDEADLK. Each process takes as much memory as the program, 1 MiB unless `memorySize` says otherwise. `maxTurns` counts for each one, and `turns` in the result is for all of them.

## Other programs

`exec` looks for a file and runs what it stands for:

- a path in `programs`, such as `["/bin/hello"] = require(hello)`. A function there is called each time the program is run, so a big module needn't load before. The file can be copied, moved or linked like any other. `studio/RunPrograms.server.luau` gives every program in `ReplicatedStorage.Lasm.Programs` as `/bin/<name>`, and `run-program --bin=FOLDER` every module in a folder.
- `/proc/self/exe`, the program itself.
- a script that starts with `#!`.
- a tool that comes with the runtime: `sh`, `[`, `basename`, `cat`, `cp`, `dirname`, `echo`, `env`, `false`, `grep`, `head`, `ls`, `mkdir`, `mv`, `printf`, `pwd`, `rm`, `rmdir`, `sed`, `seq`, `sleep`, `sort`, `tail`, `tee`, `test`, `touch`, `tr`, `true`, `wc` and `yes`, in `/bin`, with their usual options. A file the host gives there comes first.

The new program keeps the process, its open files, the signals it ignored and its mask, and gets memory of its own. A path in `programs` may be for another architecture.

`/bin/sh` behaves like `dash`: pipelines, `if`, `case`, `for`, `while`, functions, redirections, here-documents, `$(...)`, `${x#...}`, `$((...))`, traps, `getopts`, aliases, `set -e`, `-u`, `-x`, `-f`, `-C` and `-a`, and dash's messages and exit codes. What differs:

- There is no job control, no prompt and no command history.
- The lowest number divided by -1 wraps around, where dash on x86-64 crashes.

`grep`, `sed` and `tr` follow the GNU ones, their extensions and messages included. `.` and sets match UTF-8 characters when `LC_ALL`, `LC_CTYPE` or `LANG` asks for UTF-8, and `tr` works on bytes, as GNU's does. `grep -P` takes Perl's expressions as GNU grep 3.11 does, with lookaround, recursion, conditions, backtracking verbs and `\p{...}`. Where the JIT that GNU uses differs from PCRE2's own matcher, lasm does what the matcher does. GNU's `sed` misses some matches of patterns with back references inside repeats, or crashes on them, and lasm finds the longest match there. `grep -r` goes through a folder in the order `readdir` gives, which is by name.

## Outside connections

`network` has one function, `connect(host, port)`. It returns nil if nothing answers there, and otherwise a connection:

| | |
|---|---|
| `send(text)` | gets what the program sends |
| `receive()` | returns what has come, "" if nothing has yet, and nil at the end |
| `close()` | optional, called once no process has the socket open, and must not yield |

`host` is the name that the program looked up, or an address as text. Every name can be looked up, and gets an address from 198.18.0.0/15 that only means something inside the program. The other functions may yield, and the program waits meanwhile.

`Runtime.http(request)` makes a `network` for programs that speak HTTP themselves. `request` takes and returns what `HttpService:RequestAsync` does, and `studio/RunPrograms.server.luau` gives it just that, so programs reach web servers when the game allows HTTP requests:

```lua
network = Runtime.http(function(request)
    return HttpService:RequestAsync(request)
end)
```

- A request to port 443 goes out as HTTPS, but the program must send it as plain text. TLS from the program doesn't work.
- Roblox sets `Host`, `User-Agent` and the headers about length and encoding itself.
- A request that fails is answered with 502 and the error as text. Anything but HTTP gets 400.

## Files

Files live in memory. `/dev/null`, `/dev/zero`, `/dev/full`, `/dev/random` and `/dev/urandom` are there too, and `/dev/stdin`, `/dev/stdout`, `/dev/stderr` and `/dev/fd/N` open what the program already has open. The program starts in `/`, and `/tmp` is always there. It owns every file but isn't root, so modes are checked as on Linux.

## The program table

| Field | |
|---|---|
| `arch`, `entry` | the architecture and the first address |
| `data`, `dataBase`, `bssSize` | memory at the start |
| `constants` | where the read-only data that memory starts with ends |
| `rodata` | other read-only memory: code in memory, or RISC-V's shadow stack |
| `blocks` | makes the functions, by address |
| `debug` | file name, lines, source text and labels, for crash dumps |
| `vector` | bytes in a vector register, for SVE over 128 bits, AVX-512 and RISC-V vectors |
| `resizes` | SVE and SME instructions run one at a time through `rt.step`, so their length can change |
| `za` | where SME's storage is |
| `tags`, `signed` | the program uses memory tags or signed pointers, and checks them at each access |
| `copies` | the bytes behind each code label, to recognize a copy of the code |
| `faults` | the program may look at its registers after a fault, so they are stored at each instruction that can fail |
| `odd` | with `faults`, the pieces that are Thumb code |
| `inherits` | where the C library keeps the environment, the process, the signal mask, the handlers and the timer, for `exec` to fill in |
| `threads` | for programs that start threads: the blocks a worker stops at |
| `library` | where the C library starts, for programs that start threads or handle signals: neither switches threads nor runs a handler inside it |
| `rewrites` | the bytes behind every block, for programs that may write code |

A `--debug` build skips the optimizer, keeps registers in a table instead of locals, and adds to `debug` what a dump needs to name the exact line, the cause and the calls.

## Syscalls

| | Instruction | Number | Arguments | Result |
|---|---|---|---|---|
| RISC-V | `ecall` | `a7` | `a0` to `a5` | `a0` |
| x86-64 | `syscall` | `rax` | `rdi rsi rdx r10 r8 r9` | `rax` |
| AArch64 | `svc #0` | `x8` | `x0` to `x5` | `x0` |
| AArch32 | `svc #0` | `r7` | `r0` to `r5` | `r0` |

`int 0x80` on x86-64 takes i386's numbers and has the same calls, `waitpid` 7 and `socketcall` 102 too. The number goes in `eax` and arguments in `ebx ecx edx esi edi ebp`.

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
| 412 on RISC-V, 88 on AArch64 | 280 | 348, 412 | `utimensat` | folder, path (or 0 to change the fd given as the folder), two times (or 0 for now), flags (0x100 for the link itself) |
| 43, 44 | 137, 138 | 266, 267 | `statfs`, `fstatfs` | path or fd, buffer (its size first on 32-bit); there is one 1 GiB `tmpfs` |
| 45, 46 | 76, 77 | 92, 93 | `truncate`, `ftruncate` | path or fd, length (two registers on RISC-V) |
| 49, 50 | 80, 81 | 12, 133 | `chdir`, `fchdir` | path or fd |
| 17 | 79 | 183 | `getcwd` | buffer, length |
| 23, 24 | 32, 292 | 41, 358 | `dup`, `dup3` | fd, new fd |
| 166 | 95 | 60 | `umask` | mode |
| 59 | 22, 293 | 42, 359 | `pipe`, `pipe2` | two fds, flags |
| 73 on AArch64, 414 on RISC-V | 271 | 336, 414 | `ppoll` | list, length, time or 0; the C library sets the mask itself |
| | 7 | 168 | `poll` | list, length, milliseconds |
| 260 | 61 | 114 | `wait4` | process, status, options, usage |
| 221 | 59 | 11 | `execve` | path, arguments, variables |
| 172, 173 | 39, 110 | 20, 64 | `getpid`, `getppid` | |
| 25 | 72 | 55, 221 | `fcntl` | fd, command, value; locks always succeed |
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
| 278 | 318 | 384 | `getrandom` | pointer, length, flags |
| 113 on AArch64, 403 on RISC-V | 228 | 263, 403 | `clock_gettime` | clock, pointer to seconds and nanoseconds, which are 64-bit each except for 263. Clocks 0, 5 and 11 give the date, 2 and 3 how long the process or the thread has run without its waits, and the others the time since the program started |
| 101 on AArch64 | 35 | 162 | `nanosleep` | pointer to seconds and nanoseconds, as `clock_gettime` writes them; waits by calling `yield` until the time has passed |
| 115 on AArch64, 407 on RISC-V | 230 | 265, 407 | `clock_nanosleep` | clock, flags (1 when the time is one to wait for instead of a length), pointer to the time |
| 98 on AArch64, 422 on RISC-V | 202 | 240, 422 | `futex` | address, operation (wait 0 or 9, wake 1 or 10), value or count, time |
| 124 | 24 | 158 | `sched_yield` | |
| 198, 200 to 212, 242 | 41 to 52, 54, 55, 288 | 281 to 287, 289 to 297, 366 | sockets | `socket`, `bind`, `listen`, `accept`, `accept4`, `connect`, `getsockname`, `getpeername`, `sendto`, `recvfrom`, `sendmsg`, `recvmsg`, `shutdown`, `setsockopt`, `getsockopt` |
| 199 | 53 | 288 | `socketpair` | family, kind, protocol, two fds |
| | | 0xF0002 | `cacheflush` | does nothing and returns 0 |
| | 158 | | `arch_prctl` | moves or reads the bases of `%fs` and `%gs`, and grants AMX's tiles (0x1023 with 18), unless the number is a constant that is not 158 |
| 0xFF5 | 0xFF5 | 0xFF5 | `getaddrinfo` | 0, name, buffer for an IPv4 address; or 1, such an address, buffer for its name, length. For the C library, as the next three |
| 0xFF6 | 0xFF6 | 0xFF6 | `profil` | 0, counters, their bytes, first address, scale as `profil` has it, samples in a second (no bytes stops it); or 1 and two words that get where the code starts and ends |
| 0xFF7 | 0xFF7 | 0xFF7 | `iconv` | 0, converter (64 bytes), to, from, whether the locale is UTF-8; or 1, converter, a list of `iconv`'s four pointers and the locale's name |
| 0xFF8 | 0xFF8 | 0xFF8 | process | 0 starts a copy at a function, given with what to pass it and its stack; 1 sends a signal to a process; 2 is `execve` with the signal mask after it; 3 to 6 give the function that signals run, end it, leave it by `siglongjmp` and wait for a signal; 7 sends one to a thread; 8 sets the timer behind `alarm` and `setitimer`: when, and how often after that, in seconds and microseconds. For the C library, as the next one |
| 0xFF9 | 0xFF9 | 0xFF9 | thread control | 0 ends the thread, 1 interrupts the wait of another, 2 returns how many threads can run at once. For the C library, as the next one |
| 0xFFA | 0xFFA | 0xFFA | thread start | first address, the thread's number, its stack, its thread-local variables, the word that holds the exclusive access |
| 0xFFB | 0xFFB | 0xFFB | `sigaction` | where a fault goes on, or 0 when no handler took the last one; where to write its signal, `si_code`, address and place. For the C library, as the next two |
| 0xFFC | 0xFFC | 0xFFC | `strxfrm` | locale name, text, buffer, its length, bytes of a character (1 for UTF-8, 4 for `wchar_t`) |
| 0xFFD | 0xFFD | 0xFFD | `strcoll` | locale name, two texts, bytes of a character; returns -1, 0 or 1 |
| 0x1000 | 0x1000 | 0x1000 | `wait` | milliseconds |
| 0x1001 | 0x1001 | 0x1001 | `find` | path pointer, length; returns handle or 0 |
| 0x1002 | 0x1002 | 0x1002 | `getnum` | handle, name pointer, name length, f64 out pointer |
| 0x1003 | 0x1003 | 0x1003 | `setnum` | handle, name pointer, name length, f64 pointer |
| 0x1004 | 0x1004 | 0x1004 | `setvec3` | handle, name pointer, name length, pointer to three f64s |

Programs that make system calls of their own also have these, with Linux's numbers for each architecture:

- Files: all of them but `inotify` and `fanotify`, with `preadv2`, `openat2`, `fallocate`, `copy_file_range`, `sendfile`, `splice`, `memfd_create`, `mknod` and the rest. There are no extended attributes. `ioctl` knows `FIONBIO`, and gives ENOTTY otherwise
- Waiting: `epoll`, `eventfd`, `timerfd`, `select` and `poll` in all their forms
- Time: `time`, `gettimeofday`, `clock_getres`, `times`, `alarm`, `setitimer`, `getitimer`
- Processes: `fork`, `vfork`, `clone` without shared memory, `kill`, `tkill`, `tgkill`, `waitid`, `pause`, `rt_sigaction`, `rt_sigprocmask`, `rt_sigpending`, `rt_sigsuspend`, `rt_sigtimedwait`, `rt_sigreturn`
- Sockets: `sendmmsg` and `recvmmsg` too
- The system: `uname`, `sysinfo`, `getrusage`, `getrlimit`, `prlimit64`, `getuid` and its kin, `sched_*`, `getcpu`, `madvise`, `mincore`, `mlock`, `membarrier`, `personality`

What needs an administrator returns EPERM. Every other call that Linux has returns ENOSYS: `signalfd`, `inotify_*`, `timer_create`, the System V and POSIX queues, `io_uring_*`, `clone3`, `rseq`, `execveat` and the like. A number that Linux doesn't have stops the program with a message that names it.

Memory for `brk` and `mmap` lies between .bss and 64 KiB below the stack pointer, and starts as zeros. Using memory after giving it back, or against its `mprotect`, stops the program; a system call given such memory returns EFAULT. Nothing stops a program from using memory it never asked for.

For the Roblox calls, paths start from `game`, such as `Workspace.LasmPart`.
