	.text
	.file	"registers.cpp"
	.globl	main                            // -- Begin function main
	.p2align	2
	.type	main,@function
main:                                   // @main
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
	movi	v0.2d, #0000000000000000
	add	x8, sp, #152
	adrp	x9, _ZL4lookiP9siginfo_tPv
	add	x9, x9, :lo12:_ZL4lookiP9siginfo_tPv
	add	x1, sp, #152
	mov	w0, #11                         // =0xb
	str	x9, [x8]
	mov	x2, xzr
	mov	x19, xzr
	stur	q0, [x8, #136]
	stur	q0, [x8, #120]
	stur	q0, [x8, #104]
	stur	q0, [x8, #88]
	stur	q0, [x8, #72]
	stur	q0, [x8, #56]
	stur	q0, [x8, #40]
	stur	q0, [x8, #24]
	stur	q0, [x8, #8]
	mov	w8, #4                          // =0x4
	str	w8, [sp, #288]
	bl	sigaction
	add	x20, sp, #24
	mov	x0, x20
	bl	sigemptyset
	mov	x0, x20
	mov	w1, #10                         // =0xa
	bl	sigaddset
	mov	w0, wzr
	mov	x1, x20
	mov	x2, xzr
	bl	sigprocmask
	mov	x8, #4608308318706860032        // =0x3ff4000000000000
	adrp	x9, _ZL5frame
	add	x10, sp, #16
	adrp	x0, _ZL4back
	add	x0, x0, :lo12:_ZL4back
	mov	w1, #1                          // =0x1
	str	x8, [sp, #16]
	str	x10, [x9, :lo12:_ZL5frame]
	bl	__sigsetjmp
	cbnz	w0, .LBB0_2
// %bb.1:
	mov	w8, wzr
	add	x9, sp, #16
	//APP
	mov	w1, #17                         // =0x11
	mov	w2, #34                         // =0x22
	mov	x3, #-4                         // =0xfffffffffffffffc
	ldr	x4, .Ltmp0
	ldr	d3, [x9]
	fadd	d3, d3, d3
	add	w1, w1, #1
	mov	x5, #16                         // =0x10
	mov	w6, #6                          // =0x6
	.globl	fault_at
fault_at:
	ldr	w1, [x5]
	mov	x1, #0                          // =0x0
	mov	x2, #0                          // =0x0
	mov	x3, #0                          // =0x0
	mov	x4, #0                          // =0x0
	mov	x5, #0                          // =0x0
	mov	x6, #0                          // =0x0
	movi	v3.2d, #0000000000000000

	//NO_APP
.LBB0_2:
	adrp	x0, .L__const.main.few
	add	x0, x0, :lo12:.L__const.main.few
	add	x1, sp, #12
	str	wzr, [sp, #12]
	bl	_ZL4halfPdiPi
	ldr	w1, [sp, #12]
	adrp	x0, .L.str
	add	x0, x0, :lo12:.L.str
	bl	printf
	mov	w0, wzr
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
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZL4lookiP9siginfo_tPv
	.type	_ZL4lookiP9siginfo_tPv,@function
_ZL4lookiP9siginfo_tPv:                 // @_ZL4lookiP9siginfo_tPv
	.cfi_startproc
// %bb.0:
	str	d8, [sp, #-112]!                // 8-byte Folded Spill
	.cfi_def_cfa_offset 112
	stp	x29, x30, [sp, #16]             // 16-byte Folded Spill
	stp	x28, x27, [sp, #32]             // 16-byte Folded Spill
	stp	x26, x25, [sp, #48]             // 16-byte Folded Spill
	stp	x24, x23, [sp, #64]             // 16-byte Folded Spill
	stp	x22, x21, [sp, #80]             // 16-byte Folded Spill
	stp	x20, x19, [sp, #96]             // 16-byte Folded Spill
	add	x29, sp, #16
	.cfi_def_cfa w29, 96
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -24
	.cfi_offset w22, -32
	.cfi_offset w23, -40
	.cfi_offset w24, -48
	.cfi_offset w25, -56
	.cfi_offset w26, -64
	.cfi_offset w27, -72
	.cfi_offset w28, -80
	.cfi_offset w30, -88
	.cfi_offset w29, -96
	.cfi_offset b8, -112
	ldp	x28, x9, [x2, #432]
	mov	x8, #57072                      // =0xdef0
	movk	x8, #39612, lsl #16
	mov	x20, x1
	ldr	d8, [x2, #528]
	movk	x8, #22136, lsl #32
	ldp	x1, x26, [x2, #192]
	str	x9, [sp, #8]                    // 8-byte Folded Spill
	ldp	x23, x9, [x2, #208]
	ldp	x25, x24, [x2, #224]
	movk	x8, #4660, lsl #48
	mov	x19, x2
	mov	w21, w0
	cmp	x9, x8
	b.ne	.LBB1_4
// %bb.1:
	ldr	x8, [x19, #176]
	cmp	x8, #16
	b.ne	.LBB1_4
// %bb.2:
	ldr	w8, [x19, #464]
	mov	w9, #32769                      // =0x8001
	movk	w9, #18000, lsl #16
	cmp	w8, w9
	b.ne	.LBB1_4
// %bb.3:
	ldr	w8, [x19, #468]
	cmp	w8, #528
	cset	w22, eq
	b	.LBB1_5
.LBB1_4:
	mov	w22, wzr
.LBB1_5:
	adrp	x27, .L.str.1
	add	x27, x27, :lo12:.L.str.1
                                        // kill: def $w1 killed $w1 killed $x1
	mov	x0, x27
	bl	printf
	mov	x0, x27
	mov	w1, w26
	bl	printf
	mov	x0, x27
	mov	w1, w23
	bl	printf
	mov	x0, x27
	mov	w1, w25
	bl	printf
	mov	x0, x27
	mov	w1, w24
	bl	printf
	adrp	x8, _ZL5frame
	adrp	x9, fault_at
	add	x9, x9, :lo12:fault_at
	ldr	x8, [x8, :lo12:_ZL5frame]
	ldr	w20, [x20, #16]
	add	x0, x19, #40
	mov	w1, #10                         // =0xa
	sub	x10, x8, x28
	sub	x8, x28, x8
	cmp	x10, #1, lsl #12                // =4096
	mov	w10, #4096                      // =0x1000
	ccmp	x8, x10, #0, lt
	ldr	x8, [sp, #8]                    // 8-byte Folded Reload
	cset	w24, lt
	sub	w23, w8, w9
	bl	sigismember
	fmov	d0, d8
	mov	w5, w0
	adrp	x0, .L.str.2
	add	x0, x0, :lo12:.L.str.2
	mov	w1, w21
	mov	w2, w23
	mov	w3, w20
	mov	w4, w24
	mov	w6, w22
	bl	printf
	adrp	x0, _ZL4back
	add	x0, x0, :lo12:_ZL4back
	mov	w1, #1                          // =0x1
	bl	siglongjmp
.Lfunc_end1:
	.size	_ZL4lookiP9siginfo_tPv, .Lfunc_end1-_ZL4lookiP9siginfo_tPv
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZL4halfPdiPi
	.type	_ZL4halfPdiPi,@function
_ZL4halfPdiPi:                          // @_ZL4halfPdiPi
	.cfi_startproc
// %bb.0:
	fmov	v0.2d, #0.50000000
	ldp	q1, q2, [x0]
	movi	d3, #0000000000000000
	ldr	w8, [x1]
	add	w8, w8, #6
	fmul	v1.2d, v1.2d, v0.2d
	fmul	v0.2d, v2.2d, v0.2d
	str	w8, [x1]
	fadd	d3, d1, d3
	mov	d1, v1.d[1]
	fadd	d1, d3, d1
	fadd	d1, d1, d0
	mov	d0, v0.d[1]
	fadd	d0, d1, d0
	ret
.Lfunc_end2:
	.size	_ZL4halfPdiPi, .Lfunc_end2-_ZL4halfPdiPi
	.cfi_endproc
                                        // -- End function
	.type	_ZL5frame,@object               // @_ZL5frame
	.local	_ZL5frame
	.comm	_ZL5frame,8,8
	.type	_ZL4back,@object                // @_ZL4back
	.local	_ZL4back
	.comm	_ZL4back,312,8
	.type	.L__const.main.few,@object      // @__const.main.few
	.section	.rodata.cst32,"aM",@progbits,32
	.p2align	3, 0x0
.L__const.main.few:
	.xword	0x3ff0000000000000              // double 1
	.xword	0x4000000000000000              // double 2
	.xword	0x4008000000000000              // double 3
	.xword	0x4010000000000000              // double 4
	.size	.L__const.main.few, 32

	.type	.L.str,@object                  // @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"%g %d\n"
	.size	.L.str, 7

	.type	.L.str.1,@object                // @.str.1
.L.str.1:
	.asciz	"%x "
	.size	.L.str.1, 4

	.type	.L.str.2,@object                // @.str.2
.L.str.2:
	.asciz	"signal %d at %d float %g address %d stack %d mask %d more %d\n"
	.size	.L.str.2, 62

	.text
	.p2align	3, 0x0
.Ltmp0:
	.xword	1311768467463790320
	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym _ZL4lookiP9siginfo_tPv
	.addrsig_sym _ZL4back
	.addrsig_sym fault_at
