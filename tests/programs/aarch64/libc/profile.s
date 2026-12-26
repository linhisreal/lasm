	.text
	.file	"profile.cpp"
	.globl	_Z3mixdid                       // -- Begin function _Z3mixdid
	.p2align	2
	.type	_Z3mixdid,@function
_Z3mixdid:                              // @_Z3mixdid
	.cfi_startproc
// %bb.0:
	stp	d9, d8, [sp, #-48]!             // 16-byte Folded Spill
	.cfi_def_cfa_offset 48
	stp	x29, x30, [sp, #16]             // 16-byte Folded Spill
	str	x19, [sp, #32]                  // 8-byte Folded Spill
	add	x29, sp, #16
	.cfi_def_cfa w29, 32
	.cfi_offset w19, -16
	.cfi_offset w30, -24
	.cfi_offset w29, -32
	.cfi_offset b8, -40
	.cfi_offset b9, -48
	fmov	d8, d1
	mov	w19, w0
	fmov	d9, d0
	bl	_mcount
	scvtf	d0, w19
	adrp	x8, _ZL4work
	ldr	w9, [x8, :lo12:_ZL4work]
	add	w9, w9, #1
	fmul	d0, d0, d9
	fadd	d0, d0, d8
	str	w9, [x8, :lo12:_ZL4work]
	.cfi_def_cfa wsp, 48
	ldp	x29, x30, [sp, #16]             // 16-byte Folded Reload
	ldr	x19, [sp, #32]                  // 8-byte Folded Reload
	ldp	d9, d8, [sp], #48               // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	.cfi_restore b8
	.cfi_restore b9
	ret
.Lfunc_end0:
	.size	_Z3mixdid, .Lfunc_end0-_Z3mixdid
	.cfi_endproc
                                        // -- End function
	.globl	_Z5inneri                       // -- Begin function _Z5inneri
	.p2align	2
	.type	_Z5inneri,@function
_Z5inneri:                              // @_Z5inneri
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
	bl	_mcount
	cmp	w19, #1
	b.lt	.LBB1_3
// %bb.1:
	mov	w8, wzr
	adrp	x9, _ZL4work
.LBB1_2:                                // =>This Inner Loop Header: Depth=1
	ldr	w10, [x9, :lo12:_ZL4work]
	add	w10, w8, w10
	add	w8, w8, #1
	cmp	w19, w8
	str	w10, [x9, :lo12:_ZL4work]
	b.ne	.LBB1_2
.LBB1_3:
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end1:
	.size	_Z5inneri, .Lfunc_end1-_Z5inneri
	.cfi_endproc
                                        // -- End function
	.globl	_Z5outeri                       // -- Begin function _Z5outeri
	.p2align	2
	.type	_Z5outeri,@function
_Z5outeri:                              // @_Z5outeri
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
	bl	_mcount
	mov	w0, w19
	bl	_Z5inneri
	mov	w0, w19
	bl	_Z5inneri
	mov	w0, w19
	bl	_Z5inneri
	adrp	x8, _ZL4work
	ldr	w9, [x8, :lo12:_ZL4work]
	add	w9, w9, #1
	str	w9, [x8, :lo12:_ZL4work]
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end2:
	.size	_Z5outeri, .Lfunc_end2-_Z5outeri
	.cfi_endproc
                                        // -- End function
	.globl	_Z4manyPKcz                     // -- Begin function _Z4manyPKcz
	.p2align	2
	.type	_Z4manyPKcz,@function
_Z4manyPKcz:                            // @_Z4manyPKcz
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #256
	.cfi_def_cfa_offset 256
	stp	x29, x30, [sp, #224]            // 16-byte Folded Spill
	str	x19, [sp, #240]                 // 8-byte Folded Spill
	add	x29, sp, #224
	.cfi_def_cfa w29, 32
	.cfi_offset w19, -16
	.cfi_offset w30, -24
	.cfi_offset w29, -32
	mov	x19, x0
	stp	x1, x2, [x29, #-88]
	stp	x3, x4, [x29, #-72]
	stp	x5, x6, [x29, #-56]
	stur	x7, [x29, #-40]
	stp	q0, q1, [sp]
	stp	q2, q3, [sp, #32]
	stp	q4, q5, [sp, #64]
	stp	q6, q7, [sp, #96]
	bl	_mcount
	mov	x9, #-56                        // =0xffffffffffffffc8
	mov	x8, sp
	fmov	d0, #10.00000000
	movk	x9, #65408, lsl #32
	add	x8, x8, #128
	sub	x10, x29, #88
	stp	x8, x9, [x29, #-16]
	mov	w0, wzr
	add	x9, x10, #56
	ldur	w11, [x29, #-4]
	add	x10, x29, #32
	mov	w12, #-56                       // =0xffffffc8
	stp	x10, x9, [x29, #-32]
	b	.LBB3_4
.LBB3_1:                                //   in Loop: Header=BB3_4 Depth=1
	add	x12, x9, w12, sxtw
	mov	x13, x10
	mov	x10, x12
.LBB3_2:                                //   in Loop: Header=BB3_4 Depth=1
	ldr	w10, [x10]
	mov	w12, w14
.LBB3_3:                                //   in Loop: Header=BB3_4 Depth=1
	add	w0, w10, w0
	add	x19, x19, #1
	mov	x10, x13
.LBB3_4:                                // =>This Inner Loop Header: Depth=1
	ldrb	w13, [x19]
	cmp	w13, #100
	b.eq	.LBB3_8
// %bb.5:                               //   in Loop: Header=BB3_4 Depth=1
	cbz	w13, .LBB3_16
// %bb.6:                               //   in Loop: Header=BB3_4 Depth=1
	tbnz	w11, #31, .LBB3_12
// %bb.7:                               //   in Loop: Header=BB3_4 Depth=1
	mov	w14, w11
	b	.LBB3_14
.LBB3_8:                                //   in Loop: Header=BB3_4 Depth=1
	tbnz	w12, #31, .LBB3_10
// %bb.9:                               //   in Loop: Header=BB3_4 Depth=1
	mov	w14, w12
	b	.LBB3_11
.LBB3_10:                               //   in Loop: Header=BB3_4 Depth=1
	add	w14, w12, #8
	cmn	w12, #8
	stur	w14, [x29, #-8]
	b.ls	.LBB3_1
.LBB3_11:                               //   in Loop: Header=BB3_4 Depth=1
	add	x13, x10, #8
	stur	x13, [x29, #-32]
	b	.LBB3_2
.LBB3_12:                               //   in Loop: Header=BB3_4 Depth=1
	add	w14, w11, #16
	cmn	w11, #16
	stur	w14, [x29, #-4]
	b.hi	.LBB3_14
// %bb.13:                              //   in Loop: Header=BB3_4 Depth=1
	add	x11, x8, w11, sxtw
	mov	x13, x10
	mov	x10, x11
	b	.LBB3_15
.LBB3_14:                               //   in Loop: Header=BB3_4 Depth=1
	add	x13, x10, #8
	stur	x13, [x29, #-32]
.LBB3_15:                               //   in Loop: Header=BB3_4 Depth=1
	ldr	d1, [x10]
	mov	w11, w14
	fmul	d1, d1, d0
	fcvtzs	w10, d1
	b	.LBB3_3
.LBB3_16:
	.cfi_def_cfa wsp, 256
	ldp	x29, x30, [sp, #224]            // 16-byte Folded Reload
	ldr	x19, [sp, #240]                 // 8-byte Folded Reload
	add	sp, sp, #256
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end3:
	.size	_Z4manyPKcz, .Lfunc_end3-_Z4manyPKcz
	.cfi_endproc
                                        // -- End function
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3, 0x0                          // -- Begin function main
.LCPI4_0:
	.xword	0x3fc999999999999a              // double 0.20000000000000001
.LCPI4_1:
	.xword	0x3fd999999999999a              // double 0.40000000000000002
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI4_2:
	.byte	12                              // 0xc
	.byte	255                             // 0xff
	.byte	255                             // 0xff
	.byte	255                             // 0xff
	.byte	13                              // 0xd
	.byte	255                             // 0xff
	.byte	255                             // 0xff
	.byte	255                             // 0xff
	.byte	14                              // 0xe
	.byte	255                             // 0xff
	.byte	255                             // 0xff
	.byte	255                             // 0xff
	.byte	15                              // 0xf
	.byte	255                             // 0xff
	.byte	255                             // 0xff
	.byte	255                             // 0xff
.LCPI4_3:
	.byte	8                               // 0x8
	.byte	255                             // 0xff
	.byte	255                             // 0xff
	.byte	255                             // 0xff
	.byte	9                               // 0x9
	.byte	255                             // 0xff
	.byte	255                             // 0xff
	.byte	255                             // 0xff
	.byte	10                              // 0xa
	.byte	255                             // 0xff
	.byte	255                             // 0xff
	.byte	255                             // 0xff
	.byte	11                              // 0xb
	.byte	255                             // 0xff
	.byte	255                             // 0xff
	.byte	255                             // 0xff
.LCPI4_4:
	.byte	4                               // 0x4
	.byte	255                             // 0xff
	.byte	255                             // 0xff
	.byte	255                             // 0xff
	.byte	5                               // 0x5
	.byte	255                             // 0xff
	.byte	255                             // 0xff
	.byte	255                             // 0xff
	.byte	6                               // 0x6
	.byte	255                             // 0xff
	.byte	255                             // 0xff
	.byte	255                             // 0xff
	.byte	7                               // 0x7
	.byte	255                             // 0xff
	.byte	255                             // 0xff
	.byte	255                             // 0xff
.LCPI4_5:
	.byte	0                               // 0x0
	.byte	255                             // 0xff
	.byte	255                             // 0xff
	.byte	255                             // 0xff
	.byte	1                               // 0x1
	.byte	255                             // 0xff
	.byte	255                             // 0xff
	.byte	255                             // 0xff
	.byte	2                               // 0x2
	.byte	255                             // 0xff
	.byte	255                             // 0xff
	.byte	255                             // 0xff
	.byte	3                               // 0x3
	.byte	255                             // 0xff
	.byte	255                             // 0xff
	.byte	255                             // 0xff
	.text
	.globl	main
	.p2align	2
	.type	main,@function
main:                                   // @main
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #288
	.cfi_def_cfa_offset 288
	str	d12, [sp, #144]                 // 8-byte Folded Spill
	stp	d11, d10, [sp, #160]            // 16-byte Folded Spill
	stp	d9, d8, [sp, #176]              // 16-byte Folded Spill
	stp	x29, x30, [sp, #192]            // 16-byte Folded Spill
	stp	x28, x27, [sp, #208]            // 16-byte Folded Spill
	stp	x26, x25, [sp, #224]            // 16-byte Folded Spill
	stp	x24, x23, [sp, #240]            // 16-byte Folded Spill
	stp	x22, x21, [sp, #256]            // 16-byte Folded Spill
	stp	x20, x19, [sp, #272]            // 16-byte Folded Spill
	add	x29, sp, #192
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
	bl	_mcount
	fmov	d0, #1.50000000
	fmov	d1, #0.25000000
	mov	w0, #2                          // =0x2
	bl	_Z3mixdid
	adrp	x20, _ZL4work
	mov	x10, #3689348814741910323       // =0x3333333333333333
	adrp	x9, .L.str.1
	add	x9, x9, :lo12:.L.str.1
	ldr	w8, [x20, :lo12:_ZL4work]
	movk	x10, #16355, lsl #48
	fmov	d2, x10
	fmov	d8, d0
	mov	w1, #1                          // =0x1
	cmp	w8, #0
	adrp	x8, .L.str.2
	add	x8, x8, :lo12:.L.str.2
	csel	x0, x8, x9, eq
	adrp	x8, .LCPI4_0
	adrp	x9, .LCPI4_1
	ldr	d0, [x8, :lo12:.LCPI4_0]
	ldr	d1, [x9, :lo12:.LCPI4_1]
	mov	w2, #3                          // =0x3
	mov	w3, #5                          // =0x5
	bl	_Z4manyPKcz
	fmov	d0, d8
	mov	w1, w0
	adrp	x0, .L.str
	add	x0, x0, :lo12:.L.str
	bl	printf
	movi	d8, #0000000000000000
	movi	d9, #0000000000000000
	mov	w19, #1000                      // =0x3e8
	fmov	d10, #1.00000000
.LBB4_1:                                // =>This Inner Loop Header: Depth=1
	fmov	d0, d9
	fmov	d1, #0.50000000
	mov	w0, #2                          // =0x2
	bl	_Z3mixdid
	fadd	d9, d9, d10
	fadd	d8, d8, d0
	subs	w19, w19, #1
	b.ne	.LBB4_1
// %bb.2:
	fmov	d0, d8
	adrp	x0, .L.str.3
	add	x0, x0, :lo12:.L.str.3
	bl	printf
	ldr	w8, [x20, :lo12:_ZL4work]
	mov	w0, #20000                      // =0x4e20
	mov	w19, #20000                     // =0x4e20
	bfxil	w0, w8, #0, #1
	bl	_Z5outeri
	ldr	w8, [x20, :lo12:_ZL4work]
	mov	w0, #20000                      // =0x4e20
	adrp	x23, _Z5outeri
	add	x23, x23, :lo12:_Z5outeri
	bfxil	w0, w8, #0, #1
	bl	_Z5outeri
	ldr	w8, [x20, :lo12:_ZL4work]
	mov	w0, #20000                      // =0x4e20
	bfxil	w0, w8, #0, #1
	bl	_Z5outeri
	ldr	w8, [x20, :lo12:_ZL4work]
	mov	w0, #20000                      // =0x4e20
	bfxil	w0, w8, #0, #1
	bl	_Z5outeri
	ldr	w8, [x20, :lo12:_ZL4work]
	mov	w0, #20000                      // =0x4e20
	bfxil	w0, w8, #0, #1
	bl	_Z5outeri
	ldr	w8, [x20, :lo12:_ZL4work]
	mov	w0, #20000                      // =0x4e20
	bfxil	w0, w8, #0, #1
	bl	_Z5outeri
	ldr	w8, [x20, :lo12:_ZL4work]
	mov	w0, #20000                      // =0x4e20
	bfxil	w0, w8, #0, #1
	bl	_Z5outeri
	ldr	w8, [x20, :lo12:_ZL4work]
	mov	w0, #20000                      // =0x4e20
	bfxil	w0, w8, #0, #1
	bl	_Z5outeri
	ldr	w8, [x20, :lo12:_ZL4work]
	mov	w0, #20000                      // =0x4e20
	bfxil	w0, w8, #0, #1
	bl	_Z5outeri
	ldr	w8, [x20, :lo12:_ZL4work]
	bfxil	w19, w8, #0, #1
	mov	w0, w19
	bl	_Z5outeri
	adrp	x0, .L.str.4
	add	x0, x0, :lo12:.L.str.4
	bl	chdir
	bl	_mcleanup
	adrp	x21, .L.str.5
	add	x21, x21, :lo12:.L.str.5
	mov	w1, wzr
	mov	x0, x21
	bl	open
	adrp	x19, _ZZ4mainE3all
	add	x19, x19, :lo12:_ZZ4mainE3all
	mov	w2, #131072                     // =0x20000
	mov	x1, x19
	mov	w22, w0
	bl	read
	mov	x20, x0
	mov	w0, w22
	bl	close
	mov	x0, x21
	bl	unlink
	ldrb	w2, [x19, #4]
	adrp	x0, .L.str.6
	add	x0, x0, :lo12:.L.str.6
	mov	x1, x19
	bl	printf
	mov	w27, wzr
	adrp	x21, _Z3mixdid
	add	x21, x21, :lo12:_Z3mixdid
	adrp	x22, _Z5inneri
	add	x22, x22, :lo12:_Z5inneri
	adrp	x24, _Z4manyPKcz
	add	x24, x24, :lo12:_Z4manyPKcz
	cmp	x20, #21
	adrp	x25, main
	add	x25, x25, :lo12:main
	stp	xzr, xzr, [x29, #-80]
	stur	wzr, [x29, #-64]
	stp	x21, x22, [sp, #72]
	stp	x23, x24, [sp, #88]
	str	x25, [sp, #104]
	b.lt	.LBB4_45
// %bb.3:
	ldr	x9, [sp, #72]
	adrp	x8, .LCPI4_4
	adrp	x10, .LCPI4_3
	ldr	q9, [x8, :lo12:.LCPI4_4]
	adrp	x8, .LCPI4_5
	ldr	q12, [x10, :lo12:.LCPI4_3]
	stur	x9, [x29, #-40]                 // 8-byte Folded Spill
	adrp	x9, .LCPI4_2
	ldr	q10, [x8, :lo12:.LCPI4_5]
	ldr	q11, [x9, :lo12:.LCPI4_2]
	mov	w27, wzr
	add	x20, x19, x20
	adrp	x26, _ZZ4mainE3all+20
	add	x26, x26, :lo12:_ZZ4mainE3all+20
	sub	x28, x29, #80
	stp	q12, q11, [sp]                  // 32-byte Folded Spill
	stp	q10, q9, [sp, #32]              // 32-byte Folded Spill
	b	.LBB4_8
.LBB4_4:                                //   in Loop: Header=BB4_8 Depth=1
	mov	w9, #4                          // =0x4
.LBB4_5:                                //   in Loop: Header=BB4_8 Depth=1
	add	x8, x26, #21
.LBB4_6:                                //   in Loop: Header=BB4_8 Depth=1
	lsl	x9, x9, #2
	ldr	w11, [x28, x9]
	add	w10, w11, w10
	str	w10, [x28, x9]
.LBB4_7:                                //   in Loop: Header=BB4_8 Depth=1
	cmp	x8, x20
	mov	x26, x8
	b.hs	.LBB4_45
.LBB4_8:                                // =>This Loop Header: Depth=1
                                        //     Child Loop BB4_34 Depth 2
                                        //     Child Loop BB4_38 Depth 2
                                        //     Child Loop BB4_42 Depth 2
	ldrb	w1, [x26]
	cmp	w1, #1
	b.eq	.LBB4_13
// %bb.9:                               //   in Loop: Header=BB4_8 Depth=1
	cbnz	w1, .LBB4_44
// %bb.10:                              //   in Loop: Header=BB4_8 Depth=1
	ldur	x8, [x26, #1]
	ldur	x9, [x26, #9]
	add	x3, x26, #25
	ldur	w10, [x26, #21]
	ldrb	w4, [x26, #40]
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	cmp	x8, x9
	ldur	w19, [x26, #17]
	cset	w1, lo
	cmp	w10, #99
	cset	w2, hi
	bl	printf
	add	x8, x26, #41
	cbz	w19, .LBB4_7
// %bb.11:                              //   in Loop: Header=BB4_8 Depth=1
	ldp	q10, q9, [sp, #32]              // 32-byte Folded Reload
	cmp	w19, #8
	ldp	q12, q11, [sp]                  // 32-byte Folded Reload
	b.hs	.LBB4_31
// %bb.12:                              //   in Loop: Header=BB4_8 Depth=1
	mov	w10, wzr
	b	.LBB4_41
.LBB4_13:                               //   in Loop: Header=BB4_8 Depth=1
	ldur	x8, [x26, #9]
	cmp	x8, x21
	b.hs	.LBB4_17
// %bb.14:                              //   in Loop: Header=BB4_8 Depth=1
	cmp	x8, x22
	b.hs	.LBB4_19
// %bb.15:                              //   in Loop: Header=BB4_8 Depth=1
	cmp	x8, x23
	b.hs	.LBB4_22
// %bb.16:                              //   in Loop: Header=BB4_8 Depth=1
	mov	w9, #-1                         // =0xffffffff
	b	.LBB4_23
.LBB4_17:                               //   in Loop: Header=BB4_8 Depth=1
	cmp	x8, x22
	mov	x9, xzr
	b.lo	.LBB4_20
// %bb.18:                              //   in Loop: Header=BB4_8 Depth=1
	ldur	x10, [x29, #-40]                // 8-byte Folded Reload
	cmp	x10, x22
	b.hs	.LBB4_20
.LBB4_19:                               //   in Loop: Header=BB4_8 Depth=1
	mov	w9, #1                          // =0x1
.LBB4_20:                               //   in Loop: Header=BB4_8 Depth=1
	cmp	x8, x23
	b.lo	.LBB4_23
// %bb.21:                              //   in Loop: Header=BB4_8 Depth=1
	add	x10, sp, #72
	ldr	x10, [x10, x9, lsl #3]
	cmp	x10, x23
	b.hs	.LBB4_23
.LBB4_22:                               //   in Loop: Header=BB4_8 Depth=1
	cmp	x8, x24
	mov	w9, #2                          // =0x2
	b.hs	.LBB4_25
	b	.LBB4_27
.LBB4_23:                               //   in Loop: Header=BB4_8 Depth=1
	cmp	x8, x24
	b.lo	.LBB4_27
// %bb.24:                              //   in Loop: Header=BB4_8 Depth=1
	tbnz	w9, #31, .LBB4_26
.LBB4_25:                               //   in Loop: Header=BB4_8 Depth=1
	add	x10, sp, #72
	ldr	x10, [x10, x9, lsl #3]
	cmp	x10, x24
	b.hs	.LBB4_27
.LBB4_26:                               //   in Loop: Header=BB4_8 Depth=1
	mov	w9, #3                          // =0x3
.LBB4_27:                               //   in Loop: Header=BB4_8 Depth=1
	ldur	w10, [x26, #17]
	cmp	x8, x25
	b.hs	.LBB4_29
// %bb.28:                              //   in Loop: Header=BB4_8 Depth=1
	add	x8, x26, #21
	tbz	w9, #31, .LBB4_6
	b	.LBB4_7
.LBB4_29:                               //   in Loop: Header=BB4_8 Depth=1
	tbnz	w9, #31, .LBB4_4
// %bb.30:                              //   in Loop: Header=BB4_8 Depth=1
	add	x8, sp, #72
	ldr	x8, [x8, x9, lsl #3]
	cmp	x8, x25
	b.lo	.LBB4_4
	b	.LBB4_5
.LBB4_31:                               //   in Loop: Header=BB4_8 Depth=1
	cmp	w19, #32
	b.hs	.LBB4_33
// %bb.32:                              //   in Loop: Header=BB4_8 Depth=1
	mov	x9, xzr
	b	.LBB4_37
.LBB4_33:                               //   in Loop: Header=BB4_8 Depth=1
	movi	v0.2d, #0000000000000000
	movi	v1.2d, #0000000000000000
	and	x9, x19, #0xffffffe0
	movi	v2.2d, #0000000000000000
	movi	v3.2d, #0000000000000000
	add	x10, x26, #73
	movi	v4.2d, #0000000000000000
	movi	v6.2d, #0000000000000000
	mov	x11, x9
	movi	v5.2d, #0000000000000000
	movi	v7.2d, #0000000000000000
	mov	v0.s[0], w27
.LBB4_34:                               //   Parent Loop BB4_8 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	sub	x12, x10, #32
	ld2	{ v16.16b, v17.16b }, [x10]
	subs	x11, x11, #32
	add	x10, x10, #64
	ld2	{ v18.16b, v19.16b }, [x12]
	tbl	v20.16b, { v16.16b }, v11.16b
	tbl	v21.16b, { v16.16b }, v12.16b
	tbl	v22.16b, { v16.16b }, v9.16b
	tbl	v23.16b, { v16.16b }, v10.16b
	tbl	v24.16b, { v19.16b }, v12.16b
	tbl	v25.16b, { v19.16b }, v11.16b
	tbl	v26.16b, { v17.16b }, v11.16b
	tbl	v27.16b, { v19.16b }, v10.16b
	tbl	v28.16b, { v19.16b }, v9.16b
	tbl	v29.16b, { v17.16b }, v10.16b
	tbl	v30.16b, { v17.16b }, v9.16b
	tbl	v16.16b, { v17.16b }, v12.16b
	tbl	v17.16b, { v18.16b }, v11.16b
	tbl	v31.16b, { v18.16b }, v12.16b
	tbl	v8.16b, { v18.16b }, v9.16b
	tbl	v18.16b, { v18.16b }, v10.16b
	shl	v19.4s, v25.4s, #8
	shl	v24.4s, v24.4s, #8
	shl	v25.4s, v26.4s, #8
	shl	v26.4s, v28.4s, #8
	shl	v27.4s, v27.4s, #8
	shl	v16.4s, v16.4s, #8
	shl	v28.4s, v30.4s, #8
	shl	v29.4s, v29.4s, #8
	orr	v24.16b, v24.16b, v31.16b
	orr	v17.16b, v19.16b, v17.16b
	orr	v19.16b, v25.16b, v20.16b
	orr	v18.16b, v27.16b, v18.16b
	orr	v20.16b, v26.16b, v8.16b
	orr	v23.16b, v29.16b, v23.16b
	orr	v22.16b, v28.16b, v22.16b
	orr	v16.16b, v16.16b, v21.16b
	add	v3.4s, v17.4s, v3.4s
	add	v2.4s, v24.4s, v2.4s
	add	v1.4s, v20.4s, v1.4s
	add	v0.4s, v18.4s, v0.4s
	add	v7.4s, v19.4s, v7.4s
	add	v5.4s, v16.4s, v5.4s
	add	v6.4s, v22.4s, v6.4s
	add	v4.4s, v23.4s, v4.4s
	b.ne	.LBB4_34
// %bb.35:                              //   in Loop: Header=BB4_8 Depth=1
	add	v1.4s, v6.4s, v1.4s
	add	v3.4s, v7.4s, v3.4s
	cmp	x9, x19
	add	v0.4s, v4.4s, v0.4s
	add	v2.4s, v5.4s, v2.4s
	add	v1.4s, v1.4s, v3.4s
	add	v0.4s, v0.4s, v2.4s
	add	v0.4s, v0.4s, v1.4s
	addv	s0, v0.4s
	fmov	w27, s0
	b.eq	.LBB4_43
// %bb.36:                              //   in Loop: Header=BB4_8 Depth=1
	tst	x19, #0x18
	b.eq	.LBB4_40
.LBB4_37:                               //   in Loop: Header=BB4_8 Depth=1
	movi	v0.2d, #0000000000000000
	movi	v1.2d, #0000000000000000
	and	x10, x19, #0xfffffff8
	add	x11, x26, x9, lsl #1
	add	x8, x8, x10, lsl #1
	sub	x9, x9, x10
	add	x11, x11, #41
	mov	v0.s[0], w27
.LBB4_38:                               //   Parent Loop BB4_8 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	ld2	{ v2.8b, v3.8b }, [x11], #16
	adds	x9, x9, #8
	tbl	v4.16b, { v3.16b }, v10.16b
	tbl	v5.16b, { v3.16b }, v9.16b
	tbl	v6.16b, { v2.16b }, v9.16b
	tbl	v2.16b, { v2.16b }, v10.16b
	shl	v3.4s, v5.4s, #8
	shl	v4.4s, v4.4s, #8
	orr	v2.16b, v4.16b, v2.16b
	orr	v3.16b, v3.16b, v6.16b
	add	v1.4s, v3.4s, v1.4s
	add	v0.4s, v2.4s, v0.4s
	b.ne	.LBB4_38
// %bb.39:                              //   in Loop: Header=BB4_8 Depth=1
	add	v0.4s, v0.4s, v1.4s
	cmp	x10, x19
	addv	s0, v0.4s
	fmov	w27, s0
	b.ne	.LBB4_41
	b	.LBB4_43
.LBB4_40:                               //   in Loop: Header=BB4_8 Depth=1
	add	x8, x8, x9, lsl #1
	mov	w10, w9
.LBB4_41:                               //   in Loop: Header=BB4_8 Depth=1
	sub	w9, w19, w10
.LBB4_42:                               //   Parent Loop BB4_8 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	ldrh	w10, [x8], #2
	subs	w9, w9, #1
	add	w27, w10, w27
	b.ne	.LBB4_42
.LBB4_43:                               //   in Loop: Header=BB4_8 Depth=1
	sub	w8, w19, #1
	ubfiz	x8, x8, #1, #32
	add	x8, x26, x8
	add	x8, x8, #43
	b	.LBB4_7
.LBB4_44:
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	bl	printf
.LBB4_45:
	lsr	w8, w27, #4
	adrp	x0, .L.str.13
	add	x0, x0, :lo12:.L.str.13
	cmp	w8, #625
	cset	w1, lo
	bl	printf
	ldur	w2, [x29, #-80]
	adrp	x19, .L.str.14
	add	x19, x19, :lo12:.L.str.14
	adrp	x1, .L.str.7
	add	x1, x1, :lo12:.L.str.7
	mov	x0, x19
	bl	printf
	ldur	w2, [x29, #-76]
	adrp	x1, .L.str.8
	add	x1, x1, :lo12:.L.str.8
	mov	x0, x19
	bl	printf
	ldur	w2, [x29, #-72]
	adrp	x1, .L.str.9
	add	x1, x1, :lo12:.L.str.9
	mov	x0, x19
	bl	printf
	ldur	w2, [x29, #-68]
	adrp	x1, .L.str.10
	add	x1, x1, :lo12:.L.str.10
	mov	x0, x19
	bl	printf
	mov	w0, wzr
	.cfi_def_cfa wsp, 288
	ldp	x20, x19, [sp, #272]            // 16-byte Folded Reload
	ldr	d12, [sp, #144]                 // 8-byte Folded Reload
	ldp	x22, x21, [sp, #256]            // 16-byte Folded Reload
	ldp	x24, x23, [sp, #240]            // 16-byte Folded Reload
	ldp	x26, x25, [sp, #224]            // 16-byte Folded Reload
	ldp	x28, x27, [sp, #208]            // 16-byte Folded Reload
	ldp	x29, x30, [sp, #192]            // 16-byte Folded Reload
	ldp	d9, d8, [sp, #176]              // 16-byte Folded Reload
	ldp	d11, d10, [sp, #160]            // 16-byte Folded Reload
	add	sp, sp, #288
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
.Lfunc_end4:
	.size	main, .Lfunc_end4-main
	.cfi_endproc
                                        // -- End function
	.type	_ZL4work,@object                // @_ZL4work
	.data
	.p2align	2, 0x0
_ZL4work:
	.word	1                               // 0x1
	.size	_ZL4work, 4

	.type	.L.str,@object                  // @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"%g %d\n"
	.size	.L.str, 7

	.type	.L.str.1,@object                // @.str.1
.L.str.1:
	.asciz	"dfdfdf"
	.size	.L.str.1, 7

	.type	.L.str.2,@object                // @.str.2
.L.str.2:
	.asciz	"d"
	.size	.L.str.2, 2

	.type	.L.str.3,@object                // @.str.3
.L.str.3:
	.asciz	"%g\n"
	.size	.L.str.3, 4

	.type	.L.str.4,@object                // @.str.4
.L.str.4:
	.asciz	"/tmp"
	.size	.L.str.4, 5

	.type	_ZZ4mainE3all,@object           // @_ZZ4mainE3all
	.local	_ZZ4mainE3all
	.comm	_ZZ4mainE3all,131072,1
	.type	.L.str.5,@object                // @.str.5
.L.str.5:
	.asciz	"gmon.out"
	.size	.L.str.5, 9

	.type	.L.str.6,@object                // @.str.6
.L.str.6:
	.asciz	"%.4s %d\n"
	.size	.L.str.6, 9

	.type	.L.str.7,@object                // @.str.7
.L.str.7:
	.asciz	"mix"
	.size	.L.str.7, 4

	.type	.L.str.8,@object                // @.str.8
.L.str.8:
	.asciz	"inner"
	.size	.L.str.8, 6

	.type	.L.str.9,@object                // @.str.9
.L.str.9:
	.asciz	"outer"
	.size	.L.str.9, 6

	.type	.L.str.10,@object               // @.str.10
.L.str.10:
	.asciz	"many"
	.size	.L.str.10, 5

	.type	.L.str.11,@object               // @.str.11
.L.str.11:
	.asciz	"times: %d %d %.7s %c\n"
	.size	.L.str.11, 22

	.type	.L.str.12,@object               // @.str.12
.L.str.12:
	.asciz	"bad record %d\n"
	.size	.L.str.12, 15

	.type	.L.str.13,@object               // @.str.13
.L.str.13:
	.asciz	"ticks: %d\n"
	.size	.L.str.13, 11

	.type	.L.str.14,@object               // @.str.14
.L.str.14:
	.asciz	"%s: %u\n"
	.size	.L.str.14, 8

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym _Z3mixdid
	.addrsig_sym _Z5inneri
	.addrsig_sym _Z5outeri
	.addrsig_sym _Z4manyPKcz
	.addrsig_sym main
	.addrsig_sym _mcount
	.addrsig_sym _ZL4work
	.addrsig_sym _ZZ4mainE3all
