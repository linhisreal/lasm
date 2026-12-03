	.text
	.file	"constants.cpp"
	.globl	main                            // -- Begin function main
	.p2align	2
	.type	main,@function
main:                                   // @main
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #64
	.cfi_def_cfa_offset 64
	stp	x29, x30, [sp, #32]             // 16-byte Folded Spill
	str	x19, [sp, #48]                  // 8-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 32
	.cfi_offset w19, -16
	.cfi_offset w30, -24
	.cfi_offset w29, -32
	adrp	x1, _ZL6caughti
	add	x1, x1, :lo12:_ZL6caughti
	mov	w0, #11                         // =0xb
	bl	signal
	adrp	x8, _ZL5table
	add	x8, x8, :lo12:_ZL5table
	add	x0, x29, #24
	str	x8, [x29, #24]
	adrp	x8, _ZL4kept
	add	x8, x8, :lo12:_ZL4kept
	stur	x8, [x29, #-8]
	adrp	x8, .L.str
	add	x8, x8, :lo12:.L.str
	str	x8, [sp, #16]
	bl	_ZL7attemptIZ4mainE3$_0EvPKcT_
	add	x0, sp, #16
	bl	_ZL7attemptIZ4mainE3$_1EvPKcT_
	add	x0, x29, #24
	sub	x1, x29, #8
	bl	_ZL7attemptIZ4mainE3$_2EvPKcT_
	sub	x0, x29, #8
	add	x1, x29, #24
	bl	_ZL7attemptIZ4mainE3$_3EvPKcT_
	ldr	x8, [x29, #24]
	adrp	x0, .L.str.5
	add	x0, x0, :lo12:.L.str.5
	ldr	w1, [x8, #8]
	ldr	x2, [sp, #16]
	ldur	x8, [x29, #-8]
	ldr	w3, [x8, #8]
	bl	printf
	ldr	x0, [x29, #24]
	mov	w1, #4096                       // =0x1000
	mov	w2, #3                          // =0x3
	bl	mprotect
	adrp	x19, .L.str.6
	add	x19, x19, :lo12:.L.str.6
	mov	w1, w0
	mov	x0, x19
	bl	printf
	adrp	x8, _ZL5other
	add	x8, x8, :lo12:_ZL5other
	add	x0, x29, #24
	str	x8, [sp, #8]
	bl	_ZL7attemptIZ4mainE3$_4EvPKcT_
	add	x0, sp, #8
	bl	_ZL7attemptIZ4mainE3$_5EvPKcT_
	ldr	x8, [x29, #24]
	adrp	x0, .L.str.8
	add	x0, x0, :lo12:.L.str.8
	ldr	w1, [x8, #8]
	ldr	x8, [sp, #8]
	ldr	w2, [x8, #4]
	bl	printf
	ldr	x0, [x29, #24]
	mov	w1, #4096                       // =0x1000
	mov	w2, #1                          // =0x1
	bl	mprotect
	mov	w1, w0
	mov	x0, x19
	bl	printf
	add	x0, x29, #24
	bl	_ZL7attemptIZ4mainE3$_6EvPKcT_
	mov	w0, wzr
	.cfi_def_cfa wsp, 64
	ldp	x29, x30, [sp, #32]             // 16-byte Folded Reload
	ldr	x19, [sp, #48]                  // 8-byte Folded Reload
	add	sp, sp, #64
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZL6caughti
	.type	_ZL6caughti,@function
_ZL6caughti:                            // @_ZL6caughti
	.cfi_startproc
// %bb.0:
	stp	x29, x30, [sp, #-16]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 16
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	adrp	x0, _ZL4back
	add	x0, x0, :lo12:_ZL4back
	mov	w1, #1                          // =0x1
	bl	siglongjmp
.Lfunc_end1:
	.size	_ZL6caughti, .Lfunc_end1-_ZL6caughti
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZL7attemptIZ4mainE3$_0EvPKcT_
	.type	_ZL7attemptIZ4mainE3$_0EvPKcT_,@function
_ZL7attemptIZ4mainE3$_0EvPKcT_:         // @"_ZL7attemptIZ4mainE3$_0EvPKcT_"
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
	mov	x19, x0
	adrp	x0, _ZL4back
	add	x0, x0, :lo12:_ZL4back
	mov	w1, #1                          // =0x1
	bl	__sigsetjmp
	cbz	w0, .LBB2_2
// %bb.1:
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	b	.LBB2_3
.LBB2_2:
	ldr	x8, [x19]
	mov	w9, #9                          // =0x9
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	str	w9, [x8, #8]
.LBB2_3:
	adrp	x1, .L.str.1
	add	x1, x1, :lo12:.L.str.1
	bl	printf
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end2:
	.size	_ZL7attemptIZ4mainE3$_0EvPKcT_, .Lfunc_end2-_ZL7attemptIZ4mainE3$_0EvPKcT_
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZL7attemptIZ4mainE3$_1EvPKcT_
	.type	_ZL7attemptIZ4mainE3$_1EvPKcT_,@function
_ZL7attemptIZ4mainE3$_1EvPKcT_:         // @"_ZL7attemptIZ4mainE3$_1EvPKcT_"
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
	mov	x19, x0
	adrp	x0, _ZL4back
	add	x0, x0, :lo12:_ZL4back
	mov	w1, #1                          // =0x1
	bl	__sigsetjmp
	cbz	w0, .LBB3_2
// %bb.1:
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	b	.LBB3_3
.LBB3_2:
	ldr	x8, [x19]
	mov	w9, #87                         // =0x57
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	strb	w9, [x8]
.LBB3_3:
	adrp	x1, .L.str.2
	add	x1, x1, :lo12:.L.str.2
	bl	printf
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end3:
	.size	_ZL7attemptIZ4mainE3$_1EvPKcT_, .Lfunc_end3-_ZL7attemptIZ4mainE3$_1EvPKcT_
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZL7attemptIZ4mainE3$_2EvPKcT_
	.type	_ZL7attemptIZ4mainE3$_2EvPKcT_,@function
_ZL7attemptIZ4mainE3$_2EvPKcT_:         // @"_ZL7attemptIZ4mainE3$_2EvPKcT_"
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
	mov	x20, x1
	mov	x19, x0
	adrp	x0, _ZL4back
	add	x0, x0, :lo12:_ZL4back
	mov	w1, #1                          // =0x1
	bl	__sigsetjmp
	cbz	w0, .LBB4_2
// %bb.1:
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	b	.LBB4_3
.LBB4_2:
	ldr	x8, [x19]
	ldr	x9, [x20]
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	ldr	q0, [x9]
	str	q0, [x8]
.LBB4_3:
	adrp	x1, .L.str.3
	add	x1, x1, :lo12:.L.str.3
	bl	printf
	.cfi_def_cfa wsp, 32
	ldp	x20, x19, [sp, #16]             // 16-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end4:
	.size	_ZL7attemptIZ4mainE3$_2EvPKcT_, .Lfunc_end4-_ZL7attemptIZ4mainE3$_2EvPKcT_
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZL7attemptIZ4mainE3$_3EvPKcT_
	.type	_ZL7attemptIZ4mainE3$_3EvPKcT_,@function
_ZL7attemptIZ4mainE3$_3EvPKcT_:         // @"_ZL7attemptIZ4mainE3$_3EvPKcT_"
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
	mov	x20, x1
	mov	x19, x0
	adrp	x0, _ZL4back
	add	x0, x0, :lo12:_ZL4back
	mov	w1, #1                          // =0x1
	bl	__sigsetjmp
	cbz	w0, .LBB5_2
// %bb.1:
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	b	.LBB5_3
.LBB5_2:
	ldr	x8, [x20]
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	ldr	w8, [x8, #8]
	ldr	x9, [x19]
	ldr	w10, [x9, #8]
	add	w8, w10, w8
	str	w8, [x9, #8]
.LBB5_3:
	adrp	x1, .L.str.4
	add	x1, x1, :lo12:.L.str.4
	bl	printf
	.cfi_def_cfa wsp, 32
	ldp	x20, x19, [sp, #16]             // 16-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end5:
	.size	_ZL7attemptIZ4mainE3$_3EvPKcT_, .Lfunc_end5-_ZL7attemptIZ4mainE3$_3EvPKcT_
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZL7attemptIZ4mainE3$_4EvPKcT_
	.type	_ZL7attemptIZ4mainE3$_4EvPKcT_,@function
_ZL7attemptIZ4mainE3$_4EvPKcT_:         // @"_ZL7attemptIZ4mainE3$_4EvPKcT_"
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
	mov	x19, x0
	adrp	x0, _ZL4back
	add	x0, x0, :lo12:_ZL4back
	mov	w1, #1                          // =0x1
	bl	__sigsetjmp
	cbz	w0, .LBB6_2
// %bb.1:
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	b	.LBB6_3
.LBB6_2:
	ldr	x8, [x19]
	mov	w9, #9                          // =0x9
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	str	w9, [x8, #8]
.LBB6_3:
	adrp	x1, .L.str.1
	add	x1, x1, :lo12:.L.str.1
	bl	printf
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end6:
	.size	_ZL7attemptIZ4mainE3$_4EvPKcT_, .Lfunc_end6-_ZL7attemptIZ4mainE3$_4EvPKcT_
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZL7attemptIZ4mainE3$_5EvPKcT_
	.type	_ZL7attemptIZ4mainE3$_5EvPKcT_,@function
_ZL7attemptIZ4mainE3$_5EvPKcT_:         // @"_ZL7attemptIZ4mainE3$_5EvPKcT_"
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
	mov	x19, x0
	adrp	x0, _ZL4back
	add	x0, x0, :lo12:_ZL4back
	mov	w1, #1                          // =0x1
	bl	__sigsetjmp
	cbz	w0, .LBB7_2
// %bb.1:
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	b	.LBB7_3
.LBB7_2:
	ldr	x8, [x19]
	mov	w9, #9                          // =0x9
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	str	w9, [x8, #4]
.LBB7_3:
	adrp	x1, .L.str.7
	add	x1, x1, :lo12:.L.str.7
	bl	printf
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end7:
	.size	_ZL7attemptIZ4mainE3$_5EvPKcT_, .Lfunc_end7-_ZL7attemptIZ4mainE3$_5EvPKcT_
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZL7attemptIZ4mainE3$_6EvPKcT_
	.type	_ZL7attemptIZ4mainE3$_6EvPKcT_,@function
_ZL7attemptIZ4mainE3$_6EvPKcT_:         // @"_ZL7attemptIZ4mainE3$_6EvPKcT_"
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
	mov	x19, x0
	adrp	x0, _ZL4back
	add	x0, x0, :lo12:_ZL4back
	mov	w1, #1                          // =0x1
	bl	__sigsetjmp
	cbz	w0, .LBB8_2
// %bb.1:
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	b	.LBB8_3
.LBB8_2:
	ldr	x8, [x19]
	mov	w9, #10                         // =0xa
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	str	w9, [x8, #8]
.LBB8_3:
	adrp	x1, .L.str.1
	add	x1, x1, :lo12:.L.str.1
	bl	printf
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end8:
	.size	_ZL7attemptIZ4mainE3$_6EvPKcT_, .Lfunc_end8-_ZL7attemptIZ4mainE3$_6EvPKcT_
	.cfi_endproc
                                        // -- End function
	.type	_ZL4kept,@object                // @_ZL4kept
	.data
	.p2align	2, 0x0
_ZL4kept:
	.word	5                               // 0x5
	.word	6                               // 0x6
	.word	7                               // 0x7
	.word	8                               // 0x8
	.size	_ZL4kept, 16

	.type	.L.str,@object                  // @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"words"
	.size	.L.str, 6

	.type	.L.str.1,@object                // @.str.1
.L.str.1:
	.asciz	"table"
	.size	.L.str.1, 6

	.type	.L.str.2,@object                // @.str.2
.L.str.2:
	.asciz	"text"
	.size	.L.str.2, 5

	.type	.L.str.3,@object                // @.str.3
.L.str.3:
	.asciz	"memcpy"
	.size	.L.str.3, 7

	.type	.L.str.4,@object                // @.str.4
.L.str.4:
	.asciz	"data"
	.size	.L.str.4, 5

	.type	.L.str.5,@object                // @.str.5
.L.str.5:
	.asciz	"%d %s %d\n"
	.size	.L.str.5, 10

	.type	.L.str.6,@object                // @.str.6
.L.str.6:
	.asciz	"%d\n"
	.size	.L.str.6, 4

	.type	.L.str.7,@object                // @.str.7
.L.str.7:
	.asciz	"other"
	.size	.L.str.7, 6

	.type	.L.str.8,@object                // @.str.8
.L.str.8:
	.asciz	"%d %d\n"
	.size	.L.str.8, 7

	.type	_ZL4back,@object                // @_ZL4back
	.local	_ZL4back
	.comm	_ZL4back,312,8
	.type	_ZL5table,@object               // @_ZL5table
	.section	.rodata,"a",@progbits
	.p2align	12, 0x0
_ZL5table:
	.word	1                               // 0x1
	.word	2                               // 0x2
	.word	3                               // 0x3
	.word	4                               // 0x4
	.zero	4080
	.size	_ZL5table, 4096

	.type	_ZL5other,@object               // @_ZL5other
	.p2align	12, 0x0
_ZL5other:
	.word	10                              // 0xa
	.word	20                              // 0x14
	.zero	4088
	.size	_ZL5other, 4096

	.type	.L.str.11,@object               // @.str.11
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.11:
	.asciz	"%s: written\n"
	.size	.L.str.11, 13

	.type	.L.str.12,@object               // @.str.12
.L.str.12:
	.asciz	"%s: fault\n"
	.size	.L.str.12, 11

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym _ZL6caughti
	.addrsig_sym _ZL4kept
	.addrsig_sym _ZL4back
	.addrsig_sym _ZL5table
	.addrsig_sym _ZL5other
