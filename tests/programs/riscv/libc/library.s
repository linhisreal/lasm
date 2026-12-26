	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_c2p0"
	.file	"library.cpp"
                                        # Start of file scope inline assembly
	.globl	_ZSt21ios_base_library_initv

                                        # End of file scope inline assembly
	.section	.text._ZN1DD2Ev,"axG",@progbits,_ZN1DD2Ev,comdat
	.weak	_ZN1DD2Ev                       # -- Begin function _ZN1DD2Ev
	.p2align	1
	.type	_ZN1DD2Ev,@function
_ZN1DD2Ev:                              # @_ZN1DD2Ev
	.cfi_startproc
# %bb.0:
	lw	a1, 0(a0)
	lui	a0, %hi(.L.str.17)
	addi	a0, a0, %lo(.L.str.17)
	tail	printf
.Lfunc_end0:
	.size	_ZN1DD2Ev, .Lfunc_end0-_ZN1DD2Ev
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
	addi	sp, sp, -256
	.cfi_def_cfa_offset 256
	sw	ra, 252(sp)                     # 4-byte Folded Spill
	sw	s0, 248(sp)                     # 4-byte Folded Spill
	sw	s1, 244(sp)                     # 4-byte Folded Spill
	sw	s2, 240(sp)                     # 4-byte Folded Spill
	sw	s3, 236(sp)                     # 4-byte Folded Spill
	sw	s4, 232(sp)                     # 4-byte Folded Spill
	sw	s5, 228(sp)                     # 4-byte Folded Spill
	sw	s6, 224(sp)                     # 4-byte Folded Spill
	sw	s7, 220(sp)                     # 4-byte Folded Spill
	sw	s8, 216(sp)                     # 4-byte Folded Spill
	sw	s9, 212(sp)                     # 4-byte Folded Spill
	sw	s10, 208(sp)                    # 4-byte Folded Spill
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
	lui	a0, 2
	addi	a0, a0, -432
	sub	sp, sp, a0
	.cfi_def_cfa_offset 8016
	lui	a0, %tprel_hi(__tls_guard)
	add	a0, a0, tp, %tprel_add(__tls_guard)
	lbu	a1, %tprel_lo(__tls_guard)(a0)
	beqz	a1, .LBB1_31
.LBB1_1:
	lui	a0, %tprel_hi(tl)
	add	a0, a0, tp, %tprel_add(tl)
	lw	s0, %tprel_lo(tl)(a0)
	lui	a0, 2
	addi	a0, a0, -360
	add	s3, sp, a0
	bnez	s0, .LBB1_3
# %bb.2:
	lui	a0, %hi(_ZSt4cout)
	lw	a1, %lo(_ZSt4cout)(a0)
	lw	a1, -12(a1)
	addi	a0, a0, %lo(_ZSt4cout)
	add	a0, a0, a1
	lw	a1, 20(a0)
	ori	a1, a1, 1
	call	_ZNSt9basic_iosIcSt11char_traitsIcEE5clearESt12_Ios_Iostate
	j	.LBB1_4
.LBB1_3:
	mv	a0, s0
	call	strlen
	mv	a2, a0
	lui	a0, %hi(_ZSt4cout)
	addi	a0, a0, %lo(_ZSt4cout)
	mv	a1, s0
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.LBB1_4:
	lui	a0, %hi(_ZSt4cout)
	addi	s0, a0, %lo(_ZSt4cout)
	lui	a0, %hi(.L.str.3)
	addi	a1, a0, %lo(.L.str.3)
	li	a2, 1
	mv	a0, s0
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
	sw	zero, 132(s3)
	sw	zero, 128(s3)
	sw	zero, 124(s3)
	sw	zero, 120(s3)
	sw	zero, 116(s3)
	sw	zero, 112(s3)
	lui	a0, 2
	addi	a0, a0, -248
	add	a0, a0, sp
	call	pthread_mutex_lock
	bnez	a0, .LBB1_15
# %bb.5:
	lui	a0, 2
	addi	a0, a0, -248
	add	a0, a0, sp
	call	pthread_mutex_trylock
	seqz	a1, a0
.Ltmp0:
	mv	a0, s0
	call	_ZNSo9_M_insertIbEERSoT_
.Ltmp1:
# %bb.6:
	lui	a0, 2
	addi	a0, a0, -248
	add	a0, a0, sp
	call	pthread_mutex_unlock
	lui	a0, 2
	addi	a0, a0, -248
	add	a0, a0, sp
	call	pthread_mutex_trylock
	mv	s0, a0
	seqz	a1, a0
.Ltmp3:
	lui	a0, %hi(_ZSt4cout)
	addi	a0, a0, %lo(_ZSt4cout)
	call	_ZNSo9_M_insertIbEERSoT_
.Ltmp4:
# %bb.7:
	bnez	s0, .LBB1_9
# %bb.8:
	lui	a0, 2
	addi	a0, a0, -248
	add	a0, a0, sp
	call	pthread_mutex_unlock
.LBB1_9:
	sw	zero, 108(s3)
	sw	zero, 104(s3)
	sw	zero, 96(s3)
	sw	zero, 92(s3)
	sw	zero, 88(s3)
	li	a0, 1
	sw	a0, 100(s3)
	lui	a0, 2
	addi	a0, a0, -272
	add	a0, a0, sp
	call	pthread_mutex_lock
	bnez	a0, .LBB1_15
# %bb.10:
	lui	a0, 2
	addi	a0, a0, -272
	add	a0, a0, sp
	call	pthread_mutex_lock
	bnez	a0, .LBB1_15
# %bb.11:
	lui	a0, 1
	addi	a0, a0, 1236
	add	s2, sp, a0
	addi	s5, sp, 2047
	addi	s5, s5, 785
	lui	a0, 2
	addi	a0, a0, -272
	add	a0, a0, sp
	call	pthread_mutex_unlock
	lui	a0, 2
	addi	a0, a0, -272
	add	a0, a0, sp
	call	pthread_mutex_unlock
	sw	zero, 84(s3)
	sw	zero, 80(s3)
	sw	zero, 76(s3)
	sw	zero, 72(s3)
	sw	zero, 68(s3)
	sw	zero, 64(s3)
	sw	zero, 60(s3)
	sw	zero, 56(s3)
	li	s0, 11
.LBB1_12:                               # =>This Inner Loop Header: Depth=1
	lui	a0, 2
	addi	a0, a0, -304
	add	a0, a0, sp
	call	pthread_rwlock_rdlock
	beq	a0, s0, .LBB1_12
# %bb.13:
	li	a1, 35
	bne	a0, a1, .LBB1_16
# %bb.14:
	li	a0, 35
.LBB1_15:
	call	_ZSt20__throw_system_errori
.LBB1_16:
	li	s0, 11
.LBB1_17:                               # =>This Inner Loop Header: Depth=1
	lui	a0, 2
	addi	a0, a0, -304
	add	a0, a0, sp
	call	pthread_rwlock_rdlock
	beq	a0, s0, .LBB1_17
# %bb.18:
	li	a1, 35
	bne	a0, a1, .LBB1_21
# %bb.19:
.Ltmp6:
	li	a0, 35
	call	_ZSt20__throw_system_errori
.Ltmp7:
# %bb.20:
.LBB1_21:
	lui	a0, 2
	addi	a0, a0, -304
	add	a0, a0, sp
	call	pthread_rwlock_trywrlock
	addi	a0, a0, -16
	snez	a1, a0
.Ltmp9:
	lui	a0, %hi(_ZSt4cout)
	addi	s0, a0, %lo(_ZSt4cout)
	mv	a0, s0
	call	_ZNSo9_M_insertIbEERSoT_
.Ltmp10:
# %bb.22:
	lui	a0, 2
	addi	a0, a0, -304
	add	a0, a0, sp
	call	pthread_rwlock_unlock
	lui	a0, 2
	addi	a0, a0, -304
	add	a0, a0, sp
	call	pthread_rwlock_unlock
	lui	a0, %hi(.L.str.3)
	addi	a1, a0, %lo(.L.str.3)
	li	a2, 1
	mv	a0, s0
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Lpcrel_hi0:
	auipc	a0, %tls_ie_pcrel_hi(_ZSt15__once_callable)
	lw	s9, %pcrel_lo(.Lpcrel_hi0)(a0)
.Lpcrel_hi1:
	auipc	a0, %tls_ie_pcrel_hi(_ZSt11__once_call)
	lw	s4, %pcrel_lo(.Lpcrel_hi1)(a0)
	sw	zero, 52(s3)
	add	s9, s9, tp
	add	s4, s4, tp
	sw	zero, 0(s2)
	lui	a0, 1
	addi	a0, a0, 1236
	add	s6, sp, a0
	addi	s7, sp, 2047
	addi	s7, s7, 785
	addi	s8, sp, 328
	lui	a0, %hi(_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIZ4mainE3$_1JEEvRS_OT_DpOT0_EUlvE_EERS5_ENUlvE_8__invokeEv)
	addi	s1, a0, %lo(_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIZ4mainE3$_1JEEvRS_OT_DpOT0_EUlvE_EERS5_ENUlvE_8__invokeEv)
	lui	a0, %hi(__once_proxy)
	addi	s0, a0, %lo(__once_proxy)
	li	s10, 2
.LBB1_23:                               # =>This Inner Loop Header: Depth=1
	sw	s6, 0(s5)
	sw	s7, 328(sp)
	sw	s8, 0(s9)
	sw	s1, 0(s4)
.Ltmp12:
	lui	a0, 2
	addi	a0, a0, -308
	add	a0, a0, sp
	mv	a1, s0
	call	pthread_once
.Ltmp13:
# %bb.24:                               #   in Loop: Header=BB1_23 Depth=1
	bnez	a0, .LBB1_29
# %bb.25:                               #   in Loop: Header=BB1_23 Depth=1
	sw	zero, 0(s9)
	sw	zero, 0(s4)
	lw	a0, 0(s2)
	addi	a1, a0, 1
	sw	a1, 0(s2)
	blt	a0, s10, .LBB1_23
# %bb.26:
	sw	zero, 0(s2)
	addi	a0, sp, 2047
	addi	a0, a0, 785
	sw	a0, 328(sp)
	addi	a0, sp, 328
	sw	a0, 0(s9)
	lui	a0, %hi(_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIZ4mainE3$_2JEEvRS_OT_DpOT0_EUlvE_EERS5_ENUlvE_8__invokeEv)
	addi	a0, a0, %lo(_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIZ4mainE3$_2JEEvRS_OT_DpOT0_EUlvE_EERS5_ENUlvE_8__invokeEv)
	sw	a0, 0(s4)
.Ltmp18:
	lui	a0, %hi(__once_proxy)
	addi	a1, a0, %lo(__once_proxy)
	lui	a0, 1
	addi	a0, a0, 1236
	add	a0, a0, sp
	call	pthread_once
.Ltmp19:
# %bb.27:
	bnez	a0, .LBB1_32
# %bb.28:
	sw	zero, 0(s9)
	sw	zero, 0(s4)
	j	.LBB1_38
.LBB1_29:
.Ltmp15:
	call	_ZSt20__throw_system_errori
.Ltmp16:
# %bb.30:
.LBB1_31:
	li	a1, 1
	sb	a1, %tprel_lo(__tls_guard)(a0)
	lui	a0, %hi(_ZN1DD2Ev)
	addi	a0, a0, %lo(_ZN1DD2Ev)
	lui	a1, %hi(__dso_handle)
	addi	a2, a1, %lo(__dso_handle)
	lui	a1, %tprel_hi(tl)
	add	a1, a1, tp, %tprel_add(tl)
	addi	a1, a1, %tprel_lo(tl)
	call	__cxa_thread_atexit
	j	.LBB1_1
.LBB1_32:
.Ltmp20:
	call	_ZSt20__throw_system_errori
.Ltmp21:
# %bb.33:
.LBB1_34:
.Ltmp22:
	mv	s7, a0
	sw	zero, 0(s9)
	li	a0, 1
	sw	zero, 0(s4)
	beq	a1, a0, .LBB1_35
	j	.LBB1_525
.LBB1_35:
	mv	a0, s7
	call	__cxa_begin_catch
	lw	a1, 0(a0)
.Ltmp23:
	lui	a0, %hi(_ZSt4cout)
	addi	a0, a0, %lo(_ZSt4cout)
	call	_ZNSolsEi
.Ltmp24:
# %bb.36:
.Ltmp25:
	lui	a1, %hi(.L.str.3)
	addi	a1, a1, %lo(.L.str.3)
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp26:
# %bb.37:
	call	__cxa_end_catch
.LBB1_38:
	li	a0, 21
	sw	a0, 328(sp)
	lui	a0, 2
	addi	a0, a0, -316
	add	a0, a0, sp
	addi	a1, sp, 328
	call	_ZSt5asyncIZ4mainE3$_3JiEESt6futureINSt15__invoke_resultINSt5decayIT_E4typeEJDpNS3_IT0_E4typeEEE4typeEESt6launchOS4_DpOS7_
.Ltmp28:
	lui	a0, 2
	addi	a0, a0, -316
	add	a0, a0, sp
	call	_ZNSt6futureIiE3getEv
	mv	a1, a0
.Ltmp29:
# %bb.39:
.Ltmp30:
	lui	a0, %hi(_ZSt4cout)
	addi	a0, a0, %lo(_ZSt4cout)
	call	_ZNSolsEi
.Ltmp31:
# %bb.40:
.Ltmp32:
	lui	a1, %hi(.L.str.3)
	addi	a1, a1, %lo(.L.str.3)
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp33:
# %bb.41:
.Ltmp35:
	lui	a0, 2
	addi	a0, a0, -328
	add	a0, a0, sp
	call	_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEC2Ev
.Ltmp36:
# %bb.42:
.Ltmp38:
	lui	a0, 2
	addi	a0, a0, -336
	add	a0, a0, sp
	lui	a1, 2
	addi	a1, a1, -328
	add	a1, a1, sp
	call	_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE10get_futureEv
.Ltmp39:
# %bb.43:
.Ltmp41:
	lui	a0, %hi(.L.str.4)
	addi	a1, a0, %lo(.L.str.4)
	addi	a0, sp, 328
	lui	a2, 1
	addi	a2, a2, 1236
	add	a2, a2, sp
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_
.Ltmp42:
# %bb.44:
.Ltmp44:
	lui	a0, 2
	addi	a0, a0, -328
	add	a0, a0, sp
	addi	a1, sp, 328
	call	_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE9set_valueEOS5_
.Ltmp45:
# %bb.45:
	lw	a0, 328(sp)
	addi	s4, sp, 336
	beq	a0, s4, .LBB1_47
# %bb.46:
	call	_ZdlPv
.LBB1_47:
.Ltmp47:
	addi	a0, sp, 328
	lui	a1, 2
	addi	a1, a1, -336
	add	a1, a1, sp
	call	_ZNSt6futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE3getEv
.Ltmp48:
# %bb.48:
	lw	a1, 328(sp)
	lw	a2, 332(sp)
.Ltmp50:
	lui	a0, %hi(_ZSt4cout)
	addi	a0, a0, %lo(_ZSt4cout)
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp51:
# %bb.49:
.Ltmp52:
	lui	a1, %hi(.L.str.3)
	addi	a1, a1, %lo(.L.str.3)
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp53:
# %bb.50:
	lw	a0, 328(sp)
	beq	a0, s4, .LBB1_52
# %bb.51:
	call	_ZdlPv
.LBB1_52:
.Ltmp55:
	addi	a0, sp, 328
	call	_ZNSt7promiseIiEC2Ev
.Ltmp56:
# %bb.53:
.Ltmp58:
	addi	a0, sp, 2047
	addi	a0, a0, 785
	addi	a1, sp, 328
	call	_ZNSt7promiseIiE10get_futureEv
.Ltmp59:
# %bb.54:
	lw	a0, 328(sp)
	lw	a1, 332(sp)
	sw	a0, 0(s2)
	lw	a0, 336(sp)
	sw	zero, 332(sp)
	sw	a1, 4(s2)
	sw	zero, 328(sp)
	sw	a0, 8(s2)
	sw	zero, 336(sp)
	lui	a0, 1
	addi	a0, a0, 1236
	add	a0, a0, sp
	call	_ZNSt7promiseIiED2Ev
.Ltmp61:
	addi	a0, sp, 2047
	addi	a0, a0, 785
	call	_ZNSt6futureIiE3getEv
.Ltmp62:
# %bb.55:
	addi	a0, sp, 2047
	addi	a0, a0, 785
	call	_ZNSt14__basic_futureIiED2Ev
	addi	a0, sp, 328
	call	_ZNSt7promiseIiED2Ev
.LBB1_56:
.Ltmp78:
	lui	a0, 2
	addi	a0, a0, -344
	add	a0, a0, sp
	call	_ZStL19__create_task_stateIFiiEZ4mainE3$_4SaIiEESt10shared_ptrINSt13__future_base16_Task_state_baseIT_EEEOT0_RKT1_
.Ltmp79:
# %bb.57:
.Ltmp81:
	lui	a0, 2
	addi	a0, a0, -352
	add	a0, a0, sp
	lui	a1, 2
	addi	a1, a1, -344
	add	a1, a1, sp
	call	_ZNSt13packaged_taskIFiiEE10get_futureEv
.Ltmp82:
# %bb.58:
	lw	a0, 16(s3)
	li	a1, 4
	sw	a1, 328(sp)
	bnez	a0, .LBB1_61
# %bb.59:
.Ltmp572:
	li	a0, 3
	call	_ZSt20__throw_future_errori
.Ltmp573:
# %bb.60:
.LBB1_61:
	lw	a1, 0(a0)
	lw	a2, 16(a1)
.Ltmp84:
	addi	a1, sp, 328
	jalr	a2
.Ltmp85:
# %bb.62:
.Ltmp86:
	lui	a0, 2
	addi	a0, a0, -352
	add	a0, a0, sp
	call	_ZNSt6futureIiE3getEv
	mv	a1, a0
.Ltmp87:
# %bb.63:
.Ltmp88:
	lui	a0, %hi(_ZSt4cout)
	addi	a0, a0, %lo(_ZSt4cout)
	call	_ZNSolsEi
.Ltmp89:
# %bb.64:
.Ltmp90:
	lui	a1, %hi(.L.str.3)
	addi	a1, a1, %lo(.L.str.3)
	li	a2, 1
	li	s0, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp91:
# %bb.65:
	sw	s0, 4(s3)
	lui	a0, 2
	addi	a0, a0, -356
	add	a0, a0, sp
	lui	a1, 2
	addi	a1, a1, -356
	add	a1, a1, sp
	call	_ZSt26__atomic_wait_address_bareIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_EvPKiT_
	lui	a0, 2
	addi	a0, a0, -356
	add	a0, a0, sp
	call	_ZNSt18__atomic_semaphore14_M_try_acquireEv
	mv	a1, a0
.Ltmp92:
	lui	a0, %hi(_ZSt4cout)
	addi	a0, a0, %lo(_ZSt4cout)
	call	_ZNSo9_M_insertIbEERSoT_
.Ltmp93:
# %bb.66:
.Ltmp94:
	lui	a1, %hi(.L.str.3)
	addi	a1, a1, %lo(.L.str.3)
	li	a2, 1
	li	s0, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp95:
# %bb.67:
	sw	s0, 0(s3)
	li	a0, -1
	lui	a1, 2
	addi	a1, a1, -360
	add	a1, a1, sp
	amoadd.w.rl	a0, a0, (a1)
	bne	a0, s0, .LBB1_69
# %bb.68:
	lui	a0, 2
	addi	a0, a0, -360
	add	a0, a0, sp
	li	a1, 1
	call	_ZSt23__atomic_notify_addressIiEvPKT_b
.LBB1_69:
	lui	a0, 2
	addi	a0, a0, -360
	add	a0, a0, sp
	lui	a1, 2
	addi	a1, a1, -360
	add	a1, a1, sp
	call	_ZSt21__atomic_wait_addressIiZNKSt5latch4waitEvEUlvE_EvPKT_T0_
.Ltmp97:
	lui	a0, 1
	addi	a0, a0, 1236
	add	a0, a0, sp
	call	_ZNSt13random_deviceC2Ev
.Ltmp98:
# %bb.70:
.Ltmp100:
	lui	a0, 1
	addi	a0, a0, 1236
	add	a0, a0, sp
	call	_ZNSt13random_device9_M_getvalEv
.Ltmp101:
# %bb.71:
.Ltmp102:
	mv	s0, a0
	lui	a0, 1
	addi	a0, a0, 1236
	add	a0, a0, sp
	call	_ZNSt13random_device9_M_getvalEv
.Ltmp103:
# %bb.72:
	li	a1, 1
	bne	s0, a0, .LBB1_76
# %bb.73:
.Ltmp104:
	lui	a0, 1
	addi	a0, a0, 1236
	add	a0, a0, sp
	call	_ZNSt13random_device9_M_getvalEv
.Ltmp105:
# %bb.74:
.Ltmp106:
	mv	s0, a0
	lui	a0, 1
	addi	a0, a0, 1236
	add	a0, a0, sp
	call	_ZNSt13random_device9_M_getvalEv
.Ltmp107:
# %bb.75:
	xor	a0, a0, s0
	snez	a1, a0
.LBB1_76:
.Ltmp108:
	lui	a0, %hi(_ZSt4cout)
	addi	a0, a0, %lo(_ZSt4cout)
	call	_ZNSo9_M_insertIbEERSoT_
.Ltmp109:
# %bb.77:
	mv	s0, a0
	lui	a0, 1
	addi	a0, a0, 1236
	add	a0, a0, sp
	call	_ZNKSt13random_device13_M_getentropyEv
	mv	a2, a0
	mv	a3, a1
.Ltmp110:
	mv	a0, s0
	mv	a1, a2
	mv	a2, a3
	call	_ZNSo9_M_insertIdEERSoT_
.Ltmp111:
# %bb.78:
.Ltmp112:
	lui	a1, %hi(.L.str.3)
	addi	a1, a1, %lo(.L.str.3)
	li	a2, 1
	li	s0, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp113:
# %bb.79:
	li	a1, 42
	sw	a1, 0(s5)
	addi	a0, sp, 2047
	addi	a0, a0, 789
	lui	a2, 442489
	addi	a2, a2, -1691
	li	a3, 624
.LBB1_80:                               # =>This Inner Loop Header: Depth=1
	srli	a4, a1, 30
	xor	a1, a1, a4
	mul	a1, a1, a2
	add	a1, a1, s0
	sw	a1, 0(a0)
	addi	s0, s0, 1
	addi	a0, a0, 4
	bne	s0, a3, .LBB1_80
# %bb.81:
	addi	a0, sp, 2047
	addi	a0, a0, 785
	addi	a0, a0, 2047
	li	a1, 624
	sw	a1, 449(a0)
.Ltmp115:
	addi	a0, sp, 2047
	addi	a0, a0, 785
	call	_ZNSt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EEclEv
	mv	a1, a0
.Ltmp116:
# %bb.82:
.Ltmp117:
	lui	a0, %hi(_ZSt4cout)
	addi	a0, a0, %lo(_ZSt4cout)
	call	_ZNSo9_M_insertImEERSoT_
.Ltmp118:
# %bb.83:
.Ltmp119:
	mv	s0, a0
	lui	a0, %hi(.L.str.5)
	addi	a1, a0, %lo(.L.str.5)
	li	a2, 1
	li	s1, 1
	mv	a0, s0
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp120:
# %bb.84:
	sw	s1, 184(sp)
	li	a0, 6
	sw	a0, 188(sp)
.Ltmp122:
	addi	a0, sp, 184
	addi	a1, sp, 2047
	addi	a1, a1, 785
	call	_ZNSt24uniform_int_distributionIiEclISt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EEEEiRT_
	mv	a1, a0
.Ltmp123:
# %bb.85:
.Ltmp124:
	mv	a0, s0
	call	_ZNSolsEi
.Ltmp125:
# %bb.86:
.Ltmp126:
	mv	s0, a0
	lui	a0, %hi(.L.str.5)
	addi	a1, a0, %lo(.L.str.5)
	li	a2, 1
	mv	a0, s0
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp127:
# %bb.87:
	sw	zero, 332(sp)
	sw	zero, 328(sp)
	lui	a0, 261888
	sw	a0, 340(sp)
	sw	zero, 336(sp)
	sw	zero, 348(sp)
	sw	zero, 344(sp)
	sb	zero, 352(sp)
.Ltmp129:
	addi	a0, sp, 328
	addi	a1, sp, 2047
	addi	a1, a1, 785
	addi	a2, sp, 328
	call	_ZNSt19normal_distributionIdEclISt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EEEEdRT_RKNS0_10param_typeE
.Ltmp130:
# %bb.88:
.Ltmp131:
	mv	a2, a0
	mv	a3, a1
	mv	a0, s0
	mv	a1, a2
	mv	a2, a3
	call	_ZNSo9_M_insertIdEERSoT_
.Ltmp132:
# %bb.89:
.Ltmp133:
	mv	s0, a0
	lui	a0, %hi(.L.str.5)
	addi	a1, a0, %lo(.L.str.5)
	li	a2, 1
	mv	a0, s0
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp134:
# %bb.90:
.Ltmp136:
	addi	a0, sp, 2047
	addi	a0, a0, 785
	call	_ZSt18generate_canonicalIdLj53ESt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EEET_RT1_
.Ltmp137:
# %bb.91:
	li	a2, 0
	li	a3, 0
	call	__adddf3
	mv	a2, a0
	mv	a3, a1
.Ltmp138:
	mv	a0, s0
	mv	a1, a2
	mv	a2, a3
	call	_ZNSo9_M_insertIdEERSoT_
.Ltmp139:
# %bb.92:
.Ltmp140:
	lui	a1, %hi(.L.str.3)
	addi	a1, a1, %lo(.L.str.3)
	li	a2, 1
	li	s0, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp141:
# %bb.93:
	li	a1, 0
	sw	zero, 332(sp)
	sw	s0, 328(sp)
	lui	a0, 361759
	addi	a0, a0, 1069
	lui	a2, 313688
	addi	a2, a2, -211
	li	a3, 312
	li	a4, 1
.LBB1_94:                               # =>This Inner Loop Header: Depth=1
	srli	a5, a1, 30
	xor	a5, a5, s0
	mul	s1, a5, a0
	mulhu	s0, a5, a2
	add	s0, s0, s1
	mul	a1, a1, a2
	add	a1, a1, s0
	mul	a5, a5, a2
	add	s0, a5, a4
	sltu	a5, s0, a5
	add	a1, a1, a5
	sw	s0, 0(s4)
	sw	a1, 4(s4)
	addi	a4, a4, 1
	addi	s4, s4, 8
	bne	a4, a3, .LBB1_94
# %bb.95:
	addi	a0, sp, 328
	addi	a0, a0, 2047
	li	a1, 312
	sw	a1, 449(a0)
.Ltmp143:
	addi	a0, sp, 328
	call	_ZNSt23mersenne_twister_engineIyLj64ELj312ELj156ELj31ELy13043109905998158313ELj29ELy6148914691236517205ELj17ELy8202884508482404352ELj37ELy18444473444759240704ELj43ELy6364136223846793005EEclEv
.Ltmp144:
# %bb.96:
.Ltmp145:
	mv	a2, a0
	mv	a3, a1
	lui	a0, %hi(_ZSt4cout)
	addi	a0, a0, %lo(_ZSt4cout)
	mv	a1, a2
	mv	a2, a3
	call	_ZNSo9_M_insertIyEERSoT_
.Ltmp146:
# %bb.97:
.Ltmp147:
	lui	a1, %hi(.L.str.3)
	addi	a1, a1, %lo(.L.str.3)
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp148:
# %bb.98:
	li	a0, 0
	lui	a1, %hi(_ZTV8counting+8)
	addi	a1, a1, %lo(_ZTV8counting+8)
	sw	a1, 312(sp)
	sw	zero, 316(sp)
	sw	zero, 320(sp)
	sw	zero, 324(sp)
	lui	a1, %hi(_ZTVNSt3pmr25monotonic_buffer_resourceE+8)
	addi	a1, a1, %lo(_ZTVNSt3pmr25monotonic_buffer_resourceE+8)
	sw	a1, 184(sp)
	sw	zero, 188(sp)
	sw	zero, 192(sp)
	addi	a1, sp, 312
	sw	a1, 200(sp)
	li	a1, 64
	sw	a1, 196(sp)
	sw	zero, 204(sp)
	sw	a1, 208(sp)
	sw	zero, 212(sp)
	addi	a1, sp, 184
	sw	a1, 280(sp)
	sw	zero, 284(sp)
	sw	zero, 288(sp)
	sw	zero, 292(sp)
	sw	zero, 256(sp)
	li	s0, 999
	j	.LBB1_101
.LBB1_99:                               #   in Loop: Header=BB1_101 Depth=1
.Ltmp150:
	addi	a0, sp, 280
	addi	a2, sp, 256
	call	_ZNSt6vectorIiNSt3pmr21polymorphic_allocatorIiEEE17_M_realloc_insertIJRKiEEEvN9__gnu_cxx17__normal_iteratorIPiS3_EEDpOT_
.Ltmp151:
.LBB1_100:                              #   in Loop: Header=BB1_101 Depth=1
	lw	a1, 256(sp)
	addi	a0, a1, 1
	sw	a0, 256(sp)
	bge	a1, s0, .LBB1_103
.LBB1_101:                              # =>This Inner Loop Header: Depth=1
	lw	a1, 288(sp)
	lw	a2, 292(sp)
	beq	a1, a2, .LBB1_99
# %bb.102:                              #   in Loop: Header=BB1_101 Depth=1
	sw	a0, 0(a1)
	addi	a1, a1, 4
	sw	a1, 288(sp)
	j	.LBB1_100
.LBB1_103:
	lw	a0, 284(sp)
	lw	a2, 288(sp)
	bne	a0, a2, .LBB1_105
# %bb.104:
	li	a1, 0
	j	.LBB1_107
.LBB1_105:
	li	a1, 0
.LBB1_106:                              # =>This Inner Loop Header: Depth=1
	lw	a3, 0(a0)
	addi	a0, a0, 4
	add	a1, a1, a3
	bne	a0, a2, .LBB1_106
.LBB1_107:
.Ltmp153:
	lui	a0, %hi(_ZSt4cout)
	addi	a0, a0, %lo(_ZSt4cout)
	call	_ZNSolsEi
.Ltmp154:
# %bb.108:
.Ltmp155:
	lui	a1, %hi(.L.str.3)
	addi	a1, a1, %lo(.L.str.3)
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp156:
# %bb.109:
	addi	a0, sp, 280
	call	_ZNSt6vectorIiNSt3pmr21polymorphic_allocatorIiEEED2Ev
	addi	a0, sp, 184
	call	_ZNSt3pmr25monotonic_buffer_resourceD1Ev
	lw	a0, 316(sp)
	lw	a1, 320(sp)
	sub	a1, a0, a1
.Ltmp158:
	lui	a0, %hi(_ZSt4cout)
	addi	a0, a0, %lo(_ZSt4cout)
	call	_ZNSolsEi
.Ltmp159:
# %bb.110:
.Ltmp160:
	mv	s0, a0
	lui	a0, %hi(.L.str.5)
	addi	a1, a0, %lo(.L.str.5)
	li	a2, 1
	mv	a0, s0
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp161:
# %bb.111:
	lw	a1, 324(sp)
.Ltmp162:
	mv	a0, s0
	call	_ZNSo9_M_insertImEERSoT_
.Ltmp163:
# %bb.112:
.Ltmp164:
	lui	a1, %hi(.L.str.3)
	addi	a1, a1, %lo(.L.str.3)
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp165:
# %bb.113:
	sw	zero, 284(sp)
	sw	zero, 280(sp)
.Ltmp166:
	addi	a0, sp, 184
	addi	a1, sp, 280
	addi	a2, sp, 312
	addi	s1, sp, 184
	call	_ZNSt3pmr28unsynchronized_pool_resourceC2ERKNS_12pool_optionsEPNS_15memory_resourceE
.Ltmp167:
# %bb.114:
	li	s0, 0
	sw	s1, 280(sp)
	addi	s5, sp, 288
	sw	zero, 288(sp)
	sw	zero, 292(sp)
	sw	s5, 296(sp)
	sw	s5, 300(sp)
	sw	zero, 304(sp)
	addi	s4, sp, 264
	lui	s2, 559248
	li	s3, 60
	lui	s1, 16
	addi	s1, s1, -1
	lui	s6, 23024
	li	s7, 501
	li	s8, 500
.LBB1_115:                              # =>This Inner Loop Header: Depth=1
	slli	a0, s0, 16
	mulhu	a0, a0, s2
	srli	a0, a0, 21
	mul	a0, a0, s3
	sub	a1, s0, a0
	and	a1, a1, s1
.Ltmp169:
	addi	a0, sp, 256
	li	a2, 120
	addi	a3, sp, 32
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEjcRKS3_
.Ltmp170:
# %bb.116:                              #   in Loop: Header=BB1_115 Depth=1
	slli	a0, s0, 3
	sub	a0, a0, s0
	slli	a1, a0, 16
	mulhu	a1, a1, s6
	srli	a1, a1, 16
	sub	a2, a0, a1
	slli	a2, a2, 16
	srli	a2, a2, 17
	add	a1, a1, a2
	srli	a1, a1, 8
	mul	a1, a1, s7
	sub	a0, a0, a1
	and	a0, a0, s1
	sw	a0, 60(sp)
.Ltmp172:
	addi	a0, sp, 280
	addi	a1, sp, 60
	call	_ZNSt3mapIiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEESt4lessIiENS5_ISt4pairIKiS7_EEEEixEOi
.Ltmp173:
# %bb.117:                              #   in Loop: Header=BB1_115 Depth=1
	lw	a3, 256(sp)
	lw	a4, 260(sp)
	lw	a2, 8(a0)
.Ltmp174:
	li	a1, 0
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEE10_M_replaceEjjPKcj
.Ltmp175:
# %bb.118:                              #   in Loop: Header=BB1_115 Depth=1
	lw	a0, 256(sp)
	beq	a0, s4, .LBB1_120
# %bb.119:                              #   in Loop: Header=BB1_115 Depth=1
	call	_ZdlPv
.LBB1_120:                              #   in Loop: Header=BB1_115 Depth=1
	addi	s0, s0, 1
	bne	s0, s8, .LBB1_115
# %bb.121:
	sw	zero, 256(sp)
	li	s0, 249
.LBB1_122:                              # =>This Inner Loop Header: Depth=1
.Ltmp177:
	addi	a0, sp, 280
	addi	a1, sp, 256
	call	_ZNSt3mapIiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEESt4lessIiENS5_ISt4pairIKiS7_EEEE5eraseERSB_
.Ltmp178:
# %bb.123:                              #   in Loop: Header=BB1_122 Depth=1
	lw	a0, 256(sp)
	addi	a1, a0, 1
	sw	a1, 256(sp)
	blt	a0, s0, .LBB1_122
# %bb.124:
	lw	a1, 304(sp)
.Ltmp180:
	lui	a0, %hi(_ZSt4cout)
	addi	a0, a0, %lo(_ZSt4cout)
	call	_ZNSo9_M_insertImEERSoT_
.Ltmp181:
# %bb.125:
	mv	s0, a0
	li	a0, 300
	sw	a0, 256(sp)
.Ltmp183:
	addi	a0, sp, 280
	addi	a1, sp, 256
	call	_ZNSt3mapIiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEESt4lessIiENS5_ISt4pairIKiS7_EEEEixEOi
.Ltmp184:
# %bb.126:
	lw	a1, 8(a0)
.Ltmp185:
	mv	a0, s0
	call	_ZNSo9_M_insertImEERSoT_
.Ltmp186:
# %bb.127:
.Ltmp187:
	lui	a1, %hi(.L.str.3)
	addi	a1, a1, %lo(.L.str.3)
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp188:
# %bb.128:
	lw	a0, 184(sp)
	lw	a3, 8(a0)
.Ltmp190:
	addi	a0, sp, 184
	lui	a1, 32
	li	a2, 16
	jalr	a3
	mv	a1, a0
.Ltmp191:
# %bb.129:
	lw	a0, 184(sp)
	lw	a4, 12(a0)
.Ltmp192:
	addi	a0, sp, 184
	lui	a2, 32
	li	a3, 16
	jalr	a4
.Ltmp193:
# %bb.130:
	lw	a0, 184(sp)
	lw	a3, 8(a0)
.Ltmp195:
	addi	a0, sp, 184
	li	a1, 96
	li	a2, 32
	jalr	a3
.Ltmp196:
# %bb.131:
.Ltmp197:
	lui	a0, %hi(_ZSt4cout)
	addi	a0, a0, %lo(_ZSt4cout)
	li	a1, 0
	call	_ZNSo9_M_insertImEERSoT_
.Ltmp198:
# %bb.132:
.Ltmp199:
	lui	a1, %hi(.L.str.3)
	addi	a1, a1, %lo(.L.str.3)
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp200:
# %bb.133:
	addi	a0, sp, 280
	call	_ZNSt3mapIiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEESt4lessIiENS5_ISt4pairIKiS7_EEEED2Ev
	addi	a0, sp, 184
	call	_ZNSt3pmr28unsynchronized_pool_resourceD1Ev
	lw	a1, 324(sp)
.Ltmp202:
	lui	a0, %hi(_ZSt4cout)
	addi	a0, a0, %lo(_ZSt4cout)
	call	_ZNSo9_M_insertImEERSoT_
.Ltmp203:
# %bb.134:
.Ltmp204:
	lui	a1, %hi(.L.str.3)
	addi	a1, a1, %lo(.L.str.3)
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp205:
# %bb.135:
	li	a0, 10
	sw	a0, 280(sp)
	li	a0, 600
	sw	a0, 284(sp)
.Ltmp206:
	addi	a0, sp, 184
	addi	a1, sp, 280
	addi	a2, sp, 312
	call	_ZNSt3pmr26synchronized_pool_resourceC1ERKNS_12pool_optionsEPNS_15memory_resourceE
.Ltmp207:
# %bb.136:
	lw	a1, 192(sp)
.Ltmp209:
	lui	a0, %hi(_ZSt4cout)
	addi	a0, a0, %lo(_ZSt4cout)
	call	_ZNSo9_M_insertImEERSoT_
.Ltmp210:
# %bb.137:
.Ltmp211:
	mv	s0, a0
	lui	a0, %hi(.L.str.5)
	addi	a1, a0, %lo(.L.str.5)
	li	a2, 1
	mv	a0, s0
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp212:
# %bb.138:
	lw	a1, 188(sp)
.Ltmp214:
	mv	a0, s0
	call	_ZNSo9_M_insertImEERSoT_
.Ltmp215:
# %bb.139:
.Ltmp216:
	lui	a1, %hi(.L.str.3)
	addi	a1, a1, %lo(.L.str.3)
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp217:
# %bb.140:
	addi	a0, sp, 184
	sw	a0, 280(sp)
	addi	s0, sp, 284
	sw	s0, 288(sp)
	sw	s0, 284(sp)
	sw	zero, 292(sp)
	sw	zero, 256(sp)
	li	s1, 99
.LBB1_141:                              # =>This Inner Loop Header: Depth=1
.Ltmp219:
	addi	a0, sp, 280
	addi	a1, sp, 256
	call	_ZNSt7__cxx114listIiNSt3pmr21polymorphic_allocatorIiEEE9push_backERKi
.Ltmp220:
# %bb.142:                              #   in Loop: Header=BB1_141 Depth=1
	lw	a0, 256(sp)
	addi	a1, a0, 1
	sw	a1, 256(sp)
	blt	a0, s1, .LBB1_141
# %bb.143:
	mv	a0, s0
	call	_ZNSt8__detail15_List_node_base10_M_reverseEv
.Ltmp222:
	addi	a0, sp, 280
	call	_ZNSt7__cxx114listIiNSt3pmr21polymorphic_allocatorIiEEE4sortEv
.Ltmp223:
# %bb.144:
	lw	a0, 284(sp)
	lw	a1, 8(a0)
.Ltmp224:
	lui	a0, %hi(_ZSt4cout)
	addi	a0, a0, %lo(_ZSt4cout)
	call	_ZNSolsEi
.Ltmp225:
# %bb.145:
	lw	a1, 288(sp)
	lw	a1, 8(a1)
.Ltmp226:
	call	_ZNSolsEi
.Ltmp227:
# %bb.146:
.Ltmp228:
	lui	a1, %hi(.L.str.3)
	addi	a1, a1, %lo(.L.str.3)
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp229:
# %bb.147:
	addi	a0, sp, 280
	call	_ZNSt7__cxx1110_List_baseIiNSt3pmr21polymorphic_allocatorIiEEED2Ev
	addi	a0, sp, 184
	call	_ZNSt3pmr26synchronized_pool_resourceD1Ev
	lw	a1, 324(sp)
.Ltmp231:
	lui	a0, %hi(_ZSt4cout)
	addi	a0, a0, %lo(_ZSt4cout)
	call	_ZNSo9_M_insertImEERSoT_
.Ltmp232:
# %bb.148:
	mv	s0, a0
	call	_ZNSt3pmr20get_default_resourceEv
	mv	s1, a0
	call	_ZNSt3pmr19new_delete_resourceEv
	xor	a0, a0, s1
	seqz	a1, a0
.Ltmp233:
	mv	a0, s0
	call	_ZNSo9_M_insertIbEERSoT_
.Ltmp234:
# %bb.149:
.Ltmp235:
	lui	a1, %hi(.L.str.3)
	addi	a1, a1, %lo(.L.str.3)
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp236:
# %bb.150:
	call	_ZNSt3pmr20null_memory_resourceEv
	lw	a1, 0(a0)
	lw	a3, 8(a1)
.Ltmp238:
	li	a1, 1
	li	a2, 16
	jalr	a3
.Ltmp239:
	j	.LBB1_155
.LBB1_151:
.Ltmp240:
	li	a2, 3
	mv	s7, a0
	beq	a1, a2, .LBB1_152
	j	.LBB1_473
.LBB1_152:
	mv	a0, s7
	call	__cxa_begin_catch
	lw	a1, 0(a0)
	lw	a1, 8(a1)
	jalr	a1
	mv	a1, a0
.Ltmp241:
	lui	a0, %hi(_ZSt4cout)
	addi	a0, a0, %lo(_ZSt4cout)
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
.Ltmp242:
# %bb.153:
.Ltmp243:
	lui	a1, %hi(.L.str.3)
	addi	a1, a1, %lo(.L.str.3)
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp244:
# %bb.154:
.Ltmp248:
	call	__cxa_end_catch
.Ltmp249:
.LBB1_155:
.Ltmp251:
	li	a0, 96
	call	_Znwj
.Ltmp252:
# %bb.156:
	mv	s2, a0
	sw	zero, 0(a0)
	li	a0, 1
	sw	a0, 4(s2)
	li	s0, 2
	sw	s0, 8(s2)
	li	s1, 3
	sw	s1, 12(s2)
	li	a0, 4
	sw	a0, 16(s2)
	li	a0, 5
	sw	a0, 20(s2)
	li	a0, 6
	sw	a0, 24(s2)
	li	a0, 7
	sw	a0, 28(s2)
	li	a0, 8
	sw	a0, 32(s2)
	li	a0, 9
	sw	a0, 36(s2)
	li	a0, 10
	sw	a0, 40(s2)
	li	a0, 11
	sw	a0, 44(s2)
	li	a0, 12
	sw	a0, 48(s2)
	li	a0, 13
	sw	a0, 52(s2)
	li	a0, 14
	sw	a0, 56(s2)
	li	a0, 15
	sw	a0, 60(s2)
	li	a0, 16
	sw	a0, 64(s2)
	li	a0, 17
	sw	a0, 68(s2)
	li	a0, 18
	sw	a0, 72(s2)
	li	a0, 19
	sw	a0, 76(s2)
	li	a0, 20
	sw	a0, 80(s2)
	li	a0, 21
	sw	a0, 84(s2)
	li	a0, 22
	sw	a0, 88(s2)
	li	a0, 23
	sw	a0, 92(s2)
	sw	s0, 280(sp)
.Ltmp254:
	li	a0, 8
	call	_Znwj
.Ltmp255:
# %bb.157:
	sw	a0, 284(sp)
	sw	s1, 4(a0)
	sw	s0, 0(a0)
	sw	s0, 256(sp)
.Ltmp257:
	li	a0, 8
	call	_Znwj
.Ltmp258:
# %bb.158:
	sw	a0, 260(sp)
	li	a1, 2
	sw	a1, 4(a0)
	li	a1, 7
	sw	a1, 0(a0)
.Ltmp260:
	addi	a0, sp, 60
	li	a1, 3
	addi	a2, sp, 280
	addi	a3, sp, 256
	call	_ZNSt6gsliceC2EjRKSt8valarrayIjES3_
.Ltmp261:
# %bb.159:
	lw	a0, 60(sp)
	addi	a0, a0, 24
	sw	s2, 184(sp)
	sw	a0, 188(sp)
.Ltmp263:
	addi	a0, sp, 176
	addi	a1, sp, 184
	call	_ZNSt8valarrayIiEC2ERKSt12gslice_arrayIiE
.Ltmp264:
# %bb.160:
	addi	a0, sp, 60
	call	_ZNSt6gsliceD2Ev
	lw	a0, 260(sp)
	call	_ZdlPv
	lw	a0, 284(sp)
	call	_ZdlPv
	lw	a0, 176(sp)
	lw	a1, 180(sp)
	seqz	a2, a0
	addi	a2, a2, -1
	and	s0, a2, a1
	slli	a0, a0, 2
	add	a0, a0, a1
	and	s1, a2, a0
	beq	s0, s1, .LBB1_165
# %bb.161:
	lui	a0, %hi(_ZSt4cout)
	addi	s3, a0, %lo(_ZSt4cout)
	lui	a0, %hi(.L.str.5)
	addi	s6, a0, %lo(.L.str.5)
.LBB1_162:                              # =>This Inner Loop Header: Depth=1
	lw	a1, 0(s0)
.Ltmp266:
	mv	a0, s3
	call	_ZNSolsEi
.Ltmp267:
# %bb.163:                              #   in Loop: Header=BB1_162 Depth=1
.Ltmp268:
	li	a2, 1
	mv	a1, s6
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp269:
# %bb.164:                              #   in Loop: Header=BB1_162 Depth=1
	addi	s0, s0, 4
	bne	s0, s1, .LBB1_162
.LBB1_165:
	lw	a0, 0(s2)
	lw	a1, 4(s2)
	add	a0, a0, a1
	lw	a1, 8(s2)
	lw	a2, 12(s2)
	lw	a3, 16(s2)
	lw	a4, 20(s2)
	lw	a5, 24(s2)
	add	a1, a1, a2
	add	a0, a0, a1
	add	a3, a3, a4
	add	a3, a3, a5
	lw	a1, 28(s2)
	lw	a2, 32(s2)
	lw	a4, 36(s2)
	lw	a5, 40(s2)
	add	a0, a0, a3
	add	a1, a1, a2
	add	a1, a1, a4
	add	a1, a1, a5
	add	a0, a0, a1
	lw	a1, 44(s2)
	lw	a2, 48(s2)
	lw	a3, 52(s2)
	lw	a4, 56(s2)
	lw	a5, 60(s2)
	add	a1, a1, a2
	add	a1, a1, a3
	add	a1, a1, a4
	add	a1, a1, a5
	lw	a2, 64(s2)
	lw	a3, 68(s2)
	lw	a4, 72(s2)
	lw	a5, 76(s2)
	add	a0, a0, a1
	add	a2, a2, a3
	add	a2, a2, a4
	add	a2, a2, a5
	lw	a1, 80(s2)
	lw	a3, 84(s2)
	lw	a4, 88(s2)
	lw	a5, 92(s2)
	add	a1, a1, a2
	add	a1, a1, a3
	add	a0, a0, a1
	add	a1, a5, a4
	add	a1, a1, a0
.Ltmp271:
	lui	a0, %hi(_ZSt4cout)
	addi	a0, a0, %lo(_ZSt4cout)
	call	_ZNSolsEi
.Ltmp272:
# %bb.166:
.Ltmp273:
	lui	a1, %hi(.L.str.3)
	addi	a1, a1, %lo(.L.str.3)
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp274:
# %bb.167:
	call	_ZNSt3_V216generic_categoryEv
	mv	s3, a0
	li	a0, 22
	sw	a0, 280(sp)
	sw	s3, 284(sp)
.Ltmp276:
	lui	a0, %hi(_ZSt4cout)
	addi	a0, a0, %lo(_ZSt4cout)
	addi	a1, sp, 280
	call	_ZStlsIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_RKSt10error_code
.Ltmp277:
# %bb.168:
.Ltmp278:
	mv	s0, a0
	lui	a0, %hi(.L.str.5)
	addi	a1, a0, %lo(.L.str.5)
	li	a2, 1
	mv	a0, s0
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp279:
# %bb.169:
	call	_ZNSt3_V215system_categoryEv
	mv	s1, a0
	lw	a0, 0(a0)
	lw	a3, 16(a0)
.Ltmp281:
	addi	a0, sp, 184
	li	a2, 2
	mv	a1, s1
	jalr	a3
.Ltmp282:
# %bb.170:
	lw	a1, 184(sp)
	lw	a2, 188(sp)
.Ltmp284:
	mv	a0, s0
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp285:
# %bb.171:
.Ltmp286:
	mv	s0, a0
	lui	a0, %hi(.L.str.5)
	addi	a1, a0, %lo(.L.str.5)
	li	a2, 1
	mv	a0, s0
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp287:
# %bb.172:
	lw	a0, 0(s3)
	lw	a1, 8(a0)
	mv	a0, s3
	jalr	a1
	mv	a1, a0
.Ltmp288:
	mv	a0, s0
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
.Ltmp289:
# %bb.173:
	mv	s0, a0
	li	a0, 2
	sw	a0, 256(sp)
	sw	s1, 260(sp)
	sw	a0, 60(sp)
	sw	s3, 64(sp)
	addi	a0, sp, 256
	addi	a1, sp, 60
	call	_ZSteqRKSt10error_codeRKSt15error_condition
	mv	a1, a0
.Ltmp291:
	mv	a0, s0
	call	_ZNSo9_M_insertIbEERSoT_
.Ltmp292:
# %bb.174:
.Ltmp293:
	lui	a1, %hi(.L.str.3)
	addi	a1, a1, %lo(.L.str.3)
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp294:
# %bb.175:
	lw	a0, 184(sp)
	addi	s6, sp, 192
	beq	a0, s6, .LBB1_177
# %bb.176:
	call	_ZdlPv
.LBB1_177:
	li	a0, 16
	call	__cxa_allocate_exception
	mv	s0, a0
.Ltmp296:
	lui	a0, %hi(.L.str.6)
	addi	a3, a0, %lo(.L.str.6)
	li	a1, 13
	mv	a0, s0
	mv	a2, s3
	call	_ZNSt12system_errorC2ESt10error_codePKc
.Ltmp297:
# %bb.178:
.Ltmp299:
	lui	a0, %hi(_ZTISt12system_error)
	addi	a1, a0, %lo(_ZTISt12system_error)
	lui	a0, %hi(_ZNSt12system_errorD1Ev)
	addi	a2, a0, %lo(_ZNSt12system_errorD1Ev)
	mv	a0, s0
	call	__cxa_throw
.Ltmp300:
# %bb.179:
.LBB1_180:
.Ltmp301:
	mv	s3, a1
	mv	s7, a0
	j	.LBB1_182
.LBB1_181:
.Ltmp298:
	mv	s3, a1
	mv	s7, a0
	mv	a0, s0
	call	__cxa_free_exception
.LBB1_182:
	li	a0, 4
	bne	s3, a0, .LBB1_438
# %bb.183:
	mv	a0, s7
	call	__cxa_begin_catch
	lw	a1, 0(a0)
	lw	a1, 8(a1)
	jalr	a1
	mv	a1, a0
.Ltmp302:
	lui	a0, %hi(_ZSt4cout)
	addi	a0, a0, %lo(_ZSt4cout)
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
.Ltmp303:
# %bb.184:
.Ltmp304:
	lui	a1, %hi(.L.str.3)
	addi	a1, a1, %lo(.L.str.3)
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp305:
# %bb.185:
.Ltmp309:
	call	__cxa_end_catch
.Ltmp310:
# %bb.186:
.Ltmp312:
	addi	a0, sp, 184
	call	_ZNSt6threadC2IZ4mainE3$_5JEvEEOT_DpOT0_
.Ltmp313:
# %bb.187:
.Ltmp315:
	addi	a0, sp, 184
	call	_ZNSt6thread4joinEv
.Ltmp316:
# %bb.188:
.Ltmp317:
	lui	a0, %hi(_ZSt4cout)
	addi	a0, a0, %lo(_ZSt4cout)
	lui	a1, %hi(.L.str.7)
	addi	a1, a1, %lo(.L.str.7)
	li	a2, 4
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp318:
# %bb.189:
	lw	a0, 184(sp)
	bnez	a0, .LBB1_191
	j	.LBB1_196
.LBB1_190:
.Ltmp319:
	lw	a2, 184(sp)
	beqz	a2, .LBB1_193
.LBB1_191:
	call	_ZSt9terminatev
.LBB1_192:
.Ltmp314:
.LBB1_193:
	mv	s7, a0
	li	a0, 5
	bne	a1, a0, .LBB1_438
# %bb.194:
	mv	a0, s7
	call	__cxa_begin_catch
.Ltmp320:
	lui	a0, %hi(_ZSt4cout)
	addi	a0, a0, %lo(_ZSt4cout)
	lui	a1, %hi(.L.str.7)
	addi	a1, a1, %lo(.L.str.7)
	li	a2, 4
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp321:
# %bb.195:
.Ltmp325:
	call	__cxa_end_catch
.Ltmp326:
.LBB1_196:
.Ltmp328:
	li	a0, 16
	call	_Znwj
.Ltmp329:
# %bb.197:
	li	s0, 1
	sw	s0, 4(a0)
	sw	s0, 8(a0)
	lui	a1, %hi(_ZTVSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE+8)
	addi	s1, a1, %lo(_ZTVSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE+8)
	sw	s1, 0(a0)
	addi	a1, a0, 12
	li	a2, 3
	sw	a2, 12(a0)
	sw	a0, 172(sp)
	sw	a1, 168(sp)
.Ltmp331:
	li	a0, 16
	call	_Znwj
.Ltmp332:
# %bb.198:
	sw	s0, 4(a0)
	sw	s0, 8(a0)
	sw	s1, 0(a0)
	addi	a1, a0, 12
	li	a2, 4
	sw	a2, 12(a0)
	sw	a0, 164(sp)
	sw	a1, 160(sp)
.Ltmp334:
	addi	a0, sp, 168
	addi	a1, sp, 160
	call	_ZSt12atomic_storeIiEvPSt10shared_ptrIT_ES2_
.Ltmp335:
# %bb.199:
	addi	a0, sp, 160
	call	_ZNSt12__shared_ptrIiLN9__gnu_cxx12_Lock_policyE2EED2Ev
.Ltmp337:
	addi	a0, sp, 184
	addi	a1, sp, 168
	call	_ZSt11atomic_loadIiESt10shared_ptrIT_EPKS2_
.Ltmp338:
# %bb.200:
	lw	a0, 184(sp)
	lw	a1, 0(a0)
.Ltmp340:
	lui	a0, %hi(_ZSt4cout)
	addi	a0, a0, %lo(_ZSt4cout)
	call	_ZNSolsEi
.Ltmp341:
# %bb.201:
.Ltmp342:
	lui	a1, %hi(.L.str.3)
	addi	a1, a1, %lo(.L.str.3)
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp343:
# %bb.202:
	addi	a0, sp, 184
	call	_ZNSt12__shared_ptrIiLN9__gnu_cxx12_Lock_policyE2EED2Ev
	lw	a0, 168(sp)
	lw	a1, 172(sp)
	sw	a0, 144(sp)
	sw	a1, 148(sp)
	beqz	a1, .LBB1_206
# %bb.203:
	lui	a2, %hi(__libc_single_threaded)
	lbu	a2, %lo(__libc_single_threaded)(a2)
	bnez	a2, .LBB1_205
# %bb.204:
	addi	a1, a1, 4
	li	a0, 1
	amoadd.w.aqrl	zero, a0, (a1)
	lw	a0, 144(sp)
	lw	a1, 148(sp)
	j	.LBB1_206
.LBB1_205:
	lw	a2, 4(a1)
	addi	a2, a2, 1
	sw	a2, 4(a1)
.LBB1_206:
	sw	zero, 148(sp)
	sw	zero, 144(sp)
	sw	a0, 152(sp)
	sw	a1, 156(sp)
	addi	a0, sp, 144
	call	_ZNSt12__shared_ptrIiLN9__gnu_cxx12_Lock_policyE2EED2Ev
	addi	a0, sp, 184
	addi	a1, sp, 152
	li	a2, 5
	call	_ZNKSt6atomicISt10shared_ptrIiEE4loadESt12memory_order
	lw	a0, 184(sp)
	lw	a1, 0(a0)
.Ltmp345:
	lui	a0, %hi(_ZSt4cout)
	addi	a0, a0, %lo(_ZSt4cout)
	call	_ZNSolsEi
.Ltmp346:
# %bb.207:
.Ltmp347:
	lui	a1, %hi(.L.str.3)
	addi	a1, a1, %lo(.L.str.3)
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp348:
# %bb.208:
	addi	a0, sp, 184
	call	_ZNSt12__shared_ptrIiLN9__gnu_cxx12_Lock_policyE2EED2Ev
	sw	zero, 136(sp)
	sw	zero, 140(sp)
.Ltmp350:
	addi	a0, sp, 184
	addi	a1, sp, 136
	call	_ZNSt10shared_ptrIiEC2IivEERKSt8weak_ptrIT_E
.Ltmp351:
# %bb.209:
	addi	a0, sp, 184
	call	_ZNSt12__shared_ptrIiLN9__gnu_cxx12_Lock_policyE2EED2Ev
	j	.LBB1_214
.LBB1_210:
.Ltmp352:
	li	a2, 6
	mv	s7, a0
	bne	a1, a2, .LBB1_410
# %bb.211:
	mv	a0, s7
	call	__cxa_begin_catch
	lw	a1, 0(a0)
	lw	a1, 8(a1)
	jalr	a1
	mv	a1, a0
.Ltmp353:
	lui	a0, %hi(_ZSt4cout)
	addi	a0, a0, %lo(_ZSt4cout)
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
.Ltmp354:
# %bb.212:
.Ltmp355:
	lui	a1, %hi(.L.str.3)
	addi	a1, a1, %lo(.L.str.3)
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp356:
# %bb.213:
.Ltmp360:
	call	__cxa_end_catch
.Ltmp361:
.LBB1_214:
	lui	a0, %hi(_ZNSt3any17_Manager_internalIiE9_S_manageENS_3_OpEPKS_PNS_4_ArgE)
	addi	a0, a0, %lo(_ZNSt3any17_Manager_internalIiE9_S_manageENS_3_OpEPKS_PNS_4_ArgE)
	sw	a0, 128(sp)
	li	a0, 5
	sw	a0, 132(sp)
.Ltmp363:
	addi	a0, sp, 104
	addi	a1, sp, 128
	call	_ZSt8any_castINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEET_RSt3any
.Ltmp364:
# %bb.215:
	lw	a0, 104(sp)
	addi	a1, sp, 112
	beq	a0, a1, .LBB1_221
# %bb.216:
	call	_ZdlPv
	j	.LBB1_221
.LBB1_217:
.Ltmp365:
	li	a2, 7
	mv	s7, a0
	bne	a1, a2, .LBB1_407
# %bb.218:
	mv	a0, s7
	call	__cxa_begin_catch
	lw	a1, 0(a0)
	lw	a1, 8(a1)
	jalr	a1
	mv	a1, a0
.Ltmp366:
	lui	a0, %hi(_ZSt4cout)
	addi	a0, a0, %lo(_ZSt4cout)
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
.Ltmp367:
# %bb.219:
.Ltmp368:
	lui	a1, %hi(.L.str.3)
	addi	a1, a1, %lo(.L.str.3)
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp369:
# %bb.220:
.Ltmp373:
	call	__cxa_end_catch
.Ltmp374:
.LBB1_221:
.Ltmp376:
	lui	a0, %hi(.L.str.8)
	addi	a1, a0, %lo(.L.str.8)
	addi	a0, sp, 184
	call	_ZNSt7variantIJiNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEEC2IRA2_KcvvS5_vEEOT_
.Ltmp377:
# %bb.222:
.Ltmp379:
	addi	a0, sp, 184
	call	_ZSt3getIiJiNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEERT_RSt7variantIJDpT0_EE
.Ltmp380:
	j	.LBB1_227
.LBB1_223:
.Ltmp381:
	li	a2, 8
	mv	s7, a0
	bne	a1, a2, .LBB1_401
# %bb.224:
	mv	a0, s7
	call	__cxa_begin_catch
	lw	a1, 0(a0)
	lw	a1, 8(a1)
	jalr	a1
	mv	a1, a0
.Ltmp382:
	lui	a0, %hi(_ZSt4cout)
	addi	a0, a0, %lo(_ZSt4cout)
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
.Ltmp383:
# %bb.225:
.Ltmp384:
	lui	a1, %hi(.L.str.3)
	addi	a1, a1, %lo(.L.str.3)
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp385:
# %bb.226:
.Ltmp389:
	call	__cxa_end_catch
.Ltmp390:
.LBB1_227:
.Ltmp392:
	call	_ZSt27__throw_bad_optional_accessv
.Ltmp393:
# %bb.228:
.LBB1_229:
.Ltmp394:
	li	a2, 9
	mv	s7, a0
	bne	a1, a2, .LBB1_401
# %bb.230:
	mv	a0, s7
	call	__cxa_begin_catch
	lw	a1, 0(a0)
	lw	a1, 8(a1)
	jalr	a1
	mv	a1, a0
.Ltmp395:
	lui	a0, %hi(_ZSt4cout)
	addi	a0, a0, %lo(_ZSt4cout)
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
.Ltmp396:
# %bb.231:
.Ltmp397:
	lui	a1, %hi(.L.str.3)
	addi	a1, a1, %lo(.L.str.3)
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp398:
# %bb.232:
.Ltmp402:
	call	__cxa_end_catch
.Ltmp403:
# %bb.233:
	sw	zero, 100(sp)
	sw	zero, 96(sp)
	sw	zero, 92(sp)
	sw	zero, 88(sp)
.Ltmp405:
	call	_ZSt25__throw_bad_function_callv
.Ltmp406:
# %bb.234:
.LBB1_235:
.Ltmp407:
	li	a2, 10
	mv	s7, a0
	bne	a1, a2, .LBB1_394
# %bb.236:
	mv	a0, s7
	call	__cxa_begin_catch
	lw	a1, 0(a0)
	lw	a1, 8(a1)
	jalr	a1
	mv	a1, a0
.Ltmp408:
	lui	a0, %hi(_ZSt4cout)
	addi	a0, a0, %lo(_ZSt4cout)
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
.Ltmp409:
# %bb.237:
.Ltmp410:
	lui	a1, %hi(.L.str.3)
	addi	a1, a1, %lo(.L.str.3)
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp411:
# %bb.238:
.Ltmp415:
	call	__cxa_end_catch
.Ltmp416:
# %bb.239:
	li	a0, 37
	sw	a0, 256(sp)
.Ltmp418:
	lui	a0, %hi(_ZSt4cout)
	addi	a0, a0, %lo(_ZSt4cout)
	addi	a1, sp, 256
	call	_ZStlsIcSt11char_traitsIcELj10EERSt13basic_ostreamIT_T0_ES6_RKSt6bitsetIXT1_EE
.Ltmp419:
# %bb.240:
.Ltmp420:
	mv	s0, a0
	lui	a0, %hi(.L.str.5)
	addi	a1, a0, %lo(.L.str.5)
	li	a2, 1
	mv	a0, s0
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp421:
# %bb.241:
.Ltmp423:
	lui	a0, %hi(.L.str.9)
	addi	a1, a0, %lo(.L.str.9)
	addi	a0, sp, 280
	li	a2, -1
	li	a3, 48
	li	a4, 49
	call	_ZNSt6bitsetILj70EEC2IcEEPKT_NSt7__cxx1112basic_stringIS2_St11char_traitsIS2_ESaIS2_EE9size_typeES2_S2_
.Ltmp424:
# %bb.242:
	lw	a0, 280(sp)
	srli	a1, a0, 1
	lui	a2, 349525
	addi	a2, a2, 1365
	and	a1, a1, a2
	sub	a0, a0, a1
	lui	a1, 209715
	addi	a1, a1, 819
	and	a3, a0, a1
	srli	a0, a0, 2
	and	a0, a0, a1
	add	a0, a0, a3
	srli	a3, a0, 4
	add	a0, a0, a3
	lui	a3, 61681
	addi	a3, a3, -241
	and	a0, a0, a3
	lui	a4, 4112
	lw	s1, 284(sp)
	addi	a4, a4, 257
	mul	a0, a0, a4
	srli	a0, a0, 24
	srli	a5, s1, 1
	and	a5, a5, a2
	sub	s1, s1, a5
	and	a5, s1, a1
	srli	s1, s1, 2
	and	s1, s1, a1
	add	s1, s1, a5
	srli	a5, s1, 4
	add	a5, a5, s1
	and	a5, a5, a3
	lw	s1, 288(sp)
	mul	a5, a5, a4
	srli	a5, a5, 24
	add	a0, a0, a5
	srli	a5, s1, 1
	and	a2, a2, a5
	sub	s1, s1, a2
	and	a2, s1, a1
	srli	s1, s1, 2
	and	a1, a1, s1
	add	a1, a1, a2
	srli	a2, a1, 4
	add	a1, a1, a2
	and	a1, a1, a3
	mul	a1, a1, a4
	srli	a1, a1, 24
	add	a1, a1, a0
.Ltmp425:
	mv	a0, s0
	call	_ZNSo9_M_insertImEERSoT_
.Ltmp426:
# %bb.243:
.Ltmp427:
	lui	a1, %hi(.L.str.3)
	addi	a1, a1, %lo(.L.str.3)
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp428:
# %bb.244:
.Ltmp430:
	lui	a0, %hi(.L.str.10)
	addi	a1, a0, %lo(.L.str.10)
	addi	a0, sp, 280
	addi	a2, sp, 87
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_
.Ltmp431:
# %bb.245:
.Ltmp433:
	addi	a0, sp, 280
	li	a2, 10
	li	a1, 0
	call	_ZNSt7__cxx114stoiERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPji
	mv	a1, a0
.Ltmp434:
# %bb.246:
.Ltmp435:
	lui	a0, %hi(_ZSt4cout)
	addi	a0, a0, %lo(_ZSt4cout)
	call	_ZNSolsEi
.Ltmp436:
# %bb.247:
.Ltmp438:
	mv	s0, a0
	lui	a0, %hi(.L.str.11)
	addi	a1, a0, %lo(.L.str.11)
	addi	a0, sp, 256
	addi	a2, sp, 86
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_
.Ltmp439:
# %bb.248:
.Ltmp441:
	addi	a0, sp, 256
	li	a1, 0
	call	_ZNSt7__cxx114stodERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPj
.Ltmp442:
# %bb.249:
.Ltmp443:
	mv	a2, a0
	mv	a3, a1
	mv	a0, s0
	mv	a1, a2
	mv	a2, a3
	call	_ZNSo9_M_insertIdEERSoT_
.Ltmp444:
# %bb.250:
.Ltmp446:
	mv	s0, a0
	lui	a0, %hi(.L.str.12)
	addi	a1, a0, %lo(.L.str.12)
	addi	a0, sp, 60
	addi	a2, sp, 59
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_
.Ltmp447:
# %bb.251:
.Ltmp449:
	addi	a0, sp, 60
	li	a2, 10
	li	a1, 0
	call	_ZNSt7__cxx115stollERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPji
.Ltmp450:
# %bb.252:
.Ltmp451:
	mv	a2, a0
	mv	a3, a1
	mv	a0, s0
	mv	a1, a2
	mv	a2, a3
	call	_ZNSo9_M_insertIxEERSoT_
.Ltmp452:
# %bb.253:
.Ltmp454:
	mv	s0, a0
	lui	a0, %hi(.L.str.13)
	addi	a1, a0, %lo(.L.str.13)
	addi	a0, sp, 32
	addi	a2, sp, 31
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_
.Ltmp455:
# %bb.254:
.Ltmp457:
	addi	a0, sp, 32
	li	a2, 16
	li	a1, 0
	call	_ZNSt7__cxx115stoulERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPji
	mv	a1, a0
.Ltmp458:
# %bb.255:
.Ltmp459:
	mv	a0, s0
	call	_ZNSo9_M_insertImEERSoT_
.Ltmp460:
# %bb.256:
	lw	a0, 32(sp)
	addi	a1, sp, 40
	beq	a0, a1, .LBB1_258
# %bb.257:
	call	_ZdlPv
.LBB1_258:
	lw	a0, 60(sp)
	addi	a1, sp, 68
	bne	a0, a1, .LBB1_266
# %bb.259:
	lw	a0, 256(sp)
	bne	a0, s4, .LBB1_267
.LBB1_260:
	lw	a0, 280(sp)
	beq	a0, s5, .LBB1_262
.LBB1_261:
	call	_ZdlPv
.LBB1_262:
.Ltmp462:
	lui	a0, %hi(.L.str.14)
	addi	a1, a0, %lo(.L.str.14)
	addi	a0, sp, 280
	addi	a2, sp, 256
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_
.Ltmp463:
# %bb.263:
.Ltmp465:
	addi	a0, sp, 280
	li	a2, 10
	li	a1, 0
	call	_ZNSt7__cxx114stoiERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPji
.Ltmp466:
# %bb.264:
	lw	a0, 280(sp)
	beq	a0, s5, .LBB1_294
# %bb.265:
	call	_ZdlPv
	j	.LBB1_294
.LBB1_266:
	call	_ZdlPv
	lw	a0, 256(sp)
	beq	a0, s4, .LBB1_260
.LBB1_267:
	call	_ZdlPv
	lw	a0, 280(sp)
	bne	a0, s5, .LBB1_261
	j	.LBB1_262
.LBB1_268:
.Ltmp467:
	lw	a2, 280(sp)
	mv	s0, a1
	mv	s7, a0
	beq	a2, s5, .LBB1_290
# %bb.269:
	mv	a0, a2
	j	.LBB1_287
.LBB1_270:
.Ltmp464:
	j	.LBB1_289
.LBB1_271:
.Ltmp461:
	lw	a2, 32(sp)
	addi	a3, sp, 40
	mv	s0, a1
	mv	s7, a0
	beq	a2, a3, .LBB1_276
# %bb.272:
	mv	a0, a2
	call	_ZdlPv
	j	.LBB1_276
.LBB1_273:
.Ltmp456:
	j	.LBB1_275
.LBB1_274:
.Ltmp453:
.LBB1_275:
	mv	s0, a1
	mv	s7, a0
.LBB1_276:
	lw	a0, 60(sp)
	addi	a1, sp, 68
	beq	a0, a1, .LBB1_281
# %bb.277:
	call	_ZdlPv
	j	.LBB1_281
.LBB1_278:
.Ltmp448:
	j	.LBB1_280
.LBB1_279:
.Ltmp445:
.LBB1_280:
	mv	s0, a1
	mv	s7, a0
.LBB1_281:
	lw	a0, 256(sp)
	beq	a0, s4, .LBB1_286
# %bb.282:
	call	_ZdlPv
	j	.LBB1_286
.LBB1_283:
.Ltmp440:
	j	.LBB1_285
.LBB1_284:
.Ltmp437:
.LBB1_285:
	mv	s0, a1
	mv	s7, a0
.LBB1_286:
	lw	a0, 280(sp)
	beq	a0, s5, .LBB1_290
.LBB1_287:
	call	_ZdlPv
	j	.LBB1_290
.LBB1_288:
.Ltmp432:
.LBB1_289:
	mv	s0, a1
	mv	s7, a0
.LBB1_290:
	li	a0, 11
	bne	s0, a0, .LBB1_394
# %bb.291:
	mv	a0, s7
	call	__cxa_begin_catch
	lw	a1, 0(a0)
	lw	a1, 8(a1)
	jalr	a1
	mv	a1, a0
.Ltmp468:
	lui	a0, %hi(_ZSt4cout)
	addi	a0, a0, %lo(_ZSt4cout)
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
.Ltmp469:
# %bb.292:
.Ltmp470:
	lui	a1, %hi(.L.str.3)
	addi	a1, a1, %lo(.L.str.3)
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp471:
# %bb.293:
.Ltmp475:
	call	__cxa_end_catch
.Ltmp476:
.LBB1_294:
.Ltmp478:
	lui	a0, %hi(.L.str.15)
	addi	a1, a0, %lo(.L.str.15)
	addi	a0, sp, 280
	addi	a2, sp, 256
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_
.Ltmp479:
# %bb.295:
.Ltmp481:
	addi	a0, sp, 280
	li	a2, 10
	li	a1, 0
	call	_ZNSt7__cxx114stoiERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPji
.Ltmp482:
# %bb.296:
	lw	a0, 280(sp)
	beq	a0, s5, .LBB1_305
# %bb.297:
	call	_ZdlPv
	j	.LBB1_305
.LBB1_298:
.Ltmp483:
	lw	a2, 280(sp)
	mv	s0, a1
	mv	s7, a0
	beq	a2, s5, .LBB1_301
# %bb.299:
	mv	a0, a2
	call	_ZdlPv
	j	.LBB1_301
.LBB1_300:
.Ltmp480:
	mv	s0, a1
	mv	s7, a0
.LBB1_301:
	li	a0, 12
	bne	s0, a0, .LBB1_394
# %bb.302:
	mv	a0, s7
	call	__cxa_begin_catch
	lw	a1, 0(a0)
	lw	a1, 8(a1)
	jalr	a1
	mv	a1, a0
.Ltmp484:
	lui	a0, %hi(_ZSt4cout)
	addi	a0, a0, %lo(_ZSt4cout)
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
.Ltmp485:
# %bb.303:
.Ltmp486:
	lui	a1, %hi(.L.str.3)
	addi	a1, a1, %lo(.L.str.3)
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp487:
# %bb.304:
.Ltmp491:
	call	__cxa_end_catch
.Ltmp492:
.LBB1_305:
.Ltmp494:
	lui	a0, %hi(_ZSt4cout)
	addi	a0, a0, %lo(_ZSt4cout)
	lui	a1, %hi(.L.str.3)
	addi	a1, a1, %lo(.L.str.3)
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp495:
# %bb.306:
.Ltmp497:
	lui	a0, %hi(vsnprintf)
	addi	a1, a0, %lo(vsnprintf)
	lui	a0, %hi(.L.str.33)
	addi	a3, a0, %lo(.L.str.33)
	addi	a0, sp, 280
	li	a2, 328
	lui	a5, 262016
	li	a4, 0
	call	_ZN9__gnu_cxx12__to_xstringINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEcEET_PFiPT0_jPKS8_PvEjSB_z
.Ltmp498:
# %bb.307:
	lw	a1, 280(sp)
	lw	a2, 284(sp)
.Ltmp500:
	lui	a0, %hi(_ZSt4cout)
	addi	a0, a0, %lo(_ZSt4cout)
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp501:
# %bb.308:
	mv	s0, a0
	addi	a0, sp, 256
	li	a1, -7
	call	_ZNSt7__cxx119to_stringEi
	lw	a1, 256(sp)
	lw	a2, 260(sp)
.Ltmp503:
	mv	a0, s0
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp504:
# %bb.309:
.Ltmp506:
	mv	s0, a0
	lui	a0, %hi(vswprintf)
	addi	a1, a0, %lo(vswprintf)
	lui	a0, %hi(.L.str.34)
	addi	a3, a0, %lo(.L.str.34)
	addi	a0, sp, 60
	li	a2, 16
	li	a4, 12
	call	_ZN9__gnu_cxx12__to_xstringINSt7__cxx1112basic_stringIwSt11char_traitsIwESaIwEEEwEET_PFiPT0_jPKS8_PvEjSB_z
.Ltmp507:
# %bb.310:
	lw	a1, 64(sp)
.Ltmp509:
	mv	a0, s0
	call	_ZNSo9_M_insertImEERSoT_
.Ltmp510:
# %bb.311:
.Ltmp511:
	lui	a1, %hi(.L.str.3)
	addi	a1, a1, %lo(.L.str.3)
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp512:
# %bb.312:
	lw	a0, 60(sp)
	addi	a1, sp, 68
	bne	a0, a1, .LBB1_322
# %bb.313:
	lw	a0, 256(sp)
	bne	a0, s4, .LBB1_323
.LBB1_314:
	lw	a0, 280(sp)
	beq	a0, s5, .LBB1_316
.LBB1_315:
	call	_ZdlPv
.LBB1_316:
.Ltmp514:
	li	a0, 16
	call	_Znwj
.Ltmp515:
# %bb.317:
	mv	s3, a0
	li	s0, 1
	sw	s0, 0(a0)
	li	a0, 4
	sw	a0, 4(s3)
	sw	zero, 8(s3)
	sw	zero, 12(s3)
	sw	s3, 256(sp)
	amoadd.w	zero, s0, (s3)
	addi	a0, sp, 280
	addi	a1, sp, 256
	call	_ZNSt13stop_callbackIZ4mainE3$_0EC2IS0_TnNSt9enable_ifIX18is_constructible_vIS0_T_EEiE4typeELi0EEEOSt10stop_tokenOS4_
	lw	a0, 256(sp)
	beqz	a0, .LBB1_320
# %bb.318:
	li	a1, -1
	amoadd.w.aqrl	a1, a1, (a0)
	bne	a1, s0, .LBB1_320
# %bb.319:
	call	_ZdlPv
.LBB1_320:
	mv	a0, s3
	call	_ZNSt10stop_token13_Stop_state_t15_M_request_stopEv
.Ltmp517:
	lui	a0, %hi(.L.str.35)
	addi	a0, a0, %lo(.L.str.35)
	li	a1, 3
	li	a2, 0
	call	_ZSt24__throw_out_of_range_fmtPKcz
.Ltmp518:
# %bb.321:
.LBB1_322:
	call	_ZdlPv
	lw	a0, 256(sp)
	beq	a0, s4, .LBB1_314
.LBB1_323:
	call	_ZdlPv
	lw	a0, 280(sp)
	bne	a0, s5, .LBB1_315
	j	.LBB1_316
.LBB1_324:
.Ltmp519:
	mv	s7, a0
	li	s5, 12
	addi	s1, s3, 4
	bne	a1, s5, .LBB1_371
# %bb.325:
	mv	a0, s7
	call	__cxa_begin_catch
	lw	a1, 0(a0)
	lw	a1, 8(a1)
	jalr	a1
	mv	a1, a0
.Ltmp520:
	lui	a0, %hi(_ZSt4cout)
	addi	a0, a0, %lo(_ZSt4cout)
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
.Ltmp521:
# %bb.326:
.Ltmp522:
	lui	a1, %hi(.L.str.3)
	addi	a1, a1, %lo(.L.str.3)
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp523:
# %bb.327:
.Ltmp527:
	call	__cxa_end_catch
.Ltmp528:
# %bb.328:
.Ltmp530:
	lui	a0, %hi(.L.str.36)
	addi	a0, a0, %lo(.L.str.36)
	call	_ZSt20__throw_length_errorPKc
.Ltmp531:
# %bb.329:
.LBB1_330:
.Ltmp532:
	li	a2, 13
	mv	s7, a0
	bne	a1, a2, .LBB1_371
# %bb.331:
	mv	a0, s7
	call	__cxa_begin_catch
	lw	a1, 0(a0)
	lw	a1, 8(a1)
	jalr	a1
	mv	a1, a0
.Ltmp533:
	lui	a0, %hi(_ZSt4cout)
	addi	a0, a0, %lo(_ZSt4cout)
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
.Ltmp534:
# %bb.332:
.Ltmp535:
	lui	a1, %hi(.L.str.3)
	addi	a1, a1, %lo(.L.str.3)
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp536:
# %bb.333:
.Ltmp540:
	call	__cxa_end_catch
.Ltmp541:
# %bb.334:
.Ltmp543:
	lui	a0, %hi(.L.str.16)
	addi	a1, a0, %lo(.L.str.16)
	addi	a0, sp, 256
	addi	a2, sp, 60
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_
.Ltmp544:
# %bb.335:
.Ltmp546:
	addi	a0, sp, 4
	addi	a1, sp, 256
	li	a2, 5
	li	a3, -1
	call	_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE6substrEjj
.Ltmp547:
# %bb.336:
	lw	a0, 4(sp)
	addi	a1, sp, 12
	beq	a0, a1, .LBB1_338
# %bb.337:
	call	_ZdlPv
.LBB1_338:
	lw	a0, 256(sp)
	beq	a0, s4, .LBB1_347
# %bb.339:
	call	_ZdlPv
	j	.LBB1_347
.LBB1_340:
.Ltmp548:
	lw	a2, 256(sp)
	mv	s0, a1
	mv	s7, a0
	beq	a2, s4, .LBB1_343
# %bb.341:
	mv	a0, a2
	call	_ZdlPv
	j	.LBB1_343
.LBB1_342:
.Ltmp545:
	mv	s0, a1
	mv	s7, a0
.LBB1_343:
	bne	s0, s5, .LBB1_371
# %bb.344:
	mv	a0, s7
	call	__cxa_begin_catch
	lw	a1, 0(a0)
	lw	a1, 8(a1)
	jalr	a1
	mv	a1, a0
.Ltmp549:
	lui	a0, %hi(_ZSt4cout)
	addi	a0, a0, %lo(_ZSt4cout)
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
.Ltmp550:
# %bb.345:
.Ltmp551:
	lui	a1, %hi(.L.str.3)
	addi	a1, a1, %lo(.L.str.3)
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp552:
# %bb.346:
.Ltmp557:
	call	__cxa_end_catch
.Ltmp558:
.LBB1_347:
	addi	a0, sp, 280
	call	_ZNSt13stop_callbackIZ4mainE3$_0ED2Ev
	li	a0, -4
	amoadd.w.rl	zero, a0, (s1)
	li	a0, -1
	amoadd.w.aqrl	a0, a0, (s3)
	li	a1, 1
	bne	a0, a1, .LBB1_349
# %bb.348:
	mv	a0, s3
	call	_ZdlPv
.LBB1_349:
	lw	a3, 96(sp)
	beqz	a3, .LBB1_351
# %bb.350:
.Ltmp566:
	addi	a0, sp, 88
	addi	a1, sp, 88
	li	a2, 3
	jalr	a3
.Ltmp567:
.LBB1_351:
	lbu	a0, 208(sp)
	beqz	a0, .LBB1_354
# %bb.352:
	lw	a0, 184(sp)
	beq	a0, s6, .LBB1_354
# %bb.353:
	call	_ZdlPv
.LBB1_354:
	addi	a0, sp, 128
	call	_ZNSt3anyD2Ev
	lw	a0, 140(sp)
	beqz	a0, .LBB1_360
# %bb.355:
	lui	a1, %hi(__libc_single_threaded)
	lbu	a1, %lo(__libc_single_threaded)(a1)
	beqz	a1, .LBB1_357
# %bb.356:
	lw	a1, 8(a0)
	addi	a2, a1, -1
	sw	a2, 8(a0)
	j	.LBB1_358
.LBB1_357:
	addi	a1, a0, 8
	li	a2, -1
	amoadd.w.aqrl	a1, a2, (a1)
.LBB1_358:
	li	a2, 1
	bne	a1, a2, .LBB1_360
# %bb.359:
	lw	a1, 0(a0)
	lw	a1, 12(a1)
	jalr	a1
.LBB1_360:
	addi	a0, sp, 152
	call	_ZNSt6atomicISt10shared_ptrIiEED2Ev
	addi	a0, sp, 168
	call	_ZNSt12__shared_ptrIiLN9__gnu_cxx12_Lock_policyE2EED2Ev
	lw	a0, 180(sp)
	call	_ZdlPv
	mv	a0, s2
	call	_ZdlPv
	addi	a0, sp, 312
	call	_ZNSt3pmr15memory_resourceD2Ev
.Ltmp569:
	lui	a0, 1
	addi	a0, a0, 1236
	add	a0, a0, sp
	call	_ZNSt13random_device7_M_finiEv
.Ltmp570:
# %bb.361:
	lui	a0, 2
	addi	a0, a0, -352
	add	a0, a0, sp
	call	_ZNSt14__basic_futureIiED2Ev
	lui	a0, 2
	addi	a0, a0, -344
	add	a0, a0, sp
	call	_ZNSt13packaged_taskIFiiEED2Ev
	lui	a0, 2
	addi	a0, a0, -336
	add	a0, a0, sp
	call	_ZNSt14__basic_futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev
	lui	a0, 2
	addi	a0, a0, -328
	add	a0, a0, sp
	call	_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev
	lui	a0, 2
	addi	a0, a0, -316
	add	a0, a0, sp
	call	_ZNSt14__basic_futureIiED2Ev
	li	a0, 0
	lui	a1, 2
	addi	a1, a1, -432
	add	sp, sp, a1
	lw	ra, 252(sp)                     # 4-byte Folded Reload
	lw	s0, 248(sp)                     # 4-byte Folded Reload
	lw	s1, 244(sp)                     # 4-byte Folded Reload
	lw	s2, 240(sp)                     # 4-byte Folded Reload
	lw	s3, 236(sp)                     # 4-byte Folded Reload
	lw	s4, 232(sp)                     # 4-byte Folded Reload
	lw	s5, 228(sp)                     # 4-byte Folded Reload
	lw	s6, 224(sp)                     # 4-byte Folded Reload
	lw	s7, 220(sp)                     # 4-byte Folded Reload
	lw	s8, 216(sp)                     # 4-byte Folded Reload
	lw	s9, 212(sp)                     # 4-byte Folded Reload
	lw	s10, 208(sp)                    # 4-byte Folded Reload
	addi	sp, sp, 256
	ret
.LBB1_362:
.Ltmp571:
	call	__clang_call_terminate
.LBB1_363:
.Ltmp568:
	call	__clang_call_terminate
.LBB1_364:
.Ltmp559:
	j	.LBB1_369
.LBB1_365:
.Ltmp553:
	mv	s7, a0
.Ltmp554:
	call	__cxa_end_catch
.Ltmp555:
	j	.LBB1_371
.LBB1_366:
.Ltmp542:
	j	.LBB1_369
.LBB1_367:
.Ltmp537:
	mv	s7, a0
.Ltmp538:
	call	__cxa_end_catch
.Ltmp539:
	j	.LBB1_371
.LBB1_368:
.Ltmp529:
.LBB1_369:
	mv	s7, a0
	j	.LBB1_371
.LBB1_370:
.Ltmp524:
	mv	s7, a0
.Ltmp525:
	call	__cxa_end_catch
.Ltmp526:
.LBB1_371:
	addi	a0, sp, 280
	call	_ZNSt13stop_callbackIZ4mainE3$_0ED2Ev
	li	a0, -4
	amoadd.w.rl	zero, a0, (s1)
	li	a0, -1
	amoadd.w.aqrl	a0, a0, (s3)
	li	a1, 1
	bne	a0, a1, .LBB1_394
# %bb.372:
	mv	a0, s3
	j	.LBB1_383
.LBB1_373:
.Ltmp516:
	mv	s7, a0
	j	.LBB1_394
.LBB1_374:
.Ltmp513:
	lw	a1, 60(sp)
	addi	a2, sp, 68
	mv	s7, a0
	beq	a1, a2, .LBB1_379
# %bb.375:
	mv	a0, a1
	call	_ZdlPv
	j	.LBB1_379
.LBB1_376:
.Ltmp508:
	j	.LBB1_378
.LBB1_377:
.Ltmp505:
.LBB1_378:
	mv	s7, a0
.LBB1_379:
	lw	a0, 256(sp)
	beq	a0, s4, .LBB1_382
# %bb.380:
	call	_ZdlPv
	j	.LBB1_382
.LBB1_381:
.Ltmp502:
	mv	s7, a0
.LBB1_382:
	lw	a0, 280(sp)
	beq	a0, s5, .LBB1_394
.LBB1_383:
	call	_ZdlPv
	j	.LBB1_394
.LBB1_384:
.Ltmp499:
	mv	s7, a0
	j	.LBB1_394
.LBB1_385:
.Ltmp496:
	mv	s7, a0
	j	.LBB1_394
.LBB1_386:
.Ltmp493:
	mv	s7, a0
	j	.LBB1_394
.LBB1_387:
.Ltmp488:
	mv	s7, a0
.Ltmp489:
	call	__cxa_end_catch
.Ltmp490:
	j	.LBB1_394
.LBB1_388:
.Ltmp477:
	mv	s7, a0
	j	.LBB1_394
.LBB1_389:
.Ltmp472:
	mv	s7, a0
.Ltmp473:
	call	__cxa_end_catch
.Ltmp474:
	j	.LBB1_394
.LBB1_390:
.Ltmp429:
	mv	s7, a0
	j	.LBB1_394
.LBB1_391:
.Ltmp422:
	mv	s7, a0
	j	.LBB1_394
.LBB1_392:
.Ltmp417:
	mv	s7, a0
	j	.LBB1_394
.LBB1_393:
.Ltmp412:
	mv	s7, a0
.Ltmp413:
	call	__cxa_end_catch
.Ltmp414:
.LBB1_394:
	lw	a3, 96(sp)
	beqz	a3, .LBB1_401
# %bb.395:
.Ltmp560:
	addi	a0, sp, 88
	addi	a1, sp, 88
	li	a2, 3
	jalr	a3
.Ltmp561:
	j	.LBB1_401
.LBB1_396:
.Ltmp562:
	call	__clang_call_terminate
.LBB1_397:
.Ltmp404:
	mv	s7, a0
	j	.LBB1_401
.LBB1_398:
.Ltmp399:
	mv	s7, a0
.Ltmp400:
	call	__cxa_end_catch
.Ltmp401:
	j	.LBB1_401
.LBB1_399:
.Ltmp391:
	mv	s7, a0
	j	.LBB1_401
.LBB1_400:
.Ltmp386:
	mv	s7, a0
.Ltmp387:
	call	__cxa_end_catch
.Ltmp388:
.LBB1_401:
	lbu	a0, 208(sp)
	beqz	a0, .LBB1_407
# %bb.402:
	lw	a0, 184(sp)
	beq	a0, s6, .LBB1_407
# %bb.403:
	call	_ZdlPv
	j	.LBB1_407
.LBB1_404:
.Ltmp378:
	mv	s7, a0
	j	.LBB1_407
.LBB1_405:
.Ltmp375:
	mv	s7, a0
	j	.LBB1_407
.LBB1_406:
.Ltmp370:
	mv	s7, a0
.Ltmp371:
	call	__cxa_end_catch
.Ltmp372:
.LBB1_407:
	addi	a0, sp, 128
	call	_ZNSt3anyD2Ev
	j	.LBB1_410
.LBB1_408:
.Ltmp362:
	mv	s7, a0
	j	.LBB1_410
.LBB1_409:
.Ltmp357:
	mv	s7, a0
.Ltmp358:
	call	__cxa_end_catch
.Ltmp359:
.LBB1_410:
	lw	a0, 140(sp)
	beqz	a0, .LBB1_417
# %bb.411:
	lui	a1, %hi(__libc_single_threaded)
	lbu	a1, %lo(__libc_single_threaded)(a1)
	bnez	a1, .LBB1_413
# %bb.412:
	addi	a1, a0, 8
	li	a2, -1
	amoadd.w.aqrl	a1, a2, (a1)
	j	.LBB1_414
.LBB1_413:
	lw	a1, 8(a0)
	addi	a2, a1, -1
	sw	a2, 8(a0)
.LBB1_414:
	li	a2, 1
	bne	a1, a2, .LBB1_417
# %bb.415:
	lw	a1, 0(a0)
	lw	a1, 12(a1)
	jalr	a1
	j	.LBB1_417
.LBB1_416:
.Ltmp349:
	mv	s7, a0
	addi	a0, sp, 184
	call	_ZNSt12__shared_ptrIiLN9__gnu_cxx12_Lock_policyE2EED2Ev
.LBB1_417:
	addi	a0, sp, 152
	call	_ZNSt6atomicISt10shared_ptrIiEED2Ev
	j	.LBB1_423
.LBB1_418:
.Ltmp344:
	mv	s7, a0
	addi	a0, sp, 184
	call	_ZNSt12__shared_ptrIiLN9__gnu_cxx12_Lock_policyE2EED2Ev
	j	.LBB1_423
.LBB1_419:
.Ltmp339:
	j	.LBB1_422
.LBB1_420:
.Ltmp336:
	mv	s7, a0
	addi	a0, sp, 160
	call	_ZNSt12__shared_ptrIiLN9__gnu_cxx12_Lock_policyE2EED2Ev
	j	.LBB1_423
.LBB1_421:
.Ltmp333:
.LBB1_422:
	mv	s7, a0
.LBB1_423:
	addi	a0, sp, 168
	call	_ZNSt12__shared_ptrIiLN9__gnu_cxx12_Lock_policyE2EED2Ev
	j	.LBB1_438
.LBB1_424:
.Ltmp330:
	j	.LBB1_437
.LBB1_425:
.Ltmp327:
	j	.LBB1_437
.LBB1_426:
.Ltmp322:
	mv	s7, a0
.Ltmp323:
	call	__cxa_end_catch
.Ltmp324:
	j	.LBB1_438
.LBB1_427:
.Ltmp311:
	j	.LBB1_437
.LBB1_428:
.Ltmp306:
	mv	s7, a0
.Ltmp307:
	call	__cxa_end_catch
.Ltmp308:
	j	.LBB1_438
.LBB1_429:
.Ltmp295:
	j	.LBB1_431
.LBB1_430:
.Ltmp290:
.LBB1_431:
	mv	s7, a0
	lw	a0, 184(sp)
	addi	a1, sp, 192
	beq	a0, a1, .LBB1_438
# %bb.432:
	call	_ZdlPv
	j	.LBB1_438
.LBB1_433:
.Ltmp283:
	j	.LBB1_437
.LBB1_434:
.Ltmp280:
	j	.LBB1_437
.LBB1_435:
.Ltmp275:
	j	.LBB1_437
.LBB1_436:
.Ltmp270:
.LBB1_437:
	mv	s7, a0
.LBB1_438:
	lw	a0, 180(sp)
	j	.LBB1_444
.LBB1_439:
.Ltmp265:
	mv	s7, a0
	addi	a0, sp, 60
	call	_ZNSt6gsliceD2Ev
	j	.LBB1_441
.LBB1_440:
.Ltmp262:
	mv	s7, a0
.LBB1_441:
	lw	a0, 260(sp)
	call	_ZdlPv
	j	.LBB1_443
.LBB1_442:
.Ltmp259:
	mv	s7, a0
.LBB1_443:
	lw	a0, 284(sp)
.LBB1_444:
	call	_ZdlPv
	j	.LBB1_446
.LBB1_445:
.Ltmp256:
	mv	s7, a0
.LBB1_446:
	mv	a0, s2
	call	_ZdlPv
	j	.LBB1_473
.LBB1_447:
.Ltmp253:
	mv	s7, a0
	j	.LBB1_473
.LBB1_448:
.Ltmp250:
	mv	s7, a0
	j	.LBB1_473
.LBB1_449:
.Ltmp245:
	mv	s7, a0
.Ltmp246:
	call	__cxa_end_catch
.Ltmp247:
	j	.LBB1_473
.LBB1_450:
.Ltmp237:
	mv	s7, a0
	j	.LBB1_473
.LBB1_451:
.Ltmp230:
	j	.LBB1_453
.LBB1_452:
.Ltmp221:
.LBB1_453:
	mv	s7, a0
	addi	a0, sp, 280
	call	_ZNSt7__cxx1110_List_baseIiNSt3pmr21polymorphic_allocatorIiEEED2Ev
	j	.LBB1_457
.LBB1_454:
.Ltmp218:
	j	.LBB1_456
.LBB1_455:
.Ltmp213:
.LBB1_456:
	mv	s7, a0
.LBB1_457:
	addi	a0, sp, 184
	call	_ZNSt3pmr26synchronized_pool_resourceD1Ev
	j	.LBB1_473
.LBB1_458:
.Ltmp208:
	mv	s7, a0
	j	.LBB1_473
.LBB1_459:
.Ltmp201:
	j	.LBB1_467
.LBB1_460:
.Ltmp194:
	j	.LBB1_467
.LBB1_461:
.Ltmp189:
	j	.LBB1_467
.LBB1_462:
.Ltmp182:
	j	.LBB1_467
.LBB1_463:
.Ltmp179:
	j	.LBB1_467
.LBB1_464:
.Ltmp176:
	lw	a1, 256(sp)
	mv	s7, a0
	beq	a1, s4, .LBB1_468
# %bb.465:
	mv	a0, a1
	call	_ZdlPv
	j	.LBB1_468
.LBB1_466:
.Ltmp171:
.LBB1_467:
	mv	s7, a0
.LBB1_468:
	addi	a0, sp, 280
	call	_ZNSt3mapIiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEESt4lessIiENS5_ISt4pairIKiS7_EEEED2Ev
	addi	a0, sp, 184
	call	_ZNSt3pmr28unsynchronized_pool_resourceD1Ev
	j	.LBB1_473
.LBB1_469:
.Ltmp168:
	mv	s7, a0
	j	.LBB1_473
.LBB1_470:
.Ltmp157:
	j	.LBB1_472
.LBB1_471:
.Ltmp152:
.LBB1_472:
	mv	s7, a0
	addi	a0, sp, 280
	call	_ZNSt6vectorIiNSt3pmr21polymorphic_allocatorIiEEED2Ev
	addi	a0, sp, 184
	call	_ZNSt3pmr25monotonic_buffer_resourceD1Ev
.LBB1_473:
	addi	a0, sp, 312
	call	_ZNSt3pmr15memory_resourceD2Ev
	j	.LBB1_481
.LBB1_474:
.Ltmp149:
	j	.LBB1_480
.LBB1_475:
.Ltmp142:
	j	.LBB1_480
.LBB1_476:
.Ltmp135:
	j	.LBB1_480
.LBB1_477:
.Ltmp128:
	j	.LBB1_480
.LBB1_478:
.Ltmp121:
	j	.LBB1_480
.LBB1_479:
.Ltmp114:
.LBB1_480:
	mv	s7, a0
.LBB1_481:
.Ltmp563:
	lui	a0, 1
	addi	a0, a0, 1236
	add	a0, a0, sp
	call	_ZNSt13random_device7_M_finiEv
.Ltmp564:
	j	.LBB1_487
.LBB1_482:
.Ltmp565:
	call	__clang_call_terminate
.LBB1_483:
.Ltmp99:
	j	.LBB1_486
.LBB1_484:
.Ltmp96:
	j	.LBB1_486
.LBB1_485:
.Ltmp574:
.LBB1_486:
	mv	s7, a0
.LBB1_487:
	lui	a0, 2
	addi	a0, a0, -352
	add	a0, a0, sp
	call	_ZNSt14__basic_futureIiED2Ev
	j	.LBB1_489
.LBB1_488:
.Ltmp83:
	mv	s7, a0
.LBB1_489:
	lui	a0, 2
	addi	a0, a0, -344
	add	a0, a0, sp
	call	_ZNSt13packaged_taskIFiiEED2Ev
	j	.LBB1_510
.LBB1_490:
.Ltmp80:
	j	.LBB1_509
.LBB1_491:
.Ltmp63:
	mv	s0, a1
	mv	s7, a0
	addi	a0, sp, 2047
	addi	a0, a0, 785
	call	_ZNSt14__basic_futureIiED2Ev
	j	.LBB1_493
.LBB1_492:
.Ltmp60:
	mv	s0, a1
	mv	s7, a0
.LBB1_493:
	addi	a0, sp, 328
	call	_ZNSt7promiseIiED2Ev
	j	.LBB1_495
.LBB1_494:
.Ltmp57:
	mv	s0, a1
	mv	s7, a0
.LBB1_495:
	li	a0, 2
	bne	s0, a0, .LBB1_510
# %bb.496:
	mv	a0, s7
	call	__cxa_begin_catch
	mv	s0, a0
	lw	a0, 0(a0)
	lw	a1, 8(a0)
	mv	a0, s0
	jalr	a1
	mv	a1, a0
.Ltmp64:
	lui	a0, %hi(_ZSt4cout)
	addi	a0, a0, %lo(_ZSt4cout)
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
.Ltmp65:
# %bb.497:
.Ltmp66:
	mv	s2, a0
	lui	a0, %hi(.L.str.5)
	addi	a1, a0, %lo(.L.str.5)
	li	a2, 1
	mv	a0, s2
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp67:
# %bb.498:
	addi	a1, s0, 8
.Ltmp68:
	mv	a0, s2
	call	_ZStlsIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_RKSt10error_code
.Ltmp69:
# %bb.499:
.Ltmp70:
	lui	a1, %hi(.L.str.3)
	addi	a1, a1, %lo(.L.str.3)
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp71:
# %bb.500:
.Ltmp75:
	call	__cxa_end_catch
.Ltmp76:
	j	.LBB1_56
.LBB1_501:
.Ltmp77:
	j	.LBB1_509
.LBB1_502:
.Ltmp72:
	mv	s7, a0
.Ltmp73:
	call	__cxa_end_catch
.Ltmp74:
	j	.LBB1_510
.LBB1_503:
.Ltmp556:
	call	__clang_call_terminate
.LBB1_504:
.Ltmp54:
	lw	a1, 328(sp)
	mv	s7, a0
	bne	a1, s4, .LBB1_507
	j	.LBB1_510
.LBB1_505:
.Ltmp49:
	j	.LBB1_509
.LBB1_506:
.Ltmp46:
	lw	a1, 328(sp)
	addi	a2, sp, 336
	mv	s7, a0
	beq	a1, a2, .LBB1_510
.LBB1_507:
	mv	a0, a1
	call	_ZdlPv
	j	.LBB1_510
.LBB1_508:
.Ltmp43:
.LBB1_509:
	mv	s7, a0
.LBB1_510:
	lui	a0, 2
	addi	a0, a0, -336
	add	a0, a0, sp
	call	_ZNSt14__basic_futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev
	j	.LBB1_512
.LBB1_511:
.Ltmp40:
	mv	s7, a0
.LBB1_512:
	lui	a0, 2
	addi	a0, a0, -328
	add	a0, a0, sp
	call	_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev
	j	.LBB1_517
.LBB1_513:
.Ltmp37:
	j	.LBB1_516
.LBB1_514:
.Ltmp27:
	mv	s7, a0
	call	__cxa_end_catch
	mv	a0, s7
	call	_Unwind_Resume
.LBB1_515:
.Ltmp34:
.LBB1_516:
	mv	s7, a0
.LBB1_517:
	lui	a0, 2
	addi	a0, a0, -316
	add	a0, a0, sp
	call	_ZNSt14__basic_futureIiED2Ev
	mv	a0, s7
	call	_Unwind_Resume
.LBB1_518:
.Ltmp17:
	j	.LBB1_520
.LBB1_519:
.Ltmp14:
.LBB1_520:
	sw	zero, 0(s9)
	sw	zero, 0(s4)
	call	_Unwind_Resume
.LBB1_521:
.Ltmp11:
	mv	s7, a0
	lui	a0, 2
	addi	a0, a0, -304
	add	a0, a0, sp
	call	pthread_rwlock_unlock
	j	.LBB1_523
.LBB1_522:
.Ltmp8:
	mv	s7, a0
.LBB1_523:
	lui	a0, 2
	addi	a0, a0, -304
	add	a0, a0, sp
	call	pthread_rwlock_unlock
	mv	a0, s7
	call	_Unwind_Resume
.LBB1_524:
.Ltmp5:
	mv	s7, a0
	beqz	s0, .LBB1_527
.LBB1_525:
	mv	a0, s7
	call	_Unwind_Resume
.LBB1_526:
.Ltmp2:
	mv	s7, a0
.LBB1_527:
	lui	a0, 2
	addi	a0, a0, -248
	add	a0, a0, sp
	call	pthread_mutex_unlock
	mv	a0, s7
	call	_Unwind_Resume
.Lfunc_end1:
	.size	main, .Lfunc_end1-main
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table1:
.Lexception0:
	.byte	255                             # @LPStart Encoding = omit
	.byte	155                             # @TType Encoding = indirect pcrel sdata4
	.uleb128 .Lttbase0-.Lttbaseref0
.Lttbaseref0:
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end0-.Lcst_begin0
.Lcst_begin0:
	.word	.Lfunc_begin0-.Lfunc_begin0     # >> Call Site 1 <<
	.word	.Ltmp0-.Lfunc_begin0            #   Call between .Lfunc_begin0 and .Ltmp0
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp0-.Lfunc_begin0            # >> Call Site 2 <<
	.word	.Ltmp1-.Ltmp0                   #   Call between .Ltmp0 and .Ltmp1
	.word	.Ltmp2-.Lfunc_begin0            #     jumps to .Ltmp2
	.byte	0                               #   On action: cleanup
	.word	.Ltmp3-.Lfunc_begin0            # >> Call Site 3 <<
	.word	.Ltmp4-.Ltmp3                   #   Call between .Ltmp3 and .Ltmp4
	.word	.Ltmp5-.Lfunc_begin0            #     jumps to .Ltmp5
	.byte	0                               #   On action: cleanup
	.word	.Ltmp4-.Lfunc_begin0            # >> Call Site 4 <<
	.word	.Ltmp6-.Ltmp4                   #   Call between .Ltmp4 and .Ltmp6
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp6-.Lfunc_begin0            # >> Call Site 5 <<
	.word	.Ltmp7-.Ltmp6                   #   Call between .Ltmp6 and .Ltmp7
	.word	.Ltmp8-.Lfunc_begin0            #     jumps to .Ltmp8
	.byte	0                               #   On action: cleanup
	.word	.Ltmp9-.Lfunc_begin0            # >> Call Site 6 <<
	.word	.Ltmp10-.Ltmp9                  #   Call between .Ltmp9 and .Ltmp10
	.word	.Ltmp11-.Lfunc_begin0           #     jumps to .Ltmp11
	.byte	0                               #   On action: cleanup
	.word	.Ltmp10-.Lfunc_begin0           # >> Call Site 7 <<
	.word	.Ltmp12-.Ltmp10                 #   Call between .Ltmp10 and .Ltmp12
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp12-.Lfunc_begin0           # >> Call Site 8 <<
	.word	.Ltmp13-.Ltmp12                 #   Call between .Ltmp12 and .Ltmp13
	.word	.Ltmp14-.Lfunc_begin0           #     jumps to .Ltmp14
	.byte	0                               #   On action: cleanup
	.word	.Ltmp18-.Lfunc_begin0           # >> Call Site 9 <<
	.word	.Ltmp19-.Ltmp18                 #   Call between .Ltmp18 and .Ltmp19
	.word	.Ltmp22-.Lfunc_begin0           #     jumps to .Ltmp22
	.byte	3                               #   On action: 2
	.word	.Ltmp15-.Lfunc_begin0           # >> Call Site 10 <<
	.word	.Ltmp16-.Ltmp15                 #   Call between .Ltmp15 and .Ltmp16
	.word	.Ltmp17-.Lfunc_begin0           #     jumps to .Ltmp17
	.byte	0                               #   On action: cleanup
	.word	.Ltmp20-.Lfunc_begin0           # >> Call Site 11 <<
	.word	.Ltmp21-.Ltmp20                 #   Call between .Ltmp20 and .Ltmp21
	.word	.Ltmp22-.Lfunc_begin0           #     jumps to .Ltmp22
	.byte	3                               #   On action: 2
	.word	.Ltmp21-.Lfunc_begin0           # >> Call Site 12 <<
	.word	.Ltmp23-.Ltmp21                 #   Call between .Ltmp21 and .Ltmp23
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp23-.Lfunc_begin0           # >> Call Site 13 <<
	.word	.Ltmp26-.Ltmp23                 #   Call between .Ltmp23 and .Ltmp26
	.word	.Ltmp27-.Lfunc_begin0           #     jumps to .Ltmp27
	.byte	0                               #   On action: cleanup
	.word	.Ltmp26-.Lfunc_begin0           # >> Call Site 14 <<
	.word	.Ltmp28-.Ltmp26                 #   Call between .Ltmp26 and .Ltmp28
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp28-.Lfunc_begin0           # >> Call Site 15 <<
	.word	.Ltmp33-.Ltmp28                 #   Call between .Ltmp28 and .Ltmp33
	.word	.Ltmp34-.Lfunc_begin0           #     jumps to .Ltmp34
	.byte	0                               #   On action: cleanup
	.word	.Ltmp35-.Lfunc_begin0           # >> Call Site 16 <<
	.word	.Ltmp36-.Ltmp35                 #   Call between .Ltmp35 and .Ltmp36
	.word	.Ltmp37-.Lfunc_begin0           #     jumps to .Ltmp37
	.byte	0                               #   On action: cleanup
	.word	.Ltmp38-.Lfunc_begin0           # >> Call Site 17 <<
	.word	.Ltmp39-.Ltmp38                 #   Call between .Ltmp38 and .Ltmp39
	.word	.Ltmp40-.Lfunc_begin0           #     jumps to .Ltmp40
	.byte	0                               #   On action: cleanup
	.word	.Ltmp41-.Lfunc_begin0           # >> Call Site 18 <<
	.word	.Ltmp42-.Ltmp41                 #   Call between .Ltmp41 and .Ltmp42
	.word	.Ltmp43-.Lfunc_begin0           #     jumps to .Ltmp43
	.byte	0                               #   On action: cleanup
	.word	.Ltmp44-.Lfunc_begin0           # >> Call Site 19 <<
	.word	.Ltmp45-.Ltmp44                 #   Call between .Ltmp44 and .Ltmp45
	.word	.Ltmp46-.Lfunc_begin0           #     jumps to .Ltmp46
	.byte	0                               #   On action: cleanup
	.word	.Ltmp47-.Lfunc_begin0           # >> Call Site 20 <<
	.word	.Ltmp48-.Ltmp47                 #   Call between .Ltmp47 and .Ltmp48
	.word	.Ltmp49-.Lfunc_begin0           #     jumps to .Ltmp49
	.byte	0                               #   On action: cleanup
	.word	.Ltmp50-.Lfunc_begin0           # >> Call Site 21 <<
	.word	.Ltmp53-.Ltmp50                 #   Call between .Ltmp50 and .Ltmp53
	.word	.Ltmp54-.Lfunc_begin0           #     jumps to .Ltmp54
	.byte	0                               #   On action: cleanup
	.word	.Ltmp55-.Lfunc_begin0           # >> Call Site 22 <<
	.word	.Ltmp56-.Ltmp55                 #   Call between .Ltmp55 and .Ltmp56
	.word	.Ltmp57-.Lfunc_begin0           #     jumps to .Ltmp57
	.byte	5                               #   On action: 3
	.word	.Ltmp58-.Lfunc_begin0           # >> Call Site 23 <<
	.word	.Ltmp59-.Ltmp58                 #   Call between .Ltmp58 and .Ltmp59
	.word	.Ltmp60-.Lfunc_begin0           #     jumps to .Ltmp60
	.byte	5                               #   On action: 3
	.word	.Ltmp61-.Lfunc_begin0           # >> Call Site 24 <<
	.word	.Ltmp62-.Ltmp61                 #   Call between .Ltmp61 and .Ltmp62
	.word	.Ltmp63-.Lfunc_begin0           #     jumps to .Ltmp63
	.byte	5                               #   On action: 3
	.word	.Ltmp78-.Lfunc_begin0           # >> Call Site 25 <<
	.word	.Ltmp79-.Ltmp78                 #   Call between .Ltmp78 and .Ltmp79
	.word	.Ltmp80-.Lfunc_begin0           #     jumps to .Ltmp80
	.byte	0                               #   On action: cleanup
	.word	.Ltmp81-.Lfunc_begin0           # >> Call Site 26 <<
	.word	.Ltmp82-.Ltmp81                 #   Call between .Ltmp81 and .Ltmp82
	.word	.Ltmp83-.Lfunc_begin0           #     jumps to .Ltmp83
	.byte	0                               #   On action: cleanup
	.word	.Ltmp572-.Lfunc_begin0          # >> Call Site 27 <<
	.word	.Ltmp91-.Ltmp572                #   Call between .Ltmp572 and .Ltmp91
	.word	.Ltmp574-.Lfunc_begin0          #     jumps to .Ltmp574
	.byte	0                               #   On action: cleanup
	.word	.Ltmp92-.Lfunc_begin0           # >> Call Site 28 <<
	.word	.Ltmp95-.Ltmp92                 #   Call between .Ltmp92 and .Ltmp95
	.word	.Ltmp96-.Lfunc_begin0           #     jumps to .Ltmp96
	.byte	0                               #   On action: cleanup
	.word	.Ltmp97-.Lfunc_begin0           # >> Call Site 29 <<
	.word	.Ltmp98-.Ltmp97                 #   Call between .Ltmp97 and .Ltmp98
	.word	.Ltmp99-.Lfunc_begin0           #     jumps to .Ltmp99
	.byte	0                               #   On action: cleanup
	.word	.Ltmp100-.Lfunc_begin0          # >> Call Site 30 <<
	.word	.Ltmp113-.Ltmp100               #   Call between .Ltmp100 and .Ltmp113
	.word	.Ltmp114-.Lfunc_begin0          #     jumps to .Ltmp114
	.byte	0                               #   On action: cleanup
	.word	.Ltmp115-.Lfunc_begin0          # >> Call Site 31 <<
	.word	.Ltmp120-.Ltmp115               #   Call between .Ltmp115 and .Ltmp120
	.word	.Ltmp121-.Lfunc_begin0          #     jumps to .Ltmp121
	.byte	0                               #   On action: cleanup
	.word	.Ltmp122-.Lfunc_begin0          # >> Call Site 32 <<
	.word	.Ltmp127-.Ltmp122               #   Call between .Ltmp122 and .Ltmp127
	.word	.Ltmp128-.Lfunc_begin0          #     jumps to .Ltmp128
	.byte	0                               #   On action: cleanup
	.word	.Ltmp129-.Lfunc_begin0          # >> Call Site 33 <<
	.word	.Ltmp134-.Ltmp129               #   Call between .Ltmp129 and .Ltmp134
	.word	.Ltmp135-.Lfunc_begin0          #     jumps to .Ltmp135
	.byte	0                               #   On action: cleanup
	.word	.Ltmp136-.Lfunc_begin0          # >> Call Site 34 <<
	.word	.Ltmp137-.Ltmp136               #   Call between .Ltmp136 and .Ltmp137
	.word	.Ltmp142-.Lfunc_begin0          #     jumps to .Ltmp142
	.byte	0                               #   On action: cleanup
	.word	.Ltmp137-.Lfunc_begin0          # >> Call Site 35 <<
	.word	.Ltmp138-.Ltmp137               #   Call between .Ltmp137 and .Ltmp138
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp138-.Lfunc_begin0          # >> Call Site 36 <<
	.word	.Ltmp141-.Ltmp138               #   Call between .Ltmp138 and .Ltmp141
	.word	.Ltmp142-.Lfunc_begin0          #     jumps to .Ltmp142
	.byte	0                               #   On action: cleanup
	.word	.Ltmp143-.Lfunc_begin0          # >> Call Site 37 <<
	.word	.Ltmp148-.Ltmp143               #   Call between .Ltmp143 and .Ltmp148
	.word	.Ltmp149-.Lfunc_begin0          #     jumps to .Ltmp149
	.byte	0                               #   On action: cleanup
	.word	.Ltmp150-.Lfunc_begin0          # >> Call Site 38 <<
	.word	.Ltmp151-.Ltmp150               #   Call between .Ltmp150 and .Ltmp151
	.word	.Ltmp152-.Lfunc_begin0          #     jumps to .Ltmp152
	.byte	0                               #   On action: cleanup
	.word	.Ltmp153-.Lfunc_begin0          # >> Call Site 39 <<
	.word	.Ltmp156-.Ltmp153               #   Call between .Ltmp153 and .Ltmp156
	.word	.Ltmp157-.Lfunc_begin0          #     jumps to .Ltmp157
	.byte	0                               #   On action: cleanup
	.word	.Ltmp158-.Lfunc_begin0          # >> Call Site 40 <<
	.word	.Ltmp165-.Ltmp158               #   Call between .Ltmp158 and .Ltmp165
	.word	.Ltmp237-.Lfunc_begin0          #     jumps to .Ltmp237
	.byte	0                               #   On action: cleanup
	.word	.Ltmp166-.Lfunc_begin0          # >> Call Site 41 <<
	.word	.Ltmp167-.Ltmp166               #   Call between .Ltmp166 and .Ltmp167
	.word	.Ltmp168-.Lfunc_begin0          #     jumps to .Ltmp168
	.byte	0                               #   On action: cleanup
	.word	.Ltmp169-.Lfunc_begin0          # >> Call Site 42 <<
	.word	.Ltmp170-.Ltmp169               #   Call between .Ltmp169 and .Ltmp170
	.word	.Ltmp171-.Lfunc_begin0          #     jumps to .Ltmp171
	.byte	0                               #   On action: cleanup
	.word	.Ltmp172-.Lfunc_begin0          # >> Call Site 43 <<
	.word	.Ltmp175-.Ltmp172               #   Call between .Ltmp172 and .Ltmp175
	.word	.Ltmp176-.Lfunc_begin0          #     jumps to .Ltmp176
	.byte	0                               #   On action: cleanup
	.word	.Ltmp177-.Lfunc_begin0          # >> Call Site 44 <<
	.word	.Ltmp178-.Ltmp177               #   Call between .Ltmp177 and .Ltmp178
	.word	.Ltmp179-.Lfunc_begin0          #     jumps to .Ltmp179
	.byte	0                               #   On action: cleanup
	.word	.Ltmp180-.Lfunc_begin0          # >> Call Site 45 <<
	.word	.Ltmp181-.Ltmp180               #   Call between .Ltmp180 and .Ltmp181
	.word	.Ltmp182-.Lfunc_begin0          #     jumps to .Ltmp182
	.byte	0                               #   On action: cleanup
	.word	.Ltmp183-.Lfunc_begin0          # >> Call Site 46 <<
	.word	.Ltmp188-.Ltmp183               #   Call between .Ltmp183 and .Ltmp188
	.word	.Ltmp189-.Lfunc_begin0          #     jumps to .Ltmp189
	.byte	0                               #   On action: cleanup
	.word	.Ltmp190-.Lfunc_begin0          # >> Call Site 47 <<
	.word	.Ltmp193-.Ltmp190               #   Call between .Ltmp190 and .Ltmp193
	.word	.Ltmp194-.Lfunc_begin0          #     jumps to .Ltmp194
	.byte	0                               #   On action: cleanup
	.word	.Ltmp195-.Lfunc_begin0          # >> Call Site 48 <<
	.word	.Ltmp200-.Ltmp195               #   Call between .Ltmp195 and .Ltmp200
	.word	.Ltmp201-.Lfunc_begin0          #     jumps to .Ltmp201
	.byte	0                               #   On action: cleanup
	.word	.Ltmp202-.Lfunc_begin0          # >> Call Site 49 <<
	.word	.Ltmp205-.Ltmp202               #   Call between .Ltmp202 and .Ltmp205
	.word	.Ltmp237-.Lfunc_begin0          #     jumps to .Ltmp237
	.byte	0                               #   On action: cleanup
	.word	.Ltmp206-.Lfunc_begin0          # >> Call Site 50 <<
	.word	.Ltmp207-.Ltmp206               #   Call between .Ltmp206 and .Ltmp207
	.word	.Ltmp208-.Lfunc_begin0          #     jumps to .Ltmp208
	.byte	0                               #   On action: cleanup
	.word	.Ltmp209-.Lfunc_begin0          # >> Call Site 51 <<
	.word	.Ltmp212-.Ltmp209               #   Call between .Ltmp209 and .Ltmp212
	.word	.Ltmp213-.Lfunc_begin0          #     jumps to .Ltmp213
	.byte	0                               #   On action: cleanup
	.word	.Ltmp214-.Lfunc_begin0          # >> Call Site 52 <<
	.word	.Ltmp217-.Ltmp214               #   Call between .Ltmp214 and .Ltmp217
	.word	.Ltmp218-.Lfunc_begin0          #     jumps to .Ltmp218
	.byte	0                               #   On action: cleanup
	.word	.Ltmp219-.Lfunc_begin0          # >> Call Site 53 <<
	.word	.Ltmp220-.Ltmp219               #   Call between .Ltmp219 and .Ltmp220
	.word	.Ltmp221-.Lfunc_begin0          #     jumps to .Ltmp221
	.byte	0                               #   On action: cleanup
	.word	.Ltmp222-.Lfunc_begin0          # >> Call Site 54 <<
	.word	.Ltmp229-.Ltmp222               #   Call between .Ltmp222 and .Ltmp229
	.word	.Ltmp230-.Lfunc_begin0          #     jumps to .Ltmp230
	.byte	0                               #   On action: cleanup
	.word	.Ltmp231-.Lfunc_begin0          # >> Call Site 55 <<
	.word	.Ltmp236-.Ltmp231               #   Call between .Ltmp231 and .Ltmp236
	.word	.Ltmp237-.Lfunc_begin0          #     jumps to .Ltmp237
	.byte	0                               #   On action: cleanup
	.word	.Ltmp238-.Lfunc_begin0          # >> Call Site 56 <<
	.word	.Ltmp239-.Ltmp238               #   Call between .Ltmp238 and .Ltmp239
	.word	.Ltmp240-.Lfunc_begin0          #     jumps to .Ltmp240
	.byte	7                               #   On action: 4
	.word	.Ltmp239-.Lfunc_begin0          # >> Call Site 57 <<
	.word	.Ltmp241-.Ltmp239               #   Call between .Ltmp239 and .Ltmp241
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp241-.Lfunc_begin0          # >> Call Site 58 <<
	.word	.Ltmp244-.Ltmp241               #   Call between .Ltmp241 and .Ltmp244
	.word	.Ltmp245-.Lfunc_begin0          #     jumps to .Ltmp245
	.byte	0                               #   On action: cleanup
	.word	.Ltmp248-.Lfunc_begin0          # >> Call Site 59 <<
	.word	.Ltmp249-.Ltmp248               #   Call between .Ltmp248 and .Ltmp249
	.word	.Ltmp250-.Lfunc_begin0          #     jumps to .Ltmp250
	.byte	0                               #   On action: cleanup
	.word	.Ltmp251-.Lfunc_begin0          # >> Call Site 60 <<
	.word	.Ltmp252-.Ltmp251               #   Call between .Ltmp251 and .Ltmp252
	.word	.Ltmp253-.Lfunc_begin0          #     jumps to .Ltmp253
	.byte	0                               #   On action: cleanup
	.word	.Ltmp254-.Lfunc_begin0          # >> Call Site 61 <<
	.word	.Ltmp255-.Ltmp254               #   Call between .Ltmp254 and .Ltmp255
	.word	.Ltmp256-.Lfunc_begin0          #     jumps to .Ltmp256
	.byte	0                               #   On action: cleanup
	.word	.Ltmp257-.Lfunc_begin0          # >> Call Site 62 <<
	.word	.Ltmp258-.Ltmp257               #   Call between .Ltmp257 and .Ltmp258
	.word	.Ltmp259-.Lfunc_begin0          #     jumps to .Ltmp259
	.byte	0                               #   On action: cleanup
	.word	.Ltmp260-.Lfunc_begin0          # >> Call Site 63 <<
	.word	.Ltmp261-.Ltmp260               #   Call between .Ltmp260 and .Ltmp261
	.word	.Ltmp262-.Lfunc_begin0          #     jumps to .Ltmp262
	.byte	0                               #   On action: cleanup
	.word	.Ltmp263-.Lfunc_begin0          # >> Call Site 64 <<
	.word	.Ltmp264-.Ltmp263               #   Call between .Ltmp263 and .Ltmp264
	.word	.Ltmp265-.Lfunc_begin0          #     jumps to .Ltmp265
	.byte	0                               #   On action: cleanup
	.word	.Ltmp266-.Lfunc_begin0          # >> Call Site 65 <<
	.word	.Ltmp269-.Ltmp266               #   Call between .Ltmp266 and .Ltmp269
	.word	.Ltmp270-.Lfunc_begin0          #     jumps to .Ltmp270
	.byte	0                               #   On action: cleanup
	.word	.Ltmp271-.Lfunc_begin0          # >> Call Site 66 <<
	.word	.Ltmp274-.Ltmp271               #   Call between .Ltmp271 and .Ltmp274
	.word	.Ltmp275-.Lfunc_begin0          #     jumps to .Ltmp275
	.byte	0                               #   On action: cleanup
	.word	.Ltmp276-.Lfunc_begin0          # >> Call Site 67 <<
	.word	.Ltmp279-.Ltmp276               #   Call between .Ltmp276 and .Ltmp279
	.word	.Ltmp280-.Lfunc_begin0          #     jumps to .Ltmp280
	.byte	0                               #   On action: cleanup
	.word	.Ltmp281-.Lfunc_begin0          # >> Call Site 68 <<
	.word	.Ltmp282-.Ltmp281               #   Call between .Ltmp281 and .Ltmp282
	.word	.Ltmp283-.Lfunc_begin0          #     jumps to .Ltmp283
	.byte	0                               #   On action: cleanup
	.word	.Ltmp284-.Lfunc_begin0          # >> Call Site 69 <<
	.word	.Ltmp287-.Ltmp284               #   Call between .Ltmp284 and .Ltmp287
	.word	.Ltmp290-.Lfunc_begin0          #     jumps to .Ltmp290
	.byte	0                               #   On action: cleanup
	.word	.Ltmp287-.Lfunc_begin0          # >> Call Site 70 <<
	.word	.Ltmp288-.Ltmp287               #   Call between .Ltmp287 and .Ltmp288
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp288-.Lfunc_begin0          # >> Call Site 71 <<
	.word	.Ltmp289-.Ltmp288               #   Call between .Ltmp288 and .Ltmp289
	.word	.Ltmp290-.Lfunc_begin0          #     jumps to .Ltmp290
	.byte	0                               #   On action: cleanup
	.word	.Ltmp291-.Lfunc_begin0          # >> Call Site 72 <<
	.word	.Ltmp294-.Ltmp291               #   Call between .Ltmp291 and .Ltmp294
	.word	.Ltmp295-.Lfunc_begin0          #     jumps to .Ltmp295
	.byte	0                               #   On action: cleanup
	.word	.Ltmp294-.Lfunc_begin0          # >> Call Site 73 <<
	.word	.Ltmp296-.Ltmp294               #   Call between .Ltmp294 and .Ltmp296
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp296-.Lfunc_begin0          # >> Call Site 74 <<
	.word	.Ltmp297-.Ltmp296               #   Call between .Ltmp296 and .Ltmp297
	.word	.Ltmp298-.Lfunc_begin0          #     jumps to .Ltmp298
	.byte	9                               #   On action: 5
	.word	.Ltmp299-.Lfunc_begin0          # >> Call Site 75 <<
	.word	.Ltmp300-.Ltmp299               #   Call between .Ltmp299 and .Ltmp300
	.word	.Ltmp301-.Lfunc_begin0          #     jumps to .Ltmp301
	.byte	9                               #   On action: 5
	.word	.Ltmp300-.Lfunc_begin0          # >> Call Site 76 <<
	.word	.Ltmp302-.Ltmp300               #   Call between .Ltmp300 and .Ltmp302
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp302-.Lfunc_begin0          # >> Call Site 77 <<
	.word	.Ltmp305-.Ltmp302               #   Call between .Ltmp302 and .Ltmp305
	.word	.Ltmp306-.Lfunc_begin0          #     jumps to .Ltmp306
	.byte	0                               #   On action: cleanup
	.word	.Ltmp309-.Lfunc_begin0          # >> Call Site 78 <<
	.word	.Ltmp310-.Ltmp309               #   Call between .Ltmp309 and .Ltmp310
	.word	.Ltmp311-.Lfunc_begin0          #     jumps to .Ltmp311
	.byte	0                               #   On action: cleanup
	.word	.Ltmp312-.Lfunc_begin0          # >> Call Site 79 <<
	.word	.Ltmp313-.Ltmp312               #   Call between .Ltmp312 and .Ltmp313
	.word	.Ltmp314-.Lfunc_begin0          #     jumps to .Ltmp314
	.byte	11                              #   On action: 6
	.word	.Ltmp315-.Lfunc_begin0          # >> Call Site 80 <<
	.word	.Ltmp318-.Ltmp315               #   Call between .Ltmp315 and .Ltmp318
	.word	.Ltmp319-.Lfunc_begin0          #     jumps to .Ltmp319
	.byte	11                              #   On action: 6
	.word	.Ltmp318-.Lfunc_begin0          # >> Call Site 81 <<
	.word	.Ltmp320-.Ltmp318               #   Call between .Ltmp318 and .Ltmp320
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp320-.Lfunc_begin0          # >> Call Site 82 <<
	.word	.Ltmp321-.Ltmp320               #   Call between .Ltmp320 and .Ltmp321
	.word	.Ltmp322-.Lfunc_begin0          #     jumps to .Ltmp322
	.byte	0                               #   On action: cleanup
	.word	.Ltmp325-.Lfunc_begin0          # >> Call Site 83 <<
	.word	.Ltmp326-.Ltmp325               #   Call between .Ltmp325 and .Ltmp326
	.word	.Ltmp327-.Lfunc_begin0          #     jumps to .Ltmp327
	.byte	0                               #   On action: cleanup
	.word	.Ltmp328-.Lfunc_begin0          # >> Call Site 84 <<
	.word	.Ltmp329-.Ltmp328               #   Call between .Ltmp328 and .Ltmp329
	.word	.Ltmp330-.Lfunc_begin0          #     jumps to .Ltmp330
	.byte	0                               #   On action: cleanup
	.word	.Ltmp331-.Lfunc_begin0          # >> Call Site 85 <<
	.word	.Ltmp332-.Ltmp331               #   Call between .Ltmp331 and .Ltmp332
	.word	.Ltmp333-.Lfunc_begin0          #     jumps to .Ltmp333
	.byte	0                               #   On action: cleanup
	.word	.Ltmp334-.Lfunc_begin0          # >> Call Site 86 <<
	.word	.Ltmp335-.Ltmp334               #   Call between .Ltmp334 and .Ltmp335
	.word	.Ltmp336-.Lfunc_begin0          #     jumps to .Ltmp336
	.byte	0                               #   On action: cleanup
	.word	.Ltmp337-.Lfunc_begin0          # >> Call Site 87 <<
	.word	.Ltmp338-.Ltmp337               #   Call between .Ltmp337 and .Ltmp338
	.word	.Ltmp339-.Lfunc_begin0          #     jumps to .Ltmp339
	.byte	0                               #   On action: cleanup
	.word	.Ltmp340-.Lfunc_begin0          # >> Call Site 88 <<
	.word	.Ltmp343-.Ltmp340               #   Call between .Ltmp340 and .Ltmp343
	.word	.Ltmp344-.Lfunc_begin0          #     jumps to .Ltmp344
	.byte	0                               #   On action: cleanup
	.word	.Ltmp345-.Lfunc_begin0          # >> Call Site 89 <<
	.word	.Ltmp348-.Ltmp345               #   Call between .Ltmp345 and .Ltmp348
	.word	.Ltmp349-.Lfunc_begin0          #     jumps to .Ltmp349
	.byte	0                               #   On action: cleanup
	.word	.Ltmp350-.Lfunc_begin0          # >> Call Site 90 <<
	.word	.Ltmp351-.Ltmp350               #   Call between .Ltmp350 and .Ltmp351
	.word	.Ltmp352-.Lfunc_begin0          #     jumps to .Ltmp352
	.byte	13                              #   On action: 7
	.word	.Ltmp351-.Lfunc_begin0          # >> Call Site 91 <<
	.word	.Ltmp353-.Ltmp351               #   Call between .Ltmp351 and .Ltmp353
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp353-.Lfunc_begin0          # >> Call Site 92 <<
	.word	.Ltmp356-.Ltmp353               #   Call between .Ltmp353 and .Ltmp356
	.word	.Ltmp357-.Lfunc_begin0          #     jumps to .Ltmp357
	.byte	0                               #   On action: cleanup
	.word	.Ltmp360-.Lfunc_begin0          # >> Call Site 93 <<
	.word	.Ltmp361-.Ltmp360               #   Call between .Ltmp360 and .Ltmp361
	.word	.Ltmp362-.Lfunc_begin0          #     jumps to .Ltmp362
	.byte	0                               #   On action: cleanup
	.word	.Ltmp363-.Lfunc_begin0          # >> Call Site 94 <<
	.word	.Ltmp364-.Ltmp363               #   Call between .Ltmp363 and .Ltmp364
	.word	.Ltmp365-.Lfunc_begin0          #     jumps to .Ltmp365
	.byte	15                              #   On action: 8
	.word	.Ltmp364-.Lfunc_begin0          # >> Call Site 95 <<
	.word	.Ltmp366-.Ltmp364               #   Call between .Ltmp364 and .Ltmp366
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp366-.Lfunc_begin0          # >> Call Site 96 <<
	.word	.Ltmp369-.Ltmp366               #   Call between .Ltmp366 and .Ltmp369
	.word	.Ltmp370-.Lfunc_begin0          #     jumps to .Ltmp370
	.byte	0                               #   On action: cleanup
	.word	.Ltmp373-.Lfunc_begin0          # >> Call Site 97 <<
	.word	.Ltmp374-.Ltmp373               #   Call between .Ltmp373 and .Ltmp374
	.word	.Ltmp375-.Lfunc_begin0          #     jumps to .Ltmp375
	.byte	0                               #   On action: cleanup
	.word	.Ltmp376-.Lfunc_begin0          # >> Call Site 98 <<
	.word	.Ltmp377-.Ltmp376               #   Call between .Ltmp376 and .Ltmp377
	.word	.Ltmp378-.Lfunc_begin0          #     jumps to .Ltmp378
	.byte	0                               #   On action: cleanup
	.word	.Ltmp379-.Lfunc_begin0          # >> Call Site 99 <<
	.word	.Ltmp380-.Ltmp379               #   Call between .Ltmp379 and .Ltmp380
	.word	.Ltmp381-.Lfunc_begin0          #     jumps to .Ltmp381
	.byte	17                              #   On action: 9
	.word	.Ltmp380-.Lfunc_begin0          # >> Call Site 100 <<
	.word	.Ltmp382-.Ltmp380               #   Call between .Ltmp380 and .Ltmp382
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp382-.Lfunc_begin0          # >> Call Site 101 <<
	.word	.Ltmp385-.Ltmp382               #   Call between .Ltmp382 and .Ltmp385
	.word	.Ltmp386-.Lfunc_begin0          #     jumps to .Ltmp386
	.byte	0                               #   On action: cleanup
	.word	.Ltmp389-.Lfunc_begin0          # >> Call Site 102 <<
	.word	.Ltmp390-.Ltmp389               #   Call between .Ltmp389 and .Ltmp390
	.word	.Ltmp391-.Lfunc_begin0          #     jumps to .Ltmp391
	.byte	0                               #   On action: cleanup
	.word	.Ltmp392-.Lfunc_begin0          # >> Call Site 103 <<
	.word	.Ltmp393-.Ltmp392               #   Call between .Ltmp392 and .Ltmp393
	.word	.Ltmp394-.Lfunc_begin0          #     jumps to .Ltmp394
	.byte	19                              #   On action: 10
	.word	.Ltmp393-.Lfunc_begin0          # >> Call Site 104 <<
	.word	.Ltmp395-.Ltmp393               #   Call between .Ltmp393 and .Ltmp395
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp395-.Lfunc_begin0          # >> Call Site 105 <<
	.word	.Ltmp398-.Ltmp395               #   Call between .Ltmp395 and .Ltmp398
	.word	.Ltmp399-.Lfunc_begin0          #     jumps to .Ltmp399
	.byte	0                               #   On action: cleanup
	.word	.Ltmp402-.Lfunc_begin0          # >> Call Site 106 <<
	.word	.Ltmp403-.Ltmp402               #   Call between .Ltmp402 and .Ltmp403
	.word	.Ltmp404-.Lfunc_begin0          #     jumps to .Ltmp404
	.byte	0                               #   On action: cleanup
	.word	.Ltmp405-.Lfunc_begin0          # >> Call Site 107 <<
	.word	.Ltmp406-.Ltmp405               #   Call between .Ltmp405 and .Ltmp406
	.word	.Ltmp407-.Lfunc_begin0          #     jumps to .Ltmp407
	.byte	21                              #   On action: 11
	.word	.Ltmp406-.Lfunc_begin0          # >> Call Site 108 <<
	.word	.Ltmp408-.Ltmp406               #   Call between .Ltmp406 and .Ltmp408
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp408-.Lfunc_begin0          # >> Call Site 109 <<
	.word	.Ltmp411-.Ltmp408               #   Call between .Ltmp408 and .Ltmp411
	.word	.Ltmp412-.Lfunc_begin0          #     jumps to .Ltmp412
	.byte	0                               #   On action: cleanup
	.word	.Ltmp415-.Lfunc_begin0          # >> Call Site 110 <<
	.word	.Ltmp416-.Ltmp415               #   Call between .Ltmp415 and .Ltmp416
	.word	.Ltmp417-.Lfunc_begin0          #     jumps to .Ltmp417
	.byte	0                               #   On action: cleanup
	.word	.Ltmp418-.Lfunc_begin0          # >> Call Site 111 <<
	.word	.Ltmp421-.Ltmp418               #   Call between .Ltmp418 and .Ltmp421
	.word	.Ltmp422-.Lfunc_begin0          #     jumps to .Ltmp422
	.byte	0                               #   On action: cleanup
	.word	.Ltmp423-.Lfunc_begin0          # >> Call Site 112 <<
	.word	.Ltmp428-.Ltmp423               #   Call between .Ltmp423 and .Ltmp428
	.word	.Ltmp429-.Lfunc_begin0          #     jumps to .Ltmp429
	.byte	0                               #   On action: cleanup
	.word	.Ltmp430-.Lfunc_begin0          # >> Call Site 113 <<
	.word	.Ltmp431-.Ltmp430               #   Call between .Ltmp430 and .Ltmp431
	.word	.Ltmp432-.Lfunc_begin0          #     jumps to .Ltmp432
	.byte	23                              #   On action: 12
	.word	.Ltmp433-.Lfunc_begin0          # >> Call Site 114 <<
	.word	.Ltmp436-.Ltmp433               #   Call between .Ltmp433 and .Ltmp436
	.word	.Ltmp437-.Lfunc_begin0          #     jumps to .Ltmp437
	.byte	23                              #   On action: 12
	.word	.Ltmp438-.Lfunc_begin0          # >> Call Site 115 <<
	.word	.Ltmp439-.Ltmp438               #   Call between .Ltmp438 and .Ltmp439
	.word	.Ltmp440-.Lfunc_begin0          #     jumps to .Ltmp440
	.byte	23                              #   On action: 12
	.word	.Ltmp441-.Lfunc_begin0          # >> Call Site 116 <<
	.word	.Ltmp444-.Ltmp441               #   Call between .Ltmp441 and .Ltmp444
	.word	.Ltmp445-.Lfunc_begin0          #     jumps to .Ltmp445
	.byte	23                              #   On action: 12
	.word	.Ltmp446-.Lfunc_begin0          # >> Call Site 117 <<
	.word	.Ltmp447-.Ltmp446               #   Call between .Ltmp446 and .Ltmp447
	.word	.Ltmp448-.Lfunc_begin0          #     jumps to .Ltmp448
	.byte	23                              #   On action: 12
	.word	.Ltmp449-.Lfunc_begin0          # >> Call Site 118 <<
	.word	.Ltmp452-.Ltmp449               #   Call between .Ltmp449 and .Ltmp452
	.word	.Ltmp453-.Lfunc_begin0          #     jumps to .Ltmp453
	.byte	23                              #   On action: 12
	.word	.Ltmp454-.Lfunc_begin0          # >> Call Site 119 <<
	.word	.Ltmp455-.Ltmp454               #   Call between .Ltmp454 and .Ltmp455
	.word	.Ltmp456-.Lfunc_begin0          #     jumps to .Ltmp456
	.byte	23                              #   On action: 12
	.word	.Ltmp457-.Lfunc_begin0          # >> Call Site 120 <<
	.word	.Ltmp460-.Ltmp457               #   Call between .Ltmp457 and .Ltmp460
	.word	.Ltmp461-.Lfunc_begin0          #     jumps to .Ltmp461
	.byte	23                              #   On action: 12
	.word	.Ltmp462-.Lfunc_begin0          # >> Call Site 121 <<
	.word	.Ltmp463-.Ltmp462               #   Call between .Ltmp462 and .Ltmp463
	.word	.Ltmp464-.Lfunc_begin0          #     jumps to .Ltmp464
	.byte	23                              #   On action: 12
	.word	.Ltmp465-.Lfunc_begin0          # >> Call Site 122 <<
	.word	.Ltmp466-.Ltmp465               #   Call between .Ltmp465 and .Ltmp466
	.word	.Ltmp467-.Lfunc_begin0          #     jumps to .Ltmp467
	.byte	23                              #   On action: 12
	.word	.Ltmp466-.Lfunc_begin0          # >> Call Site 123 <<
	.word	.Ltmp468-.Ltmp466               #   Call between .Ltmp466 and .Ltmp468
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp468-.Lfunc_begin0          # >> Call Site 124 <<
	.word	.Ltmp471-.Ltmp468               #   Call between .Ltmp468 and .Ltmp471
	.word	.Ltmp472-.Lfunc_begin0          #     jumps to .Ltmp472
	.byte	0                               #   On action: cleanup
	.word	.Ltmp475-.Lfunc_begin0          # >> Call Site 125 <<
	.word	.Ltmp476-.Ltmp475               #   Call between .Ltmp475 and .Ltmp476
	.word	.Ltmp477-.Lfunc_begin0          #     jumps to .Ltmp477
	.byte	0                               #   On action: cleanup
	.word	.Ltmp478-.Lfunc_begin0          # >> Call Site 126 <<
	.word	.Ltmp479-.Ltmp478               #   Call between .Ltmp478 and .Ltmp479
	.word	.Ltmp480-.Lfunc_begin0          #     jumps to .Ltmp480
	.byte	25                              #   On action: 13
	.word	.Ltmp481-.Lfunc_begin0          # >> Call Site 127 <<
	.word	.Ltmp482-.Ltmp481               #   Call between .Ltmp481 and .Ltmp482
	.word	.Ltmp483-.Lfunc_begin0          #     jumps to .Ltmp483
	.byte	25                              #   On action: 13
	.word	.Ltmp482-.Lfunc_begin0          # >> Call Site 128 <<
	.word	.Ltmp484-.Ltmp482               #   Call between .Ltmp482 and .Ltmp484
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp484-.Lfunc_begin0          # >> Call Site 129 <<
	.word	.Ltmp487-.Ltmp484               #   Call between .Ltmp484 and .Ltmp487
	.word	.Ltmp488-.Lfunc_begin0          #     jumps to .Ltmp488
	.byte	0                               #   On action: cleanup
	.word	.Ltmp491-.Lfunc_begin0          # >> Call Site 130 <<
	.word	.Ltmp492-.Ltmp491               #   Call between .Ltmp491 and .Ltmp492
	.word	.Ltmp493-.Lfunc_begin0          #     jumps to .Ltmp493
	.byte	0                               #   On action: cleanup
	.word	.Ltmp494-.Lfunc_begin0          # >> Call Site 131 <<
	.word	.Ltmp495-.Ltmp494               #   Call between .Ltmp494 and .Ltmp495
	.word	.Ltmp496-.Lfunc_begin0          #     jumps to .Ltmp496
	.byte	0                               #   On action: cleanup
	.word	.Ltmp497-.Lfunc_begin0          # >> Call Site 132 <<
	.word	.Ltmp498-.Ltmp497               #   Call between .Ltmp497 and .Ltmp498
	.word	.Ltmp499-.Lfunc_begin0          #     jumps to .Ltmp499
	.byte	0                               #   On action: cleanup
	.word	.Ltmp500-.Lfunc_begin0          # >> Call Site 133 <<
	.word	.Ltmp501-.Ltmp500               #   Call between .Ltmp500 and .Ltmp501
	.word	.Ltmp502-.Lfunc_begin0          #     jumps to .Ltmp502
	.byte	0                               #   On action: cleanup
	.word	.Ltmp503-.Lfunc_begin0          # >> Call Site 134 <<
	.word	.Ltmp504-.Ltmp503               #   Call between .Ltmp503 and .Ltmp504
	.word	.Ltmp505-.Lfunc_begin0          #     jumps to .Ltmp505
	.byte	0                               #   On action: cleanup
	.word	.Ltmp506-.Lfunc_begin0          # >> Call Site 135 <<
	.word	.Ltmp507-.Ltmp506               #   Call between .Ltmp506 and .Ltmp507
	.word	.Ltmp508-.Lfunc_begin0          #     jumps to .Ltmp508
	.byte	0                               #   On action: cleanup
	.word	.Ltmp509-.Lfunc_begin0          # >> Call Site 136 <<
	.word	.Ltmp512-.Ltmp509               #   Call between .Ltmp509 and .Ltmp512
	.word	.Ltmp513-.Lfunc_begin0          #     jumps to .Ltmp513
	.byte	0                               #   On action: cleanup
	.word	.Ltmp514-.Lfunc_begin0          # >> Call Site 137 <<
	.word	.Ltmp515-.Ltmp514               #   Call between .Ltmp514 and .Ltmp515
	.word	.Ltmp516-.Lfunc_begin0          #     jumps to .Ltmp516
	.byte	0                               #   On action: cleanup
	.word	.Ltmp517-.Lfunc_begin0          # >> Call Site 138 <<
	.word	.Ltmp518-.Ltmp517               #   Call between .Ltmp517 and .Ltmp518
	.word	.Ltmp519-.Lfunc_begin0          #     jumps to .Ltmp519
	.byte	25                              #   On action: 13
	.word	.Ltmp518-.Lfunc_begin0          # >> Call Site 139 <<
	.word	.Ltmp520-.Ltmp518               #   Call between .Ltmp518 and .Ltmp520
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp520-.Lfunc_begin0          # >> Call Site 140 <<
	.word	.Ltmp523-.Ltmp520               #   Call between .Ltmp520 and .Ltmp523
	.word	.Ltmp524-.Lfunc_begin0          #     jumps to .Ltmp524
	.byte	0                               #   On action: cleanup
	.word	.Ltmp527-.Lfunc_begin0          # >> Call Site 141 <<
	.word	.Ltmp528-.Ltmp527               #   Call between .Ltmp527 and .Ltmp528
	.word	.Ltmp529-.Lfunc_begin0          #     jumps to .Ltmp529
	.byte	0                               #   On action: cleanup
	.word	.Ltmp530-.Lfunc_begin0          # >> Call Site 142 <<
	.word	.Ltmp531-.Ltmp530               #   Call between .Ltmp530 and .Ltmp531
	.word	.Ltmp532-.Lfunc_begin0          #     jumps to .Ltmp532
	.byte	27                              #   On action: 14
	.word	.Ltmp531-.Lfunc_begin0          # >> Call Site 143 <<
	.word	.Ltmp533-.Ltmp531               #   Call between .Ltmp531 and .Ltmp533
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp533-.Lfunc_begin0          # >> Call Site 144 <<
	.word	.Ltmp536-.Ltmp533               #   Call between .Ltmp533 and .Ltmp536
	.word	.Ltmp537-.Lfunc_begin0          #     jumps to .Ltmp537
	.byte	0                               #   On action: cleanup
	.word	.Ltmp540-.Lfunc_begin0          # >> Call Site 145 <<
	.word	.Ltmp541-.Ltmp540               #   Call between .Ltmp540 and .Ltmp541
	.word	.Ltmp542-.Lfunc_begin0          #     jumps to .Ltmp542
	.byte	0                               #   On action: cleanup
	.word	.Ltmp543-.Lfunc_begin0          # >> Call Site 146 <<
	.word	.Ltmp544-.Ltmp543               #   Call between .Ltmp543 and .Ltmp544
	.word	.Ltmp545-.Lfunc_begin0          #     jumps to .Ltmp545
	.byte	25                              #   On action: 13
	.word	.Ltmp546-.Lfunc_begin0          # >> Call Site 147 <<
	.word	.Ltmp547-.Ltmp546               #   Call between .Ltmp546 and .Ltmp547
	.word	.Ltmp548-.Lfunc_begin0          #     jumps to .Ltmp548
	.byte	25                              #   On action: 13
	.word	.Ltmp547-.Lfunc_begin0          # >> Call Site 148 <<
	.word	.Ltmp549-.Ltmp547               #   Call between .Ltmp547 and .Ltmp549
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp549-.Lfunc_begin0          # >> Call Site 149 <<
	.word	.Ltmp552-.Ltmp549               #   Call between .Ltmp549 and .Ltmp552
	.word	.Ltmp553-.Lfunc_begin0          #     jumps to .Ltmp553
	.byte	0                               #   On action: cleanup
	.word	.Ltmp557-.Lfunc_begin0          # >> Call Site 150 <<
	.word	.Ltmp558-.Ltmp557               #   Call between .Ltmp557 and .Ltmp558
	.word	.Ltmp559-.Lfunc_begin0          #     jumps to .Ltmp559
	.byte	0                               #   On action: cleanup
	.word	.Ltmp566-.Lfunc_begin0          # >> Call Site 151 <<
	.word	.Ltmp567-.Ltmp566               #   Call between .Ltmp566 and .Ltmp567
	.word	.Ltmp568-.Lfunc_begin0          #     jumps to .Ltmp568
	.byte	29                              #   On action: 15
	.word	.Ltmp567-.Lfunc_begin0          # >> Call Site 152 <<
	.word	.Ltmp569-.Ltmp567               #   Call between .Ltmp567 and .Ltmp569
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp569-.Lfunc_begin0          # >> Call Site 153 <<
	.word	.Ltmp570-.Ltmp569               #   Call between .Ltmp569 and .Ltmp570
	.word	.Ltmp571-.Lfunc_begin0          #     jumps to .Ltmp571
	.byte	29                              #   On action: 15
	.word	.Ltmp554-.Lfunc_begin0          # >> Call Site 154 <<
	.word	.Ltmp414-.Ltmp554               #   Call between .Ltmp554 and .Ltmp414
	.word	.Ltmp556-.Lfunc_begin0          #     jumps to .Ltmp556
	.byte	29                              #   On action: 15
	.word	.Ltmp560-.Lfunc_begin0          # >> Call Site 155 <<
	.word	.Ltmp561-.Ltmp560               #   Call between .Ltmp560 and .Ltmp561
	.word	.Ltmp562-.Lfunc_begin0          #     jumps to .Ltmp562
	.byte	29                              #   On action: 15
	.word	.Ltmp400-.Lfunc_begin0          # >> Call Site 156 <<
	.word	.Ltmp359-.Ltmp400               #   Call between .Ltmp400 and .Ltmp359
	.word	.Ltmp556-.Lfunc_begin0          #     jumps to .Ltmp556
	.byte	29                              #   On action: 15
	.word	.Ltmp359-.Lfunc_begin0          # >> Call Site 157 <<
	.word	.Ltmp323-.Ltmp359               #   Call between .Ltmp359 and .Ltmp323
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp323-.Lfunc_begin0          # >> Call Site 158 <<
	.word	.Ltmp247-.Ltmp323               #   Call between .Ltmp323 and .Ltmp247
	.word	.Ltmp556-.Lfunc_begin0          #     jumps to .Ltmp556
	.byte	29                              #   On action: 15
	.word	.Ltmp563-.Lfunc_begin0          # >> Call Site 159 <<
	.word	.Ltmp564-.Ltmp563               #   Call between .Ltmp563 and .Ltmp564
	.word	.Ltmp565-.Lfunc_begin0          #     jumps to .Ltmp565
	.byte	29                              #   On action: 15
	.word	.Ltmp564-.Lfunc_begin0          # >> Call Site 160 <<
	.word	.Ltmp64-.Ltmp564                #   Call between .Ltmp564 and .Ltmp64
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp64-.Lfunc_begin0           # >> Call Site 161 <<
	.word	.Ltmp71-.Ltmp64                 #   Call between .Ltmp64 and .Ltmp71
	.word	.Ltmp72-.Lfunc_begin0           #     jumps to .Ltmp72
	.byte	0                               #   On action: cleanup
	.word	.Ltmp75-.Lfunc_begin0           # >> Call Site 162 <<
	.word	.Ltmp76-.Ltmp75                 #   Call between .Ltmp75 and .Ltmp76
	.word	.Ltmp77-.Lfunc_begin0           #     jumps to .Ltmp77
	.byte	0                               #   On action: cleanup
	.word	.Ltmp73-.Lfunc_begin0           # >> Call Site 163 <<
	.word	.Ltmp74-.Ltmp73                 #   Call between .Ltmp73 and .Ltmp74
	.word	.Ltmp556-.Lfunc_begin0          #     jumps to .Ltmp556
	.byte	29                              #   On action: 15
	.word	.Ltmp74-.Lfunc_begin0           # >> Call Site 164 <<
	.word	.Lfunc_end1-.Ltmp74             #   Call between .Ltmp74 and .Lfunc_end1
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end0:
	.byte	0                               # >> Action Record 1 <<
                                        #   Cleanup
	.byte	0                               #   No further actions
	.byte	1                               # >> Action Record 2 <<
                                        #   Catch TypeInfo 1
	.byte	125                             #   Continue to action 1
	.byte	2                               # >> Action Record 3 <<
                                        #   Catch TypeInfo 2
	.byte	123                             #   Continue to action 1
	.byte	3                               # >> Action Record 4 <<
                                        #   Catch TypeInfo 3
	.byte	121                             #   Continue to action 1
	.byte	4                               # >> Action Record 5 <<
                                        #   Catch TypeInfo 4
	.byte	119                             #   Continue to action 1
	.byte	5                               # >> Action Record 6 <<
                                        #   Catch TypeInfo 5
	.byte	117                             #   Continue to action 1
	.byte	6                               # >> Action Record 7 <<
                                        #   Catch TypeInfo 6
	.byte	115                             #   Continue to action 1
	.byte	7                               # >> Action Record 8 <<
                                        #   Catch TypeInfo 7
	.byte	113                             #   Continue to action 1
	.byte	8                               # >> Action Record 9 <<
                                        #   Catch TypeInfo 8
	.byte	111                             #   Continue to action 1
	.byte	9                               # >> Action Record 10 <<
                                        #   Catch TypeInfo 9
	.byte	109                             #   Continue to action 1
	.byte	10                              # >> Action Record 11 <<
                                        #   Catch TypeInfo 10
	.byte	107                             #   Continue to action 1
	.byte	11                              # >> Action Record 12 <<
                                        #   Catch TypeInfo 11
	.byte	105                             #   Continue to action 1
	.byte	12                              # >> Action Record 13 <<
                                        #   Catch TypeInfo 12
	.byte	103                             #   Continue to action 1
	.byte	13                              # >> Action Record 14 <<
                                        #   Catch TypeInfo 13
	.byte	101                             #   Continue to action 1
	.byte	14                              # >> Action Record 15 <<
                                        #   Catch TypeInfo 14
	.byte	0                               #   No further actions
	.p2align	2, 0x0
                                        # >> Catch TypeInfos <<
	.word	0                               # TypeInfo 14
.Ltmp886:                               # TypeInfo 13
	.word	.L_ZTISt12length_error.DW.stub-.Ltmp886
.Ltmp887:                               # TypeInfo 12
	.word	.L_ZTISt12out_of_range.DW.stub-.Ltmp887
.Ltmp888:                               # TypeInfo 11
	.word	.L_ZTISt16invalid_argument.DW.stub-.Ltmp888
.Ltmp889:                               # TypeInfo 10
	.word	.L_ZTISt17bad_function_call.DW.stub-.Ltmp889
.Ltmp890:                               # TypeInfo 9
	.word	.L_ZTISt19bad_optional_access.DW.stub-.Ltmp890
.Ltmp891:                               # TypeInfo 8
	.word	.L_ZTISt18bad_variant_access.DW.stub-.Ltmp891
.Ltmp892:                               # TypeInfo 7
	.word	.L_ZTISt12bad_any_cast.DW.stub-.Ltmp892
.Ltmp893:                               # TypeInfo 6
	.word	.L_ZTISt12bad_weak_ptr.DW.stub-.Ltmp893
.Ltmp894:                               # TypeInfo 5
	.word	.L_ZTISt12system_error.DW.stub-.Ltmp894
.Ltmp895:                               # TypeInfo 4
	.word	.L_ZTISt9exception.DW.stub-.Ltmp895
.Ltmp896:                               # TypeInfo 3
	.word	.L_ZTISt9bad_alloc.DW.stub-.Ltmp896
.Ltmp897:                               # TypeInfo 2
	.word	.L_ZTISt12future_error.DW.stub-.Ltmp897
.Ltmp898:                               # TypeInfo 1
	.word	.L_ZTIi.DW.stub-.Ltmp898
.Lttbase0:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZTW2tl,"axG",@progbits,_ZTW2tl,comdat
	.hidden	_ZTW2tl                         # -- Begin function _ZTW2tl
	.weak	_ZTW2tl
	.p2align	1
	.type	_ZTW2tl,@function
_ZTW2tl:                                # @_ZTW2tl
	.cfi_startproc
# %bb.0:
	lui	a0, %tprel_hi(__tls_guard)
	add	a0, a0, tp, %tprel_add(__tls_guard)
	lbu	a1, %tprel_lo(__tls_guard)(a0)
	beqz	a1, .LBB2_2
.LBB2_1:
	lui	a0, %tprel_hi(tl)
	add	a0, a0, tp, %tprel_add(tl)
	addi	a0, a0, %tprel_lo(tl)
	ret
.LBB2_2:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	.cfi_offset ra, -4
	li	a1, 1
	sb	a1, %tprel_lo(__tls_guard)(a0)
	lui	a0, %hi(_ZN1DD2Ev)
	addi	a0, a0, %lo(_ZN1DD2Ev)
	lui	a1, %hi(__dso_handle)
	addi	a2, a1, %lo(__dso_handle)
	lui	a1, %tprel_hi(tl)
	add	a1, a1, tp, %tprel_add(tl)
	addi	a1, a1, %tprel_lo(tl)
	call	__cxa_thread_atexit
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 16
	j	.LBB2_1
.Lfunc_end2:
	.size	_ZTW2tl, .Lfunc_end2-_ZTW2tl
	.cfi_endproc
                                        # -- End function
	.text
	.p2align	1                               # -- Begin function _ZSt5asyncIZ4mainE3$_3JiEESt6futureINSt15__invoke_resultINSt5decayIT_E4typeEJDpNS3_IT0_E4typeEEE4typeEESt6launchOS4_DpOS7_
	.type	_ZSt5asyncIZ4mainE3$_3JiEESt6futureINSt15__invoke_resultINSt5decayIT_E4typeEJDpNS3_IT0_E4typeEEE4typeEESt6launchOS4_DpOS7_,@function
_ZSt5asyncIZ4mainE3$_3JiEESt6futureINSt15__invoke_resultINSt5decayIT_E4typeEJDpNS3_IT0_E4typeEEE4typeEESt6launchOS4_DpOS7_: # @"_ZSt5asyncIZ4mainE3$_3JiEESt6futureINSt15__invoke_resultINSt5decayIT_E4typeEJDpNS3_IT0_E4typeEEE4typeEESt6launchOS4_DpOS7_"
.Lfunc_begin1:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception1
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
	sw	zero, 0(sp)
	sw	zero, 4(sp)
.Ltmp575:
	li	a0, 40
	call	_Znwj
.Ltmp576:
# %bb.1:
	mv	s1, a0
	li	a0, 1
	sw	a0, 4(s1)
	sw	a0, 8(s1)
	lui	a0, %hi(_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE+8)
	addi	a0, a0, %lo(_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE+8)
	sw	a0, 0(s1)
	addi	s4, s1, 12
	sw	zero, 16(s1)
	sw	zero, 20(s1)
	sb	zero, 24(s1)
	sw	zero, 28(s1)
	lui	a0, %hi(_ZTVNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEE+8)
	addi	a0, a0, %lo(_ZTVNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEE+8)
	sw	a0, 12(s1)
.Ltmp578:
	li	a0, 16
	call	_Znwj
.Ltmp579:
# %bb.2:
.Ltmp581:
	mv	s0, a0
	call	_ZNSt13__future_base12_Result_baseC2Ev
.Ltmp582:
# %bb.3:
	lui	a0, %hi(_ZTVNSt13__future_base7_ResultIiEE+8)
	addi	a0, a0, %lo(_ZTVNSt13__future_base7_ResultIiEE+8)
	lw	a1, 0(s3)
	sw	a0, 0(s0)
	sb	zero, 12(s0)
	sw	s0, 32(s1)
	sw	a1, 36(s1)
	lui	a0, %hi(__libc_single_threaded)
	lbu	a0, %lo(__libc_single_threaded)(a0)
	sw	s4, 0(sp)
	sw	s1, 4(sp)
	sw	s4, 0(s2)
	sw	s1, 4(s2)
	beqz	a0, .LBB3_5
# %bb.4:
	lw	a0, 4(s1)
	addi	a0, a0, 1
	sw	a0, 4(s1)
	j	.LBB3_6
.LBB3_5:
	addi	s1, s1, 4
	li	a0, 1
	amoadd.w.aqrl	zero, a0, (s1)
	lw	s4, 0(s2)
	beqz	s4, .LBB3_16
.LBB3_6:
	addi	s4, s4, 12
	andi	a1, s4, -4
	andi	a0, s4, 3
	slli	a2, a0, 3
	li	a0, 255
	sll	a3, a0, a2
	li	a0, 1
	sll	a4, a0, a2
.LBB3_24:                               # =>This Inner Loop Header: Depth=1
	lr.w.aqrl	a5, (a1)
	mv	s1, a4
	xor	s1, s1, a5
	and	s1, s1, a3
	xor	s1, s1, a5
	sc.w.rl	s1, s1, (a1)
	bnez	s1, .LBB3_24
# %bb.25:
	srl	a1, a5, a2
	andi	a1, a1, 255
	bnez	a1, .LBB3_17
# %bb.7:
	lw	s0, 4(sp)
	beqz	s0, .LBB3_14
# %bb.8:
	lui	a0, %hi(__libc_single_threaded)
	lbu	a0, %lo(__libc_single_threaded)(a0)
	beqz	a0, .LBB3_10
# %bb.9:
	lw	a0, 4(s0)
	addi	a1, a0, -1
	sw	a1, 4(s0)
	li	a1, 1
	beq	a0, a1, .LBB3_11
	j	.LBB3_14
.LBB3_10:
	addi	a0, s0, 4
	li	a1, -1
	amoadd.w.aqrl	a0, a1, (a0)
	li	a1, 1
	bne	a0, a1, .LBB3_14
.LBB3_11:
	lw	a0, 0(s0)
	lw	a1, 8(a0)
	mv	a0, s0
	jalr	a1
	lui	a0, %hi(__libc_single_threaded)
	lbu	a0, %lo(__libc_single_threaded)(a0)
	beqz	a0, .LBB3_15
# %bb.12:
	lw	a0, 8(s0)
	addi	a1, a0, -1
	sw	a1, 8(s0)
	li	a1, 1
	bne	a0, a1, .LBB3_14
.LBB3_13:
	lw	a0, 0(s0)
	lw	a1, 12(a0)
	mv	a0, s0
	jalr	a1
.LBB3_14:
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB3_15:
	addi	a0, s0, 8
	li	a1, -1
	amoadd.w.aqrl	a0, a1, (a0)
	li	a1, 1
	beq	a0, a1, .LBB3_13
	j	.LBB3_14
.LBB3_16:
	li	a0, 3
.LBB3_17:
.Ltmp584:
	call	_ZSt20__throw_future_errori
.Ltmp585:
# %bb.18:
.LBB3_19:
.Ltmp583:
	call	__clang_call_terminate
.LBB3_20:
.Ltmp580:
	mv	s3, a0
	mv	a0, s4
	call	_ZNSt13__future_base13_State_baseV2D2Ev
	mv	a0, s1
	call	_ZdlPv
	j	.LBB3_23
.LBB3_21:
.Ltmp577:
	mv	s3, a0
	j	.LBB3_23
.LBB3_22:
.Ltmp586:
	mv	s3, a0
	mv	a0, s2
	call	_ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev
.LBB3_23:
	mv	a0, sp
	call	_ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev
	mv	a0, s3
	call	_Unwind_Resume
.Lfunc_end3:
	.size	_ZSt5asyncIZ4mainE3$_3JiEESt6futureINSt15__invoke_resultINSt5decayIT_E4typeEJDpNS3_IT0_E4typeEEE4typeEESt6launchOS4_DpOS7_, .Lfunc_end3-_ZSt5asyncIZ4mainE3$_3JiEESt6futureINSt15__invoke_resultINSt5decayIT_E4typeEJDpNS3_IT0_E4typeEEE4typeEESt6launchOS4_DpOS7_
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table3:
.Lexception1:
	.byte	255                             # @LPStart Encoding = omit
	.byte	155                             # @TType Encoding = indirect pcrel sdata4
	.uleb128 .Lttbase1-.Lttbaseref1
.Lttbaseref1:
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end1-.Lcst_begin1
.Lcst_begin1:
	.word	.Ltmp575-.Lfunc_begin1          # >> Call Site 1 <<
	.word	.Ltmp576-.Ltmp575               #   Call between .Ltmp575 and .Ltmp576
	.word	.Ltmp577-.Lfunc_begin1          #     jumps to .Ltmp577
	.byte	0                               #   On action: cleanup
	.word	.Ltmp578-.Lfunc_begin1          # >> Call Site 2 <<
	.word	.Ltmp579-.Ltmp578               #   Call between .Ltmp578 and .Ltmp579
	.word	.Ltmp580-.Lfunc_begin1          #     jumps to .Ltmp580
	.byte	0                               #   On action: cleanup
	.word	.Ltmp581-.Lfunc_begin1          # >> Call Site 3 <<
	.word	.Ltmp582-.Ltmp581               #   Call between .Ltmp581 and .Ltmp582
	.word	.Ltmp583-.Lfunc_begin1          #     jumps to .Ltmp583
	.byte	1                               #   On action: 1
	.word	.Ltmp582-.Lfunc_begin1          # >> Call Site 4 <<
	.word	.Ltmp584-.Ltmp582               #   Call between .Ltmp582 and .Ltmp584
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp584-.Lfunc_begin1          # >> Call Site 5 <<
	.word	.Ltmp585-.Ltmp584               #   Call between .Ltmp584 and .Ltmp585
	.word	.Ltmp586-.Lfunc_begin1          #     jumps to .Ltmp586
	.byte	0                               #   On action: cleanup
	.word	.Ltmp585-.Lfunc_begin1          # >> Call Site 6 <<
	.word	.Lfunc_end3-.Ltmp585            #   Call between .Ltmp585 and .Lfunc_end3
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end1:
	.byte	1                               # >> Action Record 1 <<
                                        #   Catch TypeInfo 1
	.byte	0                               #   No further actions
	.p2align	2, 0x0
                                        # >> Catch TypeInfos <<
	.word	0                               # TypeInfo 1
.Lttbase1:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSt6futureIiE3getEv,"axG",@progbits,_ZNSt6futureIiE3getEv,comdat
	.weak	_ZNSt6futureIiE3getEv           # -- Begin function _ZNSt6futureIiE3getEv
	.p2align	1
	.type	_ZNSt6futureIiE3getEv,@function
_ZNSt6futureIiE3getEv:                  # @_ZNSt6futureIiE3getEv
.Lfunc_begin2:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception2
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
	mv	s0, a0
	sw	a0, 12(sp)
.Ltmp587:
	call	_ZNKSt14__basic_futureIiE13_M_get_resultEv
.Ltmp588:
# %bb.1:
	lw	s1, 4(s0)
	lw	s2, 8(a0)
	sw	zero, 0(s0)
	sw	zero, 4(s0)
	beqz	s1, .LBB4_8
# %bb.2:
	lui	a0, %hi(__libc_single_threaded)
	lbu	a0, %lo(__libc_single_threaded)(a0)
	beqz	a0, .LBB4_4
# %bb.3:
	lw	a0, 4(s1)
	addi	a1, a0, -1
	sw	a1, 4(s1)
	li	a1, 1
	beq	a0, a1, .LBB4_5
	j	.LBB4_8
.LBB4_4:
	addi	a0, s1, 4
	li	a1, -1
	amoadd.w.aqrl	a0, a1, (a0)
	li	a1, 1
	bne	a0, a1, .LBB4_8
.LBB4_5:
	lw	a0, 0(s1)
	lw	a1, 8(a0)
	mv	a0, s1
	jalr	a1
	lui	a0, %hi(__libc_single_threaded)
	lbu	a0, %lo(__libc_single_threaded)(a0)
	beqz	a0, .LBB4_9
# %bb.6:
	lw	a0, 8(s1)
	addi	a1, a0, -1
	sw	a1, 8(s1)
	li	a1, 1
	bne	a0, a1, .LBB4_8
.LBB4_7:
	lw	a0, 0(s1)
	lw	a1, 12(a0)
	mv	a0, s1
	jalr	a1
.LBB4_8:
	mv	a0, s2
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB4_9:
	addi	a0, s1, 8
	li	a1, -1
	amoadd.w.aqrl	a0, a1, (a0)
	li	a1, 1
	beq	a0, a1, .LBB4_7
	j	.LBB4_8
.LBB4_10:
.Ltmp589:
	mv	s0, a0
	addi	a0, sp, 12
	call	_ZNSt14__basic_futureIiE6_ResetD2Ev
	mv	a0, s0
	call	_Unwind_Resume
.Lfunc_end4:
	.size	_ZNSt6futureIiE3getEv, .Lfunc_end4-_ZNSt6futureIiE3getEv
	.cfi_endproc
	.section	.gcc_except_table._ZNSt6futureIiE3getEv,"aG",@progbits,_ZNSt6futureIiE3getEv,comdat
	.p2align	2, 0x0
GCC_except_table4:
.Lexception2:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end2-.Lcst_begin2
.Lcst_begin2:
	.word	.Ltmp587-.Lfunc_begin2          # >> Call Site 1 <<
	.word	.Ltmp588-.Ltmp587               #   Call between .Ltmp587 and .Ltmp588
	.word	.Ltmp589-.Lfunc_begin2          #     jumps to .Ltmp589
	.byte	0                               #   On action: cleanup
	.word	.Ltmp588-.Lfunc_begin2          # >> Call Site 2 <<
	.word	.Lfunc_end4-.Ltmp588            #   Call between .Ltmp588 and .Lfunc_end4
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end2:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEC2Ev,"axG",@progbits,_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEC2Ev,comdat
	.weak	_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEC2Ev # -- Begin function _ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEC2Ev
	.p2align	1
	.type	_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEC2Ev,@function
_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEC2Ev: # @_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEC2Ev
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
	li	a0, 32
	call	_Znwj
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
	sw	a0, 4(s0)
	sw	a1, 0(s0)
.Ltmp590:
	li	a0, 36
	call	_Znwj
.Ltmp591:
# %bb.1:
.Ltmp593:
	mv	s1, a0
	call	_ZNSt13__future_base12_Result_baseC2Ev
.Ltmp594:
# %bb.2:
	lui	a0, %hi(_ZTVNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE+8)
	addi	a0, a0, %lo(_ZTVNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE+8)
	sw	a0, 0(s1)
	sb	zero, 32(s1)
	sw	s1, 8(s0)
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	lw	s1, 4(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.LBB5_3:
.Ltmp595:
	call	__clang_call_terminate
.LBB5_4:
.Ltmp592:
	mv	s1, a0
	mv	a0, s0
	call	_ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev
	mv	a0, s1
	call	_Unwind_Resume
.Lfunc_end5:
	.size	_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEC2Ev, .Lfunc_end5-_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEC2Ev
	.cfi_endproc
	.section	.gcc_except_table._ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEC2Ev,"aG",@progbits,_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEC2Ev,comdat
	.p2align	2, 0x0
GCC_except_table5:
.Lexception3:
	.byte	255                             # @LPStart Encoding = omit
	.byte	155                             # @TType Encoding = indirect pcrel sdata4
	.uleb128 .Lttbase2-.Lttbaseref2
.Lttbaseref2:
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end3-.Lcst_begin3
.Lcst_begin3:
	.word	.Lfunc_begin3-.Lfunc_begin3     # >> Call Site 1 <<
	.word	.Ltmp590-.Lfunc_begin3          #   Call between .Lfunc_begin3 and .Ltmp590
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp590-.Lfunc_begin3          # >> Call Site 2 <<
	.word	.Ltmp591-.Ltmp590               #   Call between .Ltmp590 and .Ltmp591
	.word	.Ltmp592-.Lfunc_begin3          #     jumps to .Ltmp592
	.byte	0                               #   On action: cleanup
	.word	.Ltmp593-.Lfunc_begin3          # >> Call Site 3 <<
	.word	.Ltmp594-.Ltmp593               #   Call between .Ltmp593 and .Ltmp594
	.word	.Ltmp595-.Lfunc_begin3          #     jumps to .Ltmp595
	.byte	1                               #   On action: 1
	.word	.Ltmp594-.Lfunc_begin3          # >> Call Site 4 <<
	.word	.Lfunc_end5-.Ltmp594            #   Call between .Ltmp594 and .Lfunc_end5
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
	.section	.text._ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE10get_futureEv,"axG",@progbits,_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE10get_futureEv,comdat
	.weak	_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE10get_futureEv # -- Begin function _ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE10get_futureEv
	.p2align	1
	.type	_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE10get_futureEv,@function
_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE10get_futureEv: # @_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE10get_futureEv
.Lfunc_begin4:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception4
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	sw	s1, 4(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	lw	a2, 0(a1)
	lw	a1, 4(a1)
	mv	s0, a0
	sw	a2, 0(a0)
	sw	a1, 4(a0)
	beqz	a1, .LBB6_3
# %bb.1:
	lui	a0, %hi(__libc_single_threaded)
	lbu	a0, %lo(__libc_single_threaded)(a0)
	beqz	a0, .LBB6_6
# %bb.2:
	lw	a0, 4(a1)
	addi	a0, a0, 1
	sw	a0, 4(a1)
.LBB6_3:
	beqz	a2, .LBB6_7
.LBB6_4:
	addi	a2, a2, 12
	andi	a1, a2, -4
	andi	a2, a2, 3
	slli	a2, a2, 3
	li	a0, 255
	sll	a3, a0, a2
	li	a0, 1
	sll	a4, a0, a2
.LBB6_11:                               # =>This Inner Loop Header: Depth=1
	lr.w.aqrl	a5, (a1)
	mv	s1, a4
	xor	s1, s1, a5
	and	s1, s1, a3
	xor	s1, s1, a5
	sc.w.rl	s1, s1, (a1)
	bnez	s1, .LBB6_11
# %bb.12:
	srl	a1, a5, a2
	andi	a1, a1, 255
	bnez	a1, .LBB6_8
# %bb.5:
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	lw	s1, 4(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.LBB6_6:
	addi	a1, a1, 4
	li	a0, 1
	amoadd.w.aqrl	zero, a0, (a1)
	lw	a2, 0(s0)
	bnez	a2, .LBB6_4
.LBB6_7:
	li	a0, 3
.LBB6_8:
.Ltmp596:
	call	_ZSt20__throw_future_errori
.Ltmp597:
# %bb.9:
.LBB6_10:
.Ltmp598:
	mv	s1, a0
	mv	a0, s0
	call	_ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev
	mv	a0, s1
	call	_Unwind_Resume
.Lfunc_end6:
	.size	_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE10get_futureEv, .Lfunc_end6-_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE10get_futureEv
	.cfi_endproc
	.section	.gcc_except_table._ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE10get_futureEv,"aG",@progbits,_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE10get_futureEv,comdat
	.p2align	2, 0x0
GCC_except_table6:
.Lexception4:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end4-.Lcst_begin4
.Lcst_begin4:
	.word	.Ltmp596-.Lfunc_begin4          # >> Call Site 1 <<
	.word	.Ltmp597-.Ltmp596               #   Call between .Ltmp596 and .Ltmp597
	.word	.Ltmp598-.Lfunc_begin4          #     jumps to .Ltmp598
	.byte	0                               #   On action: cleanup
	.word	.Ltmp597-.Lfunc_begin4          # >> Call Site 2 <<
	.word	.Lfunc_end6-.Ltmp597            #   Call between .Ltmp597 and .Lfunc_end6
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end4:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE9set_valueEOS5_,"axG",@progbits,_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE9set_valueEOS5_,comdat
	.weak	_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE9set_valueEOS5_ # -- Begin function _ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE9set_valueEOS5_
	.p2align	1
	.type	_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE9set_valueEOS5_,@function
_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE9set_valueEOS5_: # @_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE9set_valueEOS5_
.Lfunc_begin5:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception5
# %bb.0:
	addi	sp, sp, -32
	.cfi_def_cfa_offset 32
	sw	ra, 28(sp)                      # 4-byte Folded Spill
	sw	s0, 24(sp)                      # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	mv	a2, a0
	lw	a0, 0(a0)
	beqz	a0, .LBB7_5
# %bb.1:
	sw	a1, 12(sp)
	sw	a2, 8(sp)
	lui	a1, %hi(_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOSD_EEE9_M_invokeERKSt9_Any_data)
	addi	a1, a1, %lo(_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOSD_EEE9_M_invokeERKSt9_Any_data)
	sw	a1, 20(sp)
	lui	a1, %hi(_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOSD_EEE10_M_managerERSt9_Any_dataRKSH_St18_Manager_operation)
	addi	a1, a1, %lo(_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOSD_EEE10_M_managerERSt9_Any_dataRKSH_St18_Manager_operation)
	sw	a1, 16(sp)
.Ltmp599:
	addi	a1, sp, 8
	li	a2, 0
	call	_ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb
.Ltmp600:
# %bb.2:
	lw	a3, 16(sp)
	beqz	a3, .LBB7_4
# %bb.3:
.Ltmp605:
	addi	a0, sp, 8
	addi	a1, sp, 8
	li	a2, 3
	jalr	a3
.Ltmp606:
.LBB7_4:
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB7_5:
	li	a0, 3
	call	_ZSt20__throw_future_errori
.LBB7_6:
.Ltmp607:
	call	__clang_call_terminate
.LBB7_7:
.Ltmp601:
	lw	a3, 16(sp)
	mv	s0, a0
	beqz	a3, .LBB7_9
# %bb.8:
.Ltmp602:
	addi	a0, sp, 8
	addi	a1, sp, 8
	li	a2, 3
	jalr	a3
.Ltmp603:
.LBB7_9:
	mv	a0, s0
	call	_Unwind_Resume
.LBB7_10:
.Ltmp604:
	call	__clang_call_terminate
.Lfunc_end7:
	.size	_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE9set_valueEOS5_, .Lfunc_end7-_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE9set_valueEOS5_
	.cfi_endproc
	.section	.gcc_except_table._ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE9set_valueEOS5_,"aG",@progbits,_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE9set_valueEOS5_,comdat
	.p2align	2, 0x0
GCC_except_table7:
.Lexception5:
	.byte	255                             # @LPStart Encoding = omit
	.byte	155                             # @TType Encoding = indirect pcrel sdata4
	.uleb128 .Lttbase3-.Lttbaseref3
.Lttbaseref3:
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end5-.Lcst_begin5
.Lcst_begin5:
	.word	.Ltmp599-.Lfunc_begin5          # >> Call Site 1 <<
	.word	.Ltmp600-.Ltmp599               #   Call between .Ltmp599 and .Ltmp600
	.word	.Ltmp601-.Lfunc_begin5          #     jumps to .Ltmp601
	.byte	0                               #   On action: cleanup
	.word	.Ltmp605-.Lfunc_begin5          # >> Call Site 2 <<
	.word	.Ltmp606-.Ltmp605               #   Call between .Ltmp605 and .Ltmp606
	.word	.Ltmp607-.Lfunc_begin5          #     jumps to .Ltmp607
	.byte	1                               #   On action: 1
	.word	.Ltmp606-.Lfunc_begin5          # >> Call Site 3 <<
	.word	.Ltmp602-.Ltmp606               #   Call between .Ltmp606 and .Ltmp602
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp602-.Lfunc_begin5          # >> Call Site 4 <<
	.word	.Ltmp603-.Ltmp602               #   Call between .Ltmp602 and .Ltmp603
	.word	.Ltmp604-.Lfunc_begin5          #     jumps to .Ltmp604
	.byte	1                               #   On action: 1
	.word	.Ltmp603-.Lfunc_begin5          # >> Call Site 5 <<
	.word	.Lfunc_end7-.Ltmp603            #   Call between .Ltmp603 and .Lfunc_end7
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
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
	.section	.text._ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_,"axG",@progbits,_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_,comdat
	.weak	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_ # -- Begin function _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_
	.p2align	1
	.type	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_,@function
_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_: # @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_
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
	addi	s0, a0, 8
	sw	s0, 0(a0)
	beqz	a1, .LBB8_11
# %bb.1:
	mv	s2, a1
	mv	s3, a0
	mv	a0, a1
	call	strlen
	li	a1, 16
	mv	s1, a0
	bltu	a0, a1, .LBB8_5
# %bb.2:
	bltz	s1, .LBB8_12
# %bb.3:
	addi	a0, s1, 1
	bltz	a0, .LBB8_10
# %bb.4:
	call	_Znwj
	mv	s0, a0
	sw	a0, 0(s3)
	sw	s1, 8(s3)
.LBB8_5:
	beqz	s1, .LBB8_9
# %bb.6:
	li	a0, 1
	bne	s1, a0, .LBB8_8
# %bb.7:
	lbu	a0, 0(s2)
	sb	a0, 0(s0)
	j	.LBB8_9
.LBB8_8:
	mv	a0, s0
	mv	a1, s2
	mv	a2, s1
	call	memcpy
.LBB8_9:
	sw	s1, 4(s3)
	add	s0, s0, s1
	sb	zero, 0(s0)
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB8_10:
	call	_ZSt17__throw_bad_allocv
.LBB8_11:
	lui	a0, %hi(.L.str.18)
	addi	a0, a0, %lo(.L.str.18)
	call	_ZSt19__throw_logic_errorPKc
.LBB8_12:
	lui	a0, %hi(.L.str.19)
	addi	a0, a0, %lo(.L.str.19)
	call	_ZSt20__throw_length_errorPKc
.Lfunc_end8:
	.size	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_, .Lfunc_end8-_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSt6futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE3getEv,"axG",@progbits,_ZNSt6futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE3getEv,comdat
	.weak	_ZNSt6futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE3getEv # -- Begin function _ZNSt6futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE3getEv
	.p2align	1
	.type	_ZNSt6futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE3getEv,@function
_ZNSt6futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE3getEv: # @_ZNSt6futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE3getEv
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
	mv	s1, a1
	mv	s0, a0
	sw	a1, 4(sp)
.Ltmp608:
	mv	a0, a1
	call	_ZNKSt14__basic_futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE13_M_get_resultEv
.Ltmp609:
# %bb.1:
	lw	a1, 8(a0)
	addi	a3, s0, 8
	addi	s2, a0, 16
	sw	a3, 0(s0)
	beq	a1, s2, .LBB9_3
# %bb.2:
	lw	a2, 16(a0)
	lw	s3, 12(a0)
	sw	a1, 0(s0)
	sw	a2, 8(s0)
	j	.LBB9_4
.LBB9_3:
	lw	s3, 12(a0)
	addi	a2, s3, 1
	mv	s4, a0
	mv	a0, a3
	call	memcpy
	mv	a0, s4
.LBB9_4:
	sw	s3, 4(s0)
	sb	zero, 16(a0)
	lw	s0, 4(s1)
	sw	s2, 8(a0)
	sw	zero, 12(a0)
	sw	zero, 0(s1)
	sw	zero, 4(s1)
	beqz	s0, .LBB9_11
# %bb.5:
	lui	a0, %hi(__libc_single_threaded)
	lbu	a0, %lo(__libc_single_threaded)(a0)
	beqz	a0, .LBB9_7
# %bb.6:
	lw	a0, 4(s0)
	addi	a1, a0, -1
	sw	a1, 4(s0)
	li	a1, 1
	beq	a0, a1, .LBB9_8
	j	.LBB9_11
.LBB9_7:
	addi	a0, s0, 4
	li	a1, -1
	amoadd.w.aqrl	a0, a1, (a0)
	li	a1, 1
	bne	a0, a1, .LBB9_11
.LBB9_8:
	lw	a0, 0(s0)
	lw	a1, 8(a0)
	mv	a0, s0
	jalr	a1
	lui	a0, %hi(__libc_single_threaded)
	lbu	a0, %lo(__libc_single_threaded)(a0)
	beqz	a0, .LBB9_12
# %bb.9:
	lw	a0, 8(s0)
	addi	a1, a0, -1
	sw	a1, 8(s0)
	li	a1, 1
	bne	a0, a1, .LBB9_11
.LBB9_10:
	lw	a0, 0(s0)
	lw	a1, 12(a0)
	mv	a0, s0
	jalr	a1
.LBB9_11:
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB9_12:
	addi	a0, s0, 8
	li	a1, -1
	amoadd.w.aqrl	a0, a1, (a0)
	li	a1, 1
	beq	a0, a1, .LBB9_10
	j	.LBB9_11
.LBB9_13:
.Ltmp610:
	mv	s0, a0
	addi	a0, sp, 4
	call	_ZNSt14__basic_futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE6_ResetD2Ev
	mv	a0, s0
	call	_Unwind_Resume
.Lfunc_end9:
	.size	_ZNSt6futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE3getEv, .Lfunc_end9-_ZNSt6futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE3getEv
	.cfi_endproc
	.section	.gcc_except_table._ZNSt6futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE3getEv,"aG",@progbits,_ZNSt6futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE3getEv,comdat
	.p2align	2, 0x0
GCC_except_table9:
.Lexception6:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end6-.Lcst_begin6
.Lcst_begin6:
	.word	.Ltmp608-.Lfunc_begin6          # >> Call Site 1 <<
	.word	.Ltmp609-.Ltmp608               #   Call between .Ltmp608 and .Ltmp609
	.word	.Ltmp610-.Lfunc_begin6          #     jumps to .Ltmp610
	.byte	0                               #   On action: cleanup
	.word	.Ltmp609-.Lfunc_begin6          # >> Call Site 2 <<
	.word	.Lfunc_end9-.Ltmp609            #   Call between .Ltmp609 and .Lfunc_end9
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end6:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSt7promiseIiEC2Ev,"axG",@progbits,_ZNSt7promiseIiEC2Ev,comdat
	.weak	_ZNSt7promiseIiEC2Ev            # -- Begin function _ZNSt7promiseIiEC2Ev
	.p2align	1
	.type	_ZNSt7promiseIiEC2Ev,@function
_ZNSt7promiseIiEC2Ev:                   # @_ZNSt7promiseIiEC2Ev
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
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	mv	s0, a0
	li	a0, 32
	call	_Znwj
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
	sw	a0, 4(s0)
	sw	a1, 0(s0)
.Ltmp611:
	li	a0, 16
	call	_Znwj
.Ltmp612:
# %bb.1:
.Ltmp614:
	mv	s1, a0
	call	_ZNSt13__future_base12_Result_baseC2Ev
.Ltmp615:
# %bb.2:
	lui	a0, %hi(_ZTVNSt13__future_base7_ResultIiEE+8)
	addi	a0, a0, %lo(_ZTVNSt13__future_base7_ResultIiEE+8)
	sw	a0, 0(s1)
	sb	zero, 12(s1)
	sw	s1, 8(s0)
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	lw	s1, 4(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.LBB10_3:
.Ltmp616:
	call	__clang_call_terminate
.LBB10_4:
.Ltmp613:
	mv	s1, a0
	mv	a0, s0
	call	_ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev
	mv	a0, s1
	call	_Unwind_Resume
.Lfunc_end10:
	.size	_ZNSt7promiseIiEC2Ev, .Lfunc_end10-_ZNSt7promiseIiEC2Ev
	.cfi_endproc
	.section	.gcc_except_table._ZNSt7promiseIiEC2Ev,"aG",@progbits,_ZNSt7promiseIiEC2Ev,comdat
	.p2align	2, 0x0
GCC_except_table10:
.Lexception7:
	.byte	255                             # @LPStart Encoding = omit
	.byte	155                             # @TType Encoding = indirect pcrel sdata4
	.uleb128 .Lttbase4-.Lttbaseref4
.Lttbaseref4:
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end7-.Lcst_begin7
.Lcst_begin7:
	.word	.Lfunc_begin7-.Lfunc_begin7     # >> Call Site 1 <<
	.word	.Ltmp611-.Lfunc_begin7          #   Call between .Lfunc_begin7 and .Ltmp611
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp611-.Lfunc_begin7          # >> Call Site 2 <<
	.word	.Ltmp612-.Ltmp611               #   Call between .Ltmp611 and .Ltmp612
	.word	.Ltmp613-.Lfunc_begin7          #     jumps to .Ltmp613
	.byte	0                               #   On action: cleanup
	.word	.Ltmp614-.Lfunc_begin7          # >> Call Site 3 <<
	.word	.Ltmp615-.Ltmp614               #   Call between .Ltmp614 and .Ltmp615
	.word	.Ltmp616-.Lfunc_begin7          #     jumps to .Ltmp616
	.byte	1                               #   On action: 1
	.word	.Ltmp615-.Lfunc_begin7          # >> Call Site 4 <<
	.word	.Lfunc_end10-.Ltmp615           #   Call between .Ltmp615 and .Lfunc_end10
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end7:
	.byte	1                               # >> Action Record 1 <<
                                        #   Catch TypeInfo 1
	.byte	0                               #   No further actions
	.p2align	2, 0x0
                                        # >> Catch TypeInfos <<
	.word	0                               # TypeInfo 1
.Lttbase4:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSt7promiseIiE10get_futureEv,"axG",@progbits,_ZNSt7promiseIiE10get_futureEv,comdat
	.weak	_ZNSt7promiseIiE10get_futureEv  # -- Begin function _ZNSt7promiseIiE10get_futureEv
	.p2align	1
	.type	_ZNSt7promiseIiE10get_futureEv,@function
_ZNSt7promiseIiE10get_futureEv:         # @_ZNSt7promiseIiE10get_futureEv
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
	lw	a2, 0(a1)
	lw	a1, 4(a1)
	mv	s0, a0
	sw	a2, 0(a0)
	sw	a1, 4(a0)
	beqz	a1, .LBB11_3
# %bb.1:
	lui	a0, %hi(__libc_single_threaded)
	lbu	a0, %lo(__libc_single_threaded)(a0)
	beqz	a0, .LBB11_6
# %bb.2:
	lw	a0, 4(a1)
	addi	a0, a0, 1
	sw	a0, 4(a1)
.LBB11_3:
	beqz	a2, .LBB11_7
.LBB11_4:
	addi	a2, a2, 12
	andi	a1, a2, -4
	andi	a2, a2, 3
	slli	a2, a2, 3
	li	a0, 255
	sll	a3, a0, a2
	li	a0, 1
	sll	a4, a0, a2
.LBB11_11:                              # =>This Inner Loop Header: Depth=1
	lr.w.aqrl	a5, (a1)
	mv	s1, a4
	xor	s1, s1, a5
	and	s1, s1, a3
	xor	s1, s1, a5
	sc.w.rl	s1, s1, (a1)
	bnez	s1, .LBB11_11
# %bb.12:
	srl	a1, a5, a2
	andi	a1, a1, 255
	bnez	a1, .LBB11_8
# %bb.5:
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	lw	s1, 4(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.LBB11_6:
	addi	a1, a1, 4
	li	a0, 1
	amoadd.w.aqrl	zero, a0, (a1)
	lw	a2, 0(s0)
	bnez	a2, .LBB11_4
.LBB11_7:
	li	a0, 3
.LBB11_8:
.Ltmp617:
	call	_ZSt20__throw_future_errori
.Ltmp618:
# %bb.9:
.LBB11_10:
.Ltmp619:
	mv	s1, a0
	mv	a0, s0
	call	_ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev
	mv	a0, s1
	call	_Unwind_Resume
.Lfunc_end11:
	.size	_ZNSt7promiseIiE10get_futureEv, .Lfunc_end11-_ZNSt7promiseIiE10get_futureEv
	.cfi_endproc
	.section	.gcc_except_table._ZNSt7promiseIiE10get_futureEv,"aG",@progbits,_ZNSt7promiseIiE10get_futureEv,comdat
	.p2align	2, 0x0
GCC_except_table11:
.Lexception8:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end8-.Lcst_begin8
.Lcst_begin8:
	.word	.Ltmp617-.Lfunc_begin8          # >> Call Site 1 <<
	.word	.Ltmp618-.Ltmp617               #   Call between .Ltmp617 and .Ltmp618
	.word	.Ltmp619-.Lfunc_begin8          #     jumps to .Ltmp619
	.byte	0                               #   On action: cleanup
	.word	.Ltmp618-.Lfunc_begin8          # >> Call Site 2 <<
	.word	.Lfunc_end11-.Ltmp618           #   Call between .Ltmp618 and .Lfunc_end11
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end8:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSt7promiseIiED2Ev,"axG",@progbits,_ZNSt7promiseIiED2Ev,comdat
	.weak	_ZNSt7promiseIiED2Ev            # -- Begin function _ZNSt7promiseIiED2Ev
	.p2align	1
	.type	_ZNSt7promiseIiED2Ev,@function
_ZNSt7promiseIiED2Ev:                   # @_ZNSt7promiseIiED2Ev
.Lfunc_begin9:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception9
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
	beqz	a0, .LBB12_7
# %bb.1:
	lw	a1, 4(s0)
	beqz	a1, .LBB12_3
# %bb.2:
	lw	a1, 4(a1)
	li	a2, 1
	beq	a1, a2, .LBB12_7
.LBB12_3:
	lw	a1, 8(s0)
	sw	zero, 8(s0)
	sw	a1, 0(sp)
.Ltmp620:
	mv	a1, sp
	call	_ZNSt13__future_base13_State_baseV216_M_break_promiseESt10unique_ptrINS_12_Result_baseENS2_8_DeleterEE
.Ltmp621:
# %bb.4:
	lw	a0, 0(sp)
	beqz	a0, .LBB12_6
# %bb.5:
	lw	a1, 0(a0)
	lw	a1, 0(a1)
.Ltmp623:
	jalr	a1
.Ltmp624:
.LBB12_6:
	sw	zero, 0(sp)
.LBB12_7:
	lw	a0, 8(s0)
	beqz	a0, .LBB12_9
# %bb.8:
	lw	a1, 0(a0)
	lw	a1, 0(a1)
.Ltmp626:
	jalr	a1
.Ltmp627:
.LBB12_9:
	lw	s1, 4(s0)
	sw	zero, 8(s0)
	beqz	s1, .LBB12_16
# %bb.10:
	lui	a0, %hi(__libc_single_threaded)
	lbu	a0, %lo(__libc_single_threaded)(a0)
	beqz	a0, .LBB12_12
# %bb.11:
	lw	a0, 4(s1)
	addi	a1, a0, -1
	sw	a1, 4(s1)
	li	a1, 1
	beq	a0, a1, .LBB12_13
	j	.LBB12_16
.LBB12_12:
	addi	a0, s1, 4
	li	a1, -1
	amoadd.w.aqrl	a0, a1, (a0)
	li	a1, 1
	bne	a0, a1, .LBB12_16
.LBB12_13:
	lw	a0, 0(s1)
	lw	a1, 8(a0)
	mv	a0, s1
	jalr	a1
	lui	a0, %hi(__libc_single_threaded)
	lbu	a0, %lo(__libc_single_threaded)(a0)
	beqz	a0, .LBB12_17
# %bb.14:
	lw	a0, 8(s1)
	addi	a1, a0, -1
	sw	a1, 8(s1)
	li	a1, 1
	bne	a0, a1, .LBB12_16
.LBB12_15:
	lw	a0, 0(s1)
	lw	a1, 12(a0)
	mv	a0, s1
	jalr	a1
.LBB12_16:
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	lw	s1, 4(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.LBB12_17:
	addi	a0, s1, 8
	li	a1, -1
	amoadd.w.aqrl	a0, a1, (a0)
	li	a1, 1
	beq	a0, a1, .LBB12_15
	j	.LBB12_16
.LBB12_18:
.Ltmp625:
	call	__clang_call_terminate
.LBB12_19:
.Ltmp622:
	call	__clang_call_terminate
.LBB12_20:
.Ltmp628:
	call	__clang_call_terminate
.Lfunc_end12:
	.size	_ZNSt7promiseIiED2Ev, .Lfunc_end12-_ZNSt7promiseIiED2Ev
	.cfi_endproc
	.section	.gcc_except_table._ZNSt7promiseIiED2Ev,"aG",@progbits,_ZNSt7promiseIiED2Ev,comdat
	.p2align	2, 0x0
GCC_except_table12:
.Lexception9:
	.byte	255                             # @LPStart Encoding = omit
	.byte	155                             # @TType Encoding = indirect pcrel sdata4
	.uleb128 .Lttbase5-.Lttbaseref5
.Lttbaseref5:
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end9-.Lcst_begin9
.Lcst_begin9:
	.word	.Ltmp620-.Lfunc_begin9          # >> Call Site 1 <<
	.word	.Ltmp621-.Ltmp620               #   Call between .Ltmp620 and .Ltmp621
	.word	.Ltmp622-.Lfunc_begin9          #     jumps to .Ltmp622
	.byte	1                               #   On action: 1
	.word	.Ltmp623-.Lfunc_begin9          # >> Call Site 2 <<
	.word	.Ltmp624-.Ltmp623               #   Call between .Ltmp623 and .Ltmp624
	.word	.Ltmp625-.Lfunc_begin9          #     jumps to .Ltmp625
	.byte	1                               #   On action: 1
	.word	.Ltmp626-.Lfunc_begin9          # >> Call Site 3 <<
	.word	.Ltmp627-.Ltmp626               #   Call between .Ltmp626 and .Ltmp627
	.word	.Ltmp628-.Lfunc_begin9          #     jumps to .Ltmp628
	.byte	1                               #   On action: 1
	.word	.Ltmp627-.Lfunc_begin9          # >> Call Site 4 <<
	.word	.Lfunc_end12-.Ltmp627           #   Call between .Ltmp627 and .Lfunc_end12
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end9:
	.byte	1                               # >> Action Record 1 <<
                                        #   Catch TypeInfo 1
	.byte	0                               #   No further actions
	.p2align	2, 0x0
                                        # >> Catch TypeInfos <<
	.word	0                               # TypeInfo 1
.Lttbase5:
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
	beqz	s0, .LBB13_8
# %bb.1:
	lui	a0, %hi(__libc_single_threaded)
	lbu	a0, %lo(__libc_single_threaded)(a0)
	beqz	a0, .LBB13_3
# %bb.2:
	lw	a0, 4(s0)
	addi	a1, a0, -1
	sw	a1, 4(s0)
	li	a1, 1
	beq	a0, a1, .LBB13_4
	j	.LBB13_8
.LBB13_3:
	addi	a0, s0, 4
	li	a1, -1
	amoadd.w.aqrl	a0, a1, (a0)
	li	a1, 1
	bne	a0, a1, .LBB13_8
.LBB13_4:
	lw	a0, 0(s0)
	lw	a1, 8(a0)
	mv	a0, s0
	jalr	a1
	lui	a0, %hi(__libc_single_threaded)
	lbu	a0, %lo(__libc_single_threaded)(a0)
	beqz	a0, .LBB13_7
# %bb.5:
	lw	a0, 8(s0)
	addi	a1, a0, -1
	sw	a1, 8(s0)
	li	a1, 1
	bne	a0, a1, .LBB13_8
.LBB13_6:
	lw	a0, 0(s0)
	lw	a5, 12(a0)
	mv	a0, s0
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	jr	a5
.LBB13_7:
	addi	a0, s0, 8
	li	a1, -1
	amoadd.w.aqrl	a0, a1, (a0)
	li	a1, 1
	beq	a0, a1, .LBB13_6
.LBB13_8:
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.Lfunc_end13:
	.size	_ZNSt14__basic_futureIiED2Ev, .Lfunc_end13-_ZNSt14__basic_futureIiED2Ev
	.cfi_endproc
                                        # -- End function
	.section	.text._ZStlsIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_RKSt10error_code,"axG",@progbits,_ZStlsIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_RKSt10error_code,comdat
	.weak	_ZStlsIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_RKSt10error_code # -- Begin function _ZStlsIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_RKSt10error_code
	.p2align	1
	.type	_ZStlsIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_RKSt10error_code,@function
_ZStlsIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_RKSt10error_code: # @_ZStlsIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_RKSt10error_code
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
	mv	s2, a1
	lw	a1, 4(a1)
	lw	a2, 0(a1)
	lw	a2, 8(a2)
	mv	s1, a0
	mv	a0, a1
	jalr	a2
	beqz	a0, .LBB14_2
# %bb.1:
	mv	s0, a0
	call	strlen
	mv	a2, a0
	mv	a0, s1
	mv	a1, s0
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
	j	.LBB14_3
.LBB14_2:
	lw	a0, 0(s1)
	lw	a0, -12(a0)
	add	a0, a0, s1
	lw	a1, 20(a0)
	ori	a1, a1, 1
	call	_ZNSt9basic_iosIcSt11char_traitsIcEE5clearESt12_Ios_Iostate
.LBB14_3:
	lw	a0, 0(s1)
	lw	a0, -12(a0)
	add	a0, a0, s1
	lw	a0, 8(a0)
	li	a1, 58
	sb	a1, 15(sp)
	beqz	a0, .LBB14_5
# %bb.4:
	addi	a1, sp, 15
	li	a2, 1
	mv	a0, s1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
	mv	s1, a0
	j	.LBB14_6
.LBB14_5:
	li	a1, 58
	mv	a0, s1
	call	_ZNSo3putEc
.LBB14_6:
	lw	a1, 0(s2)
	mv	a0, s1
	call	_ZNSolsEi
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.Lfunc_end14:
	.size	_ZStlsIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_RKSt10error_code, .Lfunc_end14-_ZStlsIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_RKSt10error_code
	.cfi_endproc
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
.Lfunc_end15:
	.size	__clang_call_terminate, .Lfunc_end15-__clang_call_terminate
                                        # -- End function
	.section	.text._ZNSt13packaged_taskIFiiEE10get_futureEv,"axG",@progbits,_ZNSt13packaged_taskIFiiEE10get_futureEv,comdat
	.weak	_ZNSt13packaged_taskIFiiEE10get_futureEv # -- Begin function _ZNSt13packaged_taskIFiiEE10get_futureEv
	.p2align	1
	.type	_ZNSt13packaged_taskIFiiEE10get_futureEv,@function
_ZNSt13packaged_taskIFiiEE10get_futureEv: # @_ZNSt13packaged_taskIFiiEE10get_futureEv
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
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	lw	a2, 0(a1)
	lw	a1, 4(a1)
	mv	s0, a0
	sw	a2, 12(sp)
	sw	a1, 16(sp)
	beqz	a1, .LBB16_3
# %bb.1:
	lui	a0, %hi(__libc_single_threaded)
	lbu	a0, %lo(__libc_single_threaded)(a0)
	beqz	a0, .LBB16_4
# %bb.2:
	lw	a0, 4(a1)
	addi	a0, a0, 1
	sw	a0, 4(a1)
	sw	a2, 0(s0)
	sw	a1, 4(s0)
	j	.LBB16_5
.LBB16_3:
	sw	a2, 0(s0)
	sw	zero, 4(s0)
	bnez	a2, .LBB16_8
	j	.LBB16_18
.LBB16_4:
	addi	a1, a1, 4
	li	a0, 1
	amoadd.w.aqrl	zero, a0, (a1)
	lw	a2, 12(sp)
	lw	a1, 16(sp)
	sw	a2, 0(s0)
	sw	a1, 4(s0)
	beqz	a1, .LBB16_7
.LBB16_5:
	lui	a0, %hi(__libc_single_threaded)
	lbu	a0, %lo(__libc_single_threaded)(a0)
	beqz	a0, .LBB16_17
# %bb.6:
	lw	a0, 4(a1)
	addi	a0, a0, 1
	sw	a0, 4(a1)
.LBB16_7:
	beqz	a2, .LBB16_18
.LBB16_8:
	addi	a2, a2, 12
	andi	a1, a2, -4
	andi	a2, a2, 3
	slli	a2, a2, 3
	li	a0, 255
	sll	a3, a0, a2
	li	a0, 1
	sll	a4, a0, a2
.LBB16_23:                              # =>This Inner Loop Header: Depth=1
	lr.w.aqrl	a5, (a1)
	mv	s1, a4
	xor	s1, s1, a5
	and	s1, s1, a3
	xor	s1, s1, a5
	sc.w.rl	s1, s1, (a1)
	bnez	s1, .LBB16_23
# %bb.24:
	srl	a1, a5, a2
	andi	a1, a1, 255
	bnez	a1, .LBB16_19
# %bb.9:
	lw	s0, 16(sp)
	beqz	s0, .LBB16_16
# %bb.10:
	lui	a0, %hi(__libc_single_threaded)
	lbu	a0, %lo(__libc_single_threaded)(a0)
	beqz	a0, .LBB16_12
# %bb.11:
	lw	a0, 4(s0)
	addi	a1, a0, -1
	sw	a1, 4(s0)
	li	a1, 1
	beq	a0, a1, .LBB16_13
	j	.LBB16_16
.LBB16_12:
	addi	a0, s0, 4
	li	a1, -1
	amoadd.w.aqrl	a0, a1, (a0)
	li	a1, 1
	bne	a0, a1, .LBB16_16
.LBB16_13:
	lw	a0, 0(s0)
	lw	a1, 8(a0)
	mv	a0, s0
	jalr	a1
	lui	a0, %hi(__libc_single_threaded)
	lbu	a0, %lo(__libc_single_threaded)(a0)
	beqz	a0, .LBB16_21
# %bb.14:
	lw	a0, 8(s0)
	addi	a1, a0, -1
	sw	a1, 8(s0)
	li	a1, 1
	bne	a0, a1, .LBB16_16
.LBB16_15:
	lw	a0, 0(s0)
	lw	a1, 12(a0)
	mv	a0, s0
	jalr	a1
.LBB16_16:
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB16_17:
	addi	a1, a1, 4
	li	a0, 1
	amoadd.w.aqrl	zero, a0, (a1)
	lw	a2, 0(s0)
	bnez	a2, .LBB16_8
.LBB16_18:
	li	a0, 3
.LBB16_19:
.Ltmp629:
	call	_ZSt20__throw_future_errori
.Ltmp630:
# %bb.20:
.LBB16_21:
	addi	a0, s0, 8
	li	a1, -1
	amoadd.w.aqrl	a0, a1, (a0)
	li	a1, 1
	beq	a0, a1, .LBB16_15
	j	.LBB16_16
.LBB16_22:
.Ltmp631:
	mv	s1, a0
	mv	a0, s0
	call	_ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev
	addi	a0, sp, 12
	call	_ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev
	mv	a0, s1
	call	_Unwind_Resume
.Lfunc_end16:
	.size	_ZNSt13packaged_taskIFiiEE10get_futureEv, .Lfunc_end16-_ZNSt13packaged_taskIFiiEE10get_futureEv
	.cfi_endproc
	.section	.gcc_except_table._ZNSt13packaged_taskIFiiEE10get_futureEv,"aG",@progbits,_ZNSt13packaged_taskIFiiEE10get_futureEv,comdat
	.p2align	2, 0x0
GCC_except_table16:
.Lexception10:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end10-.Lcst_begin10
.Lcst_begin10:
	.word	.Lfunc_begin10-.Lfunc_begin10   # >> Call Site 1 <<
	.word	.Ltmp629-.Lfunc_begin10         #   Call between .Lfunc_begin10 and .Ltmp629
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp629-.Lfunc_begin10         # >> Call Site 2 <<
	.word	.Ltmp630-.Ltmp629               #   Call between .Ltmp629 and .Ltmp630
	.word	.Ltmp631-.Lfunc_begin10         #     jumps to .Ltmp631
	.byte	0                               #   On action: cleanup
	.word	.Ltmp630-.Lfunc_begin10         # >> Call Site 3 <<
	.word	.Lfunc_end16-.Ltmp630           #   Call between .Ltmp630 and .Lfunc_end16
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end10:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSt13random_deviceC2Ev,"axG",@progbits,_ZNSt13random_deviceC2Ev,comdat
	.weak	_ZNSt13random_deviceC2Ev        # -- Begin function _ZNSt13random_deviceC2Ev
	.p2align	1
	.type	_ZNSt13random_deviceC2Ev,@function
_ZNSt13random_deviceC2Ev:               # @_ZNSt13random_deviceC2Ev
.Lfunc_begin11:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception11
# %bb.0:
	addi	sp, sp, -48
	.cfi_def_cfa_offset 48
	sw	ra, 44(sp)                      # 4-byte Folded Spill
	sw	s0, 40(sp)                      # 4-byte Folded Spill
	sw	s1, 36(sp)                      # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	addi	s1, sp, 20
	sw	s1, 12(sp)
	lui	a1, 398950
	addi	a1, a1, 1380
	sw	a1, 20(sp)
	lui	a1, 1863
	addi	a1, a1, -907
	sw	a1, 24(sp)
	li	a1, 7
	sw	a1, 16(sp)
.Ltmp632:
	addi	a1, sp, 12
	call	_ZNSt13random_device7_M_initERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
.Ltmp633:
# %bb.1:
	lw	a0, 12(sp)
	beq	a0, s1, .LBB17_3
# %bb.2:
	call	_ZdlPv
.LBB17_3:
	lw	ra, 44(sp)                      # 4-byte Folded Reload
	lw	s0, 40(sp)                      # 4-byte Folded Reload
	lw	s1, 36(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 48
	ret
.LBB17_4:
.Ltmp634:
	lw	a1, 12(sp)
	mv	s0, a0
	beq	a1, s1, .LBB17_6
# %bb.5:
	mv	a0, a1
	call	_ZdlPv
.LBB17_6:
	mv	a0, s0
	call	_Unwind_Resume
.Lfunc_end17:
	.size	_ZNSt13random_deviceC2Ev, .Lfunc_end17-_ZNSt13random_deviceC2Ev
	.cfi_endproc
	.section	.gcc_except_table._ZNSt13random_deviceC2Ev,"aG",@progbits,_ZNSt13random_deviceC2Ev,comdat
	.p2align	2, 0x0
GCC_except_table17:
.Lexception11:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end11-.Lcst_begin11
.Lcst_begin11:
	.word	.Ltmp632-.Lfunc_begin11         # >> Call Site 1 <<
	.word	.Ltmp633-.Ltmp632               #   Call between .Ltmp632 and .Ltmp633
	.word	.Ltmp634-.Lfunc_begin11         #     jumps to .Ltmp634
	.byte	0                               #   On action: cleanup
	.word	.Ltmp633-.Lfunc_begin11         # >> Call Site 2 <<
	.word	.Lfunc_end17-.Ltmp633           #   Call between .Ltmp633 and .Lfunc_end17
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end11:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EEclEv,"axG",@progbits,_ZNSt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EEclEv,comdat
	.weak	_ZNSt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EEclEv # -- Begin function _ZNSt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EEclEv
	.p2align	1
	.type	_ZNSt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EEclEv,@function
_ZNSt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EEclEv: # @_ZNSt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EEclEv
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
	addi	a1, a0, 2047
	lw	a0, 449(a1)
	li	a2, 624
	addi	s1, a1, 449
	bltu	a0, a2, .LBB18_2
# %bb.1:
	mv	a0, s0
	call	_ZNSt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EE11_M_gen_randEv
	lw	a0, 0(s1)
.LBB18_2:
	addi	a1, a0, 1
	sw	a1, 0(s1)
	slli	a0, a0, 2
	add	a0, a0, s0
	lw	a0, 0(a0)
	srli	a1, a0, 11
	xor	a0, a0, a1
	slli	a1, a0, 7
	lui	a2, 643781
	addi	a2, a2, 1664
	and	a1, a1, a2
	xor	a0, a0, a1
	slli	a1, a0, 15
	lui	a2, 982112
	and	a1, a1, a2
	xor	a0, a0, a1
	srli	a1, a0, 18
	xor	a0, a0, a1
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	lw	s1, 4(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.Lfunc_end18:
	.size	_ZNSt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EEclEv, .Lfunc_end18-_ZNSt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EEclEv
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSt24uniform_int_distributionIiEclISt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EEEEiRT_,"axG",@progbits,_ZNSt24uniform_int_distributionIiEclISt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EEEEiRT_,comdat
	.weak	_ZNSt24uniform_int_distributionIiEclISt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EEEEiRT_ # -- Begin function _ZNSt24uniform_int_distributionIiEclISt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EEEEiRT_
	.p2align	1
	.type	_ZNSt24uniform_int_distributionIiEclISt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EEEEiRT_,@function
_ZNSt24uniform_int_distributionIiEclISt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EEEEiRT_: # @_ZNSt24uniform_int_distributionIiEclISt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EEEEiRT_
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
	mv	s0, a0
	lw	a0, 4(a0)
	lw	a2, 0(s0)
	sub	a0, a0, a2
	addi	a2, a0, 1
	bnez	a2, .LBB19_4
# %bb.1:
	addi	a2, a1, 2047
	lw	a0, 449(a2)
	li	a3, 624
	addi	s1, a2, 449
	bltu	a0, a3, .LBB19_3
# %bb.2:
	mv	a0, a1
	mv	s2, a1
	call	_ZNSt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EE11_M_gen_randEv
	mv	a1, s2
	lw	a0, 0(s1)
.LBB19_3:
	addi	a2, a0, 1
	sw	a2, 0(s1)
	slli	a0, a0, 2
	add	a0, a0, a1
	lw	a0, 0(a0)
	srli	a1, a0, 11
	xor	a0, a0, a1
	slli	a1, a0, 7
	lui	a2, 643781
	addi	a2, a2, 1664
	and	a1, a1, a2
	xor	a0, a0, a1
	slli	a1, a0, 15
	lui	a2, 982112
	and	a1, a1, a2
	xor	a0, a0, a1
	srli	a1, a0, 18
	xor	a0, a0, a1
	j	.LBB19_5
.LBB19_4:
	mv	a0, a1
	mv	a1, a2
	call	_ZNSt24uniform_int_distributionIiE5_S_ndIySt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EEjEET1_RT0_S4_
.LBB19_5:
	lw	a1, 0(s0)
	add	a0, a0, a1
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	lw	s1, 4(sp)                       # 4-byte Folded Reload
	lw	s2, 0(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.Lfunc_end19:
	.size	_ZNSt24uniform_int_distributionIiEclISt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EEEEiRT_, .Lfunc_end19-_ZNSt24uniform_int_distributionIiEclISt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EEEEiRT_
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSt23mersenne_twister_engineIyLj64ELj312ELj156ELj31ELy13043109905998158313ELj29ELy6148914691236517205ELj17ELy8202884508482404352ELj37ELy18444473444759240704ELj43ELy6364136223846793005EEclEv,"axG",@progbits,_ZNSt23mersenne_twister_engineIyLj64ELj312ELj156ELj31ELy13043109905998158313ELj29ELy6148914691236517205ELj17ELy8202884508482404352ELj37ELy18444473444759240704ELj43ELy6364136223846793005EEclEv,comdat
	.weak	_ZNSt23mersenne_twister_engineIyLj64ELj312ELj156ELj31ELy13043109905998158313ELj29ELy6148914691236517205ELj17ELy8202884508482404352ELj37ELy18444473444759240704ELj43ELy6364136223846793005EEclEv # -- Begin function _ZNSt23mersenne_twister_engineIyLj64ELj312ELj156ELj31ELy13043109905998158313ELj29ELy6148914691236517205ELj17ELy8202884508482404352ELj37ELy18444473444759240704ELj43ELy6364136223846793005EEclEv
	.p2align	1
	.type	_ZNSt23mersenne_twister_engineIyLj64ELj312ELj156ELj31ELy13043109905998158313ELj29ELy6148914691236517205ELj17ELy8202884508482404352ELj37ELy18444473444759240704ELj43ELy6364136223846793005EEclEv,@function
_ZNSt23mersenne_twister_engineIyLj64ELj312ELj156ELj31ELy13043109905998158313ELj29ELy6148914691236517205ELj17ELy8202884508482404352ELj37ELy18444473444759240704ELj43ELy6364136223846793005EEclEv: # @_ZNSt23mersenne_twister_engineIyLj64ELj312ELj156ELj31ELy13043109905998158313ELj29ELy6148914691236517205ELj17ELy8202884508482404352ELj37ELy18444473444759240704ELj43ELy6364136223846793005EEclEv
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
	addi	a1, a0, 2047
	lw	a0, 449(a1)
	li	a2, 312
	addi	s1, a1, 449
	bltu	a0, a2, .LBB20_2
# %bb.1:
	mv	a0, s0
	call	_ZNSt23mersenne_twister_engineIyLj64ELj312ELj156ELj31ELy13043109905998158313ELj29ELy6148914691236517205ELj17ELy8202884508482404352ELj37ELy18444473444759240704ELj43ELy6364136223846793005EE11_M_gen_randEv
	lw	a0, 0(s1)
.LBB20_2:
	slli	a1, a0, 3
	add	a1, a1, s0
	lw	a2, 4(a1)
	lw	a1, 0(a1)
	slli	a3, a2, 3
	srli	a4, a1, 29
	or	a3, a3, a4
	srli	a4, a2, 29
	lui	a5, 349525
	addi	a5, a5, 1365
	and	a3, a3, a5
	andi	a4, a4, 5
	xor	a1, a1, a3
	xor	a2, a2, a4
	slli	a3, a2, 17
	srli	a4, a1, 15
	or	a3, a3, a4
	slli	a4, a1, 17
	lui	a5, 466280
	addi	a5, a5, -1
	and	a3, a3, a5
	lui	a5, 973408
	and	a4, a4, a5
	xor	a2, a2, a3
	xor	a4, a4, a1
	slli	a1, a4, 5
	lui	a3, 1048447
	addi	a3, a3, -288
	and	a1, a1, a3
	addi	a3, a0, 1
	xor	a1, a1, a2
	srli	a0, a1, 11
	xor	a0, a0, a4
	sw	a3, 0(s1)
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	lw	s1, 4(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.Lfunc_end20:
	.size	_ZNSt23mersenne_twister_engineIyLj64ELj312ELj156ELj31ELy13043109905998158313ELj29ELy6148914691236517205ELj17ELy8202884508482404352ELj37ELy18444473444759240704ELj43ELy6364136223846793005EEclEv, .Lfunc_end20-_ZNSt23mersenne_twister_engineIyLj64ELj312ELj156ELj31ELy13043109905998158313ELj29ELy6148914691236517205ELj17ELy8202884508482404352ELj37ELy18444473444759240704ELj43ELy6364136223846793005EEclEv
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSt6vectorIiNSt3pmr21polymorphic_allocatorIiEEED2Ev,"axG",@progbits,_ZNSt6vectorIiNSt3pmr21polymorphic_allocatorIiEEED2Ev,comdat
	.weak	_ZNSt6vectorIiNSt3pmr21polymorphic_allocatorIiEEED2Ev # -- Begin function _ZNSt6vectorIiNSt3pmr21polymorphic_allocatorIiEEED2Ev
	.p2align	1
	.type	_ZNSt6vectorIiNSt3pmr21polymorphic_allocatorIiEEED2Ev,@function
_ZNSt6vectorIiNSt3pmr21polymorphic_allocatorIiEEED2Ev: # @_ZNSt6vectorIiNSt3pmr21polymorphic_allocatorIiEEED2Ev
.Lfunc_begin12:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception12
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	.cfi_offset ra, -4
	lw	a1, 4(a0)
	beqz	a1, .LBB21_2
# %bb.1:
	lw	a4, 0(a0)
	lw	a2, 0(a4)
	lw	a0, 12(a0)
	lw	a5, 12(a2)
	sub	a2, a0, a1
.Ltmp635:
	li	a3, 4
	mv	a0, a4
	jalr	a5
.Ltmp636:
.LBB21_2:
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.LBB21_3:
.Ltmp637:
	call	__clang_call_terminate
.Lfunc_end21:
	.size	_ZNSt6vectorIiNSt3pmr21polymorphic_allocatorIiEEED2Ev, .Lfunc_end21-_ZNSt6vectorIiNSt3pmr21polymorphic_allocatorIiEEED2Ev
	.cfi_endproc
	.section	.gcc_except_table._ZNSt6vectorIiNSt3pmr21polymorphic_allocatorIiEEED2Ev,"aG",@progbits,_ZNSt6vectorIiNSt3pmr21polymorphic_allocatorIiEEED2Ev,comdat
	.p2align	2, 0x0
GCC_except_table21:
.Lexception12:
	.byte	255                             # @LPStart Encoding = omit
	.byte	155                             # @TType Encoding = indirect pcrel sdata4
	.uleb128 .Lttbase6-.Lttbaseref6
.Lttbaseref6:
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end12-.Lcst_begin12
.Lcst_begin12:
	.word	.Ltmp635-.Lfunc_begin12         # >> Call Site 1 <<
	.word	.Ltmp636-.Ltmp635               #   Call between .Ltmp635 and .Ltmp636
	.word	.Ltmp637-.Lfunc_begin12         #     jumps to .Ltmp637
	.byte	1                               #   On action: 1
.Lcst_end12:
	.byte	1                               # >> Action Record 1 <<
                                        #   Catch TypeInfo 1
	.byte	0                               #   No further actions
	.p2align	2, 0x0
                                        # >> Catch TypeInfos <<
	.word	0                               # TypeInfo 1
.Lttbase6:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEjcRKS3_,"axG",@progbits,_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEjcRKS3_,comdat
	.weak	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEjcRKS3_ # -- Begin function _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEjcRKS3_
	.p2align	1
	.type	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEjcRKS3_,@function
_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEjcRKS3_: # @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEjcRKS3_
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
	mv	s2, a2
	mv	s0, a1
	mv	s3, a0
	addi	s1, a0, 8
	li	a0, 16
	sw	s1, 0(s3)
	bltu	a1, a0, .LBB22_4
# %bb.1:
	bltz	s0, .LBB22_10
# %bb.2:
	addi	a0, s0, 1
	bltz	a0, .LBB22_9
# %bb.3:
	call	_Znwj
	mv	s1, a0
	sw	a0, 0(s3)
	sw	s0, 8(s3)
	j	.LBB22_7
.LBB22_4:
	beqz	s0, .LBB22_8
# %bb.5:
	li	a0, 1
	bne	s0, a0, .LBB22_7
# %bb.6:
	sb	s2, 0(s1)
	j	.LBB22_8
.LBB22_7:
	mv	a0, s1
	mv	a1, s2
	mv	a2, s0
	call	memset
.LBB22_8:
	sw	s0, 4(s3)
	add	s0, s0, s1
	sb	zero, 0(s0)
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB22_9:
	call	_ZSt17__throw_bad_allocv
.LBB22_10:
	lui	a0, %hi(.L.str.19)
	addi	a0, a0, %lo(.L.str.19)
	call	_ZSt20__throw_length_errorPKc
.Lfunc_end22:
	.size	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEjcRKS3_, .Lfunc_end22-_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEjcRKS3_
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSt3mapIiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEESt4lessIiENS5_ISt4pairIKiS7_EEEEixEOi,"axG",@progbits,_ZNSt3mapIiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEESt4lessIiENS5_ISt4pairIKiS7_EEEEixEOi,comdat
	.weak	_ZNSt3mapIiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEESt4lessIiENS5_ISt4pairIKiS7_EEEEixEOi # -- Begin function _ZNSt3mapIiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEESt4lessIiENS5_ISt4pairIKiS7_EEEEixEOi
	.p2align	1
	.type	_ZNSt3mapIiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEESt4lessIiENS5_ISt4pairIKiS7_EEEEixEOi,@function
_ZNSt3mapIiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEESt4lessIiENS5_ISt4pairIKiS7_EEEEixEOi: # @_ZNSt3mapIiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEESt4lessIiENS5_ISt4pairIKiS7_EEEEixEOi
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	.cfi_offset ra, -4
	lw	a5, 12(a0)
	mv	a6, a1
	addi	a1, a0, 8
	beqz	a5, .LBB23_7
# %bb.1:
	lw	a4, 0(a6)
	mv	a7, a1
	j	.LBB23_3
.LBB23_2:                               #   in Loop: Header=BB23_3 Depth=1
	add	a2, a2, a5
	lw	a5, 0(a2)
	beqz	a5, .LBB23_5
.LBB23_3:                               # =>This Inner Loop Header: Depth=1
	lw	a3, 16(a5)
	li	a2, 12
	blt	a3, a4, .LBB23_2
# %bb.4:                                #   in Loop: Header=BB23_3 Depth=1
	li	a2, 8
	mv	a7, a5
	j	.LBB23_2
.LBB23_5:
	beq	a7, a1, .LBB23_7
# %bb.6:
	lw	a2, 16(a7)
	mv	a1, a7
	bge	a4, a2, .LBB23_8
.LBB23_7:
	sw	a6, 8(sp)
	lui	a2, %hi(_ZSt19piecewise_construct)
	addi	a2, a2, %lo(_ZSt19piecewise_construct)
	addi	a3, sp, 8
	addi	a4, sp, 7
	call	_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE22_M_emplace_hint_uniqueIJRKSt21piecewise_construct_tSt5tupleIJOiEESL_IJEEEEESt17_Rb_tree_iteratorISA_ESt23_Rb_tree_const_iteratorISA_EDpOT_
	mv	a7, a0
.LBB23_8:
	addi	a0, a7, 20
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.Lfunc_end23:
	.size	_ZNSt3mapIiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEESt4lessIiENS5_ISt4pairIKiS7_EEEEixEOi, .Lfunc_end23-_ZNSt3mapIiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEESt4lessIiENS5_ISt4pairIKiS7_EEEEixEOi
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSt3mapIiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEESt4lessIiENS5_ISt4pairIKiS7_EEEE5eraseERSB_,"axG",@progbits,_ZNSt3mapIiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEESt4lessIiENS5_ISt4pairIKiS7_EEEE5eraseERSB_,comdat
	.weak	_ZNSt3mapIiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEESt4lessIiENS5_ISt4pairIKiS7_EEEE5eraseERSB_ # -- Begin function _ZNSt3mapIiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEESt4lessIiENS5_ISt4pairIKiS7_EEEE5eraseERSB_
	.p2align	1
	.type	_ZNSt3mapIiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEESt4lessIiENS5_ISt4pairIKiS7_EEEE5eraseERSB_,@function
_ZNSt3mapIiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEESt4lessIiENS5_ISt4pairIKiS7_EEEE5eraseERSB_: # @_ZNSt3mapIiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEESt4lessIiENS5_ISt4pairIKiS7_EEEE5eraseERSB_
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
	mv	s1, a0
	lw	a3, 12(a0)
	addi	a0, a0, 8
	beqz	a3, .LBB24_6
# %bb.1:
	lw	a1, 0(a1)
	j	.LBB24_3
.LBB24_2:                               #   in Loop: Header=BB24_3 Depth=1
	addi	a2, a3, 12
	lw	a3, 0(a2)
	beqz	a3, .LBB24_6
.LBB24_3:                               # =>This Inner Loop Header: Depth=1
	lw	a2, 16(a3)
	blt	a2, a1, .LBB24_2
# %bb.4:                                #   in Loop: Header=BB24_3 Depth=1
	bge	a1, a2, .LBB24_9
# %bb.5:                                #   in Loop: Header=BB24_3 Depth=1
	addi	a2, a3, 8
	mv	a0, a3
	lw	a3, 0(a2)
	bnez	a3, .LBB24_3
.LBB24_6:
	mv	a3, a0
.LBB24_7:
	mv	a2, a0
.LBB24_8:
	lw	s0, 24(s1)
	mv	a0, s1
	mv	a1, a3
	call	_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE12_M_erase_auxESt23_Rb_tree_const_iteratorISA_ESI_
	lw	a0, 24(s1)
	sub	a0, s0, a0
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	lw	s1, 4(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.LBB24_9:
	lw	a2, 8(a3)
	lw	a4, 12(a3)
	bnez	a2, .LBB24_12
.LBB24_10:
	bnez	a4, .LBB24_15
	j	.LBB24_7
.LBB24_11:                              #   in Loop: Header=BB24_12 Depth=1
	add	a2, a2, a5
	lw	a2, 0(a2)
	beqz	a2, .LBB24_10
.LBB24_12:                              # =>This Inner Loop Header: Depth=1
	lw	s0, 16(a2)
	li	a5, 12
	blt	s0, a1, .LBB24_11
# %bb.13:                               #   in Loop: Header=BB24_12 Depth=1
	li	a5, 8
	mv	a3, a2
	j	.LBB24_11
.LBB24_14:                              #   in Loop: Header=BB24_15 Depth=1
	add	a4, a4, a5
	lw	a4, 0(a4)
	mv	a0, a2
	beqz	a4, .LBB24_8
.LBB24_15:                              # =>This Inner Loop Header: Depth=1
	lw	s0, 16(a4)
	li	a5, 8
	mv	a2, a4
	blt	a1, s0, .LBB24_14
# %bb.16:                               #   in Loop: Header=BB24_15 Depth=1
	li	a5, 12
	mv	a2, a0
	j	.LBB24_14
.Lfunc_end24:
	.size	_ZNSt3mapIiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEESt4lessIiENS5_ISt4pairIKiS7_EEEE5eraseERSB_, .Lfunc_end24-_ZNSt3mapIiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEESt4lessIiENS5_ISt4pairIKiS7_EEEE5eraseERSB_
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSt3mapIiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEESt4lessIiENS5_ISt4pairIKiS7_EEEED2Ev,"axG",@progbits,_ZNSt3mapIiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEESt4lessIiENS5_ISt4pairIKiS7_EEEED2Ev,comdat
	.weak	_ZNSt3mapIiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEESt4lessIiENS5_ISt4pairIKiS7_EEEED2Ev # -- Begin function _ZNSt3mapIiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEESt4lessIiENS5_ISt4pairIKiS7_EEEED2Ev
	.p2align	1
	.type	_ZNSt3mapIiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEESt4lessIiENS5_ISt4pairIKiS7_EEEED2Ev,@function
_ZNSt3mapIiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEESt4lessIiENS5_ISt4pairIKiS7_EEEED2Ev: # @_ZNSt3mapIiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEESt4lessIiENS5_ISt4pairIKiS7_EEEED2Ev
.Lfunc_begin13:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception13
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	.cfi_offset ra, -4
	lw	a1, 12(a0)
.Ltmp638:
	call	_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE8_M_eraseEPSt13_Rb_tree_nodeISA_E
.Ltmp639:
# %bb.1:
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.LBB25_2:
.Ltmp640:
	call	__clang_call_terminate
.Lfunc_end25:
	.size	_ZNSt3mapIiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEESt4lessIiENS5_ISt4pairIKiS7_EEEED2Ev, .Lfunc_end25-_ZNSt3mapIiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEESt4lessIiENS5_ISt4pairIKiS7_EEEED2Ev
	.cfi_endproc
	.section	.gcc_except_table._ZNSt3mapIiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEESt4lessIiENS5_ISt4pairIKiS7_EEEED2Ev,"aG",@progbits,_ZNSt3mapIiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEESt4lessIiENS5_ISt4pairIKiS7_EEEED2Ev,comdat
	.p2align	2, 0x0
GCC_except_table25:
.Lexception13:
	.byte	255                             # @LPStart Encoding = omit
	.byte	155                             # @TType Encoding = indirect pcrel sdata4
	.uleb128 .Lttbase7-.Lttbaseref7
.Lttbaseref7:
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end13-.Lcst_begin13
.Lcst_begin13:
	.word	.Ltmp638-.Lfunc_begin13         # >> Call Site 1 <<
	.word	.Ltmp639-.Ltmp638               #   Call between .Ltmp638 and .Ltmp639
	.word	.Ltmp640-.Lfunc_begin13         #     jumps to .Ltmp640
	.byte	1                               #   On action: 1
.Lcst_end13:
	.byte	1                               # >> Action Record 1 <<
                                        #   Catch TypeInfo 1
	.byte	0                               #   No further actions
	.p2align	2, 0x0
                                        # >> Catch TypeInfos <<
	.word	0                               # TypeInfo 1
.Lttbase7:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSt7__cxx114listIiNSt3pmr21polymorphic_allocatorIiEEE9push_backERKi,"axG",@progbits,_ZNSt7__cxx114listIiNSt3pmr21polymorphic_allocatorIiEEE9push_backERKi,comdat
	.weak	_ZNSt7__cxx114listIiNSt3pmr21polymorphic_allocatorIiEEE9push_backERKi # -- Begin function _ZNSt7__cxx114listIiNSt3pmr21polymorphic_allocatorIiEEE9push_backERKi
	.p2align	1
	.type	_ZNSt7__cxx114listIiNSt3pmr21polymorphic_allocatorIiEEE9push_backERKi,@function
_ZNSt7__cxx114listIiNSt3pmr21polymorphic_allocatorIiEEE9push_backERKi: # @_ZNSt7__cxx114listIiNSt3pmr21polymorphic_allocatorIiEEE9push_backERKi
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
	mv	s0, a0
	lw	a0, 0(a0)
	lw	a2, 0(a0)
	lw	a3, 8(a2)
	mv	s1, a1
	addi	s2, s0, 4
	li	a1, 12
	li	a2, 4
	jalr	a3
	lw	a1, 0(s1)
	sw	a1, 8(a0)
	mv	a1, s2
	call	_ZNSt8__detail15_List_node_base7_M_hookEPS0_
	lw	a0, 12(s0)
	addi	a0, a0, 1
	sw	a0, 12(s0)
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	lw	s1, 4(sp)                       # 4-byte Folded Reload
	lw	s2, 0(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.Lfunc_end26:
	.size	_ZNSt7__cxx114listIiNSt3pmr21polymorphic_allocatorIiEEE9push_backERKi, .Lfunc_end26-_ZNSt7__cxx114listIiNSt3pmr21polymorphic_allocatorIiEEE9push_backERKi
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSt7__cxx114listIiNSt3pmr21polymorphic_allocatorIiEEE4sortEv,"axG",@progbits,_ZNSt7__cxx114listIiNSt3pmr21polymorphic_allocatorIiEEE4sortEv,comdat
	.weak	_ZNSt7__cxx114listIiNSt3pmr21polymorphic_allocatorIiEEE4sortEv # -- Begin function _ZNSt7__cxx114listIiNSt3pmr21polymorphic_allocatorIiEEE4sortEv
	.p2align	1
	.type	_ZNSt7__cxx114listIiNSt3pmr21polymorphic_allocatorIiEEE4sortEv,@function
_ZNSt7__cxx114listIiNSt3pmr21polymorphic_allocatorIiEEE4sortEv: # @_ZNSt7__cxx114listIiNSt3pmr21polymorphic_allocatorIiEEE4sortEv
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -560
	.cfi_def_cfa_offset 560
	sw	ra, 556(sp)                     # 4-byte Folded Spill
	sw	s0, 552(sp)                     # 4-byte Folded Spill
	sw	s1, 548(sp)                     # 4-byte Folded Spill
	sw	s2, 544(sp)                     # 4-byte Folded Spill
	sw	s3, 540(sp)                     # 4-byte Folded Spill
	sw	s4, 536(sp)                     # 4-byte Folded Spill
	sw	s5, 532(sp)                     # 4-byte Folded Spill
	sw	s6, 528(sp)                     # 4-byte Folded Spill
	sw	s7, 524(sp)                     # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	.cfi_offset s4, -24
	.cfi_offset s5, -28
	.cfi_offset s6, -32
	.cfi_offset s7, -36
	lw	a1, 4(a0)
	addi	s2, a0, 4
	beq	a1, s2, .LBB27_24
# %bb.1:
	lw	a0, 0(a1)
	beq	a0, s2, .LBB27_24
# %bb.2:
	addi	a0, sp, 516
	sw	a0, 520(sp)
	sw	a0, 516(sp)
	addi	a0, sp, 4
	addi	a2, sp, 516
.LBB27_3:                               # =>This Inner Loop Header: Depth=1
	sw	a0, 4(a0)
	sw	a0, 0(a0)
	addi	a0, a0, 8
	bne	a0, a2, .LBB27_3
# %bb.4:
	li	s6, 0
	addi	s5, sp, 516
	j	.LBB27_8
.LBB27_5:                               #   in Loop: Header=BB27_8 Depth=1
	li	s0, 8
.LBB27_6:                               #   in Loop: Header=BB27_8 Depth=1
	seqz	s7, s6
	addi	a0, sp, 516
	mv	a1, s4
	call	_ZNSt8__detail15_List_node_base4swapERS0_S1_
.LBB27_7:                               #   in Loop: Header=BB27_8 Depth=1
	lw	a1, 0(s2)
	add	s6, s6, s0
	beq	a1, s2, .LBB27_22
.LBB27_8:                               # =>This Loop Header: Depth=1
                                        #     Child Loop BB27_11 Depth 2
                                        #       Child Loop BB27_14 Depth 3
	lw	a2, 0(a1)
	addi	s4, sp, 4
	add	s3, s4, s6
	addi	a0, sp, 516
	call	_ZNSt8__detail15_List_node_base11_M_transferEPS0_S1_
	beqz	s6, .LBB27_5
# %bb.9:                                #   in Loop: Header=BB27_8 Depth=1
	addi	a0, sp, 4
	j	.LBB27_11
.LBB27_10:                              #   in Loop: Header=BB27_11 Depth=2
	addi	a0, sp, 516
	mv	a1, s4
	call	_ZNSt8__detail15_List_node_base4swapERS0_S1_
	addi	a0, s4, 8
	beq	a0, s3, .LBB27_21
.LBB27_11:                              #   Parent Loop BB27_8 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB27_14 Depth 3
	mv	s4, a0
	lw	s7, 0(a0)
	beq	s7, a0, .LBB27_20
# %bb.12:                               #   in Loop: Header=BB27_11 Depth=2
	lw	a1, 516(sp)
	beq	a1, s5, .LBB27_10
# %bb.13:                               #   in Loop: Header=BB27_11 Depth=2
	mv	s0, s7
.LBB27_14:                              #   Parent Loop BB27_8 Depth=1
                                        #     Parent Loop BB27_11 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	lw	a0, 8(a1)
	lw	a2, 8(s0)
	bge	a0, a2, .LBB27_16
# %bb.15:                               #   in Loop: Header=BB27_14 Depth=3
	lw	s1, 0(a1)
	mv	a0, s0
	mv	a2, s1
	call	_ZNSt8__detail15_List_node_base11_M_transferEPS0_S1_
	mv	a1, s1
	bne	s1, s5, .LBB27_17
	j	.LBB27_18
.LBB27_16:                              #   in Loop: Header=BB27_14 Depth=3
	lw	s0, 0(s0)
	beq	a1, s5, .LBB27_18
.LBB27_17:                              #   in Loop: Header=BB27_14 Depth=3
	bne	s0, s4, .LBB27_14
.LBB27_18:                              #   in Loop: Header=BB27_11 Depth=2
	beq	a1, s5, .LBB27_10
# %bb.19:                               #   in Loop: Header=BB27_11 Depth=2
	addi	a2, sp, 516
	mv	a0, s4
	call	_ZNSt8__detail15_List_node_base11_M_transferEPS0_S1_
	j	.LBB27_10
.LBB27_20:                              #   in Loop: Header=BB27_8 Depth=1
	li	s0, 0
	j	.LBB27_6
.LBB27_21:                              #   in Loop: Header=BB27_8 Depth=1
	xor	a0, s7, s4
	snez	s7, a0
	snez	s0, a0
	addi	a0, sp, 516
	mv	a1, s3
	call	_ZNSt8__detail15_List_node_base4swapERS0_S1_
	slli	s0, s0, 3
	j	.LBB27_7
.LBB27_22:
	li	a0, 8
	bne	s6, a0, .LBB27_25
.LBB27_23:
	slli	s7, s7, 3
	add	a0, s7, s3
	addi	a0, a0, -8
	mv	a1, s2
	call	_ZNSt8__detail15_List_node_base4swapERS0_S1_
.LBB27_24:
	lw	ra, 556(sp)                     # 4-byte Folded Reload
	lw	s0, 552(sp)                     # 4-byte Folded Reload
	lw	s1, 548(sp)                     # 4-byte Folded Reload
	lw	s2, 544(sp)                     # 4-byte Folded Reload
	lw	s3, 540(sp)                     # 4-byte Folded Reload
	lw	s4, 536(sp)                     # 4-byte Folded Reload
	lw	s5, 532(sp)                     # 4-byte Folded Reload
	lw	s6, 528(sp)                     # 4-byte Folded Reload
	lw	s7, 524(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 560
	ret
.LBB27_25:
	addi	s5, sp, 4
	add	s6, s6, s5
	addi	a0, sp, 12
	j	.LBB27_27
.LBB27_26:                              #   in Loop: Header=BB27_27 Depth=1
	addi	a0, s4, 8
	mv	s5, s4
	beq	a0, s6, .LBB27_23
.LBB27_27:                              # =>This Loop Header: Depth=1
                                        #     Child Loop BB27_29 Depth 2
	lw	a1, 0(s5)
	lw	s0, 8(s5)
	mv	s4, a0
	xor	a0, a1, s5
	snez	a0, a0
	beq	s0, s4, .LBB27_34
# %bb.28:                               #   in Loop: Header=BB27_27 Depth=1
	beq	a1, s5, .LBB27_34
.LBB27_29:                              #   Parent Loop BB27_27 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	lw	a0, 8(a1)
	lw	a2, 8(s0)
	bge	a0, a2, .LBB27_31
# %bb.30:                               #   in Loop: Header=BB27_29 Depth=2
	lw	s1, 0(a1)
	mv	a0, s0
	mv	a2, s1
	call	_ZNSt8__detail15_List_node_base11_M_transferEPS0_S1_
	mv	a1, s1
	j	.LBB27_32
.LBB27_31:                              #   in Loop: Header=BB27_29 Depth=2
	lw	s0, 0(s0)
.LBB27_32:                              #   in Loop: Header=BB27_29 Depth=2
	xor	a0, a1, s5
	snez	a0, a0
	beq	a1, s5, .LBB27_34
# %bb.33:                               #   in Loop: Header=BB27_29 Depth=2
	bne	s0, s4, .LBB27_29
.LBB27_34:                              #   in Loop: Header=BB27_27 Depth=1
	beqz	a0, .LBB27_26
# %bb.35:                               #   in Loop: Header=BB27_27 Depth=1
	mv	a0, s4
	mv	a2, s5
	call	_ZNSt8__detail15_List_node_base11_M_transferEPS0_S1_
	j	.LBB27_26
.Lfunc_end27:
	.size	_ZNSt7__cxx114listIiNSt3pmr21polymorphic_allocatorIiEEE4sortEv, .Lfunc_end27-_ZNSt7__cxx114listIiNSt3pmr21polymorphic_allocatorIiEEE4sortEv
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSt7__cxx1110_List_baseIiNSt3pmr21polymorphic_allocatorIiEEED2Ev,"axG",@progbits,_ZNSt7__cxx1110_List_baseIiNSt3pmr21polymorphic_allocatorIiEEED2Ev,comdat
	.weak	_ZNSt7__cxx1110_List_baseIiNSt3pmr21polymorphic_allocatorIiEEED2Ev # -- Begin function _ZNSt7__cxx1110_List_baseIiNSt3pmr21polymorphic_allocatorIiEEED2Ev
	.p2align	1
	.type	_ZNSt7__cxx1110_List_baseIiNSt3pmr21polymorphic_allocatorIiEEED2Ev,@function
_ZNSt7__cxx1110_List_baseIiNSt3pmr21polymorphic_allocatorIiEEED2Ev: # @_ZNSt7__cxx1110_List_baseIiNSt3pmr21polymorphic_allocatorIiEEED2Ev
.Lfunc_begin14:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception14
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
	mv	s2, a0
	lw	a1, 4(a0)
	addi	s1, a0, 4
.LBB28_1:                               # =>This Inner Loop Header: Depth=1
	beq	a1, s1, .LBB28_3
# %bb.2:                                #   in Loop: Header=BB28_1 Depth=1
	lw	a0, 0(s2)
	lw	a2, 0(a0)
	lw	s0, 0(a1)
	lw	a4, 12(a2)
.Ltmp641:
	li	a2, 12
	li	a3, 4
	jalr	a4
.Ltmp642:
	mv	a1, s0
	j	.LBB28_1
.LBB28_3:
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	lw	s1, 4(sp)                       # 4-byte Folded Reload
	lw	s2, 0(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.LBB28_4:
.Ltmp643:
	call	__clang_call_terminate
.Lfunc_end28:
	.size	_ZNSt7__cxx1110_List_baseIiNSt3pmr21polymorphic_allocatorIiEEED2Ev, .Lfunc_end28-_ZNSt7__cxx1110_List_baseIiNSt3pmr21polymorphic_allocatorIiEEED2Ev
	.cfi_endproc
	.section	.gcc_except_table._ZNSt7__cxx1110_List_baseIiNSt3pmr21polymorphic_allocatorIiEEED2Ev,"aG",@progbits,_ZNSt7__cxx1110_List_baseIiNSt3pmr21polymorphic_allocatorIiEEED2Ev,comdat
	.p2align	2, 0x0
GCC_except_table28:
.Lexception14:
	.byte	255                             # @LPStart Encoding = omit
	.byte	155                             # @TType Encoding = indirect pcrel sdata4
	.uleb128 .Lttbase8-.Lttbaseref8
.Lttbaseref8:
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end14-.Lcst_begin14
.Lcst_begin14:
	.word	.Ltmp641-.Lfunc_begin14         # >> Call Site 1 <<
	.word	.Ltmp642-.Ltmp641               #   Call between .Ltmp641 and .Ltmp642
	.word	.Ltmp643-.Lfunc_begin14         #     jumps to .Ltmp643
	.byte	1                               #   On action: 1
.Lcst_end14:
	.byte	1                               # >> Action Record 1 <<
                                        #   Catch TypeInfo 1
	.byte	0                               #   No further actions
	.p2align	2, 0x0
                                        # >> Catch TypeInfos <<
	.word	0                               # TypeInfo 1
.Lttbase8:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSt6gsliceC2EjRKSt8valarrayIjES3_,"axG",@progbits,_ZNSt6gsliceC2EjRKSt8valarrayIjES3_,comdat
	.weak	_ZNSt6gsliceC2EjRKSt8valarrayIjES3_ # -- Begin function _ZNSt6gsliceC2EjRKSt8valarrayIjES3_
	.p2align	1
	.type	_ZNSt6gsliceC2EjRKSt8valarrayIjES3_,@function
_ZNSt6gsliceC2EjRKSt8valarrayIjES3_:    # @_ZNSt6gsliceC2EjRKSt8valarrayIjES3_
.Lfunc_begin15:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception15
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
	mv	s3, a3
	mv	s4, a2
	mv	s0, a1
	mv	s2, a0
	li	a0, 32
	call	_Znwj
	mv	s1, a0
.Ltmp644:
	mv	a1, s0
	mv	a2, s4
	mv	a3, s3
	call	_ZNSt6gslice8_IndexerC1EjRKSt8valarrayIjES4_
.Ltmp645:
# %bb.1:
	sw	s1, 0(s2)
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB29_2:
.Ltmp646:
	mv	s0, a0
	mv	a0, s1
	call	_ZdlPv
	mv	a0, s0
	call	_Unwind_Resume
.Lfunc_end29:
	.size	_ZNSt6gsliceC2EjRKSt8valarrayIjES3_, .Lfunc_end29-_ZNSt6gsliceC2EjRKSt8valarrayIjES3_
	.cfi_endproc
	.section	.gcc_except_table._ZNSt6gsliceC2EjRKSt8valarrayIjES3_,"aG",@progbits,_ZNSt6gsliceC2EjRKSt8valarrayIjES3_,comdat
	.p2align	2, 0x0
GCC_except_table29:
.Lexception15:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end15-.Lcst_begin15
.Lcst_begin15:
	.word	.Lfunc_begin15-.Lfunc_begin15   # >> Call Site 1 <<
	.word	.Ltmp644-.Lfunc_begin15         #   Call between .Lfunc_begin15 and .Ltmp644
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp644-.Lfunc_begin15         # >> Call Site 2 <<
	.word	.Ltmp645-.Ltmp644               #   Call between .Ltmp644 and .Ltmp645
	.word	.Ltmp646-.Lfunc_begin15         #     jumps to .Ltmp646
	.byte	0                               #   On action: cleanup
	.word	.Ltmp645-.Lfunc_begin15         # >> Call Site 3 <<
	.word	.Lfunc_end29-.Ltmp645           #   Call between .Ltmp645 and .Lfunc_end29
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end15:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSt8valarrayIiEC2ERKSt12gslice_arrayIiE,"axG",@progbits,_ZNSt8valarrayIiEC2ERKSt12gslice_arrayIiE,comdat
	.weak	_ZNSt8valarrayIiEC2ERKSt12gslice_arrayIiE # -- Begin function _ZNSt8valarrayIiEC2ERKSt12gslice_arrayIiE
	.p2align	1
	.type	_ZNSt8valarrayIiEC2ERKSt12gslice_arrayIiE,@function
_ZNSt8valarrayIiEC2ERKSt12gslice_arrayIiE: # @_ZNSt8valarrayIiEC2ERKSt12gslice_arrayIiE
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
	mv	s0, a1
	lw	a1, 4(a1)
	lw	a1, 0(a1)
	mv	s1, a0
	sw	a1, 0(a0)
	slli	a0, a1, 2
	call	_Znwj
	lw	a2, 0(s1)
	sw	a0, 4(s1)
	beqz	a2, .LBB30_3
# %bb.1:
	lw	a1, 4(s0)
	lw	a3, 4(a1)
	lw	a1, 0(s0)
	slli	a2, a2, 2
	add	a2, a2, a3
.LBB30_2:                               # =>This Inner Loop Header: Depth=1
	lw	a4, 0(a3)
	slli	a4, a4, 2
	add	a4, a4, a1
	lw	a4, 0(a4)
	addi	a5, a3, 4
	addi	a3, a0, 4
	sw	a4, 0(a0)
	mv	a0, a3
	mv	a3, a5
	bne	a5, a2, .LBB30_2
.LBB30_3:
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	lw	s1, 4(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.Lfunc_end30:
	.size	_ZNSt8valarrayIiEC2ERKSt12gslice_arrayIiE, .Lfunc_end30-_ZNSt8valarrayIiEC2ERKSt12gslice_arrayIiE
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSt6gsliceD2Ev,"axG",@progbits,_ZNSt6gsliceD2Ev,comdat
	.weak	_ZNSt6gsliceD2Ev                # -- Begin function _ZNSt6gsliceD2Ev
	.p2align	1
	.type	_ZNSt6gsliceD2Ev,@function
_ZNSt6gsliceD2Ev:                       # @_ZNSt6gsliceD2Ev
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	lw	s0, 0(a0)
	beqz	s0, .LBB31_2
# %bb.1:
	lw	a0, 0(s0)
	addi	a0, a0, -1
	sw	a0, 0(s0)
	beqz	a0, .LBB31_3
.LBB31_2:
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.LBB31_3:
	lw	a0, 28(s0)
	call	_ZdlPv
	lw	a0, 20(s0)
	call	_ZdlPv
	lw	a0, 12(s0)
	call	_ZdlPv
	mv	a0, s0
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	tail	_ZdlPv
.Lfunc_end31:
	.size	_ZNSt6gsliceD2Ev, .Lfunc_end31-_ZNSt6gsliceD2Ev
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
	beqz	a0, .LBB32_2
# %bb.1:
	li	a0, 1
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	lw	s1, 4(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.LBB32_2:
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
.Lfunc_end32:
	.size	_ZSteqRKSt10error_codeRKSt15error_condition, .Lfunc_end32-_ZSteqRKSt10error_codeRKSt15error_condition
                                        # -- End function
	.text
	.p2align	1                               # -- Begin function _ZNSt6threadC2IZ4mainE3$_5JEvEEOT_DpOT0_
	.type	_ZNSt6threadC2IZ4mainE3$_5JEvEEOT_DpOT0_,@function
_ZNSt6threadC2IZ4mainE3$_5JEvEEOT_DpOT0_: # @"_ZNSt6threadC2IZ4mainE3$_5JEvEEOT_DpOT0_"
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
	sw	zero, 0(a0)
	li	a0, 8
	call	_Znwj
	lui	a1, %hi(_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_5EEEEEE+8)
	addi	a1, a1, %lo(_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_5EEEEEE+8)
	sw	a1, 0(a0)
	sw	a0, 4(sp)
.Ltmp647:
	lui	a0, %hi(_ZNSt6thread24_M_thread_deps_never_runEv)
	addi	a2, a0, %lo(_ZNSt6thread24_M_thread_deps_never_runEv)
	addi	a1, sp, 4
	mv	a0, s0
	call	_ZNSt6thread15_M_start_threadESt10unique_ptrINS_6_StateESt14default_deleteIS1_EEPFvvE
.Ltmp648:
# %bb.1:
	lw	a0, 4(sp)
	beqz	a0, .LBB33_3
# %bb.2:
	lw	a1, 0(a0)
	lw	a1, 4(a1)
	jalr	a1
.LBB33_3:
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.LBB33_4:
.Ltmp649:
	lw	a1, 4(sp)
	mv	s0, a0
	beqz	a1, .LBB33_6
# %bb.5:
	lw	a0, 0(a1)
	lw	a2, 4(a0)
	mv	a0, a1
	jalr	a2
.LBB33_6:
	mv	a0, s0
	call	_Unwind_Resume
.Lfunc_end33:
	.size	_ZNSt6threadC2IZ4mainE3$_5JEvEEOT_DpOT0_, .Lfunc_end33-_ZNSt6threadC2IZ4mainE3$_5JEvEEOT_DpOT0_
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table33:
.Lexception16:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end16-.Lcst_begin16
.Lcst_begin16:
	.word	.Lfunc_begin16-.Lfunc_begin16   # >> Call Site 1 <<
	.word	.Ltmp647-.Lfunc_begin16         #   Call between .Lfunc_begin16 and .Ltmp647
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp647-.Lfunc_begin16         # >> Call Site 2 <<
	.word	.Ltmp648-.Ltmp647               #   Call between .Ltmp647 and .Ltmp648
	.word	.Ltmp649-.Lfunc_begin16         #     jumps to .Ltmp649
	.byte	0                               #   On action: cleanup
	.word	.Ltmp648-.Lfunc_begin16         # >> Call Site 3 <<
	.word	.Lfunc_end33-.Ltmp648           #   Call between .Ltmp648 and .Lfunc_end33
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end16:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZSt12atomic_storeIiEvPSt10shared_ptrIT_ES2_,"axG",@progbits,_ZSt12atomic_storeIiEvPSt10shared_ptrIT_ES2_,comdat
	.weak	_ZSt12atomic_storeIiEvPSt10shared_ptrIT_ES2_ # -- Begin function _ZSt12atomic_storeIiEvPSt10shared_ptrIT_ES2_
	.p2align	1
	.type	_ZSt12atomic_storeIiEvPSt10shared_ptrIT_ES2_,@function
_ZSt12atomic_storeIiEvPSt10shared_ptrIT_ES2_: # @_ZSt12atomic_storeIiEvPSt10shared_ptrIT_ES2_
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
	lw	s2, 0(a1)
	lw	s3, 4(a1)
	mv	s1, a0
	sw	zero, 4(a1)
	sw	zero, 0(a1)
	addi	a0, sp, 10
	mv	a1, s1
	call	_ZNSt10_Sp_lockerC1EPKv
	lw	s0, 4(s1)
	sw	s2, 0(s1)
	sw	s3, 4(s1)
	addi	a0, sp, 10
	call	_ZNSt10_Sp_lockerD1Ev
	beqz	s0, .LBB34_7
# %bb.1:
	lui	a0, %hi(__libc_single_threaded)
	lbu	a0, %lo(__libc_single_threaded)(a0)
	beqz	a0, .LBB34_3
# %bb.2:
	lw	a0, 4(s0)
	addi	a1, a0, -1
	sw	a1, 4(s0)
	li	a1, 1
	beq	a0, a1, .LBB34_4
	j	.LBB34_7
.LBB34_3:
	addi	a0, s0, 4
	li	a1, -1
	amoadd.w.aqrl	a0, a1, (a0)
	li	a1, 1
	bne	a0, a1, .LBB34_7
.LBB34_4:
	lw	a0, 0(s0)
	lw	a1, 8(a0)
	mv	a0, s0
	jalr	a1
	lui	a0, %hi(__libc_single_threaded)
	lbu	a0, %lo(__libc_single_threaded)(a0)
	beqz	a0, .LBB34_8
# %bb.5:
	lw	a0, 8(s0)
	addi	a1, a0, -1
	sw	a1, 8(s0)
	li	a1, 1
	bne	a0, a1, .LBB34_7
.LBB34_6:
	lw	a0, 0(s0)
	lw	a1, 12(a0)
	mv	a0, s0
	jalr	a1
.LBB34_7:
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB34_8:
	addi	a0, s0, 8
	li	a1, -1
	amoadd.w.aqrl	a0, a1, (a0)
	li	a1, 1
	beq	a0, a1, .LBB34_6
	j	.LBB34_7
.Lfunc_end34:
	.size	_ZSt12atomic_storeIiEvPSt10shared_ptrIT_ES2_, .Lfunc_end34-_ZSt12atomic_storeIiEvPSt10shared_ptrIT_ES2_
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSt12__shared_ptrIiLN9__gnu_cxx12_Lock_policyE2EED2Ev,"axG",@progbits,_ZNSt12__shared_ptrIiLN9__gnu_cxx12_Lock_policyE2EED2Ev,comdat
	.weak	_ZNSt12__shared_ptrIiLN9__gnu_cxx12_Lock_policyE2EED2Ev # -- Begin function _ZNSt12__shared_ptrIiLN9__gnu_cxx12_Lock_policyE2EED2Ev
	.p2align	1
	.type	_ZNSt12__shared_ptrIiLN9__gnu_cxx12_Lock_policyE2EED2Ev,@function
_ZNSt12__shared_ptrIiLN9__gnu_cxx12_Lock_policyE2EED2Ev: # @_ZNSt12__shared_ptrIiLN9__gnu_cxx12_Lock_policyE2EED2Ev
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	lw	s0, 4(a0)
	beqz	s0, .LBB35_8
# %bb.1:
	lui	a0, %hi(__libc_single_threaded)
	lbu	a0, %lo(__libc_single_threaded)(a0)
	beqz	a0, .LBB35_3
# %bb.2:
	lw	a0, 4(s0)
	addi	a1, a0, -1
	sw	a1, 4(s0)
	li	a1, 1
	beq	a0, a1, .LBB35_4
	j	.LBB35_8
.LBB35_3:
	addi	a0, s0, 4
	li	a1, -1
	amoadd.w.aqrl	a0, a1, (a0)
	li	a1, 1
	bne	a0, a1, .LBB35_8
.LBB35_4:
	lw	a0, 0(s0)
	lw	a1, 8(a0)
	mv	a0, s0
	jalr	a1
	lui	a0, %hi(__libc_single_threaded)
	lbu	a0, %lo(__libc_single_threaded)(a0)
	beqz	a0, .LBB35_7
# %bb.5:
	lw	a0, 8(s0)
	addi	a1, a0, -1
	sw	a1, 8(s0)
	li	a1, 1
	bne	a0, a1, .LBB35_8
.LBB35_6:
	lw	a0, 0(s0)
	lw	a5, 12(a0)
	mv	a0, s0
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	jr	a5
.LBB35_7:
	addi	a0, s0, 8
	li	a1, -1
	amoadd.w.aqrl	a0, a1, (a0)
	li	a1, 1
	beq	a0, a1, .LBB35_6
.LBB35_8:
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.Lfunc_end35:
	.size	_ZNSt12__shared_ptrIiLN9__gnu_cxx12_Lock_policyE2EED2Ev, .Lfunc_end35-_ZNSt12__shared_ptrIiLN9__gnu_cxx12_Lock_policyE2EED2Ev
	.cfi_endproc
                                        # -- End function
	.section	.text._ZSt11atomic_loadIiESt10shared_ptrIT_EPKS2_,"axG",@progbits,_ZSt11atomic_loadIiESt10shared_ptrIT_EPKS2_,comdat
	.weak	_ZSt11atomic_loadIiESt10shared_ptrIT_EPKS2_ # -- Begin function _ZSt11atomic_loadIiESt10shared_ptrIT_EPKS2_
	.p2align	1
	.type	_ZSt11atomic_loadIiESt10shared_ptrIT_EPKS2_,@function
_ZSt11atomic_loadIiESt10shared_ptrIT_EPKS2_: # @_ZSt11atomic_loadIiESt10shared_ptrIT_EPKS2_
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
	mv	s0, a1
	mv	s1, a0
	addi	a0, sp, 2
	call	_ZNSt10_Sp_lockerC1EPKv
	lw	a1, 0(s0)
	lw	a0, 4(s0)
	sw	a1, 0(s1)
	sw	a0, 4(s1)
	beqz	a0, .LBB36_4
# %bb.1:
	lui	a1, %hi(__libc_single_threaded)
	lbu	a1, %lo(__libc_single_threaded)(a1)
	beqz	a1, .LBB36_3
# %bb.2:
	lw	a1, 4(a0)
	addi	a1, a1, 1
	sw	a1, 4(a0)
	j	.LBB36_4
.LBB36_3:
	addi	a0, a0, 4
	li	a1, 1
	amoadd.w.aqrl	zero, a1, (a0)
.LBB36_4:
	addi	a0, sp, 2
	call	_ZNSt10_Sp_lockerD1Ev
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	lw	s1, 4(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.Lfunc_end36:
	.size	_ZSt11atomic_loadIiESt10shared_ptrIT_EPKS2_, .Lfunc_end36-_ZSt11atomic_loadIiESt10shared_ptrIT_EPKS2_
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNKSt6atomicISt10shared_ptrIiEE4loadESt12memory_order,"axG",@progbits,_ZNKSt6atomicISt10shared_ptrIiEE4loadESt12memory_order,comdat
	.weak	_ZNKSt6atomicISt10shared_ptrIiEE4loadESt12memory_order # -- Begin function _ZNKSt6atomicISt10shared_ptrIiEE4loadESt12memory_order
	.p2align	1
	.type	_ZNKSt6atomicISt10shared_ptrIiEE4loadESt12memory_order,@function
_ZNKSt6atomicISt10shared_ptrIiEE4loadESt12memory_order: # @_ZNKSt6atomicISt10shared_ptrIiEE4loadESt12memory_order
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
	mv	s3, a1
	mv	s2, a0
	sw	zero, 0(a0)
	sw	zero, 4(a0)
	lw	a0, 4(a1)
	andi	a1, a0, 1
	mv	s0, a2
	beqz	a1, .LBB37_2
.LBB37_1:                               # =>This Inner Loop Header: Depth=1
	call	sched_yield
	lw	a0, 4(s3)
	andi	a1, a0, 1
	bnez	a1, .LBB37_1
.LBB37_2:
	li	s4, 5
	addi	s5, s3, 4
	j	.LBB37_5
.LBB37_3:                               #   in Loop: Header=BB37_5 Depth=1
.LBB37_12:                              #   Parent Loop BB37_5 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	lr.w.aqrl	s1, (s5)
	bne	s1, a0, .LBB37_14
# %bb.13:                               #   in Loop: Header=BB37_12 Depth=2
	sc.w.rl	a2, a1, (s5)
	bnez	a2, .LBB37_12
.LBB37_14:                              #   in Loop: Header=BB37_5 Depth=1
	beq	s1, a0, .LBB37_7
.LBB37_4:                               #   in Loop: Header=BB37_5 Depth=1
	call	sched_yield
	andi	a0, s1, -2
.LBB37_5:                               # =>This Loop Header: Depth=1
                                        #     Child Loop BB37_15 Depth 2
                                        #     Child Loop BB37_12 Depth 2
	ori	a1, a0, 1
	beq	s0, s4, .LBB37_3
# %bb.6:                                #   in Loop: Header=BB37_5 Depth=1
.LBB37_15:                              #   Parent Loop BB37_5 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	lr.w.aq	s1, (s5)
	bne	s1, a0, .LBB37_4
# %bb.16:                               #   in Loop: Header=BB37_15 Depth=2
	sc.w	a2, a1, (s5)
	bnez	a2, .LBB37_15
# %bb.17:
.LBB37_7:
	lw	a1, 0(s3)
	sw	a1, 0(s2)
	beqz	a0, .LBB37_11
# %bb.8:
	lui	a1, %hi(__libc_single_threaded)
	lbu	a1, %lo(__libc_single_threaded)(a1)
	beqz	a1, .LBB37_10
# %bb.9:
	lw	a1, 4(a0)
	addi	a1, a1, 1
	sw	a1, 4(a0)
	j	.LBB37_11
.LBB37_10:
	addi	a1, a0, 4
	li	a2, 1
	amoadd.w.aqrl	zero, a2, (a1)
.LBB37_11:
	sw	a0, 4(s2)
	li	a0, -1
	amoadd.w	zero, a0, (s5)
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	lw	s5, 4(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.Lfunc_end37:
	.size	_ZNKSt6atomicISt10shared_ptrIiEE4loadESt12memory_order, .Lfunc_end37-_ZNKSt6atomicISt10shared_ptrIiEE4loadESt12memory_order
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSt10shared_ptrIiEC2IivEERKSt8weak_ptrIT_E,"axG",@progbits,_ZNSt10shared_ptrIiEC2IivEERKSt8weak_ptrIT_E,comdat
	.weak	_ZNSt10shared_ptrIiEC2IivEERKSt8weak_ptrIT_E # -- Begin function _ZNSt10shared_ptrIiEC2IivEERKSt8weak_ptrIT_E
	.p2align	1
	.type	_ZNSt10shared_ptrIiEC2IivEERKSt8weak_ptrIT_E,@function
_ZNSt10shared_ptrIiEC2IivEERKSt8weak_ptrIT_E: # @_ZNSt10shared_ptrIiEC2IivEERKSt8weak_ptrIT_E
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	.cfi_offset ra, -4
	lw	a2, 4(a1)
	sw	a2, 4(a0)
	beqz	a2, .LBB38_5
# %bb.1:
	lw	a3, 4(a2)
	addi	a6, a2, 4
.LBB38_2:                               # =>This Loop Header: Depth=1
                                        #     Child Loop BB38_6 Depth 2
	beqz	a3, .LBB38_5
# %bb.3:                                #   in Loop: Header=BB38_2 Depth=1
	mv	a4, a3
	addi	a5, a3, 1
.LBB38_6:                               #   Parent Loop BB38_2 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	lr.w.aq	a3, (a6)
	bne	a3, a4, .LBB38_2
# %bb.7:                                #   in Loop: Header=BB38_6 Depth=2
	sc.w.rl	a2, a5, (a6)
	bnez	a2, .LBB38_6
# %bb.8:
# %bb.4:
	lw	a1, 0(a1)
	sw	a1, 0(a0)
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.LBB38_5:
	li	a0, 4
	call	__cxa_allocate_exception
	lui	a1, %hi(_ZTVSt12bad_weak_ptr+8)
	addi	a1, a1, %lo(_ZTVSt12bad_weak_ptr+8)
	sw	a1, 0(a0)
	lui	a1, %hi(_ZTISt12bad_weak_ptr)
	addi	a1, a1, %lo(_ZTISt12bad_weak_ptr)
	lui	a2, %hi(_ZNSt12bad_weak_ptrD1Ev)
	addi	a2, a2, %lo(_ZNSt12bad_weak_ptrD1Ev)
	call	__cxa_throw
.Lfunc_end38:
	.size	_ZNSt10shared_ptrIiEC2IivEERKSt8weak_ptrIT_E, .Lfunc_end38-_ZNSt10shared_ptrIiEC2IivEERKSt8weak_ptrIT_E
	.cfi_endproc
                                        # -- End function
	.section	.text._ZSt8any_castINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEET_RSt3any,"axG",@progbits,_ZSt8any_castINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEET_RSt3any,comdat
	.weak	_ZSt8any_castINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEET_RSt3any # -- Begin function _ZSt8any_castINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEET_RSt3any
	.p2align	1
	.type	_ZSt8any_castINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEET_RSt3any,@function
_ZSt8any_castINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEET_RSt3any: # @_ZSt8any_castINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEET_RSt3any
.Lfunc_begin17:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception17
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
	mv	s1, a1
	lw	a3, 0(a1)
	lui	a1, %hi(_ZNSt3any17_Manager_externalINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE9_S_manageENS_3_OpEPKS_PNS_4_ArgE)
	addi	a1, a1, %lo(_ZNSt3any17_Manager_externalINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE9_S_manageENS_3_OpEPKS_PNS_4_ArgE)
	mv	s2, a0
	beq	a3, a1, .LBB39_8
# %bb.1:
	beqz	a3, .LBB39_4
# %bb.2:
.Ltmp650:
	li	a0, 1
	addi	a2, sp, 8
	mv	a1, s1
	jalr	a3
.Ltmp651:
# %bb.3:
	lw	a0, 8(sp)
	j	.LBB39_5
.LBB39_4:
	lui	a0, %hi(_ZTIv)
	addi	a0, a0, %lo(_ZTIv)
.LBB39_5:
	lw	a0, 4(a0)
	lui	a1, %hi(_ZTSNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE)
	addi	a1, a1, %lo(_ZTSNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE)
	beq	a0, a1, .LBB39_8
# %bb.6:
	lbu	a1, 0(a0)
	li	a2, 42
	beq	a1, a2, .LBB39_19
# %bb.7:
	lui	a1, %hi(_ZTSNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE)
	addi	a1, a1, %lo(_ZTSNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE)
	call	strcmp
	bnez	a0, .LBB39_19
.LBB39_8:
	lw	a0, 4(s1)
	beqz	a0, .LBB39_19
# %bb.9:
	addi	s0, s2, 8
	sw	s0, 0(s2)
	lw	s1, 4(a0)
	lw	s3, 0(a0)
	li	a0, 16
	bltu	s1, a0, .LBB39_13
# %bb.10:
	bltz	s1, .LBB39_20
# %bb.11:
	addi	a0, s1, 1
	bltz	a0, .LBB39_18
# %bb.12:
	call	_Znwj
	mv	s0, a0
	sw	a0, 0(s2)
	sw	s1, 8(s2)
.LBB39_13:
	beqz	s1, .LBB39_17
# %bb.14:
	li	a0, 1
	bne	s1, a0, .LBB39_16
# %bb.15:
	lbu	a0, 0(s3)
	sb	a0, 0(s0)
	j	.LBB39_17
.LBB39_16:
	mv	a0, s0
	mv	a1, s3
	mv	a2, s1
	call	memcpy
.LBB39_17:
	sw	s1, 4(s2)
	add	s0, s0, s1
	sb	zero, 0(s0)
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB39_18:
	call	_ZSt17__throw_bad_allocv
.LBB39_19:
	call	_ZSt20__throw_bad_any_castv
.LBB39_20:
	lui	a0, %hi(.L.str.19)
	addi	a0, a0, %lo(.L.str.19)
	call	_ZSt20__throw_length_errorPKc
.LBB39_21:
.Ltmp652:
	call	__clang_call_terminate
.Lfunc_end39:
	.size	_ZSt8any_castINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEET_RSt3any, .Lfunc_end39-_ZSt8any_castINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEET_RSt3any
	.cfi_endproc
	.section	.gcc_except_table._ZSt8any_castINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEET_RSt3any,"aG",@progbits,_ZSt8any_castINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEET_RSt3any,comdat
	.p2align	2, 0x0
GCC_except_table39:
.Lexception17:
	.byte	255                             # @LPStart Encoding = omit
	.byte	155                             # @TType Encoding = indirect pcrel sdata4
	.uleb128 .Lttbase9-.Lttbaseref9
.Lttbaseref9:
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end17-.Lcst_begin17
.Lcst_begin17:
	.word	.Ltmp650-.Lfunc_begin17         # >> Call Site 1 <<
	.word	.Ltmp651-.Ltmp650               #   Call between .Ltmp650 and .Ltmp651
	.word	.Ltmp652-.Lfunc_begin17         #     jumps to .Ltmp652
	.byte	1                               #   On action: 1
	.word	.Ltmp651-.Lfunc_begin17         # >> Call Site 2 <<
	.word	.Lfunc_end39-.Ltmp651           #   Call between .Ltmp651 and .Lfunc_end39
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end17:
	.byte	1                               # >> Action Record 1 <<
                                        #   Catch TypeInfo 1
	.byte	0                               #   No further actions
	.p2align	2, 0x0
                                        # >> Catch TypeInfos <<
	.word	0                               # TypeInfo 1
.Lttbase9:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSt7variantIJiNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEEC2IRA2_KcvvS5_vEEOT_,"axG",@progbits,_ZNSt7variantIJiNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEEC2IRA2_KcvvS5_vEEOT_,comdat
	.weak	_ZNSt7variantIJiNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEEC2IRA2_KcvvS5_vEEOT_ # -- Begin function _ZNSt7variantIJiNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEEC2IRA2_KcvvS5_vEEOT_
	.p2align	1
	.type	_ZNSt7variantIJiNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEEC2IRA2_KcvvS5_vEEOT_,@function
_ZNSt7variantIJiNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEEC2IRA2_KcvvS5_vEEOT_: # @_ZNSt7variantIJiNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEEC2IRA2_KcvvS5_vEEOT_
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
	mv	s2, a1
	mv	s0, a0
	addi	s3, a0, 8
	sw	s3, 0(a0)
	mv	a0, a1
	call	strlen
	li	a1, 16
	mv	s1, a0
	bltu	a0, a1, .LBB40_4
# %bb.1:
	bltz	s1, .LBB40_10
# %bb.2:
	addi	a0, s1, 1
	bltz	a0, .LBB40_9
# %bb.3:
	call	_Znwj
	mv	s3, a0
	sw	a0, 0(s0)
	sw	s1, 8(s0)
.LBB40_4:
	beqz	s1, .LBB40_8
# %bb.5:
	li	a0, 1
	bne	s1, a0, .LBB40_7
# %bb.6:
	lbu	a0, 0(s2)
	sb	a0, 0(s3)
	j	.LBB40_8
.LBB40_7:
	mv	a0, s3
	mv	a1, s2
	mv	a2, s1
	call	memcpy
.LBB40_8:
	sw	s1, 4(s0)
	add	s1, s1, s3
	sb	zero, 0(s1)
	li	a0, 1
	sb	a0, 24(s0)
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB40_9:
	call	_ZSt17__throw_bad_allocv
.LBB40_10:
	lui	a0, %hi(.L.str.19)
	addi	a0, a0, %lo(.L.str.19)
	call	_ZSt20__throw_length_errorPKc
.Lfunc_end40:
	.size	_ZNSt7variantIJiNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEEC2IRA2_KcvvS5_vEEOT_, .Lfunc_end40-_ZNSt7variantIJiNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEEC2IRA2_KcvvS5_vEEOT_
	.cfi_endproc
                                        # -- End function
	.section	.text._ZSt3getIiJiNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEERT_RSt7variantIJDpT0_EE,"axG",@progbits,_ZSt3getIiJiNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEERT_RSt7variantIJDpT0_EE,comdat
	.weak	_ZSt3getIiJiNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEERT_RSt7variantIJDpT0_EE # -- Begin function _ZSt3getIiJiNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEERT_RSt7variantIJDpT0_EE
	.p2align	1
	.type	_ZSt3getIiJiNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEERT_RSt7variantIJDpT0_EE,@function
_ZSt3getIiJiNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEERT_RSt7variantIJDpT0_EE: # @_ZSt3getIiJiNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEERT_RSt7variantIJDpT0_EE
	.cfi_startproc
# %bb.0:
	lbu	a1, 24(a0)
	bnez	a1, .LBB41_2
# %bb.1:
	ret
.LBB41_2:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	.cfi_offset ra, -4
	li	a0, 8
	call	__cxa_allocate_exception
	lui	a1, %hi(_ZTVSt18bad_variant_access+8)
	addi	a1, a1, %lo(_ZTVSt18bad_variant_access+8)
	sw	a1, 0(a0)
	lui	a1, %hi(.L.str.27)
	addi	a1, a1, %lo(.L.str.27)
	sw	a1, 4(a0)
	lui	a1, %hi(_ZTISt18bad_variant_access)
	addi	a1, a1, %lo(_ZTISt18bad_variant_access)
	lui	a2, %hi(_ZNSt9exceptionD2Ev)
	addi	a2, a2, %lo(_ZNSt9exceptionD2Ev)
	call	__cxa_throw
.Lfunc_end41:
	.size	_ZSt3getIiJiNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEERT_RSt7variantIJDpT0_EE, .Lfunc_end41-_ZSt3getIiJiNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEERT_RSt7variantIJDpT0_EE
	.cfi_endproc
                                        # -- End function
	.section	.rodata.cst32,"aM",@progbits,32
.LCPI42_0:                              # -- Begin function _ZStlsIcSt11char_traitsIcELj10EERSt13basic_ostreamIT_T0_ES6_RKSt6bitsetIXT1_EE
	.ascii	"\000\001\034\002\035\016\030\003\036\026\024\017\031\021\004\b\037\033\r\027\025\023\020\007\032\f\022\006\013\005\n\t"
	.section	.text._ZStlsIcSt11char_traitsIcELj10EERSt13basic_ostreamIT_T0_ES6_RKSt6bitsetIXT1_EE,"axG",@progbits,_ZStlsIcSt11char_traitsIcELj10EERSt13basic_ostreamIT_T0_ES6_RKSt6bitsetIXT1_EE,comdat
	.weak	_ZStlsIcSt11char_traitsIcELj10EERSt13basic_ostreamIT_T0_ES6_RKSt6bitsetIXT1_EE
	.p2align	1
	.type	_ZStlsIcSt11char_traitsIcELj10EERSt13basic_ostreamIT_T0_ES6_RKSt6bitsetIXT1_EE,@function
_ZStlsIcSt11char_traitsIcELj10EERSt13basic_ostreamIT_T0_ES6_RKSt6bitsetIXT1_EE: # @_ZStlsIcSt11char_traitsIcELj10EERSt13basic_ostreamIT_T0_ES6_RKSt6bitsetIXT1_EE
.Lfunc_begin18:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception18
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
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	.cfi_offset s4, -24
	.cfi_offset s5, -28
	mv	s2, a0
	addi	s5, sp, 20
	lw	a0, 0(a0)
	sw	s5, 12(sp)
	sw	zero, 16(sp)
	sb	zero, 20(sp)
	lw	a0, -12(a0)
	mv	s4, a1
	add	a0, a0, s2
	addi	a1, a0, 108
	addi	a0, sp, 8
	call	_ZNSt6localeC1ERKS_
	lui	a0, %hi(_ZNSt5ctypeIcE2idE)
	addi	a0, a0, %lo(_ZNSt5ctypeIcE2idE)
	call	_ZNKSt6locale2id5_M_idEv
	lw	a1, 8(sp)
	lw	a1, 4(a1)
	slli	a0, a0, 2
	add	a0, a0, a1
	lw	s0, 0(a0)
	beqz	s0, .LBB42_24
# %bb.1:
	addi	a0, sp, 8
	call	_ZNSt6localeD1Ev
	lbu	a0, 28(s0)
	beqz	a0, .LBB42_3
# %bb.2:
	lbu	s3, 77(s0)
	lbu	s0, 78(s0)
	j	.LBB42_10
.LBB42_3:
.Ltmp653:
	mv	a0, s0
	call	_ZNKSt5ctypeIcE13_M_widen_initEv
.Ltmp654:
# %bb.4:
	lw	a0, 0(s0)
	lw	a2, 24(a0)
.Ltmp655:
	li	a1, 48
	mv	a0, s0
	jalr	a2
.Ltmp656:
# %bb.5:
	mv	s3, a0
	lbu	a0, 28(s0)
	beqz	a0, .LBB42_7
# %bb.6:
	lbu	s0, 78(s0)
	j	.LBB42_10
.LBB42_7:
.Ltmp657:
	mv	a0, s0
	call	_ZNKSt5ctypeIcE13_M_widen_initEv
.Ltmp658:
# %bb.8:
	lw	a0, 0(s0)
	lw	a2, 24(a0)
.Ltmp659:
	li	a1, 49
	mv	a0, s0
	jalr	a2
.Ltmp660:
# %bb.9:
	mv	s0, a0
.LBB42_10:
	lw	a1, 12(sp)
	mv	a0, s5
	beq	a1, s5, .LBB42_14
# %bb.11:
	lw	a2, 20(sp)
	li	a3, 9
	mv	a0, a1
	bltu	a3, a2, .LBB42_14
# %bb.12:
.Ltmp661:
	lw	a2, 16(sp)
	addi	a0, sp, 12
	li	a4, 10
	li	a1, 0
	li	a3, 0
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEjjPKcj
.Ltmp662:
# %bb.13:
	lw	a0, 12(sp)
.LBB42_14:
	li	a2, 10
	li	s1, 10
	mv	a1, s3
	call	memset
	lw	a1, 12(sp)
	sb	zero, 10(a1)
	lw	a0, 0(s4)
	sw	s1, 16(sp)
	beqz	a0, .LBB42_20
# %bb.15:
	neg	a2, a0
	and	a0, a0, a2
	lui	a2, 30667
	addi	a2, a2, 1329
	mul	a0, a0, a2
	srli	a0, a0, 27
	lui	a2, %hi(.LCPI42_0)
	addi	a2, a2, %lo(.LCPI42_0)
	add	a0, a0, a2
	lbu	a3, 0(a0)
	li	a0, 9
	bltu	a0, a3, .LBB42_20
# %bb.16:
	lui	a0, 30667
	addi	a0, a0, 1329
	lui	a1, %hi(.LCPI42_0)
	addi	a1, a1, %lo(.LCPI42_0)
	li	a2, 10
.LBB42_17:                              # =>This Inner Loop Header: Depth=1
	lw	a4, 12(sp)
	sub	a4, a4, a3
	sb	s0, 9(a4)
	lw	a4, 0(s4)
	addi	a3, a3, 1
	srl	a4, a4, a3
	beqz	a4, .LBB42_19
# %bb.18:                               #   in Loop: Header=BB42_17 Depth=1
	neg	a5, a4
	and	a4, a4, a5
	mul	a4, a4, a0
	srli	a4, a4, 27
	add	a4, a4, a1
	lbu	a4, 0(a4)
	add	a3, a3, a4
	bltu	a3, a2, .LBB42_17
.LBB42_19:
	lw	a1, 12(sp)
	lw	s1, 16(sp)
.LBB42_20:
.Ltmp663:
	mv	a0, s2
	mv	a2, s1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp664:
# %bb.21:
	lw	a1, 12(sp)
	beq	a1, s5, .LBB42_23
# %bb.22:
	mv	s0, a0
	mv	a0, a1
	call	_ZdlPv
	mv	a0, s0
.LBB42_23:
	lw	ra, 60(sp)                      # 4-byte Folded Reload
	lw	s0, 56(sp)                      # 4-byte Folded Reload
	lw	s1, 52(sp)                      # 4-byte Folded Reload
	lw	s2, 48(sp)                      # 4-byte Folded Reload
	lw	s3, 44(sp)                      # 4-byte Folded Reload
	lw	s4, 40(sp)                      # 4-byte Folded Reload
	lw	s5, 36(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 64
	ret
.LBB42_24:
.Ltmp666:
	call	_ZSt16__throw_bad_castv
.Ltmp667:
# %bb.25:
.LBB42_26:
.Ltmp668:
	mv	s0, a0
	addi	a0, sp, 8
	call	_ZNSt6localeD1Ev
	j	.LBB42_28
.LBB42_27:
.Ltmp665:
	mv	s0, a0
.LBB42_28:
	lw	a0, 12(sp)
	beq	a0, s5, .LBB42_30
# %bb.29:
	call	_ZdlPv
.LBB42_30:
	mv	a0, s0
	call	_Unwind_Resume
.Lfunc_end42:
	.size	_ZStlsIcSt11char_traitsIcELj10EERSt13basic_ostreamIT_T0_ES6_RKSt6bitsetIXT1_EE, .Lfunc_end42-_ZStlsIcSt11char_traitsIcELj10EERSt13basic_ostreamIT_T0_ES6_RKSt6bitsetIXT1_EE
	.cfi_endproc
	.section	.gcc_except_table._ZStlsIcSt11char_traitsIcELj10EERSt13basic_ostreamIT_T0_ES6_RKSt6bitsetIXT1_EE,"aG",@progbits,_ZStlsIcSt11char_traitsIcELj10EERSt13basic_ostreamIT_T0_ES6_RKSt6bitsetIXT1_EE,comdat
	.p2align	2, 0x0
GCC_except_table42:
.Lexception18:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end18-.Lcst_begin18
.Lcst_begin18:
	.word	.Ltmp653-.Lfunc_begin18         # >> Call Site 1 <<
	.word	.Ltmp662-.Ltmp653               #   Call between .Ltmp653 and .Ltmp662
	.word	.Ltmp665-.Lfunc_begin18         #     jumps to .Ltmp665
	.byte	0                               #   On action: cleanup
	.word	.Ltmp662-.Lfunc_begin18         # >> Call Site 2 <<
	.word	.Ltmp663-.Ltmp662               #   Call between .Ltmp662 and .Ltmp663
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp663-.Lfunc_begin18         # >> Call Site 3 <<
	.word	.Ltmp664-.Ltmp663               #   Call between .Ltmp663 and .Ltmp664
	.word	.Ltmp665-.Lfunc_begin18         #     jumps to .Ltmp665
	.byte	0                               #   On action: cleanup
	.word	.Ltmp666-.Lfunc_begin18         # >> Call Site 4 <<
	.word	.Ltmp667-.Ltmp666               #   Call between .Ltmp666 and .Ltmp667
	.word	.Ltmp668-.Lfunc_begin18         #     jumps to .Ltmp668
	.byte	0                               #   On action: cleanup
	.word	.Ltmp667-.Lfunc_begin18         # >> Call Site 5 <<
	.word	.Lfunc_end42-.Ltmp667           #   Call between .Ltmp667 and .Lfunc_end42
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end18:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSt6bitsetILj70EEC2IcEEPKT_NSt7__cxx1112basic_stringIS2_St11char_traitsIS2_ESaIS2_EE9size_typeES2_S2_,"axG",@progbits,_ZNSt6bitsetILj70EEC2IcEEPKT_NSt7__cxx1112basic_stringIS2_St11char_traitsIS2_ESaIS2_EE9size_typeES2_S2_,comdat
	.weak	_ZNSt6bitsetILj70EEC2IcEEPKT_NSt7__cxx1112basic_stringIS2_St11char_traitsIS2_ESaIS2_EE9size_typeES2_S2_ # -- Begin function _ZNSt6bitsetILj70EEC2IcEEPKT_NSt7__cxx1112basic_stringIS2_St11char_traitsIS2_ESaIS2_EE9size_typeES2_S2_
	.p2align	1
	.type	_ZNSt6bitsetILj70EEC2IcEEPKT_NSt7__cxx1112basic_stringIS2_St11char_traitsIS2_ESaIS2_EE9size_typeES2_S2_,@function
_ZNSt6bitsetILj70EEC2IcEEPKT_NSt7__cxx1112basic_stringIS2_St11char_traitsIS2_ESaIS2_EE9size_typeES2_S2_: # @_ZNSt6bitsetILj70EEC2IcEEPKT_NSt7__cxx1112basic_stringIS2_St11char_traitsIS2_ESaIS2_EE9size_typeES2_S2_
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
	sw	zero, 8(a0)
	sw	zero, 4(a0)
	li	a5, -1
	sw	zero, 0(a0)
	beq	a2, a5, .LBB43_2
# %bb.1:
	bnez	a2, .LBB43_3
	j	.LBB43_10
.LBB43_2:
	mv	s2, a0
	mv	a0, a1
	mv	s1, a4
	mv	s0, a3
	mv	s3, a1
	call	strlen
	mv	a1, s3
	mv	a3, s0
	mv	a4, s1
	mv	a2, a0
	mv	a0, s2
	beqz	a2, .LBB43_10
.LBB43_3:
	li	a5, 70
	bltu	a2, a5, .LBB43_5
# %bb.4:
	li	a2, 70
.LBB43_5:
	li	a6, 1
	mv	s0, a2
	j	.LBB43_7
.LBB43_6:                               #   in Loop: Header=BB43_7 Depth=1
	addi	s0, s0, -1
	beqz	s0, .LBB43_10
.LBB43_7:                               # =>This Inner Loop Header: Depth=1
	sub	s1, a2, s0
	add	s1, s1, a1
	lbu	a5, 0(s1)
	beq	a5, a3, .LBB43_6
# %bb.8:                                #   in Loop: Header=BB43_7 Depth=1
	bne	a5, a4, .LBB43_11
# %bb.9:                                #   in Loop: Header=BB43_7 Depth=1
	addi	s0, s0, -1
	srli	a5, s0, 3
	andi	a5, a5, -4
	add	a5, a5, a0
	lw	a7, 0(a5)
	sll	s1, a6, s0
	or	s1, a7, s1
	sw	s1, 0(a5)
	bnez	s0, .LBB43_7
.LBB43_10:
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB43_11:
	lui	a0, %hi(.L.str.44)
	addi	a0, a0, %lo(.L.str.44)
	call	_ZSt24__throw_invalid_argumentPKc
.Lfunc_end43:
	.size	_ZNSt6bitsetILj70EEC2IcEEPKT_NSt7__cxx1112basic_stringIS2_St11char_traitsIS2_ESaIS2_EE9size_typeES2_S2_, .Lfunc_end43-_ZNSt6bitsetILj70EEC2IcEEPKT_NSt7__cxx1112basic_stringIS2_St11char_traitsIS2_ESaIS2_EE9size_typeES2_S2_
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSt7__cxx114stoiERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPji,"axG",@progbits,_ZNSt7__cxx114stoiERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPji,comdat
	.weak	_ZNSt7__cxx114stoiERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPji # -- Begin function _ZNSt7__cxx114stoiERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPji
	.p2align	1
	.type	_ZNSt7__cxx114stoiERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPji,@function
_ZNSt7__cxx114stoiERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPji: # @_ZNSt7__cxx114stoiERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPji
.Lfunc_begin19:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception19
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
	lw	s1, 0(a0)
	mv	s3, a2
	mv	s2, a1
	call	__errno_location
	mv	s0, a0
	lw	s4, 0(a0)
	sw	zero, 0(a0)
	addi	a1, sp, 4
	mv	a0, s1
	mv	a2, s3
	call	__isoc23_strtol
	lw	a1, 4(sp)
	beq	a1, s1, .LBB44_7
# %bb.1:
	lw	a2, 0(s0)
	li	a3, 34
	beq	a2, a3, .LBB44_9
# %bb.2:
	beqz	s2, .LBB44_4
# %bb.3:
	sub	a1, a1, s1
	sw	a1, 0(s2)
	lw	a2, 0(s0)
.LBB44_4:
	bnez	a2, .LBB44_6
# %bb.5:
	sw	s4, 0(s0)
.LBB44_6:
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB44_7:
.Ltmp671:
	lui	a0, %hi(.L.str.29)
	addi	a0, a0, %lo(.L.str.29)
	call	_ZSt24__throw_invalid_argumentPKc
.Ltmp672:
# %bb.8:
.LBB44_9:
.Ltmp669:
	lui	a0, %hi(.L.str.29)
	addi	a0, a0, %lo(.L.str.29)
	call	_ZSt20__throw_out_of_rangePKc
.Ltmp670:
# %bb.10:
.LBB44_11:
.Ltmp673:
	lw	a1, 0(s0)
	bnez	a1, .LBB44_13
# %bb.12:
	sw	s4, 0(s0)
.LBB44_13:
	call	_Unwind_Resume
.Lfunc_end44:
	.size	_ZNSt7__cxx114stoiERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPji, .Lfunc_end44-_ZNSt7__cxx114stoiERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPji
	.cfi_endproc
	.section	.gcc_except_table._ZNSt7__cxx114stoiERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPji,"aG",@progbits,_ZNSt7__cxx114stoiERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPji,comdat
	.p2align	2, 0x0
GCC_except_table44:
.Lexception19:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end19-.Lcst_begin19
.Lcst_begin19:
	.word	.Ltmp671-.Lfunc_begin19         # >> Call Site 1 <<
	.word	.Ltmp670-.Ltmp671               #   Call between .Ltmp671 and .Ltmp670
	.word	.Ltmp673-.Lfunc_begin19         #     jumps to .Ltmp673
	.byte	0                               #   On action: cleanup
	.word	.Ltmp670-.Lfunc_begin19         # >> Call Site 2 <<
	.word	.Lfunc_end44-.Ltmp670           #   Call between .Ltmp670 and .Lfunc_end44
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end19:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSt7__cxx114stodERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPj,"axG",@progbits,_ZNSt7__cxx114stodERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPj,comdat
	.weak	_ZNSt7__cxx114stodERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPj # -- Begin function _ZNSt7__cxx114stodERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPj
	.p2align	1
	.type	_ZNSt7__cxx114stodERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPj,@function
_ZNSt7__cxx114stodERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPj: # @_ZNSt7__cxx114stodERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPj
.Lfunc_begin20:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception20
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
	lw	s1, 0(a0)
	mv	s2, a1
	call	__errno_location
	mv	s0, a0
	lw	s3, 0(a0)
	sw	zero, 0(a0)
	addi	a1, sp, 8
	mv	a0, s1
	call	strtod
	lw	a2, 8(sp)
	beq	a2, s1, .LBB45_7
# %bb.1:
	lw	a3, 0(s0)
	li	a4, 34
	beq	a3, a4, .LBB45_9
# %bb.2:
	beqz	s2, .LBB45_4
# %bb.3:
	sub	a2, a2, s1
	sw	a2, 0(s2)
	lw	a3, 0(s0)
.LBB45_4:
	bnez	a3, .LBB45_6
# %bb.5:
	sw	s3, 0(s0)
.LBB45_6:
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB45_7:
.Ltmp676:
	lui	a0, %hi(.L.str.30)
	addi	a0, a0, %lo(.L.str.30)
	call	_ZSt24__throw_invalid_argumentPKc
.Ltmp677:
# %bb.8:
.LBB45_9:
.Ltmp674:
	lui	a0, %hi(.L.str.30)
	addi	a0, a0, %lo(.L.str.30)
	call	_ZSt20__throw_out_of_rangePKc
.Ltmp675:
# %bb.10:
.LBB45_11:
.Ltmp678:
	lw	a1, 0(s0)
	bnez	a1, .LBB45_13
# %bb.12:
	sw	s3, 0(s0)
.LBB45_13:
	call	_Unwind_Resume
.Lfunc_end45:
	.size	_ZNSt7__cxx114stodERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPj, .Lfunc_end45-_ZNSt7__cxx114stodERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPj
	.cfi_endproc
	.section	.gcc_except_table._ZNSt7__cxx114stodERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPj,"aG",@progbits,_ZNSt7__cxx114stodERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPj,comdat
	.p2align	2, 0x0
GCC_except_table45:
.Lexception20:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end20-.Lcst_begin20
.Lcst_begin20:
	.word	.Ltmp676-.Lfunc_begin20         # >> Call Site 1 <<
	.word	.Ltmp675-.Ltmp676               #   Call between .Ltmp676 and .Ltmp675
	.word	.Ltmp678-.Lfunc_begin20         #     jumps to .Ltmp678
	.byte	0                               #   On action: cleanup
	.word	.Ltmp675-.Lfunc_begin20         # >> Call Site 2 <<
	.word	.Lfunc_end45-.Ltmp675           #   Call between .Ltmp675 and .Lfunc_end45
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end20:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSt7__cxx115stollERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPji,"axG",@progbits,_ZNSt7__cxx115stollERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPji,comdat
	.weak	_ZNSt7__cxx115stollERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPji # -- Begin function _ZNSt7__cxx115stollERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPji
	.p2align	1
	.type	_ZNSt7__cxx115stollERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPji,@function
_ZNSt7__cxx115stollERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPji: # @_ZNSt7__cxx115stollERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPji
.Lfunc_begin21:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception21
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
	lw	s1, 0(a0)
	mv	s3, a2
	mv	s2, a1
	call	__errno_location
	mv	s0, a0
	lw	s4, 0(a0)
	sw	zero, 0(a0)
	addi	a1, sp, 4
	mv	a0, s1
	mv	a2, s3
	call	__isoc23_strtoll
	lw	a2, 4(sp)
	beq	a2, s1, .LBB46_7
# %bb.1:
	lw	a3, 0(s0)
	li	a4, 34
	beq	a3, a4, .LBB46_9
# %bb.2:
	beqz	s2, .LBB46_4
# %bb.3:
	sub	a2, a2, s1
	sw	a2, 0(s2)
	lw	a3, 0(s0)
.LBB46_4:
	bnez	a3, .LBB46_6
# %bb.5:
	sw	s4, 0(s0)
.LBB46_6:
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB46_7:
.Ltmp681:
	lui	a0, %hi(.L.str.31)
	addi	a0, a0, %lo(.L.str.31)
	call	_ZSt24__throw_invalid_argumentPKc
.Ltmp682:
# %bb.8:
.LBB46_9:
.Ltmp679:
	lui	a0, %hi(.L.str.31)
	addi	a0, a0, %lo(.L.str.31)
	call	_ZSt20__throw_out_of_rangePKc
.Ltmp680:
# %bb.10:
.LBB46_11:
.Ltmp683:
	lw	a1, 0(s0)
	bnez	a1, .LBB46_13
# %bb.12:
	sw	s4, 0(s0)
.LBB46_13:
	call	_Unwind_Resume
.Lfunc_end46:
	.size	_ZNSt7__cxx115stollERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPji, .Lfunc_end46-_ZNSt7__cxx115stollERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPji
	.cfi_endproc
	.section	.gcc_except_table._ZNSt7__cxx115stollERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPji,"aG",@progbits,_ZNSt7__cxx115stollERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPji,comdat
	.p2align	2, 0x0
GCC_except_table46:
.Lexception21:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end21-.Lcst_begin21
.Lcst_begin21:
	.word	.Ltmp681-.Lfunc_begin21         # >> Call Site 1 <<
	.word	.Ltmp680-.Ltmp681               #   Call between .Ltmp681 and .Ltmp680
	.word	.Ltmp683-.Lfunc_begin21         #     jumps to .Ltmp683
	.byte	0                               #   On action: cleanup
	.word	.Ltmp680-.Lfunc_begin21         # >> Call Site 2 <<
	.word	.Lfunc_end46-.Ltmp680           #   Call between .Ltmp680 and .Lfunc_end46
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end21:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSt7__cxx115stoulERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPji,"axG",@progbits,_ZNSt7__cxx115stoulERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPji,comdat
	.weak	_ZNSt7__cxx115stoulERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPji # -- Begin function _ZNSt7__cxx115stoulERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPji
	.p2align	1
	.type	_ZNSt7__cxx115stoulERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPji,@function
_ZNSt7__cxx115stoulERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPji: # @_ZNSt7__cxx115stoulERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPji
.Lfunc_begin22:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception22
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
	lw	s1, 0(a0)
	mv	s3, a2
	mv	s2, a1
	call	__errno_location
	mv	s0, a0
	lw	s4, 0(a0)
	sw	zero, 0(a0)
	addi	a1, sp, 4
	mv	a0, s1
	mv	a2, s3
	call	__isoc23_strtoul
	lw	a1, 4(sp)
	beq	a1, s1, .LBB47_7
# %bb.1:
	lw	a2, 0(s0)
	li	a3, 34
	beq	a2, a3, .LBB47_9
# %bb.2:
	beqz	s2, .LBB47_4
# %bb.3:
	sub	a1, a1, s1
	sw	a1, 0(s2)
	lw	a2, 0(s0)
.LBB47_4:
	bnez	a2, .LBB47_6
# %bb.5:
	sw	s4, 0(s0)
.LBB47_6:
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB47_7:
.Ltmp686:
	lui	a0, %hi(.L.str.32)
	addi	a0, a0, %lo(.L.str.32)
	call	_ZSt24__throw_invalid_argumentPKc
.Ltmp687:
# %bb.8:
.LBB47_9:
.Ltmp684:
	lui	a0, %hi(.L.str.32)
	addi	a0, a0, %lo(.L.str.32)
	call	_ZSt20__throw_out_of_rangePKc
.Ltmp685:
# %bb.10:
.LBB47_11:
.Ltmp688:
	lw	a1, 0(s0)
	bnez	a1, .LBB47_13
# %bb.12:
	sw	s4, 0(s0)
.LBB47_13:
	call	_Unwind_Resume
.Lfunc_end47:
	.size	_ZNSt7__cxx115stoulERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPji, .Lfunc_end47-_ZNSt7__cxx115stoulERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPji
	.cfi_endproc
	.section	.gcc_except_table._ZNSt7__cxx115stoulERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPji,"aG",@progbits,_ZNSt7__cxx115stoulERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPji,comdat
	.p2align	2, 0x0
GCC_except_table47:
.Lexception22:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end22-.Lcst_begin22
.Lcst_begin22:
	.word	.Ltmp686-.Lfunc_begin22         # >> Call Site 1 <<
	.word	.Ltmp685-.Ltmp686               #   Call between .Ltmp686 and .Ltmp685
	.word	.Ltmp688-.Lfunc_begin22         #     jumps to .Ltmp688
	.byte	0                               #   On action: cleanup
	.word	.Ltmp685-.Lfunc_begin22         # >> Call Site 2 <<
	.word	.Lfunc_end47-.Ltmp685           #   Call between .Ltmp685 and .Lfunc_end47
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end22:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSt7__cxx119to_stringEi,"axG",@progbits,_ZNSt7__cxx119to_stringEi,comdat
	.weak	_ZNSt7__cxx119to_stringEi       # -- Begin function _ZNSt7__cxx119to_stringEi
	.p2align	1
	.type	_ZNSt7__cxx119to_stringEi,@function
_ZNSt7__cxx119to_stringEi:              # @_ZNSt7__cxx119to_stringEi
.Lfunc_begin23:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception23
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
	bltu	s0, a0, .LBB48_9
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
.LBB48_2:                               # =>This Inner Loop Header: Depth=1
	bgeu	a0, a2, .LBB48_7
# %bb.3:                                #   in Loop: Header=BB48_2 Depth=1
	mv	a3, a2
	bgeu	a7, a2, .LBB48_8
# %bb.4:                                #   in Loop: Header=BB48_2 Depth=1
	srli	a2, a3, 4
	bltu	a2, a6, .LBB48_9
# %bb.5:                                #   in Loop: Header=BB48_2 Depth=1
	mulhu	a2, a3, a4
	srli	a2, a2, 13
	addi	s1, s1, 4
	bltu	a5, a3, .LBB48_2
# %bb.6:
	addi	s1, s1, -3
	j	.LBB48_9
.LBB48_7:
	addi	s1, s1, -2
	j	.LBB48_9
.LBB48_8:
	addi	s1, s1, -1
.LBB48_9:
	srli	s4, a1, 31
	add	s1, s1, s4
	addi	s3, s2, 8
	li	a0, 16
	sw	s3, 0(s2)
	bltu	s1, a0, .LBB48_14
# %bb.10:
	bltz	s1, .LBB48_28
# %bb.11:
	addi	a0, s1, 1
	bltz	a0, .LBB48_26
# %bb.12:
.Ltmp689:
	call	_Znwj
.Ltmp690:
# %bb.13:
	mv	s3, a0
	sw	a0, 0(s2)
	sw	s1, 8(s2)
	j	.LBB48_17
.LBB48_14:
	beqz	s1, .LBB48_18
# %bb.15:
	li	a0, 1
	bne	s1, a0, .LBB48_17
# %bb.16:
	li	a0, 45
	sb	a0, 0(s3)
	j	.LBB48_18
.LBB48_17:
	li	a1, 45
	mv	a0, s3
	mv	a2, s1
	call	memset
.LBB48_18:
	sw	s1, 4(s2)
	add	s3, s3, s1
	sb	zero, 0(s3)
	lw	a6, 0(s2)
	li	a7, 100
	bltu	s0, a7, .LBB48_21
# %bb.19:
	add	a2, s1, a6
	addi	a2, a2, -1
	lui	a3, 335544
	addi	a4, a3, 1311
	lui	a3, %hi(.L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits)
	addi	a5, a3, %lo(.L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits)
	li	s1, 624
.LBB48_20:                              # =>This Inner Loop Header: Depth=1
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
	bltu	s1, a0, .LBB48_20
	j	.LBB48_22
.LBB48_21:
	mv	a3, s0
.LBB48_22:
	li	a1, 10
	add	a0, a6, s4
	bltu	a3, a1, .LBB48_24
# %bb.23:
	slli	a3, a3, 1
	lui	a1, %hi(.L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits)
	addi	a1, a1, %lo(.L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits)
	add	a1, a1, a3
	lbu	a2, 1(a1)
	sb	a2, 1(a0)
	lbu	a1, 0(a1)
	j	.LBB48_25
.LBB48_24:
	ori	a1, a3, 48
.LBB48_25:
	sb	a1, 0(a0)
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB48_26:
.Ltmp691:
	call	_ZSt17__throw_bad_allocv
.Ltmp692:
# %bb.27:
.LBB48_28:
.Ltmp693:
	lui	a0, %hi(.L.str.19)
	addi	a0, a0, %lo(.L.str.19)
	call	_ZSt20__throw_length_errorPKc
.Ltmp694:
# %bb.29:
.LBB48_30:
.Ltmp695:
	call	__clang_call_terminate
.Lfunc_end48:
	.size	_ZNSt7__cxx119to_stringEi, .Lfunc_end48-_ZNSt7__cxx119to_stringEi
	.cfi_endproc
	.section	.gcc_except_table._ZNSt7__cxx119to_stringEi,"aG",@progbits,_ZNSt7__cxx119to_stringEi,comdat
	.p2align	2, 0x0
GCC_except_table48:
.Lexception23:
	.byte	255                             # @LPStart Encoding = omit
	.byte	155                             # @TType Encoding = indirect pcrel sdata4
	.uleb128 .Lttbase10-.Lttbaseref10
.Lttbaseref10:
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end23-.Lcst_begin23
.Lcst_begin23:
	.word	.Ltmp689-.Lfunc_begin23         # >> Call Site 1 <<
	.word	.Ltmp690-.Ltmp689               #   Call between .Ltmp689 and .Ltmp690
	.word	.Ltmp695-.Lfunc_begin23         #     jumps to .Ltmp695
	.byte	1                               #   On action: 1
	.word	.Ltmp690-.Lfunc_begin23         # >> Call Site 2 <<
	.word	.Ltmp691-.Ltmp690               #   Call between .Ltmp690 and .Ltmp691
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp691-.Lfunc_begin23         # >> Call Site 3 <<
	.word	.Ltmp694-.Ltmp691               #   Call between .Ltmp691 and .Ltmp694
	.word	.Ltmp695-.Lfunc_begin23         #     jumps to .Ltmp695
	.byte	1                               #   On action: 1
.Lcst_end23:
	.byte	1                               # >> Action Record 1 <<
                                        #   Catch TypeInfo 1
	.byte	0                               #   No further actions
	.p2align	2, 0x0
                                        # >> Catch TypeInfos <<
	.word	0                               # TypeInfo 1
.Lttbase10:
	.p2align	2, 0x0
                                        # -- End function
	.text
	.p2align	1                               # -- Begin function _ZNSt13stop_callbackIZ4mainE3$_0EC2IS0_TnNSt9enable_ifIX18is_constructible_vIS0_T_EEiE4typeELi0EEEOSt10stop_tokenOS4_
	.type	_ZNSt13stop_callbackIZ4mainE3$_0EC2IS0_TnNSt9enable_ifIX18is_constructible_vIS0_T_EEiE4typeELi0EEEOSt10stop_tokenOS4_,@function
_ZNSt13stop_callbackIZ4mainE3$_0EC2IS0_TnNSt9enable_ifIX18is_constructible_vIS0_T_EEiE4typeELi0EEEOSt10stop_tokenOS4_: # @"_ZNSt13stop_callbackIZ4mainE3$_0EC2IS0_TnNSt9enable_ifIX18is_constructible_vIS0_T_EEiE4typeELi0EEEOSt10stop_tokenOS4_"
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
	mv	s0, a0
	sw	zero, 4(a0)
	sw	zero, 8(a0)
	sw	zero, 12(a0)
	sw	zero, 16(a0)
	sw	zero, 24(a0)
	lw	s1, 0(a1)
	lui	a0, %hi(_ZNSt13stop_callbackIZ4mainE3$_0E8_Cb_impl10_S_executeEPNSt10stop_token8_Stop_cbE)
	addi	a0, a0, %lo(_ZNSt13stop_callbackIZ4mainE3$_0E8_Cb_impl10_S_executeEPNSt10stop_token8_Stop_cbE)
	sw	a0, 0(s0)
	beqz	s1, .LBB49_12
# %bb.1:
	mv	s2, a1
	lw	a0, 4(s1)
	andi	a1, a0, 1
	fence	r, rw
	bnez	a1, .LBB49_8
# %bb.2:
	li	s4, 4
	addi	s3, s1, 4
	j	.LBB49_4
.LBB49_3:                               #   in Loop: Header=BB49_4 Depth=1
	call	sched_yield
	lw	a0, 4(s1)
	fence	r, rw
	andi	a1, a0, 1
	bnez	a1, .LBB49_8
.LBB49_4:                               # =>This Loop Header: Depth=1
                                        #     Child Loop BB49_13 Depth 2
	bltu	a0, s4, .LBB49_12
# %bb.5:                                #   in Loop: Header=BB49_4 Depth=1
	andi	a1, a0, 2
	bnez	a1, .LBB49_3
# %bb.6:                                #   in Loop: Header=BB49_4 Depth=1
	ori	a2, a0, 2
.LBB49_13:                              #   Parent Loop BB49_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	lr.w.aq	a1, (s3)
	bne	a1, a0, .LBB49_15
# %bb.14:                               #   in Loop: Header=BB49_13 Depth=2
	sc.w	a3, a2, (s3)
	bnez	a3, .LBB49_13
.LBB49_15:                              #   in Loop: Header=BB49_4 Depth=1
	beq	a1, a0, .LBB49_9
# %bb.7:                                #   in Loop: Header=BB49_4 Depth=1
	mv	a0, a1
	andi	a1, a1, 1
	beqz	a1, .LBB49_4
.LBB49_8:
	lw	a5, 0(s0)
	mv	a0, s0
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
	jr	a5
.LBB49_9:
	lw	a0, 8(s1)
	sw	a0, 8(s0)
	beqz	a0, .LBB49_11
# %bb.10:
	sw	s0, 4(a0)
.LBB49_11:
	sw	s0, 8(s1)
	li	a0, -2
	amoadd.w.rl	zero, a0, (s3)
	lw	a0, 0(s2)
	lw	a1, 24(s0)
	sw	a0, 24(s0)
	sw	a1, 0(s2)
.LBB49_12:
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.Lfunc_end49:
	.size	_ZNSt13stop_callbackIZ4mainE3$_0EC2IS0_TnNSt9enable_ifIX18is_constructible_vIS0_T_EEiE4typeELi0EEEOSt10stop_tokenOS4_, .Lfunc_end49-_ZNSt13stop_callbackIZ4mainE3$_0EC2IS0_TnNSt9enable_ifIX18is_constructible_vIS0_T_EEiE4typeELi0EEEOSt10stop_tokenOS4_
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE6substrEjj,"axG",@progbits,_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE6substrEjj,comdat
	.weak	_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE6substrEjj # -- Begin function _ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE6substrEjj
	.p2align	1
	.type	_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE6substrEjj,@function
_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE6substrEjj: # @_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE6substrEjj
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	.cfi_offset ra, -4
	lw	a4, 4(a1)
	bltu	a4, a2, .LBB50_2
# %bb.1:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2ERKS4_jj
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.LBB50_2:
	lui	a0, %hi(.L.str.25)
	addi	a0, a0, %lo(.L.str.25)
	lui	a1, %hi(.L.str.37)
	addi	a1, a1, %lo(.L.str.37)
	mv	a3, a4
	call	_ZSt24__throw_out_of_range_fmtPKcz
.Lfunc_end50:
	.size	_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE6substrEjj, .Lfunc_end50-_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE6substrEjj
	.cfi_endproc
                                        # -- End function
	.text
	.p2align	1                               # -- Begin function _ZNSt13stop_callbackIZ4mainE3$_0ED2Ev
	.type	_ZNSt13stop_callbackIZ4mainE3$_0ED2Ev,@function
_ZNSt13stop_callbackIZ4mainE3$_0ED2Ev:  # @"_ZNSt13stop_callbackIZ4mainE3$_0ED2Ev"
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	mv	s0, a0
	lw	a0, 24(a0)
	beqz	a0, .LBB51_4
# %bb.1:
	mv	a1, s0
	call	_ZNSt10stop_token13_Stop_state_t18_M_remove_callbackEPNS_8_Stop_cbE
	lw	a0, 24(s0)
	beqz	a0, .LBB51_4
# %bb.2:
	li	a1, -1
	amoadd.w.aqrl	a1, a1, (a0)
	li	a2, 1
	bne	a1, a2, .LBB51_4
# %bb.3:
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	tail	_ZdlPv
.LBB51_4:
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.Lfunc_end51:
	.size	_ZNSt13stop_callbackIZ4mainE3$_0ED2Ev, .Lfunc_end51-_ZNSt13stop_callbackIZ4mainE3$_0ED2Ev
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSt3anyD2Ev,"axG",@progbits,_ZNSt3anyD2Ev,comdat
	.weak	_ZNSt3anyD2Ev                   # -- Begin function _ZNSt3anyD2Ev
	.p2align	1
	.type	_ZNSt3anyD2Ev,@function
_ZNSt3anyD2Ev:                          # @_ZNSt3anyD2Ev
.Lfunc_begin24:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception24
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	lw	a3, 0(a0)
	beqz	a3, .LBB52_3
# %bb.1:
.Ltmp696:
	mv	s0, a0
	li	a0, 3
	mv	a1, s0
	li	a2, 0
	jalr	a3
.Ltmp697:
# %bb.2:
	sw	zero, 0(s0)
.LBB52_3:
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.LBB52_4:
.Ltmp698:
	call	__clang_call_terminate
.Lfunc_end52:
	.size	_ZNSt3anyD2Ev, .Lfunc_end52-_ZNSt3anyD2Ev
	.cfi_endproc
	.section	.gcc_except_table._ZNSt3anyD2Ev,"aG",@progbits,_ZNSt3anyD2Ev,comdat
	.p2align	2, 0x0
GCC_except_table52:
.Lexception24:
	.byte	255                             # @LPStart Encoding = omit
	.byte	155                             # @TType Encoding = indirect pcrel sdata4
	.uleb128 .Lttbase11-.Lttbaseref11
.Lttbaseref11:
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end24-.Lcst_begin24
.Lcst_begin24:
	.word	.Ltmp696-.Lfunc_begin24         # >> Call Site 1 <<
	.word	.Ltmp697-.Ltmp696               #   Call between .Ltmp696 and .Ltmp697
	.word	.Ltmp698-.Lfunc_begin24         #     jumps to .Ltmp698
	.byte	1                               #   On action: 1
.Lcst_end24:
	.byte	1                               # >> Action Record 1 <<
                                        #   Catch TypeInfo 1
	.byte	0                               #   No further actions
	.p2align	2, 0x0
                                        # >> Catch TypeInfos <<
	.word	0                               # TypeInfo 1
.Lttbase11:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSt6atomicISt10shared_ptrIiEED2Ev,"axG",@progbits,_ZNSt6atomicISt10shared_ptrIiEED2Ev,comdat
	.weak	_ZNSt6atomicISt10shared_ptrIiEED2Ev # -- Begin function _ZNSt6atomicISt10shared_ptrIiEED2Ev
	.p2align	1
	.type	_ZNSt6atomicISt10shared_ptrIiEED2Ev,@function
_ZNSt6atomicISt10shared_ptrIiEED2Ev:    # @_ZNSt6atomicISt10shared_ptrIiEED2Ev
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	lw	s0, 4(a0)
	beqz	s0, .LBB53_8
# %bb.1:
	lui	a0, %hi(__libc_single_threaded)
	lbu	a0, %lo(__libc_single_threaded)(a0)
	beqz	a0, .LBB53_3
# %bb.2:
	lw	a0, 4(s0)
	addi	a1, a0, -1
	sw	a1, 4(s0)
	li	a1, 1
	beq	a0, a1, .LBB53_4
	j	.LBB53_8
.LBB53_3:
	addi	a0, s0, 4
	li	a1, -1
	amoadd.w.aqrl	a0, a1, (a0)
	li	a1, 1
	bne	a0, a1, .LBB53_8
.LBB53_4:
	lw	a0, 0(s0)
	lw	a1, 8(a0)
	mv	a0, s0
	jalr	a1
	lui	a0, %hi(__libc_single_threaded)
	lbu	a0, %lo(__libc_single_threaded)(a0)
	beqz	a0, .LBB53_7
# %bb.5:
	lw	a0, 8(s0)
	addi	a1, a0, -1
	sw	a1, 8(s0)
	li	a1, 1
	bne	a0, a1, .LBB53_8
.LBB53_6:
	lw	a0, 0(s0)
	lw	a5, 12(a0)
	mv	a0, s0
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	jr	a5
.LBB53_7:
	addi	a0, s0, 8
	li	a1, -1
	amoadd.w.aqrl	a0, a1, (a0)
	li	a1, 1
	beq	a0, a1, .LBB53_6
.LBB53_8:
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.Lfunc_end53:
	.size	_ZNSt6atomicISt10shared_ptrIiEED2Ev, .Lfunc_end53-_ZNSt6atomicISt10shared_ptrIiEED2Ev
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSt13packaged_taskIFiiEED2Ev,"axG",@progbits,_ZNSt13packaged_taskIFiiEED2Ev,comdat
	.weak	_ZNSt13packaged_taskIFiiEED2Ev  # -- Begin function _ZNSt13packaged_taskIFiiEED2Ev
	.p2align	1
	.type	_ZNSt13packaged_taskIFiiEED2Ev,@function
_ZNSt13packaged_taskIFiiEED2Ev:         # @_ZNSt13packaged_taskIFiiEED2Ev
.Lfunc_begin25:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception25
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	mv	s0, a0
	lw	a0, 0(a0)
	beqz	a0, .LBB54_7
# %bb.1:
	lw	a1, 4(s0)
	beqz	a1, .LBB54_3
# %bb.2:
	lw	a1, 4(a1)
	li	a2, 1
	beq	a1, a2, .LBB54_7
.LBB54_3:
	lw	a1, 20(a0)
	sw	zero, 20(a0)
	sw	a1, 4(sp)
.Ltmp699:
	addi	a1, sp, 4
	call	_ZNSt13__future_base13_State_baseV216_M_break_promiseESt10unique_ptrINS_12_Result_baseENS2_8_DeleterEE
.Ltmp700:
# %bb.4:
	lw	a0, 4(sp)
	beqz	a0, .LBB54_6
# %bb.5:
	lw	a1, 0(a0)
	lw	a1, 0(a1)
.Ltmp702:
	jalr	a1
.Ltmp703:
.LBB54_6:
	sw	zero, 4(sp)
.LBB54_7:
	lw	s0, 4(s0)
	beqz	s0, .LBB54_14
# %bb.8:
	lui	a0, %hi(__libc_single_threaded)
	lbu	a0, %lo(__libc_single_threaded)(a0)
	beqz	a0, .LBB54_10
# %bb.9:
	lw	a0, 4(s0)
	addi	a1, a0, -1
	sw	a1, 4(s0)
	li	a1, 1
	beq	a0, a1, .LBB54_11
	j	.LBB54_14
.LBB54_10:
	addi	a0, s0, 4
	li	a1, -1
	amoadd.w.aqrl	a0, a1, (a0)
	li	a1, 1
	bne	a0, a1, .LBB54_14
.LBB54_11:
	lw	a0, 0(s0)
	lw	a1, 8(a0)
	mv	a0, s0
	jalr	a1
	lui	a0, %hi(__libc_single_threaded)
	lbu	a0, %lo(__libc_single_threaded)(a0)
	beqz	a0, .LBB54_15
# %bb.12:
	lw	a0, 8(s0)
	addi	a1, a0, -1
	sw	a1, 8(s0)
	li	a1, 1
	bne	a0, a1, .LBB54_14
.LBB54_13:
	lw	a0, 0(s0)
	lw	a1, 12(a0)
	mv	a0, s0
	jalr	a1
.LBB54_14:
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.LBB54_15:
	addi	a0, s0, 8
	li	a1, -1
	amoadd.w.aqrl	a0, a1, (a0)
	li	a1, 1
	beq	a0, a1, .LBB54_13
	j	.LBB54_14
.LBB54_16:
.Ltmp704:
	call	__clang_call_terminate
.LBB54_17:
.Ltmp701:
	call	__clang_call_terminate
.Lfunc_end54:
	.size	_ZNSt13packaged_taskIFiiEED2Ev, .Lfunc_end54-_ZNSt13packaged_taskIFiiEED2Ev
	.cfi_endproc
	.section	.gcc_except_table._ZNSt13packaged_taskIFiiEED2Ev,"aG",@progbits,_ZNSt13packaged_taskIFiiEED2Ev,comdat
	.p2align	2, 0x0
GCC_except_table54:
.Lexception25:
	.byte	255                             # @LPStart Encoding = omit
	.byte	155                             # @TType Encoding = indirect pcrel sdata4
	.uleb128 .Lttbase12-.Lttbaseref12
.Lttbaseref12:
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end25-.Lcst_begin25
.Lcst_begin25:
	.word	.Ltmp699-.Lfunc_begin25         # >> Call Site 1 <<
	.word	.Ltmp700-.Ltmp699               #   Call between .Ltmp699 and .Ltmp700
	.word	.Ltmp701-.Lfunc_begin25         #     jumps to .Ltmp701
	.byte	1                               #   On action: 1
	.word	.Ltmp702-.Lfunc_begin25         # >> Call Site 2 <<
	.word	.Ltmp703-.Ltmp702               #   Call between .Ltmp702 and .Ltmp703
	.word	.Ltmp704-.Lfunc_begin25         #     jumps to .Ltmp704
	.byte	1                               #   On action: 1
	.word	.Ltmp703-.Lfunc_begin25         # >> Call Site 3 <<
	.word	.Lfunc_end54-.Ltmp703           #   Call between .Ltmp703 and .Lfunc_end54
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end25:
	.byte	1                               # >> Action Record 1 <<
                                        #   Catch TypeInfo 1
	.byte	0                               #   No further actions
	.p2align	2, 0x0
                                        # >> Catch TypeInfos <<
	.word	0                               # TypeInfo 1
.Lttbase12:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSt14__basic_futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev,"axG",@progbits,_ZNSt14__basic_futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev,comdat
	.weak	_ZNSt14__basic_futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev # -- Begin function _ZNSt14__basic_futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev
	.p2align	1
	.type	_ZNSt14__basic_futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev,@function
_ZNSt14__basic_futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev: # @_ZNSt14__basic_futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	lw	s0, 4(a0)
	beqz	s0, .LBB55_8
# %bb.1:
	lui	a0, %hi(__libc_single_threaded)
	lbu	a0, %lo(__libc_single_threaded)(a0)
	beqz	a0, .LBB55_3
# %bb.2:
	lw	a0, 4(s0)
	addi	a1, a0, -1
	sw	a1, 4(s0)
	li	a1, 1
	beq	a0, a1, .LBB55_4
	j	.LBB55_8
.LBB55_3:
	addi	a0, s0, 4
	li	a1, -1
	amoadd.w.aqrl	a0, a1, (a0)
	li	a1, 1
	bne	a0, a1, .LBB55_8
.LBB55_4:
	lw	a0, 0(s0)
	lw	a1, 8(a0)
	mv	a0, s0
	jalr	a1
	lui	a0, %hi(__libc_single_threaded)
	lbu	a0, %lo(__libc_single_threaded)(a0)
	beqz	a0, .LBB55_7
# %bb.5:
	lw	a0, 8(s0)
	addi	a1, a0, -1
	sw	a1, 8(s0)
	li	a1, 1
	bne	a0, a1, .LBB55_8
.LBB55_6:
	lw	a0, 0(s0)
	lw	a5, 12(a0)
	mv	a0, s0
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	jr	a5
.LBB55_7:
	addi	a0, s0, 8
	li	a1, -1
	amoadd.w.aqrl	a0, a1, (a0)
	li	a1, 1
	beq	a0, a1, .LBB55_6
.LBB55_8:
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.Lfunc_end55:
	.size	_ZNSt14__basic_futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev, .Lfunc_end55-_ZNSt14__basic_futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev,"axG",@progbits,_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev,comdat
	.weak	_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev # -- Begin function _ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev
	.p2align	1
	.type	_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev,@function
_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev: # @_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev
.Lfunc_begin26:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception26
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
	beqz	a0, .LBB56_7
# %bb.1:
	lw	a1, 4(s0)
	beqz	a1, .LBB56_3
# %bb.2:
	lw	a1, 4(a1)
	li	a2, 1
	beq	a1, a2, .LBB56_7
.LBB56_3:
	lw	a1, 8(s0)
	sw	zero, 8(s0)
	sw	a1, 0(sp)
.Ltmp705:
	mv	a1, sp
	call	_ZNSt13__future_base13_State_baseV216_M_break_promiseESt10unique_ptrINS_12_Result_baseENS2_8_DeleterEE
.Ltmp706:
# %bb.4:
	lw	a0, 0(sp)
	beqz	a0, .LBB56_6
# %bb.5:
	lw	a1, 0(a0)
	lw	a1, 0(a1)
.Ltmp708:
	jalr	a1
.Ltmp709:
.LBB56_6:
	sw	zero, 0(sp)
.LBB56_7:
	lw	a0, 8(s0)
	beqz	a0, .LBB56_9
# %bb.8:
	lw	a1, 0(a0)
	lw	a1, 0(a1)
.Ltmp711:
	jalr	a1
.Ltmp712:
.LBB56_9:
	lw	s1, 4(s0)
	sw	zero, 8(s0)
	beqz	s1, .LBB56_16
# %bb.10:
	lui	a0, %hi(__libc_single_threaded)
	lbu	a0, %lo(__libc_single_threaded)(a0)
	beqz	a0, .LBB56_12
# %bb.11:
	lw	a0, 4(s1)
	addi	a1, a0, -1
	sw	a1, 4(s1)
	li	a1, 1
	beq	a0, a1, .LBB56_13
	j	.LBB56_16
.LBB56_12:
	addi	a0, s1, 4
	li	a1, -1
	amoadd.w.aqrl	a0, a1, (a0)
	li	a1, 1
	bne	a0, a1, .LBB56_16
.LBB56_13:
	lw	a0, 0(s1)
	lw	a1, 8(a0)
	mv	a0, s1
	jalr	a1
	lui	a0, %hi(__libc_single_threaded)
	lbu	a0, %lo(__libc_single_threaded)(a0)
	beqz	a0, .LBB56_17
# %bb.14:
	lw	a0, 8(s1)
	addi	a1, a0, -1
	sw	a1, 8(s1)
	li	a1, 1
	bne	a0, a1, .LBB56_16
.LBB56_15:
	lw	a0, 0(s1)
	lw	a1, 12(a0)
	mv	a0, s1
	jalr	a1
.LBB56_16:
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	lw	s1, 4(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.LBB56_17:
	addi	a0, s1, 8
	li	a1, -1
	amoadd.w.aqrl	a0, a1, (a0)
	li	a1, 1
	beq	a0, a1, .LBB56_15
	j	.LBB56_16
.LBB56_18:
.Ltmp710:
	call	__clang_call_terminate
.LBB56_19:
.Ltmp707:
	call	__clang_call_terminate
.LBB56_20:
.Ltmp713:
	call	__clang_call_terminate
.Lfunc_end56:
	.size	_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev, .Lfunc_end56-_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev
	.cfi_endproc
	.section	.gcc_except_table._ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev,"aG",@progbits,_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev,comdat
	.p2align	2, 0x0
GCC_except_table56:
.Lexception26:
	.byte	255                             # @LPStart Encoding = omit
	.byte	155                             # @TType Encoding = indirect pcrel sdata4
	.uleb128 .Lttbase13-.Lttbaseref13
.Lttbaseref13:
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end26-.Lcst_begin26
.Lcst_begin26:
	.word	.Ltmp705-.Lfunc_begin26         # >> Call Site 1 <<
	.word	.Ltmp706-.Ltmp705               #   Call between .Ltmp705 and .Ltmp706
	.word	.Ltmp707-.Lfunc_begin26         #     jumps to .Ltmp707
	.byte	1                               #   On action: 1
	.word	.Ltmp708-.Lfunc_begin26         # >> Call Site 2 <<
	.word	.Ltmp709-.Ltmp708               #   Call between .Ltmp708 and .Ltmp709
	.word	.Ltmp710-.Lfunc_begin26         #     jumps to .Ltmp710
	.byte	1                               #   On action: 1
	.word	.Ltmp711-.Lfunc_begin26         # >> Call Site 3 <<
	.word	.Ltmp712-.Ltmp711               #   Call between .Ltmp711 and .Ltmp712
	.word	.Ltmp713-.Lfunc_begin26         #     jumps to .Ltmp713
	.byte	1                               #   On action: 1
	.word	.Ltmp712-.Lfunc_begin26         # >> Call Site 4 <<
	.word	.Lfunc_end56-.Ltmp712           #   Call between .Ltmp712 and .Lfunc_end56
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end26:
	.byte	1                               # >> Action Record 1 <<
                                        #   Catch TypeInfo 1
	.byte	0                               #   No further actions
	.p2align	2, 0x0
                                        # >> Catch TypeInfos <<
	.word	0                               # TypeInfo 1
.Lttbase13:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZSt23__atomic_notify_addressIiEvPKT_b,"axG",@progbits,_ZSt23__atomic_notify_addressIiEvPKT_b,comdat
	.weak	_ZSt23__atomic_notify_addressIiEvPKT_b # -- Begin function _ZSt23__atomic_notify_addressIiEvPKT_b
	.p2align	1
	.type	_ZSt23__atomic_notify_addressIiEvPKT_b,@function
_ZSt23__atomic_notify_addressIiEvPKT_b: # @_ZSt23__atomic_notify_addressIiEvPKT_b
	.cfi_startproc
# %bb.0:
	mv	a4, a0
	lui	a0, %hi(_ZZNSt8__detail18__waiter_pool_base6_S_forEPKvE3__w)
	addi	a0, a0, %lo(_ZZNSt8__detail18__waiter_pool_base6_S_forEPKvE3__w)
	slli	a2, a4, 5
	andi	a2, a2, 1920
	add	a0, a0, a2
	addi	a2, a0, 64
	bne	a2, a4, .LBB57_2
# %bb.1:
	li	a1, 1
	amoadd.w.aqrl	zero, a1, (a4)
.LBB57_2:
	fence	rw, rw
	lw	a0, 0(a0)
	fence	r, rw
	beqz	a0, .LBB57_5
# %bb.3:
	bnez	a1, .LBB57_6
# %bb.4:
	li	a3, 1
	j	.LBB57_7
.LBB57_5:
	ret
.LBB57_6:
	lui	a3, 524288
	addi	a3, a3, -1
.LBB57_7:
	lui	a0, 2304
	addi	a0, a0, 240
	li	a2, 1
	mv	a1, a4
	tail	syscall
.Lfunc_end57:
	.size	_ZSt23__atomic_notify_addressIiEvPKT_b, .Lfunc_end57-_ZSt23__atomic_notify_addressIiEvPKT_b
	.cfi_endproc
                                        # -- End function
	.section	.text._ZSt21__atomic_wait_addressIiZNKSt5latch4waitEvEUlvE_EvPKT_T0_,"axG",@progbits,_ZSt21__atomic_wait_addressIiZNKSt5latch4waitEvEUlvE_EvPKT_T0_,comdat
	.weak	_ZSt21__atomic_wait_addressIiZNKSt5latch4waitEvEUlvE_EvPKT_T0_ # -- Begin function _ZSt21__atomic_wait_addressIiZNKSt5latch4waitEvEUlvE_EvPKT_T0_
	.p2align	1
	.type	_ZSt21__atomic_wait_addressIiZNKSt5latch4waitEvEUlvE_EvPKT_T0_,@function
_ZSt21__atomic_wait_addressIiZNKSt5latch4waitEvEUlvE_EvPKT_T0_: # @_ZSt21__atomic_wait_addressIiZNKSt5latch4waitEvEUlvE_EvPKT_T0_
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	.cfi_offset ra, -4
	lui	a2, %hi(_ZZNSt8__detail18__waiter_pool_base6_S_forEPKvE3__w)
	addi	a2, a2, %lo(_ZZNSt8__detail18__waiter_pool_base6_S_forEPKvE3__w)
	slli	a3, a0, 5
	andi	a3, a3, 1920
	add	a2, a2, a3
	sw	a2, 4(sp)
	sw	a0, 8(sp)
	li	a0, 1
	amoadd.w.aqrl	zero, a0, (a2)
	addi	a0, sp, 4
	call	_ZNSt8__detail8__waiterISt17integral_constantIbLb1EEE10_M_do_waitIZNKSt5latch4waitEvEUlvE_EEvT_
	lw	a0, 4(sp)
	li	a1, -1
	amoadd.w.rl	zero, a1, (a0)
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.Lfunc_end58:
	.size	_ZSt21__atomic_wait_addressIiZNKSt5latch4waitEvEUlvE_EvPKT_T0_, .Lfunc_end58-_ZSt21__atomic_wait_addressIiZNKSt5latch4waitEvEUlvE_EvPKT_T0_
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSt8__detail8__waiterISt17integral_constantIbLb1EEE10_M_do_waitIZNKSt5latch4waitEvEUlvE_EEvT_,"axG",@progbits,_ZNSt8__detail8__waiterISt17integral_constantIbLb1EEE10_M_do_waitIZNKSt5latch4waitEvEUlvE_EEvT_,comdat
	.weak	_ZNSt8__detail8__waiterISt17integral_constantIbLb1EEE10_M_do_waitIZNKSt5latch4waitEvEUlvE_EEvT_ # -- Begin function _ZNSt8__detail8__waiterISt17integral_constantIbLb1EEE10_M_do_waitIZNKSt5latch4waitEvEUlvE_EEvT_
	.p2align	1
	.type	_ZNSt8__detail8__waiterISt17integral_constantIbLb1EEE10_M_do_waitIZNKSt5latch4waitEvEUlvE_EEvT_,@function
_ZNSt8__detail8__waiterISt17integral_constantIbLb1EEE10_M_do_waitIZNKSt5latch4waitEvEUlvE_EEvT_: # @_ZNSt8__detail8__waiterISt17integral_constantIbLb1EEE10_M_do_waitIZNKSt5latch4waitEvEUlvE_EEvT_
.Lfunc_begin27:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception27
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
	mv	s0, a1
	mv	s1, a0
	lui	a0, 2304
	addi	s2, a0, 240
	li	s3, 4
	li	s4, 11
	j	.LBB59_2
.LBB59_1:                               #   in Loop: Header=BB59_2 Depth=1
	lw	a0, 0(s0)
	fence	r, rw
	beqz	a0, .LBB59_8
.LBB59_2:                               # =>This Inner Loop Header: Depth=1
	lw	a0, 4(s1)
	addi	a2, sp, 4
	mv	a1, s0
	call	_ZNSt8__detail13__waiter_baseINS_13__waiter_poolEE10_S_do_spinIZNKSt5latch4waitEvEUlvE_NS_21__default_spin_policyEEEbPKiT_RiT0_
	bnez	a0, .LBB59_8
# %bb.3:                                #   in Loop: Header=BB59_2 Depth=1
	lw	a1, 4(s1)
	lw	a3, 4(sp)
	mv	a0, s2
	li	a2, 0
	li	a4, 0
	call	syscall
	beqz	a0, .LBB59_1
# %bb.4:                                #   in Loop: Header=BB59_2 Depth=1
	call	__errno_location
	lw	a0, 0(a0)
	beq	a0, s3, .LBB59_1
# %bb.5:                                #   in Loop: Header=BB59_2 Depth=1
	beq	a0, s4, .LBB59_1
# %bb.6:
.Ltmp714:
	call	_ZSt20__throw_system_errori
.Ltmp715:
# %bb.7:
.LBB59_8:
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB59_9:
.Ltmp716:
	call	__clang_call_terminate
.Lfunc_end59:
	.size	_ZNSt8__detail8__waiterISt17integral_constantIbLb1EEE10_M_do_waitIZNKSt5latch4waitEvEUlvE_EEvT_, .Lfunc_end59-_ZNSt8__detail8__waiterISt17integral_constantIbLb1EEE10_M_do_waitIZNKSt5latch4waitEvEUlvE_EEvT_
	.cfi_endproc
	.section	.gcc_except_table._ZNSt8__detail8__waiterISt17integral_constantIbLb1EEE10_M_do_waitIZNKSt5latch4waitEvEUlvE_EEvT_,"aG",@progbits,_ZNSt8__detail8__waiterISt17integral_constantIbLb1EEE10_M_do_waitIZNKSt5latch4waitEvEUlvE_EEvT_,comdat
	.p2align	2, 0x0
GCC_except_table59:
.Lexception27:
	.byte	255                             # @LPStart Encoding = omit
	.byte	155                             # @TType Encoding = indirect pcrel sdata4
	.uleb128 .Lttbase14-.Lttbaseref14
.Lttbaseref14:
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end27-.Lcst_begin27
.Lcst_begin27:
	.word	.Ltmp714-.Lfunc_begin27         # >> Call Site 1 <<
	.word	.Ltmp715-.Ltmp714               #   Call between .Ltmp714 and .Ltmp715
	.word	.Ltmp716-.Lfunc_begin27         #     jumps to .Ltmp716
	.byte	1                               #   On action: 1
.Lcst_end27:
	.byte	1                               # >> Action Record 1 <<
                                        #   Catch TypeInfo 1
	.byte	0                               #   No further actions
	.p2align	2, 0x0
                                        # >> Catch TypeInfos <<
	.word	0                               # TypeInfo 1
.Lttbase14:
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
	beqz	a0, .LBB60_17
# %bb.1:
	mv	s1, a1
	call	sched_yield
	lw	a0, 0(s1)
	fence	r, rw
	beqz	a0, .LBB60_17
# %bb.2:
	call	sched_yield
	lw	a0, 0(s1)
	fence	r, rw
	beqz	a0, .LBB60_17
# %bb.3:
	call	sched_yield
	lw	a0, 0(s1)
	fence	r, rw
	beqz	a0, .LBB60_17
# %bb.4:
	call	sched_yield
	lw	a0, 0(s1)
	fence	r, rw
	beqz	a0, .LBB60_17
# %bb.5:
	call	sched_yield
	lw	a0, 0(s1)
	fence	r, rw
	beqz	a0, .LBB60_17
# %bb.6:
	call	sched_yield
	lw	a0, 0(s1)
	fence	r, rw
	beqz	a0, .LBB60_17
# %bb.7:
	call	sched_yield
	lw	a0, 0(s1)
	fence	r, rw
	beqz	a0, .LBB60_17
# %bb.8:
	call	sched_yield
	lw	a0, 0(s1)
	fence	r, rw
	beqz	a0, .LBB60_17
# %bb.9:
	call	sched_yield
	lw	a0, 0(s1)
	fence	r, rw
	beqz	a0, .LBB60_17
# %bb.10:
	call	sched_yield
	lw	a0, 0(s1)
	fence	r, rw
	beqz	a0, .LBB60_17
# %bb.11:
	call	sched_yield
	lw	a0, 0(s1)
	fence	r, rw
	beqz	a0, .LBB60_17
# %bb.12:
	call	sched_yield
	lw	a0, 0(s1)
	fence	r, rw
	beqz	a0, .LBB60_17
# %bb.13:
	call	sched_yield
	lw	a0, 0(s1)
	fence	r, rw
	beqz	a0, .LBB60_17
# %bb.14:
	call	sched_yield
	lw	a0, 0(s1)
	fence	r, rw
	beqz	a0, .LBB60_17
# %bb.15:
	call	sched_yield
	lw	a0, 0(s1)
	fence	r, rw
	beqz	a0, .LBB60_17
# %bb.16:
	call	sched_yield
	li	s0, 0
.LBB60_17:
	mv	a0, s0
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	lw	s1, 4(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.Lfunc_end60:
	.size	_ZNSt8__detail13__waiter_baseINS_13__waiter_poolEE10_S_do_spinIZNKSt5latch4waitEvEUlvE_NS_21__default_spin_policyEEEbPKiT_RiT0_, .Lfunc_end60-_ZNSt8__detail13__waiter_baseINS_13__waiter_poolEE10_S_do_spinIZNKSt5latch4waitEvEUlvE_NS_21__default_spin_policyEEEbPKiT_RiT0_
	.cfi_endproc
                                        # -- End function
	.section	.text._ZN8countingD0Ev,"axG",@progbits,_ZN8countingD0Ev,comdat
	.weak	_ZN8countingD0Ev                # -- Begin function _ZN8countingD0Ev
	.p2align	1
	.type	_ZN8countingD0Ev,@function
_ZN8countingD0Ev:                       # @_ZN8countingD0Ev
# %bb.0:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	mv	s0, a0
	call	_ZNSt3pmr15memory_resourceD2Ev
	mv	a0, s0
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	tail	_ZdlPv
.Lfunc_end61:
	.size	_ZN8countingD0Ev, .Lfunc_end61-_ZN8countingD0Ev
                                        # -- End function
	.section	.text._ZN8counting11do_allocateEjj,"axG",@progbits,_ZN8counting11do_allocateEjj,comdat
	.weak	_ZN8counting11do_allocateEjj    # -- Begin function _ZN8counting11do_allocateEjj
	.p2align	1
	.type	_ZN8counting11do_allocateEjj,@function
_ZN8counting11do_allocateEjj:           # @_ZN8counting11do_allocateEjj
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
	lw	a3, 4(a0)
	lw	a4, 12(a0)
	mv	s0, a2
	mv	s1, a1
	addi	a3, a3, 1
	sw	a3, 4(a0)
	add	a4, a4, a1
	sw	a4, 12(a0)
	call	_ZNSt3pmr19new_delete_resourceEv
	lw	a1, 0(a0)
	lw	a5, 8(a1)
	mv	a1, s1
	mv	a2, s0
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	lw	s1, 4(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	jr	a5
.Lfunc_end62:
	.size	_ZN8counting11do_allocateEjj, .Lfunc_end62-_ZN8counting11do_allocateEjj
	.cfi_endproc
                                        # -- End function
	.section	.text._ZN8counting13do_deallocateEPvjj,"axG",@progbits,_ZN8counting13do_deallocateEPvjj,comdat
	.weak	_ZN8counting13do_deallocateEPvjj # -- Begin function _ZN8counting13do_deallocateEPvjj
	.p2align	1
	.type	_ZN8counting13do_deallocateEPvjj,@function
_ZN8counting13do_deallocateEPvjj:       # @_ZN8counting13do_deallocateEPvjj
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
	lw	a4, 8(a0)
	lw	a5, 12(a0)
	mv	s2, a3
	mv	s1, a2
	mv	s0, a1
	addi	a4, a4, 1
	sw	a4, 8(a0)
	sub	a5, a5, a2
	sw	a5, 12(a0)
	call	_ZNSt3pmr19new_delete_resourceEv
	lw	a1, 0(a0)
	lw	a5, 12(a1)
	mv	a1, s0
	mv	a2, s1
	mv	a3, s2
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	lw	s1, 4(sp)                       # 4-byte Folded Reload
	lw	s2, 0(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	jr	a5
.Lfunc_end63:
	.size	_ZN8counting13do_deallocateEPvjj, .Lfunc_end63-_ZN8counting13do_deallocateEPvjj
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNK8counting11do_is_equalERKNSt3pmr15memory_resourceE,"axG",@progbits,_ZNK8counting11do_is_equalERKNSt3pmr15memory_resourceE,comdat
	.weak	_ZNK8counting11do_is_equalERKNSt3pmr15memory_resourceE # -- Begin function _ZNK8counting11do_is_equalERKNSt3pmr15memory_resourceE
	.p2align	1
	.type	_ZNK8counting11do_is_equalERKNSt3pmr15memory_resourceE,@function
_ZNK8counting11do_is_equalERKNSt3pmr15memory_resourceE: # @_ZNK8counting11do_is_equalERKNSt3pmr15memory_resourceE
# %bb.0:
	xor	a0, a0, a1
	seqz	a0, a0
	ret
.Lfunc_end64:
	.size	_ZNK8counting11do_is_equalERKNSt3pmr15memory_resourceE, .Lfunc_end64-_ZNK8counting11do_is_equalERKNSt3pmr15memory_resourceE
                                        # -- End function
	.section	.text._ZNSt6vectorIiNSt3pmr21polymorphic_allocatorIiEEE17_M_realloc_insertIJRKiEEEvN9__gnu_cxx17__normal_iteratorIPiS3_EEDpOT_,"axG",@progbits,_ZNSt6vectorIiNSt3pmr21polymorphic_allocatorIiEEE17_M_realloc_insertIJRKiEEEvN9__gnu_cxx17__normal_iteratorIPiS3_EEDpOT_,comdat
	.weak	_ZNSt6vectorIiNSt3pmr21polymorphic_allocatorIiEEE17_M_realloc_insertIJRKiEEEvN9__gnu_cxx17__normal_iteratorIPiS3_EEDpOT_ # -- Begin function _ZNSt6vectorIiNSt3pmr21polymorphic_allocatorIiEEE17_M_realloc_insertIJRKiEEEvN9__gnu_cxx17__normal_iteratorIPiS3_EEDpOT_
	.p2align	1
	.type	_ZNSt6vectorIiNSt3pmr21polymorphic_allocatorIiEEE17_M_realloc_insertIJRKiEEEvN9__gnu_cxx17__normal_iteratorIPiS3_EEDpOT_,@function
_ZNSt6vectorIiNSt3pmr21polymorphic_allocatorIiEEE17_M_realloc_insertIJRKiEEEvN9__gnu_cxx17__normal_iteratorIPiS3_EEDpOT_: # @_ZNSt6vectorIiNSt3pmr21polymorphic_allocatorIiEEE17_M_realloc_insertIJRKiEEEvN9__gnu_cxx17__normal_iteratorIPiS3_EEDpOT_
.Lfunc_begin28:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception28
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
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	.cfi_offset s4, -24
	.cfi_offset s5, -28
	.cfi_offset s6, -32
	.cfi_offset s7, -36
	mv	s4, a0
	lw	s7, 8(a0)
	lw	s3, 4(a0)
	sub	a0, s7, s3
	lui	a3, 524288
	addi	a3, a3, -4
	beq	a0, a3, .LBB65_16
# %bb.1:
	mv	s5, a2
	mv	s1, a1
	srai	a0, a0, 2
	seqz	a1, a0
	add	a1, a1, a0
	add	a2, a1, a0
	lui	a0, 131072
	addi	a0, a0, -1
	mv	a3, a2
	bltu	a2, a0, .LBB65_3
# %bb.2:
	mv	a3, a0
.LBB65_3:
	bltu	a2, a1, .LBB65_5
# %bb.4:
	mv	a0, a3
.LBB65_5:
	sub	s0, s1, s3
	srai	s0, s0, 2
	slli	s2, a0, 2
	beqz	a0, .LBB65_7
# %bb.6:
	lw	a0, 0(s4)
	lw	a1, 0(a0)
	lw	a3, 8(a1)
	li	a2, 4
	mv	a1, s2
	jalr	a3
	mv	s6, a0
	j	.LBB65_8
.LBB65_7:
	li	s6, 0
.LBB65_8:
	lw	a0, 0(s5)
	slli	s0, s0, 2
	add	s0, s0, s6
	sw	a0, 0(s0)
	mv	s0, s6
	beq	s3, s1, .LBB65_11
# %bb.9:
	mv	s0, s6
	mv	a0, s3
.LBB65_10:                              # =>This Inner Loop Header: Depth=1
	lw	a1, 0(a0)
	sw	a1, 0(s0)
	addi	a0, a0, 4
	addi	s0, s0, 4
	bne	a0, s1, .LBB65_10
.LBB65_11:
	addi	s0, s0, 4
	beq	s7, s1, .LBB65_13
.LBB65_12:                              # =>This Inner Loop Header: Depth=1
	lw	a0, 0(s1)
	sw	a0, 0(s0)
	addi	s1, s1, 4
	addi	s0, s0, 4
	bne	s1, s7, .LBB65_12
.LBB65_13:
	beqz	s3, .LBB65_15
# %bb.14:
	lw	a0, 0(s4)
	lw	a1, 0(a0)
	lw	a2, 12(s4)
	lw	a4, 12(a1)
	sub	a2, a2, s3
.Ltmp717:
	li	a3, 4
	mv	a1, s3
	jalr	a4
.Ltmp718:
.LBB65_15:
	sw	s6, 4(s4)
	sw	s0, 8(s4)
	add	s2, s2, s6
	sw	s2, 12(s4)
	lw	ra, 44(sp)                      # 4-byte Folded Reload
	lw	s0, 40(sp)                      # 4-byte Folded Reload
	lw	s1, 36(sp)                      # 4-byte Folded Reload
	lw	s2, 32(sp)                      # 4-byte Folded Reload
	lw	s3, 28(sp)                      # 4-byte Folded Reload
	lw	s4, 24(sp)                      # 4-byte Folded Reload
	lw	s5, 20(sp)                      # 4-byte Folded Reload
	lw	s6, 16(sp)                      # 4-byte Folded Reload
	lw	s7, 12(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 48
	ret
.LBB65_16:
	lui	a0, %hi(.L.str.21)
	addi	a0, a0, %lo(.L.str.21)
	call	_ZSt20__throw_length_errorPKc
.LBB65_17:
.Ltmp719:
	call	__clang_call_terminate
.Lfunc_end65:
	.size	_ZNSt6vectorIiNSt3pmr21polymorphic_allocatorIiEEE17_M_realloc_insertIJRKiEEEvN9__gnu_cxx17__normal_iteratorIPiS3_EEDpOT_, .Lfunc_end65-_ZNSt6vectorIiNSt3pmr21polymorphic_allocatorIiEEE17_M_realloc_insertIJRKiEEEvN9__gnu_cxx17__normal_iteratorIPiS3_EEDpOT_
	.cfi_endproc
	.section	.gcc_except_table._ZNSt6vectorIiNSt3pmr21polymorphic_allocatorIiEEE17_M_realloc_insertIJRKiEEEvN9__gnu_cxx17__normal_iteratorIPiS3_EEDpOT_,"aG",@progbits,_ZNSt6vectorIiNSt3pmr21polymorphic_allocatorIiEEE17_M_realloc_insertIJRKiEEEvN9__gnu_cxx17__normal_iteratorIPiS3_EEDpOT_,comdat
	.p2align	2, 0x0
GCC_except_table65:
.Lexception28:
	.byte	255                             # @LPStart Encoding = omit
	.byte	155                             # @TType Encoding = indirect pcrel sdata4
	.uleb128 .Lttbase15-.Lttbaseref15
.Lttbaseref15:
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end28-.Lcst_begin28
.Lcst_begin28:
	.word	.Lfunc_begin28-.Lfunc_begin28   # >> Call Site 1 <<
	.word	.Ltmp717-.Lfunc_begin28         #   Call between .Lfunc_begin28 and .Ltmp717
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp717-.Lfunc_begin28         # >> Call Site 2 <<
	.word	.Ltmp718-.Ltmp717               #   Call between .Ltmp717 and .Ltmp718
	.word	.Ltmp719-.Lfunc_begin28         #     jumps to .Ltmp719
	.byte	1                               #   On action: 1
	.word	.Ltmp718-.Lfunc_begin28         # >> Call Site 3 <<
	.word	.Lfunc_end65-.Ltmp718           #   Call between .Ltmp718 and .Lfunc_end65
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end28:
	.byte	1                               # >> Action Record 1 <<
                                        #   Catch TypeInfo 1
	.byte	0                               #   No further actions
	.p2align	2, 0x0
                                        # >> Catch TypeInfos <<
	.word	0                               # TypeInfo 1
.Lttbase15:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEE10_M_replaceEjjPKcj,"axG",@progbits,_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEE10_M_replaceEjjPKcj,comdat
	.weak	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEE10_M_replaceEjjPKcj # -- Begin function _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEE10_M_replaceEjjPKcj
	.p2align	1
	.type	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEE10_M_replaceEjjPKcj,@function
_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEE10_M_replaceEjjPKcj: # @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEE10_M_replaceEjjPKcj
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
	lw	a0, 8(a0)
	lui	a5, 524288
	addi	a5, a5, -1
	add	a5, a5, a2
	sub	a5, a5, a0
	bltu	a5, a4, .LBB66_19
# %bb.1:
	lw	a5, 4(s5)
	sub	s3, a4, a2
	addi	s0, s5, 12
	add	s3, s3, a0
	bne	a5, s0, .LBB66_13
# %bb.2:
	li	s1, 15
	bltu	s1, s3, .LBB66_14
.LBB66_3:
	add	s2, a5, a1
	add	a1, a1, a2
	sub	a6, a0, a1
	bltu	a3, a5, .LBB66_5
# %bb.4:
	add	a5, a5, a0
	bgeu	a5, a3, .LBB66_18
.LBB66_5:
	beq	a4, a2, .LBB66_10
# %bb.6:
	beq	a0, a1, .LBB66_10
# %bb.7:
	beqz	a6, .LBB66_10
# %bb.8:
	add	a0, s2, a4
	li	a5, 1
	add	a1, s2, a2
	bne	a6, a5, .LBB66_17
# %bb.9:
	lbu	a1, 0(a1)
	sb	a1, 0(a0)
.LBB66_10:
	beqz	a4, .LBB66_16
.LBB66_11:
	li	a0, 1
	bne	a4, a0, .LBB66_15
# %bb.12:
	lbu	a0, 0(a3)
	sb	a0, 0(s2)
	j	.LBB66_16
.LBB66_13:
	lw	s1, 12(s5)
	bgeu	s1, s3, .LBB66_3
.LBB66_14:
	mv	a0, s5
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEE9_M_mutateEjjPKcj
	j	.LBB66_16
.LBB66_15:
	mv	a0, s2
	mv	a1, a3
	mv	a2, a4
	call	memcpy
.LBB66_16:
	lw	a0, 4(s5)
	sw	s3, 8(s5)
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
.LBB66_17:
	mv	a2, a6
	mv	s4, a4
	mv	s1, a3
	call	memmove
	mv	a3, s1
	mv	a4, s4
	bnez	s4, .LBB66_11
	j	.LBB66_16
.LBB66_18:
	mv	a0, s5
	mv	a1, s2
	mv	a5, a6
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEE15_M_replace_coldEPcjPKcjj
	j	.LBB66_16
.LBB66_19:
	lui	a0, %hi(.L.str.22)
	addi	a0, a0, %lo(.L.str.22)
	call	_ZSt20__throw_length_errorPKc
.Lfunc_end66:
	.size	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEE10_M_replaceEjjPKcj, .Lfunc_end66-_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEE10_M_replaceEjjPKcj
	.cfi_endproc
                                        # -- End function
	.section	.text.unlikely._ZNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEE15_M_replace_coldEPcjPKcjj,"axG",@progbits,_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEE15_M_replace_coldEPcjPKcjj,comdat
	.weak	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEE15_M_replace_coldEPcjPKcjj # -- Begin function _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEE15_M_replace_coldEPcjPKcjj
	.p2align	1
	.type	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEE15_M_replace_coldEPcjPKcjj,@function
_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEE15_M_replace_coldEPcjPKcjj: # @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEE15_M_replace_coldEPcjPKcjj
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
	mv	s0, a4
	addi	a0, a4, -1
	mv	s4, a5
	mv	s2, a3
	mv	s1, a2
	mv	s3, a1
	bgeu	a0, a2, .LBB67_3
# %bb.1:
	li	a0, 1
	bne	s0, a0, .LBB67_7
# %bb.2:
	lbu	a0, 0(s2)
	sb	a0, 0(s3)
.LBB67_3:
	beq	s0, s1, .LBB67_8
.LBB67_4:
	beqz	s4, .LBB67_8
# %bb.5:
	add	a0, s3, s0
	li	a2, 1
	add	a1, s3, s1
	bne	s4, a2, .LBB67_16
# %bb.6:
	lbu	a1, 0(a1)
	sb	a1, 0(a0)
	bltu	s1, s0, .LBB67_9
	j	.LBB67_20
.LBB67_7:
	mv	a0, s3
	mv	a1, s2
	mv	a2, s0
	call	memmove
	bne	s0, s1, .LBB67_4
.LBB67_8:
	bgeu	s1, s0, .LBB67_20
.LBB67_9:
	add	a1, s2, s0
	add	a0, s3, s1
	bgeu	a0, a1, .LBB67_14
# %bb.10:
	bgeu	s2, a0, .LBB67_17
# %bb.11:
	sub	s1, a0, s2
	beqz	s1, .LBB67_24
# %bb.12:
	li	a0, 1
	bne	s1, a0, .LBB67_23
# %bb.13:
	lbu	a0, 0(s2)
	sb	a0, 0(s3)
	j	.LBB67_24
.LBB67_14:
	li	a0, 1
	bne	s0, a0, .LBB67_21
# %bb.15:
	lbu	a0, 0(s2)
	j	.LBB67_19
.LBB67_16:
	mv	a2, s4
	call	memmove
	bltu	s1, s0, .LBB67_9
	j	.LBB67_20
.LBB67_17:
	sub	a1, s0, s1
	li	a0, 1
	add	a1, a1, s2
	bne	s0, a0, .LBB67_22
# %bb.18:
	lbu	a0, 0(a1)
.LBB67_19:
	sb	a0, 0(s3)
.LBB67_20:
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB67_21:
	mv	a0, s3
	mv	a1, s2
	mv	a2, s0
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
	tail	memmove
.LBB67_22:
	mv	a0, s3
	mv	a2, s0
	j	.LBB67_27
.LBB67_23:
	mv	a0, s3
	mv	a1, s2
	mv	a2, s1
	call	memmove
.LBB67_24:
	sub	a2, s0, s1
	beqz	a2, .LBB67_20
# %bb.25:
	add	a0, s3, s1
	li	a3, 1
	add	a1, s3, s0
	bne	a2, a3, .LBB67_27
# %bb.26:
	lbu	a1, 0(a1)
	sb	a1, 0(a0)
	j	.LBB67_20
.LBB67_27:
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
	tail	memcpy
.Lfunc_end67:
	.size	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEE15_M_replace_coldEPcjPKcjj, .Lfunc_end67-_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEE15_M_replace_coldEPcjPKcjj
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEE9_M_mutateEjjPKcj,"axG",@progbits,_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEE9_M_mutateEjjPKcj,comdat
	.weak	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEE9_M_mutateEjjPKcj # -- Begin function _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEE9_M_mutateEjjPKcj
	.p2align	1
	.type	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEE9_M_mutateEjjPKcj,@function
_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEE9_M_mutateEjjPKcj: # @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEE9_M_mutateEjjPKcj
.Lfunc_begin29:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception29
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
	mv	s0, a0
	lw	s8, 8(a0)
	lw	a0, 4(a0)
	mv	s3, a4
	mv	s5, a3
	mv	s2, a2
	mv	s9, a1
	sub	s6, a4, a2
	addi	s7, s0, 12
	add	s6, s6, s8
	bne	a0, s7, .LBB68_2
# %bb.1:
	li	a0, 15
	j	.LBB68_3
.LBB68_2:
	lw	a0, 12(s0)
.LBB68_3:
	bltz	s6, .LBB68_27
# %bb.4:
	bgeu	a0, s6, .LBB68_10
# %bb.5:
	slli	a0, a0, 1
	lui	a2, 524288
	addi	a2, a2, -1
	mv	a1, a0
	bltu	a0, a2, .LBB68_7
# %bb.6:
	mv	a1, a2
.LBB68_7:
	bltu	s6, a0, .LBB68_9
# %bb.8:
	mv	a1, s6
.LBB68_9:
	mv	s6, a1
.LBB68_10:
	lw	a0, 0(s0)
	lw	a1, 0(a0)
	lw	a3, 8(a1)
	addi	a1, s6, 1
	li	a2, 1
	li	s1, 1
	jalr	a3
	mv	s4, a0
	beqz	s9, .LBB68_13
# %bb.11:
	lw	a1, 4(s0)
	bne	s9, s1, .LBB68_14
# %bb.12:
	lbu	a0, 0(a1)
	sb	a0, 0(s4)
.LBB68_13:
	add	s1, s2, s9
	bnez	s5, .LBB68_15
	j	.LBB68_18
.LBB68_14:
	mv	a0, s4
	mv	a2, s9
	call	memcpy
	add	s1, s2, s9
	beqz	s5, .LBB68_18
.LBB68_15:
	beqz	s3, .LBB68_18
# %bb.16:
	li	a1, 1
	add	a0, s4, s9
	bne	s3, a1, .LBB68_22
# %bb.17:
	lbu	a1, 0(s5)
	sb	a1, 0(a0)
.LBB68_18:
	beq	s8, s1, .LBB68_23
.LBB68_19:
	sub	a2, s8, s1
	beqz	a2, .LBB68_23
# %bb.20:
	add	a0, s4, s9
	lw	a1, 4(s0)
	add	a0, a0, s3
	add	s2, s2, s9
	li	a3, 1
	add	a1, a1, s2
	bne	a2, a3, .LBB68_26
# %bb.21:
	lbu	a1, 0(a1)
	sb	a1, 0(a0)
	lw	a1, 4(s0)
	bne	a1, s7, .LBB68_24
	j	.LBB68_25
.LBB68_22:
	mv	a1, s5
	mv	a2, s3
	call	memcpy
	bne	s8, s1, .LBB68_19
.LBB68_23:
	lw	a1, 4(s0)
	beq	a1, s7, .LBB68_25
.LBB68_24:
	lw	a0, 0(s0)
	lw	a2, 0(a0)
	lw	a3, 12(s0)
	lw	a4, 12(a2)
	addi	a2, a3, 1
.Ltmp720:
	li	a3, 1
	jalr	a4
.Ltmp721:
.LBB68_25:
	sw	s4, 4(s0)
	sw	s6, 12(s0)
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
.LBB68_26:
	call	memcpy
	lw	a1, 4(s0)
	bne	a1, s7, .LBB68_24
	j	.LBB68_25
.LBB68_27:
	lui	a0, %hi(.L.str.19)
	addi	a0, a0, %lo(.L.str.19)
	call	_ZSt20__throw_length_errorPKc
.LBB68_28:
.Ltmp722:
	call	__clang_call_terminate
.Lfunc_end68:
	.size	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEE9_M_mutateEjjPKcj, .Lfunc_end68-_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEE9_M_mutateEjjPKcj
	.cfi_endproc
	.section	.gcc_except_table._ZNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEE9_M_mutateEjjPKcj,"aG",@progbits,_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEE9_M_mutateEjjPKcj,comdat
	.p2align	2, 0x0
GCC_except_table68:
.Lexception29:
	.byte	255                             # @LPStart Encoding = omit
	.byte	155                             # @TType Encoding = indirect pcrel sdata4
	.uleb128 .Lttbase16-.Lttbaseref16
.Lttbaseref16:
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end29-.Lcst_begin29
.Lcst_begin29:
	.word	.Lfunc_begin29-.Lfunc_begin29   # >> Call Site 1 <<
	.word	.Ltmp720-.Lfunc_begin29         #   Call between .Lfunc_begin29 and .Ltmp720
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp720-.Lfunc_begin29         # >> Call Site 2 <<
	.word	.Ltmp721-.Ltmp720               #   Call between .Ltmp720 and .Ltmp721
	.word	.Ltmp722-.Lfunc_begin29         #     jumps to .Ltmp722
	.byte	1                               #   On action: 1
	.word	.Ltmp721-.Lfunc_begin29         # >> Call Site 3 <<
	.word	.Lfunc_end68-.Ltmp721           #   Call between .Ltmp721 and .Lfunc_end68
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end29:
	.byte	1                               # >> Action Record 1 <<
                                        #   Catch TypeInfo 1
	.byte	0                               #   No further actions
	.p2align	2, 0x0
                                        # >> Catch TypeInfos <<
	.word	0                               # TypeInfo 1
.Lttbase16:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE8_M_eraseEPSt13_Rb_tree_nodeISA_E,"axG",@progbits,_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE8_M_eraseEPSt13_Rb_tree_nodeISA_E,comdat
	.weak	_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE8_M_eraseEPSt13_Rb_tree_nodeISA_E # -- Begin function _ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE8_M_eraseEPSt13_Rb_tree_nodeISA_E
	.p2align	1
	.type	_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE8_M_eraseEPSt13_Rb_tree_nodeISA_E,@function
_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE8_M_eraseEPSt13_Rb_tree_nodeISA_E: # @_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE8_M_eraseEPSt13_Rb_tree_nodeISA_E
.Lfunc_begin30:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception30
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
	mv	s1, a1
	mv	s2, a0
	j	.LBB69_2
.LBB69_1:                               #   in Loop: Header=BB69_2 Depth=1
	lw	a0, 0(s2)
	lw	a1, 0(a0)
	lw	a4, 12(a1)
.Ltmp726:
	li	a2, 48
	li	a3, 4
	mv	a1, s1
	jalr	a4
.Ltmp727:
	mv	s1, s0
.LBB69_2:                               # =>This Inner Loop Header: Depth=1
	beqz	s1, .LBB69_5
# %bb.3:                                #   in Loop: Header=BB69_2 Depth=1
	lw	a1, 12(s1)
	mv	a0, s2
	call	_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE8_M_eraseEPSt13_Rb_tree_nodeISA_E
	lw	a1, 24(s1)
	lw	s0, 8(s1)
	addi	a0, s1, 32
	beq	a1, a0, .LBB69_1
# %bb.4:                                #   in Loop: Header=BB69_2 Depth=1
	lw	a0, 20(s1)
	lw	a2, 0(a0)
	lw	a3, 32(s1)
	lw	a4, 12(a2)
	addi	a2, a3, 1
.Ltmp723:
	li	a3, 1
	jalr	a4
.Ltmp724:
	j	.LBB69_1
.LBB69_5:
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	lw	s1, 4(sp)                       # 4-byte Folded Reload
	lw	s2, 0(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.LBB69_6:
.Ltmp725:
	call	__clang_call_terminate
.LBB69_7:
.Ltmp728:
	call	__clang_call_terminate
.Lfunc_end69:
	.size	_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE8_M_eraseEPSt13_Rb_tree_nodeISA_E, .Lfunc_end69-_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE8_M_eraseEPSt13_Rb_tree_nodeISA_E
	.cfi_endproc
	.section	.gcc_except_table._ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE8_M_eraseEPSt13_Rb_tree_nodeISA_E,"aG",@progbits,_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE8_M_eraseEPSt13_Rb_tree_nodeISA_E,comdat
	.p2align	2, 0x0
GCC_except_table69:
.Lexception30:
	.byte	255                             # @LPStart Encoding = omit
	.byte	155                             # @TType Encoding = indirect pcrel sdata4
	.uleb128 .Lttbase17-.Lttbaseref17
.Lttbaseref17:
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end30-.Lcst_begin30
.Lcst_begin30:
	.word	.Ltmp726-.Lfunc_begin30         # >> Call Site 1 <<
	.word	.Ltmp727-.Ltmp726               #   Call between .Ltmp726 and .Ltmp727
	.word	.Ltmp728-.Lfunc_begin30         #     jumps to .Ltmp728
	.byte	1                               #   On action: 1
	.word	.Ltmp727-.Lfunc_begin30         # >> Call Site 2 <<
	.word	.Ltmp723-.Ltmp727               #   Call between .Ltmp727 and .Ltmp723
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp723-.Lfunc_begin30         # >> Call Site 3 <<
	.word	.Ltmp724-.Ltmp723               #   Call between .Ltmp723 and .Ltmp724
	.word	.Ltmp725-.Lfunc_begin30         #     jumps to .Ltmp725
	.byte	1                               #   On action: 1
.Lcst_end30:
	.byte	1                               # >> Action Record 1 <<
                                        #   Catch TypeInfo 1
	.byte	0                               #   No further actions
	.p2align	2, 0x0
                                        # >> Catch TypeInfos <<
	.word	0                               # TypeInfo 1
.Lttbase17:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSt12system_errorC2ESt10error_codePKc,"axG",@progbits,_ZNSt12system_errorC2ESt10error_codePKc,comdat
	.weak	_ZNSt12system_errorC2ESt10error_codePKc # -- Begin function _ZNSt12system_errorC2ESt10error_codePKc
	.p2align	1
	.type	_ZNSt12system_errorC2ESt10error_codePKc,@function
_ZNSt12system_errorC2ESt10error_codePKc: # @_ZNSt12system_errorC2ESt10error_codePKc
.Lfunc_begin31:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception31
# %bb.0:
	addi	sp, sp, -112
	.cfi_def_cfa_offset 112
	sw	ra, 108(sp)                     # 4-byte Folded Spill
	sw	s0, 104(sp)                     # 4-byte Folded Spill
	sw	s1, 100(sp)                     # 4-byte Folded Spill
	sw	s2, 96(sp)                      # 4-byte Folded Spill
	sw	s3, 92(sp)                      # 4-byte Folded Spill
	sw	s4, 88(sp)                      # 4-byte Folded Spill
	sw	s5, 84(sp)                      # 4-byte Folded Spill
	sw	s6, 80(sp)                      # 4-byte Folded Spill
	sw	s7, 76(sp)                      # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	.cfi_offset s4, -24
	.cfi_offset s5, -28
	.cfi_offset s6, -32
	.cfi_offset s7, -36
	mv	s4, a2
	lw	a2, 0(a2)
	lw	a4, 16(a2)
	mv	s6, a3
	mv	s2, a1
	mv	s5, a0
	addi	a0, sp, 4
	mv	a1, s4
	mv	a2, s2
	jalr	a4
.Ltmp729:
	lui	a0, %hi(.L.str.23)
	addi	a3, a0, %lo(.L.str.23)
	addi	a0, sp, 4
	li	a4, 2
	li	a1, 0
	li	a2, 0
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEjjPKcj
.Ltmp730:
# %bb.1:
	addi	s3, sp, 36
	sw	s3, 28(sp)
	lw	a1, 0(a0)
	addi	s1, a0, 8
	beq	a1, s1, .LBB70_3
# %bb.2:
	lw	a2, 8(a0)
	sw	a2, 36(sp)
	lw	s0, 4(a0)
	sw	a1, 28(sp)
	j	.LBB70_4
.LBB70_3:
	lw	s0, 4(a0)
	addi	a2, s0, 1
	mv	s7, a0
	mv	a0, s3
	call	memcpy
	mv	a0, s7
.LBB70_4:
	sw	s0, 32(sp)
	sw	s1, 0(a0)
	sw	zero, 4(a0)
	sb	zero, 8(a0)
	mv	a0, s6
	call	strlen
	mv	a4, a0
.Ltmp732:
	addi	a0, sp, 28
	li	a1, 0
	li	a2, 0
	mv	a3, s6
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEjjPKcj
.Ltmp733:
# %bb.5:
	addi	s6, sp, 60
	sw	s6, 52(sp)
	lw	a1, 0(a0)
	addi	s1, a0, 8
	beq	a1, s1, .LBB70_7
# %bb.6:
	lw	a2, 8(a0)
	sw	a2, 60(sp)
	lw	s0, 4(a0)
	sw	a1, 52(sp)
	j	.LBB70_8
.LBB70_7:
	lw	s0, 4(a0)
	addi	a2, s0, 1
	mv	s7, a0
	mv	a0, s6
	call	memcpy
	mv	a0, s7
.LBB70_8:
	sw	s0, 56(sp)
	sw	s1, 0(a0)
	sw	zero, 4(a0)
	sb	zero, 8(a0)
.Ltmp735:
	addi	a1, sp, 52
	mv	a0, s5
	call	_ZNSt13runtime_errorC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
.Ltmp736:
# %bb.9:
	lw	a0, 52(sp)
	beq	a0, s6, .LBB70_11
# %bb.10:
	call	_ZdlPv
.LBB70_11:
	lw	a0, 28(sp)
	beq	a0, s3, .LBB70_13
# %bb.12:
	call	_ZdlPv
.LBB70_13:
	lw	a0, 4(sp)
	addi	a1, sp, 12
	beq	a0, a1, .LBB70_15
# %bb.14:
	call	_ZdlPv
.LBB70_15:
	lui	a0, %hi(_ZTVSt12system_error+8)
	addi	a0, a0, %lo(_ZTVSt12system_error+8)
	sw	a0, 0(s5)
	sw	s2, 8(s5)
	sw	s4, 12(s5)
	lw	ra, 108(sp)                     # 4-byte Folded Reload
	lw	s0, 104(sp)                     # 4-byte Folded Reload
	lw	s1, 100(sp)                     # 4-byte Folded Reload
	lw	s2, 96(sp)                      # 4-byte Folded Reload
	lw	s3, 92(sp)                      # 4-byte Folded Reload
	lw	s4, 88(sp)                      # 4-byte Folded Reload
	lw	s5, 84(sp)                      # 4-byte Folded Reload
	lw	s6, 80(sp)                      # 4-byte Folded Reload
	lw	s7, 76(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 112
	ret
.LBB70_16:
.Ltmp737:
	lw	a1, 52(sp)
	mv	s1, a0
	beq	a1, s6, .LBB70_19
# %bb.17:
	mv	a0, a1
	call	_ZdlPv
	j	.LBB70_19
.LBB70_18:
.Ltmp734:
	mv	s1, a0
.LBB70_19:
	lw	a0, 28(sp)
	beq	a0, s3, .LBB70_22
# %bb.20:
	call	_ZdlPv
	j	.LBB70_22
.LBB70_21:
.Ltmp731:
	mv	s1, a0
.LBB70_22:
	lw	a0, 4(sp)
	addi	a1, sp, 12
	beq	a0, a1, .LBB70_24
# %bb.23:
	call	_ZdlPv
.LBB70_24:
	mv	a0, s1
	call	_Unwind_Resume
.Lfunc_end70:
	.size	_ZNSt12system_errorC2ESt10error_codePKc, .Lfunc_end70-_ZNSt12system_errorC2ESt10error_codePKc
	.cfi_endproc
	.section	.gcc_except_table._ZNSt12system_errorC2ESt10error_codePKc,"aG",@progbits,_ZNSt12system_errorC2ESt10error_codePKc,comdat
	.p2align	2, 0x0
GCC_except_table70:
.Lexception31:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end31-.Lcst_begin31
.Lcst_begin31:
	.word	.Lfunc_begin31-.Lfunc_begin31   # >> Call Site 1 <<
	.word	.Ltmp729-.Lfunc_begin31         #   Call between .Lfunc_begin31 and .Ltmp729
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp729-.Lfunc_begin31         # >> Call Site 2 <<
	.word	.Ltmp730-.Ltmp729               #   Call between .Ltmp729 and .Ltmp730
	.word	.Ltmp731-.Lfunc_begin31         #     jumps to .Ltmp731
	.byte	0                               #   On action: cleanup
	.word	.Ltmp730-.Lfunc_begin31         # >> Call Site 3 <<
	.word	.Ltmp732-.Ltmp730               #   Call between .Ltmp730 and .Ltmp732
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp732-.Lfunc_begin31         # >> Call Site 4 <<
	.word	.Ltmp733-.Ltmp732               #   Call between .Ltmp732 and .Ltmp733
	.word	.Ltmp734-.Lfunc_begin31         #     jumps to .Ltmp734
	.byte	0                               #   On action: cleanup
	.word	.Ltmp733-.Lfunc_begin31         # >> Call Site 5 <<
	.word	.Ltmp735-.Ltmp733               #   Call between .Ltmp733 and .Ltmp735
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp735-.Lfunc_begin31         # >> Call Site 6 <<
	.word	.Ltmp736-.Ltmp735               #   Call between .Ltmp735 and .Ltmp736
	.word	.Ltmp737-.Lfunc_begin31         #     jumps to .Ltmp737
	.byte	0                               #   On action: cleanup
	.word	.Ltmp736-.Lfunc_begin31         # >> Call Site 7 <<
	.word	.Lfunc_end70-.Ltmp736           #   Call between .Ltmp736 and .Lfunc_end70
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end31:
	.p2align	2, 0x0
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
	bltu	a5, a4, .LBB71_19
# %bb.1:
	lw	a5, 0(s5)
	sub	s3, a4, a2
	addi	s0, s5, 8
	add	s3, s3, a0
	bne	a5, s0, .LBB71_13
# %bb.2:
	li	s1, 15
	bltu	s1, s3, .LBB71_14
.LBB71_3:
	add	s2, a5, a1
	add	a1, a1, a2
	sub	a6, a0, a1
	bltu	a3, a5, .LBB71_5
# %bb.4:
	add	a5, a5, a0
	bgeu	a5, a3, .LBB71_18
.LBB71_5:
	beq	a4, a2, .LBB71_10
# %bb.6:
	beq	a0, a1, .LBB71_10
# %bb.7:
	beqz	a6, .LBB71_10
# %bb.8:
	add	a0, s2, a4
	li	a5, 1
	add	a1, s2, a2
	bne	a6, a5, .LBB71_17
# %bb.9:
	lbu	a1, 0(a1)
	sb	a1, 0(a0)
.LBB71_10:
	beqz	a4, .LBB71_16
.LBB71_11:
	li	a0, 1
	bne	a4, a0, .LBB71_15
# %bb.12:
	lbu	a0, 0(a3)
	sb	a0, 0(s2)
	j	.LBB71_16
.LBB71_13:
	lw	s1, 8(s5)
	bgeu	s1, s3, .LBB71_3
.LBB71_14:
	mv	a0, s5
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEjjPKcj
	j	.LBB71_16
.LBB71_15:
	mv	a0, s2
	mv	a1, a3
	mv	a2, a4
	call	memcpy
.LBB71_16:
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
.LBB71_17:
	mv	a2, a6
	mv	s4, a4
	mv	s1, a3
	call	memmove
	mv	a3, s1
	mv	a4, s4
	bnez	s4, .LBB71_11
	j	.LBB71_16
.LBB71_18:
	mv	a0, s5
	mv	a1, s2
	mv	a5, a6
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE15_M_replace_coldEPcjPKcjj
	j	.LBB71_16
.LBB71_19:
	lui	a0, %hi(.L.str.22)
	addi	a0, a0, %lo(.L.str.22)
	call	_ZSt20__throw_length_errorPKc
.Lfunc_end71:
	.size	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEjjPKcj, .Lfunc_end71-_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEjjPKcj
	.cfi_endproc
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
	bne	s4, s8, .LBB72_2
# %bb.1:
	li	a0, 15
	j	.LBB72_3
.LBB72_2:
	lw	a0, 8(s7)
.LBB72_3:
	bltz	s0, .LBB72_29
# %bb.4:
	bgeu	a0, s0, .LBB72_10
# %bb.5:
	slli	a0, a0, 1
	lui	a2, 524288
	addi	a2, a2, -1
	mv	a1, a0
	bltu	a0, a2, .LBB72_7
# %bb.6:
	mv	a1, a2
.LBB72_7:
	bltu	s0, a0, .LBB72_9
# %bb.8:
	mv	a1, s0
.LBB72_9:
	mv	s0, a1
.LBB72_10:
	addi	a0, s0, 1
	bltz	a0, .LBB72_28
# %bb.11:
	call	_Znwj
	mv	s6, a0
	beqz	s10, .LBB72_14
# %bb.12:
	li	a0, 1
	bne	s10, a0, .LBB72_15
# %bb.13:
	lbu	a0, 0(s4)
	sb	a0, 0(s6)
.LBB72_14:
	add	s1, s2, s10
	bnez	s5, .LBB72_16
	j	.LBB72_19
.LBB72_15:
	mv	a0, s6
	mv	a1, s4
	mv	a2, s10
	call	memcpy
	add	s1, s2, s10
	beqz	s5, .LBB72_19
.LBB72_16:
	beqz	s3, .LBB72_19
# %bb.17:
	li	a1, 1
	add	a0, s6, s10
	bne	s3, a1, .LBB72_23
# %bb.18:
	lbu	a1, 0(s5)
	sb	a1, 0(a0)
.LBB72_19:
	beq	s9, s1, .LBB72_24
.LBB72_20:
	sub	a2, s9, s1
	beqz	a2, .LBB72_24
# %bb.21:
	add	a0, s6, s10
	add	a0, a0, s3
	add	a1, s4, s10
	li	a3, 1
	add	a1, a1, s2
	bne	a2, a3, .LBB72_27
# %bb.22:
	lbu	a1, 0(a1)
	sb	a1, 0(a0)
	bne	s4, s8, .LBB72_25
	j	.LBB72_26
.LBB72_23:
	mv	a1, s5
	mv	a2, s3
	call	memcpy
	bne	s9, s1, .LBB72_20
.LBB72_24:
	beq	s4, s8, .LBB72_26
.LBB72_25:
	mv	a0, s4
	call	_ZdlPv
.LBB72_26:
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
.LBB72_27:
	call	memcpy
	bne	s4, s8, .LBB72_25
	j	.LBB72_26
.LBB72_28:
	call	_ZSt17__throw_bad_allocv
.LBB72_29:
	lui	a0, %hi(.L.str.19)
	addi	a0, a0, %lo(.L.str.19)
	call	_ZSt20__throw_length_errorPKc
.Lfunc_end72:
	.size	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEjjPKcj, .Lfunc_end72-_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEjjPKcj
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSt18bad_variant_accessD0Ev,"axG",@progbits,_ZNSt18bad_variant_accessD0Ev,comdat
	.weak	_ZNSt18bad_variant_accessD0Ev   # -- Begin function _ZNSt18bad_variant_accessD0Ev
	.p2align	1
	.type	_ZNSt18bad_variant_accessD0Ev,@function
_ZNSt18bad_variant_accessD0Ev:          # @_ZNSt18bad_variant_accessD0Ev
# %bb.0:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	mv	s0, a0
	call	_ZNSt9exceptionD2Ev
	mv	a0, s0
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	tail	_ZdlPv
.Lfunc_end73:
	.size	_ZNSt18bad_variant_accessD0Ev, .Lfunc_end73-_ZNSt18bad_variant_accessD0Ev
                                        # -- End function
	.section	.text._ZNKSt18bad_variant_access4whatEv,"axG",@progbits,_ZNKSt18bad_variant_access4whatEv,comdat
	.weak	_ZNKSt18bad_variant_access4whatEv # -- Begin function _ZNKSt18bad_variant_access4whatEv
	.p2align	1
	.type	_ZNKSt18bad_variant_access4whatEv,@function
_ZNKSt18bad_variant_access4whatEv:      # @_ZNKSt18bad_variant_access4whatEv
# %bb.0:
	lw	a0, 4(a0)
	ret
.Lfunc_end74:
	.size	_ZNKSt18bad_variant_access4whatEv, .Lfunc_end74-_ZNKSt18bad_variant_access4whatEv
                                        # -- End function
	.section	.text._ZSt27__throw_bad_optional_accessv,"axG",@progbits,_ZSt27__throw_bad_optional_accessv,comdat
	.weak	_ZSt27__throw_bad_optional_accessv # -- Begin function _ZSt27__throw_bad_optional_accessv
	.p2align	1
	.type	_ZSt27__throw_bad_optional_accessv,@function
_ZSt27__throw_bad_optional_accessv:     # @_ZSt27__throw_bad_optional_accessv
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	.cfi_offset ra, -4
	li	a0, 4
	call	__cxa_allocate_exception
	lui	a1, %hi(_ZTVSt19bad_optional_access+8)
	addi	a1, a1, %lo(_ZTVSt19bad_optional_access+8)
	sw	a1, 0(a0)
	lui	a1, %hi(_ZTISt19bad_optional_access)
	addi	a1, a1, %lo(_ZTISt19bad_optional_access)
	lui	a2, %hi(_ZNSt9exceptionD2Ev)
	addi	a2, a2, %lo(_ZNSt9exceptionD2Ev)
	call	__cxa_throw
.Lfunc_end75:
	.size	_ZSt27__throw_bad_optional_accessv, .Lfunc_end75-_ZSt27__throw_bad_optional_accessv
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSt19bad_optional_accessD0Ev,"axG",@progbits,_ZNSt19bad_optional_accessD0Ev,comdat
	.weak	_ZNSt19bad_optional_accessD0Ev  # -- Begin function _ZNSt19bad_optional_accessD0Ev
	.p2align	1
	.type	_ZNSt19bad_optional_accessD0Ev,@function
_ZNSt19bad_optional_accessD0Ev:         # @_ZNSt19bad_optional_accessD0Ev
# %bb.0:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	mv	s0, a0
	call	_ZNSt9exceptionD2Ev
	mv	a0, s0
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	tail	_ZdlPv
.Lfunc_end76:
	.size	_ZNSt19bad_optional_accessD0Ev, .Lfunc_end76-_ZNSt19bad_optional_accessD0Ev
                                        # -- End function
	.section	.text._ZNKSt19bad_optional_access4whatEv,"axG",@progbits,_ZNKSt19bad_optional_access4whatEv,comdat
	.weak	_ZNKSt19bad_optional_access4whatEv # -- Begin function _ZNKSt19bad_optional_access4whatEv
	.p2align	1
	.type	_ZNKSt19bad_optional_access4whatEv,@function
_ZNKSt19bad_optional_access4whatEv:     # @_ZNKSt19bad_optional_access4whatEv
# %bb.0:
	lui	a0, %hi(.L.str.28)
	addi	a0, a0, %lo(.L.str.28)
	ret
.Lfunc_end77:
	.size	_ZNKSt19bad_optional_access4whatEv, .Lfunc_end77-_ZNKSt19bad_optional_access4whatEv
                                        # -- End function
	.section	.text._ZN9__gnu_cxx12__to_xstringINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEcEET_PFiPT0_jPKS8_PvEjSB_z,"axG",@progbits,_ZN9__gnu_cxx12__to_xstringINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEcEET_PFiPT0_jPKS8_PvEjSB_z,comdat
	.weak	_ZN9__gnu_cxx12__to_xstringINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEcEET_PFiPT0_jPKS8_PvEjSB_z # -- Begin function _ZN9__gnu_cxx12__to_xstringINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEcEET_PFiPT0_jPKS8_PvEjSB_z
	.p2align	1
	.type	_ZN9__gnu_cxx12__to_xstringINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEcEET_PFiPT0_jPKS8_PvEjSB_z,@function
_ZN9__gnu_cxx12__to_xstringINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEcEET_PFiPT0_jPKS8_PvEjSB_z: # @_ZN9__gnu_cxx12__to_xstringINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEcEET_PFiPT0_jPKS8_PvEjSB_z
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -48
	.cfi_def_cfa_offset 48
	sw	ra, 28(sp)                      # 4-byte Folded Spill
	sw	s0, 24(sp)                      # 4-byte Folded Spill
	sw	s1, 20(sp)                      # 4-byte Folded Spill
	sw	s2, 16(sp)                      # 4-byte Folded Spill
	sw	s3, 12(sp)                      # 4-byte Folded Spill
	sw	s4, 8(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -20
	.cfi_offset s0, -24
	.cfi_offset s1, -28
	.cfi_offset s2, -32
	.cfi_offset s3, -36
	.cfi_offset s4, -40
	addi	s0, sp, 32
	.cfi_def_cfa s0, 16
	mv	t0, a3
	mv	s1, a1
	mv	s3, a0
	sw	a7, 12(s0)
	sw	a6, 8(s0)
	sw	a5, 4(s0)
	sw	a4, 0(s0)
	addi	a0, a2, 15
	andi	a0, a0, -16
	sub	s2, sp, a0
	mv	sp, s2
	mv	a0, s0
	sw	a0, -28(s0)
	mv	a3, s0
	mv	a0, s2
	mv	a1, a2
	mv	a2, t0
	jalr	s1
	mv	s1, a0
	addi	s4, s3, 8
	sw	s4, 0(s3)
	li	a0, 16
	sw	zero, 4(s3)
	bltu	s1, a0, .LBB78_4
# %bb.1:
	bltz	s1, .LBB78_10
# %bb.2:
	addi	a0, s1, 1
	bltz	a0, .LBB78_9
# %bb.3:
	call	_Znwj
	mv	s4, a0
	sw	a0, 0(s3)
	sw	s1, 8(s3)
.LBB78_4:
	beqz	s1, .LBB78_8
# %bb.5:
	li	a0, 1
	bne	s1, a0, .LBB78_7
# %bb.6:
	lbu	a0, 0(s2)
	sb	a0, 0(s4)
	j	.LBB78_8
.LBB78_7:
	mv	a0, s4
	mv	a1, s2
	mv	a2, s1
	call	memcpy
.LBB78_8:
	sw	s1, 4(s3)
	add	s1, s1, s4
	sb	zero, 0(s1)
	addi	sp, s0, -32
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 48
	ret
.LBB78_9:
	call	_ZSt17__throw_bad_allocv
.LBB78_10:
	lui	a0, %hi(.L.str.19)
	addi	a0, a0, %lo(.L.str.19)
	call	_ZSt20__throw_length_errorPKc
.Lfunc_end78:
	.size	_ZN9__gnu_cxx12__to_xstringINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEcEET_PFiPT0_jPKS8_PvEjSB_z, .Lfunc_end78-_ZN9__gnu_cxx12__to_xstringINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEcEET_PFiPT0_jPKS8_PvEjSB_z
	.cfi_endproc
                                        # -- End function
	.section	.text._ZN9__gnu_cxx12__to_xstringINSt7__cxx1112basic_stringIwSt11char_traitsIwESaIwEEEwEET_PFiPT0_jPKS8_PvEjSB_z,"axG",@progbits,_ZN9__gnu_cxx12__to_xstringINSt7__cxx1112basic_stringIwSt11char_traitsIwESaIwEEEwEET_PFiPT0_jPKS8_PvEjSB_z,comdat
	.weak	_ZN9__gnu_cxx12__to_xstringINSt7__cxx1112basic_stringIwSt11char_traitsIwESaIwEEEwEET_PFiPT0_jPKS8_PvEjSB_z # -- Begin function _ZN9__gnu_cxx12__to_xstringINSt7__cxx1112basic_stringIwSt11char_traitsIwESaIwEEEwEET_PFiPT0_jPKS8_PvEjSB_z
	.p2align	1
	.type	_ZN9__gnu_cxx12__to_xstringINSt7__cxx1112basic_stringIwSt11char_traitsIwESaIwEEEwEET_PFiPT0_jPKS8_PvEjSB_z,@function
_ZN9__gnu_cxx12__to_xstringINSt7__cxx1112basic_stringIwSt11char_traitsIwESaIwEEEwEET_PFiPT0_jPKS8_PvEjSB_z: # @_ZN9__gnu_cxx12__to_xstringINSt7__cxx1112basic_stringIwSt11char_traitsIwESaIwEEEwEET_PFiPT0_jPKS8_PvEjSB_z
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -48
	.cfi_def_cfa_offset 48
	sw	ra, 28(sp)                      # 4-byte Folded Spill
	sw	s0, 24(sp)                      # 4-byte Folded Spill
	sw	s1, 20(sp)                      # 4-byte Folded Spill
	sw	s2, 16(sp)                      # 4-byte Folded Spill
	sw	s3, 12(sp)                      # 4-byte Folded Spill
	sw	s4, 8(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -20
	.cfi_offset s0, -24
	.cfi_offset s1, -28
	.cfi_offset s2, -32
	.cfi_offset s3, -36
	.cfi_offset s4, -40
	addi	s0, sp, 32
	.cfi_def_cfa s0, 16
	mv	t0, a3
	mv	s1, a1
	mv	s3, a0
	sw	a7, 12(s0)
	sw	a6, 8(s0)
	sw	a5, 4(s0)
	sw	a4, 0(s0)
	slli	a0, a2, 2
	addi	a0, a0, 15
	andi	a0, a0, -16
	sub	s2, sp, a0
	mv	sp, s2
	mv	a0, s0
	sw	a0, -28(s0)
	mv	a3, s0
	mv	a0, s2
	mv	a1, a2
	mv	a2, t0
	jalr	s1
	mv	s1, a0
	addi	a0, s3, 8
	sw	a0, 0(s3)
	sw	zero, 4(s3)
	li	a1, 4
	slli	s4, s1, 2
	bltu	s1, a1, .LBB79_4
# %bb.1:
	srli	a0, s1, 29
	bnez	a0, .LBB79_10
# %bb.2:
	lui	a0, 131072
	addi	a0, a0, -1
	beq	s1, a0, .LBB79_9
# %bb.3:
	addi	a0, s4, 4
	call	_Znwj
	sw	a0, 0(s3)
	sw	s1, 8(s3)
.LBB79_4:
	beqz	s1, .LBB79_8
# %bb.5:
	li	a1, 1
	bne	s1, a1, .LBB79_7
# %bb.6:
	lw	a1, 0(s2)
	sw	a1, 0(a0)
	j	.LBB79_8
.LBB79_7:
	mv	a1, s2
	mv	a2, s1
	call	wmemcpy
	lw	a0, 0(s3)
.LBB79_8:
	sw	s1, 4(s3)
	add	a0, a0, s4
	sw	zero, 0(a0)
	addi	sp, s0, -32
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 48
	ret
.LBB79_9:
	call	_ZSt17__throw_bad_allocv
.LBB79_10:
	lui	a0, %hi(.L.str.19)
	addi	a0, a0, %lo(.L.str.19)
	call	_ZSt20__throw_length_errorPKc
.Lfunc_end79:
	.size	_ZN9__gnu_cxx12__to_xstringINSt7__cxx1112basic_stringIwSt11char_traitsIwESaIwEEEwEET_PFiPT0_jPKS8_PvEjSB_z, .Lfunc_end79-_ZN9__gnu_cxx12__to_xstringINSt7__cxx1112basic_stringIwSt11char_traitsIwESaIwEEEwEET_PFiPT0_jPKS8_PvEjSB_z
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
	mv	s0, a0
	lw	a0, 4(a0)
	andi	a1, a0, 1
	fence	r, rw
	bnez	a1, .LBB80_6
# %bb.1:
	addi	s1, s0, 4
	j	.LBB80_3
.LBB80_2:                               #   in Loop: Header=BB80_3 Depth=1
	call	sched_yield
	lw	a0, 4(s0)
	fence	r, rw
	andi	a1, a0, 1
	bnez	a1, .LBB80_6
.LBB80_3:                               # =>This Loop Header: Depth=1
                                        #     Child Loop BB80_24 Depth 2
	andi	a1, a0, 2
	bnez	a1, .LBB80_2
# %bb.4:                                #   in Loop: Header=BB80_3 Depth=1
	ori	a2, a0, 3
.LBB80_24:                              #   Parent Loop BB80_3 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	lr.w.aq	a1, (s1)
	bne	a1, a0, .LBB80_26
# %bb.25:                               #   in Loop: Header=BB80_24 Depth=2
	sc.w.rl	a3, a2, (s1)
	bnez	a3, .LBB80_24
.LBB80_26:                              #   in Loop: Header=BB80_3 Depth=1
	beq	a1, a0, .LBB80_8
# %bb.5:                                #   in Loop: Header=BB80_3 Depth=1
	mv	a0, a1
	andi	a1, a1, 1
	beqz	a1, .LBB80_3
.LBB80_6:
	li	a0, 0
.LBB80_7:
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
.LBB80_8:
	call	pthread_self
	lw	s4, 8(s0)
	sw	a0, 12(s0)
	beqz	s4, .LBB80_22
# %bb.9:
	li	s5, -2
	addi	s6, sp, 3
	lui	s7, %hi(__libc_single_threaded)
	li	s8, 1
	lui	a0, 2304
	addi	s2, a0, 240
	lui	s3, 524288
	addi	s3, s3, -1
	j	.LBB80_11
.LBB80_10:                              #   in Loop: Header=BB80_11 Depth=1
	lw	s4, 8(s0)
	beqz	s4, .LBB80_22
.LBB80_11:                              # =>This Loop Header: Depth=1
                                        #     Child Loop BB80_19 Depth 2
                                        #       Child Loop BB80_20 Depth 3
                                        #         Child Loop BB80_27 Depth 4
	lw	s9, 8(s4)
	sw	s9, 8(s0)
	beqz	s9, .LBB80_13
# %bb.12:                               #   in Loop: Header=BB80_11 Depth=1
	sw	zero, 4(s9)
.LBB80_13:                              #   in Loop: Header=BB80_11 Depth=1
	amoadd.w.rl	zero, s5, (s1)
	lw	a1, 0(s4)
	sb	zero, 3(sp)
	sw	s6, 12(s4)
	mv	a0, s4
	jalr	a1
	lbu	a0, 3(sp)
	bnez	a0, .LBB80_16
# %bb.14:                               #   in Loop: Header=BB80_11 Depth=1
	lbu	a0, %lo(__libc_single_threaded)(s7)
	sw	zero, 12(s4)
	bnez	a0, .LBB80_16
# %bb.15:                               #   in Loop: Header=BB80_11 Depth=1
	addi	a1, s4, 16
	amoadd.w.rl	a0, s8, (a1)
	blez	a0, .LBB80_17
.LBB80_16:                              #   in Loop: Header=BB80_11 Depth=1
	bnez	s9, .LBB80_19
	j	.LBB80_23
.LBB80_17:                              #   in Loop: Header=BB80_11 Depth=1
	li	a2, 1
	mv	a0, s2
	mv	a3, s3
	call	syscall
	bnez	s9, .LBB80_19
	j	.LBB80_23
.LBB80_18:                              #   in Loop: Header=BB80_19 Depth=2
	call	sched_yield
.LBB80_19:                              #   Parent Loop BB80_11 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB80_20 Depth 3
                                        #         Child Loop BB80_27 Depth 4
	lw	a0, 4(s0)
	andi	a1, a0, 2
	bnez	a1, .LBB80_18
.LBB80_20:                              #   Parent Loop BB80_11 Depth=1
                                        #     Parent Loop BB80_19 Depth=2
                                        # =>    This Loop Header: Depth=3
                                        #         Child Loop BB80_27 Depth 4
	ori	a2, a0, 2
.LBB80_27:                              #   Parent Loop BB80_11 Depth=1
                                        #     Parent Loop BB80_19 Depth=2
                                        #       Parent Loop BB80_20 Depth=3
                                        # =>      This Inner Loop Header: Depth=4
	lr.w.aq	a1, (s1)
	bne	a1, a0, .LBB80_29
# %bb.28:                               #   in Loop: Header=BB80_27 Depth=4
	sc.w	a3, a2, (s1)
	bnez	a3, .LBB80_27
.LBB80_29:                              #   in Loop: Header=BB80_20 Depth=3
	beq	a1, a0, .LBB80_10
# %bb.21:                               #   in Loop: Header=BB80_20 Depth=3
	mv	a0, a1
	andi	a1, a1, 2
	beqz	a1, .LBB80_20
	j	.LBB80_18
.LBB80_22:
	li	a0, -2
	amoadd.w.rl	zero, a0, (s1)
.LBB80_23:
	li	a0, 1
	j	.LBB80_7
.Lfunc_end80:
	.size	_ZNSt10stop_token13_Stop_state_t15_M_request_stopEv, .Lfunc_end80-_ZNSt10stop_token13_Stop_state_t15_M_request_stopEv
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2ERKS4_jj,"axG",@progbits,_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2ERKS4_jj,comdat
	.weak	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2ERKS4_jj # -- Begin function _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2ERKS4_jj
	.p2align	1
	.type	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2ERKS4_jj,@function
_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2ERKS4_jj: # @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2ERKS4_jj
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
	lw	a4, 4(a1)
	mv	s2, a2
	addi	s0, a0, 8
	sw	s0, 0(a0)
	bltu	a4, a2, .LBB81_13
# %bb.1:
	mv	s3, a0
	sub	s1, a4, s2
	bltu	s1, a3, .LBB81_3
# %bb.2:
	mv	s1, a3
.LBB81_3:
	lw	s4, 0(a1)
	li	a0, 16
	bltu	s1, a0, .LBB81_7
# %bb.4:
	bltz	s1, .LBB81_14
# %bb.5:
	addi	a0, s1, 1
	bltz	a0, .LBB81_12
# %bb.6:
	call	_Znwj
	mv	s0, a0
	sw	a0, 0(s3)
	sw	s1, 8(s3)
.LBB81_7:
	beqz	s1, .LBB81_11
# %bb.8:
	li	a0, 1
	add	a1, s4, s2
	bne	s1, a0, .LBB81_10
# %bb.9:
	lbu	a0, 0(a1)
	sb	a0, 0(s0)
	j	.LBB81_11
.LBB81_10:
	mv	a0, s0
	mv	a2, s1
	call	memcpy
.LBB81_11:
	sw	s1, 4(s3)
	add	s0, s0, s1
	sb	zero, 0(s0)
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB81_12:
	call	_ZSt17__throw_bad_allocv
.LBB81_13:
	lui	a0, %hi(.L.str.25)
	addi	a0, a0, %lo(.L.str.25)
	lui	a1, %hi(.L.str.38)
	addi	a1, a1, %lo(.L.str.38)
	mv	a2, s2
	mv	a3, a4
	call	_ZSt24__throw_out_of_range_fmtPKcz
.LBB81_14:
	lui	a0, %hi(.L.str.19)
	addi	a0, a0, %lo(.L.str.19)
	call	_ZSt20__throw_length_errorPKc
.Lfunc_end81:
	.size	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2ERKS4_jj, .Lfunc_end81-_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2ERKS4_jj
	.cfi_endproc
                                        # -- End function
	.text
	.p2align	1                               # -- Begin function _ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIZ4mainE3$_1JEEvRS_OT_DpOT0_EUlvE_EERS5_ENUlvE_8__invokeEv
	.type	_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIZ4mainE3$_1JEEvRS_OT_DpOT0_EUlvE_EERS5_ENUlvE_8__invokeEv,@function
_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIZ4mainE3$_1JEEvRS_OT_DpOT0_EUlvE_EERS5_ENUlvE_8__invokeEv: # @"_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIZ4mainE3$_1JEEvRS_OT_DpOT0_EUlvE_EERS5_ENUlvE_8__invokeEv"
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
.Lpcrel_hi2:
	auipc	a0, %tls_ie_pcrel_hi(_ZSt15__once_callable)
	lw	a0, %pcrel_lo(.Lpcrel_hi2)(a0)
	add	a0, a0, tp
	lw	a0, 0(a0)
	lw	s1, 0(a0)
	lui	a0, %hi(_ZSt4cout)
	addi	s0, a0, %lo(_ZSt4cout)
	lui	a0, %hi(.L.str.39)
	addi	a1, a0, %lo(.L.str.39)
	li	a2, 4
	mv	a0, s0
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
	lw	a0, 0(s1)
	lw	a1, 0(a0)
	mv	a0, s0
	call	_ZNSolsEi
	lui	a1, %hi(.L.str.3)
	addi	a1, a1, %lo(.L.str.3)
	li	a2, 1
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	lw	s1, 4(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	tail	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Lfunc_end82:
	.size	_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIZ4mainE3$_1JEEvRS_OT_DpOT0_EUlvE_EERS5_ENUlvE_8__invokeEv, .Lfunc_end82-_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIZ4mainE3$_1JEEvRS_OT_DpOT0_EUlvE_EERS5_ENUlvE_8__invokeEv
	.cfi_endproc
                                        # -- End function
	.p2align	1                               # -- Begin function _ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIZ4mainE3$_2JEEvRS_OT_DpOT0_EUlvE_EERS5_ENUlvE_8__invokeEv
	.type	_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIZ4mainE3$_2JEEvRS_OT_DpOT0_EUlvE_EERS5_ENUlvE_8__invokeEv,@function
_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIZ4mainE3$_2JEEvRS_OT_DpOT0_EUlvE_EERS5_ENUlvE_8__invokeEv: # @"_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIZ4mainE3$_2JEEvRS_OT_DpOT0_EUlvE_EERS5_ENUlvE_8__invokeEv"
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	.cfi_offset ra, -4
	li	a0, 4
	call	__cxa_allocate_exception
	li	a1, 5
	sw	a1, 0(a0)
	lui	a1, %hi(_ZTIi)
	addi	a1, a1, %lo(_ZTIi)
	li	a2, 0
	call	__cxa_throw
.Lfunc_end83:
	.size	_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIZ4mainE3$_2JEEvRS_OT_DpOT0_EUlvE_EERS5_ENUlvE_8__invokeEv, .Lfunc_end83-_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIZ4mainE3$_2JEEvRS_OT_DpOT0_EUlvE_EERS5_ENUlvE_8__invokeEv
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNKSt13__future_base13_State_baseV221_M_is_deferred_futureEv,"axG",@progbits,_ZNKSt13__future_base13_State_baseV221_M_is_deferred_futureEv,comdat
	.weak	_ZNKSt13__future_base13_State_baseV221_M_is_deferred_futureEv # -- Begin function _ZNKSt13__future_base13_State_baseV221_M_is_deferred_futureEv
	.p2align	1
	.type	_ZNKSt13__future_base13_State_baseV221_M_is_deferred_futureEv,@function
_ZNKSt13__future_base13_State_baseV221_M_is_deferred_futureEv: # @_ZNKSt13__future_base13_State_baseV221_M_is_deferred_futureEv
# %bb.0:
	li	a0, 0
	ret
.Lfunc_end84:
	.size	_ZNKSt13__future_base13_State_baseV221_M_is_deferred_futureEv, .Lfunc_end84-_ZNKSt13__future_base13_State_baseV221_M_is_deferred_futureEv
                                        # -- End function
	.section	.text._ZNSt13__future_base13_State_baseV2D2Ev,"axG",@progbits,_ZNSt13__future_base13_State_baseV2D2Ev,comdat
	.weak	_ZNSt13__future_base13_State_baseV2D2Ev # -- Begin function _ZNSt13__future_base13_State_baseV2D2Ev
	.p2align	1
	.type	_ZNSt13__future_base13_State_baseV2D2Ev,@function
_ZNSt13__future_base13_State_baseV2D2Ev: # @_ZNSt13__future_base13_State_baseV2D2Ev
.Lfunc_begin32:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception32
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
	beqz	a0, .LBB85_2
# %bb.1:
	lw	a1, 0(a0)
	lw	a1, 0(a1)
.Ltmp738:
	jalr	a1
.Ltmp739:
.LBB85_2:
	sw	zero, 4(s0)
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.LBB85_3:
.Ltmp740:
	call	__clang_call_terminate
.Lfunc_end85:
	.size	_ZNSt13__future_base13_State_baseV2D2Ev, .Lfunc_end85-_ZNSt13__future_base13_State_baseV2D2Ev
	.cfi_endproc
	.section	.gcc_except_table._ZNSt13__future_base13_State_baseV2D2Ev,"aG",@progbits,_ZNSt13__future_base13_State_baseV2D2Ev,comdat
	.p2align	2, 0x0
GCC_except_table85:
.Lexception32:
	.byte	255                             # @LPStart Encoding = omit
	.byte	155                             # @TType Encoding = indirect pcrel sdata4
	.uleb128 .Lttbase18-.Lttbaseref18
.Lttbaseref18:
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end32-.Lcst_begin32
.Lcst_begin32:
	.word	.Ltmp738-.Lfunc_begin32         # >> Call Site 1 <<
	.word	.Ltmp739-.Ltmp738               #   Call between .Ltmp738 and .Ltmp739
	.word	.Ltmp740-.Lfunc_begin32         #     jumps to .Ltmp740
	.byte	1                               #   On action: 1
.Lcst_end32:
	.byte	1                               # >> Action Record 1 <<
                                        #   Catch TypeInfo 1
	.byte	0                               #   No further actions
	.p2align	2, 0x0
                                        # >> Catch TypeInfos <<
	.word	0                               # TypeInfo 1
.Lttbase18:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSt13__future_base13_State_baseV2D0Ev,"axG",@progbits,_ZNSt13__future_base13_State_baseV2D0Ev,comdat
	.weak	_ZNSt13__future_base13_State_baseV2D0Ev # -- Begin function _ZNSt13__future_base13_State_baseV2D0Ev
	.p2align	1
	.type	_ZNSt13__future_base13_State_baseV2D0Ev,@function
_ZNSt13__future_base13_State_baseV2D0Ev: # @_ZNSt13__future_base13_State_baseV2D0Ev
.Lfunc_begin33:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception33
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
	beqz	a1, .LBB86_2
# %bb.1:
	lw	a2, 0(a1)
	lw	a2, 0(a2)
.Ltmp741:
	mv	s0, a0
	mv	a0, a1
	jalr	a2
	mv	a0, s0
.Ltmp742:
.LBB86_2:
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	tail	_ZdlPv
.LBB86_3:
.Ltmp743:
	call	__clang_call_terminate
.Lfunc_end86:
	.size	_ZNSt13__future_base13_State_baseV2D0Ev, .Lfunc_end86-_ZNSt13__future_base13_State_baseV2D0Ev
	.cfi_endproc
	.section	.gcc_except_table._ZNSt13__future_base13_State_baseV2D0Ev,"aG",@progbits,_ZNSt13__future_base13_State_baseV2D0Ev,comdat
	.p2align	2, 0x0
GCC_except_table86:
.Lexception33:
	.byte	255                             # @LPStart Encoding = omit
	.byte	155                             # @TType Encoding = indirect pcrel sdata4
	.uleb128 .Lttbase19-.Lttbaseref19
.Lttbaseref19:
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end33-.Lcst_begin33
.Lcst_begin33:
	.word	.Ltmp741-.Lfunc_begin33         # >> Call Site 1 <<
	.word	.Ltmp742-.Ltmp741               #   Call between .Ltmp741 and .Ltmp742
	.word	.Ltmp743-.Lfunc_begin33         #     jumps to .Ltmp743
	.byte	1                               #   On action: 1
.Lcst_end33:
	.byte	1                               # >> Action Record 1 <<
                                        #   Catch TypeInfo 1
	.byte	0                               #   No further actions
	.p2align	2, 0x0
                                        # >> Catch TypeInfos <<
	.word	0                               # TypeInfo 1
.Lttbase19:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSt13__future_base13_State_baseV217_M_complete_asyncEv,"axG",@progbits,_ZNSt13__future_base13_State_baseV217_M_complete_asyncEv,comdat
	.weak	_ZNSt13__future_base13_State_baseV217_M_complete_asyncEv # -- Begin function _ZNSt13__future_base13_State_baseV217_M_complete_asyncEv
	.p2align	1
	.type	_ZNSt13__future_base13_State_baseV217_M_complete_asyncEv,@function
_ZNSt13__future_base13_State_baseV217_M_complete_asyncEv: # @_ZNSt13__future_base13_State_baseV217_M_complete_asyncEv
# %bb.0:
	ret
.Lfunc_end87:
	.size	_ZNSt13__future_base13_State_baseV217_M_complete_asyncEv, .Lfunc_end87-_ZNSt13__future_base13_State_baseV217_M_complete_asyncEv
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
.Lfunc_end88:
	.size	_ZNSt13__future_base7_ResultIiE10_M_destroyEv, .Lfunc_end88-_ZNSt13__future_base7_ResultIiE10_M_destroyEv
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
.Lfunc_end89:
	.size	_ZNSt13__future_base7_ResultIiED2Ev, .Lfunc_end89-_ZNSt13__future_base7_ResultIiED2Ev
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
.Lfunc_end90:
	.size	_ZNSt13__future_base7_ResultIiED0Ev, .Lfunc_end90-_ZNSt13__future_base7_ResultIiED0Ev
                                        # -- End function
	.section	.text._ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb,"axG",@progbits,_ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb,comdat
	.weak	_ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb # -- Begin function _ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb
	.p2align	1
	.type	_ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb,@function
_ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb: # @_ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb
.Lfunc_begin34:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception34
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
.Lpcrel_hi3:
	auipc	a2, %tls_ie_pcrel_hi(_ZSt15__once_callable)
	lw	s0, %pcrel_lo(.Lpcrel_hi3)(a2)
	sw	a1, 40(sp)
.Lpcrel_hi4:
	auipc	a1, %tls_ie_pcrel_hi(_ZSt11__once_call)
	lw	s1, %pcrel_lo(.Lpcrel_hi4)(a1)
	add	s0, s0, tp
	addi	a1, sp, 28
	sw	a1, 0(s0)
	add	s1, s1, tp
	lui	a1, %hi(_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMNSt13__future_base13_State_baseV2EFvPSt8functionIFSt10unique_ptrINS3_12_Result_baseENS7_8_DeleterEEvEEPbEJPS4_SC_SD_EEvRS_OT_DpOT0_EUlvE_EERSI_ENUlvE_8__invokeEv)
	addi	a1, a1, %lo(_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMNSt13__future_base13_State_baseV2EFvPSt8functionIFSt10unique_ptrINS3_12_Result_baseENS7_8_DeleterEEvEEPbEJPS4_SC_SD_EEvRS_OT_DpOT0_EUlvE_EERSI_ENUlvE_8__invokeEv)
	sw	a1, 0(s1)
.Ltmp744:
	lui	a1, %hi(__once_proxy)
	addi	a1, a1, %lo(__once_proxy)
	call	pthread_once
.Ltmp745:
# %bb.1:
	bnez	a0, .LBB91_7
# %bb.2:
	lbu	a0, 27(sp)
	sw	zero, 0(s0)
	sw	zero, 0(s1)
	beqz	a0, .LBB91_5
# %bb.3:
	addi	a0, s3, 8
	li	a1, 1
	amoswap.w.rl	a1, a1, (a0)
	bgez	a1, .LBB91_6
# %bb.4:
	call	_ZNSt28__atomic_futex_unsigned_base19_M_futex_notify_allEPj
	j	.LBB91_6
.LBB91_5:
	beqz	s2, .LBB91_9
.LBB91_6:
	lw	ra, 60(sp)                      # 4-byte Folded Reload
	lw	s0, 56(sp)                      # 4-byte Folded Reload
	lw	s1, 52(sp)                      # 4-byte Folded Reload
	lw	s2, 48(sp)                      # 4-byte Folded Reload
	lw	s3, 44(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 64
	ret
.LBB91_7:
.Ltmp746:
	call	_ZSt20__throw_system_errori
.Ltmp747:
# %bb.8:
.LBB91_9:
	li	a0, 2
	call	_ZSt20__throw_future_errori
.LBB91_10:
.Ltmp748:
	sw	zero, 0(s0)
	sw	zero, 0(s1)
	call	_Unwind_Resume
.Lfunc_end91:
	.size	_ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb, .Lfunc_end91-_ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb
	.cfi_endproc
	.section	.gcc_except_table._ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb,"aG",@progbits,_ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb,comdat
	.p2align	2, 0x0
GCC_except_table91:
.Lexception34:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end34-.Lcst_begin34
.Lcst_begin34:
	.word	.Ltmp744-.Lfunc_begin34         # >> Call Site 1 <<
	.word	.Ltmp745-.Ltmp744               #   Call between .Ltmp744 and .Ltmp745
	.word	.Ltmp748-.Lfunc_begin34         #     jumps to .Ltmp748
	.byte	0                               #   On action: cleanup
	.word	.Ltmp745-.Lfunc_begin34         # >> Call Site 2 <<
	.word	.Ltmp746-.Ltmp745               #   Call between .Ltmp745 and .Ltmp746
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp746-.Lfunc_begin34         # >> Call Site 3 <<
	.word	.Ltmp747-.Ltmp746               #   Call between .Ltmp746 and .Ltmp747
	.word	.Ltmp748-.Lfunc_begin34         #     jumps to .Ltmp748
	.byte	0                               #   On action: cleanup
	.word	.Ltmp747-.Lfunc_begin34         # >> Call Site 4 <<
	.word	.Lfunc_end91-.Ltmp747           #   Call between .Ltmp747 and .Lfunc_end91
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end34:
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
	beqz	a1, .LBB92_6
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
	beqz	a1, .LBB92_4
# %bb.2:
	addi	a0, sp, 28
	call	_ZNSt15__exception_ptr13exception_ptr10_M_releaseEv
	lw	a0, 24(sp)
	beqz	a0, .LBB92_4
# %bb.3:
	addi	a0, sp, 24
	call	_ZNSt15__exception_ptr13exception_ptr10_M_releaseEv
.LBB92_4:
	addi	a0, sp, 8
	call	_ZNSt12future_errorD1Ev
	lw	a0, 0(s0)
	lw	a1, 4(s2)
	sw	a0, 4(s2)
	sw	a1, 0(s0)
	addi	a0, s2, 8
	li	a1, 1
	amoswap.w.rl	a1, a1, (a0)
	bgez	a1, .LBB92_6
# %bb.5:
	call	_ZNSt28__atomic_futex_unsigned_base19_M_futex_notify_allEPj
.LBB92_6:
	lw	ra, 44(sp)                      # 4-byte Folded Reload
	lw	s0, 40(sp)                      # 4-byte Folded Reload
	lw	s1, 36(sp)                      # 4-byte Folded Reload
	lw	s2, 32(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 48
	ret
.Lfunc_end92:
	.size	_ZNSt13__future_base13_State_baseV216_M_break_promiseESt10unique_ptrINS_12_Result_baseENS2_8_DeleterEE, .Lfunc_end92-_ZNSt13__future_base13_State_baseV216_M_break_promiseESt10unique_ptrINS_12_Result_baseENS2_8_DeleterEE
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb,"axG",@progbits,_ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb,comdat
	.weak	_ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb # -- Begin function _ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb
	.p2align	1
	.type	_ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb,@function
_ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb: # @_ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb
.Lfunc_begin35:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception35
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
	beqz	a3, .LBB93_4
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
	beqz	a0, .LBB93_3
# %bb.2:
	lw	a1, 0(a0)
	lw	a1, 0(a1)
.Ltmp749:
	jalr	a1
.Ltmp750:
.LBB93_3:
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	lw	s1, 4(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.LBB93_4:
	call	_ZSt25__throw_bad_function_callv
.LBB93_5:
.Ltmp751:
	call	__clang_call_terminate
.Lfunc_end93:
	.size	_ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb, .Lfunc_end93-_ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb
	.cfi_endproc
	.section	.gcc_except_table._ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb,"aG",@progbits,_ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb,comdat
	.p2align	2, 0x0
GCC_except_table93:
.Lexception35:
	.byte	255                             # @LPStart Encoding = omit
	.byte	155                             # @TType Encoding = indirect pcrel sdata4
	.uleb128 .Lttbase20-.Lttbaseref20
.Lttbaseref20:
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end35-.Lcst_begin35
.Lcst_begin35:
	.word	.Lfunc_begin35-.Lfunc_begin35   # >> Call Site 1 <<
	.word	.Ltmp749-.Lfunc_begin35         #   Call between .Lfunc_begin35 and .Ltmp749
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp749-.Lfunc_begin35         # >> Call Site 2 <<
	.word	.Ltmp750-.Ltmp749               #   Call between .Ltmp749 and .Ltmp750
	.word	.Ltmp751-.Lfunc_begin35         #     jumps to .Ltmp751
	.byte	1                               #   On action: 1
	.word	.Ltmp750-.Lfunc_begin35         # >> Call Site 3 <<
	.word	.Lfunc_end93-.Ltmp750           #   Call between .Ltmp750 and .Lfunc_end93
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end35:
	.byte	1                               # >> Action Record 1 <<
                                        #   Catch TypeInfo 1
	.byte	0                               #   No further actions
	.p2align	2, 0x0
                                        # >> Catch TypeInfos <<
	.word	0                               # TypeInfo 1
.Lttbase20:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMNSt13__future_base13_State_baseV2EFvPSt8functionIFSt10unique_ptrINS3_12_Result_baseENS7_8_DeleterEEvEEPbEJPS4_SC_SD_EEvRS_OT_DpOT0_EUlvE_EERSI_ENUlvE_8__invokeEv,"axG",@progbits,_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMNSt13__future_base13_State_baseV2EFvPSt8functionIFSt10unique_ptrINS3_12_Result_baseENS7_8_DeleterEEvEEPbEJPS4_SC_SD_EEvRS_OT_DpOT0_EUlvE_EERSI_ENUlvE_8__invokeEv,comdat
	.weak	_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMNSt13__future_base13_State_baseV2EFvPSt8functionIFSt10unique_ptrINS3_12_Result_baseENS7_8_DeleterEEvEEPbEJPS4_SC_SD_EEvRS_OT_DpOT0_EUlvE_EERSI_ENUlvE_8__invokeEv # -- Begin function _ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMNSt13__future_base13_State_baseV2EFvPSt8functionIFSt10unique_ptrINS3_12_Result_baseENS7_8_DeleterEEvEEPbEJPS4_SC_SD_EEvRS_OT_DpOT0_EUlvE_EERSI_ENUlvE_8__invokeEv
	.p2align	1
	.type	_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMNSt13__future_base13_State_baseV2EFvPSt8functionIFSt10unique_ptrINS3_12_Result_baseENS7_8_DeleterEEvEEPbEJPS4_SC_SD_EEvRS_OT_DpOT0_EUlvE_EERSI_ENUlvE_8__invokeEv,@function
_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMNSt13__future_base13_State_baseV2EFvPSt8functionIFSt10unique_ptrINS3_12_Result_baseENS7_8_DeleterEEvEEPbEJPS4_SC_SD_EEvRS_OT_DpOT0_EUlvE_EERSI_ENUlvE_8__invokeEv: # @_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMNSt13__future_base13_State_baseV2EFvPSt8functionIFSt10unique_ptrINS3_12_Result_baseENS7_8_DeleterEEvEEPbEJPS4_SC_SD_EEvRS_OT_DpOT0_EUlvE_EERSI_ENUlvE_8__invokeEv
	.cfi_startproc
# %bb.0:
.Lpcrel_hi5:
	auipc	a0, %tls_ie_pcrel_hi(_ZSt15__once_callable)
	lw	a0, %pcrel_lo(.Lpcrel_hi5)(a0)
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
	beqz	a1, .LBB94_2
# %bb.1:
	lw	a1, 0(a0)
	add	a1, a1, a5
	lw	a5, -1(a1)
.LBB94_2:
	lw	a1, 0(a6)
	lw	a2, 0(a2)
	jr	a5
.Lfunc_end94:
	.size	_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMNSt13__future_base13_State_baseV2EFvPSt8functionIFSt10unique_ptrINS3_12_Result_baseENS7_8_DeleterEEvEEPbEJPS4_SC_SD_EEvRS_OT_DpOT0_EUlvE_EERSI_ENUlvE_8__invokeEv, .Lfunc_end94-_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMNSt13__future_base13_State_baseV2EFvPSt8functionIFSt10unique_ptrINS3_12_Result_baseENS7_8_DeleterEEvEEPbEJPS4_SC_SD_EEvRS_OT_DpOT0_EUlvE_EERSI_ENUlvE_8__invokeEv
	.cfi_endproc
                                        # -- End function
	.text
	.p2align	1                               # -- Begin function _ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEEE9_M_invokeERKSt9_Any_data
	.type	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEEE9_M_invokeERKSt9_Any_data,@function
_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEEE9_M_invokeERKSt9_Any_data: # @"_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEEE9_M_invokeERKSt9_Any_data"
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
.Lfunc_end95:
	.size	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEEE9_M_invokeERKSt9_Any_data, .Lfunc_end95-_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEEE9_M_invokeERKSt9_Any_data
	.cfi_endproc
                                        # -- End function
	.p2align	1                               # -- Begin function _ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEEE10_M_managerERSt9_Any_dataRKSI_St18_Manager_operation
	.type	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEEE10_M_managerERSt9_Any_dataRKSI_St18_Manager_operation,@function
_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEEE10_M_managerERSt9_Any_dataRKSI_St18_Manager_operation: # @"_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEEE10_M_managerERSt9_Any_dataRKSI_St18_Manager_operation"
	.cfi_startproc
# %bb.0:
	li	a3, 2
	beq	a2, a3, .LBB96_4
# %bb.1:
	li	a3, 1
	beq	a2, a3, .LBB96_5
# %bb.2:
	bnez	a2, .LBB96_6
# %bb.3:
	lui	a1, %hi(_ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEE)
	addi	a1, a1, %lo(_ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEE)
	j	.LBB96_5
.LBB96_4:
	lw	a2, 4(a1)
	lw	a1, 0(a1)
	sw	a2, 4(a0)
.LBB96_5:
	sw	a1, 0(a0)
.LBB96_6:
	li	a0, 0
	ret
.Lfunc_end96:
	.size	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEEE10_M_managerERSt9_Any_dataRKSI_St18_Manager_operation, .Lfunc_end96-_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEEE10_M_managerERSt9_Any_dataRKSI_St18_Manager_operation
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
.Lfunc_end97:
	.size	_ZNSt15__exception_ptr12__dest_thunkISt12future_errorEEvPv, .Lfunc_end97-_ZNSt15__exception_ptr12__dest_thunkISt12future_errorEEvPv
                                        # -- End function
	.section	.text._ZNSt12future_errorC2ESt10error_code,"axG",@progbits,_ZNSt12future_errorC2ESt10error_code,comdat
	.weak	_ZNSt12future_errorC2ESt10error_code # -- Begin function _ZNSt12future_errorC2ESt10error_code
	.p2align	1
	.type	_ZNSt12future_errorC2ESt10error_code,@function
_ZNSt12future_errorC2ESt10error_code:   # @_ZNSt12future_errorC2ESt10error_code
.Lfunc_begin36:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception36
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
.Ltmp752:
	lui	a0, %hi(.L.str.40)
	addi	a3, a0, %lo(.L.str.40)
	mv	a0, sp
	li	a4, 19
	li	a1, 0
	li	a2, 0
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEjjPKcj
.Ltmp753:
# %bb.1:
	addi	s3, sp, 32
	sw	s3, 24(sp)
	lw	a1, 0(a0)
	addi	s0, a0, 8
	beq	a1, s0, .LBB98_3
# %bb.2:
	lw	a2, 8(a0)
	sw	a2, 32(sp)
	lw	s1, 4(a0)
	sw	a1, 24(sp)
	j	.LBB98_4
.LBB98_3:
	lw	s1, 4(a0)
	addi	a2, s1, 1
	mv	s6, a0
	mv	a0, s3
	call	memcpy
	mv	a0, s6
.LBB98_4:
	sw	s1, 28(sp)
	sw	s0, 0(a0)
	sw	zero, 4(a0)
	sb	zero, 8(a0)
.Ltmp755:
	addi	a1, sp, 24
	mv	a0, s5
	call	_ZNSt11logic_errorC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
.Ltmp756:
# %bb.5:
	lw	a0, 24(sp)
	beq	a0, s3, .LBB98_7
# %bb.6:
	call	_ZdlPv
.LBB98_7:
	lw	a0, 0(sp)
	addi	a1, sp, 8
	beq	a0, a1, .LBB98_9
# %bb.8:
	call	_ZdlPv
.LBB98_9:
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
.LBB98_10:
.Ltmp757:
	lw	a1, 24(sp)
	mv	s0, a0
	beq	a1, s3, .LBB98_13
# %bb.11:
	mv	a0, a1
	call	_ZdlPv
	j	.LBB98_13
.LBB98_12:
.Ltmp754:
	mv	s0, a0
.LBB98_13:
	lw	a0, 0(sp)
	addi	a1, sp, 8
	beq	a0, a1, .LBB98_15
# %bb.14:
	call	_ZdlPv
.LBB98_15:
	mv	a0, s0
	call	_Unwind_Resume
.Lfunc_end98:
	.size	_ZNSt12future_errorC2ESt10error_code, .Lfunc_end98-_ZNSt12future_errorC2ESt10error_code
	.cfi_endproc
	.section	.gcc_except_table._ZNSt12future_errorC2ESt10error_code,"aG",@progbits,_ZNSt12future_errorC2ESt10error_code,comdat
	.p2align	2, 0x0
GCC_except_table98:
.Lexception36:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end36-.Lcst_begin36
.Lcst_begin36:
	.word	.Lfunc_begin36-.Lfunc_begin36   # >> Call Site 1 <<
	.word	.Ltmp752-.Lfunc_begin36         #   Call between .Lfunc_begin36 and .Ltmp752
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp752-.Lfunc_begin36         # >> Call Site 2 <<
	.word	.Ltmp753-.Ltmp752               #   Call between .Ltmp752 and .Ltmp753
	.word	.Ltmp754-.Lfunc_begin36         #     jumps to .Ltmp754
	.byte	0                               #   On action: cleanup
	.word	.Ltmp753-.Lfunc_begin36         # >> Call Site 3 <<
	.word	.Ltmp755-.Ltmp753               #   Call between .Ltmp753 and .Ltmp755
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp755-.Lfunc_begin36         # >> Call Site 4 <<
	.word	.Ltmp756-.Ltmp755               #   Call between .Ltmp755 and .Ltmp756
	.word	.Ltmp757-.Lfunc_begin36         #     jumps to .Ltmp757
	.byte	0                               #   On action: cleanup
	.word	.Ltmp756-.Lfunc_begin36         # >> Call Site 5 <<
	.word	.Lfunc_end98-.Ltmp756           #   Call between .Ltmp756 and .Lfunc_end98
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end36:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSt6thread24_M_thread_deps_never_runEv,"axG",@progbits,_ZNSt6thread24_M_thread_deps_never_runEv,comdat
	.weak	_ZNSt6thread24_M_thread_deps_never_runEv # -- Begin function _ZNSt6thread24_M_thread_deps_never_runEv
	.p2align	1
	.type	_ZNSt6thread24_M_thread_deps_never_runEv,@function
_ZNSt6thread24_M_thread_deps_never_runEv: # @_ZNSt6thread24_M_thread_deps_never_runEv
# %bb.0:
	ret
.Lfunc_end99:
	.size	_ZNSt6thread24_M_thread_deps_never_runEv, .Lfunc_end99-_ZNSt6thread24_M_thread_deps_never_runEv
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
	beqz	s0, .LBB100_8
# %bb.1:
	lui	a0, %hi(__libc_single_threaded)
	lbu	a0, %lo(__libc_single_threaded)(a0)
	beqz	a0, .LBB100_3
# %bb.2:
	lw	a0, 4(s0)
	addi	a1, a0, -1
	sw	a1, 4(s0)
	li	a1, 1
	beq	a0, a1, .LBB100_4
	j	.LBB100_8
.LBB100_3:
	addi	a0, s0, 4
	li	a1, -1
	amoadd.w.aqrl	a0, a1, (a0)
	li	a1, 1
	bne	a0, a1, .LBB100_8
.LBB100_4:
	lw	a0, 0(s0)
	lw	a1, 8(a0)
	mv	a0, s0
	jalr	a1
	lui	a0, %hi(__libc_single_threaded)
	lbu	a0, %lo(__libc_single_threaded)(a0)
	beqz	a0, .LBB100_7
# %bb.5:
	lw	a0, 8(s0)
	addi	a1, a0, -1
	sw	a1, 8(s0)
	li	a1, 1
	bne	a0, a1, .LBB100_8
.LBB100_6:
	lw	a0, 0(s0)
	lw	a5, 12(a0)
	mv	a0, s0
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	jr	a5
.LBB100_7:
	addi	a0, s0, 8
	li	a1, -1
	amoadd.w.aqrl	a0, a1, (a0)
	li	a1, 1
	beq	a0, a1, .LBB100_6
.LBB100_8:
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.Lfunc_end100:
	.size	_ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev, .Lfunc_end100-_ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev
	.cfi_endproc
                                        # -- End function
	.text
	.p2align	1                               # -- Begin function _ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev
	.type	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev,@function
_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev: # @"_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev"
# %bb.0:
	tail	_ZdlPv
.Lfunc_end101:
	.size	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev, .Lfunc_end101-_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev
                                        # -- End function
	.p2align	1                               # -- Begin function _ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv
	.type	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv,@function
_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv: # @"_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv"
.Lfunc_begin37:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception37
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	mv	s0, a0
	lw	a0, 32(a0)
	beqz	a0, .LBB102_2
# %bb.1:
	lw	a1, 0(a0)
	lw	a1, 0(a1)
.Ltmp758:
	jalr	a1
.Ltmp759:
.LBB102_2:
	lw	a0, 16(s0)
	sw	zero, 32(s0)
	lui	a1, %hi(_ZTVNSt13__future_base13_State_baseV2E+8)
	addi	a1, a1, %lo(_ZTVNSt13__future_base13_State_baseV2E+8)
	sw	a1, 12(s0)
	beqz	a0, .LBB102_4
# %bb.3:
	lw	a1, 0(a0)
	lw	a1, 0(a1)
.Ltmp761:
	jalr	a1
.Ltmp762:
.LBB102_4:
	sw	zero, 16(s0)
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.LBB102_5:
.Ltmp763:
	call	__clang_call_terminate
.LBB102_6:
.Ltmp760:
	call	__clang_call_terminate
.Lfunc_end102:
	.size	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv, .Lfunc_end102-_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table102:
.Lexception37:
	.byte	255                             # @LPStart Encoding = omit
	.byte	155                             # @TType Encoding = indirect pcrel sdata4
	.uleb128 .Lttbase21-.Lttbaseref21
.Lttbaseref21:
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end37-.Lcst_begin37
.Lcst_begin37:
	.word	.Ltmp758-.Lfunc_begin37         # >> Call Site 1 <<
	.word	.Ltmp759-.Ltmp758               #   Call between .Ltmp758 and .Ltmp759
	.word	.Ltmp760-.Lfunc_begin37         #     jumps to .Ltmp760
	.byte	1                               #   On action: 1
	.word	.Ltmp761-.Lfunc_begin37         # >> Call Site 2 <<
	.word	.Ltmp762-.Ltmp761               #   Call between .Ltmp761 and .Ltmp762
	.word	.Ltmp763-.Lfunc_begin37         #     jumps to .Ltmp763
	.byte	1                               #   On action: 1
.Lcst_end37:
	.byte	1                               # >> Action Record 1 <<
                                        #   Catch TypeInfo 1
	.byte	0                               #   No further actions
	.p2align	2, 0x0
                                        # >> Catch TypeInfos <<
	.word	0                               # TypeInfo 1
.Lttbase21:
	.p2align	2, 0x0
                                        # -- End function
	.text
	.p2align	1                               # -- Begin function _ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv
	.type	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv,@function
_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv: # @"_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv"
	.cfi_startproc
# %bb.0:
	tail	_ZdlPv
.Lfunc_end103:
	.size	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv, .Lfunc_end103-_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv
	.cfi_endproc
                                        # -- End function
	.p2align	1                               # -- Begin function _ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info
	.type	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info,@function
_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info: # @"_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info"
# %bb.0:
	lui	a2, %hi(_ZZNSt19_Sp_make_shared_tag5_S_tiEvE5__tag)
	addi	a2, a2, %lo(_ZZNSt19_Sp_make_shared_tag5_S_tiEvE5__tag)
	addi	a0, a0, 12
	beq	a1, a2, .LBB104_5
# %bb.1:
	lw	a2, 4(a1)
	lui	a1, %hi(_ZTSSt19_Sp_make_shared_tag)
	addi	a1, a1, %lo(_ZTSSt19_Sp_make_shared_tag)
	beq	a2, a1, .LBB104_5
# %bb.2:
	lbu	a1, 0(a2)
	li	a3, 42
	beq	a1, a3, .LBB104_4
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
	beqz	a1, .LBB104_5
.LBB104_4:
	li	a0, 0
.LBB104_5:
	ret
.Lfunc_end104:
	.size	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info, .Lfunc_end104-_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info
                                        # -- End function
	.p2align	1                               # -- Begin function _ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiED2Ev
	.type	_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiED2Ev,@function
_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiED2Ev: # @"_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiED2Ev"
.Lfunc_begin38:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception38
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	mv	s0, a0
	lw	a0, 20(a0)
	beqz	a0, .LBB105_2
# %bb.1:
	lw	a1, 0(a0)
	lw	a1, 0(a1)
.Ltmp764:
	jalr	a1
.Ltmp765:
.LBB105_2:
	lw	a0, 4(s0)
	sw	zero, 20(s0)
	lui	a1, %hi(_ZTVNSt13__future_base13_State_baseV2E+8)
	addi	a1, a1, %lo(_ZTVNSt13__future_base13_State_baseV2E+8)
	sw	a1, 0(s0)
	beqz	a0, .LBB105_4
# %bb.3:
	lw	a1, 0(a0)
	lw	a1, 0(a1)
.Ltmp767:
	jalr	a1
.Ltmp768:
.LBB105_4:
	sw	zero, 4(s0)
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.LBB105_5:
.Ltmp769:
	call	__clang_call_terminate
.LBB105_6:
.Ltmp766:
	call	__clang_call_terminate
.Lfunc_end105:
	.size	_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiED2Ev, .Lfunc_end105-_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiED2Ev
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table105:
.Lexception38:
	.byte	255                             # @LPStart Encoding = omit
	.byte	155                             # @TType Encoding = indirect pcrel sdata4
	.uleb128 .Lttbase22-.Lttbaseref22
.Lttbaseref22:
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end38-.Lcst_begin38
.Lcst_begin38:
	.word	.Ltmp764-.Lfunc_begin38         # >> Call Site 1 <<
	.word	.Ltmp765-.Ltmp764               #   Call between .Ltmp764 and .Ltmp765
	.word	.Ltmp766-.Lfunc_begin38         #     jumps to .Ltmp766
	.byte	1                               #   On action: 1
	.word	.Ltmp767-.Lfunc_begin38         # >> Call Site 2 <<
	.word	.Ltmp768-.Ltmp767               #   Call between .Ltmp767 and .Ltmp768
	.word	.Ltmp769-.Lfunc_begin38         #     jumps to .Ltmp769
	.byte	1                               #   On action: 1
.Lcst_end38:
	.byte	1                               # >> Action Record 1 <<
                                        #   Catch TypeInfo 1
	.byte	0                               #   No further actions
	.p2align	2, 0x0
                                        # >> Catch TypeInfos <<
	.word	0                               # TypeInfo 1
.Lttbase22:
	.p2align	2, 0x0
                                        # -- End function
	.text
	.p2align	1                               # -- Begin function _ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiED0Ev
	.type	_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiED0Ev,@function
_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiED0Ev: # @"_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiED0Ev"
.Lfunc_begin39:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception39
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	mv	s0, a0
	lw	a0, 20(a0)
	beqz	a0, .LBB106_2
# %bb.1:
	lw	a1, 0(a0)
	lw	a1, 0(a1)
.Ltmp770:
	jalr	a1
.Ltmp771:
.LBB106_2:
	lw	a0, 4(s0)
	sw	zero, 20(s0)
	lui	a1, %hi(_ZTVNSt13__future_base13_State_baseV2E+8)
	addi	a1, a1, %lo(_ZTVNSt13__future_base13_State_baseV2E+8)
	sw	a1, 0(s0)
	beqz	a0, .LBB106_4
# %bb.3:
	lw	a1, 0(a0)
	lw	a1, 0(a1)
.Ltmp773:
	jalr	a1
.Ltmp774:
.LBB106_4:
	mv	a0, s0
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	tail	_ZdlPv
.LBB106_5:
.Ltmp775:
	call	__clang_call_terminate
.LBB106_6:
.Ltmp772:
	call	__clang_call_terminate
.Lfunc_end106:
	.size	_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiED0Ev, .Lfunc_end106-_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiED0Ev
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table106:
.Lexception39:
	.byte	255                             # @LPStart Encoding = omit
	.byte	155                             # @TType Encoding = indirect pcrel sdata4
	.uleb128 .Lttbase23-.Lttbaseref23
.Lttbaseref23:
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end39-.Lcst_begin39
.Lcst_begin39:
	.word	.Ltmp770-.Lfunc_begin39         # >> Call Site 1 <<
	.word	.Ltmp771-.Ltmp770               #   Call between .Ltmp770 and .Ltmp771
	.word	.Ltmp772-.Lfunc_begin39         #     jumps to .Ltmp772
	.byte	1                               #   On action: 1
	.word	.Ltmp773-.Lfunc_begin39         # >> Call Site 2 <<
	.word	.Ltmp774-.Ltmp773               #   Call between .Ltmp773 and .Ltmp774
	.word	.Ltmp775-.Lfunc_begin39         #     jumps to .Ltmp775
	.byte	1                               #   On action: 1
.Lcst_end39:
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
	.p2align	1                               # -- Begin function _ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiE17_M_complete_asyncEv
	.type	_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiE17_M_complete_asyncEv,@function
_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiE17_M_complete_asyncEv: # @"_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiE17_M_complete_asyncEv"
.Lfunc_begin40:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception40
# %bb.0:
	addi	sp, sp, -32
	.cfi_def_cfa_offset 32
	sw	ra, 28(sp)                      # 4-byte Folded Spill
	sw	s0, 24(sp)                      # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	addi	a1, a0, 20
	addi	a2, a0, 24
	sw	a2, 12(sp)
	sw	a1, 8(sp)
	lui	a1, %hi(_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEEE9_M_invokeERKSt9_Any_data)
	addi	a1, a1, %lo(_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEEE9_M_invokeERKSt9_Any_data)
	sw	a1, 20(sp)
	lui	a1, %hi(_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEEE10_M_managerERSt9_Any_dataRKSI_St18_Manager_operation)
	addi	a1, a1, %lo(_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEEE10_M_managerERSt9_Any_dataRKSI_St18_Manager_operation)
	sw	a1, 16(sp)
.Ltmp776:
	addi	a1, sp, 8
	li	a2, 1
	call	_ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb
.Ltmp777:
# %bb.1:
	lw	a3, 16(sp)
	beqz	a3, .LBB107_3
# %bb.2:
.Ltmp782:
	addi	a0, sp, 8
	addi	a1, sp, 8
	li	a2, 3
	jalr	a3
.Ltmp783:
.LBB107_3:
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB107_4:
.Ltmp784:
	call	__clang_call_terminate
.LBB107_5:
.Ltmp778:
	lw	a3, 16(sp)
	mv	s0, a0
	beqz	a3, .LBB107_7
# %bb.6:
.Ltmp779:
	addi	a0, sp, 8
	addi	a1, sp, 8
	li	a2, 3
	jalr	a3
.Ltmp780:
.LBB107_7:
	mv	a0, s0
	call	_Unwind_Resume
.LBB107_8:
.Ltmp781:
	call	__clang_call_terminate
.Lfunc_end107:
	.size	_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiE17_M_complete_asyncEv, .Lfunc_end107-_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiE17_M_complete_asyncEv
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table107:
.Lexception40:
	.byte	255                             # @LPStart Encoding = omit
	.byte	155                             # @TType Encoding = indirect pcrel sdata4
	.uleb128 .Lttbase24-.Lttbaseref24
.Lttbaseref24:
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end40-.Lcst_begin40
.Lcst_begin40:
	.word	.Ltmp776-.Lfunc_begin40         # >> Call Site 1 <<
	.word	.Ltmp777-.Ltmp776               #   Call between .Ltmp776 and .Ltmp777
	.word	.Ltmp778-.Lfunc_begin40         #     jumps to .Ltmp778
	.byte	0                               #   On action: cleanup
	.word	.Ltmp782-.Lfunc_begin40         # >> Call Site 2 <<
	.word	.Ltmp783-.Ltmp782               #   Call between .Ltmp782 and .Ltmp783
	.word	.Ltmp784-.Lfunc_begin40         #     jumps to .Ltmp784
	.byte	1                               #   On action: 1
	.word	.Ltmp779-.Lfunc_begin40         # >> Call Site 3 <<
	.word	.Ltmp780-.Ltmp779               #   Call between .Ltmp779 and .Ltmp780
	.word	.Ltmp781-.Lfunc_begin40         #     jumps to .Ltmp781
	.byte	1                               #   On action: 1
	.word	.Ltmp780-.Lfunc_begin40         # >> Call Site 4 <<
	.word	.Lfunc_end107-.Ltmp780          #   Call between .Ltmp780 and .Lfunc_end107
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end40:
	.byte	1                               # >> Action Record 1 <<
                                        #   Catch TypeInfo 1
	.byte	0                               #   No further actions
	.p2align	2, 0x0
                                        # >> Catch TypeInfos <<
	.word	0                               # TypeInfo 1
.Lttbase24:
	.p2align	2, 0x0
                                        # -- End function
	.text
	.p2align	1                               # -- Begin function _ZNKSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiE21_M_is_deferred_futureEv
	.type	_ZNKSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiE21_M_is_deferred_futureEv,@function
_ZNKSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiE21_M_is_deferred_futureEv: # @"_ZNKSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiE21_M_is_deferred_futureEv"
# %bb.0:
	li	a0, 1
	ret
.Lfunc_end108:
	.size	_ZNKSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiE21_M_is_deferred_futureEv, .Lfunc_end108-_ZNKSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiE21_M_is_deferred_futureEv
                                        # -- End function
	.section	.text._ZNKSt14__basic_futureIiE13_M_get_resultEv,"axG",@progbits,_ZNKSt14__basic_futureIiE13_M_get_resultEv,comdat
	.weak	_ZNKSt14__basic_futureIiE13_M_get_resultEv # -- Begin function _ZNKSt14__basic_futureIiE13_M_get_resultEv
	.p2align	1
	.type	_ZNKSt14__basic_futureIiE13_M_get_resultEv,@function
_ZNKSt14__basic_futureIiE13_M_get_resultEv: # @_ZNKSt14__basic_futureIiE13_M_get_resultEv
.Lfunc_begin41:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception41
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
	beqz	s2, .LBB109_7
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
	beq	a0, s4, .LBB109_5
# %bb.2:
	addi	s1, s2, 8
.LBB109_3:                              # =>This Inner Loop Header: Depth=1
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
	beqz	a0, .LBB109_5
# %bb.4:                                #   in Loop: Header=BB109_3 Depth=1
	and	a0, a1, s0
	bne	a0, s4, .LBB109_3
.LBB109_5:
	lw	a0, 4(s2)
	lw	a1, 4(a0)
	bnez	a1, .LBB109_8
# %bb.6:
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB109_7:
	li	a0, 3
	call	_ZSt20__throw_future_errori
.LBB109_8:
	sw	a1, 4(sp)
	addi	a0, sp, 4
	call	_ZNSt15__exception_ptr13exception_ptr9_M_addrefEv
.Ltmp785:
	addi	a0, sp, 4
	call	_ZSt17rethrow_exceptionNSt15__exception_ptr13exception_ptrE
.Ltmp786:
# %bb.9:
.LBB109_10:
.Ltmp787:
	lw	a1, 4(sp)
	mv	s0, a0
	beqz	a1, .LBB109_12
# %bb.11:
	addi	a0, sp, 4
	call	_ZNSt15__exception_ptr13exception_ptr10_M_releaseEv
.LBB109_12:
	mv	a0, s0
	call	_Unwind_Resume
.Lfunc_end109:
	.size	_ZNKSt14__basic_futureIiE13_M_get_resultEv, .Lfunc_end109-_ZNKSt14__basic_futureIiE13_M_get_resultEv
	.cfi_endproc
	.section	.gcc_except_table._ZNKSt14__basic_futureIiE13_M_get_resultEv,"aG",@progbits,_ZNKSt14__basic_futureIiE13_M_get_resultEv,comdat
	.p2align	2, 0x0
GCC_except_table109:
.Lexception41:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end41-.Lcst_begin41
.Lcst_begin41:
	.word	.Lfunc_begin41-.Lfunc_begin41   # >> Call Site 1 <<
	.word	.Ltmp785-.Lfunc_begin41         #   Call between .Lfunc_begin41 and .Ltmp785
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp785-.Lfunc_begin41         # >> Call Site 2 <<
	.word	.Ltmp786-.Ltmp785               #   Call between .Ltmp785 and .Ltmp786
	.word	.Ltmp787-.Lfunc_begin41         #     jumps to .Ltmp787
	.byte	0                               #   On action: cleanup
	.word	.Ltmp786-.Lfunc_begin41         # >> Call Site 3 <<
	.word	.Lfunc_end109-.Ltmp786          #   Call between .Ltmp786 and .Lfunc_end109
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end41:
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
	beqz	s0, .LBB110_8
# %bb.1:
	lui	a0, %hi(__libc_single_threaded)
	lbu	a0, %lo(__libc_single_threaded)(a0)
	beqz	a0, .LBB110_3
# %bb.2:
	lw	a0, 4(s0)
	addi	a1, a0, -1
	sw	a1, 4(s0)
	li	a1, 1
	beq	a0, a1, .LBB110_4
	j	.LBB110_8
.LBB110_3:
	addi	a0, s0, 4
	li	a1, -1
	amoadd.w.aqrl	a0, a1, (a0)
	li	a1, 1
	bne	a0, a1, .LBB110_8
.LBB110_4:
	lw	a0, 0(s0)
	lw	a1, 8(a0)
	mv	a0, s0
	jalr	a1
	lui	a0, %hi(__libc_single_threaded)
	lbu	a0, %lo(__libc_single_threaded)(a0)
	beqz	a0, .LBB110_7
# %bb.5:
	lw	a0, 8(s0)
	addi	a1, a0, -1
	sw	a1, 8(s0)
	li	a1, 1
	bne	a0, a1, .LBB110_8
.LBB110_6:
	lw	a0, 0(s0)
	lw	a5, 12(a0)
	mv	a0, s0
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	jr	a5
.LBB110_7:
	addi	a0, s0, 8
	li	a1, -1
	amoadd.w.aqrl	a0, a1, (a0)
	li	a1, 1
	beq	a0, a1, .LBB110_6
.LBB110_8:
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.Lfunc_end110:
	.size	_ZNSt14__basic_futureIiE6_ResetD2Ev, .Lfunc_end110-_ZNSt14__basic_futureIiE6_ResetD2Ev
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev,"axG",@progbits,_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev,comdat
	.weak	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev # -- Begin function _ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev
	.p2align	1
	.type	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev,@function
_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev: # @_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev
# %bb.0:
	tail	_ZdlPv
.Lfunc_end111:
	.size	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev, .Lfunc_end111-_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev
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
.Lfunc_end112:
	.size	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv, .Lfunc_end112-_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv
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
.Lfunc_end113:
	.size	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv, .Lfunc_end113-_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv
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
	beq	a1, a2, .LBB114_5
# %bb.1:
	lw	a2, 4(a1)
	lui	a1, %hi(_ZTSSt19_Sp_make_shared_tag)
	addi	a1, a1, %lo(_ZTSSt19_Sp_make_shared_tag)
	beq	a2, a1, .LBB114_5
# %bb.2:
	lbu	a1, 0(a2)
	li	a3, 42
	beq	a1, a3, .LBB114_4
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
	beqz	a1, .LBB114_5
.LBB114_4:
	li	a0, 0
.LBB114_5:
	ret
.Lfunc_end114:
	.size	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info, .Lfunc_end114-_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info
                                        # -- End function
	.section	.text._ZNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE10_M_destroyEv,"axG",@progbits,_ZNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE10_M_destroyEv,comdat
	.weak	_ZNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE10_M_destroyEv # -- Begin function _ZNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE10_M_destroyEv
	.p2align	1
	.type	_ZNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE10_M_destroyEv,@function
_ZNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE10_M_destroyEv: # @_ZNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE10_M_destroyEv
# %bb.0:
	lw	a1, 0(a0)
	lw	a5, 8(a1)
	jr	a5
.Lfunc_end115:
	.size	_ZNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE10_M_destroyEv, .Lfunc_end115-_ZNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE10_M_destroyEv
                                        # -- End function
	.section	.text._ZNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev,"axG",@progbits,_ZNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev,comdat
	.weak	_ZNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev # -- Begin function _ZNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev
	.p2align	1
	.type	_ZNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev,@function
_ZNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev: # @_ZNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev
	.cfi_startproc
# %bb.0:
	lbu	a1, 32(a0)
	lui	a2, %hi(_ZTVNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE+8)
	addi	a2, a2, %lo(_ZTVNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE+8)
	sw	a2, 0(a0)
	beqz	a1, .LBB116_3
# %bb.1:
	lw	a1, 8(a0)
	addi	a2, a0, 16
	beq	a1, a2, .LBB116_3
# %bb.2:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	mv	s0, a0
	mv	a0, a1
	call	_ZdlPv
	mv	a0, s0
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
.LBB116_3:
	tail	_ZNSt13__future_base12_Result_baseD2Ev
.Lfunc_end116:
	.size	_ZNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev, .Lfunc_end116-_ZNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED0Ev,"axG",@progbits,_ZNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED0Ev,comdat
	.weak	_ZNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED0Ev # -- Begin function _ZNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED0Ev
	.p2align	1
	.type	_ZNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED0Ev,@function
_ZNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED0Ev: # @_ZNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED0Ev
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	mv	s0, a0
	lbu	a0, 32(a0)
	lui	a1, %hi(_ZTVNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE+8)
	addi	a1, a1, %lo(_ZTVNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE+8)
	sw	a1, 0(s0)
	beqz	a0, .LBB117_3
# %bb.1:
	lw	a0, 8(s0)
	addi	a1, s0, 16
	beq	a0, a1, .LBB117_3
# %bb.2:
	call	_ZdlPv
.LBB117_3:
	mv	a0, s0
	call	_ZNSt13__future_base12_Result_baseD2Ev
	mv	a0, s0
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	tail	_ZdlPv
.Lfunc_end117:
	.size	_ZNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED0Ev, .Lfunc_end117-_ZNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED0Ev
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOSD_EEE9_M_invokeERKSt9_Any_data,"axG",@progbits,_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOSD_EEE9_M_invokeERKSt9_Any_data,comdat
	.weak	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOSD_EEE9_M_invokeERKSt9_Any_data # -- Begin function _ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOSD_EEE9_M_invokeERKSt9_Any_data
	.p2align	1
	.type	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOSD_EEE9_M_invokeERKSt9_Any_data,@function
_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOSD_EEE9_M_invokeERKSt9_Any_data: # @_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOSD_EEE9_M_invokeERKSt9_Any_data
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
	mv	s3, a1
	lw	a1, 0(a1)
	lw	s1, 8(a1)
	lw	s0, 4(s3)
	addi	a3, s1, 16
	sw	a3, 8(s1)
	lw	a1, 0(s0)
	addi	s4, s0, 8
	mv	s2, a0
	beq	a1, s4, .LBB118_2
# %bb.1:
	sw	a1, 8(s1)
	lw	a0, 0(s4)
	sw	a0, 16(s1)
	j	.LBB118_3
.LBB118_2:
	lw	a2, 4(s0)
	addi	a2, a2, 1
	mv	a0, a3
	call	memcpy
.LBB118_3:
	lw	a0, 4(s0)
	sw	a0, 12(s1)
	sb	zero, 8(s0)
	lw	a0, 0(s3)
	sw	s4, 0(s0)
	sw	zero, 4(s0)
	lw	a1, 8(a0)
	li	a2, 1
	sb	a2, 32(s1)
	sw	zero, 8(a0)
	sw	a1, 0(s2)
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.Lfunc_end118:
	.size	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOSD_EEE9_M_invokeERKSt9_Any_data, .Lfunc_end118-_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOSD_EEE9_M_invokeERKSt9_Any_data
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOSD_EEE10_M_managerERSt9_Any_dataRKSH_St18_Manager_operation,"axG",@progbits,_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOSD_EEE10_M_managerERSt9_Any_dataRKSH_St18_Manager_operation,comdat
	.weak	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOSD_EEE10_M_managerERSt9_Any_dataRKSH_St18_Manager_operation # -- Begin function _ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOSD_EEE10_M_managerERSt9_Any_dataRKSH_St18_Manager_operation
	.p2align	1
	.type	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOSD_EEE10_M_managerERSt9_Any_dataRKSH_St18_Manager_operation,@function
_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOSD_EEE10_M_managerERSt9_Any_dataRKSH_St18_Manager_operation: # @_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOSD_EEE10_M_managerERSt9_Any_dataRKSH_St18_Manager_operation
	.cfi_startproc
# %bb.0:
	li	a3, 2
	beq	a2, a3, .LBB119_4
# %bb.1:
	li	a3, 1
	beq	a2, a3, .LBB119_5
# %bb.2:
	bnez	a2, .LBB119_6
# %bb.3:
	lui	a1, %hi(_ZTINSt13__future_base13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOS7_EE)
	addi	a1, a1, %lo(_ZTINSt13__future_base13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOS7_EE)
	j	.LBB119_5
.LBB119_4:
	lw	a2, 4(a1)
	lw	a1, 0(a1)
	sw	a2, 4(a0)
.LBB119_5:
	sw	a1, 0(a0)
.LBB119_6:
	li	a0, 0
	ret
.Lfunc_end119:
	.size	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOSD_EEE10_M_managerERSt9_Any_dataRKSH_St18_Manager_operation, .Lfunc_end119-_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOSD_EEE10_M_managerERSt9_Any_dataRKSH_St18_Manager_operation
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNKSt14__basic_futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE13_M_get_resultEv,"axG",@progbits,_ZNKSt14__basic_futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE13_M_get_resultEv,comdat
	.weak	_ZNKSt14__basic_futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE13_M_get_resultEv # -- Begin function _ZNKSt14__basic_futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE13_M_get_resultEv
	.p2align	1
	.type	_ZNKSt14__basic_futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE13_M_get_resultEv,@function
_ZNKSt14__basic_futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE13_M_get_resultEv: # @_ZNKSt14__basic_futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE13_M_get_resultEv
.Lfunc_begin42:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception42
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
	beqz	s2, .LBB120_7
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
	beq	a0, s4, .LBB120_5
# %bb.2:
	addi	s1, s2, 8
.LBB120_3:                              # =>This Inner Loop Header: Depth=1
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
	beqz	a0, .LBB120_5
# %bb.4:                                #   in Loop: Header=BB120_3 Depth=1
	and	a0, a1, s0
	bne	a0, s4, .LBB120_3
.LBB120_5:
	lw	a0, 4(s2)
	lw	a1, 4(a0)
	bnez	a1, .LBB120_8
# %bb.6:
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB120_7:
	li	a0, 3
	call	_ZSt20__throw_future_errori
.LBB120_8:
	sw	a1, 4(sp)
	addi	a0, sp, 4
	call	_ZNSt15__exception_ptr13exception_ptr9_M_addrefEv
.Ltmp788:
	addi	a0, sp, 4
	call	_ZSt17rethrow_exceptionNSt15__exception_ptr13exception_ptrE
.Ltmp789:
# %bb.9:
.LBB120_10:
.Ltmp790:
	lw	a1, 4(sp)
	mv	s0, a0
	beqz	a1, .LBB120_12
# %bb.11:
	addi	a0, sp, 4
	call	_ZNSt15__exception_ptr13exception_ptr10_M_releaseEv
.LBB120_12:
	mv	a0, s0
	call	_Unwind_Resume
.Lfunc_end120:
	.size	_ZNKSt14__basic_futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE13_M_get_resultEv, .Lfunc_end120-_ZNKSt14__basic_futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE13_M_get_resultEv
	.cfi_endproc
	.section	.gcc_except_table._ZNKSt14__basic_futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE13_M_get_resultEv,"aG",@progbits,_ZNKSt14__basic_futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE13_M_get_resultEv,comdat
	.p2align	2, 0x0
GCC_except_table120:
.Lexception42:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end42-.Lcst_begin42
.Lcst_begin42:
	.word	.Lfunc_begin42-.Lfunc_begin42   # >> Call Site 1 <<
	.word	.Ltmp788-.Lfunc_begin42         #   Call between .Lfunc_begin42 and .Ltmp788
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp788-.Lfunc_begin42         # >> Call Site 2 <<
	.word	.Ltmp789-.Ltmp788               #   Call between .Ltmp788 and .Ltmp789
	.word	.Ltmp790-.Lfunc_begin42         #     jumps to .Ltmp790
	.byte	0                               #   On action: cleanup
	.word	.Ltmp789-.Lfunc_begin42         # >> Call Site 3 <<
	.word	.Lfunc_end120-.Ltmp789          #   Call between .Ltmp789 and .Lfunc_end120
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end42:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSt14__basic_futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE6_ResetD2Ev,"axG",@progbits,_ZNSt14__basic_futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE6_ResetD2Ev,comdat
	.weak	_ZNSt14__basic_futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE6_ResetD2Ev # -- Begin function _ZNSt14__basic_futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE6_ResetD2Ev
	.p2align	1
	.type	_ZNSt14__basic_futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE6_ResetD2Ev,@function
_ZNSt14__basic_futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE6_ResetD2Ev: # @_ZNSt14__basic_futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE6_ResetD2Ev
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
	beqz	s0, .LBB121_8
# %bb.1:
	lui	a0, %hi(__libc_single_threaded)
	lbu	a0, %lo(__libc_single_threaded)(a0)
	beqz	a0, .LBB121_3
# %bb.2:
	lw	a0, 4(s0)
	addi	a1, a0, -1
	sw	a1, 4(s0)
	li	a1, 1
	beq	a0, a1, .LBB121_4
	j	.LBB121_8
.LBB121_3:
	addi	a0, s0, 4
	li	a1, -1
	amoadd.w.aqrl	a0, a1, (a0)
	li	a1, 1
	bne	a0, a1, .LBB121_8
.LBB121_4:
	lw	a0, 0(s0)
	lw	a1, 8(a0)
	mv	a0, s0
	jalr	a1
	lui	a0, %hi(__libc_single_threaded)
	lbu	a0, %lo(__libc_single_threaded)(a0)
	beqz	a0, .LBB121_7
# %bb.5:
	lw	a0, 8(s0)
	addi	a1, a0, -1
	sw	a1, 8(s0)
	li	a1, 1
	bne	a0, a1, .LBB121_8
.LBB121_6:
	lw	a0, 0(s0)
	lw	a5, 12(a0)
	mv	a0, s0
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	jr	a5
.LBB121_7:
	addi	a0, s0, 8
	li	a1, -1
	amoadd.w.aqrl	a0, a1, (a0)
	li	a1, 1
	beq	a0, a1, .LBB121_6
.LBB121_8:
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.Lfunc_end121:
	.size	_ZNSt14__basic_futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE6_ResetD2Ev, .Lfunc_end121-_ZNSt14__basic_futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE6_ResetD2Ev
	.cfi_endproc
                                        # -- End function
	.text
	.p2align	1                               # -- Begin function _ZStL19__create_task_stateIFiiEZ4mainE3$_4SaIiEESt10shared_ptrINSt13__future_base16_Task_state_baseIT_EEEOT0_RKT1_
	.type	_ZStL19__create_task_stateIFiiEZ4mainE3$_4SaIiEESt10shared_ptrINSt13__future_base16_Task_state_baseIT_EEEOT0_RKT1_,@function
_ZStL19__create_task_stateIFiiEZ4mainE3$_4SaIiEESt10shared_ptrINSt13__future_base16_Task_state_baseIT_EEEOT0_RKT1_: # @"_ZStL19__create_task_stateIFiiEZ4mainE3$_4SaIiEESt10shared_ptrINSt13__future_base16_Task_state_baseIT_EEEOT0_RKT1_"
.Lfunc_begin43:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception43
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
	mv	s3, a0
	li	a0, 40
	call	_Znwj
	mv	s0, a0
	li	a0, 1
	sw	a0, 4(s0)
	sw	a0, 8(s0)
	lui	a0, %hi(_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE+8)
	addi	a0, a0, %lo(_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE+8)
	sw	a0, 0(s0)
	addi	s2, s0, 12
	sw	zero, 16(s0)
	sw	zero, 20(s0)
	sb	zero, 24(s0)
	sw	zero, 28(s0)
	lui	a0, %hi(_ZTVNSt13__future_base16_Task_state_baseIFiiEEE+8)
	addi	a0, a0, %lo(_ZTVNSt13__future_base16_Task_state_baseIFiiEEE+8)
	sw	a0, 12(s0)
.Ltmp791:
	li	a0, 16
	call	_Znwj
.Ltmp792:
# %bb.1:
.Ltmp794:
	mv	s1, a0
	call	_ZNSt13__future_base12_Result_baseC2Ev
.Ltmp795:
# %bb.2:
	lui	a0, %hi(_ZTVNSt13__future_base7_ResultIiEE+8)
	addi	a0, a0, %lo(_ZTVNSt13__future_base7_ResultIiEE+8)
	sw	a0, 0(s1)
	sb	zero, 12(s1)
	sw	s1, 32(s0)
	lui	a0, %hi(_ZTVNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEE+8)
	addi	a0, a0, %lo(_ZTVNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEE+8)
	sw	a0, 12(s0)
	sw	s2, 0(s3)
	sw	s0, 4(s3)
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB122_3:
.Ltmp796:
	call	__clang_call_terminate
.LBB122_4:
.Ltmp793:
	mv	s1, a0
	mv	a0, s2
	call	_ZNSt13__future_base13_State_baseV2D2Ev
	mv	a0, s0
	call	_ZdlPv
	mv	a0, s1
	call	_Unwind_Resume
.Lfunc_end122:
	.size	_ZStL19__create_task_stateIFiiEZ4mainE3$_4SaIiEESt10shared_ptrINSt13__future_base16_Task_state_baseIT_EEEOT0_RKT1_, .Lfunc_end122-_ZStL19__create_task_stateIFiiEZ4mainE3$_4SaIiEESt10shared_ptrINSt13__future_base16_Task_state_baseIT_EEEOT0_RKT1_
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table122:
.Lexception43:
	.byte	255                             # @LPStart Encoding = omit
	.byte	155                             # @TType Encoding = indirect pcrel sdata4
	.uleb128 .Lttbase25-.Lttbaseref25
.Lttbaseref25:
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end43-.Lcst_begin43
.Lcst_begin43:
	.word	.Lfunc_begin43-.Lfunc_begin43   # >> Call Site 1 <<
	.word	.Ltmp791-.Lfunc_begin43         #   Call between .Lfunc_begin43 and .Ltmp791
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp791-.Lfunc_begin43         # >> Call Site 2 <<
	.word	.Ltmp792-.Ltmp791               #   Call between .Ltmp791 and .Ltmp792
	.word	.Ltmp793-.Lfunc_begin43         #     jumps to .Ltmp793
	.byte	0                               #   On action: cleanup
	.word	.Ltmp794-.Lfunc_begin43         # >> Call Site 3 <<
	.word	.Ltmp795-.Ltmp794               #   Call between .Ltmp794 and .Ltmp795
	.word	.Ltmp796-.Lfunc_begin43         #     jumps to .Ltmp796
	.byte	1                               #   On action: 1
	.word	.Ltmp795-.Lfunc_begin43         # >> Call Site 4 <<
	.word	.Lfunc_end122-.Ltmp795          #   Call between .Ltmp795 and .Lfunc_end122
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end43:
	.byte	1                               # >> Action Record 1 <<
                                        #   Catch TypeInfo 1
	.byte	0                               #   No further actions
	.p2align	2, 0x0
                                        # >> Catch TypeInfos <<
	.word	0                               # TypeInfo 1
.Lttbase25:
	.p2align	2, 0x0
                                        # -- End function
	.text
	.p2align	1                               # -- Begin function _ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EED2Ev
	.type	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EED2Ev,@function
_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EED2Ev: # @"_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EED2Ev"
# %bb.0:
	ret
.Lfunc_end123:
	.size	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EED2Ev, .Lfunc_end123-_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EED2Ev
                                        # -- End function
	.p2align	1                               # -- Begin function _ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EED0Ev
	.type	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EED0Ev,@function
_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EED0Ev: # @"_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EED0Ev"
# %bb.0:
	tail	_ZdlPv
.Lfunc_end124:
	.size	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EED0Ev, .Lfunc_end124-_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EED0Ev
                                        # -- End function
	.p2align	1                               # -- Begin function _ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv
	.type	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv,@function
_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv: # @"_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv"
.Lfunc_begin44:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception44
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	mv	s0, a0
	lw	a0, 32(a0)
	lui	a1, %hi(_ZTVNSt13__future_base16_Task_state_baseIFiiEEE+8)
	addi	a1, a1, %lo(_ZTVNSt13__future_base16_Task_state_baseIFiiEEE+8)
	sw	a1, 12(s0)
	beqz	a0, .LBB125_2
# %bb.1:
	lw	a1, 0(a0)
	lw	a1, 0(a1)
.Ltmp797:
	jalr	a1
.Ltmp798:
.LBB125_2:
	lw	a0, 16(s0)
	sw	zero, 32(s0)
	lui	a1, %hi(_ZTVNSt13__future_base13_State_baseV2E+8)
	addi	a1, a1, %lo(_ZTVNSt13__future_base13_State_baseV2E+8)
	sw	a1, 12(s0)
	beqz	a0, .LBB125_4
# %bb.3:
	lw	a1, 0(a0)
	lw	a1, 0(a1)
.Ltmp800:
	jalr	a1
.Ltmp801:
.LBB125_4:
	sw	zero, 16(s0)
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.LBB125_5:
.Ltmp802:
	call	__clang_call_terminate
.LBB125_6:
.Ltmp799:
	call	__clang_call_terminate
.Lfunc_end125:
	.size	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv, .Lfunc_end125-_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table125:
.Lexception44:
	.byte	255                             # @LPStart Encoding = omit
	.byte	155                             # @TType Encoding = indirect pcrel sdata4
	.uleb128 .Lttbase26-.Lttbaseref26
.Lttbaseref26:
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end44-.Lcst_begin44
.Lcst_begin44:
	.word	.Ltmp797-.Lfunc_begin44         # >> Call Site 1 <<
	.word	.Ltmp798-.Ltmp797               #   Call between .Ltmp797 and .Ltmp798
	.word	.Ltmp799-.Lfunc_begin44         #     jumps to .Ltmp799
	.byte	1                               #   On action: 1
	.word	.Ltmp800-.Lfunc_begin44         # >> Call Site 2 <<
	.word	.Ltmp801-.Ltmp800               #   Call between .Ltmp800 and .Ltmp801
	.word	.Ltmp802-.Lfunc_begin44         #     jumps to .Ltmp802
	.byte	1                               #   On action: 1
.Lcst_end44:
	.byte	1                               # >> Action Record 1 <<
                                        #   Catch TypeInfo 1
	.byte	0                               #   No further actions
	.p2align	2, 0x0
                                        # >> Catch TypeInfos <<
	.word	0                               # TypeInfo 1
.Lttbase26:
	.p2align	2, 0x0
                                        # -- End function
	.text
	.p2align	1                               # -- Begin function _ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv
	.type	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv,@function
_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv: # @"_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv"
	.cfi_startproc
# %bb.0:
	tail	_ZdlPv
.Lfunc_end126:
	.size	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv, .Lfunc_end126-_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv
	.cfi_endproc
                                        # -- End function
	.p2align	1                               # -- Begin function _ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info
	.type	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info,@function
_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info: # @"_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info"
# %bb.0:
	lui	a2, %hi(_ZZNSt19_Sp_make_shared_tag5_S_tiEvE5__tag)
	addi	a2, a2, %lo(_ZZNSt19_Sp_make_shared_tag5_S_tiEvE5__tag)
	addi	a0, a0, 12
	beq	a1, a2, .LBB127_5
# %bb.1:
	lw	a2, 4(a1)
	lui	a1, %hi(_ZTSSt19_Sp_make_shared_tag)
	addi	a1, a1, %lo(_ZTSSt19_Sp_make_shared_tag)
	beq	a2, a1, .LBB127_5
# %bb.2:
	lbu	a1, 0(a2)
	li	a3, 42
	beq	a1, a3, .LBB127_4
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
	beqz	a1, .LBB127_5
.LBB127_4:
	li	a0, 0
.LBB127_5:
	ret
.Lfunc_end127:
	.size	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info, .Lfunc_end127-_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info
                                        # -- End function
	.p2align	1                               # -- Begin function _ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEED2Ev
	.type	_ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEED2Ev,@function
_ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEED2Ev: # @"_ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEED2Ev"
.Lfunc_begin45:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception45
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	mv	s0, a0
	lw	a0, 20(a0)
	lui	a1, %hi(_ZTVNSt13__future_base16_Task_state_baseIFiiEEE+8)
	addi	a1, a1, %lo(_ZTVNSt13__future_base16_Task_state_baseIFiiEEE+8)
	sw	a1, 0(s0)
	beqz	a0, .LBB128_2
# %bb.1:
	lw	a1, 0(a0)
	lw	a1, 0(a1)
.Ltmp803:
	jalr	a1
.Ltmp804:
.LBB128_2:
	lw	a0, 4(s0)
	sw	zero, 20(s0)
	lui	a1, %hi(_ZTVNSt13__future_base13_State_baseV2E+8)
	addi	a1, a1, %lo(_ZTVNSt13__future_base13_State_baseV2E+8)
	sw	a1, 0(s0)
	beqz	a0, .LBB128_4
# %bb.3:
	lw	a1, 0(a0)
	lw	a1, 0(a1)
.Ltmp806:
	jalr	a1
.Ltmp807:
.LBB128_4:
	sw	zero, 4(s0)
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.LBB128_5:
.Ltmp808:
	call	__clang_call_terminate
.LBB128_6:
.Ltmp805:
	call	__clang_call_terminate
.Lfunc_end128:
	.size	_ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEED2Ev, .Lfunc_end128-_ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEED2Ev
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table128:
.Lexception45:
	.byte	255                             # @LPStart Encoding = omit
	.byte	155                             # @TType Encoding = indirect pcrel sdata4
	.uleb128 .Lttbase27-.Lttbaseref27
.Lttbaseref27:
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end45-.Lcst_begin45
.Lcst_begin45:
	.word	.Ltmp803-.Lfunc_begin45         # >> Call Site 1 <<
	.word	.Ltmp804-.Ltmp803               #   Call between .Ltmp803 and .Ltmp804
	.word	.Ltmp805-.Lfunc_begin45         #     jumps to .Ltmp805
	.byte	1                               #   On action: 1
	.word	.Ltmp806-.Lfunc_begin45         # >> Call Site 2 <<
	.word	.Ltmp807-.Ltmp806               #   Call between .Ltmp806 and .Ltmp807
	.word	.Ltmp808-.Lfunc_begin45         #     jumps to .Ltmp808
	.byte	1                               #   On action: 1
.Lcst_end45:
	.byte	1                               # >> Action Record 1 <<
                                        #   Catch TypeInfo 1
	.byte	0                               #   No further actions
	.p2align	2, 0x0
                                        # >> Catch TypeInfos <<
	.word	0                               # TypeInfo 1
.Lttbase27:
	.p2align	2, 0x0
                                        # -- End function
	.text
	.p2align	1                               # -- Begin function _ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEED0Ev
	.type	_ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEED0Ev,@function
_ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEED0Ev: # @"_ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEED0Ev"
.Lfunc_begin46:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception46
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	mv	s0, a0
	lw	a0, 20(a0)
	lui	a1, %hi(_ZTVNSt13__future_base16_Task_state_baseIFiiEEE+8)
	addi	a1, a1, %lo(_ZTVNSt13__future_base16_Task_state_baseIFiiEEE+8)
	sw	a1, 0(s0)
	beqz	a0, .LBB129_2
# %bb.1:
	lw	a1, 0(a0)
	lw	a1, 0(a1)
.Ltmp809:
	jalr	a1
.Ltmp810:
.LBB129_2:
	lw	a0, 4(s0)
	sw	zero, 20(s0)
	lui	a1, %hi(_ZTVNSt13__future_base13_State_baseV2E+8)
	addi	a1, a1, %lo(_ZTVNSt13__future_base13_State_baseV2E+8)
	sw	a1, 0(s0)
	beqz	a0, .LBB129_4
# %bb.3:
	lw	a1, 0(a0)
	lw	a1, 0(a1)
.Ltmp812:
	jalr	a1
.Ltmp813:
.LBB129_4:
	mv	a0, s0
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	tail	_ZdlPv
.LBB129_5:
.Ltmp814:
	call	__clang_call_terminate
.LBB129_6:
.Ltmp811:
	call	__clang_call_terminate
.Lfunc_end129:
	.size	_ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEED0Ev, .Lfunc_end129-_ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEED0Ev
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table129:
.Lexception46:
	.byte	255                             # @LPStart Encoding = omit
	.byte	155                             # @TType Encoding = indirect pcrel sdata4
	.uleb128 .Lttbase28-.Lttbaseref28
.Lttbaseref28:
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end46-.Lcst_begin46
.Lcst_begin46:
	.word	.Ltmp809-.Lfunc_begin46         # >> Call Site 1 <<
	.word	.Ltmp810-.Ltmp809               #   Call between .Ltmp809 and .Ltmp810
	.word	.Ltmp811-.Lfunc_begin46         #     jumps to .Ltmp811
	.byte	1                               #   On action: 1
	.word	.Ltmp812-.Lfunc_begin46         # >> Call Site 2 <<
	.word	.Ltmp813-.Ltmp812               #   Call between .Ltmp812 and .Ltmp813
	.word	.Ltmp814-.Lfunc_begin46         #     jumps to .Ltmp814
	.byte	1                               #   On action: 1
.Lcst_end46:
	.byte	1                               # >> Action Record 1 <<
                                        #   Catch TypeInfo 1
	.byte	0                               #   No further actions
	.p2align	2, 0x0
                                        # >> Catch TypeInfos <<
	.word	0                               # TypeInfo 1
.Lttbase28:
	.p2align	2, 0x0
                                        # -- End function
	.text
	.p2align	1                               # -- Begin function _ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOi
	.type	_ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOi,@function
_ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOi: # @"_ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOi"
.Lfunc_begin47:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception47
# %bb.0:
	addi	sp, sp, -32
	.cfi_def_cfa_offset 32
	sw	ra, 28(sp)                      # 4-byte Folded Spill
	sw	s0, 24(sp)                      # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	sw	a0, 16(sp)
	sw	a1, 20(sp)
	addi	a1, a0, 20
	addi	a2, sp, 16
	sw	a2, 4(sp)
	sw	a1, 0(sp)
	lui	a1, %hi(_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_EZNS1_11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOiEUlvE_iEEE9_M_invokeERKSt9_Any_data)
	addi	a1, a1, %lo(_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_EZNS1_11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOiEUlvE_iEEE9_M_invokeERKSt9_Any_data)
	sw	a1, 12(sp)
	lui	a1, %hi(_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_EZNS1_11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOiEUlvE_iEEE10_M_managerERSt9_Any_dataRKSJ_St18_Manager_operation)
	addi	a1, a1, %lo(_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_EZNS1_11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOiEUlvE_iEEE10_M_managerERSt9_Any_dataRKSJ_St18_Manager_operation)
	sw	a1, 8(sp)
.Ltmp815:
	mv	a1, sp
	li	a2, 0
	call	_ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb
.Ltmp816:
# %bb.1:
	lw	a3, 8(sp)
	beqz	a3, .LBB130_3
# %bb.2:
.Ltmp821:
	mv	a0, sp
	mv	a1, sp
	li	a2, 3
	jalr	a3
.Ltmp822:
.LBB130_3:
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB130_4:
.Ltmp823:
	call	__clang_call_terminate
.LBB130_5:
.Ltmp817:
	lw	a3, 8(sp)
	mv	s0, a0
	beqz	a3, .LBB130_7
# %bb.6:
.Ltmp818:
	mv	a0, sp
	mv	a1, sp
	li	a2, 3
	jalr	a3
.Ltmp819:
.LBB130_7:
	mv	a0, s0
	call	_Unwind_Resume
.LBB130_8:
.Ltmp820:
	call	__clang_call_terminate
.Lfunc_end130:
	.size	_ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOi, .Lfunc_end130-_ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOi
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table130:
.Lexception47:
	.byte	255                             # @LPStart Encoding = omit
	.byte	155                             # @TType Encoding = indirect pcrel sdata4
	.uleb128 .Lttbase29-.Lttbaseref29
.Lttbaseref29:
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end47-.Lcst_begin47
.Lcst_begin47:
	.word	.Ltmp815-.Lfunc_begin47         # >> Call Site 1 <<
	.word	.Ltmp816-.Ltmp815               #   Call between .Ltmp815 and .Ltmp816
	.word	.Ltmp817-.Lfunc_begin47         #     jumps to .Ltmp817
	.byte	0                               #   On action: cleanup
	.word	.Ltmp821-.Lfunc_begin47         # >> Call Site 2 <<
	.word	.Ltmp822-.Ltmp821               #   Call between .Ltmp821 and .Ltmp822
	.word	.Ltmp823-.Lfunc_begin47         #     jumps to .Ltmp823
	.byte	1                               #   On action: 1
	.word	.Ltmp818-.Lfunc_begin47         # >> Call Site 3 <<
	.word	.Ltmp819-.Ltmp818               #   Call between .Ltmp818 and .Ltmp819
	.word	.Ltmp820-.Lfunc_begin47         #     jumps to .Ltmp820
	.byte	1                               #   On action: 1
	.word	.Ltmp819-.Lfunc_begin47         # >> Call Site 4 <<
	.word	.Lfunc_end130-.Ltmp819          #   Call between .Ltmp819 and .Lfunc_end130
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end47:
	.byte	1                               # >> Action Record 1 <<
                                        #   Catch TypeInfo 1
	.byte	0                               #   No further actions
	.p2align	2, 0x0
                                        # >> Catch TypeInfos <<
	.word	0                               # TypeInfo 1
.Lttbase29:
	.p2align	2, 0x0
                                        # -- End function
	.text
	.p2align	1                               # -- Begin function _ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS_13_State_baseV2EE
	.type	_ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS_13_State_baseV2EE,@function
_ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS_13_State_baseV2EE: # @"_ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS_13_State_baseV2EE"
.Lfunc_begin48:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception48
# %bb.0:
	addi	sp, sp, -48
	.cfi_def_cfa_offset 48
	sw	ra, 44(sp)                      # 4-byte Folded Spill
	sw	s0, 40(sp)                      # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	sw	a1, 36(sp)
	addi	a1, a0, 20
	addi	a3, sp, 32
	sw	a3, 20(sp)
	sw	a1, 16(sp)
	lui	a1, %hi(_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_EZNS1_11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS1_13_State_baseV2EEEUlvE_iEEE9_M_invokeERKSt9_Any_data)
	addi	a1, a1, %lo(_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_EZNS1_11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS1_13_State_baseV2EEEUlvE_iEEE9_M_invokeERKSt9_Any_data)
	sw	a1, 28(sp)
	lui	a1, %hi(_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_EZNS1_11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS1_13_State_baseV2EEEUlvE_iEEE10_M_managerERSt9_Any_dataRKSM_St18_Manager_operation)
	addi	a1, a1, %lo(_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_EZNS1_11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS1_13_State_baseV2EEEUlvE_iEEE10_M_managerERSt9_Any_dataRKSM_St18_Manager_operation)
	lw	a3, 0(a2)
	lw	a4, 4(a2)
	sw	a1, 24(sp)
	sw	a0, 32(sp)
	sw	a3, 8(sp)
	sw	a4, 12(sp)
	sw	zero, 4(a2)
	sw	zero, 0(a2)
.Ltmp824:
	addi	a1, sp, 16
	addi	a2, sp, 8
	call	_ZNSt13__future_base13_State_baseV221_M_set_delayed_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEESt8weak_ptrIS0_E
.Ltmp825:
# %bb.1:
	lw	a0, 12(sp)
	beqz	a0, .LBB131_5
# %bb.2:
	lui	a1, %hi(__libc_single_threaded)
	lbu	a1, %lo(__libc_single_threaded)(a1)
	beqz	a1, .LBB131_8
# %bb.3:
	lw	a1, 8(a0)
	addi	a2, a1, -1
	sw	a2, 8(a0)
	li	a2, 1
	bne	a1, a2, .LBB131_5
.LBB131_4:
	lw	a1, 0(a0)
	lw	a1, 12(a1)
	jalr	a1
.LBB131_5:
	lw	a3, 24(sp)
	beqz	a3, .LBB131_7
# %bb.6:
.Ltmp830:
	addi	a0, sp, 16
	addi	a1, sp, 16
	li	a2, 3
	jalr	a3
.Ltmp831:
.LBB131_7:
	lw	ra, 44(sp)                      # 4-byte Folded Reload
	lw	s0, 40(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 48
	ret
.LBB131_8:
	addi	a1, a0, 8
	li	a2, -1
	amoadd.w.aqrl	a1, a2, (a1)
	li	a2, 1
	beq	a1, a2, .LBB131_4
	j	.LBB131_5
.LBB131_9:
.Ltmp832:
	call	__clang_call_terminate
.LBB131_10:
.Ltmp826:
	lw	a1, 12(sp)
	mv	s0, a0
	beqz	a1, .LBB131_16
# %bb.11:
	lui	a0, %hi(__libc_single_threaded)
	lbu	a0, %lo(__libc_single_threaded)(a0)
	bnez	a0, .LBB131_13
# %bb.12:
	addi	a0, a1, 8
	li	a2, -1
	amoadd.w.aqrl	a0, a2, (a0)
	j	.LBB131_14
.LBB131_13:
	lw	a0, 8(a1)
	addi	a2, a0, -1
	sw	a2, 8(a1)
.LBB131_14:
	li	a2, 1
	bne	a0, a2, .LBB131_16
# %bb.15:
	lw	a0, 0(a1)
	lw	a2, 12(a0)
	mv	a0, a1
	jalr	a2
.LBB131_16:
	lw	a3, 24(sp)
	beqz	a3, .LBB131_18
# %bb.17:
.Ltmp827:
	addi	a0, sp, 16
	addi	a1, sp, 16
	li	a2, 3
	jalr	a3
.Ltmp828:
.LBB131_18:
	mv	a0, s0
	call	_Unwind_Resume
.LBB131_19:
.Ltmp829:
	call	__clang_call_terminate
.Lfunc_end131:
	.size	_ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS_13_State_baseV2EE, .Lfunc_end131-_ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS_13_State_baseV2EE
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table131:
.Lexception48:
	.byte	255                             # @LPStart Encoding = omit
	.byte	155                             # @TType Encoding = indirect pcrel sdata4
	.uleb128 .Lttbase30-.Lttbaseref30
.Lttbaseref30:
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end48-.Lcst_begin48
.Lcst_begin48:
	.word	.Ltmp824-.Lfunc_begin48         # >> Call Site 1 <<
	.word	.Ltmp825-.Ltmp824               #   Call between .Ltmp824 and .Ltmp825
	.word	.Ltmp826-.Lfunc_begin48         #     jumps to .Ltmp826
	.byte	0                               #   On action: cleanup
	.word	.Ltmp825-.Lfunc_begin48         # >> Call Site 2 <<
	.word	.Ltmp830-.Ltmp825               #   Call between .Ltmp825 and .Ltmp830
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp830-.Lfunc_begin48         # >> Call Site 3 <<
	.word	.Ltmp831-.Ltmp830               #   Call between .Ltmp830 and .Ltmp831
	.word	.Ltmp832-.Lfunc_begin48         #     jumps to .Ltmp832
	.byte	1                               #   On action: 1
	.word	.Ltmp831-.Lfunc_begin48         # >> Call Site 4 <<
	.word	.Ltmp827-.Ltmp831               #   Call between .Ltmp831 and .Ltmp827
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp827-.Lfunc_begin48         # >> Call Site 5 <<
	.word	.Ltmp828-.Ltmp827               #   Call between .Ltmp827 and .Ltmp828
	.word	.Ltmp829-.Lfunc_begin48         #     jumps to .Ltmp829
	.byte	1                               #   On action: 1
	.word	.Ltmp828-.Lfunc_begin48         # >> Call Site 6 <<
	.word	.Lfunc_end131-.Ltmp828          #   Call between .Ltmp828 and .Lfunc_end131
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end48:
	.byte	1                               # >> Action Record 1 <<
                                        #   Catch TypeInfo 1
	.byte	0                               #   No further actions
	.p2align	2, 0x0
                                        # >> Catch TypeInfos <<
	.word	0                               # TypeInfo 1
.Lttbase30:
	.p2align	2, 0x0
                                        # -- End function
	.text
	.p2align	1                               # -- Begin function _ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEE8_M_resetEv
	.type	_ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEE8_M_resetEv,@function
_ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEE8_M_resetEv: # @"_ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEE8_M_resetEv"
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	.cfi_offset ra, -4
	call	_ZStL19__create_task_stateIFiiEZ4mainE3$_4SaIiEESt10shared_ptrINSt13__future_base16_Task_state_baseIT_EEEOT0_RKT1_
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.Lfunc_end132:
	.size	_ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEE8_M_resetEv, .Lfunc_end132-_ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEE8_M_resetEv
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSt13__future_base16_Task_state_baseIFiiEED2Ev,"axG",@progbits,_ZNSt13__future_base16_Task_state_baseIFiiEED2Ev,comdat
	.weak	_ZNSt13__future_base16_Task_state_baseIFiiEED2Ev # -- Begin function _ZNSt13__future_base16_Task_state_baseIFiiEED2Ev
	.p2align	1
	.type	_ZNSt13__future_base16_Task_state_baseIFiiEED2Ev,@function
_ZNSt13__future_base16_Task_state_baseIFiiEED2Ev: # @_ZNSt13__future_base16_Task_state_baseIFiiEED2Ev
.Lfunc_begin49:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception49
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	mv	s0, a0
	lw	a0, 20(a0)
	lui	a1, %hi(_ZTVNSt13__future_base16_Task_state_baseIFiiEEE+8)
	addi	a1, a1, %lo(_ZTVNSt13__future_base16_Task_state_baseIFiiEEE+8)
	sw	a1, 0(s0)
	beqz	a0, .LBB133_2
# %bb.1:
	lw	a1, 0(a0)
	lw	a1, 0(a1)
.Ltmp833:
	jalr	a1
.Ltmp834:
.LBB133_2:
	lw	a0, 4(s0)
	sw	zero, 20(s0)
	lui	a1, %hi(_ZTVNSt13__future_base13_State_baseV2E+8)
	addi	a1, a1, %lo(_ZTVNSt13__future_base13_State_baseV2E+8)
	sw	a1, 0(s0)
	beqz	a0, .LBB133_4
# %bb.3:
	lw	a1, 0(a0)
	lw	a1, 0(a1)
.Ltmp836:
	jalr	a1
.Ltmp837:
.LBB133_4:
	sw	zero, 4(s0)
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.LBB133_5:
.Ltmp838:
	call	__clang_call_terminate
.LBB133_6:
.Ltmp835:
	call	__clang_call_terminate
.Lfunc_end133:
	.size	_ZNSt13__future_base16_Task_state_baseIFiiEED2Ev, .Lfunc_end133-_ZNSt13__future_base16_Task_state_baseIFiiEED2Ev
	.cfi_endproc
	.section	.gcc_except_table._ZNSt13__future_base16_Task_state_baseIFiiEED2Ev,"aG",@progbits,_ZNSt13__future_base16_Task_state_baseIFiiEED2Ev,comdat
	.p2align	2, 0x0
GCC_except_table133:
.Lexception49:
	.byte	255                             # @LPStart Encoding = omit
	.byte	155                             # @TType Encoding = indirect pcrel sdata4
	.uleb128 .Lttbase31-.Lttbaseref31
.Lttbaseref31:
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end49-.Lcst_begin49
.Lcst_begin49:
	.word	.Ltmp833-.Lfunc_begin49         # >> Call Site 1 <<
	.word	.Ltmp834-.Ltmp833               #   Call between .Ltmp833 and .Ltmp834
	.word	.Ltmp835-.Lfunc_begin49         #     jumps to .Ltmp835
	.byte	1                               #   On action: 1
	.word	.Ltmp836-.Lfunc_begin49         # >> Call Site 2 <<
	.word	.Ltmp837-.Ltmp836               #   Call between .Ltmp836 and .Ltmp837
	.word	.Ltmp838-.Lfunc_begin49         #     jumps to .Ltmp838
	.byte	1                               #   On action: 1
.Lcst_end49:
	.byte	1                               # >> Action Record 1 <<
                                        #   Catch TypeInfo 1
	.byte	0                               #   No further actions
	.p2align	2, 0x0
                                        # >> Catch TypeInfos <<
	.word	0                               # TypeInfo 1
.Lttbase31:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSt13__future_base16_Task_state_baseIFiiEED0Ev,"axG",@progbits,_ZNSt13__future_base16_Task_state_baseIFiiEED0Ev,comdat
	.weak	_ZNSt13__future_base16_Task_state_baseIFiiEED0Ev # -- Begin function _ZNSt13__future_base16_Task_state_baseIFiiEED0Ev
	.p2align	1
	.type	_ZNSt13__future_base16_Task_state_baseIFiiEED0Ev,@function
_ZNSt13__future_base16_Task_state_baseIFiiEED0Ev: # @_ZNSt13__future_base16_Task_state_baseIFiiEED0Ev
# %bb.0:
	unimp
.Lfunc_end134:
	.size	_ZNSt13__future_base16_Task_state_baseIFiiEED0Ev, .Lfunc_end134-_ZNSt13__future_base16_Task_state_baseIFiiEED0Ev
                                        # -- End function
	.text
	.p2align	1                               # -- Begin function _ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_EZNS1_11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOiEUlvE_iEEE9_M_invokeERKSt9_Any_data
	.type	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_EZNS1_11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOiEUlvE_iEEE9_M_invokeERKSt9_Any_data,@function
_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_EZNS1_11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOiEUlvE_iEEE9_M_invokeERKSt9_Any_data: # @"_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_EZNS1_11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOiEUlvE_iEEE9_M_invokeERKSt9_Any_data"
	.cfi_startproc
# %bb.0:
	lw	a2, 4(a1)
	lw	a2, 4(a2)
	lw	a1, 0(a1)
	lw	a2, 0(a2)
	lw	a3, 0(a1)
	addi	a2, a2, 1
	sw	a2, 8(a3)
	li	a2, 1
	sb	a2, 12(a3)
	sw	zero, 0(a1)
	sw	a3, 0(a0)
	ret
.Lfunc_end135:
	.size	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_EZNS1_11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOiEUlvE_iEEE9_M_invokeERKSt9_Any_data, .Lfunc_end135-_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_EZNS1_11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOiEUlvE_iEEE9_M_invokeERKSt9_Any_data
	.cfi_endproc
                                        # -- End function
	.p2align	1                               # -- Begin function _ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_EZNS1_11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOiEUlvE_iEEE10_M_managerERSt9_Any_dataRKSJ_St18_Manager_operation
	.type	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_EZNS1_11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOiEUlvE_iEEE10_M_managerERSt9_Any_dataRKSJ_St18_Manager_operation,@function
_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_EZNS1_11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOiEUlvE_iEEE10_M_managerERSt9_Any_dataRKSJ_St18_Manager_operation: # @"_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_EZNS1_11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOiEUlvE_iEEE10_M_managerERSt9_Any_dataRKSJ_St18_Manager_operation"
	.cfi_startproc
# %bb.0:
	li	a3, 2
	beq	a2, a3, .LBB136_4
# %bb.1:
	li	a3, 1
	beq	a2, a3, .LBB136_5
# %bb.2:
	bnez	a2, .LBB136_6
# %bb.3:
	lui	a1, %hi(_ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEEZNS_11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOiEUlvE_iEE)
	addi	a1, a1, %lo(_ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEEZNS_11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOiEUlvE_iEE)
	j	.LBB136_5
.LBB136_4:
	lw	a2, 4(a1)
	lw	a1, 0(a1)
	sw	a2, 4(a0)
.LBB136_5:
	sw	a1, 0(a0)
.LBB136_6:
	li	a0, 0
	ret
.Lfunc_end136:
	.size	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_EZNS1_11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOiEUlvE_iEEE10_M_managerERSt9_Any_dataRKSJ_St18_Manager_operation, .Lfunc_end136-_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_EZNS1_11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOiEUlvE_iEEE10_M_managerERSt9_Any_dataRKSJ_St18_Manager_operation
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSt13__future_base13_State_baseV221_M_set_delayed_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEESt8weak_ptrIS0_E,"axG",@progbits,_ZNSt13__future_base13_State_baseV221_M_set_delayed_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEESt8weak_ptrIS0_E,comdat
	.weak	_ZNSt13__future_base13_State_baseV221_M_set_delayed_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEESt8weak_ptrIS0_E # -- Begin function _ZNSt13__future_base13_State_baseV221_M_set_delayed_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEESt8weak_ptrIS0_E
	.p2align	1
	.type	_ZNSt13__future_base13_State_baseV221_M_set_delayed_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEESt8weak_ptrIS0_E,@function
_ZNSt13__future_base13_State_baseV221_M_set_delayed_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEESt8weak_ptrIS0_E: # @_ZNSt13__future_base13_State_baseV221_M_set_delayed_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEESt8weak_ptrIS0_E
.Lfunc_begin50:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception50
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
.Ltmp839:
	lui	a1, %hi(__once_proxy)
	addi	a1, a1, %lo(__once_proxy)
	call	pthread_once
.Ltmp840:
# %bb.1:
	bnez	a0, .LBB137_10
# %bb.2:
	lbu	a0, 27(sp)
	sw	zero, 0(s2)
	sw	zero, 0(s0)
	beqz	a0, .LBB137_12
# %bb.3:
	lw	a1, 0(s3)
	lw	a2, 4(s3)
	lw	a0, 12(s1)
	sw	zero, 4(s3)
	sw	zero, 0(s3)
	sw	a1, 8(s1)
	sw	a2, 12(s1)
	beqz	a0, .LBB137_7
# %bb.4:
	lui	a1, %hi(__libc_single_threaded)
	lbu	a1, %lo(__libc_single_threaded)(a1)
	beqz	a1, .LBB137_9
# %bb.5:
	lw	a1, 8(a0)
	addi	a2, a1, -1
	sw	a2, 8(a0)
	li	a2, 1
	bne	a1, a2, .LBB137_7
.LBB137_6:
	lw	a1, 0(a0)
	lw	a1, 12(a1)
	jalr	a1
.LBB137_7:
	lw	a0, 20(sp)
.Ltmp844:
	call	_ZNSt13__future_base13_State_baseV211_Make_ready6_M_setEv
.Ltmp845:
# %bb.8:
	lw	ra, 60(sp)                      # 4-byte Folded Reload
	lw	s0, 56(sp)                      # 4-byte Folded Reload
	lw	s1, 52(sp)                      # 4-byte Folded Reload
	lw	s2, 48(sp)                      # 4-byte Folded Reload
	lw	s3, 44(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 64
	ret
.LBB137_9:
	addi	a1, a0, 8
	li	a2, -1
	amoadd.w.aqrl	a1, a2, (a1)
	li	a2, 1
	beq	a1, a2, .LBB137_6
	j	.LBB137_7
.LBB137_10:
.Ltmp841:
	call	_ZSt20__throw_system_errori
.Ltmp842:
# %bb.11:
.LBB137_12:
.Ltmp846:
	li	a0, 2
	call	_ZSt20__throw_future_errori
.Ltmp847:
# %bb.13:
.LBB137_14:
.Ltmp848:
	mv	s1, a0
	j	.LBB137_16
.LBB137_15:
.Ltmp843:
	mv	s1, a0
	sw	zero, 0(s2)
	sw	zero, 0(s0)
.LBB137_16:
	addi	a0, sp, 20
	call	_ZNSt10unique_ptrINSt13__future_base13_State_baseV211_Make_readyESt14default_deleteIS2_EED2Ev
	mv	a0, s1
	call	_Unwind_Resume
.Lfunc_end137:
	.size	_ZNSt13__future_base13_State_baseV221_M_set_delayed_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEESt8weak_ptrIS0_E, .Lfunc_end137-_ZNSt13__future_base13_State_baseV221_M_set_delayed_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEESt8weak_ptrIS0_E
	.cfi_endproc
	.section	.gcc_except_table._ZNSt13__future_base13_State_baseV221_M_set_delayed_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEESt8weak_ptrIS0_E,"aG",@progbits,_ZNSt13__future_base13_State_baseV221_M_set_delayed_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEESt8weak_ptrIS0_E,comdat
	.p2align	2, 0x0
GCC_except_table137:
.Lexception50:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end50-.Lcst_begin50
.Lcst_begin50:
	.word	.Lfunc_begin50-.Lfunc_begin50   # >> Call Site 1 <<
	.word	.Ltmp839-.Lfunc_begin50         #   Call between .Lfunc_begin50 and .Ltmp839
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp839-.Lfunc_begin50         # >> Call Site 2 <<
	.word	.Ltmp840-.Ltmp839               #   Call between .Ltmp839 and .Ltmp840
	.word	.Ltmp843-.Lfunc_begin50         #     jumps to .Ltmp843
	.byte	0                               #   On action: cleanup
	.word	.Ltmp840-.Lfunc_begin50         # >> Call Site 3 <<
	.word	.Ltmp844-.Ltmp840               #   Call between .Ltmp840 and .Ltmp844
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp844-.Lfunc_begin50         # >> Call Site 4 <<
	.word	.Ltmp845-.Ltmp844               #   Call between .Ltmp844 and .Ltmp845
	.word	.Ltmp848-.Lfunc_begin50         #     jumps to .Ltmp848
	.byte	0                               #   On action: cleanup
	.word	.Ltmp841-.Lfunc_begin50         # >> Call Site 5 <<
	.word	.Ltmp842-.Ltmp841               #   Call between .Ltmp841 and .Ltmp842
	.word	.Ltmp843-.Lfunc_begin50         #     jumps to .Ltmp843
	.byte	0                               #   On action: cleanup
	.word	.Ltmp846-.Lfunc_begin50         # >> Call Site 6 <<
	.word	.Ltmp847-.Ltmp846               #   Call between .Ltmp846 and .Ltmp847
	.word	.Ltmp848-.Lfunc_begin50         #     jumps to .Ltmp848
	.byte	0                               #   On action: cleanup
	.word	.Ltmp847-.Lfunc_begin50         # >> Call Site 7 <<
	.word	.Lfunc_end137-.Ltmp847          #   Call between .Ltmp847 and .Lfunc_end137
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end50:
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
	beqz	a0, .LBB138_6
# %bb.1:
	lw	a1, 12(a0)
	beqz	a1, .LBB138_5
# %bb.2:
	lui	a2, %hi(__libc_single_threaded)
	lbu	a2, %lo(__libc_single_threaded)(a2)
	beqz	a2, .LBB138_7
# %bb.3:
	lw	a2, 8(a1)
	addi	a3, a2, -1
	sw	a3, 8(a1)
	li	a3, 1
	bne	a2, a3, .LBB138_5
.LBB138_4:
	lw	a2, 0(a1)
	lw	a2, 12(a2)
	mv	s1, a0
	mv	a0, a1
	jalr	a2
	mv	a0, s1
.LBB138_5:
	call	_ZdlPv
.LBB138_6:
	sw	zero, 0(s0)
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	lw	s1, 4(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.LBB138_7:
	addi	a2, a1, 8
	li	a3, -1
	amoadd.w.aqrl	a2, a3, (a2)
	li	a3, 1
	beq	a2, a3, .LBB138_4
	j	.LBB138_5
.Lfunc_end138:
	.size	_ZNSt10unique_ptrINSt13__future_base13_State_baseV211_Make_readyESt14default_deleteIS2_EED2Ev, .Lfunc_end138-_ZNSt10unique_ptrINSt13__future_base13_State_baseV211_Make_readyESt14default_deleteIS2_EED2Ev
	.cfi_endproc
                                        # -- End function
	.text
	.p2align	1                               # -- Begin function _ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_EZNS1_11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS1_13_State_baseV2EEEUlvE_iEEE9_M_invokeERKSt9_Any_data
	.type	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_EZNS1_11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS1_13_State_baseV2EEEUlvE_iEEE9_M_invokeERKSt9_Any_data,@function
_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_EZNS1_11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS1_13_State_baseV2EEEUlvE_iEEE9_M_invokeERKSt9_Any_data: # @"_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_EZNS1_11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS1_13_State_baseV2EEEUlvE_iEEE9_M_invokeERKSt9_Any_data"
	.cfi_startproc
# %bb.0:
	lw	a2, 4(a1)
	lw	a2, 4(a2)
	lw	a1, 0(a1)
	lw	a2, 0(a2)
	lw	a3, 0(a1)
	addi	a2, a2, 1
	sw	a2, 8(a3)
	li	a2, 1
	sb	a2, 12(a3)
	sw	zero, 0(a1)
	sw	a3, 0(a0)
	ret
.Lfunc_end139:
	.size	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_EZNS1_11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS1_13_State_baseV2EEEUlvE_iEEE9_M_invokeERKSt9_Any_data, .Lfunc_end139-_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_EZNS1_11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS1_13_State_baseV2EEEUlvE_iEEE9_M_invokeERKSt9_Any_data
	.cfi_endproc
                                        # -- End function
	.p2align	1                               # -- Begin function _ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_EZNS1_11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS1_13_State_baseV2EEEUlvE_iEEE10_M_managerERSt9_Any_dataRKSM_St18_Manager_operation
	.type	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_EZNS1_11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS1_13_State_baseV2EEEUlvE_iEEE10_M_managerERSt9_Any_dataRKSM_St18_Manager_operation,@function
_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_EZNS1_11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS1_13_State_baseV2EEEUlvE_iEEE10_M_managerERSt9_Any_dataRKSM_St18_Manager_operation: # @"_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_EZNS1_11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS1_13_State_baseV2EEEUlvE_iEEE10_M_managerERSt9_Any_dataRKSM_St18_Manager_operation"
	.cfi_startproc
# %bb.0:
	li	a3, 2
	beq	a2, a3, .LBB140_4
# %bb.1:
	li	a3, 1
	beq	a2, a3, .LBB140_5
# %bb.2:
	bnez	a2, .LBB140_6
# %bb.3:
	lui	a1, %hi(_ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEEZNS_11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS_13_State_baseV2EEEUlvE_iEE)
	addi	a1, a1, %lo(_ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEEZNS_11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS_13_State_baseV2EEEUlvE_iEE)
	j	.LBB140_5
.LBB140_4:
	lw	a2, 4(a1)
	lw	a1, 0(a1)
	sw	a2, 4(a0)
.LBB140_5:
	sw	a1, 0(a0)
.LBB140_6:
	li	a0, 0
	ret
.Lfunc_end140:
	.size	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_EZNS1_11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS1_13_State_baseV2EEEUlvE_iEEE10_M_managerERSt9_Any_dataRKSM_St18_Manager_operation, .Lfunc_end140-_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_EZNS1_11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS1_13_State_baseV2EEEUlvE_iEEE10_M_managerERSt9_Any_dataRKSM_St18_Manager_operation
	.cfi_endproc
                                        # -- End function
	.section	.text._ZSt26__atomic_wait_address_bareIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_EvPKiT_,"axG",@progbits,_ZSt26__atomic_wait_address_bareIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_EvPKiT_,comdat
	.weak	_ZSt26__atomic_wait_address_bareIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_EvPKiT_ # -- Begin function _ZSt26__atomic_wait_address_bareIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_EvPKiT_
	.p2align	1
	.type	_ZSt26__atomic_wait_address_bareIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_EvPKiT_,@function
_ZSt26__atomic_wait_address_bareIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_EvPKiT_: # @_ZSt26__atomic_wait_address_bareIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_EvPKiT_
.Lfunc_begin51:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception51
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
	mv	s0, a1
	mv	s1, a0
	addi	a2, sp, 4
	call	_ZNSt8__detail13__waiter_baseINS_13__waiter_poolEE10_S_do_spinIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_NS_21__default_spin_policyEEEbPKiT_RiT0_
	bnez	a0, .LBB141_8
# %bb.1:
	lui	a0, 2304
	addi	s2, a0, 240
	li	s3, 4
	li	s4, 11
	j	.LBB141_3
.LBB141_2:                              #   in Loop: Header=BB141_3 Depth=1
	addi	a2, sp, 4
	mv	a0, s1
	mv	a1, s0
	call	_ZNSt8__detail13__waiter_baseINS_13__waiter_poolEE10_S_do_spinIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_NS_21__default_spin_policyEEEbPKiT_RiT0_
	bnez	a0, .LBB141_8
.LBB141_3:                              # =>This Loop Header: Depth=1
                                        #     Child Loop BB141_12 Depth 2
	lw	a3, 4(sp)
	mv	a0, s2
	mv	a1, s1
	li	a2, 0
	li	a4, 0
	call	syscall
	beqz	a0, .LBB141_6
# %bb.4:                                #   in Loop: Header=BB141_3 Depth=1
	call	__errno_location
	lw	a0, 0(a0)
	beq	a0, s3, .LBB141_6
# %bb.5:                                #   in Loop: Header=BB141_3 Depth=1
	bne	a0, s4, .LBB141_9
.LBB141_6:                              #   in Loop: Header=BB141_3 Depth=1
	lw	a0, 0(s0)
	fence	r, rw
	beqz	a0, .LBB141_2
# %bb.7:                                #   in Loop: Header=BB141_3 Depth=1
	addi	a1, a0, -1
.LBB141_12:                             #   Parent Loop BB141_3 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	lr.w.aq	a2, (s0)
	bne	a2, a0, .LBB141_2
# %bb.13:                               #   in Loop: Header=BB141_12 Depth=2
	sc.w	a3, a1, (s0)
	bnez	a3, .LBB141_12
# %bb.14:
.LBB141_8:
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB141_9:
.Ltmp849:
	call	_ZSt20__throw_system_errori
.Ltmp850:
# %bb.10:
.LBB141_11:
.Ltmp851:
	call	__clang_call_terminate
.Lfunc_end141:
	.size	_ZSt26__atomic_wait_address_bareIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_EvPKiT_, .Lfunc_end141-_ZSt26__atomic_wait_address_bareIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_EvPKiT_
	.cfi_endproc
	.section	.gcc_except_table._ZSt26__atomic_wait_address_bareIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_EvPKiT_,"aG",@progbits,_ZSt26__atomic_wait_address_bareIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_EvPKiT_,comdat
	.p2align	2, 0x0
GCC_except_table141:
.Lexception51:
	.byte	255                             # @LPStart Encoding = omit
	.byte	155                             # @TType Encoding = indirect pcrel sdata4
	.uleb128 .Lttbase32-.Lttbaseref32
.Lttbaseref32:
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end51-.Lcst_begin51
.Lcst_begin51:
	.word	.Ltmp849-.Lfunc_begin51         # >> Call Site 1 <<
	.word	.Ltmp850-.Ltmp849               #   Call between .Ltmp849 and .Ltmp850
	.word	.Ltmp851-.Lfunc_begin51         #     jumps to .Ltmp851
	.byte	1                               #   On action: 1
.Lcst_end51:
	.byte	1                               # >> Action Record 1 <<
                                        #   Catch TypeInfo 1
	.byte	0                               #   No further actions
	.p2align	2, 0x0
                                        # >> Catch TypeInfos <<
	.word	0                               # TypeInfo 1
.Lttbase32:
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
	beqz	a1, .LBB142_2
# %bb.1:
	addi	a0, a1, -1
.LBB142_34:                             # =>This Inner Loop Header: Depth=1
	lr.w.aq	a2, (s0)
	bne	a2, a1, .LBB142_36
# %bb.35:                               #   in Loop: Header=BB142_34 Depth=1
	sc.w	a3, a0, (s0)
	bnez	a3, .LBB142_34
.LBB142_36:
	li	a0, 1
	beq	a2, a1, .LBB142_33
.LBB142_2:
	call	sched_yield
	lw	a1, 0(s0)
	fence	r, rw
	beqz	a1, .LBB142_4
# %bb.3:
	addi	a0, a1, -1
.LBB142_37:                             # =>This Inner Loop Header: Depth=1
	lr.w.aq	a2, (s0)
	bne	a2, a1, .LBB142_39
# %bb.38:                               #   in Loop: Header=BB142_37 Depth=1
	sc.w	a3, a0, (s0)
	bnez	a3, .LBB142_37
.LBB142_39:
	li	a0, 1
	beq	a2, a1, .LBB142_33
.LBB142_4:
	call	sched_yield
	lw	a1, 0(s0)
	fence	r, rw
	beqz	a1, .LBB142_6
# %bb.5:
	addi	a0, a1, -1
.LBB142_40:                             # =>This Inner Loop Header: Depth=1
	lr.w.aq	a2, (s0)
	bne	a2, a1, .LBB142_42
# %bb.41:                               #   in Loop: Header=BB142_40 Depth=1
	sc.w	a3, a0, (s0)
	bnez	a3, .LBB142_40
.LBB142_42:
	li	a0, 1
	beq	a2, a1, .LBB142_33
.LBB142_6:
	call	sched_yield
	lw	a1, 0(s0)
	fence	r, rw
	beqz	a1, .LBB142_8
# %bb.7:
	addi	a0, a1, -1
.LBB142_43:                             # =>This Inner Loop Header: Depth=1
	lr.w.aq	a2, (s0)
	bne	a2, a1, .LBB142_45
# %bb.44:                               #   in Loop: Header=BB142_43 Depth=1
	sc.w	a3, a0, (s0)
	bnez	a3, .LBB142_43
.LBB142_45:
	li	a0, 1
	beq	a2, a1, .LBB142_33
.LBB142_8:
	call	sched_yield
	lw	a1, 0(s0)
	fence	r, rw
	beqz	a1, .LBB142_10
# %bb.9:
	addi	a0, a1, -1
.LBB142_46:                             # =>This Inner Loop Header: Depth=1
	lr.w.aq	a2, (s0)
	bne	a2, a1, .LBB142_48
# %bb.47:                               #   in Loop: Header=BB142_46 Depth=1
	sc.w	a3, a0, (s0)
	bnez	a3, .LBB142_46
.LBB142_48:
	li	a0, 1
	beq	a2, a1, .LBB142_33
.LBB142_10:
	call	sched_yield
	lw	a1, 0(s0)
	fence	r, rw
	beqz	a1, .LBB142_12
# %bb.11:
	addi	a0, a1, -1
.LBB142_49:                             # =>This Inner Loop Header: Depth=1
	lr.w.aq	a2, (s0)
	bne	a2, a1, .LBB142_51
# %bb.50:                               #   in Loop: Header=BB142_49 Depth=1
	sc.w	a3, a0, (s0)
	bnez	a3, .LBB142_49
.LBB142_51:
	li	a0, 1
	beq	a2, a1, .LBB142_33
.LBB142_12:
	call	sched_yield
	lw	a1, 0(s0)
	fence	r, rw
	beqz	a1, .LBB142_14
# %bb.13:
	addi	a0, a1, -1
.LBB142_52:                             # =>This Inner Loop Header: Depth=1
	lr.w.aq	a2, (s0)
	bne	a2, a1, .LBB142_54
# %bb.53:                               #   in Loop: Header=BB142_52 Depth=1
	sc.w	a3, a0, (s0)
	bnez	a3, .LBB142_52
.LBB142_54:
	li	a0, 1
	beq	a2, a1, .LBB142_33
.LBB142_14:
	call	sched_yield
	lw	a1, 0(s0)
	fence	r, rw
	beqz	a1, .LBB142_16
# %bb.15:
	addi	a0, a1, -1
.LBB142_55:                             # =>This Inner Loop Header: Depth=1
	lr.w.aq	a2, (s0)
	bne	a2, a1, .LBB142_57
# %bb.56:                               #   in Loop: Header=BB142_55 Depth=1
	sc.w	a3, a0, (s0)
	bnez	a3, .LBB142_55
.LBB142_57:
	li	a0, 1
	beq	a2, a1, .LBB142_33
.LBB142_16:
	call	sched_yield
	lw	a1, 0(s0)
	fence	r, rw
	beqz	a1, .LBB142_18
# %bb.17:
	addi	a0, a1, -1
.LBB142_58:                             # =>This Inner Loop Header: Depth=1
	lr.w.aq	a2, (s0)
	bne	a2, a1, .LBB142_60
# %bb.59:                               #   in Loop: Header=BB142_58 Depth=1
	sc.w	a3, a0, (s0)
	bnez	a3, .LBB142_58
.LBB142_60:
	li	a0, 1
	beq	a2, a1, .LBB142_33
.LBB142_18:
	call	sched_yield
	lw	a1, 0(s0)
	fence	r, rw
	beqz	a1, .LBB142_20
# %bb.19:
	addi	a0, a1, -1
.LBB142_61:                             # =>This Inner Loop Header: Depth=1
	lr.w.aq	a2, (s0)
	bne	a2, a1, .LBB142_63
# %bb.62:                               #   in Loop: Header=BB142_61 Depth=1
	sc.w	a3, a0, (s0)
	bnez	a3, .LBB142_61
.LBB142_63:
	li	a0, 1
	beq	a2, a1, .LBB142_33
.LBB142_20:
	call	sched_yield
	lw	a1, 0(s0)
	fence	r, rw
	beqz	a1, .LBB142_22
# %bb.21:
	addi	a0, a1, -1
.LBB142_64:                             # =>This Inner Loop Header: Depth=1
	lr.w.aq	a2, (s0)
	bne	a2, a1, .LBB142_66
# %bb.65:                               #   in Loop: Header=BB142_64 Depth=1
	sc.w	a3, a0, (s0)
	bnez	a3, .LBB142_64
.LBB142_66:
	li	a0, 1
	beq	a2, a1, .LBB142_33
.LBB142_22:
	call	sched_yield
	lw	a1, 0(s0)
	fence	r, rw
	beqz	a1, .LBB142_24
# %bb.23:
	addi	a0, a1, -1
.LBB142_67:                             # =>This Inner Loop Header: Depth=1
	lr.w.aq	a2, (s0)
	bne	a2, a1, .LBB142_69
# %bb.68:                               #   in Loop: Header=BB142_67 Depth=1
	sc.w	a3, a0, (s0)
	bnez	a3, .LBB142_67
.LBB142_69:
	li	a0, 1
	beq	a2, a1, .LBB142_33
.LBB142_24:
	call	sched_yield
	lw	a1, 0(s0)
	fence	r, rw
	beqz	a1, .LBB142_26
# %bb.25:
	addi	a0, a1, -1
.LBB142_70:                             # =>This Inner Loop Header: Depth=1
	lr.w.aq	a2, (s0)
	bne	a2, a1, .LBB142_72
# %bb.71:                               #   in Loop: Header=BB142_70 Depth=1
	sc.w	a3, a0, (s0)
	bnez	a3, .LBB142_70
.LBB142_72:
	li	a0, 1
	beq	a2, a1, .LBB142_33
.LBB142_26:
	call	sched_yield
	lw	a1, 0(s0)
	fence	r, rw
	beqz	a1, .LBB142_28
# %bb.27:
	addi	a0, a1, -1
.LBB142_73:                             # =>This Inner Loop Header: Depth=1
	lr.w.aq	a2, (s0)
	bne	a2, a1, .LBB142_75
# %bb.74:                               #   in Loop: Header=BB142_73 Depth=1
	sc.w	a3, a0, (s0)
	bnez	a3, .LBB142_73
.LBB142_75:
	li	a0, 1
	beq	a2, a1, .LBB142_33
.LBB142_28:
	call	sched_yield
	lw	a1, 0(s0)
	fence	r, rw
	beqz	a1, .LBB142_30
# %bb.29:
	addi	a0, a1, -1
.LBB142_76:                             # =>This Inner Loop Header: Depth=1
	lr.w.aq	a2, (s0)
	bne	a2, a1, .LBB142_78
# %bb.77:                               #   in Loop: Header=BB142_76 Depth=1
	sc.w	a3, a0, (s0)
	bnez	a3, .LBB142_76
.LBB142_78:
	li	a0, 1
	beq	a2, a1, .LBB142_33
.LBB142_30:
	call	sched_yield
	lw	a1, 0(s0)
	fence	r, rw
	beqz	a1, .LBB142_32
# %bb.31:
	addi	a0, a1, -1
.LBB142_79:                             # =>This Inner Loop Header: Depth=1
	lr.w.aq	a2, (s0)
	bne	a2, a1, .LBB142_81
# %bb.80:                               #   in Loop: Header=BB142_79 Depth=1
	sc.w	a3, a0, (s0)
	bnez	a3, .LBB142_79
.LBB142_81:
	li	a0, 1
	beq	a2, a1, .LBB142_33
.LBB142_32:
	call	sched_yield
	li	a0, 0
.LBB142_33:
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.Lfunc_end142:
	.size	_ZNSt8__detail13__waiter_baseINS_13__waiter_poolEE10_S_do_spinIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_NS_21__default_spin_policyEEEbPKiT_RiT0_, .Lfunc_end142-_ZNSt8__detail13__waiter_baseINS_13__waiter_poolEE10_S_do_spinIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_NS_21__default_spin_policyEEEbPKiT_RiT0_
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSt18__atomic_semaphore14_M_try_acquireEv,"axG",@progbits,_ZNSt18__atomic_semaphore14_M_try_acquireEv,comdat
	.weak	_ZNSt18__atomic_semaphore14_M_try_acquireEv # -- Begin function _ZNSt18__atomic_semaphore14_M_try_acquireEv
	.p2align	1
	.type	_ZNSt18__atomic_semaphore14_M_try_acquireEv,@function
_ZNSt18__atomic_semaphore14_M_try_acquireEv: # @_ZNSt18__atomic_semaphore14_M_try_acquireEv
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	mv	s0, a0
	lw	a1, 0(a0)
	fence	r, rw
	beqz	a1, .LBB143_2
# %bb.1:
	addi	a0, a1, -1
.LBB143_34:                             # =>This Inner Loop Header: Depth=1
	lr.w.aq	a2, (s0)
	bne	a2, a1, .LBB143_36
# %bb.35:                               #   in Loop: Header=BB143_34 Depth=1
	sc.w	a3, a0, (s0)
	bnez	a3, .LBB143_34
.LBB143_36:
	li	a0, 1
	beq	a2, a1, .LBB143_33
.LBB143_2:
	call	sched_yield
	lw	a1, 0(s0)
	fence	r, rw
	beqz	a1, .LBB143_4
# %bb.3:
	addi	a0, a1, -1
.LBB143_37:                             # =>This Inner Loop Header: Depth=1
	lr.w.aq	a2, (s0)
	bne	a2, a1, .LBB143_39
# %bb.38:                               #   in Loop: Header=BB143_37 Depth=1
	sc.w	a3, a0, (s0)
	bnez	a3, .LBB143_37
.LBB143_39:
	li	a0, 1
	beq	a2, a1, .LBB143_33
.LBB143_4:
	call	sched_yield
	lw	a1, 0(s0)
	fence	r, rw
	beqz	a1, .LBB143_6
# %bb.5:
	addi	a0, a1, -1
.LBB143_40:                             # =>This Inner Loop Header: Depth=1
	lr.w.aq	a2, (s0)
	bne	a2, a1, .LBB143_42
# %bb.41:                               #   in Loop: Header=BB143_40 Depth=1
	sc.w	a3, a0, (s0)
	bnez	a3, .LBB143_40
.LBB143_42:
	li	a0, 1
	beq	a2, a1, .LBB143_33
.LBB143_6:
	call	sched_yield
	lw	a1, 0(s0)
	fence	r, rw
	beqz	a1, .LBB143_8
# %bb.7:
	addi	a0, a1, -1
.LBB143_43:                             # =>This Inner Loop Header: Depth=1
	lr.w.aq	a2, (s0)
	bne	a2, a1, .LBB143_45
# %bb.44:                               #   in Loop: Header=BB143_43 Depth=1
	sc.w	a3, a0, (s0)
	bnez	a3, .LBB143_43
.LBB143_45:
	li	a0, 1
	beq	a2, a1, .LBB143_33
.LBB143_8:
	call	sched_yield
	lw	a1, 0(s0)
	fence	r, rw
	beqz	a1, .LBB143_10
# %bb.9:
	addi	a0, a1, -1
.LBB143_46:                             # =>This Inner Loop Header: Depth=1
	lr.w.aq	a2, (s0)
	bne	a2, a1, .LBB143_48
# %bb.47:                               #   in Loop: Header=BB143_46 Depth=1
	sc.w	a3, a0, (s0)
	bnez	a3, .LBB143_46
.LBB143_48:
	li	a0, 1
	beq	a2, a1, .LBB143_33
.LBB143_10:
	call	sched_yield
	lw	a1, 0(s0)
	fence	r, rw
	beqz	a1, .LBB143_12
# %bb.11:
	addi	a0, a1, -1
.LBB143_49:                             # =>This Inner Loop Header: Depth=1
	lr.w.aq	a2, (s0)
	bne	a2, a1, .LBB143_51
# %bb.50:                               #   in Loop: Header=BB143_49 Depth=1
	sc.w	a3, a0, (s0)
	bnez	a3, .LBB143_49
.LBB143_51:
	li	a0, 1
	beq	a2, a1, .LBB143_33
.LBB143_12:
	call	sched_yield
	lw	a1, 0(s0)
	fence	r, rw
	beqz	a1, .LBB143_14
# %bb.13:
	addi	a0, a1, -1
.LBB143_52:                             # =>This Inner Loop Header: Depth=1
	lr.w.aq	a2, (s0)
	bne	a2, a1, .LBB143_54
# %bb.53:                               #   in Loop: Header=BB143_52 Depth=1
	sc.w	a3, a0, (s0)
	bnez	a3, .LBB143_52
.LBB143_54:
	li	a0, 1
	beq	a2, a1, .LBB143_33
.LBB143_14:
	call	sched_yield
	lw	a1, 0(s0)
	fence	r, rw
	beqz	a1, .LBB143_16
# %bb.15:
	addi	a0, a1, -1
.LBB143_55:                             # =>This Inner Loop Header: Depth=1
	lr.w.aq	a2, (s0)
	bne	a2, a1, .LBB143_57
# %bb.56:                               #   in Loop: Header=BB143_55 Depth=1
	sc.w	a3, a0, (s0)
	bnez	a3, .LBB143_55
.LBB143_57:
	li	a0, 1
	beq	a2, a1, .LBB143_33
.LBB143_16:
	call	sched_yield
	lw	a1, 0(s0)
	fence	r, rw
	beqz	a1, .LBB143_18
# %bb.17:
	addi	a0, a1, -1
.LBB143_58:                             # =>This Inner Loop Header: Depth=1
	lr.w.aq	a2, (s0)
	bne	a2, a1, .LBB143_60
# %bb.59:                               #   in Loop: Header=BB143_58 Depth=1
	sc.w	a3, a0, (s0)
	bnez	a3, .LBB143_58
.LBB143_60:
	li	a0, 1
	beq	a2, a1, .LBB143_33
.LBB143_18:
	call	sched_yield
	lw	a1, 0(s0)
	fence	r, rw
	beqz	a1, .LBB143_20
# %bb.19:
	addi	a0, a1, -1
.LBB143_61:                             # =>This Inner Loop Header: Depth=1
	lr.w.aq	a2, (s0)
	bne	a2, a1, .LBB143_63
# %bb.62:                               #   in Loop: Header=BB143_61 Depth=1
	sc.w	a3, a0, (s0)
	bnez	a3, .LBB143_61
.LBB143_63:
	li	a0, 1
	beq	a2, a1, .LBB143_33
.LBB143_20:
	call	sched_yield
	lw	a1, 0(s0)
	fence	r, rw
	beqz	a1, .LBB143_22
# %bb.21:
	addi	a0, a1, -1
.LBB143_64:                             # =>This Inner Loop Header: Depth=1
	lr.w.aq	a2, (s0)
	bne	a2, a1, .LBB143_66
# %bb.65:                               #   in Loop: Header=BB143_64 Depth=1
	sc.w	a3, a0, (s0)
	bnez	a3, .LBB143_64
.LBB143_66:
	li	a0, 1
	beq	a2, a1, .LBB143_33
.LBB143_22:
	call	sched_yield
	lw	a1, 0(s0)
	fence	r, rw
	beqz	a1, .LBB143_24
# %bb.23:
	addi	a0, a1, -1
.LBB143_67:                             # =>This Inner Loop Header: Depth=1
	lr.w.aq	a2, (s0)
	bne	a2, a1, .LBB143_69
# %bb.68:                               #   in Loop: Header=BB143_67 Depth=1
	sc.w	a3, a0, (s0)
	bnez	a3, .LBB143_67
.LBB143_69:
	li	a0, 1
	beq	a2, a1, .LBB143_33
.LBB143_24:
	call	sched_yield
	lw	a1, 0(s0)
	fence	r, rw
	beqz	a1, .LBB143_26
# %bb.25:
	addi	a0, a1, -1
.LBB143_70:                             # =>This Inner Loop Header: Depth=1
	lr.w.aq	a2, (s0)
	bne	a2, a1, .LBB143_72
# %bb.71:                               #   in Loop: Header=BB143_70 Depth=1
	sc.w	a3, a0, (s0)
	bnez	a3, .LBB143_70
.LBB143_72:
	li	a0, 1
	beq	a2, a1, .LBB143_33
.LBB143_26:
	call	sched_yield
	lw	a1, 0(s0)
	fence	r, rw
	beqz	a1, .LBB143_28
# %bb.27:
	addi	a0, a1, -1
.LBB143_73:                             # =>This Inner Loop Header: Depth=1
	lr.w.aq	a2, (s0)
	bne	a2, a1, .LBB143_75
# %bb.74:                               #   in Loop: Header=BB143_73 Depth=1
	sc.w	a3, a0, (s0)
	bnez	a3, .LBB143_73
.LBB143_75:
	li	a0, 1
	beq	a2, a1, .LBB143_33
.LBB143_28:
	call	sched_yield
	lw	a1, 0(s0)
	fence	r, rw
	beqz	a1, .LBB143_30
# %bb.29:
	addi	a0, a1, -1
.LBB143_76:                             # =>This Inner Loop Header: Depth=1
	lr.w.aq	a2, (s0)
	bne	a2, a1, .LBB143_78
# %bb.77:                               #   in Loop: Header=BB143_76 Depth=1
	sc.w	a3, a0, (s0)
	bnez	a3, .LBB143_76
.LBB143_78:
	li	a0, 1
	beq	a2, a1, .LBB143_33
.LBB143_30:
	call	sched_yield
	lw	a1, 0(s0)
	fence	r, rw
	beqz	a1, .LBB143_32
# %bb.31:
	addi	a0, a1, -1
.LBB143_79:                             # =>This Inner Loop Header: Depth=1
	lr.w.aq	a2, (s0)
	bne	a2, a1, .LBB143_81
# %bb.80:                               #   in Loop: Header=BB143_79 Depth=1
	sc.w	a3, a0, (s0)
	bnez	a3, .LBB143_79
.LBB143_81:
	li	a0, 1
	beq	a2, a1, .LBB143_33
.LBB143_32:
	call	sched_yield
	li	a0, 0
.LBB143_33:
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.Lfunc_end143:
	.size	_ZNSt18__atomic_semaphore14_M_try_acquireEv, .Lfunc_end143-_ZNSt18__atomic_semaphore14_M_try_acquireEv
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EE11_M_gen_randEv,"axG",@progbits,_ZNSt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EE11_M_gen_randEv,comdat
	.weak	_ZNSt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EE11_M_gen_randEv # -- Begin function _ZNSt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EE11_M_gen_randEv
	.p2align	1
	.type	_ZNSt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EE11_M_gen_randEv,@function
_ZNSt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EE11_M_gen_randEv: # @_ZNSt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EE11_M_gen_randEv
# %bb.0:
	addi	a7, a0, 2047
	addi	a6, a7, 445
	lui	t0, 524288
	addi	t3, t0, -2
	lw	a1, 0(a0)
	addi	t1, a0, 908
	lui	a3, 626827
	addi	t2, a3, 223
	mv	a4, a0
.LBB144_1:                              # =>This Inner Loop Header: Depth=1
	and	t4, a1, t0
	lw	a1, 4(a4)
	addi	a3, a4, 4
	lw	a2, 1588(a4)
	and	a5, a1, t3
	or	a5, a5, t4
	srli	a5, a5, 1
	xor	a2, a2, a5
	slli	a5, a1, 31
	srai	a5, a5, 31
	and	a5, a5, t2
	xor	a2, a2, a5
	sw	a2, 0(a4)
	mv	a4, a3
	bne	a3, t1, .LBB144_1
# %bb.2:
	lw	a5, 908(a0)
	addi	a4, a0, 912
	addi	t0, a7, 449
	lui	a7, 524288
	lui	a1, 626827
	addi	t1, a1, 223
.LBB144_3:                              # =>This Inner Loop Header: Depth=1
	and	a2, a5, a7
	lw	a5, 0(a4)
	lw	a3, -912(a4)
	and	a1, a5, t3
	or	a1, a1, a2
	srli	a1, a1, 1
	xor	a1, a1, a3
	slli	a2, a5, 31
	srai	a2, a2, 31
	and	a2, a2, t1
	xor	a1, a1, a2
	sw	a1, -4(a4)
	addi	a4, a4, 4
	bne	a4, t0, .LBB144_3
# %bb.4:
	lw	a1, 0(a6)
	lw	a2, 0(a0)
	lui	a3, 524288
	and	a1, a1, a3
	lw	a0, 1584(a0)
	and	a3, a2, t3
	or	a1, a1, a3
	srli	a1, a1, 1
	xor	a0, a0, a1
	slli	a2, a2, 31
	srai	a2, a2, 31
	lui	a1, 626827
	addi	a1, a1, 223
	and	a1, a1, a2
	xor	a0, a0, a1
	sw	a0, 0(a6)
	sw	zero, 4(a6)
	ret
.Lfunc_end144:
	.size	_ZNSt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EE11_M_gen_randEv, .Lfunc_end144-_ZNSt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EE11_M_gen_randEv
                                        # -- End function
	.section	.text._ZNSt24uniform_int_distributionIiE5_S_ndIySt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EEjEET1_RT0_S4_,"axG",@progbits,_ZNSt24uniform_int_distributionIiE5_S_ndIySt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EEjEET1_RT0_S4_,comdat
	.weak	_ZNSt24uniform_int_distributionIiE5_S_ndIySt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EEjEET1_RT0_S4_ # -- Begin function _ZNSt24uniform_int_distributionIiE5_S_ndIySt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EEjEET1_RT0_S4_
	.p2align	1
	.type	_ZNSt24uniform_int_distributionIiE5_S_ndIySt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EEjEET1_RT0_S4_,@function
_ZNSt24uniform_int_distributionIiE5_S_ndIySt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EEjEET1_RT0_S4_: # @_ZNSt24uniform_int_distributionIiE5_S_ndIySt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EEjEET1_RT0_S4_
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
	mv	s0, a0
	addi	a2, a0, 2047
	lw	a0, 449(a2)
	mv	s2, a1
	li	a1, 624
	addi	s1, a2, 449
	bltu	a0, a1, .LBB145_2
# %bb.1:
	mv	a0, s0
	call	_ZNSt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EE11_M_gen_randEv
	lw	a0, 0(s1)
.LBB145_2:
	addi	a1, a0, 1
	sw	a1, 0(s1)
	slli	a0, a0, 2
	add	a0, a0, s0
	lw	a0, 0(a0)
	lui	a2, 643781
	addi	s3, a2, 1664
	srli	a2, a0, 11
	xor	a0, a0, a2
	slli	a2, a0, 7
	and	a2, a2, s3
	xor	a0, a0, a2
	slli	a2, a0, 15
	lui	a3, 982112
	and	a2, a2, a3
	xor	a0, a0, a2
	srli	a2, a0, 18
	xor	a0, a0, a2
	mul	a2, a0, s2
	mulhu	a0, a0, s2
	bgeu	a2, s2, .LBB145_9
# %bb.3:
	neg	a3, s2
	remu	s4, a3, s2
	bgeu	a2, s4, .LBB145_9
# %bb.4:
	li	s5, 624
	lui	s6, 982112
	j	.LBB145_6
.LBB145_5:                              #   in Loop: Header=BB145_6 Depth=1
	slli	a0, a1, 2
	addi	a1, a1, 1
	sw	a1, 0(s1)
	add	a0, a0, s0
	lw	a0, 0(a0)
	srli	a2, a0, 11
	xor	a0, a0, a2
	slli	a2, a0, 7
	and	a2, a2, s3
	xor	a0, a0, a2
	slli	a2, a0, 15
	and	a2, a2, s6
	xor	a0, a0, a2
	srli	a2, a0, 18
	xor	a0, a0, a2
	mul	a2, a0, s2
	bgeu	a2, s4, .LBB145_8
.LBB145_6:                              # =>This Inner Loop Header: Depth=1
	bltu	a1, s5, .LBB145_5
# %bb.7:                                #   in Loop: Header=BB145_6 Depth=1
	mv	a0, s0
	call	_ZNSt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EE11_M_gen_randEv
	lw	a1, 0(s1)
	j	.LBB145_5
.LBB145_8:
	mulhu	a0, a0, s2
.LBB145_9:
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
.Lfunc_end145:
	.size	_ZNSt24uniform_int_distributionIiE5_S_ndIySt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EEjEET1_RT0_S4_, .Lfunc_end145-_ZNSt24uniform_int_distributionIiE5_S_ndIySt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EEjEET1_RT0_S4_
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSt19normal_distributionIdEclISt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EEEEdRT_RKNS0_10param_typeE,"axG",@progbits,_ZNSt19normal_distributionIdEclISt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EEEEdRT_RKNS0_10param_typeE,comdat
	.weak	_ZNSt19normal_distributionIdEclISt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EEEEdRT_RKNS0_10param_typeE # -- Begin function _ZNSt19normal_distributionIdEclISt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EEEEdRT_RKNS0_10param_typeE
	.p2align	1
	.type	_ZNSt19normal_distributionIdEclISt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EEEEdRT_RKNS0_10param_typeE,@function
_ZNSt19normal_distributionIdEclISt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EEEEdRT_RKNS0_10param_typeE: # @_ZNSt19normal_distributionIdEclISt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EEEEdRT_RKNS0_10param_typeE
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
	mv	s3, a0
	lbu	a0, 24(a0)
	mv	s2, a2
	beqz	a0, .LBB146_2
# %bb.1:
	lw	a1, 20(s3)
	lw	a0, 16(s3)
	sb	zero, 24(s3)
	j	.LBB146_6
.LBB146_2:
	mv	s4, a1
.LBB146_3:                              # =>This Inner Loop Header: Depth=1
	mv	a0, s4
	call	_ZSt18generate_canonicalIdLj53ESt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EEET_RT1_
	mv	a2, a0
	mv	a3, a1
	call	__adddf3
	lui	a3, 786176
	li	a2, 0
	call	__adddf3
	mv	s5, a0
	mv	s6, a1
	mv	a0, s4
	call	_ZSt18generate_canonicalIdLj53ESt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EEET_RT1_
	mv	a2, a0
	mv	a3, a1
	call	__adddf3
	lui	a3, 786176
	li	a2, 0
	call	__adddf3
	mv	s7, a0
	mv	s8, a1
	mv	a2, a0
	mv	a3, a1
	call	__muldf3
	mv	s0, a0
	mv	s1, a1
	mv	a0, s5
	mv	a1, s6
	mv	a2, s5
	mv	a3, s6
	call	__muldf3
	mv	a2, s0
	mv	a3, s1
	call	__adddf3
	mv	s0, a0
	mv	s1, a1
	lui	a3, 261888
	li	a2, 0
	call	__gtdf2
	bgtz	a0, .LBB146_3
# %bb.4:                                #   in Loop: Header=BB146_3 Depth=1
	mv	a0, s0
	mv	a1, s1
	li	a2, 0
	li	a3, 0
	call	__eqdf2
	beqz	a0, .LBB146_3
# %bb.5:
	mv	a0, s0
	mv	a1, s1
	call	log
	lui	a3, 786432
	li	a2, 0
	call	__muldf3
	mv	a2, s0
	mv	a3, s1
	call	__divdf3
	call	sqrt
	mv	s0, a0
	mv	s1, a1
	mv	a0, s5
	mv	a1, s6
	mv	a2, s0
	mv	a3, s1
	call	__muldf3
	sw	a1, 20(s3)
	sw	a0, 16(s3)
	li	a0, 1
	sb	a0, 24(s3)
	mv	a0, s7
	mv	a1, s8
	mv	a2, s0
	mv	a3, s1
	call	__muldf3
.LBB146_6:
	lw	a2, 8(s2)
	lw	a3, 12(s2)
	lw	s0, 0(s2)
	lw	s1, 4(s2)
	call	__muldf3
	mv	a2, s0
	mv	a3, s1
	call	__adddf3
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
.Lfunc_end146:
	.size	_ZNSt19normal_distributionIdEclISt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EEEEdRT_RKNS0_10param_typeE, .Lfunc_end146-_ZNSt19normal_distributionIdEclISt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EEEEdRT_RKNS0_10param_typeE
	.cfi_endproc
                                        # -- End function
	.section	.text._ZSt18generate_canonicalIdLj53ESt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EEET_RT1_,"axG",@progbits,_ZSt18generate_canonicalIdLj53ESt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EEET_RT1_,comdat
	.weak	_ZSt18generate_canonicalIdLj53ESt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EEET_RT1_ # -- Begin function _ZSt18generate_canonicalIdLj53ESt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EEET_RT1_
	.p2align	1
	.type	_ZSt18generate_canonicalIdLj53ESt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EEET_RT1_,@function
_ZSt18generate_canonicalIdLj53ESt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EEET_RT1_: # @_ZSt18generate_canonicalIdLj53ESt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EEET_RT1_
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -176
	.cfi_def_cfa_offset 176
	sw	ra, 172(sp)                     # 4-byte Folded Spill
	sw	s0, 168(sp)                     # 4-byte Folded Spill
	sw	s1, 164(sp)                     # 4-byte Folded Spill
	sw	s2, 160(sp)                     # 4-byte Folded Spill
	sw	s3, 156(sp)                     # 4-byte Folded Spill
	sw	s4, 152(sp)                     # 4-byte Folded Spill
	sw	s5, 148(sp)                     # 4-byte Folded Spill
	sw	s6, 144(sp)                     # 4-byte Folded Spill
	sw	s7, 140(sp)                     # 4-byte Folded Spill
	sw	s8, 136(sp)                     # 4-byte Folded Spill
	sw	s9, 132(sp)                     # 4-byte Folded Spill
	sw	s10, 128(sp)                    # 4-byte Folded Spill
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
	mv	s2, a0
	lui	a0, 262640
	sw	a0, 108(sp)
	sw	zero, 104(sp)
	sw	zero, 100(sp)
	addi	a0, sp, 112
	addi	a1, sp, 96
	sw	zero, 96(sp)
	call	logl
	lw	s3, 112(sp)
	lw	s4, 116(sp)
	lw	s0, 120(sp)
	lw	s1, 124(sp)
	lui	a0, 262144
	sw	a0, 76(sp)
	sw	zero, 72(sp)
	sw	zero, 68(sp)
	addi	a0, sp, 80
	addi	a1, sp, 64
	sw	zero, 64(sp)
	call	logl
	lw	a3, 80(sp)
	lw	a0, 84(sp)
	lw	a1, 88(sp)
	lw	a2, 92(sp)
	sw	s1, 44(sp)
	sw	s0, 40(sp)
	sw	s4, 36(sp)
	sw	s3, 32(sp)
	sw	a2, 28(sp)
	sw	a1, 24(sp)
	sw	a0, 20(sp)
	addi	a0, sp, 48
	addi	a1, sp, 32
	addi	a2, sp, 16
	sw	a3, 16(sp)
	call	__divtf3
	lw	a1, 48(sp)
	lw	a0, 52(sp)
	lw	a2, 56(sp)
	lw	a3, 60(sp)
	sw	a3, 12(sp)
	sw	a2, 8(sp)
	sw	a0, 4(sp)
	mv	a0, sp
	sw	a1, 0(sp)
	call	__fixunstfsi
	li	s5, 0
	li	s4, 0
	li	s3, 0
	addi	a1, a0, 52
	divu	s0, a1, a0
	seqz	a0, s0
	add	s0, s0, a0
	addi	a0, s2, 2047
	addi	s6, a0, 449
	lw	a0, 449(a0)
	lui	s1, 261888
	li	s7, 624
	lui	a1, 643781
	addi	s8, a1, 1664
	lui	s9, 982112
	j	.LBB147_2
.LBB147_1:                              #   in Loop: Header=BB147_2 Depth=1
	addi	s10, a0, 1
	sw	s10, 0(s6)
	slli	a0, a0, 2
	add	a0, a0, s2
	lw	a0, 0(a0)
	srli	a1, a0, 11
	xor	a0, a0, a1
	slli	a1, a0, 7
	and	a1, a1, s8
	xor	a0, a0, a1
	slli	a1, a0, 15
	and	a1, a1, s9
	xor	a0, a0, a1
	srli	a1, a0, 18
	xor	a0, a0, a1
	call	__floatunsidf
	mv	a2, s5
	mv	a3, s1
	call	__muldf3
	mv	a2, s4
	mv	a3, s3
	call	__adddf3
	mv	s4, a0
	mv	s3, a1
	lui	a3, 270080
	mv	a0, s5
	mv	a1, s1
	li	a2, 0
	call	__muldf3
	addi	s0, s0, -1
	mv	s5, a0
	mv	s1, a1
	mv	a0, s10
	beqz	s0, .LBB147_4
.LBB147_2:                              # =>This Inner Loop Header: Depth=1
	bltu	a0, s7, .LBB147_1
# %bb.3:                                #   in Loop: Header=BB147_2 Depth=1
	mv	a0, s2
	call	_ZNSt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EE11_M_gen_randEv
	lw	a0, 0(s6)
	j	.LBB147_1
.LBB147_4:
	mv	a0, s4
	mv	a1, s3
	mv	a2, s5
	mv	a3, s1
	call	__divdf3
	mv	s0, a0
	mv	s1, a1
	lui	a3, 261888
	li	a2, 0
	call	__gedf2
	bgez	a0, .LBB147_6
# %bb.5:
	mv	a0, s0
	mv	a1, s1
	lw	ra, 172(sp)                     # 4-byte Folded Reload
	lw	s0, 168(sp)                     # 4-byte Folded Reload
	lw	s1, 164(sp)                     # 4-byte Folded Reload
	lw	s2, 160(sp)                     # 4-byte Folded Reload
	lw	s3, 156(sp)                     # 4-byte Folded Reload
	lw	s4, 152(sp)                     # 4-byte Folded Reload
	lw	s5, 148(sp)                     # 4-byte Folded Reload
	lw	s6, 144(sp)                     # 4-byte Folded Reload
	lw	s7, 140(sp)                     # 4-byte Folded Reload
	lw	s8, 136(sp)                     # 4-byte Folded Reload
	lw	s9, 132(sp)                     # 4-byte Folded Reload
	lw	s10, 128(sp)                    # 4-byte Folded Reload
	addi	sp, sp, 176
	ret
.LBB147_6:
	lui	a1, 261888
	li	a0, 0
	li	a2, 0
	li	a3, 0
	lw	ra, 172(sp)                     # 4-byte Folded Reload
	lw	s0, 168(sp)                     # 4-byte Folded Reload
	lw	s1, 164(sp)                     # 4-byte Folded Reload
	lw	s2, 160(sp)                     # 4-byte Folded Reload
	lw	s3, 156(sp)                     # 4-byte Folded Reload
	lw	s4, 152(sp)                     # 4-byte Folded Reload
	lw	s5, 148(sp)                     # 4-byte Folded Reload
	lw	s6, 144(sp)                     # 4-byte Folded Reload
	lw	s7, 140(sp)                     # 4-byte Folded Reload
	lw	s8, 136(sp)                     # 4-byte Folded Reload
	lw	s9, 132(sp)                     # 4-byte Folded Reload
	lw	s10, 128(sp)                    # 4-byte Folded Reload
	addi	sp, sp, 176
	tail	nextafter
.Lfunc_end147:
	.size	_ZSt18generate_canonicalIdLj53ESt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EEET_RT1_, .Lfunc_end147-_ZSt18generate_canonicalIdLj53ESt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EEET_RT1_
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSt23mersenne_twister_engineIyLj64ELj312ELj156ELj31ELy13043109905998158313ELj29ELy6148914691236517205ELj17ELy8202884508482404352ELj37ELy18444473444759240704ELj43ELy6364136223846793005EE11_M_gen_randEv,"axG",@progbits,_ZNSt23mersenne_twister_engineIyLj64ELj312ELj156ELj31ELy13043109905998158313ELj29ELy6148914691236517205ELj17ELy8202884508482404352ELj37ELy18444473444759240704ELj43ELy6364136223846793005EE11_M_gen_randEv,comdat
	.weak	_ZNSt23mersenne_twister_engineIyLj64ELj312ELj156ELj31ELy13043109905998158313ELj29ELy6148914691236517205ELj17ELy8202884508482404352ELj37ELy18444473444759240704ELj43ELy6364136223846793005EE11_M_gen_randEv # -- Begin function _ZNSt23mersenne_twister_engineIyLj64ELj312ELj156ELj31ELy13043109905998158313ELj29ELy6148914691236517205ELj17ELy8202884508482404352ELj37ELy18444473444759240704ELj43ELy6364136223846793005EE11_M_gen_randEv
	.p2align	1
	.type	_ZNSt23mersenne_twister_engineIyLj64ELj312ELj156ELj31ELy13043109905998158313ELj29ELy6148914691236517205ELj17ELy8202884508482404352ELj37ELy18444473444759240704ELj43ELy6364136223846793005EE11_M_gen_randEv,@function
_ZNSt23mersenne_twister_engineIyLj64ELj312ELj156ELj31ELy13043109905998158313ELj29ELy6148914691236517205ELj17ELy8202884508482404352ELj37ELy18444473444759240704ELj43ELy6364136223846793005EE11_M_gen_randEv: # @_ZNSt23mersenne_twister_engineIyLj64ELj312ELj156ELj31ELy13043109905998158313ELj29ELy6148914691236517205ELj17ELy8202884508482404352ELj37ELy18444473444759240704ELj43ELy6364136223846793005EE11_M_gen_randEv
# %bb.0:
	addi	sp, sp, -16
	sw	s0, 12(sp)                      # 4-byte Folded Spill
	sw	s1, 8(sp)                       # 4-byte Folded Spill
	sw	s2, 4(sp)                       # 4-byte Folded Spill
	addi	a6, a0, 2047
	addi	a7, a6, 441
	li	t0, -1
	lui	t1, 524288
	addi	t5, t1, -2
	lw	t6, 4(a0)
	lw	a5, 0(a0)
	addi	t2, a0, 1248
	lui	a1, 741415
	addi	t3, a1, -166
	lui	a1, 693858
	addi	t4, a1, -1559
	mv	a2, a0
.LBB148_1:                              # =>This Inner Loop Header: Depth=1
	and	a1, a5, t1
	lw	a5, 8(a2)
	and	s1, t6, t0
	addi	a3, a2, 8
	lw	t6, 12(a2)
	and	s0, a5, t5
	or	a1, a1, s0
	lw	s0, 1252(a2)
	lw	s2, 1248(a2)
	srli	a1, a1, 1
	slli	a4, s1, 31
	or	a1, a1, a4
	srli	s1, s1, 1
	xor	s0, s0, s1
	slli	a4, a5, 31
	srai	a4, a4, 31
	and	s1, a4, t3
	and	a4, a4, t4
	xor	a4, s2, a4
	xor	a1, a1, a4
	xor	s0, s0, s1
	sw	s0, 4(a2)
	sw	a1, 0(a2)
	mv	a2, a3
	bne	a3, t2, .LBB148_1
# %bb.2:
	lw	t6, 1252(a0)
	lw	a5, 1248(a0)
	addi	a1, a0, 1256
	addi	a6, a6, 449
	lui	a3, 741415
	addi	t2, a3, -166
	lui	a3, 693858
	addi	t3, a3, -1559
.LBB148_3:                              # =>This Inner Loop Header: Depth=1
	and	a4, a5, t1
	lw	a5, 0(a1)
	and	a3, t6, t0
	lw	t6, 4(a1)
	and	s0, a5, t5
	or	a4, a4, s0
	lw	s0, -1252(a1)
	lw	t4, -1256(a1)
	srli	a4, a4, 1
	slli	s1, a3, 31
	or	a4, a4, s1
	srli	a3, a3, 1
	xor	a3, a3, s0
	slli	a2, a5, 31
	srai	a2, a2, 31
	and	s0, a2, t2
	and	a2, a2, t3
	xor	a2, t4, a2
	xor	a2, a2, a4
	xor	a3, a3, s0
	sw	a3, -4(a1)
	sw	a2, -8(a1)
	addi	a1, a1, 8
	bne	a1, a6, .LBB148_3
# %bb.4:
	lw	a1, 4(a7)
	lw	a2, 0(a7)
	lw	a3, 0(a0)
	and	a1, a1, t0
	and	a2, a2, t1
	and	a4, a3, t5
	or	a2, a2, a4
	lw	a4, 1244(a0)
	lw	a0, 1240(a0)
	srli	a2, a2, 1
	slli	a5, a1, 31
	or	a2, a2, a5
	srli	a1, a1, 1
	xor	a1, a1, a4
	slli	a3, a3, 31
	srai	a3, a3, 31
	lui	a4, 741415
	addi	a4, a4, -166
	and	a4, a4, a3
	lui	a5, 693858
	addi	a5, a5, -1559
	and	a3, a3, a5
	xor	a0, a0, a3
	xor	a0, a0, a2
	xor	a1, a1, a4
	sw	a1, 4(a7)
	sw	a0, 0(a7)
	sw	zero, 8(a7)
	lw	s0, 12(sp)                      # 4-byte Folded Reload
	lw	s1, 8(sp)                       # 4-byte Folded Reload
	lw	s2, 4(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.Lfunc_end148:
	.size	_ZNSt23mersenne_twister_engineIyLj64ELj312ELj156ELj31ELy13043109905998158313ELj29ELy6148914691236517205ELj17ELy8202884508482404352ELj37ELy18444473444759240704ELj43ELy6364136223846793005EE11_M_gen_randEv, .Lfunc_end148-_ZNSt23mersenne_twister_engineIyLj64ELj312ELj156ELj31ELy13043109905998158313ELj29ELy6148914691236517205ELj17ELy8202884508482404352ELj37ELy18444473444759240704ELj43ELy6364136223846793005EE11_M_gen_randEv
                                        # -- End function
	.section	.text._ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE22_M_emplace_hint_uniqueIJRKSt21piecewise_construct_tSt5tupleIJOiEESL_IJEEEEESt17_Rb_tree_iteratorISA_ESt23_Rb_tree_const_iteratorISA_EDpOT_,"axG",@progbits,_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE22_M_emplace_hint_uniqueIJRKSt21piecewise_construct_tSt5tupleIJOiEESL_IJEEEEESt17_Rb_tree_iteratorISA_ESt23_Rb_tree_const_iteratorISA_EDpOT_,comdat
	.weak	_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE22_M_emplace_hint_uniqueIJRKSt21piecewise_construct_tSt5tupleIJOiEESL_IJEEEEESt17_Rb_tree_iteratorISA_ESt23_Rb_tree_const_iteratorISA_EDpOT_ # -- Begin function _ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE22_M_emplace_hint_uniqueIJRKSt21piecewise_construct_tSt5tupleIJOiEESL_IJEEEEESt17_Rb_tree_iteratorISA_ESt23_Rb_tree_const_iteratorISA_EDpOT_
	.p2align	1
	.type	_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE22_M_emplace_hint_uniqueIJRKSt21piecewise_construct_tSt5tupleIJOiEESL_IJEEEEESt17_Rb_tree_iteratorISA_ESt23_Rb_tree_const_iteratorISA_EDpOT_,@function
_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE22_M_emplace_hint_uniqueIJRKSt21piecewise_construct_tSt5tupleIJOiEESL_IJEEEEESt17_Rb_tree_iteratorISA_ESt23_Rb_tree_const_iteratorISA_EDpOT_: # @_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE22_M_emplace_hint_uniqueIJRKSt21piecewise_construct_tSt5tupleIJOiEESL_IJEEEEESt17_Rb_tree_iteratorISA_ESt23_Rb_tree_const_iteratorISA_EDpOT_
.Lfunc_begin52:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception52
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
	mv	s0, a0
	lw	a0, 0(a0)
	lw	a2, 0(a0)
	lw	a4, 8(a2)
	mv	s1, a3
	mv	s3, a1
	sw	s0, 0(sp)
	li	a1, 48
	li	a2, 4
	jalr	a4
	lw	a1, 0(s1)
	lw	a1, 0(a1)
	mv	s1, a0
	lw	a0, 0(s0)
	addi	s2, s1, 16
	sw	a1, 16(s1)
	addi	s4, s1, 32
	sw	a0, 20(s1)
	sw	s4, 24(s1)
	sw	zero, 28(s1)
	sb	zero, 32(s1)
	sw	s1, 4(sp)
.Ltmp852:
	mv	a0, s0
	mv	a1, s3
	mv	a2, s2
	call	_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE29_M_get_insert_hint_unique_posESt23_Rb_tree_const_iteratorISA_ERS1_
.Ltmp853:
# %bb.1:
	mv	a2, a1
	beqz	a1, .LBB149_6
# %bb.2:
	addi	a3, s0, 8
	li	a1, 1
	bnez	a0, .LBB149_5
# %bb.3:
	beq	a3, a2, .LBB149_5
# %bb.4:
	lw	a0, 0(s2)
	lw	a1, 16(a2)
	slt	a1, a0, a1
.LBB149_5:
	mv	a0, a1
	mv	a1, s1
	call	_ZSt29_Rb_tree_insert_and_rebalancebPSt18_Rb_tree_node_baseS0_RS_
	lw	a0, 24(s0)
	addi	a0, a0, 1
	sw	a0, 24(s0)
	mv	a0, s1
	j	.LBB149_9
.LBB149_6:
	mv	s2, a0
	lw	a1, 24(s1)
	beq	a1, s4, .LBB149_8
# %bb.7:
	lw	a0, 20(s1)
	lw	a2, 0(a0)
	lw	a3, 32(s1)
	lw	a4, 12(a2)
	addi	a2, a3, 1
.Ltmp855:
	li	a3, 1
	jalr	a4
.Ltmp856:
.LBB149_8:
	lw	a0, 0(s0)
	lw	a1, 0(a0)
	lw	a4, 12(a1)
.Ltmp858:
	li	a2, 48
	li	a3, 4
	mv	a1, s1
	jalr	a4
.Ltmp859:
	mv	a0, s2
.LBB149_9:
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB149_10:
.Ltmp857:
	call	__clang_call_terminate
.LBB149_11:
.Ltmp860:
	call	__clang_call_terminate
.LBB149_12:
.Ltmp854:
	mv	s0, a0
	mv	a0, sp
	call	_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE10_Auto_nodeD2Ev
	mv	a0, s0
	call	_Unwind_Resume
.Lfunc_end149:
	.size	_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE22_M_emplace_hint_uniqueIJRKSt21piecewise_construct_tSt5tupleIJOiEESL_IJEEEEESt17_Rb_tree_iteratorISA_ESt23_Rb_tree_const_iteratorISA_EDpOT_, .Lfunc_end149-_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE22_M_emplace_hint_uniqueIJRKSt21piecewise_construct_tSt5tupleIJOiEESL_IJEEEEESt17_Rb_tree_iteratorISA_ESt23_Rb_tree_const_iteratorISA_EDpOT_
	.cfi_endproc
	.section	.gcc_except_table._ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE22_M_emplace_hint_uniqueIJRKSt21piecewise_construct_tSt5tupleIJOiEESL_IJEEEEESt17_Rb_tree_iteratorISA_ESt23_Rb_tree_const_iteratorISA_EDpOT_,"aG",@progbits,_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE22_M_emplace_hint_uniqueIJRKSt21piecewise_construct_tSt5tupleIJOiEESL_IJEEEEESt17_Rb_tree_iteratorISA_ESt23_Rb_tree_const_iteratorISA_EDpOT_,comdat
	.p2align	2, 0x0
GCC_except_table149:
.Lexception52:
	.byte	255                             # @LPStart Encoding = omit
	.byte	155                             # @TType Encoding = indirect pcrel sdata4
	.uleb128 .Lttbase33-.Lttbaseref33
.Lttbaseref33:
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end52-.Lcst_begin52
.Lcst_begin52:
	.word	.Lfunc_begin52-.Lfunc_begin52   # >> Call Site 1 <<
	.word	.Ltmp852-.Lfunc_begin52         #   Call between .Lfunc_begin52 and .Ltmp852
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp852-.Lfunc_begin52         # >> Call Site 2 <<
	.word	.Ltmp853-.Ltmp852               #   Call between .Ltmp852 and .Ltmp853
	.word	.Ltmp854-.Lfunc_begin52         #     jumps to .Ltmp854
	.byte	0                               #   On action: cleanup
	.word	.Ltmp855-.Lfunc_begin52         # >> Call Site 3 <<
	.word	.Ltmp856-.Ltmp855               #   Call between .Ltmp855 and .Ltmp856
	.word	.Ltmp857-.Lfunc_begin52         #     jumps to .Ltmp857
	.byte	1                               #   On action: 1
	.word	.Ltmp858-.Lfunc_begin52         # >> Call Site 4 <<
	.word	.Ltmp859-.Ltmp858               #   Call between .Ltmp858 and .Ltmp859
	.word	.Ltmp860-.Lfunc_begin52         #     jumps to .Ltmp860
	.byte	1                               #   On action: 1
	.word	.Ltmp859-.Lfunc_begin52         # >> Call Site 5 <<
	.word	.Lfunc_end149-.Ltmp859          #   Call between .Ltmp859 and .Lfunc_end149
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end52:
	.byte	1                               # >> Action Record 1 <<
                                        #   Catch TypeInfo 1
	.byte	0                               #   No further actions
	.p2align	2, 0x0
                                        # >> Catch TypeInfos <<
	.word	0                               # TypeInfo 1
.Lttbase33:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE29_M_get_insert_hint_unique_posESt23_Rb_tree_const_iteratorISA_ERS1_,"axG",@progbits,_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE29_M_get_insert_hint_unique_posESt23_Rb_tree_const_iteratorISA_ERS1_,comdat
	.weak	_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE29_M_get_insert_hint_unique_posESt23_Rb_tree_const_iteratorISA_ERS1_ # -- Begin function _ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE29_M_get_insert_hint_unique_posESt23_Rb_tree_const_iteratorISA_ERS1_
	.p2align	1
	.type	_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE29_M_get_insert_hint_unique_posESt23_Rb_tree_const_iteratorISA_ERS1_,@function
_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE29_M_get_insert_hint_unique_posESt23_Rb_tree_const_iteratorISA_ERS1_: # @_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE29_M_get_insert_hint_unique_posESt23_Rb_tree_const_iteratorISA_ERS1_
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
	addi	s0, a0, 8
	mv	s1, a1
	beq	s0, a1, .LBB150_7
# %bb.1:
	lw	s2, 0(a2)
	lw	a1, 16(s1)
	bge	s2, a1, .LBB150_14
# %bb.2:
	lw	s3, 16(a0)
	beq	s3, s1, .LBB150_23
# %bb.3:
	mv	s4, a0
	mv	a0, s1
	call	_ZSt18_Rb_tree_decrementPSt18_Rb_tree_node_base
	mv	a1, a0
	lw	a0, 16(a0)
	bge	a0, s2, .LBB150_24
# %bb.4:
	lw	a2, 12(a1)
	seqz	a0, a2
	addi	a0, a0, -1
	beqz	a2, .LBB150_6
# %bb.5:
	mv	a1, s1
.LBB150_6:
	and	a0, a0, s1
	j	.LBB150_43
.LBB150_7:
	lw	a1, 24(a0)
	beqz	a1, .LBB150_9
# %bb.8:
	lw	a1, 20(a0)
	lw	a3, 16(a1)
	lw	a4, 0(a2)
	blt	a3, a4, .LBB150_33
.LBB150_9:
	lw	a3, 12(a0)
	beqz	a3, .LBB150_28
# %bb.10:
	lw	a4, 0(a2)
	j	.LBB150_12
.LBB150_11:                             #   in Loop: Header=BB150_12 Depth=1
	add	a3, a3, a1
	lw	a3, 0(a3)
	beqz	a3, .LBB150_20
.LBB150_12:                             # =>This Inner Loop Header: Depth=1
	mv	a1, a3
	lw	a5, 16(a3)
	li	a3, 8
	blt	a4, a5, .LBB150_11
# %bb.13:                               #   in Loop: Header=BB150_12 Depth=1
	li	a3, 12
	j	.LBB150_11
.LBB150_14:
	bge	a1, s2, .LBB150_22
# %bb.15:
	lw	a1, 20(a0)
	beq	a1, s1, .LBB150_34
# %bb.16:
	mv	s3, a0
	mv	a0, s1
	call	_ZSt18_Rb_tree_incrementPSt18_Rb_tree_node_base
	lw	a1, 16(a0)
	bge	s2, a1, .LBB150_35
# %bb.17:
	lw	a2, 12(s1)
	seqz	a1, a2
	addi	a1, a1, -1
	beqz	a2, .LBB150_19
# %bb.18:
	mv	s1, a0
.LBB150_19:
	and	a0, a0, a1
	mv	a1, s1
	j	.LBB150_43
.LBB150_20:
	mv	a3, a1
	bge	a4, a5, .LBB150_30
# %bb.21:
	lw	a0, 16(a0)
	bne	a1, a0, .LBB150_29
	j	.LBB150_33
.LBB150_22:
	li	a1, 0
	mv	a0, s1
	j	.LBB150_43
.LBB150_23:
	mv	a0, s1
	mv	a1, s1
	j	.LBB150_43
.LBB150_24:
	lw	a0, 12(s4)
	mv	a1, s3
	bnez	a0, .LBB150_26
	j	.LBB150_32
.LBB150_25:                             #   in Loop: Header=BB150_26 Depth=1
	add	a0, a0, s0
	lw	a0, 0(a0)
	beqz	a0, .LBB150_31
.LBB150_26:                             # =>This Inner Loop Header: Depth=1
	mv	s0, a0
	lw	a2, 16(a0)
	li	a0, 8
	blt	s2, a2, .LBB150_25
# %bb.27:                               #   in Loop: Header=BB150_26 Depth=1
	li	a0, 12
	j	.LBB150_25
.LBB150_28:
	mv	a1, s1
	lw	a0, 16(a0)
	beq	s1, a0, .LBB150_33
.LBB150_29:
	mv	a0, a1
	mv	s0, a1
	mv	s1, a2
	call	_ZSt18_Rb_tree_decrementPSt18_Rb_tree_node_base
	mv	a1, s0
	mv	a3, a0
	lw	a5, 16(a0)
	lw	a4, 0(s1)
.LBB150_30:
	slt	a0, a5, a4
	neg	a2, a0
	and	a1, a1, a2
	addi	a0, a0, -1
	and	a0, a0, a3
	j	.LBB150_43
.LBB150_31:
	mv	a0, s0
	bge	s2, a2, .LBB150_42
.LBB150_32:
	bne	s0, a1, .LBB150_41
.LBB150_33:
	li	a0, 0
	j	.LBB150_43
.LBB150_34:
	li	a0, 0
	mv	a1, s1
	j	.LBB150_43
.LBB150_35:
	mv	a1, s3
	lw	a0, 12(s3)
	bnez	a0, .LBB150_37
	j	.LBB150_40
.LBB150_36:                             #   in Loop: Header=BB150_37 Depth=1
	add	a0, a0, s0
	lw	a0, 0(a0)
	beqz	a0, .LBB150_39
.LBB150_37:                             # =>This Inner Loop Header: Depth=1
	mv	s0, a0
	lw	a2, 16(a0)
	li	a0, 8
	blt	s2, a2, .LBB150_36
# %bb.38:                               #   in Loop: Header=BB150_37 Depth=1
	li	a0, 12
	j	.LBB150_36
.LBB150_39:
	mv	a0, s0
	bge	s2, a2, .LBB150_42
.LBB150_40:
	lw	a0, 16(a1)
	beq	s0, a0, .LBB150_44
.LBB150_41:
	mv	a0, s0
	call	_ZSt18_Rb_tree_decrementPSt18_Rb_tree_node_base
	lw	a2, 16(a0)
.LBB150_42:
	slt	a2, a2, s2
	neg	a1, a2
	and	a1, a1, s0
	addi	a2, a2, -1
	and	a0, a0, a2
.LBB150_43:
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB150_44:
	li	a0, 0
	mv	a1, s0
	j	.LBB150_43
.Lfunc_end150:
	.size	_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE29_M_get_insert_hint_unique_posESt23_Rb_tree_const_iteratorISA_ERS1_, .Lfunc_end150-_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE29_M_get_insert_hint_unique_posESt23_Rb_tree_const_iteratorISA_ERS1_
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE10_Auto_nodeD2Ev,"axG",@progbits,_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE10_Auto_nodeD2Ev,comdat
	.weak	_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE10_Auto_nodeD2Ev # -- Begin function _ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE10_Auto_nodeD2Ev
	.p2align	1
	.type	_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE10_Auto_nodeD2Ev,@function
_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE10_Auto_nodeD2Ev: # @_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE10_Auto_nodeD2Ev
.Lfunc_begin53:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception53
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	sw	s1, 4(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	lw	s0, 4(a0)
	beqz	s0, .LBB151_4
# %bb.1:
	lw	a1, 24(s0)
	lw	s1, 0(a0)
	addi	a0, s0, 32
	beq	a1, a0, .LBB151_3
# %bb.2:
	lw	a0, 20(s0)
	lw	a2, 0(a0)
	lw	a3, 32(s0)
	lw	a4, 12(a2)
	addi	a2, a3, 1
.Ltmp861:
	li	a3, 1
	jalr	a4
.Ltmp862:
.LBB151_3:
	lw	a0, 0(s1)
	lw	a1, 0(a0)
	lw	a4, 12(a1)
.Ltmp864:
	li	a2, 48
	li	a3, 4
	mv	a1, s0
	jalr	a4
.Ltmp865:
.LBB151_4:
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	lw	s1, 4(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.LBB151_5:
.Ltmp863:
	call	__clang_call_terminate
.LBB151_6:
.Ltmp866:
	call	__clang_call_terminate
.Lfunc_end151:
	.size	_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE10_Auto_nodeD2Ev, .Lfunc_end151-_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE10_Auto_nodeD2Ev
	.cfi_endproc
	.section	.gcc_except_table._ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE10_Auto_nodeD2Ev,"aG",@progbits,_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE10_Auto_nodeD2Ev,comdat
	.p2align	2, 0x0
GCC_except_table151:
.Lexception53:
	.byte	255                             # @LPStart Encoding = omit
	.byte	155                             # @TType Encoding = indirect pcrel sdata4
	.uleb128 .Lttbase34-.Lttbaseref34
.Lttbaseref34:
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end53-.Lcst_begin53
.Lcst_begin53:
	.word	.Ltmp861-.Lfunc_begin53         # >> Call Site 1 <<
	.word	.Ltmp862-.Ltmp861               #   Call between .Ltmp861 and .Ltmp862
	.word	.Ltmp863-.Lfunc_begin53         #     jumps to .Ltmp863
	.byte	1                               #   On action: 1
	.word	.Ltmp864-.Lfunc_begin53         # >> Call Site 2 <<
	.word	.Ltmp865-.Ltmp864               #   Call between .Ltmp864 and .Ltmp865
	.word	.Ltmp866-.Lfunc_begin53         #     jumps to .Ltmp866
	.byte	1                               #   On action: 1
.Lcst_end53:
	.byte	1                               # >> Action Record 1 <<
                                        #   Catch TypeInfo 1
	.byte	0                               #   No further actions
	.p2align	2, 0x0
                                        # >> Catch TypeInfos <<
	.word	0                               # TypeInfo 1
.Lttbase34:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE12_M_erase_auxESt23_Rb_tree_const_iteratorISA_ESI_,"axG",@progbits,_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE12_M_erase_auxESt23_Rb_tree_const_iteratorISA_ESI_,comdat
	.weak	_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE12_M_erase_auxESt23_Rb_tree_const_iteratorISA_ESI_ # -- Begin function _ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE12_M_erase_auxESt23_Rb_tree_const_iteratorISA_ESI_
	.p2align	1
	.type	_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE12_M_erase_auxESt23_Rb_tree_const_iteratorISA_ESI_,@function
_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE12_M_erase_auxESt23_Rb_tree_const_iteratorISA_ESI_: # @_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE12_M_erase_auxESt23_Rb_tree_const_iteratorISA_ESI_
.Lfunc_begin54:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception54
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
	mv	s4, a0
	lw	a0, 16(a0)
	mv	s2, a2
	mv	s0, a1
	addi	s3, s4, 8
	bne	a0, a1, .LBB152_4
# %bb.1:
	bne	s3, s2, .LBB152_4
# %bb.2:
	lw	a1, 12(s4)
.Ltmp873:
	mv	a0, s4
	call	_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE8_M_eraseEPSt13_Rb_tree_nodeISA_E
.Ltmp874:
# %bb.3:
	sw	zero, 12(s4)
	sw	s2, 16(s4)
	sw	s2, 20(s4)
	sw	zero, 24(s4)
	j	.LBB152_9
.LBB152_4:
	beq	s0, s2, .LBB152_9
.LBB152_5:                              # =>This Inner Loop Header: Depth=1
	mv	a0, s0
	call	_ZSt18_Rb_tree_incrementPKSt18_Rb_tree_node_base
	mv	s1, a0
	mv	a0, s0
	mv	a1, s3
	call	_ZSt28_Rb_tree_rebalance_for_erasePSt18_Rb_tree_node_baseRS_
	mv	s0, a0
	lw	a1, 24(a0)
	addi	a0, a0, 32
	beq	a1, a0, .LBB152_7
# %bb.6:                                #   in Loop: Header=BB152_5 Depth=1
	lw	a0, 20(s0)
	lw	a2, 0(a0)
	lw	a3, 32(s0)
	lw	a4, 12(a2)
	addi	a2, a3, 1
.Ltmp867:
	li	a3, 1
	jalr	a4
.Ltmp868:
.LBB152_7:                              #   in Loop: Header=BB152_5 Depth=1
	lw	a0, 0(s4)
	lw	a1, 0(a0)
	lw	a4, 12(a1)
.Ltmp870:
	li	a2, 48
	li	a3, 4
	mv	a1, s0
	jalr	a4
.Ltmp871:
# %bb.8:                                #   in Loop: Header=BB152_5 Depth=1
	lw	a0, 24(s4)
	addi	a0, a0, -1
	sw	a0, 24(s4)
	mv	s0, s1
	bne	s1, s2, .LBB152_5
.LBB152_9:
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB152_10:
.Ltmp875:
	call	__clang_call_terminate
.LBB152_11:
.Ltmp869:
	call	__clang_call_terminate
.LBB152_12:
.Ltmp872:
	call	__clang_call_terminate
.Lfunc_end152:
	.size	_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE12_M_erase_auxESt23_Rb_tree_const_iteratorISA_ESI_, .Lfunc_end152-_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE12_M_erase_auxESt23_Rb_tree_const_iteratorISA_ESI_
	.cfi_endproc
	.section	.gcc_except_table._ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE12_M_erase_auxESt23_Rb_tree_const_iteratorISA_ESI_,"aG",@progbits,_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE12_M_erase_auxESt23_Rb_tree_const_iteratorISA_ESI_,comdat
	.p2align	2, 0x0
GCC_except_table152:
.Lexception54:
	.byte	255                             # @LPStart Encoding = omit
	.byte	155                             # @TType Encoding = indirect pcrel sdata4
	.uleb128 .Lttbase35-.Lttbaseref35
.Lttbaseref35:
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end54-.Lcst_begin54
.Lcst_begin54:
	.word	.Ltmp873-.Lfunc_begin54         # >> Call Site 1 <<
	.word	.Ltmp874-.Ltmp873               #   Call between .Ltmp873 and .Ltmp874
	.word	.Ltmp875-.Lfunc_begin54         #     jumps to .Ltmp875
	.byte	1                               #   On action: 1
	.word	.Ltmp867-.Lfunc_begin54         # >> Call Site 2 <<
	.word	.Ltmp868-.Ltmp867               #   Call between .Ltmp867 and .Ltmp868
	.word	.Ltmp869-.Lfunc_begin54         #     jumps to .Ltmp869
	.byte	1                               #   On action: 1
	.word	.Ltmp870-.Lfunc_begin54         # >> Call Site 3 <<
	.word	.Ltmp871-.Ltmp870               #   Call between .Ltmp870 and .Ltmp871
	.word	.Ltmp872-.Lfunc_begin54         #     jumps to .Ltmp872
	.byte	1                               #   On action: 1
.Lcst_end54:
	.byte	1                               # >> Action Record 1 <<
                                        #   Catch TypeInfo 1
	.byte	0                               #   No further actions
	.p2align	2, 0x0
                                        # >> Catch TypeInfos <<
	.word	0                               # TypeInfo 1
.Lttbase35:
	.p2align	2, 0x0
                                        # -- End function
	.text
	.p2align	1                               # -- Begin function _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_5EEEEED0Ev
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_5EEEEED0Ev,@function
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_5EEEEED0Ev: # @"_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_5EEEEED0Ev"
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
.Lfunc_end153:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_5EEEEED0Ev, .Lfunc_end153-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_5EEEEED0Ev
                                        # -- End function
	.p2align	1                               # -- Begin function _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_5EEEEE6_M_runEv
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_5EEEEE6_M_runEv,@function
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_5EEEEE6_M_runEv: # @"_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_5EEEEE6_M_runEv"
# %bb.0:
	ret
.Lfunc_end154:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_5EEEEE6_M_runEv, .Lfunc_end154-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_5EEEEE6_M_runEv
                                        # -- End function
	.section	.text._ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EED2Ev,"axG",@progbits,_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EED2Ev,comdat
	.weak	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EED2Ev # -- Begin function _ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EED2Ev
	.p2align	1
	.type	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EED2Ev,@function
_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EED2Ev: # @_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EED2Ev
# %bb.0:
	ret
.Lfunc_end155:
	.size	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EED2Ev, .Lfunc_end155-_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EED2Ev
                                        # -- End function
	.section	.text._ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev,"axG",@progbits,_ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev,comdat
	.weak	_ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev # -- Begin function _ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev
	.p2align	1
	.type	_ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev,@function
_ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev: # @_ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev
# %bb.0:
	tail	_ZdlPv
.Lfunc_end156:
	.size	_ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev, .Lfunc_end156-_ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev
                                        # -- End function
	.section	.text._ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv,"axG",@progbits,_ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv,comdat
	.weak	_ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv # -- Begin function _ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv
	.p2align	1
	.type	_ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv,@function
_ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv: # @_ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv
	.cfi_startproc
# %bb.0:
	ret
.Lfunc_end157:
	.size	_ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv, .Lfunc_end157-_ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv,"axG",@progbits,_ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv,comdat
	.weak	_ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv # -- Begin function _ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv
	.p2align	1
	.type	_ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv,@function
_ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv: # @_ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv
	.cfi_startproc
# %bb.0:
	tail	_ZdlPv
.Lfunc_end158:
	.size	_ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv, .Lfunc_end158-_ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info,"axG",@progbits,_ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info,comdat
	.weak	_ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info # -- Begin function _ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info
	.p2align	1
	.type	_ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info,@function
_ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info: # @_ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info
# %bb.0:
	lui	a2, %hi(_ZZNSt19_Sp_make_shared_tag5_S_tiEvE5__tag)
	addi	a2, a2, %lo(_ZZNSt19_Sp_make_shared_tag5_S_tiEvE5__tag)
	addi	a0, a0, 12
	beq	a1, a2, .LBB159_5
# %bb.1:
	lw	a2, 4(a1)
	lui	a1, %hi(_ZTSSt19_Sp_make_shared_tag)
	addi	a1, a1, %lo(_ZTSSt19_Sp_make_shared_tag)
	beq	a2, a1, .LBB159_5
# %bb.2:
	lbu	a1, 0(a2)
	li	a3, 42
	beq	a1, a3, .LBB159_4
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
	beqz	a1, .LBB159_5
.LBB159_4:
	li	a0, 0
.LBB159_5:
	ret
.Lfunc_end159:
	.size	_ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info, .Lfunc_end159-_ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info
                                        # -- End function
	.section	.text._ZNSt3any17_Manager_internalIiE9_S_manageENS_3_OpEPKS_PNS_4_ArgE,"axG",@progbits,_ZNSt3any17_Manager_internalIiE9_S_manageENS_3_OpEPKS_PNS_4_ArgE,comdat
	.weak	_ZNSt3any17_Manager_internalIiE9_S_manageENS_3_OpEPKS_PNS_4_ArgE # -- Begin function _ZNSt3any17_Manager_internalIiE9_S_manageENS_3_OpEPKS_PNS_4_ArgE
	.p2align	1
	.type	_ZNSt3any17_Manager_internalIiE9_S_manageENS_3_OpEPKS_PNS_4_ArgE,@function
_ZNSt3any17_Manager_internalIiE9_S_manageENS_3_OpEPKS_PNS_4_ArgE: # @_ZNSt3any17_Manager_internalIiE9_S_manageENS_3_OpEPKS_PNS_4_ArgE
# %bb.0:
	li	a3, 1
	blt	a3, a0, .LBB160_4
# %bb.1:
	beqz	a0, .LBB160_7
# %bb.2:
	li	a1, 1
	bne	a0, a1, .LBB160_9
# %bb.3:
	lui	a0, %hi(_ZTIi)
	addi	a0, a0, %lo(_ZTIi)
	sw	a0, 0(a2)
	ret
.LBB160_4:
	li	a3, 2
	beq	a0, a3, .LBB160_8
# %bb.5:
	li	a3, 4
	bne	a0, a3, .LBB160_9
# %bb.6:
	lw	a0, 0(a2)
	lw	a3, 4(a1)
	sw	a3, 4(a0)
	lw	a0, 0(a1)
	lw	a2, 0(a2)
	sw	a0, 0(a2)
	sw	zero, 0(a1)
	ret
.LBB160_7:
	addi	a1, a1, 4
	sw	a1, 0(a2)
	ret
.LBB160_8:
	lw	a0, 0(a2)
	lw	a3, 4(a1)
	sw	a3, 4(a0)
	lw	a0, 0(a1)
	lw	a1, 0(a2)
	sw	a0, 0(a1)
.LBB160_9:
	ret
.Lfunc_end160:
	.size	_ZNSt3any17_Manager_internalIiE9_S_manageENS_3_OpEPKS_PNS_4_ArgE, .Lfunc_end160-_ZNSt3any17_Manager_internalIiE9_S_manageENS_3_OpEPKS_PNS_4_ArgE
                                        # -- End function
	.section	.text._ZSt20__throw_bad_any_castv,"axG",@progbits,_ZSt20__throw_bad_any_castv,comdat
	.weak	_ZSt20__throw_bad_any_castv     # -- Begin function _ZSt20__throw_bad_any_castv
	.p2align	1
	.type	_ZSt20__throw_bad_any_castv,@function
_ZSt20__throw_bad_any_castv:            # @_ZSt20__throw_bad_any_castv
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	.cfi_offset ra, -4
	li	a0, 4
	call	__cxa_allocate_exception
	lui	a1, %hi(_ZTVSt12bad_any_cast+8)
	addi	a1, a1, %lo(_ZTVSt12bad_any_cast+8)
	sw	a1, 0(a0)
	lui	a1, %hi(_ZTISt12bad_any_cast)
	addi	a1, a1, %lo(_ZTISt12bad_any_cast)
	lui	a2, %hi(_ZNSt8bad_castD2Ev)
	addi	a2, a2, %lo(_ZNSt8bad_castD2Ev)
	call	__cxa_throw
.Lfunc_end161:
	.size	_ZSt20__throw_bad_any_castv, .Lfunc_end161-_ZSt20__throw_bad_any_castv
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSt3any17_Manager_externalINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE9_S_manageENS_3_OpEPKS_PNS_4_ArgE,"axG",@progbits,_ZNSt3any17_Manager_externalINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE9_S_manageENS_3_OpEPKS_PNS_4_ArgE,comdat
	.weak	_ZNSt3any17_Manager_externalINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE9_S_manageENS_3_OpEPKS_PNS_4_ArgE # -- Begin function _ZNSt3any17_Manager_externalINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE9_S_manageENS_3_OpEPKS_PNS_4_ArgE
	.p2align	1
	.type	_ZNSt3any17_Manager_externalINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE9_S_manageENS_3_OpEPKS_PNS_4_ArgE,@function
_ZNSt3any17_Manager_externalINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE9_S_manageENS_3_OpEPKS_PNS_4_ArgE: # @_ZNSt3any17_Manager_externalINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE9_S_manageENS_3_OpEPKS_PNS_4_ArgE
.Lfunc_begin55:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception55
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
	li	a3, 4
	bltu	a3, a0, .LBB162_19
# %bb.1:
	slli	a0, a0, 2
	lui	a3, %hi(.LJTI162_0)
	addi	a3, a3, %lo(.LJTI162_0)
	add	a0, a0, a3
	lw	a0, 0(a0)
	lw	s0, 4(a1)
	jr	a0
.LBB162_2:
	sw	s0, 0(a2)
	j	.LBB162_19
.LBB162_3:
	lw	a0, 0(a2)
	sw	s0, 4(a0)
	lw	a0, 0(a1)
	lw	a2, 0(a2)
	sw	a0, 0(a2)
	sw	zero, 0(a1)
	j	.LBB162_19
.LBB162_4:
	mv	s6, a1
	mv	s5, a2
	li	a0, 24
	call	_Znwj
	mv	s2, a0
	addi	s4, a0, 8
	sw	s4, 0(a0)
	lw	s1, 4(s0)
	lw	s3, 0(s0)
	li	a0, 16
	bltu	s1, a0, .LBB162_9
# %bb.5:
	bltz	s1, .LBB162_22
# %bb.6:
	addi	a0, s1, 1
	bltz	a0, .LBB162_20
# %bb.7:
.Ltmp876:
	call	_Znwj
.Ltmp877:
# %bb.8:
	mv	s4, a0
	sw	a0, 0(s2)
	sw	s1, 8(s2)
.LBB162_9:
	mv	a0, s5
	mv	a1, s6
	beqz	s1, .LBB162_18
# %bb.10:
	li	a2, 1
	bne	s1, a2, .LBB162_17
# %bb.11:
	lbu	a2, 0(s3)
	sb	a2, 0(s4)
	j	.LBB162_18
.LBB162_12:
	beqz	s0, .LBB162_19
# %bb.13:
	lw	a0, 0(s0)
	addi	a1, s0, 8
	beq	a0, a1, .LBB162_15
# %bb.14:
	call	_ZdlPv
.LBB162_15:
	mv	a0, s0
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	lw	s5, 4(sp)                       # 4-byte Folded Reload
	lw	s6, 0(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
	tail	_ZdlPv
.LBB162_16:
	lui	a0, %hi(_ZTINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE)
	addi	a0, a0, %lo(_ZTINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE)
	sw	a0, 0(a2)
	j	.LBB162_19
.LBB162_17:
	mv	a0, s4
	mv	a1, s3
	mv	a2, s1
	call	memcpy
	mv	a1, s6
	mv	a0, s5
.LBB162_18:
	lw	a2, 0(a0)
	sw	s1, 4(s2)
	add	s1, s1, s4
	sb	zero, 0(s1)
	sw	s2, 4(a2)
	lw	a1, 0(a1)
	lw	a0, 0(a0)
	sw	a1, 0(a0)
.LBB162_19:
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
.LBB162_20:
.Ltmp878:
	call	_ZSt17__throw_bad_allocv
.Ltmp879:
# %bb.21:
.LBB162_22:
.Ltmp880:
	lui	a0, %hi(.L.str.19)
	addi	a0, a0, %lo(.L.str.19)
	call	_ZSt20__throw_length_errorPKc
.Ltmp881:
# %bb.23:
.LBB162_24:
.Ltmp882:
	mv	s0, a0
	mv	a0, s2
	call	_ZdlPv
	mv	a0, s0
	call	_Unwind_Resume
.Lfunc_end162:
	.size	_ZNSt3any17_Manager_externalINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE9_S_manageENS_3_OpEPKS_PNS_4_ArgE, .Lfunc_end162-_ZNSt3any17_Manager_externalINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE9_S_manageENS_3_OpEPKS_PNS_4_ArgE
	.cfi_endproc
	.section	.rodata._ZNSt3any17_Manager_externalINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE9_S_manageENS_3_OpEPKS_PNS_4_ArgE,"aG",@progbits,_ZNSt3any17_Manager_externalINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE9_S_manageENS_3_OpEPKS_PNS_4_ArgE,comdat
	.p2align	2, 0x0
.LJTI162_0:
	.word	.LBB162_2
	.word	.LBB162_16
	.word	.LBB162_4
	.word	.LBB162_12
	.word	.LBB162_3
	.section	.gcc_except_table._ZNSt3any17_Manager_externalINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE9_S_manageENS_3_OpEPKS_PNS_4_ArgE,"aG",@progbits,_ZNSt3any17_Manager_externalINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE9_S_manageENS_3_OpEPKS_PNS_4_ArgE,comdat
	.p2align	2, 0x0
GCC_except_table162:
.Lexception55:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end55-.Lcst_begin55
.Lcst_begin55:
	.word	.Lfunc_begin55-.Lfunc_begin55   # >> Call Site 1 <<
	.word	.Ltmp876-.Lfunc_begin55         #   Call between .Lfunc_begin55 and .Ltmp876
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp876-.Lfunc_begin55         # >> Call Site 2 <<
	.word	.Ltmp877-.Ltmp876               #   Call between .Ltmp876 and .Ltmp877
	.word	.Ltmp882-.Lfunc_begin55         #     jumps to .Ltmp882
	.byte	0                               #   On action: cleanup
	.word	.Ltmp877-.Lfunc_begin55         # >> Call Site 3 <<
	.word	.Ltmp878-.Ltmp877               #   Call between .Ltmp877 and .Ltmp878
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp878-.Lfunc_begin55         # >> Call Site 4 <<
	.word	.Ltmp881-.Ltmp878               #   Call between .Ltmp878 and .Ltmp881
	.word	.Ltmp882-.Lfunc_begin55         #     jumps to .Ltmp882
	.byte	0                               #   On action: cleanup
	.word	.Ltmp881-.Lfunc_begin55         # >> Call Site 5 <<
	.word	.Lfunc_end162-.Ltmp881          #   Call between .Ltmp881 and .Lfunc_end162
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end55:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSt12bad_any_castD0Ev,"axG",@progbits,_ZNSt12bad_any_castD0Ev,comdat
	.weak	_ZNSt12bad_any_castD0Ev         # -- Begin function _ZNSt12bad_any_castD0Ev
	.p2align	1
	.type	_ZNSt12bad_any_castD0Ev,@function
_ZNSt12bad_any_castD0Ev:                # @_ZNSt12bad_any_castD0Ev
# %bb.0:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	mv	s0, a0
	call	_ZNSt8bad_castD2Ev
	mv	a0, s0
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	tail	_ZdlPv
.Lfunc_end163:
	.size	_ZNSt12bad_any_castD0Ev, .Lfunc_end163-_ZNSt12bad_any_castD0Ev
                                        # -- End function
	.section	.text._ZNKSt12bad_any_cast4whatEv,"axG",@progbits,_ZNKSt12bad_any_cast4whatEv,comdat
	.weak	_ZNKSt12bad_any_cast4whatEv     # -- Begin function _ZNKSt12bad_any_cast4whatEv
	.p2align	1
	.type	_ZNKSt12bad_any_cast4whatEv,@function
_ZNKSt12bad_any_cast4whatEv:            # @_ZNKSt12bad_any_cast4whatEv
# %bb.0:
	lui	a0, %hi(.L.str.41)
	addi	a0, a0, %lo(.L.str.41)
	ret
.Lfunc_end164:
	.size	_ZNKSt12bad_any_cast4whatEv, .Lfunc_end164-_ZNKSt12bad_any_cast4whatEv
                                        # -- End function
	.text
	.p2align	1                               # -- Begin function _ZNSt13stop_callbackIZ4mainE3$_0E8_Cb_impl10_S_executeEPNSt10stop_token8_Stop_cbE
	.type	_ZNSt13stop_callbackIZ4mainE3$_0E8_Cb_impl10_S_executeEPNSt10stop_token8_Stop_cbE,@function
_ZNSt13stop_callbackIZ4mainE3$_0E8_Cb_impl10_S_executeEPNSt10stop_token8_Stop_cbE: # @"_ZNSt13stop_callbackIZ4mainE3$_0E8_Cb_impl10_S_executeEPNSt10stop_token8_Stop_cbE"
.Lfunc_begin56:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception56
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	.cfi_offset ra, -4
.Ltmp883:
	lui	a0, %hi(_ZSt4cout)
	addi	a0, a0, %lo(_ZSt4cout)
	lui	a1, %hi(.L.str.45)
	addi	a1, a1, %lo(.L.str.45)
	li	a2, 8
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp884:
# %bb.1:
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.LBB165_2:
.Ltmp885:
	call	__clang_call_terminate
.Lfunc_end165:
	.size	_ZNSt13stop_callbackIZ4mainE3$_0E8_Cb_impl10_S_executeEPNSt10stop_token8_Stop_cbE, .Lfunc_end165-_ZNSt13stop_callbackIZ4mainE3$_0E8_Cb_impl10_S_executeEPNSt10stop_token8_Stop_cbE
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table165:
.Lexception56:
	.byte	255                             # @LPStart Encoding = omit
	.byte	155                             # @TType Encoding = indirect pcrel sdata4
	.uleb128 .Lttbase36-.Lttbaseref36
.Lttbaseref36:
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end56-.Lcst_begin56
.Lcst_begin56:
	.word	.Ltmp883-.Lfunc_begin56         # >> Call Site 1 <<
	.word	.Ltmp884-.Ltmp883               #   Call between .Ltmp883 and .Ltmp884
	.word	.Ltmp885-.Lfunc_begin56         #     jumps to .Ltmp885
	.byte	1                               #   On action: 1
.Lcst_end56:
	.byte	1                               # >> Action Record 1 <<
                                        #   Catch TypeInfo 1
	.byte	0                               #   No further actions
	.p2align	2, 0x0
                                        # >> Catch TypeInfos <<
	.word	0                               # TypeInfo 1
.Lttbase36:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSt10stop_token13_Stop_state_t18_M_remove_callbackEPNS_8_Stop_cbE,"axG",@progbits,_ZNSt10stop_token13_Stop_state_t18_M_remove_callbackEPNS_8_Stop_cbE,comdat
	.weak	_ZNSt10stop_token13_Stop_state_t18_M_remove_callbackEPNS_8_Stop_cbE # -- Begin function _ZNSt10stop_token13_Stop_state_t18_M_remove_callbackEPNS_8_Stop_cbE
	.p2align	1
	.type	_ZNSt10stop_token13_Stop_state_t18_M_remove_callbackEPNS_8_Stop_cbE,@function
_ZNSt10stop_token13_Stop_state_t18_M_remove_callbackEPNS_8_Stop_cbE: # @_ZNSt10stop_token13_Stop_state_t18_M_remove_callbackEPNS_8_Stop_cbE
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
	mv	s1, a0
	lw	a0, 4(a0)
	mv	s2, a1
	addi	s0, s1, 4
	andi	a1, a0, 2
	beqz	a1, .LBB166_2
.LBB166_1:                              # =>This Inner Loop Header: Depth=1
	call	sched_yield
	lw	a0, 4(s1)
	andi	a1, a0, 2
	bnez	a1, .LBB166_1
.LBB166_2:                              # =>This Loop Header: Depth=1
                                        #     Child Loop BB166_16 Depth 2
	ori	a2, a0, 2
.LBB166_16:                             #   Parent Loop BB166_2 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	lr.w.aq	a1, (s0)
	bne	a1, a0, .LBB166_18
# %bb.17:                               #   in Loop: Header=BB166_16 Depth=2
	sc.w	a3, a2, (s0)
	bnez	a3, .LBB166_16
.LBB166_18:                             #   in Loop: Header=BB166_2 Depth=1
	beq	a1, a0, .LBB166_4
# %bb.3:                                #   in Loop: Header=BB166_2 Depth=1
	mv	a0, a1
	andi	a1, a1, 2
	bnez	a1, .LBB166_1
	j	.LBB166_2
.LBB166_4:
	lw	a0, 8(s1)
	beq	a0, s2, .LBB166_8
# %bb.5:
	lw	a0, 4(s2)
	beqz	a0, .LBB166_12
# %bb.6:
	lw	a1, 8(s2)
	sw	a1, 8(a0)
	beqz	a1, .LBB166_10
# %bb.7:
	sw	a0, 4(a1)
	j	.LBB166_10
.LBB166_8:
	lw	a0, 8(s2)
	sw	a0, 8(s1)
	beqz	a0, .LBB166_10
# %bb.9:
	sw	zero, 4(a0)
.LBB166_10:
	li	a0, -2
	amoadd.w.rl	zero, a0, (s0)
.LBB166_11:
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	lw	s1, 4(sp)                       # 4-byte Folded Reload
	lw	s2, 0(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.LBB166_12:
	li	a0, -2
	amoadd.w.rl	zero, a0, (s0)
	lw	s0, 12(s1)
	call	pthread_self
	bne	s0, a0, .LBB166_15
# %bb.13:
	lw	a0, 12(s2)
	beqz	a0, .LBB166_11
# %bb.14:
	li	a1, 1
	sb	a1, 0(a0)
	j	.LBB166_11
.LBB166_15:
	addi	a0, s2, 16
	mv	a1, a0
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	lw	s1, 4(sp)                       # 4-byte Folded Reload
	lw	s2, 0(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	tail	_ZSt26__atomic_wait_address_bareIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_EvPKiT_
.Lfunc_end166:
	.size	_ZNSt10stop_token13_Stop_state_t18_M_remove_callbackEPNS_8_Stop_cbE, .Lfunc_end166-_ZNSt10stop_token13_Stop_state_t18_M_remove_callbackEPNS_8_Stop_cbE
	.cfi_endproc
                                        # -- End function
	.text
	.p2align	1                               # -- Begin function _GLOBAL__sub_I_library.cpp
	.type	_GLOBAL__sub_I_library.cpp,@function
_GLOBAL__sub_I_library.cpp:             # @_GLOBAL__sub_I_library.cpp
# %bb.0:
	lui	a0, %hi(_ZN1DD2Ev)
	addi	a0, a0, %lo(_ZN1DD2Ev)
	lui	a1, %hi(_ZL2st)
	addi	a1, a1, %lo(_ZL2st)
	lui	a2, %hi(__dso_handle)
	addi	a2, a2, %lo(__dso_handle)
	tail	__cxa_atexit
.Lfunc_end167:
	.size	_GLOBAL__sub_I_library.cpp, .Lfunc_end167-_GLOBAL__sub_I_library.cpp
                                        # -- End function
	.globl	_ZTH2tl                         # -- Begin function _ZTH2tl
	.p2align	1
	.type	_ZTH2tl,@function
_ZTH2tl:                                # @_ZTH2tl
# %bb.0:
	lui	a0, %tprel_hi(__tls_guard)
	add	a3, a0, tp, %tprel_add(__tls_guard)
	lbu	a0, %tprel_lo(__tls_guard)(a3)
	beqz	a0, .LBB168_2
# %bb.1:
	ret
.LBB168_2:
	li	a4, 1
	lui	a0, %hi(_ZN1DD2Ev)
	addi	a0, a0, %lo(_ZN1DD2Ev)
	lui	a1, %hi(__dso_handle)
	addi	a2, a1, %lo(__dso_handle)
	lui	a1, %tprel_hi(tl)
	add	a1, a1, tp, %tprel_add(tl)
	addi	a1, a1, %tprel_lo(tl)
	sb	a4, %tprel_lo(__tls_guard)(a3)
	tail	__cxa_thread_atexit
.Lfunc_end168:
	.size	_ZTH2tl, .Lfunc_end168-_ZTH2tl
                                        # -- End function
	.type	.L.str,@object                  # @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"tls"
	.size	.L.str, 4

	.type	tl,@object                      # @tl
	.section	.tdata,"awT",@progbits
	.globl	tl
	.p2align	2, 0x0
tl:
	.word	.L.str
	.size	tl, 4

	.hidden	__dso_handle
	.type	.L.str.1,@object                # @.str.1
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.1:
	.asciz	"static"
	.size	.L.str.1, 7

	.type	_ZL2st,@object                  # @_ZL2st
	.section	.sdata,"aw",@progbits
	.p2align	2, 0x0
_ZL2st:
	.word	.L.str.1
	.size	_ZL2st, 4

	.type	.L.str.3,@object                # @.str.3
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.3:
	.asciz	"\n"
	.size	.L.str.3, 2

	.type	.L.str.4,@object                # @.str.4
.L.str.4:
	.asciz	"kept"
	.size	.L.str.4, 5

	.type	.L.str.5,@object                # @.str.5
.L.str.5:
	.asciz	" "
	.size	.L.str.5, 2

	.type	.L.str.6,@object                # @.str.6
.L.str.6:
	.asciz	"ctx"
	.size	.L.str.6, 4

	.type	.L.str.7,@object                # @.str.7
.L.str.7:
	.asciz	"ran\n"
	.size	.L.str.7, 5

	.type	_ZTSSt12bad_any_cast,@object    # @_ZTSSt12bad_any_cast
	.section	.rodata._ZTSSt12bad_any_cast,"aG",@progbits,_ZTSSt12bad_any_cast,comdat
	.weak	_ZTSSt12bad_any_cast
_ZTSSt12bad_any_cast:
	.asciz	"St12bad_any_cast"
	.size	_ZTSSt12bad_any_cast, 17

	.type	_ZTISt12bad_any_cast,@object    # @_ZTISt12bad_any_cast
	.section	.rodata._ZTISt12bad_any_cast,"aG",@progbits,_ZTISt12bad_any_cast,comdat
	.weak	_ZTISt12bad_any_cast
	.p2align	2, 0x0
_ZTISt12bad_any_cast:
	.word	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.word	_ZTSSt12bad_any_cast
	.word	_ZTISt8bad_cast
	.size	_ZTISt12bad_any_cast, 12

	.type	.L.str.8,@object                # @.str.8
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.8:
	.asciz	"s"
	.size	.L.str.8, 2

	.type	_ZTSSt18bad_variant_access,@object # @_ZTSSt18bad_variant_access
	.section	.rodata._ZTSSt18bad_variant_access,"aG",@progbits,_ZTSSt18bad_variant_access,comdat
	.weak	_ZTSSt18bad_variant_access
_ZTSSt18bad_variant_access:
	.asciz	"St18bad_variant_access"
	.size	_ZTSSt18bad_variant_access, 23

	.type	_ZTISt18bad_variant_access,@object # @_ZTISt18bad_variant_access
	.section	.rodata._ZTISt18bad_variant_access,"aG",@progbits,_ZTISt18bad_variant_access,comdat
	.weak	_ZTISt18bad_variant_access
	.p2align	2, 0x0
_ZTISt18bad_variant_access:
	.word	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.word	_ZTSSt18bad_variant_access
	.word	_ZTISt9exception
	.size	_ZTISt18bad_variant_access, 12

	.type	_ZTSSt19bad_optional_access,@object # @_ZTSSt19bad_optional_access
	.section	.rodata._ZTSSt19bad_optional_access,"aG",@progbits,_ZTSSt19bad_optional_access,comdat
	.weak	_ZTSSt19bad_optional_access
_ZTSSt19bad_optional_access:
	.asciz	"St19bad_optional_access"
	.size	_ZTSSt19bad_optional_access, 24

	.type	_ZTISt19bad_optional_access,@object # @_ZTISt19bad_optional_access
	.section	.rodata._ZTISt19bad_optional_access,"aG",@progbits,_ZTISt19bad_optional_access,comdat
	.weak	_ZTISt19bad_optional_access
	.p2align	2, 0x0
_ZTISt19bad_optional_access:
	.word	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.word	_ZTSSt19bad_optional_access
	.word	_ZTISt9exception
	.size	_ZTISt19bad_optional_access, 12

	.type	.L.str.9,@object                # @.str.9
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.9:
	.asciz	"1101"
	.size	.L.str.9, 5

	.type	.L.str.10,@object               # @.str.10
.L.str.10:
	.asciz	"12x"
	.size	.L.str.10, 4

	.type	.L.str.11,@object               # @.str.11
.L.str.11:
	.asciz	"2.5e3"
	.size	.L.str.11, 6

	.type	.L.str.12,@object               # @.str.12
.L.str.12:
	.asciz	"-99999999999"
	.size	.L.str.12, 13

	.type	.L.str.13,@object               # @.str.13
.L.str.13:
	.asciz	"ff"
	.size	.L.str.13, 3

	.type	.L.str.14,@object               # @.str.14
.L.str.14:
	.asciz	"zz"
	.size	.L.str.14, 3

	.type	.L.str.15,@object               # @.str.15
.L.str.15:
	.asciz	"99999999999"
	.size	.L.str.15, 12

	.type	.L.str.16,@object               # @.str.16
.L.str.16:
	.asciz	"ab"
	.size	.L.str.16, 3

	.type	.L.str.17,@object               # @.str.17
.L.str.17:
	.asciz	"~%s\n"
	.size	.L.str.17, 5

	.type	.L.str.18,@object               # @.str.18
.L.str.18:
	.asciz	"basic_string: construction from null is not valid"
	.size	.L.str.18, 50

	.type	.L.str.19,@object               # @.str.19
.L.str.19:
	.asciz	"basic_string::_M_create"
	.size	.L.str.19, 24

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

	.type	.L.str.20,@object               # @.str.20
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.20:
	.asciz	"default"
	.size	.L.str.20, 8

	.type	_ZTV8counting,@object           # @_ZTV8counting
	.section	.rodata._ZTV8counting,"aG",@progbits,_ZTV8counting,comdat
	.weak	_ZTV8counting
	.p2align	2, 0x0
_ZTV8counting:
	.word	0
	.word	_ZTI8counting
	.word	_ZNSt3pmr15memory_resourceD2Ev
	.word	_ZN8countingD0Ev
	.word	_ZN8counting11do_allocateEjj
	.word	_ZN8counting13do_deallocateEPvjj
	.word	_ZNK8counting11do_is_equalERKNSt3pmr15memory_resourceE
	.size	_ZTV8counting, 28

	.type	_ZTS8counting,@object           # @_ZTS8counting
	.section	.rodata._ZTS8counting,"aG",@progbits,_ZTS8counting,comdat
	.weak	_ZTS8counting
_ZTS8counting:
	.asciz	"8counting"
	.size	_ZTS8counting, 10

	.type	_ZTI8counting,@object           # @_ZTI8counting
	.section	.rodata._ZTI8counting,"aG",@progbits,_ZTI8counting,comdat
	.weak	_ZTI8counting
	.p2align	2, 0x0
_ZTI8counting:
	.word	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.word	_ZTS8counting
	.word	_ZTINSt3pmr15memory_resourceE
	.size	_ZTI8counting, 12

	.type	.L.str.21,@object               # @.str.21
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.21:
	.asciz	"vector::_M_realloc_insert"
	.size	.L.str.21, 26

	.type	.L.str.22,@object               # @.str.22
.L.str.22:
	.asciz	"basic_string::_M_replace"
	.size	.L.str.22, 25

	.type	.L.str.23,@object               # @.str.23
.L.str.23:
	.asciz	": "
	.size	.L.str.23, 3

	.type	.L.str.25,@object               # @.str.25
.L.str.25:
	.asciz	"%s: __pos (which is %zu) > this->size() (which is %zu)"
	.size	.L.str.25, 55

	.type	.L.str.27,@object               # @.str.27
.L.str.27:
	.asciz	"std::get: wrong index for variant"
	.size	.L.str.27, 34

	.type	_ZTVSt18bad_variant_access,@object # @_ZTVSt18bad_variant_access
	.section	.rodata._ZTVSt18bad_variant_access,"aG",@progbits,_ZTVSt18bad_variant_access,comdat
	.weak	_ZTVSt18bad_variant_access
	.p2align	2, 0x0
_ZTVSt18bad_variant_access:
	.word	0
	.word	_ZTISt18bad_variant_access
	.word	_ZNSt9exceptionD2Ev
	.word	_ZNSt18bad_variant_accessD0Ev
	.word	_ZNKSt18bad_variant_access4whatEv
	.size	_ZTVSt18bad_variant_access, 20

	.type	_ZTVSt19bad_optional_access,@object # @_ZTVSt19bad_optional_access
	.section	.rodata._ZTVSt19bad_optional_access,"aG",@progbits,_ZTVSt19bad_optional_access,comdat
	.weak	_ZTVSt19bad_optional_access
	.p2align	2, 0x0
_ZTVSt19bad_optional_access:
	.word	0
	.word	_ZTISt19bad_optional_access
	.word	_ZNSt9exceptionD2Ev
	.word	_ZNSt19bad_optional_accessD0Ev
	.word	_ZNKSt19bad_optional_access4whatEv
	.size	_ZTVSt19bad_optional_access, 20

	.type	.L.str.28,@object               # @.str.28
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.28:
	.asciz	"bad optional access"
	.size	.L.str.28, 20

	.type	.L.str.29,@object               # @.str.29
.L.str.29:
	.asciz	"stoi"
	.size	.L.str.29, 5

	.type	.L.str.30,@object               # @.str.30
.L.str.30:
	.asciz	"stod"
	.size	.L.str.30, 5

	.type	.L.str.31,@object               # @.str.31
.L.str.31:
	.asciz	"stoll"
	.size	.L.str.31, 6

	.type	.L.str.32,@object               # @.str.32
.L.str.32:
	.asciz	"stoul"
	.size	.L.str.32, 6

	.type	.L.str.33,@object               # @.str.33
.L.str.33:
	.asciz	"%f"
	.size	.L.str.33, 3

	.type	.L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits,@object # @__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits
.L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits:
	.asciz	"00010203040506070809101112131415161718192021222324252627282930313233343536373839404142434445464748495051525354555657585960616263646566676869707172737475767778798081828384858687888990919293949596979899"
	.size	.L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits, 201

	.type	.L.str.34,@object               # @.str.34
	.section	.rodata.str4.4,"aMS",@progbits,4
	.p2align	2, 0x0
.L.str.34:
	.word	37                              # 0x25
	.word	100                             # 0x64
	.word	0                               # 0x0
	.size	.L.str.34, 12

	.type	.L.str.35,@object               # @.str.35
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.35:
	.asciz	"vector::_M_range_check: __n (which is %zu) >= this->size() (which is %zu)"
	.size	.L.str.35, 74

	.type	.L.str.36,@object               # @.str.36
.L.str.36:
	.asciz	"vector::reserve"
	.size	.L.str.36, 16

	.type	.L.str.37,@object               # @.str.37
.L.str.37:
	.asciz	"basic_string::substr"
	.size	.L.str.37, 21

	.type	.L.str.38,@object               # @.str.38
.L.str.38:
	.asciz	"basic_string::basic_string"
	.size	.L.str.38, 27

	.type	.L.str.39,@object               # @.str.39
.L.str.39:
	.asciz	"once"
	.size	.L.str.39, 5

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

	.type	_ZTSNSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEE,@object # @"_ZTSNSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEE"
	.section	.rodata,"a",@progbits
_ZTSNSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEE:
	.asciz	"NSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEE"
	.size	_ZTSNSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEE, 141

	.type	_ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEE,@object # @"_ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEE"
	.p2align	2, 0x0
_ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEE:
	.word	_ZTVN10__cxxabiv117__class_type_infoE+8
	.word	_ZTSNSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEE
	.size	_ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEE, 8

	.type	.L.str.40,@object               # @.str.40
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.40:
	.asciz	"std::future_error: "
	.size	.L.str.40, 20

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

	.type	_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE,@object # @"_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE"
	.section	.rodata,"a",@progbits
	.p2align	2, 0x0
_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE:
	.word	0
	.word	_ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE
	.word	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EED2Ev
	.word	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev
	.word	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv
	.word	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv
	.word	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info
	.size	_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE, 28

	.type	_ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE,@object # @"_ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE"
_ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE:
	.asciz	"St23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE"
	.size	_ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE, 149

	.type	_ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE,@object # @"_ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE"
	.p2align	2, 0x0
_ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE:
	.word	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.word	_ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE
	.word	_ZTISt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE
	.size	_ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE, 12

	.type	_ZTVNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEE,@object # @"_ZTVNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEE"
	.p2align	2, 0x0
_ZTVNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEE:
	.word	0
	.word	_ZTINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEE
	.word	_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiED2Ev
	.word	_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiED0Ev
	.word	_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiE17_M_complete_asyncEv
	.word	_ZNKSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiE21_M_is_deferred_futureEv
	.size	_ZTVNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEE, 24

	.type	_ZTSNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEE,@object # @"_ZTSNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEE"
_ZTSNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEE:
	.asciz	"NSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEE"
	.size	_ZTSNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEE, 86

	.type	_ZTINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEE,@object # @"_ZTINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEE"
	.p2align	2, 0x0
_ZTINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEE:
	.word	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.word	_ZTSNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEE
	.word	_ZTINSt13__future_base13_State_baseV2E
	.size	_ZTINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEE, 12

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

	.type	_ZTVNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE,@object # @_ZTVNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE
	.section	.rodata._ZTVNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE,"aG",@progbits,_ZTVNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE,comdat
	.weak	_ZTVNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE
	.p2align	2, 0x0
_ZTVNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE:
	.word	0
	.word	_ZTINSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE
	.word	_ZNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE10_M_destroyEv
	.word	_ZNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev
	.word	_ZNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED0Ev
	.size	_ZTVNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE, 20

	.type	_ZTSNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE,@object # @_ZTSNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE
	.section	.rodata._ZTSNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE,"aG",@progbits,_ZTSNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE,comdat
	.weak	_ZTSNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE
_ZTSNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE:
	.asciz	"NSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE"
	.size	_ZTSNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE, 82

	.type	_ZTINSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE,@object # @_ZTINSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE
	.section	.rodata._ZTINSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE,"aG",@progbits,_ZTINSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE,comdat
	.weak	_ZTINSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE
	.p2align	2, 0x0
_ZTINSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE:
	.word	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.word	_ZTSNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE
	.word	_ZTINSt13__future_base12_Result_baseE
	.size	_ZTINSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE, 12

	.type	_ZTSNSt13__future_base13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOS7_EE,@object # @_ZTSNSt13__future_base13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOS7_EE
	.section	.rodata._ZTSNSt13__future_base13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOS7_EE,"aG",@progbits,_ZTSNSt13__future_base13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOS7_EE,comdat
	.weak	_ZTSNSt13__future_base13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOS7_EE
_ZTSNSt13__future_base13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOS7_EE:
	.asciz	"NSt13__future_base13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOS7_EE"
	.size	_ZTSNSt13__future_base13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOS7_EE, 101

	.type	_ZTINSt13__future_base13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOS7_EE,@object # @_ZTINSt13__future_base13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOS7_EE
	.section	.rodata._ZTINSt13__future_base13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOS7_EE,"aG",@progbits,_ZTINSt13__future_base13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOS7_EE,comdat
	.weak	_ZTINSt13__future_base13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOS7_EE
	.p2align	2, 0x0
_ZTINSt13__future_base13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOS7_EE:
	.word	_ZTVN10__cxxabiv117__class_type_infoE+8
	.word	_ZTSNSt13__future_base13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOS7_EE
	.size	_ZTINSt13__future_base13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOS7_EE, 8

	.type	_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE,@object # @"_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE"
	.section	.rodata,"a",@progbits
	.p2align	2, 0x0
_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE:
	.word	0
	.word	_ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE
	.word	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EED2Ev
	.word	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EED0Ev
	.word	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv
	.word	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv
	.word	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info
	.size	_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE, 28

	.type	_ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE,@object # @"_ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE"
_ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE:
	.asciz	"St23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE"
	.size	_ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE, 116

	.type	_ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE,@object # @"_ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE"
	.p2align	2, 0x0
_ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE:
	.word	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.word	_ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE
	.word	_ZTISt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE
	.size	_ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE, 12

	.type	_ZTVNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEE,@object # @"_ZTVNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEE"
	.p2align	2, 0x0
_ZTVNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEE:
	.word	0
	.word	_ZTINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEE
	.word	_ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEED2Ev
	.word	_ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEED0Ev
	.word	_ZNSt13__future_base13_State_baseV217_M_complete_asyncEv
	.word	_ZNKSt13__future_base13_State_baseV221_M_is_deferred_futureEv
	.word	_ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOi
	.word	_ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS_13_State_baseV2EE
	.word	_ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEE8_M_resetEv
	.size	_ZTVNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEE, 36

	.type	_ZTSNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEE,@object # @"_ZTSNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEE"
_ZTSNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEE:
	.asciz	"NSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEE"
	.size	_ZTSNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEE, 55

	.type	_ZTSNSt13__future_base16_Task_state_baseIFiiEEE,@object # @_ZTSNSt13__future_base16_Task_state_baseIFiiEEE
	.section	.rodata._ZTSNSt13__future_base16_Task_state_baseIFiiEEE,"aG",@progbits,_ZTSNSt13__future_base16_Task_state_baseIFiiEEE,comdat
	.weak	_ZTSNSt13__future_base16_Task_state_baseIFiiEEE
_ZTSNSt13__future_base16_Task_state_baseIFiiEEE:
	.asciz	"NSt13__future_base16_Task_state_baseIFiiEEE"
	.size	_ZTSNSt13__future_base16_Task_state_baseIFiiEEE, 44

	.type	_ZTINSt13__future_base16_Task_state_baseIFiiEEE,@object # @_ZTINSt13__future_base16_Task_state_baseIFiiEEE
	.section	.rodata._ZTINSt13__future_base16_Task_state_baseIFiiEEE,"aG",@progbits,_ZTINSt13__future_base16_Task_state_baseIFiiEEE,comdat
	.weak	_ZTINSt13__future_base16_Task_state_baseIFiiEEE
	.p2align	2, 0x0
_ZTINSt13__future_base16_Task_state_baseIFiiEEE:
	.word	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.word	_ZTSNSt13__future_base16_Task_state_baseIFiiEEE
	.word	_ZTINSt13__future_base13_State_baseV2E
	.size	_ZTINSt13__future_base16_Task_state_baseIFiiEEE, 12

	.type	_ZTINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEE,@object # @"_ZTINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEE"
	.section	.rodata,"a",@progbits
	.p2align	2, 0x0
_ZTINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEE:
	.word	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.word	_ZTSNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEE
	.word	_ZTINSt13__future_base16_Task_state_baseIFiiEEE
	.size	_ZTINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEE, 12

	.type	_ZTVNSt13__future_base16_Task_state_baseIFiiEEE,@object # @_ZTVNSt13__future_base16_Task_state_baseIFiiEEE
	.section	.rodata._ZTVNSt13__future_base16_Task_state_baseIFiiEEE,"aG",@progbits,_ZTVNSt13__future_base16_Task_state_baseIFiiEEE,comdat
	.weak	_ZTVNSt13__future_base16_Task_state_baseIFiiEEE
	.p2align	2, 0x0
_ZTVNSt13__future_base16_Task_state_baseIFiiEEE:
	.word	0
	.word	_ZTINSt13__future_base16_Task_state_baseIFiiEEE
	.word	_ZNSt13__future_base16_Task_state_baseIFiiEED2Ev
	.word	_ZNSt13__future_base16_Task_state_baseIFiiEED0Ev
	.word	_ZNSt13__future_base13_State_baseV217_M_complete_asyncEv
	.word	_ZNKSt13__future_base13_State_baseV221_M_is_deferred_futureEv
	.word	__cxa_pure_virtual
	.word	__cxa_pure_virtual
	.word	__cxa_pure_virtual
	.size	_ZTVNSt13__future_base16_Task_state_baseIFiiEEE, 36

	.type	_ZTSNSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEEZNS_11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOiEUlvE_iEE,@object # @"_ZTSNSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEEZNS_11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOiEUlvE_iEE"
	.section	.rodata,"a",@progbits
_ZTSNSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEEZNS_11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOiEUlvE_iEE:
	.asciz	"NSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEEZNS_11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOiEUlvE_iEE"
	.size	_ZTSNSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEEZNS_11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOiEUlvE_iEE, 150

	.type	_ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEEZNS_11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOiEUlvE_iEE,@object # @"_ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEEZNS_11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOiEUlvE_iEE"
	.p2align	2, 0x0
_ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEEZNS_11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOiEUlvE_iEE:
	.word	_ZTVN10__cxxabiv117__class_type_infoE+8
	.word	_ZTSNSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEEZNS_11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOiEUlvE_iEE
	.size	_ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEEZNS_11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOiEUlvE_iEE, 8

	.type	_ZTSNSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEEZNS_11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS_13_State_baseV2EEEUlvE_iEE,@object # @"_ZTSNSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEEZNS_11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS_13_State_baseV2EEEUlvE_iEE"
_ZTSNSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEEZNS_11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS_13_State_baseV2EEEUlvE_iEE:
	.asciz	"NSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEEZNS_11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS_13_State_baseV2EEEUlvE_iEE"
	.size	_ZTSNSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEEZNS_11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS_13_State_baseV2EEEUlvE_iEE, 191

	.type	_ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEEZNS_11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS_13_State_baseV2EEEUlvE_iEE,@object # @"_ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEEZNS_11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS_13_State_baseV2EEEUlvE_iEE"
	.p2align	2, 0x0
_ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEEZNS_11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS_13_State_baseV2EEEUlvE_iEE:
	.word	_ZTVN10__cxxabiv117__class_type_infoE+8
	.word	_ZTSNSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEEZNS_11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS_13_State_baseV2EEEUlvE_iEE
	.size	_ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEEZNS_11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS_13_State_baseV2EEEUlvE_iEE, 8

	.type	_ZSt19piecewise_construct,@object # @_ZSt19piecewise_construct
	.section	.rodata._ZSt19piecewise_construct,"aG",@progbits,_ZSt19piecewise_construct,comdat
	.weak	_ZSt19piecewise_construct
_ZSt19piecewise_construct:
	.zero	1
	.size	_ZSt19piecewise_construct, 1

	.type	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_5EEEEEE,@object # @"_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_5EEEEEE"
	.section	.rodata,"a",@progbits
	.p2align	2, 0x0
_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_5EEEEEE:
	.word	0
	.word	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_5EEEEEE
	.word	_ZNSt6thread6_StateD2Ev
	.word	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_5EEEEED0Ev
	.word	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_5EEEEE6_M_runEv
	.size	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_5EEEEEE, 20

	.type	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_5EEEEEE,@object # @"_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_5EEEEEE"
_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_5EEEEEE:
	.asciz	"NSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_5EEEEEE"
	.size	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_5EEEEEE, 65

	.type	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_5EEEEEE,@object # @"_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_5EEEEEE"
	.p2align	2, 0x0
_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_5EEEEEE:
	.word	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.word	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_5EEEEEE
	.word	_ZTINSt6thread6_StateE
	.size	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_5EEEEEE, 12

	.type	_ZTVSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE,@object # @_ZTVSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE
	.section	.rodata._ZTVSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE,"aG",@progbits,_ZTVSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE,comdat
	.weak	_ZTVSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE
	.p2align	2, 0x0
_ZTVSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE:
	.word	0
	.word	_ZTISt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE
	.word	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EED2Ev
	.word	_ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev
	.word	_ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv
	.word	_ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv
	.word	_ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info
	.size	_ZTVSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE, 28

	.type	_ZTSSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE,@object # @_ZTSSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE
	.section	.rodata._ZTSSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE,"aG",@progbits,_ZTSSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE,comdat
	.weak	_ZTSSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE
_ZTSSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE:
	.asciz	"St23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE"
	.size	_ZTSSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE, 65

	.type	_ZTISt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE,@object # @_ZTISt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE
	.section	.rodata._ZTISt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE,"aG",@progbits,_ZTISt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE,comdat
	.weak	_ZTISt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE
	.p2align	2, 0x0
_ZTISt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE:
	.word	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.word	_ZTSSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE
	.word	_ZTISt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE
	.size	_ZTISt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE, 12

	.type	_ZTSNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE,@object # @_ZTSNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
	.section	.rodata._ZTSNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE,"aG",@progbits,_ZTSNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE,comdat
	.weak	_ZTSNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
_ZTSNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE:
	.asciz	"NSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE"
	.size	_ZTSNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE, 53

	.type	_ZTINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE,@object # @_ZTINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
	.section	.rodata._ZTINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE,"aG",@progbits,_ZTINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE,comdat
	.weak	_ZTINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
	.p2align	2, 0x0
_ZTINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE:
	.word	_ZTVN10__cxxabiv117__class_type_infoE+8
	.word	_ZTSNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
	.size	_ZTINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE, 8

	.type	_ZTVSt12bad_any_cast,@object    # @_ZTVSt12bad_any_cast
	.section	.rodata._ZTVSt12bad_any_cast,"aG",@progbits,_ZTVSt12bad_any_cast,comdat
	.weak	_ZTVSt12bad_any_cast
	.p2align	2, 0x0
_ZTVSt12bad_any_cast:
	.word	0
	.word	_ZTISt12bad_any_cast
	.word	_ZNSt8bad_castD2Ev
	.word	_ZNSt12bad_any_castD0Ev
	.word	_ZNKSt12bad_any_cast4whatEv
	.size	_ZTVSt12bad_any_cast, 20

	.type	.L.str.41,@object               # @.str.41
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.41:
	.asciz	"bad any_cast"
	.size	.L.str.41, 13

	.type	.L.str.44,@object               # @.str.44
.L.str.44:
	.asciz	"bitset::_M_copy_from_ptr"
	.size	.L.str.44, 25

	.type	.L.str.45,@object               # @.str.45
.L.str.45:
	.asciz	"stopped\n"
	.size	.L.str.45, 9

	.type	__tls_guard,@object             # @__tls_guard
	.section	.tbss,"awT",@nobits
__tls_guard:
	.byte	0                               # 0x0
	.size	__tls_guard, 1

	.section	.init_array,"aw",@init_array
	.p2align	2, 0x0
	.word	_GLOBAL__sub_I_library.cpp
	.section	".linker-options","e",@llvm_linker_options
	.data
	.p2align	2, 0x0
.L_ZTISt12bad_any_cast.DW.stub:
	.word	_ZTISt12bad_any_cast
.L_ZTISt12bad_weak_ptr.DW.stub:
	.word	_ZTISt12bad_weak_ptr
.L_ZTISt12future_error.DW.stub:
	.word	_ZTISt12future_error
.L_ZTISt12length_error.DW.stub:
	.word	_ZTISt12length_error
.L_ZTISt12out_of_range.DW.stub:
	.word	_ZTISt12out_of_range
.L_ZTISt12system_error.DW.stub:
	.word	_ZTISt12system_error
.L_ZTISt16invalid_argument.DW.stub:
	.word	_ZTISt16invalid_argument
.L_ZTISt17bad_function_call.DW.stub:
	.word	_ZTISt17bad_function_call
.L_ZTISt18bad_variant_access.DW.stub:
	.word	_ZTISt18bad_variant_access
.L_ZTISt19bad_optional_access.DW.stub:
	.word	_ZTISt19bad_optional_access
.L_ZTISt9bad_alloc.DW.stub:
	.word	_ZTISt9bad_alloc
.L_ZTISt9exception.DW.stub:
	.word	_ZTISt9exception
.L_ZTIi.DW.stub:
	.word	_ZTIi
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
	.addrsig_sym vsnprintf
	.addrsig_sym vswprintf
	.addrsig_sym __once_proxy
	.addrsig_sym _ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIZ4mainE3$_1JEEvRS_OT_DpOT0_EUlvE_EERS5_ENUlvE_8__invokeEv
	.addrsig_sym _ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIZ4mainE3$_2JEEvRS_OT_DpOT0_EUlvE_EERS5_ENUlvE_8__invokeEv
	.addrsig_sym _ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb
	.addrsig_sym _ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMNSt13__future_base13_State_baseV2EFvPSt8functionIFSt10unique_ptrINS3_12_Result_baseENS7_8_DeleterEEvEEPbEJPS4_SC_SD_EEvRS_OT_DpOT0_EUlvE_EERSI_ENUlvE_8__invokeEv
	.addrsig_sym _ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEEE9_M_invokeERKSt9_Any_data
	.addrsig_sym _ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEEE10_M_managerERSt9_Any_dataRKSI_St18_Manager_operation
	.addrsig_sym _ZNSt15__exception_ptr12__dest_thunkISt12future_errorEEvPv
	.addrsig_sym _ZNSt6thread24_M_thread_deps_never_runEv
	.addrsig_sym _ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOSD_EEE9_M_invokeERKSt9_Any_data
	.addrsig_sym _ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOSD_EEE10_M_managerERSt9_Any_dataRKSH_St18_Manager_operation
	.addrsig_sym _ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_EZNS1_11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOiEUlvE_iEEE9_M_invokeERKSt9_Any_data
	.addrsig_sym _ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_EZNS1_11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOiEUlvE_iEEE10_M_managerERSt9_Any_dataRKSJ_St18_Manager_operation
	.addrsig_sym _ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_EZNS1_11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS1_13_State_baseV2EEEUlvE_iEEE9_M_invokeERKSt9_Any_data
	.addrsig_sym _ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_EZNS1_11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS1_13_State_baseV2EEEUlvE_iEEE10_M_managerERSt9_Any_dataRKSM_St18_Manager_operation
	.addrsig_sym _ZNSt3any17_Manager_internalIiE9_S_manageENS_3_OpEPKS_PNS_4_ArgE
	.addrsig_sym _ZNSt3any17_Manager_externalINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE9_S_manageENS_3_OpEPKS_PNS_4_ArgE
	.addrsig_sym _ZNSt13stop_callbackIZ4mainE3$_0E8_Cb_impl10_S_executeEPNSt10stop_token8_Stop_cbE
	.addrsig_sym _GLOBAL__sub_I_library.cpp
	.addrsig_sym _Unwind_Resume
	.addrsig_sym __dso_handle
	.addrsig_sym _ZL2st
	.addrsig_sym _ZSt4cout
	.addrsig_sym _ZTIi
	.addrsig_sym _ZTISt12future_error
	.addrsig_sym _ZTISt9bad_alloc
	.addrsig_sym _ZTISt9exception
	.addrsig_sym _ZTISt12system_error
	.addrsig_sym _ZTISt12bad_weak_ptr
	.addrsig_sym _ZTVN10__cxxabiv120__si_class_type_infoE
	.addrsig_sym _ZTSSt12bad_any_cast
	.addrsig_sym _ZTISt8bad_cast
	.addrsig_sym _ZTISt12bad_any_cast
	.addrsig_sym _ZTSSt18bad_variant_access
	.addrsig_sym _ZTISt18bad_variant_access
	.addrsig_sym _ZTSSt19bad_optional_access
	.addrsig_sym _ZTISt19bad_optional_access
	.addrsig_sym _ZTISt17bad_function_call
	.addrsig_sym _ZTISt16invalid_argument
	.addrsig_sym _ZTISt12out_of_range
	.addrsig_sym _ZTISt12length_error
	.addrsig_sym _ZZNSt8__detail18__waiter_pool_base6_S_forEPKvE3__w
	.addrsig_sym _ZTS8counting
	.addrsig_sym _ZTINSt3pmr15memory_resourceE
	.addrsig_sym _ZTI8counting
	.addrsig_sym _ZTSSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE
	.addrsig_sym _ZTVN10__cxxabiv117__class_type_infoE
	.addrsig_sym _ZTSSt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE
	.addrsig_sym _ZTISt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE
	.addrsig_sym _ZTISt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE
	.addrsig_sym _ZTSNSt13__future_base13_State_baseV2E
	.addrsig_sym _ZTINSt13__future_base13_State_baseV2E
	.addrsig_sym _ZTSNSt13__future_base7_ResultIiEE
	.addrsig_sym _ZTINSt13__future_base12_Result_baseE
	.addrsig_sym _ZTINSt13__future_base7_ResultIiEE
	.addrsig_sym _ZTSNSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEE
	.addrsig_sym _ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEE
	.addrsig_sym _ZTINSt6thread6_StateE
	.addrsig_sym _ZTSSt19_Sp_make_shared_tag
	.addrsig_sym _ZZNSt19_Sp_make_shared_tag5_S_tiEvE5__tag
	.addrsig_sym _ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE
	.addrsig_sym _ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE
	.addrsig_sym _ZTSNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEE
	.addrsig_sym _ZTINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEE
	.addrsig_sym _ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE
	.addrsig_sym _ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE
	.addrsig_sym _ZTSNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE
	.addrsig_sym _ZTINSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE
	.addrsig_sym _ZTSNSt13__future_base13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOS7_EE
	.addrsig_sym _ZTINSt13__future_base13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOS7_EE
	.addrsig_sym _ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE
	.addrsig_sym _ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE
	.addrsig_sym _ZTSNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEE
	.addrsig_sym _ZTSNSt13__future_base16_Task_state_baseIFiiEEE
	.addrsig_sym _ZTINSt13__future_base16_Task_state_baseIFiiEEE
	.addrsig_sym _ZTINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEE
	.addrsig_sym _ZTSNSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEEZNS_11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOiEUlvE_iEE
	.addrsig_sym _ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEEZNS_11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOiEUlvE_iEE
	.addrsig_sym _ZTSNSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEEZNS_11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS_13_State_baseV2EEEUlvE_iEE
	.addrsig_sym _ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEEZNS_11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS_13_State_baseV2EEEUlvE_iEE
	.addrsig_sym _ZSt19piecewise_construct
	.addrsig_sym _ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_5EEEEEE
	.addrsig_sym _ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_5EEEEEE
	.addrsig_sym _ZTSSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE
	.addrsig_sym _ZTISt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE
	.addrsig_sym _ZTSNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
	.addrsig_sym _ZTINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
	.addrsig_sym _ZNSt5ctypeIcE2idE
