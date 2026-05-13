# exit: 0
	.text
	.file	"arith.c"
	.globl	main                            // -- Begin function main
	.p2align	2
	.type	main,@function
main:                                   // @main
// %bb.0:
	sub	sp, sp, #80
	mov	x10, #435                       // =0x1b3
	mov	x4, #-3689348814741910324       // =0xcccccccccccccccc
	stp	x20, x19, [sp, #64]             // 16-byte Folded Spill
	mov	x9, xzr
	movk	x10, #256, lsl #32
	mov	w11, #-6                        // =0xfffffffa
	adrp	x12, values
	add	x12, x12, :lo12:values
	mov	w13, #3                         // =0x3
	adrp	x14, small
	add	x14, x14, :lo12:small
	adrp	x15, h
	mov	w16, #5                         // =0x5
	mov	w17, #13                        // =0xd
	mov	w18, #11                        // =0xb
	mov	w3, #10                         // =0xa
	movk	x4, #52429
	add	x5, sp, #8
	mov	x6, #4294967296                 // =0x100000000
	mov	w7, #-2147483648                // =0x80000000
	mov	x19, #-9223372036854775808      // =0x8000000000000000
	stp	x24, x23, [sp, #32]             // 16-byte Folded Spill
	stp	x22, x21, [sp, #48]             // 16-byte Folded Spill
.LBB0_1:                                // =>This Loop Header: Depth=1
                                        //     Child Loop BB0_14 Depth 2
	cmp	x9, #6
	add	w8, w11, w9
	csel	w0, w13, w11, lo
	csel	x1, x9, x8, lo
	add	w2, w8, #1
	cmp	x9, #5
	add	w0, w0, w9
	ldr	x8, [x12, x9, lsl #3]
	csinc	x2, x2, x9, hs
	ldr	x0, [x12, w0, uxtw #3]
	ldr	w1, [x14, w1, uxtw #2]
	ldr	w2, [x14, w2, uxtw #2]
	ldr	x20, [x15, :lo12:h]
	clz	x21, x8
	eor	x20, x20, x21
	rbit	x21, x8
	mul	x20, x20, x10
	clz	x21, x21
	eor	x20, x20, x21
	clz	w21, w1
	mul	x20, x20, x10
	eor	x20, x20, x21
	rbit	w21, w1
	mul	x20, x20, x10
	clz	w21, w21
	eor	x20, x20, x21
	add	x21, x0, x8
	mul	x20, x20, x10
	eor	x20, x20, x21
	sub	x21, x8, x0
	mul	x20, x20, x10
	eor	x20, x20, x21
	mul	x21, x0, x8
	mul	x20, x20, x10
	eor	x20, x20, x21
	mul	x20, x20, x10
	cbz	x0, .LBB0_5
// %bb.2:                               //   in Loop: Header=BB0_1 Depth=1
	udiv	x21, x8, x0
	cmp	x8, x19
	eor	x20, x21, x20
	msub	x21, x21, x0, x8
	mul	x20, x20, x10
	eor	x20, x20, x21
	mul	x20, x20, x10
	b.ne	.LBB0_4
// %bb.3:                               //   in Loop: Header=BB0_1 Depth=1
	cmn	x0, #1
	b.eq	.LBB0_6
.LBB0_4:                                //   in Loop: Header=BB0_1 Depth=1
	sdiv	x22, x8, x0
	msub	x21, x22, x0, x8
	eor	x20, x22, x20
	b	.LBB0_7
.LBB0_5:                                //   in Loop: Header=BB0_1 Depth=1
	eor	x20, x20, #0x1
	mul	x20, x20, x10
	eor	x20, x20, #0x2
	mul	x20, x20, x10
.LBB0_6:                                //   in Loop: Header=BB0_1 Depth=1
	eor	x20, x20, #0x3
	mov	w21, #4                         // =0x4
.LBB0_7:                                //   in Loop: Header=BB0_1 Depth=1
	mul	x20, x20, x10
	eor	x20, x20, x21
	sxtw	x21, w2
	mul	x22, x20, x10
	sxtw	x20, w1
	cbz	w21, .LBB0_11
// %bb.8:                               //   in Loop: Header=BB0_1 Depth=1
	udiv	w23, w20, w2
	cmp	w20, w7
	eor	x22, x22, x23
	msub	w23, w23, w2, w20
	mul	x22, x22, x10
	eor	x22, x22, x23
	b.ne	.LBB0_12
// %bb.9:                               //   in Loop: Header=BB0_1 Depth=1
	cmn	w21, #1
	b.ne	.LBB0_12
// %bb.10:                              //   in Loop: Header=BB0_1 Depth=1
	mov	w23, #7                         // =0x7
	b	.LBB0_13
.LBB0_11:                               //   in Loop: Header=BB0_1 Depth=1
	eor	x22, x22, x16
	mov	w23, #7                         // =0x7
	mul	x22, x22, x10
	eor	x22, x22, #0x6
	b	.LBB0_13
.LBB0_12:                               //   in Loop: Header=BB0_1 Depth=1
	sdiv	w23, w1, w21
.LBB0_13:                               //   in Loop: Header=BB0_1 Depth=1
	mul	x22, x22, x10
	mov	w23, w23
	cmp	w1, w21
	add	x9, x9, #1
	strb	w3, [sp, #31]
	umulh	x24, x0, x8
	eor	x22, x22, x23
	lsl	x23, x8, x0
	mul	x22, x22, x10
	eor	x22, x22, x23
	lsr	x23, x8, x0
	mul	x22, x22, x10
	eor	x22, x22, x23
	asr	x23, x8, x0
	mul	x22, x22, x10
	eor	x22, x22, x23
	lsl	w23, w20, w0
	mul	x22, x22, x10
	eor	x22, x22, x23
	lsr	w23, w1, w0
	mul	x22, x22, x10
	eor	x22, x22, x23
	asr	w23, w1, w0
	mul	x22, x22, x10
	eor	x22, x22, x23
	rev	x23, x8
	mul	x22, x22, x10
	eor	x22, x22, x8, ror #13
	mul	x22, x22, x10
	eor	x22, x22, x23
	rev	w23, w20
	mul	x22, x22, x10
	eor	x22, x22, x23
	smulh	x23, x0, x8
	mul	x22, x22, x10
	eor	x22, x22, x24
	mul	x22, x22, x10
	eor	x22, x22, x23
	umull	x23, w2, w1
	cset	w1, lo
	mul	x22, x22, x10
	cmp	w20, w2
	cset	w2, lt
	cmp	x8, x0
	cset	w0, lo
	eor	x22, x22, x23
	smull	x23, w21, w20
	cset	w20, lt
	mul	x22, x22, x10
	eor	x22, x22, x23
	mul	x22, x22, x10
	eor	x0, x22, x0
	mul	x0, x0, x10
	eor	x0, x0, x20
	cset	w20, hs
	mul	x0, x0, x10
	eor	x0, x0, x20
	cset	w20, ge
	mul	x0, x0, x10
	eor	x0, x0, x20
	mul	x0, x0, x10
	eor	x0, x0, x1
	csel	x1, x18, x17, eq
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
	str	x1, [x15, :lo12:h]
.LBB0_14:                               //   Parent Loop BB0_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	umulh	x2, x1, x4
	cmp	x1, #9
	add	x8, x8, x6
	lsr	x2, x2, #3
	msub	w20, w2, w3, w1
	orr	w1, w20, #0x30
	strb	w1, [x5, x0]
	sub	x0, x0, #1
	mov	x1, x2
	b.hi	.LBB0_14
// %bb.15:                              //   in Loop: Header=BB0_1 Depth=1
	asr	x2, x8, #32
	add	x8, x5, x0
	mov	w0, #1                          // =0x1
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	cmp	x9, #9
	b.ne	.LBB0_1
// %bb.16:
	ldp	x20, x19, [sp, #64]             // 16-byte Folded Reload
	mov	w0, wzr
	ldp	x22, x21, [sp, #48]             // 16-byte Folded Reload
	ldp	x24, x23, [sp, #32]             // 16-byte Folded Reload
	add	sp, sp, #80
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
