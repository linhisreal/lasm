	.text
	.file	"translations.cpp"
	.globl	main                            // -- Begin function main
	.p2align	2
	.type	main,@function
main:                                   // @main
	.cfi_startproc
// %bb.0:
	stp	x29, x30, [sp, #-64]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 64
	str	x23, [sp, #16]                  // 8-byte Folded Spill
	stp	x22, x21, [sp, #32]             // 16-byte Folded Spill
	stp	x20, x19, [sp, #48]             // 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 64
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -24
	.cfi_offset w22, -32
	.cfi_offset w23, -48
	.cfi_offset w30, -56
	.cfi_offset w29, -64
	adrp	x19, .L.str
	add	x19, x19, :lo12:.L.str
	adrp	x20, .L.str.1
	add	x20, x20, :lo12:.L.str.1
	adrp	x21, .L.str.2
	add	x21, x21, :lo12:.L.str.2
	adrp	x3, _ZL6french
	add	x3, x3, :lo12:_ZL6french
	mov	x0, x19
	mov	x1, x20
	mov	x2, x21
	mov	w4, #5                          // =0x5
	mov	w5, wzr
	bl	_ZL9cataloguePKcS0_S0_S0_PK4textii
	adrp	x22, _ZL8canadian
	add	x22, x22, :lo12:_ZL8canadian
	adrp	x1, .L.str.4
	add	x1, x1, :lo12:.L.str.4
	mov	x0, x19
	mov	x2, x21
	mov	x3, x22
	mov	w4, #2                          // =0x2
	mov	w5, wzr
	bl	_ZL9cataloguePKcS0_S0_S0_PK4textii
	adrp	x2, .L.str.5
	add	x2, x2, :lo12:.L.str.5
	adrp	x3, _ZL5times
	add	x3, x3, :lo12:_ZL5times
	mov	x0, x19
	mov	x1, x20
	mov	w4, #2                          // =0x2
	mov	w5, wzr
	bl	_ZL9cataloguePKcS0_S0_S0_PK4textii
	adrp	x1, .L.str.6
	add	x1, x1, :lo12:.L.str.6
	adrp	x3, _ZL6polish
	add	x3, x3, :lo12:_ZL6polish
	mov	x0, x19
	mov	x2, x21
	mov	w4, #2                          // =0x2
	mov	w5, #1                          // =0x1
	bl	_ZL9cataloguePKcS0_S0_S0_PK4textii
	adrp	x1, .L.str.7
	add	x1, x1, :lo12:.L.str.7
	adrp	x3, _ZL7slovene
	add	x3, x3, :lo12:_ZL7slovene
	mov	x0, x19
	mov	x2, x21
	mov	w4, #3                          // =0x3
	mov	w5, wzr
	bl	_ZL9cataloguePKcS0_S0_S0_PK4textii
	adrp	x0, .L.str.8
	add	x0, x0, :lo12:.L.str.8
	mov	x1, x20
	mov	x2, x21
	mov	x3, x22
	mov	w4, #2                          // =0x2
	mov	w5, wzr
	bl	_ZL9cataloguePKcS0_S0_S0_PK4textii
	mov	x0, xzr
	bl	textdomain
	adrp	x21, .L.str.9
	add	x21, x21, :lo12:.L.str.9
	mov	x1, x0
	mov	x0, x21
	bl	printf
	adrp	x20, .L.str.3
	add	x20, x20, :lo12:.L.str.3
	mov	x1, xzr
	mov	x0, x20
	bl	bindtextdomain
	bl	puts
	mov	x0, x20
	mov	x1, x19
	bl	bindtextdomain
	mov	x1, x0
	mov	x0, x21
	bl	printf
	mov	x0, x20
	mov	x1, xzr
	bl	bindtextdomain
	bl	puts
	mov	x0, x20
	bl	textdomain
	mov	x1, x0
	mov	x0, x21
	bl	printf
	mov	x0, xzr
	bl	textdomain
	bl	puts
	mov	x0, x20
	mov	x1, xzr
	bl	bind_textdomain_codeset
	adrp	x8, .L.str.12
	add	x8, x8, :lo12:.L.str.12
	cmp	x0, #0
	adrp	x9, .L.str.13
	add	x9, x9, :lo12:.L.str.13
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	csel	x1, x9, x8, eq
	bl	printf
	adrp	x1, .L.str.14
	add	x1, x1, :lo12:.L.str.14
	mov	x0, x20
	bl	bind_textdomain_codeset
	bl	puts
	adrp	x19, .L.str.15
	add	x19, x19, :lo12:.L.str.15
	mov	x0, x19
	bl	gettext
	cmp	x0, x19
	mov	x0, x19
	cset	w20, eq
	bl	gettext
	mov	x2, x0
	adrp	x0, .L.str.16
	add	x0, x0, :lo12:.L.str.16
	mov	w1, w20
	bl	printf
	mov	x22, xzr
	adrp	x23, _ZZL6countsvE3all
	add	x23, x23, :lo12:_ZZL6countsvE3all
	adrp	x19, .L.str.60
	add	x19, x19, :lo12:.L.str.60
	adrp	x20, .L.str.61
	add	x20, x20, :lo12:.L.str.61
.LBB0_1:                                // =>This Inner Loop Header: Depth=1
	ldr	w21, [x23, x22]
	mov	x0, x19
	mov	x1, x20
	sxtw	x2, w21
	bl	ngettext
	mov	w1, w21
	bl	printf
	mov	w0, #124                        // =0x7c
	bl	putchar
	add	x22, x22, #4
	cmp	x22, #60
	b.ne	.LBB0_1
// %bb.2:
	mov	w0, #10                         // =0xa
	bl	putchar
	adrp	x1, .L.str.17
	add	x1, x1, :lo12:.L.str.17
	mov	w0, #6                          // =0x6
	bl	setlocale
	cbnz	x0, .LBB0_4
// %bb.3:
	adrp	x0, .L.str.18
	add	x0, x0, :lo12:.L.str.18
	bl	puts
.LBB0_4:
	bl	__errno_location
	mov	w8, #5                          // =0x5
	adrp	x20, .L.str.15
	add	x20, x20, :lo12:.L.str.15
	mov	x19, x0
	str	w8, [x0]
	mov	x0, x20
	bl	gettext
	mov	x21, x0
	adrp	x0, .L.str.20
	add	x0, x0, :lo12:.L.str.20
	bl	gettext
	mov	x22, x0
	adrp	x0, .L.str.21
	add	x0, x0, :lo12:.L.str.21
	bl	gettext
	ldr	w4, [x19]
	mov	x3, x0
	adrp	x0, .L.str.19
	add	x0, x0, :lo12:.L.str.19
	mov	x1, x21
	mov	x2, x22
	bl	printf
	adrp	x19, .L.str.3
	add	x19, x19, :lo12:.L.str.3
	mov	x1, x20
	mov	x0, x19
	bl	dgettext
	mov	x21, x0
	adrp	x0, .L.str.23
	add	x0, x0, :lo12:.L.str.23
	mov	x1, x20
	bl	dgettext
	mov	x22, x0
	mov	x0, x19
	mov	x1, x20
	mov	w2, #2                          // =0x2
	bl	dcgettext
	mov	x3, x0
	adrp	x0, .L.str.22
	add	x0, x0, :lo12:.L.str.22
	mov	x1, x21
	mov	x2, x22
	bl	printf
	adrp	x0, .L.str.24
	add	x0, x0, :lo12:.L.str.24
	bl	gettext
	bl	puts
	adrp	x0, .L.str.26
	add	x0, x0, :lo12:.L.str.26
	bl	gettext
	cbz	x0, .LBB0_6
// %bb.5:
	adrp	x0, .L.str.26
	add	x0, x0, :lo12:.L.str.26
	bl	gettext
	adrp	x1, .L.str.27
	add	x1, x1, :lo12:.L.str.27
	bl	strstr
	cmp	x0, #0
	cset	w1, ne
	b	.LBB0_7
.LBB0_6:
	mov	w1, wzr
.LBB0_7:
	adrp	x0, .L.str.25
	add	x0, x0, :lo12:.L.str.25
	bl	printf
	mov	x22, xzr
	adrp	x19, .L.str.60
	add	x19, x19, :lo12:.L.str.60
	adrp	x20, .L.str.61
	add	x20, x20, :lo12:.L.str.61
.LBB0_8:                                // =>This Inner Loop Header: Depth=1
	ldr	w21, [x23, x22]
	mov	x0, x19
	mov	x1, x20
	sxtw	x2, w21
	bl	ngettext
	mov	w1, w21
	bl	printf
	mov	w0, #124                        // =0x7c
	bl	putchar
	add	x22, x22, #4
	cmp	x22, #60
	b.ne	.LBB0_8
// %bb.9:
	mov	w0, #10                         // =0xa
	bl	putchar
	adrp	x0, .L.str.23
	add	x0, x0, :lo12:.L.str.23
	adrp	x1, .L.str.28
	add	x1, x1, :lo12:.L.str.28
	adrp	x2, .L.str.29
	add	x2, x2, :lo12:.L.str.29
	mov	w3, #2                          // =0x2
	bl	dngettext
	bl	puts
	adrp	x1, .L.str.30
	add	x1, x1, :lo12:.L.str.30
	mov	w0, #5                          // =0x5
	bl	setlocale
	cbnz	x0, .LBB0_11
// %bb.10:
	adrp	x0, .L.str.31
	add	x0, x0, :lo12:.L.str.31
	bl	puts
.LBB0_11:
	adrp	x0, .L.str.15
	add	x0, x0, :lo12:.L.str.15
	bl	gettext
	mov	x19, x0
	adrp	x0, .L.str.21
	add	x0, x0, :lo12:.L.str.21
	bl	gettext
	mov	x2, x0
	adrp	x0, .L.str.32
	add	x0, x0, :lo12:.L.str.32
	mov	x1, x19
	bl	printf
	adrp	x1, .L.str.33
	add	x1, x1, :lo12:.L.str.33
	mov	w0, #5                          // =0x5
	bl	setlocale
	cbnz	x0, .LBB0_13
// %bb.12:
	adrp	x0, .L.str.34
	add	x0, x0, :lo12:.L.str.34
	bl	puts
.LBB0_13:
	mov	x22, xzr
	adrp	x19, .L.str.60
	add	x19, x19, :lo12:.L.str.60
	adrp	x20, .L.str.61
	add	x20, x20, :lo12:.L.str.61
.LBB0_14:                               // =>This Inner Loop Header: Depth=1
	ldr	w21, [x23, x22]
	mov	x0, x19
	mov	x1, x20
	sxtw	x2, w21
	bl	ngettext
	mov	w1, w21
	bl	printf
	mov	w0, #124                        // =0x7c
	bl	putchar
	add	x22, x22, #4
	cmp	x22, #60
	b.ne	.LBB0_14
// %bb.15:
	mov	w0, #10                         // =0xa
	bl	putchar
	adrp	x1, .L.str.35
	add	x1, x1, :lo12:.L.str.35
	mov	w0, #5                          // =0x5
	bl	setlocale
	cbnz	x0, .LBB0_17
// %bb.16:
	adrp	x0, .L.str.36
	add	x0, x0, :lo12:.L.str.36
	bl	puts
.LBB0_17:
	mov	x22, xzr
	adrp	x19, .L.str.60
	add	x19, x19, :lo12:.L.str.60
	adrp	x20, .L.str.61
	add	x20, x20, :lo12:.L.str.61
.LBB0_18:                               // =>This Inner Loop Header: Depth=1
	ldr	w21, [x23, x22]
	mov	x0, x19
	mov	x1, x20
	sxtw	x2, w21
	bl	ngettext
	mov	w1, w21
	bl	printf
	mov	w0, #124                        // =0x7c
	bl	putchar
	add	x22, x22, #4
	cmp	x22, #60
	b.ne	.LBB0_18
// %bb.19:
	mov	w0, #10                         // =0xa
	bl	putchar
	adrp	x0, .L.str.37
	add	x0, x0, :lo12:.L.str.37
	adrp	x1, .L.str.38
	add	x1, x1, :lo12:.L.str.38
	mov	w2, #1                          // =0x1
	bl	setenv
	adrp	x1, .L.str.17
	add	x1, x1, :lo12:.L.str.17
	mov	w0, #5                          // =0x5
	bl	setlocale
	adrp	x0, .L.str.15
	add	x0, x0, :lo12:.L.str.15
	bl	gettext
	mov	x19, x0
	adrp	x0, .L.str.20
	add	x0, x0, :lo12:.L.str.20
	bl	gettext
	mov	x20, x0
	adrp	x0, .L.str.21
	add	x0, x0, :lo12:.L.str.21
	bl	gettext
	mov	x3, x0
	adrp	x0, .L.str.39
	add	x0, x0, :lo12:.L.str.39
	mov	x1, x19
	mov	x2, x20
	bl	printf
	mov	x22, xzr
	adrp	x19, .L.str.60
	add	x19, x19, :lo12:.L.str.60
	adrp	x20, .L.str.61
	add	x20, x20, :lo12:.L.str.61
.LBB0_20:                               // =>This Inner Loop Header: Depth=1
	ldr	w21, [x23, x22]
	mov	x0, x19
	mov	x1, x20
	sxtw	x2, w21
	bl	ngettext
	mov	w1, w21
	bl	printf
	mov	w0, #124                        // =0x7c
	bl	putchar
	add	x22, x22, #4
	cmp	x22, #60
	b.ne	.LBB0_20
// %bb.21:
	mov	w0, #10                         // =0xa
	bl	putchar
	adrp	x19, .L.str.37
	add	x19, x19, :lo12:.L.str.37
	adrp	x1, .L.str.40
	add	x1, x1, :lo12:.L.str.40
	mov	x0, x19
	mov	w2, #1                          // =0x1
	bl	setenv
	adrp	x20, .L.str.3
	add	x20, x20, :lo12:.L.str.3
	adrp	x21, .L.str.8
	add	x21, x21, :lo12:.L.str.8
	mov	x0, x20
	mov	x1, x21
	bl	bindtextdomain
	adrp	x1, .L.str
	add	x1, x1, :lo12:.L.str
	mov	x0, x20
	bl	bindtextdomain
	adrp	x22, .L.str.17
	add	x22, x22, :lo12:.L.str.17
	mov	w0, #5                          // =0x5
	mov	x1, x22
	bl	setlocale
	adrp	x23, .L.str.15
	add	x23, x23, :lo12:.L.str.15
	mov	x0, x23
	bl	gettext
	bl	puts
	mov	x0, x19
	bl	unsetenv
	mov	w0, #5                          // =0x5
	mov	x1, x22
	bl	setlocale
	mov	x0, x20
	mov	x1, x21
	bl	bindtextdomain
	mov	x0, x23
	bl	gettext
	bl	puts
	adrp	x1, .L.str.41
	add	x1, x1, :lo12:.L.str.41
	mov	w0, #6                          // =0x6
	bl	setlocale
	mov	x0, x23
	bl	gettext
	bl	puts
	mov	w0, wzr
	.cfi_def_cfa wsp, 64
	ldp	x20, x19, [sp, #48]             // 16-byte Folded Reload
	ldr	x23, [sp, #16]                  // 8-byte Folded Reload
	ldp	x22, x21, [sp, #32]             // 16-byte Folded Reload
	ldp	x29, x30, [sp], #64             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w22
	.cfi_restore w23
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cfi_endproc
                                        // -- End function
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3, 0x0                          // -- Begin function _ZL9cataloguePKcS0_S0_S0_PK4textii
.LCPI1_0:
	.word	3725722773                      // 0xde120495
	.word	0                               // 0x0
.LCPI1_1:
	.word	2500072158                      // 0x950412de
	.word	0                               // 0x0
	.text
	.p2align	2
	.type	_ZL9cataloguePKcS0_S0_S0_PK4textii,@function
_ZL9cataloguePKcS0_S0_S0_PK4textii:     // @_ZL9cataloguePKcS0_S0_S0_PK4textii
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #336
	.cfi_def_cfa_offset 336
	stp	x29, x30, [sp, #240]            // 16-byte Folded Spill
	stp	x28, x27, [sp, #256]            // 16-byte Folded Spill
	stp	x26, x25, [sp, #272]            // 16-byte Folded Spill
	stp	x24, x23, [sp, #288]            // 16-byte Folded Spill
	stp	x22, x21, [sp, #304]            // 16-byte Folded Spill
	stp	x20, x19, [sp, #320]            // 16-byte Folded Spill
	add	x29, sp, #240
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
	mov	x23, x1
	mov	w1, #493                        // =0x1ed
	mov	w22, w5
	mov	w20, w4
	mov	x19, x3
	mov	x21, x2
	mov	x24, x0
	bl	mkdir
	adrp	x1, .L.str.42
	add	x1, x1, :lo12:.L.str.42
	add	x0, sp, #40
	mov	x2, x24
	mov	x3, x23
	bl	sprintf
	add	x0, sp, #40
	mov	w1, #493                        // =0x1ed
	bl	mkdir
	adrp	x1, .L.str.43
	add	x1, x1, :lo12:.L.str.43
	add	x0, sp, #40
	mov	x2, x24
	mov	x3, x23
	mov	x4, x21
	bl	sprintf
	add	x0, sp, #40
	mov	w1, #493                        // =0x1ed
	bl	mkdir
	adrp	x1, .L.str.44
	add	x1, x1, :lo12:.L.str.44
	adrp	x5, .L.str.3
	add	x5, x5, :lo12:.L.str.3
	add	x0, sp, #40
	mov	x2, x24
	mov	x3, x23
	mov	x4, x21
	bl	sprintf
	adrp	x1, .L.str.45
	add	x1, x1, :lo12:.L.str.45
	add	x0, sp, #40
	bl	fopen
	lsl	w8, w20, #3
	lsl	w9, w20, #4
	mov	x21, x0
	add	w8, w8, #28
	add	w24, w9, #28
	cbz	w22, .LBB1_2
// %bb.1:
	adrp	x9, .LCPI1_0
	rev	w10, w20
	mov	w11, #469762048                 // =0x1c000000
	ldr	d0, [x9, :lo12:.LCPI1_0]
	rev	w8, w8
	stp	w10, w11, [sp, #16]
	str	w8, [sp, #24]
	rev	w8, w24
	b	.LBB1_3
.LBB1_2:
	adrp	x9, .LCPI1_1
	mov	w10, #28                        // =0x1c
	str	w8, [sp, #24]
	ldr	d0, [x9, :lo12:.LCPI1_1]
	mov	w8, w24
	stp	w20, w10, [sp, #16]
.LBB1_3:
	str	d0, [sp, #8]
	add	x0, sp, #8
	mov	w1, #4                          // =0x4
	mov	w2, #7                          // =0x7
	mov	x3, x21
	stp	wzr, w8, [sp, #28]
	bl	fwrite
	cmp	w20, #1
	b.lt	.LBB1_15
// %bb.4:
	mov	w23, w20
	add	x25, x19, #16
	mov	x26, x23
.LBB1_5:                                // =>This Inner Loop Header: Depth=1
	ldr	w27, [x25], #24
	cmp	w22, #0
	rev	w9, w24
	mov	x0, sp
	mov	w1, #4                          // =0x4
	rev	w8, w27
	csel	w9, w24, w9, eq
	mov	w2, #2                          // =0x2
	csel	w8, w27, w8, eq
	mov	x3, x21
	stp	w8, w9, [sp]
	bl	fwrite
	add	w8, w24, w27
	subs	x26, x26, #1
	add	w24, w8, #1
	b.ne	.LBB1_5
// %bb.6:
	cmp	w20, #1
	b.lt	.LBB1_15
// %bb.7:
	add	x25, x19, #20
	mov	x26, x23
.LBB1_8:                                // =>This Inner Loop Header: Depth=1
	ldr	w27, [x25], #24
	cmp	w22, #0
	rev	w9, w24
	mov	x0, sp
	mov	w1, #4                          // =0x4
	rev	w8, w27
	csel	w9, w24, w9, eq
	mov	w2, #2                          // =0x2
	csel	w8, w27, w8, eq
	mov	x3, x21
	stp	w8, w9, [sp]
	bl	fwrite
	add	w8, w24, w27
	subs	x26, x26, #1
	add	w24, w8, #1
	b.ne	.LBB1_8
// %bb.9:
	cmp	w20, #0
	b.le	.LBB1_15
// %bb.10:
	add	x22, x19, #16
	mov	x24, x23
.LBB1_11:                               // =>This Inner Loop Header: Depth=1
	ldrsw	x8, [x22]
	ldur	x0, [x22, #-16]
	mov	w1, #1                          // =0x1
	mov	x3, x21
	add	x2, x8, #1
	bl	fwrite
	subs	x24, x24, #1
	add	x22, x22, #24
	b.ne	.LBB1_11
// %bb.12:
	cmp	w20, #1
	b.lt	.LBB1_15
// %bb.13:
	add	x19, x19, #20
.LBB1_14:                               // =>This Inner Loop Header: Depth=1
	ldrsw	x8, [x19]
	ldur	x0, [x19, #-12]
	mov	w1, #1                          // =0x1
	mov	x3, x21
	add	x2, x8, #1
	bl	fwrite
	subs	x23, x23, #1
	add	x19, x19, #24
	b.ne	.LBB1_14
.LBB1_15:
	mov	x0, x21
	.cfi_def_cfa wsp, 336
	ldp	x20, x19, [sp, #320]            // 16-byte Folded Reload
	ldp	x22, x21, [sp, #304]            // 16-byte Folded Reload
	ldp	x24, x23, [sp, #288]            // 16-byte Folded Reload
	ldp	x26, x25, [sp, #272]            // 16-byte Folded Reload
	ldp	x28, x27, [sp, #256]            // 16-byte Folded Reload
	ldp	x29, x30, [sp, #240]            // 16-byte Folded Reload
	add	sp, sp, #336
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
	b	fclose
.Lfunc_end1:
	.size	_ZL9cataloguePKcS0_S0_S0_PK4textii, .Lfunc_end1-_ZL9cataloguePKcS0_S0_S0_PK4textii
	.cfi_endproc
                                        // -- End function
	.type	.L.str,@object                  // @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"texts"
	.size	.L.str, 6

	.type	.L.str.1,@object                // @.str.1
.L.str.1:
	.asciz	"fr"
	.size	.L.str.1, 3

	.type	.L.str.2,@object                // @.str.2
.L.str.2:
	.asciz	"LC_MESSAGES"
	.size	.L.str.2, 12

	.type	.L.str.3,@object                // @.str.3
.L.str.3:
	.asciz	"tool"
	.size	.L.str.3, 5

	.type	_ZL6french,@object              // @_ZL6french
	.section	.rodata,"a",@progbits
	.p2align	3, 0x0
_ZL6french:
	.xword	.L.str.26
	.xword	.L.str.46
	.word	0                               // 0x0
	.word	82                              // 0x52
	.xword	.L.str.21
	.xword	.L.str.47
	.word	11                              // 0xb
	.word	17                              // 0x11
	.xword	.L.str.15
	.xword	.L.str.48
	.word	4                               // 0x4
	.word	6                               // 0x6
	.xword	.L.str.24
	.xword	.L.str.49
	.word	9                               // 0x9
	.word	7                               // 0x7
	.xword	.L.str.50
	.xword	.L.str.51
	.word	17                              // 0x11
	.word	22                              // 0x16
	.size	_ZL6french, 120

	.type	.L.str.4,@object                // @.str.4
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.4:
	.asciz	"fr_CA"
	.size	.L.str.4, 6

	.type	_ZL8canadian,@object            // @_ZL8canadian
	.section	.rodata,"a",@progbits
	.p2align	3, 0x0
_ZL8canadian:
	.xword	.L.str.26
	.xword	.L.str.52
	.word	0                               // 0x0
	.word	40                              // 0x28
	.xword	.L.str.15
	.xword	.L.str.53
	.word	4                               // 0x4
	.word	11                              // 0xb
	.size	_ZL8canadian, 48

	.type	.L.str.5,@object                // @.str.5
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.5:
	.asciz	"LC_TIME"
	.size	.L.str.5, 8

	.type	_ZL5times,@object               // @_ZL5times
	.section	.rodata,"a",@progbits
	.p2align	3, 0x0
_ZL5times:
	.xword	.L.str.26
	.xword	.L.str.52
	.word	0                               // 0x0
	.word	40                              // 0x28
	.xword	.L.str.15
	.xword	.L.str.54
	.word	4                               // 0x4
	.word	5                               // 0x5
	.size	_ZL5times, 48

	.type	.L.str.6,@object                // @.str.6
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.6:
	.asciz	"pl.utf8"
	.size	.L.str.6, 8

	.type	_ZL6polish,@object              // @_ZL6polish
	.section	.rodata,"a",@progbits
	.p2align	3, 0x0
_ZL6polish:
	.xword	.L.str.26
	.xword	.L.str.55
	.word	0                               // 0x0
	.word	141                             // 0x8d
	.xword	.L.str.50
	.xword	.L.str.56
	.word	17                              // 0x11
	.word	24                              // 0x18
	.size	_ZL6polish, 48

	.type	.L.str.7,@object                // @.str.7
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.7:
	.asciz	"sl_SI"
	.size	.L.str.7, 6

	.type	_ZL7slovene,@object             // @_ZL7slovene
	.section	.rodata,"a",@progbits
	.p2align	3, 0x0
_ZL7slovene:
	.xword	.L.str.26
	.xword	.L.str.57
	.word	0                               // 0x0
	.word	135                             // 0x87
	.xword	.L.str.20
	.xword	.L.str.58
	.word	5                               // 0x5
	.word	5                               // 0x5
	.xword	.L.str.50
	.xword	.L.str.59
	.word	17                              // 0x11
	.word	46                              // 0x2e
	.size	_ZL7slovene, 72

	.type	.L.str.8,@object                // @.str.8
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.8:
	.asciz	"others"
	.size	.L.str.8, 7

	.type	.L.str.9,@object                // @.str.9
.L.str.9:
	.asciz	"%s, "
	.size	.L.str.9, 5

	.type	.L.str.11,@object               // @.str.11
.L.str.11:
	.asciz	"%s "
	.size	.L.str.11, 4

	.type	.L.str.12,@object               // @.str.12
.L.str.12:
	.asciz	"a set"
	.size	.L.str.12, 6

	.type	.L.str.13,@object               // @.str.13
.L.str.13:
	.asciz	"no set"
	.size	.L.str.13, 7

	.type	.L.str.14,@object               // @.str.14
.L.str.14:
	.asciz	"UTF-8"
	.size	.L.str.14, 6

	.type	.L.str.15,@object               // @.str.15
.L.str.15:
	.asciz	"Open"
	.size	.L.str.15, 5

	.type	.L.str.16,@object               // @.str.16
.L.str.16:
	.asciz	"%d %s\n"
	.size	.L.str.16, 7

	.type	.L.str.17,@object               // @.str.17
.L.str.17:
	.asciz	"fr_FR.UTF-8"
	.size	.L.str.17, 12

	.type	.L.str.18,@object               // @.str.18
.L.str.18:
	.asciz	"no French"
	.size	.L.str.18, 10

	.type	.L.str.19,@object               // @.str.19
.L.str.19:
	.asciz	"%s, %s, %s%d\n"
	.size	.L.str.19, 14

	.type	.L.str.20,@object               // @.str.20
.L.str.20:
	.asciz	"Close"
	.size	.L.str.20, 6

	.type	.L.str.21,@object               // @.str.21
.L.str.21:
	.asciz	"Good \"day\"\n"
	.size	.L.str.21, 12

	.type	.L.str.22,@object               // @.str.22
.L.str.22:
	.asciz	"%s, %s, %s\n"
	.size	.L.str.22, 12

	.type	.L.str.23,@object               // @.str.23
.L.str.23:
	.asciz	"none"
	.size	.L.str.23, 5

	.type	.L.str.24,@object               // @.str.24
.L.str.24:
	.asciz	"door\004Open"
	.size	.L.str.24, 10

	.type	.L.str.25,@object               // @.str.25
.L.str.25:
	.asciz	"%d\n"
	.size	.L.str.25, 4

	.type	.L.str.26,@object               // @.str.26
.L.str.26:
	.zero	1
	.size	.L.str.26, 1

	.type	.L.str.27,@object               // @.str.27
.L.str.27:
	.asciz	"Plural-Forms"
	.size	.L.str.27, 13

	.type	.L.str.28,@object               // @.str.28
.L.str.28:
	.asciz	"one"
	.size	.L.str.28, 4

	.type	.L.str.29,@object               // @.str.29
.L.str.29:
	.asciz	"many"
	.size	.L.str.29, 5

	.type	.L.str.30,@object               // @.str.30
.L.str.30:
	.asciz	"fr_CA.UTF-8"
	.size	.L.str.30, 12

	.type	.L.str.31,@object               // @.str.31
.L.str.31:
	.asciz	"no Canadian French"
	.size	.L.str.31, 19

	.type	.L.str.32,@object               // @.str.32
.L.str.32:
	.asciz	"%s, %s"
	.size	.L.str.32, 7

	.type	.L.str.33,@object               // @.str.33
.L.str.33:
	.asciz	"pl_PL.UTF-8"
	.size	.L.str.33, 12

	.type	.L.str.34,@object               // @.str.34
.L.str.34:
	.asciz	"no Polish"
	.size	.L.str.34, 10

	.type	.L.str.35,@object               // @.str.35
.L.str.35:
	.asciz	"sl_SI.UTF-8"
	.size	.L.str.35, 12

	.type	.L.str.36,@object               // @.str.36
.L.str.36:
	.asciz	"no Slovene"
	.size	.L.str.36, 11

	.type	.L.str.37,@object               // @.str.37
.L.str.37:
	.asciz	"LANGUAGE"
	.size	.L.str.37, 9

	.type	.L.str.38,@object               // @.str.38
.L.str.38:
	.asciz	"xx:pl:sl_SI:fr"
	.size	.L.str.38, 15

	.type	.L.str.39,@object               // @.str.39
.L.str.39:
	.asciz	"%s, %s, %s"
	.size	.L.str.39, 11

	.type	.L.str.40,@object               // @.str.40
.L.str.40:
	.asciz	"C:fr"
	.size	.L.str.40, 5

	.type	.L.str.41,@object               // @.str.41
.L.str.41:
	.asciz	"C"
	.size	.L.str.41, 2

	.type	.L.str.42,@object               // @.str.42
.L.str.42:
	.asciz	"%s/%s"
	.size	.L.str.42, 6

	.type	.L.str.43,@object               // @.str.43
.L.str.43:
	.asciz	"%s/%s/%s"
	.size	.L.str.43, 9

	.type	.L.str.44,@object               // @.str.44
.L.str.44:
	.asciz	"%s/%s/%s/%s.mo"
	.size	.L.str.44, 15

	.type	.L.str.45,@object               // @.str.45
.L.str.45:
	.asciz	"w"
	.size	.L.str.45, 2

	.type	.L.str.46,@object               // @.str.46
.L.str.46:
	.asciz	"Content-Type: text/plain; charset=UTF-8\nPlural-Forms: nplurals=2; plural=(n > 1);\n"
	.size	.L.str.46, 83

	.type	.L.str.47,@object               // @.str.47
.L.str.47:
	.asciz	"Bonne \"journ\303\251e\"\n"
	.size	.L.str.47, 18

	.type	.L.str.48,@object               // @.str.48
.L.str.48:
	.asciz	"Ouvrir"
	.size	.L.str.48, 7

	.type	.L.str.49,@object               // @.str.49
.L.str.49:
	.asciz	"Ouverte"
	.size	.L.str.49, 8

	.type	.L.str.50,@object               // @.str.50
	.section	.rodata,"a",@progbits
.L.str.50:
	.asciz	"one file\000%d files"
	.size	.L.str.50, 18

	.type	.L.str.51,@object               // @.str.51
.L.str.51:
	.asciz	"un fichier\000%d fichiers"
	.size	.L.str.51, 23

	.type	.L.str.52,@object               // @.str.52
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.52:
	.asciz	"Content-Type: text/plain; charset=UTF-8\n"
	.size	.L.str.52, 41

	.type	.L.str.53,@object               // @.str.53
.L.str.53:
	.asciz	"Ouvrir (CA)"
	.size	.L.str.53, 12

	.type	.L.str.54,@object               // @.str.54
.L.str.54:
	.asciz	"Heure"
	.size	.L.str.54, 6

	.type	.L.str.55,@object               // @.str.55
.L.str.55:
	.asciz	"Content-Type: text/plain; charset=UTF-8\nPlural-Forms: nplurals=3; plural=(n==1 ? 0 : n%10>=2 && n%10<=4 && (n%100<10 || n%100>=20) ? 1 : 2);\n"
	.size	.L.str.55, 142

	.type	.L.str.56,@object               // @.str.56
	.section	.rodata,"a",@progbits
.L.str.56:
	.asciz	"plik\000%d pliki\000%d plik\303\263w"
	.size	.L.str.56, 25

	.type	.L.str.57,@object               // @.str.57
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.57:
	.asciz	"Content-Type: text/plain; charset=UTF-8\nPlural-Forms: nplurals=4; plural=(n%100==1 ? 1 : n%100==2 ? 2 : n%100==3 || n%100==4 ? 3 : 0);\n"
	.size	.L.str.57, 136

	.type	.L.str.58,@object               // @.str.58
.L.str.58:
	.asciz	"Zapri"
	.size	.L.str.58, 6

	.type	.L.str.59,@object               // @.str.59
	.section	.rodata,"a",@progbits
.L.str.59:
	.asciz	"%d datotek\000%d datoteka\000%d datoteki\000%d datoteke"
	.size	.L.str.59, 47

	.type	_ZZL6countsvE3all,@object       // @_ZZL6countsvE3all
	.p2align	2, 0x0
_ZZL6countsvE3all:
	.word	0                               // 0x0
	.word	1                               // 0x1
	.word	2                               // 0x2
	.word	3                               // 0x3
	.word	4                               // 0x4
	.word	5                               // 0x5
	.word	11                              // 0xb
	.word	12                              // 0xc
	.word	21                              // 0x15
	.word	22                              // 0x16
	.word	25                              // 0x19
	.word	101                             // 0x65
	.word	103                             // 0x67
	.word	112                             // 0x70
	.word	122                             // 0x7a
	.size	_ZZL6countsvE3all, 60

	.type	.L.str.60,@object               // @.str.60
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.60:
	.asciz	"one file"
	.size	.L.str.60, 9

	.type	.L.str.61,@object               // @.str.61
.L.str.61:
	.asciz	"%d files"
	.size	.L.str.61, 9

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym _ZL6french
	.addrsig_sym _ZL8canadian
	.addrsig_sym _ZL5times
	.addrsig_sym _ZL6polish
	.addrsig_sym _ZL7slovene
