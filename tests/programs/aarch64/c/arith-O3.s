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
	mov	x3, #-3689348814741910324       // =0xcccccccccccccccc
	mov	x9, xzr
	movk	x10, #256, lsl #32
	adrp	x11, .L_MergedGlobals
	add	x11, x11, :lo12:.L_MergedGlobals
	mov	w12, #-6                        // =0xfffffffa
	mov	w13, #3                         // =0x3
	mov	w14, #5                         // =0x5
	mov	w15, #13                        // =0xd
	mov	w16, #11                        // =0xb
	adrp	x17, .L_MergedGlobals
	mov	w18, #10                        // =0xa
	movk	x3, #52429
	add	x4, sp, #8
	mov	x5, #4294967296                 // =0x100000000
	mov	w6, #-2147483648                // =0x80000000
	mov	x7, #-9223372036854775808       // =0x8000000000000000
	str	x23, [sp, #32]                  // 8-byte Folded Spill
	stp	x22, x21, [sp, #48]             // 16-byte Folded Spill
	stp	x20, x19, [sp, #64]             // 16-byte Folded Spill
.LBB0_1:                                // =>This Loop Header: Depth=1
                                        //     Child Loop BB0_13 Depth 2
	mov	x0, x11
	cmp	x9, #6
	add	x21, x11, #8
	ldr	x1, [x0], #32
	ldr	x8, [x0, x9, lsl #3]
	csel	w19, w13, w12, lo
	clz	x2, x8
	add	w19, w19, w9
	eor	x1, x1, x2
	rbit	x2, x8
	ldr	x0, [x0, w19, uxtw #3]
	mul	x1, x1, x10
	clz	x2, x2
	eor	x1, x1, x2
	add	w2, w12, w9
	mul	x20, x1, x10
	csel	x1, x9, x2, lo
	add	w2, w2, #1
	ldr	w1, [x21, w1, uxtw #2]
	cmp	x9, #5
	csinc	x2, x2, x9, hs
	clz	w19, w1
	ldr	w2, [x21, w2, uxtw #2]
	eor	x19, x20, x19
	rbit	w20, w1
	mul	x19, x19, x10
	clz	w20, w20
	eor	x19, x19, x20
	add	x20, x0, x8
	mul	x19, x19, x10
	eor	x19, x19, x20
	sub	x20, x8, x0
	mul	x19, x19, x10
	eor	x19, x19, x20
	mul	x20, x0, x8
	mul	x19, x19, x10
	eor	x19, x19, x20
	mul	x19, x19, x10
	cbz	x0, .LBB0_6
// %bb.2:                               //   in Loop: Header=BB0_1 Depth=1
	udiv	x20, x8, x0
	cmp	x8, x7
	eor	x19, x20, x19
	msub	x20, x20, x0, x8
	mul	x19, x19, x10
	eor	x19, x19, x20
	mul	x19, x19, x10
	b.ne	.LBB0_4
// %bb.3:                               //   in Loop: Header=BB0_1 Depth=1
	cmn	x0, #1
	b.eq	.LBB0_7
.LBB0_4:                                //   in Loop: Header=BB0_1 Depth=1
	sdiv	x21, x8, x0
	msub	x20, x21, x0, x8
	eor	x19, x21, x19
	mul	x19, x19, x10
	eor	x19, x19, x20
	sxtw	x20, w2
	mul	x21, x19, x10
	sxtw	x19, w1
	cbnz	w20, .LBB0_8
.LBB0_5:                                //   in Loop: Header=BB0_1 Depth=1
	eor	x21, x21, x14
	mov	w22, #7                         // =0x7
	mul	x21, x21, x10
	eor	x21, x21, #0x6
	b	.LBB0_12
.LBB0_6:                                //   in Loop: Header=BB0_1 Depth=1
	eor	x19, x19, #0x1
	mul	x19, x19, x10
	eor	x19, x19, #0x2
	mul	x19, x19, x10
.LBB0_7:                                //   in Loop: Header=BB0_1 Depth=1
	eor	x19, x19, #0x3
	mov	w20, #4                         // =0x4
	mul	x19, x19, x10
	eor	x19, x19, x20
	sxtw	x20, w2
	mul	x21, x19, x10
	sxtw	x19, w1
	cbz	w20, .LBB0_5
.LBB0_8:                                //   in Loop: Header=BB0_1 Depth=1
	udiv	w22, w19, w2
	cmp	w19, w6
	eor	x21, x21, x22
	msub	w22, w22, w2, w19
	mul	x21, x21, x10
	eor	x21, x21, x22
	b.ne	.LBB0_11
// %bb.9:                               //   in Loop: Header=BB0_1 Depth=1
	cmn	w20, #1
	b.ne	.LBB0_11
// %bb.10:                              //   in Loop: Header=BB0_1 Depth=1
	mov	w22, #7                         // =0x7
	b	.LBB0_12
.LBB0_11:                               //   in Loop: Header=BB0_1 Depth=1
	sdiv	w22, w1, w20
.LBB0_12:                               //   in Loop: Header=BB0_1 Depth=1
	mul	x21, x21, x10
	mov	w22, w22
	cmp	w1, w20
	add	x9, x9, #1
	strb	w18, [sp, #31]
	umulh	x23, x0, x8
	eor	x21, x21, x22
	lsl	x22, x8, x0
	mul	x21, x21, x10
	eor	x21, x21, x22
	lsr	x22, x8, x0
	mul	x21, x21, x10
	eor	x21, x21, x22
	asr	x22, x8, x0
	mul	x21, x21, x10
	eor	x21, x21, x22
	lsl	w22, w19, w0
	mul	x21, x21, x10
	eor	x21, x21, x22
	lsr	w22, w1, w0
	mul	x21, x21, x10
	eor	x21, x21, x22
	asr	w22, w1, w0
	mul	x21, x21, x10
	eor	x21, x21, x22
	rev	x22, x8
	mul	x21, x21, x10
	eor	x21, x21, x8, ror #13
	mul	x21, x21, x10
	eor	x21, x21, x22
	rev	w22, w19
	mul	x21, x21, x10
	eor	x21, x21, x22
	smulh	x22, x0, x8
	mul	x21, x21, x10
	eor	x21, x21, x23
	mul	x21, x21, x10
	eor	x21, x21, x22
	umull	x22, w2, w1
	cset	w1, lo
	mul	x21, x21, x10
	cmp	w19, w2
	cset	w2, lt
	cmp	x8, x0
	cset	w0, lo
	eor	x21, x21, x22
	smull	x22, w20, w19
	cset	w19, lt
	mul	x21, x21, x10
	eor	x21, x21, x22
	mul	x21, x21, x10
	eor	x0, x21, x0
	mul	x0, x0, x10
	eor	x0, x0, x19
	cset	w19, hs
	mul	x0, x0, x10
	eor	x0, x0, x19
	cset	w19, ge
	mul	x0, x0, x10
	eor	x0, x0, x19
	mul	x0, x0, x10
	eor	x0, x0, x1
	csel	x1, x16, x15, eq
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
	str	x1, [x17, :lo12:.L_MergedGlobals]
.LBB0_13:                               //   Parent Loop BB0_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	umulh	x2, x1, x3
	cmp	x1, #9
	add	x8, x8, x5
	lsr	x2, x2, #3
	msub	w19, w2, w18, w1
	orr	w1, w19, #0x30
	strb	w1, [x4, x0]
	sub	x0, x0, #1
	mov	x1, x2
	b.hi	.LBB0_13
// %bb.14:                              //   in Loop: Header=BB0_1 Depth=1
	asr	x2, x8, #32
	add	x8, x4, x0
	mov	w0, #1                          // =0x1
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	cmp	x9, #9
	b.ne	.LBB0_1
// %bb.15:
	ldp	x20, x19, [sp, #64]             // 16-byte Folded Reload
	mov	w0, wzr
	ldp	x22, x21, [sp, #48]             // 16-byte Folded Reload
	ldr	x23, [sp, #32]                  // 8-byte Folded Reload
	add	sp, sp, #80
	ret
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
                                        // -- End function
	.type	.L_MergedGlobals,@object        // @_MergedGlobals
	.data
	.p2align	3, 0x0
.L_MergedGlobals:
	.xword	1469598103934665603             // 0x14650fb0739d0383
	.word	0                               // 0x0
	.word	1                               // 0x1
	.word	2147483648                      // 0x80000000
	.word	305419896                       // 0x12345678
	.word	61680                           // 0xf0f0
	.word	4294967295                      // 0xffffffff
	.xword	0                               // 0x0
	.xword	1                               // 0x1
	.xword	7                               // 0x7
	.xword	-9223372036854775808            // 0x8000000000000000
	.xword	-81985529216486896              // 0xfedcba9876543210
	.xword	67553994410561280               // 0xf0000000000f00
	.xword	4294967295                      // 0xffffffff
	.xword	-1                              // 0xffffffffffffffff
	.xword	1000000007                      // 0x3b9aca07
	.size	.L_MergedGlobals, 104

.set h, .L_MergedGlobals
	.size	h, 8
.set small, .L_MergedGlobals+8
	.size	small, 24
.set values, .L_MergedGlobals+32
	.size	values, 72
	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym .L_MergedGlobals
