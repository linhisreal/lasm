# exit: 0
	.text
	.file	"arith.c"
	.globl	main                            // -- Begin function main
	.p2align	2
	.type	main,@function
main:                                   // @main
// %bb.0:
	sub	sp, sp, #96
	mov	x10, #435                       // =0x1b3
	mov	w12, #36409                     // =0x8e39
	mov	w13, #43691                     // =0xaaab
	mov	x5, #-3689348814741910324       // =0xcccccccccccccccc
	stp	x20, x19, [sp, #80]             // 16-byte Folded Spill
	mov	x9, xzr
	movk	x10, #256, lsl #32
	adrp	x11, values
	add	x11, x11, :lo12:values
	movk	w12, #14563, lsl #16
	movk	w13, #43690, lsl #16
	mov	w14, #6                         // =0x6
	adrp	x15, small
	add	x15, x15, :lo12:small
	adrp	x16, h
	mov	w17, #5                         // =0x5
	mov	w18, #13                        // =0xd
	mov	w3, #11                         // =0xb
	mov	w4, #10                         // =0xa
	movk	x5, #52429
	add	x6, sp, #8
	mov	x7, #4294967296                 // =0x100000000
	mov	w19, #-2147483648               // =0x80000000
	mov	x20, #-9223372036854775808      // =0x8000000000000000
	str	x25, [sp, #32]                  // 8-byte Folded Spill
	stp	x24, x23, [sp, #48]             // 16-byte Folded Spill
	stp	x22, x21, [sp, #64]             // 16-byte Folded Spill
.LBB0_1:                                // =>This Loop Header: Depth=1
                                        //     Child Loop BB0_18 Depth 2
	and	x8, x9, #0xffffffff
	add	w1, w9, #3
	umull	x8, w8, w13
	lsr	x0, x8, #34
	ldr	x8, [x11, x9, lsl #3]
	msub	w2, w0, w14, w9
	add	x9, x9, #1
	clz	x22, x8
	and	x21, x9, #0xffffffff
	umull	x0, w1, w12
	umull	x21, w21, w13
	lsr	x0, x0, #33
	lsr	x21, x21, #34
	add	w0, w0, w0, lsl #3
	msub	w21, w21, w14, w9
	sub	w0, w1, w0
	ldr	x0, [x11, w0, uxtw #3]
	ldr	w1, [x15, w2, uxtw #2]
	ldr	w2, [x15, w21, uxtw #2]
	ldr	x21, [x16, :lo12:h]
	eor	x21, x21, x22
	rbit	x22, x8
	mul	x21, x21, x10
	clz	x22, x22
	eor	x21, x21, x22
	clz	w22, w1
	mul	x21, x21, x10
	eor	x21, x21, x22
	rbit	w22, w1
	mul	x21, x21, x10
	clz	w22, w22
	eor	x21, x21, x22
	add	x22, x0, x8
	mul	x21, x21, x10
	eor	x21, x21, x22
	sub	x22, x8, x0
	mul	x21, x21, x10
	eor	x21, x21, x22
	mul	x22, x0, x8
	mul	x21, x21, x10
	eor	x21, x21, x22
	mul	x21, x21, x10
	str	x21, [x16, :lo12:h]
	cbz	x0, .LBB0_3
// %bb.2:                               //   in Loop: Header=BB0_1 Depth=1
	udiv	x22, x8, x0
	eor	x21, x22, x21
	mul	x23, x21, x10
	msub	x21, x22, x0, x8
	str	x23, [x16, :lo12:h]
	b	.LBB0_4
.LBB0_3:                                //   in Loop: Header=BB0_1 Depth=1
	eor	x21, x21, #0x1
	mul	x21, x21, x10
	str	x21, [x16, :lo12:h]
	mov	w21, #2                         // =0x2
.LBB0_4:                                //   in Loop: Header=BB0_1 Depth=1
	ldr	x22, [x16, :lo12:h]
	eor	x21, x22, x21
	mul	x21, x21, x10
	str	x21, [x16, :lo12:h]
	cbz	x0, .LBB0_7
// %bb.5:                               //   in Loop: Header=BB0_1 Depth=1
	cmp	x8, x20
	b.ne	.LBB0_8
// %bb.6:                               //   in Loop: Header=BB0_1 Depth=1
	cmn	x0, #1
	b.ne	.LBB0_8
.LBB0_7:                                //   in Loop: Header=BB0_1 Depth=1
	eor	x21, x21, #0x3
	mul	x21, x21, x10
	str	x21, [x16, :lo12:h]
	mov	w21, #4                         // =0x4
	b	.LBB0_9
.LBB0_8:                                //   in Loop: Header=BB0_1 Depth=1
	sdiv	x22, x8, x0
	eor	x21, x22, x21
	mul	x23, x21, x10
	msub	x21, x22, x0, x8
	str	x23, [x16, :lo12:h]
.LBB0_9:                                //   in Loop: Header=BB0_1 Depth=1
	ldr	x22, [x16, :lo12:h]
	eor	x21, x22, x21
	sxtw	x22, w1
	mul	x23, x21, x10
	sxtw	x21, w2
	str	x23, [x16, :lo12:h]
	cbz	w21, .LBB0_11
// %bb.10:                              //   in Loop: Header=BB0_1 Depth=1
	udiv	w24, w22, w21
	eor	x23, x23, x24
	mul	x25, x23, x10
	msub	w23, w24, w21, w22
	str	x25, [x16, :lo12:h]
	b	.LBB0_12
.LBB0_11:                               //   in Loop: Header=BB0_1 Depth=1
	eor	x23, x23, x17
	mul	x23, x23, x10
	str	x23, [x16, :lo12:h]
	mov	w23, #6                         // =0x6
.LBB0_12:                               //   in Loop: Header=BB0_1 Depth=1
	ldr	x24, [x16, :lo12:h]
	mov	w23, w23
	eor	x23, x24, x23
	mul	x23, x23, x10
	str	x23, [x16, :lo12:h]
	cbz	w2, .LBB0_15
// %bb.13:                              //   in Loop: Header=BB0_1 Depth=1
	cmp	w22, w19
	b.ne	.LBB0_16
// %bb.14:                              //   in Loop: Header=BB0_1 Depth=1
	cmn	w21, #1
	b.ne	.LBB0_16
.LBB0_15:                               //   in Loop: Header=BB0_1 Depth=1
	mov	w24, #7                         // =0x7
	b	.LBB0_17
.LBB0_16:                               //   in Loop: Header=BB0_1 Depth=1
	sdiv	w24, w1, w2
.LBB0_17:                               //   in Loop: Header=BB0_1 Depth=1
	mov	w24, w24
	umulh	x25, x0, x8
	cmp	w1, w2
	eor	x23, x23, x24
	lsl	x24, x8, x0
	strb	w4, [sp, #31]
	mul	x23, x23, x10
	eor	x23, x23, x24
	lsr	x24, x8, x0
	mul	x23, x23, x10
	eor	x23, x23, x24
	asr	x24, x8, x0
	mul	x23, x23, x10
	eor	x23, x23, x24
	lsl	w24, w22, w0
	mul	x23, x23, x10
	eor	x23, x23, x24
	lsr	w24, w1, w0
	mul	x23, x23, x10
	eor	x23, x23, x24
	asr	w24, w1, w0
	mul	x23, x23, x10
	eor	x23, x23, x24
	rev	x24, x8
	mul	x23, x23, x10
	eor	x23, x23, x8, ror #13
	mul	x23, x23, x10
	eor	x23, x23, x24
	rev	w24, w22
	mul	x23, x23, x10
	eor	x23, x23, x24
	smulh	x24, x0, x8
	mul	x23, x23, x10
	eor	x23, x23, x25
	mul	x23, x23, x10
	eor	x23, x23, x24
	umull	x24, w2, w1
	cset	w1, lo
	mul	x23, x23, x10
	cmp	w22, w21
	cset	w2, lt
	cmp	x8, x0
	cset	w0, lo
	eor	x23, x23, x24
	smull	x24, w21, w22
	cset	w21, lt
	mul	x23, x23, x10
	eor	x23, x23, x24
	mul	x23, x23, x10
	eor	x0, x23, x0
	mul	x0, x0, x10
	eor	x0, x0, x21
	cset	w21, hs
	mul	x0, x0, x10
	eor	x0, x0, x21
	cset	w21, ge
	mul	x0, x0, x10
	eor	x0, x0, x21
	mul	x0, x0, x10
	eor	x0, x0, x1
	csel	x1, x3, x18, eq
	mul	x0, x0, x10
	eor	x0, x0, x2
	mul	x0, x0, x10
	eor	x0, x0, x1
	ubfx	x1, x8, #4, #8
	mul	x0, x0, x10
	eor	x0, x0, x1
	sxtb	x1, w8
	mul	x0, x0, x10
	eor	x0, x0, x1
	sxth	x1, w8
	sxtw	x8, w8
	mul	x0, x0, x10
	eor	x0, x0, x1
	mul	x0, x0, x10
	eor	x8, x0, x8
	mov	w0, #22                         // =0x16
	mul	x1, x8, x10
	mov	x8, #4294967296                 // =0x100000000
	str	x1, [x16, :lo12:h]
.LBB0_18:                               //   Parent Loop BB0_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	umulh	x2, x1, x5
	cmp	x1, #9
	add	x8, x8, x7
	lsr	x2, x2, #3
	msub	w21, w2, w4, w1
	orr	w1, w21, #0x30
	strb	w1, [x6, x0]
	sub	x0, x0, #1
	mov	x1, x2
	b.hi	.LBB0_18
// %bb.19:                              //   in Loop: Header=BB0_1 Depth=1
	asr	x2, x8, #32
	add	x8, x6, x0
	mov	w0, #1                          // =0x1
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	cmp	x9, #9
	b.ne	.LBB0_1
// %bb.20:
	ldp	x20, x19, [sp, #80]             // 16-byte Folded Reload
	mov	w0, wzr
	ldp	x22, x21, [sp, #64]             // 16-byte Folded Reload
	ldr	x25, [sp, #32]                  // 8-byte Folded Reload
	ldp	x24, x23, [sp, #48]             // 16-byte Folded Reload
	add	sp, sp, #96
	ret
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
                                        // -- End function
	.type	values,@object                  // @values
	.data
	.p2align	3, 0x0
values:
	.xword	0                               // 0x0
	.xword	1                               // 0x1
	.xword	7                               // 0x7
	.xword	-9223372036854775808            // 0x8000000000000000
	.xword	-81985529216486896              // 0xfedcba9876543210
	.xword	67553994410561280               // 0xf0000000000f00
	.xword	4294967295                      // 0xffffffff
	.xword	-1                              // 0xffffffffffffffff
	.xword	1000000007                      // 0x3b9aca07
	.size	values, 72

	.type	small,@object                   // @small
	.p2align	2, 0x0
small:
	.word	0                               // 0x0
	.word	1                               // 0x1
	.word	2147483648                      // 0x80000000
	.word	305419896                       // 0x12345678
	.word	61680                           // 0xf0f0
	.word	4294967295                      // 0xffffffff
	.size	small, 24

	.type	h,@object                       // @h
	.p2align	3, 0x0
h:
	.xword	1469598103934665603             // 0x14650fb0739d0383
	.size	h, 8

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym values
	.addrsig_sym small
