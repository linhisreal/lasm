	.text
	.file	"files.c"
	.globl	main                            // -- Begin function main
	.p2align	2
	.type	main,@function
main:                                   // @main
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #192
	.cfi_def_cfa_offset 192
	stp	x29, x30, [sp, #112]            // 16-byte Folded Spill
	str	x25, [sp, #128]                 // 8-byte Folded Spill
	stp	x24, x23, [sp, #144]            // 16-byte Folded Spill
	stp	x22, x21, [sp, #160]            // 16-byte Folded Spill
	stp	x20, x19, [sp, #176]            // 16-byte Folded Spill
	add	x29, sp, #112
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
	mov	x0, xzr
	bl	fflush
	adrp	x20, main.hello
	add	x20, x20, :lo12:main.hello
	mov	w0, #64                         // =0x40
	mov	w1, #1                          // =0x1
	mov	x2, x20
	mov	w3, #13                         // =0xd
	bl	syscall
	adrp	x19, .L.str
	add	x19, x19, :lo12:.L.str
	mov	x1, x0
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	mov	w0, #64                         // =0x40
	mov	w1, #99                         // =0x63
	mov	x2, x20
	mov	w3, #1                          // =0x1
	bl	syscall
	mov	x1, x0
	adrp	x0, .L.str.1
	add	x0, x0, :lo12:.L.str.1
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	adrp	x0, .L.str.24
	add	x0, x0, :lo12:.L.str.24
	add	x1, x29, #28
	add	x2, x29, #24
	sub	x3, x29, #16
	str	xzr, [sp, #8]
	stur	xzr, [x29, #-8]
	stur	xzr, [x29, #-24]
	bl	scanf
	mov	w1, w0
	mov	x0, x19
	bl	printf
	ldp	w2, w1, [x29, #24]
	ldur	d0, [x29, #-16]
	adrp	x0, .L.str.25
	add	x0, x0, :lo12:.L.str.25
	bl	printf
	adrp	x0, .L.str.26
	add	x0, x0, :lo12:.L.str.26
	add	x1, sp, #16
	bl	scanf
	mov	w1, w0
	mov	x0, x19
	bl	printf
	adrp	x0, .L.str.27
	add	x0, x0, :lo12:.L.str.27
	add	x1, sp, #16
	bl	printf
	bl	getchar
	mov	w1, w0
	adrp	x0, .L.str.28
	add	x0, x0, :lo12:.L.str.28
	bl	printf
	adrp	x19, stdin
	mov	w0, #33                         // =0x21
	ldr	x1, [x19, :lo12:stdin]
	bl	ungetc
	mov	w1, w0
	adrp	x0, .L.str.21
	add	x0, x0, :lo12:.L.str.21
	bl	printf
	bl	getchar
	mov	w1, w0
	adrp	x0, .L.str.29
	add	x0, x0, :lo12:.L.str.29
	bl	printf
	ldr	x2, [x19, :lo12:stdin]
	sub	x0, x29, #8
	sub	x1, x29, #24
	bl	getline
	ldur	x2, [x29, #-8]
	mov	x1, x0
	adrp	x0, .L.str.30
	add	x0, x0, :lo12:.L.str.30
	bl	printf
	ldr	x2, [x19, :lo12:stdin]
	sub	x0, x29, #8
	sub	x1, x29, #24
	bl	getline
	ldur	x8, [x29, #-8]
	mov	x1, x0
	add	x8, x8, x0
	adrp	x0, .L.str.8
	add	x0, x0, :lo12:.L.str.8
	ldurb	w8, [x8, #-1]
	cmp	w8, #121
	cset	w2, eq
	bl	printf
.LBB0_1:                                // =>This Inner Loop Header: Depth=1
	bl	getchar
	cmn	w0, #1
	b.eq	.LBB0_3
// %bb.2:                               //   in Loop: Header=BB0_1 Depth=1
	bl	putchar
	b	.LBB0_1
.LBB0_3:
	ldr	x0, [x19, :lo12:stdin]
	bl	feof
	adrp	x22, .L.str
	add	x22, x22, :lo12:.L.str
	cmp	w0, #0
	add	x1, x29, #28
	mov	x0, x22
	cset	w19, ne
	bl	scanf
	mov	w2, w0
	adrp	x0, .L.str.22
	add	x0, x0, :lo12:.L.str.22
	mov	w1, w19
	bl	printf
	ldur	x0, [x29, #-8]
	bl	free
	adrp	x20, .L.str.2
	add	x20, x20, :lo12:.L.str.2
	mov	x0, x20
	bl	remove
	adrp	x19, .L.str.3
	add	x19, x19, :lo12:.L.str.3
	mov	x0, x20
	mov	x1, x19
	bl	fopen
	cmp	x0, #0
	cset	w21, eq
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x0, .L.str.4
	add	x0, x0, :lo12:.L.str.4
	mov	w1, w21
	bl	printf
	adrp	x1, .L.str.5
	add	x1, x1, :lo12:.L.str.5
	mov	x0, x20
	bl	fopen
	adrp	x1, .L.str.7
	add	x1, x1, :lo12:.L.str.7
	mov	w2, #42                         // =0x2a
	mov	w3, #255                        // =0xff
	mov	x23, x0
	bl	fprintf
	adrp	x21, .L.str.6
	add	x21, x21, :lo12:.L.str.6
	mov	w1, w0
	mov	x0, x21
	bl	printf
	mov	x0, x23
	bl	fflush
	mov	x0, x23
	bl	ftell
	mov	x24, x0
	mov	x0, x23
	bl	fgetc
	mov	w2, w0
	adrp	x0, .L.str.8
	add	x0, x0, :lo12:.L.str.8
	mov	x1, x24
	bl	printf
	mov	x0, x23
	bl	rewind
	add	x0, sp, #16
	mov	w1, #64                         // =0x40
	mov	x2, x23
	bl	fgets
	mov	x1, x0
	adrp	x0, .L.str.9
	add	x0, x0, :lo12:.L.str.9
	bl	printf
	adrp	x1, .L.str.10
	add	x1, x1, :lo12:.L.str.10
	add	x2, sp, #12
	add	x3, sp, #8
	mov	x0, x23
	bl	fscanf
	mov	w1, w0
	mov	x0, x22
	bl	printf
	ldp	w25, w24, [sp, #8]
	mov	x0, x23
	bl	ftell
	mov	x3, x0
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	mov	w1, w24
	mov	w2, w25
	bl	printf
	mov	x0, x23
	mov	x1, #-4                         // =0xfffffffffffffffc
	mov	w2, #2                          // =0x2
	bl	fseek
	movi	v0.2d, #0000000000000000
	add	x0, sp, #16
	mov	w1, #1                          // =0x1
	mov	w2, #10                         // =0xa
	mov	x3, x23
	stp	q0, q0, [sp, #16]
	stp	q0, q0, [sp, #48]
	bl	fread
	mov	x1, x0
	mov	x0, x22
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	mov	x0, x23
	bl	feof
	cmp	w0, #0
	mov	x0, x23
	cset	w22, ne
	bl	ferror
	cmp	w0, #0
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	cset	w3, ne
	add	x1, sp, #16
	mov	w2, w22
	bl	printf
	mov	x0, x23
	mov	w1, #6                          // =0x6
	mov	w2, wzr
	bl	fseek
	adrp	x0, .L.str.13
	add	x0, x0, :lo12:.L.str.13
	mov	w1, #1                          // =0x1
	mov	w2, #4                          // =0x4
	mov	x3, x23
	bl	fwrite
	mov	x0, x23
	bl	fclose
	adrp	x1, .L.str.14
	add	x1, x1, :lo12:.L.str.14
	mov	x0, x20
	bl	fopen
	mov	x22, x0
	adrp	x0, .L.str.15
	add	x0, x0, :lo12:.L.str.15
	mov	w1, #2                          // =0x2
	mov	w2, #1                          // =0x1
	mov	x3, x22
	bl	fwrite
	mov	x0, x22
	bl	fflush
	mov	x0, x22
	bl	ftell
	mov	x1, x0
	adrp	x0, .L.str.16
	add	x0, x0, :lo12:.L.str.16
	bl	printf
	mov	x0, x22
	bl	fclose
	adrp	x22, .L.str.17
	add	x22, x22, :lo12:.L.str.17
	mov	x0, x20
	mov	x1, x22
	bl	rename
	mov	x0, x20
	mov	x1, x19
	bl	fopen
	cmp	x0, #0
	mov	x0, x21
	cset	w1, eq
	bl	printf
	mov	x0, x22
	mov	x1, x19
	bl	fopen
	mov	x19, x0
	add	x0, sp, #16
	mov	w1, #8                          // =0x8
	mov	x2, x19
	bl	fgets
	cbz	x0, .LBB0_6
// %bb.4:
	adrp	x20, .L.str.18
	add	x20, x20, :lo12:.L.str.18
.LBB0_5:                                // =>This Inner Loop Header: Depth=1
	add	x1, sp, #16
	mov	x0, x20
	bl	printf
	add	x0, sp, #16
	mov	w1, #8                          // =0x8
	mov	x2, x19
	bl	fgets
	cbnz	x0, .LBB0_5
.LBB0_6:
	adrp	x0, .L.str.20
	add	x0, x0, :lo12:.L.str.20
	mov	w1, #1                          // =0x1
	mov	w2, #1                          // =0x1
	mov	x3, x19
	bl	fwrite
	mov	x1, x0
	adrp	x0, .L.str.19
	add	x0, x0, :lo12:.L.str.19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	mov	x0, x19
	bl	ferror
	cmp	w0, #0
	adrp	x0, .L.str.21
	add	x0, x0, :lo12:.L.str.21
	cset	w1, ne
	bl	printf
	mov	x0, x19
	bl	clearerr
	mov	x0, x19
	bl	ferror
	cmp	w0, #0
	adrp	x0, .L.str.1
	add	x0, x0, :lo12:.L.str.1
	cset	w1, ne
	bl	printf
	mov	x0, x19
	bl	fclose
	adrp	x19, .L.str.17
	add	x19, x19, :lo12:.L.str.17
	mov	x0, x19
	bl	remove
	mov	w20, w0
	str	w0, [sp, #12]
	mov	x0, x19
	bl	remove
	mov	w2, w0
	adrp	x0, .L.str.22
	add	x0, x0, :lo12:.L.str.22
	mov	w1, w20
	bl	printf
	mov	w0, #22                         // =0x16
	bl	strerror
	mov	x19, x0
	mov	w0, wzr
	bl	strerror
	mov	x20, x0
	mov	w0, #1234                       // =0x4d2
	bl	strerror
	mov	x3, x0
	adrp	x0, .L.str.23
	add	x0, x0, :lo12:.L.str.23
	mov	x1, x19
	mov	x2, x20
	bl	printf
	mov	w0, wzr
	.cfi_def_cfa wsp, 192
	ldp	x20, x19, [sp, #176]            // 16-byte Folded Reload
	ldr	x25, [sp, #128]                 // 8-byte Folded Reload
	ldp	x22, x21, [sp, #160]            // 16-byte Folded Reload
	ldp	x24, x23, [sp, #144]            // 16-byte Folded Reload
	ldp	x29, x30, [sp, #112]            // 16-byte Folded Reload
	add	sp, sp, #192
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
	ret
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cfi_endproc
                                        // -- End function
	.type	main.hello,@object              // @main.hello
	.section	.rodata,"a",@progbits
main.hello:
	.asciz	"from syscall\n"
	.size	main.hello, 14

	.type	.L.str,@object                  // @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"%d"
	.size	.L.str, 3

	.type	.L.str.1,@object                // @.str.1
.L.str.1:
	.asciz	" %d\n"
	.size	.L.str.1, 5

	.type	.L.str.2,@object                // @.str.2
.L.str.2:
	.asciz	"lasm-test.txt"
	.size	.L.str.2, 14

	.type	.L.str.3,@object                // @.str.3
.L.str.3:
	.asciz	"r"
	.size	.L.str.3, 2

	.type	.L.str.4,@object                // @.str.4
.L.str.4:
	.asciz	"%d %s\n"
	.size	.L.str.4, 7

	.type	.L.str.5,@object                // @.str.5
.L.str.5:
	.asciz	"w+"
	.size	.L.str.5, 3

	.type	.L.str.6,@object                // @.str.6
.L.str.6:
	.asciz	"%d\n"
	.size	.L.str.6, 4

	.type	.L.str.7,@object                // @.str.7
.L.str.7:
	.asciz	"first line\nsecond %d %x\nlast"
	.size	.L.str.7, 29

	.type	.L.str.8,@object                // @.str.8
.L.str.8:
	.asciz	"%ld %d\n"
	.size	.L.str.8, 8

	.type	.L.str.9,@object                // @.str.9
.L.str.9:
	.asciz	"%s"
	.size	.L.str.9, 3

	.type	.L.str.10,@object               // @.str.10
.L.str.10:
	.asciz	"second %d %x"
	.size	.L.str.10, 13

	.type	.L.str.11,@object               // @.str.11
.L.str.11:
	.asciz	" %d %d %ld\n"
	.size	.L.str.11, 12

	.type	.L.str.12,@object               // @.str.12
.L.str.12:
	.asciz	" %s %d %d\n"
	.size	.L.str.12, 11

	.type	.L.str.13,@object               // @.str.13
.L.str.13:
	.asciz	"LINE"
	.size	.L.str.13, 5

	.type	.L.str.14,@object               // @.str.14
.L.str.14:
	.asciz	"a"
	.size	.L.str.14, 2

	.type	.L.str.15,@object               // @.str.15
.L.str.15:
	.asciz	"!\n"
	.size	.L.str.15, 3

	.type	.L.str.16,@object               // @.str.16
.L.str.16:
	.asciz	"%ld\n"
	.size	.L.str.16, 5

	.type	.L.str.17,@object               // @.str.17
.L.str.17:
	.asciz	"lasm-test-2.txt"
	.size	.L.str.17, 16

	.type	.L.str.18,@object               // @.str.18
.L.str.18:
	.asciz	"[%s]"
	.size	.L.str.18, 5

	.type	.L.str.19,@object               // @.str.19
.L.str.19:
	.asciz	"\n%d"
	.size	.L.str.19, 4

	.type	.L.str.20,@object               // @.str.20
.L.str.20:
	.asciz	"x"
	.size	.L.str.20, 2

	.type	.L.str.21,@object               // @.str.21
.L.str.21:
	.asciz	" %d"
	.size	.L.str.21, 4

	.type	.L.str.22,@object               // @.str.22
.L.str.22:
	.asciz	"%d %d\n"
	.size	.L.str.22, 7

	.type	.L.str.23,@object               // @.str.23
.L.str.23:
	.asciz	"%s, %s, %s\n"
	.size	.L.str.23, 12

	.type	.L.str.24,@object               // @.str.24
.L.str.24:
	.asciz	"%d + %d = %lf"
	.size	.L.str.24, 14

	.type	.L.str.25,@object               // @.str.25
.L.str.25:
	.asciz	" %d %d %g\n"
	.size	.L.str.25, 11

	.type	.L.str.26,@object               // @.str.26
.L.str.26:
	.asciz	"%5s"
	.size	.L.str.26, 4

	.type	.L.str.27,@object               // @.str.27
.L.str.27:
	.asciz	" %s"
	.size	.L.str.27, 4

	.type	.L.str.28,@object               // @.str.28
.L.str.28:
	.asciz	" %c"
	.size	.L.str.28, 4

	.type	.L.str.29,@object               // @.str.29
.L.str.29:
	.asciz	" %c\n"
	.size	.L.str.29, 5

	.type	.L.str.30,@object               // @.str.30
.L.str.30:
	.asciz	"%ld %s"
	.size	.L.str.30, 7

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym main.hello
