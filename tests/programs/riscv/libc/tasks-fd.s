	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0"
	.file	"tasks.cpp"
	.section	.text._ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev,"axG",@progbits,_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev,comdat
	.weak	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev # -- Begin function _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev
	.p2align	1
	.type	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev,@function
_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev: # @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev
	.cfi_startproc
# %bb.0:
	mv	a1, a0
	lw	a0, 0(a0)
	addi	a1, a1, 8
	beq	a0, a1, .LBB0_2
# %bb.1:
	tail	_ZdlPv
.LBB0_2:
	ret
.Lfunc_end0:
	.size	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev, .Lfunc_end0-_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev
	.cfi_endproc
                                        # -- End function
	.section	.text._ZN4LoudD2Ev,"axG",@progbits,_ZN4LoudD2Ev,comdat
	.weak	_ZN4LoudD2Ev                    # -- Begin function _ZN4LoudD2Ev
	.p2align	1
	.type	_ZN4LoudD2Ev,@function
_ZN4LoudD2Ev:                           # @_ZN4LoudD2Ev
	.cfi_startproc
# %bb.0:
	lw	a1, 0(a0)
	beqz	a1, .LBB1_2
# %bb.1:
	lui	a0, %hi(.L.str.9)
	addi	a0, a0, %lo(.L.str.9)
	tail	printf
.LBB1_2:
	ret
.Lfunc_end1:
	.size	_ZN4LoudD2Ev, .Lfunc_end1-_ZN4LoudD2Ev
	.cfi_endproc
                                        # -- End function
	.text
	.globl	main                            # -- Begin function main
	.p2align	1
	.type	main,@function
main:                                   # @main
.Lfunc_begin0:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception0
# %bb.0:
	addi	sp, sp, -480
	.cfi_def_cfa_offset 480
	sw	ra, 476(sp)                     # 4-byte Folded Spill
	sw	s0, 472(sp)                     # 4-byte Folded Spill
	sw	s1, 468(sp)                     # 4-byte Folded Spill
	sw	s2, 464(sp)                     # 4-byte Folded Spill
	sw	s3, 460(sp)                     # 4-byte Folded Spill
	sw	s4, 456(sp)                     # 4-byte Folded Spill
	sw	s5, 452(sp)                     # 4-byte Folded Spill
	sw	s6, 448(sp)                     # 4-byte Folded Spill
	sw	s7, 444(sp)                     # 4-byte Folded Spill
	sw	s8, 440(sp)                     # 4-byte Folded Spill
	sw	s9, 436(sp)                     # 4-byte Folded Spill
	sw	s10, 432(sp)                    # 4-byte Folded Spill
	sw	s11, 428(sp)                    # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	.cfi_offset s4, -24
	.cfi_offset s5, -28
	.cfi_offset s6, -32
	.cfi_offset s7, -36
	.cfi_offset s8, -40
	.cfi_offset s9, -44
	.cfi_offset s10, -48
	.cfi_offset s11, -52
	lui	a0, %hi(stdout)
	lw	a0, %lo(stdout)(a0)
	li	a2, 2
	li	a1, 0
	li	a3, 0
	call	setvbuf
	li	s0, 0
	li	s6, 0
	sw	zero, 404(sp)
	sw	zero, 400(sp)
	sw	zero, 396(sp)
	sw	zero, 392(sp)
	sw	zero, 388(sp)
	sw	zero, 384(sp)
	sw	zero, 380(sp)
	sw	zero, 376(sp)
	sw	zero, 208(sp)
	sw	zero, 212(sp)
	sw	zero, 216(sp)
	lui	a0, 524288
	addi	a0, a0, -4
	sw	a0, 8(sp)                       # 4-byte Folded Spill
	lui	s8, 131072
	addi	s8, s8, -1
	lui	a0, %hi(_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEEE+8)
	addi	s9, a0, %lo(_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEEE+8)
	addi	s11, sp, 376
	addi	s7, sp, 400
	lui	a0, %hi(_ZNSt6thread24_M_thread_deps_never_runEv)
	addi	s2, a0, %lo(_ZNSt6thread24_M_thread_deps_never_runEv)
	li	s10, 4
	j	.LBB2_2
.LBB2_1:                                #   in Loop: Header=BB2_2 Depth=1
	lw	s0, 212(sp)
	addi	s0, s0, 4
	sw	s0, 212(sp)
	addi	s6, s6, 1
	beq	s6, s10, .LBB2_26
.LBB2_2:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB2_22 Depth 2
	lw	a0, 216(sp)
	beq	s0, a0, .LBB2_7
# %bb.3:                                #   in Loop: Header=BB2_2 Depth=1
	sw	zero, 0(s0)
.Ltmp0:
	li	a0, 20
	call	_Znwj
.Ltmp1:
# %bb.4:                                #   in Loop: Header=BB2_2 Depth=1
	sw	s9, 0(a0)
	sw	s6, 4(a0)
	addi	a1, sp, 404
	sw	a1, 8(a0)
	sw	s11, 12(a0)
	sw	s7, 16(a0)
	sw	a0, 40(sp)
.Ltmp2:
	addi	a1, sp, 40
	mv	a0, s0
	mv	a2, s2
	call	_ZNSt6thread15_M_start_threadESt10unique_ptrINS_6_StateESt14default_deleteIS1_EEPFvvE
.Ltmp3:
# %bb.5:                                #   in Loop: Header=BB2_2 Depth=1
	lw	a0, 40(sp)
	beqz	a0, .LBB2_1
# %bb.6:                                #   in Loop: Header=BB2_2 Depth=1
	lw	a1, 0(a0)
	lw	a1, 4(a1)
	jalr	a1
	j	.LBB2_1
.LBB2_7:                                #   in Loop: Header=BB2_2 Depth=1
	lw	s5, 208(sp)
	sub	s1, s0, s5
	lw	a0, 8(sp)                       # 4-byte Folded Reload
	bne	s1, a0, .LBB2_8
	j	.LBB2_267
.LBB2_8:                                #   in Loop: Header=BB2_2 Depth=1
	srai	s1, s1, 2
	seqz	a0, s1
	add	a0, a0, s1
	add	a1, a0, s1
	mv	a2, a1
	bltu	a1, s8, .LBB2_13
# %bb.9:                                #   in Loop: Header=BB2_2 Depth=1
	mv	a2, s8
	mv	a3, s8
	bgeu	a1, a0, .LBB2_14
.LBB2_10:                               #   in Loop: Header=BB2_2 Depth=1
	slli	s4, a3, 2
	beqz	a3, .LBB2_15
.LBB2_11:                               #   in Loop: Header=BB2_2 Depth=1
.Ltmp5:
	mv	a0, s4
	call	_Znwj
.Ltmp6:
# %bb.12:                               #   in Loop: Header=BB2_2 Depth=1
	mv	s3, a0
	j	.LBB2_16
.LBB2_13:                               #   in Loop: Header=BB2_2 Depth=1
	mv	a3, s8
	bltu	a1, a0, .LBB2_10
.LBB2_14:                               #   in Loop: Header=BB2_2 Depth=1
	mv	a3, a2
	slli	s4, a2, 2
	bnez	a2, .LBB2_11
.LBB2_15:                               #   in Loop: Header=BB2_2 Depth=1
	li	s3, 0
.LBB2_16:                               #   in Loop: Header=BB2_2 Depth=1
	slli	s1, s1, 2
	add	s1, s1, s3
	sw	zero, 0(s1)
.Ltmp8:
	li	a0, 20
	call	_Znwj
.Ltmp9:
# %bb.17:                               #   in Loop: Header=BB2_2 Depth=1
	sw	s9, 0(a0)
	sw	s6, 4(a0)
	addi	a1, sp, 404
	sw	a1, 8(a0)
	sw	s11, 12(a0)
	sw	s7, 16(a0)
	sw	a0, 40(sp)
.Ltmp11:
	addi	a1, sp, 40
	mv	a0, s1
	mv	a2, s2
	call	_ZNSt6thread15_M_start_threadESt10unique_ptrINS_6_StateESt14default_deleteIS1_EEPFvvE
.Ltmp12:
# %bb.18:                               #   in Loop: Header=BB2_2 Depth=1
	lw	a0, 40(sp)
	beqz	a0, .LBB2_20
# %bb.19:                               #   in Loop: Header=BB2_2 Depth=1
	lw	a1, 0(a0)
	lw	a1, 4(a1)
	jalr	a1
.LBB2_20:                               #   in Loop: Header=BB2_2 Depth=1
	mv	s1, s3
	beq	s5, s0, .LBB2_23
# %bb.21:                               #   in Loop: Header=BB2_2 Depth=1
	mv	s1, s3
	mv	a0, s5
.LBB2_22:                               #   Parent Loop BB2_2 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	lw	a1, 0(a0)
	sw	a1, 0(s1)
	sw	zero, 0(a0)
	addi	a0, a0, 4
	addi	s1, s1, 4
	bne	a0, s0, .LBB2_22
.LBB2_23:                               #   in Loop: Header=BB2_2 Depth=1
	beqz	s5, .LBB2_25
# %bb.24:                               #   in Loop: Header=BB2_2 Depth=1
	mv	a0, s5
	call	_ZdlPv
.LBB2_25:                               #   in Loop: Header=BB2_2 Depth=1
	addi	s0, s1, 4
	sw	s3, 208(sp)
	sw	s0, 212(sp)
	add	s3, s3, s4
	sw	s3, 216(sp)
	addi	s6, s6, 1
	bne	s6, s10, .LBB2_2
.LBB2_26:
	lw	s2, 208(sp)
	beq	s2, s0, .LBB2_34
# %bb.27:
	mv	s1, s2
.LBB2_28:                               # =>This Inner Loop Header: Depth=1
.Ltmp20:
	mv	a0, s1
	call	_ZNSt6thread4joinEv
.Ltmp21:
# %bb.29:                               #   in Loop: Header=BB2_28 Depth=1
	addi	s1, s1, 4
	bne	s1, s0, .LBB2_28
# %bb.30:
	beq	s2, s0, .LBB2_34
# %bb.31:
	mv	a0, s2
.LBB2_32:                               # =>This Inner Loop Header: Depth=1
	lw	a1, 0(a0)
	beqz	a1, .LBB2_33
	j	.LBB2_417
.LBB2_33:                               #   in Loop: Header=BB2_32 Depth=1
	addi	a0, a0, 4
	bne	a0, s0, .LBB2_32
.LBB2_34:
	beqz	s2, .LBB2_36
# %bb.35:
	mv	a0, s2
	call	_ZdlPv
.LBB2_36:
	fence	rw, rw
	lw	a1, 404(sp)
	fence	r, rw
	lw	a2, 400(sp)
	lui	a0, %tprel_hi(own)
	add	a3, a0, tp, %tprel_add(own)
	lui	a0, %tprel_hi(__tls_guard)
	add	a0, a0, tp, %tprel_add(__tls_guard)
	lbu	a4, %tprel_lo(__tls_guard)(a0)
	lw	a3, %tprel_lo(own)(a3)
	beqz	a4, .LBB2_264
.LBB2_37:
	lui	a0, %tprel_hi(_Z4textB5cxx11)
	add	a0, a0, tp, %tprel_add(_Z4textB5cxx11)
	lw	a4, %tprel_lo(_Z4textB5cxx11)(a0)
	lui	a0, %hi(.L.str.2)
	addi	a0, a0, %lo(.L.str.2)
	call	printf
	sw	zero, 228(sp)
	sw	zero, 224(sp)
	sw	zero, 220(sp)
	sw	zero, 216(sp)
	sw	zero, 212(sp)
	sw	zero, 208(sp)
	addi	s7, sp, 232
	mv	a0, s7
	call	_ZNSt18condition_variableC1Ev
	addi	s0, sp, 280
	mv	a0, s0
	call	_ZNSt18condition_variableC1Ev
	addi	s1, sp, 328
	li	a2, 40
	mv	a0, s1
	li	a1, 0
	call	memset
.Ltmp23:
	mv	a0, s1
	li	a1, 0
	call	_ZNSt11_Deque_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_initialize_mapEj
.Ltmp24:
# %bb.38:
	sb	zero, 368(sp)
	sw	zero, 204(sp)
	sw	zero, 200(sp)
.Ltmp26:
	li	a0, 12
	call	_Znwj
.Ltmp27:
# %bb.39:
	lui	a1, %hi(_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_4EEEEEE+8)
	addi	a1, a1, %lo(_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_4EEEEEE+8)
	sw	a1, 0(a0)
	addi	a1, sp, 208
	sw	a1, 4(a0)
	addi	a1, sp, 204
	sw	a1, 8(a0)
	sw	a0, 40(sp)
.Ltmp29:
	lui	a0, %hi(_ZNSt6thread24_M_thread_deps_never_runEv)
	addi	a2, a0, %lo(_ZNSt6thread24_M_thread_deps_never_runEv)
	addi	a0, sp, 200
	addi	a1, sp, 40
	call	_ZNSt6thread15_M_start_threadESt10unique_ptrINS_6_StateESt14default_deleteIS1_EEPFvvE
.Ltmp30:
# %bb.40:
	lw	a0, 40(sp)
	beqz	a0, .LBB2_42
# %bb.41:
	lw	a1, 0(a0)
	lw	a1, 4(a1)
	jalr	a1
.LBB2_42:
	li	s0, 0
	addi	s2, sp, 184
	li	s3, 16
	li	s4, 120
	li	s5, 100
	li	s6, 1
	j	.LBB2_44
.LBB2_43:                               #   in Loop: Header=BB2_44 Depth=1
	addi	s0, s0, 1
	beq	s0, s5, .LBB2_54
.LBB2_44:                               # =>This Inner Loop Header: Depth=1
	sw	s2, 176(sp)
	bltu	s0, s3, .LBB2_47
# %bb.45:                               #   in Loop: Header=BB2_44 Depth=1
	addi	a0, s0, 1
.Ltmp32:
	call	_Znwj
.Ltmp33:
# %bb.46:                               #   in Loop: Header=BB2_44 Depth=1
	mv	s1, a0
	sw	a0, 176(sp)
	sw	s0, 184(sp)
	j	.LBB2_50
.LBB2_47:                               #   in Loop: Header=BB2_44 Depth=1
	mv	s1, s2
	beqz	s0, .LBB2_51
# %bb.48:                               #   in Loop: Header=BB2_44 Depth=1
	mv	s1, s2
	bne	s0, s6, .LBB2_50
# %bb.49:                               #   in Loop: Header=BB2_44 Depth=1
	sb	s4, 184(sp)
	mv	s1, s2
	j	.LBB2_51
.LBB2_50:                               #   in Loop: Header=BB2_44 Depth=1
	li	a1, 120
	mv	a0, s1
	mv	a2, s0
	call	memset
.LBB2_51:                               #   in Loop: Header=BB2_44 Depth=1
	sw	s0, 180(sp)
	add	s1, s1, s0
	sb	zero, 0(s1)
.Ltmp35:
	addi	a0, sp, 208
	addi	a1, sp, 176
	call	_ZN7ChannelINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE3putES5_
.Ltmp36:
# %bb.52:                               #   in Loop: Header=BB2_44 Depth=1
	lw	a0, 176(sp)
	beq	a0, s2, .LBB2_43
# %bb.53:                               #   in Loop: Header=BB2_44 Depth=1
	call	_ZdlPv
	j	.LBB2_43
.LBB2_54:
	addi	a0, sp, 208
	call	pthread_mutex_lock
	bnez	a0, .LBB2_271
# %bb.55:
	li	a0, 1
	sb	a0, 368(sp)
	mv	a0, s7
	call	_ZNSt18condition_variable10notify_allEv
	addi	a0, sp, 208
	call	pthread_mutex_unlock
.Ltmp40:
	addi	a0, sp, 200
	call	_ZNSt6thread4joinEv
.Ltmp41:
# %bb.56:
	lw	a1, 204(sp)
	lui	a0, %hi(.L.str.3)
	addi	a0, a0, %lo(.L.str.3)
	call	printf
	sw	zero, 40(sp)
	sw	zero, 44(sp)
.Ltmp43:
	li	a0, 48
	call	_Znwj
.Ltmp44:
# %bb.57:
	mv	s0, a0
	li	a0, 1
	sw	a0, 4(s0)
	sw	a0, 8(s0)
	lui	a0, %hi(_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE+8)
	addi	a0, a0, %lo(_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE+8)
	sw	a0, 0(s0)
	addi	s6, s0, 12
	sw	zero, 16(s0)
	sw	zero, 20(s0)
	sb	zero, 24(s0)
	sw	zero, 28(s0)
	sw	zero, 32(s0)
	sw	zero, 36(s0)
	lui	a0, %hi(_ZTVNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEE+8)
	addi	a0, a0, %lo(_ZTVNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEE+8)
	sw	a0, 12(s0)
.Ltmp46:
	li	a0, 16
	call	_Znwj
.Ltmp47:
# %bb.58:
.Ltmp49:
	mv	s1, a0
	call	_ZNSt13__future_base12_Result_baseC2Ev
.Ltmp50:
# %bb.59:
	lui	a0, %hi(_ZTVNSt13__future_base7_ResultIiEE+8)
	addi	a0, a0, %lo(_ZTVNSt13__future_base7_ResultIiEE+8)
	sw	a0, 0(s1)
	sb	zero, 12(s1)
	sw	s1, 40(s0)
	li	a0, 21
	sw	a0, 44(s0)
	sw	zero, 88(sp)
.Ltmp52:
	li	a0, 16
	call	_Znwj
.Ltmp53:
# %bb.60:
	lui	a1, %hi(_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_5iEEEEiEEFvvEPS8_EEEEEE+8)
	addi	a1, a1, %lo(_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_5iEEEEiEEFvvEPS8_EEEEEE+8)
	sw	a1, 0(a0)
	sw	s6, 4(a0)
	lui	a1, %hi(_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiE6_M_runEv)
	addi	a1, a1, %lo(_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiE6_M_runEv)
	sw	a1, 8(a0)
	sw	zero, 12(a0)
	sw	a0, 408(sp)
.Ltmp55:
	lui	a0, %hi(_ZNSt6thread24_M_thread_deps_never_runEv)
	addi	a2, a0, %lo(_ZNSt6thread24_M_thread_deps_never_runEv)
	addi	a0, sp, 88
	addi	a1, sp, 408
	call	_ZNSt6thread15_M_start_threadESt10unique_ptrINS_6_StateESt14default_deleteIS1_EEPFvvE
.Ltmp56:
# %bb.61:
	lw	a0, 408(sp)
	beqz	a0, .LBB2_63
# %bb.62:
	lw	a1, 0(a0)
	lw	a1, 4(a1)
	jalr	a1
.LBB2_63:
	lw	a0, 32(s0)
	beqz	a0, .LBB2_64
	j	.LBB2_417
.LBB2_64:
	lw	a0, 88(sp)
	sw	a0, 32(s0)
	lui	a0, %hi(__libc_single_threaded)
	lbu	a0, %lo(__libc_single_threaded)(a0)
	sw	s6, 40(sp)
	sw	s0, 44(sp)
	sw	s6, 168(sp)
	sw	s0, 172(sp)
	beqz	a0, .LBB2_66
# %bb.65:
	lw	a0, 4(s0)
	addi	a0, a0, 1
	sw	a0, 4(s0)
	j	.LBB2_67
.LBB2_66:
	addi	s0, s0, 4
	li	a0, 1
	amoadd.w.aqrl	zero, a0, (s0)
	lw	s6, 168(sp)
	beqz	s6, .LBB2_273
.LBB2_67:
	addi	s6, s6, 12
	andi	a1, s6, -4
	andi	a0, s6, 3
	slli	a2, a0, 3
	li	a0, 255
	sll	a3, a0, a2
	li	a0, 1
	sll	a4, a0, a2
.LBB2_418:                              # =>This Inner Loop Header: Depth=1
	lr.w.aqrl	a5, (a1)
	mv	s1, a4
	xor	s1, s1, a5
	and	s1, s1, a3
	xor	s1, s1, a5
	sc.w.rl	s1, s1, (a1)
	bnez	s1, .LBB2_418
# %bb.419:
	srl	a1, a5, a2
	andi	a1, a1, 255
	bnez	a1, .LBB2_274
# %bb.68:
	lw	s0, 44(sp)
	beqz	s0, .LBB2_75
# %bb.69:
	lui	a0, %hi(__libc_single_threaded)
	lbu	a0, %lo(__libc_single_threaded)(a0)
	beqz	a0, .LBB2_71
# %bb.70:
	lw	a0, 4(s0)
	addi	a1, a0, -1
	sw	a1, 4(s0)
	li	a1, 1
	beq	a0, a1, .LBB2_72
	j	.LBB2_75
.LBB2_71:
	addi	a0, s0, 4
	li	a1, -1
	amoadd.w.aqrl	a0, a1, (a0)
	li	a1, 1
	bne	a0, a1, .LBB2_75
.LBB2_72:
	lw	a0, 0(s0)
	lw	a1, 8(a0)
	mv	a0, s0
	jalr	a1
	lui	a0, %hi(__libc_single_threaded)
	lbu	a0, %lo(__libc_single_threaded)(a0)
	beqz	a0, .LBB2_109
# %bb.73:
	lw	a0, 8(s0)
	addi	a1, a0, -1
	sw	a1, 8(s0)
	li	a1, 1
	bne	a0, a1, .LBB2_75
.LBB2_74:
	lw	a0, 0(s0)
	lw	a1, 12(a0)
	mv	a0, s0
	jalr	a1
.LBB2_75:
	sw	zero, 40(sp)
	sw	zero, 44(sp)
.Ltmp64:
	li	a0, 48
	call	_Znwj
.Ltmp65:
# %bb.76:
	mv	s0, a0
	li	a0, 1
	sw	a0, 4(s0)
	sw	a0, 8(s0)
	lui	a0, %hi(_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE+8)
	addi	a0, a0, %lo(_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE+8)
	sw	a0, 0(s0)
	addi	s7, s0, 12
	sw	zero, 16(s0)
	sw	zero, 20(s0)
	sb	zero, 24(s0)
	sw	zero, 28(s0)
	sw	zero, 32(s0)
	sw	zero, 36(s0)
	lui	a0, %hi(_ZTVNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEE+8)
	addi	a0, a0, %lo(_ZTVNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEE+8)
	sw	a0, 12(s0)
.Ltmp67:
	li	a0, 16
	call	_Znwj
.Ltmp68:
# %bb.77:
.Ltmp70:
	mv	s1, a0
	call	_ZNSt13__future_base12_Result_baseC2Ev
.Ltmp71:
# %bb.78:
	addi	s6, s0, 40
	lui	a0, %hi(_ZTVNSt13__future_base7_ResultIiEE+8)
	addi	a0, a0, %lo(_ZTVNSt13__future_base7_ResultIiEE+8)
	sw	a0, 0(s1)
	sb	zero, 12(s1)
	sw	s1, 0(s6)
	sw	zero, 88(sp)
.Ltmp73:
	li	a0, 16
	call	_Znwj
.Ltmp74:
# %bb.79:
	lui	a1, %hi(_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_6EEEEiEEFvvEPS8_EEEEEE+8)
	addi	a1, a1, %lo(_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_6EEEEiEEFvvEPS8_EEEEEE+8)
	sw	a1, 0(a0)
	sw	s7, 4(a0)
	lui	a1, %hi(_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiE6_M_runEv)
	addi	a1, a1, %lo(_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiE6_M_runEv)
	sw	a1, 8(a0)
	sw	zero, 12(a0)
	sw	a0, 408(sp)
.Ltmp76:
	lui	a0, %hi(_ZNSt6thread24_M_thread_deps_never_runEv)
	addi	a2, a0, %lo(_ZNSt6thread24_M_thread_deps_never_runEv)
	addi	a0, sp, 88
	addi	a1, sp, 408
	call	_ZNSt6thread15_M_start_threadESt10unique_ptrINS_6_StateESt14default_deleteIS1_EEPFvvE
.Ltmp77:
# %bb.80:
	lw	a0, 408(sp)
	beqz	a0, .LBB2_82
# %bb.81:
	lw	a1, 0(a0)
	lw	a1, 4(a1)
	jalr	a1
.LBB2_82:
	lw	a0, 32(s0)
	beqz	a0, .LBB2_83
	j	.LBB2_417
.LBB2_83:
	lw	a0, 88(sp)
	sw	a0, 32(s0)
	lui	a0, %hi(__libc_single_threaded)
	lbu	a0, %lo(__libc_single_threaded)(a0)
	sw	s7, 40(sp)
	sw	s0, 44(sp)
	sw	s7, 160(sp)
	sw	s0, 164(sp)
	beqz	a0, .LBB2_85
# %bb.84:
	lw	a0, 4(s0)
	addi	a0, a0, 1
	sw	a0, 4(s0)
	j	.LBB2_86
.LBB2_85:
	addi	s0, s0, 4
	li	a0, 1
	amoadd.w.aqrl	zero, a0, (s0)
	lw	s7, 160(sp)
	beqz	s7, .LBB2_276
.LBB2_86:
	addi	s7, s7, 12
	andi	a1, s7, -4
	andi	a0, s7, 3
	slli	a2, a0, 3
	li	a0, 255
	sll	a3, a0, a2
	li	a0, 1
	sll	a4, a0, a2
.LBB2_420:                              # =>This Inner Loop Header: Depth=1
	lr.w.aqrl	a5, (a1)
	mv	s1, a4
	xor	s1, s1, a5
	and	s1, s1, a3
	xor	s1, s1, a5
	sc.w.rl	s1, s1, (a1)
	bnez	s1, .LBB2_420
# %bb.421:
	srl	a1, a5, a2
	andi	a1, a1, 255
	bnez	a1, .LBB2_277
# %bb.87:
	lw	s0, 44(sp)
	beqz	s0, .LBB2_94
# %bb.88:
	lui	a0, %hi(__libc_single_threaded)
	lbu	a0, %lo(__libc_single_threaded)(a0)
	beqz	a0, .LBB2_90
# %bb.89:
	lw	a0, 4(s0)
	addi	a1, a0, -1
	sw	a1, 4(s0)
	li	a1, 1
	beq	a0, a1, .LBB2_91
	j	.LBB2_94
.LBB2_90:
	addi	a0, s0, 4
	li	a1, -1
	amoadd.w.aqrl	a0, a1, (a0)
	li	a1, 1
	bne	a0, a1, .LBB2_94
.LBB2_91:
	lw	a0, 0(s0)
	lw	a1, 8(a0)
	mv	a0, s0
	jalr	a1
	lui	a0, %hi(__libc_single_threaded)
	lbu	a0, %lo(__libc_single_threaded)(a0)
	beqz	a0, .LBB2_110
# %bb.92:
	lw	a0, 8(s0)
	addi	a1, a0, -1
	sw	a1, 8(s0)
	li	a1, 1
	bne	a0, a1, .LBB2_94
.LBB2_93:
	lw	a0, 0(s0)
	lw	a1, 12(a0)
	mv	a0, s0
	jalr	a1
.LBB2_94:
	addi	a0, sp, 168
	sw	a0, 40(sp)
.Ltmp85:
	call	_ZNKSt14__basic_futureIiE13_M_get_resultEv
.Ltmp86:
# %bb.95:
	lw	s1, 172(sp)
	lw	s0, 8(a0)
	sw	zero, 168(sp)
	sw	zero, 172(sp)
	beqz	s1, .LBB2_102
# %bb.96:
	lui	a0, %hi(__libc_single_threaded)
	lbu	a0, %lo(__libc_single_threaded)(a0)
	beqz	a0, .LBB2_98
# %bb.97:
	lw	a0, 4(s1)
	addi	a1, a0, -1
	sw	a1, 4(s1)
	li	a1, 1
	beq	a0, a1, .LBB2_99
	j	.LBB2_102
.LBB2_98:
	addi	a0, s1, 4
	li	a1, -1
	amoadd.w.aqrl	a0, a1, (a0)
	li	a1, 1
	bne	a0, a1, .LBB2_102
.LBB2_99:
	lw	a0, 0(s1)
	lw	a1, 8(a0)
	mv	a0, s1
	jalr	a1
	lui	a0, %hi(__libc_single_threaded)
	lbu	a0, %lo(__libc_single_threaded)(a0)
	beqz	a0, .LBB2_111
# %bb.100:
	lw	a0, 8(s1)
	addi	a1, a0, -1
	sw	a1, 8(s1)
	li	a1, 1
	bne	a0, a1, .LBB2_102
.LBB2_101:
	lw	a0, 0(s1)
	lw	a1, 12(a0)
	mv	a0, s1
	jalr	a1
.LBB2_102:
	lui	a0, %hi(.L.str.4)
	addi	a0, a0, %lo(.L.str.4)
	mv	a1, s0
	call	printf
	addi	a0, sp, 160
	sw	a0, 40(sp)
.Ltmp88:
	call	_ZNKSt14__basic_futureIiE13_M_get_resultEv
.Ltmp89:
# %bb.103:
	lw	s0, 164(sp)
	sw	zero, 160(sp)
	sw	zero, 164(sp)
	beqz	s0, .LBB2_114
# %bb.104:
	lui	a0, %hi(__libc_single_threaded)
	lbu	a0, %lo(__libc_single_threaded)(a0)
	beqz	a0, .LBB2_106
# %bb.105:
	lw	a0, 4(s0)
	addi	a1, a0, -1
	sw	a1, 4(s0)
	li	a1, 1
	beq	a0, a1, .LBB2_107
	j	.LBB2_114
.LBB2_106:
	addi	a0, s0, 4
	li	a1, -1
	amoadd.w.aqrl	a0, a1, (a0)
	li	a1, 1
	bne	a0, a1, .LBB2_114
.LBB2_107:
	lw	a0, 0(s0)
	lw	a1, 8(a0)
	mv	a0, s0
	jalr	a1
	lui	a0, %hi(__libc_single_threaded)
	lbu	a0, %lo(__libc_single_threaded)(a0)
	beqz	a0, .LBB2_112
# %bb.108:
	lw	a0, 8(s0)
	addi	a1, a0, -1
	sw	a1, 8(s0)
	li	a1, 1
	beq	a0, a1, .LBB2_113
	j	.LBB2_114
.LBB2_109:
	addi	a0, s0, 8
	li	a1, -1
	amoadd.w.aqrl	a0, a1, (a0)
	li	a1, 1
	beq	a0, a1, .LBB2_74
	j	.LBB2_75
.LBB2_110:
	addi	a0, s0, 8
	li	a1, -1
	amoadd.w.aqrl	a0, a1, (a0)
	li	a1, 1
	beq	a0, a1, .LBB2_93
	j	.LBB2_94
.LBB2_111:
	addi	a0, s1, 8
	li	a1, -1
	amoadd.w.aqrl	a0, a1, (a0)
	li	a1, 1
	beq	a0, a1, .LBB2_101
	j	.LBB2_102
.LBB2_112:
	addi	a0, s0, 8
	li	a1, -1
	amoadd.w.aqrl	a0, a1, (a0)
	li	a1, 1
	bne	a0, a1, .LBB2_114
.LBB2_113:
	lw	a0, 0(s0)
	lw	a1, 12(a0)
	mv	a0, s0
	jalr	a1
.LBB2_114:
.Ltmp94:
	li	a0, 32
	call	_Znwj
.Ltmp95:
# %bb.115:
	li	a1, 1
	sw	a1, 4(a0)
	sw	a1, 8(a0)
	lui	a1, %hi(_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE+8)
	addi	a1, a1, %lo(_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE+8)
	sw	a1, 0(a0)
	addi	a1, a0, 12
	lui	a2, %hi(_ZTVNSt13__future_base13_State_baseV2E+8)
	addi	a2, a2, %lo(_ZTVNSt13__future_base13_State_baseV2E+8)
	sw	a2, 12(a0)
	sw	zero, 16(a0)
	sw	zero, 20(a0)
	sb	zero, 24(a0)
	sw	zero, 28(a0)
	sw	a0, 152(sp)
	sw	a1, 148(sp)
.Ltmp97:
	li	a0, 16
	call	_Znwj
.Ltmp98:
# %bb.116:
.Ltmp100:
	mv	s0, a0
	call	_ZNSt13__future_base12_Result_baseC2Ev
.Ltmp101:
# %bb.117:
	lui	a0, %hi(_ZTVNSt13__future_base7_ResultIiEE+8)
	addi	a0, a0, %lo(_ZTVNSt13__future_base7_ResultIiEE+8)
	sw	a0, 0(s0)
	lw	a0, 148(sp)
	lw	a1, 152(sp)
	sb	zero, 12(s0)
	sw	s0, 156(sp)
	sw	a0, 140(sp)
	sw	a1, 144(sp)
	beqz	a1, .LBB2_120
# %bb.118:
	lui	a2, %hi(__libc_single_threaded)
	lbu	a2, %lo(__libc_single_threaded)(a2)
	beqz	a2, .LBB2_133
# %bb.119:
	lw	a2, 4(a1)
	addi	a2, a2, 1
	sw	a2, 4(a1)
.LBB2_120:
	beqz	a0, .LBB2_134
.LBB2_121:
	addi	a0, a0, 12
	andi	a1, a0, -4
	andi	a0, a0, 3
	slli	a2, a0, 3
	li	a0, 255
	sll	a3, a0, a2
	li	a0, 1
	sll	a4, a0, a2
.LBB2_422:                              # =>This Inner Loop Header: Depth=1
	lr.w.aqrl	a5, (a1)
	mv	s1, a4
	xor	s1, s1, a5
	and	s1, s1, a3
	xor	s1, s1, a5
	sc.w.rl	s1, s1, (a1)
	bnez	s1, .LBB2_422
# %bb.423:
	srl	a1, a5, a2
	andi	a1, a1, 255
	bnez	a1, .LBB2_135
# %bb.122:
	sw	zero, 44(sp)
	li	a0, 5
	sw	a0, 40(sp)
.Ltmp103:
	addi	a0, sp, 140
	addi	a1, sp, 40
	call	_ZNKSt14__basic_futureIiE8wait_forIxSt5ratioILx1ELx1000EEEESt13future_statusRKNSt6chrono8durationIT_T0_EE
.Ltmp104:
# %bb.123:
	addi	a0, a0, -1
	seqz	a1, a0
	lui	a0, %hi(.L.str.4)
	addi	a0, a0, %lo(.L.str.4)
	call	printf
	sw	zero, 88(sp)
.Ltmp106:
	li	a0, 8
	call	_Znwj
.Ltmp107:
# %bb.124:
	lui	a1, %hi(_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_7EEEEEE+8)
	addi	a1, a1, %lo(_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_7EEEEEE+8)
	sw	a1, 0(a0)
	addi	a1, sp, 148
	sw	a1, 4(a0)
	sw	a0, 40(sp)
.Ltmp109:
	lui	a0, %hi(_ZNSt6thread24_M_thread_deps_never_runEv)
	addi	a2, a0, %lo(_ZNSt6thread24_M_thread_deps_never_runEv)
	addi	a0, sp, 88
	addi	a1, sp, 40
	call	_ZNSt6thread15_M_start_threadESt10unique_ptrINS_6_StateESt14default_deleteIS1_EEPFvvE
.Ltmp110:
# %bb.125:
	lw	a0, 40(sp)
	beqz	a0, .LBB2_127
# %bb.126:
	lw	a1, 0(a0)
	lw	a1, 4(a1)
	jalr	a1
.LBB2_127:
.Ltmp112:
	addi	a0, sp, 88
	call	_ZNSt6thread4joinEv
.Ltmp113:
# %bb.128:
	lw	a0, 88(sp)
	bnez	a0, .LBB2_417
# %bb.129:
	addi	a0, sp, 140
	sw	a0, 40(sp)
.Ltmp115:
	call	_ZNKSt14__basic_futureIiE13_M_get_resultEv
.Ltmp116:
# %bb.130:
	lw	s1, 144(sp)
	lw	s0, 8(a0)
	sw	zero, 140(sp)
	sw	zero, 144(sp)
	beqz	s1, .LBB2_141
# %bb.131:
	lui	a0, %hi(__libc_single_threaded)
	lbu	a0, %lo(__libc_single_threaded)(a0)
	beqz	a0, .LBB2_137
# %bb.132:
	lw	a0, 4(s1)
	addi	a1, a0, -1
	sw	a1, 4(s1)
	li	a1, 1
	beq	a0, a1, .LBB2_138
	j	.LBB2_141
.LBB2_133:
	addi	a1, a1, 4
	li	a0, 1
	amoadd.w.aqrl	zero, a0, (a1)
	lw	a0, 140(sp)
	bnez	a0, .LBB2_121
.LBB2_134:
	li	a0, 3
.LBB2_135:
.Ltmp221:
	call	_ZSt20__throw_future_errori
.Ltmp222:
# %bb.136:
.LBB2_137:
	addi	a0, s1, 4
	li	a1, -1
	amoadd.w.aqrl	a0, a1, (a0)
	li	a1, 1
	bne	a0, a1, .LBB2_141
.LBB2_138:
	lw	a0, 0(s1)
	lw	a1, 8(a0)
	mv	a0, s1
	jalr	a1
	lui	a0, %hi(__libc_single_threaded)
	lbu	a0, %lo(__libc_single_threaded)(a0)
	beqz	a0, .LBB2_260
# %bb.139:
	lw	a0, 8(s1)
	addi	a1, a0, -1
	sw	a1, 8(s1)
	li	a1, 1
	bne	a0, a1, .LBB2_141
.LBB2_140:
	lw	a0, 0(s1)
	lw	a1, 12(a0)
	mv	a0, s1
	jalr	a1
.LBB2_141:
	lui	a0, %hi(.L.str.4)
	addi	a0, a0, %lo(.L.str.4)
	mv	a1, s0
	call	printf
	sw	zero, 136(sp)
	sw	zero, 132(sp)
	addi	a0, sp, 132
	sw	a0, 128(sp)
	sw	zero, 124(sp)
.Ltmp118:
	li	a0, 12
	call	_Znwj
.Ltmp119:
# %bb.142:
	lui	a1, %hi(_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_9EEEEEE+8)
	addi	a1, a1, %lo(_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_9EEEEEE+8)
	sw	a1, 0(a0)
	addi	a1, sp, 136
	sw	a1, 4(a0)
	addi	a1, sp, 128
	sw	a1, 8(a0)
	sw	a0, 40(sp)
.Ltmp121:
	lui	a0, %hi(_ZNSt6thread24_M_thread_deps_never_runEv)
	addi	a2, a0, %lo(_ZNSt6thread24_M_thread_deps_never_runEv)
	addi	a0, sp, 124
	addi	a1, sp, 40
	call	_ZNSt6thread15_M_start_threadESt10unique_ptrINS_6_StateESt14default_deleteIS1_EEPFvvE
.Ltmp122:
# %bb.143:
	lw	a0, 40(sp)
	beqz	a0, .LBB2_145
# %bb.144:
	lw	a1, 0(a0)
	lw	a1, 4(a1)
	jalr	a1
.LBB2_145:
	sw	zero, 120(sp)
.Ltmp124:
	li	a0, 12
	call	_Znwj
.Ltmp125:
# %bb.146:
	lui	a1, %hi(_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_10EEEEEE+8)
	addi	a1, a1, %lo(_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_10EEEEEE+8)
	sw	a1, 0(a0)
	addi	a1, sp, 136
	sw	a1, 4(a0)
	addi	a1, sp, 128
	sw	a1, 8(a0)
	sw	a0, 40(sp)
.Ltmp127:
	lui	a0, %hi(_ZNSt6thread24_M_thread_deps_never_runEv)
	addi	a2, a0, %lo(_ZNSt6thread24_M_thread_deps_never_runEv)
	addi	a0, sp, 120
	addi	a1, sp, 40
	call	_ZNSt6thread15_M_start_threadESt10unique_ptrINS_6_StateESt14default_deleteIS1_EEPFvvE
.Ltmp128:
# %bb.147:
	lw	a0, 40(sp)
	beqz	a0, .LBB2_149
# %bb.148:
	lw	a1, 0(a0)
	lw	a1, 4(a1)
	jalr	a1
.LBB2_149:
.Ltmp130:
	addi	a0, sp, 124
	call	_ZNSt6thread4joinEv
.Ltmp131:
# %bb.150:
.Ltmp132:
	addi	a0, sp, 120
	call	_ZNSt6thread4joinEv
.Ltmp133:
# %bb.151:
	lw	a1, 132(sp)
	lui	a0, %hi(.L.str.4)
	addi	a0, a0, %lo(.L.str.4)
	call	printf
	li	a0, 3
	sw	a0, 116(sp)
	sw	zero, 112(sp)
	sw	zero, 108(sp)
	sw	a0, 88(sp)
	sw	zero, 96(sp)
	addi	s3, sp, 108
	sw	s3, 100(sp)
	sb	zero, 104(sp)
.Ltmp135:
	li	a0, 128
	li	a1, 64
	call	_ZnajSt11align_val_t
.Ltmp136:
# %bb.152:
	mv	s2, a0
	li	a2, 128
	li	a1, 0
	call	memset
	li	s0, 0
	sw	s2, 92(sp)
	sw	zero, 84(sp)
	sw	zero, 408(sp)
	sw	zero, 412(sp)
	sw	zero, 416(sp)
	li	s9, 1
	addi	s1, sp, 116
	addi	s11, sp, 112
	addi	s2, sp, 84
	addi	s4, sp, 88
	lui	a0, 524288
	addi	a0, a0, -8
	sw	a0, 8(sp)                       # 4-byte Folded Spill
	lui	s8, 65536
	addi	s8, s8, -1
	li	s5, 4
	j	.LBB2_154
.LBB2_153:                              #   in Loop: Header=BB2_154 Depth=1
	addi	s0, s7, 8
	sw	s10, 408(sp)
	sw	s0, 412(sp)
	add	s6, s6, s10
	sw	s6, 416(sp)
	addi	s3, sp, 108
	addi	s1, sp, 116
	addi	s9, s9, 1
	beq	s9, s5, .LBB2_172
.LBB2_154:                              # =>This Loop Header: Depth=1
                                        #     Child Loop BB2_169 Depth 2
	sw	s9, 40(sp)
	sw	s1, 44(sp)
	lw	a0, 416(sp)
	sw	s11, 48(sp)
	sw	s2, 52(sp)
	sw	s3, 56(sp)
	sw	s4, 60(sp)
	beq	s0, a0, .LBB2_157
# %bb.155:                              #   in Loop: Header=BB2_154 Depth=1
.Ltmp138:
	addi	a1, sp, 40
	mv	a0, s0
	call	_ZSt12construct_atISt7jthreadJZ4mainE3$_2EEDTgsnwcvPvLi0E_T_pispclsr3stdE7declvalIT0_EEEEPS3_DpOS4_
.Ltmp139:
# %bb.156:                              #   in Loop: Header=BB2_154 Depth=1
	lw	s0, 412(sp)
	addi	s0, s0, 8
	sw	s0, 412(sp)
	addi	s9, s9, 1
	bne	s9, s5, .LBB2_154
	j	.LBB2_172
.LBB2_157:                              #   in Loop: Header=BB2_154 Depth=1
	lw	s3, 408(sp)
	sub	s1, s0, s3
	lw	a0, 8(sp)                       # 4-byte Folded Reload
	beq	s1, a0, .LBB2_269
# %bb.158:                              #   in Loop: Header=BB2_154 Depth=1
	srai	s1, s1, 3
	seqz	a0, s1
	add	a0, a0, s1
	add	a1, a0, s1
	mv	a2, a1
	bltu	a1, s8, .LBB2_163
# %bb.159:                              #   in Loop: Header=BB2_154 Depth=1
	mv	a2, s8
	mv	a3, s8
	bgeu	a1, a0, .LBB2_164
.LBB2_160:                              #   in Loop: Header=BB2_154 Depth=1
	slli	s6, a3, 3
	beqz	a3, .LBB2_165
.LBB2_161:                              #   in Loop: Header=BB2_154 Depth=1
.Ltmp140:
	mv	a0, s6
	call	_Znwj
.Ltmp141:
# %bb.162:                              #   in Loop: Header=BB2_154 Depth=1
	mv	s10, a0
	j	.LBB2_166
.LBB2_163:                              #   in Loop: Header=BB2_154 Depth=1
	mv	a3, s8
	bltu	a1, a0, .LBB2_160
.LBB2_164:                              #   in Loop: Header=BB2_154 Depth=1
	mv	a3, a2
	slli	s6, a2, 3
	bnez	a2, .LBB2_161
.LBB2_165:                              #   in Loop: Header=BB2_154 Depth=1
	li	s10, 0
.LBB2_166:                              #   in Loop: Header=BB2_154 Depth=1
	slli	s1, s1, 3
	add	s1, s1, s10
.Ltmp143:
	addi	a1, sp, 40
	mv	a0, s1
	call	_ZSt12construct_atISt7jthreadJZ4mainE3$_2EEDTgsnwcvPvLi0E_T_pispclsr3stdE7declvalIT0_EEEEPS3_DpOS4_
.Ltmp144:
# %bb.167:                              #   in Loop: Header=BB2_154 Depth=1
	mv	s7, s10
	beq	s3, s0, .LBB2_170
# %bb.168:                              #   in Loop: Header=BB2_154 Depth=1
	mv	s7, s10
	mv	s1, s3
.LBB2_169:                              #   Parent Loop BB2_154 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	lw	a0, 0(s1)
	sw	a0, 0(s7)
	lw	a0, 4(s1)
	sw	zero, 0(s1)
	sw	a0, 4(s7)
	sw	zero, 4(s1)
	mv	a0, s1
	call	_ZNSt7jthreadD2Ev
	addi	s1, s1, 8
	addi	s7, s7, 8
	bne	s1, s0, .LBB2_169
.LBB2_170:                              #   in Loop: Header=BB2_154 Depth=1
	beqz	s3, .LBB2_153
# %bb.171:                              #   in Loop: Header=BB2_154 Depth=1
	mv	a0, s3
	call	_ZdlPv
	j	.LBB2_153
.LBB2_172:
	lui	a0, %hi(_ZZNSt8__detail18__waiter_pool_base6_S_forEPKvE3__w)
	addi	a0, a0, %lo(_ZZNSt8__detail18__waiter_pool_base6_S_forEPKvE3__w)
	addi	a1, sp, 116
	slli	a2, a1, 5
	andi	a2, a2, 1920
	add	a0, a0, a2
	sw	a0, 40(sp)
	sw	a1, 44(sp)
	li	a1, 1
	amoadd.w.aqrl	zero, a1, (a0)
	addi	a0, sp, 40
	addi	a1, sp, 116
	call	_ZNSt8__detail8__waiterISt17integral_constantIbLb1EEE10_M_do_waitIZNKSt5latch4waitEvEUlvE_EEvT_
	lw	a0, 40(sp)
	li	a1, -1
	amoadd.w.rl	zero, a1, (a0)
	li	a0, 3
	addi	a1, sp, 112
	amoadd.w.rl	a0, a0, (a1)
	bgtz	a0, .LBB2_174
# %bb.173:
	lui	a3, 524288
	addi	a3, a3, -1
	li	a0, 422
	li	a2, 1
	call	syscall
.LBB2_174:
	lw	s2, 408(sp)
	lw	s0, 412(sp)
	addi	s3, sp, 232
	beq	s2, s0, .LBB2_177
# %bb.175:
	mv	s1, s2
.LBB2_176:                              # =>This Inner Loop Header: Depth=1
	mv	a0, s1
	call	_ZNSt7jthreadD2Ev
	addi	s1, s1, 8
	bne	s1, s0, .LBB2_176
.LBB2_177:
	beqz	s2, .LBB2_179
# %bb.178:
	mv	a0, s2
	call	_ZdlPv
.LBB2_179:
	fence	rw, rw
	lw	a1, 84(sp)
	fence	r, rw
	lw	a2, 108(sp)
	lui	a0, %hi(.L.str.6)
	addi	a0, a0, %lo(.L.str.6)
	call	printf
	sw	zero, 80(sp)
	sw	zero, 76(sp)
.Ltmp152:
	li	a0, 8
	call	_Znwj
.Ltmp153:
# %bb.180:
	lui	a1, %hi(_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_11EEEEEE+8)
	addi	a1, a1, %lo(_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_11EEEEEE+8)
	sw	a1, 0(a0)
	addi	a1, sp, 80
	sw	a1, 4(a0)
	sw	a0, 40(sp)
.Ltmp155:
	lui	a0, %hi(_ZNSt6thread24_M_thread_deps_never_runEv)
	addi	a2, a0, %lo(_ZNSt6thread24_M_thread_deps_never_runEv)
	addi	a0, sp, 76
	addi	a1, sp, 40
	call	_ZNSt6thread15_M_start_threadESt10unique_ptrINS_6_StateESt14default_deleteIS1_EEPFvvE
.Ltmp156:
# %bb.181:
	lw	a0, 40(sp)
	beqz	a0, .LBB2_183
# %bb.182:
	lw	a1, 0(a0)
	lw	a1, 4(a1)
	jalr	a1
.LBB2_183:
	sw	zero, 44(sp)
	sw	zero, 40(sp)
	lui	a0, 732
	addi	a0, a0, 1728
	sw	a0, 48(sp)
	li	s0, -1
	li	s1, 4
.LBB2_184:                              # =>This Inner Loop Header: Depth=1
.Ltmp158:
	addi	a0, sp, 40
	addi	a1, sp, 40
	call	nanosleep
.Ltmp159:
# %bb.185:                              #   in Loop: Header=BB2_184 Depth=1
	bne	a0, s0, .LBB2_187
# %bb.186:                              #   in Loop: Header=BB2_184 Depth=1
	call	__errno_location
	lw	a0, 0(a0)
	beq	a0, s1, .LBB2_184
.LBB2_187:
	fence	rw, w
	li	a3, 9
	lui	a0, %hi(_ZZNSt8__detail18__waiter_pool_base6_S_forEPKvE3__w)
	addi	a1, a0, %lo(_ZZNSt8__detail18__waiter_pool_base6_S_forEPKvE3__w)
	addi	a2, sp, 80
	slli	a0, a2, 5
	andi	a0, a0, 1920
	add	a1, a1, a0
	addi	a0, a1, 64
	sw	a3, 80(sp)
	bne	a0, a2, .LBB2_189
# %bb.188:
	li	a3, 1
	amoadd.w.aqrl	zero, a3, (a2)
.LBB2_189:
	fence	rw, rw
	lw	a1, 0(a1)
	fence	r, rw
	beqz	a1, .LBB2_193
# %bb.190:
	addi	a1, sp, 80
	li	a3, 1
	bne	a0, a1, .LBB2_192
# %bb.191:
	lui	a3, 524288
	addi	a3, a3, -1
.LBB2_192:
	li	a0, 422
	li	a2, 1
	call	syscall
.LBB2_193:
.Ltmp161:
	addi	a0, sp, 76
	call	_ZNSt6thread4joinEv
.Ltmp162:
# %bb.194:
	sw	zero, 68(sp)
	sw	zero, 64(sp)
	sw	zero, 60(sp)
	sw	zero, 56(sp)
	sw	zero, 52(sp)
	sw	zero, 48(sp)
	sw	zero, 44(sp)
	sw	zero, 40(sp)
	sw	zero, 36(sp)
	sw	zero, 32(sp)
.Ltmp164:
	li	a0, 16
	call	_Znwj
.Ltmp165:
# %bb.195:
	lui	a1, %hi(_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_12EEEEEE+8)
	addi	a1, a1, %lo(_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_12EEEEEE+8)
	sw	a1, 0(a0)
	addi	a1, sp, 40
	sw	a1, 4(a0)
	addi	a1, sp, 36
	sw	a1, 8(a0)
	addi	a1, sp, 400
	sw	a1, 12(a0)
	sw	a0, 408(sp)
.Ltmp167:
	lui	a0, %hi(_ZNSt6thread24_M_thread_deps_never_runEv)
	addi	a2, a0, %lo(_ZNSt6thread24_M_thread_deps_never_runEv)
	addi	a0, sp, 32
	addi	a1, sp, 408
	call	_ZNSt6thread15_M_start_threadESt10unique_ptrINS_6_StateESt14default_deleteIS1_EEPFvvE
.Ltmp168:
# %bb.196:
	lw	a0, 408(sp)
	beqz	a0, .LBB2_198
# %bb.197:
	lw	a1, 0(a0)
	lw	a1, 4(a1)
	jalr	a1
.LBB2_198:
	li	s0, 50
	li	s1, 35
.LBB2_199:                              # =>This Inner Loop Header: Depth=1
	addi	a0, sp, 40
	call	pthread_rwlock_wrlock
	beq	a0, s1, .LBB2_265
# %bb.200:                              #   in Loop: Header=BB2_199 Depth=1
	addi	a0, sp, 40
	call	pthread_rwlock_unlock
	addi	s0, s0, -1
	bnez	s0, .LBB2_199
# %bb.201:
.Ltmp170:
	addi	a0, sp, 32
	call	_ZNSt6thread4joinEv
.Ltmp171:
# %bb.202:
	lw	a1, 36(sp)
	lui	a0, %hi(.L.str.4)
	addi	a0, a0, %lo(.L.str.4)
	call	printf
.Ltmp173:
	li	a0, 16
	call	_Znwj
.Ltmp174:
# %bb.203:
	mv	s1, a0
	li	s0, 1
	sw	s0, 0(a0)
	li	a0, 4
	sw	a0, 4(s1)
	sw	zero, 8(s1)
	sw	zero, 12(s1)
	sw	s1, 24(sp)
	amoadd.w	zero, s0, (s1)
	sw	zero, 28(sp)
.Ltmp176:
	li	a0, 8
	call	_Znwj
.Ltmp177:
# %bb.204:
	addi	s2, sp, 28
	lui	a1, %hi(_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEEE+8)
	addi	a1, a1, %lo(_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEEE+8)
	sw	a1, 0(a0)
	sw	s1, 4(a0)
	sw	a0, 408(sp)
.Ltmp179:
	lui	a0, %hi(_ZNSt6thread24_M_thread_deps_never_runEv)
	addi	a2, a0, %lo(_ZNSt6thread24_M_thread_deps_never_runEv)
	addi	a1, sp, 408
	mv	a0, s2
	call	_ZNSt6thread15_M_start_threadESt10unique_ptrINS_6_StateESt14default_deleteIS1_EEPFvvE
.Ltmp180:
# %bb.205:
	lw	a0, 408(sp)
	beqz	a0, .LBB2_207
# %bb.206:
	lw	a1, 0(a0)
	lw	a1, 4(a1)
	jalr	a1
.LBB2_207:
	sw	zero, 412(sp)
	sw	zero, 408(sp)
	lui	a0, 488
	addi	a0, a0, 1152
	sw	a0, 416(sp)
	li	s1, -1
	li	s0, 4
.LBB2_208:                              # =>This Inner Loop Header: Depth=1
.Ltmp182:
	addi	a0, sp, 408
	addi	a1, sp, 408
	call	nanosleep
.Ltmp183:
# %bb.209:                              #   in Loop: Header=BB2_208 Depth=1
	bne	a0, s1, .LBB2_211
# %bb.210:                              #   in Loop: Header=BB2_208 Depth=1
	call	__errno_location
	lw	a0, 0(a0)
	beq	a0, s0, .LBB2_208
.LBB2_211:
	lw	a0, 24(sp)
	beqz	a0, .LBB2_213
# %bb.212:
	call	_ZNSt10stop_token13_Stop_state_t15_M_request_stopEv
.LBB2_213:
.Ltmp185:
	mv	a0, s2
	call	_ZNSt6thread4joinEv
.Ltmp186:
# %bb.214:
	sw	zero, 20(sp)
	sw	zero, 16(sp)
.Ltmp188:
	li	a0, 8
	call	_Znwj
.Ltmp189:
# %bb.215:
	lui	a1, %hi(_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_13EEEEEE+8)
	addi	a1, a1, %lo(_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_13EEEEEE+8)
	sw	a1, 0(a0)
	addi	a1, sp, 20
	sw	a1, 4(a0)
	sw	a0, 408(sp)
.Ltmp191:
	lui	a0, %hi(_ZNSt6thread24_M_thread_deps_never_runEv)
	addi	a2, a0, %lo(_ZNSt6thread24_M_thread_deps_never_runEv)
	addi	a0, sp, 16
	addi	a1, sp, 408
	call	_ZNSt6thread15_M_start_threadESt10unique_ptrINS_6_StateESt14default_deleteIS1_EEPFvvE
.Ltmp192:
# %bb.216:
	lw	a0, 408(sp)
	beqz	a0, .LBB2_218
# %bb.217:
	lw	a1, 0(a0)
	lw	a1, 4(a1)
	jalr	a1
.LBB2_218:
	sw	zero, 412(sp)
	sw	zero, 408(sp)
	lui	a0, 244
	addi	a0, a0, 576
	sw	a0, 416(sp)
	li	s0, -1
	li	s1, 4
.LBB2_219:                              # =>This Inner Loop Header: Depth=1
.Ltmp194:
	addi	a0, sp, 408
	addi	a1, sp, 408
	call	nanosleep
.Ltmp195:
# %bb.220:                              #   in Loop: Header=BB2_219 Depth=1
	bne	a0, s0, .LBB2_222
# %bb.221:                              #   in Loop: Header=BB2_219 Depth=1
	call	__errno_location
	lw	a0, 0(a0)
	beq	a0, s1, .LBB2_219
.LBB2_222:
	fence	rw, w
	li	a0, 1
	sw	a0, 20(sp)
.Ltmp197:
	addi	a0, sp, 16
	call	_ZNSt6thread4joinEv
.Ltmp198:
# %bb.223:
	sw	zero, 12(sp)
.Ltmp200:
	li	a0, 8
	call	_Znwj
.Ltmp201:
# %bb.224:
	lui	a1, %hi(_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_14EEEEEE+8)
	addi	a1, a1, %lo(_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_14EEEEEE+8)
	sw	a1, 0(a0)
	sw	a0, 408(sp)
.Ltmp203:
	lui	a0, %hi(_ZNSt6thread24_M_thread_deps_never_runEv)
	addi	a2, a0, %lo(_ZNSt6thread24_M_thread_deps_never_runEv)
	addi	a0, sp, 12
	addi	a1, sp, 408
	call	_ZNSt6thread15_M_start_threadESt10unique_ptrINS_6_StateESt14default_deleteIS1_EEPFvvE
.Ltmp204:
# %bb.225:
	lw	a0, 408(sp)
	beqz	a0, .LBB2_227
# %bb.226:
	lw	a1, 0(a0)
	lw	a1, 4(a1)
	jalr	a1
.LBB2_227:
.Ltmp206:
	addi	a0, sp, 12
	call	_ZNSt6thread6detachEv
.Ltmp207:
# %bb.228:
.Ltmp209:
	addi	a0, sp, 12
	call	_ZNSt6thread4joinEv
.Ltmp210:
.LBB2_229:
	call	pthread_self
	snez	a1, a0
	lui	a0, %hi(.L.str.4)
	addi	a0, a0, %lo(.L.str.4)
	call	printf
	lw	a0, 12(sp)
	bnez	a0, .LBB2_417
# %bb.230:
	lw	a0, 16(sp)
	bnez	a0, .LBB2_417
# %bb.231:
	addi	a0, sp, 24
	call	_ZNSt7jthreadD2Ev
	lw	a0, 32(sp)
	bnez	a0, .LBB2_417
# %bb.232:
	lw	a0, 76(sp)
	bnez	a0, .LBB2_417
# %bb.233:
	lw	a0, 92(sp)
	beqz	a0, .LBB2_235
# %bb.234:
	li	a1, 64
	call	_ZdaPvSt11align_val_t
.LBB2_235:
	lw	a0, 120(sp)
	bnez	a0, .LBB2_417
# %bb.236:
	lw	a0, 124(sp)
	bnez	a0, .LBB2_417
# %bb.237:
	lw	s0, 144(sp)
	beqz	s0, .LBB2_244
# %bb.238:
	lui	a0, %hi(__libc_single_threaded)
	lbu	a0, %lo(__libc_single_threaded)(a0)
	beqz	a0, .LBB2_240
# %bb.239:
	lw	a0, 4(s0)
	addi	a1, a0, -1
	sw	a1, 4(s0)
	li	a1, 1
	beq	a0, a1, .LBB2_241
	j	.LBB2_244
.LBB2_240:
	addi	a0, s0, 4
	li	a1, -1
	amoadd.w.aqrl	a0, a1, (a0)
	li	a1, 1
	bne	a0, a1, .LBB2_244
.LBB2_241:
	lw	a0, 0(s0)
	lw	a1, 8(a0)
	mv	a0, s0
	jalr	a1
	lui	a0, %hi(__libc_single_threaded)
	lbu	a0, %lo(__libc_single_threaded)(a0)
	beqz	a0, .LBB2_261
# %bb.242:
	lw	a0, 8(s0)
	addi	a1, a0, -1
	sw	a1, 8(s0)
	li	a1, 1
	bne	a0, a1, .LBB2_244
.LBB2_243:
	lw	a0, 0(s0)
	lw	a1, 12(a0)
	mv	a0, s0
	jalr	a1
.LBB2_244:
	addi	a0, sp, 148
	call	_ZNSt7promiseIiED2Ev
	lw	s0, 164(sp)
	beqz	s0, .LBB2_251
# %bb.245:
	lui	a0, %hi(__libc_single_threaded)
	lbu	a0, %lo(__libc_single_threaded)(a0)
	beqz	a0, .LBB2_247
# %bb.246:
	lw	a0, 4(s0)
	addi	a1, a0, -1
	sw	a1, 4(s0)
	li	a1, 1
	beq	a0, a1, .LBB2_248
	j	.LBB2_251
.LBB2_247:
	addi	a0, s0, 4
	li	a1, -1
	amoadd.w.aqrl	a0, a1, (a0)
	li	a1, 1
	bne	a0, a1, .LBB2_251
.LBB2_248:
	lw	a0, 0(s0)
	lw	a1, 8(a0)
	mv	a0, s0
	jalr	a1
	lui	a0, %hi(__libc_single_threaded)
	lbu	a0, %lo(__libc_single_threaded)(a0)
	beqz	a0, .LBB2_262
# %bb.249:
	lw	a0, 8(s0)
	addi	a1, a0, -1
	sw	a1, 8(s0)
	li	a1, 1
	bne	a0, a1, .LBB2_251
.LBB2_250:
	lw	a0, 0(s0)
	lw	a1, 12(a0)
	mv	a0, s0
	jalr	a1
.LBB2_251:
	lw	s0, 172(sp)
	beqz	s0, .LBB2_258
# %bb.252:
	lui	a0, %hi(__libc_single_threaded)
	lbu	a0, %lo(__libc_single_threaded)(a0)
	beqz	a0, .LBB2_254
# %bb.253:
	lw	a0, 4(s0)
	addi	a1, a0, -1
	sw	a1, 4(s0)
	li	a1, 1
	beq	a0, a1, .LBB2_255
	j	.LBB2_258
.LBB2_254:
	addi	a0, s0, 4
	li	a1, -1
	amoadd.w.aqrl	a0, a1, (a0)
	li	a1, 1
	bne	a0, a1, .LBB2_258
.LBB2_255:
	lw	a0, 0(s0)
	lw	a1, 8(a0)
	mv	a0, s0
	jalr	a1
	lui	a0, %hi(__libc_single_threaded)
	lbu	a0, %lo(__libc_single_threaded)(a0)
	beqz	a0, .LBB2_263
# %bb.256:
	lw	a0, 8(s0)
	addi	a1, a0, -1
	sw	a1, 8(s0)
	li	a1, 1
	bne	a0, a1, .LBB2_258
.LBB2_257:
	lw	a0, 0(s0)
	lw	a1, 12(a0)
	mv	a0, s0
	jalr	a1
.LBB2_258:
	lw	a0, 200(sp)
	bnez	a0, .LBB2_417
# %bb.259:
	addi	a0, sp, 328
	call	_ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev
	addi	a0, sp, 280
	call	_ZNSt18condition_variableD1Ev
	mv	a0, s3
	call	_ZNSt18condition_variableD1Ev
	li	a0, 0
	lw	ra, 476(sp)                     # 4-byte Folded Reload
	lw	s0, 472(sp)                     # 4-byte Folded Reload
	lw	s1, 468(sp)                     # 4-byte Folded Reload
	lw	s2, 464(sp)                     # 4-byte Folded Reload
	lw	s3, 460(sp)                     # 4-byte Folded Reload
	lw	s4, 456(sp)                     # 4-byte Folded Reload
	lw	s5, 452(sp)                     # 4-byte Folded Reload
	lw	s6, 448(sp)                     # 4-byte Folded Reload
	lw	s7, 444(sp)                     # 4-byte Folded Reload
	lw	s8, 440(sp)                     # 4-byte Folded Reload
	lw	s9, 436(sp)                     # 4-byte Folded Reload
	lw	s10, 432(sp)                    # 4-byte Folded Reload
	lw	s11, 428(sp)                    # 4-byte Folded Reload
	addi	sp, sp, 480
	ret
.LBB2_260:
	addi	a0, s1, 8
	li	a1, -1
	amoadd.w.aqrl	a0, a1, (a0)
	li	a1, 1
	beq	a0, a1, .LBB2_140
	j	.LBB2_141
.LBB2_261:
	addi	a0, s0, 8
	li	a1, -1
	amoadd.w.aqrl	a0, a1, (a0)
	li	a1, 1
	beq	a0, a1, .LBB2_243
	j	.LBB2_244
.LBB2_262:
	addi	a0, s0, 8
	li	a1, -1
	amoadd.w.aqrl	a0, a1, (a0)
	li	a1, 1
	beq	a0, a1, .LBB2_250
	j	.LBB2_251
.LBB2_263:
	addi	a0, s0, 8
	li	a1, -1
	amoadd.w.aqrl	a0, a1, (a0)
	li	a1, 1
	beq	a0, a1, .LBB2_257
	j	.LBB2_258
.LBB2_264:
	li	a4, 1
	sb	a4, %tprel_lo(__tls_guard)(a0)
	lui	a0, %tprel_hi(_Z4textB5cxx11)
	add	a0, a0, tp, %tprel_add(_Z4textB5cxx11)
	addi	a4, a0, %tprel_lo(_Z4textB5cxx11)
	addi	a5, a4, 8
	sw	a5, %tprel_lo(_Z4textB5cxx11)(a0)
	lui	a0, 468503
	addi	a0, a0, 1139
	sw	a0, 8(a4)
	li	a0, 116
	sh	a0, 12(a4)
	li	a0, 5
	sw	a0, 4(a4)
	lui	a0, %hi(_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev)
	addi	a0, a0, %lo(_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev)
	lui	a5, %hi(__dso_handle)
	addi	s0, a5, %lo(__dso_handle)
	mv	s2, a1
	mv	a1, a4
	mv	s3, a2
	mv	a2, s0
	mv	s1, a3
	call	__cxa_thread_atexit
	lui	a0, %hi(_ZN4LoudD2Ev)
	addi	a0, a0, %lo(_ZN4LoudD2Ev)
	lui	a1, %tprel_hi(loud)
	add	a1, a1, tp, %tprel_add(loud)
	addi	a1, a1, %tprel_lo(loud)
	mv	a2, s0
	call	__cxa_thread_atexit
	mv	a3, s1
	mv	a2, s3
	mv	a1, s2
	j	.LBB2_37
.LBB2_265:
.Ltmp215:
	li	a0, 35
	call	_ZSt20__throw_system_errori
.Ltmp216:
# %bb.266:
.LBB2_267:
.Ltmp230:
	lui	a0, %hi(.L.str.15)
	addi	a0, a0, %lo(.L.str.15)
	call	_ZSt20__throw_length_errorPKc
.Ltmp231:
# %bb.268:
.LBB2_269:
.Ltmp218:
	lui	a0, %hi(.L.str.15)
	addi	a0, a0, %lo(.L.str.15)
	call	_ZSt20__throw_length_errorPKc
.Ltmp219:
# %bb.270:
.LBB2_271:
.Ltmp38:
	call	_ZSt20__throw_system_errori
.Ltmp39:
# %bb.272:
.LBB2_273:
	li	a0, 3
.LBB2_274:
.Ltmp227:
	call	_ZSt20__throw_future_errori
.Ltmp228:
# %bb.275:
.LBB2_276:
	li	a0, 3
.LBB2_277:
.Ltmp224:
	call	_ZSt20__throw_future_errori
.Ltmp225:
# %bb.278:
.LBB2_279:
.Ltmp211:
	li	a2, 2
	mv	s3, a0
	bne	a1, a2, .LBB2_284
# %bb.280:
	mv	a0, s3
	call	__cxa_begin_catch
	lw	a1, 8(a0)
	lui	a0, %hi(.L.str.4)
	addi	a0, a0, %lo(.L.str.4)
	call	printf
.Ltmp212:
	call	__cxa_end_catch
.Ltmp213:
	addi	s3, sp, 232
	j	.LBB2_229
.LBB2_281:
.Ltmp214:
	j	.LBB2_283
.LBB2_282:
.Ltmp208:
.LBB2_283:
	mv	s3, a0
.LBB2_284:
	lw	a0, 12(sp)
	beqz	a0, .LBB2_385
	j	.LBB2_417
.LBB2_285:
.Ltmp205:
	lw	a1, 408(sp)
	mv	s3, a0
	beqz	a1, .LBB2_385
# %bb.286:
	lw	a0, 0(a1)
	lw	a2, 4(a0)
	mv	a0, a1
	jalr	a2
	j	.LBB2_385
.LBB2_287:
.Ltmp202:
	j	.LBB2_384
.LBB2_288:
.Ltmp199:
	j	.LBB2_384
.LBB2_289:
.Ltmp193:
	lw	a1, 408(sp)
	mv	s3, a0
	beqz	a1, .LBB2_388
# %bb.290:
	lw	a0, 0(a1)
	lw	a2, 4(a0)
	mv	a0, a1
	jalr	a2
	j	.LBB2_388
.LBB2_291:
.Ltmp190:
	j	.LBB2_387
.LBB2_292:
.Ltmp187:
	j	.LBB2_387
.LBB2_293:
.Ltmp181:
	lw	a1, 408(sp)
	mv	s3, a0
	beqz	a1, .LBB2_297
# %bb.294:
	lw	a0, 0(a1)
	lw	a2, 4(a0)
	mv	a0, a1
	jalr	a2
	j	.LBB2_297
.LBB2_295:
.Ltmp178:
	li	a1, -1
	amoadd.w.aqrl	a1, a1, (s1)
	mv	s3, a0
	bne	a1, s0, .LBB2_297
# %bb.296:
	mv	a0, s1
	call	_ZdlPv
.LBB2_297:
	lw	a0, 24(sp)
	beqz	a0, .LBB2_403
# %bb.298:
	addi	a0, a0, 4
	li	a1, -4
	amoadd.w.rl	zero, a1, (a0)
	lw	a0, 24(sp)
	beqz	a0, .LBB2_403
# %bb.299:
	li	a1, -1
	amoadd.w.aqrl	a1, a1, (a0)
	li	a2, 1
	bne	a1, a2, .LBB2_403
# %bb.300:
	call	_ZdlPv
	j	.LBB2_403
.LBB2_301:
.Ltmp175:
	j	.LBB2_402
.LBB2_302:
.Ltmp172:
	j	.LBB2_402
.LBB2_303:
.Ltmp169:
	lw	a1, 408(sp)
	mv	s3, a0
	beqz	a1, .LBB2_404
# %bb.304:
	lw	a0, 0(a1)
	lw	a2, 4(a0)
	mv	a0, a1
	jalr	a2
	j	.LBB2_404
.LBB2_305:
.Ltmp166:
	mv	s3, a0
	j	.LBB2_404
.LBB2_306:
.Ltmp163:
	mv	s3, a0
	j	.LBB2_404
.LBB2_307:
.Ltmp157:
	lw	a1, 40(sp)
	mv	s3, a0
	beqz	a1, .LBB2_405
# %bb.308:
	lw	a0, 0(a1)
	lw	a2, 4(a0)
	mv	a0, a1
	jalr	a2
	j	.LBB2_405
.LBB2_309:
.Ltmp154:
	mv	s3, a0
	j	.LBB2_405
.LBB2_310:
.Ltmp137:
	mv	s3, a0
	j	.LBB2_407
.LBB2_311:
.Ltmp129:
	lw	a1, 40(sp)
	mv	s3, a0
	beqz	a1, .LBB2_408
# %bb.312:
	lw	a0, 0(a1)
	lw	a2, 4(a0)
	mv	a0, a1
	jalr	a2
	j	.LBB2_408
.LBB2_313:
.Ltmp126:
	mv	s3, a0
	j	.LBB2_408
.LBB2_314:
.Ltmp123:
	j	.LBB2_320
.LBB2_315:
.Ltmp120:
	mv	s3, a0
	j	.LBB2_409
.LBB2_316:
.Ltmp117:
	mv	s3, a0
	addi	a0, sp, 40
	call	_ZNSt14__basic_futureIiE6_ResetD2Ev
	j	.LBB2_409
.LBB2_317:
.Ltmp114:
	lw	a1, 88(sp)
	bnez	a1, .LBB2_417
# %bb.318:
	mv	s3, a0
	j	.LBB2_409
.LBB2_319:
.Ltmp111:
.LBB2_320:
	lw	a1, 40(sp)
	mv	s3, a0
	beqz	a1, .LBB2_409
# %bb.321:
	lw	a0, 0(a1)
	lw	a2, 4(a0)
	mv	a0, a1
	jalr	a2
	j	.LBB2_409
.LBB2_322:
.Ltmp108:
	mv	s3, a0
	j	.LBB2_409
.LBB2_323:
.Ltmp105:
	mv	s3, a0
	j	.LBB2_409
.LBB2_324:
.Ltmp102:
	call	__clang_call_terminate
.LBB2_325:
.Ltmp99:
	mv	s3, a0
	addi	a0, sp, 148
	call	_ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev
	j	.LBB2_411
.LBB2_326:
.Ltmp96:
	mv	s3, a0
	j	.LBB2_411
.LBB2_327:
.Ltmp90:
	mv	s0, a1
	mv	s3, a0
	addi	a0, sp, 40
	call	_ZNSt14__basic_futureIiE6_ResetD2Ev
	li	a0, 3
	bne	s0, a0, .LBB2_411
# %bb.328:
	mv	a0, s3
	call	__cxa_begin_catch
	lw	a1, 0(a0)
	lw	a1, 8(a1)
	jalr	a1
	call	puts
.Ltmp91:
	call	__cxa_end_catch
.Ltmp92:
	j	.LBB2_114
.LBB2_329:
.Ltmp93:
	mv	s3, a0
	j	.LBB2_411
.LBB2_330:
.Ltmp87:
	mv	s3, a0
	addi	a0, sp, 40
	call	_ZNSt14__basic_futureIiE6_ResetD2Ev
	j	.LBB2_411
.LBB2_331:
.Ltmp78:
	lw	a2, 408(sp)
	mv	s2, a1
	mv	s3, a0
	beqz	a2, .LBB2_334
# %bb.332:
	lw	a0, 0(a2)
	lw	a1, 4(a0)
	mv	a0, a2
	jalr	a1
	j	.LBB2_334
.LBB2_333:
.Ltmp75:
	mv	s2, a1
	mv	s3, a0
.LBB2_334:
	mv	a0, s6
	call	_ZNSt10unique_ptrINSt13__future_base7_ResultIiEENS0_12_Result_base8_DeleterEED2Ev
	j	.LBB2_337
.LBB2_335:
.Ltmp72:
	call	__clang_call_terminate
.LBB2_336:
.Ltmp69:
	mv	s2, a1
	mv	s3, a0
.LBB2_337:
	mv	a0, s7
	call	_ZNSt13__future_base21_Async_state_commonV2D2Ev
	mv	a0, s0
	call	_ZdlPv
	j	.LBB2_339
.LBB2_338:
.Ltmp66:
	mv	s2, a1
	mv	s3, a0
.LBB2_339:
	li	a0, 2
	bne	s2, a0, .LBB2_362
# %bb.340:
	mv	a0, s3
	call	__cxa_begin_catch
	addi	s0, a0, 8
	call	_ZNSt3_V216generic_categoryEv
	li	a1, 11
	sw	a1, 88(sp)
	sw	a0, 92(sp)
	addi	a1, sp, 88
	mv	a0, s0
	call	_ZSteqRKSt10error_codeRKSt15error_condition
.Ltmp79:
	call	__cxa_rethrow
.Ltmp80:
# %bb.341:
.LBB2_342:
.Ltmp57:
	lw	a2, 408(sp)
	mv	s2, a1
	mv	s3, a0
	beqz	a2, .LBB2_345
# %bb.343:
	lw	a0, 0(a2)
	lw	a1, 4(a0)
	mv	a0, a2
	jalr	a1
	j	.LBB2_345
.LBB2_344:
.Ltmp54:
	mv	s2, a1
	mv	s3, a0
.LBB2_345:
	addi	a0, s0, 40
	call	_ZNSt10unique_ptrINSt13__future_base7_ResultIiEENS0_12_Result_base8_DeleterEED2Ev
	j	.LBB2_348
.LBB2_346:
.Ltmp51:
	call	__clang_call_terminate
.LBB2_347:
.Ltmp48:
	mv	s2, a1
	mv	s3, a0
.LBB2_348:
	mv	a0, s6
	call	_ZNSt13__future_base21_Async_state_commonV2D2Ev
	mv	a0, s0
	call	_ZdlPv
	j	.LBB2_350
.LBB2_349:
.Ltmp45:
	mv	s2, a1
	mv	s3, a0
.LBB2_350:
	li	a0, 2
	bne	s2, a0, .LBB2_365
# %bb.351:
	mv	a0, s3
	call	__cxa_begin_catch
	addi	s0, a0, 8
	call	_ZNSt3_V216generic_categoryEv
	li	a1, 11
	sw	a1, 88(sp)
	sw	a0, 92(sp)
	addi	a1, sp, 88
	mv	a0, s0
	call	_ZSteqRKSt10error_codeRKSt15error_condition
.Ltmp58:
	call	__cxa_rethrow
.Ltmp59:
# %bb.352:
.LBB2_353:
.Ltmp31:
	lw	a1, 40(sp)
	mv	s3, a0
	beqz	a1, .LBB2_416
# %bb.354:
	lw	a0, 0(a1)
	lw	a2, 4(a0)
	mv	a0, a1
	jalr	a2
	j	.LBB2_416
.LBB2_355:
.Ltmp28:
	mv	s3, a0
	j	.LBB2_416
.LBB2_356:
.Ltmp25:
	mv	s3, a0
	mv	a0, s0
	call	_ZNSt18condition_variableD1Ev
	mv	a0, s7
	call	_ZNSt18condition_variableD1Ev
	mv	a0, s3
	call	_Unwind_Resume
.LBB2_357:
.Ltmp226:
	mv	s3, a0
	addi	a0, sp, 160
	call	_ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev
	j	.LBB2_362
.LBB2_358:
.Ltmp229:
	mv	s3, a0
	addi	a0, sp, 168
	call	_ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev
	j	.LBB2_365
.LBB2_359:
.Ltmp134:
	mv	s3, a0
	j	.LBB2_407
.LBB2_360:
.Ltmp223:
	mv	s3, a0
	addi	a0, sp, 140
	call	_ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev
	j	.LBB2_410
.LBB2_361:
.Ltmp81:
	mv	s3, a0
.Ltmp82:
	call	__cxa_end_catch
.Ltmp83:
.LBB2_362:
	addi	a0, sp, 40
	call	_ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev
	j	.LBB2_412
.LBB2_363:
.Ltmp84:
	call	__clang_call_terminate
.LBB2_364:
.Ltmp60:
	mv	s3, a0
.Ltmp61:
	call	__cxa_end_catch
.Ltmp62:
.LBB2_365:
	addi	a0, sp, 40
	call	_ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev
	j	.LBB2_415
.LBB2_366:
.Ltmp63:
	call	__clang_call_terminate
.LBB2_367:
.Ltmp42:
	mv	s3, a0
	j	.LBB2_415
.LBB2_368:
.Ltmp145:
	call	__cxa_begin_catch
	bnez	s10, .LBB2_370
# %bb.369:
	mv	a0, s1
	call	_ZNSt7jthreadD2Ev
	j	.LBB2_371
.LBB2_370:
	mv	a0, s10
	call	_ZdlPv
.LBB2_371:
.Ltmp146:
	call	__cxa_rethrow
.Ltmp147:
# %bb.372:
.LBB2_373:
.Ltmp148:
	mv	s3, a0
.Ltmp149:
	call	__cxa_end_catch
.Ltmp150:
	j	.LBB2_397
.LBB2_374:
.Ltmp151:
	call	__clang_call_terminate
.LBB2_375:
.Ltmp220:
	j	.LBB2_396
.LBB2_376:
.Ltmp13:
	lw	a1, 40(sp)
	mv	s0, a0
	beqz	a1, .LBB2_379
# %bb.377:
	lw	a0, 0(a1)
	lw	a2, 4(a0)
	mv	a0, a1
	jalr	a2
	j	.LBB2_379
.LBB2_378:
.Ltmp10:
	mv	s0, a0
.LBB2_379:
	mv	a0, s0
	call	__cxa_begin_catch
	mv	a0, s3
	call	_ZdlPv
.Ltmp14:
	call	__cxa_rethrow
.Ltmp15:
# %bb.380:
.LBB2_381:
.Ltmp232:
	j	.LBB2_399
.LBB2_382:
.Ltmp34:
	mv	s3, a0
	j	.LBB2_415
.LBB2_383:
.Ltmp196:
.LBB2_384:
	mv	s3, a0
.LBB2_385:
	lw	a0, 16(sp)
	bnez	a0, .LBB2_417
	j	.LBB2_388
.LBB2_386:
.Ltmp184:
.LBB2_387:
	mv	s3, a0
.LBB2_388:
	addi	a0, sp, 24
	call	_ZNSt7jthreadD2Ev
	j	.LBB2_403
.LBB2_389:
.Ltmp160:
	mv	s3, a0
	j	.LBB2_404
.LBB2_390:
.Ltmp22:
	j	.LBB2_399
.LBB2_391:
.Ltmp4:
	lw	a1, 40(sp)
	mv	s3, a0
	beqz	a1, .LBB2_400
# %bb.392:
	lw	a0, 0(a1)
	lw	a2, 4(a0)
	mv	a0, a1
	jalr	a2
	j	.LBB2_400
.LBB2_393:
.Ltmp16:
	mv	s3, a0
.Ltmp17:
	call	__cxa_end_catch
.Ltmp18:
	j	.LBB2_400
.LBB2_394:
.Ltmp19:
	call	__clang_call_terminate
.LBB2_395:
.Ltmp142:
.LBB2_396:
	mv	s3, a0
.LBB2_397:
	addi	a0, sp, 408
	call	_ZNSt6vectorISt7jthreadSaIS0_EED2Ev
	j	.LBB2_405
.LBB2_398:
.Ltmp7:
.LBB2_399:
	mv	s3, a0
.LBB2_400:
	addi	a0, sp, 208
	call	_ZNSt6vectorISt6threadSaIS0_EED2Ev
	mv	a0, s3
	call	_Unwind_Resume
.LBB2_401:
.Ltmp217:
.LBB2_402:
	mv	s3, a0
.LBB2_403:
	lw	a0, 32(sp)
	bnez	a0, .LBB2_417
.LBB2_404:
	lw	a0, 76(sp)
	bnez	a0, .LBB2_417
.LBB2_405:
	lw	a0, 92(sp)
	beqz	a0, .LBB2_407
# %bb.406:
	li	a1, 64
	call	_ZdaPvSt11align_val_t
.LBB2_407:
	lw	a0, 120(sp)
	bnez	a0, .LBB2_417
.LBB2_408:
	lw	a0, 124(sp)
	bnez	a0, .LBB2_417
.LBB2_409:
	addi	a0, sp, 140
	call	_ZNSt14__basic_futureIiED2Ev
.LBB2_410:
	addi	a0, sp, 148
	call	_ZNSt7promiseIiED2Ev
.LBB2_411:
	addi	a0, sp, 160
	call	_ZNSt14__basic_futureIiED2Ev
.LBB2_412:
	addi	a0, sp, 168
	call	_ZNSt14__basic_futureIiED2Ev
	j	.LBB2_415
.LBB2_413:
.Ltmp37:
	lw	a1, 176(sp)
	mv	s3, a0
	beq	a1, s2, .LBB2_415
# %bb.414:
	mv	a0, a1
	call	_ZdlPv
.LBB2_415:
	lw	a0, 200(sp)
	bnez	a0, .LBB2_417
.LBB2_416:
	addi	a0, sp, 208
	call	_ZN7ChannelINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev
	mv	a0, s3
	call	_Unwind_Resume
.LBB2_417:
	call	_ZSt9terminatev
.Lfunc_end2:
	.size	main, .Lfunc_end2-main
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table2:
.Lexception0:
	.byte	255                             # @LPStart Encoding = omit
	.byte	155                             # @TType Encoding = indirect pcrel sdata4
	.uleb128 .Lttbase0-.Lttbaseref0
.Lttbaseref0:
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end0-.Lcst_begin0
.Lcst_begin0:
	.word	.Ltmp0-.Lfunc_begin0            # >> Call Site 1 <<
	.word	.Ltmp1-.Ltmp0                   #   Call between .Ltmp0 and .Ltmp1
	.word	.Ltmp7-.Lfunc_begin0            #     jumps to .Ltmp7
	.byte	0                               #   On action: cleanup
	.word	.Ltmp2-.Lfunc_begin0            # >> Call Site 2 <<
	.word	.Ltmp3-.Ltmp2                   #   Call between .Ltmp2 and .Ltmp3
	.word	.Ltmp4-.Lfunc_begin0            #     jumps to .Ltmp4
	.byte	0                               #   On action: cleanup
	.word	.Ltmp3-.Lfunc_begin0            # >> Call Site 3 <<
	.word	.Ltmp5-.Ltmp3                   #   Call between .Ltmp3 and .Ltmp5
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp5-.Lfunc_begin0            # >> Call Site 4 <<
	.word	.Ltmp6-.Ltmp5                   #   Call between .Ltmp5 and .Ltmp6
	.word	.Ltmp7-.Lfunc_begin0            #     jumps to .Ltmp7
	.byte	0                               #   On action: cleanup
	.word	.Ltmp8-.Lfunc_begin0            # >> Call Site 5 <<
	.word	.Ltmp9-.Ltmp8                   #   Call between .Ltmp8 and .Ltmp9
	.word	.Ltmp10-.Lfunc_begin0           #     jumps to .Ltmp10
	.byte	7                               #   On action: 4
	.word	.Ltmp11-.Lfunc_begin0           # >> Call Site 6 <<
	.word	.Ltmp12-.Ltmp11                 #   Call between .Ltmp11 and .Ltmp12
	.word	.Ltmp13-.Lfunc_begin0           #     jumps to .Ltmp13
	.byte	7                               #   On action: 4
	.word	.Ltmp12-.Lfunc_begin0           # >> Call Site 7 <<
	.word	.Ltmp20-.Ltmp12                 #   Call between .Ltmp12 and .Ltmp20
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp20-.Lfunc_begin0           # >> Call Site 8 <<
	.word	.Ltmp21-.Ltmp20                 #   Call between .Ltmp20 and .Ltmp21
	.word	.Ltmp22-.Lfunc_begin0           #     jumps to .Ltmp22
	.byte	0                               #   On action: cleanup
	.word	.Ltmp21-.Lfunc_begin0           # >> Call Site 9 <<
	.word	.Ltmp23-.Ltmp21                 #   Call between .Ltmp21 and .Ltmp23
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp23-.Lfunc_begin0           # >> Call Site 10 <<
	.word	.Ltmp24-.Ltmp23                 #   Call between .Ltmp23 and .Ltmp24
	.word	.Ltmp25-.Lfunc_begin0           #     jumps to .Ltmp25
	.byte	0                               #   On action: cleanup
	.word	.Ltmp26-.Lfunc_begin0           # >> Call Site 11 <<
	.word	.Ltmp27-.Ltmp26                 #   Call between .Ltmp26 and .Ltmp27
	.word	.Ltmp28-.Lfunc_begin0           #     jumps to .Ltmp28
	.byte	0                               #   On action: cleanup
	.word	.Ltmp29-.Lfunc_begin0           # >> Call Site 12 <<
	.word	.Ltmp30-.Ltmp29                 #   Call between .Ltmp29 and .Ltmp30
	.word	.Ltmp31-.Lfunc_begin0           #     jumps to .Ltmp31
	.byte	0                               #   On action: cleanup
	.word	.Ltmp30-.Lfunc_begin0           # >> Call Site 13 <<
	.word	.Ltmp32-.Ltmp30                 #   Call between .Ltmp30 and .Ltmp32
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp32-.Lfunc_begin0           # >> Call Site 14 <<
	.word	.Ltmp33-.Ltmp32                 #   Call between .Ltmp32 and .Ltmp33
	.word	.Ltmp34-.Lfunc_begin0           #     jumps to .Ltmp34
	.byte	0                               #   On action: cleanup
	.word	.Ltmp33-.Lfunc_begin0           # >> Call Site 15 <<
	.word	.Ltmp35-.Ltmp33                 #   Call between .Ltmp33 and .Ltmp35
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp35-.Lfunc_begin0           # >> Call Site 16 <<
	.word	.Ltmp36-.Ltmp35                 #   Call between .Ltmp35 and .Ltmp36
	.word	.Ltmp37-.Lfunc_begin0           #     jumps to .Ltmp37
	.byte	0                               #   On action: cleanup
	.word	.Ltmp40-.Lfunc_begin0           # >> Call Site 17 <<
	.word	.Ltmp41-.Ltmp40                 #   Call between .Ltmp40 and .Ltmp41
	.word	.Ltmp42-.Lfunc_begin0           #     jumps to .Ltmp42
	.byte	0                               #   On action: cleanup
	.word	.Ltmp43-.Lfunc_begin0           # >> Call Site 18 <<
	.word	.Ltmp44-.Ltmp43                 #   Call between .Ltmp43 and .Ltmp44
	.word	.Ltmp45-.Lfunc_begin0           #     jumps to .Ltmp45
	.byte	3                               #   On action: 2
	.word	.Ltmp46-.Lfunc_begin0           # >> Call Site 19 <<
	.word	.Ltmp47-.Ltmp46                 #   Call between .Ltmp46 and .Ltmp47
	.word	.Ltmp48-.Lfunc_begin0           #     jumps to .Ltmp48
	.byte	3                               #   On action: 2
	.word	.Ltmp49-.Lfunc_begin0           # >> Call Site 20 <<
	.word	.Ltmp50-.Ltmp49                 #   Call between .Ltmp49 and .Ltmp50
	.word	.Ltmp51-.Lfunc_begin0           #     jumps to .Ltmp51
	.byte	7                               #   On action: 4
	.word	.Ltmp52-.Lfunc_begin0           # >> Call Site 21 <<
	.word	.Ltmp53-.Ltmp52                 #   Call between .Ltmp52 and .Ltmp53
	.word	.Ltmp54-.Lfunc_begin0           #     jumps to .Ltmp54
	.byte	3                               #   On action: 2
	.word	.Ltmp55-.Lfunc_begin0           # >> Call Site 22 <<
	.word	.Ltmp56-.Ltmp55                 #   Call between .Ltmp55 and .Ltmp56
	.word	.Ltmp57-.Lfunc_begin0           #     jumps to .Ltmp57
	.byte	3                               #   On action: 2
	.word	.Ltmp56-.Lfunc_begin0           # >> Call Site 23 <<
	.word	.Ltmp64-.Ltmp56                 #   Call between .Ltmp56 and .Ltmp64
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp64-.Lfunc_begin0           # >> Call Site 24 <<
	.word	.Ltmp65-.Ltmp64                 #   Call between .Ltmp64 and .Ltmp65
	.word	.Ltmp66-.Lfunc_begin0           #     jumps to .Ltmp66
	.byte	3                               #   On action: 2
	.word	.Ltmp67-.Lfunc_begin0           # >> Call Site 25 <<
	.word	.Ltmp68-.Ltmp67                 #   Call between .Ltmp67 and .Ltmp68
	.word	.Ltmp69-.Lfunc_begin0           #     jumps to .Ltmp69
	.byte	3                               #   On action: 2
	.word	.Ltmp70-.Lfunc_begin0           # >> Call Site 26 <<
	.word	.Ltmp71-.Ltmp70                 #   Call between .Ltmp70 and .Ltmp71
	.word	.Ltmp72-.Lfunc_begin0           #     jumps to .Ltmp72
	.byte	7                               #   On action: 4
	.word	.Ltmp73-.Lfunc_begin0           # >> Call Site 27 <<
	.word	.Ltmp74-.Ltmp73                 #   Call between .Ltmp73 and .Ltmp74
	.word	.Ltmp75-.Lfunc_begin0           #     jumps to .Ltmp75
	.byte	3                               #   On action: 2
	.word	.Ltmp76-.Lfunc_begin0           # >> Call Site 28 <<
	.word	.Ltmp77-.Ltmp76                 #   Call between .Ltmp76 and .Ltmp77
	.word	.Ltmp78-.Lfunc_begin0           #     jumps to .Ltmp78
	.byte	3                               #   On action: 2
	.word	.Ltmp77-.Lfunc_begin0           # >> Call Site 29 <<
	.word	.Ltmp85-.Ltmp77                 #   Call between .Ltmp77 and .Ltmp85
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp85-.Lfunc_begin0           # >> Call Site 30 <<
	.word	.Ltmp86-.Ltmp85                 #   Call between .Ltmp85 and .Ltmp86
	.word	.Ltmp87-.Lfunc_begin0           #     jumps to .Ltmp87
	.byte	0                               #   On action: cleanup
	.word	.Ltmp86-.Lfunc_begin0           # >> Call Site 31 <<
	.word	.Ltmp88-.Ltmp86                 #   Call between .Ltmp86 and .Ltmp88
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp88-.Lfunc_begin0           # >> Call Site 32 <<
	.word	.Ltmp89-.Ltmp88                 #   Call between .Ltmp88 and .Ltmp89
	.word	.Ltmp90-.Lfunc_begin0           #     jumps to .Ltmp90
	.byte	5                               #   On action: 3
	.word	.Ltmp89-.Lfunc_begin0           # >> Call Site 33 <<
	.word	.Ltmp94-.Ltmp89                 #   Call between .Ltmp89 and .Ltmp94
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp94-.Lfunc_begin0           # >> Call Site 34 <<
	.word	.Ltmp95-.Ltmp94                 #   Call between .Ltmp94 and .Ltmp95
	.word	.Ltmp96-.Lfunc_begin0           #     jumps to .Ltmp96
	.byte	0                               #   On action: cleanup
	.word	.Ltmp97-.Lfunc_begin0           # >> Call Site 35 <<
	.word	.Ltmp98-.Ltmp97                 #   Call between .Ltmp97 and .Ltmp98
	.word	.Ltmp99-.Lfunc_begin0           #     jumps to .Ltmp99
	.byte	0                               #   On action: cleanup
	.word	.Ltmp100-.Lfunc_begin0          # >> Call Site 36 <<
	.word	.Ltmp101-.Ltmp100               #   Call between .Ltmp100 and .Ltmp101
	.word	.Ltmp102-.Lfunc_begin0          #     jumps to .Ltmp102
	.byte	7                               #   On action: 4
	.word	.Ltmp103-.Lfunc_begin0          # >> Call Site 37 <<
	.word	.Ltmp104-.Ltmp103               #   Call between .Ltmp103 and .Ltmp104
	.word	.Ltmp105-.Lfunc_begin0          #     jumps to .Ltmp105
	.byte	0                               #   On action: cleanup
	.word	.Ltmp106-.Lfunc_begin0          # >> Call Site 38 <<
	.word	.Ltmp107-.Ltmp106               #   Call between .Ltmp106 and .Ltmp107
	.word	.Ltmp108-.Lfunc_begin0          #     jumps to .Ltmp108
	.byte	0                               #   On action: cleanup
	.word	.Ltmp109-.Lfunc_begin0          # >> Call Site 39 <<
	.word	.Ltmp110-.Ltmp109               #   Call between .Ltmp109 and .Ltmp110
	.word	.Ltmp111-.Lfunc_begin0          #     jumps to .Ltmp111
	.byte	0                               #   On action: cleanup
	.word	.Ltmp110-.Lfunc_begin0          # >> Call Site 40 <<
	.word	.Ltmp112-.Ltmp110               #   Call between .Ltmp110 and .Ltmp112
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp112-.Lfunc_begin0          # >> Call Site 41 <<
	.word	.Ltmp113-.Ltmp112               #   Call between .Ltmp112 and .Ltmp113
	.word	.Ltmp114-.Lfunc_begin0          #     jumps to .Ltmp114
	.byte	0                               #   On action: cleanup
	.word	.Ltmp115-.Lfunc_begin0          # >> Call Site 42 <<
	.word	.Ltmp116-.Ltmp115               #   Call between .Ltmp115 and .Ltmp116
	.word	.Ltmp117-.Lfunc_begin0          #     jumps to .Ltmp117
	.byte	0                               #   On action: cleanup
	.word	.Ltmp221-.Lfunc_begin0          # >> Call Site 43 <<
	.word	.Ltmp222-.Ltmp221               #   Call between .Ltmp221 and .Ltmp222
	.word	.Ltmp223-.Lfunc_begin0          #     jumps to .Ltmp223
	.byte	0                               #   On action: cleanup
	.word	.Ltmp222-.Lfunc_begin0          # >> Call Site 44 <<
	.word	.Ltmp118-.Ltmp222               #   Call between .Ltmp222 and .Ltmp118
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp118-.Lfunc_begin0          # >> Call Site 45 <<
	.word	.Ltmp119-.Ltmp118               #   Call between .Ltmp118 and .Ltmp119
	.word	.Ltmp120-.Lfunc_begin0          #     jumps to .Ltmp120
	.byte	0                               #   On action: cleanup
	.word	.Ltmp121-.Lfunc_begin0          # >> Call Site 46 <<
	.word	.Ltmp122-.Ltmp121               #   Call between .Ltmp121 and .Ltmp122
	.word	.Ltmp123-.Lfunc_begin0          #     jumps to .Ltmp123
	.byte	0                               #   On action: cleanup
	.word	.Ltmp122-.Lfunc_begin0          # >> Call Site 47 <<
	.word	.Ltmp124-.Ltmp122               #   Call between .Ltmp122 and .Ltmp124
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp124-.Lfunc_begin0          # >> Call Site 48 <<
	.word	.Ltmp125-.Ltmp124               #   Call between .Ltmp124 and .Ltmp125
	.word	.Ltmp126-.Lfunc_begin0          #     jumps to .Ltmp126
	.byte	0                               #   On action: cleanup
	.word	.Ltmp127-.Lfunc_begin0          # >> Call Site 49 <<
	.word	.Ltmp128-.Ltmp127               #   Call between .Ltmp127 and .Ltmp128
	.word	.Ltmp129-.Lfunc_begin0          #     jumps to .Ltmp129
	.byte	0                               #   On action: cleanup
	.word	.Ltmp128-.Lfunc_begin0          # >> Call Site 50 <<
	.word	.Ltmp130-.Ltmp128               #   Call between .Ltmp128 and .Ltmp130
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp130-.Lfunc_begin0          # >> Call Site 51 <<
	.word	.Ltmp133-.Ltmp130               #   Call between .Ltmp130 and .Ltmp133
	.word	.Ltmp134-.Lfunc_begin0          #     jumps to .Ltmp134
	.byte	0                               #   On action: cleanup
	.word	.Ltmp135-.Lfunc_begin0          # >> Call Site 52 <<
	.word	.Ltmp136-.Ltmp135               #   Call between .Ltmp135 and .Ltmp136
	.word	.Ltmp137-.Lfunc_begin0          #     jumps to .Ltmp137
	.byte	0                               #   On action: cleanup
	.word	.Ltmp136-.Lfunc_begin0          # >> Call Site 53 <<
	.word	.Ltmp138-.Ltmp136               #   Call between .Ltmp136 and .Ltmp138
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp138-.Lfunc_begin0          # >> Call Site 54 <<
	.word	.Ltmp141-.Ltmp138               #   Call between .Ltmp138 and .Ltmp141
	.word	.Ltmp142-.Lfunc_begin0          #     jumps to .Ltmp142
	.byte	0                               #   On action: cleanup
	.word	.Ltmp143-.Lfunc_begin0          # >> Call Site 55 <<
	.word	.Ltmp144-.Ltmp143               #   Call between .Ltmp143 and .Ltmp144
	.word	.Ltmp145-.Lfunc_begin0          #     jumps to .Ltmp145
	.byte	7                               #   On action: 4
	.word	.Ltmp152-.Lfunc_begin0          # >> Call Site 56 <<
	.word	.Ltmp153-.Ltmp152               #   Call between .Ltmp152 and .Ltmp153
	.word	.Ltmp154-.Lfunc_begin0          #     jumps to .Ltmp154
	.byte	0                               #   On action: cleanup
	.word	.Ltmp155-.Lfunc_begin0          # >> Call Site 57 <<
	.word	.Ltmp156-.Ltmp155               #   Call between .Ltmp155 and .Ltmp156
	.word	.Ltmp157-.Lfunc_begin0          #     jumps to .Ltmp157
	.byte	0                               #   On action: cleanup
	.word	.Ltmp156-.Lfunc_begin0          # >> Call Site 58 <<
	.word	.Ltmp158-.Ltmp156               #   Call between .Ltmp156 and .Ltmp158
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp158-.Lfunc_begin0          # >> Call Site 59 <<
	.word	.Ltmp159-.Ltmp158               #   Call between .Ltmp158 and .Ltmp159
	.word	.Ltmp160-.Lfunc_begin0          #     jumps to .Ltmp160
	.byte	0                               #   On action: cleanup
	.word	.Ltmp161-.Lfunc_begin0          # >> Call Site 60 <<
	.word	.Ltmp162-.Ltmp161               #   Call between .Ltmp161 and .Ltmp162
	.word	.Ltmp163-.Lfunc_begin0          #     jumps to .Ltmp163
	.byte	0                               #   On action: cleanup
	.word	.Ltmp164-.Lfunc_begin0          # >> Call Site 61 <<
	.word	.Ltmp165-.Ltmp164               #   Call between .Ltmp164 and .Ltmp165
	.word	.Ltmp166-.Lfunc_begin0          #     jumps to .Ltmp166
	.byte	0                               #   On action: cleanup
	.word	.Ltmp167-.Lfunc_begin0          # >> Call Site 62 <<
	.word	.Ltmp168-.Ltmp167               #   Call between .Ltmp167 and .Ltmp168
	.word	.Ltmp169-.Lfunc_begin0          #     jumps to .Ltmp169
	.byte	0                               #   On action: cleanup
	.word	.Ltmp168-.Lfunc_begin0          # >> Call Site 63 <<
	.word	.Ltmp170-.Ltmp168               #   Call between .Ltmp168 and .Ltmp170
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp170-.Lfunc_begin0          # >> Call Site 64 <<
	.word	.Ltmp171-.Ltmp170               #   Call between .Ltmp170 and .Ltmp171
	.word	.Ltmp172-.Lfunc_begin0          #     jumps to .Ltmp172
	.byte	0                               #   On action: cleanup
	.word	.Ltmp173-.Lfunc_begin0          # >> Call Site 65 <<
	.word	.Ltmp174-.Ltmp173               #   Call between .Ltmp173 and .Ltmp174
	.word	.Ltmp175-.Lfunc_begin0          #     jumps to .Ltmp175
	.byte	0                               #   On action: cleanup
	.word	.Ltmp176-.Lfunc_begin0          # >> Call Site 66 <<
	.word	.Ltmp177-.Ltmp176               #   Call between .Ltmp176 and .Ltmp177
	.word	.Ltmp178-.Lfunc_begin0          #     jumps to .Ltmp178
	.byte	0                               #   On action: cleanup
	.word	.Ltmp179-.Lfunc_begin0          # >> Call Site 67 <<
	.word	.Ltmp180-.Ltmp179               #   Call between .Ltmp179 and .Ltmp180
	.word	.Ltmp181-.Lfunc_begin0          #     jumps to .Ltmp181
	.byte	0                               #   On action: cleanup
	.word	.Ltmp180-.Lfunc_begin0          # >> Call Site 68 <<
	.word	.Ltmp182-.Ltmp180               #   Call between .Ltmp180 and .Ltmp182
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp182-.Lfunc_begin0          # >> Call Site 69 <<
	.word	.Ltmp183-.Ltmp182               #   Call between .Ltmp182 and .Ltmp183
	.word	.Ltmp184-.Lfunc_begin0          #     jumps to .Ltmp184
	.byte	0                               #   On action: cleanup
	.word	.Ltmp185-.Lfunc_begin0          # >> Call Site 70 <<
	.word	.Ltmp186-.Ltmp185               #   Call between .Ltmp185 and .Ltmp186
	.word	.Ltmp187-.Lfunc_begin0          #     jumps to .Ltmp187
	.byte	0                               #   On action: cleanup
	.word	.Ltmp188-.Lfunc_begin0          # >> Call Site 71 <<
	.word	.Ltmp189-.Ltmp188               #   Call between .Ltmp188 and .Ltmp189
	.word	.Ltmp190-.Lfunc_begin0          #     jumps to .Ltmp190
	.byte	0                               #   On action: cleanup
	.word	.Ltmp191-.Lfunc_begin0          # >> Call Site 72 <<
	.word	.Ltmp192-.Ltmp191               #   Call between .Ltmp191 and .Ltmp192
	.word	.Ltmp193-.Lfunc_begin0          #     jumps to .Ltmp193
	.byte	0                               #   On action: cleanup
	.word	.Ltmp192-.Lfunc_begin0          # >> Call Site 73 <<
	.word	.Ltmp194-.Ltmp192               #   Call between .Ltmp192 and .Ltmp194
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp194-.Lfunc_begin0          # >> Call Site 74 <<
	.word	.Ltmp195-.Ltmp194               #   Call between .Ltmp194 and .Ltmp195
	.word	.Ltmp196-.Lfunc_begin0          #     jumps to .Ltmp196
	.byte	0                               #   On action: cleanup
	.word	.Ltmp197-.Lfunc_begin0          # >> Call Site 75 <<
	.word	.Ltmp198-.Ltmp197               #   Call between .Ltmp197 and .Ltmp198
	.word	.Ltmp199-.Lfunc_begin0          #     jumps to .Ltmp199
	.byte	0                               #   On action: cleanup
	.word	.Ltmp200-.Lfunc_begin0          # >> Call Site 76 <<
	.word	.Ltmp201-.Ltmp200               #   Call between .Ltmp200 and .Ltmp201
	.word	.Ltmp202-.Lfunc_begin0          #     jumps to .Ltmp202
	.byte	0                               #   On action: cleanup
	.word	.Ltmp203-.Lfunc_begin0          # >> Call Site 77 <<
	.word	.Ltmp204-.Ltmp203               #   Call between .Ltmp203 and .Ltmp204
	.word	.Ltmp205-.Lfunc_begin0          #     jumps to .Ltmp205
	.byte	0                               #   On action: cleanup
	.word	.Ltmp204-.Lfunc_begin0          # >> Call Site 78 <<
	.word	.Ltmp206-.Ltmp204               #   Call between .Ltmp204 and .Ltmp206
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp206-.Lfunc_begin0          # >> Call Site 79 <<
	.word	.Ltmp207-.Ltmp206               #   Call between .Ltmp206 and .Ltmp207
	.word	.Ltmp208-.Lfunc_begin0          #     jumps to .Ltmp208
	.byte	0                               #   On action: cleanup
	.word	.Ltmp209-.Lfunc_begin0          # >> Call Site 80 <<
	.word	.Ltmp210-.Ltmp209               #   Call between .Ltmp209 and .Ltmp210
	.word	.Ltmp211-.Lfunc_begin0          #     jumps to .Ltmp211
	.byte	3                               #   On action: 2
	.word	.Ltmp210-.Lfunc_begin0          # >> Call Site 81 <<
	.word	.Ltmp215-.Ltmp210               #   Call between .Ltmp210 and .Ltmp215
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp215-.Lfunc_begin0          # >> Call Site 82 <<
	.word	.Ltmp216-.Ltmp215               #   Call between .Ltmp215 and .Ltmp216
	.word	.Ltmp217-.Lfunc_begin0          #     jumps to .Ltmp217
	.byte	0                               #   On action: cleanup
	.word	.Ltmp230-.Lfunc_begin0          # >> Call Site 83 <<
	.word	.Ltmp231-.Ltmp230               #   Call between .Ltmp230 and .Ltmp231
	.word	.Ltmp232-.Lfunc_begin0          #     jumps to .Ltmp232
	.byte	0                               #   On action: cleanup
	.word	.Ltmp218-.Lfunc_begin0          # >> Call Site 84 <<
	.word	.Ltmp219-.Ltmp218               #   Call between .Ltmp218 and .Ltmp219
	.word	.Ltmp220-.Lfunc_begin0          #     jumps to .Ltmp220
	.byte	0                               #   On action: cleanup
	.word	.Ltmp38-.Lfunc_begin0           # >> Call Site 85 <<
	.word	.Ltmp39-.Ltmp38                 #   Call between .Ltmp38 and .Ltmp39
	.word	.Ltmp42-.Lfunc_begin0           #     jumps to .Ltmp42
	.byte	0                               #   On action: cleanup
	.word	.Ltmp227-.Lfunc_begin0          # >> Call Site 86 <<
	.word	.Ltmp228-.Ltmp227               #   Call between .Ltmp227 and .Ltmp228
	.word	.Ltmp229-.Lfunc_begin0          #     jumps to .Ltmp229
	.byte	0                               #   On action: cleanup
	.word	.Ltmp224-.Lfunc_begin0          # >> Call Site 87 <<
	.word	.Ltmp225-.Ltmp224               #   Call between .Ltmp224 and .Ltmp225
	.word	.Ltmp226-.Lfunc_begin0          #     jumps to .Ltmp226
	.byte	0                               #   On action: cleanup
	.word	.Ltmp225-.Lfunc_begin0          # >> Call Site 88 <<
	.word	.Ltmp212-.Ltmp225               #   Call between .Ltmp225 and .Ltmp212
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp212-.Lfunc_begin0          # >> Call Site 89 <<
	.word	.Ltmp213-.Ltmp212               #   Call between .Ltmp212 and .Ltmp213
	.word	.Ltmp214-.Lfunc_begin0          #     jumps to .Ltmp214
	.byte	0                               #   On action: cleanup
	.word	.Ltmp213-.Lfunc_begin0          # >> Call Site 90 <<
	.word	.Ltmp91-.Ltmp213                #   Call between .Ltmp213 and .Ltmp91
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp91-.Lfunc_begin0           # >> Call Site 91 <<
	.word	.Ltmp92-.Ltmp91                 #   Call between .Ltmp91 and .Ltmp92
	.word	.Ltmp93-.Lfunc_begin0           #     jumps to .Ltmp93
	.byte	0                               #   On action: cleanup
	.word	.Ltmp92-.Lfunc_begin0           # >> Call Site 92 <<
	.word	.Ltmp79-.Ltmp92                 #   Call between .Ltmp92 and .Ltmp79
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp79-.Lfunc_begin0           # >> Call Site 93 <<
	.word	.Ltmp80-.Ltmp79                 #   Call between .Ltmp79 and .Ltmp80
	.word	.Ltmp81-.Lfunc_begin0           #     jumps to .Ltmp81
	.byte	0                               #   On action: cleanup
	.word	.Ltmp80-.Lfunc_begin0           # >> Call Site 94 <<
	.word	.Ltmp58-.Ltmp80                 #   Call between .Ltmp80 and .Ltmp58
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp58-.Lfunc_begin0           # >> Call Site 95 <<
	.word	.Ltmp59-.Ltmp58                 #   Call between .Ltmp58 and .Ltmp59
	.word	.Ltmp60-.Lfunc_begin0           #     jumps to .Ltmp60
	.byte	0                               #   On action: cleanup
	.word	.Ltmp59-.Lfunc_begin0           # >> Call Site 96 <<
	.word	.Ltmp82-.Ltmp59                 #   Call between .Ltmp59 and .Ltmp82
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp82-.Lfunc_begin0           # >> Call Site 97 <<
	.word	.Ltmp83-.Ltmp82                 #   Call between .Ltmp82 and .Ltmp83
	.word	.Ltmp84-.Lfunc_begin0           #     jumps to .Ltmp84
	.byte	7                               #   On action: 4
	.word	.Ltmp61-.Lfunc_begin0           # >> Call Site 98 <<
	.word	.Ltmp62-.Ltmp61                 #   Call between .Ltmp61 and .Ltmp62
	.word	.Ltmp63-.Lfunc_begin0           #     jumps to .Ltmp63
	.byte	7                               #   On action: 4
	.word	.Ltmp62-.Lfunc_begin0           # >> Call Site 99 <<
	.word	.Ltmp146-.Ltmp62                #   Call between .Ltmp62 and .Ltmp146
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp146-.Lfunc_begin0          # >> Call Site 100 <<
	.word	.Ltmp147-.Ltmp146               #   Call between .Ltmp146 and .Ltmp147
	.word	.Ltmp148-.Lfunc_begin0          #     jumps to .Ltmp148
	.byte	0                               #   On action: cleanup
	.word	.Ltmp149-.Lfunc_begin0          # >> Call Site 101 <<
	.word	.Ltmp150-.Ltmp149               #   Call between .Ltmp149 and .Ltmp150
	.word	.Ltmp151-.Lfunc_begin0          #     jumps to .Ltmp151
	.byte	7                               #   On action: 4
	.word	.Ltmp150-.Lfunc_begin0          # >> Call Site 102 <<
	.word	.Ltmp14-.Ltmp150                #   Call between .Ltmp150 and .Ltmp14
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp14-.Lfunc_begin0           # >> Call Site 103 <<
	.word	.Ltmp15-.Ltmp14                 #   Call between .Ltmp14 and .Ltmp15
	.word	.Ltmp16-.Lfunc_begin0           #     jumps to .Ltmp16
	.byte	0                               #   On action: cleanup
	.word	.Ltmp15-.Lfunc_begin0           # >> Call Site 104 <<
	.word	.Ltmp17-.Ltmp15                 #   Call between .Ltmp15 and .Ltmp17
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp17-.Lfunc_begin0           # >> Call Site 105 <<
	.word	.Ltmp18-.Ltmp17                 #   Call between .Ltmp17 and .Ltmp18
	.word	.Ltmp19-.Lfunc_begin0           #     jumps to .Ltmp19
	.byte	7                               #   On action: 4
	.word	.Ltmp18-.Lfunc_begin0           # >> Call Site 106 <<
	.word	.Lfunc_end2-.Ltmp18             #   Call between .Ltmp18 and .Lfunc_end2
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end0:
	.byte	0                               # >> Action Record 1 <<
                                        #   Cleanup
	.byte	0                               #   No further actions
	.byte	2                               # >> Action Record 2 <<
                                        #   Catch TypeInfo 2
	.byte	125                             #   Continue to action 1
	.byte	3                               # >> Action Record 3 <<
                                        #   Catch TypeInfo 3
	.byte	123                             #   Continue to action 1
	.byte	1                               # >> Action Record 4 <<
                                        #   Catch TypeInfo 1
	.byte	0                               #   No further actions
	.p2align	2, 0x0
                                        # >> Catch TypeInfos <<
.Ltmp461:                               # TypeInfo 3
	.word	.L_ZTISt9exception.DW.stub-.Ltmp461
.Ltmp462:                               # TypeInfo 2
	.word	.L_ZTISt12system_error.DW.stub-.Ltmp462
	.word	0                               # TypeInfo 1
.Lttbase0:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSt6vectorISt6threadSaIS0_EED2Ev,"axG",@progbits,_ZNSt6vectorISt6threadSaIS0_EED2Ev,comdat
	.weak	_ZNSt6vectorISt6threadSaIS0_EED2Ev # -- Begin function _ZNSt6vectorISt6threadSaIS0_EED2Ev
	.p2align	1
	.type	_ZNSt6vectorISt6threadSaIS0_EED2Ev,@function
_ZNSt6vectorISt6threadSaIS0_EED2Ev:     # @_ZNSt6vectorISt6threadSaIS0_EED2Ev
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	.cfi_offset ra, -4
	mv	a1, a0
	lw	a0, 0(a0)
	lw	a1, 4(a1)
	beq	a0, a1, .LBB3_4
# %bb.1:
	mv	a2, a0
.LBB3_2:                                # =>This Inner Loop Header: Depth=1
	lw	a3, 0(a2)
	bnez	a3, .LBB3_7
# %bb.3:                                #   in Loop: Header=BB3_2 Depth=1
	addi	a2, a2, 4
	bne	a2, a1, .LBB3_2
.LBB3_4:
	beqz	a0, .LBB3_6
# %bb.5:
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 16
	tail	_ZdlPv
.LBB3_6:
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.LBB3_7:
	call	_ZSt9terminatev
.Lfunc_end3:
	.size	_ZNSt6vectorISt6threadSaIS0_EED2Ev, .Lfunc_end3-_ZNSt6vectorISt6threadSaIS0_EED2Ev
	.cfi_endproc
                                        # -- End function
	.section	.text._ZTW4textB5cxx11,"axG",@progbits,_ZTW4textB5cxx11,comdat
	.hidden	_ZTW4textB5cxx11                # -- Begin function _ZTW4textB5cxx11
	.weak	_ZTW4textB5cxx11
	.p2align	1
	.type	_ZTW4textB5cxx11,@function
_ZTW4textB5cxx11:                       # @_ZTW4textB5cxx11
	.cfi_startproc
# %bb.0:
	lui	a0, %tprel_hi(__tls_guard)
	add	a0, a0, tp, %tprel_add(__tls_guard)
	lbu	a1, %tprel_lo(__tls_guard)(a0)
	beqz	a1, .LBB4_2
.LBB4_1:
	lui	a0, %tprel_hi(_Z4textB5cxx11)
	add	a0, a0, tp, %tprel_add(_Z4textB5cxx11)
	addi	a0, a0, %tprel_lo(_Z4textB5cxx11)
	ret
.LBB4_2:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	li	a1, 1
	sb	a1, %tprel_lo(__tls_guard)(a0)
	lui	a0, %tprel_hi(_Z4textB5cxx11)
	add	a0, a0, tp, %tprel_add(_Z4textB5cxx11)
	addi	a1, a0, %tprel_lo(_Z4textB5cxx11)
	addi	a2, a1, 8
	sw	a2, %tprel_lo(_Z4textB5cxx11)(a0)
	lui	a0, 468503
	addi	a0, a0, 1139
	sw	a0, 8(a1)
	li	a0, 116
	sh	a0, 12(a1)
	li	a0, 5
	sw	a0, 4(a1)
	lui	a0, %hi(_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev)
	addi	a0, a0, %lo(_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev)
	lui	a2, %hi(__dso_handle)
	addi	s0, a2, %lo(__dso_handle)
	mv	a2, s0
	call	__cxa_thread_atexit
	lui	a0, %hi(_ZN4LoudD2Ev)
	addi	a0, a0, %lo(_ZN4LoudD2Ev)
	lui	a1, %tprel_hi(loud)
	add	a1, a1, tp, %tprel_add(loud)
	addi	a1, a1, %tprel_lo(loud)
	mv	a2, s0
	call	__cxa_thread_atexit
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	j	.LBB4_1
.Lfunc_end4:
	.size	_ZTW4textB5cxx11, .Lfunc_end4-_ZTW4textB5cxx11
	.cfi_endproc
                                        # -- End function
	.section	.text._ZN7ChannelINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE3putES5_,"axG",@progbits,_ZN7ChannelINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE3putES5_,comdat
	.weak	_ZN7ChannelINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE3putES5_ # -- Begin function _ZN7ChannelINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE3putES5_
	.p2align	1
	.type	_ZN7ChannelINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE3putES5_,@function
_ZN7ChannelINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE3putES5_: # @_ZN7ChannelINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE3putES5_
.Lfunc_begin1:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception1
# %bb.0:
	addi	sp, sp, -48
	.cfi_def_cfa_offset 48
	sw	ra, 44(sp)                      # 4-byte Folded Spill
	sw	s0, 40(sp)                      # 4-byte Folded Spill
	sw	s1, 36(sp)                      # 4-byte Folded Spill
	sw	s2, 32(sp)                      # 4-byte Folded Spill
	sw	s3, 28(sp)                      # 4-byte Folded Spill
	sw	s4, 24(sp)                      # 4-byte Folded Spill
	sw	s5, 20(sp)                      # 4-byte Folded Spill
	sw	s6, 16(sp)                      # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	.cfi_offset s4, -24
	.cfi_offset s5, -28
	.cfi_offset s6, -32
	mv	s2, a1
	mv	s0, a0
	sw	a0, 8(sp)
	call	pthread_mutex_lock
	bnez	a0, .LBB5_14
# %bb.1:
	li	a0, 1
	sb	a0, 12(sp)
	addi	s3, s0, 72
	li	s4, 21
	lui	a0, 699051
	addi	s5, a0, -1365
	li	s6, 4
.LBB5_2:                                # =>This Inner Loop Header: Depth=1
	lw	a0, 156(s0)
	lw	a1, 140(s0)
	sub	a1, a0, a1
	srai	a1, a1, 2
	snez	a0, a0
	sub	a1, a1, a0
	lw	s1, 144(s0)
	lw	a0, 148(s0)
	mul	a1, a1, s4
	lw	a2, 136(s0)
	lw	a3, 128(s0)
	sub	a0, s1, a0
	srai	a0, a0, 3
	mul	a0, a0, s5
	sub	a2, a2, a3
	srai	a2, a2, 3
	mul	a2, a2, s5
	add	a0, a0, a2
	add	a0, a0, a1
	bltu	a0, s6, .LBB5_4
# %bb.3:                                #   in Loop: Header=BB5_2 Depth=1
.Ltmp233:
	addi	a1, sp, 8
	mv	a0, s3
	call	_ZNSt18condition_variable4waitERSt11unique_lockISt5mutexE
.Ltmp234:
	j	.LBB5_2
.LBB5_4:
	lw	a0, 152(s0)
	addi	a0, a0, -24
	beq	s1, a0, .LBB5_7
# %bb.5:
	addi	a0, s1, 8
	sw	a0, 0(s1)
	lw	a1, 0(s2)
	addi	s3, s2, 8
	beq	a1, s3, .LBB5_8
# %bb.6:
	sw	a1, 0(s1)
	lw	a0, 0(s3)
	sw	a0, 8(s1)
	j	.LBB5_9
.LBB5_7:
	addi	a0, s0, 120
.Ltmp236:
	mv	a1, s2
	call	_ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE16_M_push_back_auxIJS5_EEEvDpOT_
.Ltmp237:
	j	.LBB5_10
.LBB5_8:
	lw	a2, 4(s2)
	addi	a2, a2, 1
	call	memcpy
.LBB5_9:
	lw	a0, 4(s2)
	sw	a0, 4(s1)
	sb	zero, 8(s2)
	lw	a0, 144(s0)
	sw	s3, 0(s2)
	sw	zero, 4(s2)
	addi	a0, a0, 24
	sw	a0, 144(s0)
.LBB5_10:
	addi	a0, s0, 24
	call	_ZNSt18condition_variable10notify_oneEv
	lbu	a0, 12(sp)
	beqz	a0, .LBB5_13
# %bb.11:
	lw	a0, 8(sp)
	beqz	a0, .LBB5_13
# %bb.12:
	call	pthread_mutex_unlock
.LBB5_13:
	lw	ra, 44(sp)                      # 4-byte Folded Reload
	lw	s0, 40(sp)                      # 4-byte Folded Reload
	lw	s1, 36(sp)                      # 4-byte Folded Reload
	lw	s2, 32(sp)                      # 4-byte Folded Reload
	lw	s3, 28(sp)                      # 4-byte Folded Reload
	lw	s4, 24(sp)                      # 4-byte Folded Reload
	lw	s5, 20(sp)                      # 4-byte Folded Reload
	lw	s6, 16(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 48
	ret
.LBB5_14:
	call	_ZSt20__throw_system_errori
.LBB5_15:
.Ltmp238:
	j	.LBB5_17
.LBB5_16:
.Ltmp235:
.LBB5_17:
	mv	s0, a0
	lbu	a0, 12(sp)
	beqz	a0, .LBB5_20
# %bb.18:
	lw	a0, 8(sp)
	beqz	a0, .LBB5_20
# %bb.19:
	call	pthread_mutex_unlock
.LBB5_20:
	mv	a0, s0
	call	_Unwind_Resume
.Lfunc_end5:
	.size	_ZN7ChannelINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE3putES5_, .Lfunc_end5-_ZN7ChannelINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE3putES5_
	.cfi_endproc
	.section	.gcc_except_table._ZN7ChannelINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE3putES5_,"aG",@progbits,_ZN7ChannelINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE3putES5_,comdat
	.p2align	2, 0x0
GCC_except_table5:
.Lexception1:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end1-.Lcst_begin1
.Lcst_begin1:
	.word	.Ltmp233-.Lfunc_begin1          # >> Call Site 1 <<
	.word	.Ltmp234-.Ltmp233               #   Call between .Ltmp233 and .Ltmp234
	.word	.Ltmp235-.Lfunc_begin1          #     jumps to .Ltmp235
	.byte	0                               #   On action: cleanup
	.word	.Ltmp236-.Lfunc_begin1          # >> Call Site 2 <<
	.word	.Ltmp237-.Ltmp236               #   Call between .Ltmp236 and .Ltmp237
	.word	.Ltmp238-.Lfunc_begin1          #     jumps to .Ltmp238
	.byte	0                               #   On action: cleanup
	.word	.Ltmp237-.Lfunc_begin1          # >> Call Site 3 <<
	.word	.Lfunc_end5-.Ltmp237            #   Call between .Ltmp237 and .Lfunc_end5
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end1:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text.__clang_call_terminate,"axG",@progbits,__clang_call_terminate,comdat
	.hidden	__clang_call_terminate          # -- Begin function __clang_call_terminate
	.weak	__clang_call_terminate
	.p2align	1
	.type	__clang_call_terminate,@function
__clang_call_terminate:                 # @__clang_call_terminate
# %bb.0:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	call	__cxa_begin_catch
	call	_ZSt9terminatev
.Lfunc_end6:
	.size	__clang_call_terminate, .Lfunc_end6-__clang_call_terminate
                                        # -- End function
	.section	.text._ZNKSt14__basic_futureIiE8wait_forIxSt5ratioILx1ELx1000EEEESt13future_statusRKNSt6chrono8durationIT_T0_EE,"axG",@progbits,_ZNKSt14__basic_futureIiE8wait_forIxSt5ratioILx1ELx1000EEEESt13future_statusRKNSt6chrono8durationIT_T0_EE,comdat
	.weak	_ZNKSt14__basic_futureIiE8wait_forIxSt5ratioILx1ELx1000EEEESt13future_statusRKNSt6chrono8durationIT_T0_EE # -- Begin function _ZNKSt14__basic_futureIiE8wait_forIxSt5ratioILx1ELx1000EEEESt13future_statusRKNSt6chrono8durationIT_T0_EE
	.p2align	1
	.type	_ZNKSt14__basic_futureIiE8wait_forIxSt5ratioILx1ELx1000EEEESt13future_statusRKNSt6chrono8durationIT_T0_EE,@function
_ZNKSt14__basic_futureIiE8wait_forIxSt5ratioILx1ELx1000EEEESt13future_statusRKNSt6chrono8durationIT_T0_EE: # @_ZNKSt14__basic_futureIiE8wait_forIxSt5ratioILx1ELx1000EEEESt13future_statusRKNSt6chrono8durationIT_T0_EE
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -48
	.cfi_def_cfa_offset 48
	sw	ra, 44(sp)                      # 4-byte Folded Spill
	sw	s0, 40(sp)                      # 4-byte Folded Spill
	sw	s1, 36(sp)                      # 4-byte Folded Spill
	sw	s2, 32(sp)                      # 4-byte Folded Spill
	sw	s3, 28(sp)                      # 4-byte Folded Spill
	sw	s4, 24(sp)                      # 4-byte Folded Spill
	sw	s5, 20(sp)                      # 4-byte Folded Spill
	sw	s6, 16(sp)                      # 4-byte Folded Spill
	sw	s7, 12(sp)                      # 4-byte Folded Spill
	sw	s8, 8(sp)                       # 4-byte Folded Spill
	sw	s9, 4(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	.cfi_offset s4, -24
	.cfi_offset s5, -28
	.cfi_offset s6, -32
	.cfi_offset s7, -36
	.cfi_offset s8, -40
	.cfi_offset s9, -44
	lw	s3, 0(a0)
	beqz	s3, .LBB7_15
# %bb.1:
	mv	s2, a1
	lw	a0, 8(s3)
	lui	s6, 524288
	addi	s6, s6, -1
	and	a0, a0, s6
	li	a1, 1
	fence	r, rw
	bne	a0, a1, .LBB7_3
.LBB7_2:
	li	a0, 0
	j	.LBB7_13
.LBB7_3:
	lw	a0, 0(s3)
	lw	a1, 12(a0)
	mv	a0, s3
	jalr	a1
	mv	a1, a0
	li	a0, 2
	bnez	a1, .LBB7_13
# %bb.4:
	lw	a0, 4(s2)
	beqz	a0, .LBB7_7
# %bb.5:
	slti	a0, a0, 0
	beqz	a0, .LBB7_8
.LBB7_6:
	li	a0, 1
	j	.LBB7_13
.LBB7_7:
	lw	a0, 0(s2)
	seqz	a0, a0
	bnez	a0, .LBB7_6
.LBB7_8:
	addi	s1, s3, 8
	call	_ZNSt6chrono3_V212steady_clock3nowEv
	lw	a3, 4(s2)
	lw	a2, 0(s2)
	lw	a4, 0(s1)
	and	s0, a4, s6
	li	s7, 1
	fence	r, rw
	beq	s0, s7, .LBB7_14
# %bb.9:
	lui	a4, 244
	addi	a4, a4, 576
	mul	a3, a3, a4
	mulhu	a5, a2, a4
	add	a3, a3, a5
	mul	a2, a2, a4
	add	s5, a2, a0
	sltu	s8, s5, a2
	add	a1, a1, a3
	add	s8, s8, a1
	lui	a0, 244141
	addi	a2, a0, -1536
	mv	a0, s5
	mv	a1, s8
	li	a3, 0
	call	__divdi3
	mv	s4, a0
	mv	s2, a1
	lui	a0, 804435
	addi	a0, a0, 1536
	mulhu	a1, s4, a0
	sub	a1, a1, s4
	mul	a2, s2, a0
	mul	a0, s4, a0
	add	s5, s5, a0
	sltu	a0, s5, a0
	add	a2, a2, s8
	add	a1, a1, a2
	add	s8, a1, a0
	lui	s9, 524288
.LBB7_10:                               # =>This Inner Loop Header: Depth=1
	amoor.w	zero, s9, (s1)
	or	a2, s0, s9
	li	a3, 1
	mv	a0, s1
	mv	a1, s1
	mv	a4, s4
	mv	a5, s2
	mv	a6, s5
	mv	a7, s8
	call	_ZNSt28__atomic_futex_unsigned_base26_M_futex_wait_until_steadyEPjjbNSt6chrono8durationIxSt5ratioILx1ELx1EEEENS2_IxS3_ILx1ELx1000000000EEEE
	lw	a1, 0(s1)
	fence	r, rw
	and	s0, a1, s6
	beqz	a0, .LBB7_12
# %bb.11:                               #   in Loop: Header=BB7_10 Depth=1
	bne	s0, s7, .LBB7_10
.LBB7_12:
	li	a0, 1
	beq	s0, a0, .LBB7_14
.LBB7_13:
	lw	ra, 44(sp)                      # 4-byte Folded Reload
	lw	s0, 40(sp)                      # 4-byte Folded Reload
	lw	s1, 36(sp)                      # 4-byte Folded Reload
	lw	s2, 32(sp)                      # 4-byte Folded Reload
	lw	s3, 28(sp)                      # 4-byte Folded Reload
	lw	s4, 24(sp)                      # 4-byte Folded Reload
	lw	s5, 20(sp)                      # 4-byte Folded Reload
	lw	s6, 16(sp)                      # 4-byte Folded Reload
	lw	s7, 12(sp)                      # 4-byte Folded Reload
	lw	s8, 8(sp)                       # 4-byte Folded Reload
	lw	s9, 4(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 48
	ret
.LBB7_14:
	lw	a0, 0(s3)
	lw	a1, 8(a0)
	mv	a0, s3
	jalr	a1
	j	.LBB7_2
.LBB7_15:
	li	a0, 3
	call	_ZSt20__throw_future_errori
.Lfunc_end7:
	.size	_ZNKSt14__basic_futureIiE8wait_forIxSt5ratioILx1ELx1000EEEESt13future_statusRKNSt6chrono8durationIT_T0_EE, .Lfunc_end7-_ZNKSt14__basic_futureIiE8wait_forIxSt5ratioILx1ELx1000EEEESt13future_statusRKNSt6chrono8durationIT_T0_EE
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSt6vectorISt7jthreadSaIS0_EED2Ev,"axG",@progbits,_ZNSt6vectorISt7jthreadSaIS0_EED2Ev,comdat
	.weak	_ZNSt6vectorISt7jthreadSaIS0_EED2Ev # -- Begin function _ZNSt6vectorISt7jthreadSaIS0_EED2Ev
	.p2align	1
	.type	_ZNSt6vectorISt7jthreadSaIS0_EED2Ev,@function
_ZNSt6vectorISt7jthreadSaIS0_EED2Ev:    # @_ZNSt6vectorISt7jthreadSaIS0_EED2Ev
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	sw	s1, 4(sp)                       # 4-byte Folded Spill
	sw	s2, 0(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	lw	s0, 0(a0)
	lw	s1, 4(a0)
	beq	s0, s1, .LBB8_4
# %bb.1:
	mv	s2, a0
.LBB8_2:                                # =>This Inner Loop Header: Depth=1
	mv	a0, s0
	call	_ZNSt7jthreadD2Ev
	addi	s0, s0, 8
	bne	s0, s1, .LBB8_2
# %bb.3:
	lw	s0, 0(s2)
.LBB8_4:
	beqz	s0, .LBB8_6
# %bb.5:
	mv	a0, s0
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	lw	s1, 4(sp)                       # 4-byte Folded Reload
	lw	s2, 0(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	tail	_ZdlPv
.LBB8_6:
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	lw	s1, 4(sp)                       # 4-byte Folded Reload
	lw	s2, 0(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.Lfunc_end8:
	.size	_ZNSt6vectorISt7jthreadSaIS0_EED2Ev, .Lfunc_end8-_ZNSt6vectorISt7jthreadSaIS0_EED2Ev
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSt7jthreadD2Ev,"axG",@progbits,_ZNSt7jthreadD2Ev,comdat
	.weak	_ZNSt7jthreadD2Ev               # -- Begin function _ZNSt7jthreadD2Ev
	.p2align	1
	.type	_ZNSt7jthreadD2Ev,@function
_ZNSt7jthreadD2Ev:                      # @_ZNSt7jthreadD2Ev
.Lfunc_begin2:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception2
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	sw	s1, 4(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	mv	s0, a0
	lw	a0, 4(a0)
	beqz	a0, .LBB9_5
# %bb.1:
	lw	a0, 0(s0)
	addi	s1, s0, 4
	beqz	a0, .LBB9_3
# %bb.2:
	call	_ZNSt10stop_token13_Stop_state_t15_M_request_stopEv
.LBB9_3:
.Ltmp239:
	mv	a0, s1
	call	_ZNSt6thread4joinEv
.Ltmp240:
# %bb.4:
	lw	a0, 0(s1)
	bnez	a0, .LBB9_10
.LBB9_5:
	lw	a0, 0(s0)
	beqz	a0, .LBB9_9
# %bb.6:
	addi	a0, a0, 4
	li	a1, -4
	amoadd.w.rl	zero, a1, (a0)
	lw	a0, 0(s0)
	beqz	a0, .LBB9_9
# %bb.7:
	li	a1, -1
	amoadd.w.aqrl	a1, a1, (a0)
	li	a2, 1
	bne	a1, a2, .LBB9_9
# %bb.8:
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	lw	s1, 4(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	tail	_ZdlPv
.LBB9_9:
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	lw	s1, 4(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.LBB9_10:
	call	_ZSt9terminatev
.LBB9_11:
.Ltmp241:
	call	__clang_call_terminate
.Lfunc_end9:
	.size	_ZNSt7jthreadD2Ev, .Lfunc_end9-_ZNSt7jthreadD2Ev
	.cfi_endproc
	.section	.gcc_except_table._ZNSt7jthreadD2Ev,"aG",@progbits,_ZNSt7jthreadD2Ev,comdat
	.p2align	2, 0x0
GCC_except_table9:
.Lexception2:
	.byte	255                             # @LPStart Encoding = omit
	.byte	155                             # @TType Encoding = indirect pcrel sdata4
	.uleb128 .Lttbase1-.Lttbaseref1
.Lttbaseref1:
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end2-.Lcst_begin2
.Lcst_begin2:
	.word	.Ltmp239-.Lfunc_begin2          # >> Call Site 1 <<
	.word	.Ltmp240-.Ltmp239               #   Call between .Ltmp239 and .Ltmp240
	.word	.Ltmp241-.Lfunc_begin2          #     jumps to .Ltmp241
	.byte	1                               #   On action: 1
	.word	.Ltmp240-.Lfunc_begin2          # >> Call Site 2 <<
	.word	.Lfunc_end9-.Ltmp240            #   Call between .Ltmp240 and .Lfunc_end9
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end2:
	.byte	1                               # >> Action Record 1 <<
                                        #   Catch TypeInfo 1
	.byte	0                               #   No further actions
	.p2align	2, 0x0
                                        # >> Catch TypeInfos <<
	.word	0                               # TypeInfo 1
.Lttbase1:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSt14__basic_futureIiED2Ev,"axG",@progbits,_ZNSt14__basic_futureIiED2Ev,comdat
	.weak	_ZNSt14__basic_futureIiED2Ev    # -- Begin function _ZNSt14__basic_futureIiED2Ev
	.p2align	1
	.type	_ZNSt14__basic_futureIiED2Ev,@function
_ZNSt14__basic_futureIiED2Ev:           # @_ZNSt14__basic_futureIiED2Ev
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	lw	s0, 4(a0)
	beqz	s0, .LBB10_8
# %bb.1:
	lui	a0, %hi(__libc_single_threaded)
	lbu	a0, %lo(__libc_single_threaded)(a0)
	beqz	a0, .LBB10_3
# %bb.2:
	lw	a0, 4(s0)
	addi	a1, a0, -1
	sw	a1, 4(s0)
	li	a1, 1
	beq	a0, a1, .LBB10_4
	j	.LBB10_8
.LBB10_3:
	addi	a0, s0, 4
	li	a1, -1
	amoadd.w.aqrl	a0, a1, (a0)
	li	a1, 1
	bne	a0, a1, .LBB10_8
.LBB10_4:
	lw	a0, 0(s0)
	lw	a1, 8(a0)
	mv	a0, s0
	jalr	a1
	lui	a0, %hi(__libc_single_threaded)
	lbu	a0, %lo(__libc_single_threaded)(a0)
	beqz	a0, .LBB10_7
# %bb.5:
	lw	a0, 8(s0)
	addi	a1, a0, -1
	sw	a1, 8(s0)
	li	a1, 1
	bne	a0, a1, .LBB10_8
.LBB10_6:
	lw	a0, 0(s0)
	lw	a5, 12(a0)
	mv	a0, s0
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	jr	a5
.LBB10_7:
	addi	a0, s0, 8
	li	a1, -1
	amoadd.w.aqrl	a0, a1, (a0)
	li	a1, 1
	beq	a0, a1, .LBB10_6
.LBB10_8:
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.Lfunc_end10:
	.size	_ZNSt14__basic_futureIiED2Ev, .Lfunc_end10-_ZNSt14__basic_futureIiED2Ev
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSt7promiseIiED2Ev,"axG",@progbits,_ZNSt7promiseIiED2Ev,comdat
	.weak	_ZNSt7promiseIiED2Ev            # -- Begin function _ZNSt7promiseIiED2Ev
	.p2align	1
	.type	_ZNSt7promiseIiED2Ev,@function
_ZNSt7promiseIiED2Ev:                   # @_ZNSt7promiseIiED2Ev
.Lfunc_begin3:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception3
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	sw	s1, 4(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	mv	s0, a0
	lw	a0, 0(a0)
	beqz	a0, .LBB11_7
# %bb.1:
	lw	a1, 4(s0)
	beqz	a1, .LBB11_3
# %bb.2:
	lw	a1, 4(a1)
	li	a2, 1
	beq	a1, a2, .LBB11_7
.LBB11_3:
	lw	a1, 8(s0)
	sw	zero, 8(s0)
	sw	a1, 0(sp)
.Ltmp242:
	mv	a1, sp
	call	_ZNSt13__future_base13_State_baseV216_M_break_promiseESt10unique_ptrINS_12_Result_baseENS2_8_DeleterEE
.Ltmp243:
# %bb.4:
	lw	a0, 0(sp)
	beqz	a0, .LBB11_6
# %bb.5:
	lw	a1, 0(a0)
	lw	a1, 0(a1)
.Ltmp245:
	jalr	a1
.Ltmp246:
.LBB11_6:
	sw	zero, 0(sp)
.LBB11_7:
	lw	a0, 8(s0)
	beqz	a0, .LBB11_9
# %bb.8:
	lw	a1, 0(a0)
	lw	a1, 0(a1)
.Ltmp248:
	jalr	a1
.Ltmp249:
.LBB11_9:
	lw	s1, 4(s0)
	sw	zero, 8(s0)
	beqz	s1, .LBB11_16
# %bb.10:
	lui	a0, %hi(__libc_single_threaded)
	lbu	a0, %lo(__libc_single_threaded)(a0)
	beqz	a0, .LBB11_12
# %bb.11:
	lw	a0, 4(s1)
	addi	a1, a0, -1
	sw	a1, 4(s1)
	li	a1, 1
	beq	a0, a1, .LBB11_13
	j	.LBB11_16
.LBB11_12:
	addi	a0, s1, 4
	li	a1, -1
	amoadd.w.aqrl	a0, a1, (a0)
	li	a1, 1
	bne	a0, a1, .LBB11_16
.LBB11_13:
	lw	a0, 0(s1)
	lw	a1, 8(a0)
	mv	a0, s1
	jalr	a1
	lui	a0, %hi(__libc_single_threaded)
	lbu	a0, %lo(__libc_single_threaded)(a0)
	beqz	a0, .LBB11_17
# %bb.14:
	lw	a0, 8(s1)
	addi	a1, a0, -1
	sw	a1, 8(s1)
	li	a1, 1
	bne	a0, a1, .LBB11_16
.LBB11_15:
	lw	a0, 0(s1)
	lw	a1, 12(a0)
	mv	a0, s1
	jalr	a1
.LBB11_16:
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	lw	s1, 4(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.LBB11_17:
	addi	a0, s1, 8
	li	a1, -1
	amoadd.w.aqrl	a0, a1, (a0)
	li	a1, 1
	beq	a0, a1, .LBB11_15
	j	.LBB11_16
.LBB11_18:
.Ltmp247:
	call	__clang_call_terminate
.LBB11_19:
.Ltmp244:
	call	__clang_call_terminate
.LBB11_20:
.Ltmp250:
	call	__clang_call_terminate
.Lfunc_end11:
	.size	_ZNSt7promiseIiED2Ev, .Lfunc_end11-_ZNSt7promiseIiED2Ev
	.cfi_endproc
	.section	.gcc_except_table._ZNSt7promiseIiED2Ev,"aG",@progbits,_ZNSt7promiseIiED2Ev,comdat
	.p2align	2, 0x0
GCC_except_table11:
.Lexception3:
	.byte	255                             # @LPStart Encoding = omit
	.byte	155                             # @TType Encoding = indirect pcrel sdata4
	.uleb128 .Lttbase2-.Lttbaseref2
.Lttbaseref2:
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end3-.Lcst_begin3
.Lcst_begin3:
	.word	.Ltmp242-.Lfunc_begin3          # >> Call Site 1 <<
	.word	.Ltmp243-.Ltmp242               #   Call between .Ltmp242 and .Ltmp243
	.word	.Ltmp244-.Lfunc_begin3          #     jumps to .Ltmp244
	.byte	1                               #   On action: 1
	.word	.Ltmp245-.Lfunc_begin3          # >> Call Site 2 <<
	.word	.Ltmp246-.Ltmp245               #   Call between .Ltmp245 and .Ltmp246
	.word	.Ltmp247-.Lfunc_begin3          #     jumps to .Ltmp247
	.byte	1                               #   On action: 1
	.word	.Ltmp248-.Lfunc_begin3          # >> Call Site 3 <<
	.word	.Ltmp249-.Ltmp248               #   Call between .Ltmp248 and .Ltmp249
	.word	.Ltmp250-.Lfunc_begin3          #     jumps to .Ltmp250
	.byte	1                               #   On action: 1
	.word	.Ltmp249-.Lfunc_begin3          # >> Call Site 4 <<
	.word	.Lfunc_end11-.Ltmp249           #   Call between .Ltmp249 and .Lfunc_end11
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end3:
	.byte	1                               # >> Action Record 1 <<
                                        #   Catch TypeInfo 1
	.byte	0                               #   No further actions
	.p2align	2, 0x0
                                        # >> Catch TypeInfos <<
	.word	0                               # TypeInfo 1
.Lttbase2:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZN7ChannelINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev,"axG",@progbits,_ZN7ChannelINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev,comdat
	.weak	_ZN7ChannelINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev # -- Begin function _ZN7ChannelINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev
	.p2align	1
	.type	_ZN7ChannelINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev,@function
_ZN7ChannelINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev: # @_ZN7ChannelINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev
# %bb.0:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	mv	s0, a0
	addi	a0, a0, 120
	call	_ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev
	addi	a0, s0, 72
	call	_ZNSt18condition_variableD1Ev
	addi	a0, s0, 24
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	tail	_ZNSt18condition_variableD1Ev
.Lfunc_end12:
	.size	_ZN7ChannelINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev, .Lfunc_end12-_ZN7ChannelINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev
                                        # -- End function
	.section	.text._ZNSt6thread24_M_thread_deps_never_runEv,"axG",@progbits,_ZNSt6thread24_M_thread_deps_never_runEv,comdat
	.weak	_ZNSt6thread24_M_thread_deps_never_runEv # -- Begin function _ZNSt6thread24_M_thread_deps_never_runEv
	.p2align	1
	.type	_ZNSt6thread24_M_thread_deps_never_runEv,@function
_ZNSt6thread24_M_thread_deps_never_runEv: # @_ZNSt6thread24_M_thread_deps_never_runEv
# %bb.0:
	ret
.Lfunc_end13:
	.size	_ZNSt6thread24_M_thread_deps_never_runEv, .Lfunc_end13-_ZNSt6thread24_M_thread_deps_never_runEv
                                        # -- End function
	.text
	.p2align	1                               # -- Begin function _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEED0Ev
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEED0Ev,@function
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEED0Ev: # @"_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEED0Ev"
# %bb.0:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	mv	s0, a0
	call	_ZNSt6thread6_StateD2Ev
	mv	a0, s0
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	tail	_ZdlPv
.Lfunc_end14:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEED0Ev, .Lfunc_end14-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEED0Ev
                                        # -- End function
	.p2align	1                               # -- Begin function _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEE6_M_runEv
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEE6_M_runEv,@function
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEE6_M_runEv: # @"_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEE6_M_runEv"
.Lfunc_begin4:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception4
# %bb.0:
	addi	sp, sp, -96
	.cfi_def_cfa_offset 96
	sw	ra, 92(sp)                      # 4-byte Folded Spill
	sw	s0, 88(sp)                      # 4-byte Folded Spill
	sw	s1, 84(sp)                      # 4-byte Folded Spill
	sw	s2, 80(sp)                      # 4-byte Folded Spill
	sw	s3, 76(sp)                      # 4-byte Folded Spill
	sw	s4, 72(sp)                      # 4-byte Folded Spill
	sw	s5, 68(sp)                      # 4-byte Folded Spill
	sw	s6, 64(sp)                      # 4-byte Folded Spill
	sw	s7, 60(sp)                      # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	.cfi_offset s4, -24
	.cfi_offset s5, -28
	.cfi_offset s6, -32
	.cfi_offset s7, -36
	mv	s7, a0
	lw	a0, 4(a0)
	lui	a1, %tprel_hi(own)
	add	s3, a1, tp, %tprel_add(own)
	lw	a1, %tprel_lo(own)(s3)
	add	a0, a0, a1
	sw	a0, %tprel_lo(own)(s3)
	lw	a1, 4(s7)
	addi	a0, sp, 36
	call	_ZNSt7__cxx119to_stringEi
	lui	a0, %tprel_hi(__tls_guard)
	add	a0, a0, tp, %tprel_add(__tls_guard)
	lbu	a1, %tprel_lo(__tls_guard)(a0)
	beqz	a1, .LBB15_32
.LBB15_1:
	lui	a0, %tprel_hi(_Z4textB5cxx11)
	add	a0, a0, tp, %tprel_add(_Z4textB5cxx11)
	addi	s4, a0, %tprel_lo(_Z4textB5cxx11)
	lw	a1, 4(s4)
	lw	a4, 40(sp)
	lui	a0, 524288
	addi	a0, a0, -1
	xor	a0, a0, a1
	bltu	a0, a4, .LBB15_35
# %bb.2:
	lw	a0, 0(s4)
	addi	a2, s4, 8
	add	s1, a1, a4
	bne	a0, a2, .LBB15_7
# %bb.3:
	li	a2, 15
	lw	a3, 36(sp)
	bltu	a2, s1, .LBB15_8
.LBB15_4:
	beqz	a4, .LBB15_10
# %bb.5:
	li	a2, 1
	add	a0, a0, a1
	bne	a4, a2, .LBB15_9
# %bb.6:
	lbu	a1, 0(a3)
	sb	a1, 0(a0)
	j	.LBB15_10
.LBB15_7:
	lw	a2, 8(s4)
	lw	a3, 36(sp)
	bgeu	a2, s1, .LBB15_4
.LBB15_8:
.Ltmp251:
	mv	a0, s4
	li	a2, 0
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEjjPKcj
.Ltmp252:
	j	.LBB15_10
.LBB15_9:
	mv	a1, a3
	mv	a2, a4
	call	memcpy
.LBB15_10:
	lw	a0, 0(s4)
	sw	s1, 4(s4)
	add	a0, a0, s1
	sb	zero, 0(a0)
	lw	a0, 36(sp)
	addi	s2, sp, 44
	beq	a0, s2, .LBB15_12
# %bb.11:
	call	_ZdlPv
.LBB15_12:
	lw	s0, 4(s7)
	addi	s5, s3, %tprel_lo(own)
	call	__errno_location
	mv	s3, a0
	sw	s0, 0(a0)
	lui	a0, 1
	addi	s0, a0, 904
	li	s6, 1
.LBB15_13:                              # =>This Inner Loop Header: Depth=1
	lw	a0, 8(s7)
	amoadd.w.aqrl	zero, s6, (a0)
	lw	s1, 12(s7)
	mv	a0, s1
	call	pthread_mutex_lock
	bnez	a0, .LBB15_34
# %bb.14:                               #   in Loop: Header=BB15_13 Depth=1
	lw	a0, 16(s7)
	lw	a1, 4(s7)
	lw	a2, 0(a0)
	add	a1, a1, a2
	sw	a1, 0(a0)
	mv	a0, s1
	call	pthread_mutex_unlock
	addi	s0, s0, -1
	bnez	s0, .LBB15_13
# %bb.15:
	lw	a1, 4(s7)
	lw	a0, 0(s5)
	addi	a2, a1, 7
	bne	a0, a2, .LBB15_30
# %bb.16:
	lui	a0, %tprel_hi(__tls_guard)
	add	a0, a0, tp, %tprel_add(__tls_guard)
	lbu	a2, %tprel_lo(__tls_guard)(a0)
	beqz	a2, .LBB15_33
.LBB15_17:
	addi	a0, sp, 12
	call	_ZNSt7__cxx119to_stringEi
.Ltmp253:
	lui	a0, %hi(.L.str)
	addi	a3, a0, %lo(.L.str)
	addi	a0, sp, 12
	li	a4, 5
	li	a1, 0
	li	a2, 0
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEjjPKcj
.Ltmp254:
# %bb.18:
	sw	s2, 36(sp)
	lw	s5, 0(a0)
	addi	s0, a0, 8
	beq	s5, s0, .LBB15_20
# %bb.19:
	lw	a1, 8(a0)
	sw	a1, 44(sp)
	lw	s1, 4(a0)
	sw	s5, 36(sp)
	j	.LBB15_21
.LBB15_20:
	lw	s1, 4(a0)
	addi	a2, s1, 1
	mv	s6, a0
	mv	a0, s2
	mv	a1, s5
	call	memcpy
	mv	a0, s6
	mv	s5, s2
.LBB15_21:
	sw	s1, 40(sp)
	sw	s0, 0(a0)
	sw	zero, 4(a0)
	sb	zero, 8(a0)
	lw	a0, 4(s4)
	li	s6, 1
	bne	a0, s1, .LBB15_25
# %bb.22:
	beqz	s1, .LBB15_24
# %bb.23:
	lw	a0, 0(s4)
	mv	a1, s5
	mv	a2, s1
	call	memcmp
	bnez	a0, .LBB15_25
.LBB15_24:
	lw	a0, 0(s3)
	lw	a1, 4(s7)
	xor	a0, a0, a1
	snez	s6, a0
.LBB15_25:
	beq	s5, s2, .LBB15_27
# %bb.26:
	mv	a0, s5
	call	_ZdlPv
.LBB15_27:
	lw	a0, 12(sp)
	addi	a1, sp, 20
	beq	a0, a1, .LBB15_29
# %bb.28:
	call	_ZdlPv
.LBB15_29:
	beqz	s6, .LBB15_31
.LBB15_30:
	lui	a0, %hi(.Lstr)
	addi	a0, a0, %lo(.Lstr)
	call	puts
.LBB15_31:
	lw	ra, 92(sp)                      # 4-byte Folded Reload
	lw	s0, 88(sp)                      # 4-byte Folded Reload
	lw	s1, 84(sp)                      # 4-byte Folded Reload
	lw	s2, 80(sp)                      # 4-byte Folded Reload
	lw	s3, 76(sp)                      # 4-byte Folded Reload
	lw	s4, 72(sp)                      # 4-byte Folded Reload
	lw	s5, 68(sp)                      # 4-byte Folded Reload
	lw	s6, 64(sp)                      # 4-byte Folded Reload
	lw	s7, 60(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 96
	ret
.LBB15_32:
	li	a1, 1
	sb	a1, %tprel_lo(__tls_guard)(a0)
	lui	a0, %tprel_hi(_Z4textB5cxx11)
	add	a0, a0, tp, %tprel_add(_Z4textB5cxx11)
	addi	a1, a0, %tprel_lo(_Z4textB5cxx11)
	addi	a2, a1, 8
	sw	a2, %tprel_lo(_Z4textB5cxx11)(a0)
	lui	a0, 468503
	addi	a0, a0, 1139
	sw	a0, 8(a1)
	li	a0, 116
	sh	a0, 12(a1)
	li	a0, 5
	sw	a0, 4(a1)
	lui	a0, %hi(_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev)
	addi	a0, a0, %lo(_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev)
	lui	a2, %hi(__dso_handle)
	addi	s2, a2, %lo(__dso_handle)
	mv	a2, s2
	call	__cxa_thread_atexit
	lui	a0, %hi(_ZN4LoudD2Ev)
	addi	a0, a0, %lo(_ZN4LoudD2Ev)
	lui	a1, %tprel_hi(loud)
	add	a1, a1, tp, %tprel_add(loud)
	addi	a1, a1, %tprel_lo(loud)
	mv	a2, s2
	call	__cxa_thread_atexit
	j	.LBB15_1
.LBB15_33:
	li	a1, 1
	sb	a1, %tprel_lo(__tls_guard)(a0)
	lui	a0, %tprel_hi(_Z4textB5cxx11)
	add	a0, a0, tp, %tprel_add(_Z4textB5cxx11)
	addi	a1, a0, %tprel_lo(_Z4textB5cxx11)
	addi	a2, a1, 8
	sw	a2, %tprel_lo(_Z4textB5cxx11)(a0)
	lui	a0, 468503
	addi	a0, a0, 1139
	sw	a0, 8(a1)
	li	a0, 116
	sh	a0, 12(a1)
	li	a0, 5
	sw	a0, 4(a1)
	lui	a0, %hi(_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev)
	addi	a0, a0, %lo(_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev)
	lui	a2, %hi(__dso_handle)
	addi	s1, a2, %lo(__dso_handle)
	mv	a2, s1
	call	__cxa_thread_atexit
	lui	a0, %hi(_ZN4LoudD2Ev)
	addi	a0, a0, %lo(_ZN4LoudD2Ev)
	lui	a1, %tprel_hi(loud)
	add	a1, a1, tp, %tprel_add(loud)
	addi	a1, a1, %tprel_lo(loud)
	mv	a2, s1
	call	__cxa_thread_atexit
	lw	a1, 4(s7)
	j	.LBB15_17
.LBB15_34:
	call	_ZSt20__throw_system_errori
.LBB15_35:
.Ltmp256:
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
	call	_ZSt20__throw_length_errorPKc
.Ltmp257:
# %bb.36:
.LBB15_37:
.Ltmp255:
	lw	a1, 12(sp)
	addi	a2, sp, 20
	j	.LBB15_39
.LBB15_38:
.Ltmp258:
	lw	a1, 36(sp)
	addi	a2, sp, 44
.LBB15_39:
	mv	s0, a0
	beq	a1, a2, .LBB15_41
# %bb.40:
	mv	a0, a1
	call	_ZdlPv
.LBB15_41:
	mv	a0, s0
	call	_Unwind_Resume
.Lfunc_end15:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEE6_M_runEv, .Lfunc_end15-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEE6_M_runEv
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table15:
.Lexception4:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end4-.Lcst_begin4
.Lcst_begin4:
	.word	.Ltmp251-.Lfunc_begin4          # >> Call Site 1 <<
	.word	.Ltmp252-.Ltmp251               #   Call between .Ltmp251 and .Ltmp252
	.word	.Ltmp258-.Lfunc_begin4          #     jumps to .Ltmp258
	.byte	0                               #   On action: cleanup
	.word	.Ltmp252-.Lfunc_begin4          # >> Call Site 2 <<
	.word	.Ltmp253-.Ltmp252               #   Call between .Ltmp252 and .Ltmp253
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp253-.Lfunc_begin4          # >> Call Site 3 <<
	.word	.Ltmp254-.Ltmp253               #   Call between .Ltmp253 and .Ltmp254
	.word	.Ltmp255-.Lfunc_begin4          #     jumps to .Ltmp255
	.byte	0                               #   On action: cleanup
	.word	.Ltmp254-.Lfunc_begin4          # >> Call Site 4 <<
	.word	.Ltmp256-.Ltmp254               #   Call between .Ltmp254 and .Ltmp256
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp256-.Lfunc_begin4          # >> Call Site 5 <<
	.word	.Ltmp257-.Ltmp256               #   Call between .Ltmp256 and .Ltmp257
	.word	.Ltmp258-.Lfunc_begin4          #     jumps to .Ltmp258
	.byte	0                               #   On action: cleanup
	.word	.Ltmp257-.Lfunc_begin4          # >> Call Site 6 <<
	.word	.Lfunc_end15-.Ltmp257           #   Call between .Ltmp257 and .Lfunc_end15
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end4:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSt7__cxx119to_stringEi,"axG",@progbits,_ZNSt7__cxx119to_stringEi,comdat
	.weak	_ZNSt7__cxx119to_stringEi       # -- Begin function _ZNSt7__cxx119to_stringEi
	.p2align	1
	.type	_ZNSt7__cxx119to_stringEi,@function
_ZNSt7__cxx119to_stringEi:              # @_ZNSt7__cxx119to_stringEi
.Lfunc_begin5:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception5
# %bb.0:
	addi	sp, sp, -32
	.cfi_def_cfa_offset 32
	sw	ra, 28(sp)                      # 4-byte Folded Spill
	sw	s0, 24(sp)                      # 4-byte Folded Spill
	sw	s1, 20(sp)                      # 4-byte Folded Spill
	sw	s2, 16(sp)                      # 4-byte Folded Spill
	sw	s3, 12(sp)                      # 4-byte Folded Spill
	sw	s4, 8(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	.cfi_offset s4, -24
	mv	s2, a0
	srai	a0, a1, 31
	xor	s0, a1, a0
	sub	s0, s0, a0
	li	a0, 10
	li	s1, 1
	bltu	s0, a0, .LBB16_9
# %bb.1:
	li	s1, 4
	li	a0, 99
	li	a7, 999
	li	a6, 625
	lui	a2, 858993
	addi	a4, a2, 1881
	lui	a2, 24
	addi	a5, a2, 1695
	mv	a2, s0
.LBB16_2:                               # =>This Inner Loop Header: Depth=1
	bgeu	a0, a2, .LBB16_7
# %bb.3:                                #   in Loop: Header=BB16_2 Depth=1
	mv	a3, a2
	bgeu	a7, a2, .LBB16_8
# %bb.4:                                #   in Loop: Header=BB16_2 Depth=1
	srli	a2, a3, 4
	bltu	a2, a6, .LBB16_9
# %bb.5:                                #   in Loop: Header=BB16_2 Depth=1
	mulhu	a2, a3, a4
	srli	a2, a2, 13
	addi	s1, s1, 4
	bltu	a5, a3, .LBB16_2
# %bb.6:
	addi	s1, s1, -3
	j	.LBB16_9
.LBB16_7:
	addi	s1, s1, -2
	j	.LBB16_9
.LBB16_8:
	addi	s1, s1, -1
.LBB16_9:
	srli	s4, a1, 31
	add	s1, s1, s4
	addi	s3, s2, 8
	li	a0, 16
	sw	s3, 0(s2)
	bltu	s1, a0, .LBB16_14
# %bb.10:
	bltz	s1, .LBB16_28
# %bb.11:
	addi	a0, s1, 1
	bltz	a0, .LBB16_26
# %bb.12:
.Ltmp259:
	call	_Znwj
.Ltmp260:
# %bb.13:
	mv	s3, a0
	sw	a0, 0(s2)
	sw	s1, 8(s2)
	j	.LBB16_17
.LBB16_14:
	beqz	s1, .LBB16_18
# %bb.15:
	li	a0, 1
	bne	s1, a0, .LBB16_17
# %bb.16:
	li	a0, 45
	sb	a0, 0(s3)
	j	.LBB16_18
.LBB16_17:
	li	a1, 45
	mv	a0, s3
	mv	a2, s1
	call	memset
.LBB16_18:
	sw	s1, 4(s2)
	add	s3, s3, s1
	sb	zero, 0(s3)
	lw	a6, 0(s2)
	li	a7, 100
	bltu	s0, a7, .LBB16_21
# %bb.19:
	add	a2, s1, a6
	addi	a2, a2, -1
	lui	a3, 335544
	addi	a4, a3, 1311
	lui	a3, %hi(.L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits)
	addi	a5, a3, %lo(.L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits)
	li	s1, 624
.LBB16_20:                              # =>This Inner Loop Header: Depth=1
	mulhu	a3, s0, a4
	srli	a3, a3, 5
	mul	a0, a3, a7
	sub	a0, s0, a0
	slli	a0, a0, 1
	add	a0, a0, a5
	lbu	a1, 1(a0)
	sb	a1, 0(a2)
	lbu	a0, 0(a0)
	sb	a0, -1(a2)
	srli	a0, s0, 4
	addi	a2, a2, -2
	mv	s0, a3
	bltu	s1, a0, .LBB16_20
	j	.LBB16_22
.LBB16_21:
	mv	a3, s0
.LBB16_22:
	li	a1, 10
	add	a0, a6, s4
	bltu	a3, a1, .LBB16_24
# %bb.23:
	slli	a3, a3, 1
	lui	a1, %hi(.L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits)
	addi	a1, a1, %lo(.L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits)
	add	a1, a1, a3
	lbu	a2, 1(a1)
	sb	a2, 1(a0)
	lbu	a1, 0(a1)
	j	.LBB16_25
.LBB16_24:
	ori	a1, a3, 48
.LBB16_25:
	sb	a1, 0(a0)
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB16_26:
.Ltmp261:
	call	_ZSt17__throw_bad_allocv
.Ltmp262:
# %bb.27:
.LBB16_28:
.Ltmp263:
	lui	a0, %hi(.L.str.8)
	addi	a0, a0, %lo(.L.str.8)
	call	_ZSt20__throw_length_errorPKc
.Ltmp264:
# %bb.29:
.LBB16_30:
.Ltmp265:
	call	__clang_call_terminate
.Lfunc_end16:
	.size	_ZNSt7__cxx119to_stringEi, .Lfunc_end16-_ZNSt7__cxx119to_stringEi
	.cfi_endproc
	.section	.gcc_except_table._ZNSt7__cxx119to_stringEi,"aG",@progbits,_ZNSt7__cxx119to_stringEi,comdat
	.p2align	2, 0x0
GCC_except_table16:
.Lexception5:
	.byte	255                             # @LPStart Encoding = omit
	.byte	155                             # @TType Encoding = indirect pcrel sdata4
	.uleb128 .Lttbase3-.Lttbaseref3
.Lttbaseref3:
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end5-.Lcst_begin5
.Lcst_begin5:
	.word	.Ltmp259-.Lfunc_begin5          # >> Call Site 1 <<
	.word	.Ltmp260-.Ltmp259               #   Call between .Ltmp259 and .Ltmp260
	.word	.Ltmp265-.Lfunc_begin5          #     jumps to .Ltmp265
	.byte	1                               #   On action: 1
	.word	.Ltmp260-.Lfunc_begin5          # >> Call Site 2 <<
	.word	.Ltmp261-.Ltmp260               #   Call between .Ltmp260 and .Ltmp261
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp261-.Lfunc_begin5          # >> Call Site 3 <<
	.word	.Ltmp264-.Ltmp261               #   Call between .Ltmp261 and .Ltmp264
	.word	.Ltmp265-.Lfunc_begin5          #     jumps to .Ltmp265
	.byte	1                               #   On action: 1
.Lcst_end5:
	.byte	1                               # >> Action Record 1 <<
                                        #   Catch TypeInfo 1
	.byte	0                               #   No further actions
	.p2align	2, 0x0
                                        # >> Catch TypeInfos <<
	.word	0                               # TypeInfo 1
.Lttbase3:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEjjPKcj,"axG",@progbits,_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEjjPKcj,comdat
	.weak	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEjjPKcj # -- Begin function _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEjjPKcj
	.p2align	1
	.type	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEjjPKcj,@function
_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEjjPKcj: # @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEjjPKcj
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -48
	.cfi_def_cfa_offset 48
	sw	ra, 44(sp)                      # 4-byte Folded Spill
	sw	s0, 40(sp)                      # 4-byte Folded Spill
	sw	s1, 36(sp)                      # 4-byte Folded Spill
	sw	s2, 32(sp)                      # 4-byte Folded Spill
	sw	s3, 28(sp)                      # 4-byte Folded Spill
	sw	s4, 24(sp)                      # 4-byte Folded Spill
	sw	s5, 20(sp)                      # 4-byte Folded Spill
	sw	s6, 16(sp)                      # 4-byte Folded Spill
	sw	s7, 12(sp)                      # 4-byte Folded Spill
	sw	s8, 8(sp)                       # 4-byte Folded Spill
	sw	s9, 4(sp)                       # 4-byte Folded Spill
	sw	s10, 0(sp)                      # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	.cfi_offset s4, -24
	.cfi_offset s5, -28
	.cfi_offset s6, -32
	.cfi_offset s7, -36
	.cfi_offset s8, -40
	.cfi_offset s9, -44
	.cfi_offset s10, -48
	mv	s7, a0
	lw	s9, 4(a0)
	lw	s4, 0(a0)
	mv	s3, a4
	mv	s5, a3
	mv	s2, a2
	mv	s10, a1
	sub	s0, a4, a2
	addi	s8, a0, 8
	add	s0, s0, s9
	bne	s4, s8, .LBB17_2
# %bb.1:
	li	a0, 15
	j	.LBB17_3
.LBB17_2:
	lw	a0, 8(s7)
.LBB17_3:
	bltz	s0, .LBB17_29
# %bb.4:
	bgeu	a0, s0, .LBB17_10
# %bb.5:
	slli	a0, a0, 1
	lui	a2, 524288
	addi	a2, a2, -1
	mv	a1, a0
	bltu	a0, a2, .LBB17_7
# %bb.6:
	mv	a1, a2
.LBB17_7:
	bltu	s0, a0, .LBB17_9
# %bb.8:
	mv	a1, s0
.LBB17_9:
	mv	s0, a1
.LBB17_10:
	addi	a0, s0, 1
	bltz	a0, .LBB17_28
# %bb.11:
	call	_Znwj
	mv	s6, a0
	beqz	s10, .LBB17_14
# %bb.12:
	li	a0, 1
	bne	s10, a0, .LBB17_15
# %bb.13:
	lbu	a0, 0(s4)
	sb	a0, 0(s6)
.LBB17_14:
	add	s1, s2, s10
	bnez	s5, .LBB17_16
	j	.LBB17_19
.LBB17_15:
	mv	a0, s6
	mv	a1, s4
	mv	a2, s10
	call	memcpy
	add	s1, s2, s10
	beqz	s5, .LBB17_19
.LBB17_16:
	beqz	s3, .LBB17_19
# %bb.17:
	li	a1, 1
	add	a0, s6, s10
	bne	s3, a1, .LBB17_23
# %bb.18:
	lbu	a1, 0(s5)
	sb	a1, 0(a0)
.LBB17_19:
	beq	s9, s1, .LBB17_24
.LBB17_20:
	sub	a2, s9, s1
	beqz	a2, .LBB17_24
# %bb.21:
	add	a0, s6, s10
	add	a0, a0, s3
	add	a1, s4, s10
	li	a3, 1
	add	a1, a1, s2
	bne	a2, a3, .LBB17_27
# %bb.22:
	lbu	a1, 0(a1)
	sb	a1, 0(a0)
	bne	s4, s8, .LBB17_25
	j	.LBB17_26
.LBB17_23:
	mv	a1, s5
	mv	a2, s3
	call	memcpy
	bne	s9, s1, .LBB17_20
.LBB17_24:
	beq	s4, s8, .LBB17_26
.LBB17_25:
	mv	a0, s4
	call	_ZdlPv
.LBB17_26:
	sw	s6, 0(s7)
	sw	s0, 8(s7)
	lw	ra, 44(sp)                      # 4-byte Folded Reload
	lw	s0, 40(sp)                      # 4-byte Folded Reload
	lw	s1, 36(sp)                      # 4-byte Folded Reload
	lw	s2, 32(sp)                      # 4-byte Folded Reload
	lw	s3, 28(sp)                      # 4-byte Folded Reload
	lw	s4, 24(sp)                      # 4-byte Folded Reload
	lw	s5, 20(sp)                      # 4-byte Folded Reload
	lw	s6, 16(sp)                      # 4-byte Folded Reload
	lw	s7, 12(sp)                      # 4-byte Folded Reload
	lw	s8, 8(sp)                       # 4-byte Folded Reload
	lw	s9, 4(sp)                       # 4-byte Folded Reload
	lw	s10, 0(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 48
	ret
.LBB17_27:
	call	memcpy
	bne	s4, s8, .LBB17_25
	j	.LBB17_26
.LBB17_28:
	call	_ZSt17__throw_bad_allocv
.LBB17_29:
	lui	a0, %hi(.L.str.8)
	addi	a0, a0, %lo(.L.str.8)
	call	_ZSt20__throw_length_errorPKc
.Lfunc_end17:
	.size	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEjjPKcj, .Lfunc_end17-_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEjjPKcj
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEjjPKcj,"axG",@progbits,_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEjjPKcj,comdat
	.weak	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEjjPKcj # -- Begin function _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEjjPKcj
	.p2align	1
	.type	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEjjPKcj,@function
_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEjjPKcj: # @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEjjPKcj
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -32
	.cfi_def_cfa_offset 32
	sw	ra, 28(sp)                      # 4-byte Folded Spill
	sw	s0, 24(sp)                      # 4-byte Folded Spill
	sw	s1, 20(sp)                      # 4-byte Folded Spill
	sw	s2, 16(sp)                      # 4-byte Folded Spill
	sw	s3, 12(sp)                      # 4-byte Folded Spill
	sw	s4, 8(sp)                       # 4-byte Folded Spill
	sw	s5, 4(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	.cfi_offset s4, -24
	.cfi_offset s5, -28
	mv	s5, a0
	lw	a0, 4(a0)
	lui	a5, 524288
	addi	a5, a5, -1
	add	a5, a5, a2
	sub	a5, a5, a0
	bltu	a5, a4, .LBB18_19
# %bb.1:
	lw	a5, 0(s5)
	sub	s3, a4, a2
	addi	s0, s5, 8
	add	s3, s3, a0
	bne	a5, s0, .LBB18_13
# %bb.2:
	li	s1, 15
	bltu	s1, s3, .LBB18_14
.LBB18_3:
	add	s2, a5, a1
	add	a1, a1, a2
	sub	a6, a0, a1
	bltu	a3, a5, .LBB18_5
# %bb.4:
	add	a5, a5, a0
	bgeu	a5, a3, .LBB18_18
.LBB18_5:
	beq	a4, a2, .LBB18_10
# %bb.6:
	beq	a0, a1, .LBB18_10
# %bb.7:
	beqz	a6, .LBB18_10
# %bb.8:
	add	a0, s2, a4
	li	a5, 1
	add	a1, s2, a2
	bne	a6, a5, .LBB18_17
# %bb.9:
	lbu	a1, 0(a1)
	sb	a1, 0(a0)
.LBB18_10:
	beqz	a4, .LBB18_16
.LBB18_11:
	li	a0, 1
	bne	a4, a0, .LBB18_15
# %bb.12:
	lbu	a0, 0(a3)
	sb	a0, 0(s2)
	j	.LBB18_16
.LBB18_13:
	lw	s1, 8(s5)
	bgeu	s1, s3, .LBB18_3
.LBB18_14:
	mv	a0, s5
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEjjPKcj
	j	.LBB18_16
.LBB18_15:
	mv	a0, s2
	mv	a1, a3
	mv	a2, a4
	call	memcpy
.LBB18_16:
	lw	a0, 0(s5)
	sw	s3, 4(s5)
	add	a0, a0, s3
	sb	zero, 0(a0)
	mv	a0, s5
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	lw	s5, 4(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB18_17:
	mv	a2, a6
	mv	s4, a4
	mv	s1, a3
	call	memmove
	mv	a3, s1
	mv	a4, s4
	bnez	s4, .LBB18_11
	j	.LBB18_16
.LBB18_18:
	mv	a0, s5
	mv	a1, s2
	mv	a5, a6
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE15_M_replace_coldEPcjPKcjj
	j	.LBB18_16
.LBB18_19:
	lui	a0, %hi(.L.str.13)
	addi	a0, a0, %lo(.L.str.13)
	call	_ZSt20__throw_length_errorPKc
.Lfunc_end18:
	.size	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEjjPKcj, .Lfunc_end18-_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEjjPKcj
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSt11_Deque_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_initialize_mapEj,"axG",@progbits,_ZNSt11_Deque_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_initialize_mapEj,comdat
	.weak	_ZNSt11_Deque_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_initialize_mapEj # -- Begin function _ZNSt11_Deque_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_initialize_mapEj
	.p2align	1
	.type	_ZNSt11_Deque_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_initialize_mapEj,@function
_ZNSt11_Deque_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_initialize_mapEj: # @_ZNSt11_Deque_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_initialize_mapEj
.Lfunc_begin6:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception6
# %bb.0:
	addi	sp, sp, -32
	.cfi_def_cfa_offset 32
	sw	ra, 28(sp)                      # 4-byte Folded Spill
	sw	s0, 24(sp)                      # 4-byte Folded Spill
	sw	s1, 20(sp)                      # 4-byte Folded Spill
	sw	s2, 16(sp)                      # 4-byte Folded Spill
	sw	s3, 12(sp)                      # 4-byte Folded Spill
	sw	s4, 8(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	.cfi_offset s4, -24
	mv	s2, a1
	mv	s0, a0
	lui	a0, 549254
	addi	a0, a0, 391
	mulhu	a0, a1, a0
	sub	a1, a1, a0
	srli	a1, a1, 1
	add	a0, a0, a1
	srli	s3, a0, 4
	li	a1, 5
	addi	s4, s3, 1
	mv	a0, s3
	bltu	a1, s3, .LBB19_2
# %bb.1:
	li	a0, 5
.LBB19_2:
	addi	s1, a0, 3
	sw	s1, 4(s0)
	slli	a0, s1, 2
	call	_Znwj
	sw	a0, 0(s0)
	sub	a1, s1, s4
	slli	a1, a1, 1
	andi	a1, a1, -4
	add	s1, a0, a1
	slli	a2, s4, 2
	add	a2, a2, s1
.Ltmp266:
	mv	a0, s0
	mv	a1, s1
	call	_ZNSt11_Deque_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE15_M_create_nodesEPPS5_S9_
.Ltmp267:
# %bb.3:
	lw	a0, 0(s1)
	sw	s1, 20(s0)
	addi	a1, a0, 504
	slli	a2, s3, 2
	add	a2, a2, s1
	lw	a3, 0(a2)
	sw	a1, 16(s0)
	sw	a0, 12(s0)
	sw	a2, 36(s0)
	sw	a3, 28(s0)
	addi	a1, a3, 504
	sw	a1, 32(s0)
	sw	a0, 8(s0)
	li	a0, 21
	mul	a0, s3, a0
	sub	a0, s2, a0
	li	a1, 24
	mul	a0, a0, a1
	add	a0, a0, a3
	sw	a0, 24(s0)
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB19_4:
.Ltmp268:
	call	__cxa_begin_catch
	lw	a0, 0(s0)
	call	_ZdlPv
	sw	zero, 0(s0)
	sw	zero, 4(s0)
.Ltmp269:
	call	__cxa_rethrow
.Ltmp270:
# %bb.5:
.LBB19_6:
.Ltmp271:
	mv	s0, a0
.Ltmp272:
	call	__cxa_end_catch
.Ltmp273:
# %bb.7:
	mv	a0, s0
	call	_Unwind_Resume
.LBB19_8:
.Ltmp274:
	call	__clang_call_terminate
.Lfunc_end19:
	.size	_ZNSt11_Deque_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_initialize_mapEj, .Lfunc_end19-_ZNSt11_Deque_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_initialize_mapEj
	.cfi_endproc
	.section	.gcc_except_table._ZNSt11_Deque_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_initialize_mapEj,"aG",@progbits,_ZNSt11_Deque_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_initialize_mapEj,comdat
	.p2align	2, 0x0
GCC_except_table19:
.Lexception6:
	.byte	255                             # @LPStart Encoding = omit
	.byte	155                             # @TType Encoding = indirect pcrel sdata4
	.uleb128 .Lttbase4-.Lttbaseref4
.Lttbaseref4:
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end6-.Lcst_begin6
.Lcst_begin6:
	.word	.Lfunc_begin6-.Lfunc_begin6     # >> Call Site 1 <<
	.word	.Ltmp266-.Lfunc_begin6          #   Call between .Lfunc_begin6 and .Ltmp266
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp266-.Lfunc_begin6          # >> Call Site 2 <<
	.word	.Ltmp267-.Ltmp266               #   Call between .Ltmp266 and .Ltmp267
	.word	.Ltmp268-.Lfunc_begin6          #     jumps to .Ltmp268
	.byte	1                               #   On action: 1
	.word	.Ltmp267-.Lfunc_begin6          # >> Call Site 3 <<
	.word	.Ltmp269-.Ltmp267               #   Call between .Ltmp267 and .Ltmp269
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp269-.Lfunc_begin6          # >> Call Site 4 <<
	.word	.Ltmp270-.Ltmp269               #   Call between .Ltmp269 and .Ltmp270
	.word	.Ltmp271-.Lfunc_begin6          #     jumps to .Ltmp271
	.byte	0                               #   On action: cleanup
	.word	.Ltmp272-.Lfunc_begin6          # >> Call Site 5 <<
	.word	.Ltmp273-.Ltmp272               #   Call between .Ltmp272 and .Ltmp273
	.word	.Ltmp274-.Lfunc_begin6          #     jumps to .Ltmp274
	.byte	1                               #   On action: 1
	.word	.Ltmp273-.Lfunc_begin6          # >> Call Site 6 <<
	.word	.Lfunc_end19-.Ltmp273           #   Call between .Ltmp273 and .Lfunc_end19
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end6:
	.byte	1                               # >> Action Record 1 <<
                                        #   Catch TypeInfo 1
	.byte	0                               #   No further actions
	.p2align	2, 0x0
                                        # >> Catch TypeInfos <<
	.word	0                               # TypeInfo 1
.Lttbase4:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSt11_Deque_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE15_M_create_nodesEPPS5_S9_,"axG",@progbits,_ZNSt11_Deque_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE15_M_create_nodesEPPS5_S9_,comdat
	.weak	_ZNSt11_Deque_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE15_M_create_nodesEPPS5_S9_ # -- Begin function _ZNSt11_Deque_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE15_M_create_nodesEPPS5_S9_
	.p2align	1
	.type	_ZNSt11_Deque_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE15_M_create_nodesEPPS5_S9_,@function
_ZNSt11_Deque_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE15_M_create_nodesEPPS5_S9_: # @_ZNSt11_Deque_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE15_M_create_nodesEPPS5_S9_
.Lfunc_begin7:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception7
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	sw	s1, 4(sp)                       # 4-byte Folded Spill
	sw	s2, 0(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	bgeu	a1, a2, .LBB20_4
# %bb.1:
	mv	s2, a2
	mv	s1, a1
	mv	s0, a1
.LBB20_2:                               # =>This Inner Loop Header: Depth=1
.Ltmp275:
	li	a0, 504
	call	_Znwj
.Ltmp276:
# %bb.3:                                #   in Loop: Header=BB20_2 Depth=1
	sw	a0, 0(s0)
	addi	s0, s0, 4
	bltu	s0, s2, .LBB20_2
.LBB20_4:
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	lw	s1, 4(sp)                       # 4-byte Folded Reload
	lw	s2, 0(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.LBB20_5:
.Ltmp277:
	call	__cxa_begin_catch
	bgeu	s1, s0, .LBB20_7
.LBB20_6:                               # =>This Inner Loop Header: Depth=1
	lw	a0, 0(s1)
	call	_ZdlPv
	addi	s1, s1, 4
	bltu	s1, s0, .LBB20_6
.LBB20_7:
.Ltmp278:
	call	__cxa_rethrow
.Ltmp279:
# %bb.8:
.LBB20_9:
.Ltmp280:
	mv	s0, a0
.Ltmp281:
	call	__cxa_end_catch
.Ltmp282:
# %bb.10:
	mv	a0, s0
	call	_Unwind_Resume
.LBB20_11:
.Ltmp283:
	call	__clang_call_terminate
.Lfunc_end20:
	.size	_ZNSt11_Deque_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE15_M_create_nodesEPPS5_S9_, .Lfunc_end20-_ZNSt11_Deque_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE15_M_create_nodesEPPS5_S9_
	.cfi_endproc
	.section	.gcc_except_table._ZNSt11_Deque_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE15_M_create_nodesEPPS5_S9_,"aG",@progbits,_ZNSt11_Deque_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE15_M_create_nodesEPPS5_S9_,comdat
	.p2align	2, 0x0
GCC_except_table20:
.Lexception7:
	.byte	255                             # @LPStart Encoding = omit
	.byte	155                             # @TType Encoding = indirect pcrel sdata4
	.uleb128 .Lttbase5-.Lttbaseref5
.Lttbaseref5:
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end7-.Lcst_begin7
.Lcst_begin7:
	.word	.Ltmp275-.Lfunc_begin7          # >> Call Site 1 <<
	.word	.Ltmp276-.Ltmp275               #   Call between .Ltmp275 and .Ltmp276
	.word	.Ltmp277-.Lfunc_begin7          #     jumps to .Ltmp277
	.byte	1                               #   On action: 1
	.word	.Ltmp276-.Lfunc_begin7          # >> Call Site 2 <<
	.word	.Ltmp278-.Ltmp276               #   Call between .Ltmp276 and .Ltmp278
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp278-.Lfunc_begin7          # >> Call Site 3 <<
	.word	.Ltmp279-.Ltmp278               #   Call between .Ltmp278 and .Ltmp279
	.word	.Ltmp280-.Lfunc_begin7          #     jumps to .Ltmp280
	.byte	0                               #   On action: cleanup
	.word	.Ltmp281-.Lfunc_begin7          # >> Call Site 4 <<
	.word	.Ltmp282-.Ltmp281               #   Call between .Ltmp281 and .Ltmp282
	.word	.Ltmp283-.Lfunc_begin7          #     jumps to .Ltmp283
	.byte	1                               #   On action: 1
	.word	.Ltmp282-.Lfunc_begin7          # >> Call Site 5 <<
	.word	.Lfunc_end20-.Ltmp282           #   Call between .Ltmp282 and .Lfunc_end20
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end7:
	.byte	1                               # >> Action Record 1 <<
                                        #   Catch TypeInfo 1
	.byte	0                               #   No further actions
	.p2align	2, 0x0
                                        # >> Catch TypeInfos <<
	.word	0                               # TypeInfo 1
.Lttbase5:
	.p2align	2, 0x0
                                        # -- End function
	.text
	.p2align	1                               # -- Begin function _ZSt12construct_atISt7jthreadJZ4mainE3$_2EEDTgsnwcvPvLi0E_T_pispclsr3stdE7declvalIT0_EEEEPS3_DpOS4_
	.type	_ZSt12construct_atISt7jthreadJZ4mainE3$_2EEDTgsnwcvPvLi0E_T_pispclsr3stdE7declvalIT0_EEEEPS3_DpOS4_,@function
_ZSt12construct_atISt7jthreadJZ4mainE3$_2EEDTgsnwcvPvLi0E_T_pispclsr3stdE7declvalIT0_EEEEPS3_DpOS4_: # @"_ZSt12construct_atISt7jthreadJZ4mainE3$_2EEDTgsnwcvPvLi0E_T_pispclsr3stdE7declvalIT0_EEEEPS3_DpOS4_"
.Lfunc_begin8:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception8
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	sw	s1, 4(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	mv	s1, a1
	mv	s0, a0
	li	a0, 16
	call	_Znwj
	li	a1, 1
	sw	a1, 0(a0)
	li	a1, 4
	sw	a1, 4(a0)
	sw	zero, 8(a0)
	sw	zero, 12(a0)
	sw	a0, 0(s0)
	sw	zero, 4(s0)
.Ltmp284:
	li	a0, 28
	call	_Znwj
.Ltmp285:
# %bb.1:
	lui	a1, %hi(_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_2EEEEEE+8)
	addi	a1, a1, %lo(_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_2EEEEEE+8)
	lw	a2, 0(s1)
	lw	a3, 4(s1)
	sw	a1, 0(a0)
	lw	a1, 8(s1)
	sw	a2, 4(a0)
	sw	a3, 8(a0)
	lw	a2, 12(s1)
	sw	a1, 12(a0)
	lw	a1, 16(s1)
	lw	a4, 20(s1)
	sw	a2, 16(a0)
	addi	a3, s0, 4
	sw	a1, 20(a0)
	sw	a4, 24(a0)
	sw	a0, 0(sp)
.Ltmp287:
	lui	a0, %hi(_ZNSt6thread24_M_thread_deps_never_runEv)
	addi	a2, a0, %lo(_ZNSt6thread24_M_thread_deps_never_runEv)
	mv	a1, sp
	mv	a0, a3
	call	_ZNSt6thread15_M_start_threadESt10unique_ptrINS_6_StateESt14default_deleteIS1_EEPFvvE
.Ltmp288:
# %bb.2:
	lw	a0, 0(sp)
	beqz	a0, .LBB21_4
# %bb.3:
	lw	a1, 0(a0)
	lw	a1, 4(a1)
	jalr	a1
.LBB21_4:
	mv	a0, s0
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	lw	s1, 4(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.LBB21_5:
.Ltmp289:
	lw	a1, 0(sp)
	mv	s1, a0
	beqz	a1, .LBB21_8
# %bb.6:
	lw	a0, 0(a1)
	lw	a2, 4(a0)
	mv	a0, a1
	jalr	a2
	j	.LBB21_8
.LBB21_7:
.Ltmp286:
	mv	s1, a0
.LBB21_8:
	mv	a0, s0
	call	_ZNSt11stop_sourceD2Ev
	mv	a0, s1
	call	_Unwind_Resume
.Lfunc_end21:
	.size	_ZSt12construct_atISt7jthreadJZ4mainE3$_2EEDTgsnwcvPvLi0E_T_pispclsr3stdE7declvalIT0_EEEEPS3_DpOS4_, .Lfunc_end21-_ZSt12construct_atISt7jthreadJZ4mainE3$_2EEDTgsnwcvPvLi0E_T_pispclsr3stdE7declvalIT0_EEEEPS3_DpOS4_
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table21:
.Lexception8:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end8-.Lcst_begin8
.Lcst_begin8:
	.word	.Lfunc_begin8-.Lfunc_begin8     # >> Call Site 1 <<
	.word	.Ltmp284-.Lfunc_begin8          #   Call between .Lfunc_begin8 and .Ltmp284
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp284-.Lfunc_begin8          # >> Call Site 2 <<
	.word	.Ltmp285-.Ltmp284               #   Call between .Ltmp284 and .Ltmp285
	.word	.Ltmp286-.Lfunc_begin8          #     jumps to .Ltmp286
	.byte	0                               #   On action: cleanup
	.word	.Ltmp287-.Lfunc_begin8          # >> Call Site 3 <<
	.word	.Ltmp288-.Ltmp287               #   Call between .Ltmp287 and .Ltmp288
	.word	.Ltmp289-.Lfunc_begin8          #     jumps to .Ltmp289
	.byte	0                               #   On action: cleanup
	.word	.Ltmp288-.Lfunc_begin8          # >> Call Site 4 <<
	.word	.Lfunc_end21-.Ltmp288           #   Call between .Ltmp288 and .Lfunc_end21
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end8:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSt11stop_sourceD2Ev,"axG",@progbits,_ZNSt11stop_sourceD2Ev,comdat
	.weak	_ZNSt11stop_sourceD2Ev          # -- Begin function _ZNSt11stop_sourceD2Ev
	.p2align	1
	.type	_ZNSt11stop_sourceD2Ev,@function
_ZNSt11stop_sourceD2Ev:                 # @_ZNSt11stop_sourceD2Ev
# %bb.0:
	lw	a1, 0(a0)
	beqz	a1, .LBB22_4
# %bb.1:
	addi	a1, a1, 4
	li	a2, -4
	amoadd.w.rl	zero, a2, (a1)
	lw	a0, 0(a0)
	beqz	a0, .LBB22_4
# %bb.2:
	li	a1, -1
	amoadd.w.aqrl	a1, a1, (a0)
	li	a2, 1
	bne	a1, a2, .LBB22_4
# %bb.3:
	tail	_ZdlPv
.LBB22_4:
	ret
.Lfunc_end22:
	.size	_ZNSt11stop_sourceD2Ev, .Lfunc_end22-_ZNSt11stop_sourceD2Ev
                                        # -- End function
	.text
	.p2align	1                               # -- Begin function _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_2EEEEED0Ev
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_2EEEEED0Ev,@function
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_2EEEEED0Ev: # @"_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_2EEEEED0Ev"
# %bb.0:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	mv	s0, a0
	call	_ZNSt6thread6_StateD2Ev
	mv	a0, s0
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	tail	_ZdlPv
.Lfunc_end23:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_2EEEEED0Ev, .Lfunc_end23-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_2EEEEED0Ev
                                        # -- End function
	.p2align	1                               # -- Begin function _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_2EEEEE6_M_runEv
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_2EEEEE6_M_runEv,@function
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_2EEEEE6_M_runEv: # @"_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_2EEEEE6_M_runEv"
.Lfunc_begin9:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception9
# %bb.0:
	addi	sp, sp, -64
	.cfi_def_cfa_offset 64
	sw	ra, 60(sp)                      # 4-byte Folded Spill
	sw	s0, 56(sp)                      # 4-byte Folded Spill
	sw	s1, 52(sp)                      # 4-byte Folded Spill
	sw	s2, 48(sp)                      # 4-byte Folded Spill
	sw	s3, 44(sp)                      # 4-byte Folded Spill
	sw	s4, 40(sp)                      # 4-byte Folded Spill
	sw	s5, 36(sp)                      # 4-byte Folded Spill
	sw	s6, 32(sp)                      # 4-byte Folded Spill
	sw	s7, 28(sp)                      # 4-byte Folded Spill
	sw	s8, 24(sp)                      # 4-byte Folded Spill
	sw	s9, 20(sp)                      # 4-byte Folded Spill
	sw	s10, 16(sp)                     # 4-byte Folded Spill
	sw	s11, 12(sp)                     # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	.cfi_offset s4, -24
	.cfi_offset s5, -28
	.cfi_offset s6, -32
	.cfi_offset s7, -36
	.cfi_offset s8, -40
	.cfi_offset s9, -44
	.cfi_offset s10, -48
	.cfi_offset s11, -52
	mv	s5, a0
	lw	a1, 8(a0)
	li	a0, -1
	amoadd.w.rl	a0, a0, (a1)
	li	a2, 1
	bne	a0, a2, .LBB24_5
# %bb.1:
	lui	a0, %hi(_ZZNSt8__detail18__waiter_pool_base6_S_forEPKvE3__w)
	addi	a0, a0, %lo(_ZZNSt8__detail18__waiter_pool_base6_S_forEPKvE3__w)
	slli	a2, a1, 5
	andi	a2, a2, 1920
	add	a0, a0, a2
	addi	a2, a0, 64
	bne	a2, a1, .LBB24_3
# %bb.2:
	li	a2, 1
	amoadd.w.aqrl	zero, a2, (a1)
.LBB24_3:
	fence	rw, rw
	lw	a0, 0(a0)
	fence	r, rw
	beqz	a0, .LBB24_5
# %bb.4:
	lui	a3, 524288
	addi	a3, a3, -1
	li	a0, 422
	li	a2, 1
	call	syscall
.LBB24_5:
	lw	a0, 12(s5)
	mv	a1, a0
	call	_ZSt26__atomic_wait_address_bareIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_EvPKiT_
	call	pthread_self
	mv	s2, a0
	li	s8, 0
	lui	a0, 815351
	addi	s4, a0, -1785
	lui	a0, %hi(_ZZNSt8__detail18__waiter_pool_base6_S_forEPKvE3__w)
	addi	s7, a0, %lo(_ZZNSt8__detail18__waiter_pool_base6_S_forEPKvE3__w)
	lui	a0, 524288
	addi	a0, a0, -1
	sw	a0, 4(sp)                       # 4-byte Folded Spill
	li	s3, 3
	li	s6, 255
	j	.LBB24_7
.LBB24_6:                               #   in Loop: Header=BB24_7 Depth=1
	li	a0, -1
	amoadd.w.rl	zero, a0, (s11)
	addi	s8, s8, 1
	beq	s8, s3, .LBB24_46
.LBB24_7:                               # =>This Loop Header: Depth=1
                                        #     Child Loop BB24_12 Depth 2
                                        #       Child Loop BB24_15 Depth 3
                                        #         Child Loop BB24_49 Depth 4
                                        #         Child Loop BB24_52 Depth 4
                                        #         Child Loop BB24_55 Depth 4
                                        #     Child Loop BB24_25 Depth 2
	lw	a0, 20(s5)
	lw	a1, 4(s5)
	lw	a0, 0(a0)
	lw	a2, 16(s5)
	mul	a0, a0, a1
	amoadd.w.aqrl	zero, a0, (a2)
	lw	s11, 24(s5)
	sw	s2, 8(sp)
.Ltmp290:
	addi	a0, sp, 8
	li	a1, 4
	mv	a2, s4
	call	_ZSt11_Hash_bytesPKvjj
.Ltmp291:
# %bb.8:                                #   in Loop: Header=BB24_7 Depth=1
	lb	s9, 16(s11)
	lw	t4, 0(s11)
	addi	s10, s11, 16
	addi	t1, s9, 2
	slli	a6, s10, 26
	li	a1, 2
	bgeu	t4, a1, .LBB24_11
.LBB24_9:                               #   in Loop: Header=BB24_7 Depth=1
	lw	a0, 12(s11)
	lw	a1, 0(a0)
	addi	a1, a1, 1
	sw	a1, 0(a0)
	lw	a0, 8(s11)
	lw	a1, 0(s11)
	add	a0, a0, a1
	sw	a0, 0(s11)
	sw	zero, 8(s11)
	fence	rw, w
	sb	t1, 16(s11)
	srli	s0, a6, 28
	slli	a0, s0, 7
	add	a0, a0, s7
	addi	a1, a0, 64
	li	a2, 1
	amoadd.w.aqrl	zero, a2, (a1)
	fence	rw, rw
	lw	a0, 0(a0)
	fence	r, rw
	beqz	a0, .LBB24_23
# %bb.10:                               #   in Loop: Header=BB24_7 Depth=1
	li	a0, 422
	li	a2, 1
	lw	a3, 4(sp)                       # 4-byte Folded Reload
	call	syscall
	j	.LBB24_23
.LBB24_11:                              #   in Loop: Header=BB24_7 Depth=1
	li	t5, 0
	andi	t2, s9, 255
	addi	t0, s9, 1
	addi	a1, t4, 1
	srai	a1, a1, 1
	remu	a1, a0, a1
.LBB24_12:                              #   Parent Loop BB24_7 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB24_15 Depth 3
                                        #         Child Loop BB24_49 Depth 4
                                        #         Child Loop BB24_52 Depth 4
                                        #         Child Loop BB24_55 Depth 4
	addi	a7, t4, 1
	andi	t6, t4, 1
	srli	t4, a7, 1
	addi	t3, t4, -1
	j	.LBB24_15
.LBB24_13:                              #   in Loop: Header=BB24_15 Depth=3
	sll	a3, s6, s0
	sll	a4, t2, s0
	andi	a5, t1, 255
	sll	a5, a5, s0
.LBB24_49:                              #   Parent Loop BB24_7 Depth=1
                                        #     Parent Loop BB24_12 Depth=2
                                        #       Parent Loop BB24_15 Depth=3
                                        # =>      This Inner Loop Header: Depth=4
	lr.w.aq	s1, (ra)
	and	s0, s1, a3
	bne	s0, a4, .LBB24_51
# %bb.50:                               #   in Loop: Header=BB24_49 Depth=4
	xor	s0, s1, a5
	and	s0, s0, a3
	xor	s0, s0, s1
	sc.w.rl	s0, s0, (ra)
	bnez	s0, .LBB24_49
.LBB24_51:                              #   in Loop: Header=BB24_15 Depth=3
	and	a3, a3, s1
	beq	a4, a3, .LBB24_21
.LBB24_14:                              #   in Loop: Header=BB24_15 Depth=3
	addi	a1, a1, 1
.LBB24_15:                              #   Parent Loop BB24_7 Depth=1
                                        #     Parent Loop BB24_12 Depth=2
                                        # =>    This Loop Header: Depth=3
                                        #         Child Loop BB24_49 Depth 4
                                        #         Child Loop BB24_52 Depth 4
                                        #         Child Loop BB24_55 Depth 4
	xor	a2, a1, t4
	seqz	a2, a2
	lw	a3, 4(s11)
	addi	a2, a2, -1
	and	a1, a1, a2
	slli	a2, a1, 6
	add	a3, a3, t5
	add	a3, a3, a2
	andi	ra, a3, -4
	slli	s0, a3, 3
	beqz	t6, .LBB24_17
# %bb.16:                               #   in Loop: Header=BB24_15 Depth=3
	beq	a1, t3, .LBB24_13
.LBB24_17:                              #   in Loop: Header=BB24_15 Depth=3
	sll	a5, s6, s0
	sll	a0, t2, s0
	andi	a3, t0, 255
	sll	s1, a3, s0
.LBB24_52:                              #   Parent Loop BB24_7 Depth=1
                                        #     Parent Loop BB24_12 Depth=2
                                        #       Parent Loop BB24_15 Depth=3
                                        # =>      This Inner Loop Header: Depth=4
	lr.w.aq	a4, (ra)
	and	a2, a4, a5
	bne	a2, a0, .LBB24_54
# %bb.53:                               #   in Loop: Header=BB24_52 Depth=4
	xor	a2, a4, s1
	and	a2, a2, a5
	xor	a2, a2, a4
	sc.w.rl	a2, a2, (ra)
	bnez	a2, .LBB24_52
.LBB24_54:                              #   in Loop: Header=BB24_15 Depth=3
	and	a2, a4, a5
	beq	a0, a2, .LBB24_22
# %bb.18:                               #   in Loop: Header=BB24_15 Depth=3
	srl	a0, a4, s0
	andi	a0, a0, 255
	bne	a0, a3, .LBB24_14
# %bb.19:                               #   in Loop: Header=BB24_15 Depth=3
	andi	a0, t1, 255
	sll	a0, a0, s0
.LBB24_55:                              #   Parent Loop BB24_7 Depth=1
                                        #     Parent Loop BB24_12 Depth=2
                                        #       Parent Loop BB24_15 Depth=3
                                        # =>      This Inner Loop Header: Depth=4
	lr.w.aq	a2, (ra)
	and	a3, a2, a5
	bne	a3, s1, .LBB24_14
# %bb.56:                               #   in Loop: Header=BB24_55 Depth=4
	xor	a3, a2, a0
	and	a3, a3, a5
	xor	a3, a3, a2
	sc.w.rl	a3, a3, (ra)
	bnez	a3, .LBB24_55
# %bb.57:                               #   in Loop: Header=BB24_12 Depth=2
# %bb.20:                               #   in Loop: Header=BB24_12 Depth=2
	mv	t3, a1
.LBB24_21:                              #   in Loop: Header=BB24_12 Depth=2
	srli	a1, t3, 1
	addi	t5, t5, 1
	bltu	s3, a7, .LBB24_12
	j	.LBB24_9
.LBB24_22:                              #   in Loop: Header=BB24_7 Depth=1
	srli	s0, a6, 28
.LBB24_23:                              #   in Loop: Header=BB24_7 Depth=1
	slli	s0, s0, 7
	add	s11, s7, s0
	li	a0, 1
	amoadd.w.aqrl	zero, a0, (s11)
	addi	s1, s11, 64
	j	.LBB24_25
.LBB24_24:                              #   in Loop: Header=BB24_25 Depth=2
	lb	a0, 0(s10)
	fence	r, rw
	bne	a0, s9, .LBB24_6
.LBB24_25:                              #   Parent Loop BB24_7 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	lw	s0, 0(s1)
	fence	r, rw
	lb	a0, 0(s10)
	fence	r, rw
	bne	a0, s9, .LBB24_6
# %bb.26:                               #   in Loop: Header=BB24_25 Depth=2
	call	sched_yield
	lb	a0, 0(s10)
	fence	r, rw
	bne	a0, s9, .LBB24_6
# %bb.27:                               #   in Loop: Header=BB24_25 Depth=2
	call	sched_yield
	lb	a0, 0(s10)
	fence	r, rw
	bne	a0, s9, .LBB24_6
# %bb.28:                               #   in Loop: Header=BB24_25 Depth=2
	call	sched_yield
	lb	a0, 0(s10)
	fence	r, rw
	bne	a0, s9, .LBB24_6
# %bb.29:                               #   in Loop: Header=BB24_25 Depth=2
	call	sched_yield
	lb	a0, 0(s10)
	fence	r, rw
	bne	a0, s9, .LBB24_6
# %bb.30:                               #   in Loop: Header=BB24_25 Depth=2
	call	sched_yield
	lb	a0, 0(s10)
	fence	r, rw
	bne	a0, s9, .LBB24_6
# %bb.31:                               #   in Loop: Header=BB24_25 Depth=2
	call	sched_yield
	lb	a0, 0(s10)
	fence	r, rw
	bne	a0, s9, .LBB24_6
# %bb.32:                               #   in Loop: Header=BB24_25 Depth=2
	call	sched_yield
	lb	a0, 0(s10)
	fence	r, rw
	bne	a0, s9, .LBB24_6
# %bb.33:                               #   in Loop: Header=BB24_25 Depth=2
	call	sched_yield
	lb	a0, 0(s10)
	fence	r, rw
	bne	a0, s9, .LBB24_6
# %bb.34:                               #   in Loop: Header=BB24_25 Depth=2
	call	sched_yield
	lb	a0, 0(s10)
	fence	r, rw
	bne	a0, s9, .LBB24_6
# %bb.35:                               #   in Loop: Header=BB24_25 Depth=2
	call	sched_yield
	lb	a0, 0(s10)
	fence	r, rw
	bne	a0, s9, .LBB24_6
# %bb.36:                               #   in Loop: Header=BB24_25 Depth=2
	call	sched_yield
	lb	a0, 0(s10)
	fence	r, rw
	bne	a0, s9, .LBB24_6
# %bb.37:                               #   in Loop: Header=BB24_25 Depth=2
	call	sched_yield
	lb	a0, 0(s10)
	fence	r, rw
	bne	a0, s9, .LBB24_6
# %bb.38:                               #   in Loop: Header=BB24_25 Depth=2
	call	sched_yield
	lb	a0, 0(s10)
	fence	r, rw
	bne	a0, s9, .LBB24_6
# %bb.39:                               #   in Loop: Header=BB24_25 Depth=2
	call	sched_yield
	lb	a0, 0(s10)
	fence	r, rw
	bne	a0, s9, .LBB24_6
# %bb.40:                               #   in Loop: Header=BB24_25 Depth=2
	call	sched_yield
	lb	a0, 0(s10)
	fence	r, rw
	bne	a0, s9, .LBB24_6
# %bb.41:                               #   in Loop: Header=BB24_25 Depth=2
	call	sched_yield
	li	a0, 422
	mv	a1, s1
	li	a2, 0
	mv	a3, s0
	li	a4, 0
	call	syscall
	beqz	a0, .LBB24_24
# %bb.42:                               #   in Loop: Header=BB24_25 Depth=2
	call	__errno_location
	lw	a0, 0(a0)
	li	a1, 4
	beq	a0, a1, .LBB24_24
# %bb.43:                               #   in Loop: Header=BB24_25 Depth=2
	li	a1, 11
	beq	a0, a1, .LBB24_24
# %bb.44:
.Ltmp293:
	call	_ZSt20__throw_system_errori
.Ltmp294:
# %bb.45:
.LBB24_46:
	lw	ra, 60(sp)                      # 4-byte Folded Reload
	lw	s0, 56(sp)                      # 4-byte Folded Reload
	lw	s1, 52(sp)                      # 4-byte Folded Reload
	lw	s2, 48(sp)                      # 4-byte Folded Reload
	lw	s3, 44(sp)                      # 4-byte Folded Reload
	lw	s4, 40(sp)                      # 4-byte Folded Reload
	lw	s5, 36(sp)                      # 4-byte Folded Reload
	lw	s6, 32(sp)                      # 4-byte Folded Reload
	lw	s7, 28(sp)                      # 4-byte Folded Reload
	lw	s8, 24(sp)                      # 4-byte Folded Reload
	lw	s9, 20(sp)                      # 4-byte Folded Reload
	lw	s10, 16(sp)                     # 4-byte Folded Reload
	lw	s11, 12(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 64
	ret
.LBB24_47:
.Ltmp295:
	call	__clang_call_terminate
.LBB24_48:
.Ltmp292:
	call	__clang_call_terminate
.Lfunc_end24:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_2EEEEE6_M_runEv, .Lfunc_end24-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_2EEEEE6_M_runEv
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table24:
.Lexception9:
	.byte	255                             # @LPStart Encoding = omit
	.byte	155                             # @TType Encoding = indirect pcrel sdata4
	.uleb128 .Lttbase6-.Lttbaseref6
.Lttbaseref6:
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end9-.Lcst_begin9
.Lcst_begin9:
	.word	.Ltmp290-.Lfunc_begin9          # >> Call Site 1 <<
	.word	.Ltmp291-.Ltmp290               #   Call between .Ltmp290 and .Ltmp291
	.word	.Ltmp292-.Lfunc_begin9          #     jumps to .Ltmp292
	.byte	1                               #   On action: 1
	.word	.Ltmp293-.Lfunc_begin9          # >> Call Site 2 <<
	.word	.Ltmp294-.Ltmp293               #   Call between .Ltmp293 and .Ltmp294
	.word	.Ltmp295-.Lfunc_begin9          #     jumps to .Ltmp295
	.byte	1                               #   On action: 1
.Lcst_end9:
	.byte	1                               # >> Action Record 1 <<
                                        #   Catch TypeInfo 1
	.byte	0                               #   No further actions
	.p2align	2, 0x0
                                        # >> Catch TypeInfos <<
	.word	0                               # TypeInfo 1
.Lttbase6:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZSt26__atomic_wait_address_bareIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_EvPKiT_,"axG",@progbits,_ZSt26__atomic_wait_address_bareIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_EvPKiT_,comdat
	.weak	_ZSt26__atomic_wait_address_bareIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_EvPKiT_ # -- Begin function _ZSt26__atomic_wait_address_bareIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_EvPKiT_
	.p2align	1
	.type	_ZSt26__atomic_wait_address_bareIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_EvPKiT_,@function
_ZSt26__atomic_wait_address_bareIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_EvPKiT_: # @_ZSt26__atomic_wait_address_bareIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_EvPKiT_
.Lfunc_begin10:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception10
# %bb.0:
	addi	sp, sp, -32
	.cfi_def_cfa_offset 32
	sw	ra, 28(sp)                      # 4-byte Folded Spill
	sw	s0, 24(sp)                      # 4-byte Folded Spill
	sw	s1, 20(sp)                      # 4-byte Folded Spill
	sw	s2, 16(sp)                      # 4-byte Folded Spill
	sw	s3, 12(sp)                      # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	mv	s0, a1
	mv	s1, a0
	addi	a2, sp, 8
	call	_ZNSt8__detail13__waiter_baseINS_13__waiter_poolEE10_S_do_spinIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_NS_21__default_spin_policyEEEbPKiT_RiT0_
	bnez	a0, .LBB25_8
# %bb.1:
	li	s2, 4
	li	s3, 11
	j	.LBB25_3
.LBB25_2:                               #   in Loop: Header=BB25_3 Depth=1
	addi	a2, sp, 8
	mv	a0, s1
	mv	a1, s0
	call	_ZNSt8__detail13__waiter_baseINS_13__waiter_poolEE10_S_do_spinIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_NS_21__default_spin_policyEEEbPKiT_RiT0_
	bnez	a0, .LBB25_8
.LBB25_3:                               # =>This Loop Header: Depth=1
                                        #     Child Loop BB25_12 Depth 2
	lw	a3, 8(sp)
	li	a0, 422
	mv	a1, s1
	li	a2, 0
	li	a4, 0
	call	syscall
	beqz	a0, .LBB25_6
# %bb.4:                                #   in Loop: Header=BB25_3 Depth=1
	call	__errno_location
	lw	a0, 0(a0)
	beq	a0, s2, .LBB25_6
# %bb.5:                                #   in Loop: Header=BB25_3 Depth=1
	bne	a0, s3, .LBB25_9
.LBB25_6:                               #   in Loop: Header=BB25_3 Depth=1
	lw	a0, 0(s0)
	fence	r, rw
	beqz	a0, .LBB25_2
# %bb.7:                                #   in Loop: Header=BB25_3 Depth=1
	addi	a1, a0, -1
.LBB25_12:                              #   Parent Loop BB25_3 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	lr.w.aq	a2, (s0)
	bne	a2, a0, .LBB25_2
# %bb.13:                               #   in Loop: Header=BB25_12 Depth=2
	sc.w	a3, a1, (s0)
	bnez	a3, .LBB25_12
# %bb.14:
.LBB25_8:
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB25_9:
.Ltmp296:
	call	_ZSt20__throw_system_errori
.Ltmp297:
# %bb.10:
.LBB25_11:
.Ltmp298:
	call	__clang_call_terminate
.Lfunc_end25:
	.size	_ZSt26__atomic_wait_address_bareIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_EvPKiT_, .Lfunc_end25-_ZSt26__atomic_wait_address_bareIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_EvPKiT_
	.cfi_endproc
	.section	.gcc_except_table._ZSt26__atomic_wait_address_bareIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_EvPKiT_,"aG",@progbits,_ZSt26__atomic_wait_address_bareIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_EvPKiT_,comdat
	.p2align	2, 0x0
GCC_except_table25:
.Lexception10:
	.byte	255                             # @LPStart Encoding = omit
	.byte	155                             # @TType Encoding = indirect pcrel sdata4
	.uleb128 .Lttbase7-.Lttbaseref7
.Lttbaseref7:
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end10-.Lcst_begin10
.Lcst_begin10:
	.word	.Ltmp296-.Lfunc_begin10         # >> Call Site 1 <<
	.word	.Ltmp297-.Ltmp296               #   Call between .Ltmp296 and .Ltmp297
	.word	.Ltmp298-.Lfunc_begin10         #     jumps to .Ltmp298
	.byte	1                               #   On action: 1
.Lcst_end10:
	.byte	1                               # >> Action Record 1 <<
                                        #   Catch TypeInfo 1
	.byte	0                               #   No further actions
	.p2align	2, 0x0
                                        # >> Catch TypeInfos <<
	.word	0                               # TypeInfo 1
.Lttbase7:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSt8__detail13__waiter_baseINS_13__waiter_poolEE10_S_do_spinIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_NS_21__default_spin_policyEEEbPKiT_RiT0_,"axG",@progbits,_ZNSt8__detail13__waiter_baseINS_13__waiter_poolEE10_S_do_spinIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_NS_21__default_spin_policyEEEbPKiT_RiT0_,comdat
	.weak	_ZNSt8__detail13__waiter_baseINS_13__waiter_poolEE10_S_do_spinIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_NS_21__default_spin_policyEEEbPKiT_RiT0_ # -- Begin function _ZNSt8__detail13__waiter_baseINS_13__waiter_poolEE10_S_do_spinIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_NS_21__default_spin_policyEEEbPKiT_RiT0_
	.p2align	1
	.type	_ZNSt8__detail13__waiter_baseINS_13__waiter_poolEE10_S_do_spinIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_NS_21__default_spin_policyEEEbPKiT_RiT0_,@function
_ZNSt8__detail13__waiter_baseINS_13__waiter_poolEE10_S_do_spinIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_NS_21__default_spin_policyEEEbPKiT_RiT0_: # @_ZNSt8__detail13__waiter_baseINS_13__waiter_poolEE10_S_do_spinIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_NS_21__default_spin_policyEEEbPKiT_RiT0_
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	lw	a0, 0(a0)
	mv	s0, a1
	fence	r, rw
	sw	a0, 0(a2)
	lw	a1, 0(a1)
	fence	r, rw
	beqz	a1, .LBB26_2
# %bb.1:
	addi	a0, a1, -1
.LBB26_34:                              # =>This Inner Loop Header: Depth=1
	lr.w.aq	a2, (s0)
	bne	a2, a1, .LBB26_36
# %bb.35:                               #   in Loop: Header=BB26_34 Depth=1
	sc.w	a3, a0, (s0)
	bnez	a3, .LBB26_34
.LBB26_36:
	li	a0, 1
	beq	a2, a1, .LBB26_33
.LBB26_2:
	call	sched_yield
	lw	a1, 0(s0)
	fence	r, rw
	beqz	a1, .LBB26_4
# %bb.3:
	addi	a0, a1, -1
.LBB26_37:                              # =>This Inner Loop Header: Depth=1
	lr.w.aq	a2, (s0)
	bne	a2, a1, .LBB26_39
# %bb.38:                               #   in Loop: Header=BB26_37 Depth=1
	sc.w	a3, a0, (s0)
	bnez	a3, .LBB26_37
.LBB26_39:
	li	a0, 1
	beq	a2, a1, .LBB26_33
.LBB26_4:
	call	sched_yield
	lw	a1, 0(s0)
	fence	r, rw
	beqz	a1, .LBB26_6
# %bb.5:
	addi	a0, a1, -1
.LBB26_40:                              # =>This Inner Loop Header: Depth=1
	lr.w.aq	a2, (s0)
	bne	a2, a1, .LBB26_42
# %bb.41:                               #   in Loop: Header=BB26_40 Depth=1
	sc.w	a3, a0, (s0)
	bnez	a3, .LBB26_40
.LBB26_42:
	li	a0, 1
	beq	a2, a1, .LBB26_33
.LBB26_6:
	call	sched_yield
	lw	a1, 0(s0)
	fence	r, rw
	beqz	a1, .LBB26_8
# %bb.7:
	addi	a0, a1, -1
.LBB26_43:                              # =>This Inner Loop Header: Depth=1
	lr.w.aq	a2, (s0)
	bne	a2, a1, .LBB26_45
# %bb.44:                               #   in Loop: Header=BB26_43 Depth=1
	sc.w	a3, a0, (s0)
	bnez	a3, .LBB26_43
.LBB26_45:
	li	a0, 1
	beq	a2, a1, .LBB26_33
.LBB26_8:
	call	sched_yield
	lw	a1, 0(s0)
	fence	r, rw
	beqz	a1, .LBB26_10
# %bb.9:
	addi	a0, a1, -1
.LBB26_46:                              # =>This Inner Loop Header: Depth=1
	lr.w.aq	a2, (s0)
	bne	a2, a1, .LBB26_48
# %bb.47:                               #   in Loop: Header=BB26_46 Depth=1
	sc.w	a3, a0, (s0)
	bnez	a3, .LBB26_46
.LBB26_48:
	li	a0, 1
	beq	a2, a1, .LBB26_33
.LBB26_10:
	call	sched_yield
	lw	a1, 0(s0)
	fence	r, rw
	beqz	a1, .LBB26_12
# %bb.11:
	addi	a0, a1, -1
.LBB26_49:                              # =>This Inner Loop Header: Depth=1
	lr.w.aq	a2, (s0)
	bne	a2, a1, .LBB26_51
# %bb.50:                               #   in Loop: Header=BB26_49 Depth=1
	sc.w	a3, a0, (s0)
	bnez	a3, .LBB26_49
.LBB26_51:
	li	a0, 1
	beq	a2, a1, .LBB26_33
.LBB26_12:
	call	sched_yield
	lw	a1, 0(s0)
	fence	r, rw
	beqz	a1, .LBB26_14
# %bb.13:
	addi	a0, a1, -1
.LBB26_52:                              # =>This Inner Loop Header: Depth=1
	lr.w.aq	a2, (s0)
	bne	a2, a1, .LBB26_54
# %bb.53:                               #   in Loop: Header=BB26_52 Depth=1
	sc.w	a3, a0, (s0)
	bnez	a3, .LBB26_52
.LBB26_54:
	li	a0, 1
	beq	a2, a1, .LBB26_33
.LBB26_14:
	call	sched_yield
	lw	a1, 0(s0)
	fence	r, rw
	beqz	a1, .LBB26_16
# %bb.15:
	addi	a0, a1, -1
.LBB26_55:                              # =>This Inner Loop Header: Depth=1
	lr.w.aq	a2, (s0)
	bne	a2, a1, .LBB26_57
# %bb.56:                               #   in Loop: Header=BB26_55 Depth=1
	sc.w	a3, a0, (s0)
	bnez	a3, .LBB26_55
.LBB26_57:
	li	a0, 1
	beq	a2, a1, .LBB26_33
.LBB26_16:
	call	sched_yield
	lw	a1, 0(s0)
	fence	r, rw
	beqz	a1, .LBB26_18
# %bb.17:
	addi	a0, a1, -1
.LBB26_58:                              # =>This Inner Loop Header: Depth=1
	lr.w.aq	a2, (s0)
	bne	a2, a1, .LBB26_60
# %bb.59:                               #   in Loop: Header=BB26_58 Depth=1
	sc.w	a3, a0, (s0)
	bnez	a3, .LBB26_58
.LBB26_60:
	li	a0, 1
	beq	a2, a1, .LBB26_33
.LBB26_18:
	call	sched_yield
	lw	a1, 0(s0)
	fence	r, rw
	beqz	a1, .LBB26_20
# %bb.19:
	addi	a0, a1, -1
.LBB26_61:                              # =>This Inner Loop Header: Depth=1
	lr.w.aq	a2, (s0)
	bne	a2, a1, .LBB26_63
# %bb.62:                               #   in Loop: Header=BB26_61 Depth=1
	sc.w	a3, a0, (s0)
	bnez	a3, .LBB26_61
.LBB26_63:
	li	a0, 1
	beq	a2, a1, .LBB26_33
.LBB26_20:
	call	sched_yield
	lw	a1, 0(s0)
	fence	r, rw
	beqz	a1, .LBB26_22
# %bb.21:
	addi	a0, a1, -1
.LBB26_64:                              # =>This Inner Loop Header: Depth=1
	lr.w.aq	a2, (s0)
	bne	a2, a1, .LBB26_66
# %bb.65:                               #   in Loop: Header=BB26_64 Depth=1
	sc.w	a3, a0, (s0)
	bnez	a3, .LBB26_64
.LBB26_66:
	li	a0, 1
	beq	a2, a1, .LBB26_33
.LBB26_22:
	call	sched_yield
	lw	a1, 0(s0)
	fence	r, rw
	beqz	a1, .LBB26_24
# %bb.23:
	addi	a0, a1, -1
.LBB26_67:                              # =>This Inner Loop Header: Depth=1
	lr.w.aq	a2, (s0)
	bne	a2, a1, .LBB26_69
# %bb.68:                               #   in Loop: Header=BB26_67 Depth=1
	sc.w	a3, a0, (s0)
	bnez	a3, .LBB26_67
.LBB26_69:
	li	a0, 1
	beq	a2, a1, .LBB26_33
.LBB26_24:
	call	sched_yield
	lw	a1, 0(s0)
	fence	r, rw
	beqz	a1, .LBB26_26
# %bb.25:
	addi	a0, a1, -1
.LBB26_70:                              # =>This Inner Loop Header: Depth=1
	lr.w.aq	a2, (s0)
	bne	a2, a1, .LBB26_72
# %bb.71:                               #   in Loop: Header=BB26_70 Depth=1
	sc.w	a3, a0, (s0)
	bnez	a3, .LBB26_70
.LBB26_72:
	li	a0, 1
	beq	a2, a1, .LBB26_33
.LBB26_26:
	call	sched_yield
	lw	a1, 0(s0)
	fence	r, rw
	beqz	a1, .LBB26_28
# %bb.27:
	addi	a0, a1, -1
.LBB26_73:                              # =>This Inner Loop Header: Depth=1
	lr.w.aq	a2, (s0)
	bne	a2, a1, .LBB26_75
# %bb.74:                               #   in Loop: Header=BB26_73 Depth=1
	sc.w	a3, a0, (s0)
	bnez	a3, .LBB26_73
.LBB26_75:
	li	a0, 1
	beq	a2, a1, .LBB26_33
.LBB26_28:
	call	sched_yield
	lw	a1, 0(s0)
	fence	r, rw
	beqz	a1, .LBB26_30
# %bb.29:
	addi	a0, a1, -1
.LBB26_76:                              # =>This Inner Loop Header: Depth=1
	lr.w.aq	a2, (s0)
	bne	a2, a1, .LBB26_78
# %bb.77:                               #   in Loop: Header=BB26_76 Depth=1
	sc.w	a3, a0, (s0)
	bnez	a3, .LBB26_76
.LBB26_78:
	li	a0, 1
	beq	a2, a1, .LBB26_33
.LBB26_30:
	call	sched_yield
	lw	a1, 0(s0)
	fence	r, rw
	beqz	a1, .LBB26_32
# %bb.31:
	addi	a0, a1, -1
.LBB26_79:                              # =>This Inner Loop Header: Depth=1
	lr.w.aq	a2, (s0)
	bne	a2, a1, .LBB26_81
# %bb.80:                               #   in Loop: Header=BB26_79 Depth=1
	sc.w	a3, a0, (s0)
	bnez	a3, .LBB26_79
.LBB26_81:
	li	a0, 1
	beq	a2, a1, .LBB26_33
.LBB26_32:
	call	sched_yield
	li	a0, 0
.LBB26_33:
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.Lfunc_end26:
	.size	_ZNSt8__detail13__waiter_baseINS_13__waiter_poolEE10_S_do_spinIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_NS_21__default_spin_policyEEEbPKiT_RiT0_, .Lfunc_end26-_ZNSt8__detail13__waiter_baseINS_13__waiter_poolEE10_S_do_spinIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_NS_21__default_spin_policyEEEbPKiT_RiT0_
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSt8__detail8__waiterISt17integral_constantIbLb1EEE10_M_do_waitIZNKSt5latch4waitEvEUlvE_EEvT_,"axG",@progbits,_ZNSt8__detail8__waiterISt17integral_constantIbLb1EEE10_M_do_waitIZNKSt5latch4waitEvEUlvE_EEvT_,comdat
	.weak	_ZNSt8__detail8__waiterISt17integral_constantIbLb1EEE10_M_do_waitIZNKSt5latch4waitEvEUlvE_EEvT_ # -- Begin function _ZNSt8__detail8__waiterISt17integral_constantIbLb1EEE10_M_do_waitIZNKSt5latch4waitEvEUlvE_EEvT_
	.p2align	1
	.type	_ZNSt8__detail8__waiterISt17integral_constantIbLb1EEE10_M_do_waitIZNKSt5latch4waitEvEUlvE_EEvT_,@function
_ZNSt8__detail8__waiterISt17integral_constantIbLb1EEE10_M_do_waitIZNKSt5latch4waitEvEUlvE_EEvT_: # @_ZNSt8__detail8__waiterISt17integral_constantIbLb1EEE10_M_do_waitIZNKSt5latch4waitEvEUlvE_EEvT_
.Lfunc_begin11:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception11
# %bb.0:
	addi	sp, sp, -32
	.cfi_def_cfa_offset 32
	sw	ra, 28(sp)                      # 4-byte Folded Spill
	sw	s0, 24(sp)                      # 4-byte Folded Spill
	sw	s1, 20(sp)                      # 4-byte Folded Spill
	sw	s2, 16(sp)                      # 4-byte Folded Spill
	sw	s3, 12(sp)                      # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	mv	s0, a1
	mv	s1, a0
	li	s2, 4
	li	s3, 11
	j	.LBB27_2
.LBB27_1:                               #   in Loop: Header=BB27_2 Depth=1
	lw	a0, 0(s0)
	fence	r, rw
	beqz	a0, .LBB27_8
.LBB27_2:                               # =>This Inner Loop Header: Depth=1
	lw	a0, 4(s1)
	addi	a2, sp, 8
	mv	a1, s0
	call	_ZNSt8__detail13__waiter_baseINS_13__waiter_poolEE10_S_do_spinIZNKSt5latch4waitEvEUlvE_NS_21__default_spin_policyEEEbPKiT_RiT0_
	bnez	a0, .LBB27_8
# %bb.3:                                #   in Loop: Header=BB27_2 Depth=1
	lw	a1, 4(s1)
	lw	a3, 8(sp)
	li	a0, 422
	li	a2, 0
	li	a4, 0
	call	syscall
	beqz	a0, .LBB27_1
# %bb.4:                                #   in Loop: Header=BB27_2 Depth=1
	call	__errno_location
	lw	a0, 0(a0)
	beq	a0, s2, .LBB27_1
# %bb.5:                                #   in Loop: Header=BB27_2 Depth=1
	beq	a0, s3, .LBB27_1
# %bb.6:
.Ltmp299:
	call	_ZSt20__throw_system_errori
.Ltmp300:
# %bb.7:
.LBB27_8:
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB27_9:
.Ltmp301:
	call	__clang_call_terminate
.Lfunc_end27:
	.size	_ZNSt8__detail8__waiterISt17integral_constantIbLb1EEE10_M_do_waitIZNKSt5latch4waitEvEUlvE_EEvT_, .Lfunc_end27-_ZNSt8__detail8__waiterISt17integral_constantIbLb1EEE10_M_do_waitIZNKSt5latch4waitEvEUlvE_EEvT_
	.cfi_endproc
	.section	.gcc_except_table._ZNSt8__detail8__waiterISt17integral_constantIbLb1EEE10_M_do_waitIZNKSt5latch4waitEvEUlvE_EEvT_,"aG",@progbits,_ZNSt8__detail8__waiterISt17integral_constantIbLb1EEE10_M_do_waitIZNKSt5latch4waitEvEUlvE_EEvT_,comdat
	.p2align	2, 0x0
GCC_except_table27:
.Lexception11:
	.byte	255                             # @LPStart Encoding = omit
	.byte	155                             # @TType Encoding = indirect pcrel sdata4
	.uleb128 .Lttbase8-.Lttbaseref8
.Lttbaseref8:
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end11-.Lcst_begin11
.Lcst_begin11:
	.word	.Ltmp299-.Lfunc_begin11         # >> Call Site 1 <<
	.word	.Ltmp300-.Ltmp299               #   Call between .Ltmp299 and .Ltmp300
	.word	.Ltmp301-.Lfunc_begin11         #     jumps to .Ltmp301
	.byte	1                               #   On action: 1
.Lcst_end11:
	.byte	1                               # >> Action Record 1 <<
                                        #   Catch TypeInfo 1
	.byte	0                               #   No further actions
	.p2align	2, 0x0
                                        # >> Catch TypeInfos <<
	.word	0                               # TypeInfo 1
.Lttbase8:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSt8__detail13__waiter_baseINS_13__waiter_poolEE10_S_do_spinIZNKSt5latch4waitEvEUlvE_NS_21__default_spin_policyEEEbPKiT_RiT0_,"axG",@progbits,_ZNSt8__detail13__waiter_baseINS_13__waiter_poolEE10_S_do_spinIZNKSt5latch4waitEvEUlvE_NS_21__default_spin_policyEEEbPKiT_RiT0_,comdat
	.weak	_ZNSt8__detail13__waiter_baseINS_13__waiter_poolEE10_S_do_spinIZNKSt5latch4waitEvEUlvE_NS_21__default_spin_policyEEEbPKiT_RiT0_ # -- Begin function _ZNSt8__detail13__waiter_baseINS_13__waiter_poolEE10_S_do_spinIZNKSt5latch4waitEvEUlvE_NS_21__default_spin_policyEEEbPKiT_RiT0_
	.p2align	1
	.type	_ZNSt8__detail13__waiter_baseINS_13__waiter_poolEE10_S_do_spinIZNKSt5latch4waitEvEUlvE_NS_21__default_spin_policyEEEbPKiT_RiT0_,@function
_ZNSt8__detail13__waiter_baseINS_13__waiter_poolEE10_S_do_spinIZNKSt5latch4waitEvEUlvE_NS_21__default_spin_policyEEEbPKiT_RiT0_: # @_ZNSt8__detail13__waiter_baseINS_13__waiter_poolEE10_S_do_spinIZNKSt5latch4waitEvEUlvE_NS_21__default_spin_policyEEEbPKiT_RiT0_
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	sw	s1, 4(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	lw	a0, 0(a0)
	fence	r, rw
	sw	a0, 0(a2)
	lw	a0, 0(a1)
	fence	r, rw
	li	s0, 1
	beqz	a0, .LBB28_17
# %bb.1:
	mv	s1, a1
	call	sched_yield
	lw	a0, 0(s1)
	fence	r, rw
	beqz	a0, .LBB28_17
# %bb.2:
	call	sched_yield
	lw	a0, 0(s1)
	fence	r, rw
	beqz	a0, .LBB28_17
# %bb.3:
	call	sched_yield
	lw	a0, 0(s1)
	fence	r, rw
	beqz	a0, .LBB28_17
# %bb.4:
	call	sched_yield
	lw	a0, 0(s1)
	fence	r, rw
	beqz	a0, .LBB28_17
# %bb.5:
	call	sched_yield
	lw	a0, 0(s1)
	fence	r, rw
	beqz	a0, .LBB28_17
# %bb.6:
	call	sched_yield
	lw	a0, 0(s1)
	fence	r, rw
	beqz	a0, .LBB28_17
# %bb.7:
	call	sched_yield
	lw	a0, 0(s1)
	fence	r, rw
	beqz	a0, .LBB28_17
# %bb.8:
	call	sched_yield
	lw	a0, 0(s1)
	fence	r, rw
	beqz	a0, .LBB28_17
# %bb.9:
	call	sched_yield
	lw	a0, 0(s1)
	fence	r, rw
	beqz	a0, .LBB28_17
# %bb.10:
	call	sched_yield
	lw	a0, 0(s1)
	fence	r, rw
	beqz	a0, .LBB28_17
# %bb.11:
	call	sched_yield
	lw	a0, 0(s1)
	fence	r, rw
	beqz	a0, .LBB28_17
# %bb.12:
	call	sched_yield
	lw	a0, 0(s1)
	fence	r, rw
	beqz	a0, .LBB28_17
# %bb.13:
	call	sched_yield
	lw	a0, 0(s1)
	fence	r, rw
	beqz	a0, .LBB28_17
# %bb.14:
	call	sched_yield
	lw	a0, 0(s1)
	fence	r, rw
	beqz	a0, .LBB28_17
# %bb.15:
	call	sched_yield
	lw	a0, 0(s1)
	fence	r, rw
	beqz	a0, .LBB28_17
# %bb.16:
	call	sched_yield
	li	s0, 0
.LBB28_17:
	mv	a0, s0
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	lw	s1, 4(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.Lfunc_end28:
	.size	_ZNSt8__detail13__waiter_baseINS_13__waiter_poolEE10_S_do_spinIZNKSt5latch4waitEvEUlvE_NS_21__default_spin_policyEEEbPKiT_RiT0_, .Lfunc_end28-_ZNSt8__detail13__waiter_baseINS_13__waiter_poolEE10_S_do_spinIZNKSt5latch4waitEvEUlvE_NS_21__default_spin_policyEEEbPKiT_RiT0_
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSt10stop_token13_Stop_state_t15_M_request_stopEv,"axG",@progbits,_ZNSt10stop_token13_Stop_state_t15_M_request_stopEv,comdat
	.weak	_ZNSt10stop_token13_Stop_state_t15_M_request_stopEv # -- Begin function _ZNSt10stop_token13_Stop_state_t15_M_request_stopEv
	.p2align	1
	.type	_ZNSt10stop_token13_Stop_state_t15_M_request_stopEv,@function
_ZNSt10stop_token13_Stop_state_t15_M_request_stopEv: # @_ZNSt10stop_token13_Stop_state_t15_M_request_stopEv
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -48
	.cfi_def_cfa_offset 48
	sw	ra, 44(sp)                      # 4-byte Folded Spill
	sw	s0, 40(sp)                      # 4-byte Folded Spill
	sw	s1, 36(sp)                      # 4-byte Folded Spill
	sw	s2, 32(sp)                      # 4-byte Folded Spill
	sw	s3, 28(sp)                      # 4-byte Folded Spill
	sw	s4, 24(sp)                      # 4-byte Folded Spill
	sw	s5, 20(sp)                      # 4-byte Folded Spill
	sw	s6, 16(sp)                      # 4-byte Folded Spill
	sw	s7, 12(sp)                      # 4-byte Folded Spill
	sw	s8, 8(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	.cfi_offset s4, -24
	.cfi_offset s5, -28
	.cfi_offset s6, -32
	.cfi_offset s7, -36
	.cfi_offset s8, -40
	mv	s0, a0
	lw	a0, 4(a0)
	andi	a1, a0, 1
	fence	r, rw
	bnez	a1, .LBB29_6
# %bb.1:
	addi	s1, s0, 4
	j	.LBB29_3
.LBB29_2:                               #   in Loop: Header=BB29_3 Depth=1
	call	sched_yield
	lw	a0, 4(s0)
	fence	r, rw
	andi	a1, a0, 1
	bnez	a1, .LBB29_6
.LBB29_3:                               # =>This Loop Header: Depth=1
                                        #     Child Loop BB29_24 Depth 2
	andi	a1, a0, 2
	bnez	a1, .LBB29_2
# %bb.4:                                #   in Loop: Header=BB29_3 Depth=1
	ori	a2, a0, 3
.LBB29_24:                              #   Parent Loop BB29_3 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	lr.w.aq	a1, (s1)
	bne	a1, a0, .LBB29_26
# %bb.25:                               #   in Loop: Header=BB29_24 Depth=2
	sc.w.rl	a3, a2, (s1)
	bnez	a3, .LBB29_24
.LBB29_26:                              #   in Loop: Header=BB29_3 Depth=1
	beq	a1, a0, .LBB29_8
# %bb.5:                                #   in Loop: Header=BB29_3 Depth=1
	mv	a0, a1
	andi	a1, a1, 1
	beqz	a1, .LBB29_3
.LBB29_6:
	li	a0, 0
.LBB29_7:
	lw	ra, 44(sp)                      # 4-byte Folded Reload
	lw	s0, 40(sp)                      # 4-byte Folded Reload
	lw	s1, 36(sp)                      # 4-byte Folded Reload
	lw	s2, 32(sp)                      # 4-byte Folded Reload
	lw	s3, 28(sp)                      # 4-byte Folded Reload
	lw	s4, 24(sp)                      # 4-byte Folded Reload
	lw	s5, 20(sp)                      # 4-byte Folded Reload
	lw	s6, 16(sp)                      # 4-byte Folded Reload
	lw	s7, 12(sp)                      # 4-byte Folded Reload
	lw	s8, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 48
	ret
.LBB29_8:
	call	pthread_self
	lw	s3, 8(s0)
	sw	a0, 12(s0)
	beqz	s3, .LBB29_22
# %bb.9:
	li	s4, -2
	addi	s5, sp, 7
	lui	s6, %hi(__libc_single_threaded)
	li	s7, 1
	lui	s2, 524288
	addi	s2, s2, -1
	j	.LBB29_11
.LBB29_10:                              #   in Loop: Header=BB29_11 Depth=1
	lw	s3, 8(s0)
	beqz	s3, .LBB29_22
.LBB29_11:                              # =>This Loop Header: Depth=1
                                        #     Child Loop BB29_19 Depth 2
                                        #       Child Loop BB29_20 Depth 3
                                        #         Child Loop BB29_27 Depth 4
	lw	s8, 8(s3)
	sw	s8, 8(s0)
	beqz	s8, .LBB29_13
# %bb.12:                               #   in Loop: Header=BB29_11 Depth=1
	sw	zero, 4(s8)
.LBB29_13:                              #   in Loop: Header=BB29_11 Depth=1
	amoadd.w.rl	zero, s4, (s1)
	lw	a1, 0(s3)
	sb	zero, 7(sp)
	sw	s5, 12(s3)
	mv	a0, s3
	jalr	a1
	lbu	a0, 7(sp)
	bnez	a0, .LBB29_16
# %bb.14:                               #   in Loop: Header=BB29_11 Depth=1
	lbu	a0, %lo(__libc_single_threaded)(s6)
	sw	zero, 12(s3)
	bnez	a0, .LBB29_16
# %bb.15:                               #   in Loop: Header=BB29_11 Depth=1
	addi	a1, s3, 16
	amoadd.w.rl	a0, s7, (a1)
	blez	a0, .LBB29_17
.LBB29_16:                              #   in Loop: Header=BB29_11 Depth=1
	bnez	s8, .LBB29_19
	j	.LBB29_23
.LBB29_17:                              #   in Loop: Header=BB29_11 Depth=1
	li	a0, 422
	li	a2, 1
	mv	a3, s2
	call	syscall
	bnez	s8, .LBB29_19
	j	.LBB29_23
.LBB29_18:                              #   in Loop: Header=BB29_19 Depth=2
	call	sched_yield
.LBB29_19:                              #   Parent Loop BB29_11 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB29_20 Depth 3
                                        #         Child Loop BB29_27 Depth 4
	lw	a0, 4(s0)
	andi	a1, a0, 2
	bnez	a1, .LBB29_18
.LBB29_20:                              #   Parent Loop BB29_11 Depth=1
                                        #     Parent Loop BB29_19 Depth=2
                                        # =>    This Loop Header: Depth=3
                                        #         Child Loop BB29_27 Depth 4
	ori	a2, a0, 2
.LBB29_27:                              #   Parent Loop BB29_11 Depth=1
                                        #     Parent Loop BB29_19 Depth=2
                                        #       Parent Loop BB29_20 Depth=3
                                        # =>      This Inner Loop Header: Depth=4
	lr.w.aq	a1, (s1)
	bne	a1, a0, .LBB29_29
# %bb.28:                               #   in Loop: Header=BB29_27 Depth=4
	sc.w	a3, a2, (s1)
	bnez	a3, .LBB29_27
.LBB29_29:                              #   in Loop: Header=BB29_20 Depth=3
	beq	a1, a0, .LBB29_10
# %bb.21:                               #   in Loop: Header=BB29_20 Depth=3
	mv	a0, a1
	andi	a1, a1, 2
	beqz	a1, .LBB29_20
	j	.LBB29_18
.LBB29_22:
	li	a0, -2
	amoadd.w.rl	zero, a0, (s1)
.LBB29_23:
	li	a0, 1
	j	.LBB29_7
.Lfunc_end29:
	.size	_ZNSt10stop_token13_Stop_state_t15_M_request_stopEv, .Lfunc_end29-_ZNSt10stop_token13_Stop_state_t15_M_request_stopEv
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev,"axG",@progbits,_ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev,comdat
	.weak	_ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev # -- Begin function _ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev
	.p2align	1
	.type	_ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev,@function
_ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev: # @_ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev
.Lfunc_begin12:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception12
# %bb.0:
	addi	sp, sp, -48
	.cfi_def_cfa_offset 48
	sw	ra, 44(sp)                      # 4-byte Folded Spill
	sw	s0, 40(sp)                      # 4-byte Folded Spill
	sw	s1, 36(sp)                      # 4-byte Folded Spill
	sw	s2, 32(sp)                      # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	mv	s2, a0
	lw	a0, 8(a0)
	lw	a1, 12(s2)
	lw	a2, 16(s2)
	lw	a3, 20(s2)
	lw	a4, 24(s2)
	lw	a5, 28(s2)
	lw	s1, 32(s2)
	lw	a6, 36(s2)
	sw	a0, 16(sp)
	sw	a1, 20(sp)
	sw	a2, 24(sp)
	sw	a3, 28(sp)
	sw	a4, 0(sp)
	sw	a5, 4(sp)
	sw	s1, 8(sp)
	sw	a6, 12(sp)
.Ltmp302:
	addi	a1, sp, 16
	mv	a2, sp
	mv	a0, s2
	call	_ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE19_M_destroy_data_auxESt15_Deque_iteratorIS5_RS5_PS5_ESB_
.Ltmp303:
# %bb.1:
	lw	a0, 0(s2)
	beqz	a0, .LBB30_7
# %bb.2:
	lw	s1, 36(s2)
	lw	a1, 20(s2)
	addi	a2, s1, 4
	bgeu	a1, a2, .LBB30_6
# %bb.3:
	addi	a1, a1, -4
.LBB30_4:                               # =>This Inner Loop Header: Depth=1
	lw	a0, 4(a1)
	addi	s0, a1, 4
	call	_ZdlPv
	mv	a1, s0
	bltu	s0, s1, .LBB30_4
# %bb.5:
	lw	a0, 0(s2)
.LBB30_6:
	call	_ZdlPv
.LBB30_7:
	lw	ra, 44(sp)                      # 4-byte Folded Reload
	lw	s0, 40(sp)                      # 4-byte Folded Reload
	lw	s1, 36(sp)                      # 4-byte Folded Reload
	lw	s2, 32(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 48
	ret
.LBB30_8:
.Ltmp304:
	call	__clang_call_terminate
.Lfunc_end30:
	.size	_ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev, .Lfunc_end30-_ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev
	.cfi_endproc
	.section	.gcc_except_table._ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev,"aG",@progbits,_ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev,comdat
	.p2align	2, 0x0
GCC_except_table30:
.Lexception12:
	.byte	255                             # @LPStart Encoding = omit
	.byte	155                             # @TType Encoding = indirect pcrel sdata4
	.uleb128 .Lttbase9-.Lttbaseref9
.Lttbaseref9:
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end12-.Lcst_begin12
.Lcst_begin12:
	.word	.Ltmp302-.Lfunc_begin12         # >> Call Site 1 <<
	.word	.Ltmp303-.Ltmp302               #   Call between .Ltmp302 and .Ltmp303
	.word	.Ltmp304-.Lfunc_begin12         #     jumps to .Ltmp304
	.byte	1                               #   On action: 1
.Lcst_end12:
	.byte	1                               # >> Action Record 1 <<
                                        #   Catch TypeInfo 1
	.byte	0                               #   No further actions
	.p2align	2, 0x0
                                        # >> Catch TypeInfos <<
	.word	0                               # TypeInfo 1
.Lttbase9:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE19_M_destroy_data_auxESt15_Deque_iteratorIS5_RS5_PS5_ESB_,"axG",@progbits,_ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE19_M_destroy_data_auxESt15_Deque_iteratorIS5_RS5_PS5_ESB_,comdat
	.weak	_ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE19_M_destroy_data_auxESt15_Deque_iteratorIS5_RS5_PS5_ESB_ # -- Begin function _ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE19_M_destroy_data_auxESt15_Deque_iteratorIS5_RS5_PS5_ESB_
	.p2align	1
	.type	_ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE19_M_destroy_data_auxESt15_Deque_iteratorIS5_RS5_PS5_ESB_,@function
_ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE19_M_destroy_data_auxESt15_Deque_iteratorIS5_RS5_PS5_ESB_: # @_ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE19_M_destroy_data_auxESt15_Deque_iteratorIS5_RS5_PS5_ESB_
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -32
	.cfi_def_cfa_offset 32
	sw	ra, 28(sp)                      # 4-byte Folded Spill
	sw	s0, 24(sp)                      # 4-byte Folded Spill
	sw	s1, 20(sp)                      # 4-byte Folded Spill
	sw	s2, 16(sp)                      # 4-byte Folded Spill
	sw	s3, 12(sp)                      # 4-byte Folded Spill
	sw	s4, 8(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	.cfi_offset s4, -24
	mv	s3, a2
	mv	s2, a1
	lw	a2, 12(a1)
	lw	a0, 12(s3)
	addi	s4, a2, 4
	bltu	s4, a0, .LBB31_5
# %bb.1:
	lw	a1, 0(s2)
	beq	a2, a0, .LBB31_16
.LBB31_2:
	lw	s1, 8(s2)
	bne	a1, s1, .LBB31_10
.LBB31_3:
	lw	a1, 4(s3)
	lw	s0, 0(s3)
	bne	a1, s0, .LBB31_13
	j	.LBB31_17
.LBB31_4:                               #   in Loop: Header=BB31_5 Depth=1
	lw	a0, 12(s3)
	addi	s4, s4, 4
	bgeu	s4, a0, .LBB31_15
.LBB31_5:                               # =>This Loop Header: Depth=1
                                        #     Child Loop BB31_7 Depth 2
	lw	s0, 0(s4)
	addi	s1, s0, 504
	j	.LBB31_7
.LBB31_6:                               #   in Loop: Header=BB31_7 Depth=2
	addi	s0, s0, 24
	beq	s0, s1, .LBB31_4
.LBB31_7:                               #   Parent Loop BB31_5 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	lw	a0, 0(s0)
	addi	a1, s0, 8
	beq	a1, a0, .LBB31_6
# %bb.8:                                #   in Loop: Header=BB31_7 Depth=2
	call	_ZdlPv
	j	.LBB31_6
.LBB31_9:                               #   in Loop: Header=BB31_10 Depth=1
	addi	a1, s0, 16
	beq	a1, s1, .LBB31_3
.LBB31_10:                              # =>This Inner Loop Header: Depth=1
	lw	a0, 0(a1)
	addi	s0, a1, 8
	beq	a0, s0, .LBB31_9
# %bb.11:                               #   in Loop: Header=BB31_10 Depth=1
	call	_ZdlPv
	j	.LBB31_9
.LBB31_12:                              #   in Loop: Header=BB31_13 Depth=1
	addi	a1, s1, 16
	beq	a1, s0, .LBB31_17
.LBB31_13:                              # =>This Inner Loop Header: Depth=1
	lw	a0, 0(a1)
	addi	s1, a1, 8
	beq	a0, s1, .LBB31_12
# %bb.14:                               #   in Loop: Header=BB31_13 Depth=1
	call	_ZdlPv
	j	.LBB31_12
.LBB31_15:
	lw	a2, 12(s2)
	lw	a1, 0(s2)
	bne	a2, a0, .LBB31_2
.LBB31_16:
	lw	s0, 0(s3)
	bne	a1, s0, .LBB31_19
.LBB31_17:
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB31_18:                              #   in Loop: Header=BB31_19 Depth=1
	addi	a1, s1, 16
	beq	a1, s0, .LBB31_17
.LBB31_19:                              # =>This Inner Loop Header: Depth=1
	lw	a0, 0(a1)
	addi	s1, a1, 8
	beq	a0, s1, .LBB31_18
# %bb.20:                               #   in Loop: Header=BB31_19 Depth=1
	call	_ZdlPv
	j	.LBB31_18
.Lfunc_end31:
	.size	_ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE19_M_destroy_data_auxESt15_Deque_iteratorIS5_RS5_PS5_ESB_, .Lfunc_end31-_ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE19_M_destroy_data_auxESt15_Deque_iteratorIS5_RS5_PS5_ESB_
	.cfi_endproc
                                        # -- End function
	.text
	.p2align	1                               # -- Begin function _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_4EEEEED0Ev
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_4EEEEED0Ev,@function
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_4EEEEED0Ev: # @"_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_4EEEEED0Ev"
# %bb.0:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	mv	s0, a0
	call	_ZNSt6thread6_StateD2Ev
	mv	a0, s0
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	tail	_ZdlPv
.Lfunc_end32:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_4EEEEED0Ev, .Lfunc_end32-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_4EEEEED0Ev
                                        # -- End function
	.p2align	1                               # -- Begin function _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_4EEEEE6_M_runEv
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_4EEEEE6_M_runEv,@function
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_4EEEEE6_M_runEv: # @"_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_4EEEEE6_M_runEv"
.Lfunc_begin13:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception13
# %bb.0:
	addi	sp, sp, -48
	.cfi_def_cfa_offset 48
	sw	ra, 44(sp)                      # 4-byte Folded Spill
	sw	s0, 40(sp)                      # 4-byte Folded Spill
	sw	s1, 36(sp)                      # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	mv	s0, a0
	addi	s1, sp, 20
	sw	s1, 12(sp)
	sw	zero, 16(sp)
	sb	zero, 20(sp)
.LBB33_1:                               # =>This Inner Loop Header: Depth=1
	lw	a0, 4(s0)
.Ltmp305:
	addi	a1, sp, 12
	call	_ZN7ChannelINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE4takeERS5_
.Ltmp306:
# %bb.2:                                #   in Loop: Header=BB33_1 Depth=1
	beqz	a0, .LBB33_4
# %bb.3:                                #   in Loop: Header=BB33_1 Depth=1
	lw	a0, 8(s0)
	lw	a1, 16(sp)
	lw	a2, 0(a0)
	add	a1, a1, a2
	sw	a1, 0(a0)
	j	.LBB33_1
.LBB33_4:
	lw	a0, 12(sp)
	beq	a0, s1, .LBB33_6
# %bb.5:
	call	_ZdlPv
.LBB33_6:
	lw	ra, 44(sp)                      # 4-byte Folded Reload
	lw	s0, 40(sp)                      # 4-byte Folded Reload
	lw	s1, 36(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 48
	ret
.LBB33_7:
.Ltmp307:
	lw	a1, 12(sp)
	mv	s0, a0
	beq	a1, s1, .LBB33_9
# %bb.8:
	mv	a0, a1
	call	_ZdlPv
.LBB33_9:
	mv	a0, s0
	call	_Unwind_Resume
.Lfunc_end33:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_4EEEEE6_M_runEv, .Lfunc_end33-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_4EEEEE6_M_runEv
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table33:
.Lexception13:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end13-.Lcst_begin13
.Lcst_begin13:
	.word	.Ltmp305-.Lfunc_begin13         # >> Call Site 1 <<
	.word	.Ltmp306-.Ltmp305               #   Call between .Ltmp305 and .Ltmp306
	.word	.Ltmp307-.Lfunc_begin13         #     jumps to .Ltmp307
	.byte	0                               #   On action: cleanup
	.word	.Ltmp306-.Lfunc_begin13         # >> Call Site 2 <<
	.word	.Lfunc_end33-.Ltmp306           #   Call between .Ltmp306 and .Lfunc_end33
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end13:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZN7ChannelINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE4takeERS5_,"axG",@progbits,_ZN7ChannelINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE4takeERS5_,comdat
	.weak	_ZN7ChannelINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE4takeERS5_ # -- Begin function _ZN7ChannelINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE4takeERS5_
	.p2align	1
	.type	_ZN7ChannelINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE4takeERS5_,@function
_ZN7ChannelINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE4takeERS5_: # @_ZN7ChannelINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE4takeERS5_
.Lfunc_begin14:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception14
# %bb.0:
	addi	sp, sp, -32
	.cfi_def_cfa_offset 32
	sw	ra, 28(sp)                      # 4-byte Folded Spill
	sw	s0, 24(sp)                      # 4-byte Folded Spill
	sw	s1, 20(sp)                      # 4-byte Folded Spill
	sw	s2, 16(sp)                      # 4-byte Folded Spill
	sw	s3, 12(sp)                      # 4-byte Folded Spill
	sw	s4, 8(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	.cfi_offset s4, -24
	mv	s2, a1
	mv	s3, a0
	sw	a0, 0(sp)
	call	pthread_mutex_lock
	bnez	a0, .LBB34_35
# %bb.1:
	lw	s4, 144(s3)
	lw	s1, 128(s3)
	li	a0, 1
	sb	a0, 4(sp)
	bne	s4, s1, .LBB34_7
# %bb.2:
	lbu	a0, 160(s3)
	bnez	a0, .LBB34_7
# %bb.3:
	addi	s0, s3, 24
.LBB34_4:                               # =>This Inner Loop Header: Depth=1
.Ltmp308:
	mv	a1, sp
	mv	a0, s0
	call	_ZNSt18condition_variable4waitERSt11unique_lockISt5mutexE
.Ltmp309:
# %bb.5:                                #   in Loop: Header=BB34_4 Depth=1
	lw	s4, 144(s3)
	lw	s1, 128(s3)
	bne	s4, s1, .LBB34_7
# %bb.6:                                #   in Loop: Header=BB34_4 Depth=1
	lbu	a0, 160(s3)
	beqz	a0, .LBB34_4
.LBB34_7:
	beq	s4, s1, .LBB34_30
# %bb.8:
	lw	a0, 0(s2)
	addi	a1, s2, 8
	beq	a0, a1, .LBB34_12
# %bb.9:
	lw	a1, 0(s1)
	addi	a2, s1, 8
	beq	a1, a2, .LBB34_16
# %bb.10:
	lw	a3, 4(s1)
	sw	a1, 0(s2)
	sw	a3, 4(s2)
	lw	a3, 8(s1)
	lw	a1, 8(s2)
	sw	a3, 8(s2)
	beqz	a0, .LBB34_14
# %bb.11:
	sw	a0, 0(s1)
	sw	a1, 8(s1)
	j	.LBB34_22
.LBB34_12:
	lw	a1, 0(s1)
	addi	a2, s1, 8
	beq	a1, a2, .LBB34_15
# %bb.13:
	lw	a3, 4(s1)
	sw	a1, 0(s2)
	sw	a3, 4(s2)
	lw	a1, 8(s1)
	sw	a1, 0(a0)
.LBB34_14:
	sw	a2, 0(s1)
	mv	a0, a2
	j	.LBB34_22
.LBB34_15:
	mv	a1, a2
.LBB34_16:
	beq	s1, s2, .LBB34_34
# %bb.17:
	lw	a2, 4(s1)
	beqz	a2, .LBB34_21
# %bb.18:
	li	a3, 1
	bne	a2, a3, .LBB34_20
# %bb.19:
	lbu	a1, 0(a1)
	sb	a1, 0(a0)
	j	.LBB34_21
.LBB34_20:
	call	memcpy
.LBB34_21:
	lw	a0, 4(s1)
	lw	a1, 0(s2)
	sw	a0, 4(s2)
	add	a0, a0, a1
	sb	zero, 0(a0)
	lw	a0, 0(s1)
.LBB34_22:
	sw	zero, 4(s1)
	sb	zero, 0(a0)
	lw	a1, 128(s3)
	lw	a2, 136(s3)
	lw	a0, 0(a1)
	addi	a3, a2, -24
	addi	a2, a1, 8
	beq	a1, a3, .LBB34_26
# %bb.23:
	beq	a0, a2, .LBB34_25
# %bb.24:
	call	_ZdlPv
	lw	a1, 128(s3)
.LBB34_25:
	addi	a1, a1, 24
	j	.LBB34_29
.LBB34_26:
	beq	a0, a2, .LBB34_28
# %bb.27:
	call	_ZdlPv
.LBB34_28:
	lw	a0, 132(s3)
	call	_ZdlPv
	lw	a0, 140(s3)
	addi	a1, a0, 4
	sw	a1, 140(s3)
	lw	a1, 4(a0)
	sw	a1, 132(s3)
	addi	a0, a1, 504
	sw	a0, 136(s3)
.LBB34_29:
	sw	a1, 128(s3)
	addi	a0, s3, 72
	call	_ZNSt18condition_variable10notify_oneEv
.LBB34_30:
	lbu	a0, 4(sp)
	beqz	a0, .LBB34_33
# %bb.31:
	lw	a0, 0(sp)
	beqz	a0, .LBB34_33
# %bb.32:
	call	pthread_mutex_unlock
.LBB34_33:
	xor	a0, s4, s1
	snez	a0, a0
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB34_34:
	mv	a0, a1
	j	.LBB34_22
.LBB34_35:
	call	_ZSt20__throw_system_errori
.LBB34_36:
.Ltmp310:
	lbu	a1, 4(sp)
	mv	s0, a0
	beqz	a1, .LBB34_39
# %bb.37:
	lw	a0, 0(sp)
	beqz	a0, .LBB34_39
# %bb.38:
	call	pthread_mutex_unlock
.LBB34_39:
	mv	a0, s0
	call	_Unwind_Resume
.Lfunc_end34:
	.size	_ZN7ChannelINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE4takeERS5_, .Lfunc_end34-_ZN7ChannelINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE4takeERS5_
	.cfi_endproc
	.section	.gcc_except_table._ZN7ChannelINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE4takeERS5_,"aG",@progbits,_ZN7ChannelINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE4takeERS5_,comdat
	.p2align	2, 0x0
GCC_except_table34:
.Lexception14:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end14-.Lcst_begin14
.Lcst_begin14:
	.word	.Ltmp308-.Lfunc_begin14         # >> Call Site 1 <<
	.word	.Ltmp309-.Ltmp308               #   Call between .Ltmp308 and .Ltmp309
	.word	.Ltmp310-.Lfunc_begin14         #     jumps to .Ltmp310
	.byte	0                               #   On action: cleanup
	.word	.Ltmp309-.Lfunc_begin14         # >> Call Site 2 <<
	.word	.Lfunc_end34-.Ltmp309           #   Call between .Ltmp309 and .Lfunc_end34
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end14:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE16_M_push_back_auxIJS5_EEEvDpOT_,"axG",@progbits,_ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE16_M_push_back_auxIJS5_EEEvDpOT_,comdat
	.weak	_ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE16_M_push_back_auxIJS5_EEEvDpOT_ # -- Begin function _ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE16_M_push_back_auxIJS5_EEEvDpOT_
	.p2align	1
	.type	_ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE16_M_push_back_auxIJS5_EEEvDpOT_,@function
_ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE16_M_push_back_auxIJS5_EEEvDpOT_: # @_ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE16_M_push_back_auxIJS5_EEEvDpOT_
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -32
	.cfi_def_cfa_offset 32
	sw	ra, 28(sp)                      # 4-byte Folded Spill
	sw	s0, 24(sp)                      # 4-byte Folded Spill
	sw	s1, 20(sp)                      # 4-byte Folded Spill
	sw	s2, 16(sp)                      # 4-byte Folded Spill
	sw	s3, 12(sp)                      # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	mv	s0, a0
	lw	s2, 36(a0)
	lw	a0, 20(a0)
	sub	a0, s2, a0
	srai	a0, a0, 2
	snez	a2, s2
	lw	a3, 24(s0)
	lw	a4, 28(s0)
	sub	a0, a0, a2
	li	a2, 21
	mul	a0, a0, a2
	sub	a3, a3, a4
	srai	a3, a3, 3
	lw	a2, 16(s0)
	lw	a4, 8(s0)
	lui	a5, 699051
	addi	a5, a5, -1365
	mul	a3, a3, a5
	sub	a2, a2, a4
	srai	a2, a2, 3
	mul	a2, a2, a5
	add	a2, a2, a3
	add	a0, a0, a2
	lui	a2, 43691
	addi	a2, a2, -1366
	beq	a0, a2, .LBB35_7
# %bb.1:
	mv	s3, a1
	lw	a0, 0(s0)
	lw	a1, 4(s0)
	sub	a0, s2, a0
	srai	a0, a0, 2
	sub	a1, a1, a0
	li	a0, 1
	bltu	a0, a1, .LBB35_3
# %bb.2:
	li	a1, 1
	mv	a0, s0
	li	a2, 0
	call	_ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_reallocate_mapEjb
	lw	s2, 36(s0)
.LBB35_3:
	li	a0, 504
	call	_Znwj
	sw	a0, 4(s2)
	lw	s1, 24(s0)
	addi	a0, s1, 8
	sw	a0, 0(s1)
	lw	a1, 0(s3)
	addi	s2, s3, 8
	beq	a1, s2, .LBB35_5
# %bb.4:
	sw	a1, 0(s1)
	lw	a0, 0(s2)
	sw	a0, 8(s1)
	j	.LBB35_6
.LBB35_5:
	lw	a2, 4(s3)
	addi	a2, a2, 1
	call	memcpy
.LBB35_6:
	lw	a0, 4(s3)
	sw	a0, 4(s1)
	sb	zero, 8(s3)
	lw	a0, 36(s0)
	sw	s2, 0(s3)
	addi	a1, a0, 4
	sw	a1, 36(s0)
	lw	a0, 4(a0)
	sw	zero, 4(s3)
	sw	a0, 28(s0)
	addi	a1, a0, 504
	sw	a1, 32(s0)
	sw	a0, 24(s0)
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB35_7:
	lui	a0, %hi(.L.str.16)
	addi	a0, a0, %lo(.L.str.16)
	call	_ZSt20__throw_length_errorPKc
.Lfunc_end35:
	.size	_ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE16_M_push_back_auxIJS5_EEEvDpOT_, .Lfunc_end35-_ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE16_M_push_back_auxIJS5_EEEvDpOT_
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_reallocate_mapEjb,"axG",@progbits,_ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_reallocate_mapEjb,comdat
	.weak	_ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_reallocate_mapEjb # -- Begin function _ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_reallocate_mapEjb
	.p2align	1
	.type	_ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_reallocate_mapEjb,@function
_ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_reallocate_mapEjb: # @_ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_reallocate_mapEjb
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -48
	.cfi_def_cfa_offset 48
	sw	ra, 44(sp)                      # 4-byte Folded Spill
	sw	s0, 40(sp)                      # 4-byte Folded Spill
	sw	s1, 36(sp)                      # 4-byte Folded Spill
	sw	s2, 32(sp)                      # 4-byte Folded Spill
	sw	s3, 28(sp)                      # 4-byte Folded Spill
	sw	s4, 24(sp)                      # 4-byte Folded Spill
	sw	s5, 20(sp)                      # 4-byte Folded Spill
	sw	s6, 16(sp)                      # 4-byte Folded Spill
	sw	s7, 12(sp)                      # 4-byte Folded Spill
	sw	s8, 8(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	.cfi_offset s4, -24
	.cfi_offset s5, -28
	.cfi_offset s6, -32
	.cfi_offset s7, -36
	.cfi_offset s8, -40
	mv	s0, a0
	lw	a0, 36(a0)
	lw	s2, 20(s0)
	mv	s3, a2
	mv	s8, a1
	sub	s6, a0, s2
	srai	a1, s6, 2
	lw	a0, 4(s0)
	addi	a1, a1, 1
	add	s1, a1, s8
	slli	a2, s1, 1
	slli	s5, a1, 2
	bgeu	a2, a0, .LBB36_4
# %bb.1:
	lw	a1, 0(s0)
	sub	a0, a0, s1
	slli	a0, a0, 1
	andi	a0, a0, -4
	neg	a2, s3
	and	a2, a2, s8
	slli	a2, a2, 2
	add	a1, a1, a2
	add	s1, a1, a0
	addi	a2, s6, 4
	bgeu	s1, s2, .LBB36_10
# %bb.2:
	li	a0, 5
	blt	a2, a0, .LBB36_18
# %bb.3:
	mv	a0, s1
	j	.LBB36_12
.LBB36_4:
	mv	a1, a0
	bltu	s8, a0, .LBB36_6
# %bb.5:
	mv	a1, s8
.LBB36_6:
	add	a0, a0, a1
	addi	s7, a0, 2
	srli	a0, s7, 29
	bnez	a0, .LBB36_14
# %bb.7:
	slli	a0, s7, 2
	call	_Znwj
	mv	s4, a0
	sub	a0, s7, s1
	slli	a0, a0, 1
	andi	a0, a0, -4
	neg	a1, s3
	and	a1, a1, s8
	slli	a1, a1, 2
	add	a1, a1, s4
	addi	a2, s6, 4
	li	a3, 5
	add	s1, a1, a0
	blt	a2, a3, .LBB36_16
# %bb.8:
	mv	a0, s1
	mv	a1, s2
	call	memmove
.LBB36_9:
	lw	a0, 0(s0)
	call	_ZdlPv
	sw	s4, 0(s0)
	sw	s7, 4(s0)
	j	.LBB36_13
.LBB36_10:
	srai	a0, a2, 2
	li	a1, 2
	blt	a0, a1, .LBB36_20
# %bb.11:
	add	a1, s1, s5
	slli	a0, a0, 2
	sub	a0, a1, a0
.LBB36_12:
	mv	a1, s2
	call	memmove
.LBB36_13:
	sw	s1, 20(s0)
	lw	a0, 0(s1)
	sw	a0, 12(s0)
	addi	a0, a0, 504
	sw	a0, 16(s0)
	add	s1, s1, s5
	addi	a0, s1, -4
	sw	a0, 36(s0)
	lw	a0, -4(s1)
	sw	a0, 28(s0)
	addi	a0, a0, 504
	sw	a0, 32(s0)
	lw	ra, 44(sp)                      # 4-byte Folded Reload
	lw	s0, 40(sp)                      # 4-byte Folded Reload
	lw	s1, 36(sp)                      # 4-byte Folded Reload
	lw	s2, 32(sp)                      # 4-byte Folded Reload
	lw	s3, 28(sp)                      # 4-byte Folded Reload
	lw	s4, 24(sp)                      # 4-byte Folded Reload
	lw	s5, 20(sp)                      # 4-byte Folded Reload
	lw	s6, 16(sp)                      # 4-byte Folded Reload
	lw	s7, 12(sp)                      # 4-byte Folded Reload
	lw	s8, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 48
	ret
.LBB36_14:
	srli	a0, s7, 30
	beqz	a0, .LBB36_22
# %bb.15:
	call	_ZSt28__throw_bad_array_new_lengthv
.LBB36_16:
	li	a0, 4
	bne	a2, a0, .LBB36_9
# %bb.17:
	lw	a0, 0(s2)
	sw	a0, 0(s1)
	j	.LBB36_9
.LBB36_18:
	li	a0, 4
	bne	a2, a0, .LBB36_13
# %bb.19:
	lw	a0, 0(s2)
	sw	a0, 0(s1)
	j	.LBB36_13
.LBB36_20:
	li	a0, 4
	bne	a2, a0, .LBB36_13
# %bb.21:
	lw	a0, 0(s2)
	add	s6, s6, s1
	sw	a0, 0(s6)
	j	.LBB36_13
.LBB36_22:
	call	_ZSt17__throw_bad_allocv
.Lfunc_end36:
	.size	_ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_reallocate_mapEjb, .Lfunc_end36-_ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_reallocate_mapEjb
	.cfi_endproc
                                        # -- End function
	.section	.text._ZSteqRKSt10error_codeRKSt15error_condition,"axG",@progbits,_ZSteqRKSt10error_codeRKSt15error_condition,comdat
	.weak	_ZSteqRKSt10error_codeRKSt15error_condition # -- Begin function _ZSteqRKSt10error_codeRKSt15error_condition
	.p2align	1
	.type	_ZSteqRKSt10error_codeRKSt15error_condition,@function
_ZSteqRKSt10error_codeRKSt15error_condition: # @_ZSteqRKSt10error_codeRKSt15error_condition
# %bb.0:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	sw	s1, 4(sp)                       # 4-byte Folded Spill
	mv	s0, a0
	lw	a0, 4(a0)
	lw	a3, 0(a0)
	lw	a2, 0(s0)
	lw	a3, 24(a3)
	mv	s1, a1
	mv	a1, a2
	mv	a2, s1
	jalr	a3
	beqz	a0, .LBB37_2
# %bb.1:
	li	a0, 1
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	lw	s1, 4(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.LBB37_2:
	lw	a0, 4(s1)
	lw	a1, 0(a0)
	lw	a2, 0(s1)
	lw	a5, 28(a1)
	mv	a1, s0
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	lw	s1, 4(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	jr	a5
.Lfunc_end37:
	.size	_ZSteqRKSt10error_codeRKSt15error_condition, .Lfunc_end37-_ZSteqRKSt10error_codeRKSt15error_condition
                                        # -- End function
	.text
	.p2align	1                               # -- Begin function _ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev
	.type	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev,@function
_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev: # @"_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev"
# %bb.0:
	tail	_ZdlPv
.Lfunc_end38:
	.size	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev, .Lfunc_end38-_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev
                                        # -- End function
	.p2align	1                               # -- Begin function _ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv
	.type	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv,@function
_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv: # @"_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv"
	.cfi_startproc
# %bb.0:
	addi	a0, a0, 12
	tail	_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiED2Ev
.Lfunc_end39:
	.size	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv, .Lfunc_end39-_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv
	.cfi_endproc
                                        # -- End function
	.p2align	1                               # -- Begin function _ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv
	.type	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv,@function
_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv: # @"_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv"
	.cfi_startproc
# %bb.0:
	tail	_ZdlPv
.Lfunc_end40:
	.size	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv, .Lfunc_end40-_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv
	.cfi_endproc
                                        # -- End function
	.p2align	1                               # -- Begin function _ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info
	.type	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info,@function
_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info: # @"_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info"
# %bb.0:
	lui	a2, %hi(_ZZNSt19_Sp_make_shared_tag5_S_tiEvE5__tag)
	addi	a2, a2, %lo(_ZZNSt19_Sp_make_shared_tag5_S_tiEvE5__tag)
	addi	a0, a0, 12
	beq	a1, a2, .LBB41_5
# %bb.1:
	lw	a2, 4(a1)
	lui	a1, %hi(_ZTSSt19_Sp_make_shared_tag)
	addi	a1, a1, %lo(_ZTSSt19_Sp_make_shared_tag)
	beq	a2, a1, .LBB41_5
# %bb.2:
	lbu	a1, 0(a2)
	li	a3, 42
	beq	a1, a3, .LBB41_4
# %bb.3:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	lui	a1, %hi(_ZTSSt19_Sp_make_shared_tag)
	addi	a1, a1, %lo(_ZTSSt19_Sp_make_shared_tag)
	mv	s0, a0
	mv	a0, a2
	call	strcmp
	mv	a1, a0
	mv	a0, s0
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	beqz	a1, .LBB41_5
.LBB41_4:
	li	a0, 0
.LBB41_5:
	ret
.Lfunc_end41:
	.size	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info, .Lfunc_end41-_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info
                                        # -- End function
	.p2align	1                               # -- Begin function _ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiE6_M_runEv
	.type	_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiE6_M_runEv,@function
_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiE6_M_runEv: # @"_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiE6_M_runEv"
.Lfunc_begin15:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception15
# %bb.0:
	addi	sp, sp, -48
	.cfi_def_cfa_offset 48
	sw	ra, 44(sp)                      # 4-byte Folded Spill
	sw	s0, 40(sp)                      # 4-byte Folded Spill
	sw	s1, 36(sp)                      # 4-byte Folded Spill
	sw	s2, 32(sp)                      # 4-byte Folded Spill
	sw	s3, 28(sp)                      # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	mv	s0, a0
	addi	s1, a0, 28
	addi	a0, a0, 32
	sw	a0, 12(sp)
	sw	s1, 8(sp)
	lui	a0, %hi(_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEEE9_M_invokeERKSt9_Any_data)
	addi	a0, a0, %lo(_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEEE9_M_invokeERKSt9_Any_data)
	sw	a0, 20(sp)
	lui	a0, %hi(_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEEE10_M_managerERSt9_Any_dataRKSI_St18_Manager_operation)
	addi	a0, a0, %lo(_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEEE10_M_managerERSt9_Any_dataRKSI_St18_Manager_operation)
	sw	a0, 16(sp)
.Ltmp311:
	addi	a1, sp, 8
	mv	a0, s0
	li	a2, 0
	call	_ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb
.Ltmp312:
# %bb.1:
	lw	a3, 16(sp)
	beqz	a3, .LBB42_3
# %bb.2:
.Ltmp332:
	addi	a0, sp, 8
	addi	a1, sp, 8
	li	a2, 3
	jalr	a3
.Ltmp333:
.LBB42_3:
	lw	ra, 44(sp)                      # 4-byte Folded Reload
	lw	s0, 40(sp)                      # 4-byte Folded Reload
	lw	s1, 36(sp)                      # 4-byte Folded Reload
	lw	s2, 32(sp)                      # 4-byte Folded Reload
	lw	s3, 28(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 48
	ret
.LBB42_4:
.Ltmp334:
	call	__clang_call_terminate
.LBB42_5:
.Ltmp313:
	lw	a3, 16(sp)
	mv	s3, a1
	mv	s2, a0
	beqz	a3, .LBB42_7
# %bb.6:
.Ltmp314:
	addi	a0, sp, 8
	addi	a1, sp, 8
	li	a2, 3
	jalr	a3
.Ltmp315:
.LBB42_7:
	li	a0, 1
	bne	s3, a0, .LBB42_23
# %bb.8:
	mv	a0, s2
	call	__cxa_begin_catch
	lw	a0, 0(s1)
	beqz	a0, .LBB42_13
# %bb.9:
	sw	zero, 28(s0)
	sw	a0, 4(sp)
.Ltmp317:
	addi	a1, sp, 4
	mv	a0, s0
	call	_ZNSt13__future_base13_State_baseV216_M_break_promiseESt10unique_ptrINS_12_Result_baseENS2_8_DeleterEE
.Ltmp318:
# %bb.10:
	lw	a0, 4(sp)
	beqz	a0, .LBB42_12
# %bb.11:
	lw	a1, 0(a0)
	lw	a1, 0(a1)
.Ltmp323:
	jalr	a1
.Ltmp324:
.LBB42_12:
	sw	zero, 4(sp)
.LBB42_13:
.Ltmp326:
	call	__cxa_rethrow
.Ltmp327:
# %bb.14:
.LBB42_15:
.Ltmp325:
	call	__clang_call_terminate
.LBB42_16:
.Ltmp319:
	lw	a1, 4(sp)
	mv	s2, a0
	beqz	a1, .LBB42_18
# %bb.17:
	lw	a0, 0(a1)
	lw	a2, 0(a0)
.Ltmp320:
	mv	a0, a1
	jalr	a2
.Ltmp321:
.LBB42_18:
	sw	zero, 4(sp)
	j	.LBB42_22
.LBB42_19:
.Ltmp322:
	call	__clang_call_terminate
.LBB42_20:
.Ltmp316:
	call	__clang_call_terminate
.LBB42_21:
.Ltmp328:
	mv	s2, a0
.LBB42_22:
.Ltmp329:
	call	__cxa_end_catch
.Ltmp330:
.LBB42_23:
	mv	a0, s2
	call	_Unwind_Resume
.LBB42_24:
.Ltmp331:
	call	__clang_call_terminate
.Lfunc_end42:
	.size	_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiE6_M_runEv, .Lfunc_end42-_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiE6_M_runEv
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table42:
.Lexception15:
	.byte	255                             # @LPStart Encoding = omit
	.byte	155                             # @TType Encoding = indirect pcrel sdata4
	.uleb128 .Lttbase10-.Lttbaseref10
.Lttbaseref10:
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end15-.Lcst_begin15
.Lcst_begin15:
	.word	.Ltmp311-.Lfunc_begin15         # >> Call Site 1 <<
	.word	.Ltmp312-.Ltmp311               #   Call between .Ltmp311 and .Ltmp312
	.word	.Ltmp313-.Lfunc_begin15         #     jumps to .Ltmp313
	.byte	3                               #   On action: 2
	.word	.Ltmp332-.Lfunc_begin15         # >> Call Site 2 <<
	.word	.Ltmp333-.Ltmp332               #   Call between .Ltmp332 and .Ltmp333
	.word	.Ltmp334-.Lfunc_begin15         #     jumps to .Ltmp334
	.byte	5                               #   On action: 3
	.word	.Ltmp314-.Lfunc_begin15         # >> Call Site 3 <<
	.word	.Ltmp315-.Ltmp314               #   Call between .Ltmp314 and .Ltmp315
	.word	.Ltmp316-.Lfunc_begin15         #     jumps to .Ltmp316
	.byte	5                               #   On action: 3
	.word	.Ltmp315-.Lfunc_begin15         # >> Call Site 4 <<
	.word	.Ltmp317-.Ltmp315               #   Call between .Ltmp315 and .Ltmp317
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp317-.Lfunc_begin15         # >> Call Site 5 <<
	.word	.Ltmp318-.Ltmp317               #   Call between .Ltmp317 and .Ltmp318
	.word	.Ltmp319-.Lfunc_begin15         #     jumps to .Ltmp319
	.byte	0                               #   On action: cleanup
	.word	.Ltmp323-.Lfunc_begin15         # >> Call Site 6 <<
	.word	.Ltmp324-.Ltmp323               #   Call between .Ltmp323 and .Ltmp324
	.word	.Ltmp325-.Lfunc_begin15         #     jumps to .Ltmp325
	.byte	5                               #   On action: 3
	.word	.Ltmp326-.Lfunc_begin15         # >> Call Site 7 <<
	.word	.Ltmp327-.Ltmp326               #   Call between .Ltmp326 and .Ltmp327
	.word	.Ltmp328-.Lfunc_begin15         #     jumps to .Ltmp328
	.byte	0                               #   On action: cleanup
	.word	.Ltmp320-.Lfunc_begin15         # >> Call Site 8 <<
	.word	.Ltmp321-.Ltmp320               #   Call between .Ltmp320 and .Ltmp321
	.word	.Ltmp322-.Lfunc_begin15         #     jumps to .Ltmp322
	.byte	5                               #   On action: 3
	.word	.Ltmp329-.Lfunc_begin15         # >> Call Site 9 <<
	.word	.Ltmp330-.Ltmp329               #   Call between .Ltmp329 and .Ltmp330
	.word	.Ltmp331-.Lfunc_begin15         #     jumps to .Ltmp331
	.byte	5                               #   On action: 3
	.word	.Ltmp330-.Lfunc_begin15         # >> Call Site 10 <<
	.word	.Lfunc_end42-.Ltmp330           #   Call between .Ltmp330 and .Lfunc_end42
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end15:
	.byte	0                               # >> Action Record 1 <<
                                        #   Cleanup
	.byte	0                               #   No further actions
	.byte	1                               # >> Action Record 2 <<
                                        #   Catch TypeInfo 1
	.byte	125                             #   Continue to action 1
	.byte	2                               # >> Action Record 3 <<
                                        #   Catch TypeInfo 2
	.byte	0                               #   No further actions
	.p2align	2, 0x0
                                        # >> Catch TypeInfos <<
	.word	0                               # TypeInfo 2
.Ltmp463:                               # TypeInfo 1
	.word	.L_ZTIN10__cxxabiv115__forced_unwindE.DW.stub-.Ltmp463
.Lttbase10:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSt10unique_ptrINSt13__future_base7_ResultIiEENS0_12_Result_base8_DeleterEED2Ev,"axG",@progbits,_ZNSt10unique_ptrINSt13__future_base7_ResultIiEENS0_12_Result_base8_DeleterEED2Ev,comdat
	.weak	_ZNSt10unique_ptrINSt13__future_base7_ResultIiEENS0_12_Result_base8_DeleterEED2Ev # -- Begin function _ZNSt10unique_ptrINSt13__future_base7_ResultIiEENS0_12_Result_base8_DeleterEED2Ev
	.p2align	1
	.type	_ZNSt10unique_ptrINSt13__future_base7_ResultIiEENS0_12_Result_base8_DeleterEED2Ev,@function
_ZNSt10unique_ptrINSt13__future_base7_ResultIiEENS0_12_Result_base8_DeleterEED2Ev: # @_ZNSt10unique_ptrINSt13__future_base7_ResultIiEENS0_12_Result_base8_DeleterEED2Ev
.Lfunc_begin16:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception16
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	mv	s0, a0
	lw	a0, 0(a0)
	beqz	a0, .LBB43_2
# %bb.1:
	lw	a1, 0(a0)
	lw	a1, 0(a1)
.Ltmp335:
	jalr	a1
.Ltmp336:
.LBB43_2:
	sw	zero, 0(s0)
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.LBB43_3:
.Ltmp337:
	call	__clang_call_terminate
.Lfunc_end43:
	.size	_ZNSt10unique_ptrINSt13__future_base7_ResultIiEENS0_12_Result_base8_DeleterEED2Ev, .Lfunc_end43-_ZNSt10unique_ptrINSt13__future_base7_ResultIiEENS0_12_Result_base8_DeleterEED2Ev
	.cfi_endproc
	.section	.gcc_except_table._ZNSt10unique_ptrINSt13__future_base7_ResultIiEENS0_12_Result_base8_DeleterEED2Ev,"aG",@progbits,_ZNSt10unique_ptrINSt13__future_base7_ResultIiEENS0_12_Result_base8_DeleterEED2Ev,comdat
	.p2align	2, 0x0
GCC_except_table43:
.Lexception16:
	.byte	255                             # @LPStart Encoding = omit
	.byte	155                             # @TType Encoding = indirect pcrel sdata4
	.uleb128 .Lttbase11-.Lttbaseref11
.Lttbaseref11:
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end16-.Lcst_begin16
.Lcst_begin16:
	.word	.Ltmp335-.Lfunc_begin16         # >> Call Site 1 <<
	.word	.Ltmp336-.Ltmp335               #   Call between .Ltmp335 and .Ltmp336
	.word	.Ltmp337-.Lfunc_begin16         #     jumps to .Ltmp337
	.byte	1                               #   On action: 1
.Lcst_end16:
	.byte	1                               # >> Action Record 1 <<
                                        #   Catch TypeInfo 1
	.byte	0                               #   No further actions
	.p2align	2, 0x0
                                        # >> Catch TypeInfos <<
	.word	0                               # TypeInfo 1
.Lttbase11:
	.p2align	2, 0x0
                                        # -- End function
	.text
	.p2align	1                               # -- Begin function _ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiED2Ev
	.type	_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiED2Ev,@function
_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiED2Ev: # @"_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiED2Ev"
.Lfunc_begin17:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception17
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	mv	s0, a0
	lw	a0, 20(a0)
	beqz	a0, .LBB44_2
# %bb.1:
.Ltmp338:
	addi	a0, s0, 20
	call	_ZNSt6thread4joinEv
.Ltmp339:
.LBB44_2:
	lw	a0, 28(s0)
	beqz	a0, .LBB44_4
# %bb.3:
	lw	a1, 0(a0)
	lw	a1, 0(a1)
.Ltmp341:
	jalr	a1
.Ltmp342:
.LBB44_4:
	lw	a0, 20(s0)
	sw	zero, 28(s0)
	lui	a1, %hi(_ZTVNSt13__future_base21_Async_state_commonV2E+8)
	addi	a1, a1, %lo(_ZTVNSt13__future_base21_Async_state_commonV2E+8)
	sw	a1, 0(s0)
	bnez	a0, .LBB44_8
# %bb.5:
	lw	a0, 4(s0)
	lui	a1, %hi(_ZTVNSt13__future_base13_State_baseV2E+8)
	addi	a1, a1, %lo(_ZTVNSt13__future_base13_State_baseV2E+8)
	sw	a1, 0(s0)
	beqz	a0, .LBB44_7
# %bb.6:
	lw	a1, 0(a0)
	lw	a1, 0(a1)
.Ltmp344:
	jalr	a1
.Ltmp345:
.LBB44_7:
	sw	zero, 4(s0)
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.LBB44_8:
	call	_ZSt9terminatev
.LBB44_9:
.Ltmp346:
	call	__clang_call_terminate
.LBB44_10:
.Ltmp343:
	call	__clang_call_terminate
.LBB44_11:
.Ltmp340:
	call	__clang_call_terminate
.Lfunc_end44:
	.size	_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiED2Ev, .Lfunc_end44-_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiED2Ev
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table44:
.Lexception17:
	.byte	255                             # @LPStart Encoding = omit
	.byte	155                             # @TType Encoding = indirect pcrel sdata4
	.uleb128 .Lttbase12-.Lttbaseref12
.Lttbaseref12:
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end17-.Lcst_begin17
.Lcst_begin17:
	.word	.Ltmp338-.Lfunc_begin17         # >> Call Site 1 <<
	.word	.Ltmp339-.Ltmp338               #   Call between .Ltmp338 and .Ltmp339
	.word	.Ltmp340-.Lfunc_begin17         #     jumps to .Ltmp340
	.byte	1                               #   On action: 1
	.word	.Ltmp341-.Lfunc_begin17         # >> Call Site 2 <<
	.word	.Ltmp342-.Ltmp341               #   Call between .Ltmp341 and .Ltmp342
	.word	.Ltmp343-.Lfunc_begin17         #     jumps to .Ltmp343
	.byte	1                               #   On action: 1
	.word	.Ltmp344-.Lfunc_begin17         # >> Call Site 3 <<
	.word	.Ltmp345-.Ltmp344               #   Call between .Ltmp344 and .Ltmp345
	.word	.Ltmp346-.Lfunc_begin17         #     jumps to .Ltmp346
	.byte	1                               #   On action: 1
	.word	.Ltmp345-.Lfunc_begin17         # >> Call Site 4 <<
	.word	.Lfunc_end44-.Ltmp345           #   Call between .Ltmp345 and .Lfunc_end44
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end17:
	.byte	1                               # >> Action Record 1 <<
                                        #   Catch TypeInfo 1
	.byte	0                               #   No further actions
	.p2align	2, 0x0
                                        # >> Catch TypeInfos <<
	.word	0                               # TypeInfo 1
.Lttbase12:
	.p2align	2, 0x0
                                        # -- End function
	.text
	.p2align	1                               # -- Begin function _ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiED0Ev
	.type	_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiED0Ev,@function
_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiED0Ev: # @"_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiED0Ev"
# %bb.0:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	mv	s0, a0
	call	_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiED2Ev
	mv	a0, s0
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	tail	_ZdlPv
.Lfunc_end45:
	.size	_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiED0Ev, .Lfunc_end45-_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiED0Ev
                                        # -- End function
	.section	.text._ZNSt13__future_base21_Async_state_commonV217_M_complete_asyncEv,"axG",@progbits,_ZNSt13__future_base21_Async_state_commonV217_M_complete_asyncEv,comdat
	.weak	_ZNSt13__future_base21_Async_state_commonV217_M_complete_asyncEv # -- Begin function _ZNSt13__future_base21_Async_state_commonV217_M_complete_asyncEv
	.p2align	1
	.type	_ZNSt13__future_base21_Async_state_commonV217_M_complete_asyncEv,@function
_ZNSt13__future_base21_Async_state_commonV217_M_complete_asyncEv: # @_ZNSt13__future_base21_Async_state_commonV217_M_complete_asyncEv
.Lfunc_begin18:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception18
# %bb.0:
	addi	sp, sp, -32
	.cfi_def_cfa_offset 32
	sw	ra, 28(sp)                      # 4-byte Folded Spill
	sw	s0, 24(sp)                      # 4-byte Folded Spill
	sw	s1, 20(sp)                      # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	addi	a2, a0, 24
	lui	a1, %hi(_ZNSt6thread4joinEv)
	addi	a1, a1, %lo(_ZNSt6thread4joinEv)
	sw	a1, 4(sp)
	sw	zero, 8(sp)
	addi	a0, a0, 20
	sw	a0, 0(sp)
	addi	a0, sp, 4
	sw	a0, 12(sp)
	mv	a0, sp
.Lpcrel_hi0:
	auipc	a1, %tls_ie_pcrel_hi(_ZSt15__once_callable)
	lw	s0, %pcrel_lo(.Lpcrel_hi0)(a1)
	sw	a0, 16(sp)
.Lpcrel_hi1:
	auipc	a0, %tls_ie_pcrel_hi(_ZSt11__once_call)
	lw	s1, %pcrel_lo(.Lpcrel_hi1)(a0)
	add	s0, s0, tp
	addi	a0, sp, 12
	sw	a0, 0(s0)
	add	s1, s1, tp
	lui	a0, %hi(_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMSt6threadFvvEJPS3_EEvRS_OT_DpOT0_EUlvE_EERS8_ENUlvE_8__invokeEv)
	addi	a0, a0, %lo(_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMSt6threadFvvEJPS3_EEvRS_OT_DpOT0_EUlvE_EERS8_ENUlvE_8__invokeEv)
	sw	a0, 0(s1)
.Ltmp347:
	lui	a0, %hi(__once_proxy)
	addi	a1, a0, %lo(__once_proxy)
	mv	a0, a2
	call	pthread_once
.Ltmp348:
# %bb.1:
	bnez	a0, .LBB46_3
# %bb.2:
	sw	zero, 0(s0)
	sw	zero, 0(s1)
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB46_3:
.Ltmp349:
	call	_ZSt20__throw_system_errori
.Ltmp350:
# %bb.4:
.LBB46_5:
.Ltmp351:
	sw	zero, 0(s0)
	sw	zero, 0(s1)
	call	_Unwind_Resume
.Lfunc_end46:
	.size	_ZNSt13__future_base21_Async_state_commonV217_M_complete_asyncEv, .Lfunc_end46-_ZNSt13__future_base21_Async_state_commonV217_M_complete_asyncEv
	.cfi_endproc
	.section	.gcc_except_table._ZNSt13__future_base21_Async_state_commonV217_M_complete_asyncEv,"aG",@progbits,_ZNSt13__future_base21_Async_state_commonV217_M_complete_asyncEv,comdat
	.p2align	2, 0x0
GCC_except_table46:
.Lexception18:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end18-.Lcst_begin18
.Lcst_begin18:
	.word	.Ltmp347-.Lfunc_begin18         # >> Call Site 1 <<
	.word	.Ltmp350-.Ltmp347               #   Call between .Ltmp347 and .Ltmp350
	.word	.Ltmp351-.Lfunc_begin18         #     jumps to .Ltmp351
	.byte	0                               #   On action: cleanup
	.word	.Ltmp350-.Lfunc_begin18         # >> Call Site 2 <<
	.word	.Lfunc_end46-.Ltmp350           #   Call between .Ltmp350 and .Lfunc_end46
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end18:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNKSt13__future_base13_State_baseV221_M_is_deferred_futureEv,"axG",@progbits,_ZNKSt13__future_base13_State_baseV221_M_is_deferred_futureEv,comdat
	.weak	_ZNKSt13__future_base13_State_baseV221_M_is_deferred_futureEv # -- Begin function _ZNKSt13__future_base13_State_baseV221_M_is_deferred_futureEv
	.p2align	1
	.type	_ZNKSt13__future_base13_State_baseV221_M_is_deferred_futureEv,@function
_ZNKSt13__future_base13_State_baseV221_M_is_deferred_futureEv: # @_ZNKSt13__future_base13_State_baseV221_M_is_deferred_futureEv
# %bb.0:
	li	a0, 0
	ret
.Lfunc_end47:
	.size	_ZNKSt13__future_base13_State_baseV221_M_is_deferred_futureEv, .Lfunc_end47-_ZNKSt13__future_base13_State_baseV221_M_is_deferred_futureEv
                                        # -- End function
	.section	.text._ZNSt13__future_base21_Async_state_commonV2D2Ev,"axG",@progbits,_ZNSt13__future_base21_Async_state_commonV2D2Ev,comdat
	.weak	_ZNSt13__future_base21_Async_state_commonV2D2Ev # -- Begin function _ZNSt13__future_base21_Async_state_commonV2D2Ev
	.p2align	1
	.type	_ZNSt13__future_base21_Async_state_commonV2D2Ev,@function
_ZNSt13__future_base21_Async_state_commonV2D2Ev: # @_ZNSt13__future_base21_Async_state_commonV2D2Ev
.Lfunc_begin19:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception19
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	mv	s0, a0
	lw	a0, 20(a0)
	lui	a1, %hi(_ZTVNSt13__future_base21_Async_state_commonV2E+8)
	addi	a1, a1, %lo(_ZTVNSt13__future_base21_Async_state_commonV2E+8)
	sw	a1, 0(s0)
	bnez	a0, .LBB48_4
# %bb.1:
	lw	a0, 4(s0)
	lui	a1, %hi(_ZTVNSt13__future_base13_State_baseV2E+8)
	addi	a1, a1, %lo(_ZTVNSt13__future_base13_State_baseV2E+8)
	sw	a1, 0(s0)
	beqz	a0, .LBB48_3
# %bb.2:
	lw	a1, 0(a0)
	lw	a1, 0(a1)
.Ltmp352:
	jalr	a1
.Ltmp353:
.LBB48_3:
	sw	zero, 4(s0)
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.LBB48_4:
	call	_ZSt9terminatev
.LBB48_5:
.Ltmp354:
	call	__clang_call_terminate
.Lfunc_end48:
	.size	_ZNSt13__future_base21_Async_state_commonV2D2Ev, .Lfunc_end48-_ZNSt13__future_base21_Async_state_commonV2D2Ev
	.cfi_endproc
	.section	.gcc_except_table._ZNSt13__future_base21_Async_state_commonV2D2Ev,"aG",@progbits,_ZNSt13__future_base21_Async_state_commonV2D2Ev,comdat
	.p2align	2, 0x0
GCC_except_table48:
.Lexception19:
	.byte	255                             # @LPStart Encoding = omit
	.byte	155                             # @TType Encoding = indirect pcrel sdata4
	.uleb128 .Lttbase13-.Lttbaseref13
.Lttbaseref13:
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end19-.Lcst_begin19
.Lcst_begin19:
	.word	.Ltmp352-.Lfunc_begin19         # >> Call Site 1 <<
	.word	.Ltmp353-.Ltmp352               #   Call between .Ltmp352 and .Ltmp353
	.word	.Ltmp354-.Lfunc_begin19         #     jumps to .Ltmp354
	.byte	1                               #   On action: 1
	.word	.Ltmp353-.Lfunc_begin19         # >> Call Site 2 <<
	.word	.Lfunc_end48-.Ltmp353           #   Call between .Ltmp353 and .Lfunc_end48
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end19:
	.byte	1                               # >> Action Record 1 <<
                                        #   Catch TypeInfo 1
	.byte	0                               #   No further actions
	.p2align	2, 0x0
                                        # >> Catch TypeInfos <<
	.word	0                               # TypeInfo 1
.Lttbase13:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSt13__future_base21_Async_state_commonV2D0Ev,"axG",@progbits,_ZNSt13__future_base21_Async_state_commonV2D0Ev,comdat
	.weak	_ZNSt13__future_base21_Async_state_commonV2D0Ev # -- Begin function _ZNSt13__future_base21_Async_state_commonV2D0Ev
	.p2align	1
	.type	_ZNSt13__future_base21_Async_state_commonV2D0Ev,@function
_ZNSt13__future_base21_Async_state_commonV2D0Ev: # @_ZNSt13__future_base21_Async_state_commonV2D0Ev
.Lfunc_begin20:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception20
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	lw	a1, 20(a0)
	lui	a2, %hi(_ZTVNSt13__future_base21_Async_state_commonV2E+8)
	addi	a2, a2, %lo(_ZTVNSt13__future_base21_Async_state_commonV2E+8)
	sw	a2, 0(a0)
	bnez	a1, .LBB49_4
# %bb.1:
	lw	a1, 4(a0)
	lui	a2, %hi(_ZTVNSt13__future_base13_State_baseV2E+8)
	addi	a2, a2, %lo(_ZTVNSt13__future_base13_State_baseV2E+8)
	sw	a2, 0(a0)
	beqz	a1, .LBB49_3
# %bb.2:
	lw	a2, 0(a1)
	lw	a2, 0(a2)
.Ltmp355:
	mv	s0, a0
	mv	a0, a1
	jalr	a2
	mv	a0, s0
.Ltmp356:
.LBB49_3:
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	tail	_ZdlPv
.LBB49_4:
	call	_ZSt9terminatev
.LBB49_5:
.Ltmp357:
	call	__clang_call_terminate
.Lfunc_end49:
	.size	_ZNSt13__future_base21_Async_state_commonV2D0Ev, .Lfunc_end49-_ZNSt13__future_base21_Async_state_commonV2D0Ev
	.cfi_endproc
	.section	.gcc_except_table._ZNSt13__future_base21_Async_state_commonV2D0Ev,"aG",@progbits,_ZNSt13__future_base21_Async_state_commonV2D0Ev,comdat
	.p2align	2, 0x0
GCC_except_table49:
.Lexception20:
	.byte	255                             # @LPStart Encoding = omit
	.byte	155                             # @TType Encoding = indirect pcrel sdata4
	.uleb128 .Lttbase14-.Lttbaseref14
.Lttbaseref14:
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end20-.Lcst_begin20
.Lcst_begin20:
	.word	.Ltmp355-.Lfunc_begin20         # >> Call Site 1 <<
	.word	.Ltmp356-.Ltmp355               #   Call between .Ltmp355 and .Ltmp356
	.word	.Ltmp357-.Lfunc_begin20         #     jumps to .Ltmp357
	.byte	1                               #   On action: 1
	.word	.Ltmp356-.Lfunc_begin20         # >> Call Site 2 <<
	.word	.Lfunc_end49-.Ltmp356           #   Call between .Ltmp356 and .Lfunc_end49
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end20:
	.byte	1                               # >> Action Record 1 <<
                                        #   Catch TypeInfo 1
	.byte	0                               #   No further actions
	.p2align	2, 0x0
                                        # >> Catch TypeInfos <<
	.word	0                               # TypeInfo 1
.Lttbase14:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSt13__future_base13_State_baseV2D2Ev,"axG",@progbits,_ZNSt13__future_base13_State_baseV2D2Ev,comdat
	.weak	_ZNSt13__future_base13_State_baseV2D2Ev # -- Begin function _ZNSt13__future_base13_State_baseV2D2Ev
	.p2align	1
	.type	_ZNSt13__future_base13_State_baseV2D2Ev,@function
_ZNSt13__future_base13_State_baseV2D2Ev: # @_ZNSt13__future_base13_State_baseV2D2Ev
.Lfunc_begin21:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception21
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	mv	s0, a0
	lw	a0, 4(a0)
	lui	a1, %hi(_ZTVNSt13__future_base13_State_baseV2E+8)
	addi	a1, a1, %lo(_ZTVNSt13__future_base13_State_baseV2E+8)
	sw	a1, 0(s0)
	beqz	a0, .LBB50_2
# %bb.1:
	lw	a1, 0(a0)
	lw	a1, 0(a1)
.Ltmp358:
	jalr	a1
.Ltmp359:
.LBB50_2:
	sw	zero, 4(s0)
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.LBB50_3:
.Ltmp360:
	call	__clang_call_terminate
.Lfunc_end50:
	.size	_ZNSt13__future_base13_State_baseV2D2Ev, .Lfunc_end50-_ZNSt13__future_base13_State_baseV2D2Ev
	.cfi_endproc
	.section	.gcc_except_table._ZNSt13__future_base13_State_baseV2D2Ev,"aG",@progbits,_ZNSt13__future_base13_State_baseV2D2Ev,comdat
	.p2align	2, 0x0
GCC_except_table50:
.Lexception21:
	.byte	255                             # @LPStart Encoding = omit
	.byte	155                             # @TType Encoding = indirect pcrel sdata4
	.uleb128 .Lttbase15-.Lttbaseref15
.Lttbaseref15:
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end21-.Lcst_begin21
.Lcst_begin21:
	.word	.Ltmp358-.Lfunc_begin21         # >> Call Site 1 <<
	.word	.Ltmp359-.Ltmp358               #   Call between .Ltmp358 and .Ltmp359
	.word	.Ltmp360-.Lfunc_begin21         #     jumps to .Ltmp360
	.byte	1                               #   On action: 1
.Lcst_end21:
	.byte	1                               # >> Action Record 1 <<
                                        #   Catch TypeInfo 1
	.byte	0                               #   No further actions
	.p2align	2, 0x0
                                        # >> Catch TypeInfos <<
	.word	0                               # TypeInfo 1
.Lttbase15:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSt13__future_base13_State_baseV2D0Ev,"axG",@progbits,_ZNSt13__future_base13_State_baseV2D0Ev,comdat
	.weak	_ZNSt13__future_base13_State_baseV2D0Ev # -- Begin function _ZNSt13__future_base13_State_baseV2D0Ev
	.p2align	1
	.type	_ZNSt13__future_base13_State_baseV2D0Ev,@function
_ZNSt13__future_base13_State_baseV2D0Ev: # @_ZNSt13__future_base13_State_baseV2D0Ev
.Lfunc_begin22:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception22
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	lw	a1, 4(a0)
	lui	a2, %hi(_ZTVNSt13__future_base13_State_baseV2E+8)
	addi	a2, a2, %lo(_ZTVNSt13__future_base13_State_baseV2E+8)
	sw	a2, 0(a0)
	beqz	a1, .LBB51_2
# %bb.1:
	lw	a2, 0(a1)
	lw	a2, 0(a2)
.Ltmp361:
	mv	s0, a0
	mv	a0, a1
	jalr	a2
	mv	a0, s0
.Ltmp362:
.LBB51_2:
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	tail	_ZdlPv
.LBB51_3:
.Ltmp363:
	call	__clang_call_terminate
.Lfunc_end51:
	.size	_ZNSt13__future_base13_State_baseV2D0Ev, .Lfunc_end51-_ZNSt13__future_base13_State_baseV2D0Ev
	.cfi_endproc
	.section	.gcc_except_table._ZNSt13__future_base13_State_baseV2D0Ev,"aG",@progbits,_ZNSt13__future_base13_State_baseV2D0Ev,comdat
	.p2align	2, 0x0
GCC_except_table51:
.Lexception22:
	.byte	255                             # @LPStart Encoding = omit
	.byte	155                             # @TType Encoding = indirect pcrel sdata4
	.uleb128 .Lttbase16-.Lttbaseref16
.Lttbaseref16:
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end22-.Lcst_begin22
.Lcst_begin22:
	.word	.Ltmp361-.Lfunc_begin22         # >> Call Site 1 <<
	.word	.Ltmp362-.Ltmp361               #   Call between .Ltmp361 and .Ltmp362
	.word	.Ltmp363-.Lfunc_begin22         #     jumps to .Ltmp363
	.byte	1                               #   On action: 1
.Lcst_end22:
	.byte	1                               # >> Action Record 1 <<
                                        #   Catch TypeInfo 1
	.byte	0                               #   No further actions
	.p2align	2, 0x0
                                        # >> Catch TypeInfos <<
	.word	0                               # TypeInfo 1
.Lttbase16:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSt13__future_base13_State_baseV217_M_complete_asyncEv,"axG",@progbits,_ZNSt13__future_base13_State_baseV217_M_complete_asyncEv,comdat
	.weak	_ZNSt13__future_base13_State_baseV217_M_complete_asyncEv # -- Begin function _ZNSt13__future_base13_State_baseV217_M_complete_asyncEv
	.p2align	1
	.type	_ZNSt13__future_base13_State_baseV217_M_complete_asyncEv,@function
_ZNSt13__future_base13_State_baseV217_M_complete_asyncEv: # @_ZNSt13__future_base13_State_baseV217_M_complete_asyncEv
# %bb.0:
	ret
.Lfunc_end52:
	.size	_ZNSt13__future_base13_State_baseV217_M_complete_asyncEv, .Lfunc_end52-_ZNSt13__future_base13_State_baseV217_M_complete_asyncEv
                                        # -- End function
	.section	.text._ZNSt13__future_base7_ResultIiE10_M_destroyEv,"axG",@progbits,_ZNSt13__future_base7_ResultIiE10_M_destroyEv,comdat
	.weak	_ZNSt13__future_base7_ResultIiE10_M_destroyEv # -- Begin function _ZNSt13__future_base7_ResultIiE10_M_destroyEv
	.p2align	1
	.type	_ZNSt13__future_base7_ResultIiE10_M_destroyEv,@function
_ZNSt13__future_base7_ResultIiE10_M_destroyEv: # @_ZNSt13__future_base7_ResultIiE10_M_destroyEv
# %bb.0:
	lw	a1, 0(a0)
	lw	a5, 8(a1)
	jr	a5
.Lfunc_end53:
	.size	_ZNSt13__future_base7_ResultIiE10_M_destroyEv, .Lfunc_end53-_ZNSt13__future_base7_ResultIiE10_M_destroyEv
                                        # -- End function
	.section	.text._ZNSt13__future_base7_ResultIiED2Ev,"axG",@progbits,_ZNSt13__future_base7_ResultIiED2Ev,comdat
	.weak	_ZNSt13__future_base7_ResultIiED2Ev # -- Begin function _ZNSt13__future_base7_ResultIiED2Ev
	.p2align	1
	.type	_ZNSt13__future_base7_ResultIiED2Ev,@function
_ZNSt13__future_base7_ResultIiED2Ev:    # @_ZNSt13__future_base7_ResultIiED2Ev
# %bb.0:
	lui	a1, %hi(_ZTVNSt13__future_base7_ResultIiEE+8)
	addi	a1, a1, %lo(_ZTVNSt13__future_base7_ResultIiEE+8)
	sw	a1, 0(a0)
	tail	_ZNSt13__future_base12_Result_baseD2Ev
.Lfunc_end54:
	.size	_ZNSt13__future_base7_ResultIiED2Ev, .Lfunc_end54-_ZNSt13__future_base7_ResultIiED2Ev
                                        # -- End function
	.section	.text._ZNSt13__future_base7_ResultIiED0Ev,"axG",@progbits,_ZNSt13__future_base7_ResultIiED0Ev,comdat
	.weak	_ZNSt13__future_base7_ResultIiED0Ev # -- Begin function _ZNSt13__future_base7_ResultIiED0Ev
	.p2align	1
	.type	_ZNSt13__future_base7_ResultIiED0Ev,@function
_ZNSt13__future_base7_ResultIiED0Ev:    # @_ZNSt13__future_base7_ResultIiED0Ev
# %bb.0:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	mv	s0, a0
	lui	a0, %hi(_ZTVNSt13__future_base7_ResultIiEE+8)
	addi	a0, a0, %lo(_ZTVNSt13__future_base7_ResultIiEE+8)
	sw	a0, 0(s0)
	mv	a0, s0
	call	_ZNSt13__future_base12_Result_baseD2Ev
	mv	a0, s0
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	tail	_ZdlPv
.Lfunc_end55:
	.size	_ZNSt13__future_base7_ResultIiED0Ev, .Lfunc_end55-_ZNSt13__future_base7_ResultIiED0Ev
                                        # -- End function
	.section	.text._ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb,"axG",@progbits,_ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb,comdat
	.weak	_ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb # -- Begin function _ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb
	.p2align	1
	.type	_ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb,@function
_ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb: # @_ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb
.Lfunc_begin23:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception23
# %bb.0:
	addi	sp, sp, -64
	.cfi_def_cfa_offset 64
	sw	ra, 60(sp)                      # 4-byte Folded Spill
	sw	s0, 56(sp)                      # 4-byte Folded Spill
	sw	s1, 52(sp)                      # 4-byte Folded Spill
	sw	s2, 48(sp)                      # 4-byte Folded Spill
	sw	s3, 44(sp)                      # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	mv	s2, a2
	mv	s3, a0
	sb	zero, 27(sp)
	addi	a0, a0, 16
	lui	a2, %hi(_ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb)
	addi	a2, a2, %lo(_ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb)
	sw	a2, 16(sp)
	sw	zero, 20(sp)
	sw	s3, 12(sp)
	sw	a1, 8(sp)
	addi	a1, sp, 27
	sw	a1, 4(sp)
	addi	a1, sp, 16
	sw	a1, 28(sp)
	addi	a1, sp, 12
	sw	a1, 32(sp)
	addi	a1, sp, 8
	sw	a1, 36(sp)
	addi	a1, sp, 4
.Lpcrel_hi2:
	auipc	a2, %tls_ie_pcrel_hi(_ZSt15__once_callable)
	lw	s0, %pcrel_lo(.Lpcrel_hi2)(a2)
	sw	a1, 40(sp)
.Lpcrel_hi3:
	auipc	a1, %tls_ie_pcrel_hi(_ZSt11__once_call)
	lw	s1, %pcrel_lo(.Lpcrel_hi3)(a1)
	add	s0, s0, tp
	addi	a1, sp, 28
	sw	a1, 0(s0)
	add	s1, s1, tp
	lui	a1, %hi(_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMNSt13__future_base13_State_baseV2EFvPSt8functionIFSt10unique_ptrINS3_12_Result_baseENS7_8_DeleterEEvEEPbEJPS4_SC_SD_EEvRS_OT_DpOT0_EUlvE_EERSI_ENUlvE_8__invokeEv)
	addi	a1, a1, %lo(_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMNSt13__future_base13_State_baseV2EFvPSt8functionIFSt10unique_ptrINS3_12_Result_baseENS7_8_DeleterEEvEEPbEJPS4_SC_SD_EEvRS_OT_DpOT0_EUlvE_EERSI_ENUlvE_8__invokeEv)
	sw	a1, 0(s1)
.Ltmp364:
	lui	a1, %hi(__once_proxy)
	addi	a1, a1, %lo(__once_proxy)
	call	pthread_once
.Ltmp365:
# %bb.1:
	bnez	a0, .LBB56_7
# %bb.2:
	lbu	a0, 27(sp)
	sw	zero, 0(s0)
	sw	zero, 0(s1)
	beqz	a0, .LBB56_5
# %bb.3:
	addi	a0, s3, 8
	li	a1, 1
	amoswap.w.rl	a1, a1, (a0)
	bgez	a1, .LBB56_6
# %bb.4:
	call	_ZNSt28__atomic_futex_unsigned_base19_M_futex_notify_allEPj
	j	.LBB56_6
.LBB56_5:
	beqz	s2, .LBB56_9
.LBB56_6:
	lw	ra, 60(sp)                      # 4-byte Folded Reload
	lw	s0, 56(sp)                      # 4-byte Folded Reload
	lw	s1, 52(sp)                      # 4-byte Folded Reload
	lw	s2, 48(sp)                      # 4-byte Folded Reload
	lw	s3, 44(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 64
	ret
.LBB56_7:
.Ltmp366:
	call	_ZSt20__throw_system_errori
.Ltmp367:
# %bb.8:
.LBB56_9:
	li	a0, 2
	call	_ZSt20__throw_future_errori
.LBB56_10:
.Ltmp368:
	sw	zero, 0(s0)
	sw	zero, 0(s1)
	call	_Unwind_Resume
.Lfunc_end56:
	.size	_ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb, .Lfunc_end56-_ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb
	.cfi_endproc
	.section	.gcc_except_table._ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb,"aG",@progbits,_ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb,comdat
	.p2align	2, 0x0
GCC_except_table56:
.Lexception23:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end23-.Lcst_begin23
.Lcst_begin23:
	.word	.Ltmp364-.Lfunc_begin23         # >> Call Site 1 <<
	.word	.Ltmp365-.Ltmp364               #   Call between .Ltmp364 and .Ltmp365
	.word	.Ltmp368-.Lfunc_begin23         #     jumps to .Ltmp368
	.byte	0                               #   On action: cleanup
	.word	.Ltmp365-.Lfunc_begin23         # >> Call Site 2 <<
	.word	.Ltmp366-.Ltmp365               #   Call between .Ltmp365 and .Ltmp366
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp366-.Lfunc_begin23         # >> Call Site 3 <<
	.word	.Ltmp367-.Ltmp366               #   Call between .Ltmp366 and .Ltmp367
	.word	.Ltmp368-.Lfunc_begin23         #     jumps to .Ltmp368
	.byte	0                               #   On action: cleanup
	.word	.Ltmp367-.Lfunc_begin23         # >> Call Site 4 <<
	.word	.Lfunc_end56-.Ltmp367           #   Call between .Ltmp367 and .Lfunc_end56
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end23:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSt13__future_base13_State_baseV216_M_break_promiseESt10unique_ptrINS_12_Result_baseENS2_8_DeleterEE,"axG",@progbits,_ZNSt13__future_base13_State_baseV216_M_break_promiseESt10unique_ptrINS_12_Result_baseENS2_8_DeleterEE,comdat
	.weak	_ZNSt13__future_base13_State_baseV216_M_break_promiseESt10unique_ptrINS_12_Result_baseENS2_8_DeleterEE # -- Begin function _ZNSt13__future_base13_State_baseV216_M_break_promiseESt10unique_ptrINS_12_Result_baseENS2_8_DeleterEE
	.p2align	1
	.type	_ZNSt13__future_base13_State_baseV216_M_break_promiseESt10unique_ptrINS_12_Result_baseENS2_8_DeleterEE,@function
_ZNSt13__future_base13_State_baseV216_M_break_promiseESt10unique_ptrINS_12_Result_baseENS2_8_DeleterEE: # @_ZNSt13__future_base13_State_baseV216_M_break_promiseESt10unique_ptrINS_12_Result_baseENS2_8_DeleterEE
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -48
	.cfi_def_cfa_offset 48
	sw	ra, 44(sp)                      # 4-byte Folded Spill
	sw	s0, 40(sp)                      # 4-byte Folded Spill
	sw	s1, 36(sp)                      # 4-byte Folded Spill
	sw	s2, 32(sp)                      # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	mv	s0, a1
	lw	a1, 0(a1)
	beqz	a1, .LBB57_6
# %bb.1:
	mv	s2, a0
	call	_ZSt15future_categoryv
	mv	a2, a0
	addi	a0, sp, 8
	li	a1, 4
	call	_ZNSt12future_errorC2ESt10error_code
	li	a0, 16
	call	__cxa_allocate_exception
	mv	s1, a0
	lui	a0, %hi(_ZTISt12future_error)
	addi	a1, a0, %lo(_ZTISt12future_error)
	lui	a0, %hi(_ZNSt15__exception_ptr12__dest_thunkISt12future_errorEEvPv)
	addi	a2, a0, %lo(_ZNSt15__exception_ptr12__dest_thunkISt12future_errorEEvPv)
	mv	a0, s1
	call	__cxa_init_primary_exception
	addi	a1, sp, 8
	mv	a0, s1
	call	_ZNSt11logic_errorC2ERKS_
	lui	a0, %hi(_ZTVSt12future_error+8)
	addi	a0, a0, %lo(_ZTVSt12future_error+8)
	sw	a0, 0(s1)
	lw	a0, 20(sp)
	lw	a1, 16(sp)
	sw	a0, 12(s1)
	sw	a1, 8(s1)
	addi	a0, sp, 24
	mv	a1, s1
	call	_ZNSt15__exception_ptr13exception_ptrC1EPv
	lw	a0, 0(s0)
	lw	a1, 4(a0)
	lw	a2, 24(sp)
	sw	zero, 24(sp)
	sw	a1, 28(sp)
	sw	a2, 4(a0)
	beqz	a1, .LBB57_4
# %bb.2:
	addi	a0, sp, 28
	call	_ZNSt15__exception_ptr13exception_ptr10_M_releaseEv
	lw	a0, 24(sp)
	beqz	a0, .LBB57_4
# %bb.3:
	addi	a0, sp, 24
	call	_ZNSt15__exception_ptr13exception_ptr10_M_releaseEv
.LBB57_4:
	addi	a0, sp, 8
	call	_ZNSt12future_errorD1Ev
	lw	a0, 0(s0)
	lw	a1, 4(s2)
	sw	a0, 4(s2)
	sw	a1, 0(s0)
	addi	a0, s2, 8
	li	a1, 1
	amoswap.w.rl	a1, a1, (a0)
	bgez	a1, .LBB57_6
# %bb.5:
	call	_ZNSt28__atomic_futex_unsigned_base19_M_futex_notify_allEPj
.LBB57_6:
	lw	ra, 44(sp)                      # 4-byte Folded Reload
	lw	s0, 40(sp)                      # 4-byte Folded Reload
	lw	s1, 36(sp)                      # 4-byte Folded Reload
	lw	s2, 32(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 48
	ret
.Lfunc_end57:
	.size	_ZNSt13__future_base13_State_baseV216_M_break_promiseESt10unique_ptrINS_12_Result_baseENS2_8_DeleterEE, .Lfunc_end57-_ZNSt13__future_base13_State_baseV216_M_break_promiseESt10unique_ptrINS_12_Result_baseENS2_8_DeleterEE
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb,"axG",@progbits,_ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb,comdat
	.weak	_ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb # -- Begin function _ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb
	.p2align	1
	.type	_ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb,@function
_ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb: # @_ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb
.Lfunc_begin24:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception24
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	sw	s1, 4(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	lw	a3, 8(a1)
	beqz	a3, .LBB58_4
# %bb.1:
	mv	s1, a2
	mv	s0, a0
	lw	a2, 12(a1)
	mv	a0, sp
	jalr	a2
	lw	a1, 0(sp)
	lw	a0, 4(s0)
	li	a2, 1
	sb	a2, 0(s1)
	sw	a1, 4(s0)
	sw	a0, 0(sp)
	beqz	a0, .LBB58_3
# %bb.2:
	lw	a1, 0(a0)
	lw	a1, 0(a1)
.Ltmp369:
	jalr	a1
.Ltmp370:
.LBB58_3:
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	lw	s1, 4(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.LBB58_4:
	call	_ZSt25__throw_bad_function_callv
.LBB58_5:
.Ltmp371:
	call	__clang_call_terminate
.Lfunc_end58:
	.size	_ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb, .Lfunc_end58-_ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb
	.cfi_endproc
	.section	.gcc_except_table._ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb,"aG",@progbits,_ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb,comdat
	.p2align	2, 0x0
GCC_except_table58:
.Lexception24:
	.byte	255                             # @LPStart Encoding = omit
	.byte	155                             # @TType Encoding = indirect pcrel sdata4
	.uleb128 .Lttbase17-.Lttbaseref17
.Lttbaseref17:
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end24-.Lcst_begin24
.Lcst_begin24:
	.word	.Lfunc_begin24-.Lfunc_begin24   # >> Call Site 1 <<
	.word	.Ltmp369-.Lfunc_begin24         #   Call between .Lfunc_begin24 and .Ltmp369
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp369-.Lfunc_begin24         # >> Call Site 2 <<
	.word	.Ltmp370-.Ltmp369               #   Call between .Ltmp369 and .Ltmp370
	.word	.Ltmp371-.Lfunc_begin24         #     jumps to .Ltmp371
	.byte	1                               #   On action: 1
	.word	.Ltmp370-.Lfunc_begin24         # >> Call Site 3 <<
	.word	.Lfunc_end58-.Ltmp370           #   Call between .Ltmp370 and .Lfunc_end58
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end24:
	.byte	1                               # >> Action Record 1 <<
                                        #   Catch TypeInfo 1
	.byte	0                               #   No further actions
	.p2align	2, 0x0
                                        # >> Catch TypeInfos <<
	.word	0                               # TypeInfo 1
.Lttbase17:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMNSt13__future_base13_State_baseV2EFvPSt8functionIFSt10unique_ptrINS3_12_Result_baseENS7_8_DeleterEEvEEPbEJPS4_SC_SD_EEvRS_OT_DpOT0_EUlvE_EERSI_ENUlvE_8__invokeEv,"axG",@progbits,_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMNSt13__future_base13_State_baseV2EFvPSt8functionIFSt10unique_ptrINS3_12_Result_baseENS7_8_DeleterEEvEEPbEJPS4_SC_SD_EEvRS_OT_DpOT0_EUlvE_EERSI_ENUlvE_8__invokeEv,comdat
	.weak	_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMNSt13__future_base13_State_baseV2EFvPSt8functionIFSt10unique_ptrINS3_12_Result_baseENS7_8_DeleterEEvEEPbEJPS4_SC_SD_EEvRS_OT_DpOT0_EUlvE_EERSI_ENUlvE_8__invokeEv # -- Begin function _ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMNSt13__future_base13_State_baseV2EFvPSt8functionIFSt10unique_ptrINS3_12_Result_baseENS7_8_DeleterEEvEEPbEJPS4_SC_SD_EEvRS_OT_DpOT0_EUlvE_EERSI_ENUlvE_8__invokeEv
	.p2align	1
	.type	_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMNSt13__future_base13_State_baseV2EFvPSt8functionIFSt10unique_ptrINS3_12_Result_baseENS7_8_DeleterEEvEEPbEJPS4_SC_SD_EEvRS_OT_DpOT0_EUlvE_EERSI_ENUlvE_8__invokeEv,@function
_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMNSt13__future_base13_State_baseV2EFvPSt8functionIFSt10unique_ptrINS3_12_Result_baseENS7_8_DeleterEEvEEPbEJPS4_SC_SD_EEvRS_OT_DpOT0_EUlvE_EERSI_ENUlvE_8__invokeEv: # @_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMNSt13__future_base13_State_baseV2EFvPSt8functionIFSt10unique_ptrINS3_12_Result_baseENS7_8_DeleterEEvEEPbEJPS4_SC_SD_EEvRS_OT_DpOT0_EUlvE_EERSI_ENUlvE_8__invokeEv
	.cfi_startproc
# %bb.0:
.Lpcrel_hi4:
	auipc	a0, %tls_ie_pcrel_hi(_ZSt15__once_callable)
	lw	a0, %pcrel_lo(.Lpcrel_hi4)(a0)
	add	a0, a0, tp
	lw	a0, 0(a0)
	lw	a2, 4(a0)
	lw	a3, 0(a0)
	lw	a6, 8(a0)
	lw	a4, 0(a2)
	lw	a5, 0(a3)
	lw	a3, 4(a3)
	lw	a2, 12(a0)
	andi	a1, a5, 1
	add	a0, a4, a3
	beqz	a1, .LBB59_2
# %bb.1:
	lw	a1, 0(a0)
	add	a1, a1, a5
	lw	a5, -1(a1)
.LBB59_2:
	lw	a1, 0(a6)
	lw	a2, 0(a2)
	jr	a5
.Lfunc_end59:
	.size	_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMNSt13__future_base13_State_baseV2EFvPSt8functionIFSt10unique_ptrINS3_12_Result_baseENS7_8_DeleterEEvEEPbEJPS4_SC_SD_EEvRS_OT_DpOT0_EUlvE_EERSI_ENUlvE_8__invokeEv, .Lfunc_end59-_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMNSt13__future_base13_State_baseV2EFvPSt8functionIFSt10unique_ptrINS3_12_Result_baseENS7_8_DeleterEEvEEPbEJPS4_SC_SD_EEvRS_OT_DpOT0_EUlvE_EERSI_ENUlvE_8__invokeEv
	.cfi_endproc
                                        # -- End function
	.text
	.p2align	1                               # -- Begin function _ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEEE9_M_invokeERKSt9_Any_data
	.type	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEEE9_M_invokeERKSt9_Any_data,@function
_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEEE9_M_invokeERKSt9_Any_data: # @"_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEEE9_M_invokeERKSt9_Any_data"
	.cfi_startproc
# %bb.0:
	lw	a2, 4(a1)
	lw	a1, 0(a1)
	lw	a2, 0(a2)
	lw	a3, 0(a1)
	slli	a2, a2, 1
	sw	a2, 8(a3)
	li	a2, 1
	sb	a2, 12(a3)
	sw	zero, 0(a1)
	sw	a3, 0(a0)
	ret
.Lfunc_end60:
	.size	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEEE9_M_invokeERKSt9_Any_data, .Lfunc_end60-_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEEE9_M_invokeERKSt9_Any_data
	.cfi_endproc
                                        # -- End function
	.p2align	1                               # -- Begin function _ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEEE10_M_managerERSt9_Any_dataRKSI_St18_Manager_operation
	.type	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEEE10_M_managerERSt9_Any_dataRKSI_St18_Manager_operation,@function
_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEEE10_M_managerERSt9_Any_dataRKSI_St18_Manager_operation: # @"_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEEE10_M_managerERSt9_Any_dataRKSI_St18_Manager_operation"
	.cfi_startproc
# %bb.0:
	li	a3, 2
	beq	a2, a3, .LBB61_4
# %bb.1:
	li	a3, 1
	beq	a2, a3, .LBB61_5
# %bb.2:
	bnez	a2, .LBB61_6
# %bb.3:
	lui	a1, %hi(_ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEE)
	addi	a1, a1, %lo(_ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEE)
	j	.LBB61_5
.LBB61_4:
	lw	a2, 4(a1)
	lw	a1, 0(a1)
	sw	a2, 4(a0)
.LBB61_5:
	sw	a1, 0(a0)
.LBB61_6:
	li	a0, 0
	ret
.Lfunc_end61:
	.size	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEEE10_M_managerERSt9_Any_dataRKSI_St18_Manager_operation, .Lfunc_end61-_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEEE10_M_managerERSt9_Any_dataRKSI_St18_Manager_operation
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSt15__exception_ptr12__dest_thunkISt12future_errorEEvPv,"axG",@progbits,_ZNSt15__exception_ptr12__dest_thunkISt12future_errorEEvPv,comdat
	.weak	_ZNSt15__exception_ptr12__dest_thunkISt12future_errorEEvPv # -- Begin function _ZNSt15__exception_ptr12__dest_thunkISt12future_errorEEvPv
	.p2align	1
	.type	_ZNSt15__exception_ptr12__dest_thunkISt12future_errorEEvPv,@function
_ZNSt15__exception_ptr12__dest_thunkISt12future_errorEEvPv: # @_ZNSt15__exception_ptr12__dest_thunkISt12future_errorEEvPv
# %bb.0:
	lw	a1, 0(a0)
	lw	a5, 0(a1)
	jr	a5
.Lfunc_end62:
	.size	_ZNSt15__exception_ptr12__dest_thunkISt12future_errorEEvPv, .Lfunc_end62-_ZNSt15__exception_ptr12__dest_thunkISt12future_errorEEvPv
                                        # -- End function
	.section	.text._ZNSt12future_errorC2ESt10error_code,"axG",@progbits,_ZNSt12future_errorC2ESt10error_code,comdat
	.weak	_ZNSt12future_errorC2ESt10error_code # -- Begin function _ZNSt12future_errorC2ESt10error_code
	.p2align	1
	.type	_ZNSt12future_errorC2ESt10error_code,@function
_ZNSt12future_errorC2ESt10error_code:   # @_ZNSt12future_errorC2ESt10error_code
.Lfunc_begin25:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception25
# %bb.0:
	addi	sp, sp, -80
	.cfi_def_cfa_offset 80
	sw	ra, 76(sp)                      # 4-byte Folded Spill
	sw	s0, 72(sp)                      # 4-byte Folded Spill
	sw	s1, 68(sp)                      # 4-byte Folded Spill
	sw	s2, 64(sp)                      # 4-byte Folded Spill
	sw	s3, 60(sp)                      # 4-byte Folded Spill
	sw	s4, 56(sp)                      # 4-byte Folded Spill
	sw	s5, 52(sp)                      # 4-byte Folded Spill
	sw	s6, 48(sp)                      # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	.cfi_offset s4, -24
	.cfi_offset s5, -28
	.cfi_offset s6, -32
	mv	s4, a2
	lw	a2, 0(a2)
	lw	a3, 16(a2)
	mv	s2, a1
	mv	s5, a0
	mv	a0, sp
	mv	a1, s4
	mv	a2, s2
	jalr	a3
.Ltmp372:
	lui	a0, %hi(.L.str.17)
	addi	a3, a0, %lo(.L.str.17)
	mv	a0, sp
	li	a4, 19
	li	a1, 0
	li	a2, 0
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEjjPKcj
.Ltmp373:
# %bb.1:
	addi	s3, sp, 32
	sw	s3, 24(sp)
	lw	a1, 0(a0)
	addi	s0, a0, 8
	beq	a1, s0, .LBB63_3
# %bb.2:
	lw	a2, 8(a0)
	sw	a2, 32(sp)
	lw	s1, 4(a0)
	sw	a1, 24(sp)
	j	.LBB63_4
.LBB63_3:
	lw	s1, 4(a0)
	addi	a2, s1, 1
	mv	s6, a0
	mv	a0, s3
	call	memcpy
	mv	a0, s6
.LBB63_4:
	sw	s1, 28(sp)
	sw	s0, 0(a0)
	sw	zero, 4(a0)
	sb	zero, 8(a0)
.Ltmp375:
	addi	a1, sp, 24
	mv	a0, s5
	call	_ZNSt11logic_errorC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
.Ltmp376:
# %bb.5:
	lw	a0, 24(sp)
	beq	a0, s3, .LBB63_7
# %bb.6:
	call	_ZdlPv
.LBB63_7:
	lw	a0, 0(sp)
	addi	a1, sp, 8
	beq	a0, a1, .LBB63_9
# %bb.8:
	call	_ZdlPv
.LBB63_9:
	lui	a0, %hi(_ZTVSt12future_error+8)
	addi	a0, a0, %lo(_ZTVSt12future_error+8)
	sw	a0, 0(s5)
	sw	s2, 8(s5)
	sw	s4, 12(s5)
	lw	ra, 76(sp)                      # 4-byte Folded Reload
	lw	s0, 72(sp)                      # 4-byte Folded Reload
	lw	s1, 68(sp)                      # 4-byte Folded Reload
	lw	s2, 64(sp)                      # 4-byte Folded Reload
	lw	s3, 60(sp)                      # 4-byte Folded Reload
	lw	s4, 56(sp)                      # 4-byte Folded Reload
	lw	s5, 52(sp)                      # 4-byte Folded Reload
	lw	s6, 48(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 80
	ret
.LBB63_10:
.Ltmp377:
	lw	a1, 24(sp)
	mv	s0, a0
	beq	a1, s3, .LBB63_13
# %bb.11:
	mv	a0, a1
	call	_ZdlPv
	j	.LBB63_13
.LBB63_12:
.Ltmp374:
	mv	s0, a0
.LBB63_13:
	lw	a0, 0(sp)
	addi	a1, sp, 8
	beq	a0, a1, .LBB63_15
# %bb.14:
	call	_ZdlPv
.LBB63_15:
	mv	a0, s0
	call	_Unwind_Resume
.Lfunc_end63:
	.size	_ZNSt12future_errorC2ESt10error_code, .Lfunc_end63-_ZNSt12future_errorC2ESt10error_code
	.cfi_endproc
	.section	.gcc_except_table._ZNSt12future_errorC2ESt10error_code,"aG",@progbits,_ZNSt12future_errorC2ESt10error_code,comdat
	.p2align	2, 0x0
GCC_except_table63:
.Lexception25:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end25-.Lcst_begin25
.Lcst_begin25:
	.word	.Lfunc_begin25-.Lfunc_begin25   # >> Call Site 1 <<
	.word	.Ltmp372-.Lfunc_begin25         #   Call between .Lfunc_begin25 and .Ltmp372
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp372-.Lfunc_begin25         # >> Call Site 2 <<
	.word	.Ltmp373-.Ltmp372               #   Call between .Ltmp372 and .Ltmp373
	.word	.Ltmp374-.Lfunc_begin25         #     jumps to .Ltmp374
	.byte	0                               #   On action: cleanup
	.word	.Ltmp373-.Lfunc_begin25         # >> Call Site 3 <<
	.word	.Ltmp375-.Ltmp373               #   Call between .Ltmp373 and .Ltmp375
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp375-.Lfunc_begin25         # >> Call Site 4 <<
	.word	.Ltmp376-.Ltmp375               #   Call between .Ltmp375 and .Ltmp376
	.word	.Ltmp377-.Lfunc_begin25         #     jumps to .Ltmp377
	.byte	0                               #   On action: cleanup
	.word	.Ltmp376-.Lfunc_begin25         # >> Call Site 5 <<
	.word	.Lfunc_end63-.Ltmp376           #   Call between .Ltmp376 and .Lfunc_end63
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end25:
	.p2align	2, 0x0
                                        # -- End function
	.text
	.p2align	1                               # -- Begin function _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_5iEEEEiEEFvvEPS8_EEEEED0Ev
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_5iEEEEiEEFvvEPS8_EEEEED0Ev,@function
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_5iEEEEiEEFvvEPS8_EEEEED0Ev: # @"_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_5iEEEEiEEFvvEPS8_EEEEED0Ev"
# %bb.0:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	mv	s0, a0
	call	_ZNSt6thread6_StateD2Ev
	mv	a0, s0
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	tail	_ZdlPv
.Lfunc_end64:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_5iEEEEiEEFvvEPS8_EEEEED0Ev, .Lfunc_end64-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_5iEEEEiEEFvvEPS8_EEEEED0Ev
                                        # -- End function
	.p2align	1                               # -- Begin function _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_5iEEEEiEEFvvEPS8_EEEEE6_M_runEv
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_5iEEEEiEEFvvEPS8_EEEEE6_M_runEv,@function
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_5iEEEEiEEFvvEPS8_EEEEE6_M_runEv: # @"_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_5iEEEEiEEFvvEPS8_EEEEE6_M_runEv"
	.cfi_startproc
# %bb.0:
	lw	a1, 4(a0)
	lw	a5, 8(a0)
	lw	a0, 12(a0)
	andi	a2, a5, 1
	add	a0, a0, a1
	beqz	a2, .LBB65_2
# %bb.1:
	lw	a1, 0(a0)
	add	a1, a1, a5
	lw	a5, -1(a1)
.LBB65_2:
	jr	a5
.Lfunc_end65:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_5iEEEEiEEFvvEPS8_EEEEE6_M_runEv, .Lfunc_end65-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_5iEEEEiEEFvvEPS8_EEEEE6_M_runEv
	.cfi_endproc
                                        # -- End function
	.section	.text._ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMSt6threadFvvEJPS3_EEvRS_OT_DpOT0_EUlvE_EERS8_ENUlvE_8__invokeEv,"axG",@progbits,_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMSt6threadFvvEJPS3_EEvRS_OT_DpOT0_EUlvE_EERS8_ENUlvE_8__invokeEv,comdat
	.weak	_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMSt6threadFvvEJPS3_EEvRS_OT_DpOT0_EUlvE_EERS8_ENUlvE_8__invokeEv # -- Begin function _ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMSt6threadFvvEJPS3_EEvRS_OT_DpOT0_EUlvE_EERS8_ENUlvE_8__invokeEv
	.p2align	1
	.type	_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMSt6threadFvvEJPS3_EEvRS_OT_DpOT0_EUlvE_EERS8_ENUlvE_8__invokeEv,@function
_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMSt6threadFvvEJPS3_EEvRS_OT_DpOT0_EUlvE_EERS8_ENUlvE_8__invokeEv: # @_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMSt6threadFvvEJPS3_EEvRS_OT_DpOT0_EUlvE_EERS8_ENUlvE_8__invokeEv
	.cfi_startproc
# %bb.0:
.Lpcrel_hi5:
	auipc	a0, %tls_ie_pcrel_hi(_ZSt15__once_callable)
	lw	a0, %pcrel_lo(.Lpcrel_hi5)(a0)
	add	a0, a0, tp
	lw	a0, 0(a0)
	lw	a1, 4(a0)
	lw	a0, 0(a0)
	lw	a1, 0(a1)
	lw	a5, 0(a0)
	lw	a0, 4(a0)
	andi	a2, a5, 1
	add	a0, a0, a1
	beqz	a2, .LBB66_2
# %bb.1:
	lw	a1, 0(a0)
	add	a1, a1, a5
	lw	a5, -1(a1)
.LBB66_2:
	jr	a5
.Lfunc_end66:
	.size	_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMSt6threadFvvEJPS3_EEvRS_OT_DpOT0_EUlvE_EERS8_ENUlvE_8__invokeEv, .Lfunc_end66-_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMSt6threadFvvEJPS3_EEvRS_OT_DpOT0_EUlvE_EERS8_ENUlvE_8__invokeEv
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev,"axG",@progbits,_ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev,comdat
	.weak	_ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev # -- Begin function _ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev
	.p2align	1
	.type	_ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev,@function
_ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev: # @_ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	lw	s0, 4(a0)
	beqz	s0, .LBB67_8
# %bb.1:
	lui	a0, %hi(__libc_single_threaded)
	lbu	a0, %lo(__libc_single_threaded)(a0)
	beqz	a0, .LBB67_3
# %bb.2:
	lw	a0, 4(s0)
	addi	a1, a0, -1
	sw	a1, 4(s0)
	li	a1, 1
	beq	a0, a1, .LBB67_4
	j	.LBB67_8
.LBB67_3:
	addi	a0, s0, 4
	li	a1, -1
	amoadd.w.aqrl	a0, a1, (a0)
	li	a1, 1
	bne	a0, a1, .LBB67_8
.LBB67_4:
	lw	a0, 0(s0)
	lw	a1, 8(a0)
	mv	a0, s0
	jalr	a1
	lui	a0, %hi(__libc_single_threaded)
	lbu	a0, %lo(__libc_single_threaded)(a0)
	beqz	a0, .LBB67_7
# %bb.5:
	lw	a0, 8(s0)
	addi	a1, a0, -1
	sw	a1, 8(s0)
	li	a1, 1
	bne	a0, a1, .LBB67_8
.LBB67_6:
	lw	a0, 0(s0)
	lw	a5, 12(a0)
	mv	a0, s0
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	jr	a5
.LBB67_7:
	addi	a0, s0, 8
	li	a1, -1
	amoadd.w.aqrl	a0, a1, (a0)
	li	a1, 1
	beq	a0, a1, .LBB67_6
.LBB67_8:
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.Lfunc_end67:
	.size	_ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev, .Lfunc_end67-_ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev
	.cfi_endproc
                                        # -- End function
	.text
	.p2align	1                               # -- Begin function _ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev
	.type	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev,@function
_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev: # @"_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev"
# %bb.0:
	tail	_ZdlPv
.Lfunc_end68:
	.size	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev, .Lfunc_end68-_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev
                                        # -- End function
	.p2align	1                               # -- Begin function _ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv
	.type	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv,@function
_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv: # @"_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv"
	.cfi_startproc
# %bb.0:
	addi	a0, a0, 12
	tail	_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiED2Ev
.Lfunc_end69:
	.size	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv, .Lfunc_end69-_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv
	.cfi_endproc
                                        # -- End function
	.p2align	1                               # -- Begin function _ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv
	.type	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv,@function
_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv: # @"_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv"
	.cfi_startproc
# %bb.0:
	tail	_ZdlPv
.Lfunc_end70:
	.size	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv, .Lfunc_end70-_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv
	.cfi_endproc
                                        # -- End function
	.p2align	1                               # -- Begin function _ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info
	.type	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info,@function
_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info: # @"_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info"
# %bb.0:
	lui	a2, %hi(_ZZNSt19_Sp_make_shared_tag5_S_tiEvE5__tag)
	addi	a2, a2, %lo(_ZZNSt19_Sp_make_shared_tag5_S_tiEvE5__tag)
	addi	a0, a0, 12
	beq	a1, a2, .LBB71_5
# %bb.1:
	lw	a2, 4(a1)
	lui	a1, %hi(_ZTSSt19_Sp_make_shared_tag)
	addi	a1, a1, %lo(_ZTSSt19_Sp_make_shared_tag)
	beq	a2, a1, .LBB71_5
# %bb.2:
	lbu	a1, 0(a2)
	li	a3, 42
	beq	a1, a3, .LBB71_4
# %bb.3:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	lui	a1, %hi(_ZTSSt19_Sp_make_shared_tag)
	addi	a1, a1, %lo(_ZTSSt19_Sp_make_shared_tag)
	mv	s0, a0
	mv	a0, a2
	call	strcmp
	mv	a1, a0
	mv	a0, s0
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	beqz	a1, .LBB71_5
.LBB71_4:
	li	a0, 0
.LBB71_5:
	ret
.Lfunc_end71:
	.size	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info, .Lfunc_end71-_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info
                                        # -- End function
	.p2align	1                               # -- Begin function _ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiE6_M_runEv
	.type	_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiE6_M_runEv,@function
_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiE6_M_runEv: # @"_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiE6_M_runEv"
.Lfunc_begin26:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception26
# %bb.0:
	addi	sp, sp, -48
	.cfi_def_cfa_offset 48
	sw	ra, 44(sp)                      # 4-byte Folded Spill
	sw	s0, 40(sp)                      # 4-byte Folded Spill
	sw	s1, 36(sp)                      # 4-byte Folded Spill
	sw	s2, 32(sp)                      # 4-byte Folded Spill
	sw	s3, 28(sp)                      # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	mv	s0, a0
	addi	s1, a0, 28
	addi	a0, a0, 32
	sw	a0, 12(sp)
	sw	s1, 8(sp)
	lui	a0, %hi(_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEEE9_M_invokeERKSt9_Any_data)
	addi	a0, a0, %lo(_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEEE9_M_invokeERKSt9_Any_data)
	sw	a0, 20(sp)
	lui	a0, %hi(_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEEE10_M_managerERSt9_Any_dataRKSI_St18_Manager_operation)
	addi	a0, a0, %lo(_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEEE10_M_managerERSt9_Any_dataRKSI_St18_Manager_operation)
	sw	a0, 16(sp)
.Ltmp378:
	addi	a1, sp, 8
	mv	a0, s0
	li	a2, 0
	call	_ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb
.Ltmp379:
# %bb.1:
	lw	a3, 16(sp)
	beqz	a3, .LBB72_3
# %bb.2:
.Ltmp399:
	addi	a0, sp, 8
	addi	a1, sp, 8
	li	a2, 3
	jalr	a3
.Ltmp400:
.LBB72_3:
	lw	ra, 44(sp)                      # 4-byte Folded Reload
	lw	s0, 40(sp)                      # 4-byte Folded Reload
	lw	s1, 36(sp)                      # 4-byte Folded Reload
	lw	s2, 32(sp)                      # 4-byte Folded Reload
	lw	s3, 28(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 48
	ret
.LBB72_4:
.Ltmp401:
	call	__clang_call_terminate
.LBB72_5:
.Ltmp380:
	lw	a3, 16(sp)
	mv	s3, a1
	mv	s2, a0
	beqz	a3, .LBB72_7
# %bb.6:
.Ltmp381:
	addi	a0, sp, 8
	addi	a1, sp, 8
	li	a2, 3
	jalr	a3
.Ltmp382:
.LBB72_7:
	li	a0, 1
	bne	s3, a0, .LBB72_23
# %bb.8:
	mv	a0, s2
	call	__cxa_begin_catch
	lw	a0, 0(s1)
	beqz	a0, .LBB72_13
# %bb.9:
	sw	zero, 28(s0)
	sw	a0, 4(sp)
.Ltmp384:
	addi	a1, sp, 4
	mv	a0, s0
	call	_ZNSt13__future_base13_State_baseV216_M_break_promiseESt10unique_ptrINS_12_Result_baseENS2_8_DeleterEE
.Ltmp385:
# %bb.10:
	lw	a0, 4(sp)
	beqz	a0, .LBB72_12
# %bb.11:
	lw	a1, 0(a0)
	lw	a1, 0(a1)
.Ltmp390:
	jalr	a1
.Ltmp391:
.LBB72_12:
	sw	zero, 4(sp)
.LBB72_13:
.Ltmp393:
	call	__cxa_rethrow
.Ltmp394:
# %bb.14:
.LBB72_15:
.Ltmp392:
	call	__clang_call_terminate
.LBB72_16:
.Ltmp386:
	lw	a1, 4(sp)
	mv	s2, a0
	beqz	a1, .LBB72_18
# %bb.17:
	lw	a0, 0(a1)
	lw	a2, 0(a0)
.Ltmp387:
	mv	a0, a1
	jalr	a2
.Ltmp388:
.LBB72_18:
	sw	zero, 4(sp)
	j	.LBB72_22
.LBB72_19:
.Ltmp389:
	call	__clang_call_terminate
.LBB72_20:
.Ltmp383:
	call	__clang_call_terminate
.LBB72_21:
.Ltmp395:
	mv	s2, a0
.LBB72_22:
.Ltmp396:
	call	__cxa_end_catch
.Ltmp397:
.LBB72_23:
	mv	a0, s2
	call	_Unwind_Resume
.LBB72_24:
.Ltmp398:
	call	__clang_call_terminate
.Lfunc_end72:
	.size	_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiE6_M_runEv, .Lfunc_end72-_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiE6_M_runEv
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table72:
.Lexception26:
	.byte	255                             # @LPStart Encoding = omit
	.byte	155                             # @TType Encoding = indirect pcrel sdata4
	.uleb128 .Lttbase18-.Lttbaseref18
.Lttbaseref18:
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end26-.Lcst_begin26
.Lcst_begin26:
	.word	.Ltmp378-.Lfunc_begin26         # >> Call Site 1 <<
	.word	.Ltmp379-.Ltmp378               #   Call between .Ltmp378 and .Ltmp379
	.word	.Ltmp380-.Lfunc_begin26         #     jumps to .Ltmp380
	.byte	3                               #   On action: 2
	.word	.Ltmp399-.Lfunc_begin26         # >> Call Site 2 <<
	.word	.Ltmp400-.Ltmp399               #   Call between .Ltmp399 and .Ltmp400
	.word	.Ltmp401-.Lfunc_begin26         #     jumps to .Ltmp401
	.byte	5                               #   On action: 3
	.word	.Ltmp381-.Lfunc_begin26         # >> Call Site 3 <<
	.word	.Ltmp382-.Ltmp381               #   Call between .Ltmp381 and .Ltmp382
	.word	.Ltmp383-.Lfunc_begin26         #     jumps to .Ltmp383
	.byte	5                               #   On action: 3
	.word	.Ltmp382-.Lfunc_begin26         # >> Call Site 4 <<
	.word	.Ltmp384-.Ltmp382               #   Call between .Ltmp382 and .Ltmp384
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp384-.Lfunc_begin26         # >> Call Site 5 <<
	.word	.Ltmp385-.Ltmp384               #   Call between .Ltmp384 and .Ltmp385
	.word	.Ltmp386-.Lfunc_begin26         #     jumps to .Ltmp386
	.byte	0                               #   On action: cleanup
	.word	.Ltmp390-.Lfunc_begin26         # >> Call Site 6 <<
	.word	.Ltmp391-.Ltmp390               #   Call between .Ltmp390 and .Ltmp391
	.word	.Ltmp392-.Lfunc_begin26         #     jumps to .Ltmp392
	.byte	5                               #   On action: 3
	.word	.Ltmp393-.Lfunc_begin26         # >> Call Site 7 <<
	.word	.Ltmp394-.Ltmp393               #   Call between .Ltmp393 and .Ltmp394
	.word	.Ltmp395-.Lfunc_begin26         #     jumps to .Ltmp395
	.byte	0                               #   On action: cleanup
	.word	.Ltmp387-.Lfunc_begin26         # >> Call Site 8 <<
	.word	.Ltmp388-.Ltmp387               #   Call between .Ltmp387 and .Ltmp388
	.word	.Ltmp389-.Lfunc_begin26         #     jumps to .Ltmp389
	.byte	5                               #   On action: 3
	.word	.Ltmp396-.Lfunc_begin26         # >> Call Site 9 <<
	.word	.Ltmp397-.Ltmp396               #   Call between .Ltmp396 and .Ltmp397
	.word	.Ltmp398-.Lfunc_begin26         #     jumps to .Ltmp398
	.byte	5                               #   On action: 3
	.word	.Ltmp397-.Lfunc_begin26         # >> Call Site 10 <<
	.word	.Lfunc_end72-.Ltmp397           #   Call between .Ltmp397 and .Lfunc_end72
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end26:
	.byte	0                               # >> Action Record 1 <<
                                        #   Cleanup
	.byte	0                               #   No further actions
	.byte	1                               # >> Action Record 2 <<
                                        #   Catch TypeInfo 1
	.byte	125                             #   Continue to action 1
	.byte	2                               # >> Action Record 3 <<
                                        #   Catch TypeInfo 2
	.byte	0                               #   No further actions
	.p2align	2, 0x0
                                        # >> Catch TypeInfos <<
	.word	0                               # TypeInfo 2
.Ltmp464:                               # TypeInfo 1
	.word	.L_ZTIN10__cxxabiv115__forced_unwindE.DW.stub-.Ltmp464
.Lttbase18:
	.p2align	2, 0x0
                                        # -- End function
	.text
	.p2align	1                               # -- Begin function _ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiED2Ev
	.type	_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiED2Ev,@function
_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiED2Ev: # @"_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiED2Ev"
.Lfunc_begin27:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception27
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	mv	s0, a0
	lw	a0, 20(a0)
	beqz	a0, .LBB73_2
# %bb.1:
.Ltmp402:
	addi	a0, s0, 20
	call	_ZNSt6thread4joinEv
.Ltmp403:
.LBB73_2:
	lw	a0, 28(s0)
	beqz	a0, .LBB73_4
# %bb.3:
	lw	a1, 0(a0)
	lw	a1, 0(a1)
.Ltmp405:
	jalr	a1
.Ltmp406:
.LBB73_4:
	lw	a0, 20(s0)
	sw	zero, 28(s0)
	lui	a1, %hi(_ZTVNSt13__future_base21_Async_state_commonV2E+8)
	addi	a1, a1, %lo(_ZTVNSt13__future_base21_Async_state_commonV2E+8)
	sw	a1, 0(s0)
	bnez	a0, .LBB73_8
# %bb.5:
	lw	a0, 4(s0)
	lui	a1, %hi(_ZTVNSt13__future_base13_State_baseV2E+8)
	addi	a1, a1, %lo(_ZTVNSt13__future_base13_State_baseV2E+8)
	sw	a1, 0(s0)
	beqz	a0, .LBB73_7
# %bb.6:
	lw	a1, 0(a0)
	lw	a1, 0(a1)
.Ltmp408:
	jalr	a1
.Ltmp409:
.LBB73_7:
	sw	zero, 4(s0)
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.LBB73_8:
	call	_ZSt9terminatev
.LBB73_9:
.Ltmp410:
	call	__clang_call_terminate
.LBB73_10:
.Ltmp407:
	call	__clang_call_terminate
.LBB73_11:
.Ltmp404:
	call	__clang_call_terminate
.Lfunc_end73:
	.size	_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiED2Ev, .Lfunc_end73-_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiED2Ev
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table73:
.Lexception27:
	.byte	255                             # @LPStart Encoding = omit
	.byte	155                             # @TType Encoding = indirect pcrel sdata4
	.uleb128 .Lttbase19-.Lttbaseref19
.Lttbaseref19:
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end27-.Lcst_begin27
.Lcst_begin27:
	.word	.Ltmp402-.Lfunc_begin27         # >> Call Site 1 <<
	.word	.Ltmp403-.Ltmp402               #   Call between .Ltmp402 and .Ltmp403
	.word	.Ltmp404-.Lfunc_begin27         #     jumps to .Ltmp404
	.byte	1                               #   On action: 1
	.word	.Ltmp405-.Lfunc_begin27         # >> Call Site 2 <<
	.word	.Ltmp406-.Ltmp405               #   Call between .Ltmp405 and .Ltmp406
	.word	.Ltmp407-.Lfunc_begin27         #     jumps to .Ltmp407
	.byte	1                               #   On action: 1
	.word	.Ltmp408-.Lfunc_begin27         # >> Call Site 3 <<
	.word	.Ltmp409-.Ltmp408               #   Call between .Ltmp408 and .Ltmp409
	.word	.Ltmp410-.Lfunc_begin27         #     jumps to .Ltmp410
	.byte	1                               #   On action: 1
	.word	.Ltmp409-.Lfunc_begin27         # >> Call Site 4 <<
	.word	.Lfunc_end73-.Ltmp409           #   Call between .Ltmp409 and .Lfunc_end73
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end27:
	.byte	1                               # >> Action Record 1 <<
                                        #   Catch TypeInfo 1
	.byte	0                               #   No further actions
	.p2align	2, 0x0
                                        # >> Catch TypeInfos <<
	.word	0                               # TypeInfo 1
.Lttbase19:
	.p2align	2, 0x0
                                        # -- End function
	.text
	.p2align	1                               # -- Begin function _ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiED0Ev
	.type	_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiED0Ev,@function
_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiED0Ev: # @"_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiED0Ev"
# %bb.0:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	mv	s0, a0
	call	_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiED2Ev
	mv	a0, s0
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	tail	_ZdlPv
.Lfunc_end74:
	.size	_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiED0Ev, .Lfunc_end74-_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiED0Ev
                                        # -- End function
	.p2align	1                               # -- Begin function _ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEEE9_M_invokeERKSt9_Any_data
	.type	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEEE9_M_invokeERKSt9_Any_data,@function
_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEEE9_M_invokeERKSt9_Any_data: # @"_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEEE9_M_invokeERKSt9_Any_data"
.Lfunc_begin28:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception28
# %bb.0:
	addi	sp, sp, -32
	.cfi_def_cfa_offset 32
	sw	ra, 28(sp)                      # 4-byte Folded Spill
	sw	s0, 24(sp)                      # 4-byte Folded Spill
	sw	s1, 20(sp)                      # 4-byte Folded Spill
	sw	s2, 16(sp)                      # 4-byte Folded Spill
	sw	s3, 12(sp)                      # 4-byte Folded Spill
	sw	s4, 8(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	.cfi_offset s4, -24
	mv	s3, a1
	mv	s2, a0
	li	a0, 8
	call	__cxa_allocate_exception
	mv	s0, a0
.Ltmp411:
	lui	a0, %hi(.L.str.18)
	addi	a1, a0, %lo(.L.str.18)
	mv	a0, s0
	call	_ZNSt13runtime_errorC1EPKc
.Ltmp412:
# %bb.1:
.Ltmp414:
	lui	a0, %hi(_ZTISt13runtime_error)
	addi	a1, a0, %lo(_ZTISt13runtime_error)
	lui	a0, %hi(_ZNSt13runtime_errorD1Ev)
	addi	a2, a0, %lo(_ZNSt13runtime_errorD1Ev)
	mv	a0, s0
	call	__cxa_throw
.Ltmp415:
# %bb.2:
.LBB75_3:
.Ltmp416:
	mv	s1, a1
	j	.LBB75_5
.LBB75_4:
.Ltmp413:
	mv	s1, a1
	mv	s4, a0
	mv	a0, s0
	call	__cxa_free_exception
	mv	a0, s4
.LBB75_5:
	call	__cxa_begin_catch
	li	a0, 2
	beq	s1, a0, .LBB75_10
# %bb.6:
	mv	a0, sp
	call	_ZSt17current_exceptionv
	lw	a0, 0(s3)
	lw	a0, 0(a0)
	lw	a1, 4(a0)
	lw	a2, 0(sp)
	sw	zero, 0(sp)
	sw	a1, 4(sp)
	sw	a2, 4(a0)
	beqz	a1, .LBB75_9
# %bb.7:
	addi	a0, sp, 4
	call	_ZNSt15__exception_ptr13exception_ptr10_M_releaseEv
	lw	a0, 0(sp)
	beqz	a0, .LBB75_9
# %bb.8:
	mv	a0, sp
	call	_ZNSt15__exception_ptr13exception_ptr10_M_releaseEv
.LBB75_9:
	call	__cxa_end_catch
	lw	a0, 0(s3)
	lw	a1, 0(a0)
	sw	zero, 0(a0)
	sw	a1, 0(s2)
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB75_10:
.Ltmp417:
	call	__cxa_rethrow
.Ltmp418:
# %bb.11:
.LBB75_12:
.Ltmp419:
	mv	s0, a0
.Ltmp420:
	call	__cxa_end_catch
.Ltmp421:
# %bb.13:
	mv	a0, s0
	call	_Unwind_Resume
.LBB75_14:
.Ltmp422:
	call	__clang_call_terminate
.Lfunc_end75:
	.size	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEEE9_M_invokeERKSt9_Any_data, .Lfunc_end75-_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEEE9_M_invokeERKSt9_Any_data
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table75:
.Lexception28:
	.byte	255                             # @LPStart Encoding = omit
	.byte	155                             # @TType Encoding = indirect pcrel sdata4
	.uleb128 .Lttbase20-.Lttbaseref20
.Lttbaseref20:
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end28-.Lcst_begin28
.Lcst_begin28:
	.word	.Ltmp411-.Lfunc_begin28         # >> Call Site 1 <<
	.word	.Ltmp412-.Ltmp411               #   Call between .Ltmp411 and .Ltmp412
	.word	.Ltmp413-.Lfunc_begin28         #     jumps to .Ltmp413
	.byte	3                               #   On action: 2
	.word	.Ltmp414-.Lfunc_begin28         # >> Call Site 2 <<
	.word	.Ltmp415-.Ltmp414               #   Call between .Ltmp414 and .Ltmp415
	.word	.Ltmp416-.Lfunc_begin28         #     jumps to .Ltmp416
	.byte	3                               #   On action: 2
	.word	.Ltmp415-.Lfunc_begin28         # >> Call Site 3 <<
	.word	.Ltmp417-.Ltmp415               #   Call between .Ltmp415 and .Ltmp417
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp417-.Lfunc_begin28         # >> Call Site 4 <<
	.word	.Ltmp418-.Ltmp417               #   Call between .Ltmp417 and .Ltmp418
	.word	.Ltmp419-.Lfunc_begin28         #     jumps to .Ltmp419
	.byte	0                               #   On action: cleanup
	.word	.Ltmp420-.Lfunc_begin28         # >> Call Site 5 <<
	.word	.Ltmp421-.Ltmp420               #   Call between .Ltmp420 and .Ltmp421
	.word	.Ltmp422-.Lfunc_begin28         #     jumps to .Ltmp422
	.byte	1                               #   On action: 1
	.word	.Ltmp421-.Lfunc_begin28         # >> Call Site 6 <<
	.word	.Lfunc_end75-.Ltmp421           #   Call between .Ltmp421 and .Lfunc_end75
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end28:
	.byte	1                               # >> Action Record 1 <<
                                        #   Catch TypeInfo 1
	.byte	0                               #   No further actions
	.byte	2                               # >> Action Record 2 <<
                                        #   Catch TypeInfo 2
	.byte	125                             #   Continue to action 1
	.p2align	2, 0x0
                                        # >> Catch TypeInfos <<
.Ltmp465:                               # TypeInfo 2
	.word	.L_ZTIN10__cxxabiv115__forced_unwindE.DW.stub-.Ltmp465
	.word	0                               # TypeInfo 1
.Lttbase20:
	.p2align	2, 0x0
                                        # -- End function
	.text
	.p2align	1                               # -- Begin function _ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEEE10_M_managerERSt9_Any_dataRKSI_St18_Manager_operation
	.type	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEEE10_M_managerERSt9_Any_dataRKSI_St18_Manager_operation,@function
_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEEE10_M_managerERSt9_Any_dataRKSI_St18_Manager_operation: # @"_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEEE10_M_managerERSt9_Any_dataRKSI_St18_Manager_operation"
	.cfi_startproc
# %bb.0:
	li	a3, 2
	beq	a2, a3, .LBB76_4
# %bb.1:
	li	a3, 1
	beq	a2, a3, .LBB76_5
# %bb.2:
	bnez	a2, .LBB76_6
# %bb.3:
	lui	a1, %hi(_ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEE)
	addi	a1, a1, %lo(_ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEE)
	j	.LBB76_5
.LBB76_4:
	lw	a2, 4(a1)
	lw	a1, 0(a1)
	sw	a2, 4(a0)
.LBB76_5:
	sw	a1, 0(a0)
.LBB76_6:
	li	a0, 0
	ret
.Lfunc_end76:
	.size	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEEE10_M_managerERSt9_Any_dataRKSI_St18_Manager_operation, .Lfunc_end76-_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEEE10_M_managerERSt9_Any_dataRKSI_St18_Manager_operation
	.cfi_endproc
                                        # -- End function
	.p2align	1                               # -- Begin function _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_6EEEEiEEFvvEPS8_EEEEED0Ev
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_6EEEEiEEFvvEPS8_EEEEED0Ev,@function
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_6EEEEiEEFvvEPS8_EEEEED0Ev: # @"_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_6EEEEiEEFvvEPS8_EEEEED0Ev"
# %bb.0:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	mv	s0, a0
	call	_ZNSt6thread6_StateD2Ev
	mv	a0, s0
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	tail	_ZdlPv
.Lfunc_end77:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_6EEEEiEEFvvEPS8_EEEEED0Ev, .Lfunc_end77-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_6EEEEiEEFvvEPS8_EEEEED0Ev
                                        # -- End function
	.p2align	1                               # -- Begin function _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_6EEEEiEEFvvEPS8_EEEEE6_M_runEv
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_6EEEEiEEFvvEPS8_EEEEE6_M_runEv,@function
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_6EEEEiEEFvvEPS8_EEEEE6_M_runEv: # @"_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_6EEEEiEEFvvEPS8_EEEEE6_M_runEv"
	.cfi_startproc
# %bb.0:
	lw	a1, 4(a0)
	lw	a5, 8(a0)
	lw	a0, 12(a0)
	andi	a2, a5, 1
	add	a0, a0, a1
	beqz	a2, .LBB78_2
# %bb.1:
	lw	a1, 0(a0)
	add	a1, a1, a5
	lw	a5, -1(a1)
.LBB78_2:
	jr	a5
.Lfunc_end78:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_6EEEEiEEFvvEPS8_EEEEE6_M_runEv, .Lfunc_end78-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_6EEEEiEEFvvEPS8_EEEEE6_M_runEv
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNKSt14__basic_futureIiE13_M_get_resultEv,"axG",@progbits,_ZNKSt14__basic_futureIiE13_M_get_resultEv,comdat
	.weak	_ZNKSt14__basic_futureIiE13_M_get_resultEv # -- Begin function _ZNKSt14__basic_futureIiE13_M_get_resultEv
	.p2align	1
	.type	_ZNKSt14__basic_futureIiE13_M_get_resultEv,@function
_ZNKSt14__basic_futureIiE13_M_get_resultEv: # @_ZNKSt14__basic_futureIiE13_M_get_resultEv
.Lfunc_begin29:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception29
# %bb.0:
	addi	sp, sp, -32
	.cfi_def_cfa_offset 32
	sw	ra, 28(sp)                      # 4-byte Folded Spill
	sw	s0, 24(sp)                      # 4-byte Folded Spill
	sw	s1, 20(sp)                      # 4-byte Folded Spill
	sw	s2, 16(sp)                      # 4-byte Folded Spill
	sw	s3, 12(sp)                      # 4-byte Folded Spill
	sw	s4, 8(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	.cfi_offset s4, -24
	lw	s2, 0(a0)
	beqz	s2, .LBB79_7
# %bb.1:
	lw	a0, 0(s2)
	lw	a1, 8(a0)
	lui	s3, 524288
	addi	s0, s3, -1
	mv	a0, s2
	jalr	a1
	lw	a0, 8(s2)
	and	a0, a0, s0
	li	s4, 1
	fence	r, rw
	beq	a0, s4, .LBB79_5
# %bb.2:
	addi	s1, s2, 8
.LBB79_3:                               # =>This Inner Loop Header: Depth=1
	amoor.w	zero, s3, (s1)
	or	a2, a0, s3
	mv	a0, s1
	mv	a1, s1
	li	a3, 0
	li	a4, 0
	li	a5, 0
	li	a6, 0
	li	a7, 0
	call	_ZNSt28__atomic_futex_unsigned_base19_M_futex_wait_untilEPjjbNSt6chrono8durationIxSt5ratioILx1ELx1EEEENS2_IxS3_ILx1ELx1000000000EEEE
	lw	a1, 0(s1)
	fence	r, rw
	beqz	a0, .LBB79_5
# %bb.4:                                #   in Loop: Header=BB79_3 Depth=1
	and	a0, a1, s0
	bne	a0, s4, .LBB79_3
.LBB79_5:
	lw	a0, 4(s2)
	lw	a1, 4(a0)
	bnez	a1, .LBB79_8
# %bb.6:
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB79_7:
	li	a0, 3
	call	_ZSt20__throw_future_errori
.LBB79_8:
	sw	a1, 4(sp)
	addi	a0, sp, 4
	call	_ZNSt15__exception_ptr13exception_ptr9_M_addrefEv
.Ltmp423:
	addi	a0, sp, 4
	call	_ZSt17rethrow_exceptionNSt15__exception_ptr13exception_ptrE
.Ltmp424:
# %bb.9:
.LBB79_10:
.Ltmp425:
	lw	a1, 4(sp)
	mv	s0, a0
	beqz	a1, .LBB79_12
# %bb.11:
	addi	a0, sp, 4
	call	_ZNSt15__exception_ptr13exception_ptr10_M_releaseEv
.LBB79_12:
	mv	a0, s0
	call	_Unwind_Resume
.Lfunc_end79:
	.size	_ZNKSt14__basic_futureIiE13_M_get_resultEv, .Lfunc_end79-_ZNKSt14__basic_futureIiE13_M_get_resultEv
	.cfi_endproc
	.section	.gcc_except_table._ZNKSt14__basic_futureIiE13_M_get_resultEv,"aG",@progbits,_ZNKSt14__basic_futureIiE13_M_get_resultEv,comdat
	.p2align	2, 0x0
GCC_except_table79:
.Lexception29:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end29-.Lcst_begin29
.Lcst_begin29:
	.word	.Lfunc_begin29-.Lfunc_begin29   # >> Call Site 1 <<
	.word	.Ltmp423-.Lfunc_begin29         #   Call between .Lfunc_begin29 and .Ltmp423
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp423-.Lfunc_begin29         # >> Call Site 2 <<
	.word	.Ltmp424-.Ltmp423               #   Call between .Ltmp423 and .Ltmp424
	.word	.Ltmp425-.Lfunc_begin29         #     jumps to .Ltmp425
	.byte	0                               #   On action: cleanup
	.word	.Ltmp424-.Lfunc_begin29         # >> Call Site 3 <<
	.word	.Lfunc_end79-.Ltmp424           #   Call between .Ltmp424 and .Lfunc_end79
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end29:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSt14__basic_futureIiE6_ResetD2Ev,"axG",@progbits,_ZNSt14__basic_futureIiE6_ResetD2Ev,comdat
	.weak	_ZNSt14__basic_futureIiE6_ResetD2Ev # -- Begin function _ZNSt14__basic_futureIiE6_ResetD2Ev
	.p2align	1
	.type	_ZNSt14__basic_futureIiE6_ResetD2Ev,@function
_ZNSt14__basic_futureIiE6_ResetD2Ev:    # @_ZNSt14__basic_futureIiE6_ResetD2Ev
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	lw	a0, 0(a0)
	lw	s0, 4(a0)
	sw	zero, 0(a0)
	sw	zero, 4(a0)
	beqz	s0, .LBB80_8
# %bb.1:
	lui	a0, %hi(__libc_single_threaded)
	lbu	a0, %lo(__libc_single_threaded)(a0)
	beqz	a0, .LBB80_3
# %bb.2:
	lw	a0, 4(s0)
	addi	a1, a0, -1
	sw	a1, 4(s0)
	li	a1, 1
	beq	a0, a1, .LBB80_4
	j	.LBB80_8
.LBB80_3:
	addi	a0, s0, 4
	li	a1, -1
	amoadd.w.aqrl	a0, a1, (a0)
	li	a1, 1
	bne	a0, a1, .LBB80_8
.LBB80_4:
	lw	a0, 0(s0)
	lw	a1, 8(a0)
	mv	a0, s0
	jalr	a1
	lui	a0, %hi(__libc_single_threaded)
	lbu	a0, %lo(__libc_single_threaded)(a0)
	beqz	a0, .LBB80_7
# %bb.5:
	lw	a0, 8(s0)
	addi	a1, a0, -1
	sw	a1, 8(s0)
	li	a1, 1
	bne	a0, a1, .LBB80_8
.LBB80_6:
	lw	a0, 0(s0)
	lw	a5, 12(a0)
	mv	a0, s0
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	jr	a5
.LBB80_7:
	addi	a0, s0, 8
	li	a1, -1
	amoadd.w.aqrl	a0, a1, (a0)
	li	a1, 1
	beq	a0, a1, .LBB80_6
.LBB80_8:
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.Lfunc_end80:
	.size	_ZNSt14__basic_futureIiE6_ResetD2Ev, .Lfunc_end80-_ZNSt14__basic_futureIiE6_ResetD2Ev
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EED2Ev,"axG",@progbits,_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EED2Ev,comdat
	.weak	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EED2Ev # -- Begin function _ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EED2Ev
	.p2align	1
	.type	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EED2Ev,@function
_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EED2Ev: # @_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EED2Ev
# %bb.0:
	ret
.Lfunc_end81:
	.size	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EED2Ev, .Lfunc_end81-_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EED2Ev
                                        # -- End function
	.section	.text._ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev,"axG",@progbits,_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev,comdat
	.weak	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev # -- Begin function _ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev
	.p2align	1
	.type	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev,@function
_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev: # @_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev
# %bb.0:
	tail	_ZdlPv
.Lfunc_end82:
	.size	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev, .Lfunc_end82-_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev
                                        # -- End function
	.section	.text._ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv,"axG",@progbits,_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv,comdat
	.weak	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv # -- Begin function _ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv
	.p2align	1
	.type	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv,@function
_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv: # @_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv
	.cfi_startproc
# %bb.0:
	lw	a1, 12(a0)
	lw	a5, 0(a1)
	addi	a0, a0, 12
	jr	a5
.Lfunc_end83:
	.size	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv, .Lfunc_end83-_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv,"axG",@progbits,_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv,comdat
	.weak	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv # -- Begin function _ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv
	.p2align	1
	.type	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv,@function
_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv: # @_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv
	.cfi_startproc
# %bb.0:
	tail	_ZdlPv
.Lfunc_end84:
	.size	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv, .Lfunc_end84-_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info,"axG",@progbits,_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info,comdat
	.weak	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info # -- Begin function _ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info
	.p2align	1
	.type	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info,@function
_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info: # @_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info
# %bb.0:
	lui	a2, %hi(_ZZNSt19_Sp_make_shared_tag5_S_tiEvE5__tag)
	addi	a2, a2, %lo(_ZZNSt19_Sp_make_shared_tag5_S_tiEvE5__tag)
	addi	a0, a0, 12
	beq	a1, a2, .LBB85_5
# %bb.1:
	lw	a2, 4(a1)
	lui	a1, %hi(_ZTSSt19_Sp_make_shared_tag)
	addi	a1, a1, %lo(_ZTSSt19_Sp_make_shared_tag)
	beq	a2, a1, .LBB85_5
# %bb.2:
	lbu	a1, 0(a2)
	li	a3, 42
	beq	a1, a3, .LBB85_4
# %bb.3:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	lui	a1, %hi(_ZTSSt19_Sp_make_shared_tag)
	addi	a1, a1, %lo(_ZTSSt19_Sp_make_shared_tag)
	mv	s0, a0
	mv	a0, a2
	call	strcmp
	mv	a1, a0
	mv	a0, s0
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	beqz	a1, .LBB85_5
.LBB85_4:
	li	a0, 0
.LBB85_5:
	ret
.Lfunc_end85:
	.size	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info, .Lfunc_end85-_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info
                                        # -- End function
	.text
	.p2align	1                               # -- Begin function _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_7EEEEED0Ev
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_7EEEEED0Ev,@function
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_7EEEEED0Ev: # @"_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_7EEEEED0Ev"
# %bb.0:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	mv	s0, a0
	call	_ZNSt6thread6_StateD2Ev
	mv	a0, s0
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	tail	_ZdlPv
.Lfunc_end86:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_7EEEEED0Ev, .Lfunc_end86-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_7EEEEED0Ev
                                        # -- End function
	.p2align	1                               # -- Begin function _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_7EEEEE6_M_runEv
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_7EEEEE6_M_runEv,@function
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_7EEEEE6_M_runEv: # @"_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_7EEEEE6_M_runEv"
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	sw	s1, 4(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	lui	a1, %tprel_hi(__tls_guard)
	add	a1, a1, tp, %tprel_add(__tls_guard)
	lbu	a2, %tprel_lo(__tls_guard)(a1)
	beqz	a2, .LBB87_2
.LBB87_1:
	lui	a1, %tprel_hi(loud)
	add	a1, a1, tp, %tprel_add(loud)
	li	a2, 3
	lw	a0, 4(a0)
	sw	a2, %tprel_lo(loud)(a1)
	li	a1, 5
	sw	a1, 0(sp)
	mv	a1, sp
	call	_ZNSt7promiseIiE24set_value_at_thread_exitEOi
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	lw	s1, 4(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.LBB87_2:
	li	a2, 1
	sb	a2, %tprel_lo(__tls_guard)(a1)
	lui	a1, %tprel_hi(_Z4textB5cxx11)
	add	a2, a1, tp, %tprel_add(_Z4textB5cxx11)
	addi	a1, a2, %tprel_lo(_Z4textB5cxx11)
	addi	a3, a1, 8
	sw	a3, %tprel_lo(_Z4textB5cxx11)(a2)
	lui	a2, 468503
	addi	a2, a2, 1139
	sw	a2, 8(a1)
	li	a2, 116
	sh	a2, 12(a1)
	li	a2, 5
	sw	a2, 4(a1)
	lui	a2, %hi(_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev)
	addi	a2, a2, %lo(_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev)
	lui	a3, %hi(__dso_handle)
	addi	s0, a3, %lo(__dso_handle)
	mv	s1, a0
	mv	a0, a2
	mv	a2, s0
	call	__cxa_thread_atexit
	lui	a0, %hi(_ZN4LoudD2Ev)
	addi	a0, a0, %lo(_ZN4LoudD2Ev)
	lui	a1, %tprel_hi(loud)
	add	a1, a1, tp, %tprel_add(loud)
	addi	a1, a1, %tprel_lo(loud)
	mv	a2, s0
	call	__cxa_thread_atexit
	mv	a0, s1
	j	.LBB87_1
.Lfunc_end87:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_7EEEEE6_M_runEv, .Lfunc_end87-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_7EEEEE6_M_runEv
	.cfi_endproc
                                        # -- End function
	.section	.text._ZTW4loud,"axG",@progbits,_ZTW4loud,comdat
	.hidden	_ZTW4loud                       # -- Begin function _ZTW4loud
	.weak	_ZTW4loud
	.p2align	1
	.type	_ZTW4loud,@function
_ZTW4loud:                              # @_ZTW4loud
	.cfi_startproc
# %bb.0:
	lui	a0, %tprel_hi(__tls_guard)
	add	a0, a0, tp, %tprel_add(__tls_guard)
	lbu	a1, %tprel_lo(__tls_guard)(a0)
	beqz	a1, .LBB88_2
.LBB88_1:
	lui	a0, %tprel_hi(loud)
	add	a0, a0, tp, %tprel_add(loud)
	addi	a0, a0, %tprel_lo(loud)
	ret
.LBB88_2:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	li	a1, 1
	sb	a1, %tprel_lo(__tls_guard)(a0)
	lui	a0, %tprel_hi(_Z4textB5cxx11)
	add	a0, a0, tp, %tprel_add(_Z4textB5cxx11)
	addi	a1, a0, %tprel_lo(_Z4textB5cxx11)
	addi	a2, a1, 8
	sw	a2, %tprel_lo(_Z4textB5cxx11)(a0)
	lui	a0, 468503
	addi	a0, a0, 1139
	sw	a0, 8(a1)
	li	a0, 116
	sh	a0, 12(a1)
	li	a0, 5
	sw	a0, 4(a1)
	lui	a0, %hi(_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev)
	addi	a0, a0, %lo(_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev)
	lui	a2, %hi(__dso_handle)
	addi	s0, a2, %lo(__dso_handle)
	mv	a2, s0
	call	__cxa_thread_atexit
	lui	a0, %hi(_ZN4LoudD2Ev)
	addi	a0, a0, %lo(_ZN4LoudD2Ev)
	lui	a1, %tprel_hi(loud)
	add	a1, a1, tp, %tprel_add(loud)
	addi	a1, a1, %tprel_lo(loud)
	mv	a2, s0
	call	__cxa_thread_atexit
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	j	.LBB88_1
.Lfunc_end88:
	.size	_ZTW4loud, .Lfunc_end88-_ZTW4loud
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSt7promiseIiE24set_value_at_thread_exitEOi,"axG",@progbits,_ZNSt7promiseIiE24set_value_at_thread_exitEOi,comdat
	.weak	_ZNSt7promiseIiE24set_value_at_thread_exitEOi # -- Begin function _ZNSt7promiseIiE24set_value_at_thread_exitEOi
	.p2align	1
	.type	_ZNSt7promiseIiE24set_value_at_thread_exitEOi,@function
_ZNSt7promiseIiE24set_value_at_thread_exitEOi: # @_ZNSt7promiseIiE24set_value_at_thread_exitEOi
.Lfunc_begin30:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception30
# %bb.0:
	addi	sp, sp, -32
	.cfi_def_cfa_offset 32
	sw	ra, 28(sp)                      # 4-byte Folded Spill
	sw	s0, 24(sp)                      # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	mv	a2, a0
	lw	a0, 0(a0)
	beqz	a0, .LBB89_14
# %bb.1:
	sw	a1, 12(sp)
	sw	a2, 8(sp)
	lui	a1, %hi(_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterIiOiEEE9_M_invokeERKSt9_Any_data)
	addi	a1, a1, %lo(_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterIiOiEEE9_M_invokeERKSt9_Any_data)
	sw	a1, 20(sp)
	lui	a3, %hi(_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterIiOiEEE10_M_managerERSt9_Any_dataRKSB_St18_Manager_operation)
	lw	a1, 4(a2)
	addi	a2, a3, %lo(_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterIiOiEEE10_M_managerERSt9_Any_dataRKSB_St18_Manager_operation)
	sw	a2, 16(sp)
	sw	a0, 0(sp)
	sw	a1, 4(sp)
	beqz	a1, .LBB89_5
# %bb.2:
	lui	a2, %hi(__libc_single_threaded)
	lbu	a2, %lo(__libc_single_threaded)(a2)
	beqz	a2, .LBB89_4
# %bb.3:
	lw	a2, 8(a1)
	addi	a2, a2, 1
	sw	a2, 8(a1)
	j	.LBB89_5
.LBB89_4:
	addi	a1, a1, 8
	li	a2, 1
	amoadd.w.aqrl	zero, a2, (a1)
.LBB89_5:
.Ltmp426:
	addi	a1, sp, 8
	mv	a2, sp
	call	_ZNSt13__future_base13_State_baseV221_M_set_delayed_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEESt8weak_ptrIS0_E
.Ltmp427:
# %bb.6:
	lw	a0, 4(sp)
	beqz	a0, .LBB89_10
# %bb.7:
	lui	a1, %hi(__libc_single_threaded)
	lbu	a1, %lo(__libc_single_threaded)(a1)
	beqz	a1, .LBB89_13
# %bb.8:
	lw	a1, 8(a0)
	addi	a2, a1, -1
	sw	a2, 8(a0)
	li	a2, 1
	bne	a1, a2, .LBB89_10
.LBB89_9:
	lw	a1, 0(a0)
	lw	a1, 12(a1)
	jalr	a1
.LBB89_10:
	lw	a3, 16(sp)
	beqz	a3, .LBB89_12
# %bb.11:
.Ltmp432:
	addi	a0, sp, 8
	addi	a1, sp, 8
	li	a2, 3
	jalr	a3
.Ltmp433:
.LBB89_12:
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB89_13:
	addi	a1, a0, 8
	li	a2, -1
	amoadd.w.aqrl	a1, a2, (a1)
	li	a2, 1
	beq	a1, a2, .LBB89_9
	j	.LBB89_10
.LBB89_14:
	li	a0, 3
	call	_ZSt20__throw_future_errori
.LBB89_15:
.Ltmp434:
	call	__clang_call_terminate
.LBB89_16:
.Ltmp428:
	lw	a1, 4(sp)
	mv	s0, a0
	beqz	a1, .LBB89_22
# %bb.17:
	lui	a0, %hi(__libc_single_threaded)
	lbu	a0, %lo(__libc_single_threaded)(a0)
	bnez	a0, .LBB89_19
# %bb.18:
	addi	a0, a1, 8
	li	a2, -1
	amoadd.w.aqrl	a0, a2, (a0)
	j	.LBB89_20
.LBB89_19:
	lw	a0, 8(a1)
	addi	a2, a0, -1
	sw	a2, 8(a1)
.LBB89_20:
	li	a2, 1
	bne	a0, a2, .LBB89_22
# %bb.21:
	lw	a0, 0(a1)
	lw	a2, 12(a0)
	mv	a0, a1
	jalr	a2
.LBB89_22:
	lw	a3, 16(sp)
	beqz	a3, .LBB89_24
# %bb.23:
.Ltmp429:
	addi	a0, sp, 8
	addi	a1, sp, 8
	li	a2, 3
	jalr	a3
.Ltmp430:
.LBB89_24:
	mv	a0, s0
	call	_Unwind_Resume
.LBB89_25:
.Ltmp431:
	call	__clang_call_terminate
.Lfunc_end89:
	.size	_ZNSt7promiseIiE24set_value_at_thread_exitEOi, .Lfunc_end89-_ZNSt7promiseIiE24set_value_at_thread_exitEOi
	.cfi_endproc
	.section	.gcc_except_table._ZNSt7promiseIiE24set_value_at_thread_exitEOi,"aG",@progbits,_ZNSt7promiseIiE24set_value_at_thread_exitEOi,comdat
	.p2align	2, 0x0
GCC_except_table89:
.Lexception30:
	.byte	255                             # @LPStart Encoding = omit
	.byte	155                             # @TType Encoding = indirect pcrel sdata4
	.uleb128 .Lttbase21-.Lttbaseref21
.Lttbaseref21:
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end30-.Lcst_begin30
.Lcst_begin30:
	.word	.Ltmp426-.Lfunc_begin30         # >> Call Site 1 <<
	.word	.Ltmp427-.Ltmp426               #   Call between .Ltmp426 and .Ltmp427
	.word	.Ltmp428-.Lfunc_begin30         #     jumps to .Ltmp428
	.byte	0                               #   On action: cleanup
	.word	.Ltmp427-.Lfunc_begin30         # >> Call Site 2 <<
	.word	.Ltmp432-.Ltmp427               #   Call between .Ltmp427 and .Ltmp432
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp432-.Lfunc_begin30         # >> Call Site 3 <<
	.word	.Ltmp433-.Ltmp432               #   Call between .Ltmp432 and .Ltmp433
	.word	.Ltmp434-.Lfunc_begin30         #     jumps to .Ltmp434
	.byte	1                               #   On action: 1
	.word	.Ltmp433-.Lfunc_begin30         # >> Call Site 4 <<
	.word	.Ltmp429-.Ltmp433               #   Call between .Ltmp433 and .Ltmp429
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp429-.Lfunc_begin30         # >> Call Site 5 <<
	.word	.Ltmp430-.Ltmp429               #   Call between .Ltmp429 and .Ltmp430
	.word	.Ltmp431-.Lfunc_begin30         #     jumps to .Ltmp431
	.byte	1                               #   On action: 1
	.word	.Ltmp430-.Lfunc_begin30         # >> Call Site 6 <<
	.word	.Lfunc_end89-.Ltmp430           #   Call between .Ltmp430 and .Lfunc_end89
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end30:
	.byte	1                               # >> Action Record 1 <<
                                        #   Catch TypeInfo 1
	.byte	0                               #   No further actions
	.p2align	2, 0x0
                                        # >> Catch TypeInfos <<
	.word	0                               # TypeInfo 1
.Lttbase21:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSt13__future_base13_State_baseV221_M_set_delayed_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEESt8weak_ptrIS0_E,"axG",@progbits,_ZNSt13__future_base13_State_baseV221_M_set_delayed_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEESt8weak_ptrIS0_E,comdat
	.weak	_ZNSt13__future_base13_State_baseV221_M_set_delayed_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEESt8weak_ptrIS0_E # -- Begin function _ZNSt13__future_base13_State_baseV221_M_set_delayed_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEESt8weak_ptrIS0_E
	.p2align	1
	.type	_ZNSt13__future_base13_State_baseV221_M_set_delayed_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEESt8weak_ptrIS0_E,@function
_ZNSt13__future_base13_State_baseV221_M_set_delayed_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEESt8weak_ptrIS0_E: # @_ZNSt13__future_base13_State_baseV221_M_set_delayed_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEESt8weak_ptrIS0_E
.Lfunc_begin31:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception31
# %bb.0:
	addi	sp, sp, -64
	.cfi_def_cfa_offset 64
	sw	ra, 60(sp)                      # 4-byte Folded Spill
	sw	s0, 56(sp)                      # 4-byte Folded Spill
	sw	s1, 52(sp)                      # 4-byte Folded Spill
	sw	s2, 48(sp)                      # 4-byte Folded Spill
	sw	s3, 44(sp)                      # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	mv	s3, a2
	mv	s2, a1
	mv	s0, a0
	sb	zero, 27(sp)
	li	a0, 16
	call	_Znwj
	mv	s1, a0
	sw	zero, 8(a0)
	sw	zero, 12(a0)
	sw	a0, 20(sp)
	addi	a0, s0, 16
	lui	a1, %hi(_ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb)
	addi	a1, a1, %lo(_ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb)
	sw	a1, 12(sp)
	sw	zero, 16(sp)
	sw	s0, 8(sp)
	sw	s2, 4(sp)
	addi	a1, sp, 27
	sw	a1, 0(sp)
	addi	a1, sp, 12
	sw	a1, 28(sp)
	addi	a1, sp, 8
	sw	a1, 32(sp)
	addi	a1, sp, 4
	sw	a1, 36(sp)
	mv	a1, sp
.Lpcrel_hi6:
	auipc	a2, %tls_ie_pcrel_hi(_ZSt15__once_callable)
	lw	s2, %pcrel_lo(.Lpcrel_hi6)(a2)
	sw	a1, 40(sp)
.Lpcrel_hi7:
	auipc	a1, %tls_ie_pcrel_hi(_ZSt11__once_call)
	lw	s0, %pcrel_lo(.Lpcrel_hi7)(a1)
	add	s2, s2, tp
	addi	a1, sp, 28
	sw	a1, 0(s2)
	add	s0, s0, tp
	lui	a1, %hi(_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMNSt13__future_base13_State_baseV2EFvPSt8functionIFSt10unique_ptrINS3_12_Result_baseENS7_8_DeleterEEvEEPbEJPS4_SC_SD_EEvRS_OT_DpOT0_EUlvE_EERSI_ENUlvE_8__invokeEv)
	addi	a1, a1, %lo(_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMNSt13__future_base13_State_baseV2EFvPSt8functionIFSt10unique_ptrINS3_12_Result_baseENS7_8_DeleterEEvEEPbEJPS4_SC_SD_EEvRS_OT_DpOT0_EUlvE_EERSI_ENUlvE_8__invokeEv)
	sw	a1, 0(s0)
.Ltmp435:
	lui	a1, %hi(__once_proxy)
	addi	a1, a1, %lo(__once_proxy)
	call	pthread_once
.Ltmp436:
# %bb.1:
	bnez	a0, .LBB90_10
# %bb.2:
	lbu	a0, 27(sp)
	sw	zero, 0(s2)
	sw	zero, 0(s0)
	beqz	a0, .LBB90_12
# %bb.3:
	lw	a1, 0(s3)
	lw	a2, 4(s3)
	lw	a0, 12(s1)
	sw	zero, 4(s3)
	sw	zero, 0(s3)
	sw	a1, 8(s1)
	sw	a2, 12(s1)
	beqz	a0, .LBB90_7
# %bb.4:
	lui	a1, %hi(__libc_single_threaded)
	lbu	a1, %lo(__libc_single_threaded)(a1)
	beqz	a1, .LBB90_9
# %bb.5:
	lw	a1, 8(a0)
	addi	a2, a1, -1
	sw	a2, 8(a0)
	li	a2, 1
	bne	a1, a2, .LBB90_7
.LBB90_6:
	lw	a1, 0(a0)
	lw	a1, 12(a1)
	jalr	a1
.LBB90_7:
	lw	a0, 20(sp)
.Ltmp440:
	call	_ZNSt13__future_base13_State_baseV211_Make_ready6_M_setEv
.Ltmp441:
# %bb.8:
	lw	ra, 60(sp)                      # 4-byte Folded Reload
	lw	s0, 56(sp)                      # 4-byte Folded Reload
	lw	s1, 52(sp)                      # 4-byte Folded Reload
	lw	s2, 48(sp)                      # 4-byte Folded Reload
	lw	s3, 44(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 64
	ret
.LBB90_9:
	addi	a1, a0, 8
	li	a2, -1
	amoadd.w.aqrl	a1, a2, (a1)
	li	a2, 1
	beq	a1, a2, .LBB90_6
	j	.LBB90_7
.LBB90_10:
.Ltmp437:
	call	_ZSt20__throw_system_errori
.Ltmp438:
# %bb.11:
.LBB90_12:
.Ltmp442:
	li	a0, 2
	call	_ZSt20__throw_future_errori
.Ltmp443:
# %bb.13:
.LBB90_14:
.Ltmp444:
	mv	s1, a0
	j	.LBB90_16
.LBB90_15:
.Ltmp439:
	mv	s1, a0
	sw	zero, 0(s2)
	sw	zero, 0(s0)
.LBB90_16:
	addi	a0, sp, 20
	call	_ZNSt10unique_ptrINSt13__future_base13_State_baseV211_Make_readyESt14default_deleteIS2_EED2Ev
	mv	a0, s1
	call	_Unwind_Resume
.Lfunc_end90:
	.size	_ZNSt13__future_base13_State_baseV221_M_set_delayed_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEESt8weak_ptrIS0_E, .Lfunc_end90-_ZNSt13__future_base13_State_baseV221_M_set_delayed_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEESt8weak_ptrIS0_E
	.cfi_endproc
	.section	.gcc_except_table._ZNSt13__future_base13_State_baseV221_M_set_delayed_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEESt8weak_ptrIS0_E,"aG",@progbits,_ZNSt13__future_base13_State_baseV221_M_set_delayed_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEESt8weak_ptrIS0_E,comdat
	.p2align	2, 0x0
GCC_except_table90:
.Lexception31:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end31-.Lcst_begin31
.Lcst_begin31:
	.word	.Lfunc_begin31-.Lfunc_begin31   # >> Call Site 1 <<
	.word	.Ltmp435-.Lfunc_begin31         #   Call between .Lfunc_begin31 and .Ltmp435
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp435-.Lfunc_begin31         # >> Call Site 2 <<
	.word	.Ltmp436-.Ltmp435               #   Call between .Ltmp435 and .Ltmp436
	.word	.Ltmp439-.Lfunc_begin31         #     jumps to .Ltmp439
	.byte	0                               #   On action: cleanup
	.word	.Ltmp436-.Lfunc_begin31         # >> Call Site 3 <<
	.word	.Ltmp440-.Ltmp436               #   Call between .Ltmp436 and .Ltmp440
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp440-.Lfunc_begin31         # >> Call Site 4 <<
	.word	.Ltmp441-.Ltmp440               #   Call between .Ltmp440 and .Ltmp441
	.word	.Ltmp444-.Lfunc_begin31         #     jumps to .Ltmp444
	.byte	0                               #   On action: cleanup
	.word	.Ltmp437-.Lfunc_begin31         # >> Call Site 5 <<
	.word	.Ltmp438-.Ltmp437               #   Call between .Ltmp437 and .Ltmp438
	.word	.Ltmp439-.Lfunc_begin31         #     jumps to .Ltmp439
	.byte	0                               #   On action: cleanup
	.word	.Ltmp442-.Lfunc_begin31         # >> Call Site 6 <<
	.word	.Ltmp443-.Ltmp442               #   Call between .Ltmp442 and .Ltmp443
	.word	.Ltmp444-.Lfunc_begin31         #     jumps to .Ltmp444
	.byte	0                               #   On action: cleanup
	.word	.Ltmp443-.Lfunc_begin31         # >> Call Site 7 <<
	.word	.Lfunc_end90-.Ltmp443           #   Call between .Ltmp443 and .Lfunc_end90
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end31:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSt10unique_ptrINSt13__future_base13_State_baseV211_Make_readyESt14default_deleteIS2_EED2Ev,"axG",@progbits,_ZNSt10unique_ptrINSt13__future_base13_State_baseV211_Make_readyESt14default_deleteIS2_EED2Ev,comdat
	.weak	_ZNSt10unique_ptrINSt13__future_base13_State_baseV211_Make_readyESt14default_deleteIS2_EED2Ev # -- Begin function _ZNSt10unique_ptrINSt13__future_base13_State_baseV211_Make_readyESt14default_deleteIS2_EED2Ev
	.p2align	1
	.type	_ZNSt10unique_ptrINSt13__future_base13_State_baseV211_Make_readyESt14default_deleteIS2_EED2Ev,@function
_ZNSt10unique_ptrINSt13__future_base13_State_baseV211_Make_readyESt14default_deleteIS2_EED2Ev: # @_ZNSt10unique_ptrINSt13__future_base13_State_baseV211_Make_readyESt14default_deleteIS2_EED2Ev
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	sw	s1, 4(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	mv	s0, a0
	lw	a0, 0(a0)
	beqz	a0, .LBB91_6
# %bb.1:
	lw	a1, 12(a0)
	beqz	a1, .LBB91_5
# %bb.2:
	lui	a2, %hi(__libc_single_threaded)
	lbu	a2, %lo(__libc_single_threaded)(a2)
	beqz	a2, .LBB91_7
# %bb.3:
	lw	a2, 8(a1)
	addi	a3, a2, -1
	sw	a3, 8(a1)
	li	a3, 1
	bne	a2, a3, .LBB91_5
.LBB91_4:
	lw	a2, 0(a1)
	lw	a2, 12(a2)
	mv	s1, a0
	mv	a0, a1
	jalr	a2
	mv	a0, s1
.LBB91_5:
	call	_ZdlPv
.LBB91_6:
	sw	zero, 0(s0)
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	lw	s1, 4(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.LBB91_7:
	addi	a2, a1, 8
	li	a3, -1
	amoadd.w.aqrl	a2, a3, (a2)
	li	a3, 1
	beq	a2, a3, .LBB91_4
	j	.LBB91_5
.Lfunc_end91:
	.size	_ZNSt10unique_ptrINSt13__future_base13_State_baseV211_Make_readyESt14default_deleteIS2_EED2Ev, .Lfunc_end91-_ZNSt10unique_ptrINSt13__future_base13_State_baseV211_Make_readyESt14default_deleteIS2_EED2Ev
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterIiOiEEE9_M_invokeERKSt9_Any_data,"axG",@progbits,_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterIiOiEEE9_M_invokeERKSt9_Any_data,comdat
	.weak	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterIiOiEEE9_M_invokeERKSt9_Any_data # -- Begin function _ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterIiOiEEE9_M_invokeERKSt9_Any_data
	.p2align	1
	.type	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterIiOiEEE9_M_invokeERKSt9_Any_data,@function
_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterIiOiEEE9_M_invokeERKSt9_Any_data: # @_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterIiOiEEE9_M_invokeERKSt9_Any_data
	.cfi_startproc
# %bb.0:
	lw	a2, 0(a1)
	lw	a1, 4(a1)
	lw	a3, 8(a2)
	lw	a1, 0(a1)
	sw	a1, 8(a3)
	li	a1, 1
	sb	a1, 12(a3)
	sw	zero, 8(a2)
	sw	a3, 0(a0)
	ret
.Lfunc_end92:
	.size	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterIiOiEEE9_M_invokeERKSt9_Any_data, .Lfunc_end92-_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterIiOiEEE9_M_invokeERKSt9_Any_data
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterIiOiEEE10_M_managerERSt9_Any_dataRKSB_St18_Manager_operation,"axG",@progbits,_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterIiOiEEE10_M_managerERSt9_Any_dataRKSB_St18_Manager_operation,comdat
	.weak	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterIiOiEEE10_M_managerERSt9_Any_dataRKSB_St18_Manager_operation # -- Begin function _ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterIiOiEEE10_M_managerERSt9_Any_dataRKSB_St18_Manager_operation
	.p2align	1
	.type	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterIiOiEEE10_M_managerERSt9_Any_dataRKSB_St18_Manager_operation,@function
_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterIiOiEEE10_M_managerERSt9_Any_dataRKSB_St18_Manager_operation: # @_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterIiOiEEE10_M_managerERSt9_Any_dataRKSB_St18_Manager_operation
	.cfi_startproc
# %bb.0:
	li	a3, 2
	beq	a2, a3, .LBB93_4
# %bb.1:
	li	a3, 1
	beq	a2, a3, .LBB93_5
# %bb.2:
	bnez	a2, .LBB93_6
# %bb.3:
	lui	a1, %hi(_ZTINSt13__future_base13_State_baseV27_SetterIiOiEE)
	addi	a1, a1, %lo(_ZTINSt13__future_base13_State_baseV27_SetterIiOiEE)
	j	.LBB93_5
.LBB93_4:
	lw	a2, 4(a1)
	lw	a1, 0(a1)
	sw	a2, 4(a0)
.LBB93_5:
	sw	a1, 0(a0)
.LBB93_6:
	li	a0, 0
	ret
.Lfunc_end93:
	.size	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterIiOiEEE10_M_managerERSt9_Any_dataRKSB_St18_Manager_operation, .Lfunc_end93-_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterIiOiEEE10_M_managerERSt9_Any_dataRKSB_St18_Manager_operation
	.cfi_endproc
                                        # -- End function
	.text
	.p2align	1                               # -- Begin function _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_9EEEEED0Ev
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_9EEEEED0Ev,@function
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_9EEEEED0Ev: # @"_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_9EEEEED0Ev"
# %bb.0:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	mv	s0, a0
	call	_ZNSt6thread6_StateD2Ev
	mv	a0, s0
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	tail	_ZdlPv
.Lfunc_end94:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_9EEEEED0Ev, .Lfunc_end94-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_9EEEEED0Ev
                                        # -- End function
	.p2align	1                               # -- Begin function _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_9EEEEE6_M_runEv
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_9EEEEE6_M_runEv,@function
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_9EEEEE6_M_runEv: # @"_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_9EEEEE6_M_runEv"
.Lfunc_begin32:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception32
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	sw	s1, 4(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	lw	a1, 8(a0)
	lw	a0, 4(a0)
.Lpcrel_hi8:
	auipc	a2, %tls_ie_pcrel_hi(_ZSt15__once_callable)
	lw	s0, %pcrel_lo(.Lpcrel_hi8)(a2)
	sw	a1, 0(sp)
.Lpcrel_hi9:
	auipc	a1, %tls_ie_pcrel_hi(_ZSt11__once_call)
	lw	s1, %pcrel_lo(.Lpcrel_hi9)(a1)
	add	s0, s0, tp
	mv	a1, sp
	sw	a1, 0(s0)
	add	s1, s1, tp
	lui	a1, %hi(_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIRZ4mainE3$_8JEEvRS_OT_DpOT0_EUlvE_EERS6_ENUlvE_8__invokeEv)
	addi	a1, a1, %lo(_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIRZ4mainE3$_8JEEvRS_OT_DpOT0_EUlvE_EERS6_ENUlvE_8__invokeEv)
	sw	a1, 0(s1)
.Ltmp445:
	lui	a1, %hi(__once_proxy)
	addi	a1, a1, %lo(__once_proxy)
	call	pthread_once
.Ltmp446:
# %bb.1:
	bnez	a0, .LBB95_3
# %bb.2:
	sw	zero, 0(s0)
	sw	zero, 0(s1)
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	lw	s1, 4(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.LBB95_3:
.Ltmp447:
	call	_ZSt20__throw_system_errori
.Ltmp448:
# %bb.4:
.LBB95_5:
.Ltmp449:
	sw	zero, 0(s0)
	sw	zero, 0(s1)
	call	_Unwind_Resume
.Lfunc_end95:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_9EEEEE6_M_runEv, .Lfunc_end95-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_9EEEEE6_M_runEv
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table95:
.Lexception32:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end32-.Lcst_begin32
.Lcst_begin32:
	.word	.Ltmp445-.Lfunc_begin32         # >> Call Site 1 <<
	.word	.Ltmp448-.Ltmp445               #   Call between .Ltmp445 and .Ltmp448
	.word	.Ltmp449-.Lfunc_begin32         #     jumps to .Ltmp449
	.byte	0                               #   On action: cleanup
	.word	.Ltmp448-.Lfunc_begin32         # >> Call Site 2 <<
	.word	.Lfunc_end95-.Ltmp448           #   Call between .Ltmp448 and .Lfunc_end95
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end32:
	.p2align	2, 0x0
                                        # -- End function
	.text
	.p2align	1                               # -- Begin function _ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIRZ4mainE3$_8JEEvRS_OT_DpOT0_EUlvE_EERS6_ENUlvE_8__invokeEv
	.type	_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIRZ4mainE3$_8JEEvRS_OT_DpOT0_EUlvE_EERS6_ENUlvE_8__invokeEv,@function
_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIRZ4mainE3$_8JEEvRS_OT_DpOT0_EUlvE_EERS6_ENUlvE_8__invokeEv: # @"_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIRZ4mainE3$_8JEEvRS_OT_DpOT0_EUlvE_EERS6_ENUlvE_8__invokeEv"
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -32
	.cfi_def_cfa_offset 32
	sw	ra, 28(sp)                      # 4-byte Folded Spill
	sw	s0, 24(sp)                      # 4-byte Folded Spill
	sw	s1, 20(sp)                      # 4-byte Folded Spill
	sw	s2, 16(sp)                      # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
.Lpcrel_hi10:
	auipc	a0, %tls_ie_pcrel_hi(_ZSt15__once_callable)
	lw	a0, %pcrel_lo(.Lpcrel_hi10)(a0)
	add	a0, a0, tp
	lw	a0, 0(a0)
	lw	s2, 0(a0)
	sw	zero, 4(sp)
	sw	zero, 0(sp)
	lui	a0, 488
	addi	a0, a0, 1152
	sw	a0, 8(sp)
	li	s1, -1
	li	s0, 4
.LBB96_1:                               # =>This Inner Loop Header: Depth=1
	mv	a0, sp
	mv	a1, sp
	call	nanosleep
	bne	a0, s1, .LBB96_3
# %bb.2:                                #   in Loop: Header=BB96_1 Depth=1
	call	__errno_location
	lw	a0, 0(a0)
	beq	a0, s0, .LBB96_1
.LBB96_3:
	lw	a0, 0(s2)
	lw	a1, 0(a0)
	addi	a1, a1, 1
	sw	a1, 0(a0)
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.Lfunc_end96:
	.size	_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIRZ4mainE3$_8JEEvRS_OT_DpOT0_EUlvE_EERS6_ENUlvE_8__invokeEv, .Lfunc_end96-_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIRZ4mainE3$_8JEEvRS_OT_DpOT0_EUlvE_EERS6_ENUlvE_8__invokeEv
	.cfi_endproc
                                        # -- End function
	.p2align	1                               # -- Begin function _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_10EEEEED0Ev
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_10EEEEED0Ev,@function
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_10EEEEED0Ev: # @"_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_10EEEEED0Ev"
# %bb.0:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	mv	s0, a0
	call	_ZNSt6thread6_StateD2Ev
	mv	a0, s0
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	tail	_ZdlPv
.Lfunc_end97:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_10EEEEED0Ev, .Lfunc_end97-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_10EEEEED0Ev
                                        # -- End function
	.p2align	1                               # -- Begin function _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_10EEEEE6_M_runEv
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_10EEEEE6_M_runEv,@function
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_10EEEEE6_M_runEv: # @"_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_10EEEEE6_M_runEv"
.Lfunc_begin33:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception33
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	sw	s1, 4(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	lw	a1, 8(a0)
	lw	a0, 4(a0)
.Lpcrel_hi11:
	auipc	a2, %tls_ie_pcrel_hi(_ZSt15__once_callable)
	lw	s0, %pcrel_lo(.Lpcrel_hi11)(a2)
	sw	a1, 0(sp)
.Lpcrel_hi12:
	auipc	a1, %tls_ie_pcrel_hi(_ZSt11__once_call)
	lw	s1, %pcrel_lo(.Lpcrel_hi12)(a1)
	add	s0, s0, tp
	mv	a1, sp
	sw	a1, 0(s0)
	add	s1, s1, tp
	lui	a1, %hi(_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIRZ4mainE3$_8JEEvRS_OT_DpOT0_EUlvE_EERS6_ENUlvE_8__invokeEv)
	addi	a1, a1, %lo(_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIRZ4mainE3$_8JEEvRS_OT_DpOT0_EUlvE_EERS6_ENUlvE_8__invokeEv)
	sw	a1, 0(s1)
.Ltmp450:
	lui	a1, %hi(__once_proxy)
	addi	a1, a1, %lo(__once_proxy)
	call	pthread_once
.Ltmp451:
# %bb.1:
	bnez	a0, .LBB98_3
# %bb.2:
	sw	zero, 0(s0)
	sw	zero, 0(s1)
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	lw	s1, 4(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.LBB98_3:
.Ltmp452:
	call	_ZSt20__throw_system_errori
.Ltmp453:
# %bb.4:
.LBB98_5:
.Ltmp454:
	sw	zero, 0(s0)
	sw	zero, 0(s1)
	call	_Unwind_Resume
.Lfunc_end98:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_10EEEEE6_M_runEv, .Lfunc_end98-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_10EEEEE6_M_runEv
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table98:
.Lexception33:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end33-.Lcst_begin33
.Lcst_begin33:
	.word	.Ltmp450-.Lfunc_begin33         # >> Call Site 1 <<
	.word	.Ltmp453-.Ltmp450               #   Call between .Ltmp450 and .Ltmp453
	.word	.Ltmp454-.Lfunc_begin33         #     jumps to .Ltmp454
	.byte	0                               #   On action: cleanup
	.word	.Ltmp453-.Lfunc_begin33         # >> Call Site 2 <<
	.word	.Lfunc_end98-.Ltmp453           #   Call between .Ltmp453 and .Lfunc_end98
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end33:
	.p2align	2, 0x0
                                        # -- End function
	.text
	.p2align	1                               # -- Begin function _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_11EEEEED0Ev
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_11EEEEED0Ev,@function
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_11EEEEED0Ev: # @"_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_11EEEEED0Ev"
# %bb.0:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	mv	s0, a0
	call	_ZNSt6thread6_StateD2Ev
	mv	a0, s0
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	tail	_ZdlPv
.Lfunc_end99:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_11EEEEED0Ev, .Lfunc_end99-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_11EEEEED0Ev
                                        # -- End function
	.p2align	1                               # -- Begin function _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_11EEEEE6_M_runEv
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_11EEEEE6_M_runEv,@function
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_11EEEEE6_M_runEv: # @"_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_11EEEEE6_M_runEv"
.Lfunc_begin34:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception34
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	mv	s0, a0
	lw	a3, 4(a0)
	lui	a0, %hi(_ZZNSt8__detail18__waiter_pool_base6_S_forEPKvE3__w)
	addi	a0, a0, %lo(_ZZNSt8__detail18__waiter_pool_base6_S_forEPKvE3__w)
	slli	a1, a3, 5
	andi	a1, a1, 1920
	add	a0, a0, a1
	sw	a0, 0(sp)
	sw	a3, 4(sp)
	li	a1, 1
	amoadd.w.aqrl	zero, a1, (a0)
.Ltmp455:
	mv	a0, sp
	li	a2, 5
	li	a1, 0
	call	_ZNSt8__detail8__waiterISt17integral_constantIbLb1EEE12_M_do_wait_vIiZNKSt13__atomic_baseIiE4waitEiSt12memory_orderEUlvE_EEvT_T0_
.Ltmp456:
# %bb.1:
	lw	a0, 0(sp)
	li	a1, -1
	amoadd.w.rl	zero, a1, (a0)
	lw	a0, 4(s0)
	fence	rw, rw
	lw	a1, 0(a0)
	fence	r, rw
	lui	a0, %hi(.L.str.19)
	addi	a0, a0, %lo(.L.str.19)
	call	printf
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.LBB100_2:
.Ltmp457:
	call	__clang_call_terminate
.Lfunc_end100:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_11EEEEE6_M_runEv, .Lfunc_end100-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_11EEEEE6_M_runEv
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table100:
.Lexception34:
	.byte	255                             # @LPStart Encoding = omit
	.byte	155                             # @TType Encoding = indirect pcrel sdata4
	.uleb128 .Lttbase22-.Lttbaseref22
.Lttbaseref22:
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end34-.Lcst_begin34
.Lcst_begin34:
	.word	.Ltmp455-.Lfunc_begin34         # >> Call Site 1 <<
	.word	.Ltmp456-.Ltmp455               #   Call between .Ltmp455 and .Ltmp456
	.word	.Ltmp457-.Lfunc_begin34         #     jumps to .Ltmp457
	.byte	1                               #   On action: 1
.Lcst_end34:
	.byte	1                               # >> Action Record 1 <<
                                        #   Catch TypeInfo 1
	.byte	0                               #   No further actions
	.p2align	2, 0x0
                                        # >> Catch TypeInfos <<
	.word	0                               # TypeInfo 1
.Lttbase22:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSt8__detail8__waiterISt17integral_constantIbLb1EEE12_M_do_wait_vIiZNKSt13__atomic_baseIiE4waitEiSt12memory_orderEUlvE_EEvT_T0_,"axG",@progbits,_ZNSt8__detail8__waiterISt17integral_constantIbLb1EEE12_M_do_wait_vIiZNKSt13__atomic_baseIiE4waitEiSt12memory_orderEUlvE_EEvT_T0_,comdat
	.weak	_ZNSt8__detail8__waiterISt17integral_constantIbLb1EEE12_M_do_wait_vIiZNKSt13__atomic_baseIiE4waitEiSt12memory_orderEUlvE_EEvT_T0_ # -- Begin function _ZNSt8__detail8__waiterISt17integral_constantIbLb1EEE12_M_do_wait_vIiZNKSt13__atomic_baseIiE4waitEiSt12memory_orderEUlvE_EEvT_T0_
	.p2align	1
	.type	_ZNSt8__detail8__waiterISt17integral_constantIbLb1EEE12_M_do_wait_vIiZNKSt13__atomic_baseIiE4waitEiSt12memory_orderEUlvE_EEvT_T0_,@function
_ZNSt8__detail8__waiterISt17integral_constantIbLb1EEE12_M_do_wait_vIiZNKSt13__atomic_baseIiE4waitEiSt12memory_orderEUlvE_EEvT_T0_: # @_ZNSt8__detail8__waiterISt17integral_constantIbLb1EEE12_M_do_wait_vIiZNKSt13__atomic_baseIiE4waitEiSt12memory_orderEUlvE_EEvT_T0_
.Lfunc_begin35:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception35
# %bb.0:
	addi	sp, sp, -48
	.cfi_def_cfa_offset 48
	sw	ra, 44(sp)                      # 4-byte Folded Spill
	sw	s0, 40(sp)                      # 4-byte Folded Spill
	sw	s1, 36(sp)                      # 4-byte Folded Spill
	sw	s2, 32(sp)                      # 4-byte Folded Spill
	sw	s3, 28(sp)                      # 4-byte Folded Spill
	sw	s4, 24(sp)                      # 4-byte Folded Spill
	sw	s5, 20(sp)                      # 4-byte Folded Spill
	sw	s6, 16(sp)                      # 4-byte Folded Spill
	sw	s7, 12(sp)                      # 4-byte Folded Spill
	sw	s8, 8(sp)                       # 4-byte Folded Spill
	sw	s9, 4(sp)                       # 4-byte Folded Spill
	sw	s10, 0(sp)                      # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	.cfi_offset s4, -24
	.cfi_offset s5, -28
	.cfi_offset s6, -32
	.cfi_offset s7, -36
	.cfi_offset s8, -40
	.cfi_offset s9, -44
	.cfi_offset s10, -48
	mv	s4, a3
	mv	s2, a2
	mv	s1, a1
	mv	s3, a0
	li	s0, 0
	li	a0, 1
	addi	s10, a2, -1
	li	s5, 2
	li	s6, 16
	li	s7, 5
	li	s8, 4
	li	s9, 11
	j	.LBB101_4
.LBB101_1:                              #   in Loop: Header=BB101_4 Depth=1
	fence	rw, rw
.LBB101_2:                              #   in Loop: Header=BB101_4 Depth=1
	lw	a1, 0(s4)
	fence	r, rw
.LBB101_3:                              #   in Loop: Header=BB101_4 Depth=1
	li	s0, 0
	li	a0, 1
	bne	a1, s1, .LBB101_17
.LBB101_4:                              # =>This Inner Loop Header: Depth=1
	bltu	s10, s5, .LBB101_7
# %bb.5:                                #   in Loop: Header=BB101_4 Depth=1
	bne	s2, s7, .LBB101_8
# %bb.6:                                #   in Loop: Header=BB101_4 Depth=1
	fence	rw, rw
.LBB101_7:                              #   in Loop: Header=BB101_4 Depth=1
	lw	a1, 0(s4)
	fence	r, rw
	beq	a1, s1, .LBB101_9
	j	.LBB101_10
.LBB101_8:                              #   in Loop: Header=BB101_4 Depth=1
	lw	a1, 0(s4)
	bne	a1, s1, .LBB101_10
.LBB101_9:                              #   in Loop: Header=BB101_4 Depth=1
	call	sched_yield
	addi	a1, s0, 1
	sltiu	a0, s0, 15
	mv	s0, a1
	bne	a1, s6, .LBB101_4
.LBB101_10:                             #   in Loop: Header=BB101_4 Depth=1
	andi	a0, a0, 1
	bnez	a0, .LBB101_17
# %bb.11:                               #   in Loop: Header=BB101_4 Depth=1
	lw	a1, 4(s3)
	li	a0, 422
	li	a2, 0
	mv	a3, s1
	li	a4, 0
	call	syscall
	beqz	a0, .LBB101_14
# %bb.12:                               #   in Loop: Header=BB101_4 Depth=1
	call	__errno_location
	lw	a0, 0(a0)
	beq	a0, s8, .LBB101_14
# %bb.13:                               #   in Loop: Header=BB101_4 Depth=1
	bne	a0, s9, .LBB101_18
.LBB101_14:                             #   in Loop: Header=BB101_4 Depth=1
	bltu	s10, s5, .LBB101_2
# %bb.15:                               #   in Loop: Header=BB101_4 Depth=1
	beq	s2, s7, .LBB101_1
# %bb.16:                               #   in Loop: Header=BB101_4 Depth=1
	lw	a1, 0(s4)
	j	.LBB101_3
.LBB101_17:
	lw	ra, 44(sp)                      # 4-byte Folded Reload
	lw	s0, 40(sp)                      # 4-byte Folded Reload
	lw	s1, 36(sp)                      # 4-byte Folded Reload
	lw	s2, 32(sp)                      # 4-byte Folded Reload
	lw	s3, 28(sp)                      # 4-byte Folded Reload
	lw	s4, 24(sp)                      # 4-byte Folded Reload
	lw	s5, 20(sp)                      # 4-byte Folded Reload
	lw	s6, 16(sp)                      # 4-byte Folded Reload
	lw	s7, 12(sp)                      # 4-byte Folded Reload
	lw	s8, 8(sp)                       # 4-byte Folded Reload
	lw	s9, 4(sp)                       # 4-byte Folded Reload
	lw	s10, 0(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 48
	ret
.LBB101_18:
.Ltmp458:
	call	_ZSt20__throw_system_errori
.Ltmp459:
# %bb.19:
.LBB101_20:
.Ltmp460:
	call	__clang_call_terminate
.Lfunc_end101:
	.size	_ZNSt8__detail8__waiterISt17integral_constantIbLb1EEE12_M_do_wait_vIiZNKSt13__atomic_baseIiE4waitEiSt12memory_orderEUlvE_EEvT_T0_, .Lfunc_end101-_ZNSt8__detail8__waiterISt17integral_constantIbLb1EEE12_M_do_wait_vIiZNKSt13__atomic_baseIiE4waitEiSt12memory_orderEUlvE_EEvT_T0_
	.cfi_endproc
	.section	.gcc_except_table._ZNSt8__detail8__waiterISt17integral_constantIbLb1EEE12_M_do_wait_vIiZNKSt13__atomic_baseIiE4waitEiSt12memory_orderEUlvE_EEvT_T0_,"aG",@progbits,_ZNSt8__detail8__waiterISt17integral_constantIbLb1EEE12_M_do_wait_vIiZNKSt13__atomic_baseIiE4waitEiSt12memory_orderEUlvE_EEvT_T0_,comdat
	.p2align	2, 0x0
GCC_except_table101:
.Lexception35:
	.byte	255                             # @LPStart Encoding = omit
	.byte	155                             # @TType Encoding = indirect pcrel sdata4
	.uleb128 .Lttbase23-.Lttbaseref23
.Lttbaseref23:
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end35-.Lcst_begin35
.Lcst_begin35:
	.word	.Ltmp458-.Lfunc_begin35         # >> Call Site 1 <<
	.word	.Ltmp459-.Ltmp458               #   Call between .Ltmp458 and .Ltmp459
	.word	.Ltmp460-.Lfunc_begin35         #     jumps to .Ltmp460
	.byte	1                               #   On action: 1
.Lcst_end35:
	.byte	1                               # >> Action Record 1 <<
                                        #   Catch TypeInfo 1
	.byte	0                               #   No further actions
	.p2align	2, 0x0
                                        # >> Catch TypeInfos <<
	.word	0                               # TypeInfo 1
.Lttbase23:
	.p2align	2, 0x0
                                        # -- End function
	.text
	.p2align	1                               # -- Begin function _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_12EEEEED0Ev
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_12EEEEED0Ev,@function
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_12EEEEED0Ev: # @"_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_12EEEEED0Ev"
# %bb.0:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	mv	s0, a0
	call	_ZNSt6thread6_StateD2Ev
	mv	a0, s0
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	tail	_ZdlPv
.Lfunc_end102:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_12EEEEED0Ev, .Lfunc_end102-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_12EEEEED0Ev
                                        # -- End function
	.p2align	1                               # -- Begin function _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_12EEEEE6_M_runEv
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_12EEEEE6_M_runEv,@function
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_12EEEEE6_M_runEv: # @"_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_12EEEEE6_M_runEv"
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -32
	.cfi_def_cfa_offset 32
	sw	ra, 28(sp)                      # 4-byte Folded Spill
	sw	s0, 24(sp)                      # 4-byte Folded Spill
	sw	s1, 20(sp)                      # 4-byte Folded Spill
	sw	s2, 16(sp)                      # 4-byte Folded Spill
	sw	s3, 12(sp)                      # 4-byte Folded Spill
	sw	s4, 8(sp)                       # 4-byte Folded Spill
	sw	s5, 4(sp)                       # 4-byte Folded Spill
	sw	s6, 0(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	.cfi_offset s4, -24
	.cfi_offset s5, -28
	.cfi_offset s6, -32
	mv	s2, a0
	li	s3, 0
	li	s0, 11
	li	s4, 35
	lui	a0, 7
	addi	s5, a0, 1328
	li	s6, 200
.LBB103_1:                              # =>This Loop Header: Depth=1
                                        #     Child Loop BB103_2 Depth 2
	lw	s1, 4(s2)
.LBB103_2:                              #   Parent Loop BB103_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	mv	a0, s1
	call	pthread_rwlock_rdlock
	beq	a0, s0, .LBB103_2
# %bb.3:                                #   in Loop: Header=BB103_1 Depth=1
	beq	a0, s4, .LBB103_6
# %bb.4:                                #   in Loop: Header=BB103_1 Depth=1
	lw	a0, 12(s2)
	lw	a1, 8(s2)
	lw	a0, 0(a0)
	lw	a2, 0(a1)
	xor	a0, a0, s5
	seqz	a0, a0
	or	a0, a0, a2
	sw	a0, 0(a1)
	mv	a0, s1
	call	pthread_rwlock_unlock
	addi	s3, s3, 1
	bne	s3, s6, .LBB103_1
# %bb.5:
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	lw	s5, 4(sp)                       # 4-byte Folded Reload
	lw	s6, 0(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB103_6:
	li	a0, 35
	call	_ZSt20__throw_system_errori
.Lfunc_end103:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_12EEEEE6_M_runEv, .Lfunc_end103-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_12EEEEE6_M_runEv
	.cfi_endproc
                                        # -- End function
	.p2align	1                               # -- Begin function _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEED2Ev
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEED2Ev,@function
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEED2Ev: # @"_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEED2Ev"
# %bb.0:
	lw	a1, 4(a0)
	lui	a2, %hi(_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEEE+8)
	addi	a2, a2, %lo(_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEEE+8)
	sw	a2, 0(a0)
	beqz	a1, .LBB104_3
# %bb.1:
	li	a2, -1
	amoadd.w.aqrl	a2, a2, (a1)
	li	a3, 1
	bne	a2, a3, .LBB104_3
# %bb.2:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	mv	s0, a0
	mv	a0, a1
	call	_ZdlPv
	mv	a0, s0
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
.LBB104_3:
	tail	_ZNSt6thread6_StateD2Ev
.Lfunc_end104:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEED2Ev, .Lfunc_end104-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEED2Ev
                                        # -- End function
	.p2align	1                               # -- Begin function _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEED0Ev
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEED0Ev,@function
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEED0Ev: # @"_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEED0Ev"
# %bb.0:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	mv	s0, a0
	lw	a0, 4(a0)
	lui	a1, %hi(_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEEE+8)
	addi	a1, a1, %lo(_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEEE+8)
	sw	a1, 0(s0)
	beqz	a0, .LBB105_3
# %bb.1:
	li	a1, -1
	amoadd.w.aqrl	a1, a1, (a0)
	li	a2, 1
	bne	a1, a2, .LBB105_3
# %bb.2:
	call	_ZdlPv
.LBB105_3:
	mv	a0, s0
	call	_ZNSt6thread6_StateD2Ev
	mv	a0, s0
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	tail	_ZdlPv
.Lfunc_end105:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEED0Ev, .Lfunc_end105-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEED0Ev
                                        # -- End function
	.p2align	1                               # -- Begin function _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEE6_M_runEv
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEE6_M_runEv,@function
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEE6_M_runEv: # @"_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEE6_M_runEv"
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	lw	s0, 4(a0)
	sw	zero, 4(a0)
	j	.LBB106_2
.LBB106_1:                              #   in Loop: Header=BB106_2 Depth=1
	call	sched_yield
.LBB106_2:                              # =>This Inner Loop Header: Depth=1
	beqz	s0, .LBB106_1
# %bb.3:                                #   in Loop: Header=BB106_2 Depth=1
	lw	a0, 4(s0)
	andi	a0, a0, 1
	fence	r, rw
	beqz	a0, .LBB106_1
# %bb.4:
	lui	a0, %hi(.Lstr.22)
	addi	a0, a0, %lo(.Lstr.22)
	call	puts
	li	a0, -1
	amoadd.w.aqrl	a0, a0, (s0)
	li	a1, 1
	bne	a0, a1, .LBB106_6
# %bb.5:
	mv	a0, s0
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	tail	_ZdlPv
.LBB106_6:
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.Lfunc_end106:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEE6_M_runEv, .Lfunc_end106-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEE6_M_runEv
	.cfi_endproc
                                        # -- End function
	.p2align	1                               # -- Begin function _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_13EEEEED0Ev
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_13EEEEED0Ev,@function
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_13EEEEED0Ev: # @"_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_13EEEEED0Ev"
# %bb.0:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	mv	s0, a0
	call	_ZNSt6thread6_StateD2Ev
	mv	a0, s0
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	tail	_ZdlPv
.Lfunc_end107:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_13EEEEED0Ev, .Lfunc_end107-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_13EEEEED0Ev
                                        # -- End function
	.p2align	1                               # -- Begin function _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_13EEEEE6_M_runEv
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_13EEEEE6_M_runEv,@function
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_13EEEEE6_M_runEv: # @"_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_13EEEEE6_M_runEv"
# %bb.0:
.LBB108_1:                              # =>This Inner Loop Header: Depth=1
	lw	a1, 4(a0)
	lw	a1, 0(a1)
	fence	r, rw
	beqz	a1, .LBB108_1
# %bb.2:
	lui	a0, %hi(.Lstr.23)
	addi	a0, a0, %lo(.Lstr.23)
	tail	puts
.Lfunc_end108:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_13EEEEE6_M_runEv, .Lfunc_end108-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_13EEEEE6_M_runEv
                                        # -- End function
	.p2align	1                               # -- Begin function _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_14EEEEED0Ev
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_14EEEEED0Ev,@function
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_14EEEEED0Ev: # @"_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_14EEEEED0Ev"
# %bb.0:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	mv	s0, a0
	call	_ZNSt6thread6_StateD2Ev
	mv	a0, s0
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	tail	_ZdlPv
.Lfunc_end109:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_14EEEEED0Ev, .Lfunc_end109-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_14EEEEED0Ev
                                        # -- End function
	.p2align	1                               # -- Begin function _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_14EEEEE6_M_runEv
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_14EEEEE6_M_runEv,@function
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_14EEEEE6_M_runEv: # @"_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_14EEEEE6_M_runEv"
# %bb.0:
	ret
.Lfunc_end110:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_14EEEEE6_M_runEv, .Lfunc_end110-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_14EEEEE6_M_runEv
                                        # -- End function
	.globl	_ZTH4textB5cxx11                # -- Begin function _ZTH4textB5cxx11
	.p2align	1
	.type	_ZTH4textB5cxx11,@function
_ZTH4textB5cxx11:                       # @_ZTH4textB5cxx11
	.cfi_startproc
# %bb.0:
	lui	a0, %tprel_hi(__tls_guard)
	add	a0, a0, tp, %tprel_add(__tls_guard)
	lbu	a1, %tprel_lo(__tls_guard)(a0)
	beqz	a1, .LBB111_2
# %bb.1:
	ret
.LBB111_2:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	li	a1, 1
	sb	a1, %tprel_lo(__tls_guard)(a0)
	lui	a0, %tprel_hi(_Z4textB5cxx11)
	add	a0, a0, tp, %tprel_add(_Z4textB5cxx11)
	addi	a1, a0, %tprel_lo(_Z4textB5cxx11)
	addi	a2, a1, 8
	sw	a2, %tprel_lo(_Z4textB5cxx11)(a0)
	lui	a0, 468503
	addi	a0, a0, 1139
	sw	a0, 8(a1)
	li	a0, 116
	sh	a0, 12(a1)
	li	a0, 5
	sw	a0, 4(a1)
	lui	a0, %hi(_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev)
	addi	a0, a0, %lo(_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev)
	lui	a2, %hi(__dso_handle)
	addi	s0, a2, %lo(__dso_handle)
	mv	a2, s0
	call	__cxa_thread_atexit
	lui	a0, %hi(_ZN4LoudD2Ev)
	addi	a0, a0, %lo(_ZN4LoudD2Ev)
	lui	a1, %tprel_hi(loud)
	add	a1, a1, tp, %tprel_add(loud)
	addi	a1, a1, %tprel_lo(loud)
	mv	a2, s0
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	tail	__cxa_thread_atexit
.Lfunc_end111:
	.size	_ZTH4textB5cxx11, .Lfunc_end111-_ZTH4textB5cxx11
	.cfi_endproc
                                        # -- End function
	.section	.text._ZTW3own,"axG",@progbits,_ZTW3own,comdat
	.hidden	_ZTW3own                        # -- Begin function _ZTW3own
	.weak	_ZTW3own
	.p2align	1
	.type	_ZTW3own,@function
_ZTW3own:                               # @_ZTW3own
	.cfi_startproc
# %bb.0:
	lui	a0, %tprel_hi(own)
	add	a0, a0, tp, %tprel_add(own)
	addi	a0, a0, %tprel_lo(own)
	ret
.Lfunc_end112:
	.size	_ZTW3own, .Lfunc_end112-_ZTW3own
	.cfi_endproc
                                        # -- End function
	.type	own,@object                     # @own
	.section	.tdata,"awT",@progbits
	.globl	own
	.p2align	2, 0x0
own:
	.word	7                               # 0x7
	.size	own, 4

	.type	_Z4textB5cxx11,@object          # @_Z4textB5cxx11
	.section	.tbss,"awT",@nobits
	.globl	_Z4textB5cxx11
	.p2align	2, 0x0
_Z4textB5cxx11:
	.zero	24
	.size	_Z4textB5cxx11, 24

	.type	.L.str,@object                  # @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"start"
	.size	.L.str, 6

	.hidden	__dso_handle
	.type	loud,@object                    # @loud
	.section	.tbss,"awT",@nobits
	.globl	loud
	.p2align	2, 0x0
loud:
	.zero	4
	.size	loud, 4

	.type	.L.str.2,@object                # @.str.2
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.2:
	.asciz	"%d %ld %d %s\n"
	.size	.L.str.2, 14

	.type	.L.str.3,@object                # @.str.3
.L.str.3:
	.asciz	"%zu\n"
	.size	.L.str.3, 5

	.type	.L.str.4,@object                # @.str.4
.L.str.4:
	.asciz	"%d\n"
	.size	.L.str.4, 4

	.type	.L.str.6,@object                # @.str.6
.L.str.6:
	.asciz	"%d %d\n"
	.size	.L.str.6, 7

	.type	.L.str.8,@object                # @.str.8
.L.str.8:
	.asciz	"basic_string::_M_create"
	.size	.L.str.8, 24

	.type	.L.str.9,@object                # @.str.9
.L.str.9:
	.asciz	"gone %d\n"
	.size	.L.str.9, 9

	.type	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEEE,@object # @"_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEEE"
	.section	.rodata,"a",@progbits
	.p2align	2, 0x0
_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEEE:
	.word	0
	.word	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEEE
	.word	_ZNSt6thread6_StateD2Ev
	.word	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEED0Ev
	.word	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEE6_M_runEv
	.size	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEEE, 20

	.type	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEEE,@object # @"_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEEE"
_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEEE:
	.asciz	"NSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEEE"
	.size	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEEE, 65

	.type	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEEE,@object # @"_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEEE"
	.p2align	2, 0x0
_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEEE:
	.word	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.word	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEEE
	.word	_ZTINSt6thread6_StateE
	.size	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEEE, 12

	.type	.L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits,@object # @__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits:
	.asciz	"00010203040506070809101112131415161718192021222324252627282930313233343536373839404142434445464748495051525354555657585960616263646566676869707172737475767778798081828384858687888990919293949596979899"
	.size	.L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits, 201

	.type	.L.str.11,@object               # @.str.11
.L.str.11:
	.asciz	"basic_string::append"
	.size	.L.str.11, 21

	.type	.L.str.13,@object               # @.str.13
.L.str.13:
	.asciz	"basic_string::_M_replace"
	.size	.L.str.13, 25

	.type	.L.str.15,@object               # @.str.15
.L.str.15:
	.asciz	"vector::_M_realloc_insert"
	.size	.L.str.15, 26

	.type	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_2EEEEEE,@object # @"_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_2EEEEEE"
	.section	.rodata,"a",@progbits
	.p2align	2, 0x0
_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_2EEEEEE:
	.word	0
	.word	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_2EEEEEE
	.word	_ZNSt6thread6_StateD2Ev
	.word	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_2EEEEED0Ev
	.word	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_2EEEEE6_M_runEv
	.size	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_2EEEEEE, 20

	.type	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_2EEEEEE,@object # @"_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_2EEEEEE"
_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_2EEEEEE:
	.asciz	"NSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_2EEEEEE"
	.size	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_2EEEEEE, 65

	.type	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_2EEEEEE,@object # @"_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_2EEEEEE"
	.p2align	2, 0x0
_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_2EEEEEE:
	.word	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.word	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_2EEEEEE
	.word	_ZTINSt6thread6_StateE
	.size	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_2EEEEEE, 12

	.type	_ZZNSt8__detail18__waiter_pool_base6_S_forEPKvE3__w,@object # @_ZZNSt8__detail18__waiter_pool_base6_S_forEPKvE3__w
	.section	.bss._ZZNSt8__detail18__waiter_pool_base6_S_forEPKvE3__w,"awG",@nobits,_ZZNSt8__detail18__waiter_pool_base6_S_forEPKvE3__w,comdat
	.weak	_ZZNSt8__detail18__waiter_pool_base6_S_forEPKvE3__w
	.p2align	6, 0x0
_ZZNSt8__detail18__waiter_pool_base6_S_forEPKvE3__w:
	.word	0                               # 0x0
	.zero	60
	.word	0                               # 0x0
	.zero	60
	.word	0                               # 0x0
	.zero	60
	.word	0                               # 0x0
	.zero	60
	.word	0                               # 0x0
	.zero	60
	.word	0                               # 0x0
	.zero	60
	.word	0                               # 0x0
	.zero	60
	.word	0                               # 0x0
	.zero	60
	.word	0                               # 0x0
	.zero	60
	.word	0                               # 0x0
	.zero	60
	.word	0                               # 0x0
	.zero	60
	.word	0                               # 0x0
	.zero	60
	.word	0                               # 0x0
	.zero	60
	.word	0                               # 0x0
	.zero	60
	.word	0                               # 0x0
	.zero	60
	.word	0                               # 0x0
	.zero	60
	.word	0                               # 0x0
	.zero	60
	.word	0                               # 0x0
	.zero	60
	.word	0                               # 0x0
	.zero	60
	.word	0                               # 0x0
	.zero	60
	.word	0                               # 0x0
	.zero	60
	.word	0                               # 0x0
	.zero	60
	.word	0                               # 0x0
	.zero	60
	.word	0                               # 0x0
	.zero	60
	.word	0                               # 0x0
	.zero	60
	.word	0                               # 0x0
	.zero	60
	.word	0                               # 0x0
	.zero	60
	.word	0                               # 0x0
	.zero	60
	.word	0                               # 0x0
	.zero	60
	.word	0                               # 0x0
	.zero	60
	.word	0                               # 0x0
	.zero	60
	.word	0                               # 0x0
	.zero	60
	.size	_ZZNSt8__detail18__waiter_pool_base6_S_forEPKvE3__w, 2048

	.type	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_4EEEEEE,@object # @"_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_4EEEEEE"
	.section	.rodata,"a",@progbits
	.p2align	2, 0x0
_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_4EEEEEE:
	.word	0
	.word	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_4EEEEEE
	.word	_ZNSt6thread6_StateD2Ev
	.word	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_4EEEEED0Ev
	.word	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_4EEEEE6_M_runEv
	.size	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_4EEEEEE, 20

	.type	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_4EEEEEE,@object # @"_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_4EEEEEE"
_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_4EEEEEE:
	.asciz	"NSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_4EEEEEE"
	.size	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_4EEEEEE, 65

	.type	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_4EEEEEE,@object # @"_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_4EEEEEE"
	.p2align	2, 0x0
_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_4EEEEEE:
	.word	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.word	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_4EEEEEE
	.word	_ZTINSt6thread6_StateE
	.size	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_4EEEEEE, 12

	.type	.L.str.16,@object               # @.str.16
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.16:
	.asciz	"cannot create std::deque larger than max_size()"
	.size	.L.str.16, 48

	.type	_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE,@object # @"_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE"
	.section	.rodata,"a",@progbits
	.p2align	2, 0x0
_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE:
	.word	0
	.word	_ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE
	.word	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EED2Ev
	.word	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev
	.word	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv
	.word	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv
	.word	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info
	.size	_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE, 28

	.type	_ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE,@object # @"_ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE"
_ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE:
	.asciz	"St23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE"
	.size	_ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE, 151

	.type	_ZTSSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE,@object # @_ZTSSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE
	.section	.rodata._ZTSSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE,"aG",@progbits,_ZTSSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE,comdat
	.weak	_ZTSSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE
_ZTSSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE:
	.asciz	"St16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE"
	.size	_ZTSSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE, 52

	.type	_ZTSSt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE,@object # @_ZTSSt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE
	.section	.rodata._ZTSSt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE,"aG",@progbits,_ZTSSt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE,comdat
	.weak	_ZTSSt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE
_ZTSSt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE:
	.asciz	"St11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE"
	.size	_ZTSSt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE, 47

	.type	_ZTISt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE,@object # @_ZTISt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE
	.section	.rodata._ZTISt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE,"aG",@progbits,_ZTISt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE,comdat
	.weak	_ZTISt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE
	.p2align	2, 0x0
_ZTISt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE:
	.word	_ZTVN10__cxxabiv117__class_type_infoE+8
	.word	_ZTSSt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE
	.size	_ZTISt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE, 8

	.type	_ZTISt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE,@object # @_ZTISt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE
	.section	.rodata._ZTISt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE,"aG",@progbits,_ZTISt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE,comdat
	.weak	_ZTISt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE
	.p2align	2, 0x0
_ZTISt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE:
	.word	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.word	_ZTSSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE
	.word	_ZTISt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE
	.size	_ZTISt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE, 12

	.type	_ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE,@object # @"_ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE"
	.section	.rodata,"a",@progbits
	.p2align	2, 0x0
_ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE:
	.word	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.word	_ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE
	.word	_ZTISt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE
	.size	_ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE, 12

	.type	_ZTVNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEE,@object # @"_ZTVNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEE"
	.p2align	2, 0x0
_ZTVNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEE:
	.word	0
	.word	_ZTINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEE
	.word	_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiED2Ev
	.word	_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiED0Ev
	.word	_ZNSt13__future_base21_Async_state_commonV217_M_complete_asyncEv
	.word	_ZNKSt13__future_base13_State_baseV221_M_is_deferred_futureEv
	.size	_ZTVNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEE, 24

	.type	_ZTSNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEE,@object # @"_ZTSNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEE"
_ZTSNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEE:
	.asciz	"NSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEE"
	.size	_ZTSNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEE, 88

	.type	_ZTSNSt13__future_base21_Async_state_commonV2E,@object # @_ZTSNSt13__future_base21_Async_state_commonV2E
	.section	.rodata._ZTSNSt13__future_base21_Async_state_commonV2E,"aG",@progbits,_ZTSNSt13__future_base21_Async_state_commonV2E,comdat
	.weak	_ZTSNSt13__future_base21_Async_state_commonV2E
_ZTSNSt13__future_base21_Async_state_commonV2E:
	.asciz	"NSt13__future_base21_Async_state_commonV2E"
	.size	_ZTSNSt13__future_base21_Async_state_commonV2E, 43

	.type	_ZTSNSt13__future_base13_State_baseV2E,@object # @_ZTSNSt13__future_base13_State_baseV2E
	.section	.rodata._ZTSNSt13__future_base13_State_baseV2E,"aG",@progbits,_ZTSNSt13__future_base13_State_baseV2E,comdat
	.weak	_ZTSNSt13__future_base13_State_baseV2E
_ZTSNSt13__future_base13_State_baseV2E:
	.asciz	"NSt13__future_base13_State_baseV2E"
	.size	_ZTSNSt13__future_base13_State_baseV2E, 35

	.type	_ZTINSt13__future_base13_State_baseV2E,@object # @_ZTINSt13__future_base13_State_baseV2E
	.section	.rodata._ZTINSt13__future_base13_State_baseV2E,"aG",@progbits,_ZTINSt13__future_base13_State_baseV2E,comdat
	.weak	_ZTINSt13__future_base13_State_baseV2E
	.p2align	2, 0x0
_ZTINSt13__future_base13_State_baseV2E:
	.word	_ZTVN10__cxxabiv117__class_type_infoE+8
	.word	_ZTSNSt13__future_base13_State_baseV2E
	.size	_ZTINSt13__future_base13_State_baseV2E, 8

	.type	_ZTINSt13__future_base21_Async_state_commonV2E,@object # @_ZTINSt13__future_base21_Async_state_commonV2E
	.section	.rodata._ZTINSt13__future_base21_Async_state_commonV2E,"aG",@progbits,_ZTINSt13__future_base21_Async_state_commonV2E,comdat
	.weak	_ZTINSt13__future_base21_Async_state_commonV2E
	.p2align	2, 0x0
_ZTINSt13__future_base21_Async_state_commonV2E:
	.word	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.word	_ZTSNSt13__future_base21_Async_state_commonV2E
	.word	_ZTINSt13__future_base13_State_baseV2E
	.size	_ZTINSt13__future_base21_Async_state_commonV2E, 12

	.type	_ZTINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEE,@object # @"_ZTINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEE"
	.section	.rodata,"a",@progbits
	.p2align	2, 0x0
_ZTINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEE:
	.word	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.word	_ZTSNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEE
	.word	_ZTINSt13__future_base21_Async_state_commonV2E
	.size	_ZTINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEE, 12

	.type	_ZTVNSt13__future_base21_Async_state_commonV2E,@object # @_ZTVNSt13__future_base21_Async_state_commonV2E
	.section	.rodata._ZTVNSt13__future_base21_Async_state_commonV2E,"aG",@progbits,_ZTVNSt13__future_base21_Async_state_commonV2E,comdat
	.weak	_ZTVNSt13__future_base21_Async_state_commonV2E
	.p2align	2, 0x0
_ZTVNSt13__future_base21_Async_state_commonV2E:
	.word	0
	.word	_ZTINSt13__future_base21_Async_state_commonV2E
	.word	_ZNSt13__future_base21_Async_state_commonV2D2Ev
	.word	_ZNSt13__future_base21_Async_state_commonV2D0Ev
	.word	_ZNSt13__future_base21_Async_state_commonV217_M_complete_asyncEv
	.word	_ZNKSt13__future_base13_State_baseV221_M_is_deferred_futureEv
	.size	_ZTVNSt13__future_base21_Async_state_commonV2E, 24

	.type	_ZTVNSt13__future_base13_State_baseV2E,@object # @_ZTVNSt13__future_base13_State_baseV2E
	.section	.rodata._ZTVNSt13__future_base13_State_baseV2E,"aG",@progbits,_ZTVNSt13__future_base13_State_baseV2E,comdat
	.weak	_ZTVNSt13__future_base13_State_baseV2E
	.p2align	2, 0x0
_ZTVNSt13__future_base13_State_baseV2E:
	.word	0
	.word	_ZTINSt13__future_base13_State_baseV2E
	.word	_ZNSt13__future_base13_State_baseV2D2Ev
	.word	_ZNSt13__future_base13_State_baseV2D0Ev
	.word	_ZNSt13__future_base13_State_baseV217_M_complete_asyncEv
	.word	_ZNKSt13__future_base13_State_baseV221_M_is_deferred_futureEv
	.size	_ZTVNSt13__future_base13_State_baseV2E, 24

	.type	_ZTVNSt13__future_base7_ResultIiEE,@object # @_ZTVNSt13__future_base7_ResultIiEE
	.section	.rodata._ZTVNSt13__future_base7_ResultIiEE,"aG",@progbits,_ZTVNSt13__future_base7_ResultIiEE,comdat
	.weak	_ZTVNSt13__future_base7_ResultIiEE
	.p2align	2, 0x0
_ZTVNSt13__future_base7_ResultIiEE:
	.word	0
	.word	_ZTINSt13__future_base7_ResultIiEE
	.word	_ZNSt13__future_base7_ResultIiE10_M_destroyEv
	.word	_ZNSt13__future_base7_ResultIiED2Ev
	.word	_ZNSt13__future_base7_ResultIiED0Ev
	.size	_ZTVNSt13__future_base7_ResultIiEE, 20

	.type	_ZTSNSt13__future_base7_ResultIiEE,@object # @_ZTSNSt13__future_base7_ResultIiEE
	.section	.rodata._ZTSNSt13__future_base7_ResultIiEE,"aG",@progbits,_ZTSNSt13__future_base7_ResultIiEE,comdat
	.weak	_ZTSNSt13__future_base7_ResultIiEE
_ZTSNSt13__future_base7_ResultIiEE:
	.asciz	"NSt13__future_base7_ResultIiEE"
	.size	_ZTSNSt13__future_base7_ResultIiEE, 31

	.type	_ZTINSt13__future_base7_ResultIiEE,@object # @_ZTINSt13__future_base7_ResultIiEE
	.section	.rodata._ZTINSt13__future_base7_ResultIiEE,"aG",@progbits,_ZTINSt13__future_base7_ResultIiEE,comdat
	.weak	_ZTINSt13__future_base7_ResultIiEE
	.p2align	2, 0x0
_ZTINSt13__future_base7_ResultIiEE:
	.word	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.word	_ZTSNSt13__future_base7_ResultIiEE
	.word	_ZTINSt13__future_base12_Result_baseE
	.size	_ZTINSt13__future_base7_ResultIiEE, 12

	.type	_ZTSNSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEE,@object # @"_ZTSNSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEE"
	.section	.rodata,"a",@progbits
_ZTSNSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEE:
	.asciz	"NSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEE"
	.size	_ZTSNSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEE, 141

	.type	_ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEE,@object # @"_ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEE"
	.p2align	2, 0x0
_ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEE:
	.word	_ZTVN10__cxxabiv117__class_type_infoE+8
	.word	_ZTSNSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEE
	.size	_ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEE, 8

	.type	.L.str.17,@object               # @.str.17
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.17:
	.asciz	"std::future_error: "
	.size	.L.str.17, 20

	.type	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_5iEEEEiEEFvvEPS8_EEEEEE,@object # @"_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_5iEEEEiEEFvvEPS8_EEEEEE"
	.section	.rodata,"a",@progbits
	.p2align	2, 0x0
_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_5iEEEEiEEFvvEPS8_EEEEEE:
	.word	0
	.word	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_5iEEEEiEEFvvEPS8_EEEEEE
	.word	_ZNSt6thread6_StateD2Ev
	.word	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_5iEEEEiEEFvvEPS8_EEEEED0Ev
	.word	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_5iEEEEiEEFvvEPS8_EEEEE6_M_runEv
	.size	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_5iEEEEiEEFvvEPS8_EEEEEE, 20

	.type	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_5iEEEEiEEFvvEPS8_EEEEEE,@object # @"_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_5iEEEEiEEFvvEPS8_EEEEEE"
_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_5iEEEEiEEFvvEPS8_EEEEEE:
	.asciz	"NSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_5iEEEEiEEFvvEPS8_EEEEEE"
	.size	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_5iEEEEiEEFvvEPS8_EEEEEE, 130

	.type	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_5iEEEEiEEFvvEPS8_EEEEEE,@object # @"_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_5iEEEEiEEFvvEPS8_EEEEEE"
	.p2align	2, 0x0
_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_5iEEEEiEEFvvEPS8_EEEEEE:
	.word	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.word	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_5iEEEEiEEFvvEPS8_EEEEEE
	.word	_ZTINSt6thread6_StateE
	.size	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_5iEEEEiEEFvvEPS8_EEEEEE, 12

	.type	_ZTSSt19_Sp_make_shared_tag,@object # @_ZTSSt19_Sp_make_shared_tag
	.section	.rodata._ZTSSt19_Sp_make_shared_tag,"aG",@progbits,_ZTSSt19_Sp_make_shared_tag,comdat
	.weak	_ZTSSt19_Sp_make_shared_tag
_ZTSSt19_Sp_make_shared_tag:
	.asciz	"St19_Sp_make_shared_tag"
	.size	_ZTSSt19_Sp_make_shared_tag, 24

	.type	_ZZNSt19_Sp_make_shared_tag5_S_tiEvE5__tag,@object # @_ZZNSt19_Sp_make_shared_tag5_S_tiEvE5__tag
	.section	.rodata._ZZNSt19_Sp_make_shared_tag5_S_tiEvE5__tag,"aG",@progbits,_ZZNSt19_Sp_make_shared_tag5_S_tiEvE5__tag,comdat
	.weak	_ZZNSt19_Sp_make_shared_tag5_S_tiEvE5__tag
	.p2align	2, 0x0
_ZZNSt19_Sp_make_shared_tag5_S_tiEvE5__tag:
	.zero	8
	.size	_ZZNSt19_Sp_make_shared_tag5_S_tiEvE5__tag, 8

	.type	_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE,@object # @"_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE"
	.section	.rodata,"a",@progbits
	.p2align	2, 0x0
_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE:
	.word	0
	.word	_ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE
	.word	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EED2Ev
	.word	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev
	.word	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv
	.word	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv
	.word	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info
	.size	_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE, 28

	.type	_ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE,@object # @"_ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE"
_ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE:
	.asciz	"St23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE"
	.size	_ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE, 150

	.type	_ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE,@object # @"_ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE"
	.p2align	2, 0x0
_ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE:
	.word	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.word	_ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE
	.word	_ZTISt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE
	.size	_ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE, 12

	.type	_ZTVNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEE,@object # @"_ZTVNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEE"
	.p2align	2, 0x0
_ZTVNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEE:
	.word	0
	.word	_ZTINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEE
	.word	_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiED2Ev
	.word	_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiED0Ev
	.word	_ZNSt13__future_base21_Async_state_commonV217_M_complete_asyncEv
	.word	_ZNKSt13__future_base13_State_baseV221_M_is_deferred_futureEv
	.size	_ZTVNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEE, 24

	.type	_ZTSNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEE,@object # @"_ZTSNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEE"
_ZTSNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEE:
	.asciz	"NSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEE"
	.size	_ZTSNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEE, 87

	.type	_ZTINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEE,@object # @"_ZTINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEE"
	.p2align	2, 0x0
_ZTINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEE:
	.word	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.word	_ZTSNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEE
	.word	_ZTINSt13__future_base21_Async_state_commonV2E
	.size	_ZTINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEE, 12

	.type	.L.str.18,@object               # @.str.18
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.18:
	.asciz	"no luck"
	.size	.L.str.18, 8

	.type	_ZTSNSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEE,@object # @"_ZTSNSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEE"
	.section	.rodata,"a",@progbits
_ZTSNSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEE:
	.asciz	"NSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEE"
	.size	_ZTSNSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEE, 140

	.type	_ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEE,@object # @"_ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEE"
	.p2align	2, 0x0
_ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEE:
	.word	_ZTVN10__cxxabiv117__class_type_infoE+8
	.word	_ZTSNSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEE
	.size	_ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEE, 8

	.type	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_6EEEEiEEFvvEPS8_EEEEEE,@object # @"_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_6EEEEiEEFvvEPS8_EEEEEE"
	.p2align	2, 0x0
_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_6EEEEiEEFvvEPS8_EEEEEE:
	.word	0
	.word	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_6EEEEiEEFvvEPS8_EEEEEE
	.word	_ZNSt6thread6_StateD2Ev
	.word	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_6EEEEiEEFvvEPS8_EEEEED0Ev
	.word	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_6EEEEiEEFvvEPS8_EEEEE6_M_runEv
	.size	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_6EEEEiEEFvvEPS8_EEEEEE, 20

	.type	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_6EEEEiEEFvvEPS8_EEEEEE,@object # @"_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_6EEEEiEEFvvEPS8_EEEEEE"
_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_6EEEEiEEFvvEPS8_EEEEEE:
	.asciz	"NSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_6EEEEiEEFvvEPS8_EEEEEE"
	.size	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_6EEEEiEEFvvEPS8_EEEEEE, 129

	.type	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_6EEEEiEEFvvEPS8_EEEEEE,@object # @"_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_6EEEEiEEFvvEPS8_EEEEEE"
	.p2align	2, 0x0
_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_6EEEEiEEFvvEPS8_EEEEEE:
	.word	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.word	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_6EEEEiEEFvvEPS8_EEEEEE
	.word	_ZTINSt6thread6_StateE
	.size	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_6EEEEiEEFvvEPS8_EEEEEE, 12

	.type	_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE,@object # @_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE
	.section	.rodata._ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE,"aG",@progbits,_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE,comdat
	.weak	_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE
	.p2align	2, 0x0
_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE:
	.word	0
	.word	_ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE
	.word	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EED2Ev
	.word	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev
	.word	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv
	.word	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv
	.word	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info
	.size	_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE, 28

	.type	_ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE,@object # @_ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE
	.section	.rodata._ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE,"aG",@progbits,_ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE,comdat
	.weak	_ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE
_ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE:
	.asciz	"St23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE"
	.size	_ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE, 98

	.type	_ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE,@object # @_ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE
	.section	.rodata._ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE,"aG",@progbits,_ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE,comdat
	.weak	_ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE
	.p2align	2, 0x0
_ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE:
	.word	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.word	_ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE
	.word	_ZTISt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE
	.size	_ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE, 12

	.type	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_7EEEEEE,@object # @"_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_7EEEEEE"
	.section	.rodata,"a",@progbits
	.p2align	2, 0x0
_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_7EEEEEE:
	.word	0
	.word	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_7EEEEEE
	.word	_ZNSt6thread6_StateD2Ev
	.word	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_7EEEEED0Ev
	.word	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_7EEEEE6_M_runEv
	.size	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_7EEEEEE, 20

	.type	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_7EEEEEE,@object # @"_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_7EEEEEE"
_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_7EEEEEE:
	.asciz	"NSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_7EEEEEE"
	.size	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_7EEEEEE, 65

	.type	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_7EEEEEE,@object # @"_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_7EEEEEE"
	.p2align	2, 0x0
_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_7EEEEEE:
	.word	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.word	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_7EEEEEE
	.word	_ZTINSt6thread6_StateE
	.size	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_7EEEEEE, 12

	.type	_ZTSNSt13__future_base13_State_baseV27_SetterIiOiEE,@object # @_ZTSNSt13__future_base13_State_baseV27_SetterIiOiEE
	.section	.rodata._ZTSNSt13__future_base13_State_baseV27_SetterIiOiEE,"aG",@progbits,_ZTSNSt13__future_base13_State_baseV27_SetterIiOiEE,comdat
	.weak	_ZTSNSt13__future_base13_State_baseV27_SetterIiOiEE
_ZTSNSt13__future_base13_State_baseV27_SetterIiOiEE:
	.asciz	"NSt13__future_base13_State_baseV27_SetterIiOiEE"
	.size	_ZTSNSt13__future_base13_State_baseV27_SetterIiOiEE, 48

	.type	_ZTINSt13__future_base13_State_baseV27_SetterIiOiEE,@object # @_ZTINSt13__future_base13_State_baseV27_SetterIiOiEE
	.section	.rodata._ZTINSt13__future_base13_State_baseV27_SetterIiOiEE,"aG",@progbits,_ZTINSt13__future_base13_State_baseV27_SetterIiOiEE,comdat
	.weak	_ZTINSt13__future_base13_State_baseV27_SetterIiOiEE
	.p2align	2, 0x0
_ZTINSt13__future_base13_State_baseV27_SetterIiOiEE:
	.word	_ZTVN10__cxxabiv117__class_type_infoE+8
	.word	_ZTSNSt13__future_base13_State_baseV27_SetterIiOiEE
	.size	_ZTINSt13__future_base13_State_baseV27_SetterIiOiEE, 8

	.type	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_9EEEEEE,@object # @"_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_9EEEEEE"
	.section	.rodata,"a",@progbits
	.p2align	2, 0x0
_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_9EEEEEE:
	.word	0
	.word	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_9EEEEEE
	.word	_ZNSt6thread6_StateD2Ev
	.word	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_9EEEEED0Ev
	.word	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_9EEEEE6_M_runEv
	.size	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_9EEEEEE, 20

	.type	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_9EEEEEE,@object # @"_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_9EEEEEE"
_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_9EEEEEE:
	.asciz	"NSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_9EEEEEE"
	.size	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_9EEEEEE, 65

	.type	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_9EEEEEE,@object # @"_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_9EEEEEE"
	.p2align	2, 0x0
_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_9EEEEEE:
	.word	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.word	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_9EEEEEE
	.word	_ZTINSt6thread6_StateE
	.size	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_9EEEEEE, 12

	.type	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_10EEEEEE,@object # @"_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_10EEEEEE"
	.p2align	2, 0x0
_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_10EEEEEE:
	.word	0
	.word	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_10EEEEEE
	.word	_ZNSt6thread6_StateD2Ev
	.word	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_10EEEEED0Ev
	.word	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_10EEEEE6_M_runEv
	.size	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_10EEEEEE, 20

	.type	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_10EEEEEE,@object # @"_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_10EEEEEE"
_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_10EEEEEE:
	.asciz	"NSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_10EEEEEE"
	.size	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_10EEEEEE, 66

	.type	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_10EEEEEE,@object # @"_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_10EEEEEE"
	.p2align	2, 0x0
_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_10EEEEEE:
	.word	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.word	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_10EEEEEE
	.word	_ZTINSt6thread6_StateE
	.size	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_10EEEEEE, 12

	.type	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_11EEEEEE,@object # @"_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_11EEEEEE"
	.p2align	2, 0x0
_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_11EEEEEE:
	.word	0
	.word	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_11EEEEEE
	.word	_ZNSt6thread6_StateD2Ev
	.word	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_11EEEEED0Ev
	.word	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_11EEEEE6_M_runEv
	.size	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_11EEEEEE, 20

	.type	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_11EEEEEE,@object # @"_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_11EEEEEE"
_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_11EEEEEE:
	.asciz	"NSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_11EEEEEE"
	.size	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_11EEEEEE, 66

	.type	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_11EEEEEE,@object # @"_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_11EEEEEE"
	.p2align	2, 0x0
_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_11EEEEEE:
	.word	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.word	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_11EEEEEE
	.word	_ZTINSt6thread6_StateE
	.size	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_11EEEEEE, 12

	.type	.L.str.19,@object               # @.str.19
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.19:
	.asciz	"woke %d\n"
	.size	.L.str.19, 9

	.type	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_12EEEEEE,@object # @"_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_12EEEEEE"
	.section	.rodata,"a",@progbits
	.p2align	2, 0x0
_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_12EEEEEE:
	.word	0
	.word	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_12EEEEEE
	.word	_ZNSt6thread6_StateD2Ev
	.word	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_12EEEEED0Ev
	.word	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_12EEEEE6_M_runEv
	.size	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_12EEEEEE, 20

	.type	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_12EEEEEE,@object # @"_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_12EEEEEE"
_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_12EEEEEE:
	.asciz	"NSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_12EEEEEE"
	.size	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_12EEEEEE, 66

	.type	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_12EEEEEE,@object # @"_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_12EEEEEE"
	.p2align	2, 0x0
_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_12EEEEEE:
	.word	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.word	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_12EEEEEE
	.word	_ZTINSt6thread6_StateE
	.size	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_12EEEEEE, 12

	.type	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEEE,@object # @"_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEEE"
	.p2align	2, 0x0
_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEEE:
	.word	0
	.word	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEEE
	.word	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEED2Ev
	.word	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEED0Ev
	.word	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEE6_M_runEv
	.size	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEEE, 20

	.type	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEEE,@object # @"_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEEE"
_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEEE:
	.asciz	"NSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEEE"
	.size	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEEE, 79

	.type	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEEE,@object # @"_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEEE"
	.p2align	2, 0x0
_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEEE:
	.word	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.word	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEEE
	.word	_ZTINSt6thread6_StateE
	.size	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEEE, 12

	.type	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_13EEEEEE,@object # @"_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_13EEEEEE"
	.p2align	2, 0x0
_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_13EEEEEE:
	.word	0
	.word	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_13EEEEEE
	.word	_ZNSt6thread6_StateD2Ev
	.word	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_13EEEEED0Ev
	.word	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_13EEEEE6_M_runEv
	.size	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_13EEEEEE, 20

	.type	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_13EEEEEE,@object # @"_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_13EEEEEE"
_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_13EEEEEE:
	.asciz	"NSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_13EEEEEE"
	.size	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_13EEEEEE, 66

	.type	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_13EEEEEE,@object # @"_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_13EEEEEE"
	.p2align	2, 0x0
_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_13EEEEEE:
	.word	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.word	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_13EEEEEE
	.word	_ZTINSt6thread6_StateE
	.size	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_13EEEEEE, 12

	.type	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_14EEEEEE,@object # @"_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_14EEEEEE"
	.p2align	2, 0x0
_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_14EEEEEE:
	.word	0
	.word	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_14EEEEEE
	.word	_ZNSt6thread6_StateD2Ev
	.word	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_14EEEEED0Ev
	.word	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_14EEEEE6_M_runEv
	.size	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_14EEEEEE, 20

	.type	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_14EEEEEE,@object # @"_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_14EEEEEE"
_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_14EEEEEE:
	.asciz	"NSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_14EEEEEE"
	.size	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_14EEEEEE, 66

	.type	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_14EEEEEE,@object # @"_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_14EEEEEE"
	.p2align	2, 0x0
_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_14EEEEEE:
	.word	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.word	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_14EEEEEE
	.word	_ZTINSt6thread6_StateE
	.size	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_14EEEEEE, 12

	.type	__tls_guard,@object             # @__tls_guard
	.section	.tbss,"awT",@nobits
__tls_guard:
	.byte	0                               # 0x0
	.size	__tls_guard, 1

	.type	.Lstr,@object                   # @str
	.section	.rodata.str1.1,"aMS",@progbits,1
.Lstr:
	.asciz	"mixed up"
	.size	.Lstr, 9

	.type	.Lstr.22,@object                # @str.22
.Lstr.22:
	.asciz	"stopped"
	.size	.Lstr.22, 8

	.type	.Lstr.23,@object                # @str.23
.Lstr.23:
	.asciz	"spun"
	.size	.Lstr.23, 5

	.section	".linker-options","e",@llvm_linker_options
	.data
	.p2align	2, 0x0
.L_ZTIN10__cxxabiv115__forced_unwindE.DW.stub:
	.word	_ZTIN10__cxxabiv115__forced_unwindE
.L_ZTISt12system_error.DW.stub:
	.word	_ZTISt12system_error
.L_ZTISt9exception.DW.stub:
	.word	_ZTISt9exception
	.globl	_ZTH4loud
	.type	_ZTH4loud,@function
.set _ZTH4loud, _ZTH4textB5cxx11
	.hidden	DW.ref.__gxx_personality_v0
	.weak	DW.ref.__gxx_personality_v0
	.section	.data.DW.ref.__gxx_personality_v0,"awG",@progbits,DW.ref.__gxx_personality_v0,comdat
	.p2align	2, 0x0
	.type	DW.ref.__gxx_personality_v0,@object
	.size	DW.ref.__gxx_personality_v0, 4
DW.ref.__gxx_personality_v0:
	.word	__gxx_personality_v0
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
