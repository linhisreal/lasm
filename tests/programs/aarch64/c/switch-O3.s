# exit: 0
	.text
	.file	"switch.c"
	.globl	main                            // -- Begin function main
	.p2align	2
	.type	main,@function
main:                                   // @main
// %bb.0:
	sub	sp, sp, #32
	mov	w8, #8                          // =0x8
	str	w8, [sp, #4]
	ldr	w8, [sp, #4]
	cmp	w8, #1
	b.lt	.LBB0_22
// %bb.1:
	mov	x12, #-3689348814741910324      // =0xcccccccccccccccc
	mov	w9, wzr
	mov	x10, xzr
	mov	w11, #10                        // =0xa
	movk	x12, #52429
	add	x13, sp, #8
	mov	x14, #4294967296                // =0x100000000
.LBB0_2:                                // =>This Loop Header: Depth=1
                                        //     Child Loop BB0_20 Depth 2
	cmp	w9, #2
	b.le	.LBB0_7
// %bb.3:                               //   in Loop: Header=BB0_2 Depth=1
	cmp	w9, #4
	b.gt	.LBB0_11
// %bb.4:                               //   in Loop: Header=BB0_2 Depth=1
	cmp	w9, #3
	b.eq	.LBB0_16
// %bb.5:                               //   in Loop: Header=BB0_2 Depth=1
	cmp	w9, #4
	b.ne	.LBB0_15
// %bb.6:                               //   in Loop: Header=BB0_2 Depth=1
	mov	w8, #59                         // =0x3b
	b	.LBB0_19
.LBB0_7:                                //   in Loop: Header=BB0_2 Depth=1
	cbz	w9, .LBB0_14
// %bb.8:                               //   in Loop: Header=BB0_2 Depth=1
	cmp	w9, #1
	b.eq	.LBB0_18
// %bb.9:                               //   in Loop: Header=BB0_2 Depth=1
	cmp	w9, #2
	b.ne	.LBB0_15
// %bb.10:                              //   in Loop: Header=BB0_2 Depth=1
	mov	w8, #37                         // =0x25
	b	.LBB0_19
.LBB0_11:                               //   in Loop: Header=BB0_2 Depth=1
	cmp	w9, #5
	b.eq	.LBB0_17
// %bb.12:                              //   in Loop: Header=BB0_2 Depth=1
	cmp	w9, #6
	b.ne	.LBB0_15
// %bb.13:                              //   in Loop: Header=BB0_2 Depth=1
	mov	w8, #73                         // =0x49
	b	.LBB0_19
.LBB0_14:                               //   in Loop: Header=BB0_2 Depth=1
	mov	w8, #11                         // =0xb
	b	.LBB0_19
.LBB0_15:                               //   in Loop: Header=BB0_2 Depth=1
	mov	x8, #-1                         // =0xffffffffffffffff
	b	.LBB0_19
.LBB0_16:                               //   in Loop: Header=BB0_2 Depth=1
	mov	w8, #41                         // =0x29
	b	.LBB0_19
.LBB0_17:                               //   in Loop: Header=BB0_2 Depth=1
	mov	w8, #67                         // =0x43
	b	.LBB0_19
.LBB0_18:                               //   in Loop: Header=BB0_2 Depth=1
	mov	w8, #23                         // =0x17
.LBB0_19:                               //   in Loop: Header=BB0_2 Depth=1
	add	x10, x8, x10
	mov	x8, #4294967296                 // =0x100000000
	mov	w15, #22                        // =0x16
	mov	x16, x10
	strb	w11, [sp, #31]
.LBB0_20:                               //   Parent Loop BB0_2 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	umulh	x17, x16, x12
	cmp	x16, #9
	add	x8, x8, x14
	lsr	x17, x17, #3
	msub	w18, w17, w11, w16
	orr	w16, w18, #0x30
	strb	w16, [x13, x15]
	sub	x15, x15, #1
	mov	x16, x17
	b.hi	.LBB0_20
// %bb.21:                              //   in Loop: Header=BB0_2 Depth=1
	asr	x2, x8, #32
	add	x8, x13, x15
	mov	w0, #1                          // =0x1
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	ldr	w8, [sp, #4]
	add	w9, w9, #1
	cmp	w9, w8
	b.lt	.LBB0_2
.LBB0_22:
	mov	w0, wzr
	add	sp, sp, #32
	ret
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
                                        // -- End function
	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
