# exit: 138
	.text
	.file	"arrivals.cpp"
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0                          // -- Begin function main
.LCPI0_0:
	.xword	0                               // 0x0
	.xword	5000000                         // 0x4c4b40
.LCPI0_1:
	.xword	0                               // 0x0
	.xword	1000000                         // 0xf4240
	.text
	.globl	main
	.p2align	2
	.type	main,@function
main:                                   // @main
	.cfi_startproc
// %bb.0:
	stp	d9, d8, [sp, #-112]!            // 16-byte Folded Spill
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
	.cfi_offset b8, -104
	.cfi_offset b9, -112
	sub	sp, sp, #608
	movi	v0.2d, #0000000000000000
	sub	x26, x29, #192
	adrp	x27, _ZL4notei
	add	x27, x27, :lo12:_ZL4notei
	sub	x1, x29, #192
	mov	w0, #10                         // =0xa
	mov	x2, xzr
	stur	x27, [x29, #-192]
	stur	q0, [x26, #136]
	stur	q0, [x26, #120]
	stur	q0, [x26, #104]
	stur	q0, [x26, #88]
	stur	q0, [x26, #72]
	stur	q0, [x26, #56]
	stur	q0, [x26, #40]
	stur	q0, [x26, #24]
	stur	q0, [x26, #8]
	bl	sigaction
	adrp	x25, stdout
	ldr	x0, [x25, :lo12:stdout]
	bl	fflush
	bl	fork
	cbz	w0, .LBB0_34
// %bb.1:
	adrp	x28, _ZL5count
	mov	w19, w0
	ldr	w8, [x28, :lo12:_ZL5count]
	cbnz	w8, .LBB0_8
// %bb.2:
	fmov	d0, #1.00000000
	fmov	d1, #3.00000000
	mov	x20, xzr
	fmov	d8, #1.00000000
	mov	w9, #1                          // =0x1
.LBB0_3:                                // =>This Inner Loop Header: Depth=1
	fdiv	d2, d8, d1
	add	x9, x9, #1
	ldr	w10, [x28, :lo12:_ZL5count]
	sub	x8, x9, x20
	add	x20, x8, x20, lsl #5
	fadd	d8, d2, d0
	cbz	w10, .LBB0_3
// %bb.4:
	cmp	x9, #2
	b.lo	.LBB0_9
// %bb.5:
	add	x9, x9, #1
	fmov	d0, #1.00000000
	fmov	d1, #3.00000000
	fmov	d9, #1.00000000
	cmp	x9, #3
	mov	w10, #3                         // =0x3
	mov	x8, xzr
	csel	x10, x9, x10, hi
	mov	w9, #2                          // =0x2
.LBB0_6:                                // =>This Inner Loop Header: Depth=1
	fdiv	d2, d9, d1
	mov	x11, x8
	sub	x8, x9, x8
	add	x9, x9, #1
	add	x8, x8, x11, lsl #5
	cmp	x10, x9
	fadd	d9, d2, d0
	b.ne	.LBB0_6
// %bb.7:
	sub	x8, x9, x11
	add	x8, x8, x11, lsl #5
	sub	x21, x8, #1
	b	.LBB0_10
.LBB0_8:
	mov	x20, xzr
	fmov	d8, #1.00000000
.LBB0_9:
	fmov	d9, #1.00000000
	mov	x21, xzr
.LBB0_10:
	adrp	x24, _ZL4last
	ldr	w22, [x24, :lo12:_ZL4last]
.LBB0_11:                               // =>This Inner Loop Header: Depth=1
	sub	x1, x29, #192
	mov	w0, w19
	mov	w2, wzr
	bl	waitpid
	tbz	w0, #31, .LBB0_14
// %bb.12:                              //   in Loop: Header=BB0_11 Depth=1
	bl	__errno_location
	ldr	w8, [x0]
	cmp	w8, #4
	b.eq	.LBB0_11
// %bb.13:
	neg	w4, w8
	b	.LBB0_15
.LBB0_14:
	ldur	w8, [x29, #-192]
	ubfx	w9, w8, #8, #8
	ands	w8, w8, #0x7f
	add	w8, w8, #1000
	csel	w4, w9, w8, eq
.LBB0_15:
	fcmp	d8, d9
	adrp	x0, .L.str.3
	add	x0, x0, :lo12:.L.str.3
	cset	w3, eq
	cmp	x20, x21
	cset	w2, eq
	cmp	w22, #10
	cset	w1, eq
	bl	printf
	str	wzr, [x28, :lo12:_ZL5count]
	ldr	x0, [x25, :lo12:stdout]
	bl	fflush
	bl	fork
	cbz	w0, .LBB0_34
// %bb.16:
	mov	w21, w0
	bl	pause
	mov	w20, w0
	bl	__errno_location
	mov	x19, x0
	ldr	w0, [x0]
	bl	strerror
	ldr	w22, [x28, :lo12:_ZL5count]
	mov	x23, x0
.LBB0_17:                               // =>This Inner Loop Header: Depth=1
	sub	x1, x29, #192
	mov	w0, w21
	mov	w2, wzr
	bl	waitpid
	tbz	w0, #31, .LBB0_20
// %bb.18:                              //   in Loop: Header=BB0_17 Depth=1
	ldr	w8, [x19]
	cmp	w8, #4
	b.eq	.LBB0_17
// %bb.19:
	neg	w4, w8
	b	.LBB0_21
.LBB0_20:
	ldur	w8, [x29, #-192]
	ubfx	w9, w8, #8, #8
	ands	w8, w8, #0x7f
	add	w8, w8, #1000
	csel	w4, w9, w8, eq
.LBB0_21:
	adrp	x0, .L.str.4
	add	x0, x0, :lo12:.L.str.4
	mov	w1, w20
	mov	x2, x23
	mov	w3, w22
	bl	printf
	ldr	x0, [x25, :lo12:stdout]
	bl	fflush
	bl	fork
	cbz	w0, .LBB0_34
// %bb.22:
	adrp	x8, .L__const._ZL6maskedv.t
	add	x8, x8, :lo12:.L__const._ZL6maskedv.t
	mov	w20, w0
	ldr	q0, [x8]
	add	x0, sp, #288
	add	x1, sp, #160
	stp	xzr, xzr, [sp, #160]
	str	q0, [sp]                        // 16-byte Folded Spill
	str	q0, [sp, #288]
	bl	nanosleep
	ldr	w8, [x19]
	mov	w21, w0
	mov	w0, w8
	bl	strerror
	ldr	x8, [sp, #160]
	mov	x22, x0
	cmp	x8, #4
	cset	w23, eq
.LBB0_23:                               // =>This Inner Loop Header: Depth=1
	sub	x1, x29, #192
	mov	w0, w20
	mov	w2, wzr
	bl	waitpid
	tbz	w0, #31, .LBB0_26
// %bb.24:                              //   in Loop: Header=BB0_23 Depth=1
	ldr	w8, [x19]
	cmp	w8, #4
	b.eq	.LBB0_23
// %bb.25:
	neg	w4, w8
	b	.LBB0_27
.LBB0_26:
	ldur	w8, [x29, #-192]
	ubfx	w9, w8, #8, #8
	ands	w8, w8, #0x7f
	add	w8, w8, #1000
	csel	w4, w9, w8, eq
.LBB0_27:
	adrp	x0, .L.str.5
	add	x0, x0, :lo12:.L.str.5
	mov	w1, w21
	mov	x2, x22
	mov	w3, w23
	bl	printf
	ldr	x0, [x25, :lo12:stdout]
	bl	fflush
	bl	fork
	cbz	w0, .LBB0_34
// %bb.28:
	mov	w21, w0
	mov	w0, #5                          // =0x5
	bl	sleep
	and	w8, w0, #0xfffffffe
	cmp	w8, #4
	cset	w20, eq
.LBB0_29:                               // =>This Inner Loop Header: Depth=1
	sub	x1, x29, #192
	mov	w0, w21
	mov	w2, wzr
	bl	waitpid
	tbz	w0, #31, .LBB0_32
// %bb.30:                              //   in Loop: Header=BB0_29 Depth=1
	ldr	w8, [x19]
	cmp	w8, #4
	b.eq	.LBB0_29
// %bb.31:
	neg	w2, w8
	b	.LBB0_33
.LBB0_32:
	ldur	w8, [x29, #-192]
	ubfx	w9, w8, #8, #8
	ands	w8, w8, #0x7f
	add	w8, w8, #1000
	csel	w2, w9, w8, eq
.LBB0_33:
	adrp	x0, .L.str.6
	add	x0, x0, :lo12:.L.str.6
	mov	w1, w20
	bl	printf
	mov	w8, #45                         // =0x2d
	add	x0, sp, #32
	strb	w8, [sp, #16]
	bl	pipe
	ldr	x0, [x25, :lo12:stdout]
	bl	fflush
	bl	fork
	cbnz	w0, .LBB0_35
.LBB0_34:
	bl	_ZL4pokev
	mov	w0, wzr
	bl	_exit
.LBB0_35:
	mov	w21, w0
	ldr	w0, [sp, #32]
	add	x1, sp, #16
	mov	w2, #1                          // =0x1
	bl	read
	ldr	w8, [x19]
	mov	x20, x0
	mov	w0, w8
	bl	strerror
	mov	x22, x0
.LBB0_36:                               // =>This Inner Loop Header: Depth=1
	sub	x1, x29, #192
	mov	w0, w21
	mov	w2, wzr
	bl	waitpid
	tbz	w0, #31, .LBB0_39
// %bb.37:                              //   in Loop: Header=BB0_36 Depth=1
	ldr	w8, [x19]
	cmp	w8, #4
	b.eq	.LBB0_36
// %bb.38:
	neg	w3, w8
	b	.LBB0_40
.LBB0_39:
	ldur	w8, [x29, #-192]
	ubfx	w9, w8, #8, #8
	ands	w8, w8, #0x7f
	add	w8, w8, #1000
	csel	w3, w9, w8, eq
.LBB0_40:
	adrp	x0, .L.str.7
	add	x0, x0, :lo12:.L.str.7
	mov	w1, w20
	mov	x2, x22
	bl	printf
	movi	v0.2d, #0000000000000000
	mov	w8, #268435456                  // =0x10000000
	sub	x1, x29, #192
	mov	w0, #10                         // =0xa
	mov	x2, xzr
	stur	x27, [x29, #-192]
	stur	q0, [x26, #136]
	stur	q0, [x26, #120]
	stur	q0, [x26, #104]
	stur	q0, [x26, #88]
	stur	q0, [x26, #72]
	stur	q0, [x26, #56]
	stur	q0, [x26, #40]
	stur	q0, [x26, #24]
	stur	q0, [x26, #8]
	stur	w8, [x29, #-56]
	bl	sigaction
	ldr	x0, [x25, :lo12:stdout]
	bl	fflush
	bl	fork
	cbnz	w0, .LBB0_42
// %bb.41:
	mov	w0, #20                         // =0x14
	bl	_ZL3napi
	bl	getppid
	mov	w1, #10                         // =0xa
	bl	kill
	mov	w0, #20                         // =0x14
	bl	_ZL3napi
	ldr	w0, [sp, #36]
	adrp	x1, .L.str.8
	add	x1, x1, :lo12:.L.str.8
	mov	w2, #1                          // =0x1
	bl	write
	mov	w0, #3                          // =0x3
	bl	_exit
.LBB0_42:
	str	wzr, [x28, :lo12:_ZL5count]
	mov	w22, w0
	add	x1, sp, #16
	ldr	w0, [sp, #32]
	mov	w2, #1                          // =0x1
	bl	read
	ldrb	w20, [sp, #16]
	ldr	w21, [x28, :lo12:_ZL5count]
	mov	x23, x0
.LBB0_43:                               // =>This Inner Loop Header: Depth=1
	sub	x1, x29, #192
	mov	w0, w22
	mov	w2, wzr
	bl	waitpid
	tbz	w0, #31, .LBB0_46
// %bb.44:                              //   in Loop: Header=BB0_43 Depth=1
	ldr	w8, [x19]
	cmp	w8, #4
	b.eq	.LBB0_43
// %bb.45:
	neg	w4, w8
	b	.LBB0_47
.LBB0_46:
	ldur	w8, [x29, #-192]
	ubfx	w9, w8, #8, #8
	ands	w8, w8, #0x7f
	add	w8, w8, #1000
	csel	w4, w9, w8, eq
.LBB0_47:
	adrp	x0, .L.str.9
	add	x0, x0, :lo12:.L.str.9
	mov	w1, w23
	mov	w2, w20
	mov	w3, w21
	bl	printf
	movi	v0.2d, #0000000000000000
	sub	x1, x29, #192
	mov	w0, #10                         // =0xa
	mov	x2, xzr
	stur	x27, [x29, #-192]
	stur	q0, [x26, #136]
	stur	q0, [x26, #120]
	stur	q0, [x26, #104]
	stur	q0, [x26, #88]
	stur	q0, [x26, #72]
	stur	q0, [x26, #56]
	stur	q0, [x26, #40]
	stur	q0, [x26, #24]
	stur	q0, [x26, #8]
	bl	sigaction
	movi	v0.2d, #0000000000000000
	adrp	x8, _ZL4telliP9siginfo_tPv
	add	x8, x8, :lo12:_ZL4telliP9siginfo_tPv
	stur	x8, [x29, #-192]
	mov	w8, #4                          // =0x4
	sub	x1, x29, #192
	mov	w0, #17                         // =0x11
	mov	x2, xzr
	stur	q0, [x26, #136]
	stur	q0, [x26, #120]
	stur	q0, [x26, #104]
	stur	q0, [x26, #88]
	stur	q0, [x26, #72]
	stur	q0, [x26, #56]
	stur	q0, [x26, #40]
	stur	q0, [x26, #24]
	stur	q0, [x26, #8]
	stur	w8, [x29, #-56]
	bl	sigaction
	str	wzr, [x28, :lo12:_ZL5count]
	ldr	x0, [x25, :lo12:stdout]
	bl	fflush
	bl	fork
	cbz	w0, .LBB0_54
// %bb.48:
	mov	w20, w0
	bl	pause
	ldr	w8, [x24, :lo12:_ZL4last]
	adrp	x9, _ZL12sender_known
	adrp	x21, _ZL4code
	ldr	w2, [x28, :lo12:_ZL5count]
	ldr	w3, [x9, :lo12:_ZL12sender_known]
	ldr	w9, [x21, :lo12:_ZL4code]
	cmp	w8, #17
	adrp	x23, _ZL6status
	adrp	x0, .L.str.10
	add	x0, x0, :lo12:.L.str.10
	cset	w1, eq
	cmp	w9, #1
	ldr	w5, [x23, :lo12:_ZL6status]
	cset	w4, eq
	bl	printf
.LBB0_49:                               // =>This Inner Loop Header: Depth=1
	add	x1, sp, #288
	mov	w0, w20
	mov	w2, wzr
	bl	waitpid
	tbz	w0, #31, .LBB0_52
// %bb.50:                              //   in Loop: Header=BB0_49 Depth=1
	ldr	w8, [x19]
	cmp	w8, #4
	b.eq	.LBB0_49
// %bb.51:
	neg	w1, w8
	b	.LBB0_53
.LBB0_52:
	ldr	w8, [sp, #288]
	ubfx	w9, w8, #8, #8
	ands	w8, w8, #0x7f
	add	w8, w8, #1000
	csel	w1, w9, w8, eq
.LBB0_53:
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	bl	printf
	ldr	x0, [x25, :lo12:stdout]
	bl	fflush
	bl	fork
	cbnz	w0, .LBB0_55
.LBB0_54:
	bl	_ZL4slowv
.LBB0_55:
	mov	w1, #15                         // =0xf
	mov	w20, w0
	bl	kill
	ldr	w8, [x28, :lo12:_ZL5count]
	cmp	w8, #1
	b.gt	.LBB0_57
.LBB0_56:                               // =>This Inner Loop Header: Depth=1
	bl	pause
	ldr	w8, [x28, :lo12:_ZL5count]
	cmp	w8, #2
	b.lt	.LBB0_56
.LBB0_57:
	ldr	w22, [x21, :lo12:_ZL4code]
	ldr	w21, [x23, :lo12:_ZL6status]
.LBB0_58:                               // =>This Inner Loop Header: Depth=1
	add	x1, sp, #288
	mov	w0, w20
	mov	w2, wzr
	bl	waitpid
	tbz	w0, #31, .LBB0_61
// %bb.59:                              //   in Loop: Header=BB0_58 Depth=1
	ldr	w8, [x19]
	cmp	w8, #4
	b.eq	.LBB0_58
// %bb.60:
	neg	w3, w8
	b	.LBB0_62
.LBB0_61:
	ldr	w8, [sp, #288]
	ubfx	w9, w8, #8, #8
	ands	w8, w8, #0x7f
	add	w8, w8, #1000
	csel	w3, w9, w8, eq
.LBB0_62:
	cmp	w22, #2
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	cset	w1, eq
	mov	w2, w21
	bl	printf
	mov	w0, #17                         // =0x11
	mov	x1, xzr
	bl	signal
	sub	x0, x29, #192
	bl	sigemptyset
	sub	x0, x29, #192
	mov	w1, #10                         // =0xa
	bl	sigaddset
	sub	x1, x29, #192
	add	x2, sp, #288
	mov	w0, wzr
	bl	sigprocmask
	str	wzr, [x28, :lo12:_ZL5count]
	ldr	x0, [x25, :lo12:stdout]
	bl	fflush
	bl	fork
	cbz	w0, .LBB0_34
// %bb.63:
	mov	w20, w0
.LBB0_64:                               // =>This Inner Loop Header: Depth=1
	add	x1, sp, #160
	mov	w0, w20
	mov	w2, wzr
	bl	waitpid
	tbz	w0, #31, .LBB0_67
// %bb.65:                              //   in Loop: Header=BB0_64 Depth=1
	ldr	w8, [x19]
	cmp	w8, #4
	b.eq	.LBB0_64
// %bb.66:
	neg	w1, w8
	b	.LBB0_68
.LBB0_67:
	ldr	w8, [sp, #160]
	ubfx	w9, w8, #8, #8
	ands	w8, w8, #0x7f
	add	w8, w8, #1000
	csel	w1, w9, w8, eq
.LBB0_68:
	ldr	w2, [x28, :lo12:_ZL5count]
	adrp	x0, .L.str.13
	add	x0, x0, :lo12:.L.str.13
	bl	printf
	adrp	x8, .LCPI0_0
	ldr	q0, [x8, :lo12:.LCPI0_0]
	str	q0, [sp, #160]
.LBB0_69:                               // =>This Inner Loop Header: Depth=1
	add	x0, sp, #160
	add	x1, sp, #160
	bl	nanosleep
	cbz	w0, .LBB0_71
// %bb.70:                              //   in Loop: Header=BB0_69 Depth=1
	ldr	w8, [x19]
	cmp	w8, #4
	b.eq	.LBB0_69
.LBB0_71:
	add	x0, sp, #160
	bl	sigpending
	add	x0, sp, #160
	mov	w1, #10                         // =0xa
	bl	sigismember
	mov	w1, w0
	adrp	x0, .L.str.14
	add	x0, x0, :lo12:.L.str.14
	bl	printf
	add	x0, sp, #288
	bl	sigsuspend
	ldr	w8, [x19]
	mov	w20, w0
	mov	w0, w8
	bl	strerror
	ldr	w3, [x28, :lo12:_ZL5count]
	mov	x2, x0
	adrp	x0, .L.str.15
	add	x0, x0, :lo12:.L.str.15
	mov	w1, w20
	bl	printf
	ldr	x0, [x25, :lo12:stdout]
	bl	fflush
	bl	fork
	cbz	w0, .LBB0_34
// %bb.72:
	ldr	q0, [sp]                        // 16-byte Folded Reload
	mov	w20, w0
	sub	x0, x29, #192
	add	x1, sp, #32
	add	x2, sp, #16
	str	q0, [sp, #16]
	bl	sigtimedwait
	ldr	w8, [sp, #48]
	cmp	w0, #10
	ldr	w9, [sp, #40]
	cset	w10, eq
	str	w10, [sp]                       // 4-byte Folded Spill
	cmp	w8, w20
	cset	w23, eq
	cmp	w9, #0
	ldr	w21, [x28, :lo12:_ZL5count]
	cset	w22, eq
.LBB0_73:                               // =>This Inner Loop Header: Depth=1
	sub	x1, x29, #196
	mov	w0, w20
	mov	w2, wzr
	bl	waitpid
	tbz	w0, #31, .LBB0_76
// %bb.74:                              //   in Loop: Header=BB0_73 Depth=1
	ldr	w8, [x19]
	cmp	w8, #4
	b.eq	.LBB0_73
// %bb.75:
	neg	w5, w8
	b	.LBB0_77
.LBB0_76:
	ldur	w8, [x29, #-196]
	ubfx	w9, w8, #8, #8
	ands	w8, w8, #0x7f
	add	w8, w8, #1000
	csel	w5, w9, w8, eq
.LBB0_77:
	ldr	w1, [sp]                        // 4-byte Folded Reload
	mov	w2, w23
	mov	w4, w21
	mov	w3, w22
	adrp	x0, .L.str.16
	add	x0, x0, :lo12:.L.str.16
	bl	printf
	adrp	x8, .LCPI0_1
	sub	x0, x29, #192
	add	x2, sp, #16
	ldr	q0, [x8, :lo12:.LCPI0_1]
	mov	x1, xzr
	stp	q0, q0, [sp]                    // 16-byte Folded Spill
	bl	sigtimedwait
	ldr	w8, [x19]
	mov	w20, w0
	mov	w0, w8
	bl	strerror
	mov	x2, x0
	adrp	x0, .L.str.17
	add	x0, x0, :lo12:.L.str.17
	mov	w1, w20
	bl	printf
	ldr	x0, [x25, :lo12:stdout]
	bl	fflush
	bl	fork
	cbz	w0, .LBB0_34
// %bb.78:
	adrp	x20, _ZL6target
	add	x20, x20, :lo12:_ZL6target
	mov	w21, w0
	sub	x0, x29, #192
	mov	x1, x20
	bl	sigwait
	ldr	w22, [x20]
	mov	w20, w0
.LBB0_79:                               // =>This Inner Loop Header: Depth=1
	sub	x1, x29, #196
	mov	w0, w21
	mov	w2, wzr
	bl	waitpid
	tbz	w0, #31, .LBB0_82
// %bb.80:                              //   in Loop: Header=BB0_79 Depth=1
	ldr	w8, [x19]
	cmp	w8, #4
	b.eq	.LBB0_79
// %bb.81:
	neg	w3, w8
	b	.LBB0_83
.LBB0_82:
	ldur	w8, [x29, #-196]
	ubfx	w9, w8, #8, #8
	ands	w8, w8, #0x7f
	add	w8, w8, #1000
	csel	w3, w9, w8, eq
.LBB0_83:
	cmp	w22, #10
	adrp	x0, .L.str.18
	add	x0, x0, :lo12:.L.str.18
	cset	w2, eq
	mov	w1, w20
	bl	printf
	add	x1, sp, #288
	mov	w0, #2                          // =0x2
	mov	x2, xzr
	bl	sigprocmask
	bl	_ZL6leavesv
	movi	v0.2d, #0000000000000000
	adrp	x20, _ZL5outeri
	add	x20, x20, :lo12:_ZL5outeri
	sub	x1, x29, #192
	mov	w0, #10                         // =0xa
	mov	x2, xzr
	stur	x20, [x29, #-192]
	stur	q0, [x26, #136]
	stur	q0, [x26, #120]
	stur	q0, [x26, #104]
	stur	q0, [x26, #88]
	stur	q0, [x26, #72]
	stur	q0, [x26, #56]
	stur	q0, [x26, #40]
	stur	q0, [x26, #24]
	stur	q0, [x26, #8]
	bl	sigaction
	movi	v0.2d, #0000000000000000
	sub	x1, x29, #192
	mov	w0, #12                         // =0xc
	mov	x2, xzr
	stur	x20, [x29, #-192]
	stur	q0, [x26, #136]
	stur	q0, [x26, #120]
	stur	q0, [x26, #104]
	stur	q0, [x26, #88]
	stur	q0, [x26, #72]
	stur	q0, [x26, #56]
	stur	q0, [x26, #40]
	stur	q0, [x26, #24]
	stur	q0, [x26, #8]
	bl	sigaction
	str	wzr, [x28, :lo12:_ZL5count]
	ldr	x0, [x25, :lo12:stdout]
	bl	fflush
	bl	fork
	cbz	w0, .LBB0_34
// %bb.84:
	ldr	w8, [x28, :lo12:_ZL5count]
	mov	w20, w0
	cmp	w8, #1
	b.gt	.LBB0_86
.LBB0_85:                               // =>This Inner Loop Header: Depth=1
	bl	pause
	ldr	w8, [x28, :lo12:_ZL5count]
	cmp	w8, #2
	b.lt	.LBB0_85
.LBB0_86:
	ldr	q0, [sp]                        // 16-byte Folded Reload
	stur	q0, [x29, #-192]
.LBB0_87:                               // =>This Inner Loop Header: Depth=1
	sub	x0, x29, #192
	sub	x1, x29, #192
	bl	nanosleep
	cbz	w0, .LBB0_89
// %bb.88:                              //   in Loop: Header=BB0_87 Depth=1
	ldr	w8, [x19]
	cmp	w8, #4
	b.eq	.LBB0_87
.LBB0_89:
	adrp	x8, _ZL6status
	ldr	w21, [x28, :lo12:_ZL5count]
	ldr	w23, [x24, :lo12:_ZL4last]
	ldr	w22, [x8, :lo12:_ZL6status]
.LBB0_90:                               // =>This Inner Loop Header: Depth=1
	sub	x1, x29, #192
	mov	w0, w20
	mov	w2, wzr
	bl	waitpid
	tbz	w0, #31, .LBB0_93
// %bb.91:                              //   in Loop: Header=BB0_90 Depth=1
	ldr	w8, [x19]
	cmp	w8, #4
	b.eq	.LBB0_90
// %bb.92:
	neg	w4, w8
	b	.LBB0_94
.LBB0_93:
	ldur	w8, [x29, #-192]
	ubfx	w9, w8, #8, #8
	ands	w8, w8, #0x7f
	add	w8, w8, #1000
	csel	w4, w9, w8, eq
.LBB0_94:
	cmp	w23, #12
	adrp	x0, .L.str.21
	add	x0, x0, :lo12:.L.str.21
	cset	w2, eq
	mov	w1, w21
	mov	w3, w22
	bl	printf
	movi	v0.2d, #0000000000000000
	sub	x1, x29, #192
	mov	w0, #12                         // =0xc
	mov	x2, xzr
	stur	x27, [x29, #-192]
	stur	q0, [x26, #136]
	stur	q0, [x26, #120]
	stur	q0, [x26, #104]
	stur	q0, [x26, #88]
	stur	q0, [x26, #72]
	stur	q0, [x26, #56]
	stur	q0, [x26, #40]
	stur	q0, [x26, #24]
	stur	q0, [x26, #8]
	bl	sigaction
	str	wzr, [x28, :lo12:_ZL5count]
	ldr	x0, [x25, :lo12:stdout]
	bl	fflush
	bl	fork
	cbz	w0, .LBB0_103
// %bb.95:
	mov	w20, w0
	ldr	w8, [x28, :lo12:_ZL5count]
	cbnz	w8, .LBB0_97
.LBB0_96:                               // =>This Inner Loop Header: Depth=1
	bl	pause
	ldr	w8, [x28, :lo12:_ZL5count]
	cbz	w8, .LBB0_96
.LBB0_97:
	mov	w0, w20
	mov	w1, #15                         // =0xf
	bl	kill
.LBB0_98:                               // =>This Inner Loop Header: Depth=1
	sub	x1, x29, #192
	mov	w0, w20
	mov	w2, wzr
	bl	waitpid
	tbz	w0, #31, .LBB0_101
// %bb.99:                              //   in Loop: Header=BB0_98 Depth=1
	ldr	w8, [x19]
	cmp	w8, #4
	b.eq	.LBB0_98
// %bb.100:
	neg	w1, w8
	b	.LBB0_102
.LBB0_101:
	ldur	w8, [x29, #-192]
	ubfx	w9, w8, #8, #8
	ands	w8, w8, #0x7f
	add	w8, w8, #1000
	csel	w1, w9, w8, eq
.LBB0_102:
	adrp	x0, .L.str.22
	add	x0, x0, :lo12:.L.str.22
	bl	printf
	str	wzr, [x28, :lo12:_ZL5count]
	ldr	x0, [x25, :lo12:stdout]
	bl	fflush
	bl	fork
	cbnz	w0, .LBB0_104
.LBB0_103:
	bl	_ZL4stayv
.LBB0_104:
	mov	w20, w0
	ldr	w8, [x28, :lo12:_ZL5count]
	cbnz	w8, .LBB0_106
.LBB0_105:                              // =>This Inner Loop Header: Depth=1
	bl	pause
	ldr	w8, [x28, :lo12:_ZL5count]
	cbz	w8, .LBB0_105
.LBB0_106:
	mov	w0, w20
	mov	w1, #9                          // =0x9
	bl	kill
.LBB0_107:                              // =>This Inner Loop Header: Depth=1
	sub	x1, x29, #192
	mov	w0, w20
	mov	w2, wzr
	bl	waitpid
	tbz	w0, #31, .LBB0_110
// %bb.108:                             //   in Loop: Header=BB0_107 Depth=1
	ldr	w8, [x19]
	cmp	w8, #4
	b.eq	.LBB0_107
// %bb.109:
	neg	w8, w8
	b	.LBB0_111
.LBB0_110:
	ldur	w8, [x29, #-192]
	ubfx	w9, w8, #8, #8
	ands	w8, w8, #0x7f
	add	w8, w8, #1000
	csel	w8, w9, w8, eq
.LBB0_111:
	sub	w1, w8, #1000
	adrp	x0, .L.str.23
	add	x0, x0, :lo12:.L.str.23
	bl	printf
	adrp	x20, _ZL5ready
	add	x20, x20, :lo12:_ZL5ready
	mov	w1, wzr
	mov	x0, x20
	mov	w2, wzr
	bl	sem_init
	bl	pthread_self
	movi	v0.2d, #0000000000000000
	adrp	x21, _ZL11main_thread
	adrp	x8, _ZL4posti
	add	x8, x8, :lo12:_ZL4posti
	str	x0, [x21, :lo12:_ZL11main_thread]
	sub	x1, x29, #192
	stur	x8, [x29, #-192]
	mov	w8, #268435456                  // =0x10000000
	mov	w0, #10                         // =0xa
	mov	x2, xzr
	stur	q0, [x26, #136]
	stur	q0, [x26, #120]
	stur	q0, [x26, #104]
	stur	q0, [x26, #88]
	stur	q0, [x26, #72]
	stur	q0, [x26, #56]
	stur	q0, [x26, #40]
	stur	q0, [x26, #24]
	stur	q0, [x26, #8]
	stur	w8, [x29, #-56]
	bl	sigaction
	adrp	x2, _ZL6workerPv
	add	x2, x2, :lo12:_ZL6workerPv
	add	x0, sp, #288
	mov	x1, xzr
	mov	x3, xzr
	str	wzr, [x28, :lo12:_ZL5count]
	bl	pthread_create
.LBB0_112:                              // =>This Inner Loop Header: Depth=1
	mov	x0, x20
	bl	sem_wait
	cbnz	w0, .LBB0_112
// %bb.113:
	adrp	x22, _ZL4took
	adrp	x0, .L.str.24
	add	x0, x0, :lo12:.L.str.24
	ldr	x8, [x22, :lo12:_ZL4took]
	ldr	x9, [x21, :lo12:_ZL11main_thread]
	cmp	x8, x9
	cset	w1, eq
	bl	printf
	ldr	x0, [sp, #288]
	mov	w1, #10                         // =0xa
	bl	pthread_kill
	adrp	x20, _ZL5ready
	add	x20, x20, :lo12:_ZL5ready
.LBB0_114:                              // =>This Inner Loop Header: Depth=1
	mov	x0, x20
	bl	sem_wait
	cbnz	w0, .LBB0_114
// %bb.115:
	ldr	x8, [x22, :lo12:_ZL4took]
	ldr	x9, [sp, #288]
	adrp	x0, .L.str.25
	add	x0, x0, :lo12:.L.str.25
	cmp	x8, x9
	cset	w1, eq
	bl	printf
	ldr	x0, [sp, #288]
	mov	x1, xzr
	bl	pthread_join
	sub	x0, x29, #192
	bl	sigemptyset
	sub	x0, x29, #192
	mov	w1, #10                         // =0xa
	bl	sigaddset
	sub	x1, x29, #192
	mov	w0, wzr
	mov	x2, xzr
	bl	pthread_sigmask
	adrp	x2, _ZL5guardPv
	add	x2, x2, :lo12:_ZL5guardPv
	add	x0, sp, #288
	sub	x3, x29, #192
	mov	x1, xzr
	bl	pthread_create
	ldr	x0, [x25, :lo12:stdout]
	bl	fflush
	bl	fork
	cbz	w0, .LBB0_34
// %bb.116:
	mov	w21, w0
	ldr	x0, [sp, #288]
	add	x1, sp, #160
	bl	pthread_join
	ldr	x22, [sp, #160]
	ldr	w20, [x28, :lo12:_ZL5count]
.LBB0_117:                              // =>This Inner Loop Header: Depth=1
	add	x1, sp, #32
	mov	w0, w21
	mov	w2, wzr
	bl	waitpid
	tbz	w0, #31, .LBB0_120
// %bb.118:                             //   in Loop: Header=BB0_117 Depth=1
	ldr	w8, [x19]
	cmp	w8, #4
	b.eq	.LBB0_117
// %bb.119:
	neg	w3, w8
	b	.LBB0_121
.LBB0_120:
	ldr	w8, [sp, #32]
	ubfx	w9, w8, #8, #8
	ands	w8, w8, #0x7f
	add	w8, w8, #1000
	csel	w3, w9, w8, eq
.LBB0_121:
	cmp	x22, #10
	adrp	x0, .L.str.26
	add	x0, x0, :lo12:.L.str.26
	cset	w1, eq
	mov	w2, w20
	bl	printf
	sub	x1, x29, #192
	mov	w0, #1                          // =0x1
	mov	x2, xzr
	bl	pthread_sigmask
	movi	v0.2d, #0000000000000000
	sub	x1, x29, #192
	mov	w0, #17                         // =0x11
	mov	x2, xzr
	stur	x27, [x29, #-192]
	stur	q0, [x26, #136]
	stur	q0, [x26, #120]
	stur	q0, [x26, #104]
	stur	q0, [x26, #88]
	stur	q0, [x26, #72]
	stur	q0, [x26, #56]
	stur	q0, [x26, #40]
	stur	q0, [x26, #24]
	stur	q0, [x26, #8]
	bl	sigaction
	adrp	x0, .L.str.1
	add	x0, x0, :lo12:.L.str.1
	str	wzr, [x28, :lo12:_ZL5count]
	bl	system
	asr	w1, w0, #8
	adrp	x0, .L.str
	add	x0, x0, :lo12:.L.str
	bl	printf
	mov	w0, #17                         // =0x11
	mov	x1, xzr
	bl	signal
	mov	w0, #10                         // =0xa
	mov	w1, #1                          // =0x1
	bl	signal
	ldr	x0, [x25, :lo12:stdout]
	bl	fflush
	bl	fork
	cbz	w0, .LBB0_34
// %bb.122:
	mov	w20, w0
.LBB0_123:                              // =>This Inner Loop Header: Depth=1
	sub	x1, x29, #192
	mov	w0, w20
	mov	w2, wzr
	bl	waitpid
	tbz	w0, #31, .LBB0_126
// %bb.124:                             //   in Loop: Header=BB0_123 Depth=1
	ldr	w8, [x19]
	cmp	w8, #4
	b.eq	.LBB0_123
// %bb.125:
	neg	w1, w8
	b	.LBB0_127
.LBB0_126:
	ldur	w8, [x29, #-192]
	ubfx	w9, w8, #8, #8
	ands	w8, w8, #0x7f
	add	w8, w8, #1000
	csel	w1, w9, w8, eq
.LBB0_127:
	adrp	x0, .L.str.2
	add	x0, x0, :lo12:.L.str.2
	bl	printf
	mov	w0, #10                         // =0xa
	mov	x1, xzr
	bl	signal
	ldr	x0, [x25, :lo12:stdout]
	bl	fflush
	bl	fork
	bl	getppid
	mov	w1, #10                         // =0xa
	bl	kill
	mov	w0, wzr
	bl	_exit
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZL6leavesv
	.type	_ZL6leavesv,@function
_ZL6leavesv:                            // @_ZL6leavesv
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #192
	.cfi_def_cfa_offset 192
	stp	x29, x30, [sp, #160]            // 16-byte Folded Spill
	stp	x20, x19, [sp, #176]            // 16-byte Folded Spill
	add	x29, sp, #160
	.cfi_def_cfa w29, 32
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w30, -24
	.cfi_offset w29, -32
	.cfi_remember_state
	movi	v0.2d, #0000000000000000
	add	x19, sp, #8
	adrp	x8, _ZL4leapi
	add	x8, x8, :lo12:_ZL4leapi
	mov	x2, xzr
	add	x1, sp, #8
	mov	w0, #10                         // =0xa
	str	x8, [sp, #8]
	stur	q0, [x19, #136]
	stp	q0, q0, [sp, #16]
	stp	q0, q0, [sp, #48]
	stp	q0, q0, [sp, #80]
	stp	q0, q0, [sp, #112]
	bl	sigaction
	adrp	x0, _ZL4back
	add	x0, x0, :lo12:_ZL4back
	mov	w1, #1                          // =0x1
	str	wzr, [sp, #4]
	bl	__sigsetjmp
	cmp	w0, #99
	b.gt	.LBB1_5
// %bb.1:
	ldr	w8, [sp, #4]
	cmp	w8, #59
	b.gt	.LBB1_5
// %bb.2:
	ldr	w8, [sp, #4]
	add	w8, w8, #1
	str	w8, [sp, #4]
	adrp	x8, stdout
	ldr	x0, [x8, :lo12:stdout]
	bl	fflush
	bl	fork
	cbz	w0, .LBB1_8
// %bb.3:
	ldr	w8, [sp, #4]
.LBB1_4:                                // =>This Inner Loop Header: Depth=1
	bl	pause
	b	.LBB1_4
.LBB1_5:
	ldr	w1, [sp, #4]
	adrp	x0, .L.str.19
	add	x0, x0, :lo12:.L.str.19
	bl	printf
	mov	w8, #-1                         // =0xffffffff
.LBB1_6:                                // =>This Inner Loop Header: Depth=1
	mov	x0, xzr
	mov	w20, w8
	bl	wait
	add	w1, w20, #1
	cmp	w0, #0
	mov	w8, w1
	b.gt	.LBB1_6
// %bb.7:
	adrp	x0, .L.str.20
	add	x0, x0, :lo12:.L.str.20
	bl	printf
	movi	v0.2d, #0000000000000000
	adrp	x8, _ZL4notei
	add	x8, x8, :lo12:_ZL4notei
	mov	x2, xzr
	add	x1, sp, #8
	mov	w0, #10                         // =0xa
	str	x8, [sp, #8]
	stur	q0, [x19, #136]
	stp	q0, q0, [sp, #16]
	stp	q0, q0, [sp, #48]
	stp	q0, q0, [sp, #80]
	stp	q0, q0, [sp, #112]
	bl	sigaction
	.cfi_def_cfa wsp, 192
	ldp	x20, x19, [sp, #176]            // 16-byte Folded Reload
	ldp	x29, x30, [sp, #160]            // 16-byte Folded Reload
	add	sp, sp, #192
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB1_8:
	.cfi_restore_state
	bl	_ZL4pokev
	mov	w0, wzr
	bl	_exit
.Lfunc_end1:
	.size	_ZL6leavesv, .Lfunc_end1-_ZL6leavesv
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZL4notei
	.type	_ZL4notei,@function
_ZL4notei:                              // @_ZL4notei
	.cfi_startproc
// %bb.0:
	adrp	x8, _ZL4last
	str	w0, [x8, :lo12:_ZL4last]
	adrp	x8, _ZL5count
	ldr	w9, [x8, :lo12:_ZL5count]
	add	w9, w9, #1
	str	w9, [x8, :lo12:_ZL5count]
	ret
.Lfunc_end2:
	.size	_ZL4notei, .Lfunc_end2-_ZL4notei
	.cfi_endproc
                                        // -- End function
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0                          // -- Begin function _ZL4pokev
.LCPI3_0:
	.xword	0                               // 0x0
	.xword	20000000                        // 0x1312d00
	.text
	.p2align	2
	.type	_ZL4pokev,@function
_ZL4pokev:                              // @_ZL4pokev
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #32
	.cfi_def_cfa_offset 32
	stp	x29, x30, [sp, #16]             // 16-byte Folded Spill
	add	x29, sp, #16
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	adrp	x8, .LCPI3_0
	ldr	q0, [x8, :lo12:.LCPI3_0]
	str	q0, [sp]
.LBB3_1:                                // =>This Inner Loop Header: Depth=1
	mov	x0, sp
	mov	x1, sp
	bl	nanosleep
	cbz	w0, .LBB3_3
// %bb.2:                               //   in Loop: Header=BB3_1 Depth=1
	bl	__errno_location
	ldr	w8, [x0]
	cmp	w8, #4
	b.eq	.LBB3_1
.LBB3_3:
	bl	getppid
	mov	w1, #10                         // =0xa
	bl	kill
	.cfi_def_cfa wsp, 32
	ldp	x29, x30, [sp, #16]             // 16-byte Folded Reload
	add	sp, sp, #32
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end3:
	.size	_ZL4pokev, .Lfunc_end3-_ZL4pokev
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZL3napi
	.type	_ZL3napi,@function
_ZL3napi:                               // @_ZL3napi
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #32
	.cfi_def_cfa_offset 32
	stp	x29, x30, [sp, #16]             // 16-byte Folded Spill
	add	x29, sp, #16
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	mov	w8, #19923                      // =0x4dd3
	mov	w9, #1000                       // =0x3e8
	movk	w8, #4194, lsl #16
	umull	x8, w0, w8
	lsr	x8, x8, #38
	msub	w8, w8, w9, w0
	mov	w9, #16960                      // =0x4240
	movk	w9, #15, lsl #16
	mul	w8, w8, w9
	stp	xzr, x8, [sp]
.LBB4_1:                                // =>This Inner Loop Header: Depth=1
	mov	x0, sp
	mov	x1, sp
	bl	nanosleep
	cbz	w0, .LBB4_3
// %bb.2:                               //   in Loop: Header=BB4_1 Depth=1
	bl	__errno_location
	ldr	w8, [x0]
	cmp	w8, #4
	b.eq	.LBB4_1
.LBB4_3:
	.cfi_def_cfa wsp, 32
	ldp	x29, x30, [sp, #16]             // 16-byte Folded Reload
	add	sp, sp, #32
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end4:
	.size	_ZL3napi, .Lfunc_end4-_ZL3napi
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZL4telliP9siginfo_tPv
	.type	_ZL4telliP9siginfo_tPv,@function
_ZL4telliP9siginfo_tPv:                 // @_ZL4telliP9siginfo_tPv
	.cfi_startproc
// %bb.0:
	adrp	x8, _ZL4last
	str	w0, [x8, :lo12:_ZL4last]
	adrp	x8, _ZL5count
	ldr	w9, [x8, :lo12:_ZL5count]
	add	w9, w9, #1
	str	w9, [x8, :lo12:_ZL5count]
	adrp	x9, _ZL12sender_known
	ldr	w8, [x1, #16]
	cmp	w8, #0
	cset	w8, gt
	str	w8, [x9, :lo12:_ZL12sender_known]
	adrp	x9, _ZL4code
	ldr	w8, [x1, #8]
	str	w8, [x9, :lo12:_ZL4code]
	adrp	x9, _ZL6status
	ldr	w8, [x1, #24]
	str	w8, [x9, :lo12:_ZL6status]
	ret
.Lfunc_end5:
	.size	_ZL4telliP9siginfo_tPv, .Lfunc_end5-_ZL4telliP9siginfo_tPv
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZL4slowv
	.type	_ZL4slowv,@function
_ZL4slowv:                              // @_ZL4slowv
	.cfi_startproc
// %bb.0:
	stp	x29, x30, [sp, #-16]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 16
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	mov	w0, #60                         // =0x3c
	bl	_ZL3napi
	mov	w0, #4                          // =0x4
	bl	_exit
.Lfunc_end6:
	.size	_ZL4slowv, .Lfunc_end6-_ZL4slowv
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZL4leapi
	.type	_ZL4leapi,@function
_ZL4leapi:                              // @_ZL4leapi
	.cfi_startproc
// %bb.0:
	stp	x29, x30, [sp, #-16]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 16
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	mov	w1, w0
	adrp	x0, _ZL4back
	add	x0, x0, :lo12:_ZL4back
	bl	siglongjmp
.Lfunc_end7:
	.size	_ZL4leapi, .Lfunc_end7-_ZL4leapi
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZL5outeri
	.type	_ZL5outeri,@function
_ZL5outeri:                             // @_ZL5outeri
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
	.cfi_remember_state
	adrp	x8, _ZL4last
	cmp	w0, #10
	str	w0, [x8, :lo12:_ZL4last]
	adrp	x8, _ZL5count
	ldr	w9, [x8, :lo12:_ZL5count]
	add	w9, w9, #1
	str	w9, [x8, :lo12:_ZL5count]
	b.ne	.LBB8_8
// %bb.1:
	bl	getpid
	mov	w1, #12                         // =0xc
	bl	kill
	bl	fork
	cbz	w0, .LBB8_9
// %bb.2:
	mov	w19, w0
.LBB8_3:                                // =>This Inner Loop Header: Depth=1
	add	x1, x29, #28
	mov	w0, w19
	mov	w2, wzr
	bl	waitpid
	tbz	w0, #31, .LBB8_6
// %bb.4:                               //   in Loop: Header=BB8_3 Depth=1
	bl	__errno_location
	ldr	w8, [x0]
	cmp	w8, #4
	b.eq	.LBB8_3
// %bb.5:
	neg	w8, w8
	b	.LBB8_7
.LBB8_6:
	ldr	w8, [x29, #28]
	ubfx	w9, w8, #8, #8
	ands	w8, w8, #0x7f
	add	w8, w8, #1000
	csel	w8, w9, w8, eq
.LBB8_7:
	adrp	x9, _ZL6status
	str	w8, [x9, :lo12:_ZL6status]
.LBB8_8:
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB8_9:
	.cfi_restore_state
	mov	w0, #6                          // =0x6
	bl	_exit
.Lfunc_end8:
	.size	_ZL5outeri, .Lfunc_end8-_ZL5outeri
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZL4stayv
	.type	_ZL4stayv,@function
_ZL4stayv:                              // @_ZL4stayv
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #192
	.cfi_def_cfa_offset 192
	stp	x29, x30, [sp, #160]            // 16-byte Folded Spill
	str	x19, [sp, #176]                 // 8-byte Folded Spill
	add	x29, sp, #160
	.cfi_def_cfa w29, 32
	.cfi_offset w19, -16
	.cfi_offset w30, -24
	.cfi_offset w29, -32
	movi	v0.2d, #0000000000000000
	adrp	x8, _ZL4notei
	add	x8, x8, :lo12:_ZL4notei
	add	x1, sp, #8
	mov	w0, #15                         // =0xf
	mov	x2, xzr
	str	x8, [sp, #8]
	stp	q0, q0, [sp, #32]
	stp	q0, q0, [sp, #64]
	stp	q0, q0, [sp, #96]
	stp	q0, q0, [sp, #128]
	stur	q0, [sp, #16]
	bl	sigaction
	bl	getppid
	mov	w1, #12                         // =0xc
	bl	kill
	adrp	x19, _ZL5count
	ldr	w8, [x19, :lo12:_ZL5count]
	cbnz	w8, .LBB9_2
.LBB9_1:                                // =>This Inner Loop Header: Depth=1
	bl	pause
	ldr	w8, [x19, :lo12:_ZL5count]
	cbz	w8, .LBB9_1
.LBB9_2:
	ldr	w8, [x19, :lo12:_ZL5count]
	add	w0, w8, #40
	bl	_exit
.Lfunc_end9:
	.size	_ZL4stayv, .Lfunc_end9-_ZL4stayv
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZL4posti
	.type	_ZL4posti,@function
_ZL4posti:                              // @_ZL4posti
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
	mov	w19, w0
	bl	pthread_self
	adrp	x8, _ZL4took
	adrp	x9, _ZL4last
	str	x0, [x8, :lo12:_ZL4took]
	adrp	x8, _ZL5count
	adrp	x0, _ZL5ready
	add	x0, x0, :lo12:_ZL5ready
	str	w19, [x9, :lo12:_ZL4last]
	ldr	w9, [x8, :lo12:_ZL5count]
	add	w9, w9, #1
	str	w9, [x8, :lo12:_ZL5count]
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	b	sem_post
.Lfunc_end10:
	.size	_ZL4posti, .Lfunc_end10-_ZL4posti
	.cfi_endproc
                                        // -- End function
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0                          // -- Begin function _ZL6workerPv
.LCPI11_0:
	.xword	0                               // 0x0
	.xword	1000000                         // 0xf4240
	.text
	.p2align	2
	.type	_ZL6workerPv,@function
_ZL6workerPv:                           // @_ZL6workerPv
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
	adrp	x8, _ZL11main_thread
	mov	x19, x0
	mov	w1, #10                         // =0xa
	ldr	x8, [x8, :lo12:_ZL11main_thread]
	mov	x0, x8
	bl	pthread_kill
	adrp	x20, _ZL5count
	ldr	w8, [x20, :lo12:_ZL5count]
	cmp	w8, #1
	b.gt	.LBB11_6
// %bb.1:
	adrp	x8, .LCPI11_0
	ldr	q0, [x8, :lo12:.LCPI11_0]
	str	q0, [sp]                        // 16-byte Folded Spill
	b	.LBB11_3
.LBB11_2:                               //   in Loop: Header=BB11_3 Depth=1
	ldr	w8, [x20, :lo12:_ZL5count]
	cmp	w8, #2
	b.ge	.LBB11_6
.LBB11_3:                               // =>This Loop Header: Depth=1
                                        //     Child Loop BB11_4 Depth 2
	ldr	q0, [sp]                        // 16-byte Folded Reload
	str	q0, [sp, #16]
.LBB11_4:                               //   Parent Loop BB11_3 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	add	x0, sp, #16
	add	x1, sp, #16
	bl	nanosleep
	cbz	w0, .LBB11_2
// %bb.5:                               //   in Loop: Header=BB11_4 Depth=2
	bl	__errno_location
	ldr	w8, [x0]
	cmp	w8, #4
	b.eq	.LBB11_4
	b	.LBB11_2
.LBB11_6:
	mov	x0, x19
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
.Lfunc_end11:
	.size	_ZL6workerPv, .Lfunc_end11-_ZL6workerPv
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZL5guardPv
	.type	_ZL5guardPv,@function
_ZL5guardPv:                            // @_ZL5guardPv
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #32
	.cfi_def_cfa_offset 32
	stp	x29, x30, [sp, #16]             // 16-byte Folded Spill
	add	x29, sp, #16
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	sub	x1, x29, #4
	bl	sigwait
	ldursw	x0, [x29, #-4]
	.cfi_def_cfa wsp, 32
	ldp	x29, x30, [sp, #16]             // 16-byte Folded Reload
	add	sp, sp, #32
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end12:
	.size	_ZL5guardPv, .Lfunc_end12-_ZL5guardPv
	.cfi_endproc
                                        // -- End function
	.type	_ZL5count,@object               // @_ZL5count
	.local	_ZL5count
	.comm	_ZL5count,4,4
	.type	.L.str,@object                  // @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"system %d\n"
	.size	.L.str, 11

	.type	.L.str.1,@object                // @.str.1
.L.str.1:
	.asciz	"exit 7"
	.size	.L.str.1, 7

	.type	.L.str.2,@object                // @.str.2
.L.str.2:
	.asciz	"ignored end %d\n"
	.size	.L.str.2, 16

	.type	.L.str.3,@object                // @.str.3
.L.str.3:
	.asciz	"spin %d %d %d, end %d\n"
	.size	.L.str.3, 23

	.type	_ZL4last,@object                // @_ZL4last
	.local	_ZL4last
	.comm	_ZL4last,4,4
	.type	.L.str.4,@object                // @.str.4
.L.str.4:
	.asciz	"pause %d %s, count %d, end %d\n"
	.size	.L.str.4, 31

	.type	.L.str.5,@object                // @.str.5
.L.str.5:
	.asciz	"sleep %d %s, left %d, end %d\n"
	.size	.L.str.5, 30

	.type	.L.str.6,@object                // @.str.6
.L.str.6:
	.asciz	"rest %d, end %d\n"
	.size	.L.str.6, 17

	.type	.L.str.7,@object                // @.str.7
.L.str.7:
	.asciz	"read %d %s, end %d\n"
	.size	.L.str.7, 20

	.type	.L.str.8,@object                // @.str.8
.L.str.8:
	.asciz	"x"
	.size	.L.str.8, 2

	.type	.L.str.9,@object                // @.str.9
.L.str.9:
	.asciz	"restarted read %d %c, count %d, end %d\n"
	.size	.L.str.9, 40

	.type	.L.str.10,@object               // @.str.10
.L.str.10:
	.asciz	"child %d %d, known %d, exited %d, status %d"
	.size	.L.str.10, 44

	.type	_ZL12sender_known,@object       // @_ZL12sender_known
	.local	_ZL12sender_known
	.comm	_ZL12sender_known,4,4
	.type	_ZL4code,@object                // @_ZL4code
	.local	_ZL4code
	.comm	_ZL4code,4,4
	.type	_ZL6status,@object              // @_ZL6status
	.local	_ZL6status
	.comm	_ZL6status,4,4
	.type	.L.str.11,@object               // @.str.11
.L.str.11:
	.asciz	", end %d\n"
	.size	.L.str.11, 10

	.type	.L.str.12,@object               // @.str.12
.L.str.12:
	.asciz	"child killed %d, status %d, end %d\n"
	.size	.L.str.12, 36

	.type	.L.str.13,@object               // @.str.13
.L.str.13:
	.asciz	"end %d, count %d"
	.size	.L.str.13, 17

	.type	.L.str.14,@object               // @.str.14
.L.str.14:
	.asciz	", pending %d"
	.size	.L.str.14, 13

	.type	.L.str.15,@object               // @.str.15
.L.str.15:
	.asciz	", suspended %d %s, count %d\n"
	.size	.L.str.15, 29

	.type	.L__const._ZL6maskedv.t,@object // @__const._ZL6maskedv.t
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	3, 0x0
.L__const._ZL6maskedv.t:
	.xword	5                               // 0x5
	.xword	0                               // 0x0
	.size	.L__const._ZL6maskedv.t, 16

	.type	.L.str.16,@object               // @.str.16
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.16:
	.asciz	"waited %d %d, user %d, count %d, end %d\n"
	.size	.L.str.16, 41

	.type	.L.str.17,@object               // @.str.17
.L.str.17:
	.asciz	"nothing %d %s\n"
	.size	.L.str.17, 15

	.type	_ZL6target,@object              // @_ZL6target
	.local	_ZL6target
	.comm	_ZL6target,4,4
	.type	.L.str.18,@object               // @.str.18
.L.str.18:
	.asciz	"sigwait %d %d, end %d\n"
	.size	.L.str.18, 23

	.type	_ZL4back,@object                // @_ZL4back
	.local	_ZL4back
	.comm	_ZL4back,312,8
	.type	.L.str.19,@object               // @.str.19
.L.str.19:
	.asciz	"jumps %d"
	.size	.L.str.19, 9

	.type	.L.str.20,@object               // @.str.20
.L.str.20:
	.asciz	", children %d\n"
	.size	.L.str.20, 15

	.type	.L.str.21,@object               // @.str.21
.L.str.21:
	.asciz	"nested %d, last %d, status %d, end %d\n"
	.size	.L.str.21, 39

	.type	.L.str.22,@object               // @.str.22
.L.str.22:
	.asciz	"child caught it %d\n"
	.size	.L.str.22, 20

	.type	.L.str.23,@object               // @.str.23
.L.str.23:
	.asciz	"nobody catches %d\n"
	.size	.L.str.23, 19

	.type	_ZL5ready,@object               // @_ZL5ready
	.local	_ZL5ready
	.comm	_ZL5ready,32,8
	.type	_ZL11main_thread,@object        // @_ZL11main_thread
	.local	_ZL11main_thread
	.comm	_ZL11main_thread,8,8
	.type	.L.str.24,@object               // @.str.24
.L.str.24:
	.asciz	"in main %d"
	.size	.L.str.24, 11

	.type	_ZL4took,@object                // @_ZL4took
	.local	_ZL4took
	.comm	_ZL4took,8,8
	.type	.L.str.25,@object               // @.str.25
.L.str.25:
	.asciz	", in the other %d"
	.size	.L.str.25, 18

	.type	.L.str.26,@object               // @.str.26
.L.str.26:
	.asciz	", guard %d, count %d, end %d\n"
	.size	.L.str.26, 30

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym _ZL4notei
	.addrsig_sym _ZL4telliP9siginfo_tPv
	.addrsig_sym _ZL4leapi
	.addrsig_sym _ZL5outeri
	.addrsig_sym _ZL4posti
	.addrsig_sym _ZL6workerPv
	.addrsig_sym _ZL5guardPv
	.addrsig_sym _ZL5count
	.addrsig_sym _ZL4last
	.addrsig_sym _ZL12sender_known
	.addrsig_sym _ZL4code
	.addrsig_sym _ZL6status
	.addrsig_sym _ZL6target
	.addrsig_sym _ZL4back
	.addrsig_sym _ZL5ready
	.addrsig_sym _ZL4took
