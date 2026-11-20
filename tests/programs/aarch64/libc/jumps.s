	.text
	.file	"jumps.c"
	.globl	climb                           // -- Begin function climb
	.p2align	2
	.type	climb,@function
climb:                                  // @climb
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #112
	.cfi_def_cfa_offset 112
	stp	x29, x30, [sp, #64]             // 16-byte Folded Spill
	str	x21, [sp, #80]                  // 8-byte Folded Spill
	stp	x20, x19, [sp, #96]             // 16-byte Folded Spill
	add	x29, sp, #64
	.cfi_def_cfa w29, 48
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -32
	.cfi_offset w30, -40
	.cfi_offset w29, -48
	mov	w20, w0
	mov	x19, x1
	adrp	x2, .L.str
	add	x2, x2, :lo12:.L.str
	mov	x0, sp
	mov	w1, #64                         // =0x40
	mov	w3, w20
	bl	snprintf
	ldrb	w8, [sp]
	ldr	d1, [x19]
	sub	w8, w8, #48
	scvtf	d0, w8
	fadd	d0, d1, d0
	str	d0, [x19]
	cbz	w20, .LBB0_3
// %bb.1:
	sub	w20, w20, #1
	adrp	x21, .L.str
	add	x21, x21, :lo12:.L.str
.LBB0_2:                                // =>This Inner Loop Header: Depth=1
	mov	x0, sp
	mov	w1, #64                         // =0x40
	mov	x2, x21
	mov	w3, w20
	bl	snprintf
	ldrb	w8, [sp]
	ldr	d1, [x19]
	sub	w20, w20, #1
	cmn	w20, #1
	sub	w8, w8, #48
	scvtf	d0, w8
	fadd	d0, d1, d0
	str	d0, [x19]
	b.ne	.LBB0_2
.LBB0_3:
	adrp	x0, outer
	add	x0, x0, :lo12:outer
	mov	w1, #42                         // =0x2a
	bl	longjmp
.Lfunc_end0:
	.size	climb, .Lfunc_end0-climb
	.cfi_endproc
                                        // -- End function
	.globl	keep                            // -- Begin function keep
	.p2align	2
	.type	keep,@function
keep:                                   // @keep
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #96
	.cfi_def_cfa_offset 96
	stp	d11, d10, [sp, #16]             // 16-byte Folded Spill
	stp	d9, d8, [sp, #32]               // 16-byte Folded Spill
	stp	x29, x30, [sp, #48]             // 16-byte Folded Spill
	stp	x22, x21, [sp, #64]             // 16-byte Folded Spill
	stp	x20, x19, [sp, #80]             // 16-byte Folded Spill
	add	x29, sp, #48
	.cfi_def_cfa w29, 48
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -24
	.cfi_offset w22, -32
	.cfi_offset w30, -40
	.cfi_offset w29, -48
	.cfi_offset b8, -56
	.cfi_offset b9, -64
	.cfi_offset b10, -72
	.cfi_offset b11, -80
	.cfi_remember_state
	mov	x22, x0
	adrp	x0, outer
	add	x0, x0, :lo12:outer
	mov	x19, x3
	mov	x20, x2
	mov	x21, x1
	fmov	d8, d3
	fmov	d9, d2
	fmov	d11, d1
	fmov	d10, d0
	str	xzr, [sp, #8]
	bl	_setjmp
	cbz	w0, .LBB1_2
// %bb.1:
	fadd	d0, d11, d11
	fmov	d1, #3.00000000
	add	x8, x22, x22, lsl #2
	fmov	d2, #4.00000000
	fmul	d1, d9, d1
	fadd	d0, d0, d10
	fadd	d0, d0, d1
	fmul	d1, d8, d2
	fadd	d0, d0, d1
	scvtf	d1, x8
	add	x8, x21, x21, lsl #1
	lsl	x8, x8, #1
	fadd	d0, d0, d1
	scvtf	d1, x8
	lsl	x8, x20, #3
	sub	x8, x8, x20
	fadd	d0, d0, d1
	scvtf	d1, x8
	lsl	x8, x19, #3
	fadd	d0, d0, d1
	scvtf	d1, x8
	fadd	d0, d0, d1
	scvtf	d1, w0
	fadd	d0, d0, d1
	ldr	d1, [sp, #8]
	fadd	d0, d0, d1
	.cfi_def_cfa wsp, 96
	ldp	x20, x19, [sp, #80]             // 16-byte Folded Reload
	ldp	x22, x21, [sp, #64]             // 16-byte Folded Reload
	ldp	x29, x30, [sp, #48]             // 16-byte Folded Reload
	ldp	d9, d8, [sp, #32]               // 16-byte Folded Reload
	ldp	d11, d10, [sp, #16]             // 16-byte Folded Reload
	add	sp, sp, #96
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w22
	.cfi_restore w30
	.cfi_restore w29
	.cfi_restore b8
	.cfi_restore b9
	.cfi_restore b10
	.cfi_restore b11
	ret
.LBB1_2:
	.cfi_restore_state
	add	x1, sp, #8
	mov	w0, #9                          // =0x9
	bl	climb
.Lfunc_end1:
	.size	keep, .Lfunc_end1-keep
	.cfi_endproc
                                        // -- End function
	.globl	fail                            // -- Begin function fail
	.p2align	2
	.type	fail,@function
fail:                                   // @fail
	.cfi_startproc
// %bb.0:
	stp	x29, x30, [sp, #-16]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 16
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	adrp	x8, depth
	mov	w1, w0
	cmp	w0, #2
	ldr	w9, [x8, :lo12:depth]
	add	w9, w9, #1
	str	w9, [x8, :lo12:depth]
	b.gt	.LBB2_2
// %bb.1:
	adrp	x0, inner
	add	x0, x0, :lo12:inner
	bl	_longjmp
.LBB2_2:
	adrp	x0, outer
	add	x0, x0, :lo12:outer
	bl	longjmp
.Lfunc_end2:
	.size	fail, .Lfunc_end2-fail
	.cfi_endproc
                                        // -- End function
	.globl	leave                           // -- Begin function leave
	.p2align	2
	.type	leave,@function
leave:                                  // @leave
	.cfi_startproc
// %bb.0:
	stp	x29, x30, [sp, #-16]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 16
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	adrp	x8, seen
	mov	w1, w0
	adrp	x0, around
	add	x0, x0, :lo12:around
	ldr	w9, [x8, :lo12:seen]
	add	w9, w9, #1
	str	w9, [x8, :lo12:seen]
	bl	siglongjmp
.Lfunc_end3:
	.size	leave, .Lfunc_end3-leave
	.cfi_endproc
                                        // -- End function
	.globl	main                            // -- Begin function main
	.p2align	2
	.type	main,@function
main:                                   // @main
	.cfi_startproc
// %bb.0:
	stp	x29, x30, [sp, #-32]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 32
	str	x19, [sp, #16]                  // 8-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 32
	.cfi_offset w19, -16
	.cfi_offset w30, -24
	.cfi_offset w29, -32
	.cfi_remember_state
	fmov	d0, #1.50000000
	fmov	d1, #2.50000000
	mov	w8, #5                          // =0x5
	fmov	d2, #3.50000000
	fmov	d3, #4.50000000
	mov	w9, #6                          // =0x6
	mov	w10, #7                         // =0x7
	mov	w11, #8                         // =0x8
	mov	w0, w8
	mov	w1, w9
	mov	w2, w10
	mov	w3, w11
	bl	keep
	adrp	x0, .L.str.1
	add	x0, x0, :lo12:.L.str.1
	bl	printf
	adrp	x0, outer
	add	x0, x0, :lo12:outer
	str	wzr, [x29, #28]
	bl	setjmp
	mov	w19, w0
	adrp	x0, .L.str.2
	add	x0, x0, :lo12:.L.str.2
	mov	w1, w19
	bl	printf
	cmp	w19, #4
	b.le	.LBB4_6
// %bb.1:
	adrp	x0, outer
	add	x0, x0, :lo12:outer
	str	wzr, [x29, #24]
	bl	setjmp
	ldr	w8, [x29, #24]
	add	w9, w8, #1
	str	w9, [x29, #24]
	cbz	w8, .LBB4_7
// %bb.2:
	adrp	x8, depth
	ldr	w2, [x29, #24]
	mov	w1, w0
	ldr	w3, [x8, :lo12:depth]
	adrp	x0, .L.str.4
	add	x0, x0, :lo12:.L.str.4
	bl	printf
	adrp	x1, leave
	add	x1, x1, :lo12:leave
	mov	w0, #10                         // =0xa
	bl	signal
	adrp	x0, around
	add	x0, x0, :lo12:around
	mov	w1, #1                          // =0x1
	bl	__sigsetjmp
	adrp	x19, seen
	mov	w1, w0
	adrp	x0, .L.str.5
	add	x0, x0, :lo12:.L.str.5
	ldr	w2, [x19, :lo12:seen]
	bl	printf
	ldr	w8, [x19, :lo12:seen]
	cmp	w8, #2
	b.gt	.LBB4_4
// %bb.3:
	mov	w0, #10                         // =0xa
	bl	raise
.LBB4_4:
	mov	w1, wzr
	adrp	x0, around
	add	x0, x0, :lo12:around
	bl	__sigsetjmp
	cbz	w0, .LBB4_8
// %bb.5:
	adrp	x0, .L.str.6
	add	x0, x0, :lo12:.L.str.6
	bl	puts
	mov	w0, wzr
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB4_6:
	.cfi_restore_state
	adrp	x0, inner
	add	x0, x0, :lo12:inner
	bl	_setjmp
	ldr	w8, [x29, #28]
	mov	w1, w0
	adrp	x0, .L.str.3
	add	x0, x0, :lo12:.L.str.3
	add	w8, w8, #1
	str	w8, [x29, #28]
	ldr	w2, [x29, #28]
	bl	printf
	ldr	w0, [x29, #28]
	bl	fail
.LBB4_7:
	mov	w1, wzr
	adrp	x0, outer
	add	x0, x0, :lo12:outer
	bl	longjmp
.LBB4_8:
	adrp	x0, around
	add	x0, x0, :lo12:around
	mov	w1, #7                          // =0x7
	bl	__longjmp_chk
.Lfunc_end4:
	.size	main, .Lfunc_end4-main
	.cfi_endproc
                                        // -- End function
	.type	.L.str,@object                  // @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"%d"
	.size	.L.str, 3

	.type	outer,@object                   // @outer
	.bss
	.globl	outer
	.p2align	3, 0x0
outer:
	.zero	512
	.size	outer, 512

	.type	depth,@object                   // @depth
	.globl	depth
	.p2align	2, 0x0
depth:
	.word	0                               // 0x0
	.size	depth, 4

	.type	inner,@object                   // @inner
	.globl	inner
	.p2align	3, 0x0
inner:
	.zero	512
	.size	inner, 512

	.type	seen,@object                    // @seen
	.globl	seen
	.p2align	2, 0x0
seen:
	.word	0                               // 0x0
	.size	seen, 4

	.type	around,@object                  // @around
	.globl	around
	.p2align	3, 0x0
around:
	.zero	512
	.size	around, 512

	.type	.L.str.1,@object                // @.str.1
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.1:
	.asciz	"%g\n"
	.size	.L.str.1, 4

	.type	.L.str.2,@object                // @.str.2
.L.str.2:
	.asciz	"outer %d\n"
	.size	.L.str.2, 10

	.type	.L.str.3,@object                // @.str.3
.L.str.3:
	.asciz	"  inner %d turn %d\n"
	.size	.L.str.3, 20

	.type	.L.str.4,@object                // @.str.4
.L.str.4:
	.asciz	"%d %d %d\n"
	.size	.L.str.4, 10

	.type	.L.str.5,@object                // @.str.5
.L.str.5:
	.asciz	"signal %d seen %d\n"
	.size	.L.str.5, 19

	.type	.L.str.6,@object                // @.str.6
.L.str.6:
	.asciz	"done"
	.size	.L.str.6, 5

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym leave
	.addrsig_sym outer
	.addrsig_sym inner
	.addrsig_sym seen
	.addrsig_sym around
