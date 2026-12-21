# exit: 4
	.text
	.file	"words.c"
	.globl	main                            // -- Begin function main
	.p2align	2
	.type	main,@function
main:                                   // @main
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
	mov	w23, #20077                     // =0x4e6d
	adrp	x0, .L.str.1
	add	x0, x0, :lo12:.L.str.1
	adrp	x1, .L.str.2
	add	x1, x1, :lo12:.L.str.2
	movk	w23, #16838, lsl #16
	bl	strcasestr
	mov	x19, x0
	adrp	x0, .L.str.3
	add	x0, x0, :lo12:.L.str.3
	adrp	x1, .L.str.4
	add	x1, x1, :lo12:.L.str.4
	bl	strcasestr
	cmp	x0, #0
	adrp	x0, .L.str.5
	add	x0, x0, :lo12:.L.str.5
	adrp	x1, .L.str.6
	add	x1, x1, :lo12:.L.str.6
	cset	w20, eq
	bl	strcasestr
	mov	x3, x0
	adrp	x0, .L.str
	add	x0, x0, :lo12:.L.str
	mov	x1, x19
	mov	w2, w20
	bl	printf
	sub	x8, x29, #88
	mov	w19, wzr
	mov	w20, wzr
	orr	x21, x8, #0x1
	orr	x9, x8, #0x2
	orr	x8, x8, #0x3
	adrp	x24, seed
	mov	w26, #12345                     // =0x3039
	sub	x25, x29, #48
	mov	w22, #99                        // =0x63
	mov	w27, #26215                     // =0x6667
	adrp	x28, .L.str.7
	add	x28, x28, :lo12:.L.str.7
	stp	x8, x9, [sp, #88]               // 16-byte Folded Spill
	b	.LBB0_3
.LBB0_1:                                //   in Loop: Header=BB0_3 Depth=1
	str	w8, [x24, :lo12:seed]
.LBB0_2:                                //   in Loop: Header=BB0_3 Depth=1
	sub	x0, x29, #48
	sub	x1, x29, #88
	strb	wzr, [x9]
	bl	strcasestr
	sub	w8, w0, w25
	cmp	x0, #0
	add	w20, w20, #1
	csel	w8, w22, w8, eq
	cmp	w20, #400
	sub	w8, w8, w19
	add	w19, w8, w19, lsl #5
	b.eq	.LBB0_12
.LBB0_3:                                // =>This Loop Header: Depth=1
                                        //     Child Loop BB0_5 Depth 2
	ldr	w8, [x24, :lo12:seed]
	mov	w10, #15124                     // =0x3b14
	mov	w11, #13                        // =0xd
	movk	w10, #5041, lsl #16
	madd	w8, w8, w23, w26
	ubfx	w9, w8, #16, #15
	umull	x10, w9, w10
	lsr	x10, x10, #32
	msub	w9, w10, w11, w9
	cbz	w9, .LBB0_6
// %bb.4:                               //   in Loop: Header=BB0_3 Depth=1
	neg	w10, w9
	sub	x9, x29, #48
.LBB0_5:                                //   Parent Loop BB0_3 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	madd	w8, w8, w23, w26
	adds	w10, w10, #1
	ubfx	w11, w8, #16, #15
	mul	w12, w11, w27
	lsr	w12, w12, #17
	add	w12, w12, w12, lsl #2
	sub	w11, w11, w12
	and	x11, x11, #0xffff
	ldrb	w11, [x28, x11]
	strb	w11, [x9], #1
	b.lo	.LBB0_5
	b	.LBB0_7
.LBB0_6:                                //   in Loop: Header=BB0_3 Depth=1
	sub	x9, x29, #48
.LBB0_7:                                //   in Loop: Header=BB0_3 Depth=1
	madd	w8, w8, w23, w26
	strb	wzr, [x9]
	ubfx	w10, w8, #16, #2
	str	w8, [x24, :lo12:seed]
	cbz	w10, .LBB0_11
// %bb.8:                               //   in Loop: Header=BB0_3 Depth=1
	madd	w8, w8, w23, w26
	cmp	w10, #1
	ubfx	w9, w8, #16, #15
	mul	w11, w9, w27
	lsr	w11, w11, #17
	add	w11, w11, w11, lsl #2
	sub	w9, w9, w11
	and	x9, x9, #0xffff
	ldrb	w9, [x28, x9]
	sturb	w9, [x29, #-88]
	mov	x9, x21
	b.eq	.LBB0_1
// %bb.9:                               //   in Loop: Header=BB0_3 Depth=1
	madd	w8, w8, w23, w26
	cmp	w10, #2
	ubfx	w9, w8, #16, #15
	mul	w11, w9, w27
	lsr	w11, w11, #17
	add	w11, w11, w11, lsl #2
	sub	w9, w9, w11
	and	x9, x9, #0xffff
	ldrb	w9, [x28, x9]
	sturb	w9, [x29, #-87]
	ldr	x9, [sp, #96]                   // 8-byte Folded Reload
	b.eq	.LBB0_1
// %bb.10:                              //   in Loop: Header=BB0_3 Depth=1
	madd	w8, w8, w23, w26
	ubfx	w9, w8, #16, #15
	mul	w10, w9, w27
	lsr	w10, w10, #17
	add	w10, w10, w10, lsl #2
	sub	w9, w9, w10
	and	x9, x9, #0xffff
	ldrb	w9, [x28, x9]
	sturb	w9, [x29, #-86]
	ldr	x9, [sp, #88]                   // 8-byte Folded Reload
	b	.LBB0_1
.LBB0_11:                               //   in Loop: Header=BB0_3 Depth=1
	sub	x9, x29, #88
	b	.LBB0_2
.LBB0_12:
	adrp	x0, .L.str.8
	add	x0, x0, :lo12:.L.str.8
	mov	w1, w19
	bl	printf
	sub	x8, x29, #48
	mov	w25, #1500                      // =0x5dc
	mov	w22, #12345                     // =0x3039
	orr	x9, x8, #0x3
	orr	x20, x8, #0x1
	orr	x11, x8, #0x2
	str	x9, [sp, #80]                   // 8-byte Folded Spill
	add	x9, x8, #4
	add	x10, x8, #6
	str	x9, [sp, #64]                   // 8-byte Folded Spill
	add	x9, x8, #5
	add	x8, x8, #7
	str	x9, [sp, #48]                   // 8-byte Folded Spill
	sub	x9, x29, #88
	mov	w26, #10923                     // =0x2aab
	str	x8, [sp, #16]                   // 8-byte Folded Spill
	orr	x8, x9, #0x2
	orr	x28, x9, #0x1
	stp	x8, x11, [sp, #88]              // 16-byte Folded Spill
	orr	x8, x9, #0x3
	mov	w21, #6                         // =0x6
	str	x8, [sp, #72]                   // 8-byte Folded Spill
	add	x8, x9, #4
	adrp	x27, .L.str.9
	add	x27, x27, :lo12:.L.str.9
	str	x8, [sp, #56]                   // 8-byte Folded Spill
	add	x8, x9, #5
	stp	x10, x8, [sp, #32]              // 16-byte Folded Spill
	add	x8, x9, #6
	str	x8, [sp, #24]                   // 8-byte Folded Spill
	add	x8, x9, #7
	str	x8, [sp, #8]                    // 8-byte Folded Spill
	b	.LBB0_15
.LBB0_13:                               //   in Loop: Header=BB0_15 Depth=1
	str	w8, [x24, :lo12:seed]
.LBB0_14:                               //   in Loop: Header=BB0_15 Depth=1
	sub	x0, x29, #48
	sub	x1, x29, #88
	strb	wzr, [x10]
	bl	strverscmp
	cmp	w0, #0
	cset	w8, ne
	subs	w25, w25, #1
	orr	w8, w8, w0, asr #31
	sub	w8, w8, w19
	add	w8, w8, w19, lsl #5
	add	w19, w8, #1
	b.eq	.LBB0_33
.LBB0_15:                               // =>This Inner Loop Header: Depth=1
	ldr	w8, [x24, :lo12:seed]
	madd	w8, w8, w23, w22
	ubfx	w9, w8, #16, #3
	cbz	w9, .LBB0_23
// %bb.16:                              //   in Loop: Header=BB0_15 Depth=1
	madd	w8, w8, w23, w22
	cmp	w9, #1
	ubfx	w10, w8, #16, #15
	mul	w11, w10, w26
	lsr	w11, w11, #16
	msub	w10, w11, w21, w10
	and	x10, x10, #0xffff
	ldrb	w10, [x27, x10]
	sturb	w10, [x29, #-48]
	mov	x10, x20
	b.eq	.LBB0_24
// %bb.17:                              //   in Loop: Header=BB0_15 Depth=1
	madd	w8, w8, w23, w22
	cmp	w9, #2
	ubfx	w10, w8, #16, #15
	mul	w11, w10, w26
	lsr	w11, w11, #16
	msub	w10, w11, w21, w10
	and	x10, x10, #0xffff
	ldrb	w10, [x27, x10]
	sturb	w10, [x29, #-47]
	ldr	x10, [sp, #96]                  // 8-byte Folded Reload
	b.eq	.LBB0_24
// %bb.18:                              //   in Loop: Header=BB0_15 Depth=1
	madd	w8, w8, w23, w22
	cmp	w9, #3
	ubfx	w10, w8, #16, #15
	mul	w11, w10, w26
	lsr	w11, w11, #16
	msub	w10, w11, w21, w10
	and	x10, x10, #0xffff
	ldrb	w10, [x27, x10]
	sturb	w10, [x29, #-46]
	ldr	x10, [sp, #80]                  // 8-byte Folded Reload
	b.eq	.LBB0_24
// %bb.19:                              //   in Loop: Header=BB0_15 Depth=1
	madd	w8, w8, w23, w22
	cmp	w9, #4
	ubfx	w10, w8, #16, #15
	mul	w11, w10, w26
	lsr	w11, w11, #16
	msub	w10, w11, w21, w10
	and	x10, x10, #0xffff
	ldrb	w10, [x27, x10]
	sturb	w10, [x29, #-45]
	ldr	x10, [sp, #64]                  // 8-byte Folded Reload
	b.eq	.LBB0_24
// %bb.20:                              //   in Loop: Header=BB0_15 Depth=1
	madd	w8, w8, w23, w22
	cmp	w9, #5
	ubfx	w10, w8, #16, #15
	mul	w11, w10, w26
	lsr	w11, w11, #16
	msub	w10, w11, w21, w10
	and	x10, x10, #0xffff
	ldrb	w10, [x27, x10]
	sturb	w10, [x29, #-44]
	ldr	x10, [sp, #48]                  // 8-byte Folded Reload
	b.eq	.LBB0_24
// %bb.21:                              //   in Loop: Header=BB0_15 Depth=1
	madd	w8, w8, w23, w22
	cmp	w9, #6
	ubfx	w10, w8, #16, #15
	mul	w11, w10, w26
	lsr	w11, w11, #16
	msub	w10, w11, w21, w10
	and	x10, x10, #0xffff
	ldrb	w10, [x27, x10]
	sturb	w10, [x29, #-43]
	ldr	x10, [sp, #32]                  // 8-byte Folded Reload
	b.eq	.LBB0_24
// %bb.22:                              //   in Loop: Header=BB0_15 Depth=1
	madd	w8, w8, w23, w22
	ubfx	w9, w8, #16, #15
	mul	w10, w9, w26
	lsr	w10, w10, #16
	msub	w9, w10, w21, w9
	ldr	x10, [sp, #16]                  // 8-byte Folded Reload
	and	x9, x9, #0xffff
	ldrb	w9, [x27, x9]
	sturb	w9, [x29, #-42]
	b	.LBB0_24
.LBB0_23:                               //   in Loop: Header=BB0_15 Depth=1
	sub	x10, x29, #48
.LBB0_24:                               //   in Loop: Header=BB0_15 Depth=1
	madd	w8, w8, w23, w22
	strb	wzr, [x10]
	ubfx	w9, w8, #16, #3
	str	w8, [x24, :lo12:seed]
	cbz	w9, .LBB0_32
// %bb.25:                              //   in Loop: Header=BB0_15 Depth=1
	madd	w8, w8, w23, w22
	cmp	w9, #1
	ubfx	w10, w8, #16, #15
	mul	w11, w10, w26
	lsr	w11, w11, #16
	msub	w10, w11, w21, w10
	and	x10, x10, #0xffff
	ldrb	w10, [x27, x10]
	sturb	w10, [x29, #-88]
	mov	x10, x28
	b.eq	.LBB0_13
// %bb.26:                              //   in Loop: Header=BB0_15 Depth=1
	madd	w8, w8, w23, w22
	cmp	w9, #2
	ubfx	w10, w8, #16, #15
	mul	w11, w10, w26
	lsr	w11, w11, #16
	msub	w10, w11, w21, w10
	and	x10, x10, #0xffff
	ldrb	w10, [x27, x10]
	sturb	w10, [x29, #-87]
	ldr	x10, [sp, #88]                  // 8-byte Folded Reload
	b.eq	.LBB0_13
// %bb.27:                              //   in Loop: Header=BB0_15 Depth=1
	madd	w8, w8, w23, w22
	cmp	w9, #3
	ubfx	w10, w8, #16, #15
	mul	w11, w10, w26
	lsr	w11, w11, #16
	msub	w10, w11, w21, w10
	and	x10, x10, #0xffff
	ldrb	w10, [x27, x10]
	sturb	w10, [x29, #-86]
	ldr	x10, [sp, #72]                  // 8-byte Folded Reload
	b.eq	.LBB0_13
// %bb.28:                              //   in Loop: Header=BB0_15 Depth=1
	madd	w8, w8, w23, w22
	cmp	w9, #4
	ubfx	w10, w8, #16, #15
	mul	w11, w10, w26
	lsr	w11, w11, #16
	msub	w10, w11, w21, w10
	and	x10, x10, #0xffff
	ldrb	w10, [x27, x10]
	sturb	w10, [x29, #-85]
	ldr	x10, [sp, #56]                  // 8-byte Folded Reload
	b.eq	.LBB0_13
// %bb.29:                              //   in Loop: Header=BB0_15 Depth=1
	madd	w8, w8, w23, w22
	cmp	w9, #5
	ubfx	w10, w8, #16, #15
	mul	w11, w10, w26
	lsr	w11, w11, #16
	msub	w10, w11, w21, w10
	and	x10, x10, #0xffff
	ldrb	w10, [x27, x10]
	sturb	w10, [x29, #-84]
	ldr	x10, [sp, #40]                  // 8-byte Folded Reload
	b.eq	.LBB0_13
// %bb.30:                              //   in Loop: Header=BB0_15 Depth=1
	madd	w8, w8, w23, w22
	cmp	w9, #6
	ubfx	w10, w8, #16, #15
	mul	w11, w10, w26
	lsr	w11, w11, #16
	msub	w10, w11, w21, w10
	and	x10, x10, #0xffff
	ldrb	w10, [x27, x10]
	sturb	w10, [x29, #-83]
	ldr	x10, [sp, #24]                  // 8-byte Folded Reload
	b.eq	.LBB0_13
// %bb.31:                              //   in Loop: Header=BB0_15 Depth=1
	madd	w8, w8, w23, w22
	ubfx	w9, w8, #16, #15
	mul	w10, w9, w26
	lsr	w10, w10, #16
	msub	w9, w10, w21, w9
	ldr	x10, [sp, #8]                   // 8-byte Folded Reload
	and	x9, x9, #0xffff
	ldrb	w9, [x27, x9]
	sturb	w9, [x29, #-82]
	b	.LBB0_13
.LBB0_32:                               //   in Loop: Header=BB0_15 Depth=1
	sub	x10, x29, #88
	b	.LBB0_14
.LBB0_33:
	adrp	x0, .L.str.8
	add	x0, x0, :lo12:.L.str.8
	mov	w1, w19
	bl	printf
	sub	x8, x29, #48
	mov	w25, #4000                      // =0xfa0
	mov	w22, #12345                     // =0x3039
	add	x9, x8, #4
	orr	x20, x8, #0x1
	orr	x10, x8, #0x2
	str	x9, [sp, #64]                   // 8-byte Folded Spill
	add	x9, x8, #5
	orr	x11, x8, #0x3
	str	x9, [sp, #48]                   // 8-byte Folded Spill
	add	x9, x8, #6
	add	x8, x8, #7
	str	x9, [sp, #32]                   // 8-byte Folded Spill
	sub	x9, x29, #88
	mov	w26, #10                        // =0xa
	str	x8, [sp, #16]                   // 8-byte Folded Spill
	orr	x8, x9, #0x2
	orr	x28, x9, #0x1
	stp	x8, x10, [sp, #88]              // 16-byte Folded Spill
	orr	x8, x9, #0x3
	mov	w27, #18725                     // =0x4925
	stp	x8, x11, [sp, #72]              // 16-byte Folded Spill
	add	x8, x9, #4
	adrp	x21, .L.str.12
	add	x21, x21, :lo12:.L.str.12
	str	x8, [sp, #56]                   // 8-byte Folded Spill
	add	x8, x9, #5
	str	x8, [sp, #40]                   // 8-byte Folded Spill
	add	x8, x9, #6
	str	x8, [sp, #24]                   // 8-byte Folded Spill
	add	x8, x9, #7
	str	x8, [sp, #8]                    // 8-byte Folded Spill
	b	.LBB0_36
.LBB0_34:                               //   in Loop: Header=BB0_36 Depth=1
	str	w8, [x24, :lo12:seed]
.LBB0_35:                               //   in Loop: Header=BB0_36 Depth=1
	sub	x0, x29, #48
	sub	x1, x29, #88
	strb	wzr, [x10]
	bl	fnmatch
	sub	w8, w0, w19
	subs	w25, w25, #1
	add	w19, w8, w19, lsl #5
	b.eq	.LBB0_54
.LBB0_36:                               // =>This Inner Loop Header: Depth=1
	ldr	w8, [x24, :lo12:seed]
	mov	w10, #39322                     // =0x999a
	adrp	x11, .L.str.10
	add	x11, x11, :lo12:.L.str.10
	movk	w10, #6553, lsl #16
	madd	w9, w8, w23, w22
	ubfx	w8, w9, #16, #15
	madd	w9, w9, w23, w22
	umull	x10, w8, w10
	ubfx	w12, w9, #16, #3
	lsr	x10, x10, #32
	msub	w8, w10, w26, w8
	and	w10, w8, #0xe
	cmp	w10, #8
	adrp	x10, .L.str.11
	add	x10, x10, :lo12:.L.str.11
	csel	x10, x11, x10, eq
	cinc	w11, w26, ne
	cbz	w12, .LBB0_44
// %bb.37:                              //   in Loop: Header=BB0_36 Depth=1
	madd	w9, w9, w23, w22
	cmp	w12, #1
	ubfx	w13, w9, #16, #15
	udiv	w14, w13, w11
	msub	w13, w14, w11, w13
	ldrb	w13, [x10, w13, uxtw]
	sturb	w13, [x29, #-48]
	mov	x13, x20
	b.eq	.LBB0_45
// %bb.38:                              //   in Loop: Header=BB0_36 Depth=1
	madd	w9, w9, w23, w22
	cmp	w12, #2
	ubfx	w13, w9, #16, #15
	udiv	w14, w13, w11
	msub	w13, w14, w11, w13
	ldrb	w13, [x10, w13, uxtw]
	sturb	w13, [x29, #-47]
	ldr	x13, [sp, #96]                  // 8-byte Folded Reload
	b.eq	.LBB0_45
// %bb.39:                              //   in Loop: Header=BB0_36 Depth=1
	madd	w9, w9, w23, w22
	cmp	w12, #3
	ubfx	w13, w9, #16, #15
	udiv	w14, w13, w11
	msub	w13, w14, w11, w13
	ldrb	w13, [x10, w13, uxtw]
	sturb	w13, [x29, #-46]
	ldr	x13, [sp, #80]                  // 8-byte Folded Reload
	b.eq	.LBB0_45
// %bb.40:                              //   in Loop: Header=BB0_36 Depth=1
	madd	w9, w9, w23, w22
	cmp	w12, #4
	ubfx	w13, w9, #16, #15
	udiv	w14, w13, w11
	msub	w13, w14, w11, w13
	ldrb	w13, [x10, w13, uxtw]
	sturb	w13, [x29, #-45]
	ldr	x13, [sp, #64]                  // 8-byte Folded Reload
	b.eq	.LBB0_45
// %bb.41:                              //   in Loop: Header=BB0_36 Depth=1
	madd	w9, w9, w23, w22
	cmp	w12, #5
	ubfx	w13, w9, #16, #15
	udiv	w14, w13, w11
	msub	w13, w14, w11, w13
	ldrb	w13, [x10, w13, uxtw]
	sturb	w13, [x29, #-44]
	ldr	x13, [sp, #48]                  // 8-byte Folded Reload
	b.eq	.LBB0_45
// %bb.42:                              //   in Loop: Header=BB0_36 Depth=1
	madd	w9, w9, w23, w22
	cmp	w12, #6
	ubfx	w13, w9, #16, #15
	udiv	w14, w13, w11
	msub	w13, w14, w11, w13
	ldrb	w13, [x10, w13, uxtw]
	sturb	w13, [x29, #-43]
	ldr	x13, [sp, #32]                  // 8-byte Folded Reload
	b.eq	.LBB0_45
// %bb.43:                              //   in Loop: Header=BB0_36 Depth=1
	madd	w9, w9, w23, w22
	ubfx	w12, w9, #16, #15
	udiv	w13, w12, w11
	msub	w11, w13, w11, w12
	ldr	x13, [sp, #16]                  // 8-byte Folded Reload
	ldrb	w10, [x10, w11, uxtw]
	sturb	w10, [x29, #-42]
	b	.LBB0_45
.LBB0_44:                               //   in Loop: Header=BB0_36 Depth=1
	sub	x13, x29, #48
.LBB0_45:                               //   in Loop: Header=BB0_36 Depth=1
	madd	w10, w9, w23, w22
	adrp	x11, main.ways
	add	x11, x11, :lo12:main.ways
	ldr	w2, [x11, w8, uxtw #2]
	strb	wzr, [x13]
	ubfx	w9, w10, #16, #3
	str	w10, [x24, :lo12:seed]
	cbz	w9, .LBB0_53
// %bb.46:                              //   in Loop: Header=BB0_36 Depth=1
	madd	w8, w10, w23, w22
	cmp	w9, #1
	ubfx	w10, w8, #16, #15
	mul	w11, w10, w27
	lsr	w11, w11, #17
	sub	w11, w11, w11, lsl #3
	add	w10, w10, w11
	and	x10, x10, #0xffff
	ldrb	w10, [x21, x10]
	sturb	w10, [x29, #-88]
	mov	x10, x28
	b.eq	.LBB0_34
// %bb.47:                              //   in Loop: Header=BB0_36 Depth=1
	madd	w8, w8, w23, w22
	cmp	w9, #2
	ubfx	w10, w8, #16, #15
	mul	w11, w10, w27
	lsr	w11, w11, #17
	sub	w11, w11, w11, lsl #3
	add	w10, w10, w11
	and	x10, x10, #0xffff
	ldrb	w10, [x21, x10]
	sturb	w10, [x29, #-87]
	ldr	x10, [sp, #88]                  // 8-byte Folded Reload
	b.eq	.LBB0_34
// %bb.48:                              //   in Loop: Header=BB0_36 Depth=1
	madd	w8, w8, w23, w22
	cmp	w9, #3
	ubfx	w10, w8, #16, #15
	mul	w11, w10, w27
	lsr	w11, w11, #17
	sub	w11, w11, w11, lsl #3
	add	w10, w10, w11
	and	x10, x10, #0xffff
	ldrb	w10, [x21, x10]
	sturb	w10, [x29, #-86]
	ldr	x10, [sp, #72]                  // 8-byte Folded Reload
	b.eq	.LBB0_34
// %bb.49:                              //   in Loop: Header=BB0_36 Depth=1
	madd	w8, w8, w23, w22
	cmp	w9, #4
	ubfx	w10, w8, #16, #15
	mul	w11, w10, w27
	lsr	w11, w11, #17
	sub	w11, w11, w11, lsl #3
	add	w10, w10, w11
	and	x10, x10, #0xffff
	ldrb	w10, [x21, x10]
	sturb	w10, [x29, #-85]
	ldr	x10, [sp, #56]                  // 8-byte Folded Reload
	b.eq	.LBB0_34
// %bb.50:                              //   in Loop: Header=BB0_36 Depth=1
	madd	w8, w8, w23, w22
	cmp	w9, #5
	ubfx	w10, w8, #16, #15
	mul	w11, w10, w27
	lsr	w11, w11, #17
	sub	w11, w11, w11, lsl #3
	add	w10, w10, w11
	and	x10, x10, #0xffff
	ldrb	w10, [x21, x10]
	sturb	w10, [x29, #-84]
	ldr	x10, [sp, #40]                  // 8-byte Folded Reload
	b.eq	.LBB0_34
// %bb.51:                              //   in Loop: Header=BB0_36 Depth=1
	madd	w8, w8, w23, w22
	cmp	w9, #6
	ubfx	w10, w8, #16, #15
	mul	w11, w10, w27
	lsr	w11, w11, #17
	sub	w11, w11, w11, lsl #3
	add	w10, w10, w11
	and	x10, x10, #0xffff
	ldrb	w10, [x21, x10]
	sturb	w10, [x29, #-83]
	ldr	x10, [sp, #24]                  // 8-byte Folded Reload
	b.eq	.LBB0_34
// %bb.52:                              //   in Loop: Header=BB0_36 Depth=1
	madd	w8, w8, w23, w22
	ubfx	w9, w8, #16, #15
	mul	w10, w9, w27
	lsr	w10, w10, #17
	sub	w10, w10, w10, lsl #3
	add	w9, w9, w10
	ldr	x10, [sp, #8]                   // 8-byte Folded Reload
	and	x9, x9, #0xffff
	ldrb	w9, [x21, x9]
	sturb	w9, [x29, #-82]
	b	.LBB0_34
.LBB0_53:                               //   in Loop: Header=BB0_36 Depth=1
	sub	x10, x29, #88
	b	.LBB0_35
.LBB0_54:
	adrp	x0, .L.str.8
	add	x0, x0, :lo12:.L.str.8
	mov	w1, w19
	bl	printf
	adrp	x0, .L.str.14
	add	x0, x0, :lo12:.L.str.14
	adrp	x1, .L.str.15
	add	x1, x1, :lo12:.L.str.15
	mov	w2, wzr
	bl	fnmatch
	mov	w19, w0
	adrp	x0, .L.str.16
	add	x0, x0, :lo12:.L.str.16
	adrp	x1, .L.str.17
	add	x1, x1, :lo12:.L.str.17
	mov	w2, wzr
	bl	fnmatch
	mov	w20, w0
	adrp	x0, .L.str.18
	add	x0, x0, :lo12:.L.str.18
	adrp	x1, .L.str.19
	add	x1, x1, :lo12:.L.str.19
	mov	w2, #1                          // =0x1
	bl	fnmatch
	mov	w21, w0
	adrp	x0, .L.str.20
	add	x0, x0, :lo12:.L.str.20
	adrp	x1, .L.str.21
	add	x1, x1, :lo12:.L.str.21
	mov	w2, #32                         // =0x20
	bl	fnmatch
	mov	w4, w0
	adrp	x0, .L.str.13
	add	x0, x0, :lo12:.L.str.13
	mov	w1, w19
	mov	w2, w20
	mov	w3, w21
	bl	printf
	movi	v0.2d, #0000000000000000
	mov	w8, #28271                      // =0x6e6f
	adrp	x0, .L.str.22
	add	x0, x0, :lo12:.L.str.22
	movk	w8, #14949, lsl #16
	sub	x2, x29, #48
	mov	w1, #4                          // =0x4
	stur	wzr, [x29, #-12]
	stur	w8, [x29, #-48]
	stur	q0, [x29, #-44]
	stur	q0, [x29, #-28]
	bl	printf
	adrp	x19, .L.str.25
	add	x19, x19, :lo12:.L.str.25
	mov	w1, #46                         // =0x2e
	mov	x0, x19
	bl	index
	mov	x20, x0
	mov	x0, x19
	mov	w1, #46                         // =0x2e
	bl	rindex
	mov	x2, x0
	adrp	x0, .L.str.24
	add	x0, x0, :lo12:.L.str.24
	mov	x1, x20
	bl	printf
	mov	x21, xzr
	adrp	x22, main.paths
	add	x22, x22, :lo12:main.paths
	adrp	x19, .L.str.33
	add	x19, x19, :lo12:.L.str.33
.LBB0_55:                               // =>This Inner Loop Header: Depth=1
	ldr	x20, [x22, x21]
	mov	x0, x20
	bl	basename
	mov	x1, x0
	mov	x0, x19
	bl	printf
	sub	x0, x29, #48
	mov	x1, x20
	bl	strcpy
	bl	__xpg_basename
	mov	x1, x0
	mov	x0, x19
	bl	printf
	sub	x0, x29, #48
	mov	x1, x20
	bl	strcpy
	bl	dirname
	bl	puts
	add	x21, x21, #8
	cmp	x21, #64
	b.ne	.LBB0_55
// %bb.56:
	mov	w0, #11                         // =0xb
	bl	strsignal
	mov	x19, x0
	mov	w0, #14                         // =0xe
	bl	strsignal
	mov	x20, x0
	mov	w0, #99                         // =0x63
	bl	strsignal
	mov	x3, x0
	adrp	x0, .L.str.35
	add	x0, x0, :lo12:.L.str.35
	mov	x1, x19
	mov	x2, x20
	bl	printf
	sub	x1, x29, #88
	mov	w0, #13                         // =0xd
	mov	w2, #40                         // =0x28
	bl	__xpg_strerror_r
	mov	w19, w0
	sub	x1, x29, #48
	mov	w0, #13                         // =0xd
	mov	w2, #4                          // =0x4
	bl	__xpg_strerror_r
	mov	w3, w0
	adrp	x0, .L.str.36
	add	x0, x0, :lo12:.L.str.36
	sub	x2, x29, #88
	sub	x4, x29, #48
	mov	w1, w19
	bl	printf
	sub	x1, x29, #48
	mov	w0, #2                          // =0x2
	mov	w2, #40                         // =0x28
	bl	strerror_r
	bl	puts
	mov	w0, #-17                        // =0xffffffef
	mov	w1, #5                          // =0x5
	bl	div
	mov	x19, x0
	mov	w0, #-17                        // =0xffffffef
	mov	w1, #5                          // =0x5
	bl	div
	lsr	x2, x0, #32
	adrp	x0, .L.str.37
	add	x0, x0, :lo12:.L.str.37
	mov	w1, w19
                                        // kill: def $w2 killed $w2 killed $x2
	bl	printf
	adrp	x0, .L.str.39
	add	x0, x0, :lo12:.L.str.39
	mov	x1, xzr
	mov	w2, #10                         // =0xa
	bl	strtoimax
	mov	x19, x0
	adrp	x0, .L.str.40
	add	x0, x0, :lo12:.L.str.40
	mov	x1, xzr
	mov	w2, #16                         // =0x10
	bl	strtoumax
	mov	x2, x0
	adrp	x0, .L.str.38
	add	x0, x0, :lo12:.L.str.38
	mov	x1, x19
	bl	printf
	mov	x0, xzr
	mov	x1, #9223372036854775807        // =0x7fffffffffffffff
	mov	w2, #4                          // =0x4
	bl	reallocarray
	cmp	x0, #0
	adrp	x0, .L.str.41
	add	x0, x0, :lo12:.L.str.41
	cset	w1, eq
	bl	printf
	mov	x25, xzr
	mov	w20, wzr
	mov	w26, #12345                     // =0x3039
	mov	w27, #5243                      // =0x147b
	adrp	x19, main.numbers
	add	x19, x19, :lo12:main.numbers
	mov	w28, #400                       // =0x190
	adrp	x21, by_number
	add	x21, x21, :lo12:by_number
	stur	xzr, [x29, #-96]
.LBB0_57:                               // =>This Inner Loop Header: Depth=1
	ldr	w8, [x24, :lo12:seed]
	add	x22, x19, x25
	sub	x1, x29, #96
	mov	x0, x22
	mov	x2, x21
	madd	w8, w8, w23, w26
	ubfx	w9, w8, #16, #15
	str	w8, [x24, :lo12:seed]
	mul	w10, w9, w27
	lsr	w10, w10, #21
	msub	w9, w10, w28, w9
	and	w8, w9, #0xffff
	str	w8, [x22]
	bl	tsearch
	ldr	x8, [x0]
	add	x25, x25, #4
	cmp	x22, x8
	cinc	w20, w20, eq
	cmp	x25, #2000
	b.ne	.LBB0_57
// %bb.58:
	adrp	x21, by_number
	add	x21, x21, :lo12:by_number
	str	wzr, [sp, #112]
.LBB0_59:                               // =>This Inner Loop Header: Depth=1
	add	x0, sp, #112
	sub	x1, x29, #96
	mov	x2, x21
	bl	tdelete
	ldr	w8, [sp, #112]
	cmp	x0, #0
	cset	w9, ne
	add	w10, w8, #3
	cmp	w8, #397
	sub	w20, w20, w9
	str	w10, [sp, #112]
	b.lt	.LBB0_59
// %bb.60:
	ldur	x0, [x29, #-96]
	adrp	x1, visit
	add	x1, x1, :lo12:visit
	bl	twalk
	adrp	x8, seen
	adrp	x9, ordered
	adrp	x21, by_number
	add	x21, x21, :lo12:by_number
	mov	w10, #3                         // =0x3
	ldr	w22, [x8, :lo12:seen]
	ldr	w23, [x9, :lo12:ordered]
	sub	x0, x29, #100
	sub	x1, x29, #96
	mov	x2, x21
	stur	w10, [x29, #-100]
	bl	tfind
	cmp	x0, #0
	adrp	x0, .L.str.13
	add	x0, x0, :lo12:.L.str.13
	cset	w4, eq
	mov	w1, w20
	mov	w2, w22
	mov	w3, w23
	bl	printf
	adrp	x9, .L__const.main.list
	add	x9, x9, :lo12:.L__const.main.list
	mov	w8, #2                          // =0x2
	ldr	q0, [x9]
	stur	x8, [x29, #-112]
	mov	w8, #9                          // =0x9
	sub	x0, x29, #100
	add	x1, sp, #112
	sub	x2, x29, #112
	mov	w3, #4                          // =0x4
	mov	x4, x21
	str	q0, [sp, #112]
	stur	w8, [x29, #-100]
	bl	lfind
	cmp	x0, #0
	adrp	x0, .L.str.42
	add	x0, x0, :lo12:.L.str.42
	cset	w1, eq
	bl	printf
	sub	x0, x29, #100
	add	x1, sp, #112
	sub	x2, x29, #112
	mov	w3, #4                          // =0x4
	mov	x4, x21
	bl	lsearch
	sub	x0, x29, #100
	add	x1, sp, #112
	sub	x2, x29, #112
	mov	w3, #4                          // =0x4
	mov	x4, x21
	bl	lsearch
	ldur	w1, [x29, #-112]
	ldr	w2, [sp, #120]
	adrp	x0, .L.str.37
	add	x0, x0, :lo12:.L.str.37
	bl	printf
	mov	w0, #50                         // =0x32
	bl	hcreate
	adrp	x21, main.keys
	add	x21, x21, :lo12:main.keys
	mov	x20, xzr
	adrp	x22, .L.str.43
	add	x22, x22, :lo12:.L.str.43
	mov	x23, x21
.LBB0_61:                               // =>This Inner Loop Header: Depth=1
	mov	x0, x21
	mov	x1, x22
	mov	w2, w20
	bl	sprintf
	mov	x0, x23
	mov	x1, x20
	mov	w2, #1                          // =0x1
	bl	hsearch
	add	x20, x20, #1
	add	x23, x23, #8
	add	x21, x21, #8
	cmp	x20, #50
	b.ne	.LBB0_61
// %bb.62:
	adrp	x0, .L.str.44
	add	x0, x0, :lo12:.L.str.44
	mov	x1, xzr
	mov	w2, wzr
	bl	hsearch
	ldr	w20, [x0, #8]
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	mov	x1, xzr
	mov	w2, wzr
	bl	hsearch
	cmp	x0, #0
	adrp	x0, .L.str.37
	add	x0, x0, :lo12:.L.str.37
	cset	w2, eq
	mov	w1, w20
	bl	printf
	bl	hdestroy
	mov	w8, #-1                         // =0xffffffff
	adrp	x3, by_way
	add	x3, x3, :lo12:by_way
	add	x4, sp, #108
	mov	x0, x19
	mov	w1, #500                        // =0x1f4
	mov	w2, #4                          // =0x4
	str	w8, [sp, #108]
	bl	qsort_r
	ldp	w9, w8, [x19]
	mov	w1, wzr
	cmp	w9, w8
	b.lt	.LBB0_66
// %bb.63:
	adrp	x9, main.numbers+1000
	ldr	w9, [x9, :lo12:main.numbers+1000]
	cmp	w8, w9
	b.ge	.LBB0_65
// %bb.64:
	mov	w1, wzr
	b	.LBB0_66
.LBB0_65:
	adrp	x8, main.numbers+1996
	ldr	w8, [x8, :lo12:main.numbers+1996]
	cmp	w9, w8
	cset	w1, ge
.LBB0_66:
	adrp	x0, .L.str.41
	add	x0, x0, :lo12:.L.str.41
	bl	printf
	adrp	x0, never
	add	x0, x0, :lo12:never
	bl	atexit
	adrp	x0, bye
	add	x0, x0, :lo12:bye
	bl	at_quick_exit
	mov	w0, #4                          // =0x4
	bl	quick_exit
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function by_number
	.type	by_number,@function
by_number:                              // @by_number
	.cfi_startproc
// %bb.0:
	ldr	w8, [x0]
	ldr	w9, [x1]
	sub	w0, w8, w9
	ret
.Lfunc_end1:
	.size	by_number, .Lfunc_end1-by_number
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function visit
	.type	visit,@function
visit:                                  // @visit
	.cfi_startproc
// %bb.0:
	and	w8, w1, #0xfffffffd
	cmp	w8, #1
	b.ne	.LBB2_2
// %bb.1:
	ldr	x8, [x0]
	adrp	x9, last
	adrp	x10, ordered
	ldr	w11, [x9, :lo12:last]
	ldr	w12, [x10, :lo12:ordered]
	adrp	x13, seen
	ldr	w8, [x8]
	ldr	w14, [x13, :lo12:seen]
	and	w12, w12, #0x1
	cmp	w8, w11
	str	w8, [x9, :lo12:last]
	add	w9, w14, #1
	csel	w8, w12, wzr, gt
	str	w9, [x13, :lo12:seen]
	str	w8, [x10, :lo12:ordered]
.LBB2_2:
	ret
.Lfunc_end2:
	.size	visit, .Lfunc_end2-visit
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function by_way
	.type	by_way,@function
by_way:                                 // @by_way
	.cfi_startproc
// %bb.0:
	ldr	w8, [x0]
	ldr	w9, [x1]
	ldr	w10, [x2]
	sub	w8, w8, w9
	mul	w0, w8, w10
	ret
.Lfunc_end3:
	.size	by_way, .Lfunc_end3-by_way
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function never
	.type	never,@function
never:                                  // @never
	.cfi_startproc
// %bb.0:
	adrp	x0, .Lstr
	add	x0, x0, :lo12:.Lstr
	b	puts
.Lfunc_end4:
	.size	never, .Lfunc_end4-never
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function bye
	.type	bye,@function
bye:                                    // @bye
	.cfi_startproc
// %bb.0:
	stp	x29, x30, [sp, #-16]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 16
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	adrp	x0, .Lstr.48
	add	x0, x0, :lo12:.Lstr.48
	bl	puts
	mov	x0, xzr
	.cfi_def_cfa wsp, 16
	ldp	x29, x30, [sp], #16             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	b	fflush
.Lfunc_end5:
	.size	bye, .Lfunc_end5-bye
	.cfi_endproc
                                        // -- End function
	.type	.L.str,@object                  // @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"%s|%d|%s\n"
	.size	.L.str, 10

	.type	.L.str.1,@object                // @.str.1
.L.str.1:
	.asciz	"Hello World"
	.size	.L.str.1, 12

	.type	.L.str.2,@object                // @.str.2
.L.str.2:
	.asciz	"WORLD"
	.size	.L.str.2, 6

	.type	.L.str.3,@object                // @.str.3
.L.str.3:
	.asciz	"abc"
	.size	.L.str.3, 4

	.type	.L.str.4,@object                // @.str.4
.L.str.4:
	.asciz	"x"
	.size	.L.str.4, 2

	.type	.L.str.5,@object                // @.str.5
.L.str.5:
	.asciz	"q"
	.size	.L.str.5, 2

	.type	.L.str.6,@object                // @.str.6
.L.str.6:
	.zero	1
	.size	.L.str.6, 1

	.type	.L.str.7,@object                // @.str.7
.L.str.7:
	.asciz	"aAbB1"
	.size	.L.str.7, 6

	.type	.L.str.8,@object                // @.str.8
.L.str.8:
	.asciz	"%u\n"
	.size	.L.str.8, 4

	.type	.L.str.9,@object                // @.str.9
.L.str.9:
	.asciz	"0012a."
	.size	.L.str.9, 7

	.type	main.ways,@object               // @main.ways
	.section	.rodata,"a",@progbits
	.p2align	2, 0x0
main.ways:
	.word	0                               // 0x0
	.word	1                               // 0x1
	.word	2                               // 0x2
	.word	4                               // 0x4
	.word	5                               // 0x5
	.word	8                               // 0x8
	.word	16                              // 0x10
	.word	7                               // 0x7
	.word	32                              // 0x20
	.word	32                              // 0x20
	.size	main.ways, 40

	.type	.L.str.10,@object               // @.str.10
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.10:
	.asciz	"ab*?@(|)+!"
	.size	.L.str.10, 11

	.type	.L.str.11,@object               // @.str.11
.L.str.11:
	.asciz	"ab/.*?[]!-\\"
	.size	.L.str.11, 12

	.type	.L.str.12,@object               // @.str.12
.L.str.12:
	.asciz	"ab/.Aab"
	.size	.L.str.12, 8

	.type	.L.str.13,@object               // @.str.13
.L.str.13:
	.asciz	"%d %d %d %d\n"
	.size	.L.str.13, 13

	.type	.L.str.14,@object               // @.str.14
.L.str.14:
	.asciz	"*.[ch]"
	.size	.L.str.14, 7

	.type	.L.str.15,@object               // @.str.15
.L.str.15:
	.asciz	"file.c"
	.size	.L.str.15, 7

	.type	.L.str.16,@object               // @.str.16
.L.str.16:
	.asciz	"[[:upper:]]*"
	.size	.L.str.16, 13

	.type	.L.str.17,@object               // @.str.17
.L.str.17:
	.asciz	"Abc"
	.size	.L.str.17, 4

	.type	.L.str.18,@object               // @.str.18
.L.str.18:
	.asciz	"src/*"
	.size	.L.str.18, 6

	.type	.L.str.19,@object               // @.str.19
.L.str.19:
	.asciz	"src/a/b"
	.size	.L.str.19, 8

	.type	.L.str.20,@object               // @.str.20
.L.str.20:
	.asciz	"@(a|bc)+(d)"
	.size	.L.str.20, 12

	.type	.L.str.21,@object               // @.str.21
.L.str.21:
	.asciz	"bcdd"
	.size	.L.str.21, 5

	.type	.L.str.22,@object               // @.str.22
.L.str.22:
	.asciz	"%d %s\n"
	.size	.L.str.22, 7

	.type	.L.str.24,@object               // @.str.24
.L.str.24:
	.asciz	"%s %s\n"
	.size	.L.str.24, 7

	.type	.L.str.25,@object               // @.str.25
.L.str.25:
	.asciz	"a.b.c"
	.size	.L.str.25, 6

	.type	main.paths,@object              // @main.paths
	.section	.rodata,"a",@progbits
	.p2align	3, 0x0
main.paths:
	.xword	.L.str.26
	.xword	.L.str.27
	.xword	.L.str.28
	.xword	.L.str.29
	.xword	.L.str.30
	.xword	.L.str.6
	.xword	.L.str.31
	.xword	.L.str.32
	.size	main.paths, 64

	.type	.L.str.26,@object               // @.str.26
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.26:
	.asciz	"/usr/lib/x.c"
	.size	.L.str.26, 13

	.type	.L.str.27,@object               // @.str.27
.L.str.27:
	.asciz	"/usr/"
	.size	.L.str.27, 6

	.type	.L.str.28,@object               // @.str.28
.L.str.28:
	.asciz	"usr"
	.size	.L.str.28, 4

	.type	.L.str.29,@object               // @.str.29
.L.str.29:
	.asciz	"/"
	.size	.L.str.29, 2

	.type	.L.str.30,@object               // @.str.30
.L.str.30:
	.asciz	"a//b//"
	.size	.L.str.30, 7

	.type	.L.str.31,@object               // @.str.31
.L.str.31:
	.asciz	"."
	.size	.L.str.31, 2

	.type	.L.str.32,@object               // @.str.32
.L.str.32:
	.asciz	"//"
	.size	.L.str.32, 3

	.type	.L.str.33,@object               // @.str.33
.L.str.33:
	.asciz	"%s "
	.size	.L.str.33, 4

	.type	.L.str.35,@object               // @.str.35
.L.str.35:
	.asciz	"%s|%s|%s\n"
	.size	.L.str.35, 10

	.type	.L.str.36,@object               // @.str.36
.L.str.36:
	.asciz	"%d %s|%d %s\n"
	.size	.L.str.36, 13

	.type	.L.str.37,@object               // @.str.37
.L.str.37:
	.asciz	"%d %d\n"
	.size	.L.str.37, 7

	.type	.L.str.38,@object               // @.str.38
.L.str.38:
	.asciz	"%lld %llu\n"
	.size	.L.str.38, 11

	.type	.L.str.39,@object               // @.str.39
.L.str.39:
	.asciz	"-9223372036854775808"
	.size	.L.str.39, 21

	.type	.L.str.40,@object               // @.str.40
.L.str.40:
	.asciz	"ffffffffffffffff"
	.size	.L.str.40, 17

	.type	.L.str.41,@object               // @.str.41
.L.str.41:
	.asciz	"%d\n"
	.size	.L.str.41, 4

	.type	main.numbers,@object            // @main.numbers
	.local	main.numbers
	.comm	main.numbers,2000,4
	.type	seen,@object                    // @seen
	.local	seen
	.comm	seen,4,4
	.type	ordered,@object                 // @ordered
	.data
	.p2align	2, 0x0
ordered:
	.word	1                               // 0x1
	.size	ordered, 4

	.type	.L__const.main.list,@object     // @__const.main.list
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	2, 0x0
.L__const.main.list:
	.word	5                               // 0x5
	.word	6                               // 0x6
	.word	0                               // 0x0
	.word	0                               // 0x0
	.size	.L__const.main.list, 16

	.type	.L.str.42,@object               // @.str.42
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.42:
	.asciz	"%d "
	.size	.L.str.42, 4

	.type	main.keys,@object               // @main.keys
	.local	main.keys
	.comm	main.keys,400,1
	.type	.L.str.43,@object               // @.str.43
.L.str.43:
	.asciz	"key%d"
	.size	.L.str.43, 6

	.type	.L.str.44,@object               // @.str.44
.L.str.44:
	.asciz	"key37"
	.size	.L.str.44, 6

	.type	.L.str.45,@object               // @.str.45
.L.str.45:
	.asciz	"none"
	.size	.L.str.45, 5

	.type	seed,@object                    // @seed
	.data
	.p2align	2, 0x0
seed:
	.word	7                               // 0x7
	.size	seed, 4

	.type	last,@object                    // @last
	.p2align	2, 0x0
last:
	.word	4294967295                      // 0xffffffff
	.size	last, 4

	.type	.Lstr,@object                   // @str
	.section	.rodata.str1.1,"aMS",@progbits,1
.Lstr:
	.asciz	"never"
	.size	.Lstr, 6

	.type	.Lstr.48,@object                // @str.48
.Lstr.48:
	.asciz	"quick"
	.size	.Lstr.48, 6

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym by_number
	.addrsig_sym visit
	.addrsig_sym by_way
	.addrsig_sym never
	.addrsig_sym bye
	.addrsig_sym main.numbers
	.addrsig_sym main.keys
