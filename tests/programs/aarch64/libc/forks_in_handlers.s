# exit: 0
	.text
	.file	"forks_in_handlers.cpp"
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0                          // -- Begin function main
.LCPI0_0:
	.xword	0x0000000000000000              // fp128 1
	.xword	0x3fff000000000000
.LCPI0_1:
	.xword	0x0000000000000000              // fp128 7
	.xword	0x4001c00000000000
.LCPI0_2:
	.xword	0x0000000000000000              // fp128 2
	.xword	0x4000000000000000
	.text
	.globl	main
	.p2align	2
	.type	main,@function
main:                                   // @main
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #432
	.cfi_def_cfa_offset 432
	stp	d11, d10, [sp, #304]            // 16-byte Folded Spill
	stp	d9, d8, [sp, #320]              // 16-byte Folded Spill
	stp	x29, x30, [sp, #336]            // 16-byte Folded Spill
	stp	x28, x27, [sp, #352]            // 16-byte Folded Spill
	stp	x26, x25, [sp, #368]            // 16-byte Folded Spill
	stp	x24, x23, [sp, #384]            // 16-byte Folded Spill
	stp	x22, x21, [sp, #400]            // 16-byte Folded Spill
	stp	x20, x19, [sp, #416]            // 16-byte Folded Spill
	add	x29, sp, #336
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
	.cfi_offset b10, -120
	.cfi_offset b11, -128
	.cfi_remember_state
	movi	v0.2d, #0000000000000000
	add	x23, sp, #136
	adrp	x24, _ZL6splitsi
	add	x24, x24, :lo12:_ZL6splitsi
	add	x1, sp, #136
	mov	w0, #10                         // =0xa
	mov	x2, xzr
	str	x24, [sp, #136]
	stur	q0, [x23, #136]
	stur	q0, [x23, #120]
	stur	q0, [x23, #104]
	stur	q0, [x23, #88]
	stur	q0, [x23, #72]
	stp	q0, q0, [sp, #144]
	stp	q0, q0, [sp, #176]
	bl	sigaction
	adrp	x26, _ZL5count
	adrp	x22, stdout
	str	wzr, [x26, :lo12:_ZL5count]
	ldr	x0, [x22, :lo12:stdout]
	bl	fflush
	bl	fork
	adrp	x25, _ZL5poker
	str	w0, [x25, :lo12:_ZL5poker]
	cbz	w0, .LBB0_30
// %bb.1:
	ldr	w8, [x26, :lo12:_ZL5count]
	adrp	x21, .LCPI0_0
	mov	x20, xzr
	cbz	w8, .LBB0_3
// %bb.2:
	ldr	q0, [x21, :lo12:.LCPI0_0]
	mov	x8, xzr
	fmov	d8, #1.00000000
	fmov	d9, #1.00000000
	mov	v2.16b, v0.16b
	b	.LBB0_10
.LBB0_3:
	fmov	d9, #1.00000000
	fmov	d10, #3.00000000
	adrp	x8, .LCPI0_1
	fmov	d8, #1.00000000
	ldr	q0, [x21, :lo12:.LCPI0_0]
	ldr	q1, [x8, :lo12:.LCPI0_1]
	mov	w19, #1                         // =0x1
	str	q1, [sp, #48]                   // 16-byte Folded Spill
.LBB0_4:                                // =>This Inner Loop Header: Depth=1
	fdiv	d2, d8, d10
	add	x19, x19, #1
	sub	x8, x19, x20
	add	x20, x8, x20, lsl #5
	fadd	d8, d2, d9
	bl	__divtf3
	mov	x0, x19
	str	q0, [sp, #64]                   // 16-byte Folded Spill
	bl	__floatunditf
	mov	v1.16b, v0.16b
	ldr	q0, [sp, #64]                   // 16-byte Folded Reload
	bl	__addtf3
	ldr	q1, [sp, #48]                   // 16-byte Folded Reload
	ldr	w8, [x26, :lo12:_ZL5count]
	cbz	w8, .LBB0_4
// %bb.5:
	cmp	x19, #2
	b.hs	.LBB0_7
// %bb.6:
	ldr	q2, [x21, :lo12:.LCPI0_0]
	fmov	d9, #1.00000000
	mov	x8, xzr
	b	.LBB0_10
.LBB0_7:
	add	x8, x19, #1
	fmov	d10, #1.00000000
	adrp	x9, .LCPI0_2
	fmov	d11, #3.00000000
	fmov	d9, #1.00000000
	str	q0, [sp]                        // 16-byte Folded Spill
	ldr	q2, [x21, :lo12:.LCPI0_0]
	cmp	x8, #3
	mov	w10, #3                         // =0x3
	ldr	q0, [x9, :lo12:.LCPI0_2]
	mov	x27, xzr
	csel	x21, x8, x10, hi
	mov	w19, #2                         // =0x2
	str	q2, [sp, #16]                   // 16-byte Folded Spill
.LBB0_8:                                // =>This Inner Loop Header: Depth=1
	str	q0, [sp, #64]                   // 16-byte Folded Spill
	fdiv	d0, d9, d11
	sub	x8, x19, x27
	mov	x28, x27
	add	x27, x8, x27, lsl #5
	fadd	d9, d0, d10
	mov	v0.16b, v2.16b
	bl	__divtf3
	ldr	q1, [sp, #64]                   // 16-byte Folded Reload
	bl	__addtf3
	str	q0, [sp, #32]                   // 16-byte Folded Spill
	ldr	q0, [sp, #64]                   // 16-byte Folded Reload
	ldr	q1, [sp, #16]                   // 16-byte Folded Reload
	bl	__addtf3
	ldp	q2, q1, [sp, #32]               // 32-byte Folded Reload
	add	x19, x19, #1
	cmp	x21, x19
	b.ne	.LBB0_8
// %bb.9:
	sub	x8, x19, x28
	ldr	q0, [sp]                        // 16-byte Folded Reload
	add	x8, x8, x28, lsl #5
	sub	x8, x8, #1
.LBB0_10:
	cmp	x20, x8
	mov	v1.16b, v2.16b
	cset	w19, eq
	fcmp	d8, d9
	cset	w20, eq
	bl	__eqtf2
	cmp	w0, #0
	adrp	x0, .L.str
	add	x0, x0, :lo12:.L.str
	cset	w3, eq
	mov	w1, w19
	mov	w2, w20
	bl	printf
	bl	_ZL4donev
	str	wzr, [x26, :lo12:_ZL5count]
	ldr	x0, [x22, :lo12:stdout]
	bl	fflush
	bl	fork
	str	w0, [x25, :lo12:_ZL5poker]
	cbz	w0, .LBB0_30
// %bb.11:
	bl	pause
	mov	w20, w0
	bl	__errno_location
	mov	x19, x0
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x0, .L.str.3
	add	x0, x0, :lo12:.L.str.3
	mov	w1, w20
	bl	printf
	bl	_ZL4donev
	str	wzr, [x26, :lo12:_ZL5count]
	ldr	x0, [x22, :lo12:stdout]
	bl	fflush
	bl	fork
	str	w0, [x25, :lo12:_ZL5poker]
	cbz	w0, .LBB0_30
// %bb.12:
	adrp	x8, .L__const._ZL5waitsv.t
	add	x8, x8, :lo12:.L__const._ZL5waitsv.t
	add	x0, sp, #112
	ldr	q0, [x8]
	add	x1, sp, #96
	stp	xzr, xzr, [sp, #96]
	str	q0, [sp, #112]
	bl	nanosleep
	ldr	w8, [x19]
	mov	w20, w0
	mov	w0, w8
	bl	strerror
	ldr	x8, [sp, #96]
	mov	x2, x0
	adrp	x0, .L.str.4
	add	x0, x0, :lo12:.L.str.4
	mov	w1, w20
	cmp	x8, #4
	cset	w3, eq
	bl	printf
	bl	_ZL4donev
	mov	w8, #45                         // =0x2d
	add	x0, sp, #88
	strb	w8, [sp, #84]
	bl	pipe
	str	wzr, [x26, :lo12:_ZL5count]
	ldr	x0, [x22, :lo12:stdout]
	bl	fflush
	bl	fork
	str	w0, [x25, :lo12:_ZL5poker]
	cbz	w0, .LBB0_30
// %bb.13:
	ldr	w0, [sp, #88]
	add	x1, sp, #84
	mov	w2, #1                          // =0x1
	bl	read
	ldr	w8, [x19]
	mov	x20, x0
	mov	w0, w8
	bl	strerror
	mov	x2, x0
	adrp	x0, .L.str.5
	add	x0, x0, :lo12:.L.str.5
	mov	w1, w20
	bl	printf
	bl	_ZL4donev
	str	wzr, [x26, :lo12:_ZL5count]
	ldr	x0, [x22, :lo12:stdout]
	bl	fflush
	bl	fork
	str	w0, [x25, :lo12:_ZL5poker]
	cbz	w0, .LBB0_30
// %bb.14:
	ldr	w0, [sp, #92]
	mov	w2, #34464                      // =0x86a0
	adrp	x1, _ZZL5waitsvE4many
	add	x1, x1, :lo12:_ZZL5waitsvE4many
	movk	w2, #1, lsl #16
	bl	write
	mov	x20, x0
	adrp	x0, .L.str.6
	add	x0, x0, :lo12:.L.str.6
	mov	w1, w20
	bl	printf
	bl	_ZL4donev
	cmp	w20, #1
	b.lt	.LBB0_17
// %bb.15:
	adrp	x21, _ZZL5waitsvE4many
	add	x21, x21, :lo12:_ZZL5waitsvE4many
.LBB0_16:                               // =>This Inner Loop Header: Depth=1
	ldr	w0, [sp, #88]
	mov	w2, #34464                      // =0x86a0
	mov	x1, x21
	movk	w2, #1, lsl #16
	bl	read
	sub	w20, w20, w0
	cmp	w20, #0
	b.gt	.LBB0_16
.LBB0_17:
	movi	v0.2d, #0000000000000000
	mov	w8, #268435456                  // =0x10000000
	add	x1, sp, #136
	mov	w0, #10                         // =0xa
	mov	x2, xzr
	str	x24, [sp, #136]
	stur	q0, [x23, #136]
	stur	q0, [x23, #120]
	stur	q0, [x23, #104]
	stur	q0, [x23, #88]
	stur	q0, [x23, #72]
	stp	q0, q0, [sp, #144]
	stp	q0, q0, [sp, #176]
	str	w8, [sp, #272]
	bl	sigaction
	ldr	x0, [x22, :lo12:stdout]
	bl	fflush
	str	wzr, [x26, :lo12:_ZL5count]
	bl	fork
	str	w0, [x25, :lo12:_ZL5poker]
	cbz	w0, .LBB0_32
// %bb.18:
	ldr	w0, [sp, #88]
	add	x1, sp, #84
	mov	w2, #1                          // =0x1
	bl	read
	ldrb	w2, [sp, #84]
	ldr	w3, [x26, :lo12:_ZL5count]
	mov	x1, x0
	adrp	x0, .L.str.8
	add	x0, x0, :lo12:.L.str.8
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	bl	_ZL4donev
	str	wzr, [x26, :lo12:_ZL5count]
	ldr	x0, [x22, :lo12:stdout]
	bl	fflush
	bl	fork
	str	w0, [x25, :lo12:_ZL5poker]
	cbz	w0, .LBB0_33
// %bb.19:
	add	x1, sp, #80
	mov	w2, wzr
	bl	waitpid
	adrp	x21, _ZL4copy
	mov	w20, w0
	ldr	w8, [x21, :lo12:_ZL4copy]
	cbz	w8, .LBB0_21
// %bb.20:
	ldr	w0, [x19]
	bl	strerror
	mov	x2, x0
	adrp	x0, .L.str.9
	add	x0, x0, :lo12:.L.str.9
	mov	w1, w20
	bl	printf
	bl	_ZL4donev
.LBB0_21:
	ldr	w8, [x25, :lo12:_ZL5poker]
	adrp	x27, _ZL6status
	adrp	x0, .L.str.10
	add	x0, x0, :lo12:.L.str.10
	ldr	w2, [x27, :lo12:_ZL6status]
	cmp	w20, w8
	cset	w1, eq
	bl	printf
	movi	v0.2d, #0000000000000000
	add	x1, sp, #136
	mov	w0, #10                         // =0xa
	mov	x2, xzr
	str	x24, [sp, #136]
	stur	q0, [x23, #136]
	stur	q0, [x23, #120]
	stur	q0, [x23, #104]
	stur	q0, [x23, #88]
	stur	q0, [x23, #72]
	stp	q0, q0, [sp, #144]
	stp	q0, q0, [sp, #176]
	bl	sigaction
	movi	v0.2d, #0000000000000000
	adrp	x20, _ZL6withini
	add	x20, x20, :lo12:_ZL6withini
	add	x1, sp, #136
	mov	w0, #10                         // =0xa
	mov	x2, xzr
	str	x20, [sp, #136]
	stur	q0, [x23, #136]
	stur	q0, [x23, #120]
	stur	q0, [x23, #104]
	stur	q0, [x23, #88]
	stur	q0, [x23, #72]
	stp	q0, q0, [sp, #144]
	stp	q0, q0, [sp, #176]
	bl	sigaction
	movi	v0.2d, #0000000000000000
	add	x1, sp, #136
	mov	w0, #12                         // =0xc
	mov	x2, xzr
	str	x20, [sp, #136]
	stur	q0, [x23, #136]
	stur	q0, [x23, #120]
	stur	q0, [x23, #104]
	stur	q0, [x23, #88]
	stur	q0, [x23, #72]
	stp	q0, q0, [sp, #144]
	stp	q0, q0, [sp, #176]
	bl	sigaction
	adrp	x20, _ZL7deepest
	str	wzr, [x20, :lo12:_ZL7deepest]
	str	wzr, [x26, :lo12:_ZL5count]
	ldr	x0, [x22, :lo12:stdout]
	bl	fflush
	bl	fork
	str	w0, [x25, :lo12:_ZL5poker]
	cbz	w0, .LBB0_30
// %bb.22:
	adrp	x28, _ZL5depth
	b	.LBB0_24
.LBB0_23:                               //   in Loop: Header=BB0_24 Depth=1
	bl	pause
.LBB0_24:                               // =>This Inner Loop Header: Depth=1
	ldr	w8, [x20, :lo12:_ZL7deepest]
	cbz	w8, .LBB0_23
// %bb.25:                              //   in Loop: Header=BB0_24 Depth=1
	ldr	w8, [x28, :lo12:_ZL5depth]
	cbnz	w8, .LBB0_23
// %bb.26:
	ldr	w1, [x28, :lo12:_ZL5depth]
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	bl	printf
	bl	_ZL4donev
	bl	_ZL6leavesv
	movi	v0.2d, #0000000000000000
	add	x1, sp, #136
	mov	w0, #10                         // =0xa
	mov	x2, xzr
	str	x24, [sp, #136]
	stur	q0, [x23, #136]
	stur	q0, [x23, #120]
	stur	q0, [x23, #104]
	stur	q0, [x23, #88]
	stur	q0, [x23, #72]
	stp	q0, q0, [sp, #144]
	stp	q0, q0, [sp, #176]
	bl	sigaction
	str	wzr, [x26, :lo12:_ZL5count]
	ldr	x0, [x22, :lo12:stdout]
	bl	fflush
	bl	fork
	str	w0, [x25, :lo12:_ZL5poker]
	cbz	w0, .LBB0_30
.LBB0_27:                               // =>This Inner Loop Header: Depth=1
	ldr	w8, [x26, :lo12:_ZL5count]
	cbz	w8, .LBB0_27
// %bb.28:
	ldr	w8, [x21, :lo12:_ZL4copy]
	cbnz	w8, .LBB0_34
// %bb.29:
	adrp	x0, .L.str.18
	add	x0, x0, :lo12:.L.str.18
	bl	printf
	bl	_ZL4donev
	movi	v0.2d, #0000000000000000
	add	x1, sp, #136
	mov	w0, #12                         // =0xc
	mov	x2, xzr
	str	x24, [sp, #136]
	stur	q0, [x23, #136]
	stur	q0, [x23, #120]
	stur	q0, [x23, #104]
	stur	q0, [x23, #88]
	stur	q0, [x23, #72]
	stp	q0, q0, [sp, #144]
	stp	q0, q0, [sp, #176]
	bl	sigaction
	add	x0, sp, #136
	bl	sigemptyset
	add	x0, sp, #136
	mov	w1, #12                         // =0xc
	bl	sigaddset
	adrp	x2, _ZL5worksPv
	add	x2, x2, :lo12:_ZL5worksPv
	add	x0, sp, #112
	mov	x1, xzr
	mov	x3, xzr
	bl	pthread_create
	add	x1, sp, #136
	mov	w0, wzr
	mov	x2, xzr
	bl	pthread_sigmask
	ldr	x0, [sp, #112]
	add	x1, sp, #96
	bl	pthread_join
	ldr	x8, [sp, #96]
	adrp	x0, .L.str.19
	add	x0, x0, :lo12:.L.str.19
	cmp	x8, #0
	cset	w1, eq
	bl	printf
	mov	w0, wzr
	.cfi_def_cfa wsp, 432
	ldp	x20, x19, [sp, #416]            // 16-byte Folded Reload
	ldp	x22, x21, [sp, #400]            // 16-byte Folded Reload
	ldp	x24, x23, [sp, #384]            // 16-byte Folded Reload
	ldp	x26, x25, [sp, #368]            // 16-byte Folded Reload
	ldp	x28, x27, [sp, #352]            // 16-byte Folded Reload
	ldp	x29, x30, [sp, #336]            // 16-byte Folded Reload
	ldp	d9, d8, [sp, #320]              // 16-byte Folded Reload
	ldp	d11, d10, [sp, #304]            // 16-byte Folded Reload
	add	sp, sp, #432
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w22
	.cfi_restore w23
	.cfi_restore w24
	.cfi_restore w25
	.cfi_restore w26
	.cfi_restore w27
	.cfi_restore w28
	.cfi_restore w30
	.cfi_restore w29
	.cfi_restore b8
	.cfi_restore b9
	.cfi_restore b10
	.cfi_restore b11
	ret
.LBB0_30:
	.cfi_restore_state
	mov	w0, #20                         // =0x14
	bl	_ZL3napi
	bl	getppid
	mov	w1, #10                         // =0xa
	bl	kill
	mov	w0, wzr
.LBB0_31:
	bl	_ZL3napi
	mov	w0, wzr
	bl	_exit
.LBB0_32:
	mov	w0, #20                         // =0x14
	bl	_ZL3napi
	bl	getppid
	mov	w1, #10                         // =0xa
	bl	kill
	mov	w0, #60                         // =0x3c
	bl	_ZL3napi
	ldr	w0, [sp, #92]
	adrp	x1, .L.str.7
	add	x1, x1, :lo12:.L.str.7
	mov	w2, #2                          // =0x2
	bl	write
	mov	w0, wzr
	bl	_exit
.LBB0_33:
	mov	w0, #20                         // =0x14
	bl	_ZL3napi
	bl	getppid
	mov	w1, #10                         // =0xa
	bl	kill
	mov	w0, #60                         // =0x3c
	b	.LBB0_31
.LBB0_34:
	mov	w0, #10                         // =0xa
	mov	w1, wzr
	bl	_ZL4pokeiii
	bl	pause
	ldr	w8, [x19]
	mov	w19, w0
	mov	w0, w8
	bl	strerror
	ldr	w3, [x21, :lo12:_ZL4copy]
	mov	x2, x0
	adrp	x0, .L.str.16
	add	x0, x0, :lo12:.L.str.16
	mov	w1, w19
	bl	printf
	ldr	w8, [x21, :lo12:_ZL4copy]
	cmp	w8, #2
	b.ne	.LBB0_36
// %bb.35:
	bl	_ZL4donev
.LBB0_36:
	ldr	w0, [x25, :lo12:_ZL5poker]
	bl	_ZL5endedi
	ldr	w1, [x27, :lo12:_ZL6status]
	mov	w2, w0
	adrp	x0, .L.str.17
	add	x0, x0, :lo12:.L.str.17
	bl	printf
	ldr	x0, [x22, :lo12:stdout]
	bl	fflush
	mov	w0, #9                          // =0x9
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
	sub	sp, sp, #384
	.cfi_def_cfa_offset 384
	stp	x29, x30, [sp, #288]            // 16-byte Folded Spill
	str	x28, [sp, #304]                 // 8-byte Folded Spill
	stp	x26, x25, [sp, #320]            // 16-byte Folded Spill
	stp	x24, x23, [sp, #336]            // 16-byte Folded Spill
	stp	x22, x21, [sp, #352]            // 16-byte Folded Spill
	stp	x20, x19, [sp, #368]            // 16-byte Folded Spill
	add	x29, sp, #288
	.cfi_def_cfa w29, 96
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -24
	.cfi_offset w22, -32
	.cfi_offset w23, -40
	.cfi_offset w24, -48
	.cfi_offset w25, -56
	.cfi_offset w26, -64
	.cfi_offset w28, -80
	.cfi_offset w30, -88
	.cfi_offset w29, -96
	.cfi_remember_state
	movi	v0.2d, #0000000000000000
	add	x23, sp, #136
	adrp	x8, _ZL5leapsi
	add	x8, x8, :lo12:_ZL5leapsi
	mov	x2, xzr
	add	x1, sp, #136
	mov	w0, #10                         // =0xa
	str	x8, [sp, #136]
	stur	q0, [x23, #136]
	stur	q0, [x23, #120]
	stur	q0, [x23, #104]
	stur	q0, [x23, #88]
	stur	q0, [x23, #72]
	stur	q0, [x23, #56]
	stur	q0, [x23, #40]
	stur	q0, [x23, #24]
	stur	q0, [x23, #8]
	bl	sigaction
	adrp	x0, _ZL7outside
	add	x0, x0, :lo12:_ZL7outside
	mov	w1, #1                          // =0x1
	bl	__sigsetjmp
	mov	w19, w0
	adrp	x25, _ZL5count
	adrp	x26, stdout
	adrp	x24, _ZL5poker
	cbnz	w0, .LBB1_3
// %bb.1:
	str	wzr, [x25, :lo12:_ZL5count]
	ldr	x0, [x26, :lo12:stdout]
	bl	fflush
	bl	fork
	str	w0, [x24, :lo12:_ZL5poker]
	cbz	w0, .LBB1_5
.LBB1_2:                                // =>This Inner Loop Header: Depth=1
	ldr	w8, [x25, :lo12:_ZL5count]
	cbz	w8, .LBB1_2
.LBB1_3:
	add	x22, sp, #8
	mov	w0, wzr
	mov	x1, xzr
	mov	x2, x22
	mov	w20, wzr
	mov	x21, xzr
	bl	sigprocmask
	mov	x0, x22
	mov	w1, #10                         // =0xa
	bl	sigismember
	mov	w2, w0
	adrp	x0, .L.str.13
	add	x0, x0, :lo12:.L.str.13
	mov	w1, w19
	bl	printf
	bl	_ZL4donev
	movi	v0.2d, #0000000000000000
	adrp	x8, _ZL5outeri
	add	x8, x8, :lo12:_ZL5outeri
	add	x1, sp, #136
	mov	w0, #10                         // =0xa
	mov	x2, xzr
	str	x8, [sp, #136]
	stur	q0, [x23, #136]
	stur	q0, [x23, #120]
	stur	q0, [x23, #104]
	stur	q0, [x23, #88]
	stur	q0, [x23, #72]
	stur	q0, [x23, #56]
	stur	q0, [x23, #40]
	stur	q0, [x23, #24]
	stur	q0, [x23, #8]
	bl	sigaction
	movi	v0.2d, #0000000000000000
	adrp	x8, _ZL5inneri
	add	x8, x8, :lo12:_ZL5inneri
	add	x1, sp, #136
	mov	w0, #12                         // =0xc
	mov	x2, xzr
	str	x8, [sp, #136]
	stur	q0, [x23, #136]
	stur	q0, [x23, #120]
	stur	q0, [x23, #104]
	stur	q0, [x23, #88]
	stur	q0, [x23, #72]
	stur	q0, [x23, #56]
	stur	q0, [x23, #40]
	stur	q0, [x23, #24]
	stur	q0, [x23, #8]
	bl	sigaction
	str	wzr, [x25, :lo12:_ZL5count]
	ldr	x0, [x26, :lo12:stdout]
	bl	fflush
	bl	fork
	str	w0, [x24, :lo12:_ZL5poker]
	cbz	w0, .LBB1_5
// %bb.4:
	mov	w19, w0
	bl	pause
	adrp	x0, .L.str.14
	add	x0, x0, :lo12:.L.str.14
	str	w19, [x24, :lo12:_ZL5poker]
	bl	printf
	bl	_ZL4donev
	.cfi_def_cfa wsp, 384
	ldp	x20, x19, [sp, #368]            // 16-byte Folded Reload
	ldr	x28, [sp, #304]                 // 8-byte Folded Reload
	ldp	x22, x21, [sp, #352]            // 16-byte Folded Reload
	ldp	x24, x23, [sp, #336]            // 16-byte Folded Reload
	ldp	x26, x25, [sp, #320]            // 16-byte Folded Reload
	ldp	x29, x30, [sp, #288]            // 16-byte Folded Reload
	add	sp, sp, #384
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w22
	.cfi_restore w23
	.cfi_restore w24
	.cfi_restore w25
	.cfi_restore w26
	.cfi_restore w28
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB1_5:
	.cfi_restore_state
	mov	w0, #20                         // =0x14
	bl	_ZL3napi
	bl	getppid
	mov	w1, #10                         // =0xa
	bl	kill
	mov	w0, wzr
	bl	_ZL3napi
	mov	w0, wzr
	bl	_exit
.Lfunc_end1:
	.size	_ZL6leavesv, .Lfunc_end1-_ZL6leavesv
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZL6splitsi
	.type	_ZL6splitsi,@function
_ZL6splitsi:                            // @_ZL6splitsi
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
	bl	__errno_location
	adrp	x8, _ZL5count
	ldr	w21, [x0]
	mov	x19, x0
	ldr	w9, [x8, :lo12:_ZL5count]
	add	w9, w9, #1
	str	w9, [x8, :lo12:_ZL5count]
	adrp	x8, stdout
	ldr	x0, [x8, :lo12:stdout]
	bl	fflush
	bl	fork
	cbz	w0, .LBB2_5
// %bb.1:
	mov	w20, w0
.LBB2_2:                                // =>This Inner Loop Header: Depth=1
	add	x1, x29, #28
	mov	w0, w20
	mov	w2, wzr
	bl	waitpid
	tbz	w0, #31, .LBB2_6
// %bb.3:                               //   in Loop: Header=BB2_2 Depth=1
	ldr	w8, [x19]
	cmp	w8, #4
	b.eq	.LBB2_2
// %bb.4:
	neg	w8, w8
	b	.LBB2_7
.LBB2_5:
	adrp	x8, _ZL4copy
	ldr	w9, [x8, :lo12:_ZL4copy]
	add	w9, w9, #1
	str	w9, [x8, :lo12:_ZL4copy]
	b	.LBB2_8
.LBB2_6:
	ldr	w8, [x29, #28]
	ubfx	w9, w8, #8, #8
	ands	w8, w8, #0x7f
	add	w8, w8, #1000
	csel	w8, w9, w8, eq
.LBB2_7:
	adrp	x9, _ZL6status
	str	w8, [x9, :lo12:_ZL6status]
.LBB2_8:
	str	w21, [x19]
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
.Lfunc_end2:
	.size	_ZL6splitsi, .Lfunc_end2-_ZL6splitsi
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZL4pokeiii
	.type	_ZL4pokeiii,@function
_ZL4pokeiii:                            // @_ZL4pokeiii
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
	.cfi_remember_state
	adrp	x8, _ZL5count
	mov	w20, w0
	mov	w19, w1
	str	wzr, [x8, :lo12:_ZL5count]
	adrp	x8, stdout
	ldr	x8, [x8, :lo12:stdout]
	mov	x0, x8
	bl	fflush
	bl	fork
	adrp	x8, _ZL5poker
	str	w0, [x8, :lo12:_ZL5poker]
	cbz	w0, .LBB3_2
// %bb.1:
	.cfi_def_cfa wsp, 32
	ldp	x20, x19, [sp, #16]             // 16-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB3_2:
	.cfi_restore_state
	mov	w0, #20                         // =0x14
	bl	_ZL3napi
	bl	getppid
	mov	w1, w20
	bl	kill
	mov	w0, w19
	bl	_ZL3napi
	mov	w0, wzr
	bl	_exit
.Lfunc_end3:
	.size	_ZL4pokeiii, .Lfunc_end3-_ZL4pokeiii
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZL4donev
	.type	_ZL4donev,@function
_ZL4donev:                              // @_ZL4donev
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #48
	.cfi_def_cfa_offset 48
	stp	x29, x30, [sp, #16]             // 16-byte Folded Spill
	stp	x20, x19, [sp, #32]             // 16-byte Folded Spill
	add	x29, sp, #16
	.cfi_def_cfa w29, 32
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w30, -24
	.cfi_offset w29, -32
	.cfi_remember_state
	adrp	x19, _ZL4copy
	ldr	w8, [x19, :lo12:_ZL4copy]
	cbnz	w8, .LBB4_7
// %bb.1:
	adrp	x8, _ZL6status
	adrp	x9, _ZL5poker
	ldr	w19, [x8, :lo12:_ZL6status]
	ldr	w20, [x9, :lo12:_ZL5poker]
.LBB4_2:                                // =>This Inner Loop Header: Depth=1
	sub	x1, x29, #4
	mov	w0, w20
	mov	w2, wzr
	bl	waitpid
	tbz	w0, #31, .LBB4_5
// %bb.3:                               //   in Loop: Header=BB4_2 Depth=1
	bl	__errno_location
	ldr	w8, [x0]
	cmp	w8, #4
	b.eq	.LBB4_2
// %bb.4:
	neg	w2, w8
	b	.LBB4_6
.LBB4_5:
	ldur	w8, [x29, #-4]
	ubfx	w9, w8, #8, #8
	ands	w8, w8, #0x7f
	add	w8, w8, #1000
	csel	w2, w9, w8, eq
.LBB4_6:
	adrp	x0, .L.str.2
	add	x0, x0, :lo12:.L.str.2
	mov	w1, w19
	bl	printf
	.cfi_def_cfa wsp, 48
	ldp	x20, x19, [sp, #32]             // 16-byte Folded Reload
	ldp	x29, x30, [sp, #16]             // 16-byte Folded Reload
	add	sp, sp, #48
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB4_7:
	.cfi_restore_state
	adrp	x0, .Lstr
	add	x0, x0, :lo12:.Lstr
	bl	puts
	adrp	x8, stdout
	ldr	x0, [x8, :lo12:stdout]
	bl	fflush
	ldr	w8, [x19, :lo12:_ZL4copy]
	add	w0, w8, #30
	bl	_exit
.Lfunc_end4:
	.size	_ZL4donev, .Lfunc_end4-_ZL4donev
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZL5endedi
	.type	_ZL5endedi,@function
_ZL5endedi:                             // @_ZL5endedi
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
.LBB5_1:                                // =>This Inner Loop Header: Depth=1
	add	x1, x29, #28
	mov	w0, w19
	mov	w2, wzr
	bl	waitpid
	tbz	w0, #31, .LBB5_4
// %bb.2:                               //   in Loop: Header=BB5_1 Depth=1
	bl	__errno_location
	ldr	w8, [x0]
	cmp	w8, #4
	b.eq	.LBB5_1
// %bb.3:
	neg	w0, w8
	b	.LBB5_5
.LBB5_4:
	ldr	w8, [x29, #28]
	ubfx	w9, w8, #8, #8
	ands	w8, w8, #0x7f
	add	w8, w8, #1000
	csel	w0, w9, w8, eq
.LBB5_5:
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end5:
	.size	_ZL5endedi, .Lfunc_end5-_ZL5endedi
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
.LBB6_1:                                // =>This Inner Loop Header: Depth=1
	mov	x0, sp
	mov	x1, sp
	bl	nanosleep
	cbz	w0, .LBB6_3
// %bb.2:                               //   in Loop: Header=BB6_1 Depth=1
	bl	__errno_location
	ldr	w8, [x0]
	cmp	w8, #4
	b.eq	.LBB6_1
.LBB6_3:
	.cfi_def_cfa wsp, 32
	ldp	x29, x30, [sp, #16]             // 16-byte Folded Reload
	add	sp, sp, #32
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end6:
	.size	_ZL3napi, .Lfunc_end6-_ZL3napi
	.cfi_endproc
                                        // -- End function
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0                          // -- Begin function _ZL6withini
.LCPI7_0:
	.xword	0                               // 0x0
	.xword	5000000                         // 0x4c4b40
	.text
	.p2align	2
	.type	_ZL6withini,@function
_ZL6withini:                            // @_ZL6withini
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
	.cfi_remember_state
	adrp	x21, _ZL5depth
	cmp	w0, #10
	ldr	w19, [x21, :lo12:_ZL5depth]
	ldr	w8, [x21, :lo12:_ZL5depth]
	add	w8, w8, #1
	str	w8, [x21, :lo12:_ZL5depth]
	b.ne	.LBB7_6
// %bb.1:
	bl	fork
	cbz	w0, .LBB7_15
// %bb.2:
	adrp	x22, _ZL7deepest
	mov	w20, w0
	ldr	w8, [x22, :lo12:_ZL7deepest]
	cbz	w8, .LBB7_10
.LBB7_3:                                // =>This Inner Loop Header: Depth=1
	add	x1, sp, #16
	mov	w0, w20
	mov	w2, wzr
	bl	waitpid
	tbz	w0, #31, .LBB7_7
// %bb.4:                               //   in Loop: Header=BB7_3 Depth=1
	bl	__errno_location
	ldr	w8, [x0]
	cmp	w8, #4
	b.eq	.LBB7_3
// %bb.5:
	neg	w8, w8
	b	.LBB7_8
.LBB7_6:
	adrp	x8, _ZL7deepest
	mov	w9, #1                          // =0x1
	str	w9, [x8, :lo12:_ZL7deepest]
	bl	_ZL6splitsi
	b	.LBB7_9
.LBB7_7:
	ldr	w8, [sp, #16]
	ubfx	w9, w8, #8, #8
	ands	w8, w8, #0x7f
	add	w8, w8, #1000
	csel	w8, w9, w8, eq
.LBB7_8:
	adrp	x9, _ZL4copy
	cmn	w8, #10
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	ldr	w9, [x9, :lo12:_ZL4copy]
	cset	w10, eq
	ldr	w4, [x21, :lo12:_ZL5depth]
	mov	w1, #1                          // =0x1
	mov	w2, w19
	cmp	w9, #0
	csel	w3, w8, w10, eq
	bl	printf
	adrp	x8, stdout
	ldr	x0, [x8, :lo12:stdout]
	bl	fflush
.LBB7_9:
	ldr	w8, [x21, :lo12:_ZL5depth]
	sub	w8, w8, #1
	str	w8, [x21, :lo12:_ZL5depth]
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
.LBB7_10:
	.cfi_restore_state
	adrp	x8, .LCPI7_0
	ldr	q0, [x8, :lo12:.LCPI7_0]
	str	q0, [sp]                        // 16-byte Folded Spill
	b	.LBB7_12
.LBB7_11:                               //   in Loop: Header=BB7_12 Depth=1
	ldr	w8, [x22, :lo12:_ZL7deepest]
	cbnz	w8, .LBB7_3
.LBB7_12:                               // =>This Loop Header: Depth=1
                                        //     Child Loop BB7_13 Depth 2
	ldr	q0, [sp]                        // 16-byte Folded Reload
	str	q0, [sp, #16]
.LBB7_13:                               //   Parent Loop BB7_12 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	add	x0, sp, #16
	add	x1, sp, #16
	bl	nanosleep
	cbz	w0, .LBB7_11
// %bb.14:                              //   in Loop: Header=BB7_13 Depth=2
	bl	__errno_location
	ldr	w8, [x0]
	cmp	w8, #4
	b.eq	.LBB7_13
	b	.LBB7_11
.LBB7_15:
	bl	getppid
	mov	w1, #12                         // =0xc
	bl	kill
	mov	w0, wzr
	bl	_exit
.Lfunc_end7:
	.size	_ZL6withini, .Lfunc_end7-_ZL6withini
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZL5leapsi
	.type	_ZL5leapsi,@function
_ZL5leapsi:                             // @_ZL5leapsi
	.cfi_startproc
// %bb.0:
	stp	x29, x30, [sp, #-16]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 16
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_remember_state
	bl	_ZL6splitsi
	adrp	x8, _ZL4copy
	ldr	w8, [x8, :lo12:_ZL4copy]
	cbnz	w8, .LBB8_2
// %bb.1:
	.cfi_def_cfa wsp, 16
	ldp	x29, x30, [sp], #16             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB8_2:
	.cfi_restore_state
	adrp	x0, _ZL7outside
	add	x0, x0, :lo12:_ZL7outside
	mov	w1, #5                          // =0x5
	bl	siglongjmp
.Lfunc_end8:
	.size	_ZL5leapsi, .Lfunc_end8-_ZL5leapsi
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZL5outeri
	.type	_ZL5outeri,@function
_ZL5outeri:                             // @_ZL5outeri
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #64
	.cfi_def_cfa_offset 64
	stp	x29, x30, [sp, #16]             // 16-byte Folded Spill
	stp	x22, x21, [sp, #32]             // 16-byte Folded Spill
	stp	x20, x19, [sp, #48]             // 16-byte Folded Spill
	add	x29, sp, #16
	.cfi_def_cfa w29, 48
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -24
	.cfi_offset w22, -32
	.cfi_offset w30, -40
	.cfi_offset w29, -48
	.cfi_remember_state
	mov	w8, #77                         // =0x4d
	adrp	x0, _ZL7between
	add	x0, x0, :lo12:_ZL7between
	mov	w1, #1                          // =0x1
	str	w8, [sp, #8]
	bl	__sigsetjmp
	adrp	x21, stdout
	cbnz	w0, .LBB9_9
// %bb.1:
	adrp	x19, _ZL5count
	mov	w22, w0
	str	wzr, [x19, :lo12:_ZL5count]
	ldr	x0, [x21, :lo12:stdout]
	bl	fflush
	bl	fork
	adrp	x20, _ZL5poker
	str	w0, [x20, :lo12:_ZL5poker]
	cbz	w0, .LBB9_10
// %bb.2:
	ldr	w8, [x19, :lo12:_ZL5count]
	cbnz	w8, .LBB9_5
.LBB9_3:                                // =>This Inner Loop Header: Depth=1
	bl	pause
	ldr	w8, [x19, :lo12:_ZL5count]
	cbz	w8, .LBB9_3
// %bb.4:
	ldr	w0, [x20, :lo12:_ZL5poker]
.LBB9_5:
	mov	w19, w0
	sub	x20, x29, #4
.LBB9_6:                                // =>This Inner Loop Header: Depth=1
	mov	w2, wzr
	mov	w0, w19
	mov	x1, x20
	bl	waitpid
	tbz	w0, #31, .LBB9_8
// %bb.7:                               //   in Loop: Header=BB9_6 Depth=1
	bl	__errno_location
	ldr	w8, [x0]
	cmp	w8, #4
	b.eq	.LBB9_6
.LBB9_8:
	mov	w0, w22
.LBB9_9:
	ldr	w2, [sp, #8]
	mov	w1, w0
	adrp	x0, .L.str.15
	add	x0, x0, :lo12:.L.str.15
	bl	printf
	ldr	x0, [x21, :lo12:stdout]
	bl	fflush
	.cfi_def_cfa wsp, 64
	ldp	x20, x19, [sp, #48]             // 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             // 16-byte Folded Reload
	ldp	x29, x30, [sp, #16]             // 16-byte Folded Reload
	add	sp, sp, #64
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w22
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB9_10:
	.cfi_restore_state
	mov	w0, #20                         // =0x14
	bl	_ZL3napi
	bl	getppid
	mov	w1, #12                         // =0xc
	bl	kill
	mov	w0, wzr
	bl	_ZL3napi
	mov	w0, wzr
	bl	_exit
.Lfunc_end9:
	.size	_ZL5outeri, .Lfunc_end9-_ZL5outeri
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZL5inneri
	.type	_ZL5inneri,@function
_ZL5inneri:                             // @_ZL5inneri
	.cfi_startproc
// %bb.0:
	stp	x29, x30, [sp, #-16]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 16
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_remember_state
	bl	_ZL6splitsi
	adrp	x8, _ZL4copy
	ldr	w8, [x8, :lo12:_ZL4copy]
	cbnz	w8, .LBB10_2
// %bb.1:
	.cfi_def_cfa wsp, 16
	ldp	x29, x30, [sp], #16             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB10_2:
	.cfi_restore_state
	adrp	x0, _ZL7between
	add	x0, x0, :lo12:_ZL7between
	mov	w1, #6                          // =0x6
	bl	siglongjmp
.Lfunc_end10:
	.size	_ZL5inneri, .Lfunc_end10-_ZL5inneri
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZL5worksPv
	.type	_ZL5worksPv,@function
_ZL5worksPv:                            // @_ZL5worksPv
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
	.cfi_remember_state
	mrs	x8, TPIDR_EL0
	mov	w9, #8                          // =0x8
	adrp	x21, _ZL5count
	add	x8, x8, :tprel_hi12:_ZL3own
	mov	x19, x0
	add	x20, x8, :tprel_lo12_nc:_ZL3own
	adrp	x8, stdout
	str	w9, [x20]
	str	wzr, [x21, :lo12:_ZL5count]
	ldr	x8, [x8, :lo12:stdout]
	mov	x0, x8
	bl	fflush
	bl	fork
	adrp	x8, _ZL5poker
	str	w0, [x8, :lo12:_ZL5poker]
	cbz	w0, .LBB11_6
// %bb.1:
	ldr	w8, [x21, :lo12:_ZL5count]
	cbz	w8, .LBB11_3
// %bb.2:
	mov	x8, xzr
	mov	x9, xzr
	b	.LBB11_5
.LBB11_3:
	mov	x9, xzr
	mov	x8, xzr
.LBB11_4:                               // =>This Inner Loop Header: Depth=1
	ldr	w10, [x21, :lo12:_ZL5count]
	add	x9, x9, #1
	add	x8, x9, x8
	cbz	w10, .LBB11_4
.LBB11_5:
	madd	x9, x9, x9, x9
	ldr	w1, [x20]
	adrp	x0, .L.str.20
	add	x0, x0, :lo12:.L.str.20
	cmp	x8, x9, lsr #1
	cset	w2, eq
	bl	printf
	bl	_ZL4donev
	mov	x0, x19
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
.LBB11_6:
	.cfi_restore_state
	mov	w0, #20                         // =0x14
	bl	_ZL3napi
	bl	getppid
	mov	w1, #12                         // =0xc
	bl	kill
	mov	w0, wzr
	bl	_ZL3napi
	mov	w0, wzr
	bl	_exit
.Lfunc_end11:
	.size	_ZL5worksPv, .Lfunc_end11-_ZL5worksPv
	.cfi_endproc
                                        // -- End function
	.type	_ZL5count,@object               // @_ZL5count
	.local	_ZL5count
	.comm	_ZL5count,4,4
	.type	.L.str,@object                  // @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"spin %d %d %d"
	.size	.L.str, 14

	.type	_ZL4copy,@object                // @_ZL4copy
	.local	_ZL4copy
	.comm	_ZL4copy,4,4
	.type	_ZL6status,@object              // @_ZL6status
	.local	_ZL6status
	.comm	_ZL6status,4,4
	.type	_ZL5poker,@object               // @_ZL5poker
	.local	_ZL5poker
	.comm	_ZL5poker,4,4
	.type	.L.str.2,@object                // @.str.2
.L.str.2:
	.asciz	", child %d, end %d\n"
	.size	.L.str.2, 20

	.type	.L.str.3,@object                // @.str.3
.L.str.3:
	.asciz	"pause %d %s"
	.size	.L.str.3, 12

	.type	.L__const._ZL5waitsv.t,@object  // @__const._ZL5waitsv.t
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	3, 0x0
.L__const._ZL5waitsv.t:
	.xword	5                               // 0x5
	.xword	0                               // 0x0
	.size	.L__const._ZL5waitsv.t, 16

	.type	.L.str.4,@object                // @.str.4
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.4:
	.asciz	"sleep %d %s, left %d"
	.size	.L.str.4, 21

	.type	.L.str.5,@object                // @.str.5
.L.str.5:
	.asciz	"read %d %s"
	.size	.L.str.5, 11

	.type	_ZZL5waitsvE4many,@object       // @_ZZL5waitsvE4many
	.local	_ZZL5waitsvE4many
	.comm	_ZZL5waitsvE4many,100000,1
	.type	.L.str.6,@object                // @.str.6
.L.str.6:
	.asciz	"write %d"
	.size	.L.str.6, 9

	.type	.L.str.7,@object                // @.str.7
.L.str.7:
	.asciz	"xy"
	.size	.L.str.7, 3

	.type	.L.str.8,@object                // @.str.8
.L.str.8:
	.asciz	"restarted read %d %c, count %d"
	.size	.L.str.8, 31

	.type	.L.str.9,@object                // @.str.9
.L.str.9:
	.asciz	"restarted wait %d %s"
	.size	.L.str.9, 21

	.type	.L.str.10,@object               // @.str.10
.L.str.10:
	.asciz	"restarted wait %d, child %d\n"
	.size	.L.str.10, 29

	.type	_ZL7deepest,@object             // @_ZL7deepest
	.local	_ZL7deepest
	.comm	_ZL7deepest,4,4
	.type	_ZL5depth,@object               // @_ZL5depth
	.local	_ZL5depth
	.comm	_ZL5depth,4,4
	.type	.L.str.11,@object               // @.str.11
.L.str.11:
	.asciz	"nested %d"
	.size	.L.str.11, 10

	.type	.L.str.12,@object               // @.str.12
.L.str.12:
	.asciz	"middle %d %d, waited %d, depth %d\n"
	.size	.L.str.12, 35

	.type	_ZL7outside,@object             // @_ZL7outside
	.local	_ZL7outside
	.comm	_ZL7outside,312,8
	.type	.L.str.13,@object               // @.str.13
.L.str.13:
	.asciz	"leaped %d, masked %d"
	.size	.L.str.13, 21

	.type	.L.str.14,@object               // @.str.14
.L.str.14:
	.asciz	"out again"
	.size	.L.str.14, 10

	.type	_ZL7between,@object             // @_ZL7between
	.local	_ZL7between
	.comm	_ZL7between,312,8
	.type	.L.str.15,@object               // @.str.15
.L.str.15:
	.asciz	"between %d %d\n"
	.size	.L.str.15, 15

	.type	.L.str.16,@object               // @.str.16
.L.str.16:
	.asciz	"again %d %s, copies %d"
	.size	.L.str.16, 23

	.type	.L.str.17,@object               // @.str.17
.L.str.17:
	.asciz	", grandchild %d, end %d\n"
	.size	.L.str.17, 25

	.type	.L.str.18,@object               // @.str.18
.L.str.18:
	.asciz	"first"
	.size	.L.str.18, 6

	.type	.L.str.19,@object               // @.str.19
.L.str.19:
	.asciz	"joined %d\n"
	.size	.L.str.19, 11

	.type	_ZL3own,@object                 // @_ZL3own
	.section	.tbss,"awT",@nobits
	.p2align	2, 0x0
_ZL3own:
	.word	0                               // 0x0
	.size	_ZL3own, 4

	.type	.L.str.20,@object               // @.str.20
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.20:
	.asciz	"thread %d %d"
	.size	.L.str.20, 13

	.type	.Lstr,@object                   // @str
.Lstr:
	.asciz	", in the child"
	.size	.Lstr, 15

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym _ZL6splitsi
	.addrsig_sym _ZL6withini
	.addrsig_sym _ZL5leapsi
	.addrsig_sym _ZL5outeri
	.addrsig_sym _ZL5inneri
	.addrsig_sym _ZL5worksPv
	.addrsig_sym _ZL5count
	.addrsig_sym _ZL4copy
	.addrsig_sym _ZL6status
	.addrsig_sym _ZZL5waitsvE4many
	.addrsig_sym _ZL7deepest
	.addrsig_sym _ZL5depth
	.addrsig_sym _ZL7outside
	.addrsig_sym _ZL7between
