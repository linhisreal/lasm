# exit: 0
	.text
	.file	"jumps.c"
	.globl	main                            // -- Begin function main
	.p2align	2
	.type	main,@function
main:                                   // @main
// %bb.0:
	sub	sp, sp, #112
	stp	x29, x30, [sp, #32]             // 16-byte Folded Spill
	add	x29, sp, #32
	mov	w8, #80                         // =0x50
	str	x25, [sp, #48]                  // 8-byte Folded Spill
	stp	x24, x23, [sp, #64]             // 16-byte Folded Spill
	stp	x22, x21, [sp, #80]             // 16-byte Folded Spill
	stp	x20, x19, [sp, #96]             // 16-byte Folded Spill
	str	w8, [x29, #28]
	ldr	w8, [x29, #28]
	cmp	w8, #1
	b.lt	.LBB0_7
// %bb.1:
	mov	w20, #61681                     // =0xf0f1
	mov	x23, #-3689348814741910324      // =0xcccccccccccccccc
	mov	w19, wzr
	mov	w9, #1                          // =0x1
	movk	w20, #61680, lsl #16
	mov	w21, #7                         // =0x7
	mov	w22, #10                        // =0xa
	movk	x23, #52429
	add	x24, sp, #8
	mov	x25, #4294967296                // =0x100000000
	b	.LBB0_3
.LBB0_2:                                //   in Loop: Header=BB0_3 Depth=1
	ldr	w8, [x29, #28]
	add	w19, w19, #1
	cmp	w19, w8
	b.ge	.LBB0_7
.LBB0_3:                                // =>This Loop Header: Depth=1
                                        //     Child Loop BB0_5 Depth 2
	umull	x8, w19, w20
	mov	x1, x9
	lsr	x8, x8, #36
	add	w8, w8, w8, lsl #4
	sub	w0, w19, w8
	bl	step
	bics	wzr, w21, w19
	mov	x9, x0
	b.ne	.LBB0_2
// %bb.4:                               //   in Loop: Header=BB0_3 Depth=1
	mov	x8, #4294967296                 // =0x100000000
	mov	w10, #22                        // =0x16
	mov	x11, x9
	strb	w22, [sp, #31]
.LBB0_5:                                //   Parent Loop BB0_3 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	umulh	x12, x11, x23
	cmp	x11, #9
	add	x8, x8, x25
	lsr	x12, x12, #3
	msub	w13, w12, w22, w11
	orr	w11, w13, #0x30
	strb	w11, [x24, x10]
	sub	x10, x10, #1
	mov	x11, x12
	b.hi	.LBB0_5
// %bb.6:                               //   in Loop: Header=BB0_3 Depth=1
	asr	x2, x8, #32
	add	x8, x24, x10
	mov	w0, #1                          // =0x1
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	b	.LBB0_2
.LBB0_7:
	ldp	x20, x19, [sp, #96]             // 16-byte Folded Reload
	mov	w0, wzr
	ldp	x22, x21, [sp, #80]             // 16-byte Folded Reload
	ldr	x25, [sp, #48]                  // 8-byte Folded Reload
	ldp	x24, x23, [sp, #64]             // 16-byte Folded Reload
	ldp	x29, x30, [sp, #32]             // 16-byte Folded Reload
	add	sp, sp, #112
	ret
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
                                        // -- End function
	.p2align	2                               // -- Begin function step
	.type	step,@function
step:                                   // @step
// %bb.0:
	mov	w8, w0
	cmp	w0, #15
	mov	x0, x1
	b.hi	.LBB1_10
// %bb.1:
	mov	w8, w8
	adrp	x9, .LJTI1_0
	add	x9, x9, :lo12:.LJTI1_0
	adr	x10, .LBB1_2
	ldrb	w11, [x9, x8]
	add	x10, x10, x11, lsl #2
	br	x10
.LBB1_2:
	add	x0, x0, #7
	ret
.LBB1_3:
	lsl	x8, x0, #3
	sub	x0, x8, x0
	ret
.LBB1_4:
	and	x0, x0, #0xfff
	ret
.LBB1_5:
	sub	x0, x0, #11
	ret
.LBB1_6:
	add	x0, x0, #1234
	ret
.LBB1_7:
	orr	x0, x0, #0x100
	ret
.LBB1_8:
	mov	w8, #85                         // =0x55
	eor	x0, x0, x8
	ret
.LBB1_9:
	sub	x0, x0, x0, lsr #4
.LBB1_10:
	ret
.LBB1_11:
	lsr	x0, x0, #1
	ret
.LBB1_12:
	mov	x9, #63439                      // =0xf7cf
	lsr	x8, x0, #3
	movk	x9, #58195, lsl #16
	movk	x9, #39845, lsl #32
	movk	x9, #8388, lsl #48
	umulh	x8, x8, x9
	mov	w9, #1000                       // =0x3e8
	lsr	x8, x8, #4
	msub	x0, x8, x9, x0
	ret
.LBB1_13:
	add	x0, x0, x0, lsl #1
	ret
.LBB1_14:
	lsl	x0, x0, #2
	ret
.LBB1_15:
	lsr	x8, x0, #2
	add	x0, x8, #99
	ret
.LBB1_16:
	mvn	w8, w0
	and	x0, x8, #0xffff
	ret
.LBB1_17:
	add	x8, x0, x0, lsl #2
	add	x0, x8, #1
	ret
.LBB1_18:
	add	x0, x0, x0, lsr #3
	ret
.Lfunc_end1:
	.size	step, .Lfunc_end1-step
	.section	.rodata,"a",@progbits
.LJTI1_0:
	.byte	(.LBB1_2-.LBB1_2)>>2
	.byte	(.LBB1_13-.LBB1_2)>>2
	.byte	(.LBB1_8-.LBB1_2)>>2
	.byte	(.LBB1_11-.LBB1_2)>>2
	.byte	(.LBB1_5-.LBB1_2)>>2
	.byte	(.LBB1_14-.LBB1_2)>>2
	.byte	(.LBB1_16-.LBB1_2)>>2
	.byte	(.LBB1_12-.LBB1_2)>>2
	.byte	(.LBB1_18-.LBB1_2)>>2
	.byte	(.LBB1_7-.LBB1_2)>>2
	.byte	(.LBB1_17-.LBB1_2)>>2
	.byte	(.LBB1_4-.LBB1_2)>>2
	.byte	(.LBB1_6-.LBB1_2)>>2
	.byte	(.LBB1_15-.LBB1_2)>>2
	.byte	(.LBB1_3-.LBB1_2)>>2
	.byte	(.LBB1_9-.LBB1_2)>>2
                                        // -- End function
	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
