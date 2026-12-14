	.arch armv8-a
	.file	"flags.c"
	.text
	.align	2
	.type	look, %function
look:
.LFB49:
	.cfi_startproc
	stp	x29, x30, [sp, -16]!
	.cfi_def_cfa_offset 16
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	mov	x29, sp
	adrp	x1, .LANCHOR0
	add	x0, x1, :lo12:.LANCHOR0
	ldr	x2, [x2, 448]
	str	w2, [x1, #:lo12:.LANCHOR0]
	mov	w1, 1
	add	x0, x0, 8
	bl	__longjmp_chk
	.cfi_endproc
.LFE49:
	.size	look, .-look
	.section	.rodata.str1.8,"aMS",@progbits,1
	.align	3
.LC0:
	.string	"adds"
	.align	3
.LC1:
	.string	"%-10s %x\n"
	.align	3
.LC2:
	.string	"adds carry"
	.align	3
.LC3:
	.string	"subs"
	.align	3
.LC4:
	.string	"cmp"
	.align	3
.LC5:
	.string	"cmp 64"
	.align	3
.LC6:
	.string	"cmn"
	.align	3
.LC7:
	.string	"ands"
	.align	3
.LC8:
	.string	"tst"
	.align	3
.LC9:
	.string	"adcs"
	.align	3
.LC10:
	.string	"sbcs"
	.align	3
.LC11:
	.string	"ccmp"
	.align	3
.LC12:
	.string	"ccmp did"
	.align	3
.LC13:
	.string	"fcmp"
	.align	3
.LC14:
	.string	"fcmp nan"
	.align	3
.LC15:
	.string	"msr"
	.align	3
.LC16:
	.string	"keeps"
	.align	3
.LC17:
	.string	"branch"
	.text
	.align	2
	.type	all, %function
all:
.LFB50:
	.cfi_startproc
	stp	x29, x30, [sp, -32]!
	.cfi_def_cfa_offset 32
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	mov	x29, sp
	str	x19, [sp, 16]
	.cfi_offset 19, -16
	mov	w1, 1
	adrp	x0, .LANCHOR0
	add	x0, x0, :lo12:.LANCHOR0
	add	x0, x0, 8
	bl	__sigsetjmp
	cbnz	w0, .L5
#APP
// 70 "flags.c" 1
	mov w1, #0x7fffffff
 mov w2, #1
 mov w3, #-1
 mov x4, #-1
adds w1, w1, w2
 mov x9, #16
 ldr x9, [x9]
// 0 "" 2
#NO_APP
.L5:
#APP
// 70 "flags.c" 1
	nop
// 0 "" 2
#NO_APP
	adrp	x0, .LANCHOR0
	add	x19, x0, :lo12:.LANCHOR0
	ldr	w3, [x0, #:lo12:.LANCHOR0]
	and	w3, w3, -268435456
	adrp	x2, .LC0
	add	x2, x2, :lo12:.LC0
	adrp	x1, .LC1
	add	x1, x1, :lo12:.LC1
	mov	w0, 2
	bl	__printf_chk
	mov	w1, 1
	add	x0, x19, 8
	bl	__sigsetjmp
	cbnz	w0, .L6
#APP
// 71 "flags.c" 1
	mov w1, #0x7fffffff
 mov w2, #1
 mov w3, #-1
 mov x4, #-1
adds w1, w3, w2
 mov x9, #16
 ldr x9, [x9]
// 0 "" 2
#NO_APP
.L6:
#APP
// 71 "flags.c" 1
	nop
// 0 "" 2
#NO_APP
	adrp	x0, .LANCHOR0
	add	x19, x0, :lo12:.LANCHOR0
	ldr	w3, [x0, #:lo12:.LANCHOR0]
	and	w3, w3, -268435456
	adrp	x2, .LC2
	add	x2, x2, :lo12:.LC2
	adrp	x1, .LC1
	add	x1, x1, :lo12:.LC1
	mov	w0, 2
	bl	__printf_chk
	mov	w1, 1
	add	x0, x19, 8
	bl	__sigsetjmp
	cbnz	w0, .L7
#APP
// 72 "flags.c" 1
	mov w1, #0x7fffffff
 mov w2, #1
 mov w3, #-1
 mov x4, #-1
subs w1, w1, w3
 mov x9, #16
 ldr x9, [x9]
// 0 "" 2
#NO_APP
.L7:
#APP
// 72 "flags.c" 1
	nop
// 0 "" 2
#NO_APP
	adrp	x0, .LANCHOR0
	add	x19, x0, :lo12:.LANCHOR0
	ldr	w3, [x0, #:lo12:.LANCHOR0]
	and	w3, w3, -268435456
	adrp	x2, .LC3
	add	x2, x2, :lo12:.LC3
	adrp	x1, .LC1
	add	x1, x1, :lo12:.LC1
	mov	w0, 2
	bl	__printf_chk
	mov	w1, 1
	add	x0, x19, 8
	bl	__sigsetjmp
	cbnz	w0, .L8
#APP
// 73 "flags.c" 1
	mov w1, #0x7fffffff
 mov w2, #1
 mov w3, #-1
 mov x4, #-1
cmp w2, w3
 mov x9, #16
 ldr x9, [x9]
// 0 "" 2
#NO_APP
.L8:
#APP
// 73 "flags.c" 1
	nop
// 0 "" 2
#NO_APP
	adrp	x0, .LANCHOR0
	add	x19, x0, :lo12:.LANCHOR0
	ldr	w3, [x0, #:lo12:.LANCHOR0]
	and	w3, w3, -268435456
	adrp	x2, .LC4
	add	x2, x2, :lo12:.LC4
	adrp	x1, .LC1
	add	x1, x1, :lo12:.LC1
	mov	w0, 2
	bl	__printf_chk
	mov	w1, 1
	add	x0, x19, 8
	bl	__sigsetjmp
	cbnz	w0, .L9
#APP
// 74 "flags.c" 1
	mov w1, #0x7fffffff
 mov w2, #1
 mov w3, #-1
 mov x4, #-1
cmp x4, x2
 mov x9, #16
 ldr x9, [x9]
// 0 "" 2
#NO_APP
.L9:
#APP
// 74 "flags.c" 1
	nop
// 0 "" 2
#NO_APP
	adrp	x0, .LANCHOR0
	add	x19, x0, :lo12:.LANCHOR0
	ldr	w3, [x0, #:lo12:.LANCHOR0]
	and	w3, w3, -268435456
	adrp	x2, .LC5
	add	x2, x2, :lo12:.LC5
	adrp	x1, .LC1
	add	x1, x1, :lo12:.LC1
	mov	w0, 2
	bl	__printf_chk
	mov	w1, 1
	add	x0, x19, 8
	bl	__sigsetjmp
	cbnz	w0, .L10
#APP
// 75 "flags.c" 1
	mov w1, #0x7fffffff
 mov w2, #1
 mov w3, #-1
 mov x4, #-1
cmn x4, #1
 mov x9, #16
 ldr x9, [x9]
// 0 "" 2
#NO_APP
.L10:
#APP
// 75 "flags.c" 1
	nop
// 0 "" 2
#NO_APP
	adrp	x0, .LANCHOR0
	add	x19, x0, :lo12:.LANCHOR0
	ldr	w3, [x0, #:lo12:.LANCHOR0]
	and	w3, w3, -268435456
	adrp	x2, .LC6
	add	x2, x2, :lo12:.LC6
	adrp	x1, .LC1
	add	x1, x1, :lo12:.LC1
	mov	w0, 2
	bl	__printf_chk
	mov	w1, 1
	add	x0, x19, 8
	bl	__sigsetjmp
	cbnz	w0, .L11
#APP
// 76 "flags.c" 1
	mov w1, #0x7fffffff
 mov w2, #1
 mov w3, #-1
 mov x4, #-1
ands x1, x4, x4
 mov x9, #16
 ldr x9, [x9]
// 0 "" 2
#NO_APP
.L11:
#APP
// 76 "flags.c" 1
	nop
// 0 "" 2
#NO_APP
	adrp	x0, .LANCHOR0
	add	x19, x0, :lo12:.LANCHOR0
	ldr	w3, [x0, #:lo12:.LANCHOR0]
	and	w3, w3, -268435456
	adrp	x2, .LC7
	add	x2, x2, :lo12:.LC7
	adrp	x1, .LC1
	add	x1, x1, :lo12:.LC1
	mov	w0, 2
	bl	__printf_chk
	mov	w1, 1
	add	x0, x19, 8
	bl	__sigsetjmp
	cbnz	w0, .L12
#APP
// 77 "flags.c" 1
	mov w1, #0x7fffffff
 mov w2, #1
 mov w3, #-1
 mov x4, #-1
tst w1, #0x80000000
 mov x9, #16
 ldr x9, [x9]
// 0 "" 2
#NO_APP
.L12:
#APP
// 77 "flags.c" 1
	nop
// 0 "" 2
#NO_APP
	adrp	x0, .LANCHOR0
	add	x19, x0, :lo12:.LANCHOR0
	ldr	w3, [x0, #:lo12:.LANCHOR0]
	and	w3, w3, -268435456
	adrp	x2, .LC8
	add	x2, x2, :lo12:.LC8
	adrp	x1, .LC1
	add	x1, x1, :lo12:.LC1
	mov	w0, 2
	bl	__printf_chk
	mov	w1, 1
	add	x0, x19, 8
	bl	__sigsetjmp
	cbnz	w0, .L13
#APP
// 78 "flags.c" 1
	mov w1, #0x7fffffff
 mov w2, #1
 mov w3, #-1
 mov x4, #-1
cmp w2, w2
 adcs w1, w1, w3
 mov x9, #16
 ldr x9, [x9]
// 0 "" 2
#NO_APP
.L13:
#APP
// 78 "flags.c" 1
	nop
// 0 "" 2
#NO_APP
	adrp	x0, .LANCHOR0
	add	x19, x0, :lo12:.LANCHOR0
	ldr	w3, [x0, #:lo12:.LANCHOR0]
	and	w3, w3, -268435456
	adrp	x2, .LC9
	add	x2, x2, :lo12:.LC9
	adrp	x1, .LC1
	add	x1, x1, :lo12:.LC1
	mov	w0, 2
	bl	__printf_chk
	mov	w1, 1
	add	x0, x19, 8
	bl	__sigsetjmp
	cbnz	w0, .L14
#APP
// 79 "flags.c" 1
	mov w1, #0x7fffffff
 mov w2, #1
 mov w3, #-1
 mov x4, #-1
cmp w2, w3
 sbcs w1, w1, w3
 mov x9, #16
 ldr x9, [x9]
// 0 "" 2
#NO_APP
.L14:
#APP
// 79 "flags.c" 1
	nop
// 0 "" 2
#NO_APP
	adrp	x0, .LANCHOR0
	add	x19, x0, :lo12:.LANCHOR0
	ldr	w3, [x0, #:lo12:.LANCHOR0]
	and	w3, w3, -268435456
	adrp	x2, .LC10
	add	x2, x2, :lo12:.LC10
	adrp	x1, .LC1
	add	x1, x1, :lo12:.LC1
	mov	w0, 2
	bl	__printf_chk
	mov	w1, 1
	add	x0, x19, 8
	bl	__sigsetjmp
	cbnz	w0, .L15
#APP
// 80 "flags.c" 1
	mov w1, #0x7fffffff
 mov w2, #1
 mov w3, #-1
 mov x4, #-1
cmp w2, w2
 ccmp w1, w3, #5, ne
 mov x9, #16
 ldr x9, [x9]
// 0 "" 2
#NO_APP
.L15:
#APP
// 80 "flags.c" 1
	nop
// 0 "" 2
#NO_APP
	adrp	x0, .LANCHOR0
	add	x19, x0, :lo12:.LANCHOR0
	ldr	w3, [x0, #:lo12:.LANCHOR0]
	and	w3, w3, -268435456
	adrp	x2, .LC11
	add	x2, x2, :lo12:.LC11
	adrp	x1, .LC1
	add	x1, x1, :lo12:.LC1
	mov	w0, 2
	bl	__printf_chk
	mov	w1, 1
	add	x0, x19, 8
	bl	__sigsetjmp
	cbnz	w0, .L16
#APP
// 81 "flags.c" 1
	mov w1, #0x7fffffff
 mov w2, #1
 mov w3, #-1
 mov x4, #-1
cmp w2, w2
 ccmp w1, w3, #5, eq
 mov x9, #16
 ldr x9, [x9]
// 0 "" 2
#NO_APP
.L16:
#APP
// 81 "flags.c" 1
	nop
// 0 "" 2
#NO_APP
	adrp	x0, .LANCHOR0
	add	x19, x0, :lo12:.LANCHOR0
	ldr	w3, [x0, #:lo12:.LANCHOR0]
	and	w3, w3, -268435456
	adrp	x2, .LC12
	add	x2, x2, :lo12:.LC12
	adrp	x1, .LC1
	add	x1, x1, :lo12:.LC1
	mov	w0, 2
	bl	__printf_chk
	mov	w1, 1
	add	x0, x19, 8
	bl	__sigsetjmp
	cbnz	w0, .L17
#APP
// 82 "flags.c" 1
	fmov d0, #1.0
 fmov d1, #2.0
 fcmp d0, d1
 mov x9, #16
 ldr x9, [x9]
// 0 "" 2
#NO_APP
.L17:
#APP
// 82 "flags.c" 1
	nop
// 0 "" 2
#NO_APP
	adrp	x0, .LANCHOR0
	add	x19, x0, :lo12:.LANCHOR0
	ldr	w3, [x0, #:lo12:.LANCHOR0]
	and	w3, w3, -268435456
	adrp	x2, .LC13
	add	x2, x2, :lo12:.LC13
	adrp	x1, .LC1
	add	x1, x1, :lo12:.LC1
	mov	w0, 2
	bl	__printf_chk
	mov	w1, 1
	add	x0, x19, 8
	bl	__sigsetjmp
	cbnz	w0, .L18
#APP
// 83 "flags.c" 1
	movi d0, #0
 fdiv d0, d0, d0
 fcmp d0, d0
 mov x9, #16
 ldr x9, [x9]
// 0 "" 2
#NO_APP
.L18:
#APP
// 83 "flags.c" 1
	nop
// 0 "" 2
#NO_APP
	adrp	x0, .LANCHOR0
	add	x19, x0, :lo12:.LANCHOR0
	ldr	w3, [x0, #:lo12:.LANCHOR0]
	and	w3, w3, -268435456
	adrp	x2, .LC14
	add	x2, x2, :lo12:.LC14
	adrp	x1, .LC1
	add	x1, x1, :lo12:.LC1
	mov	w0, 2
	bl	__printf_chk
	mov	w1, 1
	add	x0, x19, 8
	bl	__sigsetjmp
	cbnz	w0, .L19
#APP
// 84 "flags.c" 1
	mov x1, #0x60000000
 msr nzcv, x1
 mov x9, #16
 ldr x9, [x9]
// 0 "" 2
#NO_APP
.L19:
#APP
// 84 "flags.c" 1
	nop
// 0 "" 2
#NO_APP
	adrp	x0, .LANCHOR0
	add	x19, x0, :lo12:.LANCHOR0
	ldr	w3, [x0, #:lo12:.LANCHOR0]
	and	w3, w3, -268435456
	adrp	x2, .LC15
	add	x2, x2, :lo12:.LC15
	adrp	x1, .LC1
	add	x1, x1, :lo12:.LC1
	mov	w0, 2
	bl	__printf_chk
	mov	w1, 1
	add	x0, x19, 8
	bl	__sigsetjmp
	cbnz	w0, .L20
#APP
// 85 "flags.c" 1
	mov w1, #0x7fffffff
 mov w2, #1
 mov w3, #-1
 mov x4, #-1
cmp w1, w2
 add w1, w1, w2
 b 1f
 1:
 mov x9, #16
 ldr x9, [x9]
// 0 "" 2
#NO_APP
.L20:
#APP
// 85 "flags.c" 1
	nop
// 0 "" 2
#NO_APP
	adrp	x0, .LANCHOR0
	add	x19, x0, :lo12:.LANCHOR0
	ldr	w3, [x0, #:lo12:.LANCHOR0]
	and	w3, w3, -268435456
	adrp	x2, .LC16
	add	x2, x2, :lo12:.LC16
	adrp	x1, .LC1
	add	x1, x1, :lo12:.LC1
	mov	w0, 2
	bl	__printf_chk
	mov	w1, 1
	add	x0, x19, 8
	bl	__sigsetjmp
	cbnz	w0, .L21
#APP
// 86 "flags.c" 1
	mov w1, #0x7fffffff
 mov w2, #1
 mov w3, #-1
 mov x4, #-1
cmp w1, w2
 b.eq 1f
 mov w1, #3
 1:
 mov x9, #16
 ldr x9, [x9]
// 0 "" 2
#NO_APP
.L21:
#APP
// 86 "flags.c" 1
	nop
// 0 "" 2
#NO_APP
	adrp	x0, .LANCHOR0
	ldr	w3, [x0, #:lo12:.LANCHOR0]
	and	w3, w3, -268435456
	adrp	x2, .LC17
	add	x2, x2, :lo12:.LC17
	adrp	x1, .LC1
	add	x1, x1, :lo12:.LC1
	mov	w0, 2
	bl	__printf_chk
	ldr	x19, [sp, 16]
	ldp	x29, x30, [sp], 32
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 19
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE50:
	.size	all, .-all
	.align	2
	.global	main
	.type	main, %function
main:
.LFB51:
	.cfi_startproc
	stp	x29, x30, [sp, -176]!
	.cfi_def_cfa_offset 176
	.cfi_offset 29, -176
	.cfi_offset 30, -168
	mov	x29, sp
	add	x0, sp, 32
	movi	v0.4s, 0
	stp	q0, q0, [x0]
	stp	q0, q0, [x0, 32]
	stp	q0, q0, [x0, 64]
	stp	q0, q0, [x0, 96]
	str	q0, [x0, 128]
	adrp	x0, look
	add	x0, x0, :lo12:look
	str	x0, [sp, 24]
	mov	w0, 4
	str	w0, [sp, 160]
	mov	x2, 0
	add	x1, sp, 24
	mov	w0, 11
	bl	sigaction
	bl	all
	mov	w0, 0
	ldp	x29, x30, [sp], 176
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE51:
	.size	main, .-main
	.bss
	.align	3
	.set	.LANCHOR0,. + 0
	.type	seen, %object
	.size	seen, 4
seen:
	.zero	4
	.zero	4
	.type	back, %object
	.size	back, 312
back:
	.zero	312
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits
