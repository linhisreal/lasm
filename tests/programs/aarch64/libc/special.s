	.text
	.file	"special.c"
	.globl	main                            // -- Begin function main
	.p2align	2
	.type	main,@function
main:                                   // @main
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #144
	.cfi_def_cfa_offset 144
	str	d14, [sp, #16]                  // 8-byte Folded Spill
	stp	d13, d12, [sp, #32]             // 16-byte Folded Spill
	stp	d11, d10, [sp, #48]             // 16-byte Folded Spill
	stp	d9, d8, [sp, #64]               // 16-byte Folded Spill
	stp	x29, x30, [sp, #80]             // 16-byte Folded Spill
	stp	x24, x23, [sp, #96]             // 16-byte Folded Spill
	stp	x22, x21, [sp, #112]            // 16-byte Folded Spill
	stp	x20, x19, [sp, #128]            // 16-byte Folded Spill
	add	x29, sp, #80
	.cfi_def_cfa w29, 64
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -24
	.cfi_offset w22, -32
	.cfi_offset w23, -40
	.cfi_offset w24, -48
	.cfi_offset w30, -56
	.cfi_offset w29, -64
	.cfi_offset b8, -72
	.cfi_offset b9, -80
	.cfi_offset b10, -88
	.cfi_offset b11, -96
	.cfi_offset b12, -104
	.cfi_offset b13, -112
	.cfi_offset b14, -128
	adrp	x0, .L.str
	add	x0, x0, :lo12:.L.str
	bl	printf
	mov	x24, xzr
	adrp	x23, values
	add	x23, x23, :lo12:values
	adrp	x19, .L.str.1
	add	x19, x19, :lo12:.L.str.1
	adrp	x20, .L.str.3
	add	x20, x20, :lo12:.L.str.3
	adrp	x21, .L.str.4
	add	x21, x21, :lo12:.L.str.4
	adrp	x22, .L.str.2
	add	x22, x22, :lo12:.L.str.2
.LBB0_1:                                // =>This Inner Loop Header: Depth=1
	ldr	d8, [x23, x24]
	fmov	d0, d8
	bl	erf
	fcmp	d0, d0
	b.vs	.LBB0_6
// %bb.2:                               //   in Loop: Header=BB0_1 Depth=1
	mov	x0, x22
	bl	printf
.LBB0_3:                                //   in Loop: Header=BB0_1 Depth=1
	fcvt	s0, d8
	bl	erff
	fcmp	s0, s0
	b.vs	.LBB0_7
// %bb.4:                               //   in Loop: Header=BB0_1 Depth=1
	fcvt	d0, s0
	mov	x0, x21
	bl	printf
.LBB0_5:                                //   in Loop: Header=BB0_1 Depth=1
	add	x24, x24, #8
	cmp	x24, #216
	b.ne	.LBB0_1
	b	.LBB0_8
.LBB0_6:                                //   in Loop: Header=BB0_1 Depth=1
	mov	x0, x19
	bl	printf
	b	.LBB0_3
.LBB0_7:                                //   in Loop: Header=BB0_1 Depth=1
	mov	x0, x20
	bl	printf
	b	.LBB0_5
.LBB0_8:
	mov	w0, #10                         // =0xa
	bl	putchar
	adrp	x0, .L.str.6
	add	x0, x0, :lo12:.L.str.6
	bl	printf
	mov	x24, xzr
	adrp	x19, .L.str.1
	add	x19, x19, :lo12:.L.str.1
	adrp	x20, .L.str.3
	add	x20, x20, :lo12:.L.str.3
	adrp	x21, .L.str.4
	add	x21, x21, :lo12:.L.str.4
	adrp	x22, .L.str.2
	add	x22, x22, :lo12:.L.str.2
.LBB0_9:                                // =>This Inner Loop Header: Depth=1
	ldr	d8, [x23, x24]
	fmov	d0, d8
	bl	erfc
	fcmp	d0, d0
	b.vs	.LBB0_14
// %bb.10:                              //   in Loop: Header=BB0_9 Depth=1
	mov	x0, x22
	bl	printf
.LBB0_11:                               //   in Loop: Header=BB0_9 Depth=1
	fcvt	s0, d8
	bl	erfcf
	fcmp	s0, s0
	b.vs	.LBB0_15
// %bb.12:                              //   in Loop: Header=BB0_9 Depth=1
	fcvt	d0, s0
	mov	x0, x21
	bl	printf
.LBB0_13:                               //   in Loop: Header=BB0_9 Depth=1
	add	x24, x24, #8
	cmp	x24, #216
	b.ne	.LBB0_9
	b	.LBB0_16
.LBB0_14:                               //   in Loop: Header=BB0_9 Depth=1
	mov	x0, x19
	bl	printf
	b	.LBB0_11
.LBB0_15:                               //   in Loop: Header=BB0_9 Depth=1
	mov	x0, x20
	bl	printf
	b	.LBB0_13
.LBB0_16:
	mov	w0, #10                         // =0xa
	bl	putchar
	adrp	x0, .L.str.7
	add	x0, x0, :lo12:.L.str.7
	bl	printf
	mov	x24, xzr
	adrp	x19, .L.str.1
	add	x19, x19, :lo12:.L.str.1
	adrp	x20, .L.str.3
	add	x20, x20, :lo12:.L.str.3
	adrp	x21, .L.str.4
	add	x21, x21, :lo12:.L.str.4
	adrp	x22, .L.str.2
	add	x22, x22, :lo12:.L.str.2
.LBB0_17:                               // =>This Inner Loop Header: Depth=1
	ldr	d8, [x23, x24]
	fmov	d0, d8
	bl	tgamma
	fcmp	d0, d0
	b.vs	.LBB0_22
// %bb.18:                              //   in Loop: Header=BB0_17 Depth=1
	mov	x0, x22
	bl	printf
.LBB0_19:                               //   in Loop: Header=BB0_17 Depth=1
	fcvt	s0, d8
	bl	tgammaf
	fcmp	s0, s0
	b.vs	.LBB0_23
// %bb.20:                              //   in Loop: Header=BB0_17 Depth=1
	fcvt	d0, s0
	mov	x0, x21
	bl	printf
.LBB0_21:                               //   in Loop: Header=BB0_17 Depth=1
	add	x24, x24, #8
	cmp	x24, #216
	b.ne	.LBB0_17
	b	.LBB0_24
.LBB0_22:                               //   in Loop: Header=BB0_17 Depth=1
	mov	x0, x19
	bl	printf
	b	.LBB0_19
.LBB0_23:                               //   in Loop: Header=BB0_17 Depth=1
	mov	x0, x20
	bl	printf
	b	.LBB0_21
.LBB0_24:
	mov	w0, #10                         // =0xa
	bl	putchar
	adrp	x0, .L.str.8
	add	x0, x0, :lo12:.L.str.8
	bl	printf
	mov	x24, xzr
	adrp	x19, .L.str.1
	add	x19, x19, :lo12:.L.str.1
	adrp	x20, .L.str.3
	add	x20, x20, :lo12:.L.str.3
	adrp	x21, .L.str.4
	add	x21, x21, :lo12:.L.str.4
	adrp	x22, .L.str.2
	add	x22, x22, :lo12:.L.str.2
.LBB0_25:                               // =>This Inner Loop Header: Depth=1
	ldr	d8, [x23, x24]
	fmov	d0, d8
	bl	lgamma
	fcmp	d0, d0
	b.vs	.LBB0_30
// %bb.26:                              //   in Loop: Header=BB0_25 Depth=1
	mov	x0, x22
	bl	printf
.LBB0_27:                               //   in Loop: Header=BB0_25 Depth=1
	fcvt	s0, d8
	bl	lgammaf
	fcmp	s0, s0
	b.vs	.LBB0_31
// %bb.28:                              //   in Loop: Header=BB0_25 Depth=1
	fcvt	d0, s0
	mov	x0, x21
	bl	printf
.LBB0_29:                               //   in Loop: Header=BB0_25 Depth=1
	add	x24, x24, #8
	cmp	x24, #216
	b.ne	.LBB0_25
	b	.LBB0_32
.LBB0_30:                               //   in Loop: Header=BB0_25 Depth=1
	mov	x0, x19
	bl	printf
	b	.LBB0_27
.LBB0_31:                               //   in Loop: Header=BB0_25 Depth=1
	mov	x0, x20
	bl	printf
	b	.LBB0_29
.LBB0_32:
	mov	w0, #10                         // =0xa
	bl	putchar
	mov	x21, xzr
	adrp	x22, main.at
	add	x22, x22, :lo12:main.at
	adrp	x19, .L.str.9
	add	x19, x19, :lo12:.L.str.9
	adrp	x20, .L.str.10
	add	x20, x20, :lo12:.L.str.10
.LBB0_33:                               // =>This Inner Loop Header: Depth=1
	ldr	d8, [x22, x21]
	fmov	d0, d8
	bl	j0
	fneg	d1, d8
	fmov	d9, d0
	fmov	d0, d1
	bl	j1
	fmov	d10, d0
	fmov	d0, d8
	bl	y0
	fmov	d11, d0
	fmov	d0, d8
	bl	y1
	fcvt	s12, d8
	fmov	d13, d0
	fmov	s0, s12
	bl	j0f
	fcvt	d14, s0
	fmov	s0, s12
	bl	y1f
	fcvt	d5, s0
	fmov	d0, d9
	mov	x0, x19
	fmov	d1, d10
	fmov	d2, d11
	fmov	d3, d13
	fmov	d4, d14
	bl	printf
	fmov	d0, d8
	mov	w0, #3                          // =0x3
	bl	jn
	fmov	d9, d0
	fmov	d0, d8
	mov	w0, #-20                        // =0xffffffec
	bl	jn
	fmov	d10, d0
	fmov	d0, d8
	mov	w0, #2                          // =0x2
	bl	yn
	fmov	d11, d0
	fmov	d0, d8
	mov	w0, #-15                        // =0xfffffff1
	bl	yn
	fmov	d3, d0
	fmov	d0, d9
	mov	x0, x20
	fmov	d1, d10
	fmov	d2, d11
	bl	printf
	add	x21, x21, #8
	cmp	x21, #88
	b.ne	.LBB0_33
// %bb.34:
	movi	d0, #0000000000000000
	bl	j0
	fmov	d8, d0
	movi	d0, #0000000000000000
	bl	y0
	fmov	d9, d0
	movi	d0, #0000000000000000
	mov	w0, #5                          // =0x5
	bl	jn
	fmov	d2, d0
	fmov	d0, d8
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	fmov	d1, d9
	bl	printf
	fmov	d0, #-0.50000000
	add	x0, sp, #28
	bl	lgamma_r
	fmov	d0, #-1.50000000
	add	x0, sp, #24
	bl	lgamma_r
	fmov	d0, #4.00000000
	add	x0, sp, #12
	bl	lgamma_r
	ldp	w2, w1, [sp, #24]
	ldr	w3, [sp, #12]
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	bl	printf
	mov	w0, wzr
	.cfi_def_cfa wsp, 144
	ldp	x20, x19, [sp, #128]            // 16-byte Folded Reload
	ldr	d14, [sp, #16]                  // 8-byte Folded Reload
	ldp	x22, x21, [sp, #112]            // 16-byte Folded Reload
	ldp	x24, x23, [sp, #96]             // 16-byte Folded Reload
	ldp	x29, x30, [sp, #80]             // 16-byte Folded Reload
	ldp	d9, d8, [sp, #64]               // 16-byte Folded Reload
	ldp	d11, d10, [sp, #48]             // 16-byte Folded Reload
	ldp	d13, d12, [sp, #32]             // 16-byte Folded Reload
	add	sp, sp, #144
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w22
	.cfi_restore w23
	.cfi_restore w24
	.cfi_restore w30
	.cfi_restore w29
	.cfi_restore b8
	.cfi_restore b9
	.cfi_restore b10
	.cfi_restore b11
	.cfi_restore b12
	.cfi_restore b13
	.cfi_restore b14
	ret
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cfi_endproc
                                        // -- End function
	.type	.L.str,@object                  // @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"erf"
	.size	.L.str, 4

	.type	values,@object                  // @values
	.section	.rodata,"a",@progbits
	.p2align	3, 0x0
values:
	.xword	0x0000000000000000              // double 0
	.xword	0x8000000000000000              // double -0
	.xword	0x3fd0000000000000              // double 0.25
	.xword	0xbfd999999999999a              // double -0.40000000000000002
	.xword	0x3fe0000000000000              // double 0.5
	.xword	0x3fe8000000000000              // double 0.75
	.xword	0x3ff0000000000000              // double 1
	.xword	0x3ff004189374bc6a              // double 1.0009999999999999
	.xword	0x3ff8000000000000              // double 1.5
	.xword	0x4000000000000000              // double 2
	.xword	0xc002666666666666              // double -2.2999999999999998
	.xword	0x400e000000000000              // double 3.75
	.xword	0x4014000000000000              // double 5
	.xword	0x401a000000000000              // double 6.5
	.xword	0x402899999999999a              // double 12.300000000000001
	.xword	0x403b000000000000              // double 27
	.xword	0x403e000000000000              // double 30
	.xword	0x4065500000000000              // double 170.5
	.xword	0x4065766666666666              // double 171.69999999999999
	.xword	0xc016000000000000              // double -5.5
	.xword	0xc044200000000000              // double -40.25
	.xword	0xc067300000000000              // double -185.5
	.xword	0x3bc79ca10c924223              // double 9.9999999999999995E-21
	.xword	0x4202a05f20000000              // double 1.0E+10
	.xword	0xc008000000000000              // double -3
	.xword	0x7ff0000000000000              // double +Inf
	.xword	0x7ff8000000000000              // double NaN
	.size	values, 216

	.type	.L.str.1,@object                // @.str.1
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.1:
	.asciz	" nan"
	.size	.L.str.1, 5

	.type	.L.str.2,@object                // @.str.2
.L.str.2:
	.asciz	" %.14g"
	.size	.L.str.2, 7

	.type	.L.str.3,@object                // @.str.3
.L.str.3:
	.asciz	"/nan"
	.size	.L.str.3, 5

	.type	.L.str.4,@object                // @.str.4
.L.str.4:
	.asciz	"/%.5g"
	.size	.L.str.4, 6

	.type	.L.str.6,@object                // @.str.6
.L.str.6:
	.asciz	"erfc"
	.size	.L.str.6, 5

	.type	.L.str.7,@object                // @.str.7
.L.str.7:
	.asciz	"tgamma"
	.size	.L.str.7, 7

	.type	.L.str.8,@object                // @.str.8
.L.str.8:
	.asciz	"lgamma"
	.size	.L.str.8, 7

	.type	main.at,@object                 // @main.at
	.section	.rodata,"a",@progbits
	.p2align	3, 0x0
main.at:
	.xword	0x3fd0000000000000              // double 0.25
	.xword	0x3ff0000000000000              // double 1
	.xword	0x4000000000000000              // double 2
	.xword	0x400e000000000000              // double 3.75
	.xword	0x401a000000000000              // double 6.5
	.xword	0x4028800000000000              // double 12.25
	.xword	0x4038000000000000              // double 24
	.xword	0x4039800000000000              // double 25.5
	.xword	0x403e000000000000              // double 30
	.xword	0x4058f00000000000              // double 99.75
	.xword	0x408f440000000000              // double 1000.5
	.size	main.at, 88

	.type	.L.str.9,@object                // @.str.9
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.9:
	.asciz	"%.12g %.12g %.12g %.12g %.5g %.5g"
	.size	.L.str.9, 34

	.type	.L.str.10,@object               // @.str.10
.L.str.10:
	.asciz	" %.12g %.12g %.12g %.12g\n"
	.size	.L.str.10, 26

	.type	.L.str.11,@object               // @.str.11
.L.str.11:
	.asciz	"%g %g %g\n"
	.size	.L.str.11, 10

	.type	.L.str.12,@object               // @.str.12
.L.str.12:
	.asciz	"%d %d %d\n"
	.size	.L.str.12, 10

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
