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
	sub	sp, sp, #96
	.cfi_def_cfa_offset 96
	stp	x29, x30, [sp, #16]             // 16-byte Folded Spill
	str	x25, [sp, #32]                  // 8-byte Folded Spill
	stp	x24, x23, [sp, #48]             // 16-byte Folded Spill
	stp	x22, x21, [sp, #64]             // 16-byte Folded Spill
	stp	x20, x19, [sp, #80]             // 16-byte Folded Spill
	add	x29, sp, #16
	.cfi_def_cfa w29, 80
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -24
	.cfi_offset w22, -32
	.cfi_offset w23, -40
	.cfi_offset w24, -48
	.cfi_offset w25, -64
	.cfi_offset w30, -72
	.cfi_offset w29, -80
	.cfi_remember_state
	mov	x0, xzr
	mov	w1, #8192                       // =0x2000
	mov	w2, #7                          // =0x7
	mov	w3, #34                         // =0x22
	mov	w4, #-1                         // =0xffffffff
	mov	x5, xzr
	bl	mmap
	adrp	x21, :got:one
	adrp	x8, :got:one_end
	mov	x19, x0
	ldr	x21, [x21, :got_lo12:one]
	ldr	x8, [x8, :got_lo12:one_end]
	sub	x20, x8, x21
	mov	x1, x21
	mov	x2, x20
	bl	memcpy
	add	x1, x19, x20
	mov	x0, x19
	bl	__clear_cache
	mov	w0, #5                          // =0x5
	blr	x19
	adrp	x22, .L.str
	add	x22, x22, :lo12:.L.str
	mov	w1, w0
	mov	x0, x22
	bl	printf
	adrp	x23, fixed
	add	x23, x23, :lo12:fixed
	mov	w1, #8192                       // =0x2000
	and	x0, x23, #0xfffffffffffff000
	mov	w2, #7                          // =0x7
	bl	mprotect
	mov	w1, w0
	adrp	x0, .L.str.1
	add	x0, x0, :lo12:.L.str.1
	bl	printf
	mov	w0, #5                          // =0x5
	bl	fixed
	mov	w1, w0
	mov	x0, x22
	bl	printf
	and	x22, x23, #0xfffffffffffffffe
	mov	x1, x21
	mov	x2, x20
	mov	x0, x22
	bl	memcpy
	add	x1, x22, x20
	mov	x0, x22
	bl	__clear_cache
	str	x23, [x29, #24]
	mov	w0, #5                          // =0x5
	ldr	x8, [x29, #24]
	blr	x8
	mov	w1, w0
	adrp	x0, .L.str.2
	add	x0, x0, :lo12:.L.str.2
	bl	printf
	mov	x0, xzr
	bl	fflush
	bl	fork
	cbz	w0, .LBB1_2
// %bb.1:
	sub	x1, x29, #4
	mov	w2, wzr
	bl	waitpid
	ldur	w8, [x29, #-4]
	mov	w0, #7                          // =0x7
	asr	w20, w8, #8
	blr	x19
	ldr	x8, [x29, #24]
	mov	w19, w0
	mov	w0, #7                          // =0x7
	blr	x8
	mov	w3, w0
	adrp	x0, .L.str.5
	add	x0, x0, :lo12:.L.str.5
	mov	w1, w20
	mov	w2, w19
	bl	printf
	mov	x0, xzr
	bl	fflush
	mov	w0, wzr
	.cfi_def_cfa wsp, 96
	ldp	x20, x19, [sp, #80]             // 16-byte Folded Reload
	ldr	x25, [sp, #32]                  // 8-byte Folded Reload
	ldp	x22, x21, [sp, #64]             // 16-byte Folded Reload
	ldp	x24, x23, [sp, #48]             // 16-byte Folded Reload
	ldp	x29, x30, [sp, #16]             // 16-byte Folded Reload
	add	sp, sp, #96
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w22
	.cfi_restore w23
	.cfi_restore w24
	.cfi_restore w25
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB1_2:
	.cfi_restore_state
	mov	w0, #7                          // =0x7
	blr	x19
	ldr	x8, [x29, #24]
	mov	w23, w0
	mov	w0, #7                          // =0x7
	blr	x8
	mov	w2, w0
	adrp	x0, .L.str.3
	add	x0, x0, :lo12:.L.str.3
	mov	w1, w23
	bl	printf
	adrp	x23, :got:two
	adrp	x8, :got:two_end
	mov	x0, x19
	ldr	x23, [x23, :got_lo12:two]
	ldr	x8, [x8, :got_lo12:two_end]
	sub	x24, x8, x23
	mov	x1, x23
	mov	x2, x24
	bl	memcpy
	add	x1, x19, x24
	mov	x0, x19
	bl	__clear_cache
	add	x25, x19, #1, lsl #12           // =4096
	mov	x1, x21
	mov	x2, x20
	mov	x0, x25
	bl	memcpy
	add	x1, x25, x20
	mov	x0, x25
	bl	__clear_cache
	mov	x0, x22
	mov	x1, x23
	mov	x2, x24
	bl	memcpy
	add	x1, x22, x24
	mov	x0, x22
	bl	__clear_cache
	mov	w0, #7                          // =0x7
	blr	x19
	mov	w19, w0
	mov	w0, #7                          // =0x7
	blr	x25
	ldr	x8, [x29, #24]
	mov	w20, w0
	mov	w0, #7                          // =0x7
	blr	x8
	mov	w3, w0
	adrp	x0, .L.str.4
	add	x0, x0, :lo12:.L.str.4
	mov	w1, w19
	mov	w2, w20
	bl	printf
	mov	x0, xzr
	bl	fflush
	mov	w0, #3                          // =0x3
	bl	_exit
.Lfunc_end1:
	.size	main, .Lfunc_end1-main
	.cfi_endproc
                                        // -- End function
	.type	.L.str,@object                  // @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"%d\n"
	.size	.L.str, 4

	.type	.L.str.1,@object                // @.str.1
.L.str.1:
	.asciz	"mprotect %d\n"
	.size	.L.str.1, 13

	.type	.L.str.2,@object                // @.str.2
.L.str.2:
	.asciz	"changed %d\n"
	.size	.L.str.2, 12

	.type	.L.str.3,@object                // @.str.3
.L.str.3:
	.asciz	"child %d %d\n"
	.size	.L.str.3, 13

	.type	.L.str.4,@object                // @.str.4
.L.str.4:
	.asciz	"child %d %d %d\n"
	.size	.L.str.4, 16

	.type	.L.str.5,@object                // @.str.5
.L.str.5:
	.asciz	"parent %d %d %d\n"
	.size	.L.str.5, 17

