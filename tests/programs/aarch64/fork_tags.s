# exit: 0
	.text
	.file	"tags.c"
	.globl	main                            // -- Begin function main
	.p2align	2
	.type	main,@function
main:                                   // @main
	.cfi_startproc
// %bb.0:
	stp	x29, x30, [sp, #-64]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 64
	str	x23, [sp, #16]                  // 8-byte Folded Spill
	stp	x22, x21, [sp, #32]             // 16-byte Folded Spill
	stp	x20, x19, [sp, #48]             // 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 64
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -24
	.cfi_offset w22, -32
	.cfi_offset w23, -48
	.cfi_offset w30, -56
	.cfi_offset w29, -64
	mov	w1, #65523                      // =0xfff3
	mov	w0, #55                         // =0x37
	mov	w2, wzr
	movk	w1, #7, lsl #16
	mov	w3, wzr
	mov	w4, wzr
	bl	prctl
	mov	w1, w0
	adrp	x0, .L.str
	add	x0, x0, :lo12:.L.str
	bl	printf
	mov	x0, xzr
	mov	w1, #4096                       // =0x1000
	mov	w2, #35                         // =0x23
	mov	w3, #34                         // =0x22
	mov	w4, #-1                         // =0xffffffff
	mov	x5, xzr
	bl	mmap
	mov	w19, #1                         // =0x1
	add	x9, x0, #16
	mov	x20, x0
	irg	x21, x0, x19
	adrp	x0, .L.str.1
	add	x0, x0, :lo12:.L.str.1
	ubfx	x8, x21, #56, #4
	lsl	x8, x19, x8
	orr	x22, x8, #0x1
	lsr	x8, x21, #56
	irg	x23, x9, x22
	mov	w9, #5                          // =0x5
	stg	x21, [x21]
	cmp	x8, x23, lsr #56
	stg	x23, [x23]
	str	w9, [x21]
	mov	w9, #6                          // =0x6
	cset	w1, ne
	str	w9, [x23]
	bl	printf
	mov	x0, xzr
	bl	fflush
	bl	fork
	cbz	w0, .LBB0_2
// %bb.1:
	add	x1, x29, #28
	mov	w2, wzr
	bl	waitpid
	ldr	w8, [x21]
	adrp	x0, .L.str.5
	add	x0, x0, :lo12:.L.str.5
	add	w2, w8, #1
	str	w2, [x21]
	ldr	w8, [x29, #28]
	and	w1, w8, #0x7f
	bl	printf
	mov	x0, xzr
	bl	fflush
	mov	w19, wzr
	b	.LBB0_3
.LBB0_2:
	mov	x8, x20
	ldr	w1, [x21]
	ldr	w2, [x23]
	ldg	x8, [x20]
	adrp	x0, .L.str.2
	add	x0, x0, :lo12:.L.str.2
	cmp	x8, x21
	cset	w3, eq
	bl	printf
	irg	x8, x20, x22
	mov	w9, #9                          // =0x9
	adrp	x0, .L.str.3
	add	x0, x0, :lo12:.L.str.3
	mov	w1, #9                          // =0x9
	stg	x8, [x8]
	str	w9, [x8]
	bl	printf
	mov	x0, xzr
	bl	fflush
	adrp	x0, .Lstr
	add	x0, x0, :lo12:.Lstr
	str	w19, [x21]
	bl	puts
.LBB0_3:
	mov	w0, w19
	.cfi_def_cfa wsp, 64
	ldp	x20, x19, [sp, #48]             // 16-byte Folded Reload
	ldr	x23, [sp, #16]                  // 8-byte Folded Reload
	ldp	x22, x21, [sp, #32]             // 16-byte Folded Reload
	ldp	x29, x30, [sp], #64             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w22
	.cfi_restore w23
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
	.asciz	"prctl %d\n"
	.size	.L.str, 10

	.type	.L.str.1,@object                // @.str.1
.L.str.1:
	.asciz	"tags %d\n"
	.size	.L.str.1, 9

	.type	.L.str.2,@object                // @.str.2
.L.str.2:
	.asciz	"child %d %d %d\n"
	.size	.L.str.2, 16

	.type	.L.str.3,@object                // @.str.3
.L.str.3:
	.asciz	"child %d\n"
	.size	.L.str.3, 10

	.type	.L.str.5,@object                // @.str.5
.L.str.5:
	.asciz	"signal %d, parent %d\n"
	.size	.L.str.5, 22

	.type	.Lstr,@object                   // @str
.Lstr:
	.asciz	"no"
	.size	.Lstr, 3

