	.text
	.file	"register_names.c"
	.globl	d1                              // -- Begin function d1
	.p2align	2
	.type	d1,@function
d1:                                     // @d1
// %bb.0:
	adrp	x8, x1
	ldr	w8, [x8, :lo12:x1]
	mul	w0, w8, w0
	ret
.Lfunc_end0:
	.size	d1, .Lfunc_end0-d1
                                        // -- End function
	.globl	main                            // -- Begin function main
	.p2align	2
	.type	main,@function
main:                                   // @main
// %bb.0:
	str	d8, [sp, #-64]!                 // 8-byte Folded Spill
	adrp	x8, s0
	adrp	x9, x1
	stp	x20, x19, [sp, #48]             // 16-byte Folded Spill
	adrp	x10, d0
	ldr	w19, [x8, :lo12:s0]
	ldr	w8, [x9, :lo12:x1]
	adrp	x11, w3
	adrp	x12, v2
	ldr	d0, [x10, :lo12:d0]
	ldr	w11, [x11, :lo12:w3]
	ldr	w12, [x12, :lo12:v2]
	adrp	x13, q1+4
	add	w20, w8, w19
	ldr	w8, [x13, :lo12:q1+4]
	fadd	d8, d0, d0
	add	w11, w12, w11
	adrp	x12, x7
	stp	x22, x21, [sp, #32]             // 16-byte Folded Spill
	add	w21, w11, w8
	ldr	x8, [x12, :lo12:x7]
	str	w20, [x9, :lo12:x1]
	str	w21, [x13, :lo12:q1+4]
	adrp	x9, lr
	mov	w0, #3                          // =0x3
	str	x23, [sp, #24]                  // 8-byte Folded Spill
	ldr	w22, [x9, :lo12:lr]
	ldr	w23, [x8]
	stp	x29, x30, [sp, #8]              // 16-byte Folded Spill
	add	x29, sp, #8
	str	d8, [x10, :lo12:d0]
	bl	d1
	fmov	d0, d8
	mov	w6, w0
	adrp	x0, .L.str
	add	x0, x0, :lo12:.L.str
	mov	w1, w20
	mov	w2, w19
	mov	w3, w21
	mov	w4, w22
	mov	w5, w23
	bl	printf
	ldp	x20, x19, [sp, #48]             // 16-byte Folded Reload
	mov	w0, wzr
	ldp	x22, x21, [sp, #32]             // 16-byte Folded Reload
	ldr	x23, [sp, #24]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp, #8]              // 16-byte Folded Reload
	ldr	d8, [sp], #64                   // 8-byte Folded Reload
	ret
.Lfunc_end1:
	.size	main, .Lfunc_end1-main
                                        // -- End function
	.type	x1,@object                      // @x1
	.data
	.globl	x1
	.p2align	2, 0x0
x1:
	.word	4                               // 0x4
	.size	x1, 4

	.type	s0,@object                      // @s0
	.globl	s0
	.p2align	2, 0x0
s0:
	.word	5                               // 0x5
	.size	s0, 4

	.type	w3,@object                      // @w3
	.globl	w3
	.p2align	2, 0x0
w3:
	.word	7                               // 0x7
	.size	w3, 4

	.type	v2,@object                      // @v2
	.globl	v2
	.p2align	2, 0x0
v2:
	.word	9                               // 0x9
	.size	v2, 4

	.type	lr,@object                      // @lr
	.globl	lr
	.p2align	2, 0x0
lr:
	.word	8                               // 0x8
	.size	lr, 4

	.type	d0,@object                      // @d0
	.globl	d0
	.p2align	3, 0x0
d0:
	.xword	0x4004000000000000              // double 2.5
	.size	d0, 8

	.type	q1,@object                      // @q1
	.globl	q1
	.p2align	2, 0x0
q1:
	.word	1                               // 0x1
	.word	2                               // 0x2
	.word	3                               // 0x3
	.size	q1, 12

	.type	x7,@object                      // @x7
	.globl	x7
	.p2align	3, 0x0
x7:
	.xword	q1+8
	.size	x7, 8

	.type	.L.str,@object                  // @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"%d %d %.1f %d %d %d %d\n"
	.size	.L.str, 24

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym q1
