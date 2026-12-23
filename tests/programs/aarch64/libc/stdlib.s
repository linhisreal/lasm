# exit: 3
	.text
	.file	"stdlib.c"
	.globl	main                            // -- Begin function main
	.p2align	2
	.type	main,@function
main:                                   // @main
	.cfi_startproc
// %bb.0:
	stp	x29, x30, [sp, #-96]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 96
	stp	x28, x27, [sp, #16]             // 16-byte Folded Spill
	stp	x26, x25, [sp, #32]             // 16-byte Folded Spill
	stp	x24, x23, [sp, #48]             // 16-byte Folded Spill
	stp	x22, x21, [sp, #64]             // 16-byte Folded Spill
	stp	x20, x19, [sp, #80]             // 16-byte Folded Spill
	mov	x29, sp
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
	sub	sp, sp, #656
	mov	x8, #25928                      // =0x6548
	sub	x0, x29, #72
	sub	x24, x29, #72
	movk	x8, #27756, lsl #16
	movk	x8, #11375, lsl #32
	movk	x8, #32, lsl #48
	stur	x8, [x29, #-72]
	bl	strlen
	mov	w8, #28503                      // =0x6f57
	add	x9, x24, x0
	mov	w10, #100                       // =0x64
	movk	w8, #27762, lsl #16
	adrp	x1, .L.str.2
	add	x1, x1, :lo12:.L.str.2
	sub	x0, x29, #72
	mov	w2, #1                          // =0x1
	str	w8, [x9]
	strh	w10, [x9, #4]
	bl	strncat
	mov	w8, #25185                      // =0x6261
	sturh	wzr, [x29, #-136]
	movk	w8, #99, lsl #16
	stur	x8, [x29, #-144]
	bl	strlen
	mov	x2, x0
	adrp	x0, .L.str.4
	add	x0, x0, :lo12:.L.str.4
	sub	x1, x29, #72
	sub	x3, x29, #144
	mov	w4, wzr
                                        // kill: def $w2 killed $w2 killed $x2
	sub	x23, x29, #144
	bl	printf
	adrp	x0, .L.str.6
	add	x0, x0, :lo12:.L.str.6
	adrp	x1, .L.str.7
	add	x1, x1, :lo12:.L.str.7
	bl	strcasecmp
	mov	w5, w0
	adrp	x0, .L.str.5
	add	x0, x0, :lo12:.L.str.5
	mov	w1, #1                          // =0x1
	mov	w2, #1                          // =0x1
	mov	w3, wzr
	mov	w4, wzr
	bl	printf
	sub	x0, x29, #72
	mov	w1, #111                        // =0x6f
	bl	strchr
	mov	x19, x0
	sub	x0, x29, #72
	mov	w1, #111                        // =0x6f
	bl	strrchr
	mov	x20, x0
	adrp	x1, .L.str.9
	add	x1, x1, :lo12:.L.str.9
	sub	x0, x29, #72
	bl	strstr
	mov	x21, x0
	adrp	x1, .L.str.10
	add	x1, x1, :lo12:.L.str.10
	sub	x0, x29, #72
	bl	strpbrk
	mov	x22, x0
	sub	x0, x29, #72
	mov	w1, #113                        // =0x71
	bl	strchr
	cmp	x0, #0
	adrp	x0, .L.str.8
	add	x0, x0, :lo12:.L.str.8
	cset	w5, eq
	mov	x1, x19
	mov	x2, x20
	mov	x3, x21
	mov	x4, x22
	bl	printf
	sub	x0, x29, #72
	mov	w1, #44                         // =0x2c
	mov	w2, #20                         // =0x14
	bl	memchr
	sub	w3, w0, w24
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	mov	w1, #4                          // =0x4
	mov	w2, #4                          // =0x4
	bl	printf
	adrp	x1, .L.str.15
	add	x1, x1, :lo12:.L.str.15
	sub	x0, x29, #72
	bl	strtok
	cbz	x0, .LBB0_3
// %bb.1:
	mov	x1, x0
	adrp	x19, .L.str.16
	add	x19, x19, :lo12:.L.str.16
	adrp	x20, .L.str.15
	add	x20, x20, :lo12:.L.str.15
.LBB0_2:                                // =>This Inner Loop Header: Depth=1
	mov	x0, x19
	bl	printf
	mov	x0, xzr
	mov	x1, x20
	bl	strtok
	mov	x1, x0
	cbnz	x0, .LBB0_2
.LBB0_3:
	mov	w0, #10                         // =0xa
	bl	putchar
	adrp	x8, .L.str.18
	add	x8, x8, :lo12:.L.str.18
	orr	x20, x23, #0x1
	ldr	q0, [x8]
	mov	w19, #77                        // =0x4d
	mov	w21, #95                        // =0x5f
	sturb	wzr, [x29, #-128]
	stur	q0, [x29, #-144]
	b	.LBB0_6
.LBB0_4:                                //   in Loop: Header=BB0_6 Depth=1
	bl	toupper
.LBB0_5:                                //   in Loop: Header=BB0_6 Depth=1
	ldrb	w19, [x20]
	sturb	w0, [x20, #-1]
	add	x20, x20, #1
	cbz	w19, .LBB0_12
.LBB0_6:                                // =>This Inner Loop Header: Depth=1
	mov	w0, w19
	bl	isalpha
	cbz	w0, .LBB0_9
// %bb.7:                               //   in Loop: Header=BB0_6 Depth=1
	mov	w0, w19
	tbnz	w19, #5, .LBB0_4
// %bb.8:                               //   in Loop: Header=BB0_6 Depth=1
	bl	tolower
	b	.LBB0_5
.LBB0_9:                                //   in Loop: Header=BB0_6 Depth=1
	sub	w8, w19, #48
	cmp	w8, #10
	b.hs	.LBB0_11
// %bb.10:                              //   in Loop: Header=BB0_6 Depth=1
	mov	w0, #35                         // =0x23
	b	.LBB0_5
.LBB0_11:                               //   in Loop: Header=BB0_6 Depth=1
	mov	w0, w19
	bl	ispunct
	cmp	w0, #0
	csel	w0, w19, w21, eq
	b	.LBB0_5
.LBB0_12:
	sub	x0, x29, #144
	bl	puts
	adrp	x0, .L.str.20
	add	x0, x0, :lo12:.L.str.20
	sub	x1, x29, #152
	mov	w2, wzr
	bl	strtol
	mov	x19, x0
	adrp	x0, .L.str.23
	add	x0, x0, :lo12:.L.str.23
	mov	x1, xzr
	mov	w2, #10                         // =0xa
	bl	strtoll
	mov	w3, #10240                      // =0x2800
	mov	x4, x0
	adrp	x0, .L.str.19
	add	x0, x0, :lo12:.L.str.19
	mov	x1, x19
	mov	w2, #511                        // =0x1ff
	movk	w3, #61035, lsl #16
	mov	w5, #1295                       // =0x50f
	bl	printf
	ldur	x19, [x29, #-152]
	adrp	x0, .L.str.26
	add	x0, x0, :lo12:.L.str.26
	bl	atoi
	mov	w2, w0
	adrp	x0, .L.str.25
	add	x0, x0, :lo12:.L.str.25
	mov	x1, x19
	bl	printf
	mov	w0, #7                          // =0x7
	bl	srand
	mov	w20, #19923                     // =0x4dd3
	mov	x19, xzr
	mov	w21, #500                       // =0x1f4
	movk	w20, #4194, lsl #16
	add	x22, sp, #264
.LBB0_13:                               // =>This Inner Loop Header: Depth=1
	bl	rand
	smull	x8, w0, w20
	lsr	x9, x8, #63
	asr	x8, x8, #37
	add	w8, w8, w9
	msub	w8, w8, w21, w0
	str	w8, [x22, x19]
	add	x19, x19, #4
	cmp	x19, #240
	b.ne	.LBB0_13
// %bb.14:
	adrp	x3, by_value
	add	x3, x3, :lo12:by_value
	add	x0, sp, #264
	mov	w1, #60                         // =0x3c
	mov	w2, #4                          // =0x4
	add	x20, sp, #264
	bl	qsort
	mov	w22, #52429                     // =0xcccd
	mov	w23, #52428                     // =0xcccc
	mov	x21, xzr
	movk	w22, #52428, lsl #16
	movk	w23, #3276, lsl #16
	mov	w24, #32                        // =0x20
	mov	w25, #10                        // =0xa
	adrp	x19, .L.str.27
	add	x19, x19, :lo12:.L.str.27
.LBB0_15:                               // =>This Inner Loop Header: Depth=1
	and	w8, w21, #0xff
	ldr	w1, [x20, x21, lsl #2]
	mov	x0, x19
	sub	w8, w8, #19
	mul	w8, w8, w22
	ror	w8, w8, #2
	cmp	w8, w23
	csel	w2, w25, w24, lo
	bl	printf
	add	x21, x21, #1
	cmp	x21, #60
	b.ne	.LBB0_15
// %bb.16:
	ldr	w8, [sp, #396]
	adrp	x4, by_value
	add	x4, x4, :lo12:by_value
	add	x0, sp, #260
	add	x1, sp, #264
	mov	w2, #60                         // =0x3c
	mov	w3, #4                          // =0x4
	str	w8, [sp, #260]
	bl	bsearch
	cbnz	x0, .LBB0_18
// %bb.17:
	mov	w1, wzr
	b	.LBB0_19
.LBB0_18:
	ldrsw	x8, [x0]
	mov	w9, #26215                      // =0x6667
	ldrsw	x10, [sp, #260]
	movk	w9, #26214, lsl #16
	smull	x8, w8, w9
	smull	x9, w10, w9
	lsr	x10, x8, #63
	asr	x8, x8, #34
	lsr	x11, x9, #63
	asr	x9, x9, #34
	add	w8, w8, w10
	add	w9, w9, w11
	cmp	w8, w9
	cset	w1, eq
.LBB0_19:
	adrp	x0, .L.str.28
	add	x0, x0, :lo12:.L.str.28
	bl	printf
	movi	v0.2d, #0000000000000000
	mov	w20, wzr
	mov	w19, wzr
	mov	w25, #200                       // =0xc8
	mov	w26, #5000                      // =0x1388
	add	x27, sp, #128
	mov	x28, sp
	stp	q0, q0, [sp]
	stp	q0, q0, [sp, #32]
	stp	q0, q0, [sp, #64]
	stp	q0, q0, [sp, #96]
	stp	q0, q0, [sp, #128]
	stp	q0, q0, [sp, #160]
	stp	q0, q0, [sp, #192]
	stp	q0, q0, [sp, #224]
	b	.LBB0_22
.LBB0_20:                               //   in Loop: Header=BB0_22 Depth=1
	mov	w1, w20
	mov	x2, x21
	bl	memset
	str	x21, [x28, x23, lsl #3]
.LBB0_21:                               //   in Loop: Header=BB0_22 Depth=1
	add	w20, w20, #1
	add	w19, w24, w19
	cmp	w20, #600
	b.eq	.LBB0_37
.LBB0_22:                               // =>This Loop Header: Depth=1
                                        //     Child Loop BB0_29 Depth 2
                                        //     Child Loop BB0_34 Depth 2
	bl	rand
	negs	w8, w0
	and	w9, w0, #0xf
	and	w8, w8, #0xf
	csneg	w23, w9, w8, mi
	bl	rand
	mov	w9, #52429                      // =0xcccd
	and	w8, w20, #0xffff
	mov	w10, #39322                     // =0x999a
	movk	w9, #52428, lsl #16
	movk	w10, #6553, lsl #16
	ldr	x22, [x27, w23, sxtw #3]
	mul	w9, w8, w9
	sxtw	x23, w23
	ror	w9, w9, #1
	cmp	w9, w10
	csel	w9, w26, w25, lo
	sdiv	w10, w0, w9
	msub	w9, w10, w9, w0
	add	w9, w9, #1
	sxtw	x21, w9
	cbz	x22, .LBB0_25
// %bb.23:                              //   in Loop: Header=BB0_22 Depth=1
	bl	rand
	tbnz	w0, #0, .LBB0_27
// %bb.24:                              //   in Loop: Header=BB0_22 Depth=1
	mov	x0, x22
	mov	x1, x21
	bl	realloc
	lsl	x9, x23, #3
	ldr	x8, [x28, x9]
	str	x0, [x27, x9]
	cmp	x8, x21
	csel	x8, x8, x21, lo
	b	.LBB0_32
.LBB0_25:                               //   in Loop: Header=BB0_22 Depth=1
	mov	w9, #43691                      // =0xaaab
	mov	x0, x21
	movk	w9, #43690, lsl #16
	mul	w8, w8, w9
	mov	w9, #21846                      // =0x5556
	movk	w9, #21845, lsl #16
	cmp	w8, w9
	b.lo	.LBB0_30
// %bb.26:                              //   in Loop: Header=BB0_22 Depth=1
	bl	malloc
	mov	x8, xzr
	b	.LBB0_31
.LBB0_27:                               //   in Loop: Header=BB0_22 Depth=1
	ldr	x8, [x28, x23, lsl #3]
	cbz	x8, .LBB0_35
// %bb.28:                              //   in Loop: Header=BB0_22 Depth=1
	mov	w24, wzr
	mov	x9, x22
.LBB0_29:                               //   Parent Loop BB0_22 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	ldrb	w10, [x9], #1
	sub	x8, x8, #1
	sub	w10, w10, w24
	add	w24, w10, w24, lsl #5
	cbnz	x8, .LBB0_29
	b	.LBB0_36
.LBB0_30:                               //   in Loop: Header=BB0_22 Depth=1
	mov	w1, #1                          // =0x1
	bl	calloc
	mov	x8, x21
.LBB0_31:                               //   in Loop: Header=BB0_22 Depth=1
	lsl	x9, x23, #3
	str	x0, [x27, x9]
.LBB0_32:                               //   in Loop: Header=BB0_22 Depth=1
	mov	w24, wzr
	str	x8, [x28, x9]
	cbz	x8, .LBB0_20
// %bb.33:                              //   in Loop: Header=BB0_22 Depth=1
	mov	x9, x0
.LBB0_34:                               //   Parent Loop BB0_22 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	ldrb	w10, [x9], #1
	sub	x8, x8, #1
	sub	w10, w10, w24
	add	w24, w10, w24, lsl #5
	cbnz	x8, .LBB0_34
	b	.LBB0_20
.LBB0_35:                               //   in Loop: Header=BB0_22 Depth=1
	mov	w24, wzr
.LBB0_36:                               //   in Loop: Header=BB0_22 Depth=1
	mov	x0, x22
	bl	free
	str	xzr, [x27, x23, lsl #3]
	b	.LBB0_21
.LBB0_37:
	adrp	x0, .L.str.29
	add	x0, x0, :lo12:.L.str.29
	mov	w1, w19
	bl	printf
	adrp	x0, .L.str.30
	add	x0, x0, :lo12:.L.str.30
	bl	strdup
	mov	x2, x0
	adrp	x0, .L.str.31
	add	x0, x0, :lo12:.L.str.31
	mov	w1, wzr
	bl	printf
	adrp	x0, bye
	add	x0, x0, :lo12:bye
	bl	atexit
	adrp	x0, first
	add	x0, x0, :lo12:first
	bl	atexit
	mov	w0, #3                          // =0x3
	bl	exit
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function by_value
	.type	by_value,@function
by_value:                               // @by_value
	.cfi_startproc
// %bb.0:
	mov	w8, #26215                      // =0x6667
	ldrsw	x9, [x0]
	ldrsw	x10, [x1]
	mov	x11, #-26215                    // =0xffffffffffff9999
	movk	w8, #26214, lsl #16
	movk	x11, #39321, lsl #16
	smull	x8, w9, w8
	smull	x9, w10, w11
	lsr	x10, x8, #63
	asr	x8, x8, #34
	lsr	x11, x9, #63
	asr	x9, x9, #34
	add	w8, w8, w10
	add	w9, w9, w11
	add	w0, w9, w8
	ret
.Lfunc_end1:
	.size	by_value, .Lfunc_end1-by_value
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function bye
	.type	bye,@function
bye:                                    // @bye
	.cfi_startproc
// %bb.0:
	adrp	x0, .L.str.32
	add	x0, x0, :lo12:.L.str.32
	b	puts
.Lfunc_end2:
	.size	bye, .Lfunc_end2-bye
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function first
	.type	first,@function
first:                                  // @first
	.cfi_startproc
// %bb.0:
	adrp	x0, .L.str.33
	add	x0, x0, :lo12:.L.str.33
	b	puts
.Lfunc_end3:
	.size	first, .Lfunc_end3-first
	.cfi_endproc
                                        // -- End function
	.type	.L.str.1,@object                // @.str.1
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.1:
	.asciz	"World"
	.size	.L.str.1, 6

	.type	.L.str.2,@object                // @.str.2
.L.str.2:
	.asciz	"!!!"
	.size	.L.str.2, 4

	.type	.L.str.4,@object                // @.str.4
.L.str.4:
	.asciz	"%s %d %s %d\n"
	.size	.L.str.4, 13

	.type	.L.str.5,@object                // @.str.5
.L.str.5:
	.asciz	"%d %d %d %d %d\n"
	.size	.L.str.5, 16

	.type	.L.str.6,@object                // @.str.6
.L.str.6:
	.asciz	"HeLLo"
	.size	.L.str.6, 6

	.type	.L.str.7,@object                // @.str.7
.L.str.7:
	.asciz	"hEllO"
	.size	.L.str.7, 6

	.type	.L.str.8,@object                // @.str.8
.L.str.8:
	.asciz	"%s|%s|%s|%s|%d\n"
	.size	.L.str.8, 16

	.type	.L.str.9,@object                // @.str.9
.L.str.9:
	.asciz	"Wor"
	.size	.L.str.9, 4

	.type	.L.str.10,@object               // @.str.10
.L.str.10:
	.asciz	"xyzW"
	.size	.L.str.10, 5

	.type	.L.str.11,@object               // @.str.11
.L.str.11:
	.asciz	"%d %d %d\n"
	.size	.L.str.11, 10

	.type	.L.str.15,@object               // @.str.15
.L.str.15:
	.asciz	" ,!"
	.size	.L.str.15, 4

	.type	.L.str.16,@object               // @.str.16
.L.str.16:
	.asciz	"[%s]"
	.size	.L.str.16, 5

	.type	.L.str.18,@object               // @.str.18
.L.str.18:
	.asciz	"MiXed 123, case."
	.size	.L.str.18, 17

	.type	.L.str.19,@object               // @.str.19
.L.str.19:
	.asciz	"%ld %ld %lu %lld %llu\n"
	.size	.L.str.19, 23

	.type	.L.str.20,@object               // @.str.20
.L.str.20:
	.asciz	" -0x1fz"
	.size	.L.str.20, 8

	.type	.L.str.23,@object               // @.str.23
.L.str.23:
	.asciz	"-9223372036854775809"
	.size	.L.str.23, 21

	.type	.L.str.25,@object               // @.str.25
.L.str.25:
	.asciz	"%s %d\n"
	.size	.L.str.25, 7

	.type	.L.str.26,@object               // @.str.26
.L.str.26:
	.asciz	"42 is it"
	.size	.L.str.26, 9

	.type	.L.str.27,@object               // @.str.27
.L.str.27:
	.asciz	"%d%c"
	.size	.L.str.27, 5

	.type	.L.str.28,@object               // @.str.28
.L.str.28:
	.asciz	"%d\n"
	.size	.L.str.28, 4

	.type	.L.str.29,@object               // @.str.29
.L.str.29:
	.asciz	"%u\n"
	.size	.L.str.29, 4

	.type	.L.str.30,@object               // @.str.30
.L.str.30:
	.asciz	"copied"
	.size	.L.str.30, 7

	.type	.L.str.31,@object               // @.str.31
.L.str.31:
	.asciz	"%d %s\n"
	.size	.L.str.31, 7

	.type	.L.str.32,@object               // @.str.32
.L.str.32:
	.asciz	"bye"
	.size	.L.str.32, 4

	.type	.L.str.33,@object               // @.str.33
.L.str.33:
	.asciz	"first"
	.size	.L.str.33, 6

	.type	.Lstr,@object                   // @str
	.section	.rodata,"a",@progbits
.Lstr:
	.asciz	"abc\000\000\000\000\000\000\000"
	.size	.Lstr, 11

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym by_value
	.addrsig_sym bye
	.addrsig_sym first
