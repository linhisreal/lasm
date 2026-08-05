	.text
	.file	"time.c"
	.globl	main                            // -- Begin function main
	.p2align	2
	.type	main,@function
main:                                   // @main
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #96
	.cfi_def_cfa_offset 96
	stp	x29, x30, [sp, #48]             // 16-byte Folded Spill
	str	x21, [sp, #64]                  // 8-byte Folded Spill
	stp	x20, x19, [sp, #80]             // 16-byte Folded Spill
	add	x29, sp, #48
	.cfi_def_cfa w29, 48
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -32
	.cfi_offset w30, -40
	.cfi_offset w29, -48
	add	x0, x29, #24
	str	xzr, [x29, #24]
	bl	time
	ldr	x8, [x29, #24]
	mov	w9, #61696                      // =0xf100
	movk	w9, #25939, lsl #16
	cmp	x8, x0
	adrp	x0, .L.str
	add	x0, x0, :lo12:.L.str
	cset	w1, eq
	cmp	x8, x9
	cset	w2, gt
	bl	printf
	sub	x1, x29, #16
	mov	w0, wzr
	bl	clock_gettime
	adrp	x19, .L.str.1
	add	x19, x19, :lo12:.L.str.1
	mov	w1, w0
	mov	x0, x19
	bl	printf
	ldp	x9, x10, [x29, #-16]
	adrp	x20, .L.str.2
	add	x20, x20, :lo12:.L.str.2
	ldr	x8, [x29, #24]
	mov	x0, x20
	cmp	x9, x8
	add	x8, x8, #5
	ccmp	x9, x8, #0, ge
	mov	w8, #51712                      // =0xca00
	movk	w8, #15258, lsl #16
	cset	w1, le
	cmp	x10, x8
	cset	w2, lo
	bl	printf
	mov	x0, sp
	mov	x1, xzr
	bl	gettimeofday
	mov	w1, w0
	mov	x0, x19
	bl	printf
	ldr	x8, [sp]
	ldur	x9, [x29, #-16]
	mov	x0, x20
	ldr	w10, [sp, #8]
	cmp	x8, x9
	add	x9, x9, #5
	ccmp	x8, x9, #0, ge
	mov	w8, #16960                      // =0x4240
	movk	w8, #15, lsl #16
	cset	w1, le
	cmp	w10, w8
	cset	w2, lo
	bl	printf
	sub	x1, x29, #16
	mov	w0, #1                          // =0x1
	bl	clock_gettime
	mov	w19, wzr
	mov	w20, #200                       // =0xc8
	b	.LBB0_2
.LBB0_1:                                //   in Loop: Header=BB0_2 Depth=1
	ldr	q0, [sp, #16]
	subs	w20, w20, #1
	add	w19, w19, w21
	stur	q0, [x29, #-16]
	b.eq	.LBB0_4
.LBB0_2:                                // =>This Inner Loop Header: Depth=1
	add	x1, sp, #16
	mov	w0, #1                          // =0x1
	mov	w21, #1                         // =0x1
	bl	clock_gettime
	ldr	x8, [sp, #16]
	ldur	x9, [x29, #-16]
	cmp	x8, x9
	b.lt	.LBB0_1
// %bb.3:                               //   in Loop: Header=BB0_2 Depth=1
	ldr	x8, [sp, #24]
	ldur	x9, [x29, #-8]
	ccmp	x8, x9, #0, eq
	cset	w21, lt
	b	.LBB0_1
.LBB0_4:
	sub	x1, x29, #16
	mov	w0, #99                         // =0x63
	bl	clock_gettime
	adrp	x20, .L.str
	add	x20, x20, :lo12:.L.str
	mov	w2, w0
	mov	x0, x20
	mov	w1, w19
	bl	printf
	bl	clock
	mov	x19, x0
	lsr	x21, x0, #63
	bl	clock
	mov	w8, #16960                      // =0x4240
	sub	x9, x0, x19
	eor	w1, w21, #0x1
	movk	w8, #15, lsl #16
	mov	x0, x20
	cmp	x9, x8
	cset	w2, lt
	bl	printf
	sub	x0, x29, #16
	mov	w1, #1                          // =0x1
	bl	timespec_get
	ldr	x1, [x29, #24]
	mov	w19, w0
	add	x0, x1, #90
	bl	difftime
	adrp	x0, .L.str.3
	add	x0, x0, :lo12:.L.str.3
	mov	w1, w19
	bl	printf
	mov	w0, wzr
	.cfi_def_cfa wsp, 96
	ldp	x20, x19, [sp, #80]             // 16-byte Folded Reload
	ldr	x21, [sp, #64]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp, #48]             // 16-byte Folded Reload
	add	sp, sp, #96
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cfi_endproc
                                        // -- End function
	.type	.L.str,@object                  // @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"%d %d\n"
	.size	.L.str, 7

	.type	.L.str.1,@object                // @.str.1
.L.str.1:
	.asciz	"%d"
	.size	.L.str.1, 3

	.type	.L.str.2,@object                // @.str.2
.L.str.2:
	.asciz	" %d %d\n"
	.size	.L.str.2, 8

	.type	.L.str.3,@object                // @.str.3
.L.str.3:
	.asciz	"%d %g\n"
	.size	.L.str.3, 7

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
