	.text
	.file	"locale.c"
	.globl	main                            // -- Begin function main
	.p2align	2
	.type	main,@function
main:                                   // @main
	.cfi_startproc
// %bb.0:
	stp	x29, x30, [sp, #-64]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 64
	stp	x24, x23, [sp, #16]             // 16-byte Folded Spill
	stp	x22, x21, [sp, #32]             // 16-byte Folded Spill
	stp	x20, x19, [sp, #48]             // 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 64
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -24
	.cfi_offset w22, -32
	.cfi_offset w23, -40
	.cfi_offset w24, -48
	.cfi_offset w30, -56
	.cfi_offset w29, -64
	adrp	x21, .L.str.13
	add	x21, x21, :lo12:.L.str.13
	adrp	x1, .L.str.14
	add	x1, x1, :lo12:.L.str.14
	mov	x0, x21
	mov	w2, wzr
	bl	setenv
	adrp	x24, .L.str.12
	add	x24, x24, :lo12:.L.str.12
	mov	w1, w0
	mov	x0, x24
	bl	printf
	mov	x0, x21
	bl	getenv
	adrp	x23, .L.str.15
	add	x23, x23, :lo12:.L.str.15
	mov	x1, x0
	mov	x0, x23
	bl	printf
	adrp	x1, .L.str.17
	add	x1, x1, :lo12:.L.str.17
	mov	x0, x21
	mov	w2, wzr
	bl	setenv
	adrp	x22, .L.str.16
	add	x22, x22, :lo12:.L.str.16
	mov	w1, w0
	mov	x0, x22
	bl	printf
	mov	x0, x21
	bl	getenv
	mov	x1, x0
	mov	x0, x23
	bl	printf
	adrp	x1, .L.str.18
	add	x1, x1, :lo12:.L.str.18
	mov	x0, x21
	mov	w2, #1                          // =0x1
	bl	setenv
	mov	w1, w0
	mov	x0, x22
	bl	printf
	mov	x0, x21
	bl	getenv
	adrp	x19, .L.str.4
	add	x19, x19, :lo12:.L.str.4
	mov	x1, x0
	mov	x0, x19
	bl	printf
	adrp	x20, .L.str.10
	add	x20, x20, :lo12:.L.str.10
	adrp	x0, .L.str.19
	add	x0, x0, :lo12:.L.str.19
	mov	x1, x20
	mov	w2, #1                          // =0x1
	bl	setenv
	mov	w1, w0
	mov	x0, x24
	bl	printf
	adrp	x0, .L.str.20
	add	x0, x0, :lo12:.L.str.20
	bl	getenv
	cmp	x0, #0
	mov	x0, x22
	cset	w1, eq
	bl	printf
	adrp	x24, environment.own
	add	x24, x24, :lo12:environment.own
	mov	x0, x24
	bl	putenv
	mov	w8, #70                         // =0x46
	strb	w8, [x24, #4]
	adrp	x24, .L.str.21
	add	x24, x24, :lo12:.L.str.21
	mov	x0, x24
	bl	getenv
	mov	x1, x0
	mov	x0, x23
	bl	printf
	mov	x0, x21
	bl	unsetenv
	mov	w1, w0
	mov	x0, x22
	bl	printf
	mov	x0, x21
	bl	getenv
	cmp	x0, #0
	mov	x0, x22
	cset	w1, eq
	bl	printf
	mov	x0, x24
	bl	getenv
	mov	x1, x0
	mov	x0, x19
	bl	printf
	mov	w0, #6                          // =0x6
	mov	x1, xzr
	bl	setlocale
	adrp	x21, .L.str
	add	x21, x21, :lo12:.L.str
	mov	x1, x0
	mov	x0, x21
	bl	printf
	adrp	x1, .L.str.2
	add	x1, x1, :lo12:.L.str.2
	mov	w0, #6                          // =0x6
	bl	setlocale
	cmp	x0, #0
	adrp	x0, .L.str.1
	add	x0, x0, :lo12:.L.str.1
	cset	w1, eq
	bl	printf
	bl	classes
	adrp	x22, .L.str.3
	add	x22, x22, :lo12:.L.str.3
	mov	w0, wzr
	mov	x1, x22
	bl	setlocale
	mov	x1, x0
	mov	x0, x21
	bl	printf
	mov	w0, #6                          // =0x6
	mov	x1, xzr
	bl	setlocale
	mov	x1, x0
	mov	x0, x19
	bl	printf
	bl	classes
	adrp	x1, .L.str.5
	add	x1, x1, :lo12:.L.str.5
	mov	w0, #6                          // =0x6
	bl	setlocale
	adrp	x8, .L.str.6
	add	x8, x8, :lo12:.L.str.6
	cmp	x0, #0
	adrp	x9, .L.str.7
	add	x9, x9, :lo12:.L.str.7
	mov	x0, x21
	csel	x1, x9, x8, eq
	bl	printf
	adrp	x23, .L.str.8
	add	x23, x23, :lo12:.L.str.8
	mov	w0, #1                          // =0x1
	mov	x1, x23
	bl	setlocale
	mov	x1, x0
	mov	x0, x19
	bl	printf
	adrp	x24, .L.str.9
	add	x24, x24, :lo12:.L.str.9
	mov	x1, x23
	mov	x0, x24
	mov	w2, #1                          // =0x1
	bl	setenv
	mov	w0, #6                          // =0x6
	mov	x1, x20
	bl	setlocale
	mov	x1, x0
	mov	x0, x21
	bl	printf
	mov	x0, x24
	bl	unsetenv
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	mov	x1, x22
	mov	w2, #1                          // =0x1
	bl	setenv
	mov	w0, #6                          // =0x6
	mov	x1, x20
	bl	setlocale
	mov	x1, x0
	mov	x0, x19
	bl	printf
	mov	w0, wzr
	.cfi_def_cfa wsp, 64
	ldp	x20, x19, [sp, #48]             // 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             // 16-byte Folded Reload
	ldp	x24, x23, [sp, #16]             // 16-byte Folded Reload
	ldp	x29, x30, [sp], #64             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w22
	.cfi_restore w23
	.cfi_restore w24
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function classes
	.type	classes,@function
classes:                                // @classes
	.cfi_startproc
// %bb.0:
	stp	x29, x30, [sp, #-80]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 80
	str	x25, [sp, #16]                  // 8-byte Folded Spill
	stp	x24, x23, [sp, #32]             // 16-byte Folded Spill
	stp	x22, x21, [sp, #48]             // 16-byte Folded Spill
	stp	x20, x19, [sp, #64]             // 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 80
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -24
	.cfi_offset w22, -32
	.cfi_offset w23, -40
	.cfi_offset w24, -48
	.cfi_offset w25, -64
	.cfi_offset w30, -72
	.cfi_offset w29, -80
	mov	x24, xzr
	adrp	x25, picked
	add	x25, x25, :lo12:picked
	adrp	x19, .L.str.22
	add	x19, x19, :lo12:.L.str.22
.LBB1_1:                                // =>This Inner Loop Header: Depth=1
	ldr	w20, [x25, x24]
	mov	w0, w20
	bl	iswalpha
	cmp	w0, #0
	mov	w0, w20
	cset	w21, ne
	bl	iswupper
	cmp	w0, #0
	mov	w0, w20
	cset	w8, ne
	orr	w21, w21, w8, lsl #1
	bl	iswlower
	cmp	w0, #0
	mov	w0, w20
	cset	w8, ne
	orr	w21, w21, w8, lsl #2
	bl	iswalnum
	cmp	w0, #0
	mov	w0, w20
	cset	w8, ne
	orr	w21, w21, w8, lsl #3
	bl	iswdigit
	cmp	w0, #0
	mov	w0, w20
	cset	w8, ne
	orr	w21, w21, w8, lsl #4
	bl	iswspace
	cmp	w0, #0
	mov	w0, w20
	cset	w8, ne
	orr	w21, w21, w8, lsl #5
	bl	iswblank
	cmp	w0, #0
	mov	w0, w20
	cset	w8, ne
	orr	w21, w21, w8, lsl #6
	bl	iswcntrl
	cmp	w0, #0
	mov	w0, w20
	cset	w8, ne
	orr	w21, w21, w8, lsl #7
	bl	iswgraph
	cmp	w0, #0
	mov	w0, w20
	cset	w8, ne
	orr	w21, w21, w8, lsl #8
	bl	iswprint
	cmp	w0, #0
	mov	w0, w20
	cset	w8, ne
	orr	w21, w21, w8, lsl #9
	bl	iswpunct
	cmp	w0, #0
	mov	w0, w20
	cset	w8, ne
	orr	w21, w21, w8, lsl #10
	bl	iswxdigit
	cmp	w0, #0
	mov	w0, w20
	cset	w8, ne
	orr	w21, w21, w8, lsl #11
	bl	towupper
	mov	w22, w0
	mov	w0, w20
	bl	towlower
	mov	w23, w0
	mov	w0, w20
	bl	wcwidth
	mov	w5, w0
	mov	x0, x19
	mov	w1, w20
	mov	w2, w21
	mov	w3, w22
	mov	w4, w23
	bl	printf
	add	x24, x24, #4
	cmp	x24, #200
	b.ne	.LBB1_1
// %bb.2:
	mov	w19, wzr
	mov	x20, xzr
	mov	w23, #3                         // =0x3
	adrp	x21, .L.str.23
	add	x21, x21, :lo12:.L.str.23
	adrp	x22, .L.str.24
	add	x22, x22, :lo12:.L.str.24
.LBB1_3:                                // =>This Inner Loop Header: Depth=1
	mov	x0, x21
	bl	wctype
	mov	x1, x0
	mov	w0, w19
	bl	iswctype
	cmp	w0, #0
	mov	x0, x22
	csel	x8, xzr, x23, eq
	sub	x8, x8, x20
	add	x20, x8, x20, lsl #5
	bl	wctype
	mov	x1, x0
	mov	w0, w19
	bl	iswctype
	cmp	w0, #0
	mov	w0, w19
	cinc	x20, x20, ne
	bl	towupper
	add	w19, w19, #1
	add	x20, x20, w0, uxtw
	cmp	w19, #592
	b.ne	.LBB1_3
// %bb.4:
	adrp	x0, .L.str.26
	add	x0, x0, :lo12:.L.str.26
	bl	wctype
	mov	x1, x0
	mov	w0, #97                         // =0x61
	bl	iswctype
	mov	w1, w0
	adrp	x0, .L.str.25
	add	x0, x0, :lo12:.L.str.25
	mov	x2, x20
	bl	printf
	adrp	x0, .L.str.27
	add	x0, x0, :lo12:.L.str.27
	adrp	x1, .L.str.28
	add	x1, x1, :lo12:.L.str.28
	bl	wcscasecmp
	cmp	w0, #0
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	cset	w1, eq
	bl	printf
	adrp	x0, .L.str.29
	add	x0, x0, :lo12:.L.str.29
	mov	w1, #9                          // =0x9
	bl	wcswidth
	mov	w1, w0
	adrp	x0, .L.str.1
	add	x0, x0, :lo12:.L.str.1
	.cfi_def_cfa wsp, 80
	ldp	x20, x19, [sp, #64]             // 16-byte Folded Reload
	ldr	x25, [sp, #16]                  // 8-byte Folded Reload
	ldp	x22, x21, [sp, #48]             // 16-byte Folded Reload
	ldp	x24, x23, [sp, #32]             // 16-byte Folded Reload
	ldp	x29, x30, [sp], #80             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w22
	.cfi_restore w23
	.cfi_restore w24
	.cfi_restore w25
	.cfi_restore w30
	.cfi_restore w29
	b	printf
.Lfunc_end1:
	.size	classes, .Lfunc_end1-classes
	.cfi_endproc
                                        // -- End function
	.type	.L.str,@object                  // @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"%s"
	.size	.L.str, 3

	.type	.L.str.1,@object                // @.str.1
.L.str.1:
	.asciz	" %d\n"
	.size	.L.str.1, 5

	.type	.L.str.2,@object                // @.str.2
.L.str.2:
	.asciz	"xx_XX"
	.size	.L.str.2, 6

	.type	.L.str.3,@object                // @.str.3
.L.str.3:
	.asciz	"C.UTF-8"
	.size	.L.str.3, 8

	.type	.L.str.4,@object                // @.str.4
.L.str.4:
	.asciz	" %s\n"
	.size	.L.str.4, 5

	.type	.L.str.5,@object                // @.str.5
.L.str.5:
	.asciz	"C.utf8"
	.size	.L.str.5, 7

	.type	.L.str.6,@object                // @.str.6
.L.str.6:
	.asciz	"set"
	.size	.L.str.6, 4

	.type	.L.str.7,@object                // @.str.7
.L.str.7:
	.asciz	"not"
	.size	.L.str.7, 4

	.type	.L.str.8,@object                // @.str.8
.L.str.8:
	.asciz	"C"
	.size	.L.str.8, 2

	.type	.L.str.9,@object                // @.str.9
.L.str.9:
	.asciz	"LC_ALL"
	.size	.L.str.9, 7

	.type	.L.str.10,@object               // @.str.10
.L.str.10:
	.zero	1
	.size	.L.str.10, 1

	.type	.L.str.11,@object               // @.str.11
.L.str.11:
	.asciz	"LANG"
	.size	.L.str.11, 5

	.type	environment.own,@object         // @environment.own
	.data
environment.own:
	.asciz	"OWN=first"
	.size	environment.own, 10

	.type	.L.str.12,@object               // @.str.12
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.12:
	.asciz	"%d"
	.size	.L.str.12, 3

	.type	.L.str.13,@object               // @.str.13
.L.str.13:
	.asciz	"LASM_A"
	.size	.L.str.13, 7

	.type	.L.str.14,@object               // @.str.14
.L.str.14:
	.asciz	"one"
	.size	.L.str.14, 4

	.type	.L.str.15,@object               // @.str.15
.L.str.15:
	.asciz	" %s"
	.size	.L.str.15, 4

	.type	.L.str.16,@object               // @.str.16
.L.str.16:
	.asciz	" %d"
	.size	.L.str.16, 4

	.type	.L.str.17,@object               // @.str.17
.L.str.17:
	.asciz	"two"
	.size	.L.str.17, 4

	.type	.L.str.18,@object               // @.str.18
.L.str.18:
	.asciz	"three"
	.size	.L.str.18, 6

	.type	.L.str.19,@object               // @.str.19
.L.str.19:
	.asciz	"a=b"
	.size	.L.str.19, 4

	.type	.L.str.20,@object               // @.str.20
.L.str.20:
	.asciz	"LASM"
	.size	.L.str.20, 5

	.type	.L.str.21,@object               // @.str.21
.L.str.21:
	.asciz	"OWN"
	.size	.L.str.21, 4

	.type	picked,@object                  // @picked
	.section	.rodata,"a",@progbits
	.p2align	2, 0x0
picked:
	.word	0                               // 0x0
	.word	9                               // 0x9
	.word	32                              // 0x20
	.word	48                              // 0x30
	.word	65                              // 0x41
	.word	122                             // 0x7a
	.word	126                             // 0x7e
	.word	127                             // 0x7f
	.word	133                             // 0x85
	.word	160                             // 0xa0
	.word	170                             // 0xaa
	.word	201                             // 0xc9
	.word	223                             // 0xdf
	.word	233                             // 0xe9
	.word	255                             // 0xff
	.word	304                             // 0x130
	.word	305                             // 0x131
	.word	376                             // 0x178
	.word	452                             // 0x1c4
	.word	453                             // 0x1c5
	.word	454                             // 0x1c6
	.word	768                             // 0x300
	.word	913                             // 0x391
	.word	962                             // 0x3c2
	.word	969                             // 0x3c9
	.word	1046                            // 0x416
	.word	1078                            // 0x436
	.word	1488                            // 0x5d0
	.word	1632                            // 0x660
	.word	4256                            // 0x10a0
	.word	7838                            // 0x1e9e
	.word	8199                            // 0x2007
	.word	8201                            // 0x2009
	.word	8232                            // 0x2028
	.word	8364                            // 0x20ac
	.word	8544                            // 0x2160
	.word	11264                           // 0x2c00
	.word	12288                           // 0x3000
	.word	20013                           // 0x4e2d
	.word	42570                           // 0xa64a
	.word	44032                           // 0xac00
	.word	57344                           // 0xe000
	.word	65534                           // 0xfffe
	.word	66560                           // 0x10400
	.word	66600                           // 0x10428
	.word	119808                          // 0x1d400
	.word	125251                          // 0x1e943
	.word	128512                          // 0x1f600
	.word	131072                          // 0x20000
	.word	1114112                         // 0x110000
	.size	picked, 200

	.type	.L.str.22,@object               // @.str.22
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.22:
	.asciz	"%x %x %x %x %d\n"
	.size	.L.str.22, 16

	.type	.L.str.23,@object               // @.str.23
.L.str.23:
	.asciz	"upper"
	.size	.L.str.23, 6

	.type	.L.str.24,@object               // @.str.24
.L.str.24:
	.asciz	"punct"
	.size	.L.str.24, 6

	.type	.L.str.25,@object               // @.str.25
.L.str.25:
	.asciz	"%d %llx\n"
	.size	.L.str.25, 9

	.type	.L.str.26,@object               // @.str.26
.L.str.26:
	.asciz	"none"
	.size	.L.str.26, 5

	.type	.L.str.27,@object               // @.str.27
	.section	.rodata.str4.4,"aMS",@progbits,4
	.p2align	2, 0x0
.L.str.27:
	.word	201                             // 0xc9
	.word	84                              // 0x54
	.word	201                             // 0xc9
	.word	0                               // 0x0
	.size	.L.str.27, 16

	.type	.L.str.28,@object               // @.str.28
	.p2align	2, 0x0
.L.str.28:
	.word	233                             // 0xe9
	.word	116                             // 0x74
	.word	233                             // 0xe9
	.word	0                               // 0x0
	.size	.L.str.28, 16

	.type	.L.str.29,@object               // @.str.29
	.p2align	2, 0x0
.L.str.29:
	.word	97                              // 0x61
	.word	20013                           // 0x4e2d
	.word	101                             // 0x65
	.word	769                             // 0x301
	.word	0                               // 0x0
	.size	.L.str.29, 20

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym environment.own
