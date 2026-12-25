# exit: 0
	.text
	.file	"register_names.c"
	.globl	set                             // -- Begin function set
	.p2align	2
	.type	set,@function
set:                                    // @set
	.cfi_startproc
// %bb.0:
	mov	x9, xzr
	mov	w8, w0
	adrp	x10, .L_MergedGlobals
	add	x10, x10, :lo12:.L_MergedGlobals
.LBB0_1:                                // =>This Inner Loop Header: Depth=1
	cmp	x9, #4
	b.eq	.LBB0_3
// %bb.2:                               //   in Loop: Header=BB0_1 Depth=1
	add	x11, x10, x9, lsl #2
	add	w12, w8, w9
	add	x9, x9, #1
	str	w12, [x11, #4]
	b	.LBB0_1
.LBB0_3:
	adrp	x10, .L_MergedGlobals.1
	add	x10, x10, :lo12:.L_MergedGlobals.1
	and	w9, w0, #0x7
	ldr	w11, [x10, #12]
	add	x9, x10, w9, uxtw #2
	stp	w0, w0, [x10, #4]
	strb	w0, [x10, #21]
	add	w11, w11, w0
	str	w8, [x9, #32]
	stp	w11, w11, [x10, #12]
	strb	w0, [x10, #2]
	ret
.Lfunc_end0:
	.size	set, .Lfunc_end0-set
	.cfi_endproc
                                        // -- End function
	.globl	main                            // -- Begin function main
	.p2align	2
	.type	main,@function
main:                                   // @main
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #32
	stp	x29, x30, [sp, #16]             // 16-byte Folded Spill
	add	x29, sp, #16
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	mov	w0, #4                          // =0x4
	bl	set
	adrp	x8, .L_MergedGlobals
	add	x8, x8, :lo12:.L_MergedGlobals
	adrp	x9, .L_MergedGlobals.1+2
	add	x9, x9, :lo12:.L_MergedGlobals.1+2
	ldr	w1, [x8, #12]
	ldr	w3, [x8]
	ldur	w2, [x9, #46]
	ldur	w4, [x9, #2]
	ldur	w5, [x9, #6]
	ldur	w6, [x9, #14]
	ldrb	w7, [x9, #19]
	ldrb	w8, [x9]
	adrp	x0, .L.str
	add	x0, x0, :lo12:.L.str
	str	w8, [sp]
	bl	printf
	ldp	x29, x30, [sp, #16]             // 16-byte Folded Reload
	mov	w0, wzr
	add	sp, sp, #32
	ret
.Lfunc_end1:
	.size	main, .Lfunc_end1-main
	.cfi_endproc
                                        // -- End function
	.type	.L.str,@object                  // @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"%d %d %d %d %d %d %d %d\n"
	.size	.L.str, 25

	.type	.L_MergedGlobals,@object        // @_MergedGlobals
	.data
	.p2align	2, 0x0
.L_MergedGlobals:
	.word	3                               // 0x3
	.word	1                               // 0x1
	.word	2                               // 0x2
	.word	3                               // 0x3
	.word	4                               // 0x4
	.size	.L_MergedGlobals, 20

	.type	.L_MergedGlobals.1,@object      // @_MergedGlobals.1
	.local	.L_MergedGlobals.1
	.comm	.L_MergedGlobals.1,64,4
	.globl	x1
.set x1, .L_MergedGlobals
	.size	x1, 4
	.globl	s0
.set s0, .L_MergedGlobals+4
	.size	s0, 16
	.globl	h0
.set h0, .L_MergedGlobals.1
	.size	h0, 3
.set q0.0, .L_MergedGlobals.1+4
	.size	q0.0, 4
.set r0.0, .L_MergedGlobals.1+8
	.size	r0.0, 4
	.globl	v0
.set v0, .L_MergedGlobals.1+12
	.size	v0, 4
	.globl	w0
.set w0, .L_MergedGlobals.1+16
	.size	w0, 4
	.globl	b0
.set b0, .L_MergedGlobals.1+20
	.size	b0, 9
.set d0, .L_MergedGlobals.1+32
	.size	d0, 32
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym .L_MergedGlobals
	.addrsig_sym .L_MergedGlobals.1
