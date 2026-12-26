	.text
	.file	"sanitize.c"
	.globl	takes                           // -- Begin function takes
	.p2align	2
	.type	takes,@function
	.word	3238382334                      // 0xc105cafe
	.word	1116732398                      // 0x428ffbee
takes:                                  // @takes
	.cfi_startproc
// %bb.0:
	stp	x29, x30, [sp, #-32]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 32
	stp	x20, x19, [sp, #16]             // 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 32
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w30, -24
	.cfi_offset w29, -32
	hint	#7
	adrp	x20, takes
	add	x20, x20, :lo12:takes
	mov	x0, x20
	mov	x1, x30
	mov	x19, x30
	bl	__cyg_profile_func_enter
	mov	x0, x20
	mov	x1, x19
	bl	__cyg_profile_func_exit
	mov	w0, #1                          // =0x1
	.cfi_def_cfa wsp, 32
	ldp	x20, x19, [sp, #16]             // 16-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end0:
	.size	takes, .Lfunc_end0-takes
	.cfi_endproc
                                        // -- End function
	.globl	gives                           // -- Begin function gives
	.p2align	2
	.type	gives,@function
	.word	3238382334                      // 0xc105cafe
	.word	3703869658                      // 0xdcc490da
gives:                                  // @gives
	.cfi_startproc
// %bb.0:
	stp	x29, x30, [sp, #-32]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 32
	stp	x20, x19, [sp, #16]             // 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 32
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w30, -24
	.cfi_offset w29, -32
	.cfi_remember_state
	hint	#7
	mov	x19, x0
	adrp	x0, gives
	add	x0, x0, :lo12:gives
	mov	x1, x30
	mov	x20, x30
	bl	__cyg_profile_func_enter
	cbz	x19, .LBB1_2
.LBB1_1:
	adrp	x0, gives
	add	x0, x0, :lo12:gives
	mov	x1, x20
	bl	__cyg_profile_func_exit
	mov	x0, x19
	.cfi_def_cfa wsp, 32
	ldp	x20, x19, [sp, #16]             // 16-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB1_2:
	.cfi_restore_state
	adrp	x0, .L__unnamed_1
	add	x0, x0, :lo12:.L__unnamed_1
	adrp	x1, .L__unnamed_2
	add	x1, x1, :lo12:.L__unnamed_2
	bl	__ubsan_handle_nonnull_return_v1
	b	.LBB1_1
.Lfunc_end1:
	.size	gives, .Lfunc_end1-gives
	.cfi_endproc
                                        // -- End function
	.globl	beyond                          // -- Begin function beyond
	.p2align	2
	.type	beyond,@function
	.word	3238382334                      // 0xc105cafe
	.word	2306562238                      // 0x897b58be
beyond:                                 // @beyond
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #48
	.cfi_def_cfa_offset 48
	stp	x29, x30, [sp, #16]             // 16-byte Folded Spill
	stp	x20, x19, [sp, #32]             // 16-byte Folded Spill
	add	x29, sp, #16
	.cfi_def_cfa w29, 32
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w30, -24
	.cfi_offset w29, -32
	.cfi_remember_state
	hint	#7
	mov	w20, w0
	adrp	x0, beyond
	add	x0, x0, :lo12:beyond
	mov	x1, x30
	mov	x19, x30
	bl	__cyg_profile_func_enter
	sxtw	x8, w20
	cmp	w20, #4
	b.hs	.LBB2_4
.LBB2_1:
	adrp	x9, numbers
	add	x9, x9, :lo12:numbers
	adds	x2, x9, x8, lsl #2
	cset	w10, hs
	cmp	x2, x9
	cset	w11, hs
	cmp	w20, #0
	csel	w10, w10, w11, lt
	cbz	x2, .LBB2_5
// %bb.2:
	tbz	w10, #0, .LBB2_5
.LBB2_3:
	ldrsw	x8, [x9, x8, lsl #2]
	adrp	x9, result
	adrp	x0, beyond
	add	x0, x0, :lo12:beyond
	mov	x1, x19
	str	x8, [x9, :lo12:result]
	.cfi_def_cfa wsp, 48
	ldp	x20, x19, [sp, #32]             // 16-byte Folded Reload
	ldp	x29, x30, [sp, #16]             // 16-byte Folded Reload
	add	sp, sp, #48
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w30
	.cfi_restore w29
	b	__cyg_profile_func_exit
.LBB2_4:
	.cfi_restore_state
	mov	w1, w20
	adrp	x0, .L__unnamed_3
	add	x0, x0, :lo12:.L__unnamed_3
	str	x8, [sp, #8]                    // 8-byte Folded Spill
	bl	__ubsan_handle_out_of_bounds
	ldr	x8, [sp, #8]                    // 8-byte Folded Reload
	b	.LBB2_1
.LBB2_5:
	adrp	x0, .L__unnamed_4
	add	x0, x0, :lo12:.L__unnamed_4
	adrp	x1, numbers
	add	x1, x1, :lo12:numbers
	mov	x20, x8
	bl	__ubsan_handle_pointer_overflow
	adrp	x9, numbers
	add	x9, x9, :lo12:numbers
	mov	x8, x20
	b	.LBB2_3
.Lfunc_end2:
	.size	beyond, .Lfunc_end2-beyond
	.cfi_endproc
                                        // -- End function
	.globl	main                            // -- Begin function main
	.p2align	2
	.type	main,@function
	.word	3238382334                      // 0xc105cafe
	.word	901845932                       // 0x35c113ac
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
	.cfi_remember_state
	sub	sp, sp, #304
	hint	#7
	adrp	x0, main
	add	x0, x0, :lo12:main
	mov	x19, sp
	mov	x1, x30
	mov	x28, x30
	bl	__cyg_profile_func_enter
	sub	x0, x29, #16
	sub	x20, x29, #16
	bl	pipe
	cmn	x20, #4
	b.eq	.LBB3_73
// %bb.1:
	ldur	w0, [x29, #-12]
	mov	w1, #2                          // =0x2
	bl	dup2
.LBB3_2:
	ldur	w0, [x29, #-12]
	bl	close
	adrp	x8, zero
	adrp	x22, most
	ldr	w24, [x8, :lo12:zero]
	ldr	w1, [x22, :lo12:most]
	adds	w21, w1, #1
	b.vs	.LBB3_74
.LBB3_3:
	sxtw	x8, w21
	adrp	x23, result
	adrp	x25, minus
	str	x8, [x23, :lo12:result]
	ldr	w1, [x25, :lo12:minus]
	ldr	w2, [x22, :lo12:most]
	smull	x20, w1, w2
	cmp	x20, w20, sxtw
	b.ne	.LBB3_75
.LBB3_4:
                                        // kill: def $w20 killed $w20 killed $x20 def $x20
	sxtw	x8, w20
	adrp	x21, least
	str	x8, [x23, :lo12:result]
	ldr	w1, [x21, :lo12:least]
	subs	w26, w1, #1
	b.vs	.LBB3_76
.LBB3_5:
	sxtw	x8, w26
	str	x8, [x23, :lo12:result]
	ldr	w1, [x21, :lo12:least]
	negs	w20, w1
	b.vs	.LBB3_77
.LBB3_6:
	sxtw	x8, w20
	adrp	x26, forty
	str	x8, [x23, :lo12:result]
	ldr	w21, [x26, :lo12:forty]
	cmp	w21, #31
	b.hs	.LBB3_78
.LBB3_7:
	mov	w27, #1                         // =0x1
	lsl	w8, w27, w21
	sxtw	x8, w8
	str	x8, [x23, :lo12:result]
	ldr	w21, [x25, :lo12:minus]
	cmp	w21, #31
	b.hs	.LBB3_79
.LBB3_8:
	lsl	w8, w27, w21
	sxtw	x8, w8
	str	x8, [x23, :lo12:result]
	ldr	w21, [x25, :lo12:minus]
	ubfx	x8, x21, #29, #3
	cbnz	w8, .LBB3_80
.LBB3_9:
	lsl	w8, w21, #2
	sxtw	x8, w8
	str	x8, [x23, :lo12:result]
	ldr	w21, [x22, :lo12:most]
	ubfx	x8, x21, #30, #2
	cbnz	w8, .LBB3_81
.LBB3_10:
	lsl	w8, w21, #1
	sxtw	x8, w8
	str	x8, [x23, :lo12:result]
	adrp	x8, wide
	ldr	x21, [x8, :lo12:wide]
	ldr	w1, [x26, :lo12:forty]
	mov	w8, #1073741824                 // =0x40000000
	lsl	w22, w1, #1
	cmn	w1, w8
	b.mi	.LBB3_82
// %bb.11:
	cmp	w22, #64
	b.hs	.LBB3_83
.LBB3_12:
	lsr	x8, x21, x22
	str	x8, [x23, :lo12:result]
	adrp	x8, lowest
	ldr	x1, [x8, :lo12:lowest]
	subs	x21, x1, #1
	b.vs	.LBB3_84
.LBB3_13:
	str	x21, [x23, :lo12:result]
	adrp	x25, five
	ldr	w0, [x25, :lo12:five]
	bl	beyond
	ldr	w0, [x25, :lo12:five]
	bl	beyond
	ldr	w1, [x25, :lo12:five]
	subs	w22, w1, #5
	b.vs	.LBB3_85
// %bb.14:
	adds	w21, w22, #1
	b.vs	.LBB3_86
.LBB3_15:
	lsl	x22, x21, #2
	cmp	w21, #1
	b.lt	.LBB3_87
// %bb.16:
	mov	x8, sp
	add	x9, x22, #15
	str	x8, [x19, #8]                   // 8-byte Folded Spill
	mov	x8, sp
	and	x9, x9, #0x7fffffff0
	sub	x22, x8, x9
	mov	sp, x22
.LBB3_17:
	mov	w8, #1                          // =0x1
	str	w8, [x22]
	ldr	w1, [x25, :lo12:five]
	subs	w20, w1, #6
	b.vs	.LBB3_89
// %bb.18:
	tbz	w20, #31, .LBB3_21
.LBB3_19:
	ldr	w1, [x25, :lo12:five]
	subs	w21, w1, #5
	b.vs	.LBB3_93
// %bb.20:
	cmp	w21, #0
	b.le	.LBB3_94
.LBB3_21:
	adrp	x8, bytes
	mov	w9, #2                          // =0x2
	adrp	x0, .L__unnamed_5
	add	x0, x0, :lo12:.L__unnamed_5
	mov	w1, #2                          // =0x2
	strb	w9, [x8, :lo12:bytes]
	bl	__ubsan_handle_load_invalid_value
	str	xzr, [x23, :lo12:result]
	adrp	x8, huge
	ldr	d0, [x8, :lo12:huge]
	mov	x8, #2097152                    // =0x200000
	movk	x8, #49632, lsl #48
	fmov	d1, x8
	fcmp	d0, d1
	b.le	.LBB3_91
// %bb.22:
	mov	x8, #4746794007248502784        // =0x41e0000000000000
	fmov	d1, x8
	fcmp	d0, d1
	b.pl	.LBB3_91
.LBB3_23:
	fcvtzs	w8, d0
	sxtw	x8, w8
	str	x8, [x23, :lo12:result]
	adrp	x8, odd
	ldr	d0, [x8, :lo12:odd]
	mov	x8, #1                          // =0x1
	movk	x8, #50144, lsl #48
	fmov	d1, x8
	fcmp	d0, d1
	b.le	.LBB3_92
// %bb.24:
	mov	x8, #4890909195324358656        // =0x43e0000000000000
	fmov	d1, x8
	fcmp	d0, d1
	b.pl	.LBB3_92
.LBB3_25:
	fcvtzs	x8, d0
	str	x8, [x23, :lo12:result]
	cbz	w24, .LBB3_90
// %bb.26:
	adrp	x21, takes
	add	x21, x21, :lo12:takes
	mov	x1, x28
	mov	x0, x21
	bl	__cyg_profile_func_enter
	mov	x0, x21
	mov	x1, x28
	bl	__cyg_profile_func_exit
	mov	w8, #1                          // =0x1
	adrp	x0, gives
	add	x0, x0, :lo12:gives
	mov	x1, x28
	str	x8, [x23, :lo12:result]
	bl	__cyg_profile_func_enter
.LBB3_27:
	adrp	x0, gives
	add	x0, x0, :lo12:gives
	mov	x1, x28
	str	x28, [x19, #16]                 // 8-byte Folded Spill
	bl	__cyg_profile_func_exit
	mov	w8, #1                          // =0x1
	mov	w0, #1                          // =0x1
	mov	w1, #2                          // =0x2
	str	x8, [x23, :lo12:result]
	bl	dup2
	ldur	w0, [x29, #-16]
	sub	x1, x29, #20
	mov	w2, #1                          // =0x1
	bl	read
	cmp	x0, #1
	b.ne	.LBB3_72
// %bb.28:
	mov	w22, wzr
	mov	w24, wzr
	mov	w28, #1                         // =0x1
	adrp	x23, .L.str
	add	x23, x23, :lo12:.L.str
	add	x21, x19, #28
	b	.LBB3_32
.LBB3_29:                               //   in Loop: Header=BB3_32 Depth=1
	cmp	w25, #58
	cset	w24, eq
.LBB3_30:                               //   in Loop: Header=BB3_32 Depth=1
	mov	w26, w28
.LBB3_31:                               //   in Loop: Header=BB3_32 Depth=1
	ldur	w0, [x29, #-16]
	sub	x1, x29, #20
	mov	w2, #1                          // =0x1
	bl	read
	cmp	x0, #1
	mov	w28, w26
	b.ne	.LBB3_72
.LBB3_32:                               // =>This Inner Loop Header: Depth=1
	ldurb	w25, [x29, #-20]
	cmp	w25, #10
	b.ne	.LBB3_39
// %bb.33:                              //   in Loop: Header=BB3_32 Depth=1
	cmp	w22, #256
	b.hs	.LBB3_47
.LBB3_34:                               //   in Loop: Header=BB3_32 Depth=1
	sxtw	x25, w22
	adds	x2, x25, x21
	cset	w8, hs
	cmp	x2, x21
	cset	w9, hs
	cmp	w22, #0
	csel	w8, w8, w9, lt
	cbz	x2, .LBB3_48
// %bb.35:                              //   in Loop: Header=BB3_32 Depth=1
	tbz	w8, #0, .LBB3_48
.LBB3_36:                               //   in Loop: Header=BB3_32 Depth=1
	mov	w24, wzr
	mov	w26, #1                         // =0x1
	strb	wzr, [x21, x25]
	cbz	w22, .LBB3_46
// %bb.37:                              //   in Loop: Header=BB3_32 Depth=1
	mov	w22, w24
	cbz	w28, .LBB3_31
// %bb.38:                              //   in Loop: Header=BB3_32 Depth=1
	add	x0, x19, #28
	bl	puts
	mov	w24, wzr
	mov	w22, wzr
	b	.LBB3_31
.LBB3_39:                               //   in Loop: Header=BB3_32 Depth=1
	tbnz	w24, #31, .LBB3_30
// %bb.40:                              //   in Loop: Header=BB3_32 Depth=1
	mov	w26, w24
	adds	x27, x26, x23
	b.hs	.LBB3_49
// %bb.41:                              //   in Loop: Header=BB3_32 Depth=1
	ldrb	w20, [x23, x26]
	cbz	w20, .LBB3_50
.LBB3_42:                               //   in Loop: Header=BB3_32 Depth=1
	cmp	x27, x23
	b.lo	.LBB3_64
// %bb.43:                              //   in Loop: Header=BB3_32 Depth=1
	cmp	w25, w20
	b.ne	.LBB3_29
.LBB3_44:                               //   in Loop: Header=BB3_32 Depth=1
	adds	w24, w24, #1
	b.vc	.LBB3_30
// %bb.45:                              //   in Loop: Header=BB3_32 Depth=1
	adrp	x0, .L__unnamed_6
	add	x0, x0, :lo12:.L__unnamed_6
	mov	x1, x26
	mov	w2, #1                          // =0x1
	bl	__ubsan_handle_add_overflow
	b	.LBB3_30
.LBB3_46:                               //   in Loop: Header=BB3_32 Depth=1
	mov	w22, w24
	b	.LBB3_31
.LBB3_47:                               //   in Loop: Header=BB3_32 Depth=1
	mov	w1, w22
	adrp	x0, .L__unnamed_7
	add	x0, x0, :lo12:.L__unnamed_7
	bl	__ubsan_handle_out_of_bounds
	b	.LBB3_34
.LBB3_48:                               //   in Loop: Header=BB3_32 Depth=1
	add	x1, x19, #28
	adrp	x0, .L__unnamed_8
	add	x0, x0, :lo12:.L__unnamed_8
	bl	__ubsan_handle_pointer_overflow
	b	.LBB3_36
.LBB3_49:                               //   in Loop: Header=BB3_32 Depth=1
	adrp	x0, .L__unnamed_9
	add	x0, x0, :lo12:.L__unnamed_9
	mov	x1, x23
	mov	x2, x27
	bl	__ubsan_handle_pointer_overflow
	ldrb	w20, [x23, x26]
	cbnz	w20, .LBB3_42
.LBB3_50:                               //   in Loop: Header=BB3_32 Depth=1
	cbz	w28, .LBB3_57
// %bb.51:                              //   in Loop: Header=BB3_32 Depth=1
	cmp	w25, #120
	b.ne	.LBB3_57
// %bb.52:                              //   in Loop: Header=BB3_32 Depth=1
	subs	w26, w22, #1
	b.vs	.LBB3_68
// %bb.53:                              //   in Loop: Header=BB3_32 Depth=1
	cmp	w26, #256
	b.hs	.LBB3_69
.LBB3_54:                               //   in Loop: Header=BB3_32 Depth=1
	sxtw	x27, w26
	adds	x2, x27, x21
	cset	w8, hs
	cmp	x2, x21
	cset	w9, hs
	cmp	w26, #0
	csel	w8, w8, w9, lt
	cbz	x2, .LBB3_70
// %bb.55:                              //   in Loop: Header=BB3_32 Depth=1
	tbz	w8, #0, .LBB3_70
.LBB3_56:                               //   in Loop: Header=BB3_32 Depth=1
	ldrb	w8, [x21, x27]
	cmp	w8, #48
	cset	w26, ne
	b	.LBB3_59
.LBB3_57:                               //   in Loop: Header=BB3_32 Depth=1
	cmp	w28, #0
	cset	w26, ne
	cmp	w25, #39
	b.ne	.LBB3_59
// %bb.58:                              //   in Loop: Header=BB3_32 Depth=1
	mov	w24, #-1                        // =0xffffffff
	b	.LBB3_31
.LBB3_59:                               //   in Loop: Header=BB3_32 Depth=1
	adds	w27, w22, #1
	b.vs	.LBB3_65
// %bb.60:                              //   in Loop: Header=BB3_32 Depth=1
	mov	w8, w22
	cmp	w22, #256
	sxtw	x28, w8
	b.hs	.LBB3_71
.LBB3_61:                               //   in Loop: Header=BB3_32 Depth=1
	adds	x2, x28, x21
	cset	w8, hs
	cmp	x2, x21
	cset	w9, hs
	cmp	w22, #0
	csel	w8, w8, w9, lt
	cbz	x2, .LBB3_67
// %bb.62:                              //   in Loop: Header=BB3_32 Depth=1
	tbz	w8, #0, .LBB3_67
.LBB3_63:                               //   in Loop: Header=BB3_32 Depth=1
	strb	w25, [x21, x28]
	mov	w22, w27
	b	.LBB3_31
.LBB3_64:                               //   in Loop: Header=BB3_32 Depth=1
	adrp	x0, .L__unnamed_10
	add	x0, x0, :lo12:.L__unnamed_10
	mov	x1, x23
	mov	x2, x27
	bl	__ubsan_handle_pointer_overflow
	cmp	w25, w20
	b.ne	.LBB3_29
	b	.LBB3_44
.LBB3_65:                               //   in Loop: Header=BB3_32 Depth=1
	mov	w1, w22
	adrp	x0, .L__unnamed_11
	add	x0, x0, :lo12:.L__unnamed_11
	mov	w2, #1                          // =0x1
	bl	__ubsan_handle_add_overflow
	mov	w1, #2147483647                 // =0x7fffffff
	mov	w28, #2147483647                // =0x7fffffff
.LBB3_66:                               //   in Loop: Header=BB3_32 Depth=1
	adrp	x0, .L__unnamed_12
	add	x0, x0, :lo12:.L__unnamed_12
	bl	__ubsan_handle_out_of_bounds
	b	.LBB3_61
.LBB3_67:                               //   in Loop: Header=BB3_32 Depth=1
	add	x1, x19, #28
	adrp	x0, .L__unnamed_13
	add	x0, x0, :lo12:.L__unnamed_13
	bl	__ubsan_handle_pointer_overflow
	b	.LBB3_63
.LBB3_68:                               //   in Loop: Header=BB3_32 Depth=1
	mov	w1, w22
	adrp	x0, .L__unnamed_14
	add	x0, x0, :lo12:.L__unnamed_14
	mov	w2, #1                          // =0x1
	bl	__ubsan_handle_sub_overflow
	cmp	w26, #256
	b.lo	.LBB3_54
.LBB3_69:                               //   in Loop: Header=BB3_32 Depth=1
	adrp	x0, .L__unnamed_15
	add	x0, x0, :lo12:.L__unnamed_15
	mov	x1, x26
	bl	__ubsan_handle_out_of_bounds
	b	.LBB3_54
.LBB3_70:                               //   in Loop: Header=BB3_32 Depth=1
	add	x1, x19, #28
	adrp	x0, .L__unnamed_16
	add	x0, x0, :lo12:.L__unnamed_16
	bl	__ubsan_handle_pointer_overflow
	b	.LBB3_56
.LBB3_71:                               //   in Loop: Header=BB3_32 Depth=1
	mov	w1, w22
	b	.LBB3_66
.LBB3_72:
	ldp	x8, x1, [x19, #8]               // 16-byte Folded Reload
	mov	sp, x8
	adrp	x0, main
	add	x0, x0, :lo12:main
	bl	__cyg_profile_func_exit
	mov	w0, wzr
	mov	sp, x29
	.cfi_def_cfa wsp, 96
	ldp	x20, x19, [sp, #80]             // 16-byte Folded Reload
	ldp	x22, x21, [sp, #64]             // 16-byte Folded Reload
	ldp	x24, x23, [sp, #48]             // 16-byte Folded Reload
	ldp	x26, x25, [sp, #32]             // 16-byte Folded Reload
	ldp	x28, x27, [sp, #16]             // 16-byte Folded Reload
	ldp	x29, x30, [sp], #96             // 16-byte Folded Reload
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
	ret
.LBB3_73:
	.cfi_restore_state
	adrp	x0, .L__unnamed_17
	add	x0, x0, :lo12:.L__unnamed_17
	mov	x1, #-4                         // =0xfffffffffffffffc
	mov	x2, xzr
	bl	__ubsan_handle_pointer_overflow
	ldur	w0, [x29, #-12]
	mov	w1, #2                          // =0x2
	bl	dup2
	adrp	x0, .L__unnamed_18
	add	x0, x0, :lo12:.L__unnamed_18
	mov	x1, #-4                         // =0xfffffffffffffffc
	mov	x2, xzr
	bl	__ubsan_handle_pointer_overflow
	b	.LBB3_2
.LBB3_74:
	adrp	x0, .L__unnamed_19
	add	x0, x0, :lo12:.L__unnamed_19
	mov	w2, #1                          // =0x1
	bl	__ubsan_handle_add_overflow
	b	.LBB3_3
.LBB3_75:
	adrp	x0, .L__unnamed_20
	add	x0, x0, :lo12:.L__unnamed_20
	bl	__ubsan_handle_mul_overflow
	b	.LBB3_4
.LBB3_76:
	adrp	x0, .L__unnamed_21
	add	x0, x0, :lo12:.L__unnamed_21
	mov	w2, #1                          // =0x1
	bl	__ubsan_handle_sub_overflow
	b	.LBB3_5
.LBB3_77:
	adrp	x0, .L__unnamed_22
	add	x0, x0, :lo12:.L__unnamed_22
	bl	__ubsan_handle_negate_overflow
	b	.LBB3_6
.LBB3_78:
	adrp	x0, .L__unnamed_23
	add	x0, x0, :lo12:.L__unnamed_23
	mov	w1, #1                          // =0x1
	mov	x2, x21
	bl	__ubsan_handle_shift_out_of_bounds
	b	.LBB3_7
.LBB3_79:
	adrp	x0, .L__unnamed_24
	add	x0, x0, :lo12:.L__unnamed_24
	mov	w1, #1                          // =0x1
	mov	x2, x21
	bl	__ubsan_handle_shift_out_of_bounds
	b	.LBB3_8
.LBB3_80:
	adrp	x0, .L__unnamed_25
	add	x0, x0, :lo12:.L__unnamed_25
	mov	x1, x21
	mov	w2, #2                          // =0x2
	bl	__ubsan_handle_shift_out_of_bounds
	b	.LBB3_9
.LBB3_81:
	adrp	x0, .L__unnamed_26
	add	x0, x0, :lo12:.L__unnamed_26
	mov	x1, x21
	mov	w2, #1                          // =0x1
	bl	__ubsan_handle_shift_out_of_bounds
	b	.LBB3_10
.LBB3_82:
	adrp	x0, .L__unnamed_27
	add	x0, x0, :lo12:.L__unnamed_27
	mov	w2, #2                          // =0x2
	bl	__ubsan_handle_mul_overflow
	cmp	w22, #64
	b.lo	.LBB3_12
.LBB3_83:
	adrp	x0, .L__unnamed_28
	add	x0, x0, :lo12:.L__unnamed_28
	mov	x1, x21
	mov	x2, x22
	bl	__ubsan_handle_shift_out_of_bounds
	b	.LBB3_12
.LBB3_84:
	adrp	x0, .L__unnamed_29
	add	x0, x0, :lo12:.L__unnamed_29
	mov	w2, #1                          // =0x1
	bl	__ubsan_handle_sub_overflow
	b	.LBB3_13
.LBB3_85:
	adrp	x0, .L__unnamed_30
	add	x0, x0, :lo12:.L__unnamed_30
	mov	w2, #5                          // =0x5
	bl	__ubsan_handle_sub_overflow
	adds	w21, w22, #1
	b.vc	.LBB3_15
.LBB3_86:
	adrp	x0, .L__unnamed_31
	add	x0, x0, :lo12:.L__unnamed_31
	mov	x1, x22
	mov	w2, #1                          // =0x1
	bl	__ubsan_handle_add_overflow
	b	.LBB3_15
.LBB3_87:
	adrp	x0, .L__unnamed_32
	add	x0, x0, :lo12:.L__unnamed_32
	mov	x1, x21
	bl	__ubsan_handle_vla_bound_not_positive
	mov	x8, sp
	add	x9, x22, #15
	str	x8, [x19, #8]                   // 8-byte Folded Spill
	mov	x8, sp
	and	x9, x9, #0x7fffffff0
	sub	x22, x8, x9
	mov	sp, x22
	cbnz	w21, .LBB3_17
// %bb.88:
	adrp	x0, .L__unnamed_33
	add	x0, x0, :lo12:.L__unnamed_33
	mov	x1, xzr
	bl	__ubsan_handle_out_of_bounds
	b	.LBB3_17
.LBB3_89:
	adrp	x0, .L__unnamed_34
	add	x0, x0, :lo12:.L__unnamed_34
	mov	w2, #6                          // =0x6
	bl	__ubsan_handle_sub_overflow
	tbz	w20, #31, .LBB3_21
	b	.LBB3_19
.LBB3_90:
	adrp	x0, .L__unnamed_35
	add	x0, x0, :lo12:.L__unnamed_35
	bl	__ubsan_handle_nonnull_arg
	adrp	x21, takes
	add	x21, x21, :lo12:takes
	mov	x1, x28
	mov	x0, x21
	bl	__cyg_profile_func_enter
	mov	x0, x21
	mov	x1, x28
	bl	__cyg_profile_func_exit
	mov	w8, #1                          // =0x1
	adrp	x0, gives
	add	x0, x0, :lo12:gives
	mov	x1, x28
	str	x8, [x23, :lo12:result]
	bl	__cyg_profile_func_enter
	adrp	x0, .L__unnamed_1
	add	x0, x0, :lo12:.L__unnamed_1
	adrp	x1, .L__unnamed_2
	add	x1, x1, :lo12:.L__unnamed_2
	bl	__ubsan_handle_nonnull_return_v1
	b	.LBB3_27
.LBB3_91:
	fmov	x1, d0
	adrp	x0, .L__unnamed_36
	add	x0, x0, :lo12:.L__unnamed_36
	str	d0, [x19, #16]                  // 8-byte Folded Spill
	bl	__ubsan_handle_float_cast_overflow
	ldr	d0, [x19, #16]                  // 8-byte Folded Reload
	b	.LBB3_23
.LBB3_92:
	fmov	x1, d0
	adrp	x0, .L__unnamed_37
	add	x0, x0, :lo12:.L__unnamed_37
	str	d0, [x19, #16]                  // 8-byte Folded Spill
	bl	__ubsan_handle_float_cast_overflow
	ldr	d0, [x19, #16]                  // 8-byte Folded Reload
	b	.LBB3_25
.LBB3_93:
	adrp	x0, .L__unnamed_38
	add	x0, x0, :lo12:.L__unnamed_38
	mov	w2, #5                          // =0x5
	bl	__ubsan_handle_sub_overflow
	cmp	w21, #0
	b.gt	.LBB3_21
.LBB3_94:
	adrp	x0, .L__unnamed_39
	add	x0, x0, :lo12:.L__unnamed_39
	mov	x1, x21
	bl	__ubsan_handle_vla_bound_not_positive
	b	.LBB3_21
.Lfunc_end3:
	.size	main, .Lfunc_end3-main
	.cfi_endproc
                                        // -- End function
	.type	most,@object                    // @most
	.data
	.globl	most
	.p2align	2, 0x0
most:
	.word	2147483647                      // 0x7fffffff
	.size	most, 4

	.type	least,@object                   // @least
	.globl	least
	.p2align	2, 0x0
least:
	.word	2147483648                      // 0x80000000
	.size	least, 4

	.type	forty,@object                   // @forty
	.globl	forty
	.p2align	2, 0x0
forty:
	.word	40                              // 0x28
	.size	forty, 4

	.type	minus,@object                   // @minus
	.globl	minus
	.p2align	2, 0x0
minus:
	.word	4294967291                      // 0xfffffffb
	.size	minus, 4

	.type	five,@object                    // @five
	.globl	five
	.p2align	2, 0x0
five:
	.word	5                               // 0x5
	.size	five, 4

	.type	lowest,@object                  // @lowest
	.globl	lowest
	.p2align	3, 0x0
lowest:
	.xword	-9223372036854775808            // 0x8000000000000000
	.size	lowest, 8

	.type	wide,@object                    // @wide
	.globl	wide
	.p2align	3, 0x0
wide:
	.xword	7                               // 0x7
	.size	wide, 8

	.type	huge,@object                    // @huge
	.globl	huge
	.p2align	3, 0x0
huge:
	.xword	0x46293e5939a08cea              // double 1.0E+30
	.size	huge, 8

	.type	odd,@object                     // @odd
	.globl	odd
	.p2align	3, 0x0
odd:
	.xword	0xc3f5af1d78b58c40              // double -2.5E+19
	.size	odd, 8

	.type	numbers,@object                 // @numbers
	.globl	numbers
	.p2align	2, 0x0
numbers:
	.word	1                               // 0x1
	.word	2                               // 0x2
	.word	3                               // 0x3
	.word	4                               // 0x4
	.size	numbers, 16

	.type	.L.src,@object                  // @.src
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.src:
	.asciz	"sanitize.c"
	.size	.L.src, 11

	.type	.L__unnamed_2,@object           // @0
	.data
	.p2align	3, 0x0
.L__unnamed_2:
	.xword	.L.src
	.word	22                              // 0x16
	.word	55                              // 0x37
	.size	.L__unnamed_2, 16

	.type	.L__unnamed_1,@object           // @1
	.p2align	3, 0x0
.L__unnamed_1:
	.xword	.L.src
	.word	22                              // 0x16
	.word	16                              // 0x10
	.size	.L__unnamed_1, 16

	.type	.L__unnamed_40,@object          // @2
	.section	.rodata,"a",@progbits
	.p2align	3, 0x0
.L__unnamed_40:
	.hword	65535                           // 0xffff
	.hword	0                               // 0x0
	.asciz	"'int[4]'"
	.zero	1
	.size	.L__unnamed_40, 14

	.type	.L__unnamed_41,@object          // @3
	.p2align	3, 0x0
.L__unnamed_41:
	.hword	0                               // 0x0
	.hword	11                              // 0xb
	.asciz	"'int'"
	.size	.L__unnamed_41, 10

	.type	.L__unnamed_3,@object           // @4
	.data
	.p2align	4, 0x0
.L__unnamed_3:
	.xword	.L.src
	.word	24                              // 0x18
	.word	58                              // 0x3a
	.xword	.L__unnamed_40
	.xword	.L__unnamed_41
	.size	.L__unnamed_3, 32

	.type	.L__unnamed_4,@object           // @5
	.p2align	3, 0x0
.L__unnamed_4:
	.xword	.L.src
	.word	24                              // 0x18
	.word	58                              // 0x3a
	.size	.L__unnamed_4, 16

	.type	result,@object                  // @result
	.bss
	.globl	result
	.p2align	3, 0x0
result:
	.xword	0                               // 0x0
	.size	result, 8

	.type	.L__unnamed_17,@object          // @6
	.data
	.p2align	3, 0x0
.L__unnamed_17:
	.xword	.L.src
	.word	30                              // 0x1e
	.word	10                              // 0xa
	.size	.L__unnamed_17, 16

	.type	.L__unnamed_18,@object          // @7
	.p2align	3, 0x0
.L__unnamed_18:
	.xword	.L.src
	.word	31                              // 0x1f
	.word	11                              // 0xb
	.size	.L__unnamed_18, 16

	.type	zero,@object                    // @zero
	.bss
	.globl	zero
	.p2align	2, 0x0
zero:
	.word	0                               // 0x0
	.size	zero, 4

	.type	.L__unnamed_19,@object          // @8
	.data
	.p2align	4, 0x0
.L__unnamed_19:
	.xword	.L.src
	.word	33                              // 0x21
	.word	19                              // 0x13
	.xword	.L__unnamed_41
	.size	.L__unnamed_19, 24

	.type	.L__unnamed_20,@object          // @9
	.p2align	4, 0x0
.L__unnamed_20:
	.xword	.L.src
	.word	34                              // 0x22
	.word	20                              // 0x14
	.xword	.L__unnamed_41
	.size	.L__unnamed_20, 24

	.type	.L__unnamed_21,@object          // @10
	.p2align	4, 0x0
.L__unnamed_21:
	.xword	.L.src
	.word	35                              // 0x23
	.word	20                              // 0x14
	.xword	.L__unnamed_41
	.size	.L__unnamed_21, 24

	.type	.L__unnamed_22,@object          // @11
	.p2align	4, 0x0
.L__unnamed_22:
	.xword	.L.src
	.word	36                              // 0x24
	.word	14                              // 0xe
	.xword	.L__unnamed_41
	.size	.L__unnamed_22, 24

	.type	.L__unnamed_23,@object          // @12
	.p2align	4, 0x0
.L__unnamed_23:
	.xword	.L.src
	.word	37                              // 0x25
	.word	17                              // 0x11
	.xword	.L__unnamed_41
	.xword	.L__unnamed_41
	.size	.L__unnamed_23, 32

	.type	.L__unnamed_24,@object          // @13
	.p2align	4, 0x0
.L__unnamed_24:
	.xword	.L.src
	.word	38                              // 0x26
	.word	17                              // 0x11
	.xword	.L__unnamed_41
	.xword	.L__unnamed_41
	.size	.L__unnamed_24, 32

	.type	.L__unnamed_25,@object          // @14
	.p2align	4, 0x0
.L__unnamed_25:
	.xword	.L.src
	.word	39                              // 0x27
	.word	20                              // 0x14
	.xword	.L__unnamed_41
	.xword	.L__unnamed_41
	.size	.L__unnamed_25, 32

	.type	.L__unnamed_26,@object          // @15
	.p2align	4, 0x0
.L__unnamed_26:
	.xword	.L.src
	.word	40                              // 0x28
	.word	19                              // 0x13
	.xword	.L__unnamed_41
	.xword	.L__unnamed_41
	.size	.L__unnamed_26, 32

	.type	.L__unnamed_27,@object          // @16
	.p2align	4, 0x0
.L__unnamed_27:
	.xword	.L.src
	.word	41                              // 0x29
	.word	28                              // 0x1c
	.xword	.L__unnamed_41
	.size	.L__unnamed_27, 24

	.type	.L__unnamed_42,@object          // @17
	.section	.rodata,"a",@progbits
	.p2align	4, 0x0
.L__unnamed_42:
	.hword	0                               // 0x0
	.hword	12                              // 0xc
	.asciz	"'unsigned long long'"
	.zero	1
	.size	.L__unnamed_42, 26

	.type	.L__unnamed_28,@object          // @18
	.data
	.p2align	4, 0x0
.L__unnamed_28:
	.xword	.L.src
	.word	41                              // 0x29
	.word	19                              // 0x13
	.xword	.L__unnamed_42
	.xword	.L__unnamed_41
	.size	.L__unnamed_28, 32

	.type	.L__unnamed_43,@object          // @19
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	3, 0x0
.L__unnamed_43:
	.hword	0                               // 0x0
	.hword	13                              // 0xd
	.asciz	"'long long'"
	.size	.L__unnamed_43, 16

	.type	.L__unnamed_29,@object          // @20
	.data
	.p2align	4, 0x0
.L__unnamed_29:
	.xword	.L.src
	.word	42                              // 0x2a
	.word	21                              // 0x15
	.xword	.L__unnamed_43
	.size	.L__unnamed_29, 24

	.type	.L__unnamed_30,@object          // @21
	.p2align	4, 0x0
.L__unnamed_30:
	.xword	.L.src
	.word	45                              // 0x2d
	.word	19                              // 0x13
	.xword	.L__unnamed_41
	.size	.L__unnamed_30, 24

	.type	.L__unnamed_31,@object          // @22
	.p2align	4, 0x0
.L__unnamed_31:
	.xword	.L.src
	.word	45                              // 0x2d
	.word	23                              // 0x17
	.xword	.L__unnamed_41
	.size	.L__unnamed_31, 24

	.type	.L__unnamed_32,@object          // @23
	.p2align	4, 0x0
.L__unnamed_32:
	.xword	.L.src
	.word	45                              // 0x2d
	.word	14                              // 0xe
	.xword	.L__unnamed_41
	.size	.L__unnamed_32, 24

	.type	.L__unnamed_44,@object          // @24
	.section	.rodata,"a",@progbits
	.p2align	4, 0x0
.L__unnamed_44:
	.hword	65535                           // 0xffff
	.hword	0                               // 0x0
	.asciz	"'int[five - 5 + 1]'"
	.size	.L__unnamed_44, 24

	.type	.L__unnamed_33,@object          // @25
	.data
	.p2align	4, 0x0
.L__unnamed_33:
	.xword	.L.src
	.word	46                              // 0x2e
	.word	5                               // 0x5
	.xword	.L__unnamed_44
	.xword	.L__unnamed_41
	.size	.L__unnamed_33, 32

	.type	.L__unnamed_34,@object          // @26
	.p2align	4, 0x0
.L__unnamed_34:
	.xword	.L.src
	.word	47                              // 0x2f
	.word	20                              // 0x14
	.xword	.L__unnamed_41
	.size	.L__unnamed_34, 24

	.type	.L__unnamed_38,@object          // @27
	.p2align	4, 0x0
.L__unnamed_38:
	.xword	.L.src
	.word	47                              // 0x2f
	.word	35                              // 0x23
	.xword	.L__unnamed_41
	.size	.L__unnamed_38, 24

	.type	.L__unnamed_39,@object          // @28
	.p2align	4, 0x0
.L__unnamed_39:
	.xword	.L.src
	.word	47                              // 0x2f
	.word	15                              // 0xf
	.xword	.L__unnamed_41
	.size	.L__unnamed_39, 24

	.type	bytes,@object                   // @bytes
	.bss
	.globl	bytes
	.p2align	3, 0x0
bytes:
	.zero	16
	.size	bytes, 16

	.type	.L__unnamed_45,@object          // @29
	.section	.rodata,"a",@progbits
	.p2align	3, 0x0
.L__unnamed_45:
	.hword	0                               // 0x0
	.hword	6                               // 0x6
	.asciz	"'_Bool'"
	.size	.L__unnamed_45, 12

	.type	.L__unnamed_5,@object           // @30
	.data
	.p2align	4, 0x0
.L__unnamed_5:
	.xword	.L.src
	.word	49                              // 0x31
	.word	14                              // 0xe
	.xword	.L__unnamed_45
	.size	.L__unnamed_5, 24

	.type	.L__unnamed_46,@object          // @31
	.section	.rodata,"a",@progbits
	.p2align	3, 0x0
.L__unnamed_46:
	.hword	1                               // 0x1
	.hword	64                              // 0x40
	.asciz	"'double'"
	.zero	1
	.size	.L__unnamed_46, 14

	.type	.L__unnamed_36,@object          // @32
	.data
	.p2align	4, 0x0
.L__unnamed_36:
	.xword	.L.src
	.word	50                              // 0x32
	.word	14                              // 0xe
	.xword	.L__unnamed_46
	.xword	.L__unnamed_41
	.size	.L__unnamed_36, 32

	.type	.L__unnamed_37,@object          // @33
	.p2align	4, 0x0
.L__unnamed_37:
	.xword	.L.src
	.word	51                              // 0x33
	.word	14                              // 0xe
	.xword	.L__unnamed_46
	.xword	.L__unnamed_43
	.size	.L__unnamed_37, 32

	.type	.L__unnamed_35,@object          // @34
	.p2align	4, 0x0
.L__unnamed_35:
	.xword	.L.src
	.word	52                              // 0x34
	.word	20                              // 0x14
	.xword	.L.src
	.word	21                              // 0x15
	.word	16                              // 0x10
	.word	1                               // 0x1
	.zero	4
	.size	.L__unnamed_35, 40

	.type	.L.str,@object                  // @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	": runtime error: "
	.size	.L.str, 18

	.type	.L__unnamed_47,@object          // @35
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	3, 0x0
.L__unnamed_47:
	.hword	65535                           // 0xffff
	.hword	0                               // 0x0
	.asciz	"'char[256]'"
	.size	.L__unnamed_47, 16

	.type	.L__unnamed_7,@object           // @36
	.data
	.p2align	4, 0x0
.L__unnamed_7:
	.xword	.L.src
	.word	61                              // 0x3d
	.word	13                              // 0xd
	.xword	.L__unnamed_47
	.xword	.L__unnamed_41
	.size	.L__unnamed_7, 32

	.type	.L__unnamed_8,@object           // @37
	.p2align	3, 0x0
.L__unnamed_8:
	.xword	.L.src
	.word	61                              // 0x3d
	.word	13                              // 0xd
	.size	.L__unnamed_8, 16

	.type	.L__unnamed_9,@object           // @38
	.p2align	3, 0x0
.L__unnamed_9:
	.xword	.L.src
	.word	67                              // 0x43
	.word	21                              // 0x15
	.size	.L__unnamed_9, 16

	.type	.L__unnamed_14,@object          // @39
	.p2align	4, 0x0
.L__unnamed_14:
	.xword	.L.src
	.word	68                              // 0x44
	.word	58                              // 0x3a
	.xword	.L__unnamed_41
	.size	.L__unnamed_14, 24

	.type	.L__unnamed_15,@object          // @40
	.p2align	4, 0x0
.L__unnamed_15:
	.xword	.L.src
	.word	68                              // 0x44
	.word	46                              // 0x2e
	.xword	.L__unnamed_47
	.xword	.L__unnamed_41
	.size	.L__unnamed_15, 32

	.type	.L__unnamed_16,@object          // @41
	.p2align	3, 0x0
.L__unnamed_16:
	.xword	.L.src
	.word	68                              // 0x44
	.word	46                              // 0x2e
	.size	.L__unnamed_16, 16

	.type	.L__unnamed_11,@object          // @42
	.p2align	4, 0x0
.L__unnamed_11:
	.xword	.L.src
	.word	72                              // 0x48
	.word	28                              // 0x1c
	.xword	.L__unnamed_41
	.size	.L__unnamed_11, 24

	.type	.L__unnamed_12,@object          // @43
	.p2align	4, 0x0
.L__unnamed_12:
	.xword	.L.src
	.word	72                              // 0x48
	.word	17                              // 0x11
	.xword	.L__unnamed_47
	.xword	.L__unnamed_41
	.size	.L__unnamed_12, 32

	.type	.L__unnamed_13,@object          // @44
	.p2align	3, 0x0
.L__unnamed_13:
	.xword	.L.src
	.word	72                              // 0x48
	.word	17                              // 0x11
	.size	.L__unnamed_13, 16

	.type	.L__unnamed_10,@object          // @45
	.p2align	3, 0x0
.L__unnamed_10:
	.xword	.L.src
	.word	74                              // 0x4a
	.word	26                              // 0x1a
	.size	.L__unnamed_10, 16

	.type	.L__unnamed_6,@object           // @46
	.p2align	4, 0x0
.L__unnamed_6:
	.xword	.L.src
	.word	74                              // 0x4a
	.word	40                              // 0x28
	.xword	.L__unnamed_41
	.size	.L__unnamed_6, 24

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym takes
	.addrsig_sym gives
	.addrsig_sym beyond
	.addrsig_sym main
	.addrsig_sym most
	.addrsig_sym least
	.addrsig_sym forty
	.addrsig_sym minus
	.addrsig_sym five
	.addrsig_sym lowest
	.addrsig_sym wide
	.addrsig_sym huge
	.addrsig_sym odd
	.addrsig_sym numbers
	.addrsig_sym result
	.addrsig_sym zero
