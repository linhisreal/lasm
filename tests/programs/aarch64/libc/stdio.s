	.text
	.file	"stdio.c"
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3, 0x0                          // -- Begin function main
.LCPI0_0:
	.xword	0x3fb999999999999a              // double 0.10000000000000001
.LCPI0_1:
	.xword	0x4202a05f20000000              // double 1.0E+10
.LCPI0_2:
	.xword	0x419d6f3454800000              // double 123456789.125
.LCPI0_3:
	.xword	0x3ee4f8b588e368f1              // double 1.0000000000000001E-5
.LCPI0_4:
	.xword	0x44dfe185ca57c517              // double 6.0221407599999999E+23
.LCPI0_5:
	.xword	0x3f1a36e2eb1c432d              // double 1.0E-4
.LCPI0_6:
	.xword	0x4023fd70a3d70a3d              // double 9.9949999999999992
.LCPI0_7:
	.xword	0x400921f9f01b866e              // double 3.1415899999999999
	.text
	.globl	main
	.p2align	2
	.type	main,@function
main:                                   // @main
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #272
	.cfi_def_cfa_offset 272
	stp	d15, d14, [sp, #160]            // 16-byte Folded Spill
	stp	d13, d12, [sp, #176]            // 16-byte Folded Spill
	stp	d11, d10, [sp, #192]            // 16-byte Folded Spill
	stp	d9, d8, [sp, #208]              // 16-byte Folded Spill
	stp	x29, x30, [sp, #224]            // 16-byte Folded Spill
	stp	x28, x21, [sp, #240]            // 16-byte Folded Spill
	stp	x20, x19, [sp, #256]            // 16-byte Folded Spill
	add	x29, sp, #224
	.cfi_def_cfa w29, 48
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -24
	.cfi_offset w28, -32
	.cfi_offset w30, -40
	.cfi_offset w29, -48
	.cfi_offset b8, -56
	.cfi_offset b9, -64
	.cfi_offset b10, -72
	.cfi_offset b11, -80
	.cfi_offset b12, -88
	.cfi_offset b13, -96
	.cfi_offset b14, -104
	.cfi_offset b15, -112
	mov	x20, xzr
	adrp	x21, main.ints
	add	x21, x21, :lo12:main.ints
.LBB0_1:                                // =>This Inner Loop Header: Depth=1
	ldr	x19, [x21, x20]
	mov	w1, wzr
	mov	x0, x19
	bl	printf
	mov	x0, x19
	mov	w1, #1                          // =0x1
	bl	printf
	mov	x0, x19
	mov	w1, #-1                         // =0xffffffff
	bl	printf
	mov	x0, x19
	mov	w1, #42                         // =0x2a
	bl	printf
	mov	x0, x19
	mov	w1, #-12345                     // =0xffffcfc7
	bl	printf
	mov	x0, x19
	mov	w1, #2147483647                 // =0x7fffffff
	bl	printf
	mov	x0, x19
	mov	w1, #-2147483648                // =0x80000000
	bl	printf
	mov	w0, #10                         // =0xa
	bl	putchar
	add	x20, x20, #8
	cmp	x20, #112
	b.ne	.LBB0_1
// %bb.2:
	adrp	x9, .LCPI0_0
	mov	x8, #-9223372036854775808       // =0x8000000000000000
	mov	x20, xzr
	ldr	d0, [x9, :lo12:.LCPI0_0]
	str	x8, [sp, #80]                   // 8-byte Folded Spill
	mov	x8, #6148914691236517205        // =0x5555555555555555
	adrp	x9, .LCPI0_1
	movk	x8, #49109, lsl #48
	adrp	x21, main.floats
	add	x21, x21, :lo12:main.floats
	str	d0, [sp, #72]                   // 8-byte Folded Spill
	ldr	d0, [x9, :lo12:.LCPI0_1]
	str	x8, [sp, #64]                   // 8-byte Folded Spill
	adrp	x8, .LCPI0_2
	adrp	x9, .LCPI0_4
	str	d0, [sp, #56]                   // 8-byte Folded Spill
	ldr	d0, [x8, :lo12:.LCPI0_2]
	adrp	x8, .LCPI0_3
	ldr	d14, [x9, :lo12:.LCPI0_4]
	mov	x9, #9218868437227405312        // =0x7ff0000000000000
	str	d0, [sp, #48]                   // 8-byte Folded Spill
	ldr	d0, [x8, :lo12:.LCPI0_3]
	mov	x8, #1                          // =0x1
	fmov	d15, x8
	mov	x8, #9218868437227405311        // =0x7fefffffffffffff
	fmov	d9, x9
	fmov	d8, x8
	mov	x8, #-4503599627370496          // =0xfff0000000000000
	adrp	x9, .LCPI0_6
	fmov	d10, x8
	adrp	x8, .LCPI0_5
	ldr	d12, [x9, :lo12:.LCPI0_6]
	ldr	d11, [x8, :lo12:.LCPI0_5]
	mov	x8, #145680995713024            // =0x847f00000000
	str	d0, [sp, #40]                   // 8-byte Folded Spill
	movk	x8, #16686, lsl #48
	fmov	d13, x8
.LBB0_3:                                // =>This Inner Loop Header: Depth=1
	movi	d0, #0000000000000000
	ldr	x19, [x21, x20]
	mov	x0, x19
	bl	printf
	ldr	d0, [sp, #80]                   // 8-byte Folded Reload
	mov	x0, x19
	bl	printf
	fmov	d0, #1.00000000
	mov	x0, x19
	bl	printf
	ldr	d0, [sp, #72]                   // 8-byte Folded Reload
	mov	x0, x19
	bl	printf
	fmov	d0, #2.50000000
	mov	x0, x19
	bl	printf
	fmov	d0, #3.50000000
	mov	x0, x19
	bl	printf
	ldr	d0, [sp, #64]                   // 8-byte Folded Reload
	mov	x0, x19
	bl	printf
	ldr	d0, [sp, #56]                   // 8-byte Folded Reload
	mov	x0, x19
	bl	printf
	ldr	d0, [sp, #48]                   // 8-byte Folded Reload
	mov	x0, x19
	bl	printf
	ldr	d0, [sp, #40]                   // 8-byte Folded Reload
	mov	x0, x19
	bl	printf
	fmov	d0, d14
	mov	x0, x19
	bl	printf
	fmov	d0, d15
	mov	x0, x19
	bl	printf
	fmov	d0, d8
	mov	x0, x19
	bl	printf
	fmov	d0, d9
	mov	x0, x19
	bl	printf
	fmov	d0, d10
	mov	x0, x19
	bl	printf
	fmov	d0, d11
	mov	x0, x19
	bl	printf
	fmov	d0, d13
	mov	x0, x19
	bl	printf
	fmov	d0, d12
	mov	x0, x19
	bl	printf
	mov	w0, #10                         // =0xa
	bl	putchar
	add	x20, x20, #8
	cmp	x20, #112
	b.ne	.LBB0_3
// %bb.4:
	mov	x3, #52719                      // =0xcdef
	adrp	x0, .L.str.28
	add	x0, x0, :lo12:.L.str.28
	movk	x3, #35243, lsl #16
	mov	x1, #-9223372036854775808       // =0x8000000000000000
	mov	x2, #-1                         // =0xffffffffffffffff
	movk	x3, #17767, lsl #32
	mov	w4, #77                         // =0x4d
	mov	w5, #88                         // =0x58
	movk	x3, #291, lsl #48
	mov	w6, #4660                       // =0x1234
	bl	printf
	mov	w9, #7                          // =0x7
	mov	w8, #2                          // =0x2
	adrp	x1, .L.str.30
	add	x1, x1, :lo12:.L.str.30
	str	w9, [sp, #8]
	adrp	x9, .LCPI0_7
	ldr	d0, [x9, :lo12:.LCPI0_7]
	str	w8, [sp, #16]
	mov	w8, #5                          // =0x5
	adrp	x0, .L.str.29
	add	x0, x0, :lo12:.L.str.29
	mov	x2, x1
	mov	x3, x1
	mov	x4, x1
	mov	w5, #120                        // =0x78
	mov	w6, #5                          // =0x5
	mov	w7, #7                          // =0x7
	str	w8, [sp]
	bl	printf
	mov	x8, #4622100592565682176        // =0x4025000000000000
	fmov	d0, #1.50000000
	fmov	d1, #2.50000000
	fmov	d2, #3.50000000
	fmov	d3, #4.50000000
	str	x8, [sp, #32]
	fmov	d4, #5.50000000
	fmov	d5, #6.50000000
	mov	x8, #4621537642612260864        // =0x4023000000000000
	fmov	d6, #7.50000000
	fmov	d7, #8.50000000
	mov	w9, #10                         // =0xa
	mov	w10, #9                         // =0x9
	str	x8, [sp, #16]
	adrp	x0, .L.str.31
	add	x0, x0, :lo12:.L.str.31
	mov	w8, #8                          // =0x8
	mov	w1, #1                          // =0x1
	mov	w2, #2                          // =0x2
	mov	w3, #3                          // =0x3
	mov	w4, #4                          // =0x4
	mov	w5, #5                          // =0x5
	mov	w6, #6                          // =0x6
	mov	w7, #7                          // =0x7
	str	w9, [sp, #24]
	str	w10, [sp, #8]
	str	w8, [sp]
	bl	printf
	mov	w3, #54919                      // =0xd687
	adrp	x1, .L.str.32
	add	x1, x1, :lo12:.L.str.32
	adrp	x2, .L.str.33
	add	x2, x2, :lo12:.L.str.33
	add	x0, sp, #96
	movk	w3, #18, lsl #16
	bl	rest
	adrp	x1, .L.str.34
	add	x1, x1, :lo12:.L.str.34
	add	x0, sp, #96
	mov	w2, #5                          // =0x5
	bl	rest
	adrp	x0, .L.str.35
	add	x0, x0, :lo12:.L.str.35
	mov	w1, #7                          // =0x7
	bl	printf
	adrp	x0, .L.str.38
	add	x0, x0, :lo12:.L.str.38
	add	x1, sp, #92
	bl	printf
	ldr	w1, [sp, #92]
	adrp	x0, .L.str.39
	add	x0, x0, :lo12:.L.str.39
	bl	printf
	adrp	x0, .L.str.40
	add	x0, x0, :lo12:.L.str.40
	bl	puts
	mov	w0, wzr
	.cfi_def_cfa wsp, 272
	ldp	x20, x19, [sp, #256]            // 16-byte Folded Reload
	ldp	x28, x21, [sp, #240]            // 16-byte Folded Reload
	ldp	x29, x30, [sp, #224]            // 16-byte Folded Reload
	ldp	d9, d8, [sp, #208]              // 16-byte Folded Reload
	ldp	d11, d10, [sp, #192]            // 16-byte Folded Reload
	ldp	d13, d12, [sp, #176]            // 16-byte Folded Reload
	ldp	d15, d14, [sp, #160]            // 16-byte Folded Reload
	add	sp, sp, #272
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w28
	.cfi_restore w30
	.cfi_restore w29
	.cfi_restore b8
	.cfi_restore b9
	.cfi_restore b10
	.cfi_restore b11
	.cfi_restore b12
	.cfi_restore b13
	.cfi_restore b14
	.cfi_restore b15
	ret
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function rest
	.type	rest,@function
rest:                                   // @rest
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #272
	.cfi_def_cfa_offset 272
	stp	x29, x30, [sp, #240]            // 16-byte Folded Spill
	stp	x28, x19, [sp, #256]            // 16-byte Folded Spill
	add	x29, sp, #240
	.cfi_def_cfa w29, 32
	.cfi_offset w19, -8
	.cfi_offset w28, -16
	.cfi_offset w30, -24
	.cfi_offset w29, -32
	mov	x9, #-48                        // =0xffffffffffffffd0
	mov	x10, sp
	sub	x11, x29, #112
	movk	x9, #65408, lsl #32
	add	x10, x10, #128
	mov	x8, x1
	stp	x10, x9, [x29, #-16]
	add	x9, x11, #48
	add	x10, x29, #32
	stp	x10, x9, [x29, #-32]
	mov	w1, #12                         // =0xc
	mov	x19, x0
	stp	x2, x3, [x29, #-112]
	sub	x3, x29, #64
	mov	x2, x8
	stp	q0, q1, [sp]
	ldur	q0, [x29, #-32]
	ldur	q1, [x29, #-16]
	stp	x4, x5, [x29, #-96]
	stp	x6, x7, [x29, #-80]
	stp	q2, q3, [sp, #32]
	stp	q4, q5, [sp, #64]
	stp	q6, q7, [sp, #96]
	stp	q0, q1, [x29, #-64]
	bl	vsnprintf
	mov	w1, w0
	adrp	x0, .L.str.41
	add	x0, x0, :lo12:.L.str.41
	mov	x2, x19
	bl	printf
	.cfi_def_cfa wsp, 272
	ldp	x28, x19, [sp, #256]            // 16-byte Folded Reload
	ldp	x29, x30, [sp, #240]            // 16-byte Folded Reload
	add	sp, sp, #272
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w28
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end1:
	.size	rest, .Lfunc_end1-rest
	.cfi_endproc
                                        // -- End function
	.type	main.ints,@object               // @main.ints
	.section	.rodata,"a",@progbits
	.p2align	3, 0x0
main.ints:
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
	.size	main.ints, 112

	.type	.L.str,@object                  // @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"[%d]"
	.size	.L.str, 5

	.type	.L.str.1,@object                // @.str.1
.L.str.1:
	.asciz	"[%8d]"
	.size	.L.str.1, 6

	.type	.L.str.2,@object                // @.str.2
.L.str.2:
	.asciz	"[%-8d]"
	.size	.L.str.2, 7

	.type	.L.str.3,@object                // @.str.3
.L.str.3:
	.asciz	"[%08d]"
	.size	.L.str.3, 7

	.type	.L.str.4,@object                // @.str.4
.L.str.4:
	.asciz	"[%+d]"
	.size	.L.str.4, 6

	.type	.L.str.5,@object                // @.str.5
.L.str.5:
	.asciz	"[% d]"
	.size	.L.str.5, 6

	.type	.L.str.6,@object                // @.str.6
.L.str.6:
	.asciz	"[%.5d]"
	.size	.L.str.6, 7

	.type	.L.str.7,@object                // @.str.7
.L.str.7:
	.asciz	"[%10.4d]"
	.size	.L.str.7, 9

	.type	.L.str.8,@object                // @.str.8
.L.str.8:
	.asciz	"[%u]"
	.size	.L.str.8, 5

	.type	.L.str.9,@object                // @.str.9
.L.str.9:
	.asciz	"[%x]"
	.size	.L.str.9, 5

	.type	.L.str.10,@object               // @.str.10
.L.str.10:
	.asciz	"[%#X]"
	.size	.L.str.10, 6

	.type	.L.str.11,@object               // @.str.11
.L.str.11:
	.asciz	"[%#o]"
	.size	.L.str.11, 6

	.type	.L.str.12,@object               // @.str.12
.L.str.12:
	.asciz	"[%hhd]"
	.size	.L.str.12, 7

	.type	.L.str.13,@object               // @.str.13
.L.str.13:
	.asciz	"[%hu]"
	.size	.L.str.13, 6

	.type	main.floats,@object             // @main.floats
	.section	.rodata,"a",@progbits
	.p2align	3, 0x0
main.floats:
	.xword	.L.str.14
	.xword	.L.str.15
	.xword	.L.str.16
	.xword	.L.str.17
	.xword	.L.str.18
	.xword	.L.str.19
	.xword	.L.str.20
	.xword	.L.str.21
	.xword	.L.str.22
	.xword	.L.str.23
	.xword	.L.str.24
	.xword	.L.str.25
	.xword	.L.str.26
	.xword	.L.str.27
	.size	main.floats, 112

	.type	.L.str.14,@object               // @.str.14
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.14:
	.asciz	"[%f]"
	.size	.L.str.14, 5

	.type	.L.str.15,@object               // @.str.15
.L.str.15:
	.asciz	"[%.0f]"
	.size	.L.str.15, 7

	.type	.L.str.16,@object               // @.str.16
.L.str.16:
	.asciz	"[%12.3f]"
	.size	.L.str.16, 9

	.type	.L.str.17,@object               // @.str.17
.L.str.17:
	.asciz	"[%-12.1f]"
	.size	.L.str.17, 10

	.type	.L.str.18,@object               // @.str.18
.L.str.18:
	.asciz	"[%+012.2f]"
	.size	.L.str.18, 11

	.type	.L.str.19,@object               // @.str.19
.L.str.19:
	.asciz	"[%e]"
	.size	.L.str.19, 5

	.type	.L.str.20,@object               // @.str.20
.L.str.20:
	.asciz	"[%.12e]"
	.size	.L.str.20, 8

	.type	.L.str.21,@object               // @.str.21
.L.str.21:
	.asciz	"[%g]"
	.size	.L.str.21, 5

	.type	.L.str.22,@object               // @.str.22
.L.str.22:
	.asciz	"[%.3g]"
	.size	.L.str.22, 7

	.type	.L.str.23,@object               // @.str.23
.L.str.23:
	.asciz	"[%#.9g]"
	.size	.L.str.23, 8

	.type	.L.str.24,@object               // @.str.24
.L.str.24:
	.asciz	"[%.17g]"
	.size	.L.str.24, 8

	.type	.L.str.25,@object               // @.str.25
.L.str.25:
	.asciz	"[%a]"
	.size	.L.str.25, 5

	.type	.L.str.26,@object               // @.str.26
.L.str.26:
	.asciz	"[%.2A]"
	.size	.L.str.26, 7

	.type	.L.str.27,@object               // @.str.27
.L.str.27:
	.asciz	"[%G]"
	.size	.L.str.27, 5

	.type	.L.str.28,@object               // @.str.28
.L.str.28:
	.asciz	"%lld %llu %llx %zu %ld %p\n"
	.size	.L.str.28, 27

	.type	.L.str.29,@object               // @.str.29
.L.str.29:
	.asciz	"%s|%10s|%-10s|%.2s|%c|%%|%*d|%-*d|%.*f\n"
	.size	.L.str.29, 40

	.type	.L.str.30,@object               // @.str.30
.L.str.30:
	.asciz	"abc"
	.size	.L.str.30, 4

	.type	.L.str.31,@object               // @.str.31
.L.str.31:
	.asciz	"%d %f %d %f %d %f %d %f %d %f %d %f %d %f %d %f %d %f %d %f\n"
	.size	.L.str.31, 61

	.type	.L.str.32,@object               // @.str.32
.L.str.32:
	.asciz	"%s and %d"
	.size	.L.str.32, 10

	.type	.L.str.33,@object               // @.str.33
.L.str.33:
	.asciz	"some"
	.size	.L.str.33, 5

	.type	.L.str.34,@object               // @.str.34
.L.str.34:
	.asciz	"%d"
	.size	.L.str.34, 3

	.type	.L.str.35,@object               // @.str.35
.L.str.35:
	.asciz	"%d\n"
	.size	.L.str.35, 4

	.type	.L.str.38,@object               // @.str.38
.L.str.38:
	.asciz	"1234%n"
	.size	.L.str.38, 7

	.type	.L.str.39,@object               // @.str.39
.L.str.39:
	.asciz	" %d\n"
	.size	.L.str.39, 5

	.type	.L.str.40,@object               // @.str.40
.L.str.40:
	.asciz	"a line longer than the buffer that printf collects its output in, so that it goes out on its own: .............................................................................................................................................................................."
	.size	.L.str.40, 273

	.type	.L.str.41,@object               // @.str.41
.L.str.41:
	.asciz	"%d [%s]\n"
	.size	.L.str.41, 9

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
