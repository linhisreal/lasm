# Supported

RISC-V: RV32IMAFDC, Zicsr, Zicntr, Zba, Zbb, Zbs, Zfa moves and rounding, common pseudos, `%hi`/`%lo`/`%pcrel_*`, numeric local labels. `clang -S` output builds as is (`ilp32` or `ilp32d`).

x86-64: AT&T and Intel syntax, and `gcc -S` output from `-O0` to `-O3`. Integer and string instructions, SSE to SSE4.2, AVX, AVX2, FMA3, AES-NI, PCLMULQDQ, POPCNT, LZCNT, BMI1, BMI2 and ADX, with MXCSR rounding and exceptions. Flags are only computed where something reads them.

AArch64 (`--arch aarch64`, alias `arm64`): GNU syntax as `gcc -S` and `clang -S` write it, `-fno-pic` or PIC through the GOT. The integer instructions, the NZCV flags with `ccmp`, every addressing mode, `adrp` with `:lo12:`, `ldr =` literals, `.set` aliases, and the SIMD registers for moves, loads and stores (`ldr q0`, `ldp q0, q1`, `mov v0.d[1], x0`, `fmov x0, d0`, `movi`, `dup`). Scalar floating point on `s` and `d` registers: arithmetic, `fmadd` and the other fused forms, `fmin`/`fminnm`, `fcmp` and `fccmp` into NZCV, `fcsel`, `fcvt`, `scvtf`/`ucvtf`, `fcvt[nazmp][su]` (saturating, NaN gives 0) and `frint*`, with AArch64's NaN results. Rounding always follows FPCR's default, round to nearest; FPCR and FPSR can't be read or written yet, and half precision isn't supported. NEON arithmetic isn't supported yet, so build C with `-fno-vectorize -fno-slp-vectorize`. Jump tables work, including clang's `.byte (.LBB1_3-.LBB1_0)>>2` entries. Division by zero gives 0, as on hardware.

There is no libc. A small prelude has `memcpy memmove memset memcmp strlen`, the stack protector, `sqrt fabs fmin fmax floor ceil trunc rint lrint fma` and the `fe*` rounding and exception functions. AArch64 has all of these but the `fe*` functions. RISC-V also gets libgcc's 64-bit divide and soft-float helpers. A prelude function is only linked if the program calls it.

Directives that only matter to a linker or debugger (`.globl .type .size .file .loc .cfi_*` and the like) are ignored. Every instruction takes 4 bytes, so code offsets you compute by hand can be off.
