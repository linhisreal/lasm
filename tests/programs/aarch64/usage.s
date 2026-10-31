	.text
	.file	"usage.c"
	.globl	argc_of                         // -- Begin function argc_of
	.p2align	2
	.type	argc_of,@function
argc_of:                                // @argc_of
// %bb.0:
	ldr	x8, [x1, w0, sxtw #3]
	cmp	x8, #0
	cinc	w0, w0, ne
	ret
.Lfunc_end0:
	.size	argc_of, .Lfunc_end0-argc_of
                                        // -- End function
	.globl	main                            // -- Begin function main
	.p2align	2
	.type	main,@function
main:                                   // @main
// %bb.0:
	stp	x29, x30, [sp, #-48]!           // 16-byte Folded Spill
	str	x21, [sp, #16]                  // 8-byte Folded Spill
	cmp	w0, #1
	mov	x21, x1
	stp	x20, x19, [sp, #32]             // 16-byte Folded Spill
	mov	x20, x2
	mov	w19, w0
	mov	x29, sp
	b.gt	.LBB1_2
// %bb.1:
	ldr	x1, [x21]
	adrp	x0, .L.str
	add	x0, x0, :lo12:.L.str
	bl	printf
.LBB1_2:
	ldr	x8, [x21, w19, sxtw #3]
	ldr	x9, [x20]
	adrp	x0, .L.str.1
	add	x0, x0, :lo12:.L.str.1
	cmp	x8, #0
	cinc	w1, w19, ne
	cmp	x9, #0
	cset	w2, eq
	bl	printf
	ldp	x20, x19, [sp, #32]             // 16-byte Folded Reload
	mov	w0, wzr
	ldr	x21, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #48             // 16-byte Folded Reload
	ret
.Lfunc_end1:
	.size	main, .Lfunc_end1-main
                                        // -- End function
	.type	.L.str,@object                  // @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"usage: %s <name>\n"
	.size	.L.str, 18

	.type	.L.str.1,@object                // @.str.1
.L.str.1:
	.asciz	"%d %d\n"
	.size	.L.str.1, 7

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
