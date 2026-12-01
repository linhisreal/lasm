	.text
	.file	"tasks.cpp"
	.section	.text._ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev,"axG",@progbits,_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev,comdat
	.weak	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev // -- Begin function _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev
	.p2align	2
	.type	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev,@function
_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev: // @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev
	.cfi_startproc
// %bb.0:
	mov	x8, x0
	ldr	x0, [x8], #16
	cmp	x0, x8
	b.eq	.LBB0_2
// %bb.1:
	b	_ZdlPv
.LBB0_2:
	ret
.Lfunc_end0:
	.size	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev, .Lfunc_end0-_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev
	.cfi_endproc
                                        // -- End function
	.section	.text._ZN4LoudD2Ev,"axG",@progbits,_ZN4LoudD2Ev,comdat
	.weak	_ZN4LoudD2Ev                    // -- Begin function _ZN4LoudD2Ev
	.p2align	2
	.type	_ZN4LoudD2Ev,@function
_ZN4LoudD2Ev:                           // @_ZN4LoudD2Ev
	.cfi_startproc
// %bb.0:
	ldr	w1, [x0]
	cbz	w1, .LBB1_2
// %bb.1:
	adrp	x0, .L.str.9
	add	x0, x0, :lo12:.L.str.9
	b	printf
.LBB1_2:
	ret
.Lfunc_end1:
	.size	_ZN4LoudD2Ev, .Lfunc_end1-_ZN4LoudD2Ev
	.cfi_endproc
                                        // -- End function
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0                          // -- Begin function main
.LCPI2_0:
	.xword	0                               // 0x0
	.xword	3000000                         // 0x2dc6c0
.LCPI2_2:
	.xword	0                               // 0x0
	.xword	2000000                         // 0x1e8480
.LCPI2_3:
	.xword	0                               // 0x0
	.xword	1000000                         // 0xf4240
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3, 0x0
.LCPI2_1:
	.word	1                               // 0x1
	.word	4                               // 0x4
	.text
	.globl	main
	.p2align	2
	.type	main,@function
main:                                   // @main
.Lfunc_begin0:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception0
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
	sub	sp, sp, #704
	adrp	x8, stdout
	mov	x1, xzr
	mov	w2, #2                          // =0x2
	ldr	x0, [x8, :lo12:stdout]
	mov	x3, xzr
	add	x20, sp, #144
	bl	setvbuf
	movi	v0.2d, #0000000000000000
	mov	x19, xzr
	mov	w25, wzr
	mov	x27, #1152921504606846975       // =0xfffffffffffffff
	sub	x28, x29, #32
	stur	wzr, [x29, #-20]
	stur	xzr, [x29, #-32]
	stur	xzr, [x29, #-48]
	stp	q0, q0, [x20, #480]
	adrp	x20, _ZNSt6thread24_M_thread_deps_never_runEv
	add	x20, x20, :lo12:_ZNSt6thread24_M_thread_deps_never_runEv
	stp	xzr, xzr, [sp, #384]
	str	xzr, [sp, #400]
	b	.LBB2_3
.LBB2_1:                                //   in Loop: Header=BB2_3 Depth=1
	ldr	x8, [sp, #392]
	add	x19, x8, #8
	str	x19, [sp, #392]
.LBB2_2:                                //   in Loop: Header=BB2_3 Depth=1
	add	w25, w25, #1
	cmp	w25, #4
	b.eq	.LBB2_28
.LBB2_3:                                // =>This Loop Header: Depth=1
                                        //     Child Loop BB2_22 Depth 2
                                        //     Child Loop BB2_24 Depth 2
	ldr	x8, [sp, #400]
	cmp	x19, x8
	b.eq	.LBB2_8
// %bb.4:                               //   in Loop: Header=BB2_3 Depth=1
	str	xzr, [x19]
.Ltmp0:
	mov	w0, #40                         // =0x28
	bl	_Znwm
.Ltmp1:
// %bb.5:                               //   in Loop: Header=BB2_3 Depth=1
	adrp	x8, _ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEEE+16
	add	x8, x8, :lo12:_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEEE+16
	str	w25, [x0, #8]
	str	x8, [x0]
	sub	x8, x29, #20
	str	x8, [x0, #16]
	sub	x8, x29, #80
	stp	x8, x28, [x0, #24]
	str	x0, [sp, #64]
.Ltmp2:
	add	x1, sp, #64
	mov	x0, x19
	mov	x2, x20
	bl	_ZNSt6thread15_M_start_threadESt10unique_ptrINS_6_StateESt14default_deleteIS1_EEPFvvE
.Ltmp3:
// %bb.6:                               //   in Loop: Header=BB2_3 Depth=1
	ldr	x0, [sp, #64]
	cbz	x0, .LBB2_1
// %bb.7:                               //   in Loop: Header=BB2_3 Depth=1
	ldr	x8, [x0]
	ldr	x8, [x8, #8]
	blr	x8
	b	.LBB2_1
.LBB2_8:                                //   in Loop: Header=BB2_3 Depth=1
	ldr	x22, [sp, #384]
	mov	x8, #9223372036854775800        // =0x7ffffffffffffff8
	sub	x26, x19, x22
	cmp	x26, x8
	b.eq	.LBB2_235
// %bb.9:                               //   in Loop: Header=BB2_3 Depth=1
	asr	x23, x26, #3
	cmp	x23, #1
	csinc	x8, x23, xzr, hi
	adds	x9, x8, x23
	cmp	x9, x27
	csel	x9, x9, x27, lo
	cmn	x8, x23
	csel	x24, x27, x9, hs
	cbz	x24, .LBB2_12
// %bb.10:                              //   in Loop: Header=BB2_3 Depth=1
	lsl	x0, x24, #3
.Ltmp5:
	bl	_Znwm
.Ltmp6:
// %bb.11:                              //   in Loop: Header=BB2_3 Depth=1
	mov	x21, x0
	b	.LBB2_13
.LBB2_12:                               //   in Loop: Header=BB2_3 Depth=1
	mov	x21, xzr
.LBB2_13:                               //   in Loop: Header=BB2_3 Depth=1
	add	x23, x21, x23, lsl #3
	str	xzr, [x23]
.Ltmp8:
	mov	w0, #40                         // =0x28
	bl	_Znwm
.Ltmp9:
// %bb.14:                              //   in Loop: Header=BB2_3 Depth=1
	adrp	x8, _ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEEE+16
	add	x8, x8, :lo12:_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEEE+16
	str	w25, [x0, #8]
	str	x8, [x0]
	sub	x8, x29, #20
	str	x8, [x0, #16]
	sub	x8, x29, #80
	stp	x8, x28, [x0, #24]
	str	x0, [sp, #64]
.Ltmp11:
	add	x1, sp, #64
	mov	x0, x23
	mov	x2, x20
	bl	_ZNSt6thread15_M_start_threadESt10unique_ptrINS_6_StateESt14default_deleteIS1_EEPFvvE
.Ltmp12:
// %bb.15:                              //   in Loop: Header=BB2_3 Depth=1
	ldr	x0, [sp, #64]
	cbz	x0, .LBB2_17
// %bb.16:                              //   in Loop: Header=BB2_3 Depth=1
	ldr	x8, [x0]
	ldr	x8, [x8, #8]
	blr	x8
.LBB2_17:                               //   in Loop: Header=BB2_3 Depth=1
	movi	v2.2d, #0000000000000000
	cmp	x22, x19
	mov	x23, x21
	b.eq	.LBB2_25
// %bb.18:                              //   in Loop: Header=BB2_3 Depth=1
	sub	x9, x26, #8
	mov	x23, x21
	mov	x8, x22
	cmp	x9, #40
	b.lo	.LBB2_24
// %bb.19:                              //   in Loop: Header=BB2_3 Depth=1
	and	x8, x9, #0xfffffffffffffff8
	add	x10, x22, x8
	add	x10, x10, #8
	cmp	x21, x10
	b.hs	.LBB2_21
// %bb.20:                              //   in Loop: Header=BB2_3 Depth=1
	add	x8, x21, x8
	mov	x23, x21
	add	x8, x8, #8
	cmp	x22, x8
	mov	x8, x22
	b.lo	.LBB2_24
.LBB2_21:                               //   in Loop: Header=BB2_3 Depth=1
	lsr	x8, x9, #3
	add	x11, x22, #16
	add	x12, x21, #16
	add	x9, x8, #1
	and	x10, x9, #0x3ffffffffffffffc
	lsl	x8, x10, #3
	mov	x13, x10
	add	x23, x21, x8
	add	x8, x22, x8
.LBB2_22:                               //   Parent Loop BB2_3 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	ldp	q0, q1, [x11, #-16]
	subs	x13, x13, #4
	stp	q0, q1, [x12, #-16]
	add	x12, x12, #32
	stp	q2, q2, [x11, #-16]
	add	x11, x11, #32
	b.ne	.LBB2_22
// %bb.23:                              //   in Loop: Header=BB2_3 Depth=1
	cmp	x9, x10
	b.eq	.LBB2_25
.LBB2_24:                               //   Parent Loop BB2_3 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	ldr	x9, [x8]
	str	x9, [x23], #8
	str	xzr, [x8], #8
	cmp	x8, x19
	b.ne	.LBB2_24
.LBB2_25:                               //   in Loop: Header=BB2_3 Depth=1
	cbz	x22, .LBB2_27
// %bb.26:                              //   in Loop: Header=BB2_3 Depth=1
	mov	x0, x22
	bl	_ZdlPv
.LBB2_27:                               //   in Loop: Header=BB2_3 Depth=1
	add	x8, x21, x24, lsl #3
	add	x19, x23, #8
	stp	x21, x19, [sp, #384]
	str	x8, [sp, #400]
	b	.LBB2_2
.LBB2_28:
	ldr	x20, [sp, #384]
	cmp	x20, x19
	b.eq	.LBB2_36
// %bb.29:
	mov	x21, x20
.LBB2_30:                               // =>This Inner Loop Header: Depth=1
.Ltmp20:
	mov	x0, x21
	bl	_ZNSt6thread4joinEv
.Ltmp21:
// %bb.31:                              //   in Loop: Header=BB2_30 Depth=1
	add	x21, x21, #8
	cmp	x21, x19
	b.ne	.LBB2_30
// %bb.32:
	cmp	x20, x19
	b.eq	.LBB2_36
// %bb.33:
	mov	x8, x20
.LBB2_34:                               // =>This Inner Loop Header: Depth=1
	ldr	x9, [x8]
	cbnz	x9, .LBB2_385
// %bb.35:                              //   in Loop: Header=BB2_34 Depth=1
	add	x8, x8, #8
	cmp	x8, x19
	b.ne	.LBB2_34
.LBB2_36:
	cbz	x20, .LBB2_38
// %bb.37:
	mov	x0, x20
	bl	_ZdlPv
.LBB2_38:
	mrs	x20, TPIDR_EL0
	sub	x9, x29, #20
	add	x8, x20, :tprel_hi12:__tls_guard
	add	x10, x20, :tprel_hi12:own
	ldar	w1, [x9]
	add	x8, x8, :tprel_lo12_nc:__tls_guard
	add	x9, x10, :tprel_lo12_nc:own
	ldur	x2, [x29, #-32]
	ldrb	w10, [x8]
	ldr	w3, [x9]
	cbz	w10, .LBB2_231
.LBB2_39:
	add	x8, x20, :tprel_hi12:_Z4textB5cxx11
	adrp	x0, .L.str.2
	add	x0, x0, :lo12:.L.str.2
	add	x8, x8, :tprel_lo12_nc:_Z4textB5cxx11
	ldr	x4, [x8]
	bl	printf
	movi	v0.2d, #0000000000000000
	add	x23, sp, #384
	add	x19, sp, #144
	add	x0, x23, #48
	str	xzr, [sp, #416]
	stp	q0, q0, [x19, #240]
	bl	_ZNSt18condition_variableC1Ev
	add	x0, x23, #96
	bl	_ZNSt18condition_variableC1Ev
	movi	v0.2d, #0000000000000000
	stp	q0, q0, [x19, #400]
	stp	q0, q0, [x19, #432]
	str	q0, [x19, #384]
.Ltmp23:
	add	x0, x23, #144
	mov	x1, xzr
	bl	_ZNSt11_Deque_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_initialize_mapEm
.Ltmp24:
// %bb.40:
	strb	wzr, [sp, #608]
	stp	xzr, xzr, [sp, #368]
.Ltmp26:
	mov	w0, #24                         // =0x18
	bl	_Znwm
.Ltmp27:
// %bb.41:
	adrp	x8, _ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_4EEEEEE+16
	add	x8, x8, :lo12:_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_4EEEEEE+16
	add	x9, sp, #384
	stp	x8, x9, [x0]
	add	x8, sp, #376
	str	x8, [x0, #16]
	str	x0, [sp, #64]
.Ltmp29:
	adrp	x2, _ZNSt6thread24_M_thread_deps_never_runEv
	add	x2, x2, :lo12:_ZNSt6thread24_M_thread_deps_never_runEv
	add	x0, sp, #368
	add	x1, sp, #64
	bl	_ZNSt6thread15_M_start_threadESt10unique_ptrINS_6_StateESt14default_deleteIS1_EEPFvvE
.Ltmp30:
// %bb.42:
	ldr	x0, [sp, #64]
	cbz	x0, .LBB2_44
// %bb.43:
	ldr	x8, [x0]
	ldr	x8, [x8, #8]
	blr	x8
.LBB2_44:
	add	x8, sp, #336
	mov	x19, xzr
	mov	w22, #120                       // =0x78
	add	x21, x8, #16
	b	.LBB2_46
.LBB2_45:                               //   in Loop: Header=BB2_46 Depth=1
	add	x19, x19, #1
	cmp	x19, #100
	b.eq	.LBB2_56
.LBB2_46:                               // =>This Inner Loop Header: Depth=1
	cmp	x19, #16
	str	x21, [sp, #336]
	b.lo	.LBB2_49
// %bb.47:                              //   in Loop: Header=BB2_46 Depth=1
.Ltmp32:
	add	x0, x19, #1
	bl	_Znwm
.Ltmp33:
// %bb.48:                              //   in Loop: Header=BB2_46 Depth=1
	mov	x20, x0
	str	x0, [sp, #336]
	str	x19, [sp, #352]
	b	.LBB2_52
.LBB2_49:                               //   in Loop: Header=BB2_46 Depth=1
	mov	x20, x21
	cbz	w19, .LBB2_53
// %bb.50:                              //   in Loop: Header=BB2_46 Depth=1
	cmp	w19, #1
	mov	x20, x21
	b.ne	.LBB2_52
// %bb.51:                              //   in Loop: Header=BB2_46 Depth=1
	mov	x20, x21
	strb	w22, [sp, #352]
	b	.LBB2_53
.LBB2_52:                               //   in Loop: Header=BB2_46 Depth=1
	mov	x0, x20
	mov	w1, #120                        // =0x78
	mov	x2, x19
	bl	memset
.LBB2_53:                               //   in Loop: Header=BB2_46 Depth=1
	str	x19, [sp, #344]
	strb	wzr, [x20, x19]
.Ltmp35:
	add	x0, sp, #384
	add	x1, sp, #336
	bl	_ZN7ChannelINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE3putES5_
.Ltmp36:
// %bb.54:                              //   in Loop: Header=BB2_46 Depth=1
	ldr	x0, [sp, #336]
	cmp	x0, x21
	b.eq	.LBB2_45
// %bb.55:                              //   in Loop: Header=BB2_46 Depth=1
	bl	_ZdlPv
	b	.LBB2_45
.LBB2_56:
	add	x0, sp, #384
	bl	pthread_mutex_lock
	cbnz	w0, .LBB2_239
// %bb.57:
	mov	w8, #1                          // =0x1
	add	x0, x23, #48
	strb	w8, [sp, #608]
	bl	_ZNSt18condition_variable10notify_allEv
	add	x0, sp, #384
	bl	pthread_mutex_unlock
.Ltmp40:
	add	x0, sp, #368
	bl	_ZNSt6thread4joinEv
.Ltmp41:
// %bb.58:
	ldr	x1, [sp, #376]
	adrp	x0, .L.str.3
	add	x0, x0, :lo12:.L.str.3
	bl	printf
	stp	xzr, xzr, [sp, #64]
.Ltmp43:
	mov	w0, #80                         // =0x50
	bl	_Znwm
.Ltmp44:
// %bb.59:
	movi	v0.2s, #1
	adrp	x8, _ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE+16
	add	x8, x8, :lo12:_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE+16
	mov	x20, x0
	str	x8, [x0]
	adrp	x8, _ZTVNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEE+16
	add	x8, x8, :lo12:_ZTVNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEE+16
	mov	x21, x0
	str	xzr, [x0, #24]
	str	wzr, [x0, #32]
	str	x8, [x21, #16]!
	str	d0, [x0, #8]
	strb	wzr, [x0, #36]
	str	wzr, [x0, #40]
	str	xzr, [x0, #48]
	str	wzr, [x0, #56]
.Ltmp46:
	mov	w0, #24                         // =0x18
	bl	_Znwm
.Ltmp47:
// %bb.60:
.Ltmp49:
	mov	x19, x0
	bl	_ZNSt13__future_base12_Result_baseC2Ev
.Ltmp50:
// %bb.61:
	adrp	x22, _ZTVNSt13__future_base7_ResultIiEE+16
	add	x22, x22, :lo12:_ZTVNSt13__future_base7_ResultIiEE+16
	mov	w8, #21                         // =0x15
	str	x22, [x19]
	strb	wzr, [x19, #20]
	str	x19, [x20, #64]
	str	w8, [x20, #72]
	str	xzr, [sp, #176]
.Ltmp52:
	mov	w0, #32                         // =0x20
	bl	_Znwm
.Ltmp53:
// %bb.62:
	adrp	x8, _ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_5iEEEEiEEFvvEPS8_EEEEEE+16
	add	x8, x8, :lo12:_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_5iEEEEiEEFvvEPS8_EEEEEE+16
	str	x0, [sp, #280]
	stp	x8, x21, [x0]
	adrp	x8, _ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiE6_M_runEv
	add	x8, x8, :lo12:_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiE6_M_runEv
	stp	x8, xzr, [x0, #16]
.Ltmp55:
	adrp	x2, _ZNSt6thread24_M_thread_deps_never_runEv
	add	x2, x2, :lo12:_ZNSt6thread24_M_thread_deps_never_runEv
	add	x0, sp, #176
	add	x1, sp, #280
	bl	_ZNSt6thread15_M_start_threadESt10unique_ptrINS_6_StateESt14default_deleteIS1_EEPFvvE
.Ltmp56:
// %bb.63:
	ldr	x0, [sp, #280]
	cbz	x0, .LBB2_65
// %bb.64:
	ldr	x8, [x0]
	ldr	x8, [x8, #8]
	blr	x8
.LBB2_65:
	ldr	x8, [x20, #48]
	cbnz	x8, .LBB2_385
// %bb.66:
	adrp	x23, __libc_single_threaded
	ldr	x8, [sp, #176]
	stp	x21, x20, [sp, #64]
	ldrb	w9, [x23, :lo12:__libc_single_threaded]
	stp	x21, x20, [sp, #320]
	str	x8, [x20, #48]
	cbz	w9, .LBB2_68
// %bb.67:
	ldr	w8, [x20, #8]
	add	w8, w8, #1
	str	w8, [x20, #8]
	b	.LBB2_69
.LBB2_68:
	add	x1, x20, #8
	mov	w0, #1                          // =0x1
	bl	__aarch64_ldadd4_acq_rel
	ldr	x21, [sp, #320]
	cbz	x21, .LBB2_241
.LBB2_69:
	add	x1, x21, #20
	mov	w0, #1                          // =0x1
	mov	w19, #1                         // =0x1
	bl	__aarch64_swp1_acq_rel
	cbnz	w0, .LBB2_242
// %bb.70:
	ldr	x19, [sp, #72]
	cbz	x19, .LBB2_75
// %bb.71:
	add	x8, x19, #8
	ldar	x0, [x8]
	mov	x8, #4294967297                 // =0x100000001
	cmp	x0, x8
	b.ne	.LBB2_73
// %bb.72:
	ldr	x8, [x19]
	str	xzr, [x19, #8]
	mov	x0, x19
	ldr	x8, [x8, #16]
	blr	x8
	ldr	x8, [x19]
	mov	x0, x19
	ldr	x8, [x8, #24]
	blr	x8
	b	.LBB2_75
.LBB2_73:
	ldrb	w8, [x23, :lo12:__libc_single_threaded]
	cbz	w8, .LBB2_220
// %bb.74:
	sub	w8, w0, #1
	str	w8, [x19, #8]
	cmp	w0, #1
	b.eq	.LBB2_221
.LBB2_75:
	stp	xzr, xzr, [sp, #64]
.Ltmp64:
	mov	w0, #80                         // =0x50
	bl	_Znwm
.Ltmp65:
// %bb.76:
	movi	v0.2s, #1
	adrp	x8, _ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE+16
	add	x8, x8, :lo12:_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE+16
	mov	x20, x0
	str	x8, [x0]
	adrp	x8, _ZTVNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEE+16
	add	x8, x8, :lo12:_ZTVNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEE+16
	mov	x21, x0
	str	xzr, [x0, #24]
	str	wzr, [x0, #32]
	str	x8, [x21, #16]!
	str	d0, [x0, #8]
	strb	wzr, [x0, #36]
	str	wzr, [x0, #40]
	str	xzr, [x0, #48]
	str	wzr, [x0, #56]
.Ltmp67:
	mov	w0, #24                         // =0x18
	bl	_Znwm
.Ltmp68:
// %bb.77:
.Ltmp70:
	mov	x19, x0
	bl	_ZNSt13__future_base12_Result_baseC2Ev
.Ltmp71:
// %bb.78:
	str	x22, [x19]
	strb	wzr, [x19, #20]
	stur	x19, [x20, #64]
	str	xzr, [sp, #176]
.Ltmp73:
	mov	w0, #32                         // =0x20
	bl	_Znwm
.Ltmp74:
// %bb.79:
	adrp	x8, _ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_6EEEEiEEFvvEPS8_EEEEEE+16
	add	x8, x8, :lo12:_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_6EEEEiEEFvvEPS8_EEEEEE+16
	str	x0, [sp, #280]
	stp	x8, x21, [x0]
	adrp	x8, _ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiE6_M_runEv
	add	x8, x8, :lo12:_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiE6_M_runEv
	stp	x8, xzr, [x0, #16]
.Ltmp76:
	adrp	x2, _ZNSt6thread24_M_thread_deps_never_runEv
	add	x2, x2, :lo12:_ZNSt6thread24_M_thread_deps_never_runEv
	add	x0, sp, #176
	add	x1, sp, #280
	bl	_ZNSt6thread15_M_start_threadESt10unique_ptrINS_6_StateESt14default_deleteIS1_EEPFvvE
.Ltmp77:
// %bb.80:
	ldr	x0, [sp, #280]
	cbz	x0, .LBB2_82
// %bb.81:
	ldr	x8, [x0]
	ldr	x8, [x8, #8]
	blr	x8
.LBB2_82:
	ldr	x8, [x20, #48]
	cbnz	x8, .LBB2_385
// %bb.83:
	ldr	x8, [sp, #176]
	ldrb	w9, [x23, :lo12:__libc_single_threaded]
	stp	x21, x20, [sp, #64]
	stp	x21, x20, [sp, #304]
	str	x8, [x20, #48]
	cbz	w9, .LBB2_85
// %bb.84:
	ldr	w8, [x20, #8]
	add	w8, w8, #1
	str	w8, [x20, #8]
	b	.LBB2_86
.LBB2_85:
	add	x1, x20, #8
	mov	w0, #1                          // =0x1
	bl	__aarch64_ldadd4_acq_rel
	ldr	x21, [sp, #304]
	cbz	x21, .LBB2_244
.LBB2_86:
	add	x1, x21, #20
	mov	w0, #1                          // =0x1
	mov	w19, #1                         // =0x1
	bl	__aarch64_swp1_acq_rel
	cbnz	w0, .LBB2_245
// %bb.87:
	ldr	x19, [sp, #72]
	cbz	x19, .LBB2_92
// %bb.88:
	add	x8, x19, #8
	ldar	x0, [x8]
	mov	x8, #4294967297                 // =0x100000001
	cmp	x0, x8
	b.ne	.LBB2_90
// %bb.89:
	ldr	x8, [x19]
	str	xzr, [x19, #8]
	mov	x0, x19
	ldr	x8, [x8, #16]
	blr	x8
	ldr	x8, [x19]
	mov	x0, x19
	ldr	x8, [x8, #24]
	blr	x8
	b	.LBB2_92
.LBB2_90:
	ldrb	w8, [x23, :lo12:__libc_single_threaded]
	cbz	w8, .LBB2_222
// %bb.91:
	sub	w8, w0, #1
	str	w8, [x19, #8]
	cmp	w0, #1
	b.eq	.LBB2_223
.LBB2_92:
.Ltmp85:
	add	x0, sp, #320
	bl	_ZNSt6futureIiE3getEv
	mov	w1, w0
.Ltmp86:
// %bb.93:
	adrp	x0, .L.str.4
	add	x0, x0, :lo12:.L.str.4
	bl	printf
.Ltmp88:
	add	x0, sp, #304
	bl	_ZNSt6futureIiE3getEv
.Ltmp89:
.LBB2_94:
.Ltmp94:
	mov	w0, #48                         // =0x30
	bl	_Znwm
.Ltmp95:
// %bb.95:
	movi	v0.2s, #1
	adrp	x8, _ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE+16
	add	x8, x8, :lo12:_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE+16
	str	x8, [x0]
	adrp	x8, _ZTVNSt13__future_base13_State_baseV2E+16
	add	x8, x8, :lo12:_ZTVNSt13__future_base13_State_baseV2E+16
	mov	x9, x0
	str	xzr, [x0, #24]
	str	wzr, [x0, #32]
	str	x8, [x9, #16]!
	str	d0, [x0, #8]
	strb	wzr, [x0, #36]
	str	wzr, [x0, #40]
	stp	x9, x0, [sp, #280]
.Ltmp97:
	mov	w0, #24                         // =0x18
	bl	_Znwm
.Ltmp98:
// %bb.96:
.Ltmp100:
	mov	x19, x0
	bl	_ZNSt13__future_base12_Result_baseC2Ev
.Ltmp101:
// %bb.97:
	ldp	x8, x9, [sp, #280]
	str	x22, [x19]
	strb	wzr, [x19, #20]
	str	x19, [sp, #296]
	stp	x8, x9, [sp, #264]
	cbz	x9, .LBB2_100
// %bb.98:
	ldrb	w10, [x23, :lo12:__libc_single_threaded]
	cbz	w10, .LBB2_216
// %bb.99:
	ldr	w10, [x9, #8]
	add	w10, w10, #1
	str	w10, [x9, #8]
.LBB2_100:
	cbz	x8, .LBB2_217
.LBB2_101:
	add	x1, x8, #20
	mov	w0, #1                          // =0x1
	mov	w19, #1                         // =0x1
	bl	__aarch64_swp1_acq_rel
	cbnz	w0, .LBB2_218
// %bb.102:
	mov	w8, #5                          // =0x5
	str	x8, [sp, #64]
.Ltmp103:
	add	x0, sp, #264
	add	x1, sp, #64
	bl	_ZNKSt14__basic_futureIiE8wait_forIlSt5ratioILl1ELl1000EEEESt13future_statusRKNSt6chrono8durationIT_T0_EE
.Ltmp104:
// %bb.103:
	cmp	w0, #1
	adrp	x0, .L.str.4
	add	x0, x0, :lo12:.L.str.4
	cset	w1, eq
	bl	printf
	str	xzr, [sp, #176]
.Ltmp106:
	mov	w0, #16                         // =0x10
	bl	_Znwm
.Ltmp107:
// %bb.104:
	adrp	x8, _ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_7EEEEEE+16
	add	x8, x8, :lo12:_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_7EEEEEE+16
	add	x9, sp, #280
	stp	x8, x9, [x0]
	str	x0, [sp, #64]
.Ltmp109:
	adrp	x2, _ZNSt6thread24_M_thread_deps_never_runEv
	add	x2, x2, :lo12:_ZNSt6thread24_M_thread_deps_never_runEv
	add	x0, sp, #176
	add	x1, sp, #64
	bl	_ZNSt6thread15_M_start_threadESt10unique_ptrINS_6_StateESt14default_deleteIS1_EEPFvvE
.Ltmp110:
// %bb.105:
	ldr	x0, [sp, #64]
	cbz	x0, .LBB2_107
// %bb.106:
	ldr	x8, [x0]
	ldr	x8, [x8, #8]
	blr	x8
.LBB2_107:
.Ltmp112:
	add	x0, sp, #176
	bl	_ZNSt6thread4joinEv
.Ltmp113:
// %bb.108:
	ldr	x8, [sp, #176]
	cbnz	x8, .LBB2_385
// %bb.109:
.Ltmp115:
	add	x0, sp, #264
	bl	_ZNSt6futureIiE3getEv
	mov	w1, w0
.Ltmp116:
// %bb.110:
	adrp	x0, .L.str.4
	add	x0, x0, :lo12:.L.str.4
	bl	printf
	add	x8, sp, #256
	str	xzr, [sp, #240]
	stp	x8, xzr, [sp, #248]
.Ltmp118:
	mov	w0, #24                         // =0x18
	bl	_Znwm
.Ltmp119:
// %bb.111:
	adrp	x8, _ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_9EEEEEE+16
	add	x8, x8, :lo12:_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_9EEEEEE+16
	add	x9, sp, #260
	stp	x8, x9, [x0]
	add	x8, sp, #248
	str	x8, [x0, #16]
	str	x0, [sp, #64]
.Ltmp121:
	adrp	x2, _ZNSt6thread24_M_thread_deps_never_runEv
	add	x2, x2, :lo12:_ZNSt6thread24_M_thread_deps_never_runEv
	add	x0, sp, #240
	add	x1, sp, #64
	bl	_ZNSt6thread15_M_start_threadESt10unique_ptrINS_6_StateESt14default_deleteIS1_EEPFvvE
.Ltmp122:
// %bb.112:
	ldr	x0, [sp, #64]
	cbz	x0, .LBB2_114
// %bb.113:
	ldr	x8, [x0]
	ldr	x8, [x8, #8]
	blr	x8
.LBB2_114:
	str	xzr, [sp, #232]
.Ltmp124:
	mov	w0, #24                         // =0x18
	bl	_Znwm
.Ltmp125:
// %bb.115:
	adrp	x8, _ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_10EEEEEE+16
	add	x8, x8, :lo12:_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_10EEEEEE+16
	add	x9, sp, #260
	stp	x8, x9, [x0]
	add	x8, sp, #248
	str	x8, [x0, #16]
	str	x0, [sp, #64]
.Ltmp127:
	adrp	x2, _ZNSt6thread24_M_thread_deps_never_runEv
	add	x2, x2, :lo12:_ZNSt6thread24_M_thread_deps_never_runEv
	add	x0, sp, #232
	add	x1, sp, #64
	bl	_ZNSt6thread15_M_start_threadESt10unique_ptrINS_6_StateESt14default_deleteIS1_EEPFvvE
.Ltmp128:
// %bb.116:
	ldr	x0, [sp, #64]
	cbz	x0, .LBB2_118
// %bb.117:
	ldr	x8, [x0]
	ldr	x8, [x8, #8]
	blr	x8
.LBB2_118:
.Ltmp130:
	add	x0, sp, #240
	bl	_ZNSt6thread4joinEv
.Ltmp131:
// %bb.119:
.Ltmp132:
	add	x0, sp, #232
	bl	_ZNSt6thread4joinEv
.Ltmp133:
// %bb.120:
	ldr	w1, [sp, #256]
	adrp	x0, .L.str.4
	add	x0, x0, :lo12:.L.str.4
	bl	printf
	mov	w8, #3                          // =0x3
	add	x20, sp, #220
	str	wzr, [sp, #220]
	stp	wzr, w8, [sp, #224]
	str	x8, [sp, #176]
	stp	xzr, x20, [sp, #192]
	strb	wzr, [sp, #208]
.Ltmp135:
	mov	w0, #128                        // =0x80
	mov	w1, #64                         // =0x40
	bl	_ZnamSt11align_val_t
.Ltmp136:
// %bb.121:
	movi	v0.2d, #0000000000000000
	mov	x19, xzr
	mov	w26, #1                         // =0x1
	add	x21, sp, #228
	add	x22, sp, #224
	add	x25, sp, #172
	add	x23, sp, #176
	mov	x24, #576460752303423487        // =0x7ffffffffffffff
	str	x0, [sp, #184]
	str	wzr, [sp, #172]
	stp	q0, q0, [x0]
	stp	q0, q0, [x0, #32]
	stp	q0, q0, [x0, #64]
	stp	q0, q0, [x0, #96]
	stp	xzr, xzr, [sp, #144]
	str	xzr, [sp, #160]
	b	.LBB2_124
.LBB2_122:                              //   in Loop: Header=BB2_124 Depth=1
	add	x8, x28, x27, lsl #4
	add	x19, x21, #16
	add	x20, sp, #220
	stp	x28, x19, [sp, #144]
	add	x21, sp, #228
	add	x22, sp, #224
	str	x8, [sp, #160]
.LBB2_123:                              //   in Loop: Header=BB2_124 Depth=1
	add	w26, w26, #1
	cmp	w26, #4
	b.eq	.LBB2_138
.LBB2_124:                              // =>This Loop Header: Depth=1
                                        //     Child Loop BB2_135 Depth 2
	ldr	x8, [sp, #160]
	str	w26, [sp, #64]
	stp	x21, x22, [sp, #72]
	cmp	x19, x8
	stp	x25, x20, [sp, #88]
	str	x23, [sp, #104]
	b.eq	.LBB2_127
// %bb.125:                             //   in Loop: Header=BB2_124 Depth=1
.Ltmp138:
	add	x1, sp, #64
	mov	x0, x19
	bl	_ZSt12construct_atISt7jthreadJZ4mainE3$_2EEDTgsnwcvPvLi0E_T_pispclsr3stdE7declvalIT0_EEEEPS3_DpOS4_
.Ltmp139:
// %bb.126:                             //   in Loop: Header=BB2_124 Depth=1
	ldr	x8, [sp, #152]
	add	x19, x8, #16
	str	x19, [sp, #152]
	b	.LBB2_123
.LBB2_127:                              //   in Loop: Header=BB2_124 Depth=1
	ldr	x20, [sp, #144]
	mov	x9, #9223372036854775792        // =0x7ffffffffffffff0
	sub	x8, x19, x20
	cmp	x8, x9
	b.eq	.LBB2_237
// %bb.128:                             //   in Loop: Header=BB2_124 Depth=1
	asr	x21, x8, #4
	cmp	x21, #1
	csinc	x8, x21, xzr, hi
	adds	x9, x8, x21
	cmp	x9, x24
	csel	x9, x9, x24, lo
	cmn	x8, x21
	csel	x27, x24, x9, hs
	cbz	x27, .LBB2_131
// %bb.129:                             //   in Loop: Header=BB2_124 Depth=1
	lsl	x0, x27, #4
.Ltmp140:
	bl	_Znwm
.Ltmp141:
// %bb.130:                             //   in Loop: Header=BB2_124 Depth=1
	mov	x28, x0
	b	.LBB2_132
.LBB2_131:                              //   in Loop: Header=BB2_124 Depth=1
	mov	x28, xzr
.LBB2_132:                              //   in Loop: Header=BB2_124 Depth=1
	add	x22, x28, x21, lsl #4
.Ltmp143:
	add	x1, sp, #64
	mov	x0, x22
	bl	_ZSt12construct_atISt7jthreadJZ4mainE3$_2EEDTgsnwcvPvLi0E_T_pispclsr3stdE7declvalIT0_EEEEPS3_DpOS4_
.Ltmp144:
// %bb.133:                             //   in Loop: Header=BB2_124 Depth=1
	cmp	x20, x19
	mov	x21, x28
	b.eq	.LBB2_136
// %bb.134:                             //   in Loop: Header=BB2_124 Depth=1
	mov	x21, x28
	mov	x22, x20
.LBB2_135:                              //   Parent Loop BB2_124 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	ldr	x8, [x22]
	mov	x0, x22
	str	x8, [x21]
	ldr	x8, [x22, #8]
	stp	xzr, xzr, [x22]
	str	x8, [x21, #8]
	bl	_ZNSt7jthreadD2Ev
	add	x22, x22, #16
	add	x21, x21, #16
	cmp	x22, x19
	b.ne	.LBB2_135
.LBB2_136:                              //   in Loop: Header=BB2_124 Depth=1
	cbz	x20, .LBB2_122
// %bb.137:                             //   in Loop: Header=BB2_124 Depth=1
	mov	x0, x20
	bl	_ZdlPv
	b	.LBB2_122
.LBB2_138:
	add	x8, sp, #228
	adrp	x21, _ZZNSt8__detail18__waiter_pool_base6_S_forEPKvE3__w
	add	x21, x21, :lo12:_ZZNSt8__detail18__waiter_pool_base6_S_forEPKvE3__w
	ubfx	x9, x8, #2, #4
	mov	w0, #1                          // =0x1
	add	x1, x21, x9, lsl #7
	stp	x1, x8, [sp, #64]
	bl	__aarch64_ldadd4_acq_rel
	add	x0, sp, #64
	add	x1, sp, #228
	bl	_ZNSt8__detail8__waiterISt17integral_constantIbLb1EEE10_M_do_waitIZNKSt5latch4waitEvEUlvE_EEvT_
	ldr	x1, [sp, #64]
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_rel
	add	x1, sp, #224
	mov	w0, #3                          // =0x3
	bl	__aarch64_ldadd4_rel
	cmp	w0, #0
	b.gt	.LBB2_140
// %bb.139:
	add	x1, sp, #224
	mov	w0, #98                         // =0x62
	mov	w2, #1                          // =0x1
	mov	w3, #2147483647                 // =0x7fffffff
	bl	syscall
.LBB2_140:
	ldp	x19, x22, [sp, #144]
	add	x23, sp, #384
	adrp	x24, __libc_single_threaded
	cmp	x19, x22
	b.eq	.LBB2_143
// %bb.141:
	mov	x20, x19
.LBB2_142:                              // =>This Inner Loop Header: Depth=1
	mov	x0, x20
	bl	_ZNSt7jthreadD2Ev
	add	x20, x20, #16
	cmp	x20, x22
	b.ne	.LBB2_142
.LBB2_143:
	cbz	x19, .LBB2_145
// %bb.144:
	mov	x0, x19
	bl	_ZdlPv
.LBB2_145:
	add	x8, sp, #172
	adrp	x0, .L.str.6
	add	x0, x0, :lo12:.L.str.6
	ldar	w1, [x8]
	ldr	w2, [sp, #220]
	bl	printf
	str	wzr, [sp, #140]
	str	xzr, [sp, #128]
.Ltmp152:
	mov	w0, #16                         // =0x10
	bl	_Znwm
.Ltmp153:
// %bb.146:
	adrp	x8, _ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_11EEEEEE+16
	add	x8, x8, :lo12:_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_11EEEEEE+16
	add	x9, sp, #140
	stp	x8, x9, [x0]
	str	x0, [sp, #64]
.Ltmp155:
	adrp	x2, _ZNSt6thread24_M_thread_deps_never_runEv
	add	x2, x2, :lo12:_ZNSt6thread24_M_thread_deps_never_runEv
	add	x0, sp, #128
	add	x1, sp, #64
	bl	_ZNSt6thread15_M_start_threadESt10unique_ptrINS_6_StateESt14default_deleteIS1_EEPFvvE
.Ltmp156:
// %bb.147:
	ldr	x0, [sp, #64]
	cbz	x0, .LBB2_149
// %bb.148:
	ldr	x8, [x0]
	ldr	x8, [x8, #8]
	blr	x8
.LBB2_149:
	adrp	x8, .LCPI2_0
	ldr	q0, [x8, :lo12:.LCPI2_0]
	str	q0, [sp, #64]
.LBB2_150:                              // =>This Inner Loop Header: Depth=1
.Ltmp158:
	add	x0, sp, #64
	add	x1, sp, #64
	bl	nanosleep
.Ltmp159:
// %bb.151:                             //   in Loop: Header=BB2_150 Depth=1
	cmn	w0, #1
	b.ne	.LBB2_153
// %bb.152:                             //   in Loop: Header=BB2_150 Depth=1
	bl	__errno_location
	ldr	w8, [x0]
	cmp	w8, #4
	b.eq	.LBB2_150
.LBB2_153:
	add	x8, sp, #140
	ubfx	x9, x8, #2, #4
	add	x20, x21, x9, lsl #7
	mov	w9, #9                          // =0x9
	stlr	w9, [x8]
	add	x19, x20, #64
	cmp	x19, x8
	b.ne	.LBB2_155
// %bb.154:
	add	x1, sp, #140
	mov	w0, #1                          // =0x1
	bl	__aarch64_ldadd4_acq_rel
.LBB2_155:
	ldar	w8, [x20]
	cbz	w8, .LBB2_157
// %bb.156:
	add	x8, sp, #140
	add	x1, sp, #140
	mov	w0, #98                         // =0x62
	cmp	x19, x8
	mov	w8, #2147483647                 // =0x7fffffff
	mov	w2, #1                          // =0x1
	csinc	w3, w8, wzr, eq
	bl	syscall
.LBB2_157:
.Ltmp161:
	add	x0, sp, #128
	bl	_ZNSt6thread4joinEv
.Ltmp162:
// %bb.158:
	movi	v0.2d, #0000000000000000
	str	xzr, [sp, #112]
	str	wzr, [sp, #60]
	str	xzr, [sp, #48]
	stp	q0, q0, [sp, #80]
	str	q0, [sp, #64]
.Ltmp164:
	mov	w0, #32                         // =0x20
	bl	_Znwm
.Ltmp165:
// %bb.159:
	adrp	x8, _ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_12EEEEEE+16
	add	x8, x8, :lo12:_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_12EEEEEE+16
	add	x9, sp, #64
	stp	x8, x9, [x0]
	add	x8, sp, #60
	sub	x9, x29, #32
	stp	x8, x9, [x0, #16]
	str	x0, [sp, #144]
.Ltmp167:
	adrp	x2, _ZNSt6thread24_M_thread_deps_never_runEv
	add	x2, x2, :lo12:_ZNSt6thread24_M_thread_deps_never_runEv
	add	x0, sp, #48
	add	x1, sp, #144
	bl	_ZNSt6thread15_M_start_threadESt10unique_ptrINS_6_StateESt14default_deleteIS1_EEPFvvE
.Ltmp168:
// %bb.160:
	ldr	x0, [sp, #144]
	cbz	x0, .LBB2_162
// %bb.161:
	ldr	x8, [x0]
	ldr	x8, [x8, #8]
	blr	x8
.LBB2_162:
	mov	w19, #50                        // =0x32
.LBB2_163:                              // =>This Inner Loop Header: Depth=1
	add	x0, sp, #64
	bl	pthread_rwlock_wrlock
	cmp	w0, #35
	b.eq	.LBB2_233
// %bb.164:                             //   in Loop: Header=BB2_163 Depth=1
	add	x0, sp, #64
	bl	pthread_rwlock_unlock
	subs	w19, w19, #1
	b.ne	.LBB2_163
// %bb.165:
.Ltmp170:
	add	x0, sp, #48
	bl	_ZNSt6thread4joinEv
.Ltmp171:
// %bb.166:
	ldr	w1, [sp, #60]
	adrp	x0, .L.str.4
	add	x0, x0, :lo12:.L.str.4
	bl	printf
.Ltmp173:
	mov	w0, #24                         // =0x18
	bl	_Znwm
.Ltmp174:
// %bb.167:
	adrp	x8, .LCPI2_1
	mov	x20, x0
	stp	xzr, xzr, [x0, #8]
	ldr	d0, [x8, :lo12:.LCPI2_1]
	str	x0, [sp, #32]
	mov	x1, x20
	str	d0, [x0]
	mov	w0, #1                          // =0x1
	bl	__aarch64_ldadd4_relax
	str	xzr, [sp, #40]
.Ltmp176:
	mov	w0, #16                         // =0x10
	bl	_Znwm
.Ltmp177:
// %bb.168:
	adrp	x8, _ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEEE+16
	add	x8, x8, :lo12:_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEEE+16
	add	x19, sp, #32
	stp	x8, x20, [x0]
	str	x0, [sp, #144]
.Ltmp179:
	adrp	x2, _ZNSt6thread24_M_thread_deps_never_runEv
	add	x2, x2, :lo12:_ZNSt6thread24_M_thread_deps_never_runEv
	add	x0, x19, #8
	add	x1, sp, #144
	bl	_ZNSt6thread15_M_start_threadESt10unique_ptrINS_6_StateESt14default_deleteIS1_EEPFvvE
.Ltmp180:
// %bb.169:
	ldr	x0, [sp, #144]
	cbz	x0, .LBB2_171
// %bb.170:
	ldr	x8, [x0]
	ldr	x8, [x8, #8]
	blr	x8
.LBB2_171:
	adrp	x8, .LCPI2_2
	ldr	q0, [x8, :lo12:.LCPI2_2]
	add	x8, sp, #144
	str	q0, [x8]
.LBB2_172:                              // =>This Inner Loop Header: Depth=1
.Ltmp182:
	add	x0, sp, #144
	add	x1, sp, #144
	bl	nanosleep
.Ltmp183:
// %bb.173:                             //   in Loop: Header=BB2_172 Depth=1
	cmn	w0, #1
	b.ne	.LBB2_175
// %bb.174:                             //   in Loop: Header=BB2_172 Depth=1
	bl	__errno_location
	ldr	w8, [x0]
	cmp	w8, #4
	b.eq	.LBB2_172
.LBB2_175:
	ldr	x0, [sp, #32]
	cbz	x0, .LBB2_177
// %bb.176:
	bl	_ZNSt10stop_token13_Stop_state_t15_M_request_stopEv
.LBB2_177:
.Ltmp185:
	add	x0, x19, #8
	bl	_ZNSt6thread4joinEv
.Ltmp186:
// %bb.178:
	str	wzr, [sp, #28]
	str	xzr, [sp, #16]
.Ltmp188:
	mov	w0, #16                         // =0x10
	bl	_Znwm
.Ltmp189:
// %bb.179:
	adrp	x8, _ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_13EEEEEE+16
	add	x8, x8, :lo12:_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_13EEEEEE+16
	add	x9, sp, #28
	stp	x8, x9, [x0]
	str	x0, [sp, #144]
.Ltmp191:
	adrp	x2, _ZNSt6thread24_M_thread_deps_never_runEv
	add	x2, x2, :lo12:_ZNSt6thread24_M_thread_deps_never_runEv
	add	x0, sp, #16
	add	x1, sp, #144
	bl	_ZNSt6thread15_M_start_threadESt10unique_ptrINS_6_StateESt14default_deleteIS1_EEPFvvE
.Ltmp192:
// %bb.180:
	ldr	x0, [sp, #144]
	cbz	x0, .LBB2_182
// %bb.181:
	ldr	x8, [x0]
	ldr	x8, [x8, #8]
	blr	x8
.LBB2_182:
	adrp	x8, .LCPI2_3
	ldr	q0, [x8, :lo12:.LCPI2_3]
	add	x8, sp, #144
	str	q0, [x8]
.LBB2_183:                              // =>This Inner Loop Header: Depth=1
.Ltmp194:
	add	x0, sp, #144
	add	x1, sp, #144
	bl	nanosleep
.Ltmp195:
// %bb.184:                             //   in Loop: Header=BB2_183 Depth=1
	cmn	w0, #1
	b.ne	.LBB2_186
// %bb.185:                             //   in Loop: Header=BB2_183 Depth=1
	bl	__errno_location
	ldr	w8, [x0]
	cmp	w8, #4
	b.eq	.LBB2_183
.LBB2_186:
	add	x8, sp, #28
	mov	w9, #1                          // =0x1
	stlr	w9, [x8]
.Ltmp197:
	add	x0, sp, #16
	bl	_ZNSt6thread4joinEv
.Ltmp198:
// %bb.187:
	str	xzr, [sp, #8]
.Ltmp200:
	mov	w0, #16                         // =0x10
	bl	_Znwm
.Ltmp201:
// %bb.188:
	adrp	x8, _ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_14EEEEEE+16
	add	x8, x8, :lo12:_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_14EEEEEE+16
	str	x0, [sp, #144]
	str	x8, [x0]
.Ltmp203:
	adrp	x2, _ZNSt6thread24_M_thread_deps_never_runEv
	add	x2, x2, :lo12:_ZNSt6thread24_M_thread_deps_never_runEv
	add	x0, sp, #8
	add	x1, sp, #144
	bl	_ZNSt6thread15_M_start_threadESt10unique_ptrINS_6_StateESt14default_deleteIS1_EEPFvvE
.Ltmp204:
// %bb.189:
	ldr	x0, [sp, #144]
	cbz	x0, .LBB2_191
// %bb.190:
	ldr	x8, [x0]
	ldr	x8, [x8, #8]
	blr	x8
.LBB2_191:
.Ltmp206:
	add	x0, sp, #8
	bl	_ZNSt6thread6detachEv
.Ltmp207:
// %bb.192:
.Ltmp209:
	add	x0, sp, #8
	bl	_ZNSt6thread4joinEv
.Ltmp210:
.LBB2_193:
	bl	pthread_self
	cmp	x0, #0
	adrp	x0, .L.str.4
	add	x0, x0, :lo12:.L.str.4
	cset	w1, ne
	bl	printf
	ldr	x8, [sp, #8]
	cbnz	x8, .LBB2_385
// %bb.194:
	ldr	x8, [sp, #16]
	cbnz	x8, .LBB2_385
// %bb.195:
	add	x0, sp, #32
	bl	_ZNSt7jthreadD2Ev
	ldr	x8, [sp, #48]
	cbnz	x8, .LBB2_385
// %bb.196:
	ldr	x8, [sp, #128]
	cbnz	x8, .LBB2_385
// %bb.197:
	ldr	x0, [sp, #184]
	cbz	x0, .LBB2_199
// %bb.198:
	mov	w1, #64                         // =0x40
	bl	_ZdaPvSt11align_val_t
.LBB2_199:
	ldr	x8, [sp, #232]
	cbnz	x8, .LBB2_385
// %bb.200:
	ldr	x8, [sp, #240]
	cbnz	x8, .LBB2_385
// %bb.201:
	ldr	x19, [sp, #272]
	cbz	x19, .LBB2_206
// %bb.202:
	add	x8, x19, #8
	ldar	x0, [x8]
	mov	x8, #4294967297                 // =0x100000001
	cmp	x0, x8
	b.ne	.LBB2_204
// %bb.203:
	ldr	x8, [x19]
	str	xzr, [x19, #8]
	mov	x0, x19
	ldr	x8, [x8, #16]
	blr	x8
	ldr	x8, [x19]
	mov	x0, x19
	ldr	x8, [x8, #24]
	blr	x8
	b	.LBB2_206
.LBB2_204:
	ldrb	w8, [x24, :lo12:__libc_single_threaded]
	cbz	w8, .LBB2_224
// %bb.205:
	sub	w8, w0, #1
	str	w8, [x19, #8]
	cmp	w0, #1
	b.eq	.LBB2_225
.LBB2_206:
	add	x0, sp, #280
	bl	_ZNSt7promiseIiED2Ev
	ldr	x19, [sp, #312]
	cbz	x19, .LBB2_211
// %bb.207:
	add	x8, x19, #8
	ldar	x0, [x8]
	mov	x8, #4294967297                 // =0x100000001
	cmp	x0, x8
	b.ne	.LBB2_209
// %bb.208:
	ldr	x8, [x19]
	str	xzr, [x19, #8]
	mov	x0, x19
	ldr	x8, [x8, #16]
	blr	x8
	ldr	x8, [x19]
	mov	x0, x19
	ldr	x8, [x8, #24]
	blr	x8
	ldr	x19, [sp, #328]
	cbnz	x19, .LBB2_212
	b	.LBB2_229
.LBB2_209:
	ldrb	w8, [x24, :lo12:__libc_single_threaded]
	cbz	w8, .LBB2_226
// %bb.210:
	sub	w8, w0, #1
	str	w8, [x19, #8]
	cmp	w0, #1
	b.eq	.LBB2_227
.LBB2_211:
	ldr	x19, [sp, #328]
	cbz	x19, .LBB2_229
.LBB2_212:
	add	x8, x19, #8
	ldar	x0, [x8]
	mov	x8, #4294967297                 // =0x100000001
	cmp	x0, x8
	b.ne	.LBB2_214
// %bb.213:
	ldr	x8, [x19]
	str	xzr, [x19, #8]
	mov	x0, x19
	ldr	x8, [x8, #16]
	blr	x8
	ldr	x8, [x19]
	mov	x0, x19
	ldr	x8, [x8, #24]
	blr	x8
	ldr	x8, [sp, #368]
	cbz	x8, .LBB2_230
	b	.LBB2_385
.LBB2_214:
	ldrb	w8, [x24, :lo12:__libc_single_threaded]
	cbz	w8, .LBB2_228
// %bb.215:
	sub	w8, w0, #1
	str	w8, [x19, #8]
	cmp	w0, #1
	b.ne	.LBB2_229
	b	.LBB2_232
.LBB2_216:
	add	x1, x9, #8
	mov	w0, #1                          // =0x1
	bl	__aarch64_ldadd4_acq_rel
	ldr	x8, [sp, #264]
	cbnz	x8, .LBB2_101
.LBB2_217:
	mov	w19, #3                         // =0x3
.LBB2_218:
.Ltmp221:
	mov	w0, w19
	bl	_ZSt20__throw_future_errori
.Ltmp222:
// %bb.219:
.LBB2_220:
	add	x1, x19, #8
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_acq_rel
                                        // kill: def $w0 killed $w0 def $x0
	cmp	w0, #1
	b.ne	.LBB2_75
.LBB2_221:
	mov	x0, x19
	bl	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE24_M_release_last_use_coldEv
	b	.LBB2_75
.LBB2_222:
	add	x1, x19, #8
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_acq_rel
                                        // kill: def $w0 killed $w0 def $x0
	cmp	w0, #1
	b.ne	.LBB2_92
.LBB2_223:
	mov	x0, x19
	bl	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE24_M_release_last_use_coldEv
	b	.LBB2_92
.LBB2_224:
	add	x1, x19, #8
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_acq_rel
                                        // kill: def $w0 killed $w0 def $x0
	cmp	w0, #1
	b.ne	.LBB2_206
.LBB2_225:
	mov	x0, x19
	bl	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE24_M_release_last_use_coldEv
	b	.LBB2_206
.LBB2_226:
	add	x1, x19, #8
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_acq_rel
                                        // kill: def $w0 killed $w0 def $x0
	cmp	w0, #1
	b.ne	.LBB2_211
.LBB2_227:
	mov	x0, x19
	bl	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE24_M_release_last_use_coldEv
	ldr	x19, [sp, #328]
	cbnz	x19, .LBB2_212
	b	.LBB2_229
.LBB2_228:
	add	x1, x19, #8
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_acq_rel
                                        // kill: def $w0 killed $w0 def $x0
	cmp	w0, #1
	b.eq	.LBB2_232
.LBB2_229:
	ldr	x8, [sp, #368]
	cbnz	x8, .LBB2_385
.LBB2_230:
	add	x0, x23, #144
	bl	_ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev
	add	x0, x23, #96
	bl	_ZNSt18condition_variableD1Ev
	add	x0, x23, #48
	bl	_ZNSt18condition_variableD1Ev
	mov	w0, wzr
	add	sp, sp, #704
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
.LBB2_231:
	.cfi_restore_state
	mov	w9, #1                          // =0x1
	add	x10, x20, :tprel_hi12:_Z4textB5cxx11
	adrp	x19, __dso_handle
	add	x19, x19, :lo12:__dso_handle
	strb	w9, [x8]
	add	x8, x10, :tprel_lo12_nc:_Z4textB5cxx11
	mov	w9, #29811                      // =0x7473
	mov	x10, x8
	mov	w11, #116                       // =0x74
	movk	w9, #29281, lsl #16
	adrp	x0, _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev
	add	x0, x0, :lo12:_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev
	str	w9, [x10, #16]!
	mov	w9, #5                          // =0x5
	mov	w21, w1
	mov	x1, x8
	mov	x22, x2
	mov	x2, x19
	strh	w11, [x8, #20]
	mov	w23, w3
	stp	x10, x9, [x8]
	bl	__cxa_thread_atexit
	add	x8, x20, :tprel_hi12:loud
	adrp	x0, _ZN4LoudD2Ev
	add	x0, x0, :lo12:_ZN4LoudD2Ev
	add	x1, x8, :tprel_lo12_nc:loud
	mov	x2, x19
	bl	__cxa_thread_atexit
	mov	w3, w23
	mov	x2, x22
	mov	w1, w21
	b	.LBB2_39
.LBB2_232:
	mov	x0, x19
	bl	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE24_M_release_last_use_coldEv
	ldr	x8, [sp, #368]
	cbz	x8, .LBB2_230
	b	.LBB2_385
.LBB2_233:
.Ltmp215:
	bl	_ZSt20__throw_system_errori
.Ltmp216:
// %bb.234:
.LBB2_235:
.Ltmp230:
	adrp	x0, .L.str.15
	add	x0, x0, :lo12:.L.str.15
	bl	_ZSt20__throw_length_errorPKc
.Ltmp231:
// %bb.236:
.LBB2_237:
.Ltmp218:
	adrp	x0, .L.str.15
	add	x0, x0, :lo12:.L.str.15
	bl	_ZSt20__throw_length_errorPKc
.Ltmp219:
// %bb.238:
.LBB2_239:
.Ltmp38:
	bl	_ZSt20__throw_system_errori
.Ltmp39:
// %bb.240:
.LBB2_241:
	mov	w19, #3                         // =0x3
.LBB2_242:
.Ltmp227:
	mov	w0, w19
	bl	_ZSt20__throw_future_errori
.Ltmp228:
// %bb.243:
.LBB2_244:
	mov	w19, #3                         // =0x3
.LBB2_245:
.Ltmp224:
	mov	w0, w19
	bl	_ZSt20__throw_future_errori
.Ltmp225:
// %bb.246:
.LBB2_247:
.Ltmp211:
	cmp	w1, #2
	mov	x19, x0
	b.ne	.LBB2_252
// %bb.248:
	mov	x0, x19
	bl	__cxa_begin_catch
	ldr	w1, [x0, #16]
	adrp	x0, .L.str.4
	add	x0, x0, :lo12:.L.str.4
	bl	printf
.Ltmp212:
	bl	__cxa_end_catch
.Ltmp213:
	add	x23, sp, #384
	adrp	x24, __libc_single_threaded
	b	.LBB2_193
.LBB2_249:
.Ltmp214:
	b	.LBB2_251
.LBB2_250:
.Ltmp208:
.LBB2_251:
	mov	x19, x0
.LBB2_252:
	ldr	x8, [sp, #8]
	cbz	x8, .LBB2_353
	b	.LBB2_385
.LBB2_253:
.Ltmp205:
	ldr	x8, [sp, #144]
	mov	x19, x0
	cbz	x8, .LBB2_353
// %bb.254:
	ldr	x9, [x8]
	mov	x0, x8
	ldr	x9, [x9, #8]
	blr	x9
	b	.LBB2_353
.LBB2_255:
.Ltmp202:
	b	.LBB2_352
.LBB2_256:
.Ltmp199:
	b	.LBB2_352
.LBB2_257:
.Ltmp193:
	ldr	x8, [sp, #144]
	mov	x19, x0
	cbz	x8, .LBB2_356
// %bb.258:
	ldr	x9, [x8]
	mov	x0, x8
	ldr	x9, [x9, #8]
	blr	x9
	b	.LBB2_356
.LBB2_259:
.Ltmp190:
	b	.LBB2_355
.LBB2_260:
.Ltmp187:
	b	.LBB2_355
.LBB2_261:
.Ltmp181:
	ldr	x8, [sp, #144]
	mov	x19, x0
	cbz	x8, .LBB2_265
// %bb.262:
	ldr	x9, [x8]
	mov	x0, x8
	ldr	x9, [x9, #8]
	blr	x9
	b	.LBB2_265
.LBB2_263:
.Ltmp178:
	mov	x19, x0
	mov	w0, #-1                         // =0xffffffff
	mov	x1, x20
	bl	__aarch64_ldadd4_acq_rel
	cmp	w0, #1
	b.ne	.LBB2_265
// %bb.264:
	mov	x0, x20
	bl	_ZdlPv
.LBB2_265:
	ldr	x8, [sp, #32]
	cbz	x8, .LBB2_371
// %bb.266:
	add	x1, x8, #4
	mov	w0, #-4                         // =0xfffffffc
	bl	__aarch64_ldadd4_rel
	ldr	x20, [sp, #32]
	cbz	x20, .LBB2_371
// %bb.267:
	mov	w0, #-1                         // =0xffffffff
	mov	x1, x20
	bl	__aarch64_ldadd4_acq_rel
	cmp	w0, #1
	b.ne	.LBB2_371
// %bb.268:
	mov	x0, x20
	bl	_ZdlPv
	b	.LBB2_371
.LBB2_269:
.Ltmp175:
	b	.LBB2_370
.LBB2_270:
.Ltmp172:
	b	.LBB2_370
.LBB2_271:
.Ltmp169:
	ldr	x8, [sp, #144]
	mov	x19, x0
	cbz	x8, .LBB2_372
// %bb.272:
	ldr	x9, [x8]
	mov	x0, x8
	ldr	x9, [x9, #8]
	blr	x9
	b	.LBB2_372
.LBB2_273:
.Ltmp166:
	mov	x19, x0
	b	.LBB2_372
.LBB2_274:
.Ltmp163:
	mov	x19, x0
	b	.LBB2_372
.LBB2_275:
.Ltmp157:
	ldr	x8, [sp, #64]
	mov	x19, x0
	cbz	x8, .LBB2_373
// %bb.276:
	ldr	x9, [x8]
	mov	x0, x8
	ldr	x9, [x9, #8]
	blr	x9
	b	.LBB2_373
.LBB2_277:
.Ltmp154:
	mov	x19, x0
	b	.LBB2_373
.LBB2_278:
.Ltmp137:
	mov	x19, x0
	b	.LBB2_375
.LBB2_279:
.Ltmp129:
	ldr	x8, [sp, #64]
	mov	x19, x0
	cbz	x8, .LBB2_376
// %bb.280:
	ldr	x9, [x8]
	mov	x0, x8
	ldr	x9, [x9, #8]
	blr	x9
	b	.LBB2_376
.LBB2_281:
.Ltmp126:
	mov	x19, x0
	b	.LBB2_376
.LBB2_282:
.Ltmp123:
	b	.LBB2_288
.LBB2_283:
.Ltmp120:
	mov	x19, x0
	b	.LBB2_377
.LBB2_284:
.Ltmp117:
	mov	x19, x0
	b	.LBB2_377
.LBB2_285:
.Ltmp114:
	ldr	x8, [sp, #176]
	cbnz	x8, .LBB2_385
// %bb.286:
	mov	x19, x0
	b	.LBB2_377
.LBB2_287:
.Ltmp111:
.LBB2_288:
	ldr	x8, [sp, #64]
	mov	x19, x0
	cbz	x8, .LBB2_377
// %bb.289:
	ldr	x9, [x8]
	mov	x0, x8
	ldr	x9, [x9, #8]
	blr	x9
	b	.LBB2_377
.LBB2_290:
.Ltmp108:
	mov	x19, x0
	b	.LBB2_377
.LBB2_291:
.Ltmp105:
	mov	x19, x0
	b	.LBB2_377
.LBB2_292:
.Ltmp102:
	bl	__clang_call_terminate
.LBB2_293:
.Ltmp99:
	mov	x19, x0
	add	x0, sp, #280
	bl	_ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev
	b	.LBB2_379
.LBB2_294:
.Ltmp96:
	mov	x19, x0
	b	.LBB2_379
.LBB2_295:
.Ltmp90:
	cmp	w1, #3
	mov	x19, x0
	b.ne	.LBB2_379
// %bb.296:
	mov	x0, x19
	bl	__cxa_begin_catch
	ldr	x8, [x0]
	ldr	x8, [x8, #16]
	blr	x8
	bl	puts
.Ltmp91:
	bl	__cxa_end_catch
.Ltmp92:
	b	.LBB2_94
.LBB2_297:
.Ltmp93:
	mov	x19, x0
	b	.LBB2_379
.LBB2_298:
.Ltmp87:
	mov	x19, x0
	b	.LBB2_379
.LBB2_299:
.Ltmp78:
	ldr	x8, [sp, #280]
	mov	x22, x1
	mov	x19, x0
	cbz	x8, .LBB2_302
// %bb.300:
	ldr	x9, [x8]
	mov	x0, x8
	ldr	x9, [x9, #8]
	blr	x9
	b	.LBB2_302
.LBB2_301:
.Ltmp75:
	mov	x22, x1
	mov	x19, x0
.LBB2_302:
	add	x0, x20, #64
	bl	_ZNSt10unique_ptrINSt13__future_base7_ResultIiEENS0_12_Result_base8_DeleterEED2Ev
	b	.LBB2_305
.LBB2_303:
.Ltmp72:
	bl	__clang_call_terminate
.LBB2_304:
.Ltmp69:
	mov	x22, x1
	mov	x19, x0
.LBB2_305:
	mov	x0, x21
	bl	_ZNSt13__future_base21_Async_state_commonV2D2Ev
	mov	x0, x20
	bl	_ZdlPv
	b	.LBB2_307
.LBB2_306:
.Ltmp66:
	mov	x22, x1
	mov	x19, x0
.LBB2_307:
	cmp	w22, #2
	b.ne	.LBB2_330
// %bb.308:
	mov	x0, x19
	bl	__cxa_begin_catch
	mov	x19, x0
	bl	_ZNSt3_V216generic_categoryEv
	mov	w8, #11                         // =0xb
	add	x1, sp, #176
	stp	x8, x0, [sp, #176]
	add	x0, x19, #16
	bl	_ZSteqRKSt10error_codeRKSt15error_condition
.Ltmp79:
	bl	__cxa_rethrow
.Ltmp80:
// %bb.309:
.LBB2_310:
.Ltmp57:
	ldr	x8, [sp, #280]
	mov	x22, x1
	mov	x19, x0
	cbz	x8, .LBB2_313
// %bb.311:
	ldr	x9, [x8]
	mov	x0, x8
	ldr	x9, [x9, #8]
	blr	x9
	b	.LBB2_313
.LBB2_312:
.Ltmp54:
	mov	x22, x1
	mov	x19, x0
.LBB2_313:
	add	x0, x20, #64
	bl	_ZNSt10unique_ptrINSt13__future_base7_ResultIiEENS0_12_Result_base8_DeleterEED2Ev
	b	.LBB2_316
.LBB2_314:
.Ltmp51:
	bl	__clang_call_terminate
.LBB2_315:
.Ltmp48:
	mov	x22, x1
	mov	x19, x0
.LBB2_316:
	mov	x0, x21
	bl	_ZNSt13__future_base21_Async_state_commonV2D2Ev
	mov	x0, x20
	bl	_ZdlPv
	b	.LBB2_318
.LBB2_317:
.Ltmp45:
	mov	x22, x1
	mov	x19, x0
.LBB2_318:
	cmp	w22, #2
	b.ne	.LBB2_333
// %bb.319:
	mov	x0, x19
	bl	__cxa_begin_catch
	mov	x19, x0
	bl	_ZNSt3_V216generic_categoryEv
	mov	w8, #11                         // =0xb
	add	x1, sp, #176
	stp	x8, x0, [sp, #176]
	add	x0, x19, #16
	bl	_ZSteqRKSt10error_codeRKSt15error_condition
.Ltmp58:
	bl	__cxa_rethrow
.Ltmp59:
// %bb.320:
.LBB2_321:
.Ltmp31:
	ldr	x8, [sp, #64]
	mov	x19, x0
	cbz	x8, .LBB2_384
// %bb.322:
	ldr	x9, [x8]
	mov	x0, x8
	ldr	x9, [x9, #8]
	blr	x9
	b	.LBB2_384
.LBB2_323:
.Ltmp28:
	mov	x19, x0
	b	.LBB2_384
.LBB2_324:
.Ltmp25:
	mov	x19, x0
	add	x0, x23, #96
	bl	_ZNSt18condition_variableD1Ev
	add	x0, x23, #48
	bl	_ZNSt18condition_variableD1Ev
	mov	x0, x19
	bl	_Unwind_Resume
.LBB2_325:
.Ltmp226:
	mov	x19, x0
	add	x0, sp, #304
	bl	_ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev
	b	.LBB2_330
.LBB2_326:
.Ltmp229:
	mov	x19, x0
	add	x0, sp, #320
	bl	_ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev
	b	.LBB2_333
.LBB2_327:
.Ltmp134:
	mov	x19, x0
	b	.LBB2_375
.LBB2_328:
.Ltmp223:
	mov	x19, x0
	add	x0, sp, #264
	bl	_ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev
	b	.LBB2_378
.LBB2_329:
.Ltmp81:
	mov	x19, x0
.Ltmp82:
	bl	__cxa_end_catch
.Ltmp83:
.LBB2_330:
	add	x0, sp, #64
	bl	_ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev
	b	.LBB2_380
.LBB2_331:
.Ltmp84:
	bl	__clang_call_terminate
.LBB2_332:
.Ltmp60:
	mov	x19, x0
.Ltmp61:
	bl	__cxa_end_catch
.Ltmp62:
.LBB2_333:
	add	x0, sp, #64
	bl	_ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev
	b	.LBB2_383
.LBB2_334:
.Ltmp63:
	bl	__clang_call_terminate
.LBB2_335:
.Ltmp42:
	mov	x19, x0
	b	.LBB2_383
.LBB2_336:
.Ltmp145:
	bl	__cxa_begin_catch
	cbnz	x28, .LBB2_338
// %bb.337:
	mov	x0, x22
	bl	_ZNSt7jthreadD2Ev
	b	.LBB2_339
.LBB2_338:
	mov	x0, x28
	bl	_ZdlPv
.LBB2_339:
.Ltmp146:
	bl	__cxa_rethrow
.Ltmp147:
// %bb.340:
.LBB2_341:
.Ltmp148:
	mov	x19, x0
.Ltmp149:
	bl	__cxa_end_catch
.Ltmp150:
	b	.LBB2_365
.LBB2_342:
.Ltmp151:
	bl	__clang_call_terminate
.LBB2_343:
.Ltmp220:
	b	.LBB2_364
.LBB2_344:
.Ltmp13:
	ldr	x8, [sp, #64]
	mov	x19, x0
	cbz	x8, .LBB2_347
// %bb.345:
	ldr	x9, [x8]
	mov	x0, x8
	ldr	x9, [x9, #8]
	blr	x9
	b	.LBB2_347
.LBB2_346:
.Ltmp10:
	mov	x19, x0
.LBB2_347:
	mov	x0, x19
	bl	__cxa_begin_catch
	mov	x0, x21
	bl	_ZdlPv
.Ltmp14:
	bl	__cxa_rethrow
.Ltmp15:
// %bb.348:
.LBB2_349:
.Ltmp232:
	b	.LBB2_367
.LBB2_350:
.Ltmp34:
	mov	x19, x0
	b	.LBB2_383
.LBB2_351:
.Ltmp196:
.LBB2_352:
	mov	x19, x0
.LBB2_353:
	ldr	x8, [sp, #16]
	cbnz	x8, .LBB2_385
	b	.LBB2_356
.LBB2_354:
.Ltmp184:
.LBB2_355:
	mov	x19, x0
.LBB2_356:
	add	x0, sp, #32
	bl	_ZNSt7jthreadD2Ev
	b	.LBB2_371
.LBB2_357:
.Ltmp160:
	mov	x19, x0
	b	.LBB2_372
.LBB2_358:
.Ltmp22:
	b	.LBB2_367
.LBB2_359:
.Ltmp4:
	ldr	x8, [sp, #64]
	mov	x19, x0
	cbz	x8, .LBB2_368
// %bb.360:
	ldr	x9, [x8]
	mov	x0, x8
	ldr	x9, [x9, #8]
	blr	x9
	b	.LBB2_368
.LBB2_361:
.Ltmp16:
	mov	x19, x0
.Ltmp17:
	bl	__cxa_end_catch
.Ltmp18:
	b	.LBB2_368
.LBB2_362:
.Ltmp19:
	bl	__clang_call_terminate
.LBB2_363:
.Ltmp142:
.LBB2_364:
	mov	x19, x0
.LBB2_365:
	add	x0, sp, #144
	bl	_ZNSt6vectorISt7jthreadSaIS0_EED2Ev
	b	.LBB2_373
.LBB2_366:
.Ltmp7:
.LBB2_367:
	mov	x19, x0
.LBB2_368:
	add	x0, sp, #384
	bl	_ZNSt6vectorISt6threadSaIS0_EED2Ev
	mov	x0, x19
	bl	_Unwind_Resume
.LBB2_369:
.Ltmp217:
.LBB2_370:
	mov	x19, x0
.LBB2_371:
	ldr	x8, [sp, #48]
	cbnz	x8, .LBB2_385
.LBB2_372:
	ldr	x8, [sp, #128]
	cbnz	x8, .LBB2_385
.LBB2_373:
	ldr	x0, [sp, #184]
	cbz	x0, .LBB2_375
// %bb.374:
	mov	w1, #64                         // =0x40
	bl	_ZdaPvSt11align_val_t
.LBB2_375:
	ldr	x8, [sp, #232]
	cbnz	x8, .LBB2_385
.LBB2_376:
	ldr	x8, [sp, #240]
	cbnz	x8, .LBB2_385
.LBB2_377:
	add	x0, sp, #264
	bl	_ZNSt14__basic_futureIiED2Ev
.LBB2_378:
	add	x0, sp, #280
	bl	_ZNSt7promiseIiED2Ev
.LBB2_379:
	add	x0, sp, #304
	bl	_ZNSt14__basic_futureIiED2Ev
.LBB2_380:
	add	x0, sp, #320
	bl	_ZNSt14__basic_futureIiED2Ev
	b	.LBB2_383
.LBB2_381:
.Ltmp37:
	ldr	x8, [sp, #336]
	mov	x19, x0
	cmp	x8, x21
	b.eq	.LBB2_383
// %bb.382:
	mov	x0, x8
	bl	_ZdlPv
.LBB2_383:
	ldr	x8, [sp, #368]
	cbnz	x8, .LBB2_385
.LBB2_384:
	add	x0, sp, #384
	bl	_ZN7ChannelINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev
	mov	x0, x19
	bl	_Unwind_Resume
.LBB2_385:
	bl	_ZSt9terminatev
.Lfunc_end2:
	.size	main, .Lfunc_end2-main
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table2:
.Lexception0:
	.byte	255                             // @LPStart Encoding = omit
	.byte	156                             // @TType Encoding = indirect pcrel sdata8
	.uleb128 .Lttbase0-.Lttbaseref0
.Lttbaseref0:
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end0-.Lcst_begin0
.Lcst_begin0:
	.uleb128 .Ltmp0-.Lfunc_begin0           // >> Call Site 1 <<
	.uleb128 .Ltmp1-.Ltmp0                  //   Call between .Ltmp0 and .Ltmp1
	.uleb128 .Ltmp7-.Lfunc_begin0           //     jumps to .Ltmp7
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp2-.Lfunc_begin0           // >> Call Site 2 <<
	.uleb128 .Ltmp3-.Ltmp2                  //   Call between .Ltmp2 and .Ltmp3
	.uleb128 .Ltmp4-.Lfunc_begin0           //     jumps to .Ltmp4
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp3-.Lfunc_begin0           // >> Call Site 3 <<
	.uleb128 .Ltmp5-.Ltmp3                  //   Call between .Ltmp3 and .Ltmp5
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp5-.Lfunc_begin0           // >> Call Site 4 <<
	.uleb128 .Ltmp6-.Ltmp5                  //   Call between .Ltmp5 and .Ltmp6
	.uleb128 .Ltmp7-.Lfunc_begin0           //     jumps to .Ltmp7
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp8-.Lfunc_begin0           // >> Call Site 5 <<
	.uleb128 .Ltmp9-.Ltmp8                  //   Call between .Ltmp8 and .Ltmp9
	.uleb128 .Ltmp10-.Lfunc_begin0          //     jumps to .Ltmp10
	.byte	7                               //   On action: 4
	.uleb128 .Ltmp11-.Lfunc_begin0          // >> Call Site 6 <<
	.uleb128 .Ltmp12-.Ltmp11                //   Call between .Ltmp11 and .Ltmp12
	.uleb128 .Ltmp13-.Lfunc_begin0          //     jumps to .Ltmp13
	.byte	7                               //   On action: 4
	.uleb128 .Ltmp12-.Lfunc_begin0          // >> Call Site 7 <<
	.uleb128 .Ltmp20-.Ltmp12                //   Call between .Ltmp12 and .Ltmp20
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp20-.Lfunc_begin0          // >> Call Site 8 <<
	.uleb128 .Ltmp21-.Ltmp20                //   Call between .Ltmp20 and .Ltmp21
	.uleb128 .Ltmp22-.Lfunc_begin0          //     jumps to .Ltmp22
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp23-.Lfunc_begin0          // >> Call Site 9 <<
	.uleb128 .Ltmp24-.Ltmp23                //   Call between .Ltmp23 and .Ltmp24
	.uleb128 .Ltmp25-.Lfunc_begin0          //     jumps to .Ltmp25
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp26-.Lfunc_begin0          // >> Call Site 10 <<
	.uleb128 .Ltmp27-.Ltmp26                //   Call between .Ltmp26 and .Ltmp27
	.uleb128 .Ltmp28-.Lfunc_begin0          //     jumps to .Ltmp28
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp29-.Lfunc_begin0          // >> Call Site 11 <<
	.uleb128 .Ltmp30-.Ltmp29                //   Call between .Ltmp29 and .Ltmp30
	.uleb128 .Ltmp31-.Lfunc_begin0          //     jumps to .Ltmp31
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp30-.Lfunc_begin0          // >> Call Site 12 <<
	.uleb128 .Ltmp32-.Ltmp30                //   Call between .Ltmp30 and .Ltmp32
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp32-.Lfunc_begin0          // >> Call Site 13 <<
	.uleb128 .Ltmp33-.Ltmp32                //   Call between .Ltmp32 and .Ltmp33
	.uleb128 .Ltmp34-.Lfunc_begin0          //     jumps to .Ltmp34
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp33-.Lfunc_begin0          // >> Call Site 14 <<
	.uleb128 .Ltmp35-.Ltmp33                //   Call between .Ltmp33 and .Ltmp35
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp35-.Lfunc_begin0          // >> Call Site 15 <<
	.uleb128 .Ltmp36-.Ltmp35                //   Call between .Ltmp35 and .Ltmp36
	.uleb128 .Ltmp37-.Lfunc_begin0          //     jumps to .Ltmp37
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp40-.Lfunc_begin0          // >> Call Site 16 <<
	.uleb128 .Ltmp41-.Ltmp40                //   Call between .Ltmp40 and .Ltmp41
	.uleb128 .Ltmp42-.Lfunc_begin0          //     jumps to .Ltmp42
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp43-.Lfunc_begin0          // >> Call Site 17 <<
	.uleb128 .Ltmp44-.Ltmp43                //   Call between .Ltmp43 and .Ltmp44
	.uleb128 .Ltmp45-.Lfunc_begin0          //     jumps to .Ltmp45
	.byte	3                               //   On action: 2
	.uleb128 .Ltmp46-.Lfunc_begin0          // >> Call Site 18 <<
	.uleb128 .Ltmp47-.Ltmp46                //   Call between .Ltmp46 and .Ltmp47
	.uleb128 .Ltmp48-.Lfunc_begin0          //     jumps to .Ltmp48
	.byte	3                               //   On action: 2
	.uleb128 .Ltmp49-.Lfunc_begin0          // >> Call Site 19 <<
	.uleb128 .Ltmp50-.Ltmp49                //   Call between .Ltmp49 and .Ltmp50
	.uleb128 .Ltmp51-.Lfunc_begin0          //     jumps to .Ltmp51
	.byte	7                               //   On action: 4
	.uleb128 .Ltmp52-.Lfunc_begin0          // >> Call Site 20 <<
	.uleb128 .Ltmp53-.Ltmp52                //   Call between .Ltmp52 and .Ltmp53
	.uleb128 .Ltmp54-.Lfunc_begin0          //     jumps to .Ltmp54
	.byte	3                               //   On action: 2
	.uleb128 .Ltmp55-.Lfunc_begin0          // >> Call Site 21 <<
	.uleb128 .Ltmp56-.Ltmp55                //   Call between .Ltmp55 and .Ltmp56
	.uleb128 .Ltmp57-.Lfunc_begin0          //     jumps to .Ltmp57
	.byte	3                               //   On action: 2
	.uleb128 .Ltmp56-.Lfunc_begin0          // >> Call Site 22 <<
	.uleb128 .Ltmp64-.Ltmp56                //   Call between .Ltmp56 and .Ltmp64
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp64-.Lfunc_begin0          // >> Call Site 23 <<
	.uleb128 .Ltmp65-.Ltmp64                //   Call between .Ltmp64 and .Ltmp65
	.uleb128 .Ltmp66-.Lfunc_begin0          //     jumps to .Ltmp66
	.byte	3                               //   On action: 2
	.uleb128 .Ltmp67-.Lfunc_begin0          // >> Call Site 24 <<
	.uleb128 .Ltmp68-.Ltmp67                //   Call between .Ltmp67 and .Ltmp68
	.uleb128 .Ltmp69-.Lfunc_begin0          //     jumps to .Ltmp69
	.byte	3                               //   On action: 2
	.uleb128 .Ltmp70-.Lfunc_begin0          // >> Call Site 25 <<
	.uleb128 .Ltmp71-.Ltmp70                //   Call between .Ltmp70 and .Ltmp71
	.uleb128 .Ltmp72-.Lfunc_begin0          //     jumps to .Ltmp72
	.byte	7                               //   On action: 4
	.uleb128 .Ltmp73-.Lfunc_begin0          // >> Call Site 26 <<
	.uleb128 .Ltmp74-.Ltmp73                //   Call between .Ltmp73 and .Ltmp74
	.uleb128 .Ltmp75-.Lfunc_begin0          //     jumps to .Ltmp75
	.byte	3                               //   On action: 2
	.uleb128 .Ltmp76-.Lfunc_begin0          // >> Call Site 27 <<
	.uleb128 .Ltmp77-.Ltmp76                //   Call between .Ltmp76 and .Ltmp77
	.uleb128 .Ltmp78-.Lfunc_begin0          //     jumps to .Ltmp78
	.byte	3                               //   On action: 2
	.uleb128 .Ltmp77-.Lfunc_begin0          // >> Call Site 28 <<
	.uleb128 .Ltmp85-.Ltmp77                //   Call between .Ltmp77 and .Ltmp85
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp85-.Lfunc_begin0          // >> Call Site 29 <<
	.uleb128 .Ltmp86-.Ltmp85                //   Call between .Ltmp85 and .Ltmp86
	.uleb128 .Ltmp87-.Lfunc_begin0          //     jumps to .Ltmp87
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp88-.Lfunc_begin0          // >> Call Site 30 <<
	.uleb128 .Ltmp89-.Ltmp88                //   Call between .Ltmp88 and .Ltmp89
	.uleb128 .Ltmp90-.Lfunc_begin0          //     jumps to .Ltmp90
	.byte	5                               //   On action: 3
	.uleb128 .Ltmp94-.Lfunc_begin0          // >> Call Site 31 <<
	.uleb128 .Ltmp95-.Ltmp94                //   Call between .Ltmp94 and .Ltmp95
	.uleb128 .Ltmp96-.Lfunc_begin0          //     jumps to .Ltmp96
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp97-.Lfunc_begin0          // >> Call Site 32 <<
	.uleb128 .Ltmp98-.Ltmp97                //   Call between .Ltmp97 and .Ltmp98
	.uleb128 .Ltmp99-.Lfunc_begin0          //     jumps to .Ltmp99
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp100-.Lfunc_begin0         // >> Call Site 33 <<
	.uleb128 .Ltmp101-.Ltmp100              //   Call between .Ltmp100 and .Ltmp101
	.uleb128 .Ltmp102-.Lfunc_begin0         //     jumps to .Ltmp102
	.byte	7                               //   On action: 4
	.uleb128 .Ltmp101-.Lfunc_begin0         // >> Call Site 34 <<
	.uleb128 .Ltmp103-.Ltmp101              //   Call between .Ltmp101 and .Ltmp103
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp103-.Lfunc_begin0         // >> Call Site 35 <<
	.uleb128 .Ltmp104-.Ltmp103              //   Call between .Ltmp103 and .Ltmp104
	.uleb128 .Ltmp105-.Lfunc_begin0         //     jumps to .Ltmp105
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp106-.Lfunc_begin0         // >> Call Site 36 <<
	.uleb128 .Ltmp107-.Ltmp106              //   Call between .Ltmp106 and .Ltmp107
	.uleb128 .Ltmp108-.Lfunc_begin0         //     jumps to .Ltmp108
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp109-.Lfunc_begin0         // >> Call Site 37 <<
	.uleb128 .Ltmp110-.Ltmp109              //   Call between .Ltmp109 and .Ltmp110
	.uleb128 .Ltmp111-.Lfunc_begin0         //     jumps to .Ltmp111
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp110-.Lfunc_begin0         // >> Call Site 38 <<
	.uleb128 .Ltmp112-.Ltmp110              //   Call between .Ltmp110 and .Ltmp112
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp112-.Lfunc_begin0         // >> Call Site 39 <<
	.uleb128 .Ltmp113-.Ltmp112              //   Call between .Ltmp112 and .Ltmp113
	.uleb128 .Ltmp114-.Lfunc_begin0         //     jumps to .Ltmp114
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp115-.Lfunc_begin0         // >> Call Site 40 <<
	.uleb128 .Ltmp116-.Ltmp115              //   Call between .Ltmp115 and .Ltmp116
	.uleb128 .Ltmp117-.Lfunc_begin0         //     jumps to .Ltmp117
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp118-.Lfunc_begin0         // >> Call Site 41 <<
	.uleb128 .Ltmp119-.Ltmp118              //   Call between .Ltmp118 and .Ltmp119
	.uleb128 .Ltmp120-.Lfunc_begin0         //     jumps to .Ltmp120
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp121-.Lfunc_begin0         // >> Call Site 42 <<
	.uleb128 .Ltmp122-.Ltmp121              //   Call between .Ltmp121 and .Ltmp122
	.uleb128 .Ltmp123-.Lfunc_begin0         //     jumps to .Ltmp123
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp122-.Lfunc_begin0         // >> Call Site 43 <<
	.uleb128 .Ltmp124-.Ltmp122              //   Call between .Ltmp122 and .Ltmp124
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp124-.Lfunc_begin0         // >> Call Site 44 <<
	.uleb128 .Ltmp125-.Ltmp124              //   Call between .Ltmp124 and .Ltmp125
	.uleb128 .Ltmp126-.Lfunc_begin0         //     jumps to .Ltmp126
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp127-.Lfunc_begin0         // >> Call Site 45 <<
	.uleb128 .Ltmp128-.Ltmp127              //   Call between .Ltmp127 and .Ltmp128
	.uleb128 .Ltmp129-.Lfunc_begin0         //     jumps to .Ltmp129
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp128-.Lfunc_begin0         // >> Call Site 46 <<
	.uleb128 .Ltmp130-.Ltmp128              //   Call between .Ltmp128 and .Ltmp130
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp130-.Lfunc_begin0         // >> Call Site 47 <<
	.uleb128 .Ltmp133-.Ltmp130              //   Call between .Ltmp130 and .Ltmp133
	.uleb128 .Ltmp134-.Lfunc_begin0         //     jumps to .Ltmp134
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp135-.Lfunc_begin0         // >> Call Site 48 <<
	.uleb128 .Ltmp136-.Ltmp135              //   Call between .Ltmp135 and .Ltmp136
	.uleb128 .Ltmp137-.Lfunc_begin0         //     jumps to .Ltmp137
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp138-.Lfunc_begin0         // >> Call Site 49 <<
	.uleb128 .Ltmp141-.Ltmp138              //   Call between .Ltmp138 and .Ltmp141
	.uleb128 .Ltmp142-.Lfunc_begin0         //     jumps to .Ltmp142
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp143-.Lfunc_begin0         // >> Call Site 50 <<
	.uleb128 .Ltmp144-.Ltmp143              //   Call between .Ltmp143 and .Ltmp144
	.uleb128 .Ltmp145-.Lfunc_begin0         //     jumps to .Ltmp145
	.byte	7                               //   On action: 4
	.uleb128 .Ltmp144-.Lfunc_begin0         // >> Call Site 51 <<
	.uleb128 .Ltmp152-.Ltmp144              //   Call between .Ltmp144 and .Ltmp152
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp152-.Lfunc_begin0         // >> Call Site 52 <<
	.uleb128 .Ltmp153-.Ltmp152              //   Call between .Ltmp152 and .Ltmp153
	.uleb128 .Ltmp154-.Lfunc_begin0         //     jumps to .Ltmp154
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp155-.Lfunc_begin0         // >> Call Site 53 <<
	.uleb128 .Ltmp156-.Ltmp155              //   Call between .Ltmp155 and .Ltmp156
	.uleb128 .Ltmp157-.Lfunc_begin0         //     jumps to .Ltmp157
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp156-.Lfunc_begin0         // >> Call Site 54 <<
	.uleb128 .Ltmp158-.Ltmp156              //   Call between .Ltmp156 and .Ltmp158
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp158-.Lfunc_begin0         // >> Call Site 55 <<
	.uleb128 .Ltmp159-.Ltmp158              //   Call between .Ltmp158 and .Ltmp159
	.uleb128 .Ltmp160-.Lfunc_begin0         //     jumps to .Ltmp160
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp159-.Lfunc_begin0         // >> Call Site 56 <<
	.uleb128 .Ltmp161-.Ltmp159              //   Call between .Ltmp159 and .Ltmp161
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp161-.Lfunc_begin0         // >> Call Site 57 <<
	.uleb128 .Ltmp162-.Ltmp161              //   Call between .Ltmp161 and .Ltmp162
	.uleb128 .Ltmp163-.Lfunc_begin0         //     jumps to .Ltmp163
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp164-.Lfunc_begin0         // >> Call Site 58 <<
	.uleb128 .Ltmp165-.Ltmp164              //   Call between .Ltmp164 and .Ltmp165
	.uleb128 .Ltmp166-.Lfunc_begin0         //     jumps to .Ltmp166
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp167-.Lfunc_begin0         // >> Call Site 59 <<
	.uleb128 .Ltmp168-.Ltmp167              //   Call between .Ltmp167 and .Ltmp168
	.uleb128 .Ltmp169-.Lfunc_begin0         //     jumps to .Ltmp169
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp168-.Lfunc_begin0         // >> Call Site 60 <<
	.uleb128 .Ltmp170-.Ltmp168              //   Call between .Ltmp168 and .Ltmp170
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp170-.Lfunc_begin0         // >> Call Site 61 <<
	.uleb128 .Ltmp171-.Ltmp170              //   Call between .Ltmp170 and .Ltmp171
	.uleb128 .Ltmp172-.Lfunc_begin0         //     jumps to .Ltmp172
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp173-.Lfunc_begin0         // >> Call Site 62 <<
	.uleb128 .Ltmp174-.Ltmp173              //   Call between .Ltmp173 and .Ltmp174
	.uleb128 .Ltmp175-.Lfunc_begin0         //     jumps to .Ltmp175
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp174-.Lfunc_begin0         // >> Call Site 63 <<
	.uleb128 .Ltmp176-.Ltmp174              //   Call between .Ltmp174 and .Ltmp176
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp176-.Lfunc_begin0         // >> Call Site 64 <<
	.uleb128 .Ltmp177-.Ltmp176              //   Call between .Ltmp176 and .Ltmp177
	.uleb128 .Ltmp178-.Lfunc_begin0         //     jumps to .Ltmp178
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp179-.Lfunc_begin0         // >> Call Site 65 <<
	.uleb128 .Ltmp180-.Ltmp179              //   Call between .Ltmp179 and .Ltmp180
	.uleb128 .Ltmp181-.Lfunc_begin0         //     jumps to .Ltmp181
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp180-.Lfunc_begin0         // >> Call Site 66 <<
	.uleb128 .Ltmp182-.Ltmp180              //   Call between .Ltmp180 and .Ltmp182
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp182-.Lfunc_begin0         // >> Call Site 67 <<
	.uleb128 .Ltmp183-.Ltmp182              //   Call between .Ltmp182 and .Ltmp183
	.uleb128 .Ltmp184-.Lfunc_begin0         //     jumps to .Ltmp184
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp185-.Lfunc_begin0         // >> Call Site 68 <<
	.uleb128 .Ltmp186-.Ltmp185              //   Call between .Ltmp185 and .Ltmp186
	.uleb128 .Ltmp187-.Lfunc_begin0         //     jumps to .Ltmp187
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp188-.Lfunc_begin0         // >> Call Site 69 <<
	.uleb128 .Ltmp189-.Ltmp188              //   Call between .Ltmp188 and .Ltmp189
	.uleb128 .Ltmp190-.Lfunc_begin0         //     jumps to .Ltmp190
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp191-.Lfunc_begin0         // >> Call Site 70 <<
	.uleb128 .Ltmp192-.Ltmp191              //   Call between .Ltmp191 and .Ltmp192
	.uleb128 .Ltmp193-.Lfunc_begin0         //     jumps to .Ltmp193
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp192-.Lfunc_begin0         // >> Call Site 71 <<
	.uleb128 .Ltmp194-.Ltmp192              //   Call between .Ltmp192 and .Ltmp194
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp194-.Lfunc_begin0         // >> Call Site 72 <<
	.uleb128 .Ltmp195-.Ltmp194              //   Call between .Ltmp194 and .Ltmp195
	.uleb128 .Ltmp196-.Lfunc_begin0         //     jumps to .Ltmp196
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp197-.Lfunc_begin0         // >> Call Site 73 <<
	.uleb128 .Ltmp198-.Ltmp197              //   Call between .Ltmp197 and .Ltmp198
	.uleb128 .Ltmp199-.Lfunc_begin0         //     jumps to .Ltmp199
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp200-.Lfunc_begin0         // >> Call Site 74 <<
	.uleb128 .Ltmp201-.Ltmp200              //   Call between .Ltmp200 and .Ltmp201
	.uleb128 .Ltmp202-.Lfunc_begin0         //     jumps to .Ltmp202
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp203-.Lfunc_begin0         // >> Call Site 75 <<
	.uleb128 .Ltmp204-.Ltmp203              //   Call between .Ltmp203 and .Ltmp204
	.uleb128 .Ltmp205-.Lfunc_begin0         //     jumps to .Ltmp205
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp204-.Lfunc_begin0         // >> Call Site 76 <<
	.uleb128 .Ltmp206-.Ltmp204              //   Call between .Ltmp204 and .Ltmp206
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp206-.Lfunc_begin0         // >> Call Site 77 <<
	.uleb128 .Ltmp207-.Ltmp206              //   Call between .Ltmp206 and .Ltmp207
	.uleb128 .Ltmp208-.Lfunc_begin0         //     jumps to .Ltmp208
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp209-.Lfunc_begin0         // >> Call Site 78 <<
	.uleb128 .Ltmp210-.Ltmp209              //   Call between .Ltmp209 and .Ltmp210
	.uleb128 .Ltmp211-.Lfunc_begin0         //     jumps to .Ltmp211
	.byte	3                               //   On action: 2
	.uleb128 .Ltmp210-.Lfunc_begin0         // >> Call Site 79 <<
	.uleb128 .Ltmp221-.Ltmp210              //   Call between .Ltmp210 and .Ltmp221
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp221-.Lfunc_begin0         // >> Call Site 80 <<
	.uleb128 .Ltmp222-.Ltmp221              //   Call between .Ltmp221 and .Ltmp222
	.uleb128 .Ltmp223-.Lfunc_begin0         //     jumps to .Ltmp223
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp222-.Lfunc_begin0         // >> Call Site 81 <<
	.uleb128 .Ltmp215-.Ltmp222              //   Call between .Ltmp222 and .Ltmp215
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp215-.Lfunc_begin0         // >> Call Site 82 <<
	.uleb128 .Ltmp216-.Ltmp215              //   Call between .Ltmp215 and .Ltmp216
	.uleb128 .Ltmp217-.Lfunc_begin0         //     jumps to .Ltmp217
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp230-.Lfunc_begin0         // >> Call Site 83 <<
	.uleb128 .Ltmp231-.Ltmp230              //   Call between .Ltmp230 and .Ltmp231
	.uleb128 .Ltmp232-.Lfunc_begin0         //     jumps to .Ltmp232
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp218-.Lfunc_begin0         // >> Call Site 84 <<
	.uleb128 .Ltmp219-.Ltmp218              //   Call between .Ltmp218 and .Ltmp219
	.uleb128 .Ltmp220-.Lfunc_begin0         //     jumps to .Ltmp220
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp38-.Lfunc_begin0          // >> Call Site 85 <<
	.uleb128 .Ltmp39-.Ltmp38                //   Call between .Ltmp38 and .Ltmp39
	.uleb128 .Ltmp42-.Lfunc_begin0          //     jumps to .Ltmp42
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp227-.Lfunc_begin0         // >> Call Site 86 <<
	.uleb128 .Ltmp228-.Ltmp227              //   Call between .Ltmp227 and .Ltmp228
	.uleb128 .Ltmp229-.Lfunc_begin0         //     jumps to .Ltmp229
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp224-.Lfunc_begin0         // >> Call Site 87 <<
	.uleb128 .Ltmp225-.Ltmp224              //   Call between .Ltmp224 and .Ltmp225
	.uleb128 .Ltmp226-.Lfunc_begin0         //     jumps to .Ltmp226
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp225-.Lfunc_begin0         // >> Call Site 88 <<
	.uleb128 .Ltmp212-.Ltmp225              //   Call between .Ltmp225 and .Ltmp212
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp212-.Lfunc_begin0         // >> Call Site 89 <<
	.uleb128 .Ltmp213-.Ltmp212              //   Call between .Ltmp212 and .Ltmp213
	.uleb128 .Ltmp214-.Lfunc_begin0         //     jumps to .Ltmp214
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp213-.Lfunc_begin0         // >> Call Site 90 <<
	.uleb128 .Ltmp91-.Ltmp213               //   Call between .Ltmp213 and .Ltmp91
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp91-.Lfunc_begin0          // >> Call Site 91 <<
	.uleb128 .Ltmp92-.Ltmp91                //   Call between .Ltmp91 and .Ltmp92
	.uleb128 .Ltmp93-.Lfunc_begin0          //     jumps to .Ltmp93
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp92-.Lfunc_begin0          // >> Call Site 92 <<
	.uleb128 .Ltmp79-.Ltmp92                //   Call between .Ltmp92 and .Ltmp79
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp79-.Lfunc_begin0          // >> Call Site 93 <<
	.uleb128 .Ltmp80-.Ltmp79                //   Call between .Ltmp79 and .Ltmp80
	.uleb128 .Ltmp81-.Lfunc_begin0          //     jumps to .Ltmp81
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp80-.Lfunc_begin0          // >> Call Site 94 <<
	.uleb128 .Ltmp58-.Ltmp80                //   Call between .Ltmp80 and .Ltmp58
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp58-.Lfunc_begin0          // >> Call Site 95 <<
	.uleb128 .Ltmp59-.Ltmp58                //   Call between .Ltmp58 and .Ltmp59
	.uleb128 .Ltmp60-.Lfunc_begin0          //     jumps to .Ltmp60
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp59-.Lfunc_begin0          // >> Call Site 96 <<
	.uleb128 .Ltmp82-.Ltmp59                //   Call between .Ltmp59 and .Ltmp82
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp82-.Lfunc_begin0          // >> Call Site 97 <<
	.uleb128 .Ltmp83-.Ltmp82                //   Call between .Ltmp82 and .Ltmp83
	.uleb128 .Ltmp84-.Lfunc_begin0          //     jumps to .Ltmp84
	.byte	7                               //   On action: 4
	.uleb128 .Ltmp61-.Lfunc_begin0          // >> Call Site 98 <<
	.uleb128 .Ltmp62-.Ltmp61                //   Call between .Ltmp61 and .Ltmp62
	.uleb128 .Ltmp63-.Lfunc_begin0          //     jumps to .Ltmp63
	.byte	7                               //   On action: 4
	.uleb128 .Ltmp62-.Lfunc_begin0          // >> Call Site 99 <<
	.uleb128 .Ltmp146-.Ltmp62               //   Call between .Ltmp62 and .Ltmp146
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp146-.Lfunc_begin0         // >> Call Site 100 <<
	.uleb128 .Ltmp147-.Ltmp146              //   Call between .Ltmp146 and .Ltmp147
	.uleb128 .Ltmp148-.Lfunc_begin0         //     jumps to .Ltmp148
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp149-.Lfunc_begin0         // >> Call Site 101 <<
	.uleb128 .Ltmp150-.Ltmp149              //   Call between .Ltmp149 and .Ltmp150
	.uleb128 .Ltmp151-.Lfunc_begin0         //     jumps to .Ltmp151
	.byte	7                               //   On action: 4
	.uleb128 .Ltmp150-.Lfunc_begin0         // >> Call Site 102 <<
	.uleb128 .Ltmp14-.Ltmp150               //   Call between .Ltmp150 and .Ltmp14
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp14-.Lfunc_begin0          // >> Call Site 103 <<
	.uleb128 .Ltmp15-.Ltmp14                //   Call between .Ltmp14 and .Ltmp15
	.uleb128 .Ltmp16-.Lfunc_begin0          //     jumps to .Ltmp16
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp15-.Lfunc_begin0          // >> Call Site 104 <<
	.uleb128 .Ltmp17-.Ltmp15                //   Call between .Ltmp15 and .Ltmp17
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp17-.Lfunc_begin0          // >> Call Site 105 <<
	.uleb128 .Ltmp18-.Ltmp17                //   Call between .Ltmp17 and .Ltmp18
	.uleb128 .Ltmp19-.Lfunc_begin0          //     jumps to .Ltmp19
	.byte	7                               //   On action: 4
	.uleb128 .Ltmp18-.Lfunc_begin0          // >> Call Site 106 <<
	.uleb128 .Lfunc_end2-.Ltmp18            //   Call between .Ltmp18 and .Lfunc_end2
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end0:
	.byte	0                               // >> Action Record 1 <<
                                        //   Cleanup
	.byte	0                               //   No further actions
	.byte	2                               // >> Action Record 2 <<
                                        //   Catch TypeInfo 2
	.byte	125                             //   Continue to action 1
	.byte	3                               // >> Action Record 3 <<
                                        //   Catch TypeInfo 3
	.byte	123                             //   Continue to action 1
	.byte	1                               // >> Action Record 4 <<
                                        //   Catch TypeInfo 1
	.byte	0                               //   No further actions
	.p2align	2, 0x0
                                        // >> Catch TypeInfos <<
.Ltmp463:                               // TypeInfo 3
	.xword	.L_ZTISt9exception.DW.stub-.Ltmp463
.Ltmp464:                               // TypeInfo 2
	.xword	.L_ZTISt12system_error.DW.stub-.Ltmp464
	.xword	0                               // TypeInfo 1
.Lttbase0:
	.p2align	2, 0x0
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
	.section	.text._ZTW4textB5cxx11,"axG",@progbits,_ZTW4textB5cxx11,comdat
	.hidden	_ZTW4textB5cxx11                // -- Begin function _ZTW4textB5cxx11
	.weak	_ZTW4textB5cxx11
	.p2align	2
	.type	_ZTW4textB5cxx11,@function
_ZTW4textB5cxx11:                       // @_ZTW4textB5cxx11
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
	mrs	x20, TPIDR_EL0
	add	x8, x20, :tprel_hi12:__tls_guard
	add	x8, x8, :tprel_lo12_nc:__tls_guard
	ldrb	w9, [x8]
	cbz	w9, .LBB4_2
.LBB4_1:
	add	x8, x20, :tprel_hi12:_Z4textB5cxx11
	add	x0, x8, :tprel_lo12_nc:_Z4textB5cxx11
	.cfi_def_cfa wsp, 32
	ldp	x20, x19, [sp, #16]             // 16-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB4_2:
	.cfi_restore_state
	mov	w9, #1                          // =0x1
	add	x10, x20, :tprel_hi12:_Z4textB5cxx11
	adrp	x19, __dso_handle
	add	x19, x19, :lo12:__dso_handle
	strb	w9, [x8]
	add	x1, x10, :tprel_lo12_nc:_Z4textB5cxx11
	mov	w8, #29811                      // =0x7473
	mov	x9, x1
	mov	w11, #116                       // =0x74
	movk	w8, #29281, lsl #16
	adrp	x0, _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev
	add	x0, x0, :lo12:_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev
	str	w8, [x9, #16]!
	mov	w8, #5                          // =0x5
	mov	x2, x19
	strh	w11, [x1, #20]
	stp	x9, x8, [x1]
	bl	__cxa_thread_atexit
	add	x8, x20, :tprel_hi12:loud
	adrp	x0, _ZN4LoudD2Ev
	add	x0, x0, :lo12:_ZN4LoudD2Ev
	add	x1, x8, :tprel_lo12_nc:loud
	mov	x2, x19
	bl	__cxa_thread_atexit
	b	.LBB4_1
.Lfunc_end4:
	.size	_ZTW4textB5cxx11, .Lfunc_end4-_ZTW4textB5cxx11
	.cfi_endproc
                                        // -- End function
	.section	.text._ZN7ChannelINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE3putES5_,"axG",@progbits,_ZN7ChannelINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE3putES5_,comdat
	.weak	_ZN7ChannelINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE3putES5_ // -- Begin function _ZN7ChannelINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE3putES5_
	.p2align	2
	.type	_ZN7ChannelINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE3putES5_,@function
_ZN7ChannelINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE3putES5_: // @_ZN7ChannelINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE3putES5_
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
	mov	x20, x1
	mov	x19, x0
	str	x0, [sp]
	bl	pthread_mutex_lock
	cbnz	w0, .LBB5_14
// %bb.1:
	mov	w8, #1                          // =0x1
	strb	w8, [sp, #8]
.LBB5_2:                                // =>This Inner Loop Header: Depth=1
	ldp	x10, x9, [x19, #176]
	ldr	x8, [x19, #216]
	ldr	x11, [x19, #160]
	cmp	x8, #0
	sub	x9, x8, x9
	cset	w8, ne
	lsr	x9, x9, #3
	sub	x8, x9, x8
	ldp	x21, x9, [x19, #192]
	lsl	x8, x8, #4
	sub	x9, x21, x9
	add	x8, x8, x9, asr #5
	sub	x9, x10, x11
	add	x8, x8, x9, asr #5
	cmp	x8, #4
	b.lo	.LBB5_4
// %bb.3:                               //   in Loop: Header=BB5_2 Depth=1
.Ltmp233:
	add	x0, x19, #96
	mov	x1, sp
	bl	_ZNSt18condition_variable4waitERSt11unique_lockISt5mutexE
.Ltmp234:
	b	.LBB5_2
.LBB5_4:
	ldr	x8, [x19, #208]
	sub	x8, x8, #32
	cmp	x21, x8
	b.eq	.LBB5_7
// %bb.5:
	add	x0, x21, #16
	mov	x22, x20
	str	x0, [x21]
	ldr	x1, [x22], #16
	cmp	x1, x22
	b.eq	.LBB5_8
// %bb.6:
	str	x1, [x21]
	ldr	x8, [x22]
	str	x8, [x21, #16]
	b	.LBB5_9
.LBB5_7:
.Ltmp236:
	add	x0, x19, #144
	mov	x1, x20
	bl	_ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE16_M_push_back_auxIJS5_EEEvDpOT_
.Ltmp237:
	b	.LBB5_10
.LBB5_8:
	ldr	x8, [x20, #8]
	add	x2, x8, #1
	bl	memcpy
.LBB5_9:
	ldr	x8, [x20, #8]
	str	x8, [x21, #8]
	strb	wzr, [x20, #16]
	ldr	x8, [x19, #192]
	stp	x22, xzr, [x20]
	add	x8, x8, #32
	str	x8, [x19, #192]
.LBB5_10:
	add	x0, x19, #48
	bl	_ZNSt18condition_variable10notify_oneEv
	ldrb	w8, [sp, #8]
	cbz	w8, .LBB5_13
// %bb.11:
	ldr	x0, [sp]
	cbz	x0, .LBB5_13
// %bb.12:
	bl	pthread_mutex_unlock
.LBB5_13:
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
.LBB5_14:
	.cfi_restore_state
	bl	_ZSt20__throw_system_errori
.LBB5_15:
.Ltmp238:
	b	.LBB5_17
.LBB5_16:
.Ltmp235:
.LBB5_17:
	ldrb	w8, [sp, #8]
	mov	x19, x0
	cbz	w8, .LBB5_20
// %bb.18:
	ldr	x0, [sp]
	cbz	x0, .LBB5_20
// %bb.19:
	bl	pthread_mutex_unlock
.LBB5_20:
	mov	x0, x19
	bl	_Unwind_Resume
.Lfunc_end5:
	.size	_ZN7ChannelINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE3putES5_, .Lfunc_end5-_ZN7ChannelINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE3putES5_
	.cfi_endproc
	.section	.gcc_except_table._ZN7ChannelINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE3putES5_,"aG",@progbits,_ZN7ChannelINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE3putES5_,comdat
	.p2align	2, 0x0
GCC_except_table5:
.Lexception1:
	.byte	255                             // @LPStart Encoding = omit
	.byte	255                             // @TType Encoding = omit
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end1-.Lcst_begin1
.Lcst_begin1:
	.uleb128 .Ltmp233-.Lfunc_begin1         // >> Call Site 1 <<
	.uleb128 .Ltmp234-.Ltmp233              //   Call between .Ltmp233 and .Ltmp234
	.uleb128 .Ltmp235-.Lfunc_begin1         //     jumps to .Ltmp235
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp236-.Lfunc_begin1         // >> Call Site 2 <<
	.uleb128 .Ltmp237-.Ltmp236              //   Call between .Ltmp236 and .Ltmp237
	.uleb128 .Ltmp238-.Lfunc_begin1         //     jumps to .Ltmp238
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp237-.Lfunc_begin1         // >> Call Site 3 <<
	.uleb128 .Lfunc_end5-.Ltmp237           //   Call between .Ltmp237 and .Lfunc_end5
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end1:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZNSt6futureIiE3getEv,"axG",@progbits,_ZNSt6futureIiE3getEv,comdat
	.weak	_ZNSt6futureIiE3getEv           // -- Begin function _ZNSt6futureIiE3getEv
	.p2align	2
	.type	_ZNSt6futureIiE3getEv,@function
_ZNSt6futureIiE3getEv:                  // @_ZNSt6futureIiE3getEv
.Lfunc_begin2:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception2
// %bb.0:
	stp	x29, x30, [sp, #-48]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 48
	str	x21, [sp, #16]                  // 8-byte Folded Spill
	stp	x20, x19, [sp, #32]             // 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 48
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -32
	.cfi_offset w30, -40
	.cfi_offset w29, -48
	.cfi_remember_state
	mov	x21, x0
	str	x0, [x29, #24]
.Ltmp239:
	bl	_ZNKSt14__basic_futureIiE13_M_get_resultEv
.Ltmp240:
// %bb.1:
	ldr	x20, [x21, #8]
	ldr	w19, [x0, #16]
	stp	xzr, xzr, [x21]
	cbz	x20, .LBB6_6
// %bb.2:
	add	x8, x20, #8
	ldar	x0, [x8]
	mov	x8, #4294967297                 // =0x100000001
	cmp	x0, x8
	b.ne	.LBB6_4
// %bb.3:
	ldr	x8, [x20]
	str	xzr, [x20, #8]
	mov	x0, x20
	ldr	x8, [x8, #16]
	blr	x8
	ldr	x8, [x20]
	mov	x0, x20
	ldr	x8, [x8, #24]
	blr	x8
	b	.LBB6_6
.LBB6_4:
	adrp	x8, __libc_single_threaded
	ldrb	w8, [x8, :lo12:__libc_single_threaded]
	cbz	w8, .LBB6_7
// %bb.5:
	sub	w8, w0, #1
	str	w8, [x20, #8]
	cmp	w0, #1
	b.eq	.LBB6_8
.LBB6_6:
	mov	w0, w19
	.cfi_def_cfa wsp, 48
	ldp	x20, x19, [sp, #32]             // 16-byte Folded Reload
	ldr	x21, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #48             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB6_7:
	.cfi_restore_state
	add	x1, x20, #8
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_acq_rel
                                        // kill: def $w0 killed $w0 def $x0
	cmp	w0, #1
	b.ne	.LBB6_6
.LBB6_8:
	mov	x0, x20
	bl	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE24_M_release_last_use_coldEv
	b	.LBB6_6
.LBB6_9:
.Ltmp241:
	mov	x19, x0
	add	x0, x29, #24
	bl	_ZNSt14__basic_futureIiE6_ResetD2Ev
	mov	x0, x19
	bl	_Unwind_Resume
.Lfunc_end6:
	.size	_ZNSt6futureIiE3getEv, .Lfunc_end6-_ZNSt6futureIiE3getEv
	.cfi_endproc
	.section	.gcc_except_table._ZNSt6futureIiE3getEv,"aG",@progbits,_ZNSt6futureIiE3getEv,comdat
	.p2align	2, 0x0
GCC_except_table6:
.Lexception2:
	.byte	255                             // @LPStart Encoding = omit
	.byte	255                             // @TType Encoding = omit
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end2-.Lcst_begin2
.Lcst_begin2:
	.uleb128 .Ltmp239-.Lfunc_begin2         // >> Call Site 1 <<
	.uleb128 .Ltmp240-.Ltmp239              //   Call between .Ltmp239 and .Ltmp240
	.uleb128 .Ltmp241-.Lfunc_begin2         //     jumps to .Ltmp241
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp240-.Lfunc_begin2         // >> Call Site 2 <<
	.uleb128 .Lfunc_end6-.Ltmp240           //   Call between .Ltmp240 and .Lfunc_end6
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end2:
	.p2align	2, 0x0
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
.Lfunc_end7:
	.size	__clang_call_terminate, .Lfunc_end7-__clang_call_terminate
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNKSt14__basic_futureIiE8wait_forIlSt5ratioILl1ELl1000EEEESt13future_statusRKNSt6chrono8durationIT_T0_EE,"axG",@progbits,_ZNKSt14__basic_futureIiE8wait_forIlSt5ratioILl1ELl1000EEEESt13future_statusRKNSt6chrono8durationIT_T0_EE,comdat
	.weak	_ZNKSt14__basic_futureIiE8wait_forIlSt5ratioILl1ELl1000EEEESt13future_statusRKNSt6chrono8durationIT_T0_EE // -- Begin function _ZNKSt14__basic_futureIiE8wait_forIlSt5ratioILl1ELl1000EEEESt13future_statusRKNSt6chrono8durationIT_T0_EE
	.p2align	2
	.type	_ZNKSt14__basic_futureIiE8wait_forIlSt5ratioILl1ELl1000EEEESt13future_statusRKNSt6chrono8durationIT_T0_EE,@function
_ZNKSt14__basic_futureIiE8wait_forIlSt5ratioILl1ELl1000EEEESt13future_statusRKNSt6chrono8durationIT_T0_EE: // @_ZNKSt14__basic_futureIiE8wait_forIlSt5ratioILl1ELl1000EEEESt13future_statusRKNSt6chrono8durationIT_T0_EE
	.cfi_startproc
// %bb.0:
	stp	x29, x30, [sp, #-64]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 64
	str	x23, [sp, #16]                  // 8-byte Folded Spill
	stp	x22, x21, [sp, #32]             // 16-byte Folded Spill
	stp	x20, x19, [sp, #48]             // 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 64
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -24
	.cfi_offset w22, -32
	.cfi_offset w23, -48
	.cfi_offset w30, -56
	.cfi_offset w29, -64
	.cfi_remember_state
	ldr	x19, [x0]
	cbz	x19, .LBB8_14
// %bb.1:
	add	x20, x19, #16
	ldar	w8, [x20]
	and	w8, w8, #0x7fffffff
	cmp	w8, #1
	b.ne	.LBB8_3
.LBB8_2:
	mov	w0, wzr
	b	.LBB8_12
.LBB8_3:
	ldr	x8, [x19]
	mov	x0, x19
	mov	x21, x1
	ldr	x8, [x8, #24]
	blr	x8
	tbz	w0, #0, .LBB8_5
// %bb.4:
	mov	w0, #2                          // =0x2
	b	.LBB8_12
.LBB8_5:
	ldr	x8, [x21]
	cmp	x8, #1
	b.lt	.LBB8_11
// %bb.6:
	bl	_ZNSt6chrono3_V212steady_clock3nowEv
	ldr	x8, [x21]
	ldar	w9, [x20]
	and	w23, w9, #0x7fffffff
	cmp	w23, #1
	b.eq	.LBB8_13
// %bb.7:
	mov	w9, #16960                      // =0x4240
	movk	w9, #15, lsl #16
	madd	x8, x8, x9, x0
	mov	x9, #38067                      // =0x94b3
	movk	x9, #9942, lsl #16
	movk	x9, #3048, lsl #32
	movk	x9, #4398, lsl #48
	smulh	x9, x8, x9
	asr	x10, x9, #26
	add	x21, x10, x9, lsr #63
	mov	x9, #-51712                     // =0xffffffffffff3600
	movk	x9, #50277, lsl #16
	madd	x22, x21, x9, x8
.LBB8_8:                                // =>This Inner Loop Header: Depth=1
	mov	w0, #-2147483648                // =0x80000000
	mov	x1, x20
	bl	__aarch64_ldset4_relax
	orr	w2, w23, #0x80000000
	mov	x0, x20
	mov	x1, x20
	mov	w3, #1                          // =0x1
	mov	x4, x21
	mov	x5, x22
	bl	_ZNSt28__atomic_futex_unsigned_base26_M_futex_wait_until_steadyEPjjbNSt6chrono8durationIlSt5ratioILl1ELl1EEEENS2_IlS3_ILl1ELl1000000000EEEE
	ldar	w8, [x20]
	and	w23, w8, #0x7fffffff
	tbz	w0, #0, .LBB8_10
// %bb.9:                               //   in Loop: Header=BB8_8 Depth=1
	cmp	w23, #1
	b.ne	.LBB8_8
.LBB8_10:
	cmp	w23, #1
	b.eq	.LBB8_13
.LBB8_11:
	mov	w0, #1                          // =0x1
.LBB8_12:
	.cfi_def_cfa wsp, 64
	ldp	x20, x19, [sp, #48]             // 16-byte Folded Reload
	ldr	x23, [sp, #16]                  // 8-byte Folded Reload
	ldp	x22, x21, [sp, #32]             // 16-byte Folded Reload
	ldp	x29, x30, [sp], #64             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w22
	.cfi_restore w23
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB8_13:
	.cfi_restore_state
	ldr	x8, [x19]
	mov	x0, x19
	ldr	x8, [x8, #16]
	blr	x8
	b	.LBB8_2
.LBB8_14:
	mov	w0, #3                          // =0x3
	bl	_ZSt20__throw_future_errori
.Lfunc_end8:
	.size	_ZNKSt14__basic_futureIiE8wait_forIlSt5ratioILl1ELl1000EEEESt13future_statusRKNSt6chrono8durationIT_T0_EE, .Lfunc_end8-_ZNKSt14__basic_futureIiE8wait_forIlSt5ratioILl1ELl1000EEEESt13future_statusRKNSt6chrono8durationIT_T0_EE
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt6vectorISt7jthreadSaIS0_EED2Ev,"axG",@progbits,_ZNSt6vectorISt7jthreadSaIS0_EED2Ev,comdat
	.weak	_ZNSt6vectorISt7jthreadSaIS0_EED2Ev // -- Begin function _ZNSt6vectorISt7jthreadSaIS0_EED2Ev
	.p2align	2
	.type	_ZNSt6vectorISt7jthreadSaIS0_EED2Ev,@function
_ZNSt6vectorISt7jthreadSaIS0_EED2Ev:    // @_ZNSt6vectorISt7jthreadSaIS0_EED2Ev
	.cfi_startproc
// %bb.0:
	stp	x29, x30, [sp, #-48]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 48
	str	x21, [sp, #16]                  // 8-byte Folded Spill
	stp	x20, x19, [sp, #32]             // 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 48
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -32
	.cfi_offset w30, -40
	.cfi_offset w29, -48
	.cfi_remember_state
	ldp	x19, x21, [x0]
	cmp	x19, x21
	b.eq	.LBB9_4
// %bb.1:
	mov	x20, x0
.LBB9_2:                                // =>This Inner Loop Header: Depth=1
	mov	x0, x19
	bl	_ZNSt7jthreadD2Ev
	add	x19, x19, #16
	cmp	x19, x21
	b.ne	.LBB9_2
// %bb.3:
	ldr	x19, [x20]
.LBB9_4:
	cbz	x19, .LBB9_6
// %bb.5:
	mov	x0, x19
	.cfi_def_cfa wsp, 48
	ldp	x20, x19, [sp, #32]             // 16-byte Folded Reload
	ldr	x21, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #48             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w30
	.cfi_restore w29
	b	_ZdlPv
.LBB9_6:
	.cfi_restore_state
	.cfi_def_cfa wsp, 48
	ldp	x20, x19, [sp, #32]             // 16-byte Folded Reload
	ldr	x21, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #48             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end9:
	.size	_ZNSt6vectorISt7jthreadSaIS0_EED2Ev, .Lfunc_end9-_ZNSt6vectorISt7jthreadSaIS0_EED2Ev
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt7jthreadD2Ev,"axG",@progbits,_ZNSt7jthreadD2Ev,comdat
	.weak	_ZNSt7jthreadD2Ev               // -- Begin function _ZNSt7jthreadD2Ev
	.p2align	2
	.type	_ZNSt7jthreadD2Ev,@function
_ZNSt7jthreadD2Ev:                      // @_ZNSt7jthreadD2Ev
.Lfunc_begin3:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception3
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
	mov	x20, x0
	mov	x19, x0
	ldr	x8, [x20, #8]!
	cbz	x8, .LBB10_5
// %bb.1:
	ldr	x0, [x19]
	cbz	x0, .LBB10_3
// %bb.2:
	bl	_ZNSt10stop_token13_Stop_state_t15_M_request_stopEv
.LBB10_3:
.Ltmp242:
	mov	x0, x20
	bl	_ZNSt6thread4joinEv
.Ltmp243:
// %bb.4:
	ldr	x8, [x20]
	cbnz	x8, .LBB10_10
.LBB10_5:
	ldr	x8, [x19]
	cbz	x8, .LBB10_9
// %bb.6:
	add	x1, x8, #4
	mov	w0, #-4                         // =0xfffffffc
	bl	__aarch64_ldadd4_rel
	ldr	x19, [x19]
	cbz	x19, .LBB10_9
// %bb.7:
	mov	w0, #-1                         // =0xffffffff
	mov	x1, x19
	bl	__aarch64_ldadd4_acq_rel
	cmp	w0, #1
	b.ne	.LBB10_9
// %bb.8:
	mov	x0, x19
	.cfi_def_cfa wsp, 32
	ldp	x20, x19, [sp, #16]             // 16-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w30
	.cfi_restore w29
	b	_ZdlPv
.LBB10_9:
	.cfi_restore_state
	.cfi_remember_state
	.cfi_def_cfa wsp, 32
	ldp	x20, x19, [sp, #16]             // 16-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB10_10:
	.cfi_restore_state
	bl	_ZSt9terminatev
.LBB10_11:
.Ltmp244:
	bl	__clang_call_terminate
.Lfunc_end10:
	.size	_ZNSt7jthreadD2Ev, .Lfunc_end10-_ZNSt7jthreadD2Ev
	.cfi_endproc
	.section	.gcc_except_table._ZNSt7jthreadD2Ev,"aG",@progbits,_ZNSt7jthreadD2Ev,comdat
	.p2align	2, 0x0
GCC_except_table10:
.Lexception3:
	.byte	255                             // @LPStart Encoding = omit
	.byte	156                             // @TType Encoding = indirect pcrel sdata8
	.uleb128 .Lttbase1-.Lttbaseref1
.Lttbaseref1:
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end3-.Lcst_begin3
.Lcst_begin3:
	.uleb128 .Ltmp242-.Lfunc_begin3         // >> Call Site 1 <<
	.uleb128 .Ltmp243-.Ltmp242              //   Call between .Ltmp242 and .Ltmp243
	.uleb128 .Ltmp244-.Lfunc_begin3         //     jumps to .Ltmp244
	.byte	1                               //   On action: 1
	.uleb128 .Ltmp243-.Lfunc_begin3         // >> Call Site 2 <<
	.uleb128 .Lfunc_end10-.Ltmp243          //   Call between .Ltmp243 and .Lfunc_end10
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end3:
	.byte	1                               // >> Action Record 1 <<
                                        //   Catch TypeInfo 1
	.byte	0                               //   No further actions
	.p2align	2, 0x0
                                        // >> Catch TypeInfos <<
	.xword	0                               // TypeInfo 1
.Lttbase1:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZNSt14__basic_futureIiED2Ev,"axG",@progbits,_ZNSt14__basic_futureIiED2Ev,comdat
	.weak	_ZNSt14__basic_futureIiED2Ev    // -- Begin function _ZNSt14__basic_futureIiED2Ev
	.p2align	2
	.type	_ZNSt14__basic_futureIiED2Ev,@function
_ZNSt14__basic_futureIiED2Ev:           // @_ZNSt14__basic_futureIiED2Ev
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
	.cfi_remember_state
	ldr	x19, [x0, #8]
	cbz	x19, .LBB11_5
// %bb.1:
	add	x8, x19, #8
	ldar	x0, [x8]
	mov	x8, #4294967297                 // =0x100000001
	cmp	x0, x8
	b.ne	.LBB11_3
// %bb.2:
	ldr	x8, [x19]
	str	xzr, [x19, #8]
	mov	x0, x19
	ldr	x8, [x8, #16]
	blr	x8
	ldr	x8, [x19]
	ldr	x1, [x8, #24]
	mov	x0, x19
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	br	x1
.LBB11_3:
	.cfi_restore_state
	.cfi_remember_state
	adrp	x8, __libc_single_threaded
	ldrb	w8, [x8, :lo12:__libc_single_threaded]
	cbz	w8, .LBB11_6
// %bb.4:
	sub	w8, w0, #1
	str	w8, [x19, #8]
	cmp	w0, #1
	b.eq	.LBB11_7
.LBB11_5:
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB11_6:
	.cfi_restore_state
	add	x1, x19, #8
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_acq_rel
                                        // kill: def $w0 killed $w0 def $x0
	cmp	w0, #1
	b.ne	.LBB11_5
.LBB11_7:
	mov	x0, x19
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	b	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE24_M_release_last_use_coldEv
.Lfunc_end11:
	.size	_ZNSt14__basic_futureIiED2Ev, .Lfunc_end11-_ZNSt14__basic_futureIiED2Ev
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt7promiseIiED2Ev,"axG",@progbits,_ZNSt7promiseIiED2Ev,comdat
	.weak	_ZNSt7promiseIiED2Ev            // -- Begin function _ZNSt7promiseIiED2Ev
	.p2align	2
	.type	_ZNSt7promiseIiED2Ev,@function
_ZNSt7promiseIiED2Ev:                   // @_ZNSt7promiseIiED2Ev
.Lfunc_begin4:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception4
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
	mov	x19, x0
	ldr	x0, [x0]
	cbz	x0, .LBB12_7
// %bb.1:
	ldr	x8, [x19, #8]
	cbz	x8, .LBB12_3
// %bb.2:
	ldr	w8, [x8, #8]
	cmp	w8, #1
	b.eq	.LBB12_7
.LBB12_3:
	ldr	x8, [x19, #16]
	str	xzr, [x19, #16]
	str	x8, [sp, #8]
.Ltmp245:
	add	x1, sp, #8
	bl	_ZNSt13__future_base13_State_baseV216_M_break_promiseESt10unique_ptrINS_12_Result_baseENS2_8_DeleterEE
.Ltmp246:
// %bb.4:
	ldr	x0, [sp, #8]
	cbz	x0, .LBB12_6
// %bb.5:
	ldr	x8, [x0]
	ldr	x8, [x8]
.Ltmp248:
	blr	x8
.Ltmp249:
.LBB12_6:
	str	xzr, [sp, #8]
.LBB12_7:
	ldr	x0, [x19, #16]
	cbz	x0, .LBB12_9
// %bb.8:
	ldr	x8, [x0]
	ldr	x8, [x8]
.Ltmp251:
	blr	x8
.Ltmp252:
.LBB12_9:
	ldr	x20, [x19, #8]
	str	xzr, [x19, #16]
	cbz	x20, .LBB12_14
// %bb.10:
	add	x8, x20, #8
	ldar	x0, [x8]
	mov	x8, #4294967297                 // =0x100000001
	cmp	x0, x8
	b.ne	.LBB12_12
// %bb.11:
	ldr	x8, [x20]
	str	xzr, [x20, #8]
	mov	x0, x20
	ldr	x8, [x8, #16]
	blr	x8
	ldr	x8, [x20]
	mov	x0, x20
	ldr	x8, [x8, #24]
	blr	x8
	b	.LBB12_14
.LBB12_12:
	adrp	x8, __libc_single_threaded
	ldrb	w8, [x8, :lo12:__libc_single_threaded]
	cbz	w8, .LBB12_15
// %bb.13:
	sub	w8, w0, #1
	str	w8, [x20, #8]
	cmp	w0, #1
	b.eq	.LBB12_16
.LBB12_14:
	.cfi_def_cfa wsp, 48
	ldp	x20, x19, [sp, #32]             // 16-byte Folded Reload
	ldp	x29, x30, [sp, #16]             // 16-byte Folded Reload
	add	sp, sp, #48
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB12_15:
	.cfi_restore_state
	add	x1, x20, #8
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_acq_rel
                                        // kill: def $w0 killed $w0 def $x0
	cmp	w0, #1
	b.ne	.LBB12_14
.LBB12_16:
	mov	x0, x20
	bl	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE24_M_release_last_use_coldEv
	b	.LBB12_14
.LBB12_17:
.Ltmp250:
	bl	__clang_call_terminate
.LBB12_18:
.Ltmp247:
	bl	__clang_call_terminate
.LBB12_19:
.Ltmp253:
	bl	__clang_call_terminate
.Lfunc_end12:
	.size	_ZNSt7promiseIiED2Ev, .Lfunc_end12-_ZNSt7promiseIiED2Ev
	.cfi_endproc
	.section	.gcc_except_table._ZNSt7promiseIiED2Ev,"aG",@progbits,_ZNSt7promiseIiED2Ev,comdat
	.p2align	2, 0x0
GCC_except_table12:
.Lexception4:
	.byte	255                             // @LPStart Encoding = omit
	.byte	156                             // @TType Encoding = indirect pcrel sdata8
	.uleb128 .Lttbase2-.Lttbaseref2
.Lttbaseref2:
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end4-.Lcst_begin4
.Lcst_begin4:
	.uleb128 .Ltmp245-.Lfunc_begin4         // >> Call Site 1 <<
	.uleb128 .Ltmp246-.Ltmp245              //   Call between .Ltmp245 and .Ltmp246
	.uleb128 .Ltmp247-.Lfunc_begin4         //     jumps to .Ltmp247
	.byte	1                               //   On action: 1
	.uleb128 .Ltmp248-.Lfunc_begin4         // >> Call Site 2 <<
	.uleb128 .Ltmp249-.Ltmp248              //   Call between .Ltmp248 and .Ltmp249
	.uleb128 .Ltmp250-.Lfunc_begin4         //     jumps to .Ltmp250
	.byte	1                               //   On action: 1
	.uleb128 .Ltmp251-.Lfunc_begin4         // >> Call Site 3 <<
	.uleb128 .Ltmp252-.Ltmp251              //   Call between .Ltmp251 and .Ltmp252
	.uleb128 .Ltmp253-.Lfunc_begin4         //     jumps to .Ltmp253
	.byte	1                               //   On action: 1
	.uleb128 .Ltmp252-.Lfunc_begin4         // >> Call Site 4 <<
	.uleb128 .Lfunc_end12-.Ltmp252          //   Call between .Ltmp252 and .Lfunc_end12
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end4:
	.byte	1                               // >> Action Record 1 <<
                                        //   Catch TypeInfo 1
	.byte	0                               //   No further actions
	.p2align	2, 0x0
                                        // >> Catch TypeInfos <<
	.xword	0                               // TypeInfo 1
.Lttbase2:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZN7ChannelINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev,"axG",@progbits,_ZN7ChannelINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev,comdat
	.weak	_ZN7ChannelINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev // -- Begin function _ZN7ChannelINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev
	.p2align	2
	.type	_ZN7ChannelINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev,@function
_ZN7ChannelINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev: // @_ZN7ChannelINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev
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
	add	x0, x0, #144
	bl	_ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev
	add	x0, x19, #96
	bl	_ZNSt18condition_variableD1Ev
	add	x0, x19, #48
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	b	_ZNSt18condition_variableD1Ev
.Lfunc_end13:
	.size	_ZN7ChannelINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev, .Lfunc_end13-_ZN7ChannelINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt6thread24_M_thread_deps_never_runEv,"axG",@progbits,_ZNSt6thread24_M_thread_deps_never_runEv,comdat
	.weak	_ZNSt6thread24_M_thread_deps_never_runEv // -- Begin function _ZNSt6thread24_M_thread_deps_never_runEv
	.p2align	2
	.type	_ZNSt6thread24_M_thread_deps_never_runEv,@function
_ZNSt6thread24_M_thread_deps_never_runEv: // @_ZNSt6thread24_M_thread_deps_never_runEv
	.cfi_startproc
// %bb.0:
	ret
.Lfunc_end14:
	.size	_ZNSt6thread24_M_thread_deps_never_runEv, .Lfunc_end14-_ZNSt6thread24_M_thread_deps_never_runEv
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
.Lfunc_end15:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEED0Ev, .Lfunc_end15-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEED0Ev
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEE6_M_runEv
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEE6_M_runEv,@function
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEE6_M_runEv: // @"_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEE6_M_runEv"
.Lfunc_begin5:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception5
// %bb.0:
	sub	sp, sp, #160
	.cfi_def_cfa_offset 160
	stp	x29, x30, [sp, #64]             // 16-byte Folded Spill
	str	x27, [sp, #80]                  // 8-byte Folded Spill
	stp	x26, x25, [sp, #96]             // 16-byte Folded Spill
	stp	x24, x23, [sp, #112]            // 16-byte Folded Spill
	stp	x22, x21, [sp, #128]            // 16-byte Folded Spill
	stp	x20, x19, [sp, #144]            // 16-byte Folded Spill
	add	x29, sp, #64
	.cfi_def_cfa w29, 96
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -24
	.cfi_offset w22, -32
	.cfi_offset w23, -40
	.cfi_offset w24, -48
	.cfi_offset w25, -56
	.cfi_offset w26, -64
	.cfi_offset w27, -80
	.cfi_offset w30, -88
	.cfi_offset w29, -96
	.cfi_remember_state
	mrs	x23, TPIDR_EL0
	mov	x19, x0
	add	x8, x23, :tprel_hi12:own
	add	x24, x8, :tprel_lo12_nc:own
	ldr	w8, [x0, #8]
	ldr	w9, [x24]
	add	w8, w9, w8
	str	w8, [x24]
	ldr	w8, [x0, #8]
	cmp	w8, #0
	cneg	w25, w8, mi
	cmp	w25, #10
	b.hs	.LBB16_2
// %bb.1:
	mov	w26, #1                         // =0x1
	b	.LBB16_10
.LBB16_2:
	mov	w9, #34464                      // =0x86a0
	mov	w10, #5977                      // =0x1759
	mov	w26, #4                         // =0x4
	movk	w9, #1, lsl #16
	movk	w10, #53687, lsl #16
	mov	w11, w25
.LBB16_3:                               // =>This Inner Loop Header: Depth=1
	cmp	w11, #99
	b.ls	.LBB16_8
// %bb.4:                               //   in Loop: Header=BB16_3 Depth=1
	cmp	w11, #999
	b.ls	.LBB16_9
// %bb.5:                               //   in Loop: Header=BB16_3 Depth=1
	lsr	w12, w11, #4
	cmp	w12, #625
	b.lo	.LBB16_10
// %bb.6:                               //   in Loop: Header=BB16_3 Depth=1
	umull	x12, w11, w10
	cmp	w11, w9
	add	w26, w26, #4
	lsr	x12, x12, #45
	mov	w11, w12
	b.hs	.LBB16_3
// %bb.7:
	sub	w26, w26, #3
	b	.LBB16_10
.LBB16_8:
	sub	w26, w26, #2
	b	.LBB16_10
.LBB16_9:
	sub	w26, w26, #1
.LBB16_10:
	lsr	x27, x8, #31
	add	x8, sp, #32
	add	x22, x8, #16
	add	w20, w26, w27
	str	x22, [sp, #32]
	cmp	w20, #16
	b.lo	.LBB16_13
// %bb.11:
.Ltmp254:
	add	x0, x20, #1
	bl	_Znwm
.Ltmp255:
// %bb.12:
	mov	x21, x0
	str	x0, [sp, #32]
	str	x20, [sp, #48]
	b	.LBB16_18
.LBB16_13:
	cbz	w20, .LBB16_16
// %bb.14:
	cmp	w20, #1
	b.ne	.LBB16_17
// %bb.15:
	mov	w8, #45                         // =0x2d
	mov	x21, x22
	strb	w8, [sp, #48]
	b	.LBB16_19
.LBB16_16:
	mov	x21, x22
	b	.LBB16_19
.LBB16_17:
	mov	x21, x22
.LBB16_18:
	mov	x0, x21
	mov	w1, #45                         // =0x2d
	mov	x2, x20
	bl	memset
.LBB16_19:
	str	x20, [sp, #40]
	cmp	w25, #100
	strb	wzr, [x21, x20]
	ldr	x8, [sp, #32]
	add	x8, x8, x27
	b.lo	.LBB16_24
// %bb.20:
	mov	w10, #34079                     // =0x851f
	sub	w9, w26, #2
	mov	w12, #100                       // =0x64
	movk	w10, #20971, lsl #16
	adrp	x13, .L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits
	add	x13, x13, :lo12:.L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits
.LBB16_21:                              // =>This Inner Loop Header: Depth=1
	umull	x11, w25, w10
	add	w16, w9, #1
	lsr	w17, w25, #4
	cmp	w17, #624
	lsr	x11, x11, #37
	msub	w14, w11, w12, w25
	mov	w25, w11
	ubfiz	x14, x14, #1, #32
	and	x15, x14, #0xfffffffe
	add	x15, x13, x15
	ldrb	w15, [x15, #1]
	strb	w15, [x8, w16, uxtw]
	ldrb	w14, [x13, x14]
	strb	w14, [x8, w9, uxtw]
	sub	w9, w9, #2
	b.hi	.LBB16_21
// %bb.22:
	cmp	w11, #10
	b.lo	.LBB16_25
.LBB16_23:
                                        // kill: def $w11 killed $w11 killed $x11 def $x11
	ubfiz	x9, x11, #1, #32
	adrp	x11, .L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits
	add	x11, x11, :lo12:.L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits
	and	x10, x9, #0xfffffffe
	add	x10, x11, x10
	ldrb	w10, [x10, #1]
	strb	w10, [x8, #1]
	ldrb	w9, [x11, x9]
	b	.LBB16_26
.LBB16_24:
	mov	w11, w25
	cmp	w11, #10
	b.hs	.LBB16_23
.LBB16_25:
	orr	w9, w11, #0x30
.LBB16_26:
	add	x10, x23, :tprel_hi12:__tls_guard
	strb	w9, [x8]
	add	x8, x10, :tprel_lo12_nc:__tls_guard
	ldrb	w9, [x8]
	cbz	w9, .LBB16_82
.LBB16_27:
	add	x8, x23, :tprel_hi12:_Z4textB5cxx11
	ldr	x4, [sp, #40]
	add	x20, x8, :tprel_lo12_nc:_Z4textB5cxx11
	ldr	x1, [x20, #8]
	eor	x8, x1, #0x7fffffffffffffff
	cmp	x8, x4
	b.lo	.LBB16_85
// %bb.28:
	ldr	x8, [x20]
	mov	x9, x20
	add	x21, x1, x4
	ldr	x10, [x9, #16]!
	ldr	x3, [sp, #32]
	cmp	x8, x9
	mov	w9, #15                         // =0xf
	csel	x9, x9, x10, eq
	cmp	x21, x9
	b.ls	.LBB16_30
// %bb.29:
.Ltmp257:
	mov	x0, x20
	mov	x2, xzr
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEmmPKcm
.Ltmp258:
	b	.LBB16_34
.LBB16_30:
	cbz	x4, .LBB16_34
// %bb.31:
	cmp	x4, #1
	b.ne	.LBB16_33
// %bb.32:
	ldrb	w9, [x3]
	strb	w9, [x8, x1]
	b	.LBB16_34
.LBB16_33:
	add	x0, x8, x1
	mov	x1, x3
	mov	x2, x4
	bl	memcpy
.LBB16_34:
	ldr	x8, [x20]
	str	x21, [x20, #8]
	strb	wzr, [x8, x21]
	ldr	x0, [sp, #32]
	cmp	x0, x22
	b.eq	.LBB16_36
// %bb.35:
	bl	_ZdlPv
.LBB16_36:
	ldr	w22, [x19, #8]
	bl	__errno_location
	mov	x21, x0
	mov	w25, #5000                      // =0x1388
	str	w22, [x0]
.LBB16_37:                              // =>This Inner Loop Header: Depth=1
	ldr	x1, [x19, #16]
	mov	w0, #1                          // =0x1
	bl	__aarch64_ldadd4_acq_rel
	ldr	x22, [x19, #24]
	mov	x0, x22
	bl	pthread_mutex_lock
	cbnz	w0, .LBB16_84
// %bb.38:                              //   in Loop: Header=BB16_37 Depth=1
	ldr	x8, [x19, #32]
	ldrsw	x9, [x19, #8]
	mov	x0, x22
	ldr	x10, [x8]
	add	x9, x10, x9
	str	x9, [x8]
	bl	pthread_mutex_unlock
	subs	w25, w25, #1
	b.ne	.LBB16_37
// %bb.39:
	ldr	w8, [x19, #8]
	ldr	w9, [x24]
	add	w10, w8, #7
	cmp	w9, w10
	b.ne	.LBB16_79
// %bb.40:
	add	x9, x23, :tprel_hi12:__tls_guard
	add	x9, x9, :tprel_lo12_nc:__tls_guard
	ldrb	w10, [x9]
	cbz	w10, .LBB16_83
.LBB16_41:
	cmp	w8, #0
	cneg	w24, w8, mi
	cmp	w24, #10
	b.hs	.LBB16_43
// %bb.42:
	mov	w26, #1                         // =0x1
	b	.LBB16_51
.LBB16_43:
	mov	w9, #34464                      // =0x86a0
	mov	w10, #5977                      // =0x1759
	mov	w26, #4                         // =0x4
	movk	w9, #1, lsl #16
	movk	w10, #53687, lsl #16
	mov	w11, w24
.LBB16_44:                              // =>This Inner Loop Header: Depth=1
	cmp	w11, #99
	b.ls	.LBB16_49
// %bb.45:                              //   in Loop: Header=BB16_44 Depth=1
	cmp	w11, #999
	b.ls	.LBB16_50
// %bb.46:                              //   in Loop: Header=BB16_44 Depth=1
	lsr	w12, w11, #4
	cmp	w12, #625
	b.lo	.LBB16_51
// %bb.47:                              //   in Loop: Header=BB16_44 Depth=1
	umull	x12, w11, w10
	cmp	w11, w9
	add	w26, w26, #4
	lsr	x12, x12, #45
	mov	w11, w12
	b.hs	.LBB16_44
// %bb.48:
	sub	w26, w26, #3
	b	.LBB16_51
.LBB16_49:
	sub	w26, w26, #2
	b	.LBB16_51
.LBB16_50:
	sub	w26, w26, #1
.LBB16_51:
	lsr	w27, w8, #31
	mov	x8, sp
	add	x25, x8, #16
	add	w22, w26, w27
	str	x25, [sp]
	cmp	w22, #16
	b.lo	.LBB16_54
// %bb.52:
.Ltmp259:
	add	x0, x22, #1
	bl	_Znwm
.Ltmp260:
// %bb.53:
	mov	x23, x0
	str	x0, [sp]
	str	x22, [sp, #16]
	b	.LBB16_59
.LBB16_54:
	cbz	w22, .LBB16_57
// %bb.55:
	cmp	w22, #1
	b.ne	.LBB16_58
// %bb.56:
	mov	w8, #45                         // =0x2d
	mov	x23, x25
	strb	w8, [sp, #16]
	b	.LBB16_60
.LBB16_57:
	mov	x23, x25
	b	.LBB16_60
.LBB16_58:
	mov	x23, x25
.LBB16_59:
	mov	x0, x23
	mov	w1, #45                         // =0x2d
	mov	x2, x22
	bl	memset
.LBB16_60:
	str	x22, [sp, #8]
	cmp	w24, #100
	strb	wzr, [x23, x22]
	ldr	x8, [sp]
	add	x8, x8, w27, uxtw
	b.lo	.LBB16_65
// %bb.61:
	mov	w10, #34079                     // =0x851f
	sub	w9, w26, #2
	mov	w12, #100                       // =0x64
	movk	w10, #20971, lsl #16
	adrp	x13, .L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits
	add	x13, x13, :lo12:.L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits
.LBB16_62:                              // =>This Inner Loop Header: Depth=1
	umull	x11, w24, w10
	add	w16, w9, #1
	lsr	w17, w24, #4
	cmp	w17, #624
	lsr	x11, x11, #37
	msub	w14, w11, w12, w24
	mov	w24, w11
	ubfiz	x14, x14, #1, #32
	and	x15, x14, #0xfffffffe
	add	x15, x13, x15
	ldrb	w15, [x15, #1]
	strb	w15, [x8, w16, uxtw]
	ldrb	w14, [x13, x14]
	strb	w14, [x8, w9, uxtw]
	sub	w9, w9, #2
	b.hi	.LBB16_62
// %bb.63:
	cmp	w11, #10
	b.lo	.LBB16_66
.LBB16_64:
                                        // kill: def $w11 killed $w11 killed $x11 def $x11
	ubfiz	x9, x11, #1, #32
	adrp	x11, .L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits
	add	x11, x11, :lo12:.L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits
	and	x10, x9, #0xfffffffe
	add	x10, x11, x10
	ldrb	w10, [x10, #1]
	strb	w10, [x8, #1]
	ldrb	w9, [x11, x9]
	b	.LBB16_67
.LBB16_65:
	mov	w11, w24
	cmp	w11, #10
	b.hs	.LBB16_64
.LBB16_66:
	orr	w9, w11, #0x30
.LBB16_67:
	strb	w9, [x8]
.Ltmp262:
	adrp	x3, .L.str
	add	x3, x3, :lo12:.L.str
	mov	x0, sp
	mov	x1, xzr
	mov	x2, xzr
	mov	w4, #5                          // =0x5
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEmmPKcm
.Ltmp263:
// %bb.68:
	add	x8, sp, #32
	mov	x26, x0
	add	x22, x8, #16
	str	x22, [sp, #32]
	ldr	x23, [x26], #16
	cmp	x23, x26
	b.eq	.LBB16_70
// %bb.69:
	ldr	x8, [x0, #16]
	str	x23, [sp, #32]
	str	x8, [sp, #48]
	ldr	x24, [x0, #8]
	b	.LBB16_71
.LBB16_70:
	ldr	x24, [x0, #8]
	mov	x27, x0
	mov	x0, x22
	mov	x1, x23
	add	x2, x24, #1
	bl	memcpy
	mov	x0, x27
	mov	x23, x22
.LBB16_71:
	str	x24, [sp, #40]
	stp	x26, xzr, [x0]
	strb	wzr, [x0, #16]
	ldr	x8, [x20, #8]
	cmp	x8, x24
	b.ne	.LBB16_74
// %bb.72:
	cbz	x24, .LBB16_81
// %bb.73:
	ldr	x0, [x20]
	mov	x1, x23
	mov	x2, x24
	bl	bcmp
	cbz	w0, .LBB16_81
.LBB16_74:
	mov	w19, #1                         // =0x1
	cmp	x23, x22
	b.eq	.LBB16_76
.LBB16_75:
	mov	x0, x23
	bl	_ZdlPv
.LBB16_76:
	ldr	x0, [sp]
	cmp	x0, x25
	b.eq	.LBB16_78
// %bb.77:
	bl	_ZdlPv
.LBB16_78:
	cbz	w19, .LBB16_80
.LBB16_79:
	adrp	x0, .Lstr
	add	x0, x0, :lo12:.Lstr
	bl	puts
.LBB16_80:
	.cfi_def_cfa wsp, 160
	ldp	x20, x19, [sp, #144]            // 16-byte Folded Reload
	ldr	x27, [sp, #80]                  // 8-byte Folded Reload
	ldp	x22, x21, [sp, #128]            // 16-byte Folded Reload
	ldp	x24, x23, [sp, #112]            // 16-byte Folded Reload
	ldp	x26, x25, [sp, #96]             // 16-byte Folded Reload
	ldp	x29, x30, [sp, #64]             // 16-byte Folded Reload
	add	sp, sp, #160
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
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB16_81:
	.cfi_restore_state
	ldr	w8, [x21]
	ldr	w9, [x19, #8]
	cmp	w8, w9
	cset	w19, ne
	cmp	x23, x22
	b.ne	.LBB16_75
	b	.LBB16_76
.LBB16_82:
	mov	w9, #1                          // =0x1
	add	x10, x23, :tprel_hi12:_Z4textB5cxx11
	adrp	x20, __dso_handle
	add	x20, x20, :lo12:__dso_handle
	strb	w9, [x8]
	add	x1, x10, :tprel_lo12_nc:_Z4textB5cxx11
	mov	w8, #29811                      // =0x7473
	mov	x9, x1
	mov	w11, #116                       // =0x74
	movk	w8, #29281, lsl #16
	adrp	x0, _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev
	add	x0, x0, :lo12:_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev
	str	w8, [x9, #16]!
	mov	w8, #5                          // =0x5
	mov	x2, x20
	strh	w11, [x1, #20]
	stp	x9, x8, [x1]
	bl	__cxa_thread_atexit
	add	x8, x23, :tprel_hi12:loud
	adrp	x0, _ZN4LoudD2Ev
	add	x0, x0, :lo12:_ZN4LoudD2Ev
	add	x1, x8, :tprel_lo12_nc:loud
	mov	x2, x20
	bl	__cxa_thread_atexit
	b	.LBB16_27
.LBB16_83:
	mov	w8, #1                          // =0x1
	add	x10, x23, :tprel_hi12:_Z4textB5cxx11
	adrp	x22, __dso_handle
	add	x22, x22, :lo12:__dso_handle
	strb	w8, [x9]
	add	x1, x10, :tprel_lo12_nc:_Z4textB5cxx11
	mov	w8, #29811                      // =0x7473
	mov	x9, x1
	mov	w11, #116                       // =0x74
	movk	w8, #29281, lsl #16
	adrp	x0, _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev
	add	x0, x0, :lo12:_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev
	str	w8, [x9, #16]!
	mov	w8, #5                          // =0x5
	mov	x2, x22
	strh	w11, [x1, #20]
	stp	x9, x8, [x1]
	bl	__cxa_thread_atexit
	add	x8, x23, :tprel_hi12:loud
	adrp	x0, _ZN4LoudD2Ev
	add	x0, x0, :lo12:_ZN4LoudD2Ev
	add	x1, x8, :tprel_lo12_nc:loud
	mov	x2, x22
	bl	__cxa_thread_atexit
	ldr	w8, [x19, #8]
	b	.LBB16_41
.LBB16_84:
	bl	_ZSt20__throw_system_errori
.LBB16_85:
.Ltmp265:
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	bl	_ZSt20__throw_length_errorPKc
.Ltmp266:
// %bb.86:
.LBB16_87:
.Ltmp261:
	bl	__clang_call_terminate
.LBB16_88:
.Ltmp264:
	ldr	x8, [sp]
	cmp	x8, x25
	b	.LBB16_91
.LBB16_89:
.Ltmp256:
	bl	__clang_call_terminate
.LBB16_90:
.Ltmp267:
	ldr	x8, [sp, #32]
	cmp	x8, x22
.LBB16_91:
	mov	x19, x0
	b.eq	.LBB16_93
// %bb.92:
	mov	x0, x8
	bl	_ZdlPv
.LBB16_93:
	mov	x0, x19
	bl	_Unwind_Resume
.Lfunc_end16:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEE6_M_runEv, .Lfunc_end16-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEE6_M_runEv
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table16:
.Lexception5:
	.byte	255                             // @LPStart Encoding = omit
	.byte	156                             // @TType Encoding = indirect pcrel sdata8
	.uleb128 .Lttbase3-.Lttbaseref3
.Lttbaseref3:
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end5-.Lcst_begin5
.Lcst_begin5:
	.uleb128 .Ltmp254-.Lfunc_begin5         // >> Call Site 1 <<
	.uleb128 .Ltmp255-.Ltmp254              //   Call between .Ltmp254 and .Ltmp255
	.uleb128 .Ltmp256-.Lfunc_begin5         //     jumps to .Ltmp256
	.byte	1                               //   On action: 1
	.uleb128 .Ltmp255-.Lfunc_begin5         // >> Call Site 2 <<
	.uleb128 .Ltmp257-.Ltmp255              //   Call between .Ltmp255 and .Ltmp257
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp257-.Lfunc_begin5         // >> Call Site 3 <<
	.uleb128 .Ltmp258-.Ltmp257              //   Call between .Ltmp257 and .Ltmp258
	.uleb128 .Ltmp267-.Lfunc_begin5         //     jumps to .Ltmp267
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp258-.Lfunc_begin5         // >> Call Site 4 <<
	.uleb128 .Ltmp259-.Ltmp258              //   Call between .Ltmp258 and .Ltmp259
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp259-.Lfunc_begin5         // >> Call Site 5 <<
	.uleb128 .Ltmp260-.Ltmp259              //   Call between .Ltmp259 and .Ltmp260
	.uleb128 .Ltmp261-.Lfunc_begin5         //     jumps to .Ltmp261
	.byte	1                               //   On action: 1
	.uleb128 .Ltmp260-.Lfunc_begin5         // >> Call Site 6 <<
	.uleb128 .Ltmp262-.Ltmp260              //   Call between .Ltmp260 and .Ltmp262
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp262-.Lfunc_begin5         // >> Call Site 7 <<
	.uleb128 .Ltmp263-.Ltmp262              //   Call between .Ltmp262 and .Ltmp263
	.uleb128 .Ltmp264-.Lfunc_begin5         //     jumps to .Ltmp264
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp263-.Lfunc_begin5         // >> Call Site 8 <<
	.uleb128 .Ltmp265-.Ltmp263              //   Call between .Ltmp263 and .Ltmp265
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp265-.Lfunc_begin5         // >> Call Site 9 <<
	.uleb128 .Ltmp266-.Ltmp265              //   Call between .Ltmp265 and .Ltmp266
	.uleb128 .Ltmp267-.Lfunc_begin5         //     jumps to .Ltmp267
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp266-.Lfunc_begin5         // >> Call Site 10 <<
	.uleb128 .Lfunc_end16-.Ltmp266          //   Call between .Ltmp266 and .Lfunc_end16
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end5:
	.byte	1                               // >> Action Record 1 <<
                                        //   Catch TypeInfo 1
	.byte	0                               //   No further actions
	.p2align	2, 0x0
                                        // >> Catch TypeInfos <<
	.xword	0                               // TypeInfo 1
.Lttbase3:
	.p2align	2, 0x0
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
	tbnz	x26, #63, .LBB17_22
// %bb.1:
	mov	x21, x4
	mov	x22, x2
	mov	x19, x0
	mov	x23, x1
	cmp	x26, x8
	b.ls	.LBB17_3
// %bb.2:
	lsl	x8, x8, #1
	mov	x9, #9223372036854775807        // =0x7fffffffffffffff
	cmp	x8, x9
	csel	x9, x8, x9, lo
	cmp	x26, x8
	csel	x26, x9, x26, lo
.LBB17_3:
	adds	x0, x26, #1
	b.mi	.LBB17_21
// %bb.4:
	bl	_Znwm
	mov	x25, x0
	cbz	x23, .LBB17_8
// %bb.5:
	cmp	x23, #1
	b.ne	.LBB17_7
// %bb.6:
	ldrb	w8, [x20]
	strb	w8, [x25]
	b	.LBB17_8
.LBB17_7:
	mov	x0, x25
	mov	x1, x20
	mov	x2, x23
	bl	memcpy
.LBB17_8:
	ldr	x1, [sp, #8]                    // 8-byte Folded Reload
	add	x24, x22, x23
	cbz	x1, .LBB17_12
// %bb.9:
	cbz	x21, .LBB17_12
// %bb.10:
	cmp	x21, #1
	b.ne	.LBB17_16
// %bb.11:
	ldrb	w8, [x1]
	strb	w8, [x25, x23]
.LBB17_12:
	cmp	x28, x24
	b.eq	.LBB17_17
.LBB17_13:
	sub	x2, x28, x24
	cbz	x2, .LBB17_17
// %bb.14:
	cmp	x2, #1
	add	x8, x25, x23
	add	x9, x20, x23
	b.ne	.LBB17_20
// %bb.15:
	ldrb	w9, [x9, x22]
	strb	w9, [x8, x21]
	cmp	x20, x27
	b.ne	.LBB17_18
	b	.LBB17_19
.LBB17_16:
	add	x0, x25, x23
	mov	x2, x21
	bl	memcpy
	cmp	x28, x24
	b.ne	.LBB17_13
.LBB17_17:
	cmp	x20, x27
	b.eq	.LBB17_19
.LBB17_18:
	mov	x0, x20
	bl	_ZdlPv
.LBB17_19:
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
.LBB17_20:
	.cfi_restore_state
	add	x0, x8, x21
	add	x1, x9, x22
	bl	memcpy
	cmp	x20, x27
	b.ne	.LBB17_18
	b	.LBB17_19
.LBB17_21:
	bl	_ZSt17__throw_bad_allocv
.LBB17_22:
	adrp	x0, .L.str.8
	add	x0, x0, :lo12:.L.str.8
	bl	_ZSt20__throw_length_errorPKc
.Lfunc_end17:
	.size	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEmmPKcm, .Lfunc_end17-_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEmmPKcm
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEmmPKcm,"axG",@progbits,_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEmmPKcm,comdat
	.weak	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEmmPKcm // -- Begin function _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEmmPKcm
	.p2align	2
	.type	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEmmPKcm,@function
_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEmmPKcm: // @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEmmPKcm
	.cfi_startproc
// %bb.0:
	stp	x29, x30, [sp, #-64]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 64
	str	x23, [sp, #16]                  // 8-byte Folded Spill
	stp	x22, x21, [sp, #32]             // 16-byte Folded Spill
	stp	x20, x19, [sp, #48]             // 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 64
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -24
	.cfi_offset w22, -32
	.cfi_offset w23, -48
	.cfi_offset w30, -56
	.cfi_offset w29, -64
	.cfi_remember_state
	ldr	x8, [x0, #8]
	mov	x9, #9223372036854775807        // =0x7fffffffffffffff
	sub	x10, x2, x8
	add	x9, x10, x9
	cmp	x9, x4
	b.lo	.LBB18_17
// %bb.1:
	ldr	x9, [x0]
	mov	x10, x0
	sub	x12, x4, x2
	ldr	x11, [x10, #16]!
	add	x21, x12, x8
	cmp	x9, x10
	mov	w10, #15                        // =0xf
	mov	x19, x0
	csel	x10, x10, x11, eq
	cmp	x21, x10
	b.ls	.LBB18_3
// %bb.2:
	mov	x0, x19
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEmmPKcm
	b	.LBB18_14
.LBB18_3:
	add	x10, x2, x1
	cmp	x9, x3
	add	x20, x9, x1
	sub	x5, x8, x10
	b.hi	.LBB18_5
// %bb.4:
	add	x9, x9, x8
	cmp	x9, x3
	b.hs	.LBB18_16
.LBB18_5:
	cmp	x4, x2
	b.eq	.LBB18_10
// %bb.6:
	cmp	x8, x10
	b.eq	.LBB18_10
// %bb.7:
	cbz	x5, .LBB18_10
// %bb.8:
	cmp	x5, #1
	b.ne	.LBB18_15
// %bb.9:
	ldrb	w8, [x20, x2]
	strb	w8, [x20, x4]
.LBB18_10:
	cbz	x4, .LBB18_14
.LBB18_11:
	cmp	x4, #1
	b.ne	.LBB18_13
// %bb.12:
	ldrb	w8, [x3]
	strb	w8, [x20]
	b	.LBB18_14
.LBB18_13:
	mov	x0, x20
	mov	x1, x3
	mov	x2, x4
	bl	memcpy
.LBB18_14:
	ldr	x8, [x19]
	str	x21, [x19, #8]
	mov	x0, x19
	strb	wzr, [x8, x21]
	.cfi_def_cfa wsp, 64
	ldp	x20, x19, [sp, #48]             // 16-byte Folded Reload
	ldr	x23, [sp, #16]                  // 8-byte Folded Reload
	ldp	x22, x21, [sp, #32]             // 16-byte Folded Reload
	ldp	x29, x30, [sp], #64             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w22
	.cfi_restore w23
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB18_15:
	.cfi_restore_state
	add	x0, x20, x4
	add	x1, x20, x2
	mov	x2, x5
	mov	x22, x4
	mov	x23, x3
	bl	memmove
	mov	x3, x23
	mov	x4, x22
	cbnz	x4, .LBB18_11
	b	.LBB18_14
.LBB18_16:
	mov	x0, x19
	mov	x1, x20
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE15_M_replace_coldEPcmPKcmm
	b	.LBB18_14
.LBB18_17:
	adrp	x0, .L.str.13
	add	x0, x0, :lo12:.L.str.13
	bl	_ZSt20__throw_length_errorPKc
.Lfunc_end18:
	.size	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEmmPKcm, .Lfunc_end18-_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEmmPKcm
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt11_Deque_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_initialize_mapEm,"axG",@progbits,_ZNSt11_Deque_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_initialize_mapEm,comdat
	.weak	_ZNSt11_Deque_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_initialize_mapEm // -- Begin function _ZNSt11_Deque_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_initialize_mapEm
	.p2align	2
	.type	_ZNSt11_Deque_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_initialize_mapEm,@function
_ZNSt11_Deque_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_initialize_mapEm: // @_ZNSt11_Deque_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_initialize_mapEm
.Lfunc_begin6:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception6
// %bb.0:
	stp	x29, x30, [sp, #-64]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 64
	str	x23, [sp, #16]                  // 8-byte Folded Spill
	stp	x22, x21, [sp, #32]             // 16-byte Folded Spill
	stp	x20, x19, [sp, #48]             // 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 64
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -24
	.cfi_offset w22, -32
	.cfi_offset w23, -48
	.cfi_offset w30, -56
	.cfi_offset w29, -64
	.cfi_remember_state
	lsr	x22, x1, #4
	mov	w8, #5                          // =0x5
	cmp	x22, #5
	csel	x8, x22, x8, hi
	cmn	x1, #48
	add	x21, x8, #3
	str	x21, [x0, #8]
	b.hs	.LBB19_3
// %bb.1:
	mov	x19, x0
	lsl	x0, x21, #3
	mov	x20, x1
	add	x23, x22, #1
	bl	_Znwm
	sub	x8, x21, x23
	str	x0, [x19]
	lsr	x8, x8, #1
	add	x21, x0, x8, lsl #3
	add	x2, x21, x23, lsl #3
.Ltmp268:
	mov	x0, x19
	mov	x1, x21
	bl	_ZNSt11_Deque_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE15_M_create_nodesEPPS5_S9_
.Ltmp269:
// %bb.2:
	ldr	x8, [x21]
	lsl	x9, x22, #3
	stp	x8, x8, [x19, #16]
	add	x8, x8, #512
	ldr	x10, [x21, x9]
	stp	x8, x21, [x19, #32]
	and	x8, x20, #0xf
	add	x9, x21, x9
	add	x8, x10, x8, lsl #5
	add	x11, x10, #512
	stp	x11, x9, [x19, #64]
	stp	x8, x10, [x19, #48]
	.cfi_def_cfa wsp, 64
	ldp	x20, x19, [sp, #48]             // 16-byte Folded Reload
	ldr	x23, [sp, #16]                  // 8-byte Folded Reload
	ldp	x22, x21, [sp, #32]             // 16-byte Folded Reload
	ldp	x29, x30, [sp], #64             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w22
	.cfi_restore w23
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB19_3:
	.cfi_restore_state
	bl	_ZSt17__throw_bad_allocv
.LBB19_4:
.Ltmp270:
	bl	__cxa_begin_catch
	ldr	x0, [x19]
	bl	_ZdlPv
	stp	xzr, xzr, [x19]
.Ltmp271:
	bl	__cxa_rethrow
.Ltmp272:
// %bb.5:
.LBB19_6:
.Ltmp273:
	mov	x19, x0
.Ltmp274:
	bl	__cxa_end_catch
.Ltmp275:
// %bb.7:
	mov	x0, x19
	bl	_Unwind_Resume
.LBB19_8:
.Ltmp276:
	bl	__clang_call_terminate
.Lfunc_end19:
	.size	_ZNSt11_Deque_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_initialize_mapEm, .Lfunc_end19-_ZNSt11_Deque_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_initialize_mapEm
	.cfi_endproc
	.section	.gcc_except_table._ZNSt11_Deque_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_initialize_mapEm,"aG",@progbits,_ZNSt11_Deque_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_initialize_mapEm,comdat
	.p2align	2, 0x0
GCC_except_table19:
.Lexception6:
	.byte	255                             // @LPStart Encoding = omit
	.byte	156                             // @TType Encoding = indirect pcrel sdata8
	.uleb128 .Lttbase4-.Lttbaseref4
.Lttbaseref4:
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end6-.Lcst_begin6
.Lcst_begin6:
	.uleb128 .Lfunc_begin6-.Lfunc_begin6    // >> Call Site 1 <<
	.uleb128 .Ltmp268-.Lfunc_begin6         //   Call between .Lfunc_begin6 and .Ltmp268
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp268-.Lfunc_begin6         // >> Call Site 2 <<
	.uleb128 .Ltmp269-.Ltmp268              //   Call between .Ltmp268 and .Ltmp269
	.uleb128 .Ltmp270-.Lfunc_begin6         //     jumps to .Ltmp270
	.byte	1                               //   On action: 1
	.uleb128 .Ltmp269-.Lfunc_begin6         // >> Call Site 3 <<
	.uleb128 .Ltmp271-.Ltmp269              //   Call between .Ltmp269 and .Ltmp271
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp271-.Lfunc_begin6         // >> Call Site 4 <<
	.uleb128 .Ltmp272-.Ltmp271              //   Call between .Ltmp271 and .Ltmp272
	.uleb128 .Ltmp273-.Lfunc_begin6         //     jumps to .Ltmp273
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp274-.Lfunc_begin6         // >> Call Site 5 <<
	.uleb128 .Ltmp275-.Ltmp274              //   Call between .Ltmp274 and .Ltmp275
	.uleb128 .Ltmp276-.Lfunc_begin6         //     jumps to .Ltmp276
	.byte	1                               //   On action: 1
	.uleb128 .Ltmp275-.Lfunc_begin6         // >> Call Site 6 <<
	.uleb128 .Lfunc_end19-.Ltmp275          //   Call between .Ltmp275 and .Lfunc_end19
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end6:
	.byte	1                               // >> Action Record 1 <<
                                        //   Catch TypeInfo 1
	.byte	0                               //   No further actions
	.p2align	2, 0x0
                                        // >> Catch TypeInfos <<
	.xword	0                               // TypeInfo 1
.Lttbase4:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZNSt11_Deque_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE15_M_create_nodesEPPS5_S9_,"axG",@progbits,_ZNSt11_Deque_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE15_M_create_nodesEPPS5_S9_,comdat
	.weak	_ZNSt11_Deque_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE15_M_create_nodesEPPS5_S9_ // -- Begin function _ZNSt11_Deque_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE15_M_create_nodesEPPS5_S9_
	.p2align	2
	.type	_ZNSt11_Deque_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE15_M_create_nodesEPPS5_S9_,@function
_ZNSt11_Deque_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE15_M_create_nodesEPPS5_S9_: // @_ZNSt11_Deque_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE15_M_create_nodesEPPS5_S9_
.Lfunc_begin7:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception7
// %bb.0:
	stp	x29, x30, [sp, #-48]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 48
	str	x21, [sp, #16]                  // 8-byte Folded Spill
	stp	x20, x19, [sp, #32]             // 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 48
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -32
	.cfi_offset w30, -40
	.cfi_offset w29, -48
	.cfi_remember_state
	cmp	x1, x2
	b.hs	.LBB20_4
// %bb.1:
	mov	x20, x2
	mov	x19, x1
	mov	x21, x1
.LBB20_2:                               // =>This Inner Loop Header: Depth=1
.Ltmp277:
	mov	w0, #512                        // =0x200
	bl	_Znwm
.Ltmp278:
// %bb.3:                               //   in Loop: Header=BB20_2 Depth=1
	str	x0, [x21], #8
	cmp	x21, x20
	b.lo	.LBB20_2
.LBB20_4:
	.cfi_def_cfa wsp, 48
	ldp	x20, x19, [sp, #32]             // 16-byte Folded Reload
	ldr	x21, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #48             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB20_5:
	.cfi_restore_state
.Ltmp279:
	bl	__cxa_begin_catch
	cmp	x21, x19
	b.ls	.LBB20_7
.LBB20_6:                               // =>This Inner Loop Header: Depth=1
	ldr	x0, [x19], #8
	bl	_ZdlPv
	cmp	x19, x21
	b.lo	.LBB20_6
.LBB20_7:
.Ltmp280:
	bl	__cxa_rethrow
.Ltmp281:
// %bb.8:
.LBB20_9:
.Ltmp282:
	mov	x19, x0
.Ltmp283:
	bl	__cxa_end_catch
.Ltmp284:
// %bb.10:
	mov	x0, x19
	bl	_Unwind_Resume
.LBB20_11:
.Ltmp285:
	bl	__clang_call_terminate
.Lfunc_end20:
	.size	_ZNSt11_Deque_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE15_M_create_nodesEPPS5_S9_, .Lfunc_end20-_ZNSt11_Deque_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE15_M_create_nodesEPPS5_S9_
	.cfi_endproc
	.section	.gcc_except_table._ZNSt11_Deque_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE15_M_create_nodesEPPS5_S9_,"aG",@progbits,_ZNSt11_Deque_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE15_M_create_nodesEPPS5_S9_,comdat
	.p2align	2, 0x0
GCC_except_table20:
.Lexception7:
	.byte	255                             // @LPStart Encoding = omit
	.byte	156                             // @TType Encoding = indirect pcrel sdata8
	.uleb128 .Lttbase5-.Lttbaseref5
.Lttbaseref5:
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end7-.Lcst_begin7
.Lcst_begin7:
	.uleb128 .Ltmp277-.Lfunc_begin7         // >> Call Site 1 <<
	.uleb128 .Ltmp278-.Ltmp277              //   Call between .Ltmp277 and .Ltmp278
	.uleb128 .Ltmp279-.Lfunc_begin7         //     jumps to .Ltmp279
	.byte	1                               //   On action: 1
	.uleb128 .Ltmp278-.Lfunc_begin7         // >> Call Site 2 <<
	.uleb128 .Ltmp280-.Ltmp278              //   Call between .Ltmp278 and .Ltmp280
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp280-.Lfunc_begin7         // >> Call Site 3 <<
	.uleb128 .Ltmp281-.Ltmp280              //   Call between .Ltmp280 and .Ltmp281
	.uleb128 .Ltmp282-.Lfunc_begin7         //     jumps to .Ltmp282
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp283-.Lfunc_begin7         // >> Call Site 4 <<
	.uleb128 .Ltmp284-.Ltmp283              //   Call between .Ltmp283 and .Ltmp284
	.uleb128 .Ltmp285-.Lfunc_begin7         //     jumps to .Ltmp285
	.byte	1                               //   On action: 1
	.uleb128 .Ltmp284-.Lfunc_begin7         // >> Call Site 5 <<
	.uleb128 .Lfunc_end20-.Ltmp284          //   Call between .Ltmp284 and .Lfunc_end20
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end7:
	.byte	1                               // >> Action Record 1 <<
                                        //   Catch TypeInfo 1
	.byte	0                               //   No further actions
	.p2align	2, 0x0
                                        // >> Catch TypeInfos <<
	.xword	0                               // TypeInfo 1
.Lttbase5:
	.p2align	2, 0x0
                                        // -- End function
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3, 0x0                          // -- Begin function _ZSt12construct_atISt7jthreadJZ4mainE3$_2EEDTgsnwcvPvLi0E_T_pispclsr3stdE7declvalIT0_EEEEPS3_DpOS4_
.LCPI21_0:
	.word	1                               // 0x1
	.word	4                               // 0x4
	.text
	.p2align	2
	.type	_ZSt12construct_atISt7jthreadJZ4mainE3$_2EEDTgsnwcvPvLi0E_T_pispclsr3stdE7declvalIT0_EEEEPS3_DpOS4_,@function
_ZSt12construct_atISt7jthreadJZ4mainE3$_2EEDTgsnwcvPvLi0E_T_pispclsr3stdE7declvalIT0_EEEEPS3_DpOS4_: // @"_ZSt12construct_atISt7jthreadJZ4mainE3$_2EEDTgsnwcvPvLi0E_T_pispclsr3stdE7declvalIT0_EEEEPS3_DpOS4_"
.Lfunc_begin8:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception8
// %bb.0:
	stp	x29, x30, [sp, #-48]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 48
	str	x21, [sp, #16]                  // 8-byte Folded Spill
	stp	x20, x19, [sp, #32]             // 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 48
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -32
	.cfi_offset w30, -40
	.cfi_offset w29, -48
	.cfi_remember_state
	mov	x19, x0
	mov	w0, #24                         // =0x18
	mov	x20, x1
	bl	_Znwm
	adrp	x8, .LCPI21_0
	mov	x21, x19
	stp	xzr, xzr, [x0, #8]
	ldr	d0, [x8, :lo12:.LCPI21_0]
	str	x0, [x19]
	str	xzr, [x21, #8]!
	str	d0, [x0]
.Ltmp286:
	mov	w0, #56                         // =0x38
	bl	_Znwm
.Ltmp287:
// %bb.1:
	ldp	q0, q1, [x20]
	adrp	x8, _ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_2EEEEEE+16
	add	x8, x8, :lo12:_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_2EEEEEE+16
	ldr	q2, [x20, #32]
	str	x0, [x29, #24]
	str	x8, [x0]
	stur	q0, [x0, #8]
	stur	q1, [x0, #24]
	stur	q2, [x0, #40]
.Ltmp289:
	adrp	x2, _ZNSt6thread24_M_thread_deps_never_runEv
	add	x2, x2, :lo12:_ZNSt6thread24_M_thread_deps_never_runEv
	add	x1, x29, #24
	mov	x0, x21
	bl	_ZNSt6thread15_M_start_threadESt10unique_ptrINS_6_StateESt14default_deleteIS1_EEPFvvE
.Ltmp290:
// %bb.2:
	ldr	x0, [x29, #24]
	cbz	x0, .LBB21_4
// %bb.3:
	ldr	x8, [x0]
	ldr	x8, [x8, #8]
	blr	x8
.LBB21_4:
	mov	x0, x19
	.cfi_def_cfa wsp, 48
	ldp	x20, x19, [sp, #32]             // 16-byte Folded Reload
	ldr	x21, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #48             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB21_5:
	.cfi_restore_state
.Ltmp291:
	ldr	x8, [x29, #24]
	mov	x20, x0
	cbz	x8, .LBB21_8
// %bb.6:
	ldr	x9, [x8]
	mov	x0, x8
	ldr	x9, [x9, #8]
	blr	x9
	b	.LBB21_8
.LBB21_7:
.Ltmp288:
	mov	x20, x0
.LBB21_8:
	mov	x0, x19
	bl	_ZNSt11stop_sourceD2Ev
	mov	x0, x20
	bl	_Unwind_Resume
.Lfunc_end21:
	.size	_ZSt12construct_atISt7jthreadJZ4mainE3$_2EEDTgsnwcvPvLi0E_T_pispclsr3stdE7declvalIT0_EEEEPS3_DpOS4_, .Lfunc_end21-_ZSt12construct_atISt7jthreadJZ4mainE3$_2EEDTgsnwcvPvLi0E_T_pispclsr3stdE7declvalIT0_EEEEPS3_DpOS4_
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table21:
.Lexception8:
	.byte	255                             // @LPStart Encoding = omit
	.byte	255                             // @TType Encoding = omit
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end8-.Lcst_begin8
.Lcst_begin8:
	.uleb128 .Lfunc_begin8-.Lfunc_begin8    // >> Call Site 1 <<
	.uleb128 .Ltmp286-.Lfunc_begin8         //   Call between .Lfunc_begin8 and .Ltmp286
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp286-.Lfunc_begin8         // >> Call Site 2 <<
	.uleb128 .Ltmp287-.Ltmp286              //   Call between .Ltmp286 and .Ltmp287
	.uleb128 .Ltmp288-.Lfunc_begin8         //     jumps to .Ltmp288
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp289-.Lfunc_begin8         // >> Call Site 3 <<
	.uleb128 .Ltmp290-.Ltmp289              //   Call between .Ltmp289 and .Ltmp290
	.uleb128 .Ltmp291-.Lfunc_begin8         //     jumps to .Ltmp291
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp290-.Lfunc_begin8         // >> Call Site 4 <<
	.uleb128 .Lfunc_end21-.Ltmp290          //   Call between .Ltmp290 and .Lfunc_end21
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end8:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZNSt11stop_sourceD2Ev,"axG",@progbits,_ZNSt11stop_sourceD2Ev,comdat
	.weak	_ZNSt11stop_sourceD2Ev          // -- Begin function _ZNSt11stop_sourceD2Ev
	.p2align	2
	.type	_ZNSt11stop_sourceD2Ev,@function
_ZNSt11stop_sourceD2Ev:                 // @_ZNSt11stop_sourceD2Ev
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
	.cfi_remember_state
	ldr	x8, [x0]
	cbz	x8, .LBB22_4
// %bb.1:
	mov	x19, x0
	add	x1, x8, #4
	mov	w0, #-4                         // =0xfffffffc
	bl	__aarch64_ldadd4_rel
	ldr	x19, [x19]
	cbz	x19, .LBB22_4
// %bb.2:
	mov	w0, #-1                         // =0xffffffff
	mov	x1, x19
	bl	__aarch64_ldadd4_acq_rel
	cmp	w0, #1
	b.ne	.LBB22_4
// %bb.3:
	mov	x0, x19
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	b	_ZdlPv
.LBB22_4:
	.cfi_restore_state
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end22:
	.size	_ZNSt11stop_sourceD2Ev, .Lfunc_end22-_ZNSt11stop_sourceD2Ev
	.cfi_endproc
                                        // -- End function
	.text
	.p2align	2                               // -- Begin function _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_2EEEEED0Ev
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_2EEEEED0Ev,@function
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_2EEEEED0Ev: // @"_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_2EEEEED0Ev"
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
.Lfunc_end23:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_2EEEEED0Ev, .Lfunc_end23-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_2EEEEED0Ev
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_2EEEEE6_M_runEv
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_2EEEEE6_M_runEv,@function
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_2EEEEE6_M_runEv: // @"_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_2EEEEE6_M_runEv"
.Lfunc_begin9:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception9
// %bb.0:
	sub	sp, sp, #160
	.cfi_def_cfa_offset 160
	stp	x29, x30, [sp, #64]             // 16-byte Folded Spill
	stp	x28, x27, [sp, #80]             // 16-byte Folded Spill
	stp	x26, x25, [sp, #96]             // 16-byte Folded Spill
	stp	x24, x23, [sp, #112]            // 16-byte Folded Spill
	stp	x22, x21, [sp, #128]            // 16-byte Folded Spill
	stp	x20, x19, [sp, #144]            // 16-byte Folded Spill
	add	x29, sp, #64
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
	ldr	x20, [x0, #16]
	str	x0, [sp, #32]                   // 8-byte Folded Spill
	mov	w0, #-1                         // =0xffffffff
	mov	x1, x20
	bl	__aarch64_ldadd4_rel
	cmp	w0, #1
	adrp	x25, _ZZNSt8__detail18__waiter_pool_base6_S_forEPKvE3__w
	add	x25, x25, :lo12:_ZZNSt8__detail18__waiter_pool_base6_S_forEPKvE3__w
	b.ne	.LBB24_5
// %bb.1:
	ubfx	x8, x20, #2, #4
	add	x19, x25, x8, lsl #7
	add	x8, x19, #64
	cmp	x8, x20
	b.ne	.LBB24_3
// %bb.2:
	mov	w0, #1                          // =0x1
	mov	x1, x20
	bl	__aarch64_ldadd4_acq_rel
.LBB24_3:
	ldar	w8, [x19]
	cbz	w8, .LBB24_5
// %bb.4:
	mov	w0, #98                         // =0x62
	mov	x1, x20
	mov	w2, #1                          // =0x1
	mov	w3, #2147483647                 // =0x7fffffff
	bl	syscall
.LBB24_5:
	ldr	x8, [sp, #32]                   // 8-byte Folded Reload
	ldr	x0, [x8, #24]
	mov	x1, x0
	bl	_ZSt26__atomic_wait_address_bareIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_EvPKiT_
	bl	pthread_self
	mov	w27, wzr
	str	x0, [sp, #24]                   // 8-byte Folded Spill
	b	.LBB24_7
.LBB24_6:                               //   in Loop: Header=BB24_7 Depth=1
	mov	w0, #-1                         // =0xffffffff
	mov	x1, x22
	bl	__aarch64_ldadd4_rel
	add	w27, w27, #1
	cmp	w27, #3
	b.eq	.LBB24_47
.LBB24_7:                               // =>This Loop Header: Depth=1
                                        //     Child Loop BB24_12 Depth 2
                                        //       Child Loop BB24_15 Depth 3
                                        //     Child Loop BB24_26 Depth 2
	ldr	x19, [sp, #32]                  // 8-byte Folded Reload
	ldp	x1, x8, [x19, #32]
	ldr	w9, [x19, #8]
	ldr	w8, [x8]
	mul	w0, w8, w9
	bl	__aarch64_ldadd4_acq_rel
	ldr	x24, [x19, #48]
	ldr	x8, [sp, #24]                   // 8-byte Folded Reload
	stur	x8, [x29, #-8]
.Ltmp292:
	mov	w2, #26887                      // =0x6907
	sub	x0, x29, #8
	mov	w1, #8                          // =0x8
	movk	w2, #50959, lsl #16
	bl	_ZSt11_Hash_bytesPKvmm
.Ltmp293:
// %bb.8:                               //   in Loop: Header=BB24_7 Depth=1
	ldrb	w21, [x24, #32]
	ldr	x26, [x24]
	add	x8, x24, #32
	lsr	x10, x8, #2
	stur	x8, [x29, #-16]                 // 8-byte Folded Spill
	cmp	x26, #2
	add	w22, w21, #2
	b.hs	.LBB24_11
.LBB24_9:                               //   in Loop: Header=BB24_7 Depth=1
	ldr	x8, [x24, #24]
	and	x19, x10, #0xe
	mov	w0, #1                          // =0x1
	add	x20, x25, x19, lsl #7
	ldr	w9, [x8]
	add	x1, x20, #64
	add	w9, w9, #1
	str	w9, [x8]
	ldr	x8, [x24, #16]
	add	x8, x8, x26
	str	x8, [x24]
	str	xzr, [x24, #16]
	ldur	x26, [x29, #-16]                // 8-byte Folded Reload
	stlrb	w22, [x26]
	bl	__aarch64_ldadd4_acq_rel
	ldar	w8, [x20]
	cbz	w8, .LBB24_24
// %bb.10:                              //   in Loop: Header=BB24_7 Depth=1
	add	x1, x20, #64
	mov	w0, #98                         // =0x62
	mov	w2, #1                          // =0x1
	mov	w3, #2147483647                 // =0x7fffffff
	bl	syscall
	b	.LBB24_24
.LBB24_11:                              //   in Loop: Header=BB24_7 Depth=1
	add	x8, x26, #1
	mov	x20, xzr
	add	w23, w21, #1
	asr	x8, x8, #1
	str	x10, [sp, #8]                   // 8-byte Folded Spill
	str	w27, [sp, #20]                  // 4-byte Folded Spill
	udiv	x9, x0, x8
	msub	x8, x9, x8, x0
.LBB24_12:                              //   Parent Loop BB24_7 Depth=1
                                        // =>  This Loop Header: Depth=2
                                        //       Child Loop BB24_15 Depth 3
	add	x9, x26, #1
	mov	x25, x26
	lsr	x26, x9, #1
	stur	x9, [x29, #-24]                 // 8-byte Folded Spill
	sub	x19, x26, #1
	b	.LBB24_15
.LBB24_13:                              //   in Loop: Header=BB24_15 Depth=3
	add	x2, x27, x20
	mov	w0, w21
	mov	w1, w22
	bl	__aarch64_cas1_acq_rel
	cmp	w0, w21
	b.eq	.LBB24_21
.LBB24_14:                              //   in Loop: Header=BB24_15 Depth=3
	add	x8, x28, #1
.LBB24_15:                              //   Parent Loop BB24_7 Depth=1
                                        //     Parent Loop BB24_12 Depth=2
                                        // =>    This Inner Loop Header: Depth=3
	cmp	x8, x26
	ldr	x9, [x24, #8]
	csel	x28, xzr, x8, eq
	add	x27, x9, x28, lsl #6
	tbz	w25, #0, .LBB24_17
// %bb.16:                              //   in Loop: Header=BB24_15 Depth=3
	cmp	x28, x19
	b.eq	.LBB24_13
.LBB24_17:                              //   in Loop: Header=BB24_15 Depth=3
	add	x2, x27, x20
	mov	w0, w21
	mov	w1, w23
	bl	__aarch64_cas1_acq_rel
	cmp	w0, w21
	b.eq	.LBB24_23
// %bb.18:                              //   in Loop: Header=BB24_15 Depth=3
	cmp	w0, w23, uxtb
	b.ne	.LBB24_14
// %bb.19:                              //   in Loop: Header=BB24_15 Depth=3
	add	x2, x27, x20
	mov	w0, w23
	mov	w1, w22
	bl	__aarch64_cas1_acq_rel
	cmp	w0, w23, uxtb
	b.ne	.LBB24_14
// %bb.20:                              //   in Loop: Header=BB24_12 Depth=2
	mov	x19, x28
.LBB24_21:                              //   in Loop: Header=BB24_12 Depth=2
	ldur	x9, [x29, #-24]                 // 8-byte Folded Reload
	lsr	x8, x19, #1
	add	x20, x20, #1
	cmp	x9, #3
	b.hi	.LBB24_12
// %bb.22:                              //   in Loop: Header=BB24_7 Depth=1
	ldr	x26, [x24]
	ldr	w27, [sp, #20]                  // 4-byte Folded Reload
	adrp	x25, _ZZNSt8__detail18__waiter_pool_base6_S_forEPKvE3__w
	add	x25, x25, :lo12:_ZZNSt8__detail18__waiter_pool_base6_S_forEPKvE3__w
	ldr	x10, [sp, #8]                   // 8-byte Folded Reload
	b	.LBB24_9
.LBB24_23:                              //   in Loop: Header=BB24_7 Depth=1
	ldr	x8, [sp, #8]                    // 8-byte Folded Reload
	ldr	w27, [sp, #20]                  // 4-byte Folded Reload
	adrp	x25, _ZZNSt8__detail18__waiter_pool_base6_S_forEPKvE3__w
	add	x25, x25, :lo12:_ZZNSt8__detail18__waiter_pool_base6_S_forEPKvE3__w
	ldur	x26, [x29, #-16]                // 8-byte Folded Reload
	and	x19, x8, #0xe
.LBB24_24:                              //   in Loop: Header=BB24_7 Depth=1
	add	x22, x25, x19, lsl #7
	mov	w0, #1                          // =0x1
	mov	x1, x22
	add	x23, x22, #64
	bl	__aarch64_ldadd4_acq_rel
	b	.LBB24_26
.LBB24_25:                              //   in Loop: Header=BB24_26 Depth=2
	ldarb	w8, [x26]
	cmp	w8, w21
	b.ne	.LBB24_6
.LBB24_26:                              //   Parent Loop BB24_7 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	ldar	w24, [x23]
	ldarb	w8, [x26]
	cmp	w8, w21
	b.ne	.LBB24_6
// %bb.27:                              //   in Loop: Header=BB24_26 Depth=2
	bl	sched_yield
	ldarb	w8, [x26]
	cmp	w8, w21
	b.ne	.LBB24_6
// %bb.28:                              //   in Loop: Header=BB24_26 Depth=2
	bl	sched_yield
	ldarb	w8, [x26]
	cmp	w8, w21
	b.ne	.LBB24_6
// %bb.29:                              //   in Loop: Header=BB24_26 Depth=2
	bl	sched_yield
	ldarb	w8, [x26]
	cmp	w8, w21
	b.ne	.LBB24_6
// %bb.30:                              //   in Loop: Header=BB24_26 Depth=2
	bl	sched_yield
	ldarb	w8, [x26]
	cmp	w8, w21
	b.ne	.LBB24_6
// %bb.31:                              //   in Loop: Header=BB24_26 Depth=2
	bl	sched_yield
	ldarb	w8, [x26]
	cmp	w8, w21
	b.ne	.LBB24_6
// %bb.32:                              //   in Loop: Header=BB24_26 Depth=2
	bl	sched_yield
	ldarb	w8, [x26]
	cmp	w8, w21
	b.ne	.LBB24_6
// %bb.33:                              //   in Loop: Header=BB24_26 Depth=2
	bl	sched_yield
	ldarb	w8, [x26]
	cmp	w8, w21
	b.ne	.LBB24_6
// %bb.34:                              //   in Loop: Header=BB24_26 Depth=2
	bl	sched_yield
	ldarb	w8, [x26]
	cmp	w8, w21
	b.ne	.LBB24_6
// %bb.35:                              //   in Loop: Header=BB24_26 Depth=2
	bl	sched_yield
	ldarb	w8, [x26]
	cmp	w8, w21
	b.ne	.LBB24_6
// %bb.36:                              //   in Loop: Header=BB24_26 Depth=2
	bl	sched_yield
	ldarb	w8, [x26]
	cmp	w8, w21
	b.ne	.LBB24_6
// %bb.37:                              //   in Loop: Header=BB24_26 Depth=2
	bl	sched_yield
	ldarb	w8, [x26]
	cmp	w8, w21
	b.ne	.LBB24_6
// %bb.38:                              //   in Loop: Header=BB24_26 Depth=2
	bl	sched_yield
	ldarb	w8, [x26]
	cmp	w8, w21
	b.ne	.LBB24_6
// %bb.39:                              //   in Loop: Header=BB24_26 Depth=2
	bl	sched_yield
	ldarb	w8, [x26]
	cmp	w8, w21
	b.ne	.LBB24_6
// %bb.40:                              //   in Loop: Header=BB24_26 Depth=2
	bl	sched_yield
	ldarb	w8, [x26]
	cmp	w8, w21
	b.ne	.LBB24_6
// %bb.41:                              //   in Loop: Header=BB24_26 Depth=2
	bl	sched_yield
	ldarb	w8, [x26]
	cmp	w8, w21
	b.ne	.LBB24_6
// %bb.42:                              //   in Loop: Header=BB24_26 Depth=2
	bl	sched_yield
	mov	w0, #98                         // =0x62
	mov	x1, x23
	mov	w2, wzr
	mov	w3, w24
	mov	x4, xzr
	bl	syscall
	cbz	x0, .LBB24_25
// %bb.43:                              //   in Loop: Header=BB24_26 Depth=2
	bl	__errno_location
	ldr	w0, [x0]
	cmp	w0, #4
	b.eq	.LBB24_25
// %bb.44:                              //   in Loop: Header=BB24_26 Depth=2
	cmp	w0, #11
	b.eq	.LBB24_25
// %bb.45:
.Ltmp295:
	bl	_ZSt20__throw_system_errori
.Ltmp296:
// %bb.46:
.LBB24_47:
	.cfi_def_cfa wsp, 160
	ldp	x20, x19, [sp, #144]            // 16-byte Folded Reload
	ldp	x22, x21, [sp, #128]            // 16-byte Folded Reload
	ldp	x24, x23, [sp, #112]            // 16-byte Folded Reload
	ldp	x26, x25, [sp, #96]             // 16-byte Folded Reload
	ldp	x28, x27, [sp, #80]             // 16-byte Folded Reload
	ldp	x29, x30, [sp, #64]             // 16-byte Folded Reload
	add	sp, sp, #160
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
.LBB24_48:
	.cfi_restore_state
.Ltmp297:
	bl	__clang_call_terminate
.LBB24_49:
.Ltmp294:
	bl	__clang_call_terminate
.Lfunc_end24:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_2EEEEE6_M_runEv, .Lfunc_end24-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_2EEEEE6_M_runEv
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table24:
.Lexception9:
	.byte	255                             // @LPStart Encoding = omit
	.byte	156                             // @TType Encoding = indirect pcrel sdata8
	.uleb128 .Lttbase6-.Lttbaseref6
.Lttbaseref6:
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end9-.Lcst_begin9
.Lcst_begin9:
	.uleb128 .Lfunc_begin9-.Lfunc_begin9    // >> Call Site 1 <<
	.uleb128 .Ltmp292-.Lfunc_begin9         //   Call between .Lfunc_begin9 and .Ltmp292
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp292-.Lfunc_begin9         // >> Call Site 2 <<
	.uleb128 .Ltmp293-.Ltmp292              //   Call between .Ltmp292 and .Ltmp293
	.uleb128 .Ltmp294-.Lfunc_begin9         //     jumps to .Ltmp294
	.byte	1                               //   On action: 1
	.uleb128 .Ltmp293-.Lfunc_begin9         // >> Call Site 3 <<
	.uleb128 .Ltmp295-.Ltmp293              //   Call between .Ltmp293 and .Ltmp295
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp295-.Lfunc_begin9         // >> Call Site 4 <<
	.uleb128 .Ltmp296-.Ltmp295              //   Call between .Ltmp295 and .Ltmp296
	.uleb128 .Ltmp297-.Lfunc_begin9         //     jumps to .Ltmp297
	.byte	1                               //   On action: 1
.Lcst_end9:
	.byte	1                               // >> Action Record 1 <<
                                        //   Catch TypeInfo 1
	.byte	0                               //   No further actions
	.p2align	2, 0x0
                                        // >> Catch TypeInfos <<
	.xword	0                               // TypeInfo 1
.Lttbase6:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZSt26__atomic_wait_address_bareIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_EvPKiT_,"axG",@progbits,_ZSt26__atomic_wait_address_bareIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_EvPKiT_,comdat
	.weak	_ZSt26__atomic_wait_address_bareIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_EvPKiT_ // -- Begin function _ZSt26__atomic_wait_address_bareIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_EvPKiT_
	.p2align	2
	.type	_ZSt26__atomic_wait_address_bareIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_EvPKiT_,@function
_ZSt26__atomic_wait_address_bareIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_EvPKiT_: // @_ZSt26__atomic_wait_address_bareIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_EvPKiT_
.Lfunc_begin10:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception10
// %bb.0:
	stp	x29, x30, [sp, #-48]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 48
	str	x21, [sp, #16]                  // 8-byte Folded Spill
	stp	x20, x19, [sp, #32]             // 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 48
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -32
	.cfi_offset w30, -40
	.cfi_offset w29, -48
	.cfi_remember_state
	mov	x19, x1
	mov	x20, x0
	add	x2, x29, #28
	b	.LBB25_2
.LBB25_1:                               //   in Loop: Header=BB25_2 Depth=1
	add	x2, x29, #28
	mov	x0, x20
	mov	x1, x19
.LBB25_2:                               // =>This Inner Loop Header: Depth=1
	bl	_ZNSt8__detail13__waiter_baseINS_13__waiter_poolEE10_S_do_spinIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_NS_21__default_spin_policyEEEbPKiT_RiT0_
	tbnz	w0, #0, .LBB25_8
// %bb.3:                               //   in Loop: Header=BB25_2 Depth=1
	ldr	w3, [x29, #28]
	mov	w0, #98                         // =0x62
	mov	x1, x20
	mov	w2, wzr
	mov	x4, xzr
	bl	syscall
	cbz	x0, .LBB25_6
// %bb.4:                               //   in Loop: Header=BB25_2 Depth=1
	bl	__errno_location
	ldr	w0, [x0]
	cmp	w0, #4
	b.eq	.LBB25_6
// %bb.5:                               //   in Loop: Header=BB25_2 Depth=1
	cmp	w0, #11
	b.ne	.LBB25_9
.LBB25_6:                               //   in Loop: Header=BB25_2 Depth=1
	ldar	w21, [x19]
	cbz	w21, .LBB25_1
// %bb.7:                               //   in Loop: Header=BB25_2 Depth=1
	sub	w1, w21, #1
	mov	w0, w21
	mov	x2, x19
	bl	__aarch64_cas4_acq
	cmp	w0, w21
	b.ne	.LBB25_1
.LBB25_8:
	.cfi_def_cfa wsp, 48
	ldp	x20, x19, [sp, #32]             // 16-byte Folded Reload
	ldr	x21, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #48             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB25_9:
	.cfi_restore_state
.Ltmp298:
	bl	_ZSt20__throw_system_errori
.Ltmp299:
// %bb.10:
.LBB25_11:
.Ltmp300:
	bl	__clang_call_terminate
.Lfunc_end25:
	.size	_ZSt26__atomic_wait_address_bareIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_EvPKiT_, .Lfunc_end25-_ZSt26__atomic_wait_address_bareIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_EvPKiT_
	.cfi_endproc
	.section	.gcc_except_table._ZSt26__atomic_wait_address_bareIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_EvPKiT_,"aG",@progbits,_ZSt26__atomic_wait_address_bareIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_EvPKiT_,comdat
	.p2align	2, 0x0
GCC_except_table25:
.Lexception10:
	.byte	255                             // @LPStart Encoding = omit
	.byte	156                             // @TType Encoding = indirect pcrel sdata8
	.uleb128 .Lttbase7-.Lttbaseref7
.Lttbaseref7:
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end10-.Lcst_begin10
.Lcst_begin10:
	.uleb128 .Lfunc_begin10-.Lfunc_begin10  // >> Call Site 1 <<
	.uleb128 .Ltmp298-.Lfunc_begin10        //   Call between .Lfunc_begin10 and .Ltmp298
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp298-.Lfunc_begin10        // >> Call Site 2 <<
	.uleb128 .Ltmp299-.Ltmp298              //   Call between .Ltmp298 and .Ltmp299
	.uleb128 .Ltmp300-.Lfunc_begin10        //     jumps to .Ltmp300
	.byte	1                               //   On action: 1
.Lcst_end10:
	.byte	1                               // >> Action Record 1 <<
                                        //   Catch TypeInfo 1
	.byte	0                               //   No further actions
	.p2align	2, 0x0
                                        // >> Catch TypeInfos <<
	.xword	0                               // TypeInfo 1
.Lttbase7:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZNSt8__detail13__waiter_baseINS_13__waiter_poolEE10_S_do_spinIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_NS_21__default_spin_policyEEEbPKiT_RiT0_,"axG",@progbits,_ZNSt8__detail13__waiter_baseINS_13__waiter_poolEE10_S_do_spinIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_NS_21__default_spin_policyEEEbPKiT_RiT0_,comdat
	.weak	_ZNSt8__detail13__waiter_baseINS_13__waiter_poolEE10_S_do_spinIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_NS_21__default_spin_policyEEEbPKiT_RiT0_ // -- Begin function _ZNSt8__detail13__waiter_baseINS_13__waiter_poolEE10_S_do_spinIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_NS_21__default_spin_policyEEEbPKiT_RiT0_
	.p2align	2
	.type	_ZNSt8__detail13__waiter_baseINS_13__waiter_poolEE10_S_do_spinIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_NS_21__default_spin_policyEEEbPKiT_RiT0_,@function
_ZNSt8__detail13__waiter_baseINS_13__waiter_poolEE10_S_do_spinIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_NS_21__default_spin_policyEEEbPKiT_RiT0_: // @_ZNSt8__detail13__waiter_baseINS_13__waiter_poolEE10_S_do_spinIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_NS_21__default_spin_policyEEEbPKiT_RiT0_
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
	ldar	w8, [x0]
	mov	x19, x1
	str	w8, [x2]
	ldar	w20, [x1]
	cbz	w20, .LBB26_2
// %bb.1:
	sub	w1, w20, #1
	mov	w0, w20
	mov	x2, x19
	bl	__aarch64_cas4_acq
	cmp	w0, w20
	b.eq	.LBB26_32
.LBB26_2:
	bl	sched_yield
	ldar	w20, [x19]
	cbz	w20, .LBB26_4
// %bb.3:
	sub	w1, w20, #1
	mov	w0, w20
	mov	x2, x19
	bl	__aarch64_cas4_acq
	cmp	w0, w20
	b.eq	.LBB26_32
.LBB26_4:
	bl	sched_yield
	ldar	w20, [x19]
	cbz	w20, .LBB26_6
// %bb.5:
	sub	w1, w20, #1
	mov	w0, w20
	mov	x2, x19
	bl	__aarch64_cas4_acq
	cmp	w0, w20
	b.eq	.LBB26_32
.LBB26_6:
	bl	sched_yield
	ldar	w20, [x19]
	cbz	w20, .LBB26_8
// %bb.7:
	sub	w1, w20, #1
	mov	w0, w20
	mov	x2, x19
	bl	__aarch64_cas4_acq
	cmp	w0, w20
	b.eq	.LBB26_32
.LBB26_8:
	bl	sched_yield
	ldar	w20, [x19]
	cbz	w20, .LBB26_10
// %bb.9:
	sub	w1, w20, #1
	mov	w0, w20
	mov	x2, x19
	bl	__aarch64_cas4_acq
	cmp	w0, w20
	b.eq	.LBB26_32
.LBB26_10:
	bl	sched_yield
	ldar	w20, [x19]
	cbz	w20, .LBB26_12
// %bb.11:
	sub	w1, w20, #1
	mov	w0, w20
	mov	x2, x19
	bl	__aarch64_cas4_acq
	cmp	w0, w20
	b.eq	.LBB26_32
.LBB26_12:
	bl	sched_yield
	ldar	w20, [x19]
	cbz	w20, .LBB26_14
// %bb.13:
	sub	w1, w20, #1
	mov	w0, w20
	mov	x2, x19
	bl	__aarch64_cas4_acq
	cmp	w0, w20
	b.eq	.LBB26_32
.LBB26_14:
	bl	sched_yield
	ldar	w20, [x19]
	cbz	w20, .LBB26_16
// %bb.15:
	sub	w1, w20, #1
	mov	w0, w20
	mov	x2, x19
	bl	__aarch64_cas4_acq
	cmp	w0, w20
	b.eq	.LBB26_32
.LBB26_16:
	bl	sched_yield
	ldar	w20, [x19]
	cbz	w20, .LBB26_18
// %bb.17:
	sub	w1, w20, #1
	mov	w0, w20
	mov	x2, x19
	bl	__aarch64_cas4_acq
	cmp	w0, w20
	b.eq	.LBB26_32
.LBB26_18:
	bl	sched_yield
	ldar	w20, [x19]
	cbz	w20, .LBB26_20
// %bb.19:
	sub	w1, w20, #1
	mov	w0, w20
	mov	x2, x19
	bl	__aarch64_cas4_acq
	cmp	w0, w20
	b.eq	.LBB26_32
.LBB26_20:
	bl	sched_yield
	ldar	w20, [x19]
	cbz	w20, .LBB26_22
// %bb.21:
	sub	w1, w20, #1
	mov	w0, w20
	mov	x2, x19
	bl	__aarch64_cas4_acq
	cmp	w0, w20
	b.eq	.LBB26_32
.LBB26_22:
	bl	sched_yield
	ldar	w20, [x19]
	cbz	w20, .LBB26_24
// %bb.23:
	sub	w1, w20, #1
	mov	w0, w20
	mov	x2, x19
	bl	__aarch64_cas4_acq
	cmp	w0, w20
	b.eq	.LBB26_32
.LBB26_24:
	bl	sched_yield
	ldar	w20, [x19]
	cbz	w20, .LBB26_26
// %bb.25:
	sub	w1, w20, #1
	mov	w0, w20
	mov	x2, x19
	bl	__aarch64_cas4_acq
	cmp	w0, w20
	b.eq	.LBB26_32
.LBB26_26:
	bl	sched_yield
	ldar	w20, [x19]
	cbz	w20, .LBB26_28
// %bb.27:
	sub	w1, w20, #1
	mov	w0, w20
	mov	x2, x19
	bl	__aarch64_cas4_acq
	cmp	w0, w20
	b.eq	.LBB26_32
.LBB26_28:
	bl	sched_yield
	ldar	w20, [x19]
	cbz	w20, .LBB26_30
// %bb.29:
	sub	w1, w20, #1
	mov	w0, w20
	mov	x2, x19
	bl	__aarch64_cas4_acq
	cmp	w0, w20
	b.eq	.LBB26_32
.LBB26_30:
	bl	sched_yield
	ldar	w20, [x19]
	cbz	w20, .LBB26_34
// %bb.31:
	sub	w1, w20, #1
	mov	w0, w20
	mov	x2, x19
	bl	__aarch64_cas4_acq
	cmp	w0, w20
	b.ne	.LBB26_34
.LBB26_32:
	mov	w0, #1                          // =0x1
.LBB26_33:
	.cfi_def_cfa wsp, 32
	ldp	x20, x19, [sp, #16]             // 16-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB26_34:
	.cfi_restore_state
	bl	sched_yield
	mov	w0, wzr
	b	.LBB26_33
.Lfunc_end26:
	.size	_ZNSt8__detail13__waiter_baseINS_13__waiter_poolEE10_S_do_spinIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_NS_21__default_spin_policyEEEbPKiT_RiT0_, .Lfunc_end26-_ZNSt8__detail13__waiter_baseINS_13__waiter_poolEE10_S_do_spinIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_NS_21__default_spin_policyEEEbPKiT_RiT0_
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt8__detail8__waiterISt17integral_constantIbLb1EEE10_M_do_waitIZNKSt5latch4waitEvEUlvE_EEvT_,"axG",@progbits,_ZNSt8__detail8__waiterISt17integral_constantIbLb1EEE10_M_do_waitIZNKSt5latch4waitEvEUlvE_EEvT_,comdat
	.weak	_ZNSt8__detail8__waiterISt17integral_constantIbLb1EEE10_M_do_waitIZNKSt5latch4waitEvEUlvE_EEvT_ // -- Begin function _ZNSt8__detail8__waiterISt17integral_constantIbLb1EEE10_M_do_waitIZNKSt5latch4waitEvEUlvE_EEvT_
	.p2align	2
	.type	_ZNSt8__detail8__waiterISt17integral_constantIbLb1EEE10_M_do_waitIZNKSt5latch4waitEvEUlvE_EEvT_,@function
_ZNSt8__detail8__waiterISt17integral_constantIbLb1EEE10_M_do_waitIZNKSt5latch4waitEvEUlvE_EEvT_: // @_ZNSt8__detail8__waiterISt17integral_constantIbLb1EEE10_M_do_waitIZNKSt5latch4waitEvEUlvE_EEvT_
.Lfunc_begin11:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception11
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
	mov	x19, x1
	mov	x20, x0
	b	.LBB27_2
.LBB27_1:                               //   in Loop: Header=BB27_2 Depth=1
	ldar	w8, [x19]
	cbz	w8, .LBB27_8
.LBB27_2:                               // =>This Inner Loop Header: Depth=1
	ldr	x0, [x20, #8]
	sub	x2, x29, #4
	mov	x1, x19
	bl	_ZNSt8__detail13__waiter_baseINS_13__waiter_poolEE10_S_do_spinIZNKSt5latch4waitEvEUlvE_NS_21__default_spin_policyEEEbPKiT_RiT0_
	tbnz	w0, #0, .LBB27_8
// %bb.3:                               //   in Loop: Header=BB27_2 Depth=1
	ldr	x1, [x20, #8]
	ldur	w3, [x29, #-4]
	mov	w0, #98                         // =0x62
	mov	w2, wzr
	mov	x4, xzr
	bl	syscall
	cbz	x0, .LBB27_1
// %bb.4:                               //   in Loop: Header=BB27_2 Depth=1
	bl	__errno_location
	ldr	w0, [x0]
	cmp	w0, #4
	b.eq	.LBB27_1
// %bb.5:                               //   in Loop: Header=BB27_2 Depth=1
	cmp	w0, #11
	b.eq	.LBB27_1
// %bb.6:
.Ltmp301:
	bl	_ZSt20__throw_system_errori
.Ltmp302:
// %bb.7:
.LBB27_8:
	.cfi_def_cfa wsp, 48
	ldp	x20, x19, [sp, #32]             // 16-byte Folded Reload
	ldp	x29, x30, [sp, #16]             // 16-byte Folded Reload
	add	sp, sp, #48
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB27_9:
	.cfi_restore_state
.Ltmp303:
	bl	__clang_call_terminate
.Lfunc_end27:
	.size	_ZNSt8__detail8__waiterISt17integral_constantIbLb1EEE10_M_do_waitIZNKSt5latch4waitEvEUlvE_EEvT_, .Lfunc_end27-_ZNSt8__detail8__waiterISt17integral_constantIbLb1EEE10_M_do_waitIZNKSt5latch4waitEvEUlvE_EEvT_
	.cfi_endproc
	.section	.gcc_except_table._ZNSt8__detail8__waiterISt17integral_constantIbLb1EEE10_M_do_waitIZNKSt5latch4waitEvEUlvE_EEvT_,"aG",@progbits,_ZNSt8__detail8__waiterISt17integral_constantIbLb1EEE10_M_do_waitIZNKSt5latch4waitEvEUlvE_EEvT_,comdat
	.p2align	2, 0x0
GCC_except_table27:
.Lexception11:
	.byte	255                             // @LPStart Encoding = omit
	.byte	156                             // @TType Encoding = indirect pcrel sdata8
	.uleb128 .Lttbase8-.Lttbaseref8
.Lttbaseref8:
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end11-.Lcst_begin11
.Lcst_begin11:
	.uleb128 .Ltmp301-.Lfunc_begin11        // >> Call Site 1 <<
	.uleb128 .Ltmp302-.Ltmp301              //   Call between .Ltmp301 and .Ltmp302
	.uleb128 .Ltmp303-.Lfunc_begin11        //     jumps to .Ltmp303
	.byte	1                               //   On action: 1
.Lcst_end11:
	.byte	1                               // >> Action Record 1 <<
                                        //   Catch TypeInfo 1
	.byte	0                               //   No further actions
	.p2align	2, 0x0
                                        // >> Catch TypeInfos <<
	.xword	0                               // TypeInfo 1
.Lttbase8:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZNSt8__detail13__waiter_baseINS_13__waiter_poolEE10_S_do_spinIZNKSt5latch4waitEvEUlvE_NS_21__default_spin_policyEEEbPKiT_RiT0_,"axG",@progbits,_ZNSt8__detail13__waiter_baseINS_13__waiter_poolEE10_S_do_spinIZNKSt5latch4waitEvEUlvE_NS_21__default_spin_policyEEEbPKiT_RiT0_,comdat
	.weak	_ZNSt8__detail13__waiter_baseINS_13__waiter_poolEE10_S_do_spinIZNKSt5latch4waitEvEUlvE_NS_21__default_spin_policyEEEbPKiT_RiT0_ // -- Begin function _ZNSt8__detail13__waiter_baseINS_13__waiter_poolEE10_S_do_spinIZNKSt5latch4waitEvEUlvE_NS_21__default_spin_policyEEEbPKiT_RiT0_
	.p2align	2
	.type	_ZNSt8__detail13__waiter_baseINS_13__waiter_poolEE10_S_do_spinIZNKSt5latch4waitEvEUlvE_NS_21__default_spin_policyEEEbPKiT_RiT0_,@function
_ZNSt8__detail13__waiter_baseINS_13__waiter_poolEE10_S_do_spinIZNKSt5latch4waitEvEUlvE_NS_21__default_spin_policyEEEbPKiT_RiT0_: // @_ZNSt8__detail13__waiter_baseINS_13__waiter_poolEE10_S_do_spinIZNKSt5latch4waitEvEUlvE_NS_21__default_spin_policyEEEbPKiT_RiT0_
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
	ldar	w8, [x0]
	str	w8, [x2]
	ldar	w8, [x1]
	cbz	w8, .LBB28_17
// %bb.1:
	mov	x19, x1
	bl	sched_yield
	ldar	w8, [x19]
	cbz	w8, .LBB28_17
// %bb.2:
	bl	sched_yield
	ldar	w8, [x19]
	cbz	w8, .LBB28_17
// %bb.3:
	bl	sched_yield
	ldar	w8, [x19]
	cbz	w8, .LBB28_17
// %bb.4:
	bl	sched_yield
	ldar	w8, [x19]
	cbz	w8, .LBB28_17
// %bb.5:
	bl	sched_yield
	ldar	w8, [x19]
	cbz	w8, .LBB28_17
// %bb.6:
	bl	sched_yield
	ldar	w8, [x19]
	cbz	w8, .LBB28_17
// %bb.7:
	bl	sched_yield
	ldar	w8, [x19]
	cbz	w8, .LBB28_17
// %bb.8:
	bl	sched_yield
	ldar	w8, [x19]
	cbz	w8, .LBB28_17
// %bb.9:
	bl	sched_yield
	ldar	w8, [x19]
	cbz	w8, .LBB28_17
// %bb.10:
	bl	sched_yield
	ldar	w8, [x19]
	cbz	w8, .LBB28_17
// %bb.11:
	bl	sched_yield
	ldar	w8, [x19]
	cbz	w8, .LBB28_17
// %bb.12:
	bl	sched_yield
	ldar	w8, [x19]
	cbz	w8, .LBB28_17
// %bb.13:
	bl	sched_yield
	ldar	w8, [x19]
	cbz	w8, .LBB28_17
// %bb.14:
	bl	sched_yield
	ldar	w8, [x19]
	cbz	w8, .LBB28_17
// %bb.15:
	bl	sched_yield
	ldar	w8, [x19]
	cbz	w8, .LBB28_17
// %bb.16:
	bl	sched_yield
	mov	w0, wzr
	b	.LBB28_18
.LBB28_17:
	mov	w0, #1                          // =0x1
.LBB28_18:
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end28:
	.size	_ZNSt8__detail13__waiter_baseINS_13__waiter_poolEE10_S_do_spinIZNKSt5latch4waitEvEUlvE_NS_21__default_spin_policyEEEbPKiT_RiT0_, .Lfunc_end28-_ZNSt8__detail13__waiter_baseINS_13__waiter_poolEE10_S_do_spinIZNKSt5latch4waitEvEUlvE_NS_21__default_spin_policyEEEbPKiT_RiT0_
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt10stop_token13_Stop_state_t15_M_request_stopEv,"axG",@progbits,_ZNSt10stop_token13_Stop_state_t15_M_request_stopEv,comdat
	.weak	_ZNSt10stop_token13_Stop_state_t15_M_request_stopEv // -- Begin function _ZNSt10stop_token13_Stop_state_t15_M_request_stopEv
	.p2align	2
	.type	_ZNSt10stop_token13_Stop_state_t15_M_request_stopEv,@function
_ZNSt10stop_token13_Stop_state_t15_M_request_stopEv: // @_ZNSt10stop_token13_Stop_state_t15_M_request_stopEv
	.cfi_startproc
// %bb.0:
	stp	x29, x30, [sp, #-64]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 64
	str	x23, [sp, #16]                  // 8-byte Folded Spill
	stp	x22, x21, [sp, #32]             // 16-byte Folded Spill
	stp	x20, x19, [sp, #48]             // 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 64
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -24
	.cfi_offset w22, -32
	.cfi_offset w23, -48
	.cfi_offset w30, -56
	.cfi_offset w29, -64
	.cfi_remember_state
	add	x8, x0, #4
	ldar	w20, [x8]
	tbnz	w20, #0, .LBB29_6
// %bb.1:
	mov	x19, x0
	b	.LBB29_3
.LBB29_2:                               //   in Loop: Header=BB29_3 Depth=1
	bl	sched_yield
	add	x8, x19, #4
	ldar	w20, [x8]
	tbnz	w20, #0, .LBB29_6
.LBB29_3:                               // =>This Inner Loop Header: Depth=1
	tbnz	w20, #1, .LBB29_2
// %bb.4:                               //   in Loop: Header=BB29_3 Depth=1
	orr	w1, w20, #0x3
	add	x2, x19, #4
	mov	w0, w20
	bl	__aarch64_cas4_acq_rel
	cmp	w0, w20
	b.eq	.LBB29_8
// %bb.5:                               //   in Loop: Header=BB29_3 Depth=1
	mov	w20, w0
	tbz	w20, #0, .LBB29_3
.LBB29_6:
	mov	w0, wzr
.LBB29_7:
	.cfi_def_cfa wsp, 64
	ldp	x20, x19, [sp, #48]             // 16-byte Folded Reload
	ldr	x23, [sp, #16]                  // 8-byte Folded Reload
	ldp	x22, x21, [sp, #32]             // 16-byte Folded Reload
	ldp	x29, x30, [sp], #64             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w22
	.cfi_restore w23
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB29_8:
	.cfi_restore_state
	bl	pthread_self
	ldr	x20, [x19, #8]
	str	x0, [x19, #16]
	cbz	x20, .LBB29_22
// %bb.9:
	add	x21, x29, #28
	adrp	x22, __libc_single_threaded
	b	.LBB29_11
.LBB29_10:                              //   in Loop: Header=BB29_11 Depth=1
	ldr	x20, [x19, #8]
	cbz	x20, .LBB29_22
.LBB29_11:                              // =>This Loop Header: Depth=1
                                        //     Child Loop BB29_19 Depth 2
                                        //       Child Loop BB29_20 Depth 3
	ldr	x23, [x20, #16]
	str	x23, [x19, #8]
	cbz	x23, .LBB29_13
// %bb.12:                              //   in Loop: Header=BB29_11 Depth=1
	str	xzr, [x23, #8]
.LBB29_13:                              //   in Loop: Header=BB29_11 Depth=1
	add	x1, x19, #4
	mov	w0, #-2                         // =0xfffffffe
	bl	__aarch64_ldadd4_rel
	ldr	x8, [x20]
	mov	x0, x20
	strb	wzr, [x29, #28]
	str	x21, [x20, #24]
	blr	x8
	ldrb	w8, [x29, #28]
	cbnz	w8, .LBB29_16
// %bb.14:                              //   in Loop: Header=BB29_11 Depth=1
	ldrb	w8, [x22, :lo12:__libc_single_threaded]
	str	xzr, [x20, #24]
	cbnz	w8, .LBB29_16
// %bb.15:                              //   in Loop: Header=BB29_11 Depth=1
	add	x1, x20, #32
	mov	w0, #1                          // =0x1
	bl	__aarch64_ldadd4_rel
	cmp	w0, #0
	b.le	.LBB29_17
.LBB29_16:                              //   in Loop: Header=BB29_11 Depth=1
	cbnz	x23, .LBB29_19
	b	.LBB29_23
.LBB29_17:                              //   in Loop: Header=BB29_11 Depth=1
	add	x1, x20, #32
	mov	w0, #98                         // =0x62
	mov	w2, #1                          // =0x1
	mov	w3, #2147483647                 // =0x7fffffff
	bl	syscall
	cbnz	x23, .LBB29_19
	b	.LBB29_23
.LBB29_18:                              //   in Loop: Header=BB29_19 Depth=2
	bl	sched_yield
.LBB29_19:                              //   Parent Loop BB29_11 Depth=1
                                        // =>  This Loop Header: Depth=2
                                        //       Child Loop BB29_20 Depth 3
	ldr	w20, [x19, #4]
	tbnz	w20, #1, .LBB29_18
.LBB29_20:                              //   Parent Loop BB29_11 Depth=1
                                        //     Parent Loop BB29_19 Depth=2
                                        // =>    This Inner Loop Header: Depth=3
	orr	w1, w20, #0x2
	add	x2, x19, #4
	mov	w0, w20
	bl	__aarch64_cas4_acq
	cmp	w0, w20
	b.eq	.LBB29_10
// %bb.21:                              //   in Loop: Header=BB29_20 Depth=3
	mov	w20, w0
	tbz	w20, #1, .LBB29_20
	b	.LBB29_18
.LBB29_22:
	add	x1, x19, #4
	mov	w0, #-2                         // =0xfffffffe
	bl	__aarch64_ldadd4_rel
.LBB29_23:
	mov	w0, #1                          // =0x1
	b	.LBB29_7
.Lfunc_end29:
	.size	_ZNSt10stop_token13_Stop_state_t15_M_request_stopEv, .Lfunc_end29-_ZNSt10stop_token13_Stop_state_t15_M_request_stopEv
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE24_M_release_last_use_coldEv,"axG",@progbits,_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE24_M_release_last_use_coldEv,comdat
	.weak	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE24_M_release_last_use_coldEv // -- Begin function _ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE24_M_release_last_use_coldEv
	.p2align	2
	.type	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE24_M_release_last_use_coldEv,@function
_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE24_M_release_last_use_coldEv: // @_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE24_M_release_last_use_coldEv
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
	.cfi_remember_state
	ldr	x8, [x0]
	mov	x19, x0
	ldr	x8, [x8, #16]
	blr	x8
	adrp	x8, __libc_single_threaded
	ldrb	w8, [x8, :lo12:__libc_single_threaded]
	cbz	w8, .LBB30_3
// %bb.1:
	ldr	w0, [x19, #12]
	sub	w8, w0, #1
	str	w8, [x19, #12]
	cmp	w0, #1
	b.ne	.LBB30_4
.LBB30_2:
	ldr	x8, [x19]
	ldr	x1, [x8, #24]
	mov	x0, x19
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	br	x1
.LBB30_3:
	.cfi_restore_state
	add	x1, x19, #12
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_acq_rel
	cmp	w0, #1
	b.eq	.LBB30_2
.LBB30_4:
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end30:
	.size	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE24_M_release_last_use_coldEv, .Lfunc_end30-_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE24_M_release_last_use_coldEv
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev,"axG",@progbits,_ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev,comdat
	.weak	_ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev // -- Begin function _ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev
	.p2align	2
	.type	_ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev,@function
_ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev: // @_ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev
.Lfunc_begin12:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception12
// %bb.0:
	sub	sp, sp, #112
	.cfi_def_cfa_offset 112
	stp	x29, x30, [sp, #64]             // 16-byte Folded Spill
	str	x21, [sp, #80]                  // 8-byte Folded Spill
	stp	x20, x19, [sp, #96]             // 16-byte Folded Spill
	add	x29, sp, #64
	.cfi_def_cfa w29, 48
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -32
	.cfi_offset w30, -40
	.cfi_offset w29, -48
	.cfi_remember_state
	ldp	q0, q1, [x0, #16]
	mov	x19, x0
	stp	q0, q1, [sp, #32]
	ldp	q0, q2, [x0, #48]
	stp	q0, q2, [sp]
.Ltmp304:
	add	x1, sp, #32
	mov	x2, sp
	bl	_ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE19_M_destroy_data_auxESt15_Deque_iteratorIS5_RS5_PS5_ESB_
.Ltmp305:
// %bb.1:
	ldr	x0, [x19]
	cbz	x0, .LBB31_7
// %bb.2:
	ldr	x20, [x19, #72]
	ldr	x8, [x19, #40]
	add	x9, x20, #8
	cmp	x8, x9
	b.hs	.LBB31_6
// %bb.3:
	sub	x21, x8, #8
.LBB31_4:                               // =>This Inner Loop Header: Depth=1
	ldr	x0, [x21, #8]!
	bl	_ZdlPv
	cmp	x21, x20
	b.lo	.LBB31_4
// %bb.5:
	ldr	x0, [x19]
.LBB31_6:
	bl	_ZdlPv
.LBB31_7:
	.cfi_def_cfa wsp, 112
	ldp	x20, x19, [sp, #96]             // 16-byte Folded Reload
	ldr	x21, [sp, #80]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp, #64]             // 16-byte Folded Reload
	add	sp, sp, #112
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB31_8:
	.cfi_restore_state
.Ltmp306:
	bl	__clang_call_terminate
.Lfunc_end31:
	.size	_ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev, .Lfunc_end31-_ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev
	.cfi_endproc
	.section	.gcc_except_table._ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev,"aG",@progbits,_ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev,comdat
	.p2align	2, 0x0
GCC_except_table31:
.Lexception12:
	.byte	255                             // @LPStart Encoding = omit
	.byte	156                             // @TType Encoding = indirect pcrel sdata8
	.uleb128 .Lttbase9-.Lttbaseref9
.Lttbaseref9:
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end12-.Lcst_begin12
.Lcst_begin12:
	.uleb128 .Ltmp304-.Lfunc_begin12        // >> Call Site 1 <<
	.uleb128 .Ltmp305-.Ltmp304              //   Call between .Ltmp304 and .Ltmp305
	.uleb128 .Ltmp306-.Lfunc_begin12        //     jumps to .Ltmp306
	.byte	1                               //   On action: 1
.Lcst_end12:
	.byte	1                               // >> Action Record 1 <<
                                        //   Catch TypeInfo 1
	.byte	0                               //   No further actions
	.p2align	2, 0x0
                                        // >> Catch TypeInfos <<
	.xword	0                               // TypeInfo 1
.Lttbase9:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE19_M_destroy_data_auxESt15_Deque_iteratorIS5_RS5_PS5_ESB_,"axG",@progbits,_ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE19_M_destroy_data_auxESt15_Deque_iteratorIS5_RS5_PS5_ESB_,comdat
	.weak	_ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE19_M_destroy_data_auxESt15_Deque_iteratorIS5_RS5_PS5_ESB_ // -- Begin function _ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE19_M_destroy_data_auxESt15_Deque_iteratorIS5_RS5_PS5_ESB_
	.p2align	2
	.type	_ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE19_M_destroy_data_auxESt15_Deque_iteratorIS5_RS5_PS5_ESB_,@function
_ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE19_M_destroy_data_auxESt15_Deque_iteratorIS5_RS5_PS5_ESB_: // @_ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE19_M_destroy_data_auxESt15_Deque_iteratorIS5_RS5_PS5_ESB_
	.cfi_startproc
// %bb.0:
	stp	x29, x30, [sp, #-48]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 48
	stp	x22, x21, [sp, #16]             // 16-byte Folded Spill
	stp	x20, x19, [sp, #32]             // 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 48
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -24
	.cfi_offset w22, -32
	.cfi_offset w30, -40
	.cfi_offset w29, -48
	ldr	x9, [x1, #24]
	ldr	x8, [x2, #24]
	mov	x19, x2
	mov	x20, x1
	add	x21, x9, #8
	cmp	x21, x8
	b.lo	.LBB32_2
	b	.LBB32_35
.LBB32_1:                               //   in Loop: Header=BB32_2 Depth=1
	ldr	x8, [x19, #24]
	add	x21, x21, #8
	cmp	x21, x8
	b.hs	.LBB32_34
.LBB32_2:                               // =>This Inner Loop Header: Depth=1
	ldr	x22, [x21]
	mov	x8, x22
	ldr	x0, [x8], #16
	cmp	x0, x8
	b.eq	.LBB32_4
// %bb.3:                               //   in Loop: Header=BB32_2 Depth=1
	bl	_ZdlPv
.LBB32_4:                               //   in Loop: Header=BB32_2 Depth=1
	ldr	x0, [x22, #32]
	add	x8, x22, #48
	cmp	x0, x8
	b.eq	.LBB32_6
// %bb.5:                               //   in Loop: Header=BB32_2 Depth=1
	bl	_ZdlPv
.LBB32_6:                               //   in Loop: Header=BB32_2 Depth=1
	ldr	x0, [x22, #64]
	add	x8, x22, #80
	cmp	x0, x8
	b.eq	.LBB32_8
// %bb.7:                               //   in Loop: Header=BB32_2 Depth=1
	bl	_ZdlPv
.LBB32_8:                               //   in Loop: Header=BB32_2 Depth=1
	ldr	x0, [x22, #96]
	add	x8, x22, #112
	cmp	x0, x8
	b.eq	.LBB32_10
// %bb.9:                               //   in Loop: Header=BB32_2 Depth=1
	bl	_ZdlPv
.LBB32_10:                              //   in Loop: Header=BB32_2 Depth=1
	ldr	x0, [x22, #128]
	add	x8, x22, #144
	cmp	x0, x8
	b.eq	.LBB32_12
// %bb.11:                              //   in Loop: Header=BB32_2 Depth=1
	bl	_ZdlPv
.LBB32_12:                              //   in Loop: Header=BB32_2 Depth=1
	ldr	x0, [x22, #160]
	add	x8, x22, #176
	cmp	x0, x8
	b.eq	.LBB32_14
// %bb.13:                              //   in Loop: Header=BB32_2 Depth=1
	bl	_ZdlPv
.LBB32_14:                              //   in Loop: Header=BB32_2 Depth=1
	ldr	x0, [x22, #192]
	add	x8, x22, #208
	cmp	x0, x8
	b.eq	.LBB32_16
// %bb.15:                              //   in Loop: Header=BB32_2 Depth=1
	bl	_ZdlPv
.LBB32_16:                              //   in Loop: Header=BB32_2 Depth=1
	ldr	x0, [x22, #224]
	add	x8, x22, #240
	cmp	x0, x8
	b.eq	.LBB32_18
// %bb.17:                              //   in Loop: Header=BB32_2 Depth=1
	bl	_ZdlPv
.LBB32_18:                              //   in Loop: Header=BB32_2 Depth=1
	ldr	x0, [x22, #256]
	add	x8, x22, #272
	cmp	x0, x8
	b.eq	.LBB32_20
// %bb.19:                              //   in Loop: Header=BB32_2 Depth=1
	bl	_ZdlPv
.LBB32_20:                              //   in Loop: Header=BB32_2 Depth=1
	ldr	x0, [x22, #288]
	add	x8, x22, #304
	cmp	x0, x8
	b.eq	.LBB32_22
// %bb.21:                              //   in Loop: Header=BB32_2 Depth=1
	bl	_ZdlPv
.LBB32_22:                              //   in Loop: Header=BB32_2 Depth=1
	ldr	x0, [x22, #320]
	add	x8, x22, #336
	cmp	x0, x8
	b.eq	.LBB32_24
// %bb.23:                              //   in Loop: Header=BB32_2 Depth=1
	bl	_ZdlPv
.LBB32_24:                              //   in Loop: Header=BB32_2 Depth=1
	ldr	x0, [x22, #352]
	add	x8, x22, #368
	cmp	x0, x8
	b.eq	.LBB32_26
// %bb.25:                              //   in Loop: Header=BB32_2 Depth=1
	bl	_ZdlPv
.LBB32_26:                              //   in Loop: Header=BB32_2 Depth=1
	ldr	x0, [x22, #384]
	add	x8, x22, #400
	cmp	x0, x8
	b.eq	.LBB32_28
// %bb.27:                              //   in Loop: Header=BB32_2 Depth=1
	bl	_ZdlPv
.LBB32_28:                              //   in Loop: Header=BB32_2 Depth=1
	ldr	x0, [x22, #416]
	add	x8, x22, #432
	cmp	x0, x8
	b.eq	.LBB32_30
// %bb.29:                              //   in Loop: Header=BB32_2 Depth=1
	bl	_ZdlPv
.LBB32_30:                              //   in Loop: Header=BB32_2 Depth=1
	ldr	x0, [x22, #448]
	add	x8, x22, #464
	cmp	x0, x8
	b.eq	.LBB32_32
// %bb.31:                              //   in Loop: Header=BB32_2 Depth=1
	bl	_ZdlPv
.LBB32_32:                              //   in Loop: Header=BB32_2 Depth=1
	ldr	x0, [x22, #480]
	add	x8, x22, #496
	cmp	x0, x8
	b.eq	.LBB32_1
// %bb.33:                              //   in Loop: Header=BB32_2 Depth=1
	bl	_ZdlPv
	b	.LBB32_1
.LBB32_34:
	ldr	x9, [x20, #24]
.LBB32_35:
	ldr	x21, [x20]
	cmp	x9, x8
	b.eq	.LBB32_46
// %bb.36:
	ldr	x20, [x20, #16]
	b	.LBB32_38
.LBB32_37:                              //   in Loop: Header=BB32_38 Depth=1
	add	x21, x21, #16
.LBB32_38:                              // =>This Inner Loop Header: Depth=1
	cmp	x21, x20
	b.eq	.LBB32_41
// %bb.39:                              //   in Loop: Header=BB32_38 Depth=1
	ldr	x0, [x21], #16
	cmp	x0, x21
	b.eq	.LBB32_37
// %bb.40:                              //   in Loop: Header=BB32_38 Depth=1
	bl	_ZdlPv
	b	.LBB32_37
.LBB32_41:
	ldp	x19, x20, [x19]
	b	.LBB32_43
.LBB32_42:                              //   in Loop: Header=BB32_43 Depth=1
	add	x20, x20, #16
.LBB32_43:                              // =>This Inner Loop Header: Depth=1
	cmp	x20, x19
	b.eq	.LBB32_51
// %bb.44:                              //   in Loop: Header=BB32_43 Depth=1
	ldr	x0, [x20], #16
	cmp	x0, x20
	b.eq	.LBB32_42
// %bb.45:                              //   in Loop: Header=BB32_43 Depth=1
	bl	_ZdlPv
	b	.LBB32_42
.LBB32_46:
	ldr	x19, [x19]
	b	.LBB32_48
.LBB32_47:                              //   in Loop: Header=BB32_48 Depth=1
	add	x21, x21, #16
.LBB32_48:                              // =>This Inner Loop Header: Depth=1
	cmp	x21, x19
	b.eq	.LBB32_51
// %bb.49:                              //   in Loop: Header=BB32_48 Depth=1
	ldr	x0, [x21], #16
	cmp	x0, x21
	b.eq	.LBB32_47
// %bb.50:                              //   in Loop: Header=BB32_48 Depth=1
	bl	_ZdlPv
	b	.LBB32_47
.LBB32_51:
	.cfi_def_cfa wsp, 48
	ldp	x20, x19, [sp, #32]             // 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             // 16-byte Folded Reload
	ldp	x29, x30, [sp], #48             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w22
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end32:
	.size	_ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE19_M_destroy_data_auxESt15_Deque_iteratorIS5_RS5_PS5_ESB_, .Lfunc_end32-_ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE19_M_destroy_data_auxESt15_Deque_iteratorIS5_RS5_PS5_ESB_
	.cfi_endproc
                                        // -- End function
	.text
	.p2align	2                               // -- Begin function _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_4EEEEED0Ev
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_4EEEEED0Ev,@function
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_4EEEEED0Ev: // @"_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_4EEEEED0Ev"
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
.Lfunc_end33:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_4EEEEED0Ev, .Lfunc_end33-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_4EEEEED0Ev
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_4EEEEE6_M_runEv
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_4EEEEE6_M_runEv,@function
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_4EEEEE6_M_runEv: // @"_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_4EEEEE6_M_runEv"
.Lfunc_begin13:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception13
// %bb.0:
	sub	sp, sp, #64
	.cfi_def_cfa_offset 64
	stp	x29, x30, [sp, #32]             // 16-byte Folded Spill
	stp	x20, x19, [sp, #48]             // 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 32
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w30, -24
	.cfi_offset w29, -32
	.cfi_remember_state
	mov	x8, sp
	mov	x19, x0
	strb	wzr, [sp, #16]
	add	x20, x8, #16
	stp	x20, xzr, [sp]
.LBB34_1:                               // =>This Inner Loop Header: Depth=1
	ldr	x0, [x19, #8]
.Ltmp307:
	mov	x1, sp
	bl	_ZN7ChannelINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE4takeERS5_
.Ltmp308:
// %bb.2:                               //   in Loop: Header=BB34_1 Depth=1
	tbz	w0, #0, .LBB34_4
// %bb.3:                               //   in Loop: Header=BB34_1 Depth=1
	ldr	x8, [x19, #16]
	ldr	x9, [sp, #8]
	ldr	x10, [x8]
	add	x9, x10, x9
	str	x9, [x8]
	b	.LBB34_1
.LBB34_4:
	ldr	x0, [sp]
	cmp	x0, x20
	b.eq	.LBB34_6
// %bb.5:
	bl	_ZdlPv
.LBB34_6:
	.cfi_def_cfa wsp, 64
	ldp	x20, x19, [sp, #48]             // 16-byte Folded Reload
	ldp	x29, x30, [sp, #32]             // 16-byte Folded Reload
	add	sp, sp, #64
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB34_7:
	.cfi_restore_state
.Ltmp309:
	ldr	x8, [sp]
	mov	x19, x0
	cmp	x8, x20
	b.eq	.LBB34_9
// %bb.8:
	mov	x0, x8
	bl	_ZdlPv
.LBB34_9:
	mov	x0, x19
	bl	_Unwind_Resume
.Lfunc_end34:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_4EEEEE6_M_runEv, .Lfunc_end34-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_4EEEEE6_M_runEv
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table34:
.Lexception13:
	.byte	255                             // @LPStart Encoding = omit
	.byte	255                             // @TType Encoding = omit
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end13-.Lcst_begin13
.Lcst_begin13:
	.uleb128 .Ltmp307-.Lfunc_begin13        // >> Call Site 1 <<
	.uleb128 .Ltmp308-.Ltmp307              //   Call between .Ltmp307 and .Ltmp308
	.uleb128 .Ltmp309-.Lfunc_begin13        //     jumps to .Ltmp309
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp308-.Lfunc_begin13        // >> Call Site 2 <<
	.uleb128 .Lfunc_end34-.Ltmp308          //   Call between .Ltmp308 and .Lfunc_end34
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end13:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZN7ChannelINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE4takeERS5_,"axG",@progbits,_ZN7ChannelINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE4takeERS5_,comdat
	.weak	_ZN7ChannelINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE4takeERS5_ // -- Begin function _ZN7ChannelINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE4takeERS5_
	.p2align	2
	.type	_ZN7ChannelINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE4takeERS5_,@function
_ZN7ChannelINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE4takeERS5_: // @_ZN7ChannelINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE4takeERS5_
.Lfunc_begin14:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception14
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
	mov	x20, x1
	mov	x19, x0
	str	x0, [sp]
	bl	pthread_mutex_lock
	cbnz	w0, .LBB35_33
// %bb.1:
	ldr	x21, [x19, #192]
	ldr	x22, [x19, #160]
	mov	w8, #1                          // =0x1
	strb	w8, [sp, #8]
	cmp	x21, x22
	b.ne	.LBB35_5
.LBB35_2:                               // =>This Inner Loop Header: Depth=1
	ldrb	w8, [x19, #224]
	cbnz	w8, .LBB35_5
// %bb.3:                               //   in Loop: Header=BB35_2 Depth=1
.Ltmp310:
	add	x0, x19, #48
	mov	x1, sp
	bl	_ZNSt18condition_variable4waitERSt11unique_lockISt5mutexE
.Ltmp311:
// %bb.4:                               //   in Loop: Header=BB35_2 Depth=1
	ldr	x21, [x19, #192]
	ldr	x22, [x19, #160]
	cmp	x21, x22
	b.eq	.LBB35_2
.LBB35_5:
	cmp	x21, x22
	b.eq	.LBB35_29
// %bb.6:
	mov	x8, x20
	ldr	x0, [x8], #16
	cmp	x0, x8
	b.eq	.LBB35_10
// %bb.7:
	mov	x8, x22
	ldr	x1, [x8], #16
	cmp	x1, x8
	b.eq	.LBB35_12
// %bb.8:
	ldr	x9, [x22, #8]
	stp	x1, x9, [x20]
	ldr	x9, [x20, #16]
	ldr	x10, [x22, #16]
	str	x10, [x20, #16]
	cbz	x0, .LBB35_16
// %bb.9:
	str	x0, [x22]
	str	x9, [x22, #16]
	b	.LBB35_21
.LBB35_10:
	mov	x1, x22
	ldr	x8, [x1], #16
	cmp	x8, x1
	b.eq	.LBB35_12
// %bb.11:
	ldr	x9, [x22, #8]
	stp	x8, x9, [x20]
	ldr	x8, [x22, #16]
	str	x8, [x0]
	b	.LBB35_17
.LBB35_12:
	cmp	x22, x20
	b.eq	.LBB35_18
// %bb.13:
	ldr	x2, [x22, #8]
	cbz	x2, .LBB35_20
// %bb.14:
	cmp	x2, #1
	b.ne	.LBB35_19
// %bb.15:
	ldrb	w8, [x1]
	strb	w8, [x0]
	b	.LBB35_20
.LBB35_16:
	mov	x1, x8
.LBB35_17:
	str	x1, [x22]
.LBB35_18:
	mov	x0, x1
	b	.LBB35_21
.LBB35_19:
	bl	memcpy
.LBB35_20:
	ldr	x8, [x22, #8]
	ldr	x9, [x20]
	str	x8, [x20, #8]
	strb	wzr, [x9, x8]
	ldr	x0, [x22]
.LBB35_21:
	str	xzr, [x22, #8]
	strb	wzr, [x0]
	ldr	x8, [x19, #160]
	ldr	x9, [x19, #176]
	sub	x10, x9, #32
	mov	x9, x8
	ldr	x0, [x9], #16
	cmp	x8, x10
	b.eq	.LBB35_25
// %bb.22:
	cmp	x0, x9
	b.eq	.LBB35_24
// %bb.23:
	bl	_ZdlPv
	ldr	x8, [x19, #160]
.LBB35_24:
	add	x8, x8, #32
	b	.LBB35_28
.LBB35_25:
	cmp	x0, x9
	b.eq	.LBB35_27
// %bb.26:
	bl	_ZdlPv
.LBB35_27:
	ldr	x0, [x19, #168]
	bl	_ZdlPv
	ldr	x8, [x19, #184]
	add	x9, x8, #8
	str	x9, [x19, #184]
	ldr	x8, [x8, #8]
	add	x9, x8, #512
	stp	x8, x9, [x19, #168]
.LBB35_28:
	add	x0, x19, #96
	str	x8, [x19, #160]
	bl	_ZNSt18condition_variable10notify_oneEv
.LBB35_29:
	ldrb	w8, [sp, #8]
	cbz	w8, .LBB35_32
// %bb.30:
	ldr	x0, [sp]
	cbz	x0, .LBB35_32
// %bb.31:
	bl	pthread_mutex_unlock
.LBB35_32:
	cmp	x21, x22
	cset	w0, ne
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
.LBB35_33:
	.cfi_restore_state
	bl	_ZSt20__throw_system_errori
.LBB35_34:
.Ltmp312:
	ldrb	w8, [sp, #8]
	mov	x19, x0
	cbz	w8, .LBB35_37
// %bb.35:
	ldr	x0, [sp]
	cbz	x0, .LBB35_37
// %bb.36:
	bl	pthread_mutex_unlock
.LBB35_37:
	mov	x0, x19
	bl	_Unwind_Resume
.Lfunc_end35:
	.size	_ZN7ChannelINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE4takeERS5_, .Lfunc_end35-_ZN7ChannelINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE4takeERS5_
	.cfi_endproc
	.section	.gcc_except_table._ZN7ChannelINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE4takeERS5_,"aG",@progbits,_ZN7ChannelINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE4takeERS5_,comdat
	.p2align	2, 0x0
GCC_except_table35:
.Lexception14:
	.byte	255                             // @LPStart Encoding = omit
	.byte	255                             // @TType Encoding = omit
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end14-.Lcst_begin14
.Lcst_begin14:
	.uleb128 .Ltmp310-.Lfunc_begin14        // >> Call Site 1 <<
	.uleb128 .Ltmp311-.Ltmp310              //   Call between .Ltmp310 and .Ltmp311
	.uleb128 .Ltmp312-.Lfunc_begin14        //     jumps to .Ltmp312
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp311-.Lfunc_begin14        // >> Call Site 2 <<
	.uleb128 .Lfunc_end35-.Ltmp311          //   Call between .Ltmp311 and .Lfunc_end35
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end14:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE16_M_push_back_auxIJS5_EEEvDpOT_,"axG",@progbits,_ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE16_M_push_back_auxIJS5_EEEvDpOT_,comdat
	.weak	_ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE16_M_push_back_auxIJS5_EEEvDpOT_ // -- Begin function _ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE16_M_push_back_auxIJS5_EEEvDpOT_
	.p2align	2
	.type	_ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE16_M_push_back_auxIJS5_EEEvDpOT_,@function
_ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE16_M_push_back_auxIJS5_EEEvDpOT_: // @_ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE16_M_push_back_auxIJS5_EEEvDpOT_
	.cfi_startproc
// %bb.0:
	stp	x29, x30, [sp, #-48]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 48
	stp	x22, x21, [sp, #16]             // 16-byte Folded Spill
	stp	x20, x19, [sp, #32]             // 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 48
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -24
	.cfi_offset w22, -32
	.cfi_offset w30, -40
	.cfi_offset w29, -48
	.cfi_remember_state
	ldp	x9, x8, [x0, #32]
	ldr	x21, [x0, #72]
	cmp	x21, #0
	sub	x8, x21, x8
	cset	w10, ne
	lsr	x8, x8, #3
	sub	x8, x8, x10
	ldp	x10, x11, [x0, #48]
	lsl	x8, x8, #4
	sub	x10, x10, x11
	ldr	x11, [x0, #16]
	add	x8, x8, x10, asr #5
	sub	x9, x9, x11
	add	x8, x8, x9, asr #5
	mov	x9, #576460752303423487         // =0x7ffffffffffffff
	cmp	x8, x9
	b.eq	.LBB36_7
// %bb.1:
	ldp	x8, x9, [x0]
	mov	x19, x0
	mov	x20, x1
	sub	x8, x21, x8
	sub	x8, x9, x8, asr #3
	cmp	x8, #1
	b.hi	.LBB36_3
// %bb.2:
	mov	x0, x19
	mov	w1, #1                          // =0x1
	mov	w2, wzr
	bl	_ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_reallocate_mapEmb
	ldr	x21, [x19, #72]
.LBB36_3:
	mov	w0, #512                        // =0x200
	bl	_Znwm
	str	x0, [x21, #8]
	mov	x22, x20
	ldr	x21, [x19, #48]
	add	x0, x21, #16
	str	x0, [x21]
	ldr	x1, [x22], #16
	cmp	x1, x22
	b.eq	.LBB36_5
// %bb.4:
	str	x1, [x21]
	ldr	x8, [x22]
	str	x8, [x21, #16]
	b	.LBB36_6
.LBB36_5:
	ldr	x8, [x20, #8]
	add	x2, x8, #1
	bl	memcpy
.LBB36_6:
	ldr	x8, [x20, #8]
	str	x22, [x20]
	str	x8, [x21, #8]
	strb	wzr, [x20, #16]
	ldr	x8, [x19, #72]
	str	xzr, [x20, #8]
	add	x9, x8, #8
	str	x9, [x19, #72]
	ldr	x8, [x8, #8]
	add	x9, x8, #512
	stp	x8, x9, [x19, #56]
	str	x8, [x19, #48]
	.cfi_def_cfa wsp, 48
	ldp	x20, x19, [sp, #32]             // 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             // 16-byte Folded Reload
	ldp	x29, x30, [sp], #48             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w22
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB36_7:
	.cfi_restore_state
	adrp	x0, .L.str.16
	add	x0, x0, :lo12:.L.str.16
	bl	_ZSt20__throw_length_errorPKc
.Lfunc_end36:
	.size	_ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE16_M_push_back_auxIJS5_EEEvDpOT_, .Lfunc_end36-_ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE16_M_push_back_auxIJS5_EEEvDpOT_
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_reallocate_mapEmb,"axG",@progbits,_ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_reallocate_mapEmb,comdat
	.weak	_ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_reallocate_mapEmb // -- Begin function _ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_reallocate_mapEmb
	.p2align	2
	.type	_ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_reallocate_mapEmb,@function
_ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_reallocate_mapEmb: // @_ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_reallocate_mapEmb
	.cfi_startproc
// %bb.0:
	stp	x29, x30, [sp, #-96]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 96
	str	x27, [sp, #16]                  // 8-byte Folded Spill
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
	.cfi_offset w27, -80
	.cfi_offset w30, -88
	.cfi_offset w29, -96
	.cfi_remember_state
	ldr	x8, [x0, #72]
	ldr	x21, [x0, #40]
	mov	x20, x1
	mov	x19, x0
	mov	w23, w2
	sub	x25, x8, x21
	asr	x8, x25, #3
	add	x24, x8, #1
	ldr	x8, [x0, #8]
	add	x27, x24, x1
	cmp	x8, x27, lsl #1
	b.ls	.LBB37_4
// %bb.1:
	sub	x8, x8, x27
	ldr	x9, [x19]
	tst	w23, #0x1
	lsr	x8, x8, #1
	add	x2, x25, #8
	add	x8, x9, x8, lsl #3
	csel	x9, x20, xzr, ne
	add	x20, x8, x9, lsl #3
	cmp	x20, x21
	b.hs	.LBB37_8
// %bb.2:
	cmp	x2, #9
	b.lt	.LBB37_16
// %bb.3:
	mov	x0, x20
	b	.LBB37_10
.LBB37_4:
	cmp	x8, x20
	csel	x9, x8, x20, hi
	add	x8, x8, x9
	add	x26, x8, #2
	lsr	x8, x26, #60
	cbnz	x8, .LBB37_12
// %bb.5:
	lsl	x0, x26, #3
	bl	_Znwm
	sub	x8, x26, x27
	tst	w23, #0x1
	add	x2, x25, #8
	lsr	x8, x8, #1
	csel	x9, x20, xzr, ne
	mov	x22, x0
	cmp	x2, #9
	add	x8, x0, x8, lsl #3
	add	x20, x8, x9, lsl #3
	b.lt	.LBB37_14
// %bb.6:
	mov	x0, x20
	mov	x1, x21
	bl	memmove
.LBB37_7:
	ldr	x0, [x19]
	bl	_ZdlPv
	stp	x22, x26, [x19]
	b	.LBB37_11
.LBB37_8:
	asr	x8, x2, #3
	cmp	x8, #2
	b.lt	.LBB37_18
// %bb.9:
	add	x9, x20, x24, lsl #3
	sub	x0, x9, x8, lsl #3
.LBB37_10:
	mov	x1, x21
	bl	memmove
.LBB37_11:
	str	x20, [x19, #40]
	add	x9, x20, x24, lsl #3
	ldr	x8, [x20]
	add	x10, x8, #512
	stp	x8, x10, [x19, #24]
	sub	x8, x9, #8
	str	x8, [x19, #72]
	ldur	x8, [x9, #-8]
	add	x9, x8, #512
	stp	x8, x9, [x19, #56]
	.cfi_def_cfa wsp, 96
	ldp	x20, x19, [sp, #80]             // 16-byte Folded Reload
	ldr	x27, [sp, #16]                  // 8-byte Folded Reload
	ldp	x22, x21, [sp, #64]             // 16-byte Folded Reload
	ldp	x24, x23, [sp, #48]             // 16-byte Folded Reload
	ldp	x26, x25, [sp, #32]             // 16-byte Folded Reload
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
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB37_12:
	.cfi_restore_state
	lsr	x8, x26, #61
	cbz	x8, .LBB37_20
// %bb.13:
	bl	_ZSt28__throw_bad_array_new_lengthv
.LBB37_14:
	cmp	x2, #8
	b.ne	.LBB37_7
// %bb.15:
	ldr	x8, [x21]
	str	x8, [x20]
	b	.LBB37_7
.LBB37_16:
	cmp	x2, #8
	b.ne	.LBB37_11
// %bb.17:
	ldr	x8, [x21]
	str	x8, [x20]
	b	.LBB37_11
.LBB37_18:
	cmp	x2, #8
	b.ne	.LBB37_11
// %bb.19:
	ldr	x8, [x21]
	str	x8, [x20, x25]
	b	.LBB37_11
.LBB37_20:
	bl	_ZSt17__throw_bad_allocv
.Lfunc_end37:
	.size	_ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_reallocate_mapEmb, .Lfunc_end37-_ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_reallocate_mapEmb
	.cfi_endproc
                                        // -- End function
	.section	.text._ZSteqRKSt10error_codeRKSt15error_condition,"axG",@progbits,_ZSteqRKSt10error_codeRKSt15error_condition,comdat
	.weak	_ZSteqRKSt10error_codeRKSt15error_condition // -- Begin function _ZSteqRKSt10error_codeRKSt15error_condition
	.p2align	2
	.type	_ZSteqRKSt10error_codeRKSt15error_condition,@function
_ZSteqRKSt10error_codeRKSt15error_condition: // @_ZSteqRKSt10error_codeRKSt15error_condition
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
	mov	x19, x0
	ldr	x0, [x0, #8]
	mov	x20, x1
	ldr	w8, [x19]
	mov	x2, x20
	ldr	x9, [x0]
	mov	w1, w8
	ldr	x9, [x9, #48]
	blr	x9
	tbz	w0, #0, .LBB38_2
// %bb.1:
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
.LBB38_2:
	.cfi_restore_state
	ldr	x0, [x20, #8]
	ldr	w2, [x20]
	ldr	x8, [x0]
	ldr	x3, [x8, #56]
	mov	x1, x19
	.cfi_def_cfa wsp, 32
	ldp	x20, x19, [sp, #16]             // 16-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w30
	.cfi_restore w29
	br	x3
.Lfunc_end38:
	.size	_ZSteqRKSt10error_codeRKSt15error_condition, .Lfunc_end38-_ZSteqRKSt10error_codeRKSt15error_condition
	.cfi_endproc
                                        // -- End function
	.text
	.p2align	2                               // -- Begin function _ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev
	.type	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev,@function
_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev: // @"_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev"
	.cfi_startproc
// %bb.0:
	b	_ZdlPv
.Lfunc_end39:
	.size	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev, .Lfunc_end39-_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv
	.type	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv,@function
_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv: // @"_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv"
	.cfi_startproc
// %bb.0:
	add	x0, x0, #16
	b	_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiED2Ev
.Lfunc_end40:
	.size	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv, .Lfunc_end40-_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv
	.type	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv,@function
_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv: // @"_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv"
	.cfi_startproc
// %bb.0:
	b	_ZdlPv
.Lfunc_end41:
	.size	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv, .Lfunc_end41-_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info
	.type	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info,@function
_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info: // @"_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info"
	.cfi_startproc
// %bb.0:
	adrp	x8, _ZZNSt19_Sp_make_shared_tag5_S_tiEvE5__tag
	add	x8, x8, :lo12:_ZZNSt19_Sp_make_shared_tag5_S_tiEvE5__tag
	add	x0, x0, #16
	cmp	x1, x8
	b.eq	.LBB42_5
// %bb.1:
	ldr	x8, [x1, #8]
	adrp	x9, _ZTSSt19_Sp_make_shared_tag
	add	x9, x9, :lo12:_ZTSSt19_Sp_make_shared_tag
	cmp	x8, x9
	b.eq	.LBB42_5
// %bb.2:
	ldrb	w9, [x8]
	cmp	w9, #42
	b.eq	.LBB42_4
// %bb.3:
	stp	x29, x30, [sp, #-32]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 32
	str	x19, [sp, #16]                  // 8-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 32
	.cfi_offset w19, -16
	.cfi_offset w30, -24
	.cfi_offset w29, -32
	adrp	x1, _ZTSSt19_Sp_make_shared_tag
	add	x1, x1, :lo12:_ZTSSt19_Sp_make_shared_tag
	mov	x19, x0
	mov	x0, x8
	bl	strcmp
	mov	w8, w0
	mov	x0, x19
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	cbz	w8, .LBB42_5
.LBB42_4:
	mov	x0, xzr
.LBB42_5:
	ret
.Lfunc_end42:
	.size	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info, .Lfunc_end42-_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiE6_M_runEv
	.type	_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiE6_M_runEv,@function
_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiE6_M_runEv: // @"_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiE6_M_runEv"
.Lfunc_begin15:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception15
// %bb.0:
	sub	sp, sp, #96
	.cfi_def_cfa_offset 96
	stp	x29, x30, [sp, #48]             // 16-byte Folded Spill
	stp	x22, x21, [sp, #64]             // 16-byte Folded Spill
	stp	x20, x19, [sp, #80]             // 16-byte Folded Spill
	add	x29, sp, #48
	.cfi_def_cfa w29, 48
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -24
	.cfi_offset w22, -32
	.cfi_offset w30, -40
	.cfi_offset w29, -48
	.cfi_remember_state
	add	x22, x0, #48
	add	x9, x0, #56
	mov	x19, x0
	adrp	x8, _ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEEE9_M_invokeERKSt9_Any_data
	add	x8, x8, :lo12:_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEEE9_M_invokeERKSt9_Any_data
	stp	x22, x9, [sp, #16]
	adrp	x9, _ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEEE10_M_managerERSt9_Any_dataRKSI_St18_Manager_operation
	add	x9, x9, :lo12:_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEEE10_M_managerERSt9_Any_dataRKSI_St18_Manager_operation
	stp	x9, x8, [sp, #32]
.Ltmp313:
	add	x1, sp, #16
	mov	w2, wzr
	bl	_ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb
.Ltmp314:
// %bb.1:
	ldr	x8, [sp, #32]
	cbz	x8, .LBB43_3
// %bb.2:
.Ltmp334:
	add	x0, sp, #16
	add	x1, sp, #16
	mov	w2, #3                          // =0x3
	blr	x8
.Ltmp335:
.LBB43_3:
	.cfi_def_cfa wsp, 96
	ldp	x20, x19, [sp, #80]             // 16-byte Folded Reload
	ldp	x22, x21, [sp, #64]             // 16-byte Folded Reload
	ldp	x29, x30, [sp, #48]             // 16-byte Folded Reload
	add	sp, sp, #96
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w22
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB43_4:
	.cfi_restore_state
.Ltmp336:
	bl	__clang_call_terminate
.LBB43_5:
.Ltmp315:
	ldr	x8, [sp, #32]
	mov	x21, x1
	mov	x20, x0
	cbz	x8, .LBB43_7
// %bb.6:
.Ltmp316:
	add	x0, sp, #16
	add	x1, sp, #16
	mov	w2, #3                          // =0x3
	blr	x8
.Ltmp317:
.LBB43_7:
	cmp	w21, #1
	b.ne	.LBB43_23
// %bb.8:
	mov	x0, x20
	bl	__cxa_begin_catch
	ldr	x8, [x22]
	cbz	x8, .LBB43_13
// %bb.9:
	str	xzr, [x19, #48]
	str	x8, [sp, #8]
.Ltmp319:
	add	x1, sp, #8
	mov	x0, x19
	bl	_ZNSt13__future_base13_State_baseV216_M_break_promiseESt10unique_ptrINS_12_Result_baseENS2_8_DeleterEE
.Ltmp320:
// %bb.10:
	ldr	x0, [sp, #8]
	cbz	x0, .LBB43_12
// %bb.11:
	ldr	x8, [x0]
	ldr	x8, [x8]
.Ltmp325:
	blr	x8
.Ltmp326:
.LBB43_12:
	str	xzr, [sp, #8]
.LBB43_13:
.Ltmp328:
	bl	__cxa_rethrow
.Ltmp329:
// %bb.14:
.LBB43_15:
.Ltmp327:
	bl	__clang_call_terminate
.LBB43_16:
.Ltmp321:
	ldr	x8, [sp, #8]
	mov	x20, x0
	cbz	x8, .LBB43_18
// %bb.17:
	ldr	x9, [x8]
	ldr	x9, [x9]
.Ltmp322:
	mov	x0, x8
	blr	x9
.Ltmp323:
.LBB43_18:
	str	xzr, [sp, #8]
	b	.LBB43_22
.LBB43_19:
.Ltmp324:
	bl	__clang_call_terminate
.LBB43_20:
.Ltmp318:
	bl	__clang_call_terminate
.LBB43_21:
.Ltmp330:
	mov	x20, x0
.LBB43_22:
.Ltmp331:
	bl	__cxa_end_catch
.Ltmp332:
.LBB43_23:
	mov	x0, x20
	bl	_Unwind_Resume
.LBB43_24:
.Ltmp333:
	bl	__clang_call_terminate
.Lfunc_end43:
	.size	_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiE6_M_runEv, .Lfunc_end43-_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiE6_M_runEv
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table43:
.Lexception15:
	.byte	255                             // @LPStart Encoding = omit
	.byte	156                             // @TType Encoding = indirect pcrel sdata8
	.uleb128 .Lttbase10-.Lttbaseref10
.Lttbaseref10:
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end15-.Lcst_begin15
.Lcst_begin15:
	.uleb128 .Ltmp313-.Lfunc_begin15        // >> Call Site 1 <<
	.uleb128 .Ltmp314-.Ltmp313              //   Call between .Ltmp313 and .Ltmp314
	.uleb128 .Ltmp315-.Lfunc_begin15        //     jumps to .Ltmp315
	.byte	3                               //   On action: 2
	.uleb128 .Ltmp334-.Lfunc_begin15        // >> Call Site 2 <<
	.uleb128 .Ltmp335-.Ltmp334              //   Call between .Ltmp334 and .Ltmp335
	.uleb128 .Ltmp336-.Lfunc_begin15        //     jumps to .Ltmp336
	.byte	5                               //   On action: 3
	.uleb128 .Ltmp316-.Lfunc_begin15        // >> Call Site 3 <<
	.uleb128 .Ltmp317-.Ltmp316              //   Call between .Ltmp316 and .Ltmp317
	.uleb128 .Ltmp318-.Lfunc_begin15        //     jumps to .Ltmp318
	.byte	5                               //   On action: 3
	.uleb128 .Ltmp317-.Lfunc_begin15        // >> Call Site 4 <<
	.uleb128 .Ltmp319-.Ltmp317              //   Call between .Ltmp317 and .Ltmp319
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp319-.Lfunc_begin15        // >> Call Site 5 <<
	.uleb128 .Ltmp320-.Ltmp319              //   Call between .Ltmp319 and .Ltmp320
	.uleb128 .Ltmp321-.Lfunc_begin15        //     jumps to .Ltmp321
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp325-.Lfunc_begin15        // >> Call Site 6 <<
	.uleb128 .Ltmp326-.Ltmp325              //   Call between .Ltmp325 and .Ltmp326
	.uleb128 .Ltmp327-.Lfunc_begin15        //     jumps to .Ltmp327
	.byte	5                               //   On action: 3
	.uleb128 .Ltmp328-.Lfunc_begin15        // >> Call Site 7 <<
	.uleb128 .Ltmp329-.Ltmp328              //   Call between .Ltmp328 and .Ltmp329
	.uleb128 .Ltmp330-.Lfunc_begin15        //     jumps to .Ltmp330
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp322-.Lfunc_begin15        // >> Call Site 8 <<
	.uleb128 .Ltmp323-.Ltmp322              //   Call between .Ltmp322 and .Ltmp323
	.uleb128 .Ltmp324-.Lfunc_begin15        //     jumps to .Ltmp324
	.byte	5                               //   On action: 3
	.uleb128 .Ltmp331-.Lfunc_begin15        // >> Call Site 9 <<
	.uleb128 .Ltmp332-.Ltmp331              //   Call between .Ltmp331 and .Ltmp332
	.uleb128 .Ltmp333-.Lfunc_begin15        //     jumps to .Ltmp333
	.byte	5                               //   On action: 3
	.uleb128 .Ltmp332-.Lfunc_begin15        // >> Call Site 10 <<
	.uleb128 .Lfunc_end43-.Ltmp332          //   Call between .Ltmp332 and .Lfunc_end43
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end15:
	.byte	0                               // >> Action Record 1 <<
                                        //   Cleanup
	.byte	0                               //   No further actions
	.byte	1                               // >> Action Record 2 <<
                                        //   Catch TypeInfo 1
	.byte	125                             //   Continue to action 1
	.byte	2                               // >> Action Record 3 <<
                                        //   Catch TypeInfo 2
	.byte	0                               //   No further actions
	.p2align	2, 0x0
                                        // >> Catch TypeInfos <<
	.xword	0                               // TypeInfo 2
.Ltmp465:                               // TypeInfo 1
	.xword	.L_ZTIN10__cxxabiv115__forced_unwindE.DW.stub-.Ltmp465
.Lttbase10:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZNSt10unique_ptrINSt13__future_base7_ResultIiEENS0_12_Result_base8_DeleterEED2Ev,"axG",@progbits,_ZNSt10unique_ptrINSt13__future_base7_ResultIiEENS0_12_Result_base8_DeleterEED2Ev,comdat
	.weak	_ZNSt10unique_ptrINSt13__future_base7_ResultIiEENS0_12_Result_base8_DeleterEED2Ev // -- Begin function _ZNSt10unique_ptrINSt13__future_base7_ResultIiEENS0_12_Result_base8_DeleterEED2Ev
	.p2align	2
	.type	_ZNSt10unique_ptrINSt13__future_base7_ResultIiEENS0_12_Result_base8_DeleterEED2Ev,@function
_ZNSt10unique_ptrINSt13__future_base7_ResultIiEENS0_12_Result_base8_DeleterEED2Ev: // @_ZNSt10unique_ptrINSt13__future_base7_ResultIiEENS0_12_Result_base8_DeleterEED2Ev
.Lfunc_begin16:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception16
// %bb.0:
	stp	x29, x30, [sp, #-32]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 32
	str	x19, [sp, #16]                  // 8-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 32
	.cfi_offset w19, -16
	.cfi_offset w30, -24
	.cfi_offset w29, -32
	.cfi_remember_state
	mov	x19, x0
	ldr	x0, [x0]
	cbz	x0, .LBB44_2
// %bb.1:
	ldr	x8, [x0]
	ldr	x8, [x8]
.Ltmp337:
	blr	x8
.Ltmp338:
.LBB44_2:
	str	xzr, [x19]
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB44_3:
	.cfi_restore_state
.Ltmp339:
	bl	__clang_call_terminate
.Lfunc_end44:
	.size	_ZNSt10unique_ptrINSt13__future_base7_ResultIiEENS0_12_Result_base8_DeleterEED2Ev, .Lfunc_end44-_ZNSt10unique_ptrINSt13__future_base7_ResultIiEENS0_12_Result_base8_DeleterEED2Ev
	.cfi_endproc
	.section	.gcc_except_table._ZNSt10unique_ptrINSt13__future_base7_ResultIiEENS0_12_Result_base8_DeleterEED2Ev,"aG",@progbits,_ZNSt10unique_ptrINSt13__future_base7_ResultIiEENS0_12_Result_base8_DeleterEED2Ev,comdat
	.p2align	2, 0x0
GCC_except_table44:
.Lexception16:
	.byte	255                             // @LPStart Encoding = omit
	.byte	156                             // @TType Encoding = indirect pcrel sdata8
	.uleb128 .Lttbase11-.Lttbaseref11
.Lttbaseref11:
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end16-.Lcst_begin16
.Lcst_begin16:
	.uleb128 .Ltmp337-.Lfunc_begin16        // >> Call Site 1 <<
	.uleb128 .Ltmp338-.Ltmp337              //   Call between .Ltmp337 and .Ltmp338
	.uleb128 .Ltmp339-.Lfunc_begin16        //     jumps to .Ltmp339
	.byte	1                               //   On action: 1
.Lcst_end16:
	.byte	1                               // >> Action Record 1 <<
                                        //   Catch TypeInfo 1
	.byte	0                               //   No further actions
	.p2align	2, 0x0
                                        // >> Catch TypeInfos <<
	.xword	0                               // TypeInfo 1
.Lttbase11:
	.p2align	2, 0x0
                                        // -- End function
	.text
	.p2align	2                               // -- Begin function _ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiED2Ev
	.type	_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiED2Ev,@function
_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiED2Ev: // @"_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiED2Ev"
.Lfunc_begin17:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception17
// %bb.0:
	stp	x29, x30, [sp, #-32]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 32
	str	x19, [sp, #16]                  // 8-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 32
	.cfi_offset w19, -16
	.cfi_offset w30, -24
	.cfi_offset w29, -32
	.cfi_remember_state
	mov	x19, x0
	ldr	x8, [x0, #32]!
	cbz	x8, .LBB45_2
// %bb.1:
.Ltmp340:
	bl	_ZNSt6thread4joinEv
.Ltmp341:
.LBB45_2:
	ldr	x0, [x19, #48]
	cbz	x0, .LBB45_4
// %bb.3:
	ldr	x8, [x0]
	ldr	x8, [x8]
.Ltmp343:
	blr	x8
.Ltmp344:
.LBB45_4:
	ldr	x8, [x19, #32]
	adrp	x9, _ZTVNSt13__future_base21_Async_state_commonV2E+16
	add	x9, x9, :lo12:_ZTVNSt13__future_base21_Async_state_commonV2E+16
	str	xzr, [x19, #48]
	str	x9, [x19]
	cbnz	x8, .LBB45_8
// %bb.5:
	ldr	x0, [x19, #8]
	adrp	x8, _ZTVNSt13__future_base13_State_baseV2E+16
	add	x8, x8, :lo12:_ZTVNSt13__future_base13_State_baseV2E+16
	str	x8, [x19]
	cbz	x0, .LBB45_7
// %bb.6:
	ldr	x8, [x0]
	ldr	x8, [x8]
.Ltmp346:
	blr	x8
.Ltmp347:
.LBB45_7:
	str	xzr, [x19, #8]
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB45_8:
	.cfi_restore_state
	bl	_ZSt9terminatev
.LBB45_9:
.Ltmp348:
	bl	__clang_call_terminate
.LBB45_10:
.Ltmp345:
	bl	__clang_call_terminate
.LBB45_11:
.Ltmp342:
	bl	__clang_call_terminate
.Lfunc_end45:
	.size	_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiED2Ev, .Lfunc_end45-_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiED2Ev
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table45:
.Lexception17:
	.byte	255                             // @LPStart Encoding = omit
	.byte	156                             // @TType Encoding = indirect pcrel sdata8
	.uleb128 .Lttbase12-.Lttbaseref12
.Lttbaseref12:
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end17-.Lcst_begin17
.Lcst_begin17:
	.uleb128 .Ltmp340-.Lfunc_begin17        // >> Call Site 1 <<
	.uleb128 .Ltmp341-.Ltmp340              //   Call between .Ltmp340 and .Ltmp341
	.uleb128 .Ltmp342-.Lfunc_begin17        //     jumps to .Ltmp342
	.byte	1                               //   On action: 1
	.uleb128 .Ltmp343-.Lfunc_begin17        // >> Call Site 2 <<
	.uleb128 .Ltmp344-.Ltmp343              //   Call between .Ltmp343 and .Ltmp344
	.uleb128 .Ltmp345-.Lfunc_begin17        //     jumps to .Ltmp345
	.byte	1                               //   On action: 1
	.uleb128 .Ltmp346-.Lfunc_begin17        // >> Call Site 3 <<
	.uleb128 .Ltmp347-.Ltmp346              //   Call between .Ltmp346 and .Ltmp347
	.uleb128 .Ltmp348-.Lfunc_begin17        //     jumps to .Ltmp348
	.byte	1                               //   On action: 1
	.uleb128 .Ltmp347-.Lfunc_begin17        // >> Call Site 4 <<
	.uleb128 .Lfunc_end45-.Ltmp347          //   Call between .Ltmp347 and .Lfunc_end45
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end17:
	.byte	1                               // >> Action Record 1 <<
                                        //   Catch TypeInfo 1
	.byte	0                               //   No further actions
	.p2align	2, 0x0
                                        // >> Catch TypeInfos <<
	.xword	0                               // TypeInfo 1
.Lttbase12:
	.p2align	2, 0x0
                                        // -- End function
	.text
	.p2align	2                               // -- Begin function _ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiED0Ev
	.type	_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiED0Ev,@function
_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiED0Ev: // @"_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiED0Ev"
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
	bl	_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiED2Ev
	mov	x0, x19
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	b	_ZdlPv
.Lfunc_end46:
	.size	_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiED0Ev, .Lfunc_end46-_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiED0Ev
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt13__future_base21_Async_state_commonV217_M_complete_asyncEv,"axG",@progbits,_ZNSt13__future_base21_Async_state_commonV217_M_complete_asyncEv,comdat
	.weak	_ZNSt13__future_base21_Async_state_commonV217_M_complete_asyncEv // -- Begin function _ZNSt13__future_base21_Async_state_commonV217_M_complete_asyncEv
	.p2align	2
	.type	_ZNSt13__future_base21_Async_state_commonV217_M_complete_asyncEv,@function
_ZNSt13__future_base21_Async_state_commonV217_M_complete_asyncEv: // @_ZNSt13__future_base21_Async_state_commonV217_M_complete_asyncEv
.Lfunc_begin18:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception18
// %bb.0:
	sub	sp, sp, #80
	.cfi_def_cfa_offset 80
	stp	x29, x30, [sp, #32]             // 16-byte Folded Spill
	str	x21, [sp, #48]                  // 8-byte Folded Spill
	stp	x20, x19, [sp, #64]             // 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 48
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -32
	.cfi_offset w30, -40
	.cfi_offset w29, -48
	.cfi_remember_state
	adrp	x8, _ZNSt6thread4joinEv
	add	x8, x8, :lo12:_ZNSt6thread4joinEv
	mov	x9, sp
	stp	x8, xzr, [sp]
	add	x8, x0, #32
	adrp	x20, :gottprel:_ZSt15__once_callable
	str	x8, [x29, #24]
	add	x8, x29, #24
	adrp	x21, :gottprel:_ZSt11__once_call
	stp	x9, x8, [sp, #16]
	add	x8, sp, #16
	ldr	x20, [x20, :gottprel_lo12:_ZSt15__once_callable]
	mrs	x19, TPIDR_EL0
	ldr	x21, [x21, :gottprel_lo12:_ZSt11__once_call]
	str	x8, [x19, x20]
	adrp	x8, _ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMSt6threadFvvEJPS3_EEvRS_OT_DpOT0_EUlvE_EERS8_ENUlvE_8__invokeEv
	add	x8, x8, :lo12:_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMSt6threadFvvEJPS3_EEvRS_OT_DpOT0_EUlvE_EERS8_ENUlvE_8__invokeEv
	str	x8, [x19, x21]
.Ltmp349:
	adrp	x1, __once_proxy
	add	x1, x1, :lo12:__once_proxy
	add	x0, x0, #40
	bl	pthread_once
.Ltmp350:
// %bb.1:
	cbnz	w0, .LBB47_3
// %bb.2:
	str	xzr, [x19, x20]
	str	xzr, [x19, x21]
	.cfi_def_cfa wsp, 80
	ldp	x20, x19, [sp, #64]             // 16-byte Folded Reload
	ldr	x21, [sp, #48]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp, #32]             // 16-byte Folded Reload
	add	sp, sp, #80
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB47_3:
	.cfi_restore_state
.Ltmp351:
	bl	_ZSt20__throw_system_errori
.Ltmp352:
// %bb.4:
.LBB47_5:
.Ltmp353:
	str	xzr, [x19, x20]
	str	xzr, [x19, x21]
	bl	_Unwind_Resume
.Lfunc_end47:
	.size	_ZNSt13__future_base21_Async_state_commonV217_M_complete_asyncEv, .Lfunc_end47-_ZNSt13__future_base21_Async_state_commonV217_M_complete_asyncEv
	.cfi_endproc
	.section	.gcc_except_table._ZNSt13__future_base21_Async_state_commonV217_M_complete_asyncEv,"aG",@progbits,_ZNSt13__future_base21_Async_state_commonV217_M_complete_asyncEv,comdat
	.p2align	2, 0x0
GCC_except_table47:
.Lexception18:
	.byte	255                             // @LPStart Encoding = omit
	.byte	255                             // @TType Encoding = omit
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end18-.Lcst_begin18
.Lcst_begin18:
	.uleb128 .Ltmp349-.Lfunc_begin18        // >> Call Site 1 <<
	.uleb128 .Ltmp352-.Ltmp349              //   Call between .Ltmp349 and .Ltmp352
	.uleb128 .Ltmp353-.Lfunc_begin18        //     jumps to .Ltmp353
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp352-.Lfunc_begin18        // >> Call Site 2 <<
	.uleb128 .Lfunc_end47-.Ltmp352          //   Call between .Ltmp352 and .Lfunc_end47
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end18:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZNKSt13__future_base13_State_baseV221_M_is_deferred_futureEv,"axG",@progbits,_ZNKSt13__future_base13_State_baseV221_M_is_deferred_futureEv,comdat
	.weak	_ZNKSt13__future_base13_State_baseV221_M_is_deferred_futureEv // -- Begin function _ZNKSt13__future_base13_State_baseV221_M_is_deferred_futureEv
	.p2align	2
	.type	_ZNKSt13__future_base13_State_baseV221_M_is_deferred_futureEv,@function
_ZNKSt13__future_base13_State_baseV221_M_is_deferred_futureEv: // @_ZNKSt13__future_base13_State_baseV221_M_is_deferred_futureEv
	.cfi_startproc
// %bb.0:
	mov	w0, wzr
	ret
.Lfunc_end48:
	.size	_ZNKSt13__future_base13_State_baseV221_M_is_deferred_futureEv, .Lfunc_end48-_ZNKSt13__future_base13_State_baseV221_M_is_deferred_futureEv
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt13__future_base21_Async_state_commonV2D2Ev,"axG",@progbits,_ZNSt13__future_base21_Async_state_commonV2D2Ev,comdat
	.weak	_ZNSt13__future_base21_Async_state_commonV2D2Ev // -- Begin function _ZNSt13__future_base21_Async_state_commonV2D2Ev
	.p2align	2
	.type	_ZNSt13__future_base21_Async_state_commonV2D2Ev,@function
_ZNSt13__future_base21_Async_state_commonV2D2Ev: // @_ZNSt13__future_base21_Async_state_commonV2D2Ev
.Lfunc_begin19:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception19
// %bb.0:
	stp	x29, x30, [sp, #-32]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 32
	str	x19, [sp, #16]                  // 8-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 32
	.cfi_offset w19, -16
	.cfi_offset w30, -24
	.cfi_offset w29, -32
	.cfi_remember_state
	ldr	x8, [x0, #32]
	adrp	x9, _ZTVNSt13__future_base21_Async_state_commonV2E+16
	add	x9, x9, :lo12:_ZTVNSt13__future_base21_Async_state_commonV2E+16
	str	x9, [x0]
	cbnz	x8, .LBB49_4
// %bb.1:
	mov	x19, x0
	ldr	x0, [x0, #8]
	adrp	x8, _ZTVNSt13__future_base13_State_baseV2E+16
	add	x8, x8, :lo12:_ZTVNSt13__future_base13_State_baseV2E+16
	str	x8, [x19]
	cbz	x0, .LBB49_3
// %bb.2:
	ldr	x8, [x0]
	ldr	x8, [x8]
.Ltmp354:
	blr	x8
.Ltmp355:
.LBB49_3:
	str	xzr, [x19, #8]
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB49_4:
	.cfi_restore_state
	bl	_ZSt9terminatev
.LBB49_5:
.Ltmp356:
	bl	__clang_call_terminate
.Lfunc_end49:
	.size	_ZNSt13__future_base21_Async_state_commonV2D2Ev, .Lfunc_end49-_ZNSt13__future_base21_Async_state_commonV2D2Ev
	.cfi_endproc
	.section	.gcc_except_table._ZNSt13__future_base21_Async_state_commonV2D2Ev,"aG",@progbits,_ZNSt13__future_base21_Async_state_commonV2D2Ev,comdat
	.p2align	2, 0x0
GCC_except_table49:
.Lexception19:
	.byte	255                             // @LPStart Encoding = omit
	.byte	156                             // @TType Encoding = indirect pcrel sdata8
	.uleb128 .Lttbase13-.Lttbaseref13
.Lttbaseref13:
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end19-.Lcst_begin19
.Lcst_begin19:
	.uleb128 .Ltmp354-.Lfunc_begin19        // >> Call Site 1 <<
	.uleb128 .Ltmp355-.Ltmp354              //   Call between .Ltmp354 and .Ltmp355
	.uleb128 .Ltmp356-.Lfunc_begin19        //     jumps to .Ltmp356
	.byte	1                               //   On action: 1
	.uleb128 .Ltmp355-.Lfunc_begin19        // >> Call Site 2 <<
	.uleb128 .Lfunc_end49-.Ltmp355          //   Call between .Ltmp355 and .Lfunc_end49
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end19:
	.byte	1                               // >> Action Record 1 <<
                                        //   Catch TypeInfo 1
	.byte	0                               //   No further actions
	.p2align	2, 0x0
                                        // >> Catch TypeInfos <<
	.xword	0                               // TypeInfo 1
.Lttbase13:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZNSt13__future_base21_Async_state_commonV2D0Ev,"axG",@progbits,_ZNSt13__future_base21_Async_state_commonV2D0Ev,comdat
	.weak	_ZNSt13__future_base21_Async_state_commonV2D0Ev // -- Begin function _ZNSt13__future_base21_Async_state_commonV2D0Ev
	.p2align	2
	.type	_ZNSt13__future_base21_Async_state_commonV2D0Ev,@function
_ZNSt13__future_base21_Async_state_commonV2D0Ev: // @_ZNSt13__future_base21_Async_state_commonV2D0Ev
.Lfunc_begin20:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception20
// %bb.0:
	stp	x29, x30, [sp, #-32]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 32
	str	x19, [sp, #16]                  // 8-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 32
	.cfi_offset w19, -16
	.cfi_offset w30, -24
	.cfi_offset w29, -32
	.cfi_remember_state
	ldr	x8, [x0, #32]
	adrp	x9, _ZTVNSt13__future_base21_Async_state_commonV2E+16
	add	x9, x9, :lo12:_ZTVNSt13__future_base21_Async_state_commonV2E+16
	str	x9, [x0]
	cbnz	x8, .LBB50_4
// %bb.1:
	ldr	x8, [x0, #8]
	adrp	x9, _ZTVNSt13__future_base13_State_baseV2E+16
	add	x9, x9, :lo12:_ZTVNSt13__future_base13_State_baseV2E+16
	str	x9, [x0]
	cbz	x8, .LBB50_3
// %bb.2:
	ldr	x9, [x8]
	ldr	x9, [x9]
.Ltmp357:
	mov	x19, x0
	mov	x0, x8
	blr	x9
	mov	x0, x19
.Ltmp358:
.LBB50_3:
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	b	_ZdlPv
.LBB50_4:
	.cfi_restore_state
	bl	_ZSt9terminatev
.LBB50_5:
.Ltmp359:
	bl	__clang_call_terminate
.Lfunc_end50:
	.size	_ZNSt13__future_base21_Async_state_commonV2D0Ev, .Lfunc_end50-_ZNSt13__future_base21_Async_state_commonV2D0Ev
	.cfi_endproc
	.section	.gcc_except_table._ZNSt13__future_base21_Async_state_commonV2D0Ev,"aG",@progbits,_ZNSt13__future_base21_Async_state_commonV2D0Ev,comdat
	.p2align	2, 0x0
GCC_except_table50:
.Lexception20:
	.byte	255                             // @LPStart Encoding = omit
	.byte	156                             // @TType Encoding = indirect pcrel sdata8
	.uleb128 .Lttbase14-.Lttbaseref14
.Lttbaseref14:
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end20-.Lcst_begin20
.Lcst_begin20:
	.uleb128 .Ltmp357-.Lfunc_begin20        // >> Call Site 1 <<
	.uleb128 .Ltmp358-.Ltmp357              //   Call between .Ltmp357 and .Ltmp358
	.uleb128 .Ltmp359-.Lfunc_begin20        //     jumps to .Ltmp359
	.byte	1                               //   On action: 1
	.uleb128 .Ltmp358-.Lfunc_begin20        // >> Call Site 2 <<
	.uleb128 .Lfunc_end50-.Ltmp358          //   Call between .Ltmp358 and .Lfunc_end50
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end20:
	.byte	1                               // >> Action Record 1 <<
                                        //   Catch TypeInfo 1
	.byte	0                               //   No further actions
	.p2align	2, 0x0
                                        // >> Catch TypeInfos <<
	.xword	0                               // TypeInfo 1
.Lttbase14:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZNSt13__future_base13_State_baseV2D2Ev,"axG",@progbits,_ZNSt13__future_base13_State_baseV2D2Ev,comdat
	.weak	_ZNSt13__future_base13_State_baseV2D2Ev // -- Begin function _ZNSt13__future_base13_State_baseV2D2Ev
	.p2align	2
	.type	_ZNSt13__future_base13_State_baseV2D2Ev,@function
_ZNSt13__future_base13_State_baseV2D2Ev: // @_ZNSt13__future_base13_State_baseV2D2Ev
.Lfunc_begin21:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception21
// %bb.0:
	stp	x29, x30, [sp, #-32]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 32
	str	x19, [sp, #16]                  // 8-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 32
	.cfi_offset w19, -16
	.cfi_offset w30, -24
	.cfi_offset w29, -32
	.cfi_remember_state
	mov	x19, x0
	ldr	x0, [x0, #8]
	adrp	x8, _ZTVNSt13__future_base13_State_baseV2E+16
	add	x8, x8, :lo12:_ZTVNSt13__future_base13_State_baseV2E+16
	str	x8, [x19]
	cbz	x0, .LBB51_2
// %bb.1:
	ldr	x8, [x0]
	ldr	x8, [x8]
.Ltmp360:
	blr	x8
.Ltmp361:
.LBB51_2:
	str	xzr, [x19, #8]
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB51_3:
	.cfi_restore_state
.Ltmp362:
	bl	__clang_call_terminate
.Lfunc_end51:
	.size	_ZNSt13__future_base13_State_baseV2D2Ev, .Lfunc_end51-_ZNSt13__future_base13_State_baseV2D2Ev
	.cfi_endproc
	.section	.gcc_except_table._ZNSt13__future_base13_State_baseV2D2Ev,"aG",@progbits,_ZNSt13__future_base13_State_baseV2D2Ev,comdat
	.p2align	2, 0x0
GCC_except_table51:
.Lexception21:
	.byte	255                             // @LPStart Encoding = omit
	.byte	156                             // @TType Encoding = indirect pcrel sdata8
	.uleb128 .Lttbase15-.Lttbaseref15
.Lttbaseref15:
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end21-.Lcst_begin21
.Lcst_begin21:
	.uleb128 .Ltmp360-.Lfunc_begin21        // >> Call Site 1 <<
	.uleb128 .Ltmp361-.Ltmp360              //   Call between .Ltmp360 and .Ltmp361
	.uleb128 .Ltmp362-.Lfunc_begin21        //     jumps to .Ltmp362
	.byte	1                               //   On action: 1
.Lcst_end21:
	.byte	1                               // >> Action Record 1 <<
                                        //   Catch TypeInfo 1
	.byte	0                               //   No further actions
	.p2align	2, 0x0
                                        // >> Catch TypeInfos <<
	.xword	0                               // TypeInfo 1
.Lttbase15:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZNSt13__future_base13_State_baseV2D0Ev,"axG",@progbits,_ZNSt13__future_base13_State_baseV2D0Ev,comdat
	.weak	_ZNSt13__future_base13_State_baseV2D0Ev // -- Begin function _ZNSt13__future_base13_State_baseV2D0Ev
	.p2align	2
	.type	_ZNSt13__future_base13_State_baseV2D0Ev,@function
_ZNSt13__future_base13_State_baseV2D0Ev: // @_ZNSt13__future_base13_State_baseV2D0Ev
.Lfunc_begin22:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception22
// %bb.0:
	stp	x29, x30, [sp, #-32]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 32
	str	x19, [sp, #16]                  // 8-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 32
	.cfi_offset w19, -16
	.cfi_offset w30, -24
	.cfi_offset w29, -32
	.cfi_remember_state
	ldr	x8, [x0, #8]
	adrp	x9, _ZTVNSt13__future_base13_State_baseV2E+16
	add	x9, x9, :lo12:_ZTVNSt13__future_base13_State_baseV2E+16
	str	x9, [x0]
	cbz	x8, .LBB52_2
// %bb.1:
	ldr	x9, [x8]
	ldr	x9, [x9]
.Ltmp363:
	mov	x19, x0
	mov	x0, x8
	blr	x9
	mov	x0, x19
.Ltmp364:
.LBB52_2:
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	b	_ZdlPv
.LBB52_3:
	.cfi_restore_state
.Ltmp365:
	bl	__clang_call_terminate
.Lfunc_end52:
	.size	_ZNSt13__future_base13_State_baseV2D0Ev, .Lfunc_end52-_ZNSt13__future_base13_State_baseV2D0Ev
	.cfi_endproc
	.section	.gcc_except_table._ZNSt13__future_base13_State_baseV2D0Ev,"aG",@progbits,_ZNSt13__future_base13_State_baseV2D0Ev,comdat
	.p2align	2, 0x0
GCC_except_table52:
.Lexception22:
	.byte	255                             // @LPStart Encoding = omit
	.byte	156                             // @TType Encoding = indirect pcrel sdata8
	.uleb128 .Lttbase16-.Lttbaseref16
.Lttbaseref16:
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end22-.Lcst_begin22
.Lcst_begin22:
	.uleb128 .Ltmp363-.Lfunc_begin22        // >> Call Site 1 <<
	.uleb128 .Ltmp364-.Ltmp363              //   Call between .Ltmp363 and .Ltmp364
	.uleb128 .Ltmp365-.Lfunc_begin22        //     jumps to .Ltmp365
	.byte	1                               //   On action: 1
.Lcst_end22:
	.byte	1                               // >> Action Record 1 <<
                                        //   Catch TypeInfo 1
	.byte	0                               //   No further actions
	.p2align	2, 0x0
                                        // >> Catch TypeInfos <<
	.xword	0                               // TypeInfo 1
.Lttbase16:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZNSt13__future_base13_State_baseV217_M_complete_asyncEv,"axG",@progbits,_ZNSt13__future_base13_State_baseV217_M_complete_asyncEv,comdat
	.weak	_ZNSt13__future_base13_State_baseV217_M_complete_asyncEv // -- Begin function _ZNSt13__future_base13_State_baseV217_M_complete_asyncEv
	.p2align	2
	.type	_ZNSt13__future_base13_State_baseV217_M_complete_asyncEv,@function
_ZNSt13__future_base13_State_baseV217_M_complete_asyncEv: // @_ZNSt13__future_base13_State_baseV217_M_complete_asyncEv
	.cfi_startproc
// %bb.0:
	ret
.Lfunc_end53:
	.size	_ZNSt13__future_base13_State_baseV217_M_complete_asyncEv, .Lfunc_end53-_ZNSt13__future_base13_State_baseV217_M_complete_asyncEv
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt13__future_base7_ResultIiE10_M_destroyEv,"axG",@progbits,_ZNSt13__future_base7_ResultIiE10_M_destroyEv,comdat
	.weak	_ZNSt13__future_base7_ResultIiE10_M_destroyEv // -- Begin function _ZNSt13__future_base7_ResultIiE10_M_destroyEv
	.p2align	2
	.type	_ZNSt13__future_base7_ResultIiE10_M_destroyEv,@function
_ZNSt13__future_base7_ResultIiE10_M_destroyEv: // @_ZNSt13__future_base7_ResultIiE10_M_destroyEv
	.cfi_startproc
// %bb.0:
	ldr	x8, [x0]
	ldr	x1, [x8, #16]
	br	x1
.Lfunc_end54:
	.size	_ZNSt13__future_base7_ResultIiE10_M_destroyEv, .Lfunc_end54-_ZNSt13__future_base7_ResultIiE10_M_destroyEv
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt13__future_base7_ResultIiED2Ev,"axG",@progbits,_ZNSt13__future_base7_ResultIiED2Ev,comdat
	.weak	_ZNSt13__future_base7_ResultIiED2Ev // -- Begin function _ZNSt13__future_base7_ResultIiED2Ev
	.p2align	2
	.type	_ZNSt13__future_base7_ResultIiED2Ev,@function
_ZNSt13__future_base7_ResultIiED2Ev:    // @_ZNSt13__future_base7_ResultIiED2Ev
	.cfi_startproc
// %bb.0:
	adrp	x8, _ZTVNSt13__future_base7_ResultIiEE+16
	add	x8, x8, :lo12:_ZTVNSt13__future_base7_ResultIiEE+16
	str	x8, [x0]
	b	_ZNSt13__future_base12_Result_baseD2Ev
.Lfunc_end55:
	.size	_ZNSt13__future_base7_ResultIiED2Ev, .Lfunc_end55-_ZNSt13__future_base7_ResultIiED2Ev
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt13__future_base7_ResultIiED0Ev,"axG",@progbits,_ZNSt13__future_base7_ResultIiED0Ev,comdat
	.weak	_ZNSt13__future_base7_ResultIiED0Ev // -- Begin function _ZNSt13__future_base7_ResultIiED0Ev
	.p2align	2
	.type	_ZNSt13__future_base7_ResultIiED0Ev,@function
_ZNSt13__future_base7_ResultIiED0Ev:    // @_ZNSt13__future_base7_ResultIiED0Ev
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
	adrp	x8, _ZTVNSt13__future_base7_ResultIiEE+16
	add	x8, x8, :lo12:_ZTVNSt13__future_base7_ResultIiEE+16
	mov	x19, x0
	str	x8, [x0]
	bl	_ZNSt13__future_base12_Result_baseD2Ev
	mov	x0, x19
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	b	_ZdlPv
.Lfunc_end56:
	.size	_ZNSt13__future_base7_ResultIiED0Ev, .Lfunc_end56-_ZNSt13__future_base7_ResultIiED0Ev
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb,"axG",@progbits,_ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb,comdat
	.weak	_ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb // -- Begin function _ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb
	.p2align	2
	.type	_ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb,@function
_ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb: // @_ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb
.Lfunc_begin23:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception23
// %bb.0:
	sub	sp, sp, #144
	.cfi_def_cfa_offset 144
	stp	x29, x30, [sp, #80]             // 16-byte Folded Spill
	str	x23, [sp, #96]                  // 8-byte Folded Spill
	stp	x22, x21, [sp, #112]            // 16-byte Folded Spill
	stp	x20, x19, [sp, #128]            // 16-byte Folded Spill
	add	x29, sp, #80
	.cfi_def_cfa w29, 64
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -24
	.cfi_offset w22, -32
	.cfi_offset w23, -48
	.cfi_offset w30, -56
	.cfi_offset w29, -64
	.cfi_remember_state
	adrp	x8, _ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb
	add	x8, x8, :lo12:_ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb
	add	x9, sp, #24
	stp	x8, xzr, [sp, #32]
	add	x8, x29, #28
	adrp	x22, :gottprel:_ZSt15__once_callable
	str	x8, [sp, #8]
	add	x8, sp, #32
	adrp	x23, :gottprel:_ZSt11__once_call
	stp	x8, x9, [x29, #-32]
	add	x8, sp, #16
	add	x9, sp, #8
	strb	wzr, [x29, #28]
	mov	w20, w2
	mov	x19, x0
	stp	x1, x0, [sp, #16]
	stp	x8, x9, [x29, #-16]
	sub	x8, x29, #32
	ldr	x22, [x22, :gottprel_lo12:_ZSt15__once_callable]
	mrs	x21, TPIDR_EL0
	ldr	x23, [x23, :gottprel_lo12:_ZSt11__once_call]
	str	x8, [x21, x22]
	adrp	x8, _ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMNSt13__future_base13_State_baseV2EFvPSt8functionIFSt10unique_ptrINS3_12_Result_baseENS7_8_DeleterEEvEEPbEJPS4_SC_SD_EEvRS_OT_DpOT0_EUlvE_EERSI_ENUlvE_8__invokeEv
	add	x8, x8, :lo12:_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMNSt13__future_base13_State_baseV2EFvPSt8functionIFSt10unique_ptrINS3_12_Result_baseENS7_8_DeleterEEvEEPbEJPS4_SC_SD_EEvRS_OT_DpOT0_EUlvE_EERSI_ENUlvE_8__invokeEv
	str	x8, [x21, x23]
.Ltmp366:
	adrp	x1, __once_proxy
	add	x1, x1, :lo12:__once_proxy
	add	x0, x0, #24
	bl	pthread_once
.Ltmp367:
// %bb.1:
	cbnz	w0, .LBB57_7
// %bb.2:
	ldrb	w8, [x29, #28]
	str	xzr, [x21, x22]
	str	xzr, [x21, x23]
	cbz	w8, .LBB57_5
// %bb.3:
	add	x1, x19, #16
	mov	w0, #1                          // =0x1
	bl	__aarch64_swp4_rel
	tbz	w0, #31, .LBB57_6
// %bb.4:
	add	x0, x19, #16
	bl	_ZNSt28__atomic_futex_unsigned_base19_M_futex_notify_allEPj
	b	.LBB57_6
.LBB57_5:
	tbz	w20, #0, .LBB57_9
.LBB57_6:
	.cfi_def_cfa wsp, 144
	ldp	x20, x19, [sp, #128]            // 16-byte Folded Reload
	ldr	x23, [sp, #96]                  // 8-byte Folded Reload
	ldp	x22, x21, [sp, #112]            // 16-byte Folded Reload
	ldp	x29, x30, [sp, #80]             // 16-byte Folded Reload
	add	sp, sp, #144
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w22
	.cfi_restore w23
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB57_7:
	.cfi_restore_state
.Ltmp368:
	bl	_ZSt20__throw_system_errori
.Ltmp369:
// %bb.8:
.LBB57_9:
	mov	w0, #2                          // =0x2
	bl	_ZSt20__throw_future_errori
.LBB57_10:
.Ltmp370:
	str	xzr, [x21, x22]
	str	xzr, [x21, x23]
	bl	_Unwind_Resume
.Lfunc_end57:
	.size	_ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb, .Lfunc_end57-_ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb
	.cfi_endproc
	.section	.gcc_except_table._ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb,"aG",@progbits,_ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb,comdat
	.p2align	2, 0x0
GCC_except_table57:
.Lexception23:
	.byte	255                             // @LPStart Encoding = omit
	.byte	255                             // @TType Encoding = omit
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end23-.Lcst_begin23
.Lcst_begin23:
	.uleb128 .Ltmp366-.Lfunc_begin23        // >> Call Site 1 <<
	.uleb128 .Ltmp367-.Ltmp366              //   Call between .Ltmp366 and .Ltmp367
	.uleb128 .Ltmp370-.Lfunc_begin23        //     jumps to .Ltmp370
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp367-.Lfunc_begin23        // >> Call Site 2 <<
	.uleb128 .Ltmp368-.Ltmp367              //   Call between .Ltmp367 and .Ltmp368
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp368-.Lfunc_begin23        // >> Call Site 3 <<
	.uleb128 .Ltmp369-.Ltmp368              //   Call between .Ltmp368 and .Ltmp369
	.uleb128 .Ltmp370-.Lfunc_begin23        //     jumps to .Ltmp370
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp369-.Lfunc_begin23        // >> Call Site 4 <<
	.uleb128 .Lfunc_end57-.Ltmp369          //   Call between .Ltmp369 and .Lfunc_end57
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end23:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZNSt13__future_base13_State_baseV216_M_break_promiseESt10unique_ptrINS_12_Result_baseENS2_8_DeleterEE,"axG",@progbits,_ZNSt13__future_base13_State_baseV216_M_break_promiseESt10unique_ptrINS_12_Result_baseENS2_8_DeleterEE,comdat
	.weak	_ZNSt13__future_base13_State_baseV216_M_break_promiseESt10unique_ptrINS_12_Result_baseENS2_8_DeleterEE // -- Begin function _ZNSt13__future_base13_State_baseV216_M_break_promiseESt10unique_ptrINS_12_Result_baseENS2_8_DeleterEE
	.p2align	2
	.type	_ZNSt13__future_base13_State_baseV216_M_break_promiseESt10unique_ptrINS_12_Result_baseENS2_8_DeleterEE,@function
_ZNSt13__future_base13_State_baseV216_M_break_promiseESt10unique_ptrINS_12_Result_baseENS2_8_DeleterEE: // @_ZNSt13__future_base13_State_baseV216_M_break_promiseESt10unique_ptrINS_12_Result_baseENS2_8_DeleterEE
	.cfi_startproc
// %bb.0:
	ldr	x8, [x1]
	cbz	x8, .LBB58_7
// %bb.1:
	sub	sp, sp, #96
	.cfi_def_cfa_offset 96
	stp	x29, x30, [sp, #48]             // 16-byte Folded Spill
	str	x21, [sp, #64]                  // 8-byte Folded Spill
	stp	x20, x19, [sp, #80]             // 16-byte Folded Spill
	add	x29, sp, #48
	.cfi_def_cfa w29, 48
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -32
	.cfi_offset w30, -40
	.cfi_offset w29, -48
	mov	x20, x1
	mov	x19, x0
	bl	_ZSt15future_categoryv
	mov	x2, x0
	add	x0, sp, #8
	mov	w1, #4                          // =0x4
	bl	_ZNSt12future_errorC2ESt10error_code
	mov	w0, #32                         // =0x20
	bl	__cxa_allocate_exception
	adrp	x1, _ZTISt12future_error
	add	x1, x1, :lo12:_ZTISt12future_error
	adrp	x2, _ZNSt15__exception_ptr12__dest_thunkISt12future_errorEEvPv
	add	x2, x2, :lo12:_ZNSt15__exception_ptr12__dest_thunkISt12future_errorEEvPv
	mov	x21, x0
	bl	__cxa_init_primary_exception
	add	x1, sp, #8
	mov	x0, x21
	bl	_ZNSt11logic_errorC2ERKS_
	adrp	x8, _ZTVSt12future_error+16
	add	x8, x8, :lo12:_ZTVSt12future_error+16
	sub	x0, x29, #8
	str	x8, [x21]
	mov	x1, x21
	ldur	q0, [sp, #24]
	str	q0, [x21, #16]
	bl	_ZNSt15__exception_ptr13exception_ptrC1EPv
	ldr	x8, [x20]
	ldur	x10, [x29, #-8]
	stur	xzr, [x29, #-8]
	ldr	x9, [x8, #8]
	str	x10, [x8, #8]
	str	x9, [x29, #24]
	cbz	x9, .LBB58_4
// %bb.2:
	add	x0, x29, #24
	bl	_ZNSt15__exception_ptr13exception_ptr10_M_releaseEv
	ldur	x8, [x29, #-8]
	cbz	x8, .LBB58_4
// %bb.3:
	sub	x0, x29, #8
	bl	_ZNSt15__exception_ptr13exception_ptr10_M_releaseEv
.LBB58_4:
	add	x0, sp, #8
	bl	_ZNSt12future_errorD1Ev
	ldr	x8, [x20]
	ldr	x9, [x19, #8]
	add	x1, x19, #16
	mov	w0, #1                          // =0x1
	str	x8, [x19, #8]
	str	x9, [x20]
	bl	__aarch64_swp4_rel
	tbz	w0, #31, .LBB58_6
// %bb.5:
	add	x0, x19, #16
	bl	_ZNSt28__atomic_futex_unsigned_base19_M_futex_notify_allEPj
.LBB58_6:
	.cfi_def_cfa wsp, 96
	ldp	x20, x19, [sp, #80]             // 16-byte Folded Reload
	ldr	x21, [sp, #64]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp, #48]             // 16-byte Folded Reload
	add	sp, sp, #96
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w30
	.cfi_restore w29
.LBB58_7:
	ret
.Lfunc_end58:
	.size	_ZNSt13__future_base13_State_baseV216_M_break_promiseESt10unique_ptrINS_12_Result_baseENS2_8_DeleterEE, .Lfunc_end58-_ZNSt13__future_base13_State_baseV216_M_break_promiseESt10unique_ptrINS_12_Result_baseENS2_8_DeleterEE
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb,"axG",@progbits,_ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb,comdat
	.weak	_ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb // -- Begin function _ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb
	.p2align	2
	.type	_ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb,@function
_ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb: // @_ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb
.Lfunc_begin24:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception24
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
	ldr	x8, [x1, #16]
	cbz	x8, .LBB59_4
// %bb.1:
	ldr	x9, [x1, #24]
	mov	x20, x0
	add	x8, sp, #8
	mov	x0, x1
	mov	x19, x2
	blr	x9
	ldr	x9, [sp, #8]
	ldr	x0, [x20, #8]
	mov	w8, #1                          // =0x1
	strb	w8, [x19]
	str	x9, [x20, #8]
	str	x0, [sp, #8]
	cbz	x0, .LBB59_3
// %bb.2:
	ldr	x8, [x0]
	ldr	x8, [x8]
.Ltmp371:
	blr	x8
.Ltmp372:
.LBB59_3:
	.cfi_def_cfa wsp, 48
	ldp	x20, x19, [sp, #32]             // 16-byte Folded Reload
	ldp	x29, x30, [sp, #16]             // 16-byte Folded Reload
	add	sp, sp, #48
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB59_4:
	.cfi_restore_state
	bl	_ZSt25__throw_bad_function_callv
.LBB59_5:
.Ltmp373:
	bl	__clang_call_terminate
.Lfunc_end59:
	.size	_ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb, .Lfunc_end59-_ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb
	.cfi_endproc
	.section	.gcc_except_table._ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb,"aG",@progbits,_ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb,comdat
	.p2align	2, 0x0
GCC_except_table59:
.Lexception24:
	.byte	255                             // @LPStart Encoding = omit
	.byte	156                             // @TType Encoding = indirect pcrel sdata8
	.uleb128 .Lttbase17-.Lttbaseref17
.Lttbaseref17:
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end24-.Lcst_begin24
.Lcst_begin24:
	.uleb128 .Lfunc_begin24-.Lfunc_begin24  // >> Call Site 1 <<
	.uleb128 .Ltmp371-.Lfunc_begin24        //   Call between .Lfunc_begin24 and .Ltmp371
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp371-.Lfunc_begin24        // >> Call Site 2 <<
	.uleb128 .Ltmp372-.Ltmp371              //   Call between .Ltmp371 and .Ltmp372
	.uleb128 .Ltmp373-.Lfunc_begin24        //     jumps to .Ltmp373
	.byte	1                               //   On action: 1
	.uleb128 .Ltmp372-.Lfunc_begin24        // >> Call Site 3 <<
	.uleb128 .Lfunc_end59-.Ltmp372          //   Call between .Ltmp372 and .Lfunc_end59
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end24:
	.byte	1                               // >> Action Record 1 <<
                                        //   Catch TypeInfo 1
	.byte	0                               //   No further actions
	.p2align	2, 0x0
                                        // >> Catch TypeInfos <<
	.xword	0                               // TypeInfo 1
.Lttbase17:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMNSt13__future_base13_State_baseV2EFvPSt8functionIFSt10unique_ptrINS3_12_Result_baseENS7_8_DeleterEEvEEPbEJPS4_SC_SD_EEvRS_OT_DpOT0_EUlvE_EERSI_ENUlvE_8__invokeEv,"axG",@progbits,_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMNSt13__future_base13_State_baseV2EFvPSt8functionIFSt10unique_ptrINS3_12_Result_baseENS7_8_DeleterEEvEEPbEJPS4_SC_SD_EEvRS_OT_DpOT0_EUlvE_EERSI_ENUlvE_8__invokeEv,comdat
	.weak	_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMNSt13__future_base13_State_baseV2EFvPSt8functionIFSt10unique_ptrINS3_12_Result_baseENS7_8_DeleterEEvEEPbEJPS4_SC_SD_EEvRS_OT_DpOT0_EUlvE_EERSI_ENUlvE_8__invokeEv // -- Begin function _ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMNSt13__future_base13_State_baseV2EFvPSt8functionIFSt10unique_ptrINS3_12_Result_baseENS7_8_DeleterEEvEEPbEJPS4_SC_SD_EEvRS_OT_DpOT0_EUlvE_EERSI_ENUlvE_8__invokeEv
	.p2align	2
	.type	_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMNSt13__future_base13_State_baseV2EFvPSt8functionIFSt10unique_ptrINS3_12_Result_baseENS7_8_DeleterEEvEEPbEJPS4_SC_SD_EEvRS_OT_DpOT0_EUlvE_EERSI_ENUlvE_8__invokeEv,@function
_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMNSt13__future_base13_State_baseV2EFvPSt8functionIFSt10unique_ptrINS3_12_Result_baseENS7_8_DeleterEEvEEPbEJPS4_SC_SD_EEvRS_OT_DpOT0_EUlvE_EERSI_ENUlvE_8__invokeEv: // @_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMNSt13__future_base13_State_baseV2EFvPSt8functionIFSt10unique_ptrINS3_12_Result_baseENS7_8_DeleterEEvEEPbEJPS4_SC_SD_EEvRS_OT_DpOT0_EUlvE_EERSI_ENUlvE_8__invokeEv
	.cfi_startproc
// %bb.0:
	adrp	x8, :gottprel:_ZSt15__once_callable
	ldr	x8, [x8, :gottprel_lo12:_ZSt15__once_callable]
	mrs	x9, TPIDR_EL0
	ldr	x9, [x9, x8]
	ldp	x8, x10, [x9]
	ldp	x3, x11, [x8]
	ldr	x10, [x10]
	ldp	x8, x9, [x9, #16]
	add	x0, x10, x11, asr #1
	tbz	w11, #0, .LBB60_2
// %bb.1:
	ldr	x10, [x0]
	ldr	x3, [x10, x3]
.LBB60_2:
	ldr	x1, [x8]
	ldr	x2, [x9]
	br	x3
.Lfunc_end60:
	.size	_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMNSt13__future_base13_State_baseV2EFvPSt8functionIFSt10unique_ptrINS3_12_Result_baseENS7_8_DeleterEEvEEPbEJPS4_SC_SD_EEvRS_OT_DpOT0_EUlvE_EERSI_ENUlvE_8__invokeEv, .Lfunc_end60-_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMNSt13__future_base13_State_baseV2EFvPSt8functionIFSt10unique_ptrINS3_12_Result_baseENS7_8_DeleterEEvEEPbEJPS4_SC_SD_EEvRS_OT_DpOT0_EUlvE_EERSI_ENUlvE_8__invokeEv
	.cfi_endproc
                                        // -- End function
	.text
	.p2align	2                               // -- Begin function _ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEEE9_M_invokeERKSt9_Any_data
	.type	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEEE9_M_invokeERKSt9_Any_data,@function
_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEEE9_M_invokeERKSt9_Any_data: // @"_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEEE9_M_invokeERKSt9_Any_data"
	.cfi_startproc
// %bb.0:
	ldp	x11, x10, [x0]
	mov	w9, #1                          // =0x1
	ldr	w10, [x10]
	ldr	x12, [x11]
	str	xzr, [x11]
	lsl	w10, w10, #1
	strb	w9, [x12, #20]
	str	x12, [x8]
	str	w10, [x12, #16]
	ret
.Lfunc_end61:
	.size	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEEE9_M_invokeERKSt9_Any_data, .Lfunc_end61-_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEEE9_M_invokeERKSt9_Any_data
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEEE10_M_managerERSt9_Any_dataRKSI_St18_Manager_operation
	.type	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEEE10_M_managerERSt9_Any_dataRKSI_St18_Manager_operation,@function
_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEEE10_M_managerERSt9_Any_dataRKSI_St18_Manager_operation: // @"_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEEE10_M_managerERSt9_Any_dataRKSI_St18_Manager_operation"
	.cfi_startproc
// %bb.0:
	cmp	w2, #2
	b.eq	.LBB62_5
// %bb.1:
	cmp	w2, #1
	b.eq	.LBB62_4
// %bb.2:
	cbnz	w2, .LBB62_6
// %bb.3:
	adrp	x8, _ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEE
	add	x8, x8, :lo12:_ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEE
	str	x8, [x0]
	mov	w0, wzr
	ret
.LBB62_4:
	str	x1, [x0]
	mov	w0, wzr
	ret
.LBB62_5:
	ldr	q0, [x1]
	str	q0, [x0]
.LBB62_6:
	mov	w0, wzr
	ret
.Lfunc_end62:
	.size	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEEE10_M_managerERSt9_Any_dataRKSI_St18_Manager_operation, .Lfunc_end62-_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEEE10_M_managerERSt9_Any_dataRKSI_St18_Manager_operation
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt15__exception_ptr12__dest_thunkISt12future_errorEEvPv,"axG",@progbits,_ZNSt15__exception_ptr12__dest_thunkISt12future_errorEEvPv,comdat
	.weak	_ZNSt15__exception_ptr12__dest_thunkISt12future_errorEEvPv // -- Begin function _ZNSt15__exception_ptr12__dest_thunkISt12future_errorEEvPv
	.p2align	2
	.type	_ZNSt15__exception_ptr12__dest_thunkISt12future_errorEEvPv,@function
_ZNSt15__exception_ptr12__dest_thunkISt12future_errorEEvPv: // @_ZNSt15__exception_ptr12__dest_thunkISt12future_errorEEvPv
	.cfi_startproc
// %bb.0:
	ldr	x8, [x0]
	ldr	x1, [x8]
	br	x1
.Lfunc_end63:
	.size	_ZNSt15__exception_ptr12__dest_thunkISt12future_errorEEvPv, .Lfunc_end63-_ZNSt15__exception_ptr12__dest_thunkISt12future_errorEEvPv
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt12future_errorC2ESt10error_code,"axG",@progbits,_ZNSt12future_errorC2ESt10error_code,comdat
	.weak	_ZNSt12future_errorC2ESt10error_code // -- Begin function _ZNSt12future_errorC2ESt10error_code
	.p2align	2
	.type	_ZNSt12future_errorC2ESt10error_code,@function
_ZNSt12future_errorC2ESt10error_code:   // @_ZNSt12future_errorC2ESt10error_code
.Lfunc_begin25:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception25
// %bb.0:
	sub	sp, sp, #144
	.cfi_def_cfa_offset 144
	stp	x29, x30, [sp, #64]             // 16-byte Folded Spill
	str	x25, [sp, #80]                  // 8-byte Folded Spill
	stp	x24, x23, [sp, #96]             // 16-byte Folded Spill
	stp	x22, x21, [sp, #112]            // 16-byte Folded Spill
	stp	x20, x19, [sp, #128]            // 16-byte Folded Spill
	add	x29, sp, #64
	.cfi_def_cfa w29, 80
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -24
	.cfi_offset w22, -32
	.cfi_offset w23, -40
	.cfi_offset w24, -48
	.cfi_offset w25, -64
	.cfi_offset w30, -72
	.cfi_offset w29, -80
	.cfi_remember_state
	ldr	x8, [x2]
	mov	x21, x0
	mov	x0, x2
	mov	x19, x2
	mov	x20, x1
	ldr	x9, [x8, #32]
	mov	x8, sp
	blr	x9
.Ltmp374:
	adrp	x3, .L.str.17
	add	x3, x3, :lo12:.L.str.17
	mov	x0, sp
	mov	x1, xzr
	mov	x2, xzr
	mov	w4, #19                         // =0x13
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEmmPKcm
.Ltmp375:
// %bb.1:
	add	x8, sp, #32
	mov	x23, x0
	add	x22, x8, #16
	str	x22, [sp, #32]
	ldr	x1, [x23], #16
	cmp	x1, x23
	b.eq	.LBB64_3
// %bb.2:
	ldr	x8, [x0, #16]
	str	x1, [sp, #32]
	str	x8, [sp, #48]
	ldr	x24, [x0, #8]
	b	.LBB64_4
.LBB64_3:
	ldr	x24, [x0, #8]
	mov	x25, x0
	mov	x0, x22
	add	x2, x24, #1
	bl	memcpy
	mov	x0, x25
.LBB64_4:
	str	x24, [sp, #40]
	stp	x23, xzr, [x0]
	strb	wzr, [x0, #16]
.Ltmp377:
	add	x1, sp, #32
	mov	x0, x21
	bl	_ZNSt11logic_errorC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
.Ltmp378:
// %bb.5:
	ldr	x0, [sp, #32]
	cmp	x0, x22
	b.eq	.LBB64_7
// %bb.6:
	bl	_ZdlPv
.LBB64_7:
	ldr	x0, [sp]
	mov	x8, sp
	add	x8, x8, #16
	cmp	x0, x8
	b.eq	.LBB64_9
// %bb.8:
	bl	_ZdlPv
.LBB64_9:
	adrp	x8, _ZTVSt12future_error+16
	add	x8, x8, :lo12:_ZTVSt12future_error+16
	str	x8, [x21]
	stp	x20, x19, [x21, #16]
	.cfi_def_cfa wsp, 144
	ldp	x20, x19, [sp, #128]            // 16-byte Folded Reload
	ldr	x25, [sp, #80]                  // 8-byte Folded Reload
	ldp	x22, x21, [sp, #112]            // 16-byte Folded Reload
	ldp	x24, x23, [sp, #96]             // 16-byte Folded Reload
	ldp	x29, x30, [sp, #64]             // 16-byte Folded Reload
	add	sp, sp, #144
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w22
	.cfi_restore w23
	.cfi_restore w24
	.cfi_restore w25
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB64_10:
	.cfi_restore_state
.Ltmp379:
	ldr	x8, [sp, #32]
	mov	x19, x0
	cmp	x8, x22
	b.eq	.LBB64_13
// %bb.11:
	mov	x0, x8
	bl	_ZdlPv
	b	.LBB64_13
.LBB64_12:
.Ltmp376:
	mov	x19, x0
.LBB64_13:
	ldr	x0, [sp]
	mov	x8, sp
	add	x8, x8, #16
	cmp	x0, x8
	b.eq	.LBB64_15
// %bb.14:
	bl	_ZdlPv
.LBB64_15:
	mov	x0, x19
	bl	_Unwind_Resume
.Lfunc_end64:
	.size	_ZNSt12future_errorC2ESt10error_code, .Lfunc_end64-_ZNSt12future_errorC2ESt10error_code
	.cfi_endproc
	.section	.gcc_except_table._ZNSt12future_errorC2ESt10error_code,"aG",@progbits,_ZNSt12future_errorC2ESt10error_code,comdat
	.p2align	2, 0x0
GCC_except_table64:
.Lexception25:
	.byte	255                             // @LPStart Encoding = omit
	.byte	255                             // @TType Encoding = omit
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end25-.Lcst_begin25
.Lcst_begin25:
	.uleb128 .Lfunc_begin25-.Lfunc_begin25  // >> Call Site 1 <<
	.uleb128 .Ltmp374-.Lfunc_begin25        //   Call between .Lfunc_begin25 and .Ltmp374
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp374-.Lfunc_begin25        // >> Call Site 2 <<
	.uleb128 .Ltmp375-.Ltmp374              //   Call between .Ltmp374 and .Ltmp375
	.uleb128 .Ltmp376-.Lfunc_begin25        //     jumps to .Ltmp376
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp375-.Lfunc_begin25        // >> Call Site 3 <<
	.uleb128 .Ltmp377-.Ltmp375              //   Call between .Ltmp375 and .Ltmp377
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp377-.Lfunc_begin25        // >> Call Site 4 <<
	.uleb128 .Ltmp378-.Ltmp377              //   Call between .Ltmp377 and .Ltmp378
	.uleb128 .Ltmp379-.Lfunc_begin25        //     jumps to .Ltmp379
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp378-.Lfunc_begin25        // >> Call Site 5 <<
	.uleb128 .Lfunc_end64-.Ltmp378          //   Call between .Ltmp378 and .Lfunc_end64
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end25:
	.p2align	2, 0x0
                                        // -- End function
	.text
	.p2align	2                               // -- Begin function _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_5iEEEEiEEFvvEPS8_EEEEED0Ev
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_5iEEEEiEEFvvEPS8_EEEEED0Ev,@function
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_5iEEEEiEEFvvEPS8_EEEEED0Ev: // @"_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_5iEEEEiEEFvvEPS8_EEEEED0Ev"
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
.Lfunc_end65:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_5iEEEEiEEFvvEPS8_EEEEED0Ev, .Lfunc_end65-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_5iEEEEiEEFvvEPS8_EEEEED0Ev
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_5iEEEEiEEFvvEPS8_EEEEE6_M_runEv
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_5iEEEEiEEFvvEPS8_EEEEE6_M_runEv,@function
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_5iEEEEiEEFvvEPS8_EEEEE6_M_runEv: // @"_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_5iEEEEiEEFvvEPS8_EEEEE6_M_runEv"
	.cfi_startproc
// %bb.0:
	ldp	x1, x8, [x0, #16]
	ldr	x9, [x0, #8]
	add	x0, x9, x8, asr #1
	tbz	w8, #0, .LBB66_2
// %bb.1:
	ldr	x8, [x0]
	ldr	x1, [x8, x1]
.LBB66_2:
	br	x1
.Lfunc_end66:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_5iEEEEiEEFvvEPS8_EEEEE6_M_runEv, .Lfunc_end66-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_5iEEEEiEEFvvEPS8_EEEEE6_M_runEv
	.cfi_endproc
                                        // -- End function
	.section	.text._ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMSt6threadFvvEJPS3_EEvRS_OT_DpOT0_EUlvE_EERS8_ENUlvE_8__invokeEv,"axG",@progbits,_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMSt6threadFvvEJPS3_EEvRS_OT_DpOT0_EUlvE_EERS8_ENUlvE_8__invokeEv,comdat
	.weak	_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMSt6threadFvvEJPS3_EEvRS_OT_DpOT0_EUlvE_EERS8_ENUlvE_8__invokeEv // -- Begin function _ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMSt6threadFvvEJPS3_EEvRS_OT_DpOT0_EUlvE_EERS8_ENUlvE_8__invokeEv
	.p2align	2
	.type	_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMSt6threadFvvEJPS3_EEvRS_OT_DpOT0_EUlvE_EERS8_ENUlvE_8__invokeEv,@function
_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMSt6threadFvvEJPS3_EEvRS_OT_DpOT0_EUlvE_EERS8_ENUlvE_8__invokeEv: // @_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMSt6threadFvvEJPS3_EEvRS_OT_DpOT0_EUlvE_EERS8_ENUlvE_8__invokeEv
	.cfi_startproc
// %bb.0:
	adrp	x8, :gottprel:_ZSt15__once_callable
	ldr	x8, [x8, :gottprel_lo12:_ZSt15__once_callable]
	mrs	x9, TPIDR_EL0
	ldr	x8, [x9, x8]
	ldp	x9, x8, [x8]
	ldp	x1, x10, [x9]
	ldr	x8, [x8]
	add	x0, x8, x10, asr #1
	tbz	w10, #0, .LBB67_2
// %bb.1:
	ldr	x8, [x0]
	ldr	x1, [x8, x1]
.LBB67_2:
	br	x1
.Lfunc_end67:
	.size	_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMSt6threadFvvEJPS3_EEvRS_OT_DpOT0_EUlvE_EERS8_ENUlvE_8__invokeEv, .Lfunc_end67-_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMSt6threadFvvEJPS3_EEvRS_OT_DpOT0_EUlvE_EERS8_ENUlvE_8__invokeEv
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev,"axG",@progbits,_ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev,comdat
	.weak	_ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev // -- Begin function _ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev
	.p2align	2
	.type	_ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev,@function
_ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev: // @_ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev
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
	.cfi_remember_state
	ldr	x19, [x0, #8]
	cbz	x19, .LBB68_5
// %bb.1:
	add	x8, x19, #8
	ldar	x0, [x8]
	mov	x8, #4294967297                 // =0x100000001
	cmp	x0, x8
	b.ne	.LBB68_3
// %bb.2:
	ldr	x8, [x19]
	str	xzr, [x19, #8]
	mov	x0, x19
	ldr	x8, [x8, #16]
	blr	x8
	ldr	x8, [x19]
	ldr	x1, [x8, #24]
	mov	x0, x19
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	br	x1
.LBB68_3:
	.cfi_restore_state
	.cfi_remember_state
	adrp	x8, __libc_single_threaded
	ldrb	w8, [x8, :lo12:__libc_single_threaded]
	cbz	w8, .LBB68_6
// %bb.4:
	sub	w8, w0, #1
	str	w8, [x19, #8]
	cmp	w0, #1
	b.eq	.LBB68_7
.LBB68_5:
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB68_6:
	.cfi_restore_state
	add	x1, x19, #8
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_acq_rel
                                        // kill: def $w0 killed $w0 def $x0
	cmp	w0, #1
	b.ne	.LBB68_5
.LBB68_7:
	mov	x0, x19
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	b	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE24_M_release_last_use_coldEv
.Lfunc_end68:
	.size	_ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev, .Lfunc_end68-_ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev
	.cfi_endproc
                                        // -- End function
	.text
	.p2align	2                               // -- Begin function _ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev
	.type	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev,@function
_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev: // @"_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev"
	.cfi_startproc
// %bb.0:
	b	_ZdlPv
.Lfunc_end69:
	.size	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev, .Lfunc_end69-_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv
	.type	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv,@function
_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv: // @"_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv"
	.cfi_startproc
// %bb.0:
	add	x0, x0, #16
	b	_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiED2Ev
.Lfunc_end70:
	.size	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv, .Lfunc_end70-_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv
	.type	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv,@function
_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv: // @"_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv"
	.cfi_startproc
// %bb.0:
	b	_ZdlPv
.Lfunc_end71:
	.size	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv, .Lfunc_end71-_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info
	.type	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info,@function
_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info: // @"_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info"
	.cfi_startproc
// %bb.0:
	adrp	x8, _ZZNSt19_Sp_make_shared_tag5_S_tiEvE5__tag
	add	x8, x8, :lo12:_ZZNSt19_Sp_make_shared_tag5_S_tiEvE5__tag
	add	x0, x0, #16
	cmp	x1, x8
	b.eq	.LBB72_5
// %bb.1:
	ldr	x8, [x1, #8]
	adrp	x9, _ZTSSt19_Sp_make_shared_tag
	add	x9, x9, :lo12:_ZTSSt19_Sp_make_shared_tag
	cmp	x8, x9
	b.eq	.LBB72_5
// %bb.2:
	ldrb	w9, [x8]
	cmp	w9, #42
	b.eq	.LBB72_4
// %bb.3:
	stp	x29, x30, [sp, #-32]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 32
	str	x19, [sp, #16]                  // 8-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 32
	.cfi_offset w19, -16
	.cfi_offset w30, -24
	.cfi_offset w29, -32
	adrp	x1, _ZTSSt19_Sp_make_shared_tag
	add	x1, x1, :lo12:_ZTSSt19_Sp_make_shared_tag
	mov	x19, x0
	mov	x0, x8
	bl	strcmp
	mov	w8, w0
	mov	x0, x19
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	cbz	w8, .LBB72_5
.LBB72_4:
	mov	x0, xzr
.LBB72_5:
	ret
.Lfunc_end72:
	.size	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info, .Lfunc_end72-_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiE6_M_runEv
	.type	_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiE6_M_runEv,@function
_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiE6_M_runEv: // @"_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiE6_M_runEv"
.Lfunc_begin26:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception26
// %bb.0:
	sub	sp, sp, #96
	.cfi_def_cfa_offset 96
	stp	x29, x30, [sp, #48]             // 16-byte Folded Spill
	stp	x22, x21, [sp, #64]             // 16-byte Folded Spill
	stp	x20, x19, [sp, #80]             // 16-byte Folded Spill
	add	x29, sp, #48
	.cfi_def_cfa w29, 48
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -24
	.cfi_offset w22, -32
	.cfi_offset w30, -40
	.cfi_offset w29, -48
	.cfi_remember_state
	add	x22, x0, #48
	add	x9, x0, #56
	mov	x19, x0
	adrp	x8, _ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEEE9_M_invokeERKSt9_Any_data
	add	x8, x8, :lo12:_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEEE9_M_invokeERKSt9_Any_data
	stp	x22, x9, [sp, #16]
	adrp	x9, _ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEEE10_M_managerERSt9_Any_dataRKSI_St18_Manager_operation
	add	x9, x9, :lo12:_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEEE10_M_managerERSt9_Any_dataRKSI_St18_Manager_operation
	stp	x9, x8, [sp, #32]
.Ltmp380:
	add	x1, sp, #16
	mov	w2, wzr
	bl	_ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb
.Ltmp381:
// %bb.1:
	ldr	x8, [sp, #32]
	cbz	x8, .LBB73_3
// %bb.2:
.Ltmp401:
	add	x0, sp, #16
	add	x1, sp, #16
	mov	w2, #3                          // =0x3
	blr	x8
.Ltmp402:
.LBB73_3:
	.cfi_def_cfa wsp, 96
	ldp	x20, x19, [sp, #80]             // 16-byte Folded Reload
	ldp	x22, x21, [sp, #64]             // 16-byte Folded Reload
	ldp	x29, x30, [sp, #48]             // 16-byte Folded Reload
	add	sp, sp, #96
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w22
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB73_4:
	.cfi_restore_state
.Ltmp403:
	bl	__clang_call_terminate
.LBB73_5:
.Ltmp382:
	ldr	x8, [sp, #32]
	mov	x21, x1
	mov	x20, x0
	cbz	x8, .LBB73_7
// %bb.6:
.Ltmp383:
	add	x0, sp, #16
	add	x1, sp, #16
	mov	w2, #3                          // =0x3
	blr	x8
.Ltmp384:
.LBB73_7:
	cmp	w21, #1
	b.ne	.LBB73_23
// %bb.8:
	mov	x0, x20
	bl	__cxa_begin_catch
	ldr	x8, [x22]
	cbz	x8, .LBB73_13
// %bb.9:
	str	xzr, [x19, #48]
	str	x8, [sp, #8]
.Ltmp386:
	add	x1, sp, #8
	mov	x0, x19
	bl	_ZNSt13__future_base13_State_baseV216_M_break_promiseESt10unique_ptrINS_12_Result_baseENS2_8_DeleterEE
.Ltmp387:
// %bb.10:
	ldr	x0, [sp, #8]
	cbz	x0, .LBB73_12
// %bb.11:
	ldr	x8, [x0]
	ldr	x8, [x8]
.Ltmp392:
	blr	x8
.Ltmp393:
.LBB73_12:
	str	xzr, [sp, #8]
.LBB73_13:
.Ltmp395:
	bl	__cxa_rethrow
.Ltmp396:
// %bb.14:
.LBB73_15:
.Ltmp394:
	bl	__clang_call_terminate
.LBB73_16:
.Ltmp388:
	ldr	x8, [sp, #8]
	mov	x20, x0
	cbz	x8, .LBB73_18
// %bb.17:
	ldr	x9, [x8]
	ldr	x9, [x9]
.Ltmp389:
	mov	x0, x8
	blr	x9
.Ltmp390:
.LBB73_18:
	str	xzr, [sp, #8]
	b	.LBB73_22
.LBB73_19:
.Ltmp391:
	bl	__clang_call_terminate
.LBB73_20:
.Ltmp385:
	bl	__clang_call_terminate
.LBB73_21:
.Ltmp397:
	mov	x20, x0
.LBB73_22:
.Ltmp398:
	bl	__cxa_end_catch
.Ltmp399:
.LBB73_23:
	mov	x0, x20
	bl	_Unwind_Resume
.LBB73_24:
.Ltmp400:
	bl	__clang_call_terminate
.Lfunc_end73:
	.size	_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiE6_M_runEv, .Lfunc_end73-_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiE6_M_runEv
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table73:
.Lexception26:
	.byte	255                             // @LPStart Encoding = omit
	.byte	156                             // @TType Encoding = indirect pcrel sdata8
	.uleb128 .Lttbase18-.Lttbaseref18
.Lttbaseref18:
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end26-.Lcst_begin26
.Lcst_begin26:
	.uleb128 .Ltmp380-.Lfunc_begin26        // >> Call Site 1 <<
	.uleb128 .Ltmp381-.Ltmp380              //   Call between .Ltmp380 and .Ltmp381
	.uleb128 .Ltmp382-.Lfunc_begin26        //     jumps to .Ltmp382
	.byte	3                               //   On action: 2
	.uleb128 .Ltmp401-.Lfunc_begin26        // >> Call Site 2 <<
	.uleb128 .Ltmp402-.Ltmp401              //   Call between .Ltmp401 and .Ltmp402
	.uleb128 .Ltmp403-.Lfunc_begin26        //     jumps to .Ltmp403
	.byte	5                               //   On action: 3
	.uleb128 .Ltmp383-.Lfunc_begin26        // >> Call Site 3 <<
	.uleb128 .Ltmp384-.Ltmp383              //   Call between .Ltmp383 and .Ltmp384
	.uleb128 .Ltmp385-.Lfunc_begin26        //     jumps to .Ltmp385
	.byte	5                               //   On action: 3
	.uleb128 .Ltmp384-.Lfunc_begin26        // >> Call Site 4 <<
	.uleb128 .Ltmp386-.Ltmp384              //   Call between .Ltmp384 and .Ltmp386
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp386-.Lfunc_begin26        // >> Call Site 5 <<
	.uleb128 .Ltmp387-.Ltmp386              //   Call between .Ltmp386 and .Ltmp387
	.uleb128 .Ltmp388-.Lfunc_begin26        //     jumps to .Ltmp388
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp392-.Lfunc_begin26        // >> Call Site 6 <<
	.uleb128 .Ltmp393-.Ltmp392              //   Call between .Ltmp392 and .Ltmp393
	.uleb128 .Ltmp394-.Lfunc_begin26        //     jumps to .Ltmp394
	.byte	5                               //   On action: 3
	.uleb128 .Ltmp395-.Lfunc_begin26        // >> Call Site 7 <<
	.uleb128 .Ltmp396-.Ltmp395              //   Call between .Ltmp395 and .Ltmp396
	.uleb128 .Ltmp397-.Lfunc_begin26        //     jumps to .Ltmp397
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp389-.Lfunc_begin26        // >> Call Site 8 <<
	.uleb128 .Ltmp390-.Ltmp389              //   Call between .Ltmp389 and .Ltmp390
	.uleb128 .Ltmp391-.Lfunc_begin26        //     jumps to .Ltmp391
	.byte	5                               //   On action: 3
	.uleb128 .Ltmp398-.Lfunc_begin26        // >> Call Site 9 <<
	.uleb128 .Ltmp399-.Ltmp398              //   Call between .Ltmp398 and .Ltmp399
	.uleb128 .Ltmp400-.Lfunc_begin26        //     jumps to .Ltmp400
	.byte	5                               //   On action: 3
	.uleb128 .Ltmp399-.Lfunc_begin26        // >> Call Site 10 <<
	.uleb128 .Lfunc_end73-.Ltmp399          //   Call between .Ltmp399 and .Lfunc_end73
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end26:
	.byte	0                               // >> Action Record 1 <<
                                        //   Cleanup
	.byte	0                               //   No further actions
	.byte	1                               // >> Action Record 2 <<
                                        //   Catch TypeInfo 1
	.byte	125                             //   Continue to action 1
	.byte	2                               // >> Action Record 3 <<
                                        //   Catch TypeInfo 2
	.byte	0                               //   No further actions
	.p2align	2, 0x0
                                        // >> Catch TypeInfos <<
	.xword	0                               // TypeInfo 2
.Ltmp466:                               // TypeInfo 1
	.xword	.L_ZTIN10__cxxabiv115__forced_unwindE.DW.stub-.Ltmp466
.Lttbase18:
	.p2align	2, 0x0
                                        // -- End function
	.text
	.p2align	2                               // -- Begin function _ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiED2Ev
	.type	_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiED2Ev,@function
_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiED2Ev: // @"_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiED2Ev"
.Lfunc_begin27:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception27
// %bb.0:
	stp	x29, x30, [sp, #-32]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 32
	str	x19, [sp, #16]                  // 8-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 32
	.cfi_offset w19, -16
	.cfi_offset w30, -24
	.cfi_offset w29, -32
	.cfi_remember_state
	mov	x19, x0
	ldr	x8, [x0, #32]!
	cbz	x8, .LBB74_2
// %bb.1:
.Ltmp404:
	bl	_ZNSt6thread4joinEv
.Ltmp405:
.LBB74_2:
	ldr	x0, [x19, #48]
	cbz	x0, .LBB74_4
// %bb.3:
	ldr	x8, [x0]
	ldr	x8, [x8]
.Ltmp407:
	blr	x8
.Ltmp408:
.LBB74_4:
	ldr	x8, [x19, #32]
	adrp	x9, _ZTVNSt13__future_base21_Async_state_commonV2E+16
	add	x9, x9, :lo12:_ZTVNSt13__future_base21_Async_state_commonV2E+16
	str	xzr, [x19, #48]
	str	x9, [x19]
	cbnz	x8, .LBB74_8
// %bb.5:
	ldr	x0, [x19, #8]
	adrp	x8, _ZTVNSt13__future_base13_State_baseV2E+16
	add	x8, x8, :lo12:_ZTVNSt13__future_base13_State_baseV2E+16
	str	x8, [x19]
	cbz	x0, .LBB74_7
// %bb.6:
	ldr	x8, [x0]
	ldr	x8, [x8]
.Ltmp410:
	blr	x8
.Ltmp411:
.LBB74_7:
	str	xzr, [x19, #8]
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB74_8:
	.cfi_restore_state
	bl	_ZSt9terminatev
.LBB74_9:
.Ltmp412:
	bl	__clang_call_terminate
.LBB74_10:
.Ltmp409:
	bl	__clang_call_terminate
.LBB74_11:
.Ltmp406:
	bl	__clang_call_terminate
.Lfunc_end74:
	.size	_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiED2Ev, .Lfunc_end74-_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiED2Ev
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table74:
.Lexception27:
	.byte	255                             // @LPStart Encoding = omit
	.byte	156                             // @TType Encoding = indirect pcrel sdata8
	.uleb128 .Lttbase19-.Lttbaseref19
.Lttbaseref19:
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end27-.Lcst_begin27
.Lcst_begin27:
	.uleb128 .Ltmp404-.Lfunc_begin27        // >> Call Site 1 <<
	.uleb128 .Ltmp405-.Ltmp404              //   Call between .Ltmp404 and .Ltmp405
	.uleb128 .Ltmp406-.Lfunc_begin27        //     jumps to .Ltmp406
	.byte	1                               //   On action: 1
	.uleb128 .Ltmp407-.Lfunc_begin27        // >> Call Site 2 <<
	.uleb128 .Ltmp408-.Ltmp407              //   Call between .Ltmp407 and .Ltmp408
	.uleb128 .Ltmp409-.Lfunc_begin27        //     jumps to .Ltmp409
	.byte	1                               //   On action: 1
	.uleb128 .Ltmp410-.Lfunc_begin27        // >> Call Site 3 <<
	.uleb128 .Ltmp411-.Ltmp410              //   Call between .Ltmp410 and .Ltmp411
	.uleb128 .Ltmp412-.Lfunc_begin27        //     jumps to .Ltmp412
	.byte	1                               //   On action: 1
	.uleb128 .Ltmp411-.Lfunc_begin27        // >> Call Site 4 <<
	.uleb128 .Lfunc_end74-.Ltmp411          //   Call between .Ltmp411 and .Lfunc_end74
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end27:
	.byte	1                               // >> Action Record 1 <<
                                        //   Catch TypeInfo 1
	.byte	0                               //   No further actions
	.p2align	2, 0x0
                                        // >> Catch TypeInfos <<
	.xword	0                               // TypeInfo 1
.Lttbase19:
	.p2align	2, 0x0
                                        // -- End function
	.text
	.p2align	2                               // -- Begin function _ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiED0Ev
	.type	_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiED0Ev,@function
_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiED0Ev: // @"_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiED0Ev"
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
	bl	_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiED2Ev
	mov	x0, x19
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	b	_ZdlPv
.Lfunc_end75:
	.size	_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiED0Ev, .Lfunc_end75-_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiED0Ev
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEEE9_M_invokeERKSt9_Any_data
	.type	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEEE9_M_invokeERKSt9_Any_data,@function
_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEEE9_M_invokeERKSt9_Any_data: // @"_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEEE9_M_invokeERKSt9_Any_data"
.Lfunc_begin28:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception28
// %bb.0:
	sub	sp, sp, #80
	.cfi_def_cfa_offset 80
	stp	x29, x30, [sp, #16]             // 16-byte Folded Spill
	str	x23, [sp, #32]                  // 8-byte Folded Spill
	stp	x22, x21, [sp, #48]             // 16-byte Folded Spill
	stp	x20, x19, [sp, #64]             // 16-byte Folded Spill
	add	x29, sp, #16
	.cfi_def_cfa w29, 64
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -24
	.cfi_offset w22, -32
	.cfi_offset w23, -48
	.cfi_offset w30, -56
	.cfi_offset w29, -64
	.cfi_remember_state
	mov	x20, x0
	mov	w0, #16                         // =0x10
	mov	x19, x8
	bl	__cxa_allocate_exception
	mov	x22, x0
.Ltmp413:
	adrp	x1, .L.str.18
	add	x1, x1, :lo12:.L.str.18
	bl	_ZNSt13runtime_errorC1EPKc
.Ltmp414:
// %bb.1:
.Ltmp416:
	adrp	x1, _ZTISt13runtime_error
	add	x1, x1, :lo12:_ZTISt13runtime_error
	adrp	x2, _ZNSt13runtime_errorD1Ev
	add	x2, x2, :lo12:_ZNSt13runtime_errorD1Ev
	mov	x0, x22
	bl	__cxa_throw
.Ltmp417:
// %bb.2:
.LBB76_3:
.Ltmp418:
	mov	x21, x1
	b	.LBB76_5
.LBB76_4:
.Ltmp415:
	mov	x23, x0
	mov	x0, x22
	mov	x21, x1
	bl	__cxa_free_exception
	mov	x0, x23
.LBB76_5:
	bl	__cxa_begin_catch
	cmp	w21, #2
	b.eq	.LBB76_10
// %bb.6:
	add	x8, sp, #8
	bl	_ZSt17current_exceptionv
	ldr	x8, [x20]
	ldr	x10, [sp, #8]
	ldr	x8, [x8]
	str	xzr, [sp, #8]
	ldr	x9, [x8, #8]
	str	x10, [x8, #8]
	str	x9, [x29, #24]
	cbz	x9, .LBB76_9
// %bb.7:
	add	x0, x29, #24
	bl	_ZNSt15__exception_ptr13exception_ptr10_M_releaseEv
	ldr	x8, [sp, #8]
	cbz	x8, .LBB76_9
// %bb.8:
	add	x0, sp, #8
	bl	_ZNSt15__exception_ptr13exception_ptr10_M_releaseEv
.LBB76_9:
	bl	__cxa_end_catch
	ldr	x8, [x20]
	ldr	x9, [x8]
	str	xzr, [x8]
	str	x9, [x19]
	.cfi_def_cfa wsp, 80
	ldp	x20, x19, [sp, #64]             // 16-byte Folded Reload
	ldr	x23, [sp, #32]                  // 8-byte Folded Reload
	ldp	x22, x21, [sp, #48]             // 16-byte Folded Reload
	ldp	x29, x30, [sp, #16]             // 16-byte Folded Reload
	add	sp, sp, #80
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w22
	.cfi_restore w23
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB76_10:
	.cfi_restore_state
.Ltmp419:
	bl	__cxa_rethrow
.Ltmp420:
// %bb.11:
.LBB76_12:
.Ltmp421:
	mov	x19, x0
.Ltmp422:
	bl	__cxa_end_catch
.Ltmp423:
// %bb.13:
	mov	x0, x19
	bl	_Unwind_Resume
.LBB76_14:
.Ltmp424:
	bl	__clang_call_terminate
.Lfunc_end76:
	.size	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEEE9_M_invokeERKSt9_Any_data, .Lfunc_end76-_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEEE9_M_invokeERKSt9_Any_data
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table76:
.Lexception28:
	.byte	255                             // @LPStart Encoding = omit
	.byte	156                             // @TType Encoding = indirect pcrel sdata8
	.uleb128 .Lttbase20-.Lttbaseref20
.Lttbaseref20:
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end28-.Lcst_begin28
.Lcst_begin28:
	.uleb128 .Ltmp413-.Lfunc_begin28        // >> Call Site 1 <<
	.uleb128 .Ltmp414-.Ltmp413              //   Call between .Ltmp413 and .Ltmp414
	.uleb128 .Ltmp415-.Lfunc_begin28        //     jumps to .Ltmp415
	.byte	3                               //   On action: 2
	.uleb128 .Ltmp416-.Lfunc_begin28        // >> Call Site 2 <<
	.uleb128 .Ltmp417-.Ltmp416              //   Call between .Ltmp416 and .Ltmp417
	.uleb128 .Ltmp418-.Lfunc_begin28        //     jumps to .Ltmp418
	.byte	3                               //   On action: 2
	.uleb128 .Ltmp417-.Lfunc_begin28        // >> Call Site 3 <<
	.uleb128 .Ltmp419-.Ltmp417              //   Call between .Ltmp417 and .Ltmp419
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp419-.Lfunc_begin28        // >> Call Site 4 <<
	.uleb128 .Ltmp420-.Ltmp419              //   Call between .Ltmp419 and .Ltmp420
	.uleb128 .Ltmp421-.Lfunc_begin28        //     jumps to .Ltmp421
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp422-.Lfunc_begin28        // >> Call Site 5 <<
	.uleb128 .Ltmp423-.Ltmp422              //   Call between .Ltmp422 and .Ltmp423
	.uleb128 .Ltmp424-.Lfunc_begin28        //     jumps to .Ltmp424
	.byte	1                               //   On action: 1
	.uleb128 .Ltmp423-.Lfunc_begin28        // >> Call Site 6 <<
	.uleb128 .Lfunc_end76-.Ltmp423          //   Call between .Ltmp423 and .Lfunc_end76
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end28:
	.byte	1                               // >> Action Record 1 <<
                                        //   Catch TypeInfo 1
	.byte	0                               //   No further actions
	.byte	2                               // >> Action Record 2 <<
                                        //   Catch TypeInfo 2
	.byte	125                             //   Continue to action 1
	.p2align	2, 0x0
                                        // >> Catch TypeInfos <<
.Ltmp467:                               // TypeInfo 2
	.xword	.L_ZTIN10__cxxabiv115__forced_unwindE.DW.stub-.Ltmp467
	.xword	0                               // TypeInfo 1
.Lttbase20:
	.p2align	2, 0x0
                                        // -- End function
	.text
	.p2align	2                               // -- Begin function _ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEEE10_M_managerERSt9_Any_dataRKSI_St18_Manager_operation
	.type	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEEE10_M_managerERSt9_Any_dataRKSI_St18_Manager_operation,@function
_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEEE10_M_managerERSt9_Any_dataRKSI_St18_Manager_operation: // @"_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEEE10_M_managerERSt9_Any_dataRKSI_St18_Manager_operation"
	.cfi_startproc
// %bb.0:
	cmp	w2, #2
	b.eq	.LBB77_5
// %bb.1:
	cmp	w2, #1
	b.eq	.LBB77_4
// %bb.2:
	cbnz	w2, .LBB77_6
// %bb.3:
	adrp	x8, _ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEE
	add	x8, x8, :lo12:_ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEE
	str	x8, [x0]
	mov	w0, wzr
	ret
.LBB77_4:
	str	x1, [x0]
	mov	w0, wzr
	ret
.LBB77_5:
	ldr	q0, [x1]
	str	q0, [x0]
.LBB77_6:
	mov	w0, wzr
	ret
.Lfunc_end77:
	.size	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEEE10_M_managerERSt9_Any_dataRKSI_St18_Manager_operation, .Lfunc_end77-_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEEE10_M_managerERSt9_Any_dataRKSI_St18_Manager_operation
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_6EEEEiEEFvvEPS8_EEEEED0Ev
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_6EEEEiEEFvvEPS8_EEEEED0Ev,@function
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_6EEEEiEEFvvEPS8_EEEEED0Ev: // @"_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_6EEEEiEEFvvEPS8_EEEEED0Ev"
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
.Lfunc_end78:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_6EEEEiEEFvvEPS8_EEEEED0Ev, .Lfunc_end78-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_6EEEEiEEFvvEPS8_EEEEED0Ev
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_6EEEEiEEFvvEPS8_EEEEE6_M_runEv
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_6EEEEiEEFvvEPS8_EEEEE6_M_runEv,@function
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_6EEEEiEEFvvEPS8_EEEEE6_M_runEv: // @"_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_6EEEEiEEFvvEPS8_EEEEE6_M_runEv"
	.cfi_startproc
// %bb.0:
	ldp	x1, x8, [x0, #16]
	ldr	x9, [x0, #8]
	add	x0, x9, x8, asr #1
	tbz	w8, #0, .LBB79_2
// %bb.1:
	ldr	x8, [x0]
	ldr	x1, [x8, x1]
.LBB79_2:
	br	x1
.Lfunc_end79:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_6EEEEiEEFvvEPS8_EEEEE6_M_runEv, .Lfunc_end79-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_6EEEEiEEFvvEPS8_EEEEE6_M_runEv
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNKSt14__basic_futureIiE13_M_get_resultEv,"axG",@progbits,_ZNKSt14__basic_futureIiE13_M_get_resultEv,comdat
	.weak	_ZNKSt14__basic_futureIiE13_M_get_resultEv // -- Begin function _ZNKSt14__basic_futureIiE13_M_get_resultEv
	.p2align	2
	.type	_ZNKSt14__basic_futureIiE13_M_get_resultEv,@function
_ZNKSt14__basic_futureIiE13_M_get_resultEv: // @_ZNKSt14__basic_futureIiE13_M_get_resultEv
.Lfunc_begin29:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception29
// %bb.0:
	stp	x29, x30, [sp, #-48]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 48
	str	x21, [sp, #16]                  // 8-byte Folded Spill
	stp	x20, x19, [sp, #32]             // 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 48
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -32
	.cfi_offset w30, -40
	.cfi_offset w29, -48
	.cfi_remember_state
	ldr	x19, [x0]
	cbz	x19, .LBB80_6
// %bb.1:
	mov	x20, x19
	mov	x0, x19
	ldr	x8, [x20], #16
	ldr	x8, [x8, #16]
	blr	x8
	ldar	w8, [x20]
.LBB80_2:                               // =>This Inner Loop Header: Depth=1
	and	w21, w8, #0x7fffffff
	cmp	w21, #1
	b.eq	.LBB80_4
// %bb.3:                               //   in Loop: Header=BB80_2 Depth=1
	mov	w0, #-2147483648                // =0x80000000
	mov	x1, x20
	bl	__aarch64_ldset4_relax
	orr	w2, w21, #0x80000000
	mov	x0, x20
	mov	x1, x20
	mov	w3, wzr
	mov	x4, xzr
	mov	x5, xzr
	bl	_ZNSt28__atomic_futex_unsigned_base19_M_futex_wait_untilEPjjbNSt6chrono8durationIlSt5ratioILl1ELl1EEEENS2_IlS3_ILl1ELl1000000000EEEE
	ldar	w8, [x20]
	tbnz	w0, #0, .LBB80_2
.LBB80_4:
	ldr	x0, [x19, #8]
	ldr	x8, [x0, #8]
	cbnz	x8, .LBB80_7
// %bb.5:
	.cfi_def_cfa wsp, 48
	ldp	x20, x19, [sp, #32]             // 16-byte Folded Reload
	ldr	x21, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #48             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB80_6:
	.cfi_restore_state
	mov	w0, #3                          // =0x3
	bl	_ZSt20__throw_future_errori
.LBB80_7:
	add	x0, x29, #24
	str	x8, [x29, #24]
	bl	_ZNSt15__exception_ptr13exception_ptr9_M_addrefEv
.Ltmp425:
	add	x0, x29, #24
	bl	_ZSt17rethrow_exceptionNSt15__exception_ptr13exception_ptrE
.Ltmp426:
// %bb.8:
.LBB80_9:
.Ltmp427:
	ldr	x8, [x29, #24]
	mov	x19, x0
	cbz	x8, .LBB80_11
// %bb.10:
	add	x0, x29, #24
	bl	_ZNSt15__exception_ptr13exception_ptr10_M_releaseEv
.LBB80_11:
	mov	x0, x19
	bl	_Unwind_Resume
.Lfunc_end80:
	.size	_ZNKSt14__basic_futureIiE13_M_get_resultEv, .Lfunc_end80-_ZNKSt14__basic_futureIiE13_M_get_resultEv
	.cfi_endproc
	.section	.gcc_except_table._ZNKSt14__basic_futureIiE13_M_get_resultEv,"aG",@progbits,_ZNKSt14__basic_futureIiE13_M_get_resultEv,comdat
	.p2align	2, 0x0
GCC_except_table80:
.Lexception29:
	.byte	255                             // @LPStart Encoding = omit
	.byte	255                             // @TType Encoding = omit
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end29-.Lcst_begin29
.Lcst_begin29:
	.uleb128 .Lfunc_begin29-.Lfunc_begin29  // >> Call Site 1 <<
	.uleb128 .Ltmp425-.Lfunc_begin29        //   Call between .Lfunc_begin29 and .Ltmp425
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp425-.Lfunc_begin29        // >> Call Site 2 <<
	.uleb128 .Ltmp426-.Ltmp425              //   Call between .Ltmp425 and .Ltmp426
	.uleb128 .Ltmp427-.Lfunc_begin29        //     jumps to .Ltmp427
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp426-.Lfunc_begin29        // >> Call Site 3 <<
	.uleb128 .Lfunc_end80-.Ltmp426          //   Call between .Ltmp426 and .Lfunc_end80
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end29:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZNSt14__basic_futureIiE6_ResetD2Ev,"axG",@progbits,_ZNSt14__basic_futureIiE6_ResetD2Ev,comdat
	.weak	_ZNSt14__basic_futureIiE6_ResetD2Ev // -- Begin function _ZNSt14__basic_futureIiE6_ResetD2Ev
	.p2align	2
	.type	_ZNSt14__basic_futureIiE6_ResetD2Ev,@function
_ZNSt14__basic_futureIiE6_ResetD2Ev:    // @_ZNSt14__basic_futureIiE6_ResetD2Ev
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
	.cfi_remember_state
	ldr	x8, [x0]
	ldr	x19, [x8, #8]
	stp	xzr, xzr, [x8]
	cbz	x19, .LBB81_5
// %bb.1:
	add	x8, x19, #8
	ldar	x0, [x8]
	mov	x8, #4294967297                 // =0x100000001
	cmp	x0, x8
	b.ne	.LBB81_3
// %bb.2:
	ldr	x8, [x19]
	str	xzr, [x19, #8]
	mov	x0, x19
	ldr	x8, [x8, #16]
	blr	x8
	ldr	x8, [x19]
	ldr	x1, [x8, #24]
	mov	x0, x19
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	br	x1
.LBB81_3:
	.cfi_restore_state
	.cfi_remember_state
	adrp	x8, __libc_single_threaded
	ldrb	w8, [x8, :lo12:__libc_single_threaded]
	cbz	w8, .LBB81_6
// %bb.4:
	sub	w8, w0, #1
	str	w8, [x19, #8]
	cmp	w0, #1
	b.eq	.LBB81_7
.LBB81_5:
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB81_6:
	.cfi_restore_state
	add	x1, x19, #8
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_acq_rel
                                        // kill: def $w0 killed $w0 def $x0
	cmp	w0, #1
	b.ne	.LBB81_5
.LBB81_7:
	mov	x0, x19
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	b	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE24_M_release_last_use_coldEv
.Lfunc_end81:
	.size	_ZNSt14__basic_futureIiE6_ResetD2Ev, .Lfunc_end81-_ZNSt14__basic_futureIiE6_ResetD2Ev
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EED2Ev,"axG",@progbits,_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EED2Ev,comdat
	.weak	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EED2Ev // -- Begin function _ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EED2Ev
	.p2align	2
	.type	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EED2Ev,@function
_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EED2Ev: // @_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EED2Ev
	.cfi_startproc
// %bb.0:
	ret
.Lfunc_end82:
	.size	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EED2Ev, .Lfunc_end82-_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EED2Ev
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev,"axG",@progbits,_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev,comdat
	.weak	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev // -- Begin function _ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev
	.p2align	2
	.type	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev,@function
_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev: // @_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev
	.cfi_startproc
// %bb.0:
	b	_ZdlPv
.Lfunc_end83:
	.size	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev, .Lfunc_end83-_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv,"axG",@progbits,_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv,comdat
	.weak	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv // -- Begin function _ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv
	.p2align	2
	.type	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv,@function
_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv: // @_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv
	.cfi_startproc
// %bb.0:
	ldr	x8, [x0, #16]!
	ldr	x1, [x8]
	br	x1
.Lfunc_end84:
	.size	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv, .Lfunc_end84-_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv,"axG",@progbits,_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv,comdat
	.weak	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv // -- Begin function _ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv
	.p2align	2
	.type	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv,@function
_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv: // @_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv
	.cfi_startproc
// %bb.0:
	b	_ZdlPv
.Lfunc_end85:
	.size	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv, .Lfunc_end85-_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info,"axG",@progbits,_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info,comdat
	.weak	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info // -- Begin function _ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info
	.p2align	2
	.type	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info,@function
_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info: // @_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info
	.cfi_startproc
// %bb.0:
	adrp	x8, _ZZNSt19_Sp_make_shared_tag5_S_tiEvE5__tag
	add	x8, x8, :lo12:_ZZNSt19_Sp_make_shared_tag5_S_tiEvE5__tag
	add	x0, x0, #16
	cmp	x1, x8
	b.eq	.LBB86_5
// %bb.1:
	ldr	x8, [x1, #8]
	adrp	x9, _ZTSSt19_Sp_make_shared_tag
	add	x9, x9, :lo12:_ZTSSt19_Sp_make_shared_tag
	cmp	x8, x9
	b.eq	.LBB86_5
// %bb.2:
	ldrb	w9, [x8]
	cmp	w9, #42
	b.eq	.LBB86_4
// %bb.3:
	stp	x29, x30, [sp, #-32]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 32
	str	x19, [sp, #16]                  // 8-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 32
	.cfi_offset w19, -16
	.cfi_offset w30, -24
	.cfi_offset w29, -32
	adrp	x1, _ZTSSt19_Sp_make_shared_tag
	add	x1, x1, :lo12:_ZTSSt19_Sp_make_shared_tag
	mov	x19, x0
	mov	x0, x8
	bl	strcmp
	mov	w8, w0
	mov	x0, x19
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	cbz	w8, .LBB86_5
.LBB86_4:
	mov	x0, xzr
.LBB86_5:
	ret
.Lfunc_end86:
	.size	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info, .Lfunc_end86-_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info
	.cfi_endproc
                                        // -- End function
	.text
	.p2align	2                               // -- Begin function _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_7EEEEED0Ev
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_7EEEEED0Ev,@function
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_7EEEEED0Ev: // @"_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_7EEEEED0Ev"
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
.Lfunc_end87:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_7EEEEED0Ev, .Lfunc_end87-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_7EEEEED0Ev
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_7EEEEE6_M_runEv
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_7EEEEE6_M_runEv,@function
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_7EEEEE6_M_runEv: // @"_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_7EEEEE6_M_runEv"
	.cfi_startproc
// %bb.0:
	stp	x29, x30, [sp, #-48]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 48
	str	x21, [sp, #16]                  // 8-byte Folded Spill
	stp	x20, x19, [sp, #32]             // 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 48
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -32
	.cfi_offset w30, -40
	.cfi_offset w29, -48
	.cfi_remember_state
	mrs	x20, TPIDR_EL0
	add	x8, x20, :tprel_hi12:__tls_guard
	add	x8, x8, :tprel_lo12_nc:__tls_guard
	ldrb	w9, [x8]
	cbz	w9, .LBB88_2
.LBB88_1:
	add	x8, x20, :tprel_hi12:loud
	ldr	x0, [x0, #8]
	mov	w9, #3                          // =0x3
	add	x8, x8, :tprel_lo12_nc:loud
	mov	w10, #5                         // =0x5
	add	x1, x29, #28
	str	w9, [x8]
	str	w10, [x29, #28]
	bl	_ZNSt7promiseIiE24set_value_at_thread_exitEOi
	.cfi_def_cfa wsp, 48
	ldp	x20, x19, [sp, #32]             // 16-byte Folded Reload
	ldr	x21, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #48             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB88_2:
	.cfi_restore_state
	mov	w9, #1                          // =0x1
	add	x10, x20, :tprel_hi12:_Z4textB5cxx11
	adrp	x19, __dso_handle
	add	x19, x19, :lo12:__dso_handle
	strb	w9, [x8]
	add	x1, x10, :tprel_lo12_nc:_Z4textB5cxx11
	mov	w8, #29811                      // =0x7473
	mov	x9, x1
	mov	w11, #116                       // =0x74
	movk	w8, #29281, lsl #16
	mov	x21, x0
	mov	x2, x19
	str	w8, [x9, #16]!
	mov	w8, #5                          // =0x5
	stp	x9, x8, [x1]
	adrp	x8, _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev
	add	x8, x8, :lo12:_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev
	mov	x0, x8
	strh	w11, [x1, #20]
	bl	__cxa_thread_atexit
	add	x8, x20, :tprel_hi12:loud
	adrp	x0, _ZN4LoudD2Ev
	add	x0, x0, :lo12:_ZN4LoudD2Ev
	add	x1, x8, :tprel_lo12_nc:loud
	mov	x2, x19
	bl	__cxa_thread_atexit
	mov	x0, x21
	b	.LBB88_1
.Lfunc_end88:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_7EEEEE6_M_runEv, .Lfunc_end88-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_7EEEEE6_M_runEv
	.cfi_endproc
                                        // -- End function
	.section	.text._ZTW4loud,"axG",@progbits,_ZTW4loud,comdat
	.hidden	_ZTW4loud                       // -- Begin function _ZTW4loud
	.weak	_ZTW4loud
	.p2align	2
	.type	_ZTW4loud,@function
_ZTW4loud:                              // @_ZTW4loud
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
	mrs	x20, TPIDR_EL0
	add	x8, x20, :tprel_hi12:__tls_guard
	add	x8, x8, :tprel_lo12_nc:__tls_guard
	ldrb	w9, [x8]
	cbz	w9, .LBB89_2
.LBB89_1:
	add	x8, x20, :tprel_hi12:loud
	add	x0, x8, :tprel_lo12_nc:loud
	.cfi_def_cfa wsp, 32
	ldp	x20, x19, [sp, #16]             // 16-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB89_2:
	.cfi_restore_state
	mov	w9, #1                          // =0x1
	add	x10, x20, :tprel_hi12:_Z4textB5cxx11
	adrp	x19, __dso_handle
	add	x19, x19, :lo12:__dso_handle
	strb	w9, [x8]
	add	x1, x10, :tprel_lo12_nc:_Z4textB5cxx11
	mov	w8, #29811                      // =0x7473
	mov	x9, x1
	mov	w11, #116                       // =0x74
	movk	w8, #29281, lsl #16
	adrp	x0, _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev
	add	x0, x0, :lo12:_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev
	str	w8, [x9, #16]!
	mov	w8, #5                          // =0x5
	mov	x2, x19
	strh	w11, [x1, #20]
	stp	x9, x8, [x1]
	bl	__cxa_thread_atexit
	add	x8, x20, :tprel_hi12:loud
	adrp	x0, _ZN4LoudD2Ev
	add	x0, x0, :lo12:_ZN4LoudD2Ev
	add	x1, x8, :tprel_lo12_nc:loud
	mov	x2, x19
	bl	__cxa_thread_atexit
	b	.LBB89_1
.Lfunc_end89:
	.size	_ZTW4loud, .Lfunc_end89-_ZTW4loud
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt7promiseIiE24set_value_at_thread_exitEOi,"axG",@progbits,_ZNSt7promiseIiE24set_value_at_thread_exitEOi,comdat
	.weak	_ZNSt7promiseIiE24set_value_at_thread_exitEOi // -- Begin function _ZNSt7promiseIiE24set_value_at_thread_exitEOi
	.p2align	2
	.type	_ZNSt7promiseIiE24set_value_at_thread_exitEOi,@function
_ZNSt7promiseIiE24set_value_at_thread_exitEOi: // @_ZNSt7promiseIiE24set_value_at_thread_exitEOi
.Lfunc_begin30:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception30
// %bb.0:
	sub	sp, sp, #96
	.cfi_def_cfa_offset 96
	stp	x29, x30, [sp, #48]             // 16-byte Folded Spill
	str	x21, [sp, #64]                  // 8-byte Folded Spill
	stp	x20, x19, [sp, #80]             // 16-byte Folded Spill
	add	x29, sp, #48
	.cfi_def_cfa w29, 48
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -32
	.cfi_offset w30, -40
	.cfi_offset w29, -48
	.cfi_remember_state
	mov	x8, x0
	ldr	x0, [x0]
	cbz	x0, .LBB90_14
// %bb.1:
	stp	x8, x1, [sp, #16]
	ldr	x8, [x8, #8]
	adrp	x9, _ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterIiOiEEE9_M_invokeERKSt9_Any_data
	add	x9, x9, :lo12:_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterIiOiEEE9_M_invokeERKSt9_Any_data
	adrp	x10, _ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterIiOiEEE10_M_managerERSt9_Any_dataRKSB_St18_Manager_operation
	add	x10, x10, :lo12:_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterIiOiEEE10_M_managerERSt9_Any_dataRKSB_St18_Manager_operation
	adrp	x21, __libc_single_threaded
	stp	x10, x9, [sp, #32]
	stp	x0, x8, [sp]
	cbz	x8, .LBB90_5
// %bb.2:
	ldrb	w9, [x21, :lo12:__libc_single_threaded]
	cbz	w9, .LBB90_4
// %bb.3:
	ldr	w9, [x8, #12]
	add	w9, w9, #1
	str	w9, [x8, #12]
	b	.LBB90_5
.LBB90_4:
	add	x1, x8, #12
	mov	x19, x0
	mov	w0, #1                          // =0x1
	bl	__aarch64_ldadd4_acq_rel
	mov	x0, x19
.LBB90_5:
.Ltmp428:
	add	x1, sp, #16
	mov	x2, sp
	bl	_ZNSt13__future_base13_State_baseV221_M_set_delayed_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEESt8weak_ptrIS0_E
.Ltmp429:
// %bb.6:
	ldr	x19, [sp, #8]
	cbz	x19, .LBB90_10
// %bb.7:
	ldrb	w8, [x21, :lo12:__libc_single_threaded]
	cbz	w8, .LBB90_13
// %bb.8:
	ldr	w0, [x19, #12]
	sub	w8, w0, #1
	str	w8, [x19, #12]
	cmp	w0, #1
	b.ne	.LBB90_10
.LBB90_9:
	ldr	x8, [x19]
	mov	x0, x19
	ldr	x8, [x8, #24]
	blr	x8
.LBB90_10:
	ldr	x8, [sp, #32]
	cbz	x8, .LBB90_12
// %bb.11:
.Ltmp434:
	add	x0, sp, #16
	add	x1, sp, #16
	mov	w2, #3                          // =0x3
	blr	x8
.Ltmp435:
.LBB90_12:
	.cfi_def_cfa wsp, 96
	ldp	x20, x19, [sp, #80]             // 16-byte Folded Reload
	ldr	x21, [sp, #64]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp, #48]             // 16-byte Folded Reload
	add	sp, sp, #96
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB90_13:
	.cfi_restore_state
	add	x1, x19, #12
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_acq_rel
	cmp	w0, #1
	b.eq	.LBB90_9
	b	.LBB90_10
.LBB90_14:
	mov	w0, #3                          // =0x3
	bl	_ZSt20__throw_future_errori
.LBB90_15:
.Ltmp436:
	bl	__clang_call_terminate
.LBB90_16:
.Ltmp430:
	ldr	x20, [sp, #8]
	mov	x19, x0
	cbz	x20, .LBB90_22
// %bb.17:
	ldrb	w8, [x21, :lo12:__libc_single_threaded]
	cbnz	w8, .LBB90_19
// %bb.18:
	add	x1, x20, #12
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_acq_rel
	b	.LBB90_20
.LBB90_19:
	ldr	w0, [x20, #12]
	sub	w8, w0, #1
	str	w8, [x20, #12]
.LBB90_20:
	cmp	w0, #1
	b.ne	.LBB90_22
// %bb.21:
	ldr	x8, [x20]
	mov	x0, x20
	ldr	x8, [x8, #24]
	blr	x8
.LBB90_22:
	ldr	x8, [sp, #32]
	cbz	x8, .LBB90_24
// %bb.23:
.Ltmp431:
	add	x0, sp, #16
	add	x1, sp, #16
	mov	w2, #3                          // =0x3
	blr	x8
.Ltmp432:
.LBB90_24:
	mov	x0, x19
	bl	_Unwind_Resume
.LBB90_25:
.Ltmp433:
	bl	__clang_call_terminate
.Lfunc_end90:
	.size	_ZNSt7promiseIiE24set_value_at_thread_exitEOi, .Lfunc_end90-_ZNSt7promiseIiE24set_value_at_thread_exitEOi
	.cfi_endproc
	.section	.gcc_except_table._ZNSt7promiseIiE24set_value_at_thread_exitEOi,"aG",@progbits,_ZNSt7promiseIiE24set_value_at_thread_exitEOi,comdat
	.p2align	2, 0x0
GCC_except_table90:
.Lexception30:
	.byte	255                             // @LPStart Encoding = omit
	.byte	156                             // @TType Encoding = indirect pcrel sdata8
	.uleb128 .Lttbase21-.Lttbaseref21
.Lttbaseref21:
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end30-.Lcst_begin30
.Lcst_begin30:
	.uleb128 .Lfunc_begin30-.Lfunc_begin30  // >> Call Site 1 <<
	.uleb128 .Ltmp428-.Lfunc_begin30        //   Call between .Lfunc_begin30 and .Ltmp428
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp428-.Lfunc_begin30        // >> Call Site 2 <<
	.uleb128 .Ltmp429-.Ltmp428              //   Call between .Ltmp428 and .Ltmp429
	.uleb128 .Ltmp430-.Lfunc_begin30        //     jumps to .Ltmp430
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp429-.Lfunc_begin30        // >> Call Site 3 <<
	.uleb128 .Ltmp434-.Ltmp429              //   Call between .Ltmp429 and .Ltmp434
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp434-.Lfunc_begin30        // >> Call Site 4 <<
	.uleb128 .Ltmp435-.Ltmp434              //   Call between .Ltmp434 and .Ltmp435
	.uleb128 .Ltmp436-.Lfunc_begin30        //     jumps to .Ltmp436
	.byte	1                               //   On action: 1
	.uleb128 .Ltmp435-.Lfunc_begin30        // >> Call Site 5 <<
	.uleb128 .Ltmp431-.Ltmp435              //   Call between .Ltmp435 and .Ltmp431
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp431-.Lfunc_begin30        // >> Call Site 6 <<
	.uleb128 .Ltmp432-.Ltmp431              //   Call between .Ltmp431 and .Ltmp432
	.uleb128 .Ltmp433-.Lfunc_begin30        //     jumps to .Ltmp433
	.byte	1                               //   On action: 1
	.uleb128 .Ltmp432-.Lfunc_begin30        // >> Call Site 7 <<
	.uleb128 .Lfunc_end90-.Ltmp432          //   Call between .Ltmp432 and .Lfunc_end90
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end30:
	.byte	1                               // >> Action Record 1 <<
                                        //   Catch TypeInfo 1
	.byte	0                               //   No further actions
	.p2align	2, 0x0
                                        // >> Catch TypeInfos <<
	.xword	0                               // TypeInfo 1
.Lttbase21:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZNSt13__future_base13_State_baseV221_M_set_delayed_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEESt8weak_ptrIS0_E,"axG",@progbits,_ZNSt13__future_base13_State_baseV221_M_set_delayed_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEESt8weak_ptrIS0_E,comdat
	.weak	_ZNSt13__future_base13_State_baseV221_M_set_delayed_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEESt8weak_ptrIS0_E // -- Begin function _ZNSt13__future_base13_State_baseV221_M_set_delayed_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEESt8weak_ptrIS0_E
	.p2align	2
	.type	_ZNSt13__future_base13_State_baseV221_M_set_delayed_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEESt8weak_ptrIS0_E,@function
_ZNSt13__future_base13_State_baseV221_M_set_delayed_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEESt8weak_ptrIS0_E: // @_ZNSt13__future_base13_State_baseV221_M_set_delayed_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEESt8weak_ptrIS0_E
.Lfunc_begin31:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception31
// %bb.0:
	sub	sp, sp, #160
	.cfi_def_cfa_offset 160
	stp	x29, x30, [sp, #96]             // 16-byte Folded Spill
	stp	x24, x23, [sp, #112]            // 16-byte Folded Spill
	stp	x22, x21, [sp, #128]            // 16-byte Folded Spill
	stp	x20, x19, [sp, #144]            // 16-byte Folded Spill
	add	x29, sp, #96
	.cfi_def_cfa w29, 64
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -24
	.cfi_offset w22, -32
	.cfi_offset w23, -40
	.cfi_offset w24, -48
	.cfi_offset w30, -56
	.cfi_offset w29, -64
	.cfi_remember_state
	mov	x22, x0
	mov	w0, #32                         // =0x20
	mov	x19, x2
	mov	x21, x1
	sturb	wzr, [x29, #-36]
	bl	_Znwm
	adrp	x8, _ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb
	add	x8, x8, :lo12:_ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb
	add	x9, sp, #24
	stp	x22, x8, [sp, #24]
	sub	x8, x29, #36
	adrp	x23, :gottprel:_ZSt15__once_callable
	stp	x8, x21, [sp, #8]
	add	x8, sp, #32
	adrp	x24, :gottprel:_ZSt11__once_call
	stp	x8, x9, [x29, #-32]
	add	x8, sp, #16
	add	x9, sp, #8
	stp	xzr, xzr, [x0, #16]
	mov	x20, x0
	stp	xzr, x0, [sp, #40]
	stp	x8, x9, [x29, #-16]
	sub	x8, x29, #32
	ldr	x23, [x23, :gottprel_lo12:_ZSt15__once_callable]
	mrs	x21, TPIDR_EL0
	ldr	x24, [x24, :gottprel_lo12:_ZSt11__once_call]
	str	x8, [x21, x23]
	adrp	x8, _ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMNSt13__future_base13_State_baseV2EFvPSt8functionIFSt10unique_ptrINS3_12_Result_baseENS7_8_DeleterEEvEEPbEJPS4_SC_SD_EEvRS_OT_DpOT0_EUlvE_EERSI_ENUlvE_8__invokeEv
	add	x8, x8, :lo12:_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMNSt13__future_base13_State_baseV2EFvPSt8functionIFSt10unique_ptrINS3_12_Result_baseENS7_8_DeleterEEvEEPbEJPS4_SC_SD_EEvRS_OT_DpOT0_EUlvE_EERSI_ENUlvE_8__invokeEv
	str	x8, [x21, x24]
.Ltmp437:
	adrp	x1, __once_proxy
	add	x1, x1, :lo12:__once_proxy
	add	x0, x22, #24
	bl	pthread_once
.Ltmp438:
// %bb.1:
	cbnz	w0, .LBB91_10
// %bb.2:
	ldurb	w8, [x29, #-36]
	str	xzr, [x21, x23]
	str	xzr, [x21, x24]
	cbz	w8, .LBB91_12
// %bb.3:
	ldr	q0, [x19]
	ldr	x21, [x20, #24]
	stp	xzr, xzr, [x19]
	str	q0, [x20, #16]
	cbz	x21, .LBB91_7
// %bb.4:
	adrp	x8, __libc_single_threaded
	ldrb	w8, [x8, :lo12:__libc_single_threaded]
	cbz	w8, .LBB91_9
// %bb.5:
	ldr	w0, [x21, #12]
	sub	w8, w0, #1
	str	w8, [x21, #12]
	cmp	w0, #1
	b.ne	.LBB91_7
.LBB91_6:
	ldr	x8, [x21]
	mov	x0, x21
	ldr	x8, [x8, #24]
	blr	x8
.LBB91_7:
	ldr	x0, [sp, #48]
.Ltmp442:
	bl	_ZNSt13__future_base13_State_baseV211_Make_ready6_M_setEv
.Ltmp443:
// %bb.8:
	.cfi_def_cfa wsp, 160
	ldp	x20, x19, [sp, #144]            // 16-byte Folded Reload
	ldp	x22, x21, [sp, #128]            // 16-byte Folded Reload
	ldp	x24, x23, [sp, #112]            // 16-byte Folded Reload
	ldp	x29, x30, [sp, #96]             // 16-byte Folded Reload
	add	sp, sp, #160
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w22
	.cfi_restore w23
	.cfi_restore w24
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB91_9:
	.cfi_restore_state
	add	x1, x21, #12
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_acq_rel
	cmp	w0, #1
	b.eq	.LBB91_6
	b	.LBB91_7
.LBB91_10:
.Ltmp439:
	bl	_ZSt20__throw_system_errori
.Ltmp440:
// %bb.11:
.LBB91_12:
.Ltmp444:
	mov	w0, #2                          // =0x2
	bl	_ZSt20__throw_future_errori
.Ltmp445:
// %bb.13:
.LBB91_14:
.Ltmp446:
	mov	x19, x0
	b	.LBB91_16
.LBB91_15:
.Ltmp441:
	mov	x19, x0
	str	xzr, [x21, x23]
	str	xzr, [x21, x24]
.LBB91_16:
	add	x0, sp, #48
	bl	_ZNSt10unique_ptrINSt13__future_base13_State_baseV211_Make_readyESt14default_deleteIS2_EED2Ev
	mov	x0, x19
	bl	_Unwind_Resume
.Lfunc_end91:
	.size	_ZNSt13__future_base13_State_baseV221_M_set_delayed_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEESt8weak_ptrIS0_E, .Lfunc_end91-_ZNSt13__future_base13_State_baseV221_M_set_delayed_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEESt8weak_ptrIS0_E
	.cfi_endproc
	.section	.gcc_except_table._ZNSt13__future_base13_State_baseV221_M_set_delayed_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEESt8weak_ptrIS0_E,"aG",@progbits,_ZNSt13__future_base13_State_baseV221_M_set_delayed_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEESt8weak_ptrIS0_E,comdat
	.p2align	2, 0x0
GCC_except_table91:
.Lexception31:
	.byte	255                             // @LPStart Encoding = omit
	.byte	255                             // @TType Encoding = omit
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end31-.Lcst_begin31
.Lcst_begin31:
	.uleb128 .Lfunc_begin31-.Lfunc_begin31  // >> Call Site 1 <<
	.uleb128 .Ltmp437-.Lfunc_begin31        //   Call between .Lfunc_begin31 and .Ltmp437
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp437-.Lfunc_begin31        // >> Call Site 2 <<
	.uleb128 .Ltmp438-.Ltmp437              //   Call between .Ltmp437 and .Ltmp438
	.uleb128 .Ltmp441-.Lfunc_begin31        //     jumps to .Ltmp441
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp438-.Lfunc_begin31        // >> Call Site 3 <<
	.uleb128 .Ltmp442-.Ltmp438              //   Call between .Ltmp438 and .Ltmp442
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp442-.Lfunc_begin31        // >> Call Site 4 <<
	.uleb128 .Ltmp443-.Ltmp442              //   Call between .Ltmp442 and .Ltmp443
	.uleb128 .Ltmp446-.Lfunc_begin31        //     jumps to .Ltmp446
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp443-.Lfunc_begin31        // >> Call Site 5 <<
	.uleb128 .Ltmp439-.Ltmp443              //   Call between .Ltmp443 and .Ltmp439
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp439-.Lfunc_begin31        // >> Call Site 6 <<
	.uleb128 .Ltmp440-.Ltmp439              //   Call between .Ltmp439 and .Ltmp440
	.uleb128 .Ltmp441-.Lfunc_begin31        //     jumps to .Ltmp441
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp444-.Lfunc_begin31        // >> Call Site 7 <<
	.uleb128 .Ltmp445-.Ltmp444              //   Call between .Ltmp444 and .Ltmp445
	.uleb128 .Ltmp446-.Lfunc_begin31        //     jumps to .Ltmp446
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp445-.Lfunc_begin31        // >> Call Site 8 <<
	.uleb128 .Lfunc_end91-.Ltmp445          //   Call between .Ltmp445 and .Lfunc_end91
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end31:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZNSt10unique_ptrINSt13__future_base13_State_baseV211_Make_readyESt14default_deleteIS2_EED2Ev,"axG",@progbits,_ZNSt10unique_ptrINSt13__future_base13_State_baseV211_Make_readyESt14default_deleteIS2_EED2Ev,comdat
	.weak	_ZNSt10unique_ptrINSt13__future_base13_State_baseV211_Make_readyESt14default_deleteIS2_EED2Ev // -- Begin function _ZNSt10unique_ptrINSt13__future_base13_State_baseV211_Make_readyESt14default_deleteIS2_EED2Ev
	.p2align	2
	.type	_ZNSt10unique_ptrINSt13__future_base13_State_baseV211_Make_readyESt14default_deleteIS2_EED2Ev,@function
_ZNSt10unique_ptrINSt13__future_base13_State_baseV211_Make_readyESt14default_deleteIS2_EED2Ev: // @_ZNSt10unique_ptrINSt13__future_base13_State_baseV211_Make_readyESt14default_deleteIS2_EED2Ev
	.cfi_startproc
// %bb.0:
	stp	x29, x30, [sp, #-48]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 48
	str	x21, [sp, #16]                  // 8-byte Folded Spill
	stp	x20, x19, [sp, #32]             // 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 48
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -32
	.cfi_offset w30, -40
	.cfi_offset w29, -48
	.cfi_remember_state
	ldr	x20, [x0]
	mov	x19, x0
	cbz	x20, .LBB92_6
// %bb.1:
	ldr	x21, [x20, #24]
	cbz	x21, .LBB92_5
// %bb.2:
	adrp	x8, __libc_single_threaded
	ldrb	w8, [x8, :lo12:__libc_single_threaded]
	cbz	w8, .LBB92_7
// %bb.3:
	ldr	w0, [x21, #12]
	sub	w8, w0, #1
	str	w8, [x21, #12]
	cmp	w0, #1
	b.ne	.LBB92_5
.LBB92_4:
	ldr	x8, [x21]
	mov	x0, x21
	ldr	x8, [x8, #24]
	blr	x8
.LBB92_5:
	mov	x0, x20
	bl	_ZdlPv
.LBB92_6:
	str	xzr, [x19]
	.cfi_def_cfa wsp, 48
	ldp	x20, x19, [sp, #32]             // 16-byte Folded Reload
	ldr	x21, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #48             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB92_7:
	.cfi_restore_state
	add	x1, x21, #12
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_acq_rel
	cmp	w0, #1
	b.eq	.LBB92_4
	b	.LBB92_5
.Lfunc_end92:
	.size	_ZNSt10unique_ptrINSt13__future_base13_State_baseV211_Make_readyESt14default_deleteIS2_EED2Ev, .Lfunc_end92-_ZNSt10unique_ptrINSt13__future_base13_State_baseV211_Make_readyESt14default_deleteIS2_EED2Ev
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterIiOiEEE9_M_invokeERKSt9_Any_data,"axG",@progbits,_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterIiOiEEE9_M_invokeERKSt9_Any_data,comdat
	.weak	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterIiOiEEE9_M_invokeERKSt9_Any_data // -- Begin function _ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterIiOiEEE9_M_invokeERKSt9_Any_data
	.p2align	2
	.type	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterIiOiEEE9_M_invokeERKSt9_Any_data,@function
_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterIiOiEEE9_M_invokeERKSt9_Any_data: // @_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterIiOiEEE9_M_invokeERKSt9_Any_data
	.cfi_startproc
// %bb.0:
	ldp	x10, x11, [x0]
	mov	w9, #1                          // =0x1
	ldr	x12, [x10, #16]
	ldr	w11, [x11]
	str	xzr, [x10, #16]
	str	w11, [x12, #16]
	strb	w9, [x12, #20]
	str	x12, [x8]
	ret
.Lfunc_end93:
	.size	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterIiOiEEE9_M_invokeERKSt9_Any_data, .Lfunc_end93-_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterIiOiEEE9_M_invokeERKSt9_Any_data
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterIiOiEEE10_M_managerERSt9_Any_dataRKSB_St18_Manager_operation,"axG",@progbits,_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterIiOiEEE10_M_managerERSt9_Any_dataRKSB_St18_Manager_operation,comdat
	.weak	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterIiOiEEE10_M_managerERSt9_Any_dataRKSB_St18_Manager_operation // -- Begin function _ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterIiOiEEE10_M_managerERSt9_Any_dataRKSB_St18_Manager_operation
	.p2align	2
	.type	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterIiOiEEE10_M_managerERSt9_Any_dataRKSB_St18_Manager_operation,@function
_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterIiOiEEE10_M_managerERSt9_Any_dataRKSB_St18_Manager_operation: // @_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterIiOiEEE10_M_managerERSt9_Any_dataRKSB_St18_Manager_operation
	.cfi_startproc
// %bb.0:
	cmp	w2, #2
	b.eq	.LBB94_5
// %bb.1:
	cmp	w2, #1
	b.eq	.LBB94_4
// %bb.2:
	cbnz	w2, .LBB94_6
// %bb.3:
	adrp	x8, _ZTINSt13__future_base13_State_baseV27_SetterIiOiEE
	add	x8, x8, :lo12:_ZTINSt13__future_base13_State_baseV27_SetterIiOiEE
	str	x8, [x0]
	mov	w0, wzr
	ret
.LBB94_4:
	str	x1, [x0]
	mov	w0, wzr
	ret
.LBB94_5:
	ldr	q0, [x1]
	str	q0, [x0]
.LBB94_6:
	mov	w0, wzr
	ret
.Lfunc_end94:
	.size	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterIiOiEEE10_M_managerERSt9_Any_dataRKSB_St18_Manager_operation, .Lfunc_end94-_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterIiOiEEE10_M_managerERSt9_Any_dataRKSB_St18_Manager_operation
	.cfi_endproc
                                        // -- End function
	.text
	.p2align	2                               // -- Begin function _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_9EEEEED0Ev
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_9EEEEED0Ev,@function
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_9EEEEED0Ev: // @"_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_9EEEEED0Ev"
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
.Lfunc_end95:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_9EEEEED0Ev, .Lfunc_end95-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_9EEEEED0Ev
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_9EEEEE6_M_runEv
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_9EEEEE6_M_runEv,@function
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_9EEEEE6_M_runEv: // @"_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_9EEEEE6_M_runEv"
.Lfunc_begin32:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception32
// %bb.0:
	stp	x29, x30, [sp, #-48]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 48
	str	x21, [sp, #16]                  // 8-byte Folded Spill
	stp	x20, x19, [sp, #32]             // 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 48
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -32
	.cfi_offset w30, -40
	.cfi_offset w29, -48
	.cfi_remember_state
	ldp	x0, x8, [x0, #8]
	adrp	x20, :gottprel:_ZSt15__once_callable
	adrp	x21, :gottprel:_ZSt11__once_call
	ldr	x20, [x20, :gottprel_lo12:_ZSt15__once_callable]
	mrs	x19, TPIDR_EL0
	ldr	x21, [x21, :gottprel_lo12:_ZSt11__once_call]
	str	x8, [x29, #24]
	add	x8, x29, #24
	str	x8, [x19, x20]
	adrp	x8, _ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIRZ4mainE3$_8JEEvRS_OT_DpOT0_EUlvE_EERS6_ENUlvE_8__invokeEv
	add	x8, x8, :lo12:_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIRZ4mainE3$_8JEEvRS_OT_DpOT0_EUlvE_EERS6_ENUlvE_8__invokeEv
	str	x8, [x19, x21]
.Ltmp447:
	adrp	x1, __once_proxy
	add	x1, x1, :lo12:__once_proxy
	bl	pthread_once
.Ltmp448:
// %bb.1:
	cbnz	w0, .LBB96_3
// %bb.2:
	str	xzr, [x19, x20]
	str	xzr, [x19, x21]
	.cfi_def_cfa wsp, 48
	ldp	x20, x19, [sp, #32]             // 16-byte Folded Reload
	ldr	x21, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #48             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB96_3:
	.cfi_restore_state
.Ltmp449:
	bl	_ZSt20__throw_system_errori
.Ltmp450:
// %bb.4:
.LBB96_5:
.Ltmp451:
	str	xzr, [x19, x20]
	str	xzr, [x19, x21]
	bl	_Unwind_Resume
.Lfunc_end96:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_9EEEEE6_M_runEv, .Lfunc_end96-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_9EEEEE6_M_runEv
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table96:
.Lexception32:
	.byte	255                             // @LPStart Encoding = omit
	.byte	255                             // @TType Encoding = omit
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end32-.Lcst_begin32
.Lcst_begin32:
	.uleb128 .Ltmp447-.Lfunc_begin32        // >> Call Site 1 <<
	.uleb128 .Ltmp450-.Ltmp447              //   Call between .Ltmp447 and .Ltmp450
	.uleb128 .Ltmp451-.Lfunc_begin32        //     jumps to .Ltmp451
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp450-.Lfunc_begin32        // >> Call Site 2 <<
	.uleb128 .Lfunc_end96-.Ltmp450          //   Call between .Ltmp450 and .Lfunc_end96
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end32:
	.p2align	2, 0x0
                                        // -- End function
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0                          // -- Begin function _ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIRZ4mainE3$_8JEEvRS_OT_DpOT0_EUlvE_EERS6_ENUlvE_8__invokeEv
.LCPI97_0:
	.xword	0                               // 0x0
	.xword	2000000                         // 0x1e8480
	.text
	.p2align	2
	.type	_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIRZ4mainE3$_8JEEvRS_OT_DpOT0_EUlvE_EERS6_ENUlvE_8__invokeEv,@function
_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIRZ4mainE3$_8JEEvRS_OT_DpOT0_EUlvE_EERS6_ENUlvE_8__invokeEv: // @"_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIRZ4mainE3$_8JEEvRS_OT_DpOT0_EUlvE_EERS6_ENUlvE_8__invokeEv"
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #48
	.cfi_def_cfa_offset 48
	stp	x29, x30, [sp, #16]             // 16-byte Folded Spill
	str	x19, [sp, #32]                  // 8-byte Folded Spill
	add	x29, sp, #16
	.cfi_def_cfa w29, 32
	.cfi_offset w19, -16
	.cfi_offset w30, -24
	.cfi_offset w29, -32
	adrp	x8, :gottprel:_ZSt15__once_callable
	ldr	x8, [x8, :gottprel_lo12:_ZSt15__once_callable]
	mrs	x9, TPIDR_EL0
	ldr	x8, [x9, x8]
	adrp	x9, .LCPI97_0
	ldr	q0, [x9, :lo12:.LCPI97_0]
	ldr	x19, [x8]
	str	q0, [sp]
.LBB97_1:                               // =>This Inner Loop Header: Depth=1
	mov	x0, sp
	mov	x1, sp
	bl	nanosleep
	cmn	w0, #1
	b.ne	.LBB97_3
// %bb.2:                               //   in Loop: Header=BB97_1 Depth=1
	bl	__errno_location
	ldr	w8, [x0]
	cmp	w8, #4
	b.eq	.LBB97_1
.LBB97_3:
	ldr	x8, [x19]
	ldr	w9, [x8]
	add	w9, w9, #1
	str	w9, [x8]
	.cfi_def_cfa wsp, 48
	ldp	x29, x30, [sp, #16]             // 16-byte Folded Reload
	ldr	x19, [sp, #32]                  // 8-byte Folded Reload
	add	sp, sp, #48
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end97:
	.size	_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIRZ4mainE3$_8JEEvRS_OT_DpOT0_EUlvE_EERS6_ENUlvE_8__invokeEv, .Lfunc_end97-_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIRZ4mainE3$_8JEEvRS_OT_DpOT0_EUlvE_EERS6_ENUlvE_8__invokeEv
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_10EEEEED0Ev
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_10EEEEED0Ev,@function
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_10EEEEED0Ev: // @"_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_10EEEEED0Ev"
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
.Lfunc_end98:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_10EEEEED0Ev, .Lfunc_end98-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_10EEEEED0Ev
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_10EEEEE6_M_runEv
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_10EEEEE6_M_runEv,@function
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_10EEEEE6_M_runEv: // @"_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_10EEEEE6_M_runEv"
.Lfunc_begin33:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception33
// %bb.0:
	stp	x29, x30, [sp, #-48]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 48
	str	x21, [sp, #16]                  // 8-byte Folded Spill
	stp	x20, x19, [sp, #32]             // 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 48
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -32
	.cfi_offset w30, -40
	.cfi_offset w29, -48
	.cfi_remember_state
	ldp	x0, x8, [x0, #8]
	adrp	x20, :gottprel:_ZSt15__once_callable
	adrp	x21, :gottprel:_ZSt11__once_call
	ldr	x20, [x20, :gottprel_lo12:_ZSt15__once_callable]
	mrs	x19, TPIDR_EL0
	ldr	x21, [x21, :gottprel_lo12:_ZSt11__once_call]
	str	x8, [x29, #24]
	add	x8, x29, #24
	str	x8, [x19, x20]
	adrp	x8, _ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIRZ4mainE3$_8JEEvRS_OT_DpOT0_EUlvE_EERS6_ENUlvE_8__invokeEv
	add	x8, x8, :lo12:_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIRZ4mainE3$_8JEEvRS_OT_DpOT0_EUlvE_EERS6_ENUlvE_8__invokeEv
	str	x8, [x19, x21]
.Ltmp452:
	adrp	x1, __once_proxy
	add	x1, x1, :lo12:__once_proxy
	bl	pthread_once
.Ltmp453:
// %bb.1:
	cbnz	w0, .LBB99_3
// %bb.2:
	str	xzr, [x19, x20]
	str	xzr, [x19, x21]
	.cfi_def_cfa wsp, 48
	ldp	x20, x19, [sp, #32]             // 16-byte Folded Reload
	ldr	x21, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #48             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB99_3:
	.cfi_restore_state
.Ltmp454:
	bl	_ZSt20__throw_system_errori
.Ltmp455:
// %bb.4:
.LBB99_5:
.Ltmp456:
	str	xzr, [x19, x20]
	str	xzr, [x19, x21]
	bl	_Unwind_Resume
.Lfunc_end99:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_10EEEEE6_M_runEv, .Lfunc_end99-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_10EEEEE6_M_runEv
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table99:
.Lexception33:
	.byte	255                             // @LPStart Encoding = omit
	.byte	255                             // @TType Encoding = omit
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end33-.Lcst_begin33
.Lcst_begin33:
	.uleb128 .Ltmp452-.Lfunc_begin33        // >> Call Site 1 <<
	.uleb128 .Ltmp455-.Ltmp452              //   Call between .Ltmp452 and .Ltmp455
	.uleb128 .Ltmp456-.Lfunc_begin33        //     jumps to .Ltmp456
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp455-.Lfunc_begin33        // >> Call Site 2 <<
	.uleb128 .Lfunc_end99-.Ltmp455          //   Call between .Ltmp455 and .Lfunc_end99
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end33:
	.p2align	2, 0x0
                                        // -- End function
	.text
	.p2align	2                               // -- Begin function _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_11EEEEED0Ev
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_11EEEEED0Ev,@function
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_11EEEEED0Ev: // @"_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_11EEEEED0Ev"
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
.Lfunc_end100:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_11EEEEED0Ev, .Lfunc_end100-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_11EEEEED0Ev
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_11EEEEE6_M_runEv
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_11EEEEE6_M_runEv,@function
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_11EEEEE6_M_runEv: // @"_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_11EEEEE6_M_runEv"
.Lfunc_begin34:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception34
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
	ldr	x20, [x0, #8]
	adrp	x8, _ZZNSt8__detail18__waiter_pool_base6_S_forEPKvE3__w
	add	x8, x8, :lo12:_ZZNSt8__detail18__waiter_pool_base6_S_forEPKvE3__w
	mov	x19, x0
	mov	w0, #1                          // =0x1
	ubfx	x9, x20, #2, #4
	add	x1, x8, x9, lsl #7
	stp	x1, x20, [sp]
	bl	__aarch64_ldadd4_acq_rel
.Ltmp457:
	mov	x0, sp
	mov	w1, wzr
	mov	w2, #5                          // =0x5
	mov	x3, x20
	bl	_ZNSt8__detail8__waiterISt17integral_constantIbLb1EEE12_M_do_wait_vIiZNKSt13__atomic_baseIiE4waitEiSt12memory_orderEUlvE_EEvT_T0_
.Ltmp458:
// %bb.1:
	ldr	x1, [sp]
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_rel
	ldr	x8, [x19, #8]
	adrp	x0, .L.str.19
	add	x0, x0, :lo12:.L.str.19
	ldar	w1, [x8]
	bl	printf
	.cfi_def_cfa wsp, 48
	ldp	x20, x19, [sp, #32]             // 16-byte Folded Reload
	ldp	x29, x30, [sp, #16]             // 16-byte Folded Reload
	add	sp, sp, #48
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB101_2:
	.cfi_restore_state
.Ltmp459:
	bl	__clang_call_terminate
.Lfunc_end101:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_11EEEEE6_M_runEv, .Lfunc_end101-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_11EEEEE6_M_runEv
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table101:
.Lexception34:
	.byte	255                             // @LPStart Encoding = omit
	.byte	156                             // @TType Encoding = indirect pcrel sdata8
	.uleb128 .Lttbase22-.Lttbaseref22
.Lttbaseref22:
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end34-.Lcst_begin34
.Lcst_begin34:
	.uleb128 .Lfunc_begin34-.Lfunc_begin34  // >> Call Site 1 <<
	.uleb128 .Ltmp457-.Lfunc_begin34        //   Call between .Lfunc_begin34 and .Ltmp457
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp457-.Lfunc_begin34        // >> Call Site 2 <<
	.uleb128 .Ltmp458-.Ltmp457              //   Call between .Ltmp457 and .Ltmp458
	.uleb128 .Ltmp459-.Lfunc_begin34        //     jumps to .Ltmp459
	.byte	1                               //   On action: 1
	.uleb128 .Ltmp458-.Lfunc_begin34        // >> Call Site 3 <<
	.uleb128 .Lfunc_end101-.Ltmp458         //   Call between .Ltmp458 and .Lfunc_end101
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end34:
	.byte	1                               // >> Action Record 1 <<
                                        //   Catch TypeInfo 1
	.byte	0                               //   No further actions
	.p2align	2, 0x0
                                        // >> Catch TypeInfos <<
	.xword	0                               // TypeInfo 1
.Lttbase22:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZNSt8__detail8__waiterISt17integral_constantIbLb1EEE12_M_do_wait_vIiZNKSt13__atomic_baseIiE4waitEiSt12memory_orderEUlvE_EEvT_T0_,"axG",@progbits,_ZNSt8__detail8__waiterISt17integral_constantIbLb1EEE12_M_do_wait_vIiZNKSt13__atomic_baseIiE4waitEiSt12memory_orderEUlvE_EEvT_T0_,comdat
	.weak	_ZNSt8__detail8__waiterISt17integral_constantIbLb1EEE12_M_do_wait_vIiZNKSt13__atomic_baseIiE4waitEiSt12memory_orderEUlvE_EEvT_T0_ // -- Begin function _ZNSt8__detail8__waiterISt17integral_constantIbLb1EEE12_M_do_wait_vIiZNKSt13__atomic_baseIiE4waitEiSt12memory_orderEUlvE_EEvT_T0_
	.p2align	2
	.type	_ZNSt8__detail8__waiterISt17integral_constantIbLb1EEE12_M_do_wait_vIiZNKSt13__atomic_baseIiE4waitEiSt12memory_orderEUlvE_EEvT_T0_,@function
_ZNSt8__detail8__waiterISt17integral_constantIbLb1EEE12_M_do_wait_vIiZNKSt13__atomic_baseIiE4waitEiSt12memory_orderEUlvE_EEvT_T0_: // @_ZNSt8__detail8__waiterISt17integral_constantIbLb1EEE12_M_do_wait_vIiZNKSt13__atomic_baseIiE4waitEiSt12memory_orderEUlvE_EEvT_T0_
.Lfunc_begin35:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception35
// %bb.0:
	stp	x29, x30, [sp, #-64]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 64
	stp	x24, x23, [sp, #16]             // 16-byte Folded Spill
	stp	x22, x21, [sp, #32]             // 16-byte Folded Spill
	stp	x20, x19, [sp, #48]             // 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 64
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -24
	.cfi_offset w22, -32
	.cfi_offset w23, -40
	.cfi_offset w24, -48
	.cfi_offset w30, -56
	.cfi_offset w29, -64
	.cfi_remember_state
	mov	x20, x2
	mov	x19, x3
	mov	w21, w1
	mov	x22, x0
	mov	w24, wzr
	mov	w8, #1                          // =0x1
	sub	w23, w20, #1
	b	.LBB102_3
.LBB102_1:                              //   in Loop: Header=BB102_3 Depth=1
	ldar	w8, [x19]
.LBB102_2:                              //   in Loop: Header=BB102_3 Depth=1
	mov	w24, wzr
	cmp	w8, w21
	mov	w8, #1                          // =0x1
	b.ne	.LBB102_15
.LBB102_3:                              // =>This Inner Loop Header: Depth=1
	cmp	w23, #2
	b.lo	.LBB102_5
// %bb.4:                               //   in Loop: Header=BB102_3 Depth=1
	cmp	w20, #5
	b.ne	.LBB102_6
.LBB102_5:                              //   in Loop: Header=BB102_3 Depth=1
	ldar	w9, [x19]
	cmp	w9, w21
	b.eq	.LBB102_7
	b	.LBB102_8
.LBB102_6:                              //   in Loop: Header=BB102_3 Depth=1
	ldr	w9, [x19]
	cmp	w9, w21
	b.ne	.LBB102_8
.LBB102_7:                              //   in Loop: Header=BB102_3 Depth=1
	bl	sched_yield
	cmp	w24, #15
	add	w24, w24, #1
	cset	w8, lo
	cmp	w24, #16
	b.ne	.LBB102_3
.LBB102_8:                              //   in Loop: Header=BB102_3 Depth=1
	tbnz	w8, #0, .LBB102_15
// %bb.9:                               //   in Loop: Header=BB102_3 Depth=1
	ldr	x1, [x22, #8]
	mov	w0, #98                         // =0x62
	mov	w2, wzr
	mov	w3, w21
	mov	x4, xzr
	bl	syscall
	cbz	x0, .LBB102_12
// %bb.10:                              //   in Loop: Header=BB102_3 Depth=1
	bl	__errno_location
	ldr	w0, [x0]
	cmp	w0, #4
	b.eq	.LBB102_12
// %bb.11:                              //   in Loop: Header=BB102_3 Depth=1
	cmp	w0, #11
	b.ne	.LBB102_16
.LBB102_12:                             //   in Loop: Header=BB102_3 Depth=1
	cmp	w23, #2
	b.lo	.LBB102_1
// %bb.13:                              //   in Loop: Header=BB102_3 Depth=1
	cmp	w20, #5
	b.eq	.LBB102_1
// %bb.14:                              //   in Loop: Header=BB102_3 Depth=1
	ldr	w8, [x19]
	b	.LBB102_2
.LBB102_15:
	.cfi_def_cfa wsp, 64
	ldp	x20, x19, [sp, #48]             // 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             // 16-byte Folded Reload
	ldp	x24, x23, [sp, #16]             // 16-byte Folded Reload
	ldp	x29, x30, [sp], #64             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w22
	.cfi_restore w23
	.cfi_restore w24
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB102_16:
	.cfi_restore_state
.Ltmp460:
	bl	_ZSt20__throw_system_errori
.Ltmp461:
// %bb.17:
.LBB102_18:
.Ltmp462:
	bl	__clang_call_terminate
.Lfunc_end102:
	.size	_ZNSt8__detail8__waiterISt17integral_constantIbLb1EEE12_M_do_wait_vIiZNKSt13__atomic_baseIiE4waitEiSt12memory_orderEUlvE_EEvT_T0_, .Lfunc_end102-_ZNSt8__detail8__waiterISt17integral_constantIbLb1EEE12_M_do_wait_vIiZNKSt13__atomic_baseIiE4waitEiSt12memory_orderEUlvE_EEvT_T0_
	.cfi_endproc
	.section	.gcc_except_table._ZNSt8__detail8__waiterISt17integral_constantIbLb1EEE12_M_do_wait_vIiZNKSt13__atomic_baseIiE4waitEiSt12memory_orderEUlvE_EEvT_T0_,"aG",@progbits,_ZNSt8__detail8__waiterISt17integral_constantIbLb1EEE12_M_do_wait_vIiZNKSt13__atomic_baseIiE4waitEiSt12memory_orderEUlvE_EEvT_T0_,comdat
	.p2align	2, 0x0
GCC_except_table102:
.Lexception35:
	.byte	255                             // @LPStart Encoding = omit
	.byte	156                             // @TType Encoding = indirect pcrel sdata8
	.uleb128 .Lttbase23-.Lttbaseref23
.Lttbaseref23:
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end35-.Lcst_begin35
.Lcst_begin35:
	.uleb128 .Ltmp460-.Lfunc_begin35        // >> Call Site 1 <<
	.uleb128 .Ltmp461-.Ltmp460              //   Call between .Ltmp460 and .Ltmp461
	.uleb128 .Ltmp462-.Lfunc_begin35        //     jumps to .Ltmp462
	.byte	1                               //   On action: 1
.Lcst_end35:
	.byte	1                               // >> Action Record 1 <<
                                        //   Catch TypeInfo 1
	.byte	0                               //   No further actions
	.p2align	2, 0x0
                                        // >> Catch TypeInfos <<
	.xword	0                               // TypeInfo 1
.Lttbase23:
	.p2align	2, 0x0
                                        // -- End function
	.text
	.p2align	2                               // -- Begin function _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_12EEEEED0Ev
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_12EEEEED0Ev,@function
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_12EEEEED0Ev: // @"_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_12EEEEED0Ev"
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
.Lfunc_end103:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_12EEEEED0Ev, .Lfunc_end103-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_12EEEEED0Ev
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_12EEEEE6_M_runEv
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_12EEEEE6_M_runEv,@function
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_12EEEEE6_M_runEv: // @"_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_12EEEEE6_M_runEv"
	.cfi_startproc
// %bb.0:
	stp	x29, x30, [sp, #-48]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 48
	stp	x22, x21, [sp, #16]             // 16-byte Folded Spill
	stp	x20, x19, [sp, #32]             // 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 48
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -24
	.cfi_offset w22, -32
	.cfi_offset w30, -40
	.cfi_offset w29, -48
	.cfi_remember_state
	mov	x19, x0
	mov	w21, wzr
	mov	w22, #30000                     // =0x7530
.LBB104_1:                              // =>This Loop Header: Depth=1
                                        //     Child Loop BB104_2 Depth 2
	ldr	x20, [x19, #8]
.LBB104_2:                              //   Parent Loop BB104_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	x0, x20
	bl	pthread_rwlock_rdlock
	cmp	w0, #11
	b.eq	.LBB104_2
// %bb.3:                               //   in Loop: Header=BB104_1 Depth=1
	cmp	w0, #35
	b.eq	.LBB104_6
// %bb.4:                               //   in Loop: Header=BB104_1 Depth=1
	ldp	x9, x8, [x19, #16]
	mov	x0, x20
	ldr	x8, [x8]
	cmp	x8, x22
	ldr	w8, [x9]
	cset	w10, eq
	orr	w8, w8, w10
	str	w8, [x9]
	bl	pthread_rwlock_unlock
	add	w21, w21, #1
	cmp	w21, #200
	b.ne	.LBB104_1
// %bb.5:
	.cfi_def_cfa wsp, 48
	ldp	x20, x19, [sp, #32]             // 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             // 16-byte Folded Reload
	ldp	x29, x30, [sp], #48             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w22
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB104_6:
	.cfi_restore_state
	bl	_ZSt20__throw_system_errori
.Lfunc_end104:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_12EEEEE6_M_runEv, .Lfunc_end104-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_12EEEEE6_M_runEv
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEED2Ev
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEED2Ev,@function
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEED2Ev: // @"_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEED2Ev"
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
	ldr	x20, [x0, #8]
	mov	x19, x0
	adrp	x8, _ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEEE+16
	add	x8, x8, :lo12:_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEEE+16
	str	x8, [x0]
	cbz	x20, .LBB105_3
// %bb.1:
	mov	w0, #-1                         // =0xffffffff
	mov	x1, x20
	bl	__aarch64_ldadd4_acq_rel
	cmp	w0, #1
	b.ne	.LBB105_3
// %bb.2:
	mov	x0, x20
	bl	_ZdlPv
.LBB105_3:
	mov	x0, x19
	.cfi_def_cfa wsp, 32
	ldp	x20, x19, [sp, #16]             // 16-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w30
	.cfi_restore w29
	b	_ZNSt6thread6_StateD2Ev
.Lfunc_end105:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEED2Ev, .Lfunc_end105-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEED2Ev
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEED0Ev
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEED0Ev,@function
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEED0Ev: // @"_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEED0Ev"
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
	ldr	x20, [x0, #8]
	mov	x19, x0
	adrp	x8, _ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEEE+16
	add	x8, x8, :lo12:_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEEE+16
	str	x8, [x0]
	cbz	x20, .LBB106_3
// %bb.1:
	mov	w0, #-1                         // =0xffffffff
	mov	x1, x20
	bl	__aarch64_ldadd4_acq_rel
	cmp	w0, #1
	b.ne	.LBB106_3
// %bb.2:
	mov	x0, x20
	bl	_ZdlPv
.LBB106_3:
	mov	x0, x19
	bl	_ZNSt6thread6_StateD2Ev
	mov	x0, x19
	.cfi_def_cfa wsp, 32
	ldp	x20, x19, [sp, #16]             // 16-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w30
	.cfi_restore w29
	b	_ZdlPv
.Lfunc_end106:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEED0Ev, .Lfunc_end106-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEED0Ev
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEE6_M_runEv
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEE6_M_runEv,@function
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEE6_M_runEv: // @"_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEE6_M_runEv"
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
	.cfi_remember_state
	ldr	x19, [x0, #8]
	str	xzr, [x0, #8]
	b	.LBB107_2
.LBB107_1:                              //   in Loop: Header=BB107_2 Depth=1
	bl	sched_yield
.LBB107_2:                              // =>This Inner Loop Header: Depth=1
	cbz	x19, .LBB107_1
// %bb.3:                               //   in Loop: Header=BB107_2 Depth=1
	add	x8, x19, #4
	ldar	w8, [x8]
	tbz	w8, #0, .LBB107_1
// %bb.4:
	adrp	x0, .Lstr.22
	add	x0, x0, :lo12:.Lstr.22
	bl	puts
	mov	w0, #-1                         // =0xffffffff
	mov	x1, x19
	bl	__aarch64_ldadd4_acq_rel
	cmp	w0, #1
	b.ne	.LBB107_6
// %bb.5:
	mov	x0, x19
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	b	_ZdlPv
.LBB107_6:
	.cfi_restore_state
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end107:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEE6_M_runEv, .Lfunc_end107-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEE6_M_runEv
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_13EEEEED0Ev
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_13EEEEED0Ev,@function
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_13EEEEED0Ev: // @"_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_13EEEEED0Ev"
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
.Lfunc_end108:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_13EEEEED0Ev, .Lfunc_end108-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_13EEEEED0Ev
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_13EEEEE6_M_runEv
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_13EEEEE6_M_runEv,@function
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_13EEEEE6_M_runEv: // @"_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_13EEEEE6_M_runEv"
	.cfi_startproc
// %bb.0:
.LBB109_1:                              // =>This Inner Loop Header: Depth=1
	ldr	x8, [x0, #8]
	ldar	w8, [x8]
	cbz	w8, .LBB109_1
// %bb.2:
	adrp	x0, .Lstr.23
	add	x0, x0, :lo12:.Lstr.23
	b	puts
.Lfunc_end109:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_13EEEEE6_M_runEv, .Lfunc_end109-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_13EEEEE6_M_runEv
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_14EEEEED0Ev
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_14EEEEED0Ev,@function
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_14EEEEED0Ev: // @"_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_14EEEEED0Ev"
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
.Lfunc_end110:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_14EEEEED0Ev, .Lfunc_end110-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_14EEEEED0Ev
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_14EEEEE6_M_runEv
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_14EEEEE6_M_runEv,@function
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_14EEEEE6_M_runEv: // @"_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_14EEEEE6_M_runEv"
	.cfi_startproc
// %bb.0:
	ret
.Lfunc_end111:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_14EEEEE6_M_runEv, .Lfunc_end111-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_14EEEEE6_M_runEv
	.cfi_endproc
                                        // -- End function
	.globl	_ZTH4textB5cxx11                // -- Begin function _ZTH4textB5cxx11
	.p2align	2
	.type	_ZTH4textB5cxx11,@function
_ZTH4textB5cxx11:                       // @_ZTH4textB5cxx11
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
	mrs	x20, TPIDR_EL0
	add	x8, x20, :tprel_hi12:__tls_guard
	add	x8, x8, :tprel_lo12_nc:__tls_guard
	ldrb	w9, [x8]
	cbz	w9, .LBB112_2
// %bb.1:
	.cfi_def_cfa wsp, 32
	ldp	x20, x19, [sp, #16]             // 16-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB112_2:
	.cfi_restore_state
	mov	w9, #1                          // =0x1
	add	x10, x20, :tprel_hi12:_Z4textB5cxx11
	adrp	x19, __dso_handle
	add	x19, x19, :lo12:__dso_handle
	strb	w9, [x8]
	add	x1, x10, :tprel_lo12_nc:_Z4textB5cxx11
	mov	w8, #29811                      // =0x7473
	mov	x9, x1
	mov	w11, #116                       // =0x74
	movk	w8, #29281, lsl #16
	adrp	x0, _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev
	add	x0, x0, :lo12:_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev
	str	w8, [x9, #16]!
	mov	w8, #5                          // =0x5
	mov	x2, x19
	strh	w11, [x1, #20]
	stp	x9, x8, [x1]
	bl	__cxa_thread_atexit
	add	x8, x20, :tprel_hi12:loud
	adrp	x0, _ZN4LoudD2Ev
	add	x0, x0, :lo12:_ZN4LoudD2Ev
	add	x1, x8, :tprel_lo12_nc:loud
	mov	x2, x19
	.cfi_def_cfa wsp, 32
	ldp	x20, x19, [sp, #16]             // 16-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w30
	.cfi_restore w29
	b	__cxa_thread_atexit
.Lfunc_end112:
	.size	_ZTH4textB5cxx11, .Lfunc_end112-_ZTH4textB5cxx11
	.cfi_endproc
                                        // -- End function
	.section	.text._ZTW3own,"axG",@progbits,_ZTW3own,comdat
	.hidden	_ZTW3own                        // -- Begin function _ZTW3own
	.weak	_ZTW3own
	.p2align	2
	.type	_ZTW3own,@function
_ZTW3own:                               // @_ZTW3own
	.cfi_startproc
// %bb.0:
	mrs	x8, TPIDR_EL0
	add	x8, x8, :tprel_hi12:own
	add	x0, x8, :tprel_lo12_nc:own
	ret
.Lfunc_end113:
	.size	_ZTW3own, .Lfunc_end113-_ZTW3own
	.cfi_endproc
                                        // -- End function
	.type	own,@object                     // @own
	.section	.tdata,"awT",@progbits
	.globl	own
	.p2align	2, 0x0
own:
	.word	7                               // 0x7
	.size	own, 4

	.type	_Z4textB5cxx11,@object          // @_Z4textB5cxx11
	.section	.tbss,"awT",@nobits
	.globl	_Z4textB5cxx11
	.p2align	3, 0x0
_Z4textB5cxx11:
	.zero	32
	.size	_Z4textB5cxx11, 32

	.type	.L.str,@object                  // @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"start"
	.size	.L.str, 6

	.hidden	__dso_handle
	.type	loud,@object                    // @loud
	.section	.tbss,"awT",@nobits
	.globl	loud
	.p2align	2, 0x0
loud:
	.zero	4
	.size	loud, 4

	.type	.L.str.2,@object                // @.str.2
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.2:
	.asciz	"%d %ld %d %s\n"
	.size	.L.str.2, 14

	.type	.L.str.3,@object                // @.str.3
.L.str.3:
	.asciz	"%zu\n"
	.size	.L.str.3, 5

	.type	.L.str.4,@object                // @.str.4
.L.str.4:
	.asciz	"%d\n"
	.size	.L.str.4, 4

	.type	.L.str.6,@object                // @.str.6
.L.str.6:
	.asciz	"%d %d\n"
	.size	.L.str.6, 7

	.type	.L.str.8,@object                // @.str.8
.L.str.8:
	.asciz	"basic_string::_M_create"
	.size	.L.str.8, 24

	.type	.L.str.9,@object                // @.str.9
.L.str.9:
	.asciz	"gone %d\n"
	.size	.L.str.9, 9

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

	.type	.L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits,@object // @__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits:
	.asciz	"00010203040506070809101112131415161718192021222324252627282930313233343536373839404142434445464748495051525354555657585960616263646566676869707172737475767778798081828384858687888990919293949596979899"
	.size	.L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits, 201

	.type	.L.str.11,@object               // @.str.11
.L.str.11:
	.asciz	"basic_string::append"
	.size	.L.str.11, 21

	.type	.L.str.13,@object               // @.str.13
.L.str.13:
	.asciz	"basic_string::_M_replace"
	.size	.L.str.13, 25

	.type	.L.str.15,@object               // @.str.15
.L.str.15:
	.asciz	"vector::_M_realloc_insert"
	.size	.L.str.15, 26

	.type	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_2EEEEEE,@object // @"_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_2EEEEEE"
	.section	.rodata,"a",@progbits
	.p2align	3, 0x0
_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_2EEEEEE:
	.xword	0
	.xword	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_2EEEEEE
	.xword	_ZNSt6thread6_StateD2Ev
	.xword	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_2EEEEED0Ev
	.xword	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_2EEEEE6_M_runEv
	.size	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_2EEEEEE, 40

	.type	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_2EEEEEE,@object // @"_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_2EEEEEE"
_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_2EEEEEE:
	.asciz	"NSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_2EEEEEE"
	.size	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_2EEEEEE, 65

	.type	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_2EEEEEE,@object // @"_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_2EEEEEE"
	.p2align	3, 0x0
_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_2EEEEEE:
	.xword	_ZTVN10__cxxabiv120__si_class_type_infoE+16
	.xword	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_2EEEEEE
	.xword	_ZTINSt6thread6_StateE
	.size	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_2EEEEEE, 24

	.type	_ZZNSt8__detail18__waiter_pool_base6_S_forEPKvE3__w,@object // @_ZZNSt8__detail18__waiter_pool_base6_S_forEPKvE3__w
	.section	.bss._ZZNSt8__detail18__waiter_pool_base6_S_forEPKvE3__w,"awG",@nobits,_ZZNSt8__detail18__waiter_pool_base6_S_forEPKvE3__w,comdat
	.weak	_ZZNSt8__detail18__waiter_pool_base6_S_forEPKvE3__w
	.p2align	6, 0x0
_ZZNSt8__detail18__waiter_pool_base6_S_forEPKvE3__w:
	.word	0                               // 0x0
	.zero	60
	.word	0                               // 0x0
	.zero	60
	.word	0                               // 0x0
	.zero	60
	.word	0                               // 0x0
	.zero	60
	.word	0                               // 0x0
	.zero	60
	.word	0                               // 0x0
	.zero	60
	.word	0                               // 0x0
	.zero	60
	.word	0                               // 0x0
	.zero	60
	.word	0                               // 0x0
	.zero	60
	.word	0                               // 0x0
	.zero	60
	.word	0                               // 0x0
	.zero	60
	.word	0                               // 0x0
	.zero	60
	.word	0                               // 0x0
	.zero	60
	.word	0                               // 0x0
	.zero	60
	.word	0                               // 0x0
	.zero	60
	.word	0                               // 0x0
	.zero	60
	.word	0                               // 0x0
	.zero	60
	.word	0                               // 0x0
	.zero	60
	.word	0                               // 0x0
	.zero	60
	.word	0                               // 0x0
	.zero	60
	.word	0                               // 0x0
	.zero	60
	.word	0                               // 0x0
	.zero	60
	.word	0                               // 0x0
	.zero	60
	.word	0                               // 0x0
	.zero	60
	.word	0                               // 0x0
	.zero	60
	.word	0                               // 0x0
	.zero	60
	.word	0                               // 0x0
	.zero	60
	.word	0                               // 0x0
	.zero	60
	.word	0                               // 0x0
	.zero	60
	.word	0                               // 0x0
	.zero	60
	.word	0                               // 0x0
	.zero	60
	.word	0                               // 0x0
	.zero	60
	.size	_ZZNSt8__detail18__waiter_pool_base6_S_forEPKvE3__w, 2048

	.type	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_4EEEEEE,@object // @"_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_4EEEEEE"
	.section	.rodata,"a",@progbits
	.p2align	3, 0x0
_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_4EEEEEE:
	.xword	0
	.xword	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_4EEEEEE
	.xword	_ZNSt6thread6_StateD2Ev
	.xword	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_4EEEEED0Ev
	.xword	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_4EEEEE6_M_runEv
	.size	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_4EEEEEE, 40

	.type	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_4EEEEEE,@object // @"_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_4EEEEEE"
_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_4EEEEEE:
	.asciz	"NSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_4EEEEEE"
	.size	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_4EEEEEE, 65

	.type	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_4EEEEEE,@object // @"_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_4EEEEEE"
	.p2align	3, 0x0
_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_4EEEEEE:
	.xword	_ZTVN10__cxxabiv120__si_class_type_infoE+16
	.xword	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_4EEEEEE
	.xword	_ZTINSt6thread6_StateE
	.size	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_4EEEEEE, 24

	.type	.L.str.16,@object               // @.str.16
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.16:
	.asciz	"cannot create std::deque larger than max_size()"
	.size	.L.str.16, 48

	.type	_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE,@object // @"_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE"
	.section	.rodata,"a",@progbits
	.p2align	3, 0x0
_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE:
	.xword	0
	.xword	_ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE
	.xword	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EED2Ev
	.xword	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev
	.xword	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv
	.xword	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv
	.xword	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info
	.size	_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE, 56

	.type	_ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE,@object // @"_ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE"
_ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE:
	.asciz	"St23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE"
	.size	_ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE, 151

	.type	_ZTSSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE,@object // @_ZTSSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE
	.section	.rodata._ZTSSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE,"aG",@progbits,_ZTSSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE,comdat
	.weak	_ZTSSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE
_ZTSSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE:
	.asciz	"St16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE"
	.size	_ZTSSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE, 52

	.type	_ZTSSt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE,@object // @_ZTSSt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE
	.section	.rodata._ZTSSt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE,"aG",@progbits,_ZTSSt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE,comdat
	.weak	_ZTSSt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE
_ZTSSt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE:
	.asciz	"St11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE"
	.size	_ZTSSt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE, 47

	.type	_ZTISt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE,@object // @_ZTISt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE
	.section	.rodata._ZTISt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE,"aG",@progbits,_ZTISt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE,comdat
	.weak	_ZTISt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE
	.p2align	3, 0x0
_ZTISt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE:
	.xword	_ZTVN10__cxxabiv117__class_type_infoE+16
	.xword	_ZTSSt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE
	.size	_ZTISt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE, 16

	.type	_ZTISt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE,@object // @_ZTISt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE
	.section	.rodata._ZTISt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE,"aG",@progbits,_ZTISt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE,comdat
	.weak	_ZTISt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE
	.p2align	3, 0x0
_ZTISt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE:
	.xword	_ZTVN10__cxxabiv120__si_class_type_infoE+16
	.xword	_ZTSSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE
	.xword	_ZTISt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE
	.size	_ZTISt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE, 24

	.type	_ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE,@object // @"_ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE"
	.section	.rodata,"a",@progbits
	.p2align	3, 0x0
_ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE:
	.xword	_ZTVN10__cxxabiv120__si_class_type_infoE+16
	.xword	_ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE
	.xword	_ZTISt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE
	.size	_ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE, 24

	.type	_ZTVNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEE,@object // @"_ZTVNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEE"
	.p2align	3, 0x0
_ZTVNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEE:
	.xword	0
	.xword	_ZTINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEE
	.xword	_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiED2Ev
	.xword	_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiED0Ev
	.xword	_ZNSt13__future_base21_Async_state_commonV217_M_complete_asyncEv
	.xword	_ZNKSt13__future_base13_State_baseV221_M_is_deferred_futureEv
	.size	_ZTVNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEE, 48

	.type	_ZTSNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEE,@object // @"_ZTSNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEE"
_ZTSNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEE:
	.asciz	"NSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEE"
	.size	_ZTSNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEE, 88

	.type	_ZTSNSt13__future_base21_Async_state_commonV2E,@object // @_ZTSNSt13__future_base21_Async_state_commonV2E
	.section	.rodata._ZTSNSt13__future_base21_Async_state_commonV2E,"aG",@progbits,_ZTSNSt13__future_base21_Async_state_commonV2E,comdat
	.weak	_ZTSNSt13__future_base21_Async_state_commonV2E
_ZTSNSt13__future_base21_Async_state_commonV2E:
	.asciz	"NSt13__future_base21_Async_state_commonV2E"
	.size	_ZTSNSt13__future_base21_Async_state_commonV2E, 43

	.type	_ZTSNSt13__future_base13_State_baseV2E,@object // @_ZTSNSt13__future_base13_State_baseV2E
	.section	.rodata._ZTSNSt13__future_base13_State_baseV2E,"aG",@progbits,_ZTSNSt13__future_base13_State_baseV2E,comdat
	.weak	_ZTSNSt13__future_base13_State_baseV2E
_ZTSNSt13__future_base13_State_baseV2E:
	.asciz	"NSt13__future_base13_State_baseV2E"
	.size	_ZTSNSt13__future_base13_State_baseV2E, 35

	.type	_ZTINSt13__future_base13_State_baseV2E,@object // @_ZTINSt13__future_base13_State_baseV2E
	.section	.rodata._ZTINSt13__future_base13_State_baseV2E,"aG",@progbits,_ZTINSt13__future_base13_State_baseV2E,comdat
	.weak	_ZTINSt13__future_base13_State_baseV2E
	.p2align	3, 0x0
_ZTINSt13__future_base13_State_baseV2E:
	.xword	_ZTVN10__cxxabiv117__class_type_infoE+16
	.xword	_ZTSNSt13__future_base13_State_baseV2E
	.size	_ZTINSt13__future_base13_State_baseV2E, 16

	.type	_ZTINSt13__future_base21_Async_state_commonV2E,@object // @_ZTINSt13__future_base21_Async_state_commonV2E
	.section	.rodata._ZTINSt13__future_base21_Async_state_commonV2E,"aG",@progbits,_ZTINSt13__future_base21_Async_state_commonV2E,comdat
	.weak	_ZTINSt13__future_base21_Async_state_commonV2E
	.p2align	3, 0x0
_ZTINSt13__future_base21_Async_state_commonV2E:
	.xword	_ZTVN10__cxxabiv120__si_class_type_infoE+16
	.xword	_ZTSNSt13__future_base21_Async_state_commonV2E
	.xword	_ZTINSt13__future_base13_State_baseV2E
	.size	_ZTINSt13__future_base21_Async_state_commonV2E, 24

	.type	_ZTINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEE,@object // @"_ZTINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEE"
	.section	.rodata,"a",@progbits
	.p2align	3, 0x0
_ZTINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEE:
	.xword	_ZTVN10__cxxabiv120__si_class_type_infoE+16
	.xword	_ZTSNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEE
	.xword	_ZTINSt13__future_base21_Async_state_commonV2E
	.size	_ZTINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEE, 24

	.type	_ZTVNSt13__future_base21_Async_state_commonV2E,@object // @_ZTVNSt13__future_base21_Async_state_commonV2E
	.section	.rodata._ZTVNSt13__future_base21_Async_state_commonV2E,"aG",@progbits,_ZTVNSt13__future_base21_Async_state_commonV2E,comdat
	.weak	_ZTVNSt13__future_base21_Async_state_commonV2E
	.p2align	3, 0x0
_ZTVNSt13__future_base21_Async_state_commonV2E:
	.xword	0
	.xword	_ZTINSt13__future_base21_Async_state_commonV2E
	.xword	_ZNSt13__future_base21_Async_state_commonV2D2Ev
	.xword	_ZNSt13__future_base21_Async_state_commonV2D0Ev
	.xword	_ZNSt13__future_base21_Async_state_commonV217_M_complete_asyncEv
	.xword	_ZNKSt13__future_base13_State_baseV221_M_is_deferred_futureEv
	.size	_ZTVNSt13__future_base21_Async_state_commonV2E, 48

	.type	_ZTVNSt13__future_base13_State_baseV2E,@object // @_ZTVNSt13__future_base13_State_baseV2E
	.section	.rodata._ZTVNSt13__future_base13_State_baseV2E,"aG",@progbits,_ZTVNSt13__future_base13_State_baseV2E,comdat
	.weak	_ZTVNSt13__future_base13_State_baseV2E
	.p2align	3, 0x0
_ZTVNSt13__future_base13_State_baseV2E:
	.xword	0
	.xword	_ZTINSt13__future_base13_State_baseV2E
	.xword	_ZNSt13__future_base13_State_baseV2D2Ev
	.xword	_ZNSt13__future_base13_State_baseV2D0Ev
	.xword	_ZNSt13__future_base13_State_baseV217_M_complete_asyncEv
	.xword	_ZNKSt13__future_base13_State_baseV221_M_is_deferred_futureEv
	.size	_ZTVNSt13__future_base13_State_baseV2E, 48

	.type	_ZTVNSt13__future_base7_ResultIiEE,@object // @_ZTVNSt13__future_base7_ResultIiEE
	.section	.rodata._ZTVNSt13__future_base7_ResultIiEE,"aG",@progbits,_ZTVNSt13__future_base7_ResultIiEE,comdat
	.weak	_ZTVNSt13__future_base7_ResultIiEE
	.p2align	3, 0x0
_ZTVNSt13__future_base7_ResultIiEE:
	.xword	0
	.xword	_ZTINSt13__future_base7_ResultIiEE
	.xword	_ZNSt13__future_base7_ResultIiE10_M_destroyEv
	.xword	_ZNSt13__future_base7_ResultIiED2Ev
	.xword	_ZNSt13__future_base7_ResultIiED0Ev
	.size	_ZTVNSt13__future_base7_ResultIiEE, 40

	.type	_ZTSNSt13__future_base7_ResultIiEE,@object // @_ZTSNSt13__future_base7_ResultIiEE
	.section	.rodata._ZTSNSt13__future_base7_ResultIiEE,"aG",@progbits,_ZTSNSt13__future_base7_ResultIiEE,comdat
	.weak	_ZTSNSt13__future_base7_ResultIiEE
_ZTSNSt13__future_base7_ResultIiEE:
	.asciz	"NSt13__future_base7_ResultIiEE"
	.size	_ZTSNSt13__future_base7_ResultIiEE, 31

	.type	_ZTINSt13__future_base7_ResultIiEE,@object // @_ZTINSt13__future_base7_ResultIiEE
	.section	.rodata._ZTINSt13__future_base7_ResultIiEE,"aG",@progbits,_ZTINSt13__future_base7_ResultIiEE,comdat
	.weak	_ZTINSt13__future_base7_ResultIiEE
	.p2align	3, 0x0
_ZTINSt13__future_base7_ResultIiEE:
	.xword	_ZTVN10__cxxabiv120__si_class_type_infoE+16
	.xword	_ZTSNSt13__future_base7_ResultIiEE
	.xword	_ZTINSt13__future_base12_Result_baseE
	.size	_ZTINSt13__future_base7_ResultIiEE, 24

	.type	_ZTSNSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEE,@object // @"_ZTSNSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEE"
	.section	.rodata,"a",@progbits
_ZTSNSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEE:
	.asciz	"NSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEE"
	.size	_ZTSNSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEE, 141

	.type	_ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEE,@object // @"_ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEE"
	.p2align	3, 0x0
_ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEE:
	.xword	_ZTVN10__cxxabiv117__class_type_infoE+16
	.xword	_ZTSNSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEE
	.size	_ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEE, 16

	.type	.L.str.17,@object               // @.str.17
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.17:
	.asciz	"std::future_error: "
	.size	.L.str.17, 20

	.type	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_5iEEEEiEEFvvEPS8_EEEEEE,@object // @"_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_5iEEEEiEEFvvEPS8_EEEEEE"
	.section	.rodata,"a",@progbits
	.p2align	3, 0x0
_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_5iEEEEiEEFvvEPS8_EEEEEE:
	.xword	0
	.xword	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_5iEEEEiEEFvvEPS8_EEEEEE
	.xword	_ZNSt6thread6_StateD2Ev
	.xword	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_5iEEEEiEEFvvEPS8_EEEEED0Ev
	.xword	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_5iEEEEiEEFvvEPS8_EEEEE6_M_runEv
	.size	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_5iEEEEiEEFvvEPS8_EEEEEE, 40

	.type	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_5iEEEEiEEFvvEPS8_EEEEEE,@object // @"_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_5iEEEEiEEFvvEPS8_EEEEEE"
_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_5iEEEEiEEFvvEPS8_EEEEEE:
	.asciz	"NSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_5iEEEEiEEFvvEPS8_EEEEEE"
	.size	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_5iEEEEiEEFvvEPS8_EEEEEE, 130

	.type	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_5iEEEEiEEFvvEPS8_EEEEEE,@object // @"_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_5iEEEEiEEFvvEPS8_EEEEEE"
	.p2align	3, 0x0
_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_5iEEEEiEEFvvEPS8_EEEEEE:
	.xword	_ZTVN10__cxxabiv120__si_class_type_infoE+16
	.xword	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_5iEEEEiEEFvvEPS8_EEEEEE
	.xword	_ZTINSt6thread6_StateE
	.size	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_5iEEEEiEEFvvEPS8_EEEEEE, 24

	.type	_ZTSSt19_Sp_make_shared_tag,@object // @_ZTSSt19_Sp_make_shared_tag
	.section	.rodata._ZTSSt19_Sp_make_shared_tag,"aG",@progbits,_ZTSSt19_Sp_make_shared_tag,comdat
	.weak	_ZTSSt19_Sp_make_shared_tag
_ZTSSt19_Sp_make_shared_tag:
	.asciz	"St19_Sp_make_shared_tag"
	.size	_ZTSSt19_Sp_make_shared_tag, 24

	.type	_ZZNSt19_Sp_make_shared_tag5_S_tiEvE5__tag,@object // @_ZZNSt19_Sp_make_shared_tag5_S_tiEvE5__tag
	.section	.rodata._ZZNSt19_Sp_make_shared_tag5_S_tiEvE5__tag,"aG",@progbits,_ZZNSt19_Sp_make_shared_tag5_S_tiEvE5__tag,comdat
	.weak	_ZZNSt19_Sp_make_shared_tag5_S_tiEvE5__tag
	.p2align	3, 0x0
_ZZNSt19_Sp_make_shared_tag5_S_tiEvE5__tag:
	.zero	16
	.size	_ZZNSt19_Sp_make_shared_tag5_S_tiEvE5__tag, 16

	.type	_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE,@object // @"_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE"
	.section	.rodata,"a",@progbits
	.p2align	3, 0x0
_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE:
	.xword	0
	.xword	_ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE
	.xword	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EED2Ev
	.xword	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev
	.xword	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv
	.xword	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv
	.xword	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info
	.size	_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE, 56

	.type	_ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE,@object // @"_ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE"
_ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE:
	.asciz	"St23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE"
	.size	_ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE, 150

	.type	_ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE,@object // @"_ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE"
	.p2align	3, 0x0
_ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE:
	.xword	_ZTVN10__cxxabiv120__si_class_type_infoE+16
	.xword	_ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE
	.xword	_ZTISt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE
	.size	_ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE, 24

	.type	_ZTVNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEE,@object // @"_ZTVNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEE"
	.p2align	3, 0x0
_ZTVNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEE:
	.xword	0
	.xword	_ZTINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEE
	.xword	_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiED2Ev
	.xword	_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiED0Ev
	.xword	_ZNSt13__future_base21_Async_state_commonV217_M_complete_asyncEv
	.xword	_ZNKSt13__future_base13_State_baseV221_M_is_deferred_futureEv
	.size	_ZTVNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEE, 48

	.type	_ZTSNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEE,@object // @"_ZTSNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEE"
_ZTSNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEE:
	.asciz	"NSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEE"
	.size	_ZTSNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEE, 87

	.type	_ZTINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEE,@object // @"_ZTINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEE"
	.p2align	3, 0x0
_ZTINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEE:
	.xword	_ZTVN10__cxxabiv120__si_class_type_infoE+16
	.xword	_ZTSNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEE
	.xword	_ZTINSt13__future_base21_Async_state_commonV2E
	.size	_ZTINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEE, 24

	.type	.L.str.18,@object               // @.str.18
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.18:
	.asciz	"no luck"
	.size	.L.str.18, 8

	.type	_ZTSNSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEE,@object // @"_ZTSNSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEE"
	.section	.rodata,"a",@progbits
_ZTSNSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEE:
	.asciz	"NSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEE"
	.size	_ZTSNSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEE, 140

	.type	_ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEE,@object // @"_ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEE"
	.p2align	3, 0x0
_ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEE:
	.xword	_ZTVN10__cxxabiv117__class_type_infoE+16
	.xword	_ZTSNSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEE
	.size	_ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEE, 16

	.type	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_6EEEEiEEFvvEPS8_EEEEEE,@object // @"_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_6EEEEiEEFvvEPS8_EEEEEE"
	.p2align	3, 0x0
_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_6EEEEiEEFvvEPS8_EEEEEE:
	.xword	0
	.xword	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_6EEEEiEEFvvEPS8_EEEEEE
	.xword	_ZNSt6thread6_StateD2Ev
	.xword	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_6EEEEiEEFvvEPS8_EEEEED0Ev
	.xword	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_6EEEEiEEFvvEPS8_EEEEE6_M_runEv
	.size	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_6EEEEiEEFvvEPS8_EEEEEE, 40

	.type	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_6EEEEiEEFvvEPS8_EEEEEE,@object // @"_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_6EEEEiEEFvvEPS8_EEEEEE"
_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_6EEEEiEEFvvEPS8_EEEEEE:
	.asciz	"NSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_6EEEEiEEFvvEPS8_EEEEEE"
	.size	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_6EEEEiEEFvvEPS8_EEEEEE, 129

	.type	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_6EEEEiEEFvvEPS8_EEEEEE,@object // @"_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_6EEEEiEEFvvEPS8_EEEEEE"
	.p2align	3, 0x0
_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_6EEEEiEEFvvEPS8_EEEEEE:
	.xword	_ZTVN10__cxxabiv120__si_class_type_infoE+16
	.xword	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_6EEEEiEEFvvEPS8_EEEEEE
	.xword	_ZTINSt6thread6_StateE
	.size	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_6EEEEiEEFvvEPS8_EEEEEE, 24

	.type	_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE,@object // @_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE
	.section	.rodata._ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE,"aG",@progbits,_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE,comdat
	.weak	_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE
	.p2align	3, 0x0
_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE:
	.xword	0
	.xword	_ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE
	.xword	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EED2Ev
	.xword	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev
	.xword	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv
	.xword	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv
	.xword	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info
	.size	_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE, 56

	.type	_ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE,@object // @_ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE
	.section	.rodata._ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE,"aG",@progbits,_ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE,comdat
	.weak	_ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE
_ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE:
	.asciz	"St23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE"
	.size	_ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE, 98

	.type	_ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE,@object // @_ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE
	.section	.rodata._ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE,"aG",@progbits,_ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE,comdat
	.weak	_ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE
	.p2align	3, 0x0
_ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE:
	.xword	_ZTVN10__cxxabiv120__si_class_type_infoE+16
	.xword	_ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE
	.xword	_ZTISt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE
	.size	_ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE, 24

	.type	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_7EEEEEE,@object // @"_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_7EEEEEE"
	.section	.rodata,"a",@progbits
	.p2align	3, 0x0
_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_7EEEEEE:
	.xword	0
	.xword	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_7EEEEEE
	.xword	_ZNSt6thread6_StateD2Ev
	.xword	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_7EEEEED0Ev
	.xword	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_7EEEEE6_M_runEv
	.size	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_7EEEEEE, 40

	.type	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_7EEEEEE,@object // @"_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_7EEEEEE"
_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_7EEEEEE:
	.asciz	"NSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_7EEEEEE"
	.size	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_7EEEEEE, 65

	.type	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_7EEEEEE,@object // @"_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_7EEEEEE"
	.p2align	3, 0x0
_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_7EEEEEE:
	.xword	_ZTVN10__cxxabiv120__si_class_type_infoE+16
	.xword	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_7EEEEEE
	.xword	_ZTINSt6thread6_StateE
	.size	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_7EEEEEE, 24

	.type	_ZTSNSt13__future_base13_State_baseV27_SetterIiOiEE,@object // @_ZTSNSt13__future_base13_State_baseV27_SetterIiOiEE
	.section	.rodata._ZTSNSt13__future_base13_State_baseV27_SetterIiOiEE,"aG",@progbits,_ZTSNSt13__future_base13_State_baseV27_SetterIiOiEE,comdat
	.weak	_ZTSNSt13__future_base13_State_baseV27_SetterIiOiEE
_ZTSNSt13__future_base13_State_baseV27_SetterIiOiEE:
	.asciz	"NSt13__future_base13_State_baseV27_SetterIiOiEE"
	.size	_ZTSNSt13__future_base13_State_baseV27_SetterIiOiEE, 48

	.type	_ZTINSt13__future_base13_State_baseV27_SetterIiOiEE,@object // @_ZTINSt13__future_base13_State_baseV27_SetterIiOiEE
	.section	.rodata._ZTINSt13__future_base13_State_baseV27_SetterIiOiEE,"aG",@progbits,_ZTINSt13__future_base13_State_baseV27_SetterIiOiEE,comdat
	.weak	_ZTINSt13__future_base13_State_baseV27_SetterIiOiEE
	.p2align	3, 0x0
_ZTINSt13__future_base13_State_baseV27_SetterIiOiEE:
	.xword	_ZTVN10__cxxabiv117__class_type_infoE+16
	.xword	_ZTSNSt13__future_base13_State_baseV27_SetterIiOiEE
	.size	_ZTINSt13__future_base13_State_baseV27_SetterIiOiEE, 16

	.type	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_9EEEEEE,@object // @"_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_9EEEEEE"
	.section	.rodata,"a",@progbits
	.p2align	3, 0x0
_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_9EEEEEE:
	.xword	0
	.xword	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_9EEEEEE
	.xword	_ZNSt6thread6_StateD2Ev
	.xword	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_9EEEEED0Ev
	.xword	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_9EEEEE6_M_runEv
	.size	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_9EEEEEE, 40

	.type	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_9EEEEEE,@object // @"_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_9EEEEEE"
_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_9EEEEEE:
	.asciz	"NSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_9EEEEEE"
	.size	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_9EEEEEE, 65

	.type	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_9EEEEEE,@object // @"_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_9EEEEEE"
	.p2align	3, 0x0
_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_9EEEEEE:
	.xword	_ZTVN10__cxxabiv120__si_class_type_infoE+16
	.xword	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_9EEEEEE
	.xword	_ZTINSt6thread6_StateE
	.size	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_9EEEEEE, 24

	.type	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_10EEEEEE,@object // @"_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_10EEEEEE"
	.p2align	3, 0x0
_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_10EEEEEE:
	.xword	0
	.xword	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_10EEEEEE
	.xword	_ZNSt6thread6_StateD2Ev
	.xword	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_10EEEEED0Ev
	.xword	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_10EEEEE6_M_runEv
	.size	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_10EEEEEE, 40

	.type	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_10EEEEEE,@object // @"_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_10EEEEEE"
_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_10EEEEEE:
	.asciz	"NSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_10EEEEEE"
	.size	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_10EEEEEE, 66

	.type	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_10EEEEEE,@object // @"_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_10EEEEEE"
	.p2align	3, 0x0
_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_10EEEEEE:
	.xword	_ZTVN10__cxxabiv120__si_class_type_infoE+16
	.xword	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_10EEEEEE
	.xword	_ZTINSt6thread6_StateE
	.size	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_10EEEEEE, 24

	.type	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_11EEEEEE,@object // @"_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_11EEEEEE"
	.p2align	3, 0x0
_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_11EEEEEE:
	.xword	0
	.xword	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_11EEEEEE
	.xword	_ZNSt6thread6_StateD2Ev
	.xword	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_11EEEEED0Ev
	.xword	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_11EEEEE6_M_runEv
	.size	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_11EEEEEE, 40

	.type	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_11EEEEEE,@object // @"_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_11EEEEEE"
_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_11EEEEEE:
	.asciz	"NSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_11EEEEEE"
	.size	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_11EEEEEE, 66

	.type	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_11EEEEEE,@object // @"_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_11EEEEEE"
	.p2align	3, 0x0
_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_11EEEEEE:
	.xword	_ZTVN10__cxxabiv120__si_class_type_infoE+16
	.xword	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_11EEEEEE
	.xword	_ZTINSt6thread6_StateE
	.size	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_11EEEEEE, 24

	.type	.L.str.19,@object               // @.str.19
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.19:
	.asciz	"woke %d\n"
	.size	.L.str.19, 9

	.type	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_12EEEEEE,@object // @"_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_12EEEEEE"
	.section	.rodata,"a",@progbits
	.p2align	3, 0x0
_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_12EEEEEE:
	.xword	0
	.xword	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_12EEEEEE
	.xword	_ZNSt6thread6_StateD2Ev
	.xword	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_12EEEEED0Ev
	.xword	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_12EEEEE6_M_runEv
	.size	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_12EEEEEE, 40

	.type	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_12EEEEEE,@object // @"_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_12EEEEEE"
_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_12EEEEEE:
	.asciz	"NSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_12EEEEEE"
	.size	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_12EEEEEE, 66

	.type	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_12EEEEEE,@object // @"_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_12EEEEEE"
	.p2align	3, 0x0
_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_12EEEEEE:
	.xword	_ZTVN10__cxxabiv120__si_class_type_infoE+16
	.xword	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_12EEEEEE
	.xword	_ZTINSt6thread6_StateE
	.size	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_12EEEEEE, 24

	.type	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEEE,@object // @"_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEEE"
	.p2align	3, 0x0
_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEEE:
	.xword	0
	.xword	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEEE
	.xword	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEED2Ev
	.xword	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEED0Ev
	.xword	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEE6_M_runEv
	.size	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEEE, 40

	.type	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEEE,@object // @"_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEEE"
_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEEE:
	.asciz	"NSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEEE"
	.size	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEEE, 79

	.type	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEEE,@object // @"_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEEE"
	.p2align	3, 0x0
_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEEE:
	.xword	_ZTVN10__cxxabiv120__si_class_type_infoE+16
	.xword	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEEE
	.xword	_ZTINSt6thread6_StateE
	.size	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEEE, 24

	.type	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_13EEEEEE,@object // @"_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_13EEEEEE"
	.p2align	3, 0x0
_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_13EEEEEE:
	.xword	0
	.xword	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_13EEEEEE
	.xword	_ZNSt6thread6_StateD2Ev
	.xword	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_13EEEEED0Ev
	.xword	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_13EEEEE6_M_runEv
	.size	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_13EEEEEE, 40

	.type	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_13EEEEEE,@object // @"_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_13EEEEEE"
_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_13EEEEEE:
	.asciz	"NSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_13EEEEEE"
	.size	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_13EEEEEE, 66

	.type	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_13EEEEEE,@object // @"_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_13EEEEEE"
	.p2align	3, 0x0
_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_13EEEEEE:
	.xword	_ZTVN10__cxxabiv120__si_class_type_infoE+16
	.xword	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_13EEEEEE
	.xword	_ZTINSt6thread6_StateE
	.size	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_13EEEEEE, 24

	.type	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_14EEEEEE,@object // @"_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_14EEEEEE"
	.p2align	3, 0x0
_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_14EEEEEE:
	.xword	0
	.xword	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_14EEEEEE
	.xword	_ZNSt6thread6_StateD2Ev
	.xword	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_14EEEEED0Ev
	.xword	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_14EEEEE6_M_runEv
	.size	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_14EEEEEE, 40

	.type	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_14EEEEEE,@object // @"_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_14EEEEEE"
_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_14EEEEEE:
	.asciz	"NSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_14EEEEEE"
	.size	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_14EEEEEE, 66

	.type	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_14EEEEEE,@object // @"_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_14EEEEEE"
	.p2align	3, 0x0
_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_14EEEEEE:
	.xword	_ZTVN10__cxxabiv120__si_class_type_infoE+16
	.xword	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_14EEEEEE
	.xword	_ZTINSt6thread6_StateE
	.size	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_14EEEEEE, 24

	.type	__tls_guard,@object             // @__tls_guard
	.section	.tbss,"awT",@nobits
	.p2align	2, 0x0
__tls_guard:
	.byte	0                               // 0x0
	.size	__tls_guard, 1

	.type	.Lstr,@object                   // @str
	.section	.rodata.str1.1,"aMS",@progbits,1
.Lstr:
	.asciz	"mixed up"
	.size	.Lstr, 9

	.type	.Lstr.22,@object                // @str.22
.Lstr.22:
	.asciz	"stopped"
	.size	.Lstr.22, 8

	.type	.Lstr.23,@object                // @str.23
.Lstr.23:
	.asciz	"spun"
	.size	.Lstr.23, 5

	.section	".linker-options","e",@llvm_linker_options
	.data
	.p2align	3, 0x0
.L_ZTIN10__cxxabiv115__forced_unwindE.DW.stub:
	.xword	_ZTIN10__cxxabiv115__forced_unwindE
.L_ZTISt12system_error.DW.stub:
	.xword	_ZTISt12system_error
.L_ZTISt9exception.DW.stub:
	.xword	_ZTISt9exception
	.globl	_ZTH4loud
	.type	_ZTH4loud,@function
.set _ZTH4loud, _ZTH4textB5cxx11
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
	.addrsig_sym __gxx_personality_v0
	.addrsig_sym _ZNSt6thread4joinEv
	.addrsig_sym _ZNSt6thread24_M_thread_deps_never_runEv
	.addrsig_sym _ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiE6_M_runEv
	.addrsig_sym _ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb
	.addrsig_sym __once_proxy
	.addrsig_sym _ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMNSt13__future_base13_State_baseV2EFvPSt8functionIFSt10unique_ptrINS3_12_Result_baseENS7_8_DeleterEEvEEPbEJPS4_SC_SD_EEvRS_OT_DpOT0_EUlvE_EERSI_ENUlvE_8__invokeEv
	.addrsig_sym _ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEEE9_M_invokeERKSt9_Any_data
	.addrsig_sym _ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEEE10_M_managerERSt9_Any_dataRKSI_St18_Manager_operation
	.addrsig_sym _ZNSt15__exception_ptr12__dest_thunkISt12future_errorEEvPv
	.addrsig_sym _ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMSt6threadFvvEJPS3_EEvRS_OT_DpOT0_EUlvE_EERS8_ENUlvE_8__invokeEv
	.addrsig_sym _ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiE6_M_runEv
	.addrsig_sym _ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEEE9_M_invokeERKSt9_Any_data
	.addrsig_sym _ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEEE10_M_managerERSt9_Any_dataRKSI_St18_Manager_operation
	.addrsig_sym _ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterIiOiEEE9_M_invokeERKSt9_Any_data
	.addrsig_sym _ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterIiOiEEE10_M_managerERSt9_Any_dataRKSB_St18_Manager_operation
	.addrsig_sym _ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIRZ4mainE3$_8JEEvRS_OT_DpOT0_EUlvE_EERS6_ENUlvE_8__invokeEv
	.addrsig_sym _ZTH4textB5cxx11
	.addrsig_sym _Unwind_Resume
	.addrsig_sym __dso_handle
	.addrsig_sym _ZTISt9exception
	.addrsig_sym _ZTISt12system_error
	.addrsig_sym _ZTVN10__cxxabiv120__si_class_type_infoE
	.addrsig_sym _ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEEE
	.addrsig_sym _ZTINSt6thread6_StateE
	.addrsig_sym _ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEEE
	.addrsig_sym _ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_2EEEEEE
	.addrsig_sym _ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_2EEEEEE
	.addrsig_sym _ZZNSt8__detail18__waiter_pool_base6_S_forEPKvE3__w
	.addrsig_sym _ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_4EEEEEE
	.addrsig_sym _ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_4EEEEEE
	.addrsig_sym _ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE
	.addrsig_sym _ZTSSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE
	.addrsig_sym _ZTVN10__cxxabiv117__class_type_infoE
	.addrsig_sym _ZTSSt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE
	.addrsig_sym _ZTISt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE
	.addrsig_sym _ZTISt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE
	.addrsig_sym _ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE
	.addrsig_sym _ZTSNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEE
	.addrsig_sym _ZTSNSt13__future_base21_Async_state_commonV2E
	.addrsig_sym _ZTSNSt13__future_base13_State_baseV2E
	.addrsig_sym _ZTINSt13__future_base13_State_baseV2E
	.addrsig_sym _ZTINSt13__future_base21_Async_state_commonV2E
	.addrsig_sym _ZTINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEE
	.addrsig_sym _ZTSNSt13__future_base7_ResultIiEE
	.addrsig_sym _ZTINSt13__future_base12_Result_baseE
	.addrsig_sym _ZTINSt13__future_base7_ResultIiEE
	.addrsig_sym _ZTIN10__cxxabiv115__forced_unwindE
	.addrsig_sym _ZTSNSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEE
	.addrsig_sym _ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEE
	.addrsig_sym _ZTISt12future_error
	.addrsig_sym _ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_5iEEEEiEEFvvEPS8_EEEEEE
	.addrsig_sym _ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_5iEEEEiEEFvvEPS8_EEEEEE
	.addrsig_sym _ZTSSt19_Sp_make_shared_tag
	.addrsig_sym _ZZNSt19_Sp_make_shared_tag5_S_tiEvE5__tag
	.addrsig_sym _ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE
	.addrsig_sym _ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE
	.addrsig_sym _ZTSNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEE
	.addrsig_sym _ZTINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEE
	.addrsig_sym _ZTISt13runtime_error
	.addrsig_sym _ZTSNSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEE
	.addrsig_sym _ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEE
	.addrsig_sym _ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_6EEEEiEEFvvEPS8_EEEEEE
	.addrsig_sym _ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_6EEEEiEEFvvEPS8_EEEEEE
	.addrsig_sym _ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE
	.addrsig_sym _ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE
	.addrsig_sym _ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_7EEEEEE
	.addrsig_sym _ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_7EEEEEE
	.addrsig_sym _ZTSNSt13__future_base13_State_baseV27_SetterIiOiEE
	.addrsig_sym _ZTINSt13__future_base13_State_baseV27_SetterIiOiEE
	.addrsig_sym _ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_9EEEEEE
	.addrsig_sym _ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_9EEEEEE
	.addrsig_sym _ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_10EEEEEE
	.addrsig_sym _ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_10EEEEEE
	.addrsig_sym _ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_11EEEEEE
	.addrsig_sym _ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_11EEEEEE
	.addrsig_sym _ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_12EEEEEE
	.addrsig_sym _ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_12EEEEEE
	.addrsig_sym _ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEEE
	.addrsig_sym _ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEEE
	.addrsig_sym _ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_13EEEEEE
	.addrsig_sym _ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_13EEEEEE
	.addrsig_sym _ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_14EEEEEE
	.addrsig_sym _ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_14EEEEEE
