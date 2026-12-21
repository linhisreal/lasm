# exit: 3
	.text
	.file	"streams_c.c"
	.globl	main                            // -- Begin function main
	.p2align	2
	.type	main,@function
main:                                   // @main
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #288
	.cfi_def_cfa_offset 288
	stp	x29, x30, [sp, #224]            // 16-byte Folded Spill
	stp	x28, x23, [sp, #240]            // 16-byte Folded Spill
	stp	x22, x21, [sp, #256]            // 16-byte Folded Spill
	stp	x20, x19, [sp, #272]            // 16-byte Folded Spill
	add	x29, sp, #224
	.cfi_def_cfa w29, 64
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -24
	.cfi_offset w22, -32
	.cfi_offset w23, -40
	.cfi_offset w28, -48
	.cfi_offset w30, -56
	.cfi_offset w29, -64
	adrp	x0, .L.str
	add	x0, x0, :lo12:.L.str
	mov	w1, #511                        // =0x1ff
	stp	xzr, xzr, [sp, #104]
	bl	mkdir
	adrp	x0, .L.str.1
	add	x0, x0, :lo12:.L.str.1
	adrp	x1, .L.str.3
	add	x1, x1, :lo12:.L.str.3
	bl	fopen
	mov	x19, x0
	bl	flockfile
	cmp	x19, #0
	mov	x0, x19
	cset	w20, ne
	bl	ftrylockfile
	mov	w2, w0
	adrp	x0, .L.str.4
	add	x0, x0, :lo12:.L.str.4
	mov	w1, w20
	bl	printf
	mov	w1, #102                        // =0x66
	mov	w20, #1                         // =0x1
	adrp	x21, .L.str.5
	add	x21, x21, :lo12:.L.str.5
	b	.LBB0_3
.LBB0_1:                                //   in Loop: Header=BB0_3 Depth=1
	add	x9, x8, #1
	str	x9, [x19, #40]
	strb	w1, [x8]
.LBB0_2:                                //   in Loop: Header=BB0_3 Depth=1
	ldrb	w1, [x21, x20]
	add	x20, x20, #1
	cmp	x20, #19
	b.eq	.LBB0_5
.LBB0_3:                                // =>This Inner Loop Header: Depth=1
	ldp	x8, x9, [x19, #40]
	cmp	x8, x9
	b.lo	.LBB0_1
// %bb.4:                               //   in Loop: Header=BB0_3 Depth=1
	mov	x0, x19
	bl	__overflow
	b	.LBB0_2
.LBB0_5:
	mov	w0, #116                        // =0x74
	mov	x1, x19
	bl	putc_unlocked
	adrp	x0, .L.str.6
	add	x0, x0, :lo12:.L.str.6
	mov	x1, x19
	bl	fputs_unlocked
	adrp	x0, .L.str.7
	add	x0, x0, :lo12:.L.str.7
	mov	w1, #1                          // =0x1
	mov	w2, #3                          // =0x3
	mov	x3, x19
	bl	fwrite_unlocked
	mov	x0, x19
	bl	funlockfile
	mov	x0, x19
	bl	ftell
	mov	x1, x0
	adrp	x0, .L.str.8
	add	x0, x0, :lo12:.L.str.8
	bl	printf
	mov	x0, x19
	mov	x1, xzr
	mov	w2, wzr
	bl	fseek
	mov	x0, x19
	bl	getc_unlocked
	ldp	x8, x9, [x19, #8]
	mov	w20, w0
	cmp	x8, x9
	b.hs	.LBB0_7
// %bb.6:
	add	x9, x8, #1
	str	x9, [x19, #8]
	ldrb	w2, [x8]
	b	.LBB0_8
.LBB0_7:
	mov	x0, x19
	bl	__uflow
	mov	w2, w0
.LBB0_8:
	ldr	w8, [x19]
	adrp	x0, .L.str.9
	add	x0, x0, :lo12:.L.str.9
	mov	w1, w20
	ubfx	w3, w8, #4, #1
	bl	printf
	add	x0, sp, #112
	add	x1, sp, #104
	mov	w2, #10                         // =0xa
	mov	x3, x19
	bl	__getdelim
	adrp	x20, .L.str.10
	add	x20, x20, :lo12:.L.str.10
	mov	x1, x0
	mov	x0, x20
	bl	printf
	ldr	x1, [sp, #112]
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	bl	printf
	add	x0, sp, #112
	add	x1, sp, #104
	mov	w2, #58                         // =0x3a
	mov	x3, x19
	bl	__getdelim
	mov	x1, x0
	mov	x0, x20
	bl	printf
	ldr	x0, [sp, #112]
	bl	puts
	sub	x0, x29, #100
	mov	w1, #1                          // =0x1
	mov	w2, #50                         // =0x32
	mov	x3, x19
	bl	fread_unlocked
	mov	x1, x0
	adrp	x0, .L.str.13
	add	x0, x0, :lo12:.L.str.13
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	mov	x0, x19
	bl	feof_unlocked
	ldr	w8, [x19]
	cmp	w0, #0
	mov	x0, x19
	cset	w21, ne
	ubfx	w20, w8, #4, #1
	bl	ferror_unlocked
	ldp	x8, x9, [x19, #8]
	mov	w22, w0
	cmp	x8, x9
	b.hs	.LBB0_10
// %bb.9:
	add	x9, x8, #1
	str	x9, [x19, #8]
	ldrb	w4, [x8]
	b	.LBB0_11
.LBB0_10:
	mov	x0, x19
	bl	__uflow
	mov	w4, w0
.LBB0_11:
	adrp	x0, .L.str.14
	add	x0, x0, :lo12:.L.str.14
	mov	w1, w21
	mov	w2, w20
	mov	w3, w22
	bl	printf
	mov	x0, x19
	bl	clearerr_unlocked
	ldr	w8, [x19]
	adrp	x0, .L.str.4
	add	x0, x0, :lo12:.L.str.4
	ubfx	w1, w8, #4, #1
	ubfx	w2, w8, #5, #1
	bl	printf
	mov	w0, #122                        // =0x7a
	mov	x1, x19
	bl	ungetc
	mov	w1, w0
	adrp	x0, .L.str.15
	add	x0, x0, :lo12:.L.str.15
	bl	printf
	ldp	x8, x9, [x19, #8]
	cmp	x8, x9
	b.hs	.LBB0_13
// %bb.12:
	add	x9, x8, #1
	str	x9, [x19, #8]
	ldrb	w20, [x8]
	b	.LBB0_14
.LBB0_13:
	mov	x0, x19
	bl	__uflow
	mov	w20, w0
.LBB0_14:
	mov	x0, x19
	bl	fileno_unlocked
	mov	w21, w0
	mov	x0, x19
	bl	fileno
	cmp	w21, w0
	adrp	x0, .L.str.16
	add	x0, x0, :lo12:.L.str.16
	cset	w2, eq
	mov	w1, w20
	bl	printf
	mov	x0, x19
	bl	fclose
	adrp	x21, .L.str.17
	add	x21, x21, :lo12:.L.str.17
	adrp	x0, .L.str.1
	add	x0, x0, :lo12:.L.str.1
	mov	x1, x21
	bl	fopen
	mov	x22, x0
	mov	w0, #120                        // =0x78
	mov	x1, x22
	bl	fputc
	adrp	x20, .L.str.13
	add	x20, x20, :lo12:.L.str.13
	mov	w1, w0
	mov	x0, x20
	bl	printf
	ldr	w8, [x22]
	mov	x0, x22
	ubfx	w19, w8, #5, #1
	bl	ferror
	cmp	w0, #0
	adrp	x0, .L.str.4
	add	x0, x0, :lo12:.L.str.4
	cset	w2, ne
	mov	w1, w19
	bl	printf
	adrp	x23, .L.str.2
	add	x23, x23, :lo12:.L.str.2
	adrp	x19, .L.str.18
	add	x19, x19, :lo12:.L.str.18
	mov	x0, x23
	mov	x2, x22
	mov	x1, x19
	bl	freopen
	adrp	x1, .L.str.19
	add	x1, x1, :lo12:.L.str.19
	adrp	x3, .L.str.20
	add	x3, x3, :lo12:.L.str.20
	mov	w2, #12                         // =0xc
	mov	x22, x0
	bl	fprintf
	mov	x0, x23
	mov	x1, x21
	mov	x2, x22
	bl	freopen
	adrp	x1, .L.str.21
	add	x1, x1, :lo12:.L.str.21
	add	x2, sp, #100
	sub	x3, x29, #100
	mov	x22, x0
	str	wzr, [sp, #100]
	bl	fscanf
	mov	w1, w0
	mov	x0, x20
	bl	printf
	ldr	w1, [sp, #100]
	adrp	x0, .L.str.22
	add	x0, x0, :lo12:.L.str.22
	sub	x2, x29, #100
	bl	printf
	adrp	x0, .L.str.23
	add	x0, x0, :lo12:.L.str.23
	mov	x1, x21
	mov	x2, x22
	bl	freopen
	cmp	x0, #0
	adrp	x0, .L.str.15
	add	x0, x0, :lo12:.L.str.15
	cset	w1, eq
	bl	printf
	adrp	x8, .L__const.main.memory
	add	x8, x8, :lo12:.L__const.main.memory
	add	x0, sp, #80
	ldr	q0, [x8]
	mov	w1, #13                         // =0xd
	mov	x2, x21
	str	wzr, [sp, #96]
	str	q0, [sp, #80]
	bl	fmemopen
	adrp	x1, .L.str.24
	add	x1, x1, :lo12:.L.str.24
	add	x2, sp, #100
	sub	x3, x29, #100
	mov	x21, x0
	bl	fscanf
	mov	w1, w0
	mov	x0, x20
	bl	printf
	ldr	w1, [sp, #100]
	adrp	x0, .L.str.25
	add	x0, x0, :lo12:.L.str.25
	sub	x2, x29, #100
	bl	printf
	sub	x0, x29, #100
	mov	w1, #100                        // =0x64
	mov	x2, x21
	bl	fgets
	mov	x0, x21
	bl	fgetc
	mov	w20, w0
	mov	x0, x21
	bl	ftell
	mov	x3, x0
	adrp	x0, .L.str.26
	add	x0, x0, :lo12:.L.str.26
	sub	x1, x29, #100
	mov	w2, w20
	bl	printf
	mov	x0, x21
	bl	fclose
	add	x0, sp, #80
	mov	w1, #20                         // =0x14
	mov	x2, x19
	bl	fmemopen
	mov	x1, xzr
	mov	w2, #2                          // =0x2
	mov	x3, xzr
	mov	x19, x0
	bl	setvbuf
	adrp	x1, .L.str.27
	add	x1, x1, :lo12:.L.str.27
	mov	x0, x19
	mov	w2, #42                         // =0x2a
	bl	fprintf
	mov	x0, x19
	bl	fflush
	mov	x0, x19
	bl	ftell
	mov	x2, x0
	adrp	x0, .L.str.28
	add	x0, x0, :lo12:.L.str.28
	add	x1, sp, #80
	bl	printf
	mov	x0, x19
	bl	fclose
	adrp	x2, .L.str.29
	add	x2, x2, :lo12:.L.str.29
	add	x0, sp, #80
	mov	w1, #20                         // =0x14
	bl	fmemopen
	mov	x19, x0
	adrp	x0, .L.str.30
	add	x0, x0, :lo12:.L.str.30
	mov	w1, #5                          // =0x5
	mov	w2, #1                          // =0x1
	mov	x3, x19
	bl	fwrite
	mov	x0, x19
	mov	w1, #1                          // =0x1
	mov	w2, wzr
	bl	fseek
	sub	x0, x29, #100
	mov	w1, #100                        // =0x64
	mov	x2, x19
	bl	fgets
	mov	x0, x19
	bl	fclose
	adrp	x0, .L.str.31
	add	x0, x0, :lo12:.L.str.31
	add	x1, sp, #80
	sub	x2, x29, #100
	bl	printf
	add	x0, sp, #72
	add	x1, sp, #64
	stp	xzr, xzr, [sp, #64]
	bl	open_memstream
	mov	x19, x0
	mov	w20, wzr
	adrp	x21, .L.str.32
	add	x21, x21, :lo12:.L.str.32
.LBB0_15:                               // =>This Inner Loop Header: Depth=1
	mov	x0, x19
	mov	x1, x21
	mov	w2, w20
	bl	fprintf
	add	w20, w20, #1
	cmp	w20, #100
	b.ne	.LBB0_15
// %bb.16:
	mov	x0, x19
	bl	fflush
	ldp	x1, x2, [sp, #64]
	adrp	x0, .L.str.33
	add	x0, x0, :lo12:.L.str.33
	add	x8, x2, x1
                                        // kill: def $w1 killed $w1 killed $x1
	sub	x3, x8, #6
	bl	printf
	mov	x0, x19
	mov	x1, xzr
	mov	w2, wzr
	bl	fseek
	adrp	x0, .L.str.34
	add	x0, x0, :lo12:.L.str.34
	mov	w1, #2                          // =0x2
	mov	w2, #1                          // =0x1
	mov	x3, x19
	bl	fwrite
	mov	x0, x19
	bl	fclose
	ldr	w1, [sp, #64]
	ldr	x2, [sp, #72]
	adrp	x0, .L.str.35
	add	x0, x0, :lo12:.L.str.35
	bl	printf
	ldr	x0, [sp, #72]
	bl	free
	add	x0, sp, #56
	add	x1, sp, #64
	str	xzr, [sp, #56]
	bl	open_wmemstream
	adrp	x1, .L.str.36
	add	x1, x1, :lo12:.L.str.36
	adrp	x3, .L.str.37
	add	x3, x3, :lo12:.L.str.37
	mov	w2, #7                          // =0x7
	mov	x19, x0
	bl	fwprintf
	mov	x0, x19
	bl	fclose
	ldr	w1, [sp, #64]
	ldr	x2, [sp, #56]
	adrp	x0, .L.str.38
	add	x0, x0, :lo12:.L.str.38
	bl	printf
	ldr	x0, [sp, #56]
	bl	free
	adrp	x19, .L.str.17
	add	x19, x19, :lo12:.L.str.17
	mov	w23, #97                        // =0x61
	adrp	x8, give
	add	x8, x8, :lo12:give
	add	x0, sp, #52
	add	x2, sp, #8
	mov	x1, x19
	stp	xzr, xzr, [sp, #32]
	strb	w23, [sp, #52]
	stp	xzr, xzr, [sp, #16]
	str	x8, [sp, #8]
	bl	fopencookie
	mov	x21, x0
	sub	x0, x29, #100
	mov	w1, #100                        // =0x64
	mov	x2, x21
	bl	fgets
	mov	x1, x0
	adrp	x0, .L.str.39
	add	x0, x0, :lo12:.L.str.39
	bl	printf
	mov	x0, x21
	bl	feof
	cmp	w0, #0
	adrp	x20, .L.str.15
	add	x20, x20, :lo12:.L.str.15
	cset	w1, ne
	mov	x0, x20
	bl	printf
	mov	x0, x21
	bl	fclose
	adrp	x8, take
	add	x8, x8, :lo12:take
	adrp	x21, .L.str.18
	add	x21, x21, :lo12:.L.str.18
	stp	xzr, x8, [sp, #8]
	adrp	x8, end
	add	x8, x8, :lo12:end
	add	x0, sp, #40
	add	x2, sp, #8
	mov	x1, x21
	stp	xzr, x8, [sp, #24]
	bl	fopencookie
	mov	x22, x0
	adrp	x0, .L.str.40
	add	x0, x0, :lo12:.L.str.40
	mov	w1, #5                          // =0x5
	mov	w2, #1                          // =0x1
	mov	x3, x22
	bl	fwrite
	mov	x0, x22
	bl	fclose
	adrp	x8, closed
	adrp	x0, .L.str.41
	add	x0, x0, :lo12:.L.str.41
	ldp	w1, w2, [sp, #40]
	ldr	w3, [x8, :lo12:closed]
	bl	printf
	adrp	x8, stdin
	adrp	x0, .L.str.13
	add	x0, x0, :lo12:.L.str.13
	ldr	x8, [x8, :lo12:stdin]
	cmp	x8, #0
	cset	w1, ne
	bl	printf
	mov	w0, #111                        // =0x6f
	bl	putchar_unlocked
	mov	w0, #107                        // =0x6b
	bl	putchar_unlocked
	mov	w0, #10                         // =0xa
	bl	putchar_unlocked
	bl	getchar_unlocked
	mov	w1, w0
	mov	x0, x20
	bl	printf
	adrp	x22, stdout
	ldr	x0, [x22, :lo12:stdout]
	bl	fflush
	ldr	x2, [x22, :lo12:stdout]
	adrp	x20, .L.str.1
	add	x20, x20, :lo12:.L.str.1
	mov	x0, x20
	mov	x1, x21
	bl	freopen
	adrp	x0, .L.str.42
	add	x0, x0, :lo12:.L.str.42
	bl	printf
	adrp	x0, .L.str.43
	add	x0, x0, :lo12:.L.str.43
	bl	puts
	ldr	x0, [x22, :lo12:stdout]
	bl	fflush
	mov	x0, x20
	mov	x1, x19
	bl	fopen
	mov	x2, x0
	sub	x0, x29, #100
	mov	w1, #100                        // =0x64
	bl	fgets
	adrp	x8, stderr
	sub	x0, x29, #100
	ldr	x1, [x8, :lo12:stderr]
	bl	fputs
	ldurb	w8, [x29, #-100]
	ldurb	w9, [x29, #-86]
	mov	x0, x20
	cmp	w8, #105
	ccmp	w9, w23, #0, eq
	cset	w8, eq
	str	w8, [sp, #100]
	bl	unlink
	adrp	x0, .L.str.2
	add	x0, x0, :lo12:.L.str.2
	bl	unlink
	adrp	x0, .L.str
	add	x0, x0, :lo12:.L.str
	bl	rmdir
	ldr	w8, [sp, #100]
	cmp	w8, #0
	mov	w8, #3                          // =0x3
	csinc	w0, w8, wzr, ne
	.cfi_def_cfa wsp, 288
	ldp	x20, x19, [sp, #272]            // 16-byte Folded Reload
	ldp	x22, x21, [sp, #256]            // 16-byte Folded Reload
	ldp	x28, x23, [sp, #240]            // 16-byte Folded Reload
	ldp	x29, x30, [sp, #224]            // 16-byte Folded Reload
	add	sp, sp, #288
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w22
	.cfi_restore w23
	.cfi_restore w28
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cfi_endproc
                                        // -- End function
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0                          // -- Begin function give
.LCPI1_0:
	.word	4294967284                      // 0xfffffff4
	.word	4294967283                      // 0xfffffff3
	.word	4294967282                      // 0xfffffff2
	.word	4294967281                      // 0xfffffff1
.LCPI1_1:
	.word	4294967288                      // 0xfffffff8
	.word	4294967287                      // 0xfffffff7
	.word	4294967286                      // 0xfffffff6
	.word	4294967285                      // 0xfffffff5
.LCPI1_2:
	.word	4294967292                      // 0xfffffffc
	.word	4294967291                      // 0xfffffffb
	.word	4294967290                      // 0xfffffffa
	.word	4294967289                      // 0xfffffff9
.LCPI1_3:
	.word	0                               // 0x0
	.word	4294967295                      // 0xffffffff
	.word	4294967294                      // 0xfffffffe
	.word	4294967293                      // 0xfffffffd
.LCPI1_4:
	.byte	0                               // 0x0
	.byte	4                               // 0x4
	.byte	8                               // 0x8
	.byte	12                              // 0xc
	.byte	16                              // 0x10
	.byte	20                              // 0x14
	.byte	24                              // 0x18
	.byte	28                              // 0x1c
	.byte	32                              // 0x20
	.byte	36                              // 0x24
	.byte	40                              // 0x28
	.byte	44                              // 0x2c
	.byte	48                              // 0x30
	.byte	52                              // 0x34
	.byte	56                              // 0x38
	.byte	60                              // 0x3c
	.text
	.p2align	2
	.type	give,@function
give:                                   // @give
	.cfi_startproc
// %bb.0:
	mov	x8, xzr
	cbz	x2, .LBB1_11
// %bb.1:
	adrp	x9, left
	ldr	w10, [x9, :lo12:left]
	cbz	w10, .LBB1_11
// %bb.2:
	sub	w11, w10, #1
	sub	x12, x2, #1
	cmp	x11, x12
	csel	x8, x11, x12, lo
	cmp	x8, #31
	b.lo	.LBB1_5
// %bb.3:
	cmp	x11, x12
	add	x13, x0, #1
	csel	x11, x11, x12, lo
	cmp	x13, x1
	b.ls	.LBB1_12
// %bb.4:
	add	x11, x1, x11
	add	x11, x11, #1
	cmp	x11, x0
	b.ls	.LBB1_12
.LBB1_5:
	mov	x8, xzr
.LBB1_6:
	sub	w10, w10, #1
.LBB1_7:                                // =>This Inner Loop Header: Depth=1
	ldrb	w11, [x0]
	add	w11, w11, w10
	strb	w11, [x1, x8]
	add	x8, x8, #1
	subs	w10, w10, #1
	cset	w11, hs
	cmp	x8, x2
	b.hs	.LBB1_9
// %bb.8:                               //   in Loop: Header=BB1_7 Depth=1
	tbnz	w11, #0, .LBB1_7
.LBB1_9:
	add	w10, w10, #1
.LBB1_10:
	str	w10, [x9, :lo12:left]
.LBB1_11:
	mov	x0, x8
	ret
.LBB1_12:
	dup	v4.4s, w10
	adrp	x11, .LCPI1_0
	adrp	x12, .LCPI1_4
	ldr	q0, [x11, :lo12:.LCPI1_0]
	adrp	x11, .LCPI1_1
	mvni	v7.4s, #31
	ldr	q5, [x11, :lo12:.LCPI1_1]
	adrp	x11, .LCPI1_2
	ldr	q16, [x12, :lo12:.LCPI1_4]
	add	v3.4s, v4.4s, v0.4s
	ldr	q6, [x11, :lo12:.LCPI1_2]
	adrp	x11, .LCPI1_3
	add	v2.4s, v4.4s, v5.4s
	ldr	q5, [x11, :lo12:.LCPI1_3]
	add	x11, x8, #1
	add	v1.4s, v4.4s, v6.4s
	ld1r	{ v6.16b }, [x0]
	and	x8, x11, #0x1ffffffe0
	add	v0.4s, v4.4s, v5.4s
	movi	v4.2d, #0xffffffffffffffff
	movi	v5.16b, #239
	sub	w10, w10, w8
	add	x12, x1, #16
	mov	x13, x8
.LBB1_13:                               // =>This Inner Loop Header: Depth=1
	tbl	v17.16b, { v0.16b, v1.16b, v2.16b, v3.16b }, v16.16b
	add	v0.4s, v0.4s, v7.4s
	subs	x13, x13, #32
	add	v1.4s, v1.4s, v7.4s
	add	v2.4s, v2.4s, v7.4s
	add	v3.4s, v3.4s, v7.4s
	add	v17.16b, v17.16b, v6.16b
	add	v18.16b, v17.16b, v4.16b
	add	v17.16b, v17.16b, v5.16b
	stp	q18, q17, [x12, #-16]
	add	x12, x12, #32
	b.ne	.LBB1_13
// %bb.14:
	cmp	x11, x8
	b.eq	.LBB1_10
	b	.LBB1_6
.Lfunc_end1:
	.size	give, .Lfunc_end1-give
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function take
	.type	take,@function
take:                                   // @take
	.cfi_startproc
// %bb.0:
	cbz	x2, .LBB2_3
// %bb.1:
	mov	x8, x2
.LBB2_2:                                // =>This Inner Loop Header: Depth=1
	ldrb	w9, [x1], #1
	cmp	w9, #120
	cset	w9, eq
	subs	x8, x8, #1
	ubfiz	x9, x9, #2, #32
	ldr	w10, [x0, x9]
	add	w10, w10, #1
	str	w10, [x0, x9]
	b.ne	.LBB2_2
.LBB2_3:
	mov	x0, x2
	ret
.Lfunc_end2:
	.size	take, .Lfunc_end2-take
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function end
	.type	end,@function
end:                                    // @end
	.cfi_startproc
// %bb.0:
	adrp	x8, closed
	mov	w0, wzr
	ldr	w9, [x8, :lo12:closed]
	add	w9, w9, #1
	str	w9, [x8, :lo12:closed]
	ret
.Lfunc_end3:
	.size	end, .Lfunc_end3-end
	.cfi_endproc
                                        // -- End function
	.type	.L.str,@object                  // @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"/tmp/lasm-streams"
	.size	.L.str, 18

	.type	.L.str.1,@object                // @.str.1
.L.str.1:
	.asciz	"/tmp/lasm-streams/a"
	.size	.L.str.1, 20

	.type	.L.str.2,@object                // @.str.2
.L.str.2:
	.asciz	"/tmp/lasm-streams/b"
	.size	.L.str.2, 20

	.type	.L.str.3,@object                // @.str.3
.L.str.3:
	.asciz	"w+"
	.size	.L.str.3, 3

	.type	.L.str.4,@object                // @.str.4
.L.str.4:
	.asciz	"%d %d\n"
	.size	.L.str.4, 7

	.type	.L.str.5,@object                // @.str.5
.L.str.5:
	.asciz	"first line\nsecond\n"
	.size	.L.str.5, 19

	.type	.L.str.6,@object                // @.str.6
.L.str.6:
	.asciz	"hird"
	.size	.L.str.6, 5

	.type	.L.str.7,@object                // @.str.7
.L.str.7:
	.asciz	":4\n"
	.size	.L.str.7, 4

	.type	.L.str.8,@object                // @.str.8
.L.str.8:
	.asciz	"%ld\n"
	.size	.L.str.8, 5

	.type	.L.str.9,@object                // @.str.9
.L.str.9:
	.asciz	"%c%c %d\n"
	.size	.L.str.9, 9

	.type	.L.str.10,@object               // @.str.10
.L.str.10:
	.asciz	"%ld "
	.size	.L.str.10, 5

	.type	.L.str.11,@object               // @.str.11
.L.str.11:
	.asciz	"%s"
	.size	.L.str.11, 3

	.type	.L.str.13,@object               // @.str.13
.L.str.13:
	.asciz	"%d "
	.size	.L.str.13, 4

	.type	.L.str.14,@object               // @.str.14
.L.str.14:
	.asciz	"%d %d %d %d\n"
	.size	.L.str.14, 13

	.type	.L.str.15,@object               // @.str.15
.L.str.15:
	.asciz	"%d\n"
	.size	.L.str.15, 4

	.type	.L.str.16,@object               // @.str.16
.L.str.16:
	.asciz	"%c %d\n"
	.size	.L.str.16, 7

	.type	.L.str.17,@object               // @.str.17
.L.str.17:
	.asciz	"r"
	.size	.L.str.17, 2

	.type	.L.str.18,@object               // @.str.18
.L.str.18:
	.asciz	"w"
	.size	.L.str.18, 2

	.type	.L.str.19,@object               // @.str.19
.L.str.19:
	.asciz	"%d-%s"
	.size	.L.str.19, 6

	.type	.L.str.20,@object               // @.str.20
.L.str.20:
	.asciz	"other"
	.size	.L.str.20, 6

	.type	.L.str.21,@object               // @.str.21
.L.str.21:
	.asciz	"%d-%99s"
	.size	.L.str.21, 8

	.type	.L.str.22,@object               // @.str.22
.L.str.22:
	.asciz	"%d %s\n"
	.size	.L.str.22, 7

	.type	.L.str.23,@object               // @.str.23
.L.str.23:
	.asciz	"/tmp/lasm-streams/none/x"
	.size	.L.str.23, 25

	.type	.L__const.main.memory,@object   // @__const.main.memory
	.section	.rodata,"a",@progbits
.L__const.main.memory:
	.asciz	"12 words here\000\000\000\000\000\000"
	.size	.L__const.main.memory, 20

	.type	.L.str.24,@object               // @.str.24
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.24:
	.asciz	"%d %s"
	.size	.L.str.24, 6

	.type	.L.str.25,@object               // @.str.25
.L.str.25:
	.asciz	"%d %s "
	.size	.L.str.25, 7

	.type	.L.str.26,@object               // @.str.26
.L.str.26:
	.asciz	"[%s] %d %ld\n"
	.size	.L.str.26, 13

	.type	.L.str.27,@object               // @.str.27
.L.str.27:
	.asciz	"%05d"
	.size	.L.str.27, 5

	.type	.L.str.28,@object               // @.str.28
.L.str.28:
	.asciz	"%s %ld\n"
	.size	.L.str.28, 8

	.type	.L.str.29,@object               // @.str.29
.L.str.29:
	.asciz	"a+"
	.size	.L.str.29, 3

	.type	.L.str.30,@object               // @.str.30
.L.str.30:
	.asciz	"+more"
	.size	.L.str.30, 6

	.type	.L.str.31,@object               // @.str.31
.L.str.31:
	.asciz	"%s %s\n"
	.size	.L.str.31, 7

	.type	.L.str.32,@object               // @.str.32
.L.str.32:
	.asciz	"%d,"
	.size	.L.str.32, 4

	.type	.L.str.33,@object               // @.str.33
.L.str.33:
	.asciz	"%d %.12s %s\n"
	.size	.L.str.33, 13

	.type	.L.str.34,@object               // @.str.34
.L.str.34:
	.asciz	"AB"
	.size	.L.str.34, 3

	.type	.L.str.35,@object               // @.str.35
.L.str.35:
	.asciz	"%d %.6s\n"
	.size	.L.str.35, 9

	.type	.L.str.36,@object               // @.str.36
	.section	.rodata.str4.4,"aMS",@progbits,4
	.p2align	2, 0x0
.L.str.36:
	.word	37                              // 0x25
	.word	100                             // 0x64
	.word	32                              // 0x20
	.word	37                              // 0x25
	.word	108                             // 0x6c
	.word	115                             // 0x73
	.word	0                               // 0x0
	.size	.L.str.36, 28

	.type	.L.str.37,@object               // @.str.37
	.p2align	2, 0x0
.L.str.37:
	.word	119                             // 0x77
	.word	105                             // 0x69
	.word	100                             // 0x64
	.word	101                             // 0x65
	.word	0                               // 0x0
	.size	.L.str.37, 20

	.type	.L.str.38,@object               // @.str.38
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.38:
	.asciz	"%d %ls\n"
	.size	.L.str.38, 8

	.type	.L.str.39,@object               // @.str.39
.L.str.39:
	.asciz	"%s "
	.size	.L.str.39, 4

	.type	.L.str.40,@object               // @.str.40
.L.str.40:
	.asciz	"xaxbx"
	.size	.L.str.40, 6

	.type	.L.str.41,@object               // @.str.41
.L.str.41:
	.asciz	"%d %d %d\n"
	.size	.L.str.41, 10

	.type	closed,@object                  // @closed
	.local	closed
	.comm	closed,4,4
	.type	.L.str.42,@object               // @.str.42
.L.str.42:
	.asciz	"into the file"
	.size	.L.str.42, 14

	.type	.L.str.43,@object               // @.str.43
.L.str.43:
	.asciz	" and more"
	.size	.L.str.43, 10

	.type	left,@object                    // @left
	.data
	.p2align	2, 0x0
left:
	.word	5                               // 0x5
	.size	left, 4

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym give
	.addrsig_sym take
	.addrsig_sym end
