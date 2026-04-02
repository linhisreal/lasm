# Supported

RISC-V: RV32IMAFDC, Zicsr, Zicntr, Zba, Zbb, Zbs, Zfa moves and rounding, common pseudos, `%hi`/`%lo`/`%pcrel_*`, numeric local labels. `clang -S` output builds as is (`ilp32` or `ilp32d`).

x86-64: AT&T and Intel syntax, and `gcc -S` output from `-O0` to `-O3`. Integer and string instructions, SSE to SSE4.2, AVX, AVX2, FMA3, AES-NI, PCLMULQDQ, POPCNT, LZCNT, BMI1 and BMI2 (except `mulx`), with MXCSR rounding and exceptions. Flags are only computed where something reads them.

There is no libc. A small prelude has `memcpy memmove memset memcmp strlen`, the stack protector, `sqrt fabs fmin fmax floor ceil trunc rint lrint fma` and the `fe*` rounding and exception functions. RISC-V also gets libgcc's 64-bit divide and soft-float helpers. A prelude function is only linked if the program calls it.

Directives that only matter to a linker or debugger (`.globl .type .size .file .loc .cfi_*` and the like) are ignored. Every instruction takes 4 bytes, so code offsets you compute by hand can be off.
