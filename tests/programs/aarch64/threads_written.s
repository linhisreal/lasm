# exit: 0
	.text
	.file	"written.c"
                                        // Start of file scope inline assembly
	.globl	one
one:
	add	w0, w0, #1
	ret
	.globl	one_end
one_end:
	.globl	two
two:
	add	w0, w0, w0
	add	w0, w0, #2
	ret
	.globl	two_end
two_end:
	.globl	spin
spin:
	ldar	w1, [x0]
	cbz	w1, spin
	mov	w0, w1
	ret
	.globl	spin_end
spin_end:
	.globl	count
count:
	ldaxr	w2, [x0]
	b	.Ltmp0
.Ltmp0:
	b	.Ltmp1
.Ltmp1:
	add	w2, w2, #1
	stlxr	w3, w2, [x0]
	cbnz	w3, count
	subs	w1, w1, #1
	b.ne	count
	ret
	.globl	count_end
count_end:

                                        // End of file scope inline assembly
	.globl	fixed                           // -- Begin function fixed
	.p2align	2
	.type	fixed,@function
fixed:                                  // @fixed
	.cfi_startproc
// %bb.0:
	add	w8, w0, w0, lsl #1
	add	w0, w8, #1
	ret
.Lfunc_end0:
	.size	fixed, .Lfunc_end0-fixed
	.cfi_endproc
                                        // -- End function
	.globl	main                            // -- Begin function main
	.p2align	2
	.type	main,@function
main:                                   // @main
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #80
	.cfi_def_cfa_offset 80
	stp	x29, x30, [sp, #32]             // 16-byte Folded Spill
	stp	x22, x21, [sp, #48]             // 16-byte Folded Spill
	stp	x20, x19, [sp, #64]             // 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 48
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -24
	.cfi_offset w22, -32
	.cfi_offset w30, -40
	.cfi_offset w29, -48
	mov	w22, #1090                      // =0x442
	adrp	x19, fixed
	add	x19, x19, :lo12:fixed
	mov	x0, xzr
	mov	w1, #4096                       // =0x1000
	mov	w2, #7                          // =0x7
	mov	w3, #34                         // =0x22
	mov	w4, #-1                         // =0xffffffff
	mov	x5, xzr
	movk	w22, #4352, lsl #16
	stur	x19, [x29, #-8]
	bl	mmap
	adrp	x21, code
	mov	w1, #8192                       // =0x2000
	mov	w2, #7                          // =0x7
	str	x0, [x21, :lo12:code]
	and	x0, x19, #0xfffffffffffff000
	bl	mprotect
	ldr	x19, [x21, :lo12:code]
	adrp	x1, one
	add	x1, x1, :lo12:one
	adrp	x8, one_end
	add	x8, x8, :lo12:one_end
	sub	x20, x8, x1
	mov	x0, x19
	mov	x2, x20
	bl	memcpy
	add	x1, x19, x20
	mov	x0, x19
	bl	__clear_cache
	ldr	x8, [x21, :lo12:code]
	adrp	x1, spin
	add	x1, x1, :lo12:spin
	add	x19, x8, #256
	adrp	x8, spin_end
	add	x8, x8, :lo12:spin_end
	sub	x20, x8, x1
	mov	x0, x19
	mov	x2, x20
	bl	memcpy
	add	x1, x19, x20
	mov	x0, x19
	bl	__clear_cache
	ldr	x8, [x21, :lo12:code]
	adrp	x1, count
	add	x1, x1, :lo12:count
	add	x19, x8, #512
	adrp	x8, count_end
	add	x8, x8, :lo12:count_end
	sub	x20, x8, x1
	mov	x0, x19
	mov	x2, x20
	bl	memcpy
	add	x1, x19, x20
	mov	x0, x19
	bl	__clear_cache
	ldr	x8, [x21, :lo12:code]
	ldr	w9, [x8, #512]
	add	x0, x8, #512
	cmp	w9, w22
	b.ne	.LBB1_2
// %bb.1:
	add	w9, w22, #1024
	str	w9, [x0]
.LBB1_2:
	ldr	w9, [x8, #516]
	cmp	w9, w22
	b.ne	.LBB1_4
// %bb.3:
	add	w9, w22, #1024
	str	w9, [x8, #516]
.LBB1_4:
	ldr	w9, [x8, #520]
	cmp	w9, w22
	b.ne	.LBB1_6
// %bb.5:
	add	w9, w22, #1024
	str	w9, [x8, #520]
.LBB1_6:
	ldr	w9, [x8, #524]
	cmp	w9, w22
	b.ne	.LBB1_8
// %bb.7:
	add	w9, w22, #1024
	str	w9, [x8, #524]
.LBB1_8:
	ldr	w9, [x8, #528]
	cmp	w9, w22
	b.ne	.LBB1_10
// %bb.9:
	add	w9, w22, #1024
	str	w9, [x8, #528]
.LBB1_10:
	ldr	w9, [x8, #532]
	cmp	w9, w22
	b.ne	.LBB1_12
// %bb.11:
	add	w9, w22, #1024
	str	w9, [x8, #532]
.LBB1_12:
	ldr	w9, [x8, #536]
	cmp	w9, w22
	b.ne	.LBB1_14
// %bb.13:
	add	w9, w22, #1024
	str	w9, [x8, #536]
.LBB1_14:
	ldr	w9, [x8, #540]
	cmp	w9, w22
	b.ne	.LBB1_16
// %bb.15:
	add	w9, w22, #1024
	str	w9, [x8, #540]
.LBB1_16:
	ldr	w9, [x8, #544]
	cmp	w9, w22
	b.ne	.LBB1_18
// %bb.17:
	add	w9, w22, #1024
	str	w9, [x8, #544]
.LBB1_18:
	ldr	w9, [x8, #548]
	cmp	w9, w22
	b.ne	.LBB1_20
// %bb.19:
	add	w9, w22, #1024
	str	w9, [x8, #548]
.LBB1_20:
	ldr	w9, [x8, #552]
	cmp	w9, w22
	b.ne	.LBB1_22
// %bb.21:
	add	w9, w22, #1024
	str	w9, [x8, #552]
.LBB1_22:
	ldr	w9, [x8, #556]
	cmp	w9, w22
	b.ne	.LBB1_24
// %bb.23:
	add	w9, w22, #1024
	str	w9, [x8, #556]
.LBB1_24:
	add	x1, x8, #560
	bl	__clear_cache
	adrp	x2, waits
	add	x2, x2, :lo12:waits
	add	x0, sp, #16
	mov	x1, xzr
	mov	x3, xzr
	bl	pthread_create
	mov	w1, w0
	adrp	x0, .L.str
	add	x0, x0, :lo12:.L.str
	bl	printf
	bl	sched_yield
	ldr	x8, [x21, :lo12:code]
	mov	w0, #5                          // =0x5
	blr	x8
	ldur	x8, [x29, #-8]
	mov	w19, w0
	mov	w0, #5                          // =0x5
	blr	x8
	mov	w2, w0
	adrp	x0, .L.str.1
	add	x0, x0, :lo12:.L.str.1
	mov	w1, w19
	bl	printf
	adrp	x22, flag
	mov	w8, #42                         // =0x2a
	mov	x1, sp
	str	w8, [x22, :lo12:flag]
	ldr	x0, [sp, #16]
	bl	pthread_join
	ldr	x8, [x21, :lo12:code]
	ldr	w19, [sp]
	mov	w0, #5                          // =0x5
	blr	x8
	ldur	x8, [x29, #-8]
	mov	w20, w0
	mov	w0, #5                          // =0x5
	blr	x8
	mov	w3, w0
	adrp	x0, .L.str.2
	add	x0, x0, :lo12:.L.str.2
	mov	w1, w19
	mov	w2, w20
	bl	printf
	adrp	x19, counts
	add	x19, x19, :lo12:counts
	add	x0, sp, #16
	mov	x1, xzr
	mov	x2, x19
	mov	x3, xzr
	str	wzr, [x22, :lo12:flag]
	bl	pthread_create
	add	x0, sp, #8
	mov	x1, xzr
	mov	x2, x19
	mov	x3, xzr
	bl	pthread_create
	ldr	x8, [x21, :lo12:code]
	adrp	x19, total
	add	x19, x19, :lo12:total
	mov	x0, x19
	mov	w1, #40000                      // =0x9c40
	add	x8, x8, #512
	blr	x8
	ldr	x0, [sp, #16]
	mov	x1, xzr
	bl	pthread_join
	ldr	x0, [sp, #8]
	mov	x1, xzr
	bl	pthread_join
	ldr	w1, [x19]
	adrp	x0, .L.str.3
	add	x0, x0, :lo12:.L.str.3
	bl	printf
	ldur	x2, [x29, #-8]
	add	x0, sp, #16
	mov	x1, xzr
	mov	w3, #20                         // =0x14
	bl	pthread_create
	ldr	x0, [sp, #16]
	mov	x1, sp
	bl	pthread_join
	ldr	w1, [sp]
	adrp	x0, .L.str.4
	add	x0, x0, :lo12:.L.str.4
	bl	printf
	mov	w0, wzr
	.cfi_def_cfa wsp, 80
	ldp	x20, x19, [sp, #64]             // 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             // 16-byte Folded Reload
	ldp	x29, x30, [sp, #32]             // 16-byte Folded Reload
	add	sp, sp, #80
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w22
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end1:
	.size	main, .Lfunc_end1-main
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function waits
	.type	waits,@function
waits:                                  // @waits
	.cfi_startproc
// %bb.0:
	stp	x29, x30, [sp, #-48]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 48
	stp	x22, x21, [sp, #16]             // 16-byte Folded Spill
	stp	x20, x19, [sp, #32]             // 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 48
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -24
	.cfi_offset w22, -32
	.cfi_offset w30, -40
	.cfi_offset w29, -48
	adrp	x20, code
	adrp	x0, flag
	add	x0, x0, :lo12:flag
	ldr	x8, [x20, :lo12:code]
	add	x8, x8, #256
	blr	x8
	ldr	x20, [x20, :lo12:code]
	adrp	x21, two
	add	x21, x21, :lo12:two
	adrp	x8, two_end
	add	x8, x8, :lo12:two_end
	mov	w19, w0
	sub	x22, x8, x21
	mov	x0, x20
	mov	x1, x21
	mov	x2, x22
	bl	memcpy
	add	x1, x20, x22
	mov	x0, x20
	bl	__clear_cache
	adrp	x8, fixed
	add	x8, x8, :lo12:fixed
	mov	x1, x21
	and	x20, x8, #0xfffffffffffffffe
	mov	x2, x22
	mov	x0, x20
	bl	memcpy
	add	x1, x20, x22
	mov	x0, x20
	bl	__clear_cache
	sxtw	x0, w19
	.cfi_def_cfa wsp, 48
	ldp	x20, x19, [sp, #32]             // 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             // 16-byte Folded Reload
	ldp	x29, x30, [sp], #48             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w22
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end2:
	.size	waits, .Lfunc_end2-waits
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function counts
	.type	counts,@function
counts:                                 // @counts
	.cfi_startproc
// %bb.0:
	stp	x29, x30, [sp, #-16]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 16
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	adrp	x8, code
	adrp	x0, total
	add	x0, x0, :lo12:total
	ldr	x8, [x8, :lo12:code]
	mov	w1, #40000                      // =0x9c40
	add	x8, x8, #512
	blr	x8
	mov	x0, xzr
	.cfi_def_cfa wsp, 16
	ldp	x29, x30, [sp], #16             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end3:
	.size	counts, .Lfunc_end3-counts
	.cfi_endproc
                                        // -- End function
	.type	code,@object                    // @code
	.local	code
	.comm	code,8,8
	.type	.L.str,@object                  // @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"create %d\n"
	.size	.L.str, 11

	.type	.L.str.1,@object                // @.str.1
.L.str.1:
	.asciz	"%d %d\n"
	.size	.L.str.1, 7

	.type	flag,@object                    // @flag
	.local	flag
	.comm	flag,4,4
	.type	.L.str.2,@object                // @.str.2
.L.str.2:
	.asciz	"saw %d, then %d %d\n"
	.size	.L.str.2, 20

	.type	.L.str.3,@object                // @.str.3
.L.str.3:
	.asciz	"total %d\n"
	.size	.L.str.3, 10

	.type	total,@object                   // @total
	.local	total
	.comm	total,4,4
	.type	.L.str.4,@object                // @.str.4
.L.str.4:
	.asciz	"%d\n"
	.size	.L.str.4, 4

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
