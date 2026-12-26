# exit: 0
	.text
	.file	"spent.cpp"
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3, 0x0                          // -- Begin function main
.LCPI0_0:
	.xword	0x3fb999999999999a              // double 0.10000000000000001
.LCPI0_1:
	.xword	0x3fa999999999999a              // double 0.050000000000000003
.LCPI0_2:
	.xword	0x3fc3333333333334              // double 0.15000000000000002
.LCPI0_3:
	.xword	0x3fa1eb851eb851ed              // double 0.03500000000000001
.LCPI0_4:
	.xword	0x3faeb851eb851eb8              // double 0.059999999999999998
.LCPI0_5:
	.xword	0x3fb47ae147ae147b              // double 0.080000000000000002
	.text
	.globl	main
	.p2align	2
	.type	main,@function
main:                                   // @main
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #352
	.cfi_def_cfa_offset 352
	str	d12, [sp, #208]                 // 8-byte Folded Spill
	stp	d11, d10, [sp, #224]            // 16-byte Folded Spill
	stp	d9, d8, [sp, #240]              // 16-byte Folded Spill
	stp	x29, x30, [sp, #256]            // 16-byte Folded Spill
	stp	x28, x27, [sp, #272]            // 16-byte Folded Spill
	stp	x26, x25, [sp, #288]            // 16-byte Folded Spill
	stp	x24, x23, [sp, #304]            // 16-byte Folded Spill
	stp	x22, x21, [sp, #320]            // 16-byte Folded Spill
	stp	x20, x19, [sp, #336]            // 16-byte Folded Spill
	add	x29, sp, #256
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
	.cfi_offset b12, -144
	.cfi_remember_state
	adrp	x8, stdout
	mov	x1, xzr
	mov	w2, #2                          // =0x2
	ldr	x0, [x8, :lo12:stdout]
	mov	x3, xzr
	sub	x27, x29, #96
	bl	setvbuf
	add	x1, sp, #16
	mov	w0, #1                          // =0x1
	bl	clock_gettime
	ldp	d1, d0, [sp, #16]
	mov	x8, #225833675390976            // =0xcd6500000000
	movk	x8, #16845, lsl #48
	add	x1, sp, #16
	mov	w0, #2                          // =0x2
	fmov	d9, x8
	scvtf	d0, d0
	scvtf	d1, d1
	fdiv	d0, d0, d9
	fadd	d8, d0, d1
	bl	clock_gettime
	ldp	d1, d0, [sp, #16]
	scvtf	d0, d0
	scvtf	d1, d1
	fdiv	d0, d0, d9
	fadd	d10, d0, d1
	bl	clock
	mov	x19, x0
	mov	w0, #18928                      // =0x49f0
	movk	w0, #2, lsl #16
	bl	usleep
	add	x1, sp, #16
	mov	w0, #1                          // =0x1
	bl	clock_gettime
	ldp	d1, d0, [sp, #16]
	mov	x8, #3689348814741910323        // =0x3333333333333333
	movk	x8, #16323, lsl #48
	add	x1, sp, #16
	mov	w0, #2                          // =0x2
	scvtf	d0, d0
	scvtf	d1, d1
	fdiv	d0, d0, d9
	fadd	d0, d0, d1
	fmov	d1, x8
	fsub	d0, d0, d8
	fcmp	d0, d1
	cset	w20, ge
	bl	clock_gettime
	ldp	d1, d0, [sp, #16]
	adrp	x8, .LCPI0_0
	scvtf	d0, d0
	scvtf	d1, d1
	fdiv	d0, d0, d9
	fadd	d0, d0, d1
	ldr	d1, [x8, :lo12:.LCPI0_0]
	fsub	d0, d0, d10
	fcmp	d0, d1
	cset	w21, mi
	bl	clock
	mov	w8, #34464                      // =0x86a0
	sub	x9, x0, x19
	adrp	x0, .L.str
	add	x0, x0, :lo12:.L.str
	movk	w8, #1, lsl #16
	mov	w1, w20
	cmp	x9, x8
	mov	w2, w21
	cset	w3, lt
	bl	printf
	adrp	x8, .LCPI0_1
	ldr	d8, [x8, :lo12:.LCPI0_1]
	fmov	d0, d8
	bl	_ZL4spind
	add	x1, sp, #16
	mov	w0, #2                          // =0x2
	bl	clock_gettime
	ldp	d1, d0, [sp, #16]
	adrp	x8, .LCPI0_2
	ldr	d11, [x8, :lo12:.LCPI0_2]
	adrp	x8, .LCPI0_3
	adrp	x9, .L.str.24
	add	x9, x9, :lo12:.L.str.24
	ldr	d12, [x8, :lo12:.LCPI0_3]
	adrp	x8, .L.str.25
	add	x8, x8, :lo12:.L.str.25
	scvtf	d0, d0
	scvtf	d1, d1
	adrp	x0, .L.str.1
	add	x0, x0, :lo12:.L.str.1
	fdiv	d0, d0, d9
	fadd	d0, d0, d1
	fsub	d0, d0, d10
	fcmp	d0, d11
	fccmp	d0, d12, #4, mi
	csel	x1, x9, x8, gt
	bl	printf
	add	x1, sp, #16
	mov	w0, #3                          // =0x3
	bl	clock_gettime
	ldp	d1, d0, [sp, #16]
	adrp	x0, .L.str.2
	add	x0, x0, :lo12:.L.str.2
	scvtf	d0, d0
	scvtf	d1, d1
	fdiv	d0, d0, d9
	fadd	d0, d0, d1
	fsub	d0, d0, d10
	fcmp	d0, d8
	cset	w1, ge
	bl	printf
	adrp	x19, _ZL4ringi
	add	x19, x19, :lo12:_ZL4ringi
	mov	w0, #26                         // =0x1a
	mov	x1, x19
	bl	signal
	adrp	x20, .L__const.main.once
	add	x20, x20, :lo12:.L__const.main.once
	mov	w0, #1                          // =0x1
	mov	x1, x20
	mov	x2, xzr
	bl	setitimer
	adrp	x21, .L.str.3
	add	x21, x21, :lo12:.L.str.3
	mov	w1, w0
	mov	x0, x21
	bl	printf
	add	x1, sp, #16
	mov	w0, #1                          // =0x1
	bl	getitimer
	ldr	x8, [sp, #40]
	adrp	x22, .L.str.4
	add	x22, x22, :lo12:.L.str.4
	mov	x0, x22
	sub	x8, x8, #1
	lsr	x8, x8, #6
	cmp	x8, #625
	cset	w1, lo
	bl	printf
	mov	w0, #60000                      // =0xea60
	bl	usleep
	adrp	x28, _ZL4rung+104
	add	x28, x28, :lo12:_ZL4rung+104
	adrp	x23, .L.str.5
	add	x23, x23, :lo12:.L.str.5
	ldr	w1, [x28]
	mov	x0, x23
	bl	printf
	adrp	x8, .LCPI0_4
	ldr	d9, [x8, :lo12:.LCPI0_4]
	fmov	d0, d9
	bl	_ZL4spind
	add	x1, sp, #16
	mov	w0, #1                          // =0x1
	bl	getitimer
	ldr	w1, [x28]
	ldr	w2, [sp, #40]
	adrp	x24, .L.str.6
	add	x24, x24, :lo12:.L.str.6
	mov	x0, x24
	bl	printf
	movi	v0.2d, #0000000000000000
	adrp	x25, .L__const.main.often
	add	x25, x25, :lo12:.L__const.main.often
	mov	w0, #1                          // =0x1
	mov	x1, x25
	mov	x2, xzr
	stp	q0, q0, [x27]
	bl	setitimer
	adrp	x8, .LCPI0_5
	ldr	d10, [x8, :lo12:.LCPI0_5]
	fmov	d0, d10
	bl	_ZL4spind
	sub	x1, x29, #96
	add	x2, sp, #16
	mov	w0, #1                          // =0x1
	bl	setitimer
	ldr	w8, [x28]
	ldr	w2, [sp, #24]
	adrp	x26, .L.str.7
	add	x26, x26, :lo12:.L.str.7
	cmp	w8, #3
	mov	x0, x26
	cset	w1, gt
	bl	printf
	mov	w0, #27                         // =0x1b
	mov	x1, x19
	bl	signal
	mov	w0, #2                          // =0x2
	mov	x1, x20
	mov	x2, xzr
	bl	setitimer
	mov	w1, w0
	mov	x0, x21
	bl	printf
	add	x1, sp, #16
	mov	w0, #2                          // =0x2
	bl	getitimer
	ldr	x8, [sp, #40]
	mov	x0, x22
	sub	x8, x8, #1
	lsr	x8, x8, #6
	cmp	x8, #625
	cset	w1, lo
	bl	printf
	mov	w0, #60000                      // =0xea60
	bl	usleep
	ldr	w1, [x28, #4]
	mov	x0, x23
	bl	printf
	fmov	d0, d9
	bl	_ZL4spind
	add	x1, sp, #16
	mov	w0, #2                          // =0x2
	bl	getitimer
	ldr	w1, [x28, #4]
	ldr	w2, [sp, #40]
	mov	x0, x24
	bl	printf
	movi	v0.2d, #0000000000000000
	mov	w0, #2                          // =0x2
	mov	x1, x25
	mov	x2, xzr
	stp	q0, q0, [x27]
	bl	setitimer
	fmov	d0, d10
	bl	_ZL4spind
	sub	x1, x29, #96
	add	x2, sp, #16
	mov	w0, #2                          // =0x2
	bl	setitimer
	ldr	w8, [x28, #4]
	ldr	w2, [sp, #24]
	mov	x0, x26
	cmp	w8, #3
	cset	w1, gt
	bl	printf
	mov	w0, #3                          // =0x3
	mov	x1, xzr
	mov	x2, xzr
	bl	setitimer
	mov	w1, w0
	adrp	x0, .L.str.8
	add	x0, x0, :lo12:.L.str.8
	bl	printf
	bl	__errno_location
	ldr	w8, [x0]
	mov	x19, x0
	adrp	x0, .L.str.9
	add	x0, x0, :lo12:.L.str.9
	cmp	w8, #22
	cset	w1, eq
	bl	printf
	bl	fork
	cbz	w0, .LBB0_4
// %bb.1:
	add	x1, sp, #16
	mov	w0, #-1                         // =0xffffffff
	bl	getrusage
	ldp	d1, d0, [sp, #16]
	mov	x8, #145685290680320            // =0x848000000000
	movk	x8, #16686, lsl #48
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	fmov	d8, x8
	mov	x8, #4636737291354636288        // =0x4059000000000000
	scvtf	d0, d0
	scvtf	d1, d1
	fdiv	d0, d0, d8
	fadd	d0, d0, d1
	fmov	d1, x8
	fmul	d0, d0, d1
	fcvtzs	w1, d0
	bl	printf
	mov	x0, xzr
	bl	wait
	add	x1, sp, #16
	mov	w0, #-1                         // =0xffffffff
	bl	getrusage
	ldp	d2, d0, [sp, #16]
	adrp	x8, .L.str.25
	add	x8, x8, :lo12:.L.str.25
	ldp	d3, d1, [sp, #32]
	adrp	x9, .L.str.24
	add	x9, x9, :lo12:.L.str.24
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	scvtf	d0, d0
	scvtf	d2, d2
	scvtf	d1, d1
	scvtf	d3, d3
	fdiv	d0, d0, d8
	fdiv	d1, d1, d8
	fadd	d0, d0, d2
	fadd	d1, d1, d3
	fadd	d0, d0, d1
	fcmp	d0, d11
	fccmp	d0, d12, #4, mi
	csel	x1, x9, x8, gt
	bl	printf
	add	x1, sp, #16
	mov	w0, wzr
	bl	getrusage
	ldp	d2, d0, [sp, #16]
	adrp	x0, .L.str.13
	add	x0, x0, :lo12:.L.str.13
	ldp	d3, d1, [sp, #32]
	scvtf	d0, d0
	scvtf	d2, d2
	scvtf	d1, d1
	scvtf	d3, d3
	fdiv	d0, d0, d8
	fdiv	d1, d1, d8
	fadd	d0, d0, d2
	fadd	d1, d1, d3
	fadd	d0, d0, d1
	fmov	d1, #0.25000000
	fcmp	d0, d1
	cset	w1, gt
	bl	printf
	sub	x0, x29, #96
	bl	times
	ldp	x8, x9, [x27]
	cmp	x0, #0
	ldp	x10, x11, [x27, #16]
	cset	w1, gt
	adrp	x0, .L.str.14
	add	x0, x0, :lo12:.L.str.14
	add	x8, x9, x8
	cmp	x8, #24
	add	x8, x11, x10
	cset	w2, gt
	cmp	x8, #3
	cset	w3, gt
	bl	printf
	add	x1, sp, #16
	mov	w0, #7                          // =0x7
	bl	getrusage
	ldr	w8, [x19]
	mov	w1, w0
	adrp	x0, .L.str.15
	add	x0, x0, :lo12:.L.str.15
	cmp	w8, #22
	cset	w2, eq
	bl	printf
	mov	w0, #27                         // =0x1b
	mov	x1, xzr
	bl	signal
	bl	fork
	cbnz	w0, .LBB0_3
// %bb.2:
	adrp	x1, .L__const.main.once.16
	add	x1, x1, :lo12:.L__const.main.once.16
	mov	w0, #2                          // =0x2
	mov	x2, xzr
	bl	setitimer
	adrp	x0, .L.str.17
	add	x0, x0, :lo12:.L.str.17
	adrp	x1, .L.str.18
	add	x1, x1, :lo12:.L.str.18
	adrp	x2, .L.str.19
	add	x2, x2, :lo12:.L.str.19
	adrp	x3, .L.str.20
	add	x3, x3, :lo12:.L.str.20
	mov	x4, xzr
	bl	execl
.LBB0_3:
	add	x0, sp, #12
	bl	wait
	ldr	w8, [sp, #12]
	adrp	x9, .L.str.23
	add	x9, x9, :lo12:.L.str.23
	adrp	x0, .L.str.21
	add	x0, x0, :lo12:.L.str.21
	and	w8, w8, #0x7f
	cmp	w8, #27
	adrp	x8, .L.str.22
	add	x8, x8, :lo12:.L.str.22
	csel	x1, x8, x9, eq
	bl	printf
	mov	w0, wzr
	.cfi_def_cfa wsp, 352
	ldp	x20, x19, [sp, #336]            // 16-byte Folded Reload
	ldr	d12, [sp, #208]                 // 8-byte Folded Reload
	ldp	x22, x21, [sp, #320]            // 16-byte Folded Reload
	ldp	x24, x23, [sp, #304]            // 16-byte Folded Reload
	ldp	x26, x25, [sp, #288]            // 16-byte Folded Reload
	ldp	x28, x27, [sp, #272]            // 16-byte Folded Reload
	ldp	x29, x30, [sp, #256]            // 16-byte Folded Reload
	ldp	d9, d8, [sp, #240]              // 16-byte Folded Reload
	ldp	d11, d10, [sp, #224]            // 16-byte Folded Reload
	add	sp, sp, #352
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
	.cfi_restore b12
	ret
.LBB0_4:
	.cfi_restore_state
	mov	w0, #2                          // =0x2
	bl	_ZL2ati
	fcmp	d0, d8
	adrp	x0, .L.str.10
	add	x0, x0, :lo12:.L.str.10
	cset	w1, mi
	bl	printf
	fmov	d0, d8
	bl	_ZL4spind
	mov	w0, wzr
	bl	_exit
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZL2ati
	.type	_ZL2ati,@function
_ZL2ati:                                // @_ZL2ati
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #32
	.cfi_def_cfa_offset 32
	stp	x29, x30, [sp, #16]             // 16-byte Folded Spill
	add	x29, sp, #16
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	mov	x1, sp
	bl	clock_gettime
	ldr	d0, [sp, #8]
	mov	x8, #225833675390976            // =0xcd6500000000
	movk	x8, #16845, lsl #48
	scvtf	d0, d0
	fmov	d1, x8
	fdiv	d0, d0, d1
	ldr	d1, [sp]
	scvtf	d1, d1
	fadd	d0, d0, d1
	.cfi_def_cfa wsp, 32
	ldp	x29, x30, [sp, #16]             // 16-byte Folded Reload
	add	sp, sp, #32
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end1:
	.size	_ZL2ati, .Lfunc_end1-_ZL2ati
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZL4spind
	.type	_ZL4spind,@function
_ZL4spind:                              // @_ZL4spind
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #64
	.cfi_def_cfa_offset 64
	str	d10, [sp, #16]                  // 8-byte Folded Spill
	stp	d9, d8, [sp, #24]               // 16-byte Folded Spill
	stp	x29, x30, [sp, #40]             // 16-byte Folded Spill
	str	x19, [sp, #56]                  // 8-byte Folded Spill
	add	x29, sp, #40
	.cfi_def_cfa w29, 24
	.cfi_offset w19, -8
	.cfi_offset w30, -16
	.cfi_offset w29, -24
	.cfi_offset b8, -32
	.cfi_offset b9, -40
	.cfi_offset b10, -48
	mov	x1, sp
	mov	w0, #2                          // =0x2
	fmov	d8, d0
	bl	clock_gettime
	ldp	d1, d0, [sp]
	mov	x8, #225833675390976            // =0xcd6500000000
	movk	x8, #16845, lsl #48
	mov	x1, sp
	mov	w0, #2                          // =0x2
	fmov	d10, x8
	scvtf	d0, d0
	scvtf	d1, d1
	fdiv	d0, d0, d10
	fadd	d9, d0, d1
	bl	clock_gettime
	ldp	d1, d0, [sp]
	scvtf	d0, d0
	scvtf	d1, d1
	fdiv	d0, d0, d10
	fadd	d0, d0, d1
	fsub	d0, d0, d9
	fcmp	d0, d8
	b.pl	.LBB2_4
// %bb.1:
	mov	x9, #225833675390976            // =0xcd6500000000
	mov	w8, wzr
	adrp	x19, _ZL4work
	movk	x9, #16845, lsl #48
	fmov	d10, x9
.LBB2_2:                                // =>This Inner Loop Header: Depth=1
	ldr	w9, [x19, :lo12:_ZL4work]
	add	w9, w9, w8
	add	w8, w8, #1
	cmp	w8, #500
	str	w9, [x19, :lo12:_ZL4work]
	b.ne	.LBB2_2
// %bb.3:                               //   in Loop: Header=BB2_2 Depth=1
	mov	x1, sp
	mov	w0, #2                          // =0x2
	bl	clock_gettime
	ldp	d1, d0, [sp]
	mov	w8, wzr
	scvtf	d0, d0
	scvtf	d1, d1
	fdiv	d0, d0, d10
	fadd	d0, d0, d1
	fsub	d0, d0, d9
	fcmp	d0, d8
	b.mi	.LBB2_2
.LBB2_4:
	.cfi_def_cfa wsp, 64
	ldp	x29, x30, [sp, #40]             // 16-byte Folded Reload
	ldr	x19, [sp, #56]                  // 8-byte Folded Reload
	ldp	d9, d8, [sp, #24]               // 16-byte Folded Reload
	ldr	d10, [sp, #16]                  // 8-byte Folded Reload
	add	sp, sp, #64
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	.cfi_restore b8
	.cfi_restore b9
	.cfi_restore b10
	ret
.Lfunc_end2:
	.size	_ZL4spind, .Lfunc_end2-_ZL4spind
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZL4ringi
	.type	_ZL4ringi,@function
_ZL4ringi:                              // @_ZL4ringi
	.cfi_startproc
// %bb.0:
                                        // kill: def $w0 killed $w0 def $x0
	sbfiz	x8, x0, #2, #32
	adrp	x9, _ZL4rung
	add	x9, x9, :lo12:_ZL4rung
	ldr	w10, [x9, x8]
	add	w10, w10, #1
	str	w10, [x9, x8]
	ret
.Lfunc_end3:
	.size	_ZL4ringi, .Lfunc_end3-_ZL4ringi
	.cfi_endproc
                                        // -- End function
	.type	.L.str,@object                  // @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"asleep: %d, used %d, clock %d\n"
	.size	.L.str, 31

	.type	.L.str.1,@object                // @.str.1
.L.str.1:
	.asciz	"busy: %s\n"
	.size	.L.str.1, 10

	.type	.L.str.2,@object                // @.str.2
.L.str.2:
	.asciz	"thread: %d\n"
	.size	.L.str.2, 12

	.type	.L__const.main.once,@object     // @__const.main.once
	.section	.rodata.cst32,"aM",@progbits,32
	.p2align	3, 0x0
.L__const.main.once:
	.zero	16
	.xword	0                               // 0x0
	.xword	30000                           // 0x7530
	.size	.L__const.main.once, 32

	.type	.L.str.3,@object                // @.str.3
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.3:
	.asciz	"set: %d\n"
	.size	.L.str.3, 9

	.type	.L.str.4,@object                // @.str.4
.L.str.4:
	.asciz	"left: %d\n"
	.size	.L.str.4, 10

	.type	.L.str.5,@object                // @.str.5
.L.str.5:
	.asciz	"asleep: %d\n"
	.size	.L.str.5, 12

	.type	_ZL4rung,@object                // @_ZL4rung
	.local	_ZL4rung
	.comm	_ZL4rung,128,4
	.type	.L.str.6,@object                // @.str.6
.L.str.6:
	.asciz	"awake: %d, left %d\n"
	.size	.L.str.6, 20

	.type	.L__const.main.often,@object    // @__const.main.often
	.section	.rodata.cst32,"aM",@progbits,32
	.p2align	3, 0x0
.L__const.main.often:
	.xword	0                               // 0x0
	.xword	10000                           // 0x2710
	.xword	0                               // 0x0
	.xword	10000                           // 0x2710
	.size	.L__const.main.often, 32

	.type	.L.str.7,@object                // @.str.7
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.7:
	.asciz	"often: %d, every %d\n"
	.size	.L.str.7, 21

	.type	.L.str.8,@object                // @.str.8
.L.str.8:
	.asciz	"fourth: %d"
	.size	.L.str.8, 11

	.type	.L.str.9,@object                // @.str.9
.L.str.9:
	.asciz	" %d\n"
	.size	.L.str.9, 5

	.type	.L.str.10,@object               // @.str.10
.L.str.10:
	.asciz	"child starts at %d\n"
	.size	.L.str.10, 20

	.type	.L.str.11,@object               // @.str.11
.L.str.11:
	.asciz	"before wait: %d\n"
	.size	.L.str.11, 17

	.type	.L.str.12,@object               // @.str.12
.L.str.12:
	.asciz	"after: %s\n"
	.size	.L.str.12, 11

	.type	.L.str.13,@object               // @.str.13
.L.str.13:
	.asciz	"own: %d\n"
	.size	.L.str.13, 9

	.type	.L.str.14,@object               // @.str.14
.L.str.14:
	.asciz	"times: %d %d %d\n"
	.size	.L.str.14, 17

	.type	.L.str.15,@object               // @.str.15
.L.str.15:
	.asciz	"bad: %d %d\n"
	.size	.L.str.15, 12

	.type	.L__const.main.once.16,@object  // @__const.main.once.16
	.section	.rodata.cst32,"aM",@progbits,32
	.p2align	3, 0x0
.L__const.main.once.16:
	.zero	16
	.xword	0                               // 0x0
	.xword	20000                           // 0x4e20
	.size	.L__const.main.once.16, 32

	.type	.L.str.17,@object               // @.str.17
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.17:
	.asciz	"/bin/sh"
	.size	.L.str.17, 8

	.type	.L.str.18,@object               // @.str.18
.L.str.18:
	.asciz	"sh"
	.size	.L.str.18, 3

	.type	.L.str.19,@object               // @.str.19
.L.str.19:
	.asciz	"-c"
	.size	.L.str.19, 3

	.type	.L.str.20,@object               // @.str.20
.L.str.20:
	.asciz	"while :; do :; done"
	.size	.L.str.20, 20

	.type	.L.str.21,@object               // @.str.21
.L.str.21:
	.asciz	"ended by %s\n"
	.size	.L.str.21, 13

	.type	.L.str.22,@object               // @.str.22
.L.str.22:
	.asciz	"SIGPROF"
	.size	.L.str.22, 8

	.type	.L.str.23,@object               // @.str.23
.L.str.23:
	.asciz	"something else"
	.size	.L.str.23, 15

	.type	_ZL4work,@object                // @_ZL4work
	.local	_ZL4work
	.comm	_ZL4work,4,4
	.type	.L.str.24,@object               // @.str.24
.L.str.24:
	.asciz	"right"
	.size	.L.str.24, 6

	.type	.L.str.25,@object               // @.str.25
.L.str.25:
	.asciz	"wrong"
	.size	.L.str.25, 6

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym _ZL4ringi
	.addrsig_sym _ZL4rung
	.addrsig_sym _ZL4work
