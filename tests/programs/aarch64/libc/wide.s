	.text
	.file	"wide.c"
	.globl	main                            // -- Begin function main
	.p2align	2
	.type	main,@function
main:                                   // @main
	.cfi_startproc
// %bb.0:
	stp	x29, x30, [sp, #-80]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 80
	str	x28, [sp, #16]                  // 8-byte Folded Spill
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
	.cfi_offset w28, -64
	.cfi_offset w30, -72
	.cfi_offset w29, -80
	sub	sp, sp, #672
	adrp	x1, .L.str.1
	add	x1, x1, :lo12:.L.str.1
	mov	w0, #6                          // =0x6
	bl	setlocale
	bl	puts
	adrp	x1, .L.str.2
	add	x1, x1, :lo12:.L.str.2
	sub	x0, x29, #256
	mov	w2, #64                         // =0x40
	bl	mbstowcs
	ldur	w2, [x29, #-252]
	ldur	w3, [x29, #-232]
	mov	x1, x0
	ldur	w4, [x29, #-224]
	adrp	x0, .L.str.3
	add	x0, x0, :lo12:.L.str.3
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	add	x0, sp, #32
	sub	x1, x29, #256
	mov	w2, #128                        // =0x80
	bl	wcstombs
	mov	x19, x0
	sub	x0, x29, #256
	str	w19, [sp, #28]
	bl	wcslen
	mov	x3, x0
	adrp	x0, .L.str.4
	add	x0, x0, :lo12:.L.str.4
	add	x2, sp, #32
	mov	w1, w19
                                        // kill: def $w3 killed $w3 killed $x3
	bl	printf
	adrp	x1, .L.str.6
	add	x1, x1, :lo12:.L.str.6
	add	x0, sp, #160
	mov	w2, #2                          // =0x2
	bl	mbtowc
	mov	w19, w0
	adrp	x1, .L.str.7
	add	x1, x1, :lo12:.L.str.7
	add	x0, sp, #160
	mov	w2, #3                          // =0x3
	bl	mbtowc
	mov	w20, w0
	adrp	x1, .L.str.8
	add	x1, x1, :lo12:.L.str.8
	add	x0, sp, #160
	mov	w2, #4                          // =0x4
	bl	mbtowc
	mov	w21, w0
	adrp	x1, .L.str.9
	add	x1, x1, :lo12:.L.str.9
	add	x0, sp, #160
	mov	w2, #2                          // =0x2
	bl	mbtowc
	mov	w4, w0
	adrp	x0, .L.str.5
	add	x0, x0, :lo12:.L.str.5
	mov	w1, w19
	mov	w2, w20
	mov	w3, w21
	bl	printf
	adrp	x1, .L.str.10
	add	x1, x1, :lo12:.L.str.10
	add	x0, sp, #160
	add	x3, sp, #16
	mov	w2, #1                          // =0x1
	str	xzr, [sp, #16]
	bl	mbrtowc
	mov	x1, x0
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	adrp	x1, .L.str.12
	add	x1, x1, :lo12:.L.str.12
	add	x0, sp, #160
	add	x3, sp, #16
	mov	w2, #2                          // =0x2
	bl	mbrtowc
	ldr	w2, [sp, #160]
	mov	x1, x0
	adrp	x0, .L.str.13
	add	x0, x0, :lo12:.L.str.13
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	add	x0, sp, #32
	mov	w1, #57343                      // =0xdfff
	bl	wctomb
	mov	w19, w0
	add	x0, sp, #32
	mov	w1, #2047                       // =0x7ff
	bl	wctomb
	mov	w2, w0
	adrp	x0, .L.str.14
	add	x0, x0, :lo12:.L.str.14
	mov	w1, w19
	bl	printf
	adrp	x1, .L.str.15
	add	x1, x1, :lo12:.L.str.15
	add	x0, sp, #160
	bl	wcscpy
	adrp	x1, .L.str.16
	add	x1, x1, :lo12:.L.str.16
	add	x0, sp, #160
	bl	wcscat
	adrp	x1, .L.str.17
	add	x1, x1, :lo12:.L.str.17
	add	x0, sp, #160
	add	x2, x29, #24
	bl	wcstok
	cbz	x0, .LBB0_3
// %bb.1:
	mov	x1, x0
	adrp	x19, .L.str.18
	add	x19, x19, :lo12:.L.str.18
	adrp	x20, .L.str.17
	add	x20, x20, :lo12:.L.str.17
.LBB0_2:                                // =>This Inner Loop Header: Depth=1
	mov	x0, x19
	bl	printf
	add	x2, x29, #24
	mov	x0, xzr
	mov	x1, x20
	bl	wcstok
	mov	x1, x0
	cbnz	x0, .LBB0_2
.LBB0_3:
	adrp	x0, .L.str.20
	add	x0, x0, :lo12:.L.str.20
	mov	w1, #120                        // =0x78
	bl	wcschr
	cmp	x0, #0
	adrp	x0, .L.str.21
	add	x0, x0, :lo12:.L.str.21
	mov	w1, #97                         // =0x61
	cset	w19, eq
	bl	wcsrchr
	mov	x20, x0
	adrp	x0, .L.str.22
	add	x0, x0, :lo12:.L.str.22
	adrp	x1, .L.str.23
	add	x1, x1, :lo12:.L.str.23
	bl	wcsstr
	mov	x4, x0
	adrp	x0, .L.str.19
	add	x0, x0, :lo12:.L.str.19
	mov	w1, #1                          // =0x1
	mov	w2, w19
	mov	x3, x20
	bl	printf
	adrp	x0, .L.str.24
	add	x0, x0, :lo12:.L.str.24
	add	x1, x29, #24
	mov	w2, wzr
	bl	wcstol
	mov	x19, x0
	ldr	x20, [x29, #24]
	adrp	x0, .L.str.26
	add	x0, x0, :lo12:.L.str.26
	mov	x1, xzr
	str	w19, [sp, #28]
	bl	wcstod
	adrp	x0, .L.str.25
	add	x0, x0, :lo12:.L.str.25
	mov	w1, w19
	mov	x2, x20
	bl	printf
	mov	w0, #113                        // =0x71
	bl	towupper
	mov	w19, w0
	mov	w0, #49                         // =0x31
	bl	iswalpha
	cmp	w0, #0
	adrp	x0, .L.str.27
	add	x0, x0, :lo12:.L.str.27
	cset	w2, ne
	mov	w1, w19
	bl	printf
	adrp	x0, .L.str.28
	add	x0, x0, :lo12:.L.str.28
	adrp	x1, .L.str.29
	add	x1, x1, :lo12:.L.str.29
	adrp	x3, .L.str.30
	add	x3, x3, :lo12:.L.str.30
	adrp	x4, .L.str.31
	add	x4, x4, :lo12:.L.str.31
	sub	x5, x29, #256
	mov	w2, #233                        // =0xe9
	bl	printf
	adrp	x20, .L.str.11
	add	x20, x20, :lo12:.L.str.11
	mov	w1, w0
	mov	x0, x20
	bl	printf
	mov	w0, #10                         // =0xa
	bl	putchar
	adrp	x21, .L.str.34
	add	x21, x21, :lo12:.L.str.34
	adrp	x2, .L.str.33
	add	x2, x2, :lo12:.L.str.33
	adrp	x5, .L.str.35
	add	x5, x5, :lo12:.L.str.35
	adrp	x6, .L.str.36
	add	x6, x6, :lo12:.L.str.36
	add	x0, sp, #160
	mov	w1, #64                         // =0x40
	mov	x3, x21
	mov	w4, #233                        // =0xe9
	mov	w7, #-42                        // =0xffffffd6
	adrp	x22, .L.str.37
	add	x22, x22, :lo12:.L.str.37
	str	x22, [sp]
	bl	swprintf
	mov	w1, w0
	mov	x0, x20
	bl	printf
	add	x0, sp, #160
	bl	wcslen
	mov	x1, x0
	adrp	x0, .L.str.38
	add	x0, x0, :lo12:.L.str.38
	add	x2, sp, #160
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	adrp	x2, .L.str.40
	add	x2, x2, :lo12:.L.str.40
	add	x0, sp, #160
	mov	w1, #4                          // =0x4
	mov	w3, #12345                      // =0x3039
	bl	swprintf
	adrp	x19, .L.str.39
	add	x19, x19, :lo12:.L.str.39
	mov	w1, w0
	mov	x0, x19
	bl	printf
	adrp	x0, .L.str.41
	add	x0, x0, :lo12:.L.str.41
	adrp	x1, .L.str.42
	add	x1, x1, :lo12:.L.str.42
	add	x2, sp, #12
	add	x3, sp, #160
	add	x4, sp, #28
	add	x5, sp, #32
	add	x6, sp, #8
	str	xzr, [sp, #8]
	bl	swscanf
	mov	w1, w0
	mov	x0, x20
	bl	printf
	ldp	w5, w1, [sp, #8]
	ldr	w3, [sp, #28]
	adrp	x0, .L.str.43
	add	x0, x0, :lo12:.L.str.43
	add	x2, sp, #160
	add	x4, sp, #32
	bl	printf
	adrp	x0, .L.str.44
	add	x0, x0, :lo12:.L.str.44
	adrp	x1, .L.str.45
	add	x1, x1, :lo12:.L.str.45
	sub	x2, x29, #256
	add	x3, sp, #160
	bl	sscanf
	mov	w1, w0
	mov	x0, x20
	bl	printf
	ldp	w23, w24, [x29, #-256]
	sub	x0, x29, #256
	bl	wcslen
	mov	x3, x0
	adrp	x0, .L.str.46
	add	x0, x0, :lo12:.L.str.46
	add	x4, sp, #160
	mov	w1, w23
	mov	w2, w24
                                        // kill: def $w3 killed $w3 killed $x3
	bl	printf
	adrp	x23, .L.str.47
	add	x23, x23, :lo12:.L.str.47
	adrp	x1, .L.str.48
	add	x1, x1, :lo12:.L.str.48
	mov	x0, x23
	bl	fopen
	adrp	x1, .L.str.49
	add	x1, x1, :lo12:.L.str.49
	mov	x2, x22
	mov	w3, #7                          // =0x7
	mov	x4, x21
	mov	x24, x0
	bl	fwprintf
	mov	w1, w0
	mov	x0, x20
	bl	printf
	adrp	x0, .L.str.50
	add	x0, x0, :lo12:.L.str.50
	mov	x1, x24
	bl	fputws
	mov	w0, #62976                      // =0xf600
	mov	x1, x24
	movk	w0, #1, lsl #16
	bl	fputwc
	mov	x0, x24
	bl	fclose
	adrp	x1, .L.str.51
	add	x1, x1, :lo12:.L.str.51
	mov	x0, x23
	bl	fopen
	mov	x20, x0
	add	x0, sp, #160
	mov	w1, #64                         // =0x40
	mov	x2, x20
	bl	fgetws
	adrp	x8, .L.str.52
	add	x8, x8, :lo12:.L.str.52
	cmp	x0, #0
	adrp	x9, .L.str.53
	add	x9, x9, :lo12:.L.str.53
	add	x0, sp, #160
	csel	x21, x9, x8, eq
	bl	wcslen
	mov	x2, x0
	adrp	x0, .L.str.54
	add	x0, x0, :lo12:.L.str.54
	add	x3, sp, #160
	mov	x1, x21
                                        // kill: def $w2 killed $w2 killed $x2
	bl	printf
	adrp	x1, .L.str.55
	add	x1, x1, :lo12:.L.str.55
	sub	x2, x29, #256
	add	x3, sp, #12
	mov	x0, x20
	bl	fwscanf
	ldr	w3, [sp, #12]
	mov	w1, w0
	str	w0, [sp, #28]
	adrp	x0, .L.str.56
	add	x0, x0, :lo12:.L.str.56
	sub	x2, x29, #256
	bl	printf
	mov	x0, x20
	bl	fgetwc
	mov	w1, w0
	str	w0, [sp, #28]
	adrp	x0, .L.str.57
	add	x0, x0, :lo12:.L.str.57
	bl	printf
	mov	x0, x20
	bl	fgetwc
	cmn	w0, #1
	mov	x0, x19
	cset	w1, eq
	bl	printf
	mov	x0, x20
	bl	fclose
	mov	x0, x23
	bl	remove
	mov	w0, wzr
	add	sp, sp, #672
	.cfi_def_cfa wsp, 80
	ldp	x20, x19, [sp, #64]             // 16-byte Folded Reload
	ldr	x28, [sp, #16]                  // 8-byte Folded Reload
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
	.cfi_restore w28
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cfi_endproc
                                        // -- End function
	.type	.L.str.1,@object                // @.str.1
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.1:
	.asciz	"C.UTF-8"
	.size	.L.str.1, 8

	.type	.L.str.2,@object                // @.str.2
.L.str.2:
	.asciz	"h\303\251llo \342\202\254 \360\237\230\200"
	.size	.L.str.2, 16

	.type	.L.str.3,@object                // @.str.3
.L.str.3:
	.asciz	"%d %x %x %x\n"
	.size	.L.str.3, 13

	.type	.L.str.4,@object                // @.str.4
.L.str.4:
	.asciz	"%d %s %d\n"
	.size	.L.str.4, 10

	.type	.L.str.5,@object                // @.str.5
.L.str.5:
	.asciz	"%d %d %d %d\n"
	.size	.L.str.5, 13

	.type	.L.str.6,@object                // @.str.6
.L.str.6:
	.asciz	"\300\200"
	.size	.L.str.6, 3

	.type	.L.str.7,@object                // @.str.7
.L.str.7:
	.asciz	"\355\240\200"
	.size	.L.str.7, 4

	.type	.L.str.8,@object                // @.str.8
.L.str.8:
	.asciz	"\364\220\200\200"
	.size	.L.str.8, 5

	.type	.L.str.9,@object                // @.str.9
.L.str.9:
	.asciz	"\342\202"
	.size	.L.str.9, 3

	.type	.L.str.10,@object               // @.str.10
.L.str.10:
	.asciz	"\342"
	.size	.L.str.10, 2

	.type	.L.str.11,@object               // @.str.11
.L.str.11:
	.asciz	"%d"
	.size	.L.str.11, 3

	.type	.L.str.12,@object               // @.str.12
.L.str.12:
	.asciz	"\202\254"
	.size	.L.str.12, 3

	.type	.L.str.13,@object               // @.str.13
.L.str.13:
	.asciz	" %d %x\n"
	.size	.L.str.13, 8

	.type	.L.str.14,@object               // @.str.14
.L.str.14:
	.asciz	"%d %d\n"
	.size	.L.str.14, 7

	.type	.L.str.15,@object               // @.str.15
	.section	.rodata.str4.4,"aMS",@progbits,4
	.p2align	2, 0x0
.L.str.15:
	.word	111                             // 0x6f
	.word	110                             // 0x6e
	.word	101                             // 0x65
	.word	44                              // 0x2c
	.word	32                              // 0x20
	.word	116                             // 0x74
	.word	119                             // 0x77
	.word	111                             // 0x6f
	.word	0                               // 0x0
	.size	.L.str.15, 36

	.type	.L.str.16,@object               // @.str.16
	.p2align	2, 0x0
.L.str.16:
	.word	59                              // 0x3b
	.word	116                             // 0x74
	.word	104                             // 0x68
	.word	114                             // 0x72
	.word	101                             // 0x65
	.word	101                             // 0x65
	.word	0                               // 0x0
	.size	.L.str.16, 28

	.type	.L.str.17,@object               // @.str.17
	.p2align	2, 0x0
.L.str.17:
	.word	44                              // 0x2c
	.word	32                              // 0x20
	.word	59                              // 0x3b
	.word	0                               // 0x0
	.size	.L.str.17, 16

	.type	.L.str.18,@object               // @.str.18
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.18:
	.asciz	"[%ls]"
	.size	.L.str.18, 6

	.type	.L.str.19,@object               // @.str.19
.L.str.19:
	.asciz	" %d %d %ls %ls\n"
	.size	.L.str.19, 16

	.type	.L.str.20,@object               // @.str.20
	.section	.rodata.str4.4,"aMS",@progbits,4
	.p2align	2, 0x0
.L.str.20:
	.word	97                              // 0x61
	.word	98                              // 0x62
	.word	99                              // 0x63
	.word	0                               // 0x0
	.size	.L.str.20, 16

	.type	.L.str.21,@object               // @.str.21
	.p2align	2, 0x0
.L.str.21:
	.word	97                              // 0x61
	.word	98                              // 0x62
	.word	97                              // 0x61
	.word	98                              // 0x62
	.word	0                               // 0x0
	.size	.L.str.21, 20

	.type	.L.str.22,@object               // @.str.22
	.p2align	2, 0x0
.L.str.22:
	.word	110                             // 0x6e
	.word	101                             // 0x65
	.word	101                             // 0x65
	.word	100                             // 0x64
	.word	108                             // 0x6c
	.word	101                             // 0x65
	.word	32                              // 0x20
	.word	105                             // 0x69
	.word	110                             // 0x6e
	.word	32                              // 0x20
	.word	104                             // 0x68
	.word	97                              // 0x61
	.word	121                             // 0x79
	.word	0                               // 0x0
	.size	.L.str.22, 56

	.type	.L.str.23,@object               // @.str.23
	.p2align	2, 0x0
.L.str.23:
	.word	105                             // 0x69
	.word	110                             // 0x6e
	.word	0                               // 0x0
	.size	.L.str.23, 12

	.type	.L.str.24,@object               // @.str.24
	.p2align	2, 0x0
.L.str.24:
	.word	32                              // 0x20
	.word	45                              // 0x2d
	.word	48                              // 0x30
	.word	120                             // 0x78
	.word	49                              // 0x31
	.word	102                             // 0x66
	.word	122                             // 0x7a
	.word	0                               // 0x0
	.size	.L.str.24, 32

	.type	.L.str.25,@object               // @.str.25
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.25:
	.asciz	"%d %ls %g\n"
	.size	.L.str.25, 11

	.type	.L.str.26,@object               // @.str.26
	.section	.rodata.str4.4,"aMS",@progbits,4
	.p2align	2, 0x0
.L.str.26:
	.word	50                              // 0x32
	.word	46                              // 0x2e
	.word	53                              // 0x35
	.word	101                             // 0x65
	.word	51                              // 0x33
	.word	0                               // 0x0
	.size	.L.str.26, 24

	.type	.L.str.27,@object               // @.str.27
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.27:
	.asciz	"%c %d\n"
	.size	.L.str.27, 7

	.type	.L.str.28,@object               // @.str.28
.L.str.28:
	.asciz	"[%5ls|%-4lc|%.4ls|%.6ls|%S]"
	.size	.L.str.28, 28

	.type	.L.str.29,@object               // @.str.29
	.section	.rodata.str4.4,"aMS",@progbits,4
	.p2align	2, 0x0
.L.str.29:
	.word	233                             // 0xe9
	.word	0                               // 0x0
	.size	.L.str.29, 8

	.type	.L.str.30,@object               // @.str.30
	.p2align	2, 0x0
.L.str.30:
	.word	97                              // 0x61
	.word	8364                            // 0x20ac
	.word	98                              // 0x62
	.word	0                               // 0x0
	.size	.L.str.30, 16

	.type	.L.str.31,@object               // @.str.31
	.p2align	2, 0x0
.L.str.31:
	.word	97                              // 0x61
	.word	8364                            // 0x20ac
	.word	8364                            // 0x20ac
	.word	0                               // 0x0
	.size	.L.str.31, 16

	.type	.L.str.33,@object               // @.str.33
	.p2align	2, 0x0
.L.str.33:
	.word	91                              // 0x5b
	.word	37                              // 0x25
	.word	53                              // 0x35
	.word	115                             // 0x73
	.word	124                             // 0x7c
	.word	37                              // 0x25
	.word	45                              // 0x2d
	.word	52                              // 0x34
	.word	108                             // 0x6c
	.word	99                              // 0x63
	.word	124                             // 0x7c
	.word	37                              // 0x25
	.word	46                              // 0x2e
	.word	50                              // 0x32
	.word	108                             // 0x6c
	.word	115                             // 0x73
	.word	124                             // 0x7c
	.word	37                              // 0x25
	.word	46                              // 0x2e
	.word	51                              // 0x33
	.word	115                             // 0x73
	.word	124                             // 0x7c
	.word	37                              // 0x25
	.word	48                              // 0x30
	.word	53                              // 0x35
	.word	100                             // 0x64
	.word	124                             // 0x7c
	.word	37                              // 0x25
	.word	108                             // 0x6c
	.word	115                             // 0x73
	.word	93                              // 0x5d
	.word	0                               // 0x0
	.size	.L.str.33, 128

	.type	.L.str.34,@object               // @.str.34
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.34:
	.asciz	"\303\251"
	.size	.L.str.34, 3

	.type	.L.str.35,@object               // @.str.35
	.section	.rodata.str4.4,"aMS",@progbits,4
	.p2align	2, 0x0
.L.str.35:
	.word	8364                            // 0x20ac
	.word	8364                            // 0x20ac
	.word	8364                            // 0x20ac
	.word	0                               // 0x0
	.size	.L.str.35, 16

	.type	.L.str.36,@object               // @.str.36
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.36:
	.asciz	"\303\251\303\251\303\251\303\251"
	.size	.L.str.36, 9

	.type	.L.str.37,@object               // @.str.37
	.section	.rodata.str4.4,"aMS",@progbits,4
	.p2align	2, 0x0
.L.str.37:
	.word	8364                            // 0x20ac
	.word	0                               // 0x0
	.size	.L.str.37, 8

	.type	.L.str.38,@object               // @.str.38
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.38:
	.asciz	" %d %ls"
	.size	.L.str.38, 8

	.type	.L.str.39,@object               // @.str.39
.L.str.39:
	.asciz	" %d\n"
	.size	.L.str.39, 5

	.type	.L.str.40,@object               // @.str.40
	.section	.rodata.str4.4,"aMS",@progbits,4
	.p2align	2, 0x0
.L.str.40:
	.word	37                              // 0x25
	.word	100                             // 0x64
	.word	0                               // 0x0
	.size	.L.str.40, 12

	.type	.L.str.41,@object               // @.str.41
	.p2align	2, 0x0
.L.str.41:
	.word	49                              // 0x31
	.word	50                              // 0x32
	.word	32                              // 0x20
	.word	8364                            // 0x20ac
	.word	8364                            // 0x20ac
	.word	8364                            // 0x20ac
	.word	32                              // 0x20
	.word	120                             // 0x78
	.word	32                              // 0x20
	.word	48                              // 0x30
	.word	120                             // 0x78
	.word	49                              // 0x31
	.word	102                             // 0x66
	.word	0                               // 0x0
	.size	.L.str.41, 56

	.type	.L.str.42,@object               // @.str.42
	.p2align	2, 0x0
.L.str.42:
	.word	37                              // 0x25
	.word	100                             // 0x64
	.word	32                              // 0x20
	.word	37                              // 0x25
	.word	50                              // 0x32
	.word	108                             // 0x6c
	.word	115                             // 0x73
	.word	37                              // 0x25
	.word	110                             // 0x6e
	.word	37                              // 0x25
	.word	115                             // 0x73
	.word	32                              // 0x20
	.word	37                              // 0x25
	.word	42                              // 0x2a
	.word	99                              // 0x63
	.word	32                              // 0x20
	.word	37                              // 0x25
	.word	105                             // 0x69
	.word	0                               // 0x0
	.size	.L.str.42, 76

	.type	.L.str.43,@object               // @.str.43
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.43:
	.asciz	" %d %ls %d %s %d\n"
	.size	.L.str.43, 18

	.type	.L.str.44,@object               // @.str.44
.L.str.44:
	.asciz	"\303\251\303\250 abc"
	.size	.L.str.44, 9

	.type	.L.str.45,@object               // @.str.45
.L.str.45:
	.asciz	"%ls %l[a-b]"
	.size	.L.str.45, 12

	.type	.L.str.46,@object               // @.str.46
.L.str.46:
	.asciz	" %x %x %d %ls\n"
	.size	.L.str.46, 15

	.type	.L.str.47,@object               // @.str.47
.L.str.47:
	.asciz	"lasm-wide.txt"
	.size	.L.str.47, 14

	.type	.L.str.48,@object               // @.str.48
.L.str.48:
	.asciz	"w"
	.size	.L.str.48, 2

	.type	.L.str.49,@object               // @.str.49
	.section	.rodata.str4.4,"aMS",@progbits,4
	.p2align	2, 0x0
.L.str.49:
	.word	37                              // 0x25
	.word	108                             // 0x6c
	.word	115                             // 0x73
	.word	32                              // 0x20
	.word	37                              // 0x25
	.word	100                             // 0x64
	.word	32                              // 0x20
	.word	37                              // 0x25
	.word	115                             // 0x73
	.word	10                              // 0xa
	.word	0                               // 0x0
	.size	.L.str.49, 44

	.type	.L.str.50,@object               // @.str.50
	.p2align	2, 0x0
.L.str.50:
	.word	116                             // 0x74
	.word	119                             // 0x77
	.word	111                             // 0x6f
	.word	8364                            // 0x20ac
	.word	32                              // 0x20
	.word	56                              // 0x38
	.word	0                               // 0x0
	.size	.L.str.50, 28

	.type	.L.str.51,@object               // @.str.51
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.51:
	.asciz	"r"
	.size	.L.str.51, 2

	.type	.L.str.52,@object               // @.str.52
.L.str.52:
	.asciz	"read"
	.size	.L.str.52, 5

	.type	.L.str.53,@object               // @.str.53
.L.str.53:
	.asciz	"none"
	.size	.L.str.53, 5

	.type	.L.str.54,@object               // @.str.54
.L.str.54:
	.asciz	" %s %d %ls"
	.size	.L.str.54, 11

	.type	.L.str.55,@object               // @.str.55
	.section	.rodata.str4.4,"aMS",@progbits,4
	.p2align	2, 0x0
.L.str.55:
	.word	37                              // 0x25
	.word	108                             // 0x6c
	.word	115                             // 0x73
	.word	32                              // 0x20
	.word	37                              // 0x25
	.word	100                             // 0x64
	.word	0                               // 0x0
	.size	.L.str.55, 28

	.type	.L.str.56,@object               // @.str.56
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.56:
	.asciz	"%d %ls %d"
	.size	.L.str.56, 10

	.type	.L.str.57,@object               // @.str.57
.L.str.57:
	.asciz	" %x"
	.size	.L.str.57, 4

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
