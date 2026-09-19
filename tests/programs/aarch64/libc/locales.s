	.text
	.file	"locales.c"
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3, 0x0                          // -- Begin function main
.LCPI0_0:
	.xword	0x4132d687e4189375              // double 1234567.8910000001
.LCPI0_1:
	.xword	0xc132d687e4189375              // double -1234567.8910000001
.LCPI0_2:
	.xword	0x4415af1d78b58c40              // double 1.0E+20
	.text
	.globl	main
	.p2align	2
	.type	main,@function
main:                                   // @main
	.cfi_startproc
// %bb.0:
	stp	d11, d10, [sp, #-128]!          // 16-byte Folded Spill
	.cfi_def_cfa_offset 128
	stp	d9, d8, [sp, #16]               // 16-byte Folded Spill
	stp	x29, x30, [sp, #32]             // 16-byte Folded Spill
	stp	x28, x27, [sp, #48]             // 16-byte Folded Spill
	stp	x26, x25, [sp, #64]             // 16-byte Folded Spill
	stp	x24, x23, [sp, #80]             // 16-byte Folded Spill
	stp	x22, x21, [sp, #96]             // 16-byte Folded Spill
	stp	x20, x19, [sp, #112]            // 16-byte Folded Spill
	add	x29, sp, #32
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
	sub	sp, sp, #1280
	adrp	x8, .LCPI0_0
	mov	x20, xzr
	adrp	x21, .L.str.36
	add	x21, x21, :lo12:.L.str.36
	ldr	d8, [x8, :lo12:.LCPI0_0]
	adrp	x8, .LCPI0_1
	ldr	d9, [x8, :lo12:.LCPI0_1]
	adrp	x8, .LCPI0_2
	adrp	x22, .L.str.48
	add	x22, x22, :lo12:.L.str.48
	ldr	d10, [x8, :lo12:.LCPI0_2]
	adrp	x24, money.formats
	add	x24, x24, :lo12:money.formats
	adrp	x25, .L.str.59
	add	x25, x25, :lo12:.L.str.59
	add	x27, sp, #40
	add	x23, sp, #1008
	mov	w28, #300                       // =0x12c
	b	.LBB0_3
.LBB0_1:                                //   in Loop: Header=BB0_3 Depth=1
	adrp	x22, .L.str.48
	add	x22, x22, :lo12:.L.str.48
	mov	w1, w19
	mov	x0, x22
	bl	printf
	ldr	x20, [sp, #8]                   // 8-byte Folded Reload
	adrp	x21, .L.str.36
	add	x21, x21, :lo12:.L.str.36
	adrp	x24, money.formats
	add	x24, x24, :lo12:money.formats
	adrp	x25, .L.str.59
	add	x25, x25, :lo12:.L.str.59
.LBB0_2:                                //   in Loop: Header=BB0_3 Depth=1
	add	x20, x20, #1
	cmp	x20, #13
	b.eq	.LBB0_28
.LBB0_3:                                // =>This Loop Header: Depth=1
                                        //     Child Loop BB0_5 Depth 2
                                        //     Child Loop BB0_7 Depth 2
                                        //     Child Loop BB0_9 Depth 2
                                        //     Child Loop BB0_13 Depth 2
                                        //       Child Loop BB0_15 Depth 3
                                        //     Child Loop BB0_23 Depth 2
	adrp	x8, names
	add	x8, x8, :lo12:names
	mov	w0, #6                          // =0x6
	ldr	x1, [x8, x20, lsl #3]
	bl	setlocale
	cmp	x0, #0
	adrp	x8, .L.str.1
	add	x8, x8, :lo12:.L.str.1
	mov	x19, x0
	csel	x1, x8, x0, eq
	adrp	x0, .L.str
	add	x0, x0, :lo12:.L.str
	bl	printf
	cbz	x19, .LBB0_2
// %bb.4:                               //   in Loop: Header=BB0_3 Depth=1
	mov	x8, #81363860455424             // =0x4a0000000000
	movi	v0.2d, #0000000000000000
	fmov	d2, #1.50000000
	movk	x8, #16531, lsl #48
	fmov	d3, #0.25000000
	adrp	x0, .L.str.30
	add	x0, x0, :lo12:.L.str.30
	fmov	d11, x8
	stp	x20, xzr, [sp, #8]              // 8-byte Folded Spill
	str	xzr, [sp, #880]
	stp	q0, q0, [sp, #848]
	fmov	d0, d11
	fmov	d1, d11
	str	wzr, [sp, #28]
	bl	printf
	mov	w1, #54919                      // =0xd687
	mov	w2, #10617                      // =0x2979
	mov	w3, #54919                      // =0xd687
	mov	w4, #54919                      // =0xd687
	mov	w5, #54919                      // =0xd687
	adrp	x0, .L.str.31
	add	x0, x0, :lo12:.L.str.31
	movk	w1, #18, lsl #16
	movk	w2, #65517, lsl #16
	movk	w3, #18, lsl #16
	movk	w4, #18, lsl #16
	movk	w5, #18, lsl #16
	mov	x6, #-1                         // =0xffffffffffffffff
	bl	printf
	mov	x8, #79164837199872             // =0x480000000000
	fmov	d0, d8
	fmov	d1, d8
	movk	x8, #16531, lsl #48
	fmov	d2, d9
	fmov	d3, d10
	fmov	d4, x8
	mov	x8, #235875308929024            // =0xd68700000000
	adrp	x0, .L.str.32
	add	x0, x0, :lo12:.L.str.32
	movk	x8, #16690, lsl #48
	fmov	d5, x8
	bl	printf
	fmov	d0, #2.50000000
	mov	w3, #54919                      // =0xd687
	mov	w4, #54919                      // =0xd687
	add	x0, sp, #40
	mov	w1, #200                        // =0xc8
	adrp	x2, .L.str.33
	add	x2, x2, :lo12:.L.str.33
	movk	w3, #18, lsl #16
	movk	w4, #18, lsl #16
	bl	swprintf
	add	x1, sp, #40
	adrp	x0, .L.str.34
	add	x0, x0, :lo12:.L.str.34
	bl	printf
	mov	x8, #253025113341952            // =0xe62000000000
	mov	w2, #52145                      // =0xcbb1
	add	x0, sp, #1008
	movk	x8, #16573, lsl #48
	adrp	x1, .L.str.35
	add	x1, x1, :lo12:.L.str.35
	fmov	d0, x8
	movk	w2, #116, lsl #16
	bl	sprintf
	add	x0, sp, #1008
	add	x2, sp, #28
	add	x3, sp, #16
	adrp	x1, .L.str.37
	add	x1, x1, :lo12:.L.str.37
	bl	sscanf
	mov	w1, w0
	mov	x0, x21
	bl	printf
	ldr	w1, [sp, #28]
	ldr	d0, [sp, #16]
	adrp	x0, .L.str.38
	add	x0, x0, :lo12:.L.str.38
	bl	printf
	bl	localeconv
	ldr	x2, [x0]
	add	x0, sp, #1008
	adrp	x1, .L.str.39
	add	x1, x1, :lo12:.L.str.39
	bl	sprintf
	add	x0, sp, #1008
	add	x1, sp, #840
	bl	strtod
	ldr	x1, [sp, #840]
	adrp	x0, .L.str.40
	add	x0, x0, :lo12:.L.str.40
	str	d0, [sp, #16]
	bl	printf
	add	x0, sp, #40
	add	x1, sp, #1008
	mov	w2, #200                        // =0xc8
	bl	mbstowcs
	add	x0, sp, #40
	add	x1, sp, #32
	bl	wcstod
	ldr	x8, [sp, #32]
	adrp	x0, .L.str.41
	add	x0, x0, :lo12:.L.str.41
	str	d0, [sp, #16]
	sub	x8, x8, x27
	lsr	x1, x8, #2
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	add	x2, sp, #40
	add	x3, sp, #848
	adrp	x0, .L.str.42
	add	x0, x0, :lo12:.L.str.42
	adrp	x1, .L.str.43
	add	x1, x1, :lo12:.L.str.43
	bl	sscanf
	ldr	w2, [sp, #40]
	mov	w1, w0
	str	w0, [sp, #28]
	add	x3, sp, #848
	adrp	x0, .L.str.44
	add	x0, x0, :lo12:.L.str.44
	bl	printf
	fmov	d1, d11
	fmov	d0, #12.50000000
	mov	w1, #722                        // =0x2d2
	mov	w2, #10617                      // =0x2979
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	movk	w1, #18838, lsl #16
	movk	w2, #65517, lsl #16
	mov	w3, #42                         // =0x2a
	bl	printf
	add	x2, sp, #28
	add	x3, sp, #40
	adrp	x0, .L.str.46
	add	x0, x0, :lo12:.L.str.46
	adrp	x1, .L.str.47
	add	x1, x1, :lo12:.L.str.47
	str	wzr, [sp, #28]
	bl	sscanf
	mov	w1, w0
	mov	x0, x21
	bl	printf
	ldr	w1, [sp, #28]
	mov	x0, x22
	bl	printf
	mov	x22, #81363860455424            // =0x4a0000000000
	mov	x20, xzr
	movk	x22, #49299, lsl #48
.LBB0_5:                                //   Parent Loop BB0_3 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	fmov	d0, d8
	ldr	x19, [x24, x20]
	add	x0, sp, #40
	mov	w1, #200                        // =0xc8
	mov	x2, x19
	bl	strfmon
	mov	x1, x0
	add	x2, sp, #40
	mov	x0, x25
	bl	printf
	fmov	d0, x22
	add	x0, sp, #40
	mov	w1, #200                        // =0xc8
	mov	x2, x19
	bl	strfmon
	mov	x1, x0
	add	x2, sp, #40
	mov	x0, x25
	bl	printf
	add	x20, x20, #8
	cmp	x20, #80
	b.ne	.LBB0_5
// %bb.6:                               //   in Loop: Header=BB0_3 Depth=1
	bl	localeconv
	mov	x19, x0
	mov	w0, #10                         // =0xa
	bl	putchar
	ldr	x1, [x19]
	adrp	x20, .L.str.60
	add	x20, x20, :lo12:.L.str.60
	mov	x0, x20
	bl	printf
	ldr	x1, [x19, #8]
	mov	x0, x20
	bl	printf
	ldr	x1, [x19, #24]
	mov	x0, x20
	bl	printf
	ldr	x1, [x19, #32]
	mov	x0, x20
	bl	printf
	ldr	x1, [x19, #40]
	mov	x0, x20
	bl	printf
	ldr	x1, [x19, #48]
	mov	x0, x20
	bl	printf
	ldr	x1, [x19, #64]
	mov	x0, x20
	bl	printf
	ldr	x1, [x19, #72]
	mov	x0, x20
	bl	printf
	ldrb	w8, [x19, #80]
	mov	w20, #-1                        // =0xffffffff
	mov	x0, x21
	orr	w9, w8, #0x80
	cmp	w9, #255
	csel	w1, w20, w8, eq
	bl	printf
	ldrb	w8, [x19, #81]
	mov	x0, x21
	orr	w9, w8, #0x80
	cmp	w9, #255
	csel	w1, w20, w8, eq
	bl	printf
	ldrb	w8, [x19, #82]
	mov	x0, x21
	orr	w9, w8, #0x80
	cmp	w9, #255
	csel	w1, w20, w8, eq
	bl	printf
	ldrb	w8, [x19, #83]
	mov	x0, x21
	orr	w9, w8, #0x80
	cmp	w9, #255
	csel	w1, w20, w8, eq
	bl	printf
	ldrb	w8, [x19, #84]
	mov	x0, x21
	orr	w9, w8, #0x80
	cmp	w9, #255
	csel	w1, w20, w8, eq
	bl	printf
	ldrb	w8, [x19, #85]
	mov	x0, x21
	orr	w9, w8, #0x80
	cmp	w9, #255
	csel	w1, w20, w8, eq
	bl	printf
	ldrb	w8, [x19, #86]
	mov	x0, x21
	orr	w9, w8, #0x80
	cmp	w9, #255
	csel	w1, w20, w8, eq
	bl	printf
	ldrb	w8, [x19, #87]
	mov	x0, x21
	orr	w9, w8, #0x80
	cmp	w9, #255
	csel	w1, w20, w8, eq
	bl	printf
	ldrb	w8, [x19, #88]
	mov	x0, x21
	orr	w9, w8, #0x80
	cmp	w9, #255
	csel	w1, w20, w8, eq
	bl	printf
	ldrb	w8, [x19, #89]
	mov	x0, x21
	orr	w9, w8, #0x80
	cmp	w9, #255
	csel	w1, w20, w8, eq
	bl	printf
	ldrb	w8, [x19, #90]
	mov	x0, x21
	orr	w9, w8, #0x80
	cmp	w9, #255
	csel	w1, w20, w8, eq
	bl	printf
	ldrb	w8, [x19, #91]
	mov	x0, x21
	orr	w9, w8, #0x80
	cmp	w9, #255
	csel	w1, w20, w8, eq
	bl	printf
	ldrb	w8, [x19, #92]
	mov	x0, x21
	orr	w9, w8, #0x80
	cmp	w9, #255
	csel	w1, w20, w8, eq
	bl	printf
	ldrb	w8, [x19, #93]
	mov	x0, x21
	orr	w9, w8, #0x80
	cmp	w9, #255
	csel	w1, w20, w8, eq
	bl	printf
	mov	w0, #10                         // =0xa
	bl	putchar
	adrp	x19, .L.str.61
	add	x19, x19, :lo12:.L.str.61
	adrp	x20, dates.days
	add	x20, x20, :lo12:dates.days
	add	x0, sp, #40
	mov	w1, #600                        // =0x258
	mov	x2, x19
	mov	x3, x20
	bl	strftime
	add	x0, sp, #40
	bl	puts
	adrp	x21, .L.str.62
	add	x21, x21, :lo12:.L.str.62
	add	x0, sp, #40
	mov	w1, #600                        // =0x258
	mov	x2, x21
	mov	x3, x20
	bl	strftime
	add	x0, sp, #40
	bl	puts
	add	x0, sp, #40
	add	x3, x20, #56
	mov	w1, #600                        // =0x258
	mov	x2, x19
	bl	strftime
	add	x0, sp, #40
	bl	puts
	add	x0, sp, #40
	add	x3, x20, #56
	mov	w1, #600                        // =0x258
	mov	x2, x21
	bl	strftime
	add	x0, sp, #40
	bl	puts
	add	x0, sp, #40
	add	x3, x20, #112
	mov	w1, #600                        // =0x258
	mov	x2, x19
	bl	strftime
	add	x0, sp, #40
	bl	puts
	add	x0, sp, #40
	add	x3, x20, #112
	mov	w1, #600                        // =0x258
	mov	x2, x21
	bl	strftime
	add	x0, sp, #40
	bl	puts
	mov	x0, x20
	bl	asctime
	mov	x1, x0
	adrp	x0, .L.str.9
	add	x0, x0, :lo12:.L.str.9
	bl	printf
	mov	w0, #14                         // =0xe
	bl	nl_langinfo
	adrp	x20, .L.str.63
	add	x20, x20, :lo12:.L.str.63
	mov	x1, x0
	mov	x0, x20
	bl	printf
	mov	w0, #65536                      // =0x10000
	bl	nl_langinfo
	mov	x1, x0
	mov	x0, x20
	bl	printf
	mov	w0, #65537                      // =0x10001
	bl	nl_langinfo
	mov	x1, x0
	mov	x0, x20
	bl	printf
	mov	w0, #327680                     // =0x50000
	bl	nl_langinfo
	mov	x1, x0
	mov	x0, x20
	bl	printf
	mov	w0, #1                          // =0x1
	movk	w0, #5, lsl #16
	bl	nl_langinfo
	mov	x1, x0
	mov	x0, x20
	bl	printf
	mov	w0, #15                         // =0xf
	movk	w0, #4, lsl #16
	bl	nl_langinfo
	mov	x1, x0
	mov	x0, x20
	bl	printf
	mov	w0, #131074                     // =0x20002
	bl	nl_langinfo
	mov	x1, x0
	mov	x0, x20
	bl	printf
	mov	w19, #131074                    // =0x20002
	add	w0, w19, #38
	bl	nl_langinfo
	mov	x1, x0
	mov	x0, x20
	bl	printf
	add	w0, w19, #39
	bl	nl_langinfo
	mov	x1, x0
	mov	x0, x20
	bl	printf
	add	w0, w19, #41
	bl	nl_langinfo
	mov	x1, x0
	mov	x0, x20
	bl	printf
	add	w0, w19, #42
	bl	nl_langinfo
	mov	x1, x0
	mov	x0, x20
	bl	printf
	add	w0, w19, #106
	bl	nl_langinfo
	mov	x1, x0
	mov	x0, x20
	bl	printf
	add	w0, w19, #109
	bl	nl_langinfo
	mov	x1, x0
	mov	x0, x20
	bl	printf
	mov	w0, #393216                     // =0x60000
	bl	nl_langinfo
	mov	x1, x0
	mov	x0, x20
	bl	printf
	mov	w0, #10                         // =0xa
	bl	putchar
	mov	w21, wzr
	mov	w19, wzr
	mov	w22, #5                         // =0x5
	mov	w24, #5120                      // =0x1400
.LBB0_7:                                //   Parent Loop BB0_3 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	w0, w21
	bl	towupper
	sub	w8, w0, w19
	mov	w0, w21
	add	w19, w8, w19, lsl #5
	bl	towlower
	add	w20, w0, w0, lsl #1
	mov	w0, w21
	bl	iswspace
	cmp	w0, #0
	add	w21, w21, #1
	csel	w8, wzr, w22, eq
	cmp	w21, w24
	add	w8, w20, w8
	add	w19, w19, w8
	b.ne	.LBB0_7
// %bb.8:                               //   in Loop: Header=BB0_3 Depth=1
	mov	w21, wzr
	adrp	x25, sorted.words
	add	x25, x25, :lo12:sorted.words
.LBB0_9:                                //   Parent Loop BB0_3 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	w0, w21
	bl	toupper
	sub	w8, w0, w19
	mov	w0, w21
	add	w19, w8, w19, lsl #5
	bl	tolower
	add	w8, w0, w0, lsl #1
	add	w21, w21, #1
	cmp	w21, #256
	add	w19, w19, w8
	b.ne	.LBB0_9
// %bb.10:                              //   in Loop: Header=BB0_3 Depth=1
	mov	w0, #105                        // =0x69
	bl	towupper
	mov	w21, w0
	adrp	x0, .L.str.65
	add	x0, x0, :lo12:.L.str.65
	adrp	x1, .L.str.66
	add	x1, x1, :lo12:.L.str.66
	bl	strcasecmp
	cmp	w0, #0
	adrp	x0, .L.str.67
	add	x0, x0, :lo12:.L.str.67
	adrp	x1, .L.str.68
	add	x1, x1, :lo12:.L.str.68
	cset	w24, eq
	bl	strcasecmp
	mov	w4, w0
	adrp	x0, .L.str.64
	add	x0, x0, :lo12:.L.str.64
	mov	w1, w19
	mov	w2, w21
	mov	w3, w24
	bl	printf
	mov	x20, xzr
	adrp	x24, .L.str.69
	add	x24, x24, :lo12:.L.str.69
	b	.LBB0_13
.LBB0_11:                               //   in Loop: Header=BB0_13 Depth=2
	mov	x22, xzr
	mov	x19, x24
.LBB0_12:                               //   in Loop: Header=BB0_13 Depth=2
	add	x20, x20, #1
	str	x19, [x23, w22, sxtw #3]
	cmp	x20, #33
	b.eq	.LBB0_17
.LBB0_13:                               //   Parent Loop BB0_3 Depth=1
                                        // =>  This Loop Header: Depth=2
                                        //       Child Loop BB0_15 Depth 3
	cbz	x20, .LBB0_11
// %bb.14:                              //   in Loop: Header=BB0_13 Depth=2
	ldr	x19, [x25, x20, lsl #3]
	mov	x22, x20
.LBB0_15:                               //   Parent Loop BB0_3 Depth=1
                                        //     Parent Loop BB0_13 Depth=2
                                        // =>    This Inner Loop Header: Depth=3
	add	x8, x23, x22, lsl #3
	mov	x1, x19
	ldur	x21, [x8, #-8]
	mov	x0, x21
	bl	strcoll
	cmp	w0, #1
	b.lt	.LBB0_12
// %bb.16:                              //   in Loop: Header=BB0_15 Depth=3
	sub	x8, x22, #1
	str	x21, [x23, x22, lsl #3]
	mov	x22, x8
	cbnz	x8, .LBB0_15
	b	.LBB0_12
.LBB0_17:                               //   in Loop: Header=BB0_3 Depth=1
	ldr	x19, [sp, #1008]
	adrp	x0, .L.str.101
	add	x0, x0, :lo12:.L.str.101
	mov	x1, x19
	bl	printf
	add	x0, sp, #40
	mov	x1, x19
	mov	w2, #300                        // =0x12c
	bl	strxfrm
	mov	x21, x0
	add	x0, sp, #848
	mov	x1, x19
	mov	w2, #20                         // =0x14
	bl	mbstowcs
	add	x0, sp, #40
	bl	strlen
	cmp	x0, x21
	b.ne	.LBB0_19
// %bb.18:                              //   in Loop: Header=BB0_3 Depth=1
	mov	x0, xzr
	mov	x1, x19
	mov	x2, xzr
	bl	strxfrm
	cmp	x0, x21
	cset	w19, ne
	b	.LBB0_20
.LBB0_19:                               //   in Loop: Header=BB0_3 Depth=1
	mov	w19, #1                         // =0x1
.LBB0_20:                               //   in Loop: Header=BB0_3 Depth=1
	mov	w20, #1                         // =0x1
	b	.LBB0_23
.LBB0_21:                               //   in Loop: Header=BB0_23 Depth=2
	mov	w9, #80                         // =0x50
	add	x8, sp, #848
	mov	x1, x21
	umaddl	x0, w22, w9, x8
	bl	wcscoll
	cmp	w0, #0
	cset	w8, gt
.LBB0_22:                               //   in Loop: Header=BB0_23 Depth=2
	add	x20, x20, #1
	add	w9, w19, w25
	cmp	x20, #33
	add	w19, w9, w8
	b.eq	.LBB0_1
.LBB0_23:                               //   Parent Loop BB0_3 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	ldr	x26, [x23, x20, lsl #3]
	adrp	x0, .L.str.101
	add	x0, x0, :lo12:.L.str.101
	mov	x1, x26
	bl	printf
	and	x22, x20, #0x1
	mov	x1, x26
	mov	w2, #300                        // =0x12c
	umaddl	x24, w22, w28, x27
	mov	x0, x24
	bl	strxfrm
	mov	w9, #80                         // =0x50
	add	x8, sp, #848
	mov	x25, x0
	umaddl	x21, w22, w9, x8
	mov	x1, x26
	mov	w2, #20                         // =0x14
	mov	x0, x21
	bl	mbstowcs
	mov	x0, x24
	bl	strlen
	cmp	x0, x25
	b.ne	.LBB0_25
// %bb.24:                              //   in Loop: Header=BB0_23 Depth=2
	mov	x0, xzr
	mov	x1, x26
	mov	x2, xzr
	bl	strxfrm
	cmp	x0, x25
	cset	w25, ne
	b	.LBB0_26
.LBB0_25:                               //   in Loop: Header=BB0_23 Depth=2
	mov	w25, #1                         // =0x1
.LBB0_26:                               //   in Loop: Header=BB0_23 Depth=2
	eor	x22, x22, #0x1
	mov	x1, x24
	umaddl	x0, w22, w28, x27
	bl	strcmp
	cmp	w0, #0
	b.le	.LBB0_21
// %bb.27:                              //   in Loop: Header=BB0_23 Depth=2
	mov	w8, #1                          // =0x1
	b	.LBB0_22
.LBB0_28:
	adrp	x19, .L.str.2
	add	x19, x19, :lo12:.L.str.2
	mov	w0, #6                          // =0x6
	mov	x1, x19
	bl	setlocale
	adrp	x1, .L.str.4
	add	x1, x1, :lo12:.L.str.4
	mov	w0, #1                          // =0x1
	bl	setlocale
	mov	x20, x0
	adrp	x1, .L.str.5
	add	x1, x1, :lo12:.L.str.5
	mov	w0, #3                          // =0x3
	bl	setlocale
	mov	x2, x0
	adrp	x0, .L.str.3
	add	x0, x0, :lo12:.L.str.3
	mov	x1, x20
	bl	printf
	adrp	x0, .L.str.7
	add	x0, x0, :lo12:.L.str.7
	adrp	x1, .L.str.8
	add	x1, x1, :lo12:.L.str.8
	bl	strcoll
	lsr	w20, w0, #31
	mov	w0, #6                          // =0x6
	mov	x1, xzr
	bl	setlocale
	fmov	d0, #0.50000000
	adrp	x21, .L.str.6
	add	x21, x21, :lo12:.L.str.6
	mov	x2, x0
	mov	x0, x21
	mov	w1, w20
	bl	printf
	mov	w0, #6                          // =0x6
	mov	x1, xzr
	bl	setlocale
	mov	x1, x0
	add	x0, sp, #40
	bl	strcpy
	mov	w0, #6                          // =0x6
	mov	x1, x19
	bl	setlocale
	add	x1, sp, #40
	mov	w0, #6                          // =0x6
	bl	setlocale
	fmov	d0, #0.50000000
	cmp	x0, #0
	adrp	x0, .L.str.10
	add	x0, x0, :lo12:.L.str.10
	cset	w1, ne
	bl	printf
	adrp	x1, .L.str.11
	add	x1, x1, :lo12:.L.str.11
	mov	w0, #6                          // =0x6
	bl	setlocale
	cmp	x0, #0
	mov	w0, #1                          // =0x1
	mov	x1, xzr
	cset	w19, eq
	bl	setlocale
	fmov	d0, #0.50000000
	mov	x2, x0
	mov	x0, x21
	mov	w1, w19
	bl	printf
	adrp	x19, .L.str.13
	add	x19, x19, :lo12:.L.str.13
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	mov	x1, x19
	mov	w2, #1                          // =0x1
	bl	setenv
	adrp	x0, .L.str.14
	add	x0, x0, :lo12:.L.str.14
	adrp	x1, .L.str.15
	add	x1, x1, :lo12:.L.str.15
	mov	w2, #1                          // =0x1
	bl	setenv
	adrp	x0, .L.str.16
	add	x0, x0, :lo12:.L.str.16
	adrp	x1, .L.str.17
	add	x1, x1, :lo12:.L.str.17
	mov	w2, #1                          // =0x1
	bl	setenv
	mov	w0, #6                          // =0x6
	mov	x1, x19
	bl	setlocale
	bl	puts
	mov	w0, wzr
	add	sp, sp, #1280
	.cfi_def_cfa wsp, 128
	ldp	x20, x19, [sp, #112]            // 16-byte Folded Reload
	ldp	x22, x21, [sp, #96]             // 16-byte Folded Reload
	ldp	x24, x23, [sp, #80]             // 16-byte Folded Reload
	ldp	x26, x25, [sp, #64]             // 16-byte Folded Reload
	ldp	x28, x27, [sp, #48]             // 16-byte Folded Reload
	ldp	x29, x30, [sp, #32]             // 16-byte Folded Reload
	ldp	d9, d8, [sp, #16]               // 16-byte Folded Reload
	ldp	d11, d10, [sp], #128            // 16-byte Folded Reload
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
	.type	names,@object                   // @names
	.section	.rodata,"a",@progbits
	.p2align	3, 0x0
names:
	.xword	.L.str.4
	.xword	.L.str.19
	.xword	.L.str.15
	.xword	.L.str.20
	.xword	.L.str.21
	.xword	.L.str.22
	.xword	.L.str.23
	.xword	.L.str.24
	.xword	.L.str.25
	.xword	.L.str.26
	.xword	.L.str.27
	.xword	.L.str.28
	.xword	.L.str.29
	.size	names, 104

	.type	.L.str,@object                  // @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"== %s\n"
	.size	.L.str, 7

	.type	.L.str.1,@object                // @.str.1
.L.str.1:
	.asciz	"none"
	.size	.L.str.1, 5

	.type	.L.str.2,@object                // @.str.2
.L.str.2:
	.asciz	"C"
	.size	.L.str.2, 2

	.type	.L.str.3,@object                // @.str.3
.L.str.3:
	.asciz	"%s %s\n"
	.size	.L.str.3, 7

	.type	.L.str.4,@object                // @.str.4
.L.str.4:
	.asciz	"de_DE.UTF-8"
	.size	.L.str.4, 12

	.type	.L.str.5,@object                // @.str.5
.L.str.5:
	.asciz	"sv_SE.utf8"
	.size	.L.str.5, 11

	.type	.L.str.6,@object                // @.str.6
.L.str.6:
	.asciz	"%.1f %d %s\n"
	.size	.L.str.6, 12

	.type	.L.str.7,@object                // @.str.7
.L.str.7:
	.asciz	"z"
	.size	.L.str.7, 2

	.type	.L.str.8,@object                // @.str.8
.L.str.8:
	.asciz	"\303\244"
	.size	.L.str.8, 3

	.type	.L.str.9,@object                // @.str.9
.L.str.9:
	.asciz	"%s"
	.size	.L.str.9, 3

	.type	.L.str.10,@object               // @.str.10
.L.str.10:
	.asciz	"%.1f %d\n"
	.size	.L.str.10, 9

	.type	.L.str.11,@object               // @.str.11
.L.str.11:
	.asciz	"LC_CTYPE=C;LC_TIME=C"
	.size	.L.str.11, 21

	.type	.L.str.12,@object               // @.str.12
.L.str.12:
	.asciz	"LC_ALL"
	.size	.L.str.12, 7

	.type	.L.str.13,@object               // @.str.13
.L.str.13:
	.zero	1
	.size	.L.str.13, 1

	.type	.L.str.14,@object               // @.str.14
.L.str.14:
	.asciz	"LANG"
	.size	.L.str.14, 5

	.type	.L.str.15,@object               // @.str.15
.L.str.15:
	.asciz	"fr_FR.UTF-8"
	.size	.L.str.15, 12

	.type	.L.str.16,@object               // @.str.16
.L.str.16:
	.asciz	"LC_NUMERIC"
	.size	.L.str.16, 11

	.type	.L.str.17,@object               // @.str.17
.L.str.17:
	.asciz	"en_US.UTF-8"
	.size	.L.str.17, 12

	.type	.L.str.19,@object               // @.str.19
.L.str.19:
	.asciz	"en_US.utf8"
	.size	.L.str.19, 11

	.type	.L.str.20,@object               // @.str.20
.L.str.20:
	.asciz	"tr_TR.UTF-8"
	.size	.L.str.20, 12

	.type	.L.str.21,@object               // @.str.21
.L.str.21:
	.asciz	"hi_IN"
	.size	.L.str.21, 6

	.type	.L.str.22,@object               // @.str.22
.L.str.22:
	.asciz	"ja_JP.UTF-8"
	.size	.L.str.22, 12

	.type	.L.str.23,@object               // @.str.23
.L.str.23:
	.asciz	"th_TH.UTF-8"
	.size	.L.str.23, 12

	.type	.L.str.24,@object               // @.str.24
.L.str.24:
	.asciz	"sv_SE.UTF-8"
	.size	.L.str.24, 12

	.type	.L.str.25,@object               // @.str.25
.L.str.25:
	.asciz	"ps_AF.UTF-8"
	.size	.L.str.25, 12

	.type	.L.str.26,@object               // @.str.26
.L.str.26:
	.asciz	"de_CH.UTF-8"
	.size	.L.str.26, 12

	.type	.L.str.27,@object               // @.str.27
.L.str.27:
	.asciz	"am_ET"
	.size	.L.str.27, 6

	.type	.L.str.28,@object               // @.str.28
.L.str.28:
	.asciz	"xx_XX.UTF-8"
	.size	.L.str.28, 12

	.type	.L.str.29,@object               // @.str.29
.L.str.29:
	.asciz	"de_DE.latin1"
	.size	.L.str.29, 13

	.type	.L.str.30,@object               // @.str.30
.L.str.30:
	.asciz	"%.2f %8.3e %a %g|"
	.size	.L.str.30, 18

	.type	.L.str.31,@object               // @.str.31
.L.str.31:
	.asciz	"%'d|%'15d|%'-15d|%'015d|%'.9d|%'llu|"
	.size	.L.str.31, 37

	.type	.L.str.32,@object               // @.str.32
.L.str.32:
	.asciz	"%'.2f|%'16.2f|%'016.2f|%'.0f|%'g|%'.9g\n"
	.size	.L.str.32, 40

	.type	.L.str.33,@object               // @.str.33
	.section	.rodata.str4.4,"aMS",@progbits,4
	.p2align	2, 0x0
.L.str.33:
	.word	37                              // 0x25
	.word	39                              // 0x27
	.word	49                              // 0x31
	.word	50                              // 0x32
	.word	100                             // 0x64
	.word	124                             // 0x7c
	.word	37                              // 0x25
	.word	39                              // 0x27
	.word	48                              // 0x30
	.word	49                              // 0x31
	.word	52                              // 0x34
	.word	100                             // 0x64
	.word	124                             // 0x7c
	.word	37                              // 0x25
	.word	46                              // 0x2e
	.word	49                              // 0x31
	.word	102                             // 0x66
	.word	0                               // 0x0
	.size	.L.str.33, 72

	.type	.L.str.34,@object               // @.str.34
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.34:
	.asciz	"%ls|"
	.size	.L.str.34, 5

	.type	.L.str.35,@object               // @.str.35
.L.str.35:
	.asciz	"%'d %'.3f"
	.size	.L.str.35, 10

	.type	.L.str.36,@object               // @.str.36
.L.str.36:
	.asciz	"%d "
	.size	.L.str.36, 4

	.type	.L.str.37,@object               // @.str.37
.L.str.37:
	.asciz	"%'d %'lf"
	.size	.L.str.37, 9

	.type	.L.str.38,@object               // @.str.38
.L.str.38:
	.asciz	"%d %.3f|"
	.size	.L.str.38, 9

	.type	.L.str.39,@object               // @.str.39
.L.str.39:
	.asciz	"-12%s5e2x"
	.size	.L.str.39, 10

	.type	.L.str.40,@object               // @.str.40
.L.str.40:
	.asciz	"%g %s|"
	.size	.L.str.40, 7

	.type	.L.str.41,@object               // @.str.41
.L.str.41:
	.asciz	"%g %d|"
	.size	.L.str.41, 7

	.type	.L.str.42,@object               // @.str.42
.L.str.42:
	.asciz	"1,23,456.5 1.234"
	.size	.L.str.42, 17

	.type	.L.str.43,@object               // @.str.43
.L.str.43:
	.asciz	"%'d%39s"
	.size	.L.str.43, 8

	.type	.L.str.44,@object               // @.str.44
.L.str.44:
	.asciz	"%d %d %s|"
	.size	.L.str.44, 10

	.type	.L.str.45,@object               // @.str.45
.L.str.45:
	.asciz	"%Id|%'I14d|%I06d|%I.2f|%'I012.1f|"
	.size	.L.str.45, 34

	.type	.L.str.46,@object               // @.str.46
.L.str.46:
	.asciz	"\340\245\252\340\245\250 \340\245\247.\340\245\253"
	.size	.L.str.46, 15

	.type	.L.str.47,@object               // @.str.47
.L.str.47:
	.asciz	"%Id %If"
	.size	.L.str.47, 8

	.type	.L.str.48,@object               // @.str.48
.L.str.48:
	.asciz	"%d\n"
	.size	.L.str.48, 4

	.type	money.formats,@object           // @money.formats
	.section	.rodata,"a",@progbits
	.p2align	3, 0x0
money.formats:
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
	.size	money.formats, 80

	.type	.L.str.49,@object               // @.str.49
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.49:
	.asciz	"%n"
	.size	.L.str.49, 3

	.type	.L.str.50,@object               // @.str.50
.L.str.50:
	.asciz	"%i"
	.size	.L.str.50, 3

	.type	.L.str.51,@object               // @.str.51
.L.str.51:
	.asciz	"%!n"
	.size	.L.str.51, 4

	.type	.L.str.52,@object               // @.str.52
.L.str.52:
	.asciz	"%=*#10n"
	.size	.L.str.52, 8

	.type	.L.str.53,@object               // @.str.53
.L.str.53:
	.asciz	"%(n"
	.size	.L.str.53, 4

	.type	.L.str.54,@object               // @.str.54
.L.str.54:
	.asciz	"%^n"
	.size	.L.str.54, 4

	.type	.L.str.55,@object               // @.str.55
.L.str.55:
	.asciz	"%-22n|"
	.size	.L.str.55, 7

	.type	.L.str.56,@object               // @.str.56
.L.str.56:
	.asciz	"%22n"
	.size	.L.str.56, 5

	.type	.L.str.57,@object               // @.str.57
.L.str.57:
	.asciz	"%(#5i"
	.size	.L.str.57, 6

	.type	.L.str.58,@object               // @.str.58
.L.str.58:
	.asciz	"%.0n"
	.size	.L.str.58, 5

	.type	.L.str.59,@object               // @.str.59
.L.str.59:
	.asciz	"%ld %s;"
	.size	.L.str.59, 8

	.type	.L.str.60,@object               // @.str.60
.L.str.60:
	.asciz	"%s,"
	.size	.L.str.60, 4

	.type	dates.days,@object              // @dates.days
	.section	.rodata,"a",@progbits
	.p2align	3, 0x0
dates.days:
	.word	9                               // 0x9
	.word	5                               // 0x5
	.word	15                              // 0xf
	.word	14                              // 0xe
	.word	8                               // 0x8
	.word	119                             // 0x77
	.word	6                               // 0x6
	.word	256                             // 0x100
	.word	0                               // 0x0
	.zero	4
	.xword	0                               // 0x0
	.xword	0
	.word	0                               // 0x0
	.word	0                               // 0x0
	.word	3                               // 0x3
	.word	7                               // 0x7
	.word	0                               // 0x0
	.word	89                              // 0x59
	.word	6                               // 0x6
	.word	6                               // 0x6
	.word	0                               // 0x0
	.zero	4
	.xword	0                               // 0x0
	.xword	0
	.word	59                              // 0x3b
	.word	59                              // 0x3b
	.word	23                              // 0x17
	.word	1                               // 0x1
	.word	4                               // 0x4
	.word	24                              // 0x18
	.word	4                               // 0x4
	.word	121                             // 0x79
	.word	0                               // 0x0
	.zero	4
	.xword	0                               // 0x0
	.xword	0
	.size	dates.days, 168

	.type	.L.str.61,@object               // @.str.61
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.61:
	.asciz	"%c|%x|%X|%r|%p|%P|%A %a %B %b %^b %#p|%12A|%OB %Ob"
	.size	.L.str.61, 51

	.type	.L.str.62,@object               // @.str.62
.L.str.62:
	.asciz	"%Ec|%Ex|%EX|%EC|%Ey|%EY|%-Ey|%-EY|%Od|%Om|%Oy|%OH|%5OM|%Ed|%OY"
	.size	.L.str.62, 63

	.type	.L.str.63,@object               // @.str.63
.L.str.63:
	.asciz	"%s;"
	.size	.L.str.63, 4

	.type	.L.str.64,@object               // @.str.64
.L.str.64:
	.asciz	"%x %x %d %d\n"
	.size	.L.str.64, 13

	.type	.L.str.65,@object               // @.str.65
.L.str.65:
	.asciz	"TITLE"
	.size	.L.str.65, 6

	.type	.L.str.66,@object               // @.str.66
.L.str.66:
	.asciz	"title"
	.size	.L.str.66, 6

	.type	.L.str.67,@object               // @.str.67
.L.str.67:
	.asciz	"Name"
	.size	.L.str.67, 5

	.type	.L.str.68,@object               // @.str.68
.L.str.68:
	.asciz	"nAME"
	.size	.L.str.68, 5

	.type	sorted.words,@object            // @sorted.words
	.section	.rodata,"a",@progbits
	.p2align	3, 0x0
sorted.words:
	.xword	.L.str.69
	.xword	.L.str.70
	.xword	.L.str.71
	.xword	.L.str.72
	.xword	.L.str.73
	.xword	.L.str.74
	.xword	.L.str.75
	.xword	.L.str.76
	.xword	.L.str.77
	.xword	.L.str.78
	.xword	.L.str.79
	.xword	.L.str.80
	.xword	.L.str.81
	.xword	.L.str.82
	.xword	.L.str.83
	.xword	.L.str.84
	.xword	.L.str.85
	.xword	.L.str.86
	.xword	.L.str.87
	.xword	.L.str.88
	.xword	.L.str.89
	.xword	.L.str.90
	.xword	.L.str.91
	.xword	.L.str.92
	.xword	.L.str.93
	.xword	.L.str.94
	.xword	.L.str.95
	.xword	.L.str.96
	.xword	.L.str.97
	.xword	.L.str.98
	.xword	.L.str.99
	.xword	.L.str.100
	.xword	.L.str.13
	.size	sorted.words, 264

	.type	.L.str.69,@object               // @.str.69
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.69:
	.asciz	"cote"
	.size	.L.str.69, 5

	.type	.L.str.70,@object               // @.str.70
.L.str.70:
	.asciz	"c\303\264te"
	.size	.L.str.70, 6

	.type	.L.str.71,@object               // @.str.71
.L.str.71:
	.asciz	"cot\303\251"
	.size	.L.str.71, 6

	.type	.L.str.72,@object               // @.str.72
.L.str.72:
	.asciz	"C\303\264t\303\251"
	.size	.L.str.72, 7

	.type	.L.str.73,@object               // @.str.73
.L.str.73:
	.asciz	"zebra"
	.size	.L.str.73, 6

	.type	.L.str.74,@object               // @.str.74
.L.str.74:
	.asciz	"Zebra"
	.size	.L.str.74, 6

	.type	.L.str.75,@object               // @.str.75
.L.str.75:
	.asciz	"\303\245ngstr\303\266m"
	.size	.L.str.75, 11

	.type	.L.str.76,@object               // @.str.76
.L.str.76:
	.asciz	"angle"
	.size	.L.str.76, 6

	.type	.L.str.77,@object               // @.str.77
.L.str.77:
	.asciz	"\303\261u"
	.size	.L.str.77, 4

	.type	.L.str.78,@object               // @.str.78
.L.str.78:
	.asciz	"nz"
	.size	.L.str.78, 3

	.type	.L.str.79,@object               // @.str.79
.L.str.79:
	.asciz	"ch"
	.size	.L.str.79, 3

	.type	.L.str.80,@object               // @.str.80
.L.str.80:
	.asciz	"cz"
	.size	.L.str.80, 3

	.type	.L.str.81,@object               // @.str.81
.L.str.81:
	.asciz	"\303\266"
	.size	.L.str.81, 3

	.type	.L.str.82,@object               // @.str.82
.L.str.82:
	.asciz	"oz"
	.size	.L.str.82, 3

	.type	.L.str.83,@object               // @.str.83
.L.str.83:
	.asciz	"a-b"
	.size	.L.str.83, 4

	.type	.L.str.84,@object               // @.str.84
.L.str.84:
	.asciz	"ab"
	.size	.L.str.84, 3

	.type	.L.str.85,@object               // @.str.85
.L.str.85:
	.asciz	"a b"
	.size	.L.str.85, 4

	.type	.L.str.86,@object               // @.str.86
.L.str.86:
	.asciz	"\303\206"
	.size	.L.str.86, 3

	.type	.L.str.87,@object               // @.str.87
.L.str.87:
	.asciz	"ae"
	.size	.L.str.87, 3

	.type	.L.str.88,@object               // @.str.88
.L.str.88:
	.asciz	"\303\237"
	.size	.L.str.88, 3

	.type	.L.str.89,@object               // @.str.89
.L.str.89:
	.asciz	"ss"
	.size	.L.str.89, 3

	.type	.L.str.90,@object               // @.str.90
.L.str.90:
	.asciz	"I"
	.size	.L.str.90, 2

	.type	.L.str.91,@object               // @.str.91
.L.str.91:
	.asciz	"\304\261"
	.size	.L.str.91, 3

	.type	.L.str.92,@object               // @.str.92
.L.str.92:
	.asciz	"i"
	.size	.L.str.92, 2

	.type	.L.str.93,@object               // @.str.93
.L.str.93:
	.asciz	"1"
	.size	.L.str.93, 2

	.type	.L.str.94,@object               // @.str.94
.L.str.94:
	.asciz	"10"
	.size	.L.str.94, 3

	.type	.L.str.95,@object               // @.str.95
.L.str.95:
	.asciz	"2"
	.size	.L.str.95, 2

	.type	.L.str.96,@object               // @.str.96
.L.str.96:
	.asciz	"\344\270\255"
	.size	.L.str.96, 4

	.type	.L.str.97,@object               // @.str.97
.L.str.97:
	.asciz	"\340\271\200\340\270\201"
	.size	.L.str.97, 7

	.type	.L.str.98,@object               // @.str.98
.L.str.98:
	.asciz	"\340\270\201"
	.size	.L.str.98, 4

	.type	.L.str.99,@object               // @.str.99
.L.str.99:
	.asciz	"\340\244\225"
	.size	.L.str.99, 4

	.type	.L.str.100,@object              // @.str.100
.L.str.100:
	.asciz	"\341\212\240"
	.size	.L.str.100, 4

	.type	.L.str.101,@object              // @.str.101
.L.str.101:
	.asciz	"%s "
	.size	.L.str.101, 4

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym dates.days
