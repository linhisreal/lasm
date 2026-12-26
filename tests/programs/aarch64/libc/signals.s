# exit: 134
	.text
	.file	"signals.c"
	.globl	nested                          // -- Begin function nested
	.p2align	2
	.type	nested,@function
nested:                                 // @nested
	.cfi_startproc
// %bb.0:
	stp	x29, x30, [sp, #-32]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 32
	stp	x20, x19, [sp, #16]             // 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 32
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w30, -24
	.cfi_offset w29, -32
	adrp	x20, level
	mov	w19, w0
	adrp	x0, .L.str
	add	x0, x0, :lo12:.L.str
	ldr	w8, [x20, :lo12:level]
	adrp	x2, .L.str.1
	add	x2, x2, :lo12:.L.str.1
	mov	w3, w19
	lsl	w1, w8, #1
	add	w9, w8, #1
	str	w9, [x20, :lo12:level]
	bl	printf
	cmp	w19, #10
	b.ne	.LBB0_3
// %bb.1:
	adrp	x8, raised
	ldr	w9, [x8, :lo12:raised]
	add	w10, w9, #1
	cmp	w9, #1
	str	w10, [x8, :lo12:raised]
	b.gt	.LBB0_3
// %bb.2:
	mov	w0, #10                         // =0xa
	bl	raise
	mov	w0, #12                         // =0xc
	bl	raise
.LBB0_3:
	ldr	w8, [x20, :lo12:level]
	adrp	x0, .L.str.2
	add	x0, x0, :lo12:.L.str.2
	adrp	x2, .L.str.1
	add	x2, x2, :lo12:.L.str.1
	mov	w3, w19
	sub	w8, w8, #1
	lsl	w1, w8, #1
	str	w8, [x20, :lo12:level]
	.cfi_def_cfa wsp, 32
	ldp	x20, x19, [sp, #16]             // 16-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w30
	.cfi_restore w29
	b	printf
.Lfunc_end0:
	.size	nested, .Lfunc_end0-nested
	.cfi_endproc
                                        // -- End function
	.globl	told                            // -- Begin function told
	.p2align	2
	.type	told,@function
told:                                   // @told
	.cfi_startproc
// %bb.0:
	ldr	w9, [x1, #8]
	mov	w8, w0
	ldr	w2, [x1]
	adrp	x0, .L.str.3
	add	x0, x0, :lo12:.L.str.3
	mov	w1, w8
	cmn	w9, #6
	cset	w3, eq
	b	printf
.Lfunc_end1:
	.size	told, .Lfunc_end1-told
	.cfi_endproc
                                        // -- End function
	.globl	last                            // -- Begin function last
	.p2align	2
	.type	last,@function
last:                                   // @last
	.cfi_startproc
// %bb.0:
	stp	x29, x30, [sp, #-16]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 16
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	mov	w1, w0
	adrp	x0, .L.str.4
	add	x0, x0, :lo12:.L.str.4
	bl	printf
	mov	x0, xzr
	.cfi_def_cfa wsp, 16
	ldp	x29, x30, [sp], #16             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	b	fflush
.Lfunc_end2:
	.size	last, .Lfunc_end2-last
	.cfi_endproc
                                        // -- End function
	.globl	main                            // -- Begin function main
	.p2align	2
	.type	main,@function
main:                                   // @main
	.cfi_startproc
// %bb.0:
	stp	x29, x30, [sp, #-80]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 80
	str	x28, [sp, #16]                  // 8-byte Folded Spill
	stp	x24, x23, [sp, #32]             // 16-byte Folded Spill
	stp	x22, x21, [sp, #48]             // 16-byte Folded Spill
	stp	x20, x19, [sp, #64]             // 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 80
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -24
	.cfi_offset w22, -32
	.cfi_offset w23, -40
	.cfi_offset w24, -48
	.cfi_offset w28, -64
	.cfi_offset w30, -72
	.cfi_offset w29, -80
	sub	sp, sp, #704
	adrp	x20, nested
	add	x20, x20, :lo12:nested
	mov	w0, #10                         // =0xa
	mov	x1, x20
	add	x22, sp, #160
	bl	signal
	cmp	x0, #0
	mov	w0, #12                         // =0xc
	mov	x1, x20
	cset	w19, eq
	bl	signal
	cmp	x0, #0
	adrp	x21, .L.str.5
	add	x21, x21, :lo12:.L.str.5
	cset	w2, eq
	mov	x0, x21
	mov	w1, w19
	bl	printf
	mov	w0, #10                         // =0xa
	mov	x1, x20
	bl	signal
	cmp	x0, x20
	adrp	x19, .L.str.6
	add	x19, x19, :lo12:.L.str.6
	cset	w1, eq
	mov	x0, x19
	bl	printf
	mov	w0, #10                         // =0xa
	bl	raise
	adrp	x8, .L__const.main.a
	add	x8, x8, :lo12:.L__const.main.a
	add	x1, sp, #160
	ldp	q0, q1, [x8, #96]
	ldr	q2, [x8, #128]
	ldr	x9, [x8, #144]
	add	x2, sp, #8
	mov	w0, #12                         // =0xc
	str	q2, [x22, #128]
	stp	q0, q1, [x22, #96]
	ldp	q0, q1, [x8, #32]
	str	x9, [sp, #304]
	stp	q0, q1, [x22, #32]
	ldp	q2, q0, [x8, #64]
	stp	q2, q0, [x22, #64]
	ldp	q1, q0, [x8]
	stp	q1, q0, [x22]
	bl	sigaction
	mov	w1, w0
	adrp	x0, .L.str.7
	add	x0, x0, :lo12:.L.str.7
	bl	printf
	ldr	x8, [sp, #8]
	adrp	x0, .L.str.8
	add	x0, x0, :lo12:.L.str.8
	cmp	x8, x20
	cset	w1, eq
	bl	printf
	mov	w0, #12                         // =0xc
	bl	raise
	mov	w8, #4                          // =0x4
	add	x1, sp, #160
	mov	w0, #12                         // =0xc
	movk	w8, #32768, lsl #16
	mov	x2, xzr
	str	w8, [sp, #296]
	bl	sigaction
	bl	getpid
	mov	w1, #12                         // =0xc
	bl	kill
	add	x2, sp, #8
	mov	w0, #12                         // =0xc
	mov	x1, xzr
	bl	sigaction
	ldr	x8, [sp, #8]
	mov	x0, x19
	cmp	x8, #0
	cset	w1, eq
	bl	printf
	sub	x0, x29, #128
	bl	sigemptyset
	sub	x0, x29, #128
	mov	w1, #10                         // =0xa
	bl	sigaddset
	sub	x0, x29, #128
	mov	w1, #40                         // =0x28
	bl	sigaddset
	sub	x0, x29, #128
	mov	w1, #10                         // =0xa
	bl	sigismember
	mov	w23, w0
	sub	x0, x29, #128
	mov	w1, #11                         // =0xb
	bl	sigismember
	mov	w24, w0
	sub	x0, x29, #128
	mov	w1, #40                         // =0x28
	bl	sigismember
	adrp	x22, .L.str.9
	add	x22, x22, :lo12:.L.str.9
	mov	w3, w0
	mov	x0, x22
	mov	w1, w23
	mov	w2, w24
	bl	printf
	sub	x0, x29, #128
	mov	w1, wzr
	bl	sigaddset
	mov	w23, w0
	bl	__errno_location
	ldr	w2, [x0]
	mov	x0, x21
	mov	w1, w23
	bl	printf
	mov	w0, #40                         // =0x28
	mov	x1, x20
	bl	signal
	sub	x1, x29, #128
	mov	w0, wzr
	mov	x2, xzr
	bl	sigprocmask
	mov	w1, w0
	mov	x0, x19
	bl	printf
	mov	w0, #10                         // =0xa
	bl	raise
	mov	w0, #40                         // =0x28
	bl	raise
	mov	w0, #10                         // =0xa
	bl	raise
	add	x0, sp, #320
	bl	sigpending
	add	x0, sp, #320
	mov	w1, #10                         // =0xa
	bl	sigismember
	mov	w23, w0
	add	x0, sp, #320
	mov	w1, #11                         // =0xb
	bl	sigismember
	mov	w24, w0
	add	x0, sp, #320
	mov	w1, #40                         // =0x28
	bl	sigismember
	mov	w3, w0
	adrp	x0, .L.str.10
	add	x0, x0, :lo12:.L.str.10
	mov	w1, w23
	mov	w2, w24
	bl	printf
	sub	x0, x29, #128
	mov	w1, #40                         // =0x28
	bl	sigdelset
	sub	x1, x29, #128
	sub	x2, x29, #256
	mov	w0, #1                          // =0x1
	bl	sigprocmask
	sub	x0, x29, #256
	mov	w1, #10                         // =0xa
	bl	sigismember
	mov	w23, w0
	sub	x0, x29, #256
	mov	w1, #40                         // =0x28
	bl	sigismember
	mov	w2, w0
	mov	x0, x21
	mov	w1, w23
	bl	printf
	mov	w0, #40                         // =0x28
	mov	w1, #1                          // =0x1
	bl	signal
	add	x0, sp, #320
	bl	sigpending
	add	x0, sp, #320
	mov	w1, #40                         // =0x28
	bl	sigismember
	mov	w1, w0
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	bl	printf
	mov	w0, #9                          // =0x9
	mov	x1, x20
	bl	signal
	cmn	x0, #1
	cset	w20, eq
	bl	__errno_location
	ldr	w2, [x0]
	mov	x0, x21
	mov	w1, w20
	bl	printf
	mov	w0, #17                         // =0x11
	bl	raise
	mov	w20, w0
	mov	w0, wzr
	bl	raise
	mov	w21, w0
	mov	w0, #99                         // =0x63
	bl	raise
	mov	w3, w0
	mov	x0, x22
	mov	w1, w20
	mov	w2, w21
	bl	printf
	mov	w0, #15                         // =0xf
	mov	w1, #1                          // =0x1
	bl	signal
	mov	w0, #15                         // =0xf
	bl	raise
	mov	w1, w0
	mov	x0, x19
	bl	printf
	adrp	x1, last
	add	x1, x1, :lo12:last
	mov	w0, #6                          // =0x6
	bl	signal
	bl	abort
.Lfunc_end3:
	.size	main, .Lfunc_end3-main
	.cfi_endproc
                                        // -- End function
	.type	.L.str,@object                  // @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"%*s> %d\n"
	.size	.L.str, 9

	.type	level,@object                   // @level
	.bss
	.globl	level
	.p2align	2, 0x0
level:
	.word	0                               // 0x0
	.size	level, 4

	.type	.L.str.1,@object                // @.str.1
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.1:
	.zero	1
	.size	.L.str.1, 1

	.type	raised,@object                  // @raised
	.bss
	.globl	raised
	.p2align	2, 0x0
raised:
	.word	0                               // 0x0
	.size	raised, 4

	.type	.L.str.2,@object                // @.str.2
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.2:
	.asciz	"%*s< %d\n"
	.size	.L.str.2, 9

	.type	.L.str.3,@object                // @.str.3
.L.str.3:
	.asciz	"told %d %d %d\n"
	.size	.L.str.3, 15

	.type	.L.str.4,@object                // @.str.4
.L.str.4:
	.asciz	"last %d\n"
	.size	.L.str.4, 9

	.type	.L.str.5,@object                // @.str.5
.L.str.5:
	.asciz	"%d %d\n"
	.size	.L.str.5, 7

	.type	.L.str.6,@object                // @.str.6
.L.str.6:
	.asciz	"%d\n"
	.size	.L.str.6, 4

	.type	.L__const.main.a,@object        // @__const.main.a
	.section	.rodata,"a",@progbits
	.p2align	3, 0x0
.L__const.main.a:
	.xword	told
	.zero	128
	.word	4                               // 0x4
	.zero	4
	.xword	0
	.size	.L__const.main.a, 152

	.type	.L.str.7,@object                // @.str.7
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.7:
	.asciz	"%d"
	.size	.L.str.7, 3

	.type	.L.str.8,@object                // @.str.8
.L.str.8:
	.asciz	" %d\n"
	.size	.L.str.8, 5

	.type	.L.str.9,@object                // @.str.9
.L.str.9:
	.asciz	"%d %d %d\n"
	.size	.L.str.9, 10

	.type	.L.str.10,@object               // @.str.10
.L.str.10:
	.asciz	"waiting %d %d %d\n"
	.size	.L.str.10, 18

	.type	.L.str.11,@object               // @.str.11
.L.str.11:
	.asciz	"waiting %d\n"
	.size	.L.str.11, 12

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym nested
	.addrsig_sym told
	.addrsig_sym last
