	.text
	.file	"complex.c"
	.globl	show                            // -- Begin function show
	.p2align	2
	.type	show,@function
show:                                   // @show
	.cfi_startproc
// %bb.0:
	mov	x8, #9221120237041090560        // =0x7ff8000000000000
	fcmp	d0, d0
	mov	w2, w1
	fmov	d2, x8
	mov	x1, x0
	adrp	x0, .L.str.17
	add	x0, x0, :lo12:.L.str.17
	mov	w3, w2
	fcsel	d3, d2, d0, vs
	fabs	d3, d3
	fcsel	d0, d3, d0, vs
	fcmp	d1, d1
	fcsel	d2, d2, d1, vs
	fabs	d2, d2
	fcsel	d1, d2, d1, vs
	b	printf
.Lfunc_end0:
	.size	show, .Lfunc_end0-show
	.cfi_endproc
                                        // -- End function
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0                          // -- Begin function main
.LCPI1_0:
	.xword	0x3fe0000000000000              // double 0.5
	.xword	0x3fd0000000000000              // double 0.25
.LCPI1_1:
	.xword	0xbff8000000000000              // double -1.5
	.xword	0x4000000000000000              // double 2
.LCPI1_2:
	.xword	0x4008000000000000              // double 3
	.xword	0xc010000000000000              // double -4
.LCPI1_3:
	.xword	0xbfe3333333333333              // double -0.59999999999999998
	.xword	0xbfe99999cf497ecf              // double -0.80000009999999999
.LCPI1_4:
	.xword	0x3e112e0be826d695              // double 1.0000000000000001E-9
	.xword	0x3ff0000000000000              // double 1
.LCPI1_5:
	.xword	0x4086300000000000              // double 710
	.xword	0x3ff0000000000000              // double 1
.LCPI1_6:
	.xword	0xc000000000000000              // double -2
	.xword	0x0000000000000000              // double 0
.LCPI1_7:
	.xword	0xc000000000000000              // double -2
	.xword	0x8000000000000000              // double -0
.LCPI1_8:
	.xword	0x0000000000000000              // double 0
	.xword	0x8000000000000000              // double -0
.LCPI1_9:
	.xword	0x3ff0000000000000              // double 1
	.xword	0x0000000000000000              // double 0
.LCPI1_10:
	.xword	0x6974e718d7d7625a              // double 9.9999999999999996E+199
	.xword	0xe974e718d7d7625a              // double -9.9999999999999996E+199
.LCPI1_11:
	.xword	0x7ff0000000000000              // double +Inf
	.xword	0x3ff0000000000000              // double 1
.LCPI1_12:
	.xword	0xfff0000000000000              // double -Inf
	.xword	0x7ff0000000000000              // double +Inf
.LCPI1_13:
	.xword	0x0000000000000000              // double 0
	.xword	0x7ff8000000000000              // double NaN
.LCPI1_14:
	.xword	0x7ff8000000000000              // double NaN
	.xword	0x0000000000000000              // double 0
.LCPI1_15:
	.xword	0x0000000000000000              // fp128 1.5
	.xword	0x3fff800000000000
.LCPI1_16:
	.xword	0x0000000000000000              // fp128 2.5
	.xword	0x4000400000000000
.LCPI1_17:
	.xword	0x0000000000000000              // fp128 -0.5
	.xword	0xbffe000000000000
.LCPI1_18:
	.xword	0x0000000000000000              // fp128 1
	.xword	0x3fff000000000000
.LCPI1_19:
	.xword	0x0000000000000000              // fp128 3
	.xword	0x4000800000000000
.LCPI1_20:
	.xword	0xba59c08e14c7cd7b              // fp128 -1.00000000000000000000000000000000004E+300
	.xword	0xc3e37e43c8800759
.LCPI1_21:
	.xword	0xf177360f92fc4c36              // fp128 2.99999999999999999999999999999999995E+600
	.xword	0x47c9ac1ac53c7c7c
.LCPI1_22:
	.xword	0x1de522b0c386edf5              // fp128 -1.00000000000000000000000000000000015E+900
	.xword	0xcbacaa2b8868983d
	.text
	.globl	main
	.p2align	2
	.type	main,@function
main:                                   // @main
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #464
	.cfi_def_cfa_offset 464
	stp	d13, d12, [sp, #320]            // 16-byte Folded Spill
	stp	d11, d10, [sp, #336]            // 16-byte Folded Spill
	stp	d9, d8, [sp, #352]              // 16-byte Folded Spill
	stp	x29, x30, [sp, #368]            // 16-byte Folded Spill
	stp	x28, x27, [sp, #384]            // 16-byte Folded Spill
	stp	x26, x25, [sp, #400]            // 16-byte Folded Spill
	stp	x24, x23, [sp, #416]            // 16-byte Folded Spill
	stp	x22, x21, [sp, #432]            // 16-byte Folded Spill
	stp	x20, x19, [sp, #448]            // 16-byte Folded Spill
	add	x29, sp, #368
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
	.cfi_offset b12, -136
	.cfi_offset b13, -144
	adrp	x8, .LCPI1_0
	adrp	x9, .LCPI1_1
	movi	d12, #0000000000000000
	ldr	q0, [x8, :lo12:.LCPI1_0]
	ldr	q1, [x9, :lo12:.LCPI1_1]
	adrp	x8, .LCPI1_2
	adrp	x9, .LCPI1_3
	ldr	q2, [x8, :lo12:.LCPI1_2]
	adrp	x8, .LCPI1_4
	stp	q0, q1, [sp, #80]
	ldr	q0, [x9, :lo12:.LCPI1_3]
	ldr	q1, [x8, :lo12:.LCPI1_4]
	adrp	x8, .LCPI1_5
	mov	x23, xzr
	adrp	x19, .L.str.17
	add	x19, x19, :lo12:.L.str.17
	stp	q2, q0, [sp, #112]
	ldr	q0, [x8, :lo12:.LCPI1_5]
	adrp	x8, .LCPI1_6
	add	x24, sp, #80
	adrp	x20, .L.str.18
	add	x20, x20, :lo12:.L.str.18
	ldr	q2, [x8, :lo12:.LCPI1_6]
	adrp	x8, .LCPI1_7
	stp	q1, q0, [sp, #144]
	ldr	q0, [x8, :lo12:.LCPI1_7]
	adrp	x8, .LCPI1_8
	ldr	q1, [x8, :lo12:.LCPI1_8]
	adrp	x8, .LCPI1_9
	adrp	x21, .L.str.19
	add	x21, x21, :lo12:.L.str.19
	stp	q2, q0, [sp, #176]
	ldr	q0, [x8, :lo12:.LCPI1_9]
	adrp	x8, .LCPI1_10
	adrp	x25, all
	add	x25, x25, :lo12:all
	ldr	q2, [x8, :lo12:.LCPI1_10]
	adrp	x8, .LCPI1_11
	stp	q1, q0, [sp, #208]
	ldr	q0, [x8, :lo12:.LCPI1_11]
	adrp	x8, .LCPI1_12
	ldr	q1, [x8, :lo12:.LCPI1_12]
	adrp	x8, .LCPI1_13
	stp	q2, q0, [sp, #240]
	ldr	q0, [x8, :lo12:.LCPI1_13]
	adrp	x8, .LCPI1_14
	ldr	q2, [x8, :lo12:.LCPI1_14]
	mov	x8, #9221120237041090560        // =0x7ff8000000000000
	fmov	d13, x8
	stp	q1, q0, [sp, #272]
	str	q2, [sp, #304]
.LBB1_1:                                // =>This Loop Header: Depth=1
                                        //     Child Loop BB1_4 Depth 2
	ldr	q1, [x24, x23, lsl #4]
	mov	x0, x19
	mov	x1, x20
	mov	w2, #6                          // =0x6
	mov	w3, #6                          // =0x6
	fcmp	d1, d1
	mov	d8, v1.d[1]
	str	q1, [sp, #48]                   // 16-byte Folded Spill
	fcsel	d0, d13, d1, vs
	fabs	d0, d0
	fcsel	d0, d0, d1, vs
	fcmp	d8, d8
	fcsel	d1, d13, d8, vs
	fabs	d1, d1
	fcsel	d1, d1, d8, vs
	bl	printf
	fmov	d1, d8
	ldr	q0, [sp, #48]                   // 16-byte Folded Reload
                                        // kill: def $d0 killed $d0 killed $q0
	bl	cabs
	fmov	d1, d8
	fmov	d9, d0
	ldr	q0, [sp, #48]                   // 16-byte Folded Reload
                                        // kill: def $d0 killed $d0 killed $q0
	bl	carg
	fmov	d1, d8
	fmov	d10, d0
	ldr	q0, [sp, #48]                   // 16-byte Folded Reload
                                        // kill: def $d0 killed $d0 killed $q0
	bl	carg
	movi	d1, #0000000000000000
	fcmp	d10, d0
	b.ne	.LBB1_3
// %bb.2:                               //   in Loop: Header=BB1_1 Depth=1
	fmov	d1, d8
	ldr	q0, [sp, #48]                   // 16-byte Folded Reload
                                        // kill: def $d0 killed $d0 killed $q0
	bl	carg
	fmov	d1, d0
.LBB1_3:                                //   in Loop: Header=BB1_1 Depth=1
	ldr	q0, [sp, #48]                   // 16-byte Folded Reload
	mov	x0, x21
	fcmp	d0, d0
	fcsel	d2, d12, d0, vs
	fcmp	d8, d8
	fmov	d0, d9
	fcsel	d3, d12, d8, vs
	bl	printf
	ldr	q0, [sp, #48]                   // 16-byte Folded Reload
	fcvt	s10, d8
	fcvt	s9, d0
                                        // kill: def $d0 killed $d0 killed $q0
	bl	__extenddftf2
	str	q0, [sp, #32]                   // 16-byte Folded Spill
	fmov	d0, d8
	bl	__extenddftf2
	mov	x26, xzr
	str	q0, [sp, #16]                   // 16-byte Folded Spill
.LBB1_4:                                //   Parent Loop BB1_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	add	x27, x25, x26
	fmov	d1, d8
	ldr	q0, [sp, #48]                   // 16-byte Folded Reload
	ldp	x22, x8, [x27]
                                        // kill: def $d0 killed $d0 killed $q0
	blr	x8
	fcmp	d0, d0
	mov	x0, x19
	mov	x1, x22
	mov	w2, #12                         // =0xc
	mov	w3, #12                         // =0xc
	fcsel	d2, d13, d0, vs
	fabs	d2, d2
	fcsel	d0, d2, d0, vs
	fcmp	d1, d1
	fcsel	d2, d13, d1, vs
	fabs	d2, d2
	fcsel	d1, d2, d1, vs
	bl	printf
	fmov	s0, s9
	fmov	s1, s10
	ldr	x8, [x27, #16]
	blr	x8
	fcvt	d2, s0
	fcmp	s0, s0
	mov	x0, x19
	fcvt	d3, s1
	mov	x1, x20
	mov	w2, #5                          // =0x5
	mov	w3, #5                          // =0x5
	fcsel	d0, d13, d2, vs
	fabs	d0, d0
	fcsel	d0, d0, d2, vs
	fcmp	s1, s1
	fcsel	d1, d13, d3, vs
	fabs	d1, d1
	fcsel	d1, d1, d3, vs
	bl	printf
	ldp	q1, q0, [sp, #16]               // 32-byte Folded Reload
	ldr	x8, [x27, #24]
	blr	x8
	str	q1, [sp, #64]                   // 16-byte Folded Spill
	bl	__trunctfdf2
	fmov	d11, d0
	ldr	q0, [sp, #64]                   // 16-byte Folded Reload
	bl	__trunctfdf2
	fcmp	d11, d11
	mov	x0, x19
	mov	x1, x20
	mov	w2, #12                         // =0xc
	mov	w3, #12                         // =0xc
	fcsel	d1, d13, d11, vs
	fabs	d1, d1
	fcsel	d2, d1, d11, vs
	fcmp	d0, d0
	fcsel	d1, d13, d0, vs
	fabs	d1, d1
	fcsel	d1, d1, d0, vs
	fmov	d0, d2
	bl	printf
	mov	w0, #10                         // =0xa
	bl	putchar
	add	x26, x26, #32
	cmp	x26, #544
	b.ne	.LBB1_4
// %bb.5:                               //   in Loop: Header=BB1_1 Depth=1
	add	x23, x23, #1
	cmp	x23, #15
	b.ne	.LBB1_1
// %bb.6:
	fmov	d0, #1.50000000
	fmov	d1, #2.50000000
	fmov	d2, #-0.50000000
	fmov	d3, #1.00000000
	bl	cpow
	mov	x8, #9221120237041090560        // =0x7ff8000000000000
	fcmp	d0, d0
	adrp	x19, .L.str.17
	add	x19, x19, :lo12:.L.str.17
	fmov	d9, x8
	adrp	x1, .L.str.20
	add	x1, x1, :lo12:.L.str.20
	mov	x0, x19
	mov	w2, #11                         // =0xb
	mov	w3, #11                         // =0xb
	fcsel	d2, d9, d0, vs
	fabs	d2, d2
	fcsel	d0, d2, d0, vs
	fcmp	d1, d1
	fcsel	d2, d9, d1, vs
	fabs	d2, d2
	fcsel	d1, d2, d1, vs
	bl	printf
	fmov	s0, #1.50000000
	fmov	s1, #2.50000000
	fmov	s2, #-0.50000000
	fmov	s3, #1.00000000
	bl	cpowf
	fcvt	d2, s0
	fcmp	s0, s0
	adrp	x20, .L.str.18
	add	x20, x20, :lo12:.L.str.18
	fcvt	d3, s1
	mov	x0, x19
	mov	x1, x20
	mov	w2, #5                          // =0x5
	mov	w3, #5                          // =0x5
	fcsel	d0, d9, d2, vs
	fabs	d0, d0
	fcsel	d0, d0, d2, vs
	fcmp	s1, s1
	fcsel	d1, d9, d3, vs
	fabs	d1, d1
	fcsel	d1, d1, d3, vs
	bl	printf
	adrp	x8, .LCPI1_15
	adrp	x9, .LCPI1_16
	adrp	x10, .LCPI1_17
	adrp	x11, .LCPI1_18
	ldr	q0, [x8, :lo12:.LCPI1_15]
	ldr	q1, [x9, :lo12:.LCPI1_16]
	ldr	q2, [x10, :lo12:.LCPI1_17]
	ldr	q3, [x11, :lo12:.LCPI1_18]
	str	q0, [sp, #64]                   // 16-byte Folded Spill
	str	q1, [sp, #48]                   // 16-byte Folded Spill
	str	q2, [sp, #32]                   // 16-byte Folded Spill
	str	q3, [sp, #16]                   // 16-byte Folded Spill
	bl	cpowl
	str	q1, [sp]                        // 16-byte Folded Spill
	bl	__trunctfdf2
	fmov	d8, d0
	ldr	q0, [sp]                        // 16-byte Folded Reload
	bl	__trunctfdf2
	fcmp	d8, d8
	mov	x0, x19
	mov	x1, x20
	mov	w2, #11                         // =0xb
	mov	w3, #11                         // =0xb
	fcsel	d1, d9, d8, vs
	fabs	d1, d1
	fcsel	d2, d1, d8, vs
	fcmp	d0, d0
	fcsel	d1, d9, d0, vs
	fabs	d1, d1
	fcsel	d1, d1, d0, vs
	fmov	d0, d2
	bl	printf
	mov	x8, #7378697629483820646        // =0x6666666666666666
	fmov	d1, #4.75000000
	adrp	x1, .L.str.21
	add	x1, x1, :lo12:.L.str.21
	movk	x8, #49181, lsl #48
	mov	x0, x19
	fmov	d0, x8
	mov	w2, #12                         // =0xc
	mov	w3, #12                         // =0xc
	bl	printf
	adrp	x8, .LCPI1_19
	adrp	x9, .LCPI1_20
	ldp	q1, q0, [sp, #48]               // 32-byte Folded Reload
	ldr	q2, [x8, :lo12:.LCPI1_19]
	ldr	q3, [x9, :lo12:.LCPI1_20]
	bl	__divtc3
	str	q1, [sp]                        // 16-byte Folded Spill
	bl	__trunctfdf2
	fmov	d8, d0
	ldr	q0, [sp]                        // 16-byte Folded Reload
	bl	__trunctfdf2
	fcmp	d8, d8
	mov	x0, x19
	mov	x1, x20
	mov	w2, #12                         // =0xc
	mov	w3, #12                         // =0xc
	fcsel	d1, d9, d8, vs
	fabs	d1, d1
	fcsel	d2, d1, d8, vs
	fcmp	d0, d0
	fcsel	d1, d9, d0, vs
	fabs	d1, d1
	fcsel	d1, d1, d0, vs
	fmov	d0, d2
	bl	printf
	adrp	x8, .LCPI1_21
	adrp	x9, .LCPI1_22
	ldp	q1, q0, [sp, #48]               // 32-byte Folded Reload
	ldr	q2, [x8, :lo12:.LCPI1_21]
	ldr	q3, [x9, :lo12:.LCPI1_22]
	bl	__divtc3
	str	q1, [sp]                        // 16-byte Folded Spill
	bl	__trunctfdf2
	fmov	d8, d0
	ldr	q0, [sp]                        // 16-byte Folded Reload
	bl	__trunctfdf2
	fcmp	d8, d8
	mov	x0, x19
	mov	x1, x20
	mov	w2, #12                         // =0xc
	mov	w3, #12                         // =0xc
	fcsel	d1, d9, d8, vs
	fabs	d1, d1
	fcsel	d2, d1, d8, vs
	fcmp	d0, d0
	fcsel	d1, d9, d0, vs
	fabs	d1, d1
	fcsel	d1, d1, d0, vs
	fmov	d0, d2
	bl	printf
	fmov	s0, #3.00000000
	fmov	s1, #4.00000000
	bl	cabsf
	fcvt	d8, s0
	movi	d0, #0000000000000000
	fmov	s1, #1.00000000
	bl	cargf
	fcvt	d9, s0
	ldp	q1, q0, [sp, #48]               // 32-byte Folded Reload
	bl	cabsl
	str	q0, [sp, #64]                   // 16-byte Folded Spill
	ldp	q1, q0, [sp, #16]               // 32-byte Folded Reload
	bl	cargl
	mov	v1.16b, v0.16b
	ldr	q0, [sp, #64]                   // 16-byte Folded Reload
	bl	__addtf3
	bl	__trunctfdf2
	fmov	d3, d0
	fmov	d0, d8
	adrp	x0, .L.str.22
	add	x0, x0, :lo12:.L.str.22
	fmov	d1, d9
	fmov	d2, #4.00000000
	bl	printf
	mov	w0, wzr
	.cfi_def_cfa wsp, 464
	ldp	x20, x19, [sp, #448]            // 16-byte Folded Reload
	ldp	x22, x21, [sp, #432]            // 16-byte Folded Reload
	ldp	x24, x23, [sp, #416]            // 16-byte Folded Reload
	ldp	x26, x25, [sp, #400]            // 16-byte Folded Reload
	ldp	x28, x27, [sp, #384]            // 16-byte Folded Reload
	ldp	x29, x30, [sp, #368]            // 16-byte Folded Reload
	ldp	d9, d8, [sp, #352]              // 16-byte Folded Reload
	ldp	d11, d10, [sp, #336]            // 16-byte Folded Reload
	ldp	d13, d12, [sp, #320]            // 16-byte Folded Reload
	add	sp, sp, #464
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
	.cfi_restore b13
	ret
.Lfunc_end1:
	.size	main, .Lfunc_end1-main
	.cfi_endproc
                                        // -- End function
	.type	.L.str,@object                  // @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"cexp"
	.size	.L.str, 5

	.type	.L.str.1,@object                // @.str.1
.L.str.1:
	.asciz	"clog"
	.size	.L.str.1, 5

	.type	.L.str.2,@object                // @.str.2
.L.str.2:
	.asciz	"csqrt"
	.size	.L.str.2, 6

	.type	.L.str.3,@object                // @.str.3
.L.str.3:
	.asciz	"csin"
	.size	.L.str.3, 5

	.type	.L.str.4,@object                // @.str.4
.L.str.4:
	.asciz	"ccos"
	.size	.L.str.4, 5

	.type	.L.str.5,@object                // @.str.5
.L.str.5:
	.asciz	"ctan"
	.size	.L.str.5, 5

	.type	.L.str.6,@object                // @.str.6
.L.str.6:
	.asciz	"csinh"
	.size	.L.str.6, 6

	.type	.L.str.7,@object                // @.str.7
.L.str.7:
	.asciz	"ccosh"
	.size	.L.str.7, 6

	.type	.L.str.8,@object                // @.str.8
.L.str.8:
	.asciz	"ctanh"
	.size	.L.str.8, 6

	.type	.L.str.9,@object                // @.str.9
.L.str.9:
	.asciz	"casin"
	.size	.L.str.9, 6

	.type	.L.str.10,@object               // @.str.10
.L.str.10:
	.asciz	"cacos"
	.size	.L.str.10, 6

	.type	.L.str.11,@object               // @.str.11
.L.str.11:
	.asciz	"catan"
	.size	.L.str.11, 6

	.type	.L.str.12,@object               // @.str.12
.L.str.12:
	.asciz	"casinh"
	.size	.L.str.12, 7

	.type	.L.str.13,@object               // @.str.13
.L.str.13:
	.asciz	"cacosh"
	.size	.L.str.13, 7

	.type	.L.str.14,@object               // @.str.14
.L.str.14:
	.asciz	"catanh"
	.size	.L.str.14, 7

	.type	.L.str.15,@object               // @.str.15
.L.str.15:
	.asciz	"conj"
	.size	.L.str.15, 5

	.type	.L.str.16,@object               // @.str.16
.L.str.16:
	.asciz	"cproj"
	.size	.L.str.16, 6

	.type	all,@object                     // @all
	.data
	.globl	all
	.p2align	3, 0x0
all:
	.xword	.L.str
	.xword	cexp
	.xword	cexpf
	.xword	cexpl
	.xword	.L.str.1
	.xword	clog
	.xword	clogf
	.xword	clogl
	.xword	.L.str.2
	.xword	csqrt
	.xword	csqrtf
	.xword	csqrtl
	.xword	.L.str.3
	.xword	csin
	.xword	csinf
	.xword	csinl
	.xword	.L.str.4
	.xword	ccos
	.xword	ccosf
	.xword	ccosl
	.xword	.L.str.5
	.xword	ctan
	.xword	ctanf
	.xword	ctanl
	.xword	.L.str.6
	.xword	csinh
	.xword	csinhf
	.xword	csinhl
	.xword	.L.str.7
	.xword	ccosh
	.xword	ccoshf
	.xword	ccoshl
	.xword	.L.str.8
	.xword	ctanh
	.xword	ctanhf
	.xword	ctanhl
	.xword	.L.str.9
	.xword	casin
	.xword	casinf
	.xword	casinl
	.xword	.L.str.10
	.xword	cacos
	.xword	cacosf
	.xword	cacosl
	.xword	.L.str.11
	.xword	catan
	.xword	catanf
	.xword	catanl
	.xword	.L.str.12
	.xword	casinh
	.xword	casinhf
	.xword	casinhl
	.xword	.L.str.13
	.xword	cacosh
	.xword	cacoshf
	.xword	cacoshl
	.xword	.L.str.14
	.xword	catanh
	.xword	catanhf
	.xword	catanhl
	.xword	.L.str.15
	.xword	conj
	.xword	conjf
	.xword	conjl
	.xword	.L.str.16
	.xword	cproj
	.xword	cprojf
	.xword	cprojl
	.size	all, 544

	.type	.L.str.17,@object               // @.str.17
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.17:
	.asciz	" %s(%.*g, %.*g)"
	.size	.L.str.17, 16

	.type	.L.str.18,@object               // @.str.18
.L.str.18:
	.zero	1
	.size	.L.str.18, 1

	.type	.L.str.19,@object               // @.str.19
.L.str.19:
	.asciz	" %.12g %.12g %g %g\n"
	.size	.L.str.19, 20

	.type	.L.str.20,@object               // @.str.20
.L.str.20:
	.asciz	"cpow"
	.size	.L.str.20, 5

	.type	.L.str.21,@object               // @.str.21
.L.str.21:
	.asciz	"\n"
	.size	.L.str.21, 2

	.type	.L.str.22,@object               // @.str.22
.L.str.22:
	.asciz	"\n%g %g %g %.12g\n"
	.size	.L.str.22, 17

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym cexp
	.addrsig_sym cexpf
	.addrsig_sym cexpl
	.addrsig_sym clog
	.addrsig_sym clogf
	.addrsig_sym clogl
	.addrsig_sym csqrt
	.addrsig_sym csqrtf
	.addrsig_sym csqrtl
	.addrsig_sym csin
	.addrsig_sym csinf
	.addrsig_sym csinl
	.addrsig_sym ccos
	.addrsig_sym ccosf
	.addrsig_sym ccosl
	.addrsig_sym ctan
	.addrsig_sym ctanf
	.addrsig_sym ctanl
	.addrsig_sym csinh
	.addrsig_sym csinhf
	.addrsig_sym csinhl
	.addrsig_sym ccosh
	.addrsig_sym ccoshf
	.addrsig_sym ccoshl
	.addrsig_sym ctanh
	.addrsig_sym ctanhf
	.addrsig_sym ctanhl
	.addrsig_sym casin
	.addrsig_sym casinf
	.addrsig_sym casinl
	.addrsig_sym cacos
	.addrsig_sym cacosf
	.addrsig_sym cacosl
	.addrsig_sym catan
	.addrsig_sym catanf
	.addrsig_sym catanl
	.addrsig_sym casinh
	.addrsig_sym casinhf
	.addrsig_sym casinhl
	.addrsig_sym cacosh
	.addrsig_sym cacoshf
	.addrsig_sym cacoshl
	.addrsig_sym catanh
	.addrsig_sym catanhf
	.addrsig_sym catanhl
	.addrsig_sym conj
	.addrsig_sym conjf
	.addrsig_sym conjl
	.addrsig_sym cproj
	.addrsig_sym cprojf
	.addrsig_sym cprojl
