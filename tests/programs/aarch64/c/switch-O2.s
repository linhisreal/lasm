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
	b.lt	.LBB0_8
// %bb.1:
	mov	x13, #-3689348814741910324      // =0xcccccccccccccccc
	mov	x9, xzr
	mov	x10, xzr
	mov	w11, #10                        // =0xa
	adrp	x12, .Lswitch.table.main
	add	x12, x12, :lo12:.Lswitch.table.main
	movk	x13, #52429
	add	x14, sp, #8
	mov	x15, #4294967296                // =0x100000000
.LBB0_2:                                // =>This Loop Header: Depth=1
                                        //     Child Loop BB0_6 Depth 2
	cmp	x9, #6
	b.hi	.LBB0_4
// %bb.3:                               //   in Loop: Header=BB0_2 Depth=1
	ldr	x8, [x12, x9, lsl #3]
	b	.LBB0_5
.LBB0_4:                                //   in Loop: Header=BB0_2 Depth=1
	mov	x8, #-1                         // =0xffffffffffffffff
.LBB0_5:                                //   in Loop: Header=BB0_2 Depth=1
	add	x10, x8, x10
	mov	x8, #4294967296                 // =0x100000000
	mov	w16, #22                        // =0x16
	mov	x17, x10
	strb	w11, [sp, #31]
.LBB0_6:                                //   Parent Loop BB0_2 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	umulh	x18, x17, x13
	cmp	x17, #9
	add	x8, x8, x15
	lsr	x18, x18, #3
	msub	w0, w18, w11, w17
	orr	w17, w0, #0x30
	strb	w17, [x14, x16]
	sub	x16, x16, #1
	mov	x17, x18
	b.hi	.LBB0_6
// %bb.7:                               //   in Loop: Header=BB0_2 Depth=1
	asr	x2, x8, #32
	add	x8, x14, x16
	mov	w0, #1                          // =0x1
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	ldr	w8, [sp, #4]
	add	x9, x9, #1
	cmp	w9, w8
	b.lt	.LBB0_2
.LBB0_8:
	mov	w0, wzr
	add	sp, sp, #32
	ret
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
                                        // -- End function
	.type	.Lswitch.table.main,@object     // @switch.table.main
	.section	.rodata,"a",@progbits
	.p2align	3, 0x0
.Lswitch.table.main:
	.xword	11                              // 0xb
	.xword	23                              // 0x17
	.xword	37                              // 0x25
	.xword	41                              // 0x29
	.xword	59                              // 0x3b
	.xword	67                              // 0x43
	.xword	73                              // 0x49
	.size	.Lswitch.table.main, 56

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
