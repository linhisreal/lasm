# exit: 7
	.text
	.file	"faults.cpp"
	.globl	_Z4loadPV1N                     // -- Begin function _Z4loadPV1N
	.p2align	2
	.type	_Z4loadPV1N,@function
_Z4loadPV1N:                            // @_Z4loadPV1N
	.cfi_startproc
// %bb.0:
	ldr	w0, [x0, #16]
	ret
.Lfunc_end0:
	.size	_Z4loadPV1N, .Lfunc_end0-_Z4loadPV1N
	.cfi_endproc
                                        // -- End function
	.globl	_Z4deepP1Ni                     // -- Begin function _Z4deepP1Ni
	.p2align	2
	.type	_Z4deepP1Ni,@function
_Z4deepP1Ni:                            // @_Z4deepP1Ni
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #352
	.cfi_def_cfa_offset 352
	stp	x29, x30, [sp, #304]            // 16-byte Folded Spill
	str	x28, [sp, #320]                 // 8-byte Folded Spill
	stp	x20, x19, [sp, #336]            // 16-byte Folded Spill
	add	x29, sp, #304
	.cfi_def_cfa w29, 48
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w28, -32
	.cfi_offset w30, -40
	.cfi_offset w29, -48
	.cfi_remember_state
	dup	v0.16b, w1
	mov	x19, sp
	add	x8, x19, #284
	str	q0, [x8]
	stp	q0, q0, [sp]
	stp	q0, q0, [sp, #32]
	stp	q0, q0, [sp, #64]
	stp	q0, q0, [sp, #96]
	stp	q0, q0, [sp, #128]
	stp	q0, q0, [sp, #160]
	stp	q0, q0, [sp, #192]
	stp	q0, q0, [sp, #224]
	stp	q0, q0, [sp, #256]
	cbz	w1, .LBB1_2
// %bb.1:
	sub	w8, w1, #1
	mov	w20, w1
	mov	w1, w8
	bl	_Z4deepP1Ni
	ldrb	w8, [x19, w20, sxtw]
	add	w0, w0, w8
	.cfi_def_cfa wsp, 352
	ldp	x20, x19, [sp, #336]            // 16-byte Folded Reload
	ldr	x28, [sp, #320]                 // 8-byte Folded Reload
	ldp	x29, x30, [sp, #304]            // 16-byte Folded Reload
	add	sp, sp, #352
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w28
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB1_2:
	.cfi_restore_state
	.cfi_def_cfa wsp, 352
	ldp	x20, x19, [sp, #336]            // 16-byte Folded Reload
	ldr	x28, [sp, #320]                 // 8-byte Folded Reload
	ldp	x29, x30, [sp, #304]            // 16-byte Folded Reload
	add	sp, sp, #352
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w28
	.cfi_restore w30
	.cfi_restore w29
	b	_Z4loadPV1N
.Lfunc_end1:
	.size	_Z4deepP1Ni, .Lfunc_end1-_Z4deepP1Ni
	.cfi_endproc
                                        // -- End function
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0                          // -- Begin function main
.LCPI2_0:
	.xword	0                               // 0x0
	.xword	65536                           // 0x10000
	.text
	.globl	main
	.p2align	2
	.type	main,@function
main:                                   // @main
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #224
	.cfi_def_cfa_offset 224
	stp	x29, x30, [sp, #176]            // 16-byte Folded Spill
	str	x21, [sp, #192]                 // 8-byte Folded Spill
	stp	x20, x19, [sp, #208]            // 16-byte Folded Spill
	add	x29, sp, #176
	.cfi_def_cfa w29, 48
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -32
	.cfi_offset w30, -40
	.cfi_offset w29, -48
	movi	v0.2d, #0000000000000000
	add	x8, sp, #24
	add	x21, sp, #24
	mov	w19, #4                         // =0x4
	mov	w0, #11                         // =0xb
	mov	x1, x21
	mov	x2, xzr
	mov	x20, xzr
	stur	q0, [x8, #136]
	stur	q0, [x8, #120]
	stur	q0, [x8, #104]
	adrp	x8, _ZL4telliP9siginfo_tPv
	add	x8, x8, :lo12:_ZL4telliP9siginfo_tPv
	stp	q0, q0, [sp, #32]
	stp	q0, q0, [sp, #64]
	stp	q0, q0, [sp, #96]
	str	x8, [sp, #24]
	str	w19, [sp, #160]
	bl	sigaction
	mov	w0, w19
	mov	x1, x21
	mov	x2, xzr
	bl	sigaction
	mov	w0, #5                          // =0x5
	mov	x1, x21
	mov	x2, xzr
	bl	sigaction
	mov	w0, #8                          // =0x8
	mov	x1, x21
	mov	x2, xzr
	bl	sigaction
	adrp	x0, _ZL4back
	add	x0, x0, :lo12:_ZL4back
	mov	w1, #1                          // =0x1
	bl	__sigsetjmp
	cbz	w0, .LBB2_2
// %bb.1:
	adrp	x0, .L.str.1
	add	x0, x0, :lo12:.L.str.1
	mov	w1, #5                          // =0x5
	b	.LBB2_3
.LBB2_2:
	bl	_Z4loadPV1N.specialized.1
	mov	w1, w0
	adrp	x0, .L.str
	add	x0, x0, :lo12:.L.str
.LBB2_3:
	bl	printf
	adrp	x0, _ZL4back
	add	x0, x0, :lo12:_ZL4back
	mov	w1, #1                          // =0x1
	bl	__sigsetjmp
	cbz	w0, .LBB2_5
// %bb.4:
	adrp	x0, .L.str.2
	add	x0, x0, :lo12:.L.str.2
	bl	puts
	b	.LBB2_6
.LBB2_5:
	mov	x0, xzr
	mov	w1, #9                          // =0x9
	bl	_Z4deepP1Ni
	mov	w1, w0
	adrp	x0, .L.str
	add	x0, x0, :lo12:.L.str
	bl	printf
.LBB2_6:
	adrp	x0, _ZL4back
	add	x0, x0, :lo12:_ZL4back
	mov	w1, #1                          // =0x1
	bl	__sigsetjmp
	cbz	w0, .LBB2_8
// %bb.7:
	adrp	x0, .L.str.3
	add	x0, x0, :lo12:.L.str.3
	bl	puts
	b	.LBB2_9
.LBB2_8:
	mov	w8, #16                         // =0x10
                                        // kill: def $x8 killed $w8
	blr	x8
.LBB2_9:
	mov	w21, #300                       // =0x12c
	adrp	x19, _ZL4back
	add	x19, x19, :lo12:_ZL4back
	adrp	x20, _ZZ4mainEN3$_08__invokeEi
	add	x20, x20, :lo12:_ZZ4mainEN3$_08__invokeEi
	b	.LBB2_11
.LBB2_10:                               //   in Loop: Header=BB2_11 Depth=1
	subs	w21, w21, #1
	b.eq	.LBB2_13
.LBB2_11:                               // =>This Inner Loop Header: Depth=1
	mov	x0, x19
	mov	w1, #1                          // =0x1
	bl	__sigsetjmp
	cbnz	w0, .LBB2_10
// %bb.12:                              //   in Loop: Header=BB2_11 Depth=1
	mov	w0, #11                         // =0xb
	mov	x1, x20
	bl	signal
	bl	_Z4loadPV1N.specialized.1
	b	.LBB2_10
.LBB2_13:
	adrp	x8, _ZL5count
	adrp	x0, .L.str
	add	x0, x0, :lo12:.L.str
	ldr	w1, [x8, :lo12:_ZL5count]
	bl	printf
	mov	w8, #65536                      // =0x10000
	mov	w0, w8
	bl	malloc
	adrp	x8, .LCPI2_0
	str	x0, [sp]
	mov	x0, sp
	ldr	q0, [x8, :lo12:.LCPI2_0]
	mov	x1, xzr
	mov	x19, xzr
	stur	q0, [sp, #8]
	bl	sigaltstack
	adrp	x8, _ZZ4mainEN3$_18__invokeEiP9siginfo_tPv
	add	x8, x8, :lo12:_ZZ4mainEN3$_18__invokeEiP9siginfo_tPv
	add	x1, sp, #24
	str	x8, [sp, #24]
	mov	w8, #4                          // =0x4
	mov	w0, #11                         // =0xb
	movk	w8, #2048, lsl #16
	mov	x2, xzr
	str	w8, [sp, #160]
	bl	sigaction
	adrp	x0, _ZL4back
	add	x0, x0, :lo12:_ZL4back
	mov	w1, #1                          // =0x1
	bl	__sigsetjmp
	cbnz	w0, .LBB2_15
// %bb.14:
	bl	_Z4loadPV1N.specialized.1
.LBB2_15:
	adrp	x1, _ZL4lasti
	add	x1, x1, :lo12:_ZL4lasti
	mov	w0, #6                          // =0x6
	bl	signal
	adrp	x1, _ZZ4mainEN3$_28__invokeEi
	add	x1, x1, :lo12:_ZZ4mainEN3$_28__invokeEi
	mov	w0, #11                         // =0xb
	bl	signal
	bl	_Z4loadPV1N.specialized.1
	adrp	x0, .L.str.4
	add	x0, x0, :lo12:.L.str.4
	bl	puts
	mov	w0, wzr
	.cfi_def_cfa wsp, 224
	ldp	x20, x19, [sp, #208]            // 16-byte Folded Reload
	ldr	x21, [sp, #192]                 // 8-byte Folded Reload
	ldp	x29, x30, [sp, #176]            // 16-byte Folded Reload
	add	sp, sp, #224
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end2:
	.size	main, .Lfunc_end2-main
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZL4telliP9siginfo_tPv
	.type	_ZL4telliP9siginfo_tPv,@function
_ZL4telliP9siginfo_tPv:                 // @_ZL4telliP9siginfo_tPv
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
	ldr	w2, [x1, #8]
	mov	w19, w0
	cmp	w0, #11
	b.ne	.LBB3_2
// %bb.1:
	ldr	x8, [x1, #16]
	adrp	x9, .L.str.7
	add	x9, x9, :lo12:.L.str.7
	cmp	x8, #16
	adrp	x8, .L.str.6
	add	x8, x8, :lo12:.L.str.6
	csel	x3, x8, x9, eq
	b	.LBB3_3
.LBB3_2:
	adrp	x3, .L.str.8
	add	x3, x3, :lo12:.L.str.8
.LBB3_3:
	adrp	x0, .L.str.5
	add	x0, x0, :lo12:.L.str.5
	mov	w1, w19
	bl	printf
	adrp	x8, _ZL5count
	adrp	x0, _ZL4back
	add	x0, x0, :lo12:_ZL4back
	ldr	w9, [x8, :lo12:_ZL5count]
	mov	w1, w19
	add	w9, w9, #1
	str	w9, [x8, :lo12:_ZL5count]
	bl	siglongjmp
.Lfunc_end3:
	.size	_ZL4telliP9siginfo_tPv, .Lfunc_end3-_ZL4telliP9siginfo_tPv
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZL4lasti
	.type	_ZL4lasti,@function
_ZL4lasti:                              // @_ZL4lasti
	.cfi_startproc
// %bb.0:
	stp	x29, x30, [sp, #-16]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 16
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	adrp	x0, .L.str.10
	add	x0, x0, :lo12:.L.str.10
	bl	puts
	adrp	x8, stdout
	ldr	x0, [x8, :lo12:stdout]
	bl	fflush
	mov	w0, #7                          // =0x7
	bl	_Exit
.Lfunc_end4:
	.size	_ZL4lasti, .Lfunc_end4-_ZL4lasti
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZZ4mainEN3$_08__invokeEi
	.type	_ZZ4mainEN3$_08__invokeEi,@function
_ZZ4mainEN3$_08__invokeEi:              // @"_ZZ4mainEN3$_08__invokeEi"
	.cfi_startproc
// %bb.0:
	stp	x29, x30, [sp, #-16]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 16
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	adrp	x8, _ZL5count
	adrp	x0, _ZL4back
	add	x0, x0, :lo12:_ZL4back
	ldr	w9, [x8, :lo12:_ZL5count]
	mov	w1, #1                          // =0x1
	add	w9, w9, #1
	str	w9, [x8, :lo12:_ZL5count]
	bl	siglongjmp
.Lfunc_end5:
	.size	_ZZ4mainEN3$_08__invokeEi, .Lfunc_end5-_ZZ4mainEN3$_08__invokeEi
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZZ4mainEN3$_18__invokeEiP9siginfo_tPv
	.type	_ZZ4mainEN3$_18__invokeEiP9siginfo_tPv,@function
_ZZ4mainEN3$_18__invokeEiP9siginfo_tPv: // @"_ZZ4mainEN3$_18__invokeEiP9siginfo_tPv"
	.cfi_startproc
// %bb.0:
	stp	x29, x30, [sp, #-16]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 16
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	mov	w1, w0
	adrp	x0, .L.str.9
	add	x0, x0, :lo12:.L.str.9
	bl	printf
	adrp	x0, _ZL4back
	add	x0, x0, :lo12:_ZL4back
	mov	w1, #2                          // =0x2
	bl	siglongjmp
.Lfunc_end6:
	.size	_ZZ4mainEN3$_18__invokeEiP9siginfo_tPv, .Lfunc_end6-_ZZ4mainEN3$_18__invokeEiP9siginfo_tPv
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZZ4mainEN3$_28__invokeEi
	.type	_ZZ4mainEN3$_28__invokeEi,@function
_ZZ4mainEN3$_28__invokeEi:              // @"_ZZ4mainEN3$_28__invokeEi"
	.cfi_startproc
// %bb.0:
	stp	x29, x30, [sp, #-16]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 16
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	bl	abort
.Lfunc_end7:
	.size	_ZZ4mainEN3$_28__invokeEi, .Lfunc_end7-_ZZ4mainEN3$_28__invokeEi
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _Z4loadPV1N.specialized.1
	.type	_Z4loadPV1N.specialized.1,@function
_Z4loadPV1N.specialized.1:              // @_Z4loadPV1N.specialized.1
	.cfi_startproc
// %bb.0:
	mov	w8, #16                         // =0x10
	ldr	w0, [x8]
	ret
.Lfunc_end8:
	.size	_Z4loadPV1N.specialized.1, .Lfunc_end8-_Z4loadPV1N.specialized.1
	.cfi_endproc
                                        // -- End function
	.type	_ZL4back,@object                // @_ZL4back
	.local	_ZL4back
	.comm	_ZL4back,312,8
	.type	.L.str,@object                  // @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"%d\n"
	.size	.L.str, 4

	.type	.L.str.1,@object                // @.str.1
.L.str.1:
	.asciz	"back %d\n"
	.size	.L.str.1, 9

	.type	.L.str.2,@object                // @.str.2
.L.str.2:
	.asciz	"deep"
	.size	.L.str.2, 5

	.type	.L.str.3,@object                // @.str.3
.L.str.3:
	.asciz	"jump"
	.size	.L.str.3, 5

	.type	_ZL5count,@object               // @_ZL5count
	.local	_ZL5count
	.comm	_ZL5count,4,4
	.type	.L.str.4,@object                // @.str.4
.L.str.4:
	.asciz	"no"
	.size	.L.str.4, 3

	.type	.L.str.5,@object                // @.str.5
.L.str.5:
	.asciz	"signal %d code %d %s\n"
	.size	.L.str.5, 22

	.type	.L.str.6,@object                // @.str.6
.L.str.6:
	.asciz	"16"
	.size	.L.str.6, 3

	.type	.L.str.7,@object                // @.str.7
.L.str.7:
	.asciz	"other"
	.size	.L.str.7, 6

	.type	.L.str.8,@object                // @.str.8
.L.str.8:
	.asciz	"-"
	.size	.L.str.8, 2

	.type	.L.str.9,@object                // @.str.9
.L.str.9:
	.asciz	"own %d\n"
	.size	.L.str.9, 8

	.type	.L.str.10,@object               // @.str.10
.L.str.10:
	.asciz	"bye"
	.size	.L.str.10, 4

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym _ZL4telliP9siginfo_tPv
	.addrsig_sym _ZL4lasti
	.addrsig_sym _ZZ4mainEN3$_08__invokeEi
	.addrsig_sym _ZZ4mainEN3$_18__invokeEiP9siginfo_tPv
	.addrsig_sym _ZZ4mainEN3$_28__invokeEi
	.addrsig_sym _ZL4back
	.addrsig_sym _ZL5count
