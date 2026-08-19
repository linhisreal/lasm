	.text
	.file	"rounding.c"
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3, 0x0                          // -- Begin function main
.LCPI0_0:
	.xword	0x3e112e0be826d695              // double 1.0000000000000001E-9
.LCPI0_1:
	.xword	0xbe112e0be826d695              // double -1.0000000000000001E-9
.LCPI0_2:
	.xword	0x408f3fae147ae148              // double 999.96000000000004
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_3:
	.xword	0x0000000000000000              // fp128 1
	.xword	0x3fff000000000000
.LCPI0_4:
	.xword	0x0000000000000000              // fp128 3
	.xword	0x4000800000000000
.LCPI0_5:
	.xword	0x0000000000000000              // fp128 0
	.xword	0x0000000000000000
	.text
	.globl	main
	.p2align	2
	.type	main,@function
main:                                   // @main
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #480
	.cfi_def_cfa_offset 480
	stp	d11, d10, [sp, #352]            // 16-byte Folded Spill
	stp	d9, d8, [sp, #368]              // 16-byte Folded Spill
	stp	x29, x30, [sp, #384]            // 16-byte Folded Spill
	stp	x28, x27, [sp, #400]            // 16-byte Folded Spill
	stp	x26, x25, [sp, #416]            // 16-byte Folded Spill
	stp	x24, x23, [sp, #432]            // 16-byte Folded Spill
	stp	x22, x21, [sp, #448]            // 16-byte Folded Spill
	stp	x20, x19, [sp, #464]            // 16-byte Folded Spill
	add	x29, sp, #384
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
	adrp	x8, .LCPI0_0
	mov	x24, xzr
	adrp	x26, main.in
	add	x26, x26, :lo12:main.in
	ldr	d8, [x8, :lo12:.LCPI0_0]
	adrp	x8, .LCPI0_1
	ldr	d9, [x8, :lo12:.LCPI0_1]
	adrp	x8, .LCPI0_2
	adrp	x22, .L.str.17
	add	x22, x22, :lo12:.L.str.17
	ldr	d10, [x8, :lo12:.LCPI0_2]
	adrp	x23, .L.str.23
	add	x23, x23, :lo12:.L.str.23
.LBB0_1:                                // =>This Loop Header: Depth=1
                                        //     Child Loop BB0_2 Depth 2
	adrp	x8, names
	add	x8, x8, :lo12:names
	ldr	x20, [x8, x24, lsl #3]
	adrp	x8, modes
	add	x8, x8, :lo12:modes
	ldr	w21, [x8, x24, lsl #2]
	mov	w0, w21
	bl	fesetround
	mov	w2, w0
	adrp	x0, .L.str.15
	add	x0, x0, :lo12:.L.str.15
	mov	x1, x20
	bl	printf
	bl	fegetround
	cmp	w0, w21
	adrp	x0, .L.str.16
	add	x0, x0, :lo12:.L.str.16
	cset	w1, eq
	bl	printf
	mov	x21, xzr
.LBB0_2:                                //   Parent Loop BB0_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	ldr	x20, [x26, x21]
	mov	x1, xzr
	mov	x0, x20
	bl	strtod
	mov	x0, x20
	mov	x1, xzr
	fmov	d11, d0
	bl	strtof
	fmov	x2, d11
	fmov	w3, s0
	mov	x0, x22
	mov	x1, x20
	bl	printf
	add	x21, x21, #8
	cmp	x21, #120
	b.ne	.LBB0_2
// %bb.3:                               //   in Loop: Header=BB0_1 Depth=1
	fmov	d0, #0.12500000
	fmov	d1, #0.12500000
	adrp	x19, .L.str.18
	add	x19, x19, :lo12:.L.str.18
	fmov	d2, #0.12500000
	fmov	d3, #0.12500000
	fmov	d4, #0.12500000
	mov	x0, x19
	bl	printf
	fmov	d0, #-0.12500000
	fmov	d1, #-0.12500000
	mov	x0, x19
	fmov	d2, #-0.12500000
	fmov	d3, #-0.12500000
	fmov	d4, #-0.12500000
	bl	printf
	fmov	d0, #2.50000000
	fmov	d1, #2.50000000
	mov	x0, x19
	fmov	d2, #2.50000000
	fmov	d3, #2.50000000
	fmov	d4, #2.50000000
	bl	printf
	fmov	d0, #-2.50000000
	fmov	d1, #-2.50000000
	mov	x0, x19
	fmov	d2, #-2.50000000
	fmov	d3, #-2.50000000
	fmov	d4, #-2.50000000
	bl	printf
	fmov	d0, d8
	fmov	d1, d8
	mov	x0, x19
	fmov	d2, d8
	fmov	d3, d8
	fmov	d4, d8
	bl	printf
	fmov	d0, d9
	fmov	d1, d9
	mov	x0, x19
	fmov	d2, d9
	fmov	d3, d9
	fmov	d4, d9
	bl	printf
	fmov	d0, d10
	fmov	d1, d10
	mov	x0, x19
	fmov	d2, d10
	fmov	d3, d10
	fmov	d4, d10
	bl	printf
	fmov	d0, #12.00000000
	fmov	d1, #12.00000000
	mov	x0, x19
	fmov	d2, #12.00000000
	fmov	d3, #12.00000000
	fmov	d4, #12.00000000
	bl	printf
	mov	w0, #31                         // =0x1f
	bl	feclearexcept
	adrp	x19, .L.str.2
	add	x19, x19, :lo12:.L.str.2
	mov	x1, xzr
	mov	x0, x19
	bl	strtod
	mov	w0, #31                         // =0x1f
	bl	fetestexcept
	tst	w0, #0x1
	adrp	x20, .L.str.36
	add	x20, x20, :lo12:.L.str.36
	csel	x2, x23, x20, eq
	tst	w0, #0x2
	adrp	x21, .L.str.37
	add	x21, x21, :lo12:.L.str.37
	adrp	x27, .L.str.38
	add	x27, x27, :lo12:.L.str.38
	csel	x3, x23, x21, eq
	tst	w0, #0x4
	adrp	x28, .L.str.39
	add	x28, x28, :lo12:.L.str.39
	csel	x4, x23, x27, eq
	tst	w0, #0x8
	csel	x5, x23, x28, eq
	tst	w0, #0x10
	adrp	x25, .L.str.40
	add	x25, x25, :lo12:.L.str.40
	adrp	x28, .L.str.35
	add	x28, x28, :lo12:.L.str.35
	csel	x6, x23, x25, eq
	mov	x0, x28
	mov	x1, x19
	bl	printf
	mov	w0, #31                         // =0x1f
	bl	feclearexcept
	adrp	x19, .L.str
	add	x19, x19, :lo12:.L.str
	mov	x1, xzr
	mov	x0, x19
	bl	strtod
	mov	w0, #31                         // =0x1f
	bl	fetestexcept
	tst	w0, #0x1
	adrp	x21, .L.str.36
	add	x21, x21, :lo12:.L.str.36
	csel	x2, x23, x21, eq
	tst	w0, #0x2
	adrp	x25, .L.str.37
	add	x25, x25, :lo12:.L.str.37
	adrp	x20, .L.str.39
	add	x20, x20, :lo12:.L.str.39
	csel	x3, x23, x25, eq
	tst	w0, #0x4
	mov	x1, x19
	csel	x4, x23, x27, eq
	tst	w0, #0x8
	adrp	x27, .L.str.40
	add	x27, x27, :lo12:.L.str.40
	csel	x5, x23, x20, eq
	tst	w0, #0x10
	csel	x6, x23, x27, eq
	mov	x0, x28
	bl	printf
	mov	w0, #31                         // =0x1f
	bl	feclearexcept
	adrp	x19, .L.str.19
	add	x19, x19, :lo12:.L.str.19
	mov	x1, xzr
	mov	x0, x19
	bl	strtod
	mov	w0, #31                         // =0x1f
	bl	fetestexcept
	tst	w0, #0x1
	adrp	x8, .L.str.38
	add	x8, x8, :lo12:.L.str.38
	csel	x2, x23, x21, eq
	tst	w0, #0x2
	mov	x1, x19
	csel	x3, x23, x25, eq
	tst	w0, #0x4
	csel	x4, x23, x8, eq
	tst	w0, #0x8
	csel	x5, x23, x20, eq
	tst	w0, #0x10
	mov	x0, x28
	csel	x6, x23, x27, eq
	bl	printf
	mov	w0, #31                         // =0x1f
	bl	feclearexcept
	adrp	x19, .L.str.20
	add	x19, x19, :lo12:.L.str.20
	mov	x1, xzr
	mov	x0, x19
	bl	strtod
	mov	w0, #31                         // =0x1f
	bl	fetestexcept
	tst	w0, #0x1
	adrp	x8, .L.str.38
	add	x8, x8, :lo12:.L.str.38
	csel	x2, x23, x21, eq
	tst	w0, #0x2
	mov	x1, x19
	csel	x3, x23, x25, eq
	tst	w0, #0x4
	csel	x4, x23, x8, eq
	tst	w0, #0x8
	csel	x5, x23, x20, eq
	tst	w0, #0x10
	mov	x0, x28
	csel	x6, x23, x27, eq
	bl	printf
	mov	w0, #31                         // =0x1f
	bl	feclearexcept
	add	x24, x24, #1
	cmp	x24, #4
	b.ne	.LBB0_1
// %bb.4:
	mov	w0, wzr
	bl	fesetround
	mov	w0, #5                          // =0x5
	bl	fesetround
	cmp	w0, #0
	adrp	x20, .L.str.21
	add	x20, x20, :lo12:.L.str.21
	cset	w1, ne
	mov	x0, x20
	bl	printf
	adrp	x19, .L.str.23
	add	x19, x19, :lo12:.L.str.23
	mov	x0, x19
	bl	nan
	adrp	x0, .L.str.24
	add	x0, x0, :lo12:.L.str.24
	fmov	x21, d0
	bl	nan
	adrp	x0, .L.str.25
	add	x0, x0, :lo12:.L.str.25
	fmov	x22, d0
	bl	nanf
	fmov	w3, s0
	adrp	x0, .L.str.22
	add	x0, x0, :lo12:.L.str.22
	mov	x1, x21
	mov	x2, x22
	bl	printf
	mov	w0, #3                          // =0x3
	bl	feraiseexcept
	add	x0, sp, #128
	mov	w1, #2                          // =0x2
	bl	fegetexceptflag
	mov	w0, #31                         // =0x1f
	bl	fetestexcept
	tst	w0, #0x1
	adrp	x22, .L.str.36
	add	x22, x22, :lo12:.L.str.36
	csel	x2, x19, x22, eq
	tst	w0, #0x2
	adrp	x23, .L.str.37
	add	x23, x23, :lo12:.L.str.37
	adrp	x24, .L.str.38
	add	x24, x24, :lo12:.L.str.38
	csel	x3, x19, x23, eq
	tst	w0, #0x4
	adrp	x25, .L.str.39
	add	x25, x25, :lo12:.L.str.39
	csel	x4, x19, x24, eq
	tst	w0, #0x8
	csel	x5, x19, x25, eq
	tst	w0, #0x10
	adrp	x26, .L.str.40
	add	x26, x26, :lo12:.L.str.40
	adrp	x21, .L.str.35
	add	x21, x21, :lo12:.L.str.35
	csel	x6, x19, x26, eq
	adrp	x1, .L.str.26
	add	x1, x1, :lo12:.L.str.26
	mov	x0, x21
	bl	printf
	mov	w0, #31                         // =0x1f
	bl	feclearexcept
	add	x0, sp, #128
	mov	w1, #3                          // =0x3
	bl	fesetexceptflag
	mov	w0, #31                         // =0x1f
	bl	fetestexcept
	tst	w0, #0x1
	adrp	x1, .L.str.27
	add	x1, x1, :lo12:.L.str.27
	csel	x2, x19, x22, eq
	tst	w0, #0x2
	csel	x3, x19, x23, eq
	tst	w0, #0x4
	csel	x4, x19, x24, eq
	tst	w0, #0x8
	csel	x5, x19, x25, eq
	tst	w0, #0x10
	mov	x0, x21
	csel	x6, x19, x26, eq
	bl	printf
	mov	w0, #31                         // =0x1f
	bl	feclearexcept
	mov	w0, #20                         // =0x14
	bl	feraiseexcept
	mov	w0, #4194304                    // =0x400000
	bl	fesetround
	add	x0, sp, #144
	bl	feholdexcept
	mov	w0, #31                         // =0x1f
	bl	fetestexcept
	tst	w0, #0x1
	adrp	x1, .L.str.28
	add	x1, x1, :lo12:.L.str.28
	csel	x2, x19, x22, eq
	tst	w0, #0x2
	csel	x3, x19, x23, eq
	tst	w0, #0x4
	csel	x4, x19, x24, eq
	tst	w0, #0x8
	csel	x5, x19, x25, eq
	tst	w0, #0x10
	mov	x0, x21
	csel	x6, x19, x26, eq
	bl	printf
	mov	w0, #31                         // =0x1f
	bl	feclearexcept
	mov	w0, #2                          // =0x2
	bl	feraiseexcept
	mov	w0, #8388608                    // =0x800000
	bl	fesetround
	add	x0, sp, #144
	bl	feupdateenv
	bl	fegetround
	cmp	w0, #1024, lsl #12              // =4194304
	mov	x0, x20
	cset	w1, eq
	bl	printf
	mov	w0, #31                         // =0x1f
	bl	fetestexcept
	tst	w0, #0x1
	adrp	x1, .L.str.29
	add	x1, x1, :lo12:.L.str.29
	csel	x2, x19, x22, eq
	tst	w0, #0x2
	csel	x3, x19, x23, eq
	tst	w0, #0x4
	csel	x4, x19, x24, eq
	tst	w0, #0x8
	csel	x5, x19, x25, eq
	tst	w0, #0x10
	mov	x0, x21
	csel	x6, x19, x26, eq
	bl	printf
	mov	w0, #31                         // =0x1f
	bl	feclearexcept
	add	x0, sp, #144
	bl	fegetenv
	mov	x0, #-1                         // =0xffffffffffffffff
	bl	fesetenv
	bl	fegetround
	cmp	w0, #0
	mov	x0, x20
	cset	w1, eq
	bl	printf
	add	x0, sp, #144
	bl	fesetenv
	bl	fegetround
	cmp	w0, #1024, lsl #12              // =4194304
	mov	x0, x20
	cset	w1, eq
	bl	printf
	mov	w0, #31                         // =0x1f
	bl	fetestexcept
	tst	w0, #0x1
	adrp	x1, .L.str.30
	add	x1, x1, :lo12:.L.str.30
	csel	x2, x19, x22, eq
	tst	w0, #0x2
	csel	x3, x19, x23, eq
	tst	w0, #0x4
	csel	x4, x19, x24, eq
	tst	w0, #0x8
	csel	x5, x19, x25, eq
	tst	w0, #0x10
	mov	x0, x21
	csel	x6, x19, x26, eq
	bl	printf
	mov	w0, #31                         // =0x1f
	bl	feclearexcept
	adrp	x8, .LCPI0_3
	adrp	x9, .LCPI0_4
	mov	w0, wzr
	ldr	q0, [x8, :lo12:.LCPI0_3]
	adrp	x8, .LCPI0_5
	ldr	q1, [x9, :lo12:.LCPI0_4]
	ldr	q2, [x8, :lo12:.LCPI0_5]
	stur	q0, [x29, #-64]
	stur	q1, [x29, #-80]
	stur	q2, [x29, #-96]
	bl	fesetround
	ldur	q0, [x29, #-64]
	ldur	q1, [x29, #-80]
	bl	__divtf3
	stur	q0, [x29, #-128]
	ldur	q0, [x29, #-64]
	ldur	q1, [x29, #-64]
	bl	__subtf3
	stur	q0, [x29, #-112]
	adrp	x20, .L.str.41
	add	x20, x20, :lo12:.L.str.41
	ldur	q0, [x29, #-112]
	mov	x0, x20
	str	q0, [sp, #112]
	ldr	x8, [sp, #120]
	lsr	x1, x8, #63
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	mov	w0, #8388608                    // =0x800000
	bl	fesetround
	ldur	q0, [x29, #-64]
	ldur	q1, [x29, #-80]
	bl	__divtf3
	stur	q0, [x29, #-144]
	ldur	q0, [x29, #-64]
	ldur	q1, [x29, #-64]
	bl	__subtf3
	stur	q0, [x29, #-112]
	mov	x0, x20
	ldur	q0, [x29, #-112]
	str	q0, [sp, #96]
	ldr	x8, [sp, #104]
	lsr	x1, x8, #63
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	mov	w0, #4194304                    // =0x400000
	bl	fesetround
	ldur	q0, [x29, #-64]
	ldur	q1, [x29, #-80]
	bl	__divtf3
	stur	q0, [x29, #-160]
	ldur	q0, [x29, #-64]
	ldur	q1, [x29, #-64]
	bl	__subtf3
	stur	q0, [x29, #-112]
	mov	x0, x20
	ldur	q0, [x29, #-112]
	str	q0, [sp, #80]
	ldr	x8, [sp, #88]
	lsr	x1, x8, #63
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	mov	w0, #12582912                   // =0xc00000
	bl	fesetround
	ldur	q0, [x29, #-64]
	ldur	q1, [x29, #-80]
	bl	__divtf3
	stur	q0, [x29, #-176]
	ldur	q0, [x29, #-64]
	ldur	q1, [x29, #-64]
	bl	__subtf3
	stur	q0, [x29, #-112]
	mov	x0, x20
	ldur	q0, [x29, #-112]
	str	q0, [sp, #64]
	ldr	x8, [sp, #72]
	lsr	x1, x8, #63
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	mov	w0, wzr
	bl	fesetround
	ldur	q2, [x29, #-144]
	ldur	q0, [x29, #-160]
	stp	q0, q2, [sp, #32]               // 32-byte Folded Spill
	ldur	q2, [x29, #-176]
	ldur	q0, [x29, #-144]
	stp	q0, q2, [sp]                    // 32-byte Folded Spill
	ldur	q0, [x29, #-128]
	ldur	q1, [x29, #-144]
	bl	__eqtf2
	cbnz	w0, .LBB0_6
// %bb.5:
	mov	w20, #1                         // =0x1
	b	.LBB0_7
.LBB0_6:
	ldur	q0, [x29, #-128]
	ldur	q1, [x29, #-160]
	bl	__eqtf2
	cmp	w0, #0
	cset	w20, eq
.LBB0_7:
	ldp	q1, q0, [sp]                    // 32-byte Folded Reload
	bl	__eqtf2
	ldp	q1, q0, [sp, #32]               // 32-byte Folded Reload
	cmp	w0, #0
	cset	w21, eq
	bl	__lttf2
	cmp	w0, #0
	adrp	x0, .L.str.42
	add	x0, x0, :lo12:.L.str.42
	cset	w1, lt
	mov	w2, w21
	mov	w3, w20
	bl	printf
	mov	w0, #31                         // =0x1f
	bl	fetestexcept
	tst	w0, #0x1
	adrp	x21, .L.str.36
	add	x21, x21, :lo12:.L.str.36
	csel	x2, x19, x21, eq
	tst	w0, #0x2
	adrp	x22, .L.str.37
	add	x22, x22, :lo12:.L.str.37
	adrp	x23, .L.str.38
	add	x23, x23, :lo12:.L.str.38
	csel	x3, x19, x22, eq
	tst	w0, #0x4
	adrp	x24, .L.str.39
	add	x24, x24, :lo12:.L.str.39
	csel	x4, x19, x23, eq
	tst	w0, #0x8
	csel	x5, x19, x24, eq
	tst	w0, #0x10
	adrp	x25, .L.str.40
	add	x25, x25, :lo12:.L.str.40
	adrp	x20, .L.str.35
	add	x20, x20, :lo12:.L.str.35
	csel	x6, x19, x25, eq
	adrp	x1, .L.str.43
	add	x1, x1, :lo12:.L.str.43
	mov	x0, x20
	bl	printf
	mov	w0, #31                         // =0x1f
	bl	feclearexcept
	ldur	q0, [x29, #-64]
	ldur	q1, [x29, #-96]
	bl	__divtf3
	mov	w0, #31                         // =0x1f
	stur	q0, [x29, #-112]
	bl	fetestexcept
	tst	w0, #0x1
	adrp	x1, .L.str.44
	add	x1, x1, :lo12:.L.str.44
	csel	x2, x19, x21, eq
	tst	w0, #0x2
	csel	x3, x19, x22, eq
	tst	w0, #0x4
	csel	x4, x19, x23, eq
	tst	w0, #0x8
	csel	x5, x19, x24, eq
	tst	w0, #0x10
	mov	x0, x20
	csel	x6, x19, x25, eq
	bl	printf
	mov	w0, #31                         // =0x1f
	bl	feclearexcept
	ldur	q0, [x29, #-96]
	ldur	q1, [x29, #-96]
	bl	__divtf3
	mov	w0, #31                         // =0x1f
	stur	q0, [x29, #-112]
	bl	fetestexcept
	tst	w0, #0x1
	adrp	x1, .L.str.45
	add	x1, x1, :lo12:.L.str.45
	csel	x2, x19, x21, eq
	tst	w0, #0x2
	csel	x3, x19, x22, eq
	tst	w0, #0x4
	csel	x4, x19, x23, eq
	tst	w0, #0x8
	csel	x5, x19, x24, eq
	tst	w0, #0x10
	mov	x0, x20
	csel	x6, x19, x25, eq
	bl	printf
	mov	w0, #31                         // =0x1f
	bl	feclearexcept
	ldur	q0, [x29, #-64]
	ldur	q1, [x29, #-80]
	bl	__addtf3
	mov	w0, #31                         // =0x1f
	stur	q0, [x29, #-112]
	bl	fetestexcept
	tst	w0, #0x1
	adrp	x1, .L.str.46
	add	x1, x1, :lo12:.L.str.46
	csel	x2, x19, x21, eq
	tst	w0, #0x2
	csel	x3, x19, x22, eq
	tst	w0, #0x4
	csel	x4, x19, x23, eq
	tst	w0, #0x8
	csel	x5, x19, x24, eq
	tst	w0, #0x10
	mov	x0, x20
	csel	x6, x19, x25, eq
	bl	printf
	mov	w0, #31                         // =0x1f
	bl	feclearexcept
	mov	w0, wzr
	.cfi_def_cfa wsp, 480
	ldp	x20, x19, [sp, #464]            // 16-byte Folded Reload
	ldp	x22, x21, [sp, #448]            // 16-byte Folded Reload
	ldp	x24, x23, [sp, #432]            // 16-byte Folded Reload
	ldp	x26, x25, [sp, #416]            // 16-byte Folded Reload
	ldp	x28, x27, [sp, #400]            // 16-byte Folded Reload
	ldp	x29, x30, [sp, #384]            // 16-byte Folded Reload
	ldp	d9, d8, [sp, #368]              // 16-byte Folded Reload
	ldp	d11, d10, [sp, #352]            // 16-byte Folded Reload
	add	sp, sp, #480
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
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cfi_endproc
                                        // -- End function
	.type	main.in,@object                 // @main.in
	.section	.rodata,"a",@progbits
	.p2align	3, 0x0
main.in:
	.xword	.L.str
	.xword	.L.str.1
	.xword	.L.str.2
	.xword	.L.str.3
	.xword	.L.str.4
	.xword	.L.str.5
	.xword	.L.str.6
	.xword	.L.str.7
	.xword	.L.str.8
	.xword	.L.str.9
	.xword	.L.str.10
	.xword	.L.str.11
	.xword	.L.str.12
	.xword	.L.str.13
	.xword	.L.str.14
	.size	main.in, 120

	.type	.L.str,@object                  // @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"0.1"
	.size	.L.str, 4

	.type	.L.str.1,@object                // @.str.1
.L.str.1:
	.asciz	"-0.1"
	.size	.L.str.1, 5

	.type	.L.str.2,@object                // @.str.2
.L.str.2:
	.asciz	"0.5"
	.size	.L.str.2, 4

	.type	.L.str.3,@object                // @.str.3
.L.str.3:
	.asciz	"1e400"
	.size	.L.str.3, 6

	.type	.L.str.4,@object                // @.str.4
.L.str.4:
	.asciz	"-1e400"
	.size	.L.str.4, 7

	.type	.L.str.5,@object                // @.str.5
.L.str.5:
	.asciz	"1e-400"
	.size	.L.str.5, 7

	.type	.L.str.6,@object                // @.str.6
.L.str.6:
	.asciz	"-1e-400"
	.size	.L.str.6, 8

	.type	.L.str.7,@object                // @.str.7
.L.str.7:
	.asciz	"1e-310"
	.size	.L.str.7, 7

	.type	.L.str.8,@object                // @.str.8
.L.str.8:
	.asciz	"3.5e38"
	.size	.L.str.8, 7

	.type	.L.str.9,@object                // @.str.9
.L.str.9:
	.asciz	"16777217"
	.size	.L.str.9, 9

	.type	.L.str.10,@object               // @.str.10
.L.str.10:
	.asciz	"9007199254740993"
	.size	.L.str.10, 17

	.type	.L.str.11,@object               // @.str.11
.L.str.11:
	.asciz	"nan(123)"
	.size	.L.str.11, 9

	.type	.L.str.12,@object               // @.str.12
.L.str.12:
	.asciz	"-nan(0x7ffff)"
	.size	.L.str.12, 14

	.type	.L.str.13,@object               // @.str.13
.L.str.13:
	.asciz	"nan(077)"
	.size	.L.str.13, 9

	.type	.L.str.14,@object               // @.str.14
.L.str.14:
	.asciz	"nan(12z)"
	.size	.L.str.14, 9

	.type	.L.str.15,@object               // @.str.15
.L.str.15:
	.asciz	"%s %d"
	.size	.L.str.15, 6

	.type	names,@object                   // @names
	.section	.rodata,"a",@progbits
	.p2align	3, 0x0
names:
	.xword	.L.str.31
	.xword	.L.str.32
	.xword	.L.str.33
	.xword	.L.str.34
	.size	names, 32

	.type	modes,@object                   // @modes
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	2, 0x0
modes:
	.word	0                               // 0x0
	.word	8388608                         // 0x800000
	.word	4194304                         // 0x400000
	.word	12582912                        // 0xc00000
	.size	modes, 16

	.type	.L.str.16,@object               // @.str.16
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.16:
	.asciz	" %d\n"
	.size	.L.str.16, 5

	.type	.L.str.17,@object               // @.str.17
.L.str.17:
	.asciz	"%s %016llx %08x\n"
	.size	.L.str.17, 17

	.type	.L.str.18,@object               // @.str.18
.L.str.18:
	.asciz	"%.2f %.0f %.1e %.3g %.0a\n"
	.size	.L.str.18, 26

	.type	.L.str.19,@object               // @.str.19
.L.str.19:
	.asciz	"1e999"
	.size	.L.str.19, 6

	.type	.L.str.20,@object               // @.str.20
.L.str.20:
	.asciz	"1e-999"
	.size	.L.str.20, 7

	.type	.L.str.21,@object               // @.str.21
.L.str.21:
	.asciz	"%d\n"
	.size	.L.str.21, 4

	.type	.L.str.22,@object               // @.str.22
.L.str.22:
	.asciz	"%016llx %016llx %08x\n"
	.size	.L.str.22, 22

	.type	.L.str.23,@object               // @.str.23
.L.str.23:
	.zero	1
	.size	.L.str.23, 1

	.type	.L.str.24,@object               // @.str.24
.L.str.24:
	.asciz	"0x55"
	.size	.L.str.24, 5

	.type	.L.str.25,@object               // @.str.25
.L.str.25:
	.asciz	"9"
	.size	.L.str.25, 2

	.type	.L.str.26,@object               // @.str.26
.L.str.26:
	.asciz	"raised"
	.size	.L.str.26, 7

	.type	.L.str.27,@object               // @.str.27
.L.str.27:
	.asciz	"set"
	.size	.L.str.27, 4

	.type	.L.str.28,@object               // @.str.28
.L.str.28:
	.asciz	"held"
	.size	.L.str.28, 5

	.type	.L.str.29,@object               // @.str.29
.L.str.29:
	.asciz	"updated"
	.size	.L.str.29, 8

	.type	.L.str.30,@object               // @.str.30
.L.str.30:
	.asciz	"done"
	.size	.L.str.30, 5

	.type	.L.str.31,@object               // @.str.31
.L.str.31:
	.asciz	"nearest"
	.size	.L.str.31, 8

	.type	.L.str.32,@object               // @.str.32
.L.str.32:
	.asciz	"down"
	.size	.L.str.32, 5

	.type	.L.str.33,@object               // @.str.33
.L.str.33:
	.asciz	"up"
	.size	.L.str.33, 3

	.type	.L.str.34,@object               // @.str.34
.L.str.34:
	.asciz	"zero"
	.size	.L.str.34, 5

	.type	.L.str.35,@object               // @.str.35
.L.str.35:
	.asciz	"%s:%s%s%s%s%s\n"
	.size	.L.str.35, 15

	.type	.L.str.36,@object               // @.str.36
.L.str.36:
	.asciz	" invalid"
	.size	.L.str.36, 9

	.type	.L.str.37,@object               // @.str.37
.L.str.37:
	.asciz	" by zero"
	.size	.L.str.37, 9

	.type	.L.str.38,@object               // @.str.38
.L.str.38:
	.asciz	" overflow"
	.size	.L.str.38, 10

	.type	.L.str.39,@object               // @.str.39
.L.str.39:
	.asciz	" underflow"
	.size	.L.str.39, 11

	.type	.L.str.40,@object               // @.str.40
.L.str.40:
	.asciz	" inexact"
	.size	.L.str.40, 9

	.type	.L.str.41,@object               // @.str.41
.L.str.41:
	.asciz	"%d"
	.size	.L.str.41, 3

	.type	.L.str.42,@object               // @.str.42
.L.str.42:
	.asciz	" %d %d %d\n"
	.size	.L.str.42, 11

	.type	.L.str.43,@object               // @.str.43
.L.str.43:
	.asciz	"a third"
	.size	.L.str.43, 8

	.type	.L.str.44,@object               // @.str.44
.L.str.44:
	.asciz	"over 0"
	.size	.L.str.44, 7

	.type	.L.str.45,@object               // @.str.45
.L.str.45:
	.asciz	"0 / 0"
	.size	.L.str.45, 6

	.type	.L.str.46,@object               // @.str.46
.L.str.46:
	.asciz	"exact"
	.size	.L.str.46, 6

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
