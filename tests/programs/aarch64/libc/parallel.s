	.text
	.file	"parallel.cpp"
	.globl	main                            // -- Begin function main
	.p2align	2
	.type	main,@function
main:                                   // @main
.Lfunc_begin0:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception0
// %bb.0:
	sub	sp, sp, #112
	.cfi_def_cfa_offset 112
	stp	x29, x30, [sp, #80]             // 16-byte Folded Spill
	stp	x20, x19, [sp, #96]             // 16-byte Folded Spill
	add	x29, sp, #80
	.cfi_def_cfa w29, 32
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w30, -24
	.cfi_offset w29, -32
	.cfi_remember_state
	adrp	x19, _ZL4worki
	add	x19, x19, :lo12:_ZL4worki
	stp	xzr, xzr, [x29, #-32]
	stur	xzr, [x29, #-16]
	str	wzr, [sp, #16]
.LBB0_1:                                // =>This Inner Loop Header: Depth=1
.Ltmp0:
	sub	x0, x29, #32
	add	x2, sp, #16
	mov	x1, x19
	bl	_ZNSt6vectorISt6threadSaIS0_EE12emplace_backIJRFviERiEEERS0_DpOT_
.Ltmp1:
// %bb.2:                               //   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #16]
	add	w9, w8, #1
	cmp	w8, #3
	str	w9, [sp, #16]
	b.lt	.LBB0_1
// %bb.3:
	ldp	x19, x20, [x29, #-32]
	cmp	x19, x20
	b.eq	.LBB0_6
.LBB0_4:                                // =>This Inner Loop Header: Depth=1
.Ltmp3:
	mov	x0, x19
	bl	_ZNSt6thread4joinEv
.Ltmp4:
// %bb.5:                               //   in Loop: Header=BB0_4 Depth=1
	add	x19, x19, #8
	cmp	x19, x20
	b.ne	.LBB0_4
.LBB0_6:
	adrp	x8, _ZL6primes
	add	x8, x8, :lo12:_ZL6primes
	adrp	x0, .L.str
	add	x0, x0, :lo12:.L.str
	ldar	w1, [x8]
	bl	printf
	adrp	x20, _ZL4sums
	add	x20, x20, :lo12:_ZL4sums
	adrp	x19, .L.str.1
	add	x19, x19, :lo12:.L.str.1
	ldr	d0, [x20]
	mov	x0, x19
	bl	printf
	ldr	d0, [x20, #8]
	mov	x0, x19
	bl	printf
	ldr	d0, [x20, #16]
	mov	x0, x19
	bl	printf
	ldr	d0, [x20, #24]
	mov	x0, x19
	bl	printf
	add	x19, sp, #16
	strb	wzr, [sp, #32]
	add	x20, x19, #16
	str	xzr, [sp, #8]
	stp	x20, xzr, [sp, #16]
.Ltmp6:
	mov	w0, #16                         // =0x10
	bl	_Znwm
.Ltmp7:
// %bb.7:
	adrp	x8, _ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEEE+16
	add	x8, x8, :lo12:_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEEE+16
	stur	x0, [x29, #-8]
	stp	x8, x19, [x0]
.Ltmp9:
	adrp	x2, _ZNSt6thread24_M_thread_deps_never_runEv
	add	x2, x2, :lo12:_ZNSt6thread24_M_thread_deps_never_runEv
	add	x0, sp, #8
	sub	x1, x29, #8
	bl	_ZNSt6thread15_M_start_threadESt10unique_ptrINS_6_StateESt14default_deleteIS1_EEPFvvE
.Ltmp10:
// %bb.8:
	ldur	x0, [x29, #-8]
	cbz	x0, .LBB0_10
// %bb.9:
	ldr	x8, [x0]
	ldr	x8, [x8, #8]
	blr	x8
.LBB0_10:
.Ltmp12:
	add	x0, sp, #8
	bl	_ZNSt6thread4joinEv
.Ltmp13:
// %bb.11:
	ldr	x8, [sp, #8]
	cbnz	x8, .LBB0_22
// %bb.12:
	ldp	x8, x1, [sp, #16]
	adrp	x0, .L.str.2
	add	x0, x0, :lo12:.L.str.2
	ldrb	w2, [x8, #1999]
	bl	printf
	ldr	x0, [sp, #16]
	cmp	x0, x20
	b.eq	.LBB0_14
// %bb.13:
	bl	_ZdlPv
.LBB0_14:
	ldp	x0, x8, [x29, #-32]
	cmp	x0, x8
	b.eq	.LBB0_18
// %bb.15:
	mov	x9, x0
.LBB0_16:                               // =>This Inner Loop Header: Depth=1
	ldr	x10, [x9]
	cbnz	x10, .LBB0_22
// %bb.17:                              //   in Loop: Header=BB0_16 Depth=1
	add	x9, x9, #8
	cmp	x9, x8
	b.ne	.LBB0_16
.LBB0_18:
	cbz	x0, .LBB0_20
// %bb.19:
	bl	_ZdlPv
.LBB0_20:
	mov	w0, wzr
	.cfi_def_cfa wsp, 112
	ldp	x20, x19, [sp, #96]             // 16-byte Folded Reload
	ldp	x29, x30, [sp, #80]             // 16-byte Folded Reload
	add	sp, sp, #112
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB0_21:
	.cfi_restore_state
.Ltmp14:
	ldr	x8, [sp, #8]
	cbz	x8, .LBB0_26
.LBB0_22:
	bl	_ZSt9terminatev
.LBB0_23:
.Ltmp11:
	ldur	x8, [x29, #-8]
	mov	x19, x0
	cbz	x8, .LBB0_27
// %bb.24:
	ldr	x9, [x8]
	mov	x0, x8
	ldr	x9, [x9, #8]
	blr	x9
	b	.LBB0_27
.LBB0_25:
.Ltmp8:
.LBB0_26:
	mov	x19, x0
.LBB0_27:
	ldr	x0, [sp, #16]
	cmp	x0, x20
	b.eq	.LBB0_32
// %bb.28:
	bl	_ZdlPv
	b	.LBB0_32
.LBB0_29:
.Ltmp5:
	b	.LBB0_31
.LBB0_30:
.Ltmp2:
.LBB0_31:
	mov	x19, x0
.LBB0_32:
	sub	x0, x29, #32
	bl	_ZNSt6vectorISt6threadSaIS0_EED2Ev
	mov	x0, x19
	bl	_Unwind_Resume
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table0:
.Lexception0:
	.byte	255                             // @LPStart Encoding = omit
	.byte	255                             // @TType Encoding = omit
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end0-.Lcst_begin0
.Lcst_begin0:
	.uleb128 .Ltmp0-.Lfunc_begin0           // >> Call Site 1 <<
	.uleb128 .Ltmp1-.Ltmp0                  //   Call between .Ltmp0 and .Ltmp1
	.uleb128 .Ltmp2-.Lfunc_begin0           //     jumps to .Ltmp2
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp3-.Lfunc_begin0           // >> Call Site 2 <<
	.uleb128 .Ltmp4-.Ltmp3                  //   Call between .Ltmp3 and .Ltmp4
	.uleb128 .Ltmp5-.Lfunc_begin0           //     jumps to .Ltmp5
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp6-.Lfunc_begin0           // >> Call Site 3 <<
	.uleb128 .Ltmp7-.Ltmp6                  //   Call between .Ltmp6 and .Ltmp7
	.uleb128 .Ltmp8-.Lfunc_begin0           //     jumps to .Ltmp8
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp9-.Lfunc_begin0           // >> Call Site 4 <<
	.uleb128 .Ltmp10-.Ltmp9                 //   Call between .Ltmp9 and .Ltmp10
	.uleb128 .Ltmp11-.Lfunc_begin0          //     jumps to .Ltmp11
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp10-.Lfunc_begin0          // >> Call Site 5 <<
	.uleb128 .Ltmp12-.Ltmp10                //   Call between .Ltmp10 and .Ltmp12
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp12-.Lfunc_begin0          // >> Call Site 6 <<
	.uleb128 .Ltmp13-.Ltmp12                //   Call between .Ltmp12 and .Ltmp13
	.uleb128 .Ltmp14-.Lfunc_begin0          //     jumps to .Ltmp14
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp13-.Lfunc_begin0          // >> Call Site 7 <<
	.uleb128 .Lfunc_end0-.Ltmp13            //   Call between .Ltmp13 and .Lfunc_end0
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end0:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZNSt6vectorISt6threadSaIS0_EE12emplace_backIJRFviERiEEERS0_DpOT_,"axG",@progbits,_ZNSt6vectorISt6threadSaIS0_EE12emplace_backIJRFviERiEEERS0_DpOT_,comdat
	.weak	_ZNSt6vectorISt6threadSaIS0_EE12emplace_backIJRFviERiEEERS0_DpOT_ // -- Begin function _ZNSt6vectorISt6threadSaIS0_EE12emplace_backIJRFviERiEEERS0_DpOT_
	.p2align	2
	.type	_ZNSt6vectorISt6threadSaIS0_EE12emplace_backIJRFviERiEEERS0_DpOT_,@function
_ZNSt6vectorISt6threadSaIS0_EE12emplace_backIJRFviERiEEERS0_DpOT_: // @_ZNSt6vectorISt6threadSaIS0_EE12emplace_backIJRFviERiEEERS0_DpOT_
.Lfunc_begin1:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception1
// %bb.0:
	sub	sp, sp, #64
	.cfi_def_cfa_offset 64
	stp	x29, x30, [sp, #16]             // 16-byte Folded Spill
	stp	x22, x21, [sp, #32]             // 16-byte Folded Spill
	stp	x20, x19, [sp, #48]             // 16-byte Folded Spill
	add	x29, sp, #16
	.cfi_def_cfa w29, 48
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -24
	.cfi_offset w22, -32
	.cfi_offset w30, -40
	.cfi_offset w29, -48
	.cfi_remember_state
	ldp	x20, x8, [x0, #8]
	mov	x21, x2
	mov	x19, x0
	mov	x22, x1
	cmp	x20, x8
	b.eq	.LBB1_5
// %bb.1:
	mov	w0, #24                         // =0x18
	str	xzr, [x20]
	bl	_Znwm
	ldr	w9, [x21]
	adrp	x8, _ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE+16
	add	x8, x8, :lo12:_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE+16
	str	x8, [x0]
	str	x22, [x0, #16]
	str	w9, [x0, #8]
	str	x0, [sp, #8]
.Ltmp15:
	adrp	x2, _ZNSt6thread24_M_thread_deps_never_runEv
	add	x2, x2, :lo12:_ZNSt6thread24_M_thread_deps_never_runEv
	add	x1, sp, #8
	mov	x0, x20
	bl	_ZNSt6thread15_M_start_threadESt10unique_ptrINS_6_StateESt14default_deleteIS1_EEPFvvE
.Ltmp16:
// %bb.2:
	ldr	x0, [sp, #8]
	cbz	x0, .LBB1_4
// %bb.3:
	ldr	x8, [x0]
	ldr	x8, [x8, #8]
	blr	x8
.LBB1_4:
	ldr	x8, [x19, #8]
	add	x8, x8, #8
	str	x8, [x19, #8]
	b	.LBB1_6
.LBB1_5:
	mov	x0, x19
	mov	x1, x20
	mov	x2, x22
	mov	x3, x21
	bl	_ZNSt6vectorISt6threadSaIS0_EE17_M_realloc_insertIJRFviERiEEEvN9__gnu_cxx17__normal_iteratorIPS0_S2_EEDpOT_
	ldr	x8, [x19, #8]
.LBB1_6:
	sub	x0, x8, #8
	.cfi_def_cfa wsp, 64
	ldp	x20, x19, [sp, #48]             // 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             // 16-byte Folded Reload
	ldp	x29, x30, [sp, #16]             // 16-byte Folded Reload
	add	sp, sp, #64
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w22
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB1_7:
	.cfi_restore_state
.Ltmp17:
	ldr	x8, [sp, #8]
	mov	x19, x0
	cbz	x8, .LBB1_9
// %bb.8:
	ldr	x9, [x8]
	mov	x0, x8
	ldr	x9, [x9, #8]
	blr	x9
.LBB1_9:
	mov	x0, x19
	bl	_Unwind_Resume
.Lfunc_end1:
	.size	_ZNSt6vectorISt6threadSaIS0_EE12emplace_backIJRFviERiEEERS0_DpOT_, .Lfunc_end1-_ZNSt6vectorISt6threadSaIS0_EE12emplace_backIJRFviERiEEERS0_DpOT_
	.cfi_endproc
	.section	.gcc_except_table._ZNSt6vectorISt6threadSaIS0_EE12emplace_backIJRFviERiEEERS0_DpOT_,"aG",@progbits,_ZNSt6vectorISt6threadSaIS0_EE12emplace_backIJRFviERiEEERS0_DpOT_,comdat
	.p2align	2, 0x0
GCC_except_table1:
.Lexception1:
	.byte	255                             // @LPStart Encoding = omit
	.byte	255                             // @TType Encoding = omit
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end1-.Lcst_begin1
.Lcst_begin1:
	.uleb128 .Lfunc_begin1-.Lfunc_begin1    // >> Call Site 1 <<
	.uleb128 .Ltmp15-.Lfunc_begin1          //   Call between .Lfunc_begin1 and .Ltmp15
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp15-.Lfunc_begin1          // >> Call Site 2 <<
	.uleb128 .Ltmp16-.Ltmp15                //   Call between .Ltmp15 and .Ltmp16
	.uleb128 .Ltmp17-.Lfunc_begin1          //     jumps to .Ltmp17
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp16-.Lfunc_begin1          // >> Call Site 3 <<
	.uleb128 .Lfunc_end1-.Ltmp16            //   Call between .Ltmp16 and .Lfunc_end1
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end1:
	.p2align	2, 0x0
                                        // -- End function
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3, 0x0                          // -- Begin function _ZL4worki
.LCPI2_0:
	.xword	0x3f50624dd2f1a9fc              // double 0.001
	.text
	.p2align	2
	.type	_ZL4worki,@function
_ZL4worki:                              // @_ZL4worki
	.cfi_startproc
// %bb.0:
	str	d12, [sp, #-144]!               // 8-byte Folded Spill
	.cfi_def_cfa_offset 144
	stp	d11, d10, [sp, #16]             // 16-byte Folded Spill
	stp	d9, d8, [sp, #32]               // 16-byte Folded Spill
	stp	x29, x30, [sp, #48]             // 16-byte Folded Spill
	stp	x28, x27, [sp, #64]             // 16-byte Folded Spill
	stp	x26, x25, [sp, #80]             // 16-byte Folded Spill
	stp	x24, x23, [sp, #96]             // 16-byte Folded Spill
	stp	x22, x21, [sp, #112]            // 16-byte Folded Spill
	stp	x20, x19, [sp, #128]            // 16-byte Folded Spill
	add	x29, sp, #48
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
	.cfi_offset b8, -104
	.cfi_offset b9, -112
	.cfi_offset b10, -120
	.cfi_offset b11, -128
	.cfi_offset b12, -144
	.cfi_remember_state
	mov	w9, #1000                       // =0x3e8
                                        // kill: def $w0 killed $w0 def $x0
	mrs	x8, TPIDR_EL0
	sxtw	x11, w0
	mul	w9, w0, w9
	add	x8, x8, :tprel_hi12:state
	scvtf	d8, w0
	adrp	x10, _ZL5sieve
	add	x10, x10, :lo12:_ZL5sieve
	add	x23, x8, :tprel_lo12_nc:state
	adrp	x8, .LCPI2_0
	fmov	d10, #1.00000000
	add	x19, x10, x11, lsl #13
	sxtw	x24, w9
	mov	w28, #26125                     // =0x660d
	ldr	d9, [x8, :lo12:.LCPI2_0]
	lsl	x8, x11, #3
	mov	w20, #62303                     // =0xf35f
	mov	w22, wzr
	add	w12, w0, #1
	mov	w25, #8162                      // =0x1fe2
	mov	w27, #8178                      // =0x1ff2
	movk	w28, #25, lsl #16
	adrp	x26, _ZL4lock
	add	x26, x26, :lo12:_ZL4lock
	movk	w20, #15470, lsl #16
	str	w12, [x23]
	str	x8, [sp, #8]                    // 8-byte Folded Spill
.LBB2_1:                                // =>This Loop Header: Depth=1
                                        //     Child Loop BB2_4 Depth 2
                                        //       Child Loop BB2_6 Depth 3
                                        //     Child Loop BB2_9 Depth 2
                                        //     Child Loop BB2_11 Depth 2
	mov	x0, x19
	mov	w1, #1                          // =0x1
	mov	w2, #8192                       // =0x2000
	bl	memset
	mov	w8, #2                          // =0x2
	b	.LBB2_4
.LBB2_2:                                //   in Loop: Header=BB2_4 Depth=2
	mov	w9, wzr
.LBB2_3:                                //   in Loop: Header=BB2_4 Depth=2
	strb	w9, [x19, x8]
	add	x8, x8, #1
	cmp	x8, #2, lsl #12                 // =8192
	b.eq	.LBB2_8
.LBB2_4:                                //   Parent Loop BB2_1 Depth=1
                                        // =>  This Loop Header: Depth=2
                                        //       Child Loop BB2_6 Depth 3
	add	x10, x8, x24
	cmp	x10, #1
	cset	w9, gt
	cmp	x10, #4
	b.lt	.LBB2_3
// %bb.5:                               //   in Loop: Header=BB2_4 Depth=2
	mov	w11, #2                         // =0x2
.LBB2_6:                                //   Parent Loop BB2_1 Depth=1
                                        //     Parent Loop BB2_4 Depth=2
                                        // =>    This Inner Loop Header: Depth=3
	udiv	w12, w10, w11
	msub	w12, w12, w11, w10
	cbz	w12, .LBB2_2
// %bb.7:                               //   in Loop: Header=BB2_6 Depth=3
	add	w11, w11, #1
	mul	w12, w11, w11
	cmp	x10, x12
	b.ge	.LBB2_6
	b	.LBB2_3
.LBB2_8:                                //   in Loop: Header=BB2_1 Depth=1
	movi	d11, #0000000000000000
	fmov	d12, #1.00000000
	ldr	w8, [x23]
	mov	w21, #19999                     // =0x4e1f
.LBB2_9:                                //   Parent Loop BB2_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	fmul	d0, d12, d9
	madd	w8, w8, w28, w20
	str	w8, [x23]
	fmul	d0, d0, d8
	bl	sin
	ldr	w8, [x23]
	fadd	d12, d12, d10
	subs	w21, w21, #1
	lsr	w9, w8, #20
	ucvtf	d1, w9
	fadd	d0, d0, d1
	fadd	d11, d11, d0
	b.ne	.LBB2_9
// %bb.10:                              //   in Loop: Header=BB2_1 Depth=1
	movi	v0.2d, #0000000000000000
	movi	v2.2d, #0000000000000000
	mov	x8, #-8160                      // =0xffffffffffffe020
	movi	v1.2d, #0000000000000000
	movi	v3.2d, #0000000000000000
	movi	v4.2d, #0000000000000000
	movi	v6.2d, #0000000000000000
	movi	v5.2d, #0000000000000000
	movi	v7.2d, #0000000000000000
.LBB2_11:                               //   Parent Loop BB2_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	add	x9, x19, x8
	adds	x8, x8, #32
	ldr	q16, [x9, x25]
	ldr	q17, [x9, x27]
	ushll2	v18.8h, v16.16b, #0
	ushll	v16.8h, v16.8b, #0
	ushll2	v19.8h, v17.16b, #0
	ushll	v17.8h, v17.8b, #0
	uaddw2	v3.4s, v3.4s, v18.8h
	uaddw	v1.4s, v1.4s, v18.4h
	uaddw2	v2.4s, v2.4s, v16.8h
	uaddw	v0.4s, v0.4s, v16.4h
	uaddw2	v7.4s, v7.4s, v19.8h
	uaddw	v5.4s, v5.4s, v19.4h
	uaddw2	v6.4s, v6.4s, v17.8h
	uaddw	v4.4s, v4.4s, v17.4h
	b.ne	.LBB2_11
// %bb.12:                              //   in Loop: Header=BB2_1 Depth=1
	add	v2.4s, v6.4s, v2.4s
	add	v3.4s, v7.4s, v3.4s
	mov	w8, #8170                       // =0x1fea
	add	v0.4s, v4.4s, v0.4s
	add	v1.4s, v5.4s, v1.4s
	mov	w9, #8188                       // =0x1ffc
	ldrb	w9, [x19, x9]
	mov	w10, #8189                      // =0x1ffd
	mov	w11, #8186                      // =0x1ffa
	ldrb	w10, [x19, x10]
	ldrb	w11, [x19, x11]
	adrp	x1, _ZL6primes
	add	x1, x1, :lo12:_ZL6primes
	add	v0.4s, v0.4s, v1.4s
	add	v1.4s, v2.4s, v3.4s
	ldr	d2, [x19, x25]
	ldr	d3, [x19, x27]
	add	v0.4s, v0.4s, v1.4s
	movi	v1.2d, #0000000000000000
	addv	s0, v0.4s
	mov	v1.s[0], v0.s[0]
	ushll	v0.8h, v2.8b, #0
	ldr	d2, [x19, x8]
	mov	w8, #8187                       // =0x1ffb
	ushll	v2.8h, v2.8b, #0
	ldrb	w8, [x19, x8]
	uaddw	v1.4s, v1.4s, v0.4h
	add	w8, w8, w9
	mov	w9, #8190                       // =0x1ffe
	uaddl2	v0.4s, v0.8h, v2.8h
	ldrb	w9, [x19, x9]
	add	w8, w8, w10
	mov	w10, #8191                      // =0x1fff
	add	w8, w8, w9
	ldrb	w10, [x19, x10]
	uaddw	v1.4s, v1.4s, v2.4h
	ushll	v2.8h, v3.8b, #0
	add	w8, w8, w10
	uaddw2	v0.4s, v0.4s, v2.8h
	uaddw	v1.4s, v1.4s, v2.4h
	add	v0.4s, v1.4s, v0.4s
	addv	s0, v0.4s
	fmov	w9, s0
	add	w9, w9, w11
	add	w0, w9, w8
	bl	__aarch64_ldadd4_acq_rel
	mov	x0, x26
	bl	pthread_mutex_lock
	cbnz	w0, .LBB2_15
// %bb.13:                              //   in Loop: Header=BB2_1 Depth=1
	ldr	x8, [sp, #8]                    // 8-byte Folded Reload
	adrp	x9, _ZL4sums
	add	x9, x9, :lo12:_ZL4sums
	mov	x0, x26
	ldr	d0, [x9, x8]
	fadd	d0, d11, d0
	str	d0, [x9, x8]
	bl	pthread_mutex_unlock
	add	w22, w22, #1
	cmp	w22, #4
	b.ne	.LBB2_1
// %bb.14:
	.cfi_def_cfa wsp, 144
	ldp	x20, x19, [sp, #128]            // 16-byte Folded Reload
	ldp	x22, x21, [sp, #112]            // 16-byte Folded Reload
	ldp	x24, x23, [sp, #96]             // 16-byte Folded Reload
	ldp	x26, x25, [sp, #80]             // 16-byte Folded Reload
	ldp	x28, x27, [sp, #64]             // 16-byte Folded Reload
	ldp	x29, x30, [sp, #48]             // 16-byte Folded Reload
	ldp	d9, d8, [sp, #32]               // 16-byte Folded Reload
	ldp	d11, d10, [sp, #16]             // 16-byte Folded Reload
	ldr	d12, [sp], #144                 // 8-byte Folded Reload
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
	.cfi_restore b8
	.cfi_restore b9
	.cfi_restore b10
	.cfi_restore b11
	.cfi_restore b12
	ret
.LBB2_15:
	.cfi_restore_state
	bl	_ZSt20__throw_system_errori
.Lfunc_end2:
	.size	_ZL4worki, .Lfunc_end2-_ZL4worki
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt6vectorISt6threadSaIS0_EED2Ev,"axG",@progbits,_ZNSt6vectorISt6threadSaIS0_EED2Ev,comdat
	.weak	_ZNSt6vectorISt6threadSaIS0_EED2Ev // -- Begin function _ZNSt6vectorISt6threadSaIS0_EED2Ev
	.p2align	2
	.type	_ZNSt6vectorISt6threadSaIS0_EED2Ev,@function
_ZNSt6vectorISt6threadSaIS0_EED2Ev:     // @_ZNSt6vectorISt6threadSaIS0_EED2Ev
	.cfi_startproc
// %bb.0:
	stp	x29, x30, [sp, #-16]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 16
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_remember_state
	mov	x8, x0
	ldr	x0, [x0]
	ldr	x8, [x8, #8]
	cmp	x0, x8
	b.eq	.LBB3_4
// %bb.1:
	mov	x9, x0
.LBB3_2:                                // =>This Inner Loop Header: Depth=1
	ldr	x10, [x9]
	cbnz	x10, .LBB3_7
// %bb.3:                               //   in Loop: Header=BB3_2 Depth=1
	add	x9, x9, #8
	cmp	x9, x8
	b.ne	.LBB3_2
.LBB3_4:
	cbz	x0, .LBB3_6
// %bb.5:
	.cfi_def_cfa wsp, 16
	ldp	x29, x30, [sp], #16             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	b	_ZdlPv
.LBB3_6:
	.cfi_restore_state
	.cfi_remember_state
	.cfi_def_cfa wsp, 16
	ldp	x29, x30, [sp], #16             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB3_7:
	.cfi_restore_state
	bl	_ZSt9terminatev
.Lfunc_end3:
	.size	_ZNSt6vectorISt6threadSaIS0_EED2Ev, .Lfunc_end3-_ZNSt6vectorISt6threadSaIS0_EED2Ev
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt6vectorISt6threadSaIS0_EE17_M_realloc_insertIJRFviERiEEEvN9__gnu_cxx17__normal_iteratorIPS0_S2_EEDpOT_,"axG",@progbits,_ZNSt6vectorISt6threadSaIS0_EE17_M_realloc_insertIJRFviERiEEEvN9__gnu_cxx17__normal_iteratorIPS0_S2_EEDpOT_,comdat
	.weak	_ZNSt6vectorISt6threadSaIS0_EE17_M_realloc_insertIJRFviERiEEEvN9__gnu_cxx17__normal_iteratorIPS0_S2_EEDpOT_ // -- Begin function _ZNSt6vectorISt6threadSaIS0_EE17_M_realloc_insertIJRFviERiEEEvN9__gnu_cxx17__normal_iteratorIPS0_S2_EEDpOT_
	.p2align	2
	.type	_ZNSt6vectorISt6threadSaIS0_EE17_M_realloc_insertIJRFviERiEEEvN9__gnu_cxx17__normal_iteratorIPS0_S2_EEDpOT_,@function
_ZNSt6vectorISt6threadSaIS0_EE17_M_realloc_insertIJRFviERiEEEvN9__gnu_cxx17__normal_iteratorIPS0_S2_EEDpOT_: // @_ZNSt6vectorISt6threadSaIS0_EE17_M_realloc_insertIJRFviERiEEEvN9__gnu_cxx17__normal_iteratorIPS0_S2_EEDpOT_
.Lfunc_begin2:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception2
// %bb.0:
	sub	sp, sp, #112
	.cfi_def_cfa_offset 112
	stp	x29, x30, [sp, #16]             // 16-byte Folded Spill
	stp	x28, x27, [sp, #32]             // 16-byte Folded Spill
	stp	x26, x25, [sp, #48]             // 16-byte Folded Spill
	stp	x24, x23, [sp, #64]             // 16-byte Folded Spill
	stp	x22, x21, [sp, #80]             // 16-byte Folded Spill
	stp	x20, x19, [sp, #96]             // 16-byte Folded Spill
	add	x29, sp, #16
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
	ldp	x21, x26, [x0]
	mov	x9, #9223372036854775800        // =0x7ffffffffffffff8
	sub	x8, x26, x21
	cmp	x8, x9
	b.eq	.LBB4_28
// %bb.1:
	asr	x8, x8, #3
	mov	x11, #1152921504606846975       // =0xfffffffffffffff
	sub	x28, x1, x21
	asr	x25, x28, #3
	mov	x24, x3
	mov	x23, x2
	cmp	x8, #1
	mov	x19, x0
	mov	x22, x1
	csinc	x9, x8, xzr, hi
	adds	x10, x9, x8
	cmp	x10, x11
	csel	x10, x10, x11, lo
	cmn	x9, x8
	csel	x27, x11, x10, hs
	cbz	x27, .LBB4_3
// %bb.2:
	lsl	x0, x27, #3
	bl	_Znwm
	mov	x20, x0
	b	.LBB4_4
.LBB4_3:
	mov	x20, xzr
.LBB4_4:
	add	x25, x20, x25, lsl #3
	str	xzr, [x25]
.Ltmp18:
	mov	w0, #24                         // =0x18
	bl	_Znwm
.Ltmp19:
// %bb.5:
	adrp	x8, _ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE+16
	add	x8, x8, :lo12:_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE+16
	str	x23, [x0, #16]
	str	x8, [x0]
	ldr	w8, [x24]
	str	x0, [sp, #8]
	str	w8, [x0, #8]
.Ltmp21:
	adrp	x2, _ZNSt6thread24_M_thread_deps_never_runEv
	add	x2, x2, :lo12:_ZNSt6thread24_M_thread_deps_never_runEv
	add	x1, sp, #8
	mov	x0, x25
	bl	_ZNSt6thread15_M_start_threadESt10unique_ptrINS_6_StateESt14default_deleteIS1_EEPFvvE
.Ltmp22:
// %bb.6:
	ldr	x0, [sp, #8]
	cbz	x0, .LBB4_8
// %bb.7:
	ldr	x8, [x0]
	ldr	x8, [x8, #8]
	blr	x8
.LBB4_8:
	cmp	x21, x22
	mov	x8, x20
	b.eq	.LBB4_16
// %bb.9:
	sub	x10, x28, #8
	mov	x8, x20
	mov	x9, x21
	cmp	x10, #88
	b.lo	.LBB4_15
// %bb.10:
	and	x8, x10, #0xfffffffffffffff8
	add	x8, x8, #8
	add	x9, x21, x8
	cmp	x20, x9
	b.hs	.LBB4_12
// %bb.11:
	add	x8, x20, x8
	mov	x9, x21
	cmp	x21, x8
	mov	x8, x20
	b.lo	.LBB4_15
.LBB4_12:
	lsr	x8, x10, #3
	movi	v0.2d, #0000000000000000
	add	x12, x21, #16
	add	x13, x20, #16
	add	x10, x8, #1
	and	x11, x10, #0x3ffffffffffffffc
	lsl	x9, x11, #3
	mov	x14, x11
	add	x8, x20, x9
	add	x9, x21, x9
.LBB4_13:                               // =>This Inner Loop Header: Depth=1
	ldp	q1, q2, [x12, #-16]
	subs	x14, x14, #4
	stp	q0, q0, [x12, #-16]
	add	x12, x12, #32
	stp	q1, q2, [x13, #-16]
	add	x13, x13, #32
	b.ne	.LBB4_13
// %bb.14:
	cmp	x10, x11
	b.eq	.LBB4_16
.LBB4_15:                               // =>This Inner Loop Header: Depth=1
	ldr	x10, [x9]
	str	xzr, [x9], #8
	cmp	x9, x22
	str	x10, [x8], #8
	b.ne	.LBB4_15
.LBB4_16:
	subs	x9, x26, x22
	add	x23, x8, #8
	b.eq	.LBB4_25
// %bb.17:
	sub	x10, x9, #8
	cmp	x10, #104
	b.hs	.LBB4_19
// %bb.18:
	mov	x9, x22
	b	.LBB4_24
.LBB4_19:
	and	x9, x10, #0xfffffffffffffff8
	add	x11, x22, x9
	add	x11, x11, #8
	cmp	x23, x11
	b.hs	.LBB4_21
// %bb.20:
	add	x9, x9, x8
	add	x9, x9, #16
	cmp	x9, x22
	mov	x9, x22
	b.hi	.LBB4_24
.LBB4_21:
	lsr	x9, x10, #3
	movi	v0.2d, #0000000000000000
	add	x12, x22, #16
	add	x8, x8, #24
	add	x10, x9, #1
	and	x11, x10, #0x3ffffffffffffffc
	lsl	x9, x11, #3
	mov	x13, x11
	add	x23, x23, x9
	add	x9, x22, x9
.LBB4_22:                               // =>This Inner Loop Header: Depth=1
	ldp	q1, q2, [x12, #-16]
	subs	x13, x13, #4
	stp	q0, q0, [x12, #-16]
	add	x12, x12, #32
	stp	q1, q2, [x8, #-16]
	add	x8, x8, #32
	b.ne	.LBB4_22
// %bb.23:
	cmp	x10, x11
	b.eq	.LBB4_25
.LBB4_24:                               // =>This Inner Loop Header: Depth=1
	ldr	x8, [x9]
	str	xzr, [x9], #8
	cmp	x9, x26
	str	x8, [x23], #8
	b.ne	.LBB4_24
.LBB4_25:
	cbz	x21, .LBB4_27
// %bb.26:
	mov	x0, x21
	bl	_ZdlPv
.LBB4_27:
	add	x8, x20, x27, lsl #3
	stp	x20, x23, [x19]
	str	x8, [x19, #16]
	.cfi_def_cfa wsp, 112
	ldp	x20, x19, [sp, #96]             // 16-byte Folded Reload
	ldp	x22, x21, [sp, #80]             // 16-byte Folded Reload
	ldp	x24, x23, [sp, #64]             // 16-byte Folded Reload
	ldp	x26, x25, [sp, #48]             // 16-byte Folded Reload
	ldp	x28, x27, [sp, #32]             // 16-byte Folded Reload
	ldp	x29, x30, [sp, #16]             // 16-byte Folded Reload
	add	sp, sp, #112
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
.LBB4_28:
	.cfi_restore_state
	adrp	x0, .L.str.3
	add	x0, x0, :lo12:.L.str.3
	bl	_ZSt20__throw_length_errorPKc
.LBB4_29:
.Ltmp23:
	ldr	x8, [sp, #8]
	mov	x19, x0
	cbz	x8, .LBB4_32
// %bb.30:
	ldr	x9, [x8]
	mov	x0, x8
	ldr	x9, [x9, #8]
	blr	x9
	b	.LBB4_32
.LBB4_31:
.Ltmp20:
	mov	x19, x0
.LBB4_32:
	mov	x0, x19
	bl	__cxa_begin_catch
	mov	x0, x20
	bl	_ZdlPv
.Ltmp24:
	bl	__cxa_rethrow
.Ltmp25:
// %bb.33:
.LBB4_34:
.Ltmp26:
	mov	x19, x0
.Ltmp27:
	bl	__cxa_end_catch
.Ltmp28:
// %bb.35:
	mov	x0, x19
	bl	_Unwind_Resume
.LBB4_36:
.Ltmp29:
	bl	__clang_call_terminate
.Lfunc_end4:
	.size	_ZNSt6vectorISt6threadSaIS0_EE17_M_realloc_insertIJRFviERiEEEvN9__gnu_cxx17__normal_iteratorIPS0_S2_EEDpOT_, .Lfunc_end4-_ZNSt6vectorISt6threadSaIS0_EE17_M_realloc_insertIJRFviERiEEEvN9__gnu_cxx17__normal_iteratorIPS0_S2_EEDpOT_
	.cfi_endproc
	.section	.gcc_except_table._ZNSt6vectorISt6threadSaIS0_EE17_M_realloc_insertIJRFviERiEEEvN9__gnu_cxx17__normal_iteratorIPS0_S2_EEDpOT_,"aG",@progbits,_ZNSt6vectorISt6threadSaIS0_EE17_M_realloc_insertIJRFviERiEEEvN9__gnu_cxx17__normal_iteratorIPS0_S2_EEDpOT_,comdat
	.p2align	2, 0x0
GCC_except_table4:
.Lexception2:
	.byte	255                             // @LPStart Encoding = omit
	.byte	156                             // @TType Encoding = indirect pcrel sdata8
	.uleb128 .Lttbase0-.Lttbaseref0
.Lttbaseref0:
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end2-.Lcst_begin2
.Lcst_begin2:
	.uleb128 .Lfunc_begin2-.Lfunc_begin2    // >> Call Site 1 <<
	.uleb128 .Ltmp18-.Lfunc_begin2          //   Call between .Lfunc_begin2 and .Ltmp18
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp18-.Lfunc_begin2          // >> Call Site 2 <<
	.uleb128 .Ltmp19-.Ltmp18                //   Call between .Ltmp18 and .Ltmp19
	.uleb128 .Ltmp20-.Lfunc_begin2          //     jumps to .Ltmp20
	.byte	1                               //   On action: 1
	.uleb128 .Ltmp21-.Lfunc_begin2          // >> Call Site 3 <<
	.uleb128 .Ltmp22-.Ltmp21                //   Call between .Ltmp21 and .Ltmp22
	.uleb128 .Ltmp23-.Lfunc_begin2          //     jumps to .Ltmp23
	.byte	1                               //   On action: 1
	.uleb128 .Ltmp22-.Lfunc_begin2          // >> Call Site 4 <<
	.uleb128 .Ltmp24-.Ltmp22                //   Call between .Ltmp22 and .Ltmp24
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp24-.Lfunc_begin2          // >> Call Site 5 <<
	.uleb128 .Ltmp25-.Ltmp24                //   Call between .Ltmp24 and .Ltmp25
	.uleb128 .Ltmp26-.Lfunc_begin2          //     jumps to .Ltmp26
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp27-.Lfunc_begin2          // >> Call Site 6 <<
	.uleb128 .Ltmp28-.Ltmp27                //   Call between .Ltmp27 and .Ltmp28
	.uleb128 .Ltmp29-.Lfunc_begin2          //     jumps to .Ltmp29
	.byte	1                               //   On action: 1
	.uleb128 .Ltmp28-.Lfunc_begin2          // >> Call Site 7 <<
	.uleb128 .Lfunc_end4-.Ltmp28            //   Call between .Ltmp28 and .Lfunc_end4
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end2:
	.byte	1                               // >> Action Record 1 <<
                                        //   Catch TypeInfo 1
	.byte	0                               //   No further actions
	.p2align	2, 0x0
                                        // >> Catch TypeInfos <<
	.xword	0                               // TypeInfo 1
.Lttbase0:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZNSt6thread24_M_thread_deps_never_runEv,"axG",@progbits,_ZNSt6thread24_M_thread_deps_never_runEv,comdat
	.weak	_ZNSt6thread24_M_thread_deps_never_runEv // -- Begin function _ZNSt6thread24_M_thread_deps_never_runEv
	.p2align	2
	.type	_ZNSt6thread24_M_thread_deps_never_runEv,@function
_ZNSt6thread24_M_thread_deps_never_runEv: // @_ZNSt6thread24_M_thread_deps_never_runEv
	.cfi_startproc
// %bb.0:
	ret
.Lfunc_end5:
	.size	_ZNSt6thread24_M_thread_deps_never_runEv, .Lfunc_end5-_ZNSt6thread24_M_thread_deps_never_runEv
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEED0Ev,"axG",@progbits,_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEED0Ev,comdat
	.weak	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEED0Ev // -- Begin function _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEED0Ev
	.p2align	2
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEED0Ev,@function
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEED0Ev: // @_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEED0Ev
	.cfi_startproc
// %bb.0:
	stp	x29, x30, [sp, #-32]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 32
	str	x19, [sp, #16]                  // 8-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 32
	.cfi_offset w19, -16
	.cfi_offset w30, -24
	.cfi_offset w29, -32
	mov	x19, x0
	bl	_ZNSt6thread6_StateD2Ev
	mov	x0, x19
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	b	_ZdlPv
.Lfunc_end6:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEED0Ev, .Lfunc_end6-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEED0Ev
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEE6_M_runEv,"axG",@progbits,_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEE6_M_runEv,comdat
	.weak	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEE6_M_runEv // -- Begin function _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEE6_M_runEv
	.p2align	2
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEE6_M_runEv,@function
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEE6_M_runEv: // @_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEE6_M_runEv
	.cfi_startproc
// %bb.0:
	ldr	w8, [x0, #8]
	ldr	x1, [x0, #16]
	mov	w0, w8
	br	x1
.Lfunc_end7:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEE6_M_runEv, .Lfunc_end7-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEE6_M_runEv
	.cfi_endproc
                                        // -- End function
	.section	.text.__clang_call_terminate,"axG",@progbits,__clang_call_terminate,comdat
	.hidden	__clang_call_terminate          // -- Begin function __clang_call_terminate
	.weak	__clang_call_terminate
	.p2align	2
	.type	__clang_call_terminate,@function
__clang_call_terminate:                 // @__clang_call_terminate
	.cfi_startproc
// %bb.0:
	stp	x29, x30, [sp, #-16]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 16
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	bl	__cxa_begin_catch
	bl	_ZSt9terminatev
.Lfunc_end8:
	.size	__clang_call_terminate, .Lfunc_end8-__clang_call_terminate
	.cfi_endproc
                                        // -- End function
	.text
	.p2align	2                               // -- Begin function _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEED0Ev
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEED0Ev,@function
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEED0Ev: // @"_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEED0Ev"
	.cfi_startproc
// %bb.0:
	stp	x29, x30, [sp, #-32]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 32
	str	x19, [sp, #16]                  // 8-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 32
	.cfi_offset w19, -16
	.cfi_offset w30, -24
	.cfi_offset w29, -32
	mov	x19, x0
	bl	_ZNSt6thread6_StateD2Ev
	mov	x0, x19
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	b	_ZdlPv
.Lfunc_end9:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEED0Ev, .Lfunc_end9-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEED0Ev
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEE6_M_runEv
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEE6_M_runEv,@function
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEE6_M_runEv: // @"_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEE6_M_runEv"
	.cfi_startproc
// %bb.0:
	stp	x29, x30, [sp, #-80]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 80
	stp	x26, x25, [sp, #16]             // 16-byte Folded Spill
	stp	x24, x23, [sp, #32]             // 16-byte Folded Spill
	stp	x22, x21, [sp, #48]             // 16-byte Folded Spill
	stp	x20, x19, [sp, #64]             // 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 80
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -24
	.cfi_offset w22, -32
	.cfi_offset w23, -40
	.cfi_offset w24, -48
	.cfi_offset w25, -56
	.cfi_offset w26, -64
	.cfi_offset w30, -72
	.cfi_offset w29, -80
	mov	x19, x0
	mov	w22, wzr
	mov	w23, #15                        // =0xf
	adrp	x24, .L.str.6
	add	x24, x24, :lo12:.L.str.6
	b	.LBB10_2
.LBB10_1:                               //   in Loop: Header=BB10_2 Depth=1
	strb	w26, [x8, x21]
	add	w22, w22, #1
	ldr	x8, [x20]
	cmp	w22, #2000
	str	x25, [x20, #8]
	strb	wzr, [x8, x25]
	b.eq	.LBB10_4
.LBB10_2:                               // =>This Inner Loop Header: Depth=1
	ldr	x20, [x19, #8]
	ldp	x8, x21, [x20]
	mov	x9, x20
	ldr	x10, [x9, #16]!
	cmp	x8, x9
	and	x9, x22, #0x1
	add	x25, x21, #1
	csel	x10, x23, x10, eq
	ldrb	w26, [x24, x9]
	cmp	x25, x10
	b.ls	.LBB10_1
// %bb.3:                               //   in Loop: Header=BB10_2 Depth=1
	mov	x0, x20
	mov	x1, x21
	mov	x2, xzr
	mov	x3, xzr
	mov	w4, #1                          // =0x1
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEmmPKcm
	ldr	x8, [x20]
	b	.LBB10_1
.LBB10_4:
	.cfi_def_cfa wsp, 80
	ldp	x20, x19, [sp, #64]             // 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             // 16-byte Folded Reload
	ldp	x24, x23, [sp, #32]             // 16-byte Folded Reload
	ldp	x26, x25, [sp, #16]             // 16-byte Folded Reload
	ldp	x29, x30, [sp], #80             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w22
	.cfi_restore w23
	.cfi_restore w24
	.cfi_restore w25
	.cfi_restore w26
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end10:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEE6_M_runEv, .Lfunc_end10-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEE6_M_runEv
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEmmPKcm,"axG",@progbits,_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEmmPKcm,comdat
	.weak	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEmmPKcm // -- Begin function _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEmmPKcm
	.p2align	2
	.type	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEmmPKcm,@function
_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEmmPKcm: // @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEmmPKcm
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #112
	.cfi_def_cfa_offset 112
	stp	x29, x30, [sp, #16]             // 16-byte Folded Spill
	stp	x28, x27, [sp, #32]             // 16-byte Folded Spill
	stp	x26, x25, [sp, #48]             // 16-byte Folded Spill
	stp	x24, x23, [sp, #64]             // 16-byte Folded Spill
	stp	x22, x21, [sp, #80]             // 16-byte Folded Spill
	stp	x20, x19, [sp, #96]             // 16-byte Folded Spill
	add	x29, sp, #16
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
	ldp	x20, x28, [x0]
	mov	x27, x0
	sub	x8, x4, x2
	ldr	x9, [x27, #16]!
	str	x3, [sp, #8]                    // 8-byte Folded Spill
	add	x26, x8, x28
	cmp	x20, x27
	mov	w8, #15                         // =0xf
	csel	x8, x8, x9, eq
	tbnz	x26, #63, .LBB11_22
// %bb.1:
	mov	x21, x4
	mov	x22, x2
	mov	x19, x0
	mov	x23, x1
	cmp	x26, x8
	b.ls	.LBB11_3
// %bb.2:
	lsl	x8, x8, #1
	mov	x9, #9223372036854775807        // =0x7fffffffffffffff
	cmp	x8, x9
	csel	x9, x8, x9, lo
	cmp	x26, x8
	csel	x26, x9, x26, lo
.LBB11_3:
	adds	x0, x26, #1
	b.mi	.LBB11_21
// %bb.4:
	bl	_Znwm
	mov	x25, x0
	cbz	x23, .LBB11_8
// %bb.5:
	cmp	x23, #1
	b.ne	.LBB11_7
// %bb.6:
	ldrb	w8, [x20]
	strb	w8, [x25]
	b	.LBB11_8
.LBB11_7:
	mov	x0, x25
	mov	x1, x20
	mov	x2, x23
	bl	memcpy
.LBB11_8:
	ldr	x1, [sp, #8]                    // 8-byte Folded Reload
	add	x24, x22, x23
	cbz	x1, .LBB11_12
// %bb.9:
	cbz	x21, .LBB11_12
// %bb.10:
	cmp	x21, #1
	b.ne	.LBB11_16
// %bb.11:
	ldrb	w8, [x1]
	strb	w8, [x25, x23]
.LBB11_12:
	cmp	x28, x24
	b.eq	.LBB11_17
.LBB11_13:
	sub	x2, x28, x24
	cbz	x2, .LBB11_17
// %bb.14:
	cmp	x2, #1
	add	x8, x25, x23
	add	x9, x20, x23
	b.ne	.LBB11_20
// %bb.15:
	ldrb	w9, [x9, x22]
	strb	w9, [x8, x21]
	cmp	x20, x27
	b.ne	.LBB11_18
	b	.LBB11_19
.LBB11_16:
	add	x0, x25, x23
	mov	x2, x21
	bl	memcpy
	cmp	x28, x24
	b.ne	.LBB11_13
.LBB11_17:
	cmp	x20, x27
	b.eq	.LBB11_19
.LBB11_18:
	mov	x0, x20
	bl	_ZdlPv
.LBB11_19:
	str	x25, [x19]
	str	x26, [x19, #16]
	.cfi_def_cfa wsp, 112
	ldp	x20, x19, [sp, #96]             // 16-byte Folded Reload
	ldp	x22, x21, [sp, #80]             // 16-byte Folded Reload
	ldp	x24, x23, [sp, #64]             // 16-byte Folded Reload
	ldp	x26, x25, [sp, #48]             // 16-byte Folded Reload
	ldp	x28, x27, [sp, #32]             // 16-byte Folded Reload
	ldp	x29, x30, [sp, #16]             // 16-byte Folded Reload
	add	sp, sp, #112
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
.LBB11_20:
	.cfi_restore_state
	add	x0, x8, x21
	add	x1, x9, x22
	bl	memcpy
	cmp	x20, x27
	b.ne	.LBB11_18
	b	.LBB11_19
.LBB11_21:
	bl	_ZSt17__throw_bad_allocv
.LBB11_22:
	adrp	x0, .L.str.7
	add	x0, x0, :lo12:.L.str.7
	bl	_ZSt20__throw_length_errorPKc
.Lfunc_end11:
	.size	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEmmPKcm, .Lfunc_end11-_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEmmPKcm
	.cfi_endproc
                                        // -- End function
	.section	.text._ZTW5state,"axG",@progbits,_ZTW5state,comdat
	.hidden	_ZTW5state                      // -- Begin function _ZTW5state
	.weak	_ZTW5state
	.p2align	2
	.type	_ZTW5state,@function
_ZTW5state:                             // @_ZTW5state
	.cfi_startproc
// %bb.0:
	mrs	x8, TPIDR_EL0
	add	x8, x8, :tprel_hi12:state
	add	x0, x8, :tprel_lo12_nc:state
	ret
.Lfunc_end12:
	.size	_ZTW5state, .Lfunc_end12-_ZTW5state
	.cfi_endproc
                                        // -- End function
	.type	state,@object                   // @state
	.section	.tbss,"awT",@nobits
	.globl	state
	.p2align	2, 0x0
state:
	.word	0                               // 0x0
	.size	state, 4

	.type	.L.str,@object                  // @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"%d\n"
	.size	.L.str, 4

	.type	_ZL4sums,@object                // @_ZL4sums
	.local	_ZL4sums
	.comm	_ZL4sums,32,8
	.type	.L.str.1,@object                // @.str.1
.L.str.1:
	.asciz	"%.6f\n"
	.size	.L.str.1, 6

	.type	.L.str.2,@object                // @.str.2
.L.str.2:
	.asciz	"%zu %c\n"
	.size	.L.str.2, 8

	.type	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE,@object // @_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE
	.section	.rodata._ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE,"aG",@progbits,_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE,comdat
	.weak	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE
	.p2align	3, 0x0
_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE:
	.xword	0
	.xword	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE
	.xword	_ZNSt6thread6_StateD2Ev
	.xword	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEED0Ev
	.xword	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEE6_M_runEv
	.size	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE, 40

	.type	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE,@object // @_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE
	.section	.rodata._ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE,"aG",@progbits,_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE,comdat
	.weak	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE
_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE:
	.asciz	"NSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE"
	.size	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE, 60

	.type	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE,@object // @_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE
	.section	.rodata._ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE,"aG",@progbits,_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE,comdat
	.weak	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE
	.p2align	3, 0x0
_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE:
	.xword	_ZTVN10__cxxabiv120__si_class_type_infoE+16
	.xword	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE
	.xword	_ZTINSt6thread6_StateE
	.size	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE, 24

	.type	.L.str.3,@object                // @.str.3
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.3:
	.asciz	"vector::_M_realloc_insert"
	.size	.L.str.3, 26

	.type	_ZL5sieve,@object               // @_ZL5sieve
	.local	_ZL5sieve
	.comm	_ZL5sieve,32768,1
	.type	_ZL4lock,@object                // @_ZL4lock
	.local	_ZL4lock
	.comm	_ZL4lock,48,8
	.type	_ZL6primes,@object              // @_ZL6primes
	.local	_ZL6primes
	.comm	_ZL6primes,4,4
	.type	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEEE,@object // @"_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEEE"
	.section	.rodata,"a",@progbits
	.p2align	3, 0x0
_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEEE:
	.xword	0
	.xword	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEEE
	.xword	_ZNSt6thread6_StateD2Ev
	.xword	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEED0Ev
	.xword	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEE6_M_runEv
	.size	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEEE, 40

	.type	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEEE,@object // @"_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEEE"
_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEEE:
	.asciz	"NSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEEE"
	.size	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEEE, 65

	.type	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEEE,@object // @"_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEEE"
	.p2align	3, 0x0
_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEEE:
	.xword	_ZTVN10__cxxabiv120__si_class_type_infoE+16
	.xword	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEEE
	.xword	_ZTINSt6thread6_StateE
	.size	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEEE, 24

	.type	.L.str.6,@object                // @.str.6
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.6:
	.asciz	"ab"
	.size	.L.str.6, 3

	.type	.L.str.7,@object                // @.str.7
.L.str.7:
	.asciz	"basic_string::_M_create"
	.size	.L.str.7, 24

	.section	".linker-options","e",@llvm_linker_options
	.hidden	DW.ref.__gxx_personality_v0
	.weak	DW.ref.__gxx_personality_v0
	.section	.data.DW.ref.__gxx_personality_v0,"awG",@progbits,DW.ref.__gxx_personality_v0,comdat
	.p2align	3, 0x0
	.type	DW.ref.__gxx_personality_v0,@object
	.size	DW.ref.__gxx_personality_v0, 8
DW.ref.__gxx_personality_v0:
	.xword	__gxx_personality_v0
	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym _ZL4worki
	.addrsig_sym __gxx_personality_v0
	.addrsig_sym _ZNSt6thread24_M_thread_deps_never_runEv
	.addrsig_sym _Unwind_Resume
	.addrsig_sym _ZTVN10__cxxabiv120__si_class_type_infoE
	.addrsig_sym _ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE
	.addrsig_sym _ZTINSt6thread6_StateE
	.addrsig_sym _ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE
	.addrsig_sym _ZL4lock
	.addrsig_sym _ZL6primes
	.addrsig_sym _ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEEE
	.addrsig_sym _ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEEE
