	.text
	.file	"forks.cpp"
	.globl	main                            // -- Begin function main
	.p2align	2
	.type	main,@function
main:                                   // @main
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #64
	.cfi_def_cfa_offset 64
	stp	x29, x30, [sp, #32]             // 16-byte Folded Spill
	stp	x20, x19, [sp, #48]             // 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 32
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w30, -24
	.cfi_offset w29, -32
	.cfi_remember_state
	mov	w0, #8388608                    // =0x800000
	bl	fesetround
	adrp	x20, stdout
	ldr	x0, [x20, :lo12:stdout]
	bl	fflush
	bl	fork
	cbz	w0, .LBB0_3
// %bb.1:
	add	x1, sp, #16
	mov	w2, wzr
	str	wzr, [sp, #16]
	bl	waitpid
	ldr	w8, [sp, #16]
	adrp	x0, .L.str.3
	add	x0, x0, :lo12:.L.str.3
	tst	w8, #0x7f
	ubfx	w2, w8, #8, #8
	cset	w1, eq
	bl	printf
	ldr	x0, [x20, :lo12:stdout]
	bl	fflush
	adrp	x0, _ZL6beforev
	add	x0, x0, :lo12:_ZL6beforev
	adrp	x1, _ZL6parentv
	add	x1, x1, :lo12:_ZL6parentv
	adrp	x2, _ZL6insidev
	add	x2, x2, :lo12:_ZL6insidev
	bl	pthread_atfork
	adrp	x2, _ZL5outerv
	add	x2, x2, :lo12:_ZL5outerv
	mov	x0, xzr
	mov	x1, xzr
	bl	pthread_atfork
	adrp	x2, _ZL4tickPv
	add	x2, x2, :lo12:_ZL4tickPv
	add	x0, sp, #16
	mov	x1, xzr
	mov	x3, xzr
	bl	pthread_create
	adrp	x19, _ZL4lock
	add	x19, x19, :lo12:_ZL4lock
	mov	x0, x19
	bl	pthread_mutex_lock
	adrp	x2, _ZL6workerPv
	add	x2, x2, :lo12:_ZL6workerPv
	add	x0, sp, #8
	add	x3, sp, #8
	mov	x1, xzr
	bl	pthread_create
	ldr	x0, [sp, #8]
	mov	x1, xzr
	bl	pthread_join
	mov	x0, x19
	bl	pthread_mutex_unlock
	bl	fork
	cbz	w0, .LBB0_4
// %bb.2:
	sub	x1, x29, #4
	mov	w2, wzr
	stur	wzr, [x29, #-4]
	bl	waitpid
	ldur	w8, [x29, #-4]
	adrp	x0, .L.str.3
	add	x0, x0, :lo12:.L.str.3
	tst	w8, #0x7f
	ubfx	w2, w8, #8, #8
	cset	w1, eq
	bl	printf
	ldr	x0, [x20, :lo12:stdout]
	bl	fflush
	adrp	x8, _ZL5beats
	mov	w9, #-1                         // =0xffffffff
	mov	x1, xzr
	str	w9, [x8, :lo12:_ZL5beats]
	ldr	x0, [sp, #16]
	bl	pthread_join
	adrp	x8, _ZL7parents
	adrp	x0, .L.str.2
	add	x0, x0, :lo12:.L.str.2
	ldr	w1, [x8, :lo12:_ZL7parents]
	bl	printf
	mov	w0, wzr
	.cfi_def_cfa wsp, 64
	ldp	x20, x19, [sp, #48]             // 16-byte Folded Reload
	ldp	x29, x30, [sp, #32]             // 16-byte Folded Reload
	add	sp, sp, #64
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB0_3:
	.cfi_restore_state
	bl	fegetround
	cmp	w0, #2048, lsl #12              // =8388608
	adrp	x0, .L.str
	add	x0, x0, :lo12:.L.str
	cset	w1, eq
	bl	printf
	mov	w0, #4                          // =0x4
	bl	exit
.LBB0_4:
	adrp	x0, .L.str.1
	add	x0, x0, :lo12:.L.str.1
	bl	puts
	ldr	x0, [x20, :lo12:stdout]
	bl	fflush
	mov	x0, xzr
	bl	pthread_exit
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZL6beforev
	.type	_ZL6beforev,@function
_ZL6beforev:                            // @_ZL6beforev
	.cfi_startproc
// %bb.0:
	stp	x29, x30, [sp, #-16]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 16
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	adrp	x0, .L.str.4
	add	x0, x0, :lo12:.L.str.4
	bl	puts
	adrp	x8, stdout
	ldr	x0, [x8, :lo12:stdout]
	.cfi_def_cfa wsp, 16
	ldp	x29, x30, [sp], #16             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	b	fflush
.Lfunc_end1:
	.size	_ZL6beforev, .Lfunc_end1-_ZL6beforev
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZL6parentv
	.type	_ZL6parentv,@function
_ZL6parentv:                            // @_ZL6parentv
	.cfi_startproc
// %bb.0:
	adrp	x8, _ZL7parents
	ldr	w9, [x8, :lo12:_ZL7parents]
	add	w9, w9, #1
	str	w9, [x8, :lo12:_ZL7parents]
	ret
.Lfunc_end2:
	.size	_ZL6parentv, .Lfunc_end2-_ZL6parentv
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZL6insidev
	.type	_ZL6insidev,@function
_ZL6insidev:                            // @_ZL6insidev
	.cfi_startproc
// %bb.0:
	stp	x29, x30, [sp, #-16]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 16
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	adrp	x0, .L.str.5
	add	x0, x0, :lo12:.L.str.5
	bl	puts
	adrp	x8, stdout
	ldr	x0, [x8, :lo12:stdout]
	.cfi_def_cfa wsp, 16
	ldp	x29, x30, [sp], #16             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	b	fflush
.Lfunc_end3:
	.size	_ZL6insidev, .Lfunc_end3-_ZL6insidev
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZL5outerv
	.type	_ZL5outerv,@function
_ZL5outerv:                             // @_ZL5outerv
	.cfi_startproc
// %bb.0:
	stp	x29, x30, [sp, #-16]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 16
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	adrp	x0, .L.str.6
	add	x0, x0, :lo12:.L.str.6
	bl	puts
	adrp	x8, stdout
	ldr	x0, [x8, :lo12:stdout]
	.cfi_def_cfa wsp, 16
	ldp	x29, x30, [sp], #16             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	b	fflush
.Lfunc_end4:
	.size	_ZL5outerv, .Lfunc_end4-_ZL5outerv
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZL4tickPv
	.type	_ZL4tickPv,@function
_ZL4tickPv:                             // @_ZL4tickPv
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
	adrp	x19, _ZL5beats
	ldr	w8, [x19, :lo12:_ZL5beats]
	tbnz	w8, #31, .LBB5_5
// %bb.1:
	mov	w20, #16959                     // =0x423f
	movk	w20, #15, lsl #16
	b	.LBB5_3
.LBB5_2:                                //   in Loop: Header=BB5_3 Depth=1
	bl	sched_yield
	ldr	w8, [x19, :lo12:_ZL5beats]
	tbnz	w8, #31, .LBB5_5
.LBB5_3:                                // =>This Inner Loop Header: Depth=1
	ldr	w8, [x19, :lo12:_ZL5beats]
	cmp	w8, w20
	b.gt	.LBB5_2
// %bb.4:                               //   in Loop: Header=BB5_3 Depth=1
	ldr	w8, [x19, :lo12:_ZL5beats]
	add	w8, w8, #1
	str	w8, [x19, :lo12:_ZL5beats]
	b	.LBB5_2
.LBB5_5:
	mov	x0, xzr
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
	.size	_ZL4tickPv, .Lfunc_end5-_ZL4tickPv
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZL6workerPv
	.type	_ZL6workerPv,@function
_ZL6workerPv:                           // @_ZL6workerPv
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #96
	.cfi_def_cfa_offset 96
	stp	x29, x30, [sp, #32]             // 16-byte Folded Spill
	str	x23, [sp, #48]                  // 8-byte Folded Spill
	stp	x22, x21, [sp, #64]             // 16-byte Folded Spill
	stp	x20, x19, [sp, #80]             // 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 64
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -24
	.cfi_offset w22, -32
	.cfi_offset w23, -48
	.cfi_offset w30, -56
	.cfi_offset w29, -64
	.cfi_remember_state
	mrs	x8, TPIDR_EL0
	mov	x19, x0
	mov	w0, #4194304                    // =0x400000
	add	x8, x8, :tprel_hi12:_ZL3own
	add	x23, x8, :tprel_lo12_nc:_ZL3own
	mov	w8, #40                         // =0x28
	str	w8, [x23]
	bl	fesetround
	bl	fork
	cbz	w0, .LBB6_2
// %bb.1:
	sub	x1, x29, #8
	mov	w2, wzr
	stur	wzr, [x29, #-8]
	bl	waitpid
	ldur	w8, [x29, #-8]
	adrp	x0, .L.str.3
	add	x0, x0, :lo12:.L.str.3
	tst	w8, #0x7f
	ubfx	w2, w8, #8, #8
	cset	w1, eq
	bl	printf
	adrp	x8, stdout
	ldr	x0, [x8, :lo12:stdout]
	bl	fflush
	ldr	w1, [x23]
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	bl	printf
	b	.LBB6_6
.LBB6_2:
	mov	x8, #4607182418800017408        // =0x3ff0000000000000
	mov	x9, #4613937818241073152        // =0x4008000000000000
	stur	x8, [x29, #-8]
	str	x9, [sp, #16]
	ldr	w20, [x23]
	bl	fegetround
	ldur	d0, [x29, #-8]
	ldr	d1, [sp, #16]
	cmp	w0, #1024, lsl #12              // =4194304
	cset	w21, eq
	fdiv	d0, d0, d1
	ldr	d1, [sp, #16]
	fmul	d0, d0, d1
	fmov	d1, #1.00000000
	fcmp	d0, d1
	cset	w22, gt
	bl	pthread_self
	ldr	x8, [x19]
	cmp	x0, x8
	adrp	x0, _ZL4lock
	add	x0, x0, :lo12:_ZL4lock
	cset	w19, eq
	bl	pthread_mutex_trylock
	cmp	w0, #16
	adrp	x0, .L.str.7
	add	x0, x0, :lo12:.L.str.7
	cset	w5, eq
	mov	w1, w20
	mov	w2, w21
	mov	w3, w22
	mov	w4, w19
	bl	printf
	adrp	x19, _ZL5beats
	mov	w21, #1000                      // =0x3e8
	ldr	w20, [x19, :lo12:_ZL5beats]
.LBB6_3:                                // =>This Inner Loop Header: Depth=1
	bl	sched_yield
	subs	w21, w21, #1
	b.ne	.LBB6_3
// %bb.4:
	ldr	w8, [x19, :lo12:_ZL5beats]
	adrp	x0, .L.str.8
	add	x0, x0, :lo12:.L.str.8
	cmp	w8, w20
	cset	w1, eq
	bl	printf
	adrp	x2, _ZL10grandchildPv
	add	x2, x2, :lo12:_ZL10grandchildPv
	mov	x0, sp
	mov	x1, xzr
	mov	x3, xzr
	bl	pthread_create
	ldr	x0, [sp]
	add	x1, sp, #8
	bl	pthread_join
	ldr	x1, [sp, #8]
	ldr	w2, [x23]
	adrp	x0, .L.str.9
	add	x0, x0, :lo12:.L.str.9
	bl	printf
	adrp	x0, .L.str.10
	add	x0, x0, :lo12:.L.str.10
	mov	w1, #1                          // =0x1
	bl	printf
	bl	fork
	cbz	w0, .LBB6_7
// %bb.5:
	add	x1, x29, #28
	mov	w2, wzr
	str	wzr, [x29, #28]
	bl	waitpid
	ldr	w8, [x29, #28]
	adrp	x0, .L.str.3
	add	x0, x0, :lo12:.L.str.3
	tst	w8, #0x7f
	ubfx	w2, w8, #8, #8
	cset	w1, eq
	bl	printf
	adrp	x8, stdout
	ldr	x0, [x8, :lo12:stdout]
	bl	fflush
.LBB6_6:
	mov	x0, xzr
	.cfi_def_cfa wsp, 96
	ldp	x20, x19, [sp, #80]             // 16-byte Folded Reload
	ldr	x23, [sp, #48]                  // 8-byte Folded Reload
	ldp	x22, x21, [sp, #64]             // 16-byte Folded Reload
	ldp	x29, x30, [sp, #32]             // 16-byte Folded Reload
	add	sp, sp, #96
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w22
	.cfi_restore w23
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB6_7:
	.cfi_restore_state
	ldr	w1, [x23]
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	bl	printf
	mov	w0, #9                          // =0x9
	bl	exit
.Lfunc_end6:
	.size	_ZL6workerPv, .Lfunc_end6-_ZL6workerPv
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZL10grandchildPv
	.type	_ZL10grandchildPv,@function
_ZL10grandchildPv:                      // @_ZL10grandchildPv
	.cfi_startproc
// %bb.0:
	mrs	x8, TPIDR_EL0
	add	x8, x8, :tprel_hi12:_ZL3own
	add	x8, x8, :tprel_lo12_nc:_ZL3own
	ldrsw	x9, [x8]
	add	x0, x9, #5
	str	w0, [x8]
	ret
.Lfunc_end7:
	.size	_ZL10grandchildPv, .Lfunc_end7-_ZL10grandchildPv
	.cfi_endproc
                                        // -- End function
	.type	.L.str,@object                  // @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"round %d\n"
	.size	.L.str, 10

	.type	_ZL4lock,@object                // @_ZL4lock
	.local	_ZL4lock
	.comm	_ZL4lock,48,8
	.type	.L.str.1,@object                // @.str.1
.L.str.1:
	.asciz	"from the first"
	.size	.L.str.1, 15

	.type	_ZL5beats,@object               // @_ZL5beats
	.local	_ZL5beats
	.comm	_ZL5beats,4,4
	.type	.L.str.2,@object                // @.str.2
.L.str.2:
	.asciz	"%d parents\n"
	.size	.L.str.2, 12

	.type	_ZL7parents,@object             // @_ZL7parents
	.local	_ZL7parents
	.comm	_ZL7parents,4,4
	.type	.L.str.3,@object                // @.str.3
.L.str.3:
	.asciz	"status %d %d\n"
	.size	.L.str.3, 14

	.type	.L.str.4,@object                // @.str.4
.L.str.4:
	.asciz	"before"
	.size	.L.str.4, 7

	.type	.L.str.5,@object                // @.str.5
.L.str.5:
	.asciz	"inside"
	.size	.L.str.5, 7

	.type	.L.str.6,@object                // @.str.6
.L.str.6:
	.asciz	"outer"
	.size	.L.str.6, 6

	.type	_ZL3own,@object                 // @_ZL3own
	.section	.tdata,"awT",@progbits
	.p2align	2, 0x0
_ZL3own:
	.word	1                               // 0x1
	.size	_ZL3own, 4

	.type	.L.str.7,@object                // @.str.7
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.7:
	.asciz	"own %d round %d %d self %d busy %d\n"
	.size	.L.str.7, 36

	.type	.L.str.8,@object                // @.str.8
.L.str.8:
	.asciz	"still %d\n"
	.size	.L.str.8, 10

	.type	.L.str.9,@object                // @.str.9
.L.str.9:
	.asciz	"grandchild %ld own %d\n"
	.size	.L.str.9, 23

	.type	.L.str.10,@object               // @.str.10
.L.str.10:
	.asciz	"heap %d\n"
	.size	.L.str.10, 9

	.type	.L.str.11,@object               // @.str.11
.L.str.11:
	.asciz	"inner own %d\n"
	.size	.L.str.11, 14

	.type	.L.str.12,@object               // @.str.12
.L.str.12:
	.asciz	"parent own %d\n"
	.size	.L.str.12, 15

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym _ZL6beforev
	.addrsig_sym _ZL6parentv
	.addrsig_sym _ZL6insidev
	.addrsig_sym _ZL5outerv
	.addrsig_sym _ZL4tickPv
	.addrsig_sym _ZL6workerPv
	.addrsig_sym _ZL10grandchildPv
	.addrsig_sym _ZL4lock
	.addrsig_sym _ZL5beats
