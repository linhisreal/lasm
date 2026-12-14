	.text
	.file	"scan.c"
	.globl	main                            // -- Begin function main
	.p2align	2
	.type	main,@function
main:                                   // @main
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #192
	.cfi_def_cfa_offset 192
	stp	x29, x30, [sp, #96]             // 16-byte Folded Spill
	str	x27, [sp, #112]                 // 8-byte Folded Spill
	stp	x26, x25, [sp, #128]            // 16-byte Folded Spill
	stp	x24, x23, [sp, #144]            // 16-byte Folded Spill
	stp	x22, x21, [sp, #160]            // 16-byte Folded Spill
	stp	x20, x19, [sp, #176]            // 16-byte Folded Spill
	add	x29, sp, #96
	.cfi_def_cfa w29, 96
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -24
	.cfi_offset w22, -32
	.cfi_offset w23, -40
	.cfi_offset w24, -48
	.cfi_offset w25, -56
	.cfi_offset w26, -64
	.cfi_offset w27, -80
	.cfi_offset w30, -88
	.cfi_offset w29, -96
	mov	x26, xzr
	adrp	x27, numbers
	add	x27, x27, :lo12:numbers
	adrp	x19, .L.str
	add	x19, x19, :lo12:.L.str
	adrp	x20, .L.str.1
	add	x20, x20, :lo12:.L.str.1
	adrp	x21, .L.str.2
	add	x21, x21, :lo12:.L.str.2
	adrp	x22, .L.str.4
	add	x22, x22, :lo12:.L.str.4
	b	.LBB0_3
.LBB0_1:                                //   in Loop: Header=BB0_3 Depth=1
	mov	x0, x23
	mov	x1, xzr
	bl	strtold
	mov	x2, x0
	mov	x0, x22
	mov	x3, x1
	bl	printf
.LBB0_2:                                //   in Loop: Header=BB0_3 Depth=1
	add	x26, x26, #8
	cmp	x26, #232
	b.eq	.LBB0_7
.LBB0_3:                                // =>This Inner Loop Header: Depth=1
	ldr	x23, [x27, x26]
	bl	__errno_location
	str	wzr, [x0]
	sub	x1, x29, #24
	mov	x0, x23
	bl	strtod
	mov	x24, x0
	bl	__errno_location
	ldur	w8, [x29, #-24]
	ldr	w25, [x0]
	mov	x0, x19
	mov	x1, x23
	sub	w2, w8, w23
	mov	w3, w25
	bl	printf
	mov	x0, x24
	mov	x1, x24
	bl	__unorddf2
	cbnz	w0, .LBB0_6
// %bb.4:                               //   in Loop: Header=BB0_3 Depth=1
	mov	x0, x23
	mov	x1, xzr
	bl	strtof
	bl	__extendsfdf2
	mov	x3, x0
	mov	x0, x21
	mov	x1, x24
	mov	x2, x24
	bl	printf
	cbz	w25, .LBB0_1
// %bb.5:                               //   in Loop: Header=BB0_3 Depth=1
	mov	w0, #10                         // =0xa
	bl	putchar
	b	.LBB0_2
.LBB0_6:                                //   in Loop: Header=BB0_3 Depth=1
	mov	x0, x20
	bl	puts
	b	.LBB0_2
.LBB0_7:
	adrp	x0, .L.str.6
	add	x0, x0, :lo12:.L.str.6
	bl	atof
	mov	x1, x0
	adrp	x0, .L.str.5
	add	x0, x0, :lo12:.L.str.5
	bl	printf
	adrp	x0, .L.str.8
	add	x0, x0, :lo12:.L.str.8
	adrp	x1, .L.str.9
	add	x1, x1, :lo12:.L.str.9
	add	x2, x29, #28
	add	x3, x29, #24
	sub	x4, x29, #4
	str	xzr, [x29, #24]
	sub	x23, x29, #40
	stur	wzr, [x29, #-4]
	stp	xzr, xzr, [x29, #-24]
	stp	xzr, xzr, [x29, #-40]
	bl	sscanf
	adrp	x19, .L.str.7
	add	x19, x19, :lo12:.L.str.7
	mov	w1, w0
	mov	x0, x19
	bl	printf
	ldp	w2, w1, [x29, #24]
	ldur	w3, [x29, #-4]
	adrp	x0, .L.str.10
	add	x0, x0, :lo12:.L.str.10
	bl	printf
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.12
	add	x1, x1, :lo12:.L.str.12
	sub	x2, x29, #24
	add	x3, x29, #28
	add	x4, sp, #28
	sub	x5, x29, #8
	sub	x6, x29, #40
	bl	sscanf
	mov	w1, w0
	mov	x0, x19
	bl	printf
	ldr	w0, [sp, #28]
	ldr	w20, [x29, #28]
	bl	__extendsfdf2
	ldur	w4, [x29, #-8]
	mov	x3, x0
	adrp	x0, .L.str.13
	add	x0, x0, :lo12:.L.str.13
	sub	x1, x29, #24
	sub	x5, x29, #40
	mov	w2, w20
	bl	printf
	adrp	x0, .L.str.14
	add	x0, x0, :lo12:.L.str.14
	adrp	x1, .L.str.15
	add	x1, x1, :lo12:.L.str.15
	add	x2, x29, #28
	add	x3, x29, #24
	sub	x4, x29, #44
	add	x5, sp, #48
	add	x6, sp, #40
	bl	sscanf
	mov	w1, w0
	mov	x0, x19
	bl	printf
	ldp	w2, w1, [x29, #24]
	ldursh	w3, [x29, #-44]
	ldrsb	w4, [sp, #48]
	adrp	x0, .L.str.16
	add	x0, x0, :lo12:.L.str.16
	ldr	x5, [sp, #40]
	bl	printf
	adrp	x0, .L.str.17
	add	x0, x0, :lo12:.L.str.17
	adrp	x1, .L.str.18
	add	x1, x1, :lo12:.L.str.18
	add	x2, sp, #32
	add	x3, sp, #16
	mov	x4, sp
	bl	sscanf
	mov	w1, w0
	mov	x0, x19
	bl	printf
	ldp	x4, x5, [sp]
	adrp	x0, .L.str.19
	add	x0, x0, :lo12:.L.str.19
	ldr	x1, [sp, #32]
	ldr	x2, [sp, #16]
	bl	printf
	adrp	x0, .L.str.3
	add	x0, x0, :lo12:.L.str.3
	add	x2, x29, #28
	mov	x1, x19
	bl	sscanf
	mov	w20, w0
	adrp	x0, .L.str.21
	add	x0, x0, :lo12:.L.str.21
	add	x2, x29, #28
	mov	x1, x19
	bl	sscanf
	mov	w21, w0
	adrp	x0, .L.str.22
	add	x0, x0, :lo12:.L.str.22
	adrp	x1, .L.str.23
	add	x1, x1, :lo12:.L.str.23
	add	x2, x29, #28
	add	x3, x29, #24
	bl	sscanf
	mov	w22, w0
	adrp	x0, .L.str.24
	add	x0, x0, :lo12:.L.str.24
	adrp	x1, .L.str.25
	add	x1, x1, :lo12:.L.str.25
	add	x2, sp, #16
	bl	sscanf
	mov	w4, w0
	adrp	x0, .L.str.20
	add	x0, x0, :lo12:.L.str.20
	mov	w1, w20
	mov	w2, w21
	mov	w3, w22
	bl	printf
	adrp	x0, .L.str.26
	add	x0, x0, :lo12:.L.str.26
	adrp	x1, .L.str.27
	add	x1, x1, :lo12:.L.str.27
	sub	x2, x29, #24
	sturb	wzr, [x29, #-21]
	bl	sscanf
	mov	w1, w0
	mov	x0, x19
	bl	printf
	adrp	x0, .L.str.28
	add	x0, x0, :lo12:.L.str.28
	sub	x1, x29, #24
	bl	printf
	adrp	x0, .L.str.29
	add	x0, x0, :lo12:.L.str.29
	adrp	x1, .L.str.30
	add	x1, x1, :lo12:.L.str.30
	sub	x2, x29, #24
	sub	x3, x29, #40
	add	x4, x23, #8
	bl	sscanf
	mov	w1, w0
	mov	x0, x19
	bl	printf
	adrp	x0, .L.str.31
	add	x0, x0, :lo12:.L.str.31
	sub	x1, x29, #24
	sub	x2, x29, #40
	add	x3, x23, #8
	bl	printf
	mov	w0, wzr
	.cfi_def_cfa wsp, 192
	ldp	x20, x19, [sp, #176]            // 16-byte Folded Reload
	ldr	x27, [sp, #112]                 // 8-byte Folded Reload
	ldp	x22, x21, [sp, #160]            // 16-byte Folded Reload
	ldp	x24, x23, [sp, #144]            // 16-byte Folded Reload
	ldp	x26, x25, [sp, #128]            // 16-byte Folded Reload
	ldp	x29, x30, [sp, #96]             // 16-byte Folded Reload
	add	sp, sp, #192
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
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cfi_endproc
                                        // -- End function
	.type	numbers,@object                 // @numbers
	.section	.rodata,"a",@progbits
	.p2align	3, 0x0
numbers:
	.xword	.L.str.32
	.xword	.L.str.33
	.xword	.L.str.34
	.xword	.L.str.24
	.xword	.L.str.35
	.xword	.L.str.36
	.xword	.L.str.37
	.xword	.L.str.38
	.xword	.L.str.39
	.xword	.L.str.40
	.xword	.L.str.41
	.xword	.L.str.42
	.xword	.L.str.43
	.xword	.L.str.44
	.xword	.L.str.45
	.xword	.L.str.46
	.xword	.L.str.47
	.xword	.L.str.48
	.xword	.L.str.49
	.xword	.L.str.50
	.xword	.L.str.51
	.xword	.L.str.52
	.xword	.L.str.53
	.xword	.L.str.54
	.xword	.L.str.55
	.xword	.L.str.56
	.xword	.L.str.57
	.xword	.L.str.58
	.xword	.L.str.59
	.size	numbers, 232

	.type	.L.str,@object                  // @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"%s: %d %d"
	.size	.L.str, 10

	.type	.L.str.1,@object                // @.str.1
.L.str.1:
	.asciz	" nan"
	.size	.L.str.1, 5

	.type	.L.str.2,@object                // @.str.2
.L.str.2:
	.asciz	" %.17g %a %.9g"
	.size	.L.str.2, 15

	.type	.L.str.3,@object                // @.str.3
.L.str.3:
	.zero	1
	.size	.L.str.3, 1

	.type	.L.str.4,@object                // @.str.4
.L.str.4:
	.asciz	" %.15Lg\n"
	.size	.L.str.4, 9

	.type	.L.str.5,@object                // @.str.5
.L.str.5:
	.asciz	"%g\n"
	.size	.L.str.5, 4

	.type	.L.str.6,@object                // @.str.6
.L.str.6:
	.asciz	"-12.75abc"
	.size	.L.str.6, 10

	.type	.L.str.7,@object                // @.str.7
.L.str.7:
	.asciz	"%d"
	.size	.L.str.7, 3

	.type	.L.str.8,@object                // @.str.8
.L.str.8:
	.asciz	"12, -34 0x1f"
	.size	.L.str.8, 13

	.type	.L.str.9,@object                // @.str.9
.L.str.9:
	.asciz	"%d, %d %i"
	.size	.L.str.9, 10

	.type	.L.str.10,@object               // @.str.10
.L.str.10:
	.asciz	" %d %d %d\n"
	.size	.L.str.10, 11

	.type	.L.str.11,@object               // @.str.11
.L.str.11:
	.asciz	"part-07: 98.5% done"
	.size	.L.str.11, 20

	.type	.L.str.12,@object               // @.str.12
.L.str.12:
	.asciz	"%[a-z]-%2d: %f%% %n%15s"
	.size	.L.str.12, 24

	.type	.L.str.13,@object               // @.str.13
.L.str.13:
	.asciz	" %s %d %g %d %s\n"
	.size	.L.str.13, 17

	.type	.L.str.14,@object               // @.str.14
.L.str.14:
	.asciz	"077 ff 70000 300 -5"
	.size	.L.str.14, 20

	.type	.L.str.15,@object               // @.str.15
.L.str.15:
	.asciz	"%o %x %hd %hhd %ld"
	.size	.L.str.15, 19

	.type	.L.str.16,@object               // @.str.16
.L.str.16:
	.asciz	" %d %d %d %d %ld\n"
	.size	.L.str.16, 18

	.type	.L.str.17,@object               // @.str.17
.L.str.17:
	.asciz	"-9223372036854775808 1e-3 2.5e10 7"
	.size	.L.str.17, 35

	.type	.L.str.18,@object               // @.str.18
.L.str.18:
	.asciz	"%lld%lf%Lf%*d"
	.size	.L.str.18, 14

	.type	.L.str.19,@object               // @.str.19
.L.str.19:
	.asciz	" %lld %g %Lg\n"
	.size	.L.str.19, 14

	.type	.L.str.20,@object               // @.str.20
.L.str.20:
	.asciz	"%d %d %d %d\n"
	.size	.L.str.20, 13

	.type	.L.str.21,@object               // @.str.21
.L.str.21:
	.asciz	"x"
	.size	.L.str.21, 2

	.type	.L.str.22,@object               // @.str.22
.L.str.22:
	.asciz	"5 x"
	.size	.L.str.22, 4

	.type	.L.str.23,@object               // @.str.23
.L.str.23:
	.asciz	"%d %d"
	.size	.L.str.23, 6

	.type	.L.str.24,@object               // @.str.24
.L.str.24:
	.asciz	"1e+"
	.size	.L.str.24, 4

	.type	.L.str.25,@object               // @.str.25
.L.str.25:
	.asciz	"%lf"
	.size	.L.str.25, 4

	.type	.L.str.26,@object               // @.str.26
.L.str.26:
	.asciz	"a b"
	.size	.L.str.26, 4

	.type	.L.str.27,@object               // @.str.27
.L.str.27:
	.asciz	"%3c"
	.size	.L.str.27, 4

	.type	.L.str.28,@object               // @.str.28
.L.str.28:
	.asciz	" %s\n"
	.size	.L.str.28, 5

	.type	.L.str.29,@object               // @.str.29
.L.str.29:
	.asciz	"key=[v]alue"
	.size	.L.str.29, 12

	.type	.L.str.30,@object               // @.str.30
.L.str.30:
	.asciz	"%[^=]=%[][v]%s"
	.size	.L.str.30, 15

	.type	.L.str.31,@object               // @.str.31
.L.str.31:
	.asciz	" %s %s %s\n"
	.size	.L.str.31, 11

	.type	.L.str.32,@object               // @.str.32
.L.str.32:
	.asciz	"0"
	.size	.L.str.32, 2

	.type	.L.str.33,@object               // @.str.33
.L.str.33:
	.asciz	"-0"
	.size	.L.str.33, 3

	.type	.L.str.34,@object               // @.str.34
.L.str.34:
	.asciz	" 1.5x"
	.size	.L.str.34, 6

	.type	.L.str.35,@object               // @.str.35
.L.str.35:
	.asciz	"0x1.8p3"
	.size	.L.str.35, 8

	.type	.L.str.36,@object               // @.str.36
.L.str.36:
	.asciz	"0x.p1"
	.size	.L.str.36, 6

	.type	.L.str.37,@object               // @.str.37
.L.str.37:
	.asciz	"infinity"
	.size	.L.str.37, 9

	.type	.L.str.38,@object               // @.str.38
.L.str.38:
	.asciz	"-inF"
	.size	.L.str.38, 5

	.type	.L.str.39,@object               // @.str.39
.L.str.39:
	.asciz	"nan"
	.size	.L.str.39, 4

	.type	.L.str.40,@object               // @.str.40
.L.str.40:
	.asciz	"."
	.size	.L.str.40, 2

	.type	.L.str.41,@object               // @.str.41
.L.str.41:
	.asciz	"-.5e2"
	.size	.L.str.41, 6

	.type	.L.str.42,@object               // @.str.42
.L.str.42:
	.asciz	"1e400"
	.size	.L.str.42, 6

	.type	.L.str.43,@object               // @.str.43
.L.str.43:
	.asciz	"1e-400"
	.size	.L.str.43, 7

	.type	.L.str.44,@object               // @.str.44
.L.str.44:
	.asciz	"2.4703282292062327e-324"
	.size	.L.str.44, 24

	.type	.L.str.45,@object               // @.str.45
.L.str.45:
	.asciz	"2.4703282292062328e-324"
	.size	.L.str.45, 24

	.type	.L.str.46,@object               // @.str.46
.L.str.46:
	.asciz	"2.2250738585072011e-308"
	.size	.L.str.46, 24

	.type	.L.str.47,@object               // @.str.47
.L.str.47:
	.asciz	"1.7976931348623157e308"
	.size	.L.str.47, 23

	.type	.L.str.48,@object               // @.str.48
.L.str.48:
	.asciz	"9007199254740993"
	.size	.L.str.48, 17

	.type	.L.str.49,@object               // @.str.49
.L.str.49:
	.asciz	"9007199254740993.00000000000000000000000000000001"
	.size	.L.str.49, 50

	.type	.L.str.50,@object               // @.str.50
.L.str.50:
	.asciz	"3.1415926535897932384626433832795"
	.size	.L.str.50, 34

	.type	.L.str.51,@object               // @.str.51
.L.str.51:
	.asciz	"16777217"
	.size	.L.str.51, 9

	.type	.L.str.52,@object               // @.str.52
.L.str.52:
	.asciz	"16777217.0000000000001"
	.size	.L.str.52, 23

	.type	.L.str.53,@object               // @.str.53
.L.str.53:
	.asciz	"3.4028235677973366e38"
	.size	.L.str.53, 22

	.type	.L.str.54,@object               // @.str.54
.L.str.54:
	.asciz	"1.4e-45"
	.size	.L.str.54, 8

	.type	.L.str.55,@object               // @.str.55
.L.str.55:
	.asciz	"0x1.fffffefp0"
	.size	.L.str.55, 14

	.type	.L.str.56,@object               // @.str.56
.L.str.56:
	.asciz	"123456789012345678901234567890"
	.size	.L.str.56, 31

	.type	.L.str.57,@object               // @.str.57
.L.str.57:
	.asciz	"0.1"
	.size	.L.str.57, 4

	.type	.L.str.58,@object               // @.str.58
.L.str.58:
	.asciz	"1e23"
	.size	.L.str.58, 5

	.type	.L.str.59,@object               // @.str.59
.L.str.59:
	.asciz	"8.5e-5"
	.size	.L.str.59, 7

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
