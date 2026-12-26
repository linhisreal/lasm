# exit: 0
	.text
	.file	"alarms.cpp"
	.globl	main                            // -- Begin function main
	.p2align	2
	.type	main,@function
main:                                   // @main
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #160
	.cfi_def_cfa_offset 160
	stp	x29, x30, [sp, #128]            // 16-byte Folded Spill
	str	x19, [sp, #144]                 // 8-byte Folded Spill
	add	x29, sp, #128
	.cfi_def_cfa w29, 32
	.cfi_offset w19, -16
	.cfi_offset w30, -24
	.cfi_offset w29, -32
	.cfi_remember_state
	add	x0, x29, #24
	bl	pipe
	bl	fork
	mov	w1, w0
	cbz	w0, .LBB0_17
// %bb.1:
	adrp	x0, .L.str
	add	x0, x0, :lo12:.L.str
	bl	_ZL4tellPKci
	bl	fork
	cbz	w0, .LBB0_18
// %bb.2:
	mov	w1, w0
	adrp	x0, .L.str.1
	add	x0, x0, :lo12:.L.str.1
	bl	_ZL4tellPKci
	bl	fork
	mov	w1, w0
	cbz	w0, .LBB0_19
// %bb.3:
	adrp	x0, .L.str.2
	add	x0, x0, :lo12:.L.str.2
	bl	_ZL4tellPKci
	bl	fork
	cbz	w0, .LBB0_20
// %bb.4:
	mov	w1, w0
	adrp	x0, .L.str.3
	add	x0, x0, :lo12:.L.str.3
	bl	_ZL4tellPKci
	bl	fork
	cbz	w0, .LBB0_21
// %bb.5:
	mov	w1, w0
	adrp	x0, .L.str.4
	add	x0, x0, :lo12:.L.str.4
	bl	_ZL4tellPKci
	bl	fork
	mov	w19, w0
	cbnz	w0, .LBB0_7
// %bb.6:
	mov	w0, #20000                      // =0x4e20
	mov	w1, wzr
	bl	ualarm
	adrp	x0, .L.str.5
	add	x0, x0, :lo12:.L.str.5
	adrp	x1, .L.str.6
	add	x1, x1, :lo12:.L.str.6
	adrp	x2, .L.str.7
	add	x2, x2, :lo12:.L.str.7
	mov	x3, xzr
	bl	execl
.LBB0_7:
	adrp	x0, .L.str.8
	add	x0, x0, :lo12:.L.str.8
	mov	w1, w19
	bl	_ZL4tellPKci
	bl	fork
	mov	w19, w0
	cbnz	w0, .LBB0_9
// %bb.8:
	ldr	w0, [x29, #24]
	mov	w1, wzr
	bl	dup2
	mov	w0, #20000                      // =0x4e20
	mov	w1, wzr
	bl	ualarm
	adrp	x0, .L.str.9
	add	x0, x0, :lo12:.L.str.9
	adrp	x1, .L.str.10
	add	x1, x1, :lo12:.L.str.10
	mov	x2, xzr
	bl	execl
.LBB0_9:
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	mov	w1, w19
	bl	_ZL4tellPKci
	bl	fork
	mov	w19, w0
	cbnz	w0, .LBB0_11
// %bb.10:
	mov	w0, #20000                      // =0x4e20
	mov	w1, wzr
	bl	ualarm
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	adrp	x1, .L.str.13
	add	x1, x1, :lo12:.L.str.13
	adrp	x2, .L.str.14
	add	x2, x2, :lo12:.L.str.14
	adrp	x3, .L.str.15
	add	x3, x3, :lo12:.L.str.15
	mov	x4, xzr
	bl	execl
.LBB0_11:
	adrp	x0, .L.str.16
	add	x0, x0, :lo12:.L.str.16
	mov	w1, w19
	bl	_ZL4tellPKci
	bl	fork
	mov	w19, w0
	cbnz	w0, .LBB0_13
// %bb.12:
	mov	w0, #14                         // =0xe
	mov	w1, #1                          // =0x1
	bl	signal
	mov	w0, #20000                      // =0x4e20
	mov	w1, wzr
	bl	ualarm
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	adrp	x1, .L.str.13
	add	x1, x1, :lo12:.L.str.13
	adrp	x2, .L.str.14
	add	x2, x2, :lo12:.L.str.14
	adrp	x3, .L.str.17
	add	x3, x3, :lo12:.L.str.17
	mov	x4, xzr
	bl	execl
.LBB0_13:
	adrp	x0, .L.str.18
	add	x0, x0, :lo12:.L.str.18
	mov	w1, w19
	bl	_ZL4tellPKci
	bl	fork
	mov	w19, w0
	cbnz	w0, .LBB0_15
// %bb.14:
	mov	w0, #20000                      // =0x4e20
	mov	w1, wzr
	bl	ualarm
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	adrp	x1, .L.str.13
	add	x1, x1, :lo12:.L.str.13
	adrp	x2, .L.str.14
	add	x2, x2, :lo12:.L.str.14
	adrp	x3, .L.str.19
	add	x3, x3, :lo12:.L.str.19
	mov	x4, xzr
	bl	execl
.LBB0_15:
	adrp	x0, .L.str.20
	add	x0, x0, :lo12:.L.str.20
	mov	w1, w19
	bl	_ZL4tellPKci
	mov	w0, #100                        // =0x64
	bl	alarm
	bl	fork
	cbz	w0, .LBB0_24
// %bb.16:
	mov	w1, w0
	adrp	x0, .L.str.21
	add	x0, x0, :lo12:.L.str.21
	bl	_ZL4tellPKci
	mov	w0, wzr
	bl	alarm
	mov	w1, w0
	adrp	x0, .L.str.22
	add	x0, x0, :lo12:.L.str.22
	bl	printf
	mov	w0, wzr
	.cfi_def_cfa wsp, 160
	ldp	x29, x30, [sp, #128]            // 16-byte Folded Reload
	ldr	x19, [sp, #144]                 // 8-byte Folded Reload
	add	sp, sp, #160
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB0_17:
	.cfi_restore_state
	mov	w0, #20000                      // =0x4e20
	b	.LBB0_23
.LBB0_18:
	adrp	x1, _ZL2oni
	add	x1, x1, :lo12:_ZL2oni
	mov	w0, #14                         // =0xe
	bl	signal
	b	.LBB0_22
.LBB0_19:
	mov	w0, #20000                      // =0x4e20
	bl	ualarm
	ldr	w0, [x29, #24]
	mov	x1, sp
	mov	w2, #1                          // =0x1
	bl	read
	mov	w0, #7                          // =0x7
	bl	_exit
.LBB0_20:
	mov	x0, sp
	bl	sigemptyset
	adrp	x1, _ZL2oni
	add	x1, x1, :lo12:_ZL2oni
	mov	w0, #14                         // =0xe
	bl	signal
	mov	w0, #20000                      // =0x4e20
	mov	w1, wzr
	bl	ualarm
	mov	x0, sp
	bl	sigsuspend
	bl	__errno_location
	ldr	w8, [x0]
	cmp	w8, #4
	cset	w0, eq
	bl	_exit
.LBB0_21:
	bl	fork
	cbnz	w0, .LBB0_25
.LBB0_22:
	mov	w0, #20000                      // =0x4e20
	mov	w1, wzr
.LBB0_23:
	bl	ualarm
	bl	pause
	mov	w0, #7                          // =0x7
	bl	_exit
.LBB0_24:
	bl	alarm
	bl	_exit
.LBB0_25:
	mov	x0, sp
	bl	wait
	ldr	w8, [sp]
	and	w0, w8, #0x7f
	bl	_exit
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZL4tellPKci
	.type	_ZL4tellPKci,@function
_ZL4tellPKci:                           // @_ZL4tellPKci
	.cfi_startproc
// %bb.0:
	stp	x29, x30, [sp, #-48]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 48
	str	x21, [sp, #16]                  // 8-byte Folded Spill
	stp	x20, x19, [sp, #32]             // 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 48
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -32
	.cfi_offset w30, -40
	.cfi_offset w29, -48
	mov	w8, #-1                         // =0xffffffff
	mov	w19, w1
	mov	x20, x0
	str	w8, [x29, #28]
	bl	__errno_location
	mov	x21, x0
	str	wzr, [x0]
	add	x1, x29, #28
	mov	w0, w19
	mov	w2, wzr
	bl	waitpid
	ldr	w3, [x21]
	cmp	w0, w19
	adrp	x0, .L.str.23
	add	x0, x0, :lo12:.L.str.23
	cset	w2, eq
	mov	x1, x20
	bl	printf
	ldr	w8, [x29, #28]
	mov	w9, #16777216                   // =0x1000000
	mov	w10, #33554432                  // =0x2000000
	and	w1, w8, #0x7f
	add	w9, w9, w1, lsl #24
	cmp	w9, w10
	b.lt	.LBB1_2
// %bb.1:
	adrp	x0, .L.str.24
	add	x0, x0, :lo12:.L.str.24
	b	.LBB1_3
.LBB1_2:
	ubfx	w1, w8, #8, #8
	adrp	x0, .L.str.25
	add	x0, x0, :lo12:.L.str.25
.LBB1_3:
	bl	printf
	adrp	x8, stdout
	ldr	x0, [x8, :lo12:stdout]
	bl	fflush
	.cfi_def_cfa wsp, 48
	ldp	x20, x19, [sp, #32]             // 16-byte Folded Reload
	ldr	x21, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #48             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end1:
	.size	_ZL4tellPKci, .Lfunc_end1-_ZL4tellPKci
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZL2oni
	.type	_ZL2oni,@function
_ZL2oni:                                // @_ZL2oni
	.cfi_startproc
// %bb.0:
	ret
.Lfunc_end2:
	.size	_ZL2oni, .Lfunc_end2-_ZL2oni
	.cfi_endproc
                                        // -- End function
	.type	.L.str,@object                  // @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"pause"
	.size	.L.str, 6

	.type	.L.str.1,@object                // @.str.1
.L.str.1:
	.asciz	"handled"
	.size	.L.str.1, 8

	.type	.L.str.2,@object                // @.str.2
.L.str.2:
	.asciz	"read"
	.size	.L.str.2, 5

	.type	.L.str.3,@object                // @.str.3
.L.str.3:
	.asciz	"sigsuspend"
	.size	.L.str.3, 11

	.type	.L.str.4,@object                // @.str.4
.L.str.4:
	.asciz	"grandchild"
	.size	.L.str.4, 11

	.type	.L.str.5,@object                // @.str.5
.L.str.5:
	.asciz	"/bin/sleep"
	.size	.L.str.5, 11

	.type	.L.str.6,@object                // @.str.6
.L.str.6:
	.asciz	"sleep"
	.size	.L.str.6, 6

	.type	.L.str.7,@object                // @.str.7
.L.str.7:
	.asciz	"20"
	.size	.L.str.7, 3

	.type	.L.str.8,@object                // @.str.8
.L.str.8:
	.asciz	"exec sleep"
	.size	.L.str.8, 11

	.type	.L.str.9,@object                // @.str.9
.L.str.9:
	.asciz	"/bin/cat"
	.size	.L.str.9, 9

	.type	.L.str.10,@object               // @.str.10
.L.str.10:
	.asciz	"cat"
	.size	.L.str.10, 4

	.type	.L.str.11,@object               // @.str.11
.L.str.11:
	.asciz	"exec cat"
	.size	.L.str.11, 9

	.type	.L.str.12,@object               // @.str.12
.L.str.12:
	.asciz	"/bin/sh"
	.size	.L.str.12, 8

	.type	.L.str.13,@object               // @.str.13
.L.str.13:
	.asciz	"sh"
	.size	.L.str.13, 3

	.type	.L.str.14,@object               // @.str.14
.L.str.14:
	.asciz	"-c"
	.size	.L.str.14, 3

	.type	.L.str.15,@object               // @.str.15
.L.str.15:
	.asciz	"trap 'echo trapped; exit 3' ALRM; sleep 0.1; echo late"
	.size	.L.str.15, 55

	.type	.L.str.16,@object               // @.str.16
.L.str.16:
	.asciz	"exec sh"
	.size	.L.str.16, 8

	.type	.L.str.17,@object               // @.str.17
.L.str.17:
	.asciz	"sleep 0.05; echo ignored"
	.size	.L.str.17, 25

	.type	.L.str.18,@object               // @.str.18
.L.str.18:
	.asciz	"ignored"
	.size	.L.str.18, 8

	.type	.L.str.19,@object               // @.str.19
.L.str.19:
	.asciz	"while :; do :; done"
	.size	.L.str.19, 20

	.type	.L.str.20,@object               // @.str.20
.L.str.20:
	.asciz	"exec loop"
	.size	.L.str.20, 10

	.type	.L.str.21,@object               // @.str.21
.L.str.21:
	.asciz	"not inherited"
	.size	.L.str.21, 14

	.type	.L.str.22,@object               // @.str.22
.L.str.22:
	.asciz	"left %d\n"
	.size	.L.str.22, 9

	.type	.L.str.23,@object               // @.str.23
.L.str.23:
	.asciz	"%s: %d %d "
	.size	.L.str.23, 11

	.type	.L.str.24,@object               // @.str.24
.L.str.24:
	.asciz	"signal %d\n"
	.size	.L.str.24, 11

	.type	.L.str.25,@object               // @.str.25
.L.str.25:
	.asciz	"exit %d\n"
	.size	.L.str.25, 9

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym _ZL2oni
