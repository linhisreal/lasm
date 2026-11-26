	.text
	.file	"library.cpp"
                                        // Start of file scope inline assembly
	.globl	_ZSt21ios_base_library_initv

                                        // End of file scope inline assembly
	.section	.text._ZN1DD2Ev,"axG",@progbits,_ZN1DD2Ev,comdat
	.weak	_ZN1DD2Ev                       // -- Begin function _ZN1DD2Ev
	.p2align	2
	.type	_ZN1DD2Ev,@function
_ZN1DD2Ev:                              // @_ZN1DD2Ev
	.cfi_startproc
// %bb.0:
	ldr	x1, [x0]
	adrp	x0, .L.str.17
	add	x0, x0, :lo12:.L.str.17
	b	printf
.Lfunc_end0:
	.size	_ZN1DD2Ev, .Lfunc_end0-_ZN1DD2Ev
	.cfi_endproc
                                        // -- End function
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3, 0x0                          // -- Begin function main
.LCPI1_0:
	.word	1                               // 0x1
	.word	6                               // 0x6
.LCPI1_11:
	.word	1                               // 0x1
	.word	4                               // 0x4
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI1_1:
	.xword	0x0000000000000000              // double 0
	.xword	0x3ff0000000000000              // double 1
.LCPI1_2:
	.xword	10                              // 0xa
	.xword	600                             // 0x258
.LCPI1_3:
	.word	0                               // 0x0
	.word	1                               // 0x1
	.word	2                               // 0x2
	.word	3                               // 0x3
.LCPI1_4:
	.word	4                               // 0x4
	.word	5                               // 0x5
	.word	6                               // 0x6
	.word	7                               // 0x7
.LCPI1_5:
	.word	8                               // 0x8
	.word	9                               // 0x9
	.word	10                              // 0xa
	.word	11                              // 0xb
.LCPI1_6:
	.word	12                              // 0xc
	.word	13                              // 0xd
	.word	14                              // 0xe
	.word	15                              // 0xf
.LCPI1_7:
	.word	16                              // 0x10
	.word	17                              // 0x11
	.word	18                              // 0x12
	.word	19                              // 0x13
.LCPI1_8:
	.word	20                              // 0x14
	.word	21                              // 0x15
	.word	22                              // 0x16
	.word	23                              // 0x17
.LCPI1_9:
	.xword	2                               // 0x2
	.xword	3                               // 0x3
.LCPI1_10:
	.xword	7                               // 0x7
	.xword	2                               // 0x2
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
	str	d8, [sp, #-96]!                 // 8-byte Folded Spill
	.cfi_def_cfa_offset 96
	stp	x29, x30, [sp, #8]              // 16-byte Folded Spill
	str	x28, [sp, #24]                  // 8-byte Folded Spill
	stp	x26, x25, [sp, #32]             // 16-byte Folded Spill
	stp	x24, x23, [sp, #48]             // 16-byte Folded Spill
	stp	x22, x21, [sp, #64]             // 16-byte Folded Spill
	stp	x20, x19, [sp, #80]             // 16-byte Folded Spill
	add	x29, sp, #8
	.cfi_def_cfa w29, 88
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -24
	.cfi_offset w22, -32
	.cfi_offset w23, -40
	.cfi_offset w24, -48
	.cfi_offset w25, -56
	.cfi_offset w26, -64
	.cfi_offset w28, -72
	.cfi_offset w30, -80
	.cfi_offset w29, -88
	.cfi_offset b8, -96
	.cfi_remember_state
	sub	sp, sp, #3, lsl #12             // =12288
	sub	sp, sp, #1072
	mrs	x21, TPIDR_EL0
	add	x8, x21, :tprel_hi12:__tls_guard
	add	x8, x8, :tprel_lo12_nc:__tls_guard
	ldrb	w9, [x8]
	cbz	w9, .LBB1_29
.LBB1_1:
	add	x8, x21, :tprel_hi12:tl
	add	x8, x8, :tprel_lo12_nc:tl
	ldr	x19, [x8]
	cbnz	x19, .LBB1_3
// %bb.2:
	adrp	x8, _ZSt4cout
	add	x8, x8, :lo12:_ZSt4cout
	ldr	x9, [x8]
	ldur	x9, [x9, #-24]
	add	x0, x8, x9
	ldr	w8, [x0, #32]
	orr	w1, w8, #0x1
	bl	_ZNSt9basic_iosIcSt11char_traitsIcEE5clearESt12_Ios_Iostate
	b	.LBB1_4
.LBB1_3:
	mov	x0, x19
	bl	strlen
	mov	x2, x0
	adrp	x0, _ZSt4cout
	add	x0, x0, :lo12:_ZSt4cout
	mov	x1, x19
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.LBB1_4:
	adrp	x0, _ZSt4cout
	add	x0, x0, :lo12:_ZSt4cout
	adrp	x1, .L.str.3
	add	x1, x1, :lo12:.L.str.3
	mov	w2, #1                          // =0x1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
	movi	v0.2d, #0000000000000000
	sub	x0, x29, #56
	stur	xzr, [x29, #-24]
	stur	q0, [x29, #-40]
	stur	q0, [x29, #-56]
	bl	pthread_mutex_lock
	cbnz	w0, .LBB1_14
// %bb.5:
	sub	x0, x29, #56
	bl	pthread_mutex_trylock
	cmp	w0, #0
	cset	w1, eq
.Ltmp0:
	adrp	x0, _ZSt4cout
	add	x0, x0, :lo12:_ZSt4cout
	bl	_ZNSo9_M_insertIbEERSoT_
.Ltmp1:
// %bb.6:
	sub	x0, x29, #56
	bl	pthread_mutex_unlock
	sub	x0, x29, #56
	bl	pthread_mutex_trylock
	cmp	w0, #0
	mov	w20, w0
	cset	w1, eq
.Ltmp3:
	adrp	x0, _ZSt4cout
	add	x0, x0, :lo12:_ZSt4cout
	bl	_ZNSo9_M_insertIbEERSoT_
.Ltmp4:
// %bb.7:
	cbnz	w20, .LBB1_9
// %bb.8:
	sub	x0, x29, #56
	bl	pthread_mutex_unlock
.LBB1_9:
	movi	v0.2d, #0000000000000000
	mov	w8, #1                          // =0x1
	sub	x0, x29, #104
	stur	xzr, [x29, #-72]
	stur	q0, [x29, #-88]
	stur	q0, [x29, #-104]
	stur	w8, [x29, #-88]
	bl	pthread_mutex_lock
	cbnz	w0, .LBB1_14
// %bb.10:
	sub	x0, x29, #104
	bl	pthread_mutex_lock
	cbnz	w0, .LBB1_14
// %bb.11:
	sub	x0, x29, #104
	bl	pthread_mutex_unlock
	sub	x0, x29, #104
	bl	pthread_mutex_unlock
	movi	v0.2d, #0000000000000000
	stur	xzr, [x29, #-120]
	stur	q0, [x29, #-136]
	stur	q0, [x29, #-152]
	stur	q0, [x29, #-168]
.LBB1_12:                               // =>This Inner Loop Header: Depth=1
	sub	x0, x29, #168
	bl	pthread_rwlock_rdlock
	cmp	w0, #11
	b.eq	.LBB1_12
// %bb.13:
	cmp	w0, #35
	b.ne	.LBB1_15
.LBB1_14:
	bl	_ZSt20__throw_system_errori
.LBB1_15:                               // =>This Inner Loop Header: Depth=1
	sub	x0, x29, #168
	bl	pthread_rwlock_rdlock
	cmp	w0, #11
	b.eq	.LBB1_15
// %bb.16:
	cmp	w0, #35
	b.ne	.LBB1_19
// %bb.17:
.Ltmp6:
	bl	_ZSt20__throw_system_errori
.Ltmp7:
// %bb.18:
.LBB1_19:
	sub	x0, x29, #168
	bl	pthread_rwlock_trywrlock
	cmp	w0, #16
	cset	w1, ne
.Ltmp9:
	adrp	x0, _ZSt4cout
	add	x0, x0, :lo12:_ZSt4cout
	bl	_ZNSo9_M_insertIbEERSoT_
.Ltmp10:
// %bb.20:
	sub	x0, x29, #168
	bl	pthread_rwlock_unlock
	sub	x0, x29, #168
	bl	pthread_rwlock_unlock
	adrp	x0, _ZSt4cout
	add	x0, x0, :lo12:_ZSt4cout
	adrp	x1, .L.str.3
	add	x1, x1, :lo12:.L.str.3
	mov	w2, #1                          // =0x1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
	adrp	x22, :gottprel:_ZSt15__once_callable
	adrp	x20, :gottprel:_ZSt11__once_call
	add	x26, sp, #1, lsl #12            // =4096
	ldr	x22, [x22, :gottprel_lo12:_ZSt15__once_callable]
	stur	wzr, [x29, #-172]
	add	x23, sp, #576
	ldr	x20, [x20, :gottprel_lo12:_ZSt11__once_call]
	add	x24, sp, #3088
	adrp	x25, _ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIZ4mainE3$_1JEEvRS_OT_DpOT0_EUlvE_EERS5_ENUlvE_8__invokeEv
	add	x25, x25, :lo12:_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIZ4mainE3$_1JEEvRS_OT_DpOT0_EUlvE_EERS5_ENUlvE_8__invokeEv
	add	x26, x26, #4000
	adrp	x19, __once_proxy
	add	x19, x19, :lo12:__once_proxy
	str	wzr, [sp, #576]
.LBB1_21:                               // =>This Inner Loop Header: Depth=1
	str	x23, [sp, #3088]
	str	x24, [sp, #8096]
	str	x26, [x21, x22]
	str	x25, [x21, x20]
.Ltmp12:
	sub	x0, x29, #172
	mov	x1, x19
	bl	pthread_once
.Ltmp13:
// %bb.22:                              //   in Loop: Header=BB1_21 Depth=1
	cbnz	w0, .LBB1_27
// %bb.23:                              //   in Loop: Header=BB1_21 Depth=1
	str	xzr, [x21, x22]
	str	xzr, [x21, x20]
	ldr	w8, [sp, #576]
	add	w9, w8, #1
	cmp	w8, #2
	str	w9, [sp, #576]
	b.lt	.LBB1_21
// %bb.24:
	add	x8, sp, #576
	str	wzr, [sp, #3088]
	str	x8, [sp, #8096]
	add	x8, sp, #1, lsl #12             // =4096
	add	x8, x8, #4000
	str	x8, [x21, x22]
	adrp	x8, _ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIZ4mainE3$_2JEEvRS_OT_DpOT0_EUlvE_EERS5_ENUlvE_8__invokeEv
	add	x8, x8, :lo12:_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIZ4mainE3$_2JEEvRS_OT_DpOT0_EUlvE_EERS5_ENUlvE_8__invokeEv
	str	x8, [x21, x20]
.Ltmp18:
	adrp	x1, __once_proxy
	add	x1, x1, :lo12:__once_proxy
	add	x0, sp, #3088
	bl	pthread_once
.Ltmp19:
// %bb.25:
	cbnz	w0, .LBB1_30
// %bb.26:
	str	xzr, [x21, x22]
	str	xzr, [x21, x20]
	b	.LBB1_36
.LBB1_27:
.Ltmp15:
	bl	_ZSt20__throw_system_errori
.Ltmp16:
// %bb.28:
.LBB1_29:
	add	x10, x21, :tprel_hi12:tl
	mov	w9, #1                          // =0x1
	adrp	x0, _ZN1DD2Ev
	add	x0, x0, :lo12:_ZN1DD2Ev
	add	x1, x10, :tprel_lo12_nc:tl
	adrp	x2, __dso_handle
	add	x2, x2, :lo12:__dso_handle
	strb	w9, [x8]
	bl	__cxa_thread_atexit
	b	.LBB1_1
.LBB1_30:
.Ltmp20:
	bl	_ZSt20__throw_system_errori
.Ltmp21:
// %bb.31:
.LBB1_32:
.Ltmp22:
	mov	x19, x0
	cmp	w1, #1
	str	xzr, [x21, x22]
	str	xzr, [x21, x20]
	b.ne	.LBB1_529
// %bb.33:
	mov	x0, x19
	bl	__cxa_begin_catch
	ldr	w1, [x0]
.Ltmp23:
	adrp	x0, _ZSt4cout
	add	x0, x0, :lo12:_ZSt4cout
	bl	_ZNSolsEi
.Ltmp24:
// %bb.34:
.Ltmp25:
	adrp	x1, .L.str.3
	add	x1, x1, :lo12:.L.str.3
	mov	w2, #1                          // =0x1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp26:
// %bb.35:
	bl	__cxa_end_catch
.LBB1_36:
	mov	w8, #21                         // =0x15
	add	x0, sp, #1, lsl #12             // =4096
	str	w8, [sp, #8096]
	sub	x8, x29, #192
	add	x0, x0, #4000
	bl	_ZSt5asyncIZ4mainE3$_3JiEESt6futureINSt15__invoke_resultINSt5decayIT_E4typeEJDpNS3_IT0_E4typeEEE4typeEESt6launchOS4_DpOS7_
.Ltmp28:
	sub	x0, x29, #192
	bl	_ZNSt6futureIiE3getEv
	mov	w1, w0
.Ltmp29:
// %bb.37:
.Ltmp30:
	adrp	x0, _ZSt4cout
	add	x0, x0, :lo12:_ZSt4cout
	bl	_ZNSolsEi
.Ltmp31:
// %bb.38:
.Ltmp32:
	adrp	x1, .L.str.3
	add	x1, x1, :lo12:.L.str.3
	mov	w2, #1                          // =0x1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp33:
// %bb.39:
.Ltmp35:
	sub	x0, x29, #216
	bl	_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEC2Ev
.Ltmp36:
// %bb.40:
.Ltmp38:
	sub	x8, x29, #232
	sub	x0, x29, #216
	bl	_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE10get_futureEv
.Ltmp39:
// %bb.41:
.Ltmp41:
	add	x0, sp, #1, lsl #12             // =4096
	adrp	x1, .L.str.4
	add	x1, x1, :lo12:.L.str.4
	add	x0, x0, #4000
	add	x2, sp, #3088
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_
.Ltmp42:
// %bb.42:
.Ltmp44:
	add	x1, sp, #1, lsl #12             // =4096
	sub	x0, x29, #216
	add	x19, sp, #1, lsl #12            // =4096
	add	x1, x1, #4000
	add	x19, x19, #4000
	bl	_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE9set_valueEOS5_
.Ltmp45:
// %bb.43:
	ldr	x0, [sp, #8096]
	add	x8, x19, #16
	cmp	x0, x8
	b.eq	.LBB1_45
// %bb.44:
	bl	_ZdlPv
.LBB1_45:
.Ltmp47:
	add	x8, sp, #1, lsl #12             // =4096
	sub	x0, x29, #232
	add	x8, x8, #4000
	bl	_ZNSt6futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE3getEv
.Ltmp48:
// %bb.46:
	ldr	x1, [sp, #8096]
	ldr	x2, [sp, #8104]
.Ltmp50:
	adrp	x0, _ZSt4cout
	add	x0, x0, :lo12:_ZSt4cout
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp51:
// %bb.47:
.Ltmp52:
	adrp	x1, .L.str.3
	add	x1, x1, :lo12:.L.str.3
	mov	w2, #1                          // =0x1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp53:
// %bb.48:
	add	x8, sp, #1, lsl #12             // =4096
	ldr	x0, [sp, #8096]
	add	x8, x8, #4000
	add	x8, x8, #16
	cmp	x0, x8
	b.eq	.LBB1_50
// %bb.49:
	bl	_ZdlPv
.LBB1_50:
.Ltmp55:
	add	x0, sp, #1, lsl #12             // =4096
	add	x0, x0, #4000
	bl	_ZNSt7promiseIiEC2Ev
.Ltmp56:
// %bb.51:
.Ltmp58:
	add	x0, sp, #1, lsl #12             // =4096
	add	x8, sp, #576
	add	x0, x0, #4000
	bl	_ZNSt7promiseIiE10get_futureEv
.Ltmp59:
// %bb.52:
	ldr	q0, [sp, #8096]
	ldr	x8, [sp, #8112]
	add	x0, sp, #3088
	str	xzr, [sp, #8096]
	str	xzr, [sp, #8104]
	str	q0, [sp, #3088]
	str	x8, [sp, #3104]
	str	xzr, [sp, #8112]
	bl	_ZNSt7promiseIiED2Ev
.Ltmp61:
	add	x0, sp, #576
	bl	_ZNSt6futureIiE3getEv
.Ltmp62:
// %bb.53:
	add	x0, sp, #576
	bl	_ZNSt14__basic_futureIiED2Ev
	add	x0, sp, #1, lsl #12             // =4096
	add	x0, x0, #4000
	bl	_ZNSt7promiseIiED2Ev
.LBB1_54:
.Ltmp78:
	sub	x8, x29, #248
	bl	_ZStL19__create_task_stateIFiiEZ4mainE3$_4SaIiEESt10shared_ptrINSt13__future_base16_Task_state_baseIT_EEEOT0_RKT1_
.Ltmp79:
// %bb.55:
.Ltmp81:
	add	x8, sp, #3, lsl #12             // =12288
	sub	x0, x29, #248
	add	x8, x8, #816
	bl	_ZNSt13packaged_taskIFiiEE10get_futureEv
.Ltmp82:
// %bb.56:
	ldur	x0, [x29, #-248]
	mov	w8, #4                          // =0x4
	str	w8, [sp, #8096]
	cbnz	x0, .LBB1_59
// %bb.57:
.Ltmp572:
	mov	w0, #3                          // =0x3
	bl	_ZSt20__throw_future_errori
.Ltmp573:
// %bb.58:
.LBB1_59:
	ldr	x8, [x0]
	ldr	x8, [x8, #32]
.Ltmp84:
	add	x1, sp, #1, lsl #12             // =4096
	add	x1, x1, #4000
	blr	x8
.Ltmp85:
// %bb.60:
.Ltmp86:
	add	x0, sp, #3, lsl #12             // =12288
	add	x0, x0, #816
	bl	_ZNSt6futureIiE3getEv
	mov	w1, w0
.Ltmp87:
// %bb.61:
.Ltmp88:
	adrp	x0, _ZSt4cout
	add	x0, x0, :lo12:_ZSt4cout
	bl	_ZNSolsEi
.Ltmp89:
// %bb.62:
.Ltmp90:
	adrp	x1, .L.str.3
	add	x1, x1, :lo12:.L.str.3
	mov	w2, #1                          // =0x1
	mov	w19, #1                         // =0x1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp91:
// %bb.63:
	add	x0, sp, #3, lsl #12             // =12288
	add	x1, sp, #3, lsl #12             // =12288
	str	w19, [sp, #13100]
	add	x0, x0, #812
	add	x1, x1, #812
	bl	_ZSt26__atomic_wait_address_bareIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_EvPKiT_
	add	x0, sp, #3, lsl #12             // =12288
	add	x0, x0, #812
	bl	_ZNSt18__atomic_semaphore14_M_try_acquireEv
.Ltmp92:
	adrp	x8, _ZSt4cout
	add	x8, x8, :lo12:_ZSt4cout
	and	w1, w0, #0x1
	mov	x0, x8
	bl	_ZNSo9_M_insertIbEERSoT_
.Ltmp93:
// %bb.64:
.Ltmp94:
	adrp	x1, .L.str.3
	add	x1, x1, :lo12:.L.str.3
	mov	w2, #1                          // =0x1
	mov	w19, #1                         // =0x1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp95:
// %bb.65:
	add	x1, sp, #3, lsl #12             // =12288
	mov	w0, #-1                         // =0xffffffff
	str	w19, [sp, #13096]
	add	x1, x1, #808
	bl	__aarch64_ldadd4_rel
	cmp	w0, #1
	b.ne	.LBB1_67
// %bb.66:
	add	x0, sp, #3, lsl #12             // =12288
	mov	w1, #1                          // =0x1
	add	x0, x0, #808
	bl	_ZSt23__atomic_notify_addressIiEvPKT_b
.LBB1_67:
	add	x0, sp, #3, lsl #12             // =12288
	add	x1, sp, #3, lsl #12             // =12288
	add	x0, x0, #808
	add	x1, x1, #808
	bl	_ZSt21__atomic_wait_addressIiZNKSt5latch4waitEvEUlvE_EvPKT_T0_
.Ltmp97:
	add	x0, sp, #1, lsl #12             // =4096
	add	x0, x0, #4000
	bl	_ZNSt13random_deviceC2Ev
.Ltmp98:
// %bb.68:
.Ltmp100:
	add	x0, sp, #1, lsl #12             // =4096
	add	x0, x0, #4000
	bl	_ZNSt13random_device9_M_getvalEv
.Ltmp101:
// %bb.69:
.Ltmp102:
	mov	w19, w0
	add	x0, sp, #1, lsl #12             // =4096
	add	x0, x0, #4000
	bl	_ZNSt13random_device9_M_getvalEv
.Ltmp103:
// %bb.70:
	cmp	w19, w0
	b.ne	.LBB1_74
// %bb.71:
.Ltmp104:
	add	x0, sp, #1, lsl #12             // =4096
	add	x0, x0, #4000
	bl	_ZNSt13random_device9_M_getvalEv
.Ltmp105:
// %bb.72:
.Ltmp106:
	mov	w19, w0
	add	x0, sp, #1, lsl #12             // =4096
	add	x0, x0, #4000
	bl	_ZNSt13random_device9_M_getvalEv
.Ltmp107:
// %bb.73:
	cmp	w19, w0
	cset	w1, ne
	b	.LBB1_75
.LBB1_74:
	mov	w1, #1                          // =0x1
.LBB1_75:
.Ltmp108:
	adrp	x0, _ZSt4cout
	add	x0, x0, :lo12:_ZSt4cout
	bl	_ZNSo9_M_insertIbEERSoT_
.Ltmp109:
// %bb.76:
	mov	x19, x0
	add	x0, sp, #1, lsl #12             // =4096
	add	x0, x0, #4000
	bl	_ZNKSt13random_device13_M_getentropyEv
.Ltmp110:
	mov	x0, x19
	bl	_ZNSo9_M_insertIdEERSoT_
.Ltmp111:
// %bb.77:
.Ltmp112:
	adrp	x1, .L.str.3
	add	x1, x1, :lo12:.L.str.3
	mov	w2, #1                          // =0x1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp113:
// %bb.78:
	mov	w10, #35173                     // =0x8965
	mov	w8, #42                         // =0x2a
	mov	w9, #1                          // =0x1
	movk	w10, #27655, lsl #16
	add	x11, sp, #3088
	str	x8, [sp, #3088]
.LBB1_79:                               // =>This Inner Loop Header: Depth=1
	lsr	x12, x8, #30
	eor	w8, w12, w8
	madd	w8, w8, w10, w9
	str	x8, [x11, x9, lsl #3]
	add	x9, x9, #1
	cmp	x9, #624
	b.ne	.LBB1_79
// %bb.80:
	mov	w8, #624                        // =0x270
	str	x8, [sp, #8080]
.Ltmp115:
	add	x0, sp, #3088
	bl	_ZNSt23mersenne_twister_engineImLm32ELm624ELm397ELm31ELm2567483615ELm11ELm4294967295ELm7ELm2636928640ELm15ELm4022730752ELm18ELm1812433253EEclEv
	mov	x1, x0
.Ltmp116:
// %bb.81:
.Ltmp117:
	adrp	x0, _ZSt4cout
	add	x0, x0, :lo12:_ZSt4cout
	bl	_ZNSo9_M_insertImEERSoT_
.Ltmp118:
// %bb.82:
.Ltmp119:
	adrp	x1, .L.str.5
	add	x1, x1, :lo12:.L.str.5
	mov	w2, #1                          // =0x1
	mov	x19, x0
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp120:
// %bb.83:
	adrp	x8, .LCPI1_0
	ldr	d0, [x8, :lo12:.LCPI1_0]
	str	d0, [sp, #496]
.Ltmp122:
	add	x0, sp, #496
	add	x1, sp, #3088
	add	x2, sp, #496
	bl	_ZNSt24uniform_int_distributionIiEclISt23mersenne_twister_engineImLm32ELm624ELm397ELm31ELm2567483615ELm11ELm4294967295ELm7ELm2636928640ELm15ELm4022730752ELm18ELm1812433253EEEEiRT_RKNS0_10param_typeE
	mov	w1, w0
.Ltmp123:
// %bb.84:
.Ltmp124:
	mov	x0, x19
	bl	_ZNSolsEi
.Ltmp125:
// %bb.85:
.Ltmp126:
	adrp	x1, .L.str.5
	add	x1, x1, :lo12:.L.str.5
	mov	w2, #1                          // =0x1
	mov	x19, x0
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp127:
// %bb.86:
	adrp	x8, .LCPI1_1
	str	xzr, [sp, #592]
	ldr	q0, [x8, :lo12:.LCPI1_1]
	strb	wzr, [sp, #600]
	str	q0, [sp]                        // 16-byte Folded Spill
	str	q0, [sp, #576]
.Ltmp129:
	add	x0, sp, #576
	add	x1, sp, #3088
	add	x2, sp, #576
	bl	_ZNSt19normal_distributionIdEclISt23mersenne_twister_engineImLm32ELm624ELm397ELm31ELm2567483615ELm11ELm4294967295ELm7ELm2636928640ELm15ELm4022730752ELm18ELm1812433253EEEEdRT_RKNS0_10param_typeE
.Ltmp130:
// %bb.87:
.Ltmp131:
	mov	x0, x19
	bl	_ZNSo9_M_insertIdEERSoT_
.Ltmp132:
// %bb.88:
.Ltmp133:
	adrp	x1, .L.str.5
	add	x1, x1, :lo12:.L.str.5
	mov	w2, #1                          // =0x1
	mov	x19, x0
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp134:
// %bb.89:
	ldr	q0, [sp]                        // 16-byte Folded Reload
	str	q0, [sp, #320]
.Ltmp136:
	add	x0, sp, #320
	add	x1, sp, #3088
	add	x2, sp, #320
	bl	_ZNSt25uniform_real_distributionIdEclISt23mersenne_twister_engineImLm32ELm624ELm397ELm31ELm2567483615ELm11ELm4294967295ELm7ELm2636928640ELm15ELm4022730752ELm18ELm1812433253EEEEdRT_RKNS0_10param_typeE
.Ltmp137:
// %bb.90:
.Ltmp138:
	mov	x0, x19
	bl	_ZNSo9_M_insertIdEERSoT_
.Ltmp139:
// %bb.91:
.Ltmp140:
	adrp	x1, .L.str.3
	add	x1, x1, :lo12:.L.str.3
	mov	w2, #1                          // =0x1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp141:
// %bb.92:
	mov	x9, #32557                      // =0x7f2d
	mov	w8, #1                          // =0x1
	add	x10, sp, #576
	movk	x9, #19605, lsl #16
	mov	w11, #1                         // =0x1
	str	x8, [sp, #576]
	movk	x9, #62509, lsl #32
	movk	x9, #22609, lsl #48
.LBB1_93:                               // =>This Inner Loop Header: Depth=1
	eor	x8, x8, x8, lsr #62
	madd	x8, x8, x9, x11
	str	x8, [x10, x11, lsl #3]
	add	x11, x11, #1
	cmp	x11, #312
	b.ne	.LBB1_93
// %bb.94:
	mov	w8, #312                        // =0x138
	str	x8, [sp, #3072]
.Ltmp143:
	add	x0, sp, #576
	bl	_ZNSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EEclEv
	mov	x1, x0
.Ltmp144:
// %bb.95:
.Ltmp145:
	adrp	x0, _ZSt4cout
	add	x0, x0, :lo12:_ZSt4cout
	bl	_ZNSo9_M_insertImEERSoT_
.Ltmp146:
// %bb.96:
.Ltmp147:
	adrp	x1, .L.str.3
	add	x1, x1, :lo12:.L.str.3
	mov	w2, #1                          // =0x1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp148:
// %bb.97:
	adrp	x9, _ZTV8counting+16
	add	x9, x9, :lo12:_ZTV8counting+16
	mov	w8, wzr
	str	x9, [sp, #552]
	adrp	x9, _ZTVNSt3pmr25monotonic_buffer_resourceE+16
	add	x9, x9, :lo12:_ZTVNSt3pmr25monotonic_buffer_resourceE+16
	stp	x9, xzr, [sp, #320]
	mov	w9, #64                         // =0x40
	add	x10, sp, #552
	stp	xzr, x9, [sp, #336]
	stp	x9, xzr, [sp, #368]
	add	x9, sp, #320
	str	xzr, [sp, #568]
	str	xzr, [sp, #560]
	stp	x10, xzr, [sp, #352]
	stp	x9, xzr, [sp, #496]
	str	xzr, [sp, #520]
	str	xzr, [sp, #512]
	str	wzr, [sp, #464]
	b	.LBB1_100
.LBB1_98:                               //   in Loop: Header=BB1_100 Depth=1
.Ltmp150:
	add	x0, sp, #496
	add	x2, sp, #464
	bl	_ZNSt6vectorIiNSt3pmr21polymorphic_allocatorIiEEE17_M_realloc_insertIJRKiEEEvN9__gnu_cxx17__normal_iteratorIPiS3_EEDpOT_
.Ltmp151:
.LBB1_99:                               //   in Loop: Header=BB1_100 Depth=1
	ldr	w9, [sp, #464]
	add	w8, w9, #1
	cmp	w9, #999
	str	w8, [sp, #464]
	b.ge	.LBB1_102
.LBB1_100:                              // =>This Inner Loop Header: Depth=1
	ldr	x1, [sp, #512]
	ldr	x9, [sp, #520]
	cmp	x1, x9
	b.eq	.LBB1_98
// %bb.101:                             //   in Loop: Header=BB1_100 Depth=1
	str	w8, [x1], #4
	str	x1, [sp, #512]
	b	.LBB1_99
.LBB1_102:
	ldp	x11, x8, [sp, #504]
	cmp	x11, x8
	b.ne	.LBB1_104
// %bb.103:
	mov	w1, wzr
	b	.LBB1_110
.LBB1_104:
	sub	x9, x8, x11
	sub	x9, x9, #4
	cmp	x9, #28
	b.hs	.LBB1_106
// %bb.105:
	mov	w1, wzr
	mov	x9, x11
	b	.LBB1_109
.LBB1_106:
	lsr	x9, x9, #2
	movi	v0.2d, #0000000000000000
	movi	v1.2d, #0000000000000000
	add	x10, x9, #1
	and	x12, x10, #0x7ffffffffffffff8
	add	x9, x11, x12, lsl #2
	add	x11, x11, #16
	mov	x13, x12
.LBB1_107:                              // =>This Inner Loop Header: Depth=1
	ldp	q2, q3, [x11, #-16]
	subs	x13, x13, #8
	add	x11, x11, #32
	add	v0.4s, v2.4s, v0.4s
	add	v1.4s, v3.4s, v1.4s
	b.ne	.LBB1_107
// %bb.108:
	add	v0.4s, v1.4s, v0.4s
	cmp	x10, x12
	addv	s0, v0.4s
	fmov	w1, s0
	b.eq	.LBB1_110
.LBB1_109:                              // =>This Inner Loop Header: Depth=1
	ldr	w10, [x9], #4
	cmp	x9, x8
	add	w1, w10, w1
	b.ne	.LBB1_109
.LBB1_110:
.Ltmp153:
	adrp	x0, _ZSt4cout
	add	x0, x0, :lo12:_ZSt4cout
	bl	_ZNSolsEi
.Ltmp154:
// %bb.111:
.Ltmp155:
	adrp	x1, .L.str.3
	add	x1, x1, :lo12:.L.str.3
	mov	w2, #1                          // =0x1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp156:
// %bb.112:
	add	x0, sp, #496
	bl	_ZNSt6vectorIiNSt3pmr21polymorphic_allocatorIiEEED2Ev
	add	x0, sp, #320
	bl	_ZNSt3pmr25monotonic_buffer_resourceD1Ev
	ldr	w8, [sp, #560]
	ldr	w9, [sp, #564]
	sub	w1, w8, w9
.Ltmp158:
	adrp	x0, _ZSt4cout
	add	x0, x0, :lo12:_ZSt4cout
	bl	_ZNSolsEi
.Ltmp159:
// %bb.113:
.Ltmp160:
	adrp	x1, .L.str.5
	add	x1, x1, :lo12:.L.str.5
	mov	w2, #1                          // =0x1
	mov	x19, x0
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp161:
// %bb.114:
	ldr	x1, [sp, #568]
.Ltmp162:
	mov	x0, x19
	bl	_ZNSo9_M_insertImEERSoT_
.Ltmp163:
// %bb.115:
.Ltmp164:
	adrp	x1, .L.str.3
	add	x1, x1, :lo12:.L.str.3
	mov	w2, #1                          // =0x1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp165:
// %bb.116:
	stp	xzr, xzr, [sp, #496]
.Ltmp166:
	add	x0, sp, #320
	add	x1, sp, #496
	add	x2, sp, #552
	add	x21, sp, #320
	add	x20, sp, #496
	bl	_ZNSt3pmr28unsynchronized_pool_resourceC2ERKNS_12pool_optionsEPNS_15memory_resourceE
.Ltmp167:
// %bb.117:
	add	x9, sp, #464
	mov	w19, wzr
	str	x21, [sp, #496]
	add	x8, x20, #16
	add	x20, x9, #16
	mov	w21, #34953                     // =0x8889
	mov	w22, #60                        // =0x3c
	mov	w23, #1439                      // =0x59f
	mov	w24, #501                       // =0x1f5
	str	wzr, [sp, #512]
	str	xzr, [sp, #520]
	str	x8, [sp, #528]
	str	x8, [sp, #536]
	str	xzr, [sp, #544]
.LBB1_118:                              // =>This Inner Loop Header: Depth=1
	and	w8, w19, #0xffff
	mul	w8, w8, w21
	lsr	w8, w8, #21
	msub	w8, w8, w22, w19
.Ltmp169:
	add	x0, sp, #464
	and	x1, x8, #0xffff
	add	x3, sp, #96
	mov	w2, #120                        // =0x78
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEmcRKS3_
.Ltmp170:
// %bb.119:                             //   in Loop: Header=BB1_118 Depth=1
	lsl	w8, w19, #3
	sub	w8, w8, w19
	and	w9, w8, #0xffff
	mul	w9, w9, w23
	lsr	w9, w9, #16
	sub	w10, w8, w9
	and	w10, w10, #0xfffe
	add	w9, w9, w10, lsr #1
	lsr	w9, w9, #8
	msub	w8, w9, w24, w8
	and	w8, w8, #0xffff
	str	w8, [sp, #136]
.Ltmp172:
	add	x0, sp, #496
	add	x1, sp, #136
	bl	_ZNSt3mapIiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEESt4lessIiENS5_ISt4pairIKiS7_EEEEixEOi
.Ltmp173:
// %bb.120:                             //   in Loop: Header=BB1_118 Depth=1
	ldp	x3, x4, [sp, #464]
	ldr	x2, [x0, #16]
.Ltmp174:
	mov	x1, xzr
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEE10_M_replaceEmmPKcm
.Ltmp175:
// %bb.121:                             //   in Loop: Header=BB1_118 Depth=1
	ldr	x0, [sp, #464]
	cmp	x0, x20
	b.eq	.LBB1_123
// %bb.122:                             //   in Loop: Header=BB1_118 Depth=1
	bl	_ZdlPv
.LBB1_123:                              //   in Loop: Header=BB1_118 Depth=1
	add	w19, w19, #1
	cmp	w19, #500
	b.ne	.LBB1_118
// %bb.124:
	str	wzr, [sp, #464]
.LBB1_125:                              // =>This Inner Loop Header: Depth=1
.Ltmp177:
	add	x0, sp, #496
	add	x1, sp, #464
	bl	_ZNSt3mapIiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEESt4lessIiENS5_ISt4pairIKiS7_EEEE5eraseERSB_
.Ltmp178:
// %bb.126:                             //   in Loop: Header=BB1_125 Depth=1
	ldr	w8, [sp, #464]
	add	w9, w8, #1
	cmp	w8, #249
	str	w9, [sp, #464]
	b.lt	.LBB1_125
// %bb.127:
	ldr	x1, [sp, #544]
.Ltmp180:
	adrp	x0, _ZSt4cout
	add	x0, x0, :lo12:_ZSt4cout
	bl	_ZNSo9_M_insertImEERSoT_
.Ltmp181:
// %bb.128:
	mov	x19, x0
	mov	w8, #300                        // =0x12c
	str	w8, [sp, #464]
.Ltmp183:
	add	x0, sp, #496
	add	x1, sp, #464
	bl	_ZNSt3mapIiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEESt4lessIiENS5_ISt4pairIKiS7_EEEEixEOi
.Ltmp184:
// %bb.129:
	ldr	x1, [x0, #16]
.Ltmp185:
	mov	x0, x19
	bl	_ZNSo9_M_insertImEERSoT_
.Ltmp186:
// %bb.130:
.Ltmp187:
	adrp	x1, .L.str.3
	add	x1, x1, :lo12:.L.str.3
	mov	w2, #1                          // =0x1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp188:
// %bb.131:
	ldr	x8, [sp, #320]
	ldr	x8, [x8, #16]
.Ltmp190:
	add	x0, sp, #320
	mov	w1, #131072                     // =0x20000
	mov	w2, #16                         // =0x10
	blr	x8
	mov	x1, x0
.Ltmp191:
// %bb.132:
	ldr	x8, [sp, #320]
	ldr	x8, [x8, #24]
.Ltmp192:
	add	x0, sp, #320
	mov	w2, #131072                     // =0x20000
	mov	w3, #16                         // =0x10
	blr	x8
.Ltmp193:
// %bb.133:
	ldr	x8, [sp, #320]
	ldr	x8, [x8, #16]
.Ltmp195:
	add	x0, sp, #320
	mov	w1, #96                         // =0x60
	mov	w2, #32                         // =0x20
	blr	x8
.Ltmp196:
// %bb.134:
.Ltmp197:
	adrp	x0, _ZSt4cout
	add	x0, x0, :lo12:_ZSt4cout
	mov	x1, xzr
	bl	_ZNSo9_M_insertImEERSoT_
.Ltmp198:
// %bb.135:
.Ltmp199:
	adrp	x1, .L.str.3
	add	x1, x1, :lo12:.L.str.3
	mov	w2, #1                          // =0x1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp200:
// %bb.136:
	add	x0, sp, #496
	bl	_ZNSt3mapIiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEESt4lessIiENS5_ISt4pairIKiS7_EEEED2Ev
	add	x0, sp, #320
	bl	_ZNSt3pmr28unsynchronized_pool_resourceD1Ev
	ldr	x1, [sp, #568]
.Ltmp202:
	adrp	x0, _ZSt4cout
	add	x0, x0, :lo12:_ZSt4cout
	bl	_ZNSo9_M_insertImEERSoT_
.Ltmp203:
// %bb.137:
.Ltmp204:
	adrp	x1, .L.str.3
	add	x1, x1, :lo12:.L.str.3
	mov	w2, #1                          // =0x1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp205:
// %bb.138:
	adrp	x8, .LCPI1_2
	ldr	q0, [x8, :lo12:.LCPI1_2]
	str	q0, [sp, #496]
.Ltmp206:
	add	x0, sp, #320
	add	x1, sp, #496
	add	x2, sp, #552
	bl	_ZNSt3pmr26synchronized_pool_resourceC1ERKNS_12pool_optionsEPNS_15memory_resourceE
.Ltmp207:
// %bb.139:
	ldr	x1, [sp, #336]
.Ltmp209:
	adrp	x0, _ZSt4cout
	add	x0, x0, :lo12:_ZSt4cout
	bl	_ZNSo9_M_insertImEERSoT_
.Ltmp210:
// %bb.140:
.Ltmp211:
	adrp	x1, .L.str.5
	add	x1, x1, :lo12:.L.str.5
	mov	w2, #1                          // =0x1
	mov	x19, x0
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp212:
// %bb.141:
	ldr	x1, [sp, #328]
.Ltmp214:
	mov	x0, x19
	bl	_ZNSo9_M_insertImEERSoT_
.Ltmp215:
// %bb.142:
.Ltmp216:
	adrp	x1, .L.str.3
	add	x1, x1, :lo12:.L.str.3
	mov	w2, #1                          // =0x1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp217:
// %bb.143:
	add	x9, sp, #496
	add	x8, sp, #320
	str	xzr, [sp, #520]
	add	x19, x9, #8
	str	wzr, [sp, #464]
	stp	x8, x19, [sp, #496]
	str	x19, [sp, #512]
.LBB1_144:                              // =>This Inner Loop Header: Depth=1
.Ltmp219:
	add	x0, sp, #496
	add	x1, sp, #464
	bl	_ZNSt7__cxx114listIiNSt3pmr21polymorphic_allocatorIiEEE9push_backERKi
.Ltmp220:
// %bb.145:                             //   in Loop: Header=BB1_144 Depth=1
	ldr	w8, [sp, #464]
	add	w9, w8, #1
	cmp	w8, #99
	str	w9, [sp, #464]
	b.lt	.LBB1_144
// %bb.146:
	mov	x0, x19
	bl	_ZNSt8__detail15_List_node_base10_M_reverseEv
.Ltmp222:
	add	x0, sp, #496
	bl	_ZNSt7__cxx114listIiNSt3pmr21polymorphic_allocatorIiEEE4sortEv
.Ltmp223:
// %bb.147:
	ldr	x8, [sp, #504]
	ldr	w1, [x8, #16]
.Ltmp224:
	adrp	x0, _ZSt4cout
	add	x0, x0, :lo12:_ZSt4cout
	bl	_ZNSolsEi
.Ltmp225:
// %bb.148:
	ldr	x8, [sp, #512]
	ldr	w1, [x8, #16]
.Ltmp226:
	bl	_ZNSolsEi
.Ltmp227:
// %bb.149:
.Ltmp228:
	adrp	x1, .L.str.3
	add	x1, x1, :lo12:.L.str.3
	mov	w2, #1                          // =0x1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp229:
// %bb.150:
	add	x0, sp, #496
	bl	_ZNSt7__cxx1110_List_baseIiNSt3pmr21polymorphic_allocatorIiEEED2Ev
	add	x0, sp, #320
	bl	_ZNSt3pmr26synchronized_pool_resourceD1Ev
	ldr	x1, [sp, #568]
.Ltmp231:
	adrp	x0, _ZSt4cout
	add	x0, x0, :lo12:_ZSt4cout
	bl	_ZNSo9_M_insertImEERSoT_
.Ltmp232:
// %bb.151:
	mov	x19, x0
	bl	_ZNSt3pmr20get_default_resourceEv
	mov	x20, x0
	bl	_ZNSt3pmr19new_delete_resourceEv
	cmp	x20, x0
	cset	w1, eq
.Ltmp233:
	mov	x0, x19
	bl	_ZNSo9_M_insertIbEERSoT_
.Ltmp234:
// %bb.152:
.Ltmp235:
	adrp	x1, .L.str.3
	add	x1, x1, :lo12:.L.str.3
	mov	w2, #1                          // =0x1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp236:
// %bb.153:
	bl	_ZNSt3pmr20null_memory_resourceEv
	ldr	x8, [x0]
	ldr	x8, [x8, #16]
.Ltmp238:
	mov	w1, #1                          // =0x1
	mov	w2, #16                         // =0x10
	blr	x8
.Ltmp239:
	b	.LBB1_158
.LBB1_154:
.Ltmp240:
	cmp	w1, #3
	mov	x19, x0
	b.ne	.LBB1_476
// %bb.155:
	mov	x0, x19
	bl	__cxa_begin_catch
	ldr	x8, [x0]
	ldr	x8, [x8, #16]
	blr	x8
	mov	x1, x0
.Ltmp241:
	adrp	x0, _ZSt4cout
	add	x0, x0, :lo12:_ZSt4cout
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
.Ltmp242:
// %bb.156:
.Ltmp243:
	adrp	x1, .L.str.3
	add	x1, x1, :lo12:.L.str.3
	mov	w2, #1                          // =0x1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp244:
// %bb.157:
.Ltmp248:
	bl	__cxa_end_catch
.Ltmp249:
.LBB1_158:
.Ltmp251:
	mov	w0, #96                         // =0x60
	bl	_Znwm
.Ltmp252:
// %bb.159:
	adrp	x8, .LCPI1_3
	mov	x20, x0
	ldr	q0, [x8, :lo12:.LCPI1_3]
	adrp	x8, .LCPI1_4
	ldr	q1, [x8, :lo12:.LCPI1_4]
	adrp	x8, .LCPI1_5
	ldr	q2, [x8, :lo12:.LCPI1_5]
	adrp	x8, .LCPI1_6
	stp	q0, q1, [x0]
	ldr	q0, [x8, :lo12:.LCPI1_6]
	adrp	x8, .LCPI1_7
	ldr	q1, [x8, :lo12:.LCPI1_7]
	adrp	x8, .LCPI1_8
	stp	q2, q0, [x0, #32]
	ldr	q0, [x8, :lo12:.LCPI1_8]
	mov	w8, #2                          // =0x2
	str	x8, [sp, #496]
	stp	q1, q0, [x0, #64]
.Ltmp254:
	mov	w0, #16                         // =0x10
	bl	_Znwm
.Ltmp255:
// %bb.160:
	adrp	x8, .LCPI1_9
	str	x0, [sp, #504]
	ldr	q0, [x8, :lo12:.LCPI1_9]
	mov	w8, #2                          // =0x2
	str	x8, [sp, #464]
	str	q0, [x0]
.Ltmp257:
	mov	w0, #16                         // =0x10
	bl	_Znwm
.Ltmp258:
// %bb.161:
	adrp	x8, .LCPI1_10
	str	x0, [sp, #472]
	ldr	q0, [x8, :lo12:.LCPI1_10]
	str	q0, [x0]
.Ltmp260:
	add	x0, sp, #136
	add	x2, sp, #496
	add	x3, sp, #464
	mov	w1, #3                          // =0x3
	bl	_ZNSt6gsliceC2EmRKSt8valarrayImES3_
.Ltmp261:
// %bb.162:
	ldr	x8, [sp, #136]
	add	x8, x8, #48
	stp	x20, x8, [sp, #320]
.Ltmp263:
	add	x0, sp, #304
	add	x1, sp, #320
	bl	_ZNSt8valarrayIiEC2ERKSt12gslice_arrayIiE
.Ltmp264:
// %bb.163:
	add	x0, sp, #136
	bl	_ZNSt6gsliceD2Ev
	ldr	x0, [sp, #472]
	bl	_ZdlPv
	ldr	x0, [sp, #504]
	bl	_ZdlPv
	ldp	x8, x9, [sp, #304]
	add	x10, x9, x8, lsl #2
	cmp	x8, #0
	csel	x22, xzr, x9, eq
	csel	x23, xzr, x10, eq
	cmp	x22, x23
	b.eq	.LBB1_168
// %bb.164:
	adrp	x19, _ZSt4cout
	add	x19, x19, :lo12:_ZSt4cout
	adrp	x21, .L.str.5
	add	x21, x21, :lo12:.L.str.5
.LBB1_165:                              // =>This Inner Loop Header: Depth=1
	ldr	w1, [x22]
.Ltmp266:
	mov	x0, x19
	bl	_ZNSolsEi
.Ltmp267:
// %bb.166:                             //   in Loop: Header=BB1_165 Depth=1
.Ltmp268:
	mov	x1, x21
	mov	w2, #1                          // =0x1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp269:
// %bb.167:                             //   in Loop: Header=BB1_165 Depth=1
	add	x22, x22, #4
	cmp	x22, x23
	b.ne	.LBB1_165
.LBB1_168:
	ldp	w8, w9, [x20]
	ldp	w10, w11, [x20, #8]
	ldp	w12, w13, [x20, #16]
	add	w8, w9, w8
	add	w9, w11, w10
	ldp	w10, w11, [x20, #24]
	add	w8, w9, w8
	add	w9, w13, w12
	ldp	w14, w12, [x20, #32]
	add	w9, w10, w9
	add	w8, w9, w8
	add	w10, w14, w11
	add	w9, w12, w10
	ldp	w11, w10, [x20, #40]
	ldp	w13, w14, [x20, #56]
	add	w9, w11, w9
	add	w8, w9, w8
	ldp	w11, w9, [x20, #48]
	add	w10, w11, w10
	ldp	w11, w12, [x20, #64]
	add	w9, w9, w10
	add	w9, w13, w9
	add	w11, w12, w11
	add	w9, w14, w9
	ldp	w10, w12, [x20, #72]
	add	w8, w9, w8
	add	w10, w10, w11
	add	w10, w12, w10
	ldp	w11, w12, [x20, #80]
	add	w10, w11, w10
	ldp	w11, w13, [x20, #88]
	add	w9, w12, w10
	add	w8, w9, w8
	add	w9, w13, w11
.Ltmp271:
	adrp	x0, _ZSt4cout
	add	x0, x0, :lo12:_ZSt4cout
	add	w1, w9, w8
	bl	_ZNSolsEi
.Ltmp272:
// %bb.169:
.Ltmp273:
	adrp	x1, .L.str.3
	add	x1, x1, :lo12:.L.str.3
	mov	w2, #1                          // =0x1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp274:
// %bb.170:
	bl	_ZNSt3_V216generic_categoryEv
	mov	x19, x0
	mov	w8, #22                         // =0x16
	stp	x8, x0, [sp, #496]
.Ltmp276:
	adrp	x0, _ZSt4cout
	add	x0, x0, :lo12:_ZSt4cout
	add	x1, sp, #496
	bl	_ZStlsIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_RKSt10error_code
.Ltmp277:
// %bb.171:
.Ltmp278:
	adrp	x1, .L.str.5
	add	x1, x1, :lo12:.L.str.5
	mov	w2, #1                          // =0x1
	mov	x22, x0
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp279:
// %bb.172:
	bl	_ZNSt3_V215system_categoryEv
	ldr	x8, [x0]
	mov	x21, x0
	ldr	x9, [x8, #32]
.Ltmp281:
	add	x8, sp, #320
	mov	w1, #2                          // =0x2
	blr	x9
.Ltmp282:
// %bb.173:
	ldp	x1, x2, [sp, #320]
.Ltmp284:
	mov	x0, x22
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp285:
// %bb.174:
.Ltmp286:
	adrp	x1, .L.str.5
	add	x1, x1, :lo12:.L.str.5
	mov	w2, #1                          // =0x1
	mov	x22, x0
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp287:
// %bb.175:
	ldr	x8, [x19]
	mov	x0, x19
	ldr	x8, [x8, #16]
	blr	x8
	mov	x1, x0
.Ltmp288:
	mov	x0, x22
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
.Ltmp289:
// %bb.176:
	mov	x22, x0
	mov	w8, #2                          // =0x2
	add	x0, sp, #464
	add	x1, sp, #136
	str	x21, [sp, #472]
	str	w8, [sp, #464]
	stp	x8, x19, [sp, #136]
	bl	_ZSteqRKSt10error_codeRKSt15error_condition
.Ltmp291:
	and	w1, w0, #0x1
	mov	x0, x22
	bl	_ZNSo9_M_insertIbEERSoT_
.Ltmp292:
// %bb.177:
.Ltmp293:
	adrp	x1, .L.str.3
	add	x1, x1, :lo12:.L.str.3
	mov	w2, #1                          // =0x1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp294:
// %bb.178:
	ldr	x0, [sp, #320]
	add	x8, sp, #320
	add	x8, x8, #16
	cmp	x0, x8
	b.eq	.LBB1_180
// %bb.179:
	bl	_ZdlPv
.LBB1_180:
	mov	w0, #32                         // =0x20
	bl	__cxa_allocate_exception
	mov	x21, x0
.Ltmp296:
	adrp	x3, .L.str.6
	add	x3, x3, :lo12:.L.str.6
	mov	w1, #13                         // =0xd
	mov	x2, x19
	bl	_ZNSt12system_errorC2ESt10error_codePKc
.Ltmp297:
// %bb.181:
.Ltmp299:
	adrp	x1, _ZTISt12system_error
	add	x1, x1, :lo12:_ZTISt12system_error
	adrp	x2, _ZNSt12system_errorD1Ev
	add	x2, x2, :lo12:_ZNSt12system_errorD1Ev
	mov	x0, x21
	bl	__cxa_throw
.Ltmp300:
// %bb.182:
.LBB1_183:
.Ltmp301:
	mov	x22, x1
	mov	x19, x0
	b	.LBB1_185
.LBB1_184:
.Ltmp298:
	mov	x19, x0
	mov	x0, x21
	mov	x22, x1
	bl	__cxa_free_exception
.LBB1_185:
	cmp	w22, #4
	b.ne	.LBB1_441
// %bb.186:
	mov	x0, x19
	bl	__cxa_begin_catch
	ldr	x8, [x0]
	ldr	x8, [x8, #16]
	blr	x8
	mov	x1, x0
.Ltmp302:
	adrp	x0, _ZSt4cout
	add	x0, x0, :lo12:_ZSt4cout
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
.Ltmp303:
// %bb.187:
.Ltmp304:
	adrp	x1, .L.str.3
	add	x1, x1, :lo12:.L.str.3
	mov	w2, #1                          // =0x1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp305:
// %bb.188:
.Ltmp309:
	bl	__cxa_end_catch
.Ltmp310:
// %bb.189:
.Ltmp312:
	add	x0, sp, #320
	bl	_ZNSt6threadC2IZ4mainE3$_5JEvEEOT_DpOT0_
.Ltmp313:
// %bb.190:
.Ltmp315:
	add	x0, sp, #320
	bl	_ZNSt6thread4joinEv
.Ltmp316:
// %bb.191:
.Ltmp317:
	adrp	x0, _ZSt4cout
	add	x0, x0, :lo12:_ZSt4cout
	adrp	x1, .L.str.7
	add	x1, x1, :lo12:.L.str.7
	mov	w2, #4                          // =0x4
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp318:
// %bb.192:
	ldr	x8, [sp, #320]
	cbnz	x8, .LBB1_194
	b	.LBB1_199
.LBB1_193:
.Ltmp319:
	ldr	x8, [sp, #320]
	cbz	x8, .LBB1_196
.LBB1_194:
	bl	_ZSt9terminatev
.LBB1_195:
.Ltmp314:
.LBB1_196:
	mov	x19, x0
	cmp	w1, #5
	b.ne	.LBB1_441
// %bb.197:
	mov	x0, x19
	bl	__cxa_begin_catch
.Ltmp320:
	adrp	x0, _ZSt4cout
	add	x0, x0, :lo12:_ZSt4cout
	adrp	x1, .L.str.7
	add	x1, x1, :lo12:.L.str.7
	mov	w2, #4                          // =0x4
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp321:
// %bb.198:
.Ltmp325:
	bl	__cxa_end_catch
.Ltmp326:
.LBB1_199:
.Ltmp328:
	mov	w0, #24                         // =0x18
	bl	_Znwm
.Ltmp329:
// %bb.200:
	movi	v8.2s, #1
	adrp	x19, _ZTVSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE+16
	add	x19, x19, :lo12:_ZTVSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE+16
	mov	w8, #3                          // =0x3
	mov	x9, x0
	str	x19, [x0]
	str	w8, [x9, #16]!
	stp	x9, x0, [sp, #288]
	str	d8, [x0, #8]
.Ltmp331:
	mov	w0, #24                         // =0x18
	bl	_Znwm
.Ltmp332:
// %bb.201:
	mov	w8, #4                          // =0x4
	mov	x9, x0
	str	d8, [x0, #8]
	str	x19, [x0]
	str	w8, [x9, #16]!
	stp	x9, x0, [sp, #272]
.Ltmp334:
	add	x0, sp, #288
	add	x1, sp, #272
	bl	_ZSt12atomic_storeIiEvPSt10shared_ptrIT_ES2_
.Ltmp335:
// %bb.202:
	add	x0, sp, #272
	bl	_ZNSt12__shared_ptrIiLN9__gnu_cxx12_Lock_policyE2EED2Ev
.Ltmp337:
	add	x8, sp, #320
	add	x0, sp, #288
	bl	_ZSt11atomic_loadIiESt10shared_ptrIT_EPKS2_
.Ltmp338:
// %bb.203:
	ldr	x8, [sp, #320]
	ldr	w1, [x8]
.Ltmp340:
	adrp	x0, _ZSt4cout
	add	x0, x0, :lo12:_ZSt4cout
	bl	_ZNSolsEi
.Ltmp341:
// %bb.204:
.Ltmp342:
	adrp	x1, .L.str.3
	add	x1, x1, :lo12:.L.str.3
	mov	w2, #1                          // =0x1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp343:
// %bb.205:
	add	x0, sp, #320
	bl	_ZNSt12__shared_ptrIiLN9__gnu_cxx12_Lock_policyE2EED2Ev
	ldp	x8, x9, [sp, #288]
	adrp	x23, __libc_single_threaded
	stp	x8, x9, [sp, #240]
	cbz	x9, .LBB1_209
// %bb.206:
	ldrb	w10, [x23, :lo12:__libc_single_threaded]
	cbnz	w10, .LBB1_208
// %bb.207:
	add	x1, x9, #8
	mov	w0, #1                          // =0x1
	bl	__aarch64_ldadd4_acq_rel
	ldp	x8, x9, [sp, #240]
	b	.LBB1_209
.LBB1_208:
	ldr	w10, [x9, #8]
	add	w10, w10, #1
	str	w10, [x9, #8]
.LBB1_209:
	add	x0, sp, #240
	stp	xzr, xzr, [sp, #240]
	stp	x8, x9, [sp, #256]
	bl	_ZNSt12__shared_ptrIiLN9__gnu_cxx12_Lock_policyE2EED2Ev
	add	x8, sp, #320
	add	x0, sp, #256
	mov	w1, #5                          // =0x5
	bl	_ZNKSt6atomicISt10shared_ptrIiEE4loadESt12memory_order
	ldr	x8, [sp, #320]
	ldr	w1, [x8]
.Ltmp345:
	adrp	x0, _ZSt4cout
	add	x0, x0, :lo12:_ZSt4cout
	bl	_ZNSolsEi
.Ltmp346:
// %bb.210:
.Ltmp347:
	adrp	x1, .L.str.3
	add	x1, x1, :lo12:.L.str.3
	mov	w2, #1                          // =0x1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp348:
// %bb.211:
	add	x0, sp, #320
	bl	_ZNSt12__shared_ptrIiLN9__gnu_cxx12_Lock_policyE2EED2Ev
	stp	xzr, xzr, [sp, #224]
.Ltmp350:
	add	x0, sp, #320
	add	x1, sp, #224
	bl	_ZNSt10shared_ptrIiEC2IivEERKSt8weak_ptrIT_E
.Ltmp351:
// %bb.212:
	add	x0, sp, #320
	bl	_ZNSt12__shared_ptrIiLN9__gnu_cxx12_Lock_policyE2EED2Ev
	b	.LBB1_217
.LBB1_213:
.Ltmp352:
	cmp	w1, #6
	mov	x19, x0
	b.ne	.LBB1_413
// %bb.214:
	mov	x0, x19
	bl	__cxa_begin_catch
	ldr	x8, [x0]
	ldr	x8, [x8, #16]
	blr	x8
	mov	x1, x0
.Ltmp353:
	adrp	x0, _ZSt4cout
	add	x0, x0, :lo12:_ZSt4cout
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
.Ltmp354:
// %bb.215:
.Ltmp355:
	adrp	x1, .L.str.3
	add	x1, x1, :lo12:.L.str.3
	mov	w2, #1                          // =0x1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp356:
// %bb.216:
.Ltmp360:
	bl	__cxa_end_catch
.Ltmp361:
.LBB1_217:
	adrp	x8, _ZNSt3any17_Manager_internalIiE9_S_manageENS_3_OpEPKS_PNS_4_ArgE
	add	x8, x8, :lo12:_ZNSt3any17_Manager_internalIiE9_S_manageENS_3_OpEPKS_PNS_4_ArgE
	stp	x8, xzr, [sp, #208]
	mov	w8, #5                          // =0x5
	str	w8, [sp, #216]
.Ltmp363:
	add	x8, sp, #176
	add	x0, sp, #208
	add	x19, sp, #176
	bl	_ZSt8any_castINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEET_RSt3any
.Ltmp364:
// %bb.218:
	ldr	x0, [sp, #176]
	add	x8, x19, #16
	cmp	x0, x8
	b.eq	.LBB1_224
// %bb.219:
	bl	_ZdlPv
	b	.LBB1_224
.LBB1_220:
.Ltmp365:
	cmp	w1, #7
	mov	x19, x0
	b.ne	.LBB1_410
// %bb.221:
	mov	x0, x19
	bl	__cxa_begin_catch
	ldr	x8, [x0]
	ldr	x8, [x8, #16]
	blr	x8
	mov	x1, x0
.Ltmp366:
	adrp	x0, _ZSt4cout
	add	x0, x0, :lo12:_ZSt4cout
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
.Ltmp367:
// %bb.222:
.Ltmp368:
	adrp	x1, .L.str.3
	add	x1, x1, :lo12:.L.str.3
	mov	w2, #1                          // =0x1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp369:
// %bb.223:
.Ltmp373:
	bl	__cxa_end_catch
.Ltmp374:
.LBB1_224:
.Ltmp376:
	adrp	x1, .L.str.8
	add	x1, x1, :lo12:.L.str.8
	add	x0, sp, #496
	bl	_ZNSt7variantIJiNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEEC2IRA2_KcvvS5_vEEOT_
.Ltmp377:
// %bb.225:
.Ltmp379:
	add	x0, sp, #496
	bl	_ZSt3getIiJiNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEERT_RSt7variantIJDpT0_EE
.Ltmp380:
	b	.LBB1_230
.LBB1_226:
.Ltmp381:
	cmp	w1, #8
	mov	x19, x0
	b.ne	.LBB1_404
// %bb.227:
	mov	x0, x19
	bl	__cxa_begin_catch
	ldr	x8, [x0]
	ldr	x8, [x8, #16]
	blr	x8
	mov	x1, x0
.Ltmp382:
	adrp	x0, _ZSt4cout
	add	x0, x0, :lo12:_ZSt4cout
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
.Ltmp383:
// %bb.228:
.Ltmp384:
	adrp	x1, .L.str.3
	add	x1, x1, :lo12:.L.str.3
	mov	w2, #1                          // =0x1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp385:
// %bb.229:
.Ltmp389:
	bl	__cxa_end_catch
.Ltmp390:
.LBB1_230:
.Ltmp392:
	bl	_ZSt27__throw_bad_optional_accessv
.Ltmp393:
// %bb.231:
.LBB1_232:
.Ltmp394:
	cmp	w1, #9
	mov	x19, x0
	b.ne	.LBB1_404
// %bb.233:
	mov	x0, x19
	bl	__cxa_begin_catch
	ldr	x8, [x0]
	ldr	x8, [x8, #16]
	blr	x8
	mov	x1, x0
.Ltmp395:
	adrp	x0, _ZSt4cout
	add	x0, x0, :lo12:_ZSt4cout
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
.Ltmp396:
// %bb.234:
.Ltmp397:
	adrp	x1, .L.str.3
	add	x1, x1, :lo12:.L.str.3
	mov	w2, #1                          // =0x1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp398:
// %bb.235:
.Ltmp402:
	bl	__cxa_end_catch
.Ltmp403:
// %bb.236:
	movi	v0.2d, #0000000000000000
	stp	q0, q0, [sp, #464]
.Ltmp405:
	bl	_ZSt25__throw_bad_function_callv
.Ltmp406:
// %bb.237:
.LBB1_238:
.Ltmp407:
	cmp	w1, #10
	mov	x19, x0
	b.ne	.LBB1_397
// %bb.239:
	mov	x0, x19
	bl	__cxa_begin_catch
	ldr	x8, [x0]
	ldr	x8, [x8, #16]
	blr	x8
	mov	x1, x0
.Ltmp408:
	adrp	x0, _ZSt4cout
	add	x0, x0, :lo12:_ZSt4cout
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
.Ltmp409:
// %bb.240:
.Ltmp410:
	adrp	x1, .L.str.3
	add	x1, x1, :lo12:.L.str.3
	mov	w2, #1                          // =0x1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp411:
// %bb.241:
.Ltmp415:
	bl	__cxa_end_catch
.Ltmp416:
// %bb.242:
	mov	w8, #37                         // =0x25
	str	x8, [sp, #136]
.Ltmp418:
	adrp	x0, _ZSt4cout
	add	x0, x0, :lo12:_ZSt4cout
	add	x1, sp, #136
	bl	_ZStlsIcSt11char_traitsIcELm10EERSt13basic_ostreamIT_T0_ES6_RKSt6bitsetIXT1_EE
.Ltmp419:
// %bb.243:
.Ltmp420:
	adrp	x1, .L.str.5
	add	x1, x1, :lo12:.L.str.5
	mov	w2, #1                          // =0x1
	mov	x19, x0
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp421:
// %bb.244:
.Ltmp423:
	adrp	x1, .L.str.9
	add	x1, x1, :lo12:.L.str.9
	add	x0, sp, #320
	mov	x2, #-1                         // =0xffffffffffffffff
	mov	w3, #48                         // =0x30
	mov	w4, #49                         // =0x31
	bl	_ZNSt6bitsetILm70EEC2IcEEPKT_NSt7__cxx1112basic_stringIS2_St11char_traitsIS2_ESaIS2_EE9size_typeES2_S2_
.Ltmp424:
// %bb.245:
	ldp	d0, d1, [sp, #320]
	cnt	v0.8b, v0.8b
	cnt	v1.8b, v1.8b
	uaddlv	h0, v0.8b
	uaddlv	h1, v1.8b
	fmov	w8, s0
	fmov	w9, s1
.Ltmp425:
	add	x1, x9, x8
	mov	x0, x19
	bl	_ZNSo9_M_insertImEERSoT_
.Ltmp426:
// %bb.246:
.Ltmp427:
	adrp	x1, .L.str.3
	add	x1, x1, :lo12:.L.str.3
	mov	w2, #1                          // =0x1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp428:
// %bb.247:
.Ltmp430:
	adrp	x1, .L.str.10
	add	x1, x1, :lo12:.L.str.10
	add	x0, sp, #320
	add	x2, sp, #175
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_
.Ltmp431:
// %bb.248:
.Ltmp433:
	add	x0, sp, #320
	mov	x1, xzr
	mov	w2, #10                         // =0xa
	bl	_ZNSt7__cxx114stoiERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPmi
	mov	w1, w0
.Ltmp434:
// %bb.249:
.Ltmp435:
	adrp	x0, _ZSt4cout
	add	x0, x0, :lo12:_ZSt4cout
	bl	_ZNSolsEi
.Ltmp436:
// %bb.250:
.Ltmp438:
	mov	x19, x0
	adrp	x1, .L.str.11
	add	x1, x1, :lo12:.L.str.11
	add	x0, sp, #136
	add	x2, sp, #135
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_
.Ltmp439:
// %bb.251:
.Ltmp441:
	add	x0, sp, #136
	mov	x1, xzr
	bl	_ZNSt7__cxx114stodERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPm
.Ltmp442:
// %bb.252:
.Ltmp443:
	mov	x0, x19
	bl	_ZNSo9_M_insertIdEERSoT_
.Ltmp444:
// %bb.253:
.Ltmp446:
	mov	x19, x0
	adrp	x1, .L.str.12
	add	x1, x1, :lo12:.L.str.12
	add	x0, sp, #96
	add	x2, sp, #95
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_
.Ltmp447:
// %bb.254:
.Ltmp449:
	add	x0, sp, #96
	mov	x1, xzr
	mov	w2, #10                         // =0xa
	bl	_ZNSt7__cxx115stollERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPmi
	mov	x1, x0
.Ltmp450:
// %bb.255:
.Ltmp451:
	mov	x0, x19
	bl	_ZNSo9_M_insertIxEERSoT_
.Ltmp452:
// %bb.256:
.Ltmp454:
	mov	x19, x0
	adrp	x1, .L.str.13
	add	x1, x1, :lo12:.L.str.13
	add	x0, sp, #56
	add	x2, sp, #55
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_
.Ltmp455:
// %bb.257:
.Ltmp457:
	add	x0, sp, #56
	mov	x1, xzr
	mov	w2, #16                         // =0x10
	add	x22, sp, #56
	bl	_ZNSt7__cxx115stoulERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPmi
	mov	x1, x0
.Ltmp458:
// %bb.258:
.Ltmp459:
	mov	x0, x19
	bl	_ZNSo9_M_insertImEERSoT_
.Ltmp460:
// %bb.259:
	ldr	x0, [sp, #56]
	add	x8, sp, #56
	add	x8, x8, #16
	cmp	x0, x8
	b.eq	.LBB1_261
// %bb.260:
	bl	_ZdlPv
.LBB1_261:
	ldr	x0, [sp, #96]
	add	x8, sp, #96
	add	x8, x8, #16
	cmp	x0, x8
	b.eq	.LBB1_263
// %bb.262:
	bl	_ZdlPv
.LBB1_263:
	ldr	x0, [sp, #136]
	add	x8, sp, #136
	add	x8, x8, #16
	cmp	x0, x8
	b.eq	.LBB1_265
// %bb.264:
	bl	_ZdlPv
.LBB1_265:
	ldr	x0, [sp, #320]
	add	x8, sp, #320
	add	x8, x8, #16
	cmp	x0, x8
	b.eq	.LBB1_267
// %bb.266:
	bl	_ZdlPv
.LBB1_267:
.Ltmp462:
	adrp	x1, .L.str.14
	add	x1, x1, :lo12:.L.str.14
	add	x0, sp, #320
	add	x2, sp, #136
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_
.Ltmp463:
// %bb.268:
.Ltmp465:
	add	x0, sp, #320
	mov	x1, xzr
	mov	w2, #10                         // =0xa
	add	x19, sp, #320
	bl	_ZNSt7__cxx114stoiERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPmi
.Ltmp466:
// %bb.269:
	ldr	x0, [sp, #320]
	add	x8, x19, #16
	cmp	x0, x8
	b.eq	.LBB1_297
// %bb.270:
	bl	_ZdlPv
	b	.LBB1_297
.LBB1_271:
.Ltmp467:
	ldr	x8, [sp, #320]
	add	x9, x19, #16
	mov	x21, x1
	mov	x19, x0
	cmp	x8, x9
	b.eq	.LBB1_293
// %bb.272:
	mov	x0, x8
	b	.LBB1_290
.LBB1_273:
.Ltmp464:
	b	.LBB1_292
.LBB1_274:
.Ltmp461:
	ldr	x8, [sp, #56]
	add	x9, x22, #16
	mov	x21, x1
	mov	x19, x0
	cmp	x8, x9
	b.eq	.LBB1_279
// %bb.275:
	mov	x0, x8
	bl	_ZdlPv
	b	.LBB1_279
.LBB1_276:
.Ltmp456:
	b	.LBB1_278
.LBB1_277:
.Ltmp453:
.LBB1_278:
	mov	x21, x1
	mov	x19, x0
.LBB1_279:
	ldr	x0, [sp, #96]
	add	x8, sp, #96
	add	x8, x8, #16
	cmp	x0, x8
	b.eq	.LBB1_284
// %bb.280:
	bl	_ZdlPv
	b	.LBB1_284
.LBB1_281:
.Ltmp448:
	b	.LBB1_283
.LBB1_282:
.Ltmp445:
.LBB1_283:
	mov	x21, x1
	mov	x19, x0
.LBB1_284:
	ldr	x0, [sp, #136]
	add	x8, sp, #136
	add	x8, x8, #16
	cmp	x0, x8
	b.eq	.LBB1_289
// %bb.285:
	bl	_ZdlPv
	b	.LBB1_289
.LBB1_286:
.Ltmp440:
	b	.LBB1_288
.LBB1_287:
.Ltmp437:
.LBB1_288:
	mov	x21, x1
	mov	x19, x0
.LBB1_289:
	ldr	x0, [sp, #320]
	add	x8, sp, #320
	add	x8, x8, #16
	cmp	x0, x8
	b.eq	.LBB1_293
.LBB1_290:
	bl	_ZdlPv
	b	.LBB1_293
.LBB1_291:
.Ltmp432:
.LBB1_292:
	mov	x21, x1
	mov	x19, x0
.LBB1_293:
	cmp	w21, #11
	b.ne	.LBB1_397
// %bb.294:
	mov	x0, x19
	bl	__cxa_begin_catch
	ldr	x8, [x0]
	ldr	x8, [x8, #16]
	blr	x8
	mov	x1, x0
.Ltmp468:
	adrp	x0, _ZSt4cout
	add	x0, x0, :lo12:_ZSt4cout
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
.Ltmp469:
// %bb.295:
.Ltmp470:
	adrp	x1, .L.str.3
	add	x1, x1, :lo12:.L.str.3
	mov	w2, #1                          // =0x1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp471:
// %bb.296:
.Ltmp475:
	bl	__cxa_end_catch
.Ltmp476:
.LBB1_297:
.Ltmp478:
	adrp	x1, .L.str.15
	add	x1, x1, :lo12:.L.str.15
	add	x0, sp, #320
	add	x2, sp, #136
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_
.Ltmp479:
// %bb.298:
.Ltmp481:
	add	x0, sp, #320
	mov	x1, xzr
	mov	w2, #10                         // =0xa
	add	x19, sp, #320
	bl	_ZNSt7__cxx114stoiERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPmi
.Ltmp482:
// %bb.299:
	ldr	x0, [sp, #320]
	add	x8, x19, #16
	cmp	x0, x8
	b.eq	.LBB1_308
// %bb.300:
	bl	_ZdlPv
	b	.LBB1_308
.LBB1_301:
.Ltmp483:
	ldr	x8, [sp, #320]
	add	x9, x19, #16
	mov	x21, x1
	mov	x19, x0
	cmp	x8, x9
	b.eq	.LBB1_304
// %bb.302:
	mov	x0, x8
	bl	_ZdlPv
	b	.LBB1_304
.LBB1_303:
.Ltmp480:
	mov	x21, x1
	mov	x19, x0
.LBB1_304:
	cmp	w21, #12
	b.ne	.LBB1_397
// %bb.305:
	mov	x0, x19
	bl	__cxa_begin_catch
	ldr	x8, [x0]
	ldr	x8, [x8, #16]
	blr	x8
	mov	x1, x0
.Ltmp484:
	adrp	x0, _ZSt4cout
	add	x0, x0, :lo12:_ZSt4cout
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
.Ltmp485:
// %bb.306:
.Ltmp486:
	adrp	x1, .L.str.3
	add	x1, x1, :lo12:.L.str.3
	mov	w2, #1                          // =0x1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp487:
// %bb.307:
.Ltmp491:
	bl	__cxa_end_catch
.Ltmp492:
.LBB1_308:
.Ltmp494:
	adrp	x0, _ZSt4cout
	add	x0, x0, :lo12:_ZSt4cout
	adrp	x1, .L.str.3
	add	x1, x1, :lo12:.L.str.3
	mov	w2, #1                          // =0x1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp495:
// %bb.309:
.Ltmp497:
	fmov	d0, #1.50000000
	adrp	x0, vsnprintf
	add	x0, x0, :lo12:vsnprintf
	adrp	x2, .L.str.33
	add	x2, x2, :lo12:.L.str.33
	add	x8, sp, #320
	mov	w1, #328                        // =0x148
	bl	_ZN9__gnu_cxx12__to_xstringINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEcEET_PFiPT0_mPKS8_St9__va_listEmSB_z
.Ltmp498:
// %bb.310:
	ldp	x1, x2, [sp, #320]
.Ltmp500:
	adrp	x0, _ZSt4cout
	add	x0, x0, :lo12:_ZSt4cout
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp501:
// %bb.311:
	mov	x19, x0
	add	x8, sp, #136
	mov	w0, #-7                         // =0xfffffff9
	bl	_ZNSt7__cxx119to_stringEi
	ldp	x1, x2, [sp, #136]
.Ltmp503:
	mov	x0, x19
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp504:
// %bb.312:
.Ltmp506:
	mov	x19, x0
	adrp	x0, vswprintf
	add	x0, x0, :lo12:vswprintf
	adrp	x2, .L.str.34
	add	x2, x2, :lo12:.L.str.34
	add	x8, sp, #96
	mov	w1, #16                         // =0x10
	mov	w3, #12                         // =0xc
	bl	_ZN9__gnu_cxx12__to_xstringINSt7__cxx1112basic_stringIwSt11char_traitsIwESaIwEEEwEET_PFiPT0_mPKS8_St9__va_listEmSB_z
.Ltmp507:
// %bb.313:
	ldr	x1, [sp, #104]
.Ltmp509:
	mov	x0, x19
	bl	_ZNSo9_M_insertImEERSoT_
.Ltmp510:
// %bb.314:
.Ltmp511:
	adrp	x1, .L.str.3
	add	x1, x1, :lo12:.L.str.3
	mov	w2, #1                          // =0x1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp512:
// %bb.315:
	ldr	x0, [sp, #96]
	add	x8, sp, #96
	add	x8, x8, #16
	cmp	x0, x8
	b.eq	.LBB1_317
// %bb.316:
	bl	_ZdlPv
.LBB1_317:
	ldr	x0, [sp, #136]
	add	x8, sp, #136
	add	x8, x8, #16
	cmp	x0, x8
	b.eq	.LBB1_319
// %bb.318:
	bl	_ZdlPv
.LBB1_319:
	ldr	x0, [sp, #320]
	add	x8, sp, #320
	add	x8, x8, #16
	cmp	x0, x8
	b.eq	.LBB1_321
// %bb.320:
	bl	_ZdlPv
.LBB1_321:
.Ltmp514:
	mov	w0, #24                         // =0x18
	bl	_Znwm
.Ltmp515:
// %bb.322:
	adrp	x8, .LCPI1_11
	mov	x21, x0
	stp	xzr, xzr, [x0, #8]
	ldr	d0, [x8, :lo12:.LCPI1_11]
	str	x0, [sp, #136]
	mov	x1, x21
	str	d0, [x0]
	mov	w0, #1                          // =0x1
	bl	__aarch64_ldadd4_relax
	add	x0, sp, #320
	add	x1, sp, #136
	bl	_ZNSt13stop_callbackIZ4mainE3$_0EC2IS0_TnNSt9enable_ifIX18is_constructible_vIS0_T_EEiE4typeELi0EEEOSt10stop_tokenOS4_
	ldr	x19, [sp, #136]
	cbz	x19, .LBB1_325
// %bb.323:
	mov	w0, #-1                         // =0xffffffff
	mov	x1, x19
	bl	__aarch64_ldadd4_acq_rel
	cmp	w0, #1
	b.ne	.LBB1_325
// %bb.324:
	mov	x0, x19
	bl	_ZdlPv
.LBB1_325:
	mov	x0, x21
	bl	_ZNSt10stop_token13_Stop_state_t15_M_request_stopEv
.Ltmp517:
	adrp	x0, .L.str.35
	add	x0, x0, :lo12:.L.str.35
	mov	w1, #3                          // =0x3
	mov	x2, xzr
	bl	_ZSt24__throw_out_of_range_fmtPKcz
.Ltmp518:
// %bb.326:
.LBB1_327:
.Ltmp519:
	cmp	w1, #12
	mov	x19, x0
	b.ne	.LBB1_374
// %bb.328:
	mov	x0, x19
	bl	__cxa_begin_catch
	ldr	x8, [x0]
	ldr	x8, [x8, #16]
	blr	x8
	mov	x1, x0
.Ltmp520:
	adrp	x0, _ZSt4cout
	add	x0, x0, :lo12:_ZSt4cout
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
.Ltmp521:
// %bb.329:
.Ltmp522:
	adrp	x1, .L.str.3
	add	x1, x1, :lo12:.L.str.3
	mov	w2, #1                          // =0x1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp523:
// %bb.330:
.Ltmp527:
	bl	__cxa_end_catch
.Ltmp528:
// %bb.331:
.Ltmp530:
	adrp	x0, .L.str.36
	add	x0, x0, :lo12:.L.str.36
	mov	w24, #12                        // =0xc
	bl	_ZSt20__throw_length_errorPKc
.Ltmp531:
// %bb.332:
.LBB1_333:
.Ltmp532:
	cmp	w1, #13
	mov	x19, x0
	b.ne	.LBB1_374
// %bb.334:
	mov	x0, x19
	bl	__cxa_begin_catch
	ldr	x8, [x0]
	ldr	x8, [x8, #16]
	blr	x8
	mov	x1, x0
.Ltmp533:
	adrp	x0, _ZSt4cout
	add	x0, x0, :lo12:_ZSt4cout
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
.Ltmp534:
// %bb.335:
.Ltmp535:
	adrp	x1, .L.str.3
	add	x1, x1, :lo12:.L.str.3
	mov	w2, #1                          // =0x1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp536:
// %bb.336:
.Ltmp540:
	bl	__cxa_end_catch
.Ltmp541:
// %bb.337:
.Ltmp543:
	adrp	x1, .L.str.16
	add	x1, x1, :lo12:.L.str.16
	add	x0, sp, #136
	add	x2, sp, #96
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_
.Ltmp544:
// %bb.338:
.Ltmp546:
	add	x8, sp, #16
	add	x0, sp, #136
	mov	w1, #5                          // =0x5
	mov	x2, #-1                         // =0xffffffffffffffff
	add	x22, sp, #16
	add	x19, sp, #136
	bl	_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE6substrEmm
.Ltmp547:
// %bb.339:
	ldr	x0, [sp, #16]
	add	x8, x22, #16
	cmp	x0, x8
	b.eq	.LBB1_341
// %bb.340:
	bl	_ZdlPv
.LBB1_341:
	ldr	x0, [sp, #136]
	add	x8, sp, #136
	add	x8, x8, #16
	cmp	x0, x8
	b.eq	.LBB1_350
// %bb.342:
	bl	_ZdlPv
	b	.LBB1_350
.LBB1_343:
.Ltmp548:
	ldr	x8, [sp, #136]
	add	x9, x19, #16
	mov	x22, x1
	mov	x19, x0
	cmp	x8, x9
	b.eq	.LBB1_346
// %bb.344:
	mov	x0, x8
	bl	_ZdlPv
	b	.LBB1_346
.LBB1_345:
.Ltmp545:
	mov	x19, x0
	mov	w22, w1
.LBB1_346:
	cmp	w22, w24
	b.ne	.LBB1_374
// %bb.347:
	mov	x0, x19
	bl	__cxa_begin_catch
	ldr	x8, [x0]
	ldr	x8, [x8, #16]
	blr	x8
	mov	x1, x0
.Ltmp549:
	adrp	x0, _ZSt4cout
	add	x0, x0, :lo12:_ZSt4cout
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
.Ltmp550:
// %bb.348:
.Ltmp551:
	adrp	x1, .L.str.3
	add	x1, x1, :lo12:.L.str.3
	mov	w2, #1                          // =0x1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp552:
// %bb.349:
.Ltmp557:
	bl	__cxa_end_catch
.Ltmp558:
.LBB1_350:
	add	x0, sp, #320
	bl	_ZNSt13stop_callbackIZ4mainE3$_0ED2Ev
	add	x1, x21, #4
	mov	w0, #-4                         // =0xfffffffc
	bl	__aarch64_ldadd4_rel
	mov	w0, #-1                         // =0xffffffff
	mov	x1, x21
	bl	__aarch64_ldadd4_acq_rel
	cmp	w0, #1
	b.ne	.LBB1_352
// %bb.351:
	mov	x0, x21
	bl	_ZdlPv
.LBB1_352:
	ldr	x8, [sp, #480]
	cbz	x8, .LBB1_354
// %bb.353:
.Ltmp566:
	add	x0, sp, #464
	add	x1, sp, #464
	mov	w2, #3                          // =0x3
	blr	x8
.Ltmp567:
.LBB1_354:
	ldrb	w8, [sp, #528]
	cbz	w8, .LBB1_357
// %bb.355:
	ldr	x0, [sp, #496]
	add	x8, sp, #496
	add	x8, x8, #16
	cmp	x0, x8
	b.eq	.LBB1_357
// %bb.356:
	bl	_ZdlPv
.LBB1_357:
	add	x0, sp, #208
	bl	_ZNSt3anyD2Ev
	ldr	x19, [sp, #232]
	cbz	x19, .LBB1_363
// %bb.358:
	ldrb	w8, [x23, :lo12:__libc_single_threaded]
	cbz	w8, .LBB1_360
// %bb.359:
	ldr	w0, [x19, #12]
	sub	w8, w0, #1
	str	w8, [x19, #12]
	b	.LBB1_361
.LBB1_360:
	add	x1, x19, #12
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_acq_rel
.LBB1_361:
	cmp	w0, #1
	b.ne	.LBB1_363
// %bb.362:
	ldr	x8, [x19]
	mov	x0, x19
	ldr	x8, [x8, #24]
	blr	x8
.LBB1_363:
	add	x0, sp, #256
	bl	_ZNSt6atomicISt10shared_ptrIiEED2Ev
	add	x0, sp, #288
	bl	_ZNSt12__shared_ptrIiLN9__gnu_cxx12_Lock_policyE2EED2Ev
	ldr	x0, [sp, #312]
	bl	_ZdlPv
	mov	x0, x20
	bl	_ZdlPv
	add	x0, sp, #552
	bl	_ZNSt3pmr15memory_resourceD2Ev
.Ltmp569:
	add	x0, sp, #1, lsl #12             // =4096
	add	x0, x0, #4000
	bl	_ZNSt13random_device7_M_finiEv
.Ltmp570:
// %bb.364:
	add	x0, sp, #3, lsl #12             // =12288
	add	x0, x0, #816
	bl	_ZNSt14__basic_futureIiED2Ev
	sub	x0, x29, #248
	bl	_ZNSt13packaged_taskIFiiEED2Ev
	sub	x0, x29, #232
	bl	_ZNSt14__basic_futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev
	sub	x0, x29, #216
	bl	_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev
	sub	x0, x29, #192
	bl	_ZNSt14__basic_futureIiED2Ev
	mov	w0, wzr
	add	sp, sp, #3, lsl #12             // =12288
	add	sp, sp, #1072
	.cfi_def_cfa wsp, 96
	ldp	x20, x19, [sp, #80]             // 16-byte Folded Reload
	ldr	x28, [sp, #24]                  // 8-byte Folded Reload
	ldp	x22, x21, [sp, #64]             // 16-byte Folded Reload
	ldp	x24, x23, [sp, #48]             // 16-byte Folded Reload
	ldp	x26, x25, [sp, #32]             // 16-byte Folded Reload
	ldp	x29, x30, [sp, #8]              // 16-byte Folded Reload
	ldr	d8, [sp], #96                   // 8-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w22
	.cfi_restore w23
	.cfi_restore w24
	.cfi_restore w25
	.cfi_restore w26
	.cfi_restore w28
	.cfi_restore w30
	.cfi_restore w29
	.cfi_restore b8
	ret
.LBB1_365:
	.cfi_restore_state
.Ltmp571:
	bl	__clang_call_terminate
.LBB1_366:
.Ltmp568:
	bl	__clang_call_terminate
.LBB1_367:
.Ltmp559:
	b	.LBB1_372
.LBB1_368:
.Ltmp553:
	mov	x19, x0
.Ltmp554:
	bl	__cxa_end_catch
.Ltmp555:
	b	.LBB1_374
.LBB1_369:
.Ltmp542:
	b	.LBB1_372
.LBB1_370:
.Ltmp537:
	mov	x19, x0
.Ltmp538:
	bl	__cxa_end_catch
.Ltmp539:
	b	.LBB1_374
.LBB1_371:
.Ltmp529:
.LBB1_372:
	mov	x19, x0
	b	.LBB1_374
.LBB1_373:
.Ltmp524:
	mov	x19, x0
.Ltmp525:
	bl	__cxa_end_catch
.Ltmp526:
.LBB1_374:
	add	x0, sp, #320
	bl	_ZNSt13stop_callbackIZ4mainE3$_0ED2Ev
	add	x1, x21, #4
	mov	w0, #-4                         // =0xfffffffc
	bl	__aarch64_ldadd4_rel
	mov	w0, #-1                         // =0xffffffff
	mov	x1, x21
	bl	__aarch64_ldadd4_acq_rel
	cmp	w0, #1
	b.ne	.LBB1_397
// %bb.375:
	mov	x0, x21
	b	.LBB1_386
.LBB1_376:
.Ltmp516:
	mov	x19, x0
	b	.LBB1_397
.LBB1_377:
.Ltmp513:
	ldr	x8, [sp, #96]
	add	x9, sp, #96
	mov	x19, x0
	add	x9, x9, #16
	cmp	x8, x9
	b.eq	.LBB1_382
// %bb.378:
	mov	x0, x8
	bl	_ZdlPv
	b	.LBB1_382
.LBB1_379:
.Ltmp508:
	b	.LBB1_381
.LBB1_380:
.Ltmp505:
.LBB1_381:
	mov	x19, x0
.LBB1_382:
	ldr	x0, [sp, #136]
	add	x8, sp, #136
	add	x8, x8, #16
	cmp	x0, x8
	b.eq	.LBB1_385
// %bb.383:
	bl	_ZdlPv
	b	.LBB1_385
.LBB1_384:
.Ltmp502:
	mov	x19, x0
.LBB1_385:
	ldr	x0, [sp, #320]
	add	x8, sp, #320
	add	x8, x8, #16
	cmp	x0, x8
	b.eq	.LBB1_397
.LBB1_386:
	bl	_ZdlPv
	b	.LBB1_397
.LBB1_387:
.Ltmp499:
	mov	x19, x0
	b	.LBB1_397
.LBB1_388:
.Ltmp496:
	mov	x19, x0
	b	.LBB1_397
.LBB1_389:
.Ltmp493:
	mov	x19, x0
	b	.LBB1_397
.LBB1_390:
.Ltmp488:
	mov	x19, x0
.Ltmp489:
	bl	__cxa_end_catch
.Ltmp490:
	b	.LBB1_397
.LBB1_391:
.Ltmp477:
	mov	x19, x0
	b	.LBB1_397
.LBB1_392:
.Ltmp472:
	mov	x19, x0
.Ltmp473:
	bl	__cxa_end_catch
.Ltmp474:
	b	.LBB1_397
.LBB1_393:
.Ltmp429:
	mov	x19, x0
	b	.LBB1_397
.LBB1_394:
.Ltmp422:
	mov	x19, x0
	b	.LBB1_397
.LBB1_395:
.Ltmp417:
	mov	x19, x0
	b	.LBB1_397
.LBB1_396:
.Ltmp412:
	mov	x19, x0
.Ltmp413:
	bl	__cxa_end_catch
.Ltmp414:
.LBB1_397:
	ldr	x8, [sp, #480]
	cbz	x8, .LBB1_404
// %bb.398:
.Ltmp560:
	add	x0, sp, #464
	add	x1, sp, #464
	mov	w2, #3                          // =0x3
	blr	x8
.Ltmp561:
	b	.LBB1_404
.LBB1_399:
.Ltmp562:
	bl	__clang_call_terminate
.LBB1_400:
.Ltmp404:
	mov	x19, x0
	b	.LBB1_404
.LBB1_401:
.Ltmp399:
	mov	x19, x0
.Ltmp400:
	bl	__cxa_end_catch
.Ltmp401:
	b	.LBB1_404
.LBB1_402:
.Ltmp391:
	mov	x19, x0
	b	.LBB1_404
.LBB1_403:
.Ltmp386:
	mov	x19, x0
.Ltmp387:
	bl	__cxa_end_catch
.Ltmp388:
.LBB1_404:
	ldrb	w8, [sp, #528]
	cbz	w8, .LBB1_410
// %bb.405:
	ldr	x0, [sp, #496]
	add	x8, sp, #496
	add	x8, x8, #16
	cmp	x0, x8
	b.eq	.LBB1_410
// %bb.406:
	bl	_ZdlPv
	b	.LBB1_410
.LBB1_407:
.Ltmp378:
	mov	x19, x0
	b	.LBB1_410
.LBB1_408:
.Ltmp375:
	mov	x19, x0
	b	.LBB1_410
.LBB1_409:
.Ltmp370:
	mov	x19, x0
.Ltmp371:
	bl	__cxa_end_catch
.Ltmp372:
.LBB1_410:
	add	x0, sp, #208
	bl	_ZNSt3anyD2Ev
	b	.LBB1_413
.LBB1_411:
.Ltmp362:
	mov	x19, x0
	b	.LBB1_413
.LBB1_412:
.Ltmp357:
	mov	x19, x0
.Ltmp358:
	bl	__cxa_end_catch
.Ltmp359:
.LBB1_413:
	ldr	x21, [sp, #232]
	cbz	x21, .LBB1_420
// %bb.414:
	ldrb	w8, [x23, :lo12:__libc_single_threaded]
	cbnz	w8, .LBB1_416
// %bb.415:
	add	x1, x21, #12
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_acq_rel
	b	.LBB1_417
.LBB1_416:
	ldr	w0, [x21, #12]
	sub	w8, w0, #1
	str	w8, [x21, #12]
.LBB1_417:
	cmp	w0, #1
	b.ne	.LBB1_420
// %bb.418:
	ldr	x8, [x21]
	mov	x0, x21
	ldr	x8, [x8, #24]
	blr	x8
	b	.LBB1_420
.LBB1_419:
.Ltmp349:
	mov	x19, x0
	add	x0, sp, #320
	bl	_ZNSt12__shared_ptrIiLN9__gnu_cxx12_Lock_policyE2EED2Ev
.LBB1_420:
	add	x0, sp, #256
	bl	_ZNSt6atomicISt10shared_ptrIiEED2Ev
	b	.LBB1_426
.LBB1_421:
.Ltmp344:
	mov	x19, x0
	add	x0, sp, #320
	bl	_ZNSt12__shared_ptrIiLN9__gnu_cxx12_Lock_policyE2EED2Ev
	b	.LBB1_426
.LBB1_422:
.Ltmp339:
	b	.LBB1_425
.LBB1_423:
.Ltmp336:
	mov	x19, x0
	add	x0, sp, #272
	bl	_ZNSt12__shared_ptrIiLN9__gnu_cxx12_Lock_policyE2EED2Ev
	b	.LBB1_426
.LBB1_424:
.Ltmp333:
.LBB1_425:
	mov	x19, x0
.LBB1_426:
	add	x0, sp, #288
	bl	_ZNSt12__shared_ptrIiLN9__gnu_cxx12_Lock_policyE2EED2Ev
	b	.LBB1_441
.LBB1_427:
.Ltmp330:
	b	.LBB1_440
.LBB1_428:
.Ltmp327:
	b	.LBB1_440
.LBB1_429:
.Ltmp322:
	mov	x19, x0
.Ltmp323:
	bl	__cxa_end_catch
.Ltmp324:
	b	.LBB1_441
.LBB1_430:
.Ltmp311:
	b	.LBB1_440
.LBB1_431:
.Ltmp306:
	mov	x19, x0
.Ltmp307:
	bl	__cxa_end_catch
.Ltmp308:
	b	.LBB1_441
.LBB1_432:
.Ltmp295:
	b	.LBB1_434
.LBB1_433:
.Ltmp290:
.LBB1_434:
	mov	x19, x0
	ldr	x0, [sp, #320]
	add	x8, sp, #320
	add	x8, x8, #16
	cmp	x0, x8
	b.eq	.LBB1_441
// %bb.435:
	bl	_ZdlPv
	b	.LBB1_441
.LBB1_436:
.Ltmp283:
	b	.LBB1_440
.LBB1_437:
.Ltmp280:
	b	.LBB1_440
.LBB1_438:
.Ltmp275:
	b	.LBB1_440
.LBB1_439:
.Ltmp270:
.LBB1_440:
	mov	x19, x0
.LBB1_441:
	ldr	x0, [sp, #312]
	b	.LBB1_447
.LBB1_442:
.Ltmp265:
	mov	x19, x0
	add	x0, sp, #136
	bl	_ZNSt6gsliceD2Ev
	b	.LBB1_444
.LBB1_443:
.Ltmp262:
	mov	x19, x0
.LBB1_444:
	ldr	x0, [sp, #472]
	bl	_ZdlPv
	b	.LBB1_446
.LBB1_445:
.Ltmp259:
	mov	x19, x0
.LBB1_446:
	ldr	x0, [sp, #504]
.LBB1_447:
	bl	_ZdlPv
	b	.LBB1_449
.LBB1_448:
.Ltmp256:
	mov	x19, x0
.LBB1_449:
	mov	x0, x20
	bl	_ZdlPv
	b	.LBB1_476
.LBB1_450:
.Ltmp253:
	mov	x19, x0
	b	.LBB1_476
.LBB1_451:
.Ltmp250:
	mov	x19, x0
	b	.LBB1_476
.LBB1_452:
.Ltmp245:
	mov	x19, x0
.Ltmp246:
	bl	__cxa_end_catch
.Ltmp247:
	b	.LBB1_476
.LBB1_453:
.Ltmp237:
	mov	x19, x0
	b	.LBB1_476
.LBB1_454:
.Ltmp230:
	b	.LBB1_456
.LBB1_455:
.Ltmp221:
.LBB1_456:
	mov	x19, x0
	add	x0, sp, #496
	bl	_ZNSt7__cxx1110_List_baseIiNSt3pmr21polymorphic_allocatorIiEEED2Ev
	b	.LBB1_460
.LBB1_457:
.Ltmp218:
	b	.LBB1_459
.LBB1_458:
.Ltmp213:
.LBB1_459:
	mov	x19, x0
.LBB1_460:
	add	x0, sp, #320
	bl	_ZNSt3pmr26synchronized_pool_resourceD1Ev
	b	.LBB1_476
.LBB1_461:
.Ltmp208:
	mov	x19, x0
	b	.LBB1_476
.LBB1_462:
.Ltmp201:
	b	.LBB1_470
.LBB1_463:
.Ltmp194:
	b	.LBB1_470
.LBB1_464:
.Ltmp189:
	b	.LBB1_470
.LBB1_465:
.Ltmp182:
	b	.LBB1_470
.LBB1_466:
.Ltmp179:
	b	.LBB1_470
.LBB1_467:
.Ltmp176:
	ldr	x8, [sp, #464]
	mov	x19, x0
	cmp	x8, x20
	b.eq	.LBB1_471
// %bb.468:
	mov	x0, x8
	bl	_ZdlPv
	b	.LBB1_471
.LBB1_469:
.Ltmp171:
.LBB1_470:
	mov	x19, x0
.LBB1_471:
	add	x0, sp, #496
	bl	_ZNSt3mapIiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEESt4lessIiENS5_ISt4pairIKiS7_EEEED2Ev
	add	x0, sp, #320
	bl	_ZNSt3pmr28unsynchronized_pool_resourceD1Ev
	b	.LBB1_476
.LBB1_472:
.Ltmp168:
	mov	x19, x0
	b	.LBB1_476
.LBB1_473:
.Ltmp157:
	b	.LBB1_475
.LBB1_474:
.Ltmp152:
.LBB1_475:
	mov	x19, x0
	add	x0, sp, #496
	bl	_ZNSt6vectorIiNSt3pmr21polymorphic_allocatorIiEEED2Ev
	add	x0, sp, #320
	bl	_ZNSt3pmr25monotonic_buffer_resourceD1Ev
.LBB1_476:
	add	x0, sp, #552
	bl	_ZNSt3pmr15memory_resourceD2Ev
	b	.LBB1_484
.LBB1_477:
.Ltmp149:
	b	.LBB1_483
.LBB1_478:
.Ltmp142:
	b	.LBB1_483
.LBB1_479:
.Ltmp135:
	b	.LBB1_483
.LBB1_480:
.Ltmp128:
	b	.LBB1_483
.LBB1_481:
.Ltmp121:
	b	.LBB1_483
.LBB1_482:
.Ltmp114:
.LBB1_483:
	mov	x19, x0
.LBB1_484:
.Ltmp563:
	add	x0, sp, #1, lsl #12             // =4096
	add	x0, x0, #4000
	bl	_ZNSt13random_device7_M_finiEv
.Ltmp564:
	b	.LBB1_490
.LBB1_485:
.Ltmp565:
	bl	__clang_call_terminate
.LBB1_486:
.Ltmp99:
	b	.LBB1_489
.LBB1_487:
.Ltmp96:
	b	.LBB1_489
.LBB1_488:
.Ltmp574:
.LBB1_489:
	mov	x19, x0
.LBB1_490:
	add	x0, sp, #3, lsl #12             // =12288
	add	x0, x0, #816
	bl	_ZNSt14__basic_futureIiED2Ev
	b	.LBB1_492
.LBB1_491:
.Ltmp83:
	mov	x19, x0
.LBB1_492:
	sub	x0, x29, #248
	bl	_ZNSt13packaged_taskIFiiEED2Ev
	b	.LBB1_514
.LBB1_493:
.Ltmp80:
	b	.LBB1_513
.LBB1_494:
.Ltmp63:
	mov	x19, x0
	add	x0, sp, #576
	mov	x20, x1
	bl	_ZNSt14__basic_futureIiED2Ev
	b	.LBB1_496
.LBB1_495:
.Ltmp60:
	mov	x20, x1
	mov	x19, x0
.LBB1_496:
	add	x0, sp, #1, lsl #12             // =4096
	add	x0, x0, #4000
	bl	_ZNSt7promiseIiED2Ev
	b	.LBB1_498
.LBB1_497:
.Ltmp57:
	mov	x20, x1
	mov	x19, x0
.LBB1_498:
	cmp	w20, #2
	b.ne	.LBB1_514
// %bb.499:
	mov	x0, x19
	bl	__cxa_begin_catch
	ldr	x8, [x0]
	mov	x19, x0
	ldr	x8, [x8, #16]
	blr	x8
	mov	x1, x0
.Ltmp64:
	adrp	x0, _ZSt4cout
	add	x0, x0, :lo12:_ZSt4cout
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
.Ltmp65:
// %bb.500:
.Ltmp66:
	adrp	x1, .L.str.5
	add	x1, x1, :lo12:.L.str.5
	mov	w2, #1                          // =0x1
	mov	x20, x0
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp67:
// %bb.501:
.Ltmp68:
	add	x1, x19, #16
	mov	x0, x20
	bl	_ZStlsIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_RKSt10error_code
.Ltmp69:
// %bb.502:
.Ltmp70:
	adrp	x1, .L.str.3
	add	x1, x1, :lo12:.L.str.3
	mov	w2, #1                          // =0x1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp71:
// %bb.503:
.Ltmp75:
	bl	__cxa_end_catch
.Ltmp76:
	b	.LBB1_54
.LBB1_504:
.Ltmp77:
	b	.LBB1_513
.LBB1_505:
.Ltmp72:
	mov	x19, x0
.Ltmp73:
	bl	__cxa_end_catch
.Ltmp74:
	b	.LBB1_514
.LBB1_506:
.Ltmp556:
	bl	__clang_call_terminate
.LBB1_507:
.Ltmp54:
	add	x9, sp, #1, lsl #12             // =4096
	ldr	x8, [sp, #8096]
	add	x9, x9, #4000
	add	x9, x9, #16
	b	.LBB1_510
.LBB1_508:
.Ltmp49:
	b	.LBB1_513
.LBB1_509:
.Ltmp46:
	ldr	x8, [sp, #8096]
	add	x9, x19, #16
.LBB1_510:
	cmp	x8, x9
	mov	x19, x0
	b.eq	.LBB1_514
// %bb.511:
	mov	x0, x8
	bl	_ZdlPv
	b	.LBB1_514
.LBB1_512:
.Ltmp43:
.LBB1_513:
	mov	x19, x0
.LBB1_514:
	sub	x0, x29, #232
	bl	_ZNSt14__basic_futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev
	b	.LBB1_516
.LBB1_515:
.Ltmp40:
	mov	x19, x0
.LBB1_516:
	sub	x0, x29, #216
	bl	_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev
	b	.LBB1_521
.LBB1_517:
.Ltmp37:
	b	.LBB1_520
.LBB1_518:
.Ltmp27:
	mov	x19, x0
	bl	__cxa_end_catch
	mov	x0, x19
	bl	_Unwind_Resume
.LBB1_519:
.Ltmp34:
.LBB1_520:
	mov	x19, x0
.LBB1_521:
	sub	x0, x29, #192
	bl	_ZNSt14__basic_futureIiED2Ev
	mov	x0, x19
	bl	_Unwind_Resume
.LBB1_522:
.Ltmp17:
	b	.LBB1_524
.LBB1_523:
.Ltmp14:
.LBB1_524:
	mov	x19, x0
	str	xzr, [x21, x22]
	str	xzr, [x21, x20]
	mov	x0, x19
	bl	_Unwind_Resume
.LBB1_525:
.Ltmp11:
	mov	x19, x0
	sub	x0, x29, #168
	bl	pthread_rwlock_unlock
	b	.LBB1_527
.LBB1_526:
.Ltmp8:
	mov	x19, x0
.LBB1_527:
	sub	x0, x29, #168
	bl	pthread_rwlock_unlock
	mov	x0, x19
	bl	_Unwind_Resume
.LBB1_528:
.Ltmp5:
	mov	x19, x0
	cbz	w20, .LBB1_531
.LBB1_529:
	mov	x0, x19
	bl	_Unwind_Resume
.LBB1_530:
.Ltmp2:
	mov	x19, x0
.LBB1_531:
	sub	x0, x29, #56
	bl	pthread_mutex_unlock
	mov	x0, x19
	bl	_Unwind_Resume
.Lfunc_end1:
	.size	main, .Lfunc_end1-main
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table1:
.Lexception0:
	.byte	255                             // @LPStart Encoding = omit
	.byte	156                             // @TType Encoding = indirect pcrel sdata8
	.uleb128 .Lttbase0-.Lttbaseref0
.Lttbaseref0:
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end0-.Lcst_begin0
.Lcst_begin0:
	.uleb128 .Lfunc_begin0-.Lfunc_begin0    // >> Call Site 1 <<
	.uleb128 .Ltmp0-.Lfunc_begin0           //   Call between .Lfunc_begin0 and .Ltmp0
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp0-.Lfunc_begin0           // >> Call Site 2 <<
	.uleb128 .Ltmp1-.Ltmp0                  //   Call between .Ltmp0 and .Ltmp1
	.uleb128 .Ltmp2-.Lfunc_begin0           //     jumps to .Ltmp2
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp3-.Lfunc_begin0           // >> Call Site 3 <<
	.uleb128 .Ltmp4-.Ltmp3                  //   Call between .Ltmp3 and .Ltmp4
	.uleb128 .Ltmp5-.Lfunc_begin0           //     jumps to .Ltmp5
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp4-.Lfunc_begin0           // >> Call Site 4 <<
	.uleb128 .Ltmp6-.Ltmp4                  //   Call between .Ltmp4 and .Ltmp6
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp6-.Lfunc_begin0           // >> Call Site 5 <<
	.uleb128 .Ltmp7-.Ltmp6                  //   Call between .Ltmp6 and .Ltmp7
	.uleb128 .Ltmp8-.Lfunc_begin0           //     jumps to .Ltmp8
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp9-.Lfunc_begin0           // >> Call Site 6 <<
	.uleb128 .Ltmp10-.Ltmp9                 //   Call between .Ltmp9 and .Ltmp10
	.uleb128 .Ltmp11-.Lfunc_begin0          //     jumps to .Ltmp11
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp10-.Lfunc_begin0          // >> Call Site 7 <<
	.uleb128 .Ltmp12-.Ltmp10                //   Call between .Ltmp10 and .Ltmp12
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp12-.Lfunc_begin0          // >> Call Site 8 <<
	.uleb128 .Ltmp13-.Ltmp12                //   Call between .Ltmp12 and .Ltmp13
	.uleb128 .Ltmp14-.Lfunc_begin0          //     jumps to .Ltmp14
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp18-.Lfunc_begin0          // >> Call Site 9 <<
	.uleb128 .Ltmp19-.Ltmp18                //   Call between .Ltmp18 and .Ltmp19
	.uleb128 .Ltmp22-.Lfunc_begin0          //     jumps to .Ltmp22
	.byte	3                               //   On action: 2
	.uleb128 .Ltmp15-.Lfunc_begin0          // >> Call Site 10 <<
	.uleb128 .Ltmp16-.Ltmp15                //   Call between .Ltmp15 and .Ltmp16
	.uleb128 .Ltmp17-.Lfunc_begin0          //     jumps to .Ltmp17
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp20-.Lfunc_begin0          // >> Call Site 11 <<
	.uleb128 .Ltmp21-.Ltmp20                //   Call between .Ltmp20 and .Ltmp21
	.uleb128 .Ltmp22-.Lfunc_begin0          //     jumps to .Ltmp22
	.byte	3                               //   On action: 2
	.uleb128 .Ltmp21-.Lfunc_begin0          // >> Call Site 12 <<
	.uleb128 .Ltmp23-.Ltmp21                //   Call between .Ltmp21 and .Ltmp23
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp23-.Lfunc_begin0          // >> Call Site 13 <<
	.uleb128 .Ltmp26-.Ltmp23                //   Call between .Ltmp23 and .Ltmp26
	.uleb128 .Ltmp27-.Lfunc_begin0          //     jumps to .Ltmp27
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp26-.Lfunc_begin0          // >> Call Site 14 <<
	.uleb128 .Ltmp28-.Ltmp26                //   Call between .Ltmp26 and .Ltmp28
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp28-.Lfunc_begin0          // >> Call Site 15 <<
	.uleb128 .Ltmp33-.Ltmp28                //   Call between .Ltmp28 and .Ltmp33
	.uleb128 .Ltmp34-.Lfunc_begin0          //     jumps to .Ltmp34
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp35-.Lfunc_begin0          // >> Call Site 16 <<
	.uleb128 .Ltmp36-.Ltmp35                //   Call between .Ltmp35 and .Ltmp36
	.uleb128 .Ltmp37-.Lfunc_begin0          //     jumps to .Ltmp37
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp38-.Lfunc_begin0          // >> Call Site 17 <<
	.uleb128 .Ltmp39-.Ltmp38                //   Call between .Ltmp38 and .Ltmp39
	.uleb128 .Ltmp40-.Lfunc_begin0          //     jumps to .Ltmp40
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp41-.Lfunc_begin0          // >> Call Site 18 <<
	.uleb128 .Ltmp42-.Ltmp41                //   Call between .Ltmp41 and .Ltmp42
	.uleb128 .Ltmp43-.Lfunc_begin0          //     jumps to .Ltmp43
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp44-.Lfunc_begin0          // >> Call Site 19 <<
	.uleb128 .Ltmp45-.Ltmp44                //   Call between .Ltmp44 and .Ltmp45
	.uleb128 .Ltmp46-.Lfunc_begin0          //     jumps to .Ltmp46
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp47-.Lfunc_begin0          // >> Call Site 20 <<
	.uleb128 .Ltmp48-.Ltmp47                //   Call between .Ltmp47 and .Ltmp48
	.uleb128 .Ltmp49-.Lfunc_begin0          //     jumps to .Ltmp49
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp50-.Lfunc_begin0          // >> Call Site 21 <<
	.uleb128 .Ltmp53-.Ltmp50                //   Call between .Ltmp50 and .Ltmp53
	.uleb128 .Ltmp54-.Lfunc_begin0          //     jumps to .Ltmp54
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp55-.Lfunc_begin0          // >> Call Site 22 <<
	.uleb128 .Ltmp56-.Ltmp55                //   Call between .Ltmp55 and .Ltmp56
	.uleb128 .Ltmp57-.Lfunc_begin0          //     jumps to .Ltmp57
	.byte	5                               //   On action: 3
	.uleb128 .Ltmp58-.Lfunc_begin0          // >> Call Site 23 <<
	.uleb128 .Ltmp59-.Ltmp58                //   Call between .Ltmp58 and .Ltmp59
	.uleb128 .Ltmp60-.Lfunc_begin0          //     jumps to .Ltmp60
	.byte	5                               //   On action: 3
	.uleb128 .Ltmp61-.Lfunc_begin0          // >> Call Site 24 <<
	.uleb128 .Ltmp62-.Ltmp61                //   Call between .Ltmp61 and .Ltmp62
	.uleb128 .Ltmp63-.Lfunc_begin0          //     jumps to .Ltmp63
	.byte	5                               //   On action: 3
	.uleb128 .Ltmp78-.Lfunc_begin0          // >> Call Site 25 <<
	.uleb128 .Ltmp79-.Ltmp78                //   Call between .Ltmp78 and .Ltmp79
	.uleb128 .Ltmp80-.Lfunc_begin0          //     jumps to .Ltmp80
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp81-.Lfunc_begin0          // >> Call Site 26 <<
	.uleb128 .Ltmp82-.Ltmp81                //   Call between .Ltmp81 and .Ltmp82
	.uleb128 .Ltmp83-.Lfunc_begin0          //     jumps to .Ltmp83
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp572-.Lfunc_begin0         // >> Call Site 27 <<
	.uleb128 .Ltmp91-.Ltmp572               //   Call between .Ltmp572 and .Ltmp91
	.uleb128 .Ltmp574-.Lfunc_begin0         //     jumps to .Ltmp574
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp92-.Lfunc_begin0          // >> Call Site 28 <<
	.uleb128 .Ltmp95-.Ltmp92                //   Call between .Ltmp92 and .Ltmp95
	.uleb128 .Ltmp96-.Lfunc_begin0          //     jumps to .Ltmp96
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp95-.Lfunc_begin0          // >> Call Site 29 <<
	.uleb128 .Ltmp97-.Ltmp95                //   Call between .Ltmp95 and .Ltmp97
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp97-.Lfunc_begin0          // >> Call Site 30 <<
	.uleb128 .Ltmp98-.Ltmp97                //   Call between .Ltmp97 and .Ltmp98
	.uleb128 .Ltmp99-.Lfunc_begin0          //     jumps to .Ltmp99
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp100-.Lfunc_begin0         // >> Call Site 31 <<
	.uleb128 .Ltmp113-.Ltmp100              //   Call between .Ltmp100 and .Ltmp113
	.uleb128 .Ltmp114-.Lfunc_begin0         //     jumps to .Ltmp114
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp115-.Lfunc_begin0         // >> Call Site 32 <<
	.uleb128 .Ltmp120-.Ltmp115              //   Call between .Ltmp115 and .Ltmp120
	.uleb128 .Ltmp121-.Lfunc_begin0         //     jumps to .Ltmp121
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp122-.Lfunc_begin0         // >> Call Site 33 <<
	.uleb128 .Ltmp127-.Ltmp122              //   Call between .Ltmp122 and .Ltmp127
	.uleb128 .Ltmp128-.Lfunc_begin0         //     jumps to .Ltmp128
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp129-.Lfunc_begin0         // >> Call Site 34 <<
	.uleb128 .Ltmp134-.Ltmp129              //   Call between .Ltmp129 and .Ltmp134
	.uleb128 .Ltmp135-.Lfunc_begin0         //     jumps to .Ltmp135
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp136-.Lfunc_begin0         // >> Call Site 35 <<
	.uleb128 .Ltmp141-.Ltmp136              //   Call between .Ltmp136 and .Ltmp141
	.uleb128 .Ltmp142-.Lfunc_begin0         //     jumps to .Ltmp142
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp143-.Lfunc_begin0         // >> Call Site 36 <<
	.uleb128 .Ltmp148-.Ltmp143              //   Call between .Ltmp143 and .Ltmp148
	.uleb128 .Ltmp149-.Lfunc_begin0         //     jumps to .Ltmp149
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp150-.Lfunc_begin0         // >> Call Site 37 <<
	.uleb128 .Ltmp151-.Ltmp150              //   Call between .Ltmp150 and .Ltmp151
	.uleb128 .Ltmp152-.Lfunc_begin0         //     jumps to .Ltmp152
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp153-.Lfunc_begin0         // >> Call Site 38 <<
	.uleb128 .Ltmp156-.Ltmp153              //   Call between .Ltmp153 and .Ltmp156
	.uleb128 .Ltmp157-.Lfunc_begin0         //     jumps to .Ltmp157
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp158-.Lfunc_begin0         // >> Call Site 39 <<
	.uleb128 .Ltmp165-.Ltmp158              //   Call between .Ltmp158 and .Ltmp165
	.uleb128 .Ltmp237-.Lfunc_begin0         //     jumps to .Ltmp237
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp166-.Lfunc_begin0         // >> Call Site 40 <<
	.uleb128 .Ltmp167-.Ltmp166              //   Call between .Ltmp166 and .Ltmp167
	.uleb128 .Ltmp168-.Lfunc_begin0         //     jumps to .Ltmp168
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp169-.Lfunc_begin0         // >> Call Site 41 <<
	.uleb128 .Ltmp170-.Ltmp169              //   Call between .Ltmp169 and .Ltmp170
	.uleb128 .Ltmp171-.Lfunc_begin0         //     jumps to .Ltmp171
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp172-.Lfunc_begin0         // >> Call Site 42 <<
	.uleb128 .Ltmp175-.Ltmp172              //   Call between .Ltmp172 and .Ltmp175
	.uleb128 .Ltmp176-.Lfunc_begin0         //     jumps to .Ltmp176
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp177-.Lfunc_begin0         // >> Call Site 43 <<
	.uleb128 .Ltmp178-.Ltmp177              //   Call between .Ltmp177 and .Ltmp178
	.uleb128 .Ltmp179-.Lfunc_begin0         //     jumps to .Ltmp179
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp180-.Lfunc_begin0         // >> Call Site 44 <<
	.uleb128 .Ltmp181-.Ltmp180              //   Call between .Ltmp180 and .Ltmp181
	.uleb128 .Ltmp182-.Lfunc_begin0         //     jumps to .Ltmp182
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp183-.Lfunc_begin0         // >> Call Site 45 <<
	.uleb128 .Ltmp188-.Ltmp183              //   Call between .Ltmp183 and .Ltmp188
	.uleb128 .Ltmp189-.Lfunc_begin0         //     jumps to .Ltmp189
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp190-.Lfunc_begin0         // >> Call Site 46 <<
	.uleb128 .Ltmp193-.Ltmp190              //   Call between .Ltmp190 and .Ltmp193
	.uleb128 .Ltmp194-.Lfunc_begin0         //     jumps to .Ltmp194
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp195-.Lfunc_begin0         // >> Call Site 47 <<
	.uleb128 .Ltmp200-.Ltmp195              //   Call between .Ltmp195 and .Ltmp200
	.uleb128 .Ltmp201-.Lfunc_begin0         //     jumps to .Ltmp201
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp202-.Lfunc_begin0         // >> Call Site 48 <<
	.uleb128 .Ltmp205-.Ltmp202              //   Call between .Ltmp202 and .Ltmp205
	.uleb128 .Ltmp237-.Lfunc_begin0         //     jumps to .Ltmp237
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp206-.Lfunc_begin0         // >> Call Site 49 <<
	.uleb128 .Ltmp207-.Ltmp206              //   Call between .Ltmp206 and .Ltmp207
	.uleb128 .Ltmp208-.Lfunc_begin0         //     jumps to .Ltmp208
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp209-.Lfunc_begin0         // >> Call Site 50 <<
	.uleb128 .Ltmp212-.Ltmp209              //   Call between .Ltmp209 and .Ltmp212
	.uleb128 .Ltmp213-.Lfunc_begin0         //     jumps to .Ltmp213
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp214-.Lfunc_begin0         // >> Call Site 51 <<
	.uleb128 .Ltmp217-.Ltmp214              //   Call between .Ltmp214 and .Ltmp217
	.uleb128 .Ltmp218-.Lfunc_begin0         //     jumps to .Ltmp218
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp219-.Lfunc_begin0         // >> Call Site 52 <<
	.uleb128 .Ltmp220-.Ltmp219              //   Call between .Ltmp219 and .Ltmp220
	.uleb128 .Ltmp221-.Lfunc_begin0         //     jumps to .Ltmp221
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp222-.Lfunc_begin0         // >> Call Site 53 <<
	.uleb128 .Ltmp229-.Ltmp222              //   Call between .Ltmp222 and .Ltmp229
	.uleb128 .Ltmp230-.Lfunc_begin0         //     jumps to .Ltmp230
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp231-.Lfunc_begin0         // >> Call Site 54 <<
	.uleb128 .Ltmp236-.Ltmp231              //   Call between .Ltmp231 and .Ltmp236
	.uleb128 .Ltmp237-.Lfunc_begin0         //     jumps to .Ltmp237
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp238-.Lfunc_begin0         // >> Call Site 55 <<
	.uleb128 .Ltmp239-.Ltmp238              //   Call between .Ltmp238 and .Ltmp239
	.uleb128 .Ltmp240-.Lfunc_begin0         //     jumps to .Ltmp240
	.byte	7                               //   On action: 4
	.uleb128 .Ltmp239-.Lfunc_begin0         // >> Call Site 56 <<
	.uleb128 .Ltmp241-.Ltmp239              //   Call between .Ltmp239 and .Ltmp241
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp241-.Lfunc_begin0         // >> Call Site 57 <<
	.uleb128 .Ltmp244-.Ltmp241              //   Call between .Ltmp241 and .Ltmp244
	.uleb128 .Ltmp245-.Lfunc_begin0         //     jumps to .Ltmp245
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp248-.Lfunc_begin0         // >> Call Site 58 <<
	.uleb128 .Ltmp249-.Ltmp248              //   Call between .Ltmp248 and .Ltmp249
	.uleb128 .Ltmp250-.Lfunc_begin0         //     jumps to .Ltmp250
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp251-.Lfunc_begin0         // >> Call Site 59 <<
	.uleb128 .Ltmp252-.Ltmp251              //   Call between .Ltmp251 and .Ltmp252
	.uleb128 .Ltmp253-.Lfunc_begin0         //     jumps to .Ltmp253
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp254-.Lfunc_begin0         // >> Call Site 60 <<
	.uleb128 .Ltmp255-.Ltmp254              //   Call between .Ltmp254 and .Ltmp255
	.uleb128 .Ltmp256-.Lfunc_begin0         //     jumps to .Ltmp256
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp257-.Lfunc_begin0         // >> Call Site 61 <<
	.uleb128 .Ltmp258-.Ltmp257              //   Call between .Ltmp257 and .Ltmp258
	.uleb128 .Ltmp259-.Lfunc_begin0         //     jumps to .Ltmp259
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp260-.Lfunc_begin0         // >> Call Site 62 <<
	.uleb128 .Ltmp261-.Ltmp260              //   Call between .Ltmp260 and .Ltmp261
	.uleb128 .Ltmp262-.Lfunc_begin0         //     jumps to .Ltmp262
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp263-.Lfunc_begin0         // >> Call Site 63 <<
	.uleb128 .Ltmp264-.Ltmp263              //   Call between .Ltmp263 and .Ltmp264
	.uleb128 .Ltmp265-.Lfunc_begin0         //     jumps to .Ltmp265
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp266-.Lfunc_begin0         // >> Call Site 64 <<
	.uleb128 .Ltmp269-.Ltmp266              //   Call between .Ltmp266 and .Ltmp269
	.uleb128 .Ltmp270-.Lfunc_begin0         //     jumps to .Ltmp270
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp271-.Lfunc_begin0         // >> Call Site 65 <<
	.uleb128 .Ltmp274-.Ltmp271              //   Call between .Ltmp271 and .Ltmp274
	.uleb128 .Ltmp275-.Lfunc_begin0         //     jumps to .Ltmp275
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp276-.Lfunc_begin0         // >> Call Site 66 <<
	.uleb128 .Ltmp279-.Ltmp276              //   Call between .Ltmp276 and .Ltmp279
	.uleb128 .Ltmp280-.Lfunc_begin0         //     jumps to .Ltmp280
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp281-.Lfunc_begin0         // >> Call Site 67 <<
	.uleb128 .Ltmp282-.Ltmp281              //   Call between .Ltmp281 and .Ltmp282
	.uleb128 .Ltmp283-.Lfunc_begin0         //     jumps to .Ltmp283
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp284-.Lfunc_begin0         // >> Call Site 68 <<
	.uleb128 .Ltmp287-.Ltmp284              //   Call between .Ltmp284 and .Ltmp287
	.uleb128 .Ltmp290-.Lfunc_begin0         //     jumps to .Ltmp290
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp287-.Lfunc_begin0         // >> Call Site 69 <<
	.uleb128 .Ltmp288-.Ltmp287              //   Call between .Ltmp287 and .Ltmp288
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp288-.Lfunc_begin0         // >> Call Site 70 <<
	.uleb128 .Ltmp289-.Ltmp288              //   Call between .Ltmp288 and .Ltmp289
	.uleb128 .Ltmp290-.Lfunc_begin0         //     jumps to .Ltmp290
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp291-.Lfunc_begin0         // >> Call Site 71 <<
	.uleb128 .Ltmp294-.Ltmp291              //   Call between .Ltmp291 and .Ltmp294
	.uleb128 .Ltmp295-.Lfunc_begin0         //     jumps to .Ltmp295
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp294-.Lfunc_begin0         // >> Call Site 72 <<
	.uleb128 .Ltmp296-.Ltmp294              //   Call between .Ltmp294 and .Ltmp296
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp296-.Lfunc_begin0         // >> Call Site 73 <<
	.uleb128 .Ltmp297-.Ltmp296              //   Call between .Ltmp296 and .Ltmp297
	.uleb128 .Ltmp298-.Lfunc_begin0         //     jumps to .Ltmp298
	.byte	9                               //   On action: 5
	.uleb128 .Ltmp299-.Lfunc_begin0         // >> Call Site 74 <<
	.uleb128 .Ltmp300-.Ltmp299              //   Call between .Ltmp299 and .Ltmp300
	.uleb128 .Ltmp301-.Lfunc_begin0         //     jumps to .Ltmp301
	.byte	9                               //   On action: 5
	.uleb128 .Ltmp300-.Lfunc_begin0         // >> Call Site 75 <<
	.uleb128 .Ltmp302-.Ltmp300              //   Call between .Ltmp300 and .Ltmp302
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp302-.Lfunc_begin0         // >> Call Site 76 <<
	.uleb128 .Ltmp305-.Ltmp302              //   Call between .Ltmp302 and .Ltmp305
	.uleb128 .Ltmp306-.Lfunc_begin0         //     jumps to .Ltmp306
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp309-.Lfunc_begin0         // >> Call Site 77 <<
	.uleb128 .Ltmp310-.Ltmp309              //   Call between .Ltmp309 and .Ltmp310
	.uleb128 .Ltmp311-.Lfunc_begin0         //     jumps to .Ltmp311
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp312-.Lfunc_begin0         // >> Call Site 78 <<
	.uleb128 .Ltmp313-.Ltmp312              //   Call between .Ltmp312 and .Ltmp313
	.uleb128 .Ltmp314-.Lfunc_begin0         //     jumps to .Ltmp314
	.byte	11                              //   On action: 6
	.uleb128 .Ltmp315-.Lfunc_begin0         // >> Call Site 79 <<
	.uleb128 .Ltmp318-.Ltmp315              //   Call between .Ltmp315 and .Ltmp318
	.uleb128 .Ltmp319-.Lfunc_begin0         //     jumps to .Ltmp319
	.byte	11                              //   On action: 6
	.uleb128 .Ltmp318-.Lfunc_begin0         // >> Call Site 80 <<
	.uleb128 .Ltmp320-.Ltmp318              //   Call between .Ltmp318 and .Ltmp320
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp320-.Lfunc_begin0         // >> Call Site 81 <<
	.uleb128 .Ltmp321-.Ltmp320              //   Call between .Ltmp320 and .Ltmp321
	.uleb128 .Ltmp322-.Lfunc_begin0         //     jumps to .Ltmp322
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp325-.Lfunc_begin0         // >> Call Site 82 <<
	.uleb128 .Ltmp326-.Ltmp325              //   Call between .Ltmp325 and .Ltmp326
	.uleb128 .Ltmp327-.Lfunc_begin0         //     jumps to .Ltmp327
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp328-.Lfunc_begin0         // >> Call Site 83 <<
	.uleb128 .Ltmp329-.Ltmp328              //   Call between .Ltmp328 and .Ltmp329
	.uleb128 .Ltmp330-.Lfunc_begin0         //     jumps to .Ltmp330
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp331-.Lfunc_begin0         // >> Call Site 84 <<
	.uleb128 .Ltmp332-.Ltmp331              //   Call between .Ltmp331 and .Ltmp332
	.uleb128 .Ltmp333-.Lfunc_begin0         //     jumps to .Ltmp333
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp334-.Lfunc_begin0         // >> Call Site 85 <<
	.uleb128 .Ltmp335-.Ltmp334              //   Call between .Ltmp334 and .Ltmp335
	.uleb128 .Ltmp336-.Lfunc_begin0         //     jumps to .Ltmp336
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp337-.Lfunc_begin0         // >> Call Site 86 <<
	.uleb128 .Ltmp338-.Ltmp337              //   Call between .Ltmp337 and .Ltmp338
	.uleb128 .Ltmp339-.Lfunc_begin0         //     jumps to .Ltmp339
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp340-.Lfunc_begin0         // >> Call Site 87 <<
	.uleb128 .Ltmp343-.Ltmp340              //   Call between .Ltmp340 and .Ltmp343
	.uleb128 .Ltmp344-.Lfunc_begin0         //     jumps to .Ltmp344
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp343-.Lfunc_begin0         // >> Call Site 88 <<
	.uleb128 .Ltmp345-.Ltmp343              //   Call between .Ltmp343 and .Ltmp345
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp345-.Lfunc_begin0         // >> Call Site 89 <<
	.uleb128 .Ltmp348-.Ltmp345              //   Call between .Ltmp345 and .Ltmp348
	.uleb128 .Ltmp349-.Lfunc_begin0         //     jumps to .Ltmp349
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp350-.Lfunc_begin0         // >> Call Site 90 <<
	.uleb128 .Ltmp351-.Ltmp350              //   Call between .Ltmp350 and .Ltmp351
	.uleb128 .Ltmp352-.Lfunc_begin0         //     jumps to .Ltmp352
	.byte	13                              //   On action: 7
	.uleb128 .Ltmp351-.Lfunc_begin0         // >> Call Site 91 <<
	.uleb128 .Ltmp353-.Ltmp351              //   Call between .Ltmp351 and .Ltmp353
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp353-.Lfunc_begin0         // >> Call Site 92 <<
	.uleb128 .Ltmp356-.Ltmp353              //   Call between .Ltmp353 and .Ltmp356
	.uleb128 .Ltmp357-.Lfunc_begin0         //     jumps to .Ltmp357
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp360-.Lfunc_begin0         // >> Call Site 93 <<
	.uleb128 .Ltmp361-.Ltmp360              //   Call between .Ltmp360 and .Ltmp361
	.uleb128 .Ltmp362-.Lfunc_begin0         //     jumps to .Ltmp362
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp363-.Lfunc_begin0         // >> Call Site 94 <<
	.uleb128 .Ltmp364-.Ltmp363              //   Call between .Ltmp363 and .Ltmp364
	.uleb128 .Ltmp365-.Lfunc_begin0         //     jumps to .Ltmp365
	.byte	15                              //   On action: 8
	.uleb128 .Ltmp364-.Lfunc_begin0         // >> Call Site 95 <<
	.uleb128 .Ltmp366-.Ltmp364              //   Call between .Ltmp364 and .Ltmp366
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp366-.Lfunc_begin0         // >> Call Site 96 <<
	.uleb128 .Ltmp369-.Ltmp366              //   Call between .Ltmp366 and .Ltmp369
	.uleb128 .Ltmp370-.Lfunc_begin0         //     jumps to .Ltmp370
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp373-.Lfunc_begin0         // >> Call Site 97 <<
	.uleb128 .Ltmp374-.Ltmp373              //   Call between .Ltmp373 and .Ltmp374
	.uleb128 .Ltmp375-.Lfunc_begin0         //     jumps to .Ltmp375
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp376-.Lfunc_begin0         // >> Call Site 98 <<
	.uleb128 .Ltmp377-.Ltmp376              //   Call between .Ltmp376 and .Ltmp377
	.uleb128 .Ltmp378-.Lfunc_begin0         //     jumps to .Ltmp378
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp379-.Lfunc_begin0         // >> Call Site 99 <<
	.uleb128 .Ltmp380-.Ltmp379              //   Call between .Ltmp379 and .Ltmp380
	.uleb128 .Ltmp381-.Lfunc_begin0         //     jumps to .Ltmp381
	.byte	17                              //   On action: 9
	.uleb128 .Ltmp380-.Lfunc_begin0         // >> Call Site 100 <<
	.uleb128 .Ltmp382-.Ltmp380              //   Call between .Ltmp380 and .Ltmp382
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp382-.Lfunc_begin0         // >> Call Site 101 <<
	.uleb128 .Ltmp385-.Ltmp382              //   Call between .Ltmp382 and .Ltmp385
	.uleb128 .Ltmp386-.Lfunc_begin0         //     jumps to .Ltmp386
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp389-.Lfunc_begin0         // >> Call Site 102 <<
	.uleb128 .Ltmp390-.Ltmp389              //   Call between .Ltmp389 and .Ltmp390
	.uleb128 .Ltmp391-.Lfunc_begin0         //     jumps to .Ltmp391
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp392-.Lfunc_begin0         // >> Call Site 103 <<
	.uleb128 .Ltmp393-.Ltmp392              //   Call between .Ltmp392 and .Ltmp393
	.uleb128 .Ltmp394-.Lfunc_begin0         //     jumps to .Ltmp394
	.byte	19                              //   On action: 10
	.uleb128 .Ltmp393-.Lfunc_begin0         // >> Call Site 104 <<
	.uleb128 .Ltmp395-.Ltmp393              //   Call between .Ltmp393 and .Ltmp395
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp395-.Lfunc_begin0         // >> Call Site 105 <<
	.uleb128 .Ltmp398-.Ltmp395              //   Call between .Ltmp395 and .Ltmp398
	.uleb128 .Ltmp399-.Lfunc_begin0         //     jumps to .Ltmp399
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp402-.Lfunc_begin0         // >> Call Site 106 <<
	.uleb128 .Ltmp403-.Ltmp402              //   Call between .Ltmp402 and .Ltmp403
	.uleb128 .Ltmp404-.Lfunc_begin0         //     jumps to .Ltmp404
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp405-.Lfunc_begin0         // >> Call Site 107 <<
	.uleb128 .Ltmp406-.Ltmp405              //   Call between .Ltmp405 and .Ltmp406
	.uleb128 .Ltmp407-.Lfunc_begin0         //     jumps to .Ltmp407
	.byte	21                              //   On action: 11
	.uleb128 .Ltmp406-.Lfunc_begin0         // >> Call Site 108 <<
	.uleb128 .Ltmp408-.Ltmp406              //   Call between .Ltmp406 and .Ltmp408
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp408-.Lfunc_begin0         // >> Call Site 109 <<
	.uleb128 .Ltmp411-.Ltmp408              //   Call between .Ltmp408 and .Ltmp411
	.uleb128 .Ltmp412-.Lfunc_begin0         //     jumps to .Ltmp412
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp415-.Lfunc_begin0         // >> Call Site 110 <<
	.uleb128 .Ltmp416-.Ltmp415              //   Call between .Ltmp415 and .Ltmp416
	.uleb128 .Ltmp417-.Lfunc_begin0         //     jumps to .Ltmp417
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp418-.Lfunc_begin0         // >> Call Site 111 <<
	.uleb128 .Ltmp421-.Ltmp418              //   Call between .Ltmp418 and .Ltmp421
	.uleb128 .Ltmp422-.Lfunc_begin0         //     jumps to .Ltmp422
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp423-.Lfunc_begin0         // >> Call Site 112 <<
	.uleb128 .Ltmp428-.Ltmp423              //   Call between .Ltmp423 and .Ltmp428
	.uleb128 .Ltmp429-.Lfunc_begin0         //     jumps to .Ltmp429
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp430-.Lfunc_begin0         // >> Call Site 113 <<
	.uleb128 .Ltmp431-.Ltmp430              //   Call between .Ltmp430 and .Ltmp431
	.uleb128 .Ltmp432-.Lfunc_begin0         //     jumps to .Ltmp432
	.byte	23                              //   On action: 12
	.uleb128 .Ltmp433-.Lfunc_begin0         // >> Call Site 114 <<
	.uleb128 .Ltmp436-.Ltmp433              //   Call between .Ltmp433 and .Ltmp436
	.uleb128 .Ltmp437-.Lfunc_begin0         //     jumps to .Ltmp437
	.byte	23                              //   On action: 12
	.uleb128 .Ltmp438-.Lfunc_begin0         // >> Call Site 115 <<
	.uleb128 .Ltmp439-.Ltmp438              //   Call between .Ltmp438 and .Ltmp439
	.uleb128 .Ltmp440-.Lfunc_begin0         //     jumps to .Ltmp440
	.byte	23                              //   On action: 12
	.uleb128 .Ltmp441-.Lfunc_begin0         // >> Call Site 116 <<
	.uleb128 .Ltmp444-.Ltmp441              //   Call between .Ltmp441 and .Ltmp444
	.uleb128 .Ltmp445-.Lfunc_begin0         //     jumps to .Ltmp445
	.byte	23                              //   On action: 12
	.uleb128 .Ltmp446-.Lfunc_begin0         // >> Call Site 117 <<
	.uleb128 .Ltmp447-.Ltmp446              //   Call between .Ltmp446 and .Ltmp447
	.uleb128 .Ltmp448-.Lfunc_begin0         //     jumps to .Ltmp448
	.byte	23                              //   On action: 12
	.uleb128 .Ltmp449-.Lfunc_begin0         // >> Call Site 118 <<
	.uleb128 .Ltmp452-.Ltmp449              //   Call between .Ltmp449 and .Ltmp452
	.uleb128 .Ltmp453-.Lfunc_begin0         //     jumps to .Ltmp453
	.byte	23                              //   On action: 12
	.uleb128 .Ltmp454-.Lfunc_begin0         // >> Call Site 119 <<
	.uleb128 .Ltmp455-.Ltmp454              //   Call between .Ltmp454 and .Ltmp455
	.uleb128 .Ltmp456-.Lfunc_begin0         //     jumps to .Ltmp456
	.byte	23                              //   On action: 12
	.uleb128 .Ltmp457-.Lfunc_begin0         // >> Call Site 120 <<
	.uleb128 .Ltmp460-.Ltmp457              //   Call between .Ltmp457 and .Ltmp460
	.uleb128 .Ltmp461-.Lfunc_begin0         //     jumps to .Ltmp461
	.byte	23                              //   On action: 12
	.uleb128 .Ltmp462-.Lfunc_begin0         // >> Call Site 121 <<
	.uleb128 .Ltmp463-.Ltmp462              //   Call between .Ltmp462 and .Ltmp463
	.uleb128 .Ltmp464-.Lfunc_begin0         //     jumps to .Ltmp464
	.byte	23                              //   On action: 12
	.uleb128 .Ltmp465-.Lfunc_begin0         // >> Call Site 122 <<
	.uleb128 .Ltmp466-.Ltmp465              //   Call between .Ltmp465 and .Ltmp466
	.uleb128 .Ltmp467-.Lfunc_begin0         //     jumps to .Ltmp467
	.byte	23                              //   On action: 12
	.uleb128 .Ltmp466-.Lfunc_begin0         // >> Call Site 123 <<
	.uleb128 .Ltmp468-.Ltmp466              //   Call between .Ltmp466 and .Ltmp468
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp468-.Lfunc_begin0         // >> Call Site 124 <<
	.uleb128 .Ltmp471-.Ltmp468              //   Call between .Ltmp468 and .Ltmp471
	.uleb128 .Ltmp472-.Lfunc_begin0         //     jumps to .Ltmp472
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp475-.Lfunc_begin0         // >> Call Site 125 <<
	.uleb128 .Ltmp476-.Ltmp475              //   Call between .Ltmp475 and .Ltmp476
	.uleb128 .Ltmp477-.Lfunc_begin0         //     jumps to .Ltmp477
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp478-.Lfunc_begin0         // >> Call Site 126 <<
	.uleb128 .Ltmp479-.Ltmp478              //   Call between .Ltmp478 and .Ltmp479
	.uleb128 .Ltmp480-.Lfunc_begin0         //     jumps to .Ltmp480
	.byte	25                              //   On action: 13
	.uleb128 .Ltmp481-.Lfunc_begin0         // >> Call Site 127 <<
	.uleb128 .Ltmp482-.Ltmp481              //   Call between .Ltmp481 and .Ltmp482
	.uleb128 .Ltmp483-.Lfunc_begin0         //     jumps to .Ltmp483
	.byte	25                              //   On action: 13
	.uleb128 .Ltmp482-.Lfunc_begin0         // >> Call Site 128 <<
	.uleb128 .Ltmp484-.Ltmp482              //   Call between .Ltmp482 and .Ltmp484
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp484-.Lfunc_begin0         // >> Call Site 129 <<
	.uleb128 .Ltmp487-.Ltmp484              //   Call between .Ltmp484 and .Ltmp487
	.uleb128 .Ltmp488-.Lfunc_begin0         //     jumps to .Ltmp488
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp491-.Lfunc_begin0         // >> Call Site 130 <<
	.uleb128 .Ltmp492-.Ltmp491              //   Call between .Ltmp491 and .Ltmp492
	.uleb128 .Ltmp493-.Lfunc_begin0         //     jumps to .Ltmp493
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp494-.Lfunc_begin0         // >> Call Site 131 <<
	.uleb128 .Ltmp495-.Ltmp494              //   Call between .Ltmp494 and .Ltmp495
	.uleb128 .Ltmp496-.Lfunc_begin0         //     jumps to .Ltmp496
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp497-.Lfunc_begin0         // >> Call Site 132 <<
	.uleb128 .Ltmp498-.Ltmp497              //   Call between .Ltmp497 and .Ltmp498
	.uleb128 .Ltmp499-.Lfunc_begin0         //     jumps to .Ltmp499
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp500-.Lfunc_begin0         // >> Call Site 133 <<
	.uleb128 .Ltmp501-.Ltmp500              //   Call between .Ltmp500 and .Ltmp501
	.uleb128 .Ltmp502-.Lfunc_begin0         //     jumps to .Ltmp502
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp503-.Lfunc_begin0         // >> Call Site 134 <<
	.uleb128 .Ltmp504-.Ltmp503              //   Call between .Ltmp503 and .Ltmp504
	.uleb128 .Ltmp505-.Lfunc_begin0         //     jumps to .Ltmp505
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp506-.Lfunc_begin0         // >> Call Site 135 <<
	.uleb128 .Ltmp507-.Ltmp506              //   Call between .Ltmp506 and .Ltmp507
	.uleb128 .Ltmp508-.Lfunc_begin0         //     jumps to .Ltmp508
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp509-.Lfunc_begin0         // >> Call Site 136 <<
	.uleb128 .Ltmp512-.Ltmp509              //   Call between .Ltmp509 and .Ltmp512
	.uleb128 .Ltmp513-.Lfunc_begin0         //     jumps to .Ltmp513
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp514-.Lfunc_begin0         // >> Call Site 137 <<
	.uleb128 .Ltmp515-.Ltmp514              //   Call between .Ltmp514 and .Ltmp515
	.uleb128 .Ltmp516-.Lfunc_begin0         //     jumps to .Ltmp516
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp515-.Lfunc_begin0         // >> Call Site 138 <<
	.uleb128 .Ltmp517-.Ltmp515              //   Call between .Ltmp515 and .Ltmp517
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp517-.Lfunc_begin0         // >> Call Site 139 <<
	.uleb128 .Ltmp518-.Ltmp517              //   Call between .Ltmp517 and .Ltmp518
	.uleb128 .Ltmp519-.Lfunc_begin0         //     jumps to .Ltmp519
	.byte	25                              //   On action: 13
	.uleb128 .Ltmp518-.Lfunc_begin0         // >> Call Site 140 <<
	.uleb128 .Ltmp520-.Ltmp518              //   Call between .Ltmp518 and .Ltmp520
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp520-.Lfunc_begin0         // >> Call Site 141 <<
	.uleb128 .Ltmp523-.Ltmp520              //   Call between .Ltmp520 and .Ltmp523
	.uleb128 .Ltmp524-.Lfunc_begin0         //     jumps to .Ltmp524
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp527-.Lfunc_begin0         // >> Call Site 142 <<
	.uleb128 .Ltmp528-.Ltmp527              //   Call between .Ltmp527 and .Ltmp528
	.uleb128 .Ltmp529-.Lfunc_begin0         //     jumps to .Ltmp529
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp530-.Lfunc_begin0         // >> Call Site 143 <<
	.uleb128 .Ltmp531-.Ltmp530              //   Call between .Ltmp530 and .Ltmp531
	.uleb128 .Ltmp532-.Lfunc_begin0         //     jumps to .Ltmp532
	.byte	27                              //   On action: 14
	.uleb128 .Ltmp531-.Lfunc_begin0         // >> Call Site 144 <<
	.uleb128 .Ltmp533-.Ltmp531              //   Call between .Ltmp531 and .Ltmp533
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp533-.Lfunc_begin0         // >> Call Site 145 <<
	.uleb128 .Ltmp536-.Ltmp533              //   Call between .Ltmp533 and .Ltmp536
	.uleb128 .Ltmp537-.Lfunc_begin0         //     jumps to .Ltmp537
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp540-.Lfunc_begin0         // >> Call Site 146 <<
	.uleb128 .Ltmp541-.Ltmp540              //   Call between .Ltmp540 and .Ltmp541
	.uleb128 .Ltmp542-.Lfunc_begin0         //     jumps to .Ltmp542
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp543-.Lfunc_begin0         // >> Call Site 147 <<
	.uleb128 .Ltmp544-.Ltmp543              //   Call between .Ltmp543 and .Ltmp544
	.uleb128 .Ltmp545-.Lfunc_begin0         //     jumps to .Ltmp545
	.byte	25                              //   On action: 13
	.uleb128 .Ltmp546-.Lfunc_begin0         // >> Call Site 148 <<
	.uleb128 .Ltmp547-.Ltmp546              //   Call between .Ltmp546 and .Ltmp547
	.uleb128 .Ltmp548-.Lfunc_begin0         //     jumps to .Ltmp548
	.byte	25                              //   On action: 13
	.uleb128 .Ltmp547-.Lfunc_begin0         // >> Call Site 149 <<
	.uleb128 .Ltmp549-.Ltmp547              //   Call between .Ltmp547 and .Ltmp549
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp549-.Lfunc_begin0         // >> Call Site 150 <<
	.uleb128 .Ltmp552-.Ltmp549              //   Call between .Ltmp549 and .Ltmp552
	.uleb128 .Ltmp553-.Lfunc_begin0         //     jumps to .Ltmp553
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp557-.Lfunc_begin0         // >> Call Site 151 <<
	.uleb128 .Ltmp558-.Ltmp557              //   Call between .Ltmp557 and .Ltmp558
	.uleb128 .Ltmp559-.Lfunc_begin0         //     jumps to .Ltmp559
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp558-.Lfunc_begin0         // >> Call Site 152 <<
	.uleb128 .Ltmp566-.Ltmp558              //   Call between .Ltmp558 and .Ltmp566
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp566-.Lfunc_begin0         // >> Call Site 153 <<
	.uleb128 .Ltmp567-.Ltmp566              //   Call between .Ltmp566 and .Ltmp567
	.uleb128 .Ltmp568-.Lfunc_begin0         //     jumps to .Ltmp568
	.byte	29                              //   On action: 15
	.uleb128 .Ltmp567-.Lfunc_begin0         // >> Call Site 154 <<
	.uleb128 .Ltmp569-.Ltmp567              //   Call between .Ltmp567 and .Ltmp569
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp569-.Lfunc_begin0         // >> Call Site 155 <<
	.uleb128 .Ltmp570-.Ltmp569              //   Call between .Ltmp569 and .Ltmp570
	.uleb128 .Ltmp571-.Lfunc_begin0         //     jumps to .Ltmp571
	.byte	29                              //   On action: 15
	.uleb128 .Ltmp554-.Lfunc_begin0         // >> Call Site 156 <<
	.uleb128 .Ltmp526-.Ltmp554              //   Call between .Ltmp554 and .Ltmp526
	.uleb128 .Ltmp556-.Lfunc_begin0         //     jumps to .Ltmp556
	.byte	29                              //   On action: 15
	.uleb128 .Ltmp526-.Lfunc_begin0         // >> Call Site 157 <<
	.uleb128 .Ltmp489-.Ltmp526              //   Call between .Ltmp526 and .Ltmp489
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp489-.Lfunc_begin0         // >> Call Site 158 <<
	.uleb128 .Ltmp414-.Ltmp489              //   Call between .Ltmp489 and .Ltmp414
	.uleb128 .Ltmp556-.Lfunc_begin0         //     jumps to .Ltmp556
	.byte	29                              //   On action: 15
	.uleb128 .Ltmp560-.Lfunc_begin0         // >> Call Site 159 <<
	.uleb128 .Ltmp561-.Ltmp560              //   Call between .Ltmp560 and .Ltmp561
	.uleb128 .Ltmp562-.Lfunc_begin0         //     jumps to .Ltmp562
	.byte	29                              //   On action: 15
	.uleb128 .Ltmp400-.Lfunc_begin0         // >> Call Site 160 <<
	.uleb128 .Ltmp359-.Ltmp400              //   Call between .Ltmp400 and .Ltmp359
	.uleb128 .Ltmp556-.Lfunc_begin0         //     jumps to .Ltmp556
	.byte	29                              //   On action: 15
	.uleb128 .Ltmp359-.Lfunc_begin0         // >> Call Site 161 <<
	.uleb128 .Ltmp323-.Ltmp359              //   Call between .Ltmp359 and .Ltmp323
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp323-.Lfunc_begin0         // >> Call Site 162 <<
	.uleb128 .Ltmp247-.Ltmp323              //   Call between .Ltmp323 and .Ltmp247
	.uleb128 .Ltmp556-.Lfunc_begin0         //     jumps to .Ltmp556
	.byte	29                              //   On action: 15
	.uleb128 .Ltmp563-.Lfunc_begin0         // >> Call Site 163 <<
	.uleb128 .Ltmp564-.Ltmp563              //   Call between .Ltmp563 and .Ltmp564
	.uleb128 .Ltmp565-.Lfunc_begin0         //     jumps to .Ltmp565
	.byte	29                              //   On action: 15
	.uleb128 .Ltmp564-.Lfunc_begin0         // >> Call Site 164 <<
	.uleb128 .Ltmp64-.Ltmp564               //   Call between .Ltmp564 and .Ltmp64
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp64-.Lfunc_begin0          // >> Call Site 165 <<
	.uleb128 .Ltmp71-.Ltmp64                //   Call between .Ltmp64 and .Ltmp71
	.uleb128 .Ltmp72-.Lfunc_begin0          //     jumps to .Ltmp72
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp75-.Lfunc_begin0          // >> Call Site 166 <<
	.uleb128 .Ltmp76-.Ltmp75                //   Call between .Ltmp75 and .Ltmp76
	.uleb128 .Ltmp77-.Lfunc_begin0          //     jumps to .Ltmp77
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp73-.Lfunc_begin0          // >> Call Site 167 <<
	.uleb128 .Ltmp74-.Ltmp73                //   Call between .Ltmp73 and .Ltmp74
	.uleb128 .Ltmp556-.Lfunc_begin0         //     jumps to .Ltmp556
	.byte	29                              //   On action: 15
	.uleb128 .Ltmp74-.Lfunc_begin0          // >> Call Site 168 <<
	.uleb128 .Lfunc_end1-.Ltmp74            //   Call between .Ltmp74 and .Lfunc_end1
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end0:
	.byte	0                               // >> Action Record 1 <<
                                        //   Cleanup
	.byte	0                               //   No further actions
	.byte	1                               // >> Action Record 2 <<
                                        //   Catch TypeInfo 1
	.byte	125                             //   Continue to action 1
	.byte	2                               // >> Action Record 3 <<
                                        //   Catch TypeInfo 2
	.byte	123                             //   Continue to action 1
	.byte	3                               // >> Action Record 4 <<
                                        //   Catch TypeInfo 3
	.byte	121                             //   Continue to action 1
	.byte	4                               // >> Action Record 5 <<
                                        //   Catch TypeInfo 4
	.byte	119                             //   Continue to action 1
	.byte	5                               // >> Action Record 6 <<
                                        //   Catch TypeInfo 5
	.byte	117                             //   Continue to action 1
	.byte	6                               // >> Action Record 7 <<
                                        //   Catch TypeInfo 6
	.byte	115                             //   Continue to action 1
	.byte	7                               // >> Action Record 8 <<
                                        //   Catch TypeInfo 7
	.byte	113                             //   Continue to action 1
	.byte	8                               // >> Action Record 9 <<
                                        //   Catch TypeInfo 8
	.byte	111                             //   Continue to action 1
	.byte	9                               // >> Action Record 10 <<
                                        //   Catch TypeInfo 9
	.byte	109                             //   Continue to action 1
	.byte	10                              // >> Action Record 11 <<
                                        //   Catch TypeInfo 10
	.byte	107                             //   Continue to action 1
	.byte	11                              // >> Action Record 12 <<
                                        //   Catch TypeInfo 11
	.byte	105                             //   Continue to action 1
	.byte	12                              // >> Action Record 13 <<
                                        //   Catch TypeInfo 12
	.byte	103                             //   Continue to action 1
	.byte	13                              // >> Action Record 14 <<
                                        //   Catch TypeInfo 13
	.byte	101                             //   Continue to action 1
	.byte	14                              // >> Action Record 15 <<
                                        //   Catch TypeInfo 14
	.byte	0                               //   No further actions
	.p2align	2, 0x0
                                        // >> Catch TypeInfos <<
	.xword	0                               // TypeInfo 14
.Ltmp882:                               // TypeInfo 13
	.xword	.L_ZTISt12length_error.DW.stub-.Ltmp882
.Ltmp883:                               // TypeInfo 12
	.xword	.L_ZTISt12out_of_range.DW.stub-.Ltmp883
.Ltmp884:                               // TypeInfo 11
	.xword	.L_ZTISt16invalid_argument.DW.stub-.Ltmp884
.Ltmp885:                               // TypeInfo 10
	.xword	.L_ZTISt17bad_function_call.DW.stub-.Ltmp885
.Ltmp886:                               // TypeInfo 9
	.xword	.L_ZTISt19bad_optional_access.DW.stub-.Ltmp886
.Ltmp887:                               // TypeInfo 8
	.xword	.L_ZTISt18bad_variant_access.DW.stub-.Ltmp887
.Ltmp888:                               // TypeInfo 7
	.xword	.L_ZTISt12bad_any_cast.DW.stub-.Ltmp888
.Ltmp889:                               // TypeInfo 6
	.xword	.L_ZTISt12bad_weak_ptr.DW.stub-.Ltmp889
.Ltmp890:                               // TypeInfo 5
	.xword	.L_ZTISt12system_error.DW.stub-.Ltmp890
.Ltmp891:                               // TypeInfo 4
	.xword	.L_ZTISt9exception.DW.stub-.Ltmp891
.Ltmp892:                               // TypeInfo 3
	.xword	.L_ZTISt9bad_alloc.DW.stub-.Ltmp892
.Ltmp893:                               // TypeInfo 2
	.xword	.L_ZTISt12future_error.DW.stub-.Ltmp893
.Ltmp894:                               // TypeInfo 1
	.xword	.L_ZTIi.DW.stub-.Ltmp894
.Lttbase0:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZTW2tl,"axG",@progbits,_ZTW2tl,comdat
	.hidden	_ZTW2tl                         // -- Begin function _ZTW2tl
	.weak	_ZTW2tl
	.p2align	2
	.type	_ZTW2tl,@function
_ZTW2tl:                                // @_ZTW2tl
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
	mrs	x19, TPIDR_EL0
	add	x8, x19, :tprel_hi12:__tls_guard
	add	x8, x8, :tprel_lo12_nc:__tls_guard
	ldrb	w9, [x8]
	cbz	w9, .LBB2_2
.LBB2_1:
	add	x8, x19, :tprel_hi12:tl
	add	x0, x8, :tprel_lo12_nc:tl
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB2_2:
	.cfi_restore_state
	add	x10, x19, :tprel_hi12:tl
	mov	w9, #1                          // =0x1
	adrp	x0, _ZN1DD2Ev
	add	x0, x0, :lo12:_ZN1DD2Ev
	add	x1, x10, :tprel_lo12_nc:tl
	adrp	x2, __dso_handle
	add	x2, x2, :lo12:__dso_handle
	strb	w9, [x8]
	bl	__cxa_thread_atexit
	b	.LBB2_1
.Lfunc_end2:
	.size	_ZTW2tl, .Lfunc_end2-_ZTW2tl
	.cfi_endproc
                                        // -- End function
	.text
	.p2align	2                               // -- Begin function _ZSt5asyncIZ4mainE3$_3JiEESt6futureINSt15__invoke_resultINSt5decayIT_E4typeEJDpNS3_IT0_E4typeEEE4typeEESt6launchOS4_DpOS7_
	.type	_ZSt5asyncIZ4mainE3$_3JiEESt6futureINSt15__invoke_resultINSt5decayIT_E4typeEJDpNS3_IT0_E4typeEEE4typeEESt6launchOS4_DpOS7_,@function
_ZSt5asyncIZ4mainE3$_3JiEESt6futureINSt15__invoke_resultINSt5decayIT_E4typeEJDpNS3_IT0_E4typeEEE4typeEESt6launchOS4_DpOS7_: // @"_ZSt5asyncIZ4mainE3$_3JiEESt6futureINSt15__invoke_resultINSt5decayIT_E4typeEJDpNS3_IT0_E4typeEEE4typeEESt6launchOS4_DpOS7_"
.Lfunc_begin1:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception1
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
	mov	x22, x0
	mov	x19, x8
	stp	xzr, xzr, [sp]
.Ltmp575:
	mov	w0, #64                         // =0x40
	bl	_Znwm
.Ltmp576:
// %bb.1:
	movi	v0.2s, #1
	adrp	x8, _ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE+16
	add	x8, x8, :lo12:_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE+16
	mov	x20, x0
	str	x8, [x0]
	adrp	x8, _ZTVNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEE+16
	add	x8, x8, :lo12:_ZTVNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEE+16
	mov	x21, x0
	str	xzr, [x0, #24]
	str	wzr, [x0, #32]
	str	x8, [x21, #16]!
	str	d0, [x0, #8]
	strb	wzr, [x0, #36]
	str	wzr, [x0, #40]
.Ltmp578:
	mov	w0, #24                         // =0x18
	bl	_Znwm
.Ltmp579:
// %bb.2:
.Ltmp581:
	mov	x23, x0
	bl	_ZNSt13__future_base12_Result_baseC2Ev
.Ltmp582:
// %bb.3:
	adrp	x8, _ZTVNSt13__future_base7_ResultIiEE+16
	add	x8, x8, :lo12:_ZTVNSt13__future_base7_ResultIiEE+16
	strb	wzr, [x23, #20]
	str	x8, [x23]
	ldr	w8, [x22]
	adrp	x22, __libc_single_threaded
	str	x23, [x20, #48]
	str	w8, [x20, #56]
	ldrb	w8, [x22, :lo12:__libc_single_threaded]
	stp	x21, x20, [sp]
	stp	x21, x20, [x19]
	cbz	w8, .LBB3_5
// %bb.4:
	ldr	w8, [x20, #8]
	add	w8, w8, #1
	str	w8, [x20, #8]
	b	.LBB3_6
.LBB3_5:
	add	x1, x20, #8
	mov	w0, #1                          // =0x1
	bl	__aarch64_ldadd4_acq_rel
	ldr	x21, [x19]
	cbz	x21, .LBB3_15
.LBB3_6:
	add	x1, x21, #20
	mov	w0, #1                          // =0x1
	mov	w20, #1                         // =0x1
	bl	__aarch64_swp1_acq_rel
	cbnz	w0, .LBB3_16
// %bb.7:
	ldr	x19, [sp, #8]
	cbz	x19, .LBB3_12
// %bb.8:
	add	x8, x19, #8
	ldar	x0, [x8]
	mov	x8, #4294967297                 // =0x100000001
	cmp	x0, x8
	b.ne	.LBB3_10
// %bb.9:
	ldr	x8, [x19]
	str	xzr, [x19, #8]
	mov	x0, x19
	ldr	x8, [x8, #16]
	blr	x8
	ldr	x8, [x19]
	ldr	x1, [x8, #24]
	mov	x0, x19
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
	br	x1
.LBB3_10:
	.cfi_restore_state
	.cfi_remember_state
	ldrb	w8, [x22, :lo12:__libc_single_threaded]
	cbz	w8, .LBB3_13
// %bb.11:
	sub	w8, w0, #1
	str	w8, [x19, #8]
	cmp	w0, #1
	b.eq	.LBB3_14
.LBB3_12:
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
.LBB3_13:
	.cfi_restore_state
	.cfi_remember_state
	add	x1, x19, #8
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_acq_rel
                                        // kill: def $w0 killed $w0 def $x0
	cmp	w0, #1
	b.ne	.LBB3_12
.LBB3_14:
	mov	x0, x19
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
	b	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE24_M_release_last_use_coldEv
.LBB3_15:
	.cfi_restore_state
	mov	w20, #3                         // =0x3
.LBB3_16:
.Ltmp584:
	mov	w0, w20
	bl	_ZSt20__throw_future_errori
.Ltmp585:
// %bb.17:
.LBB3_18:
.Ltmp583:
	bl	__clang_call_terminate
.LBB3_19:
.Ltmp580:
	mov	x22, x0
	mov	x0, x21
	bl	_ZNSt13__future_base13_State_baseV2D2Ev
	mov	x0, x20
	bl	_ZdlPv
	b	.LBB3_22
.LBB3_20:
.Ltmp577:
	mov	x22, x0
	b	.LBB3_22
.LBB3_21:
.Ltmp586:
	mov	x22, x0
	mov	x0, x19
	bl	_ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev
.LBB3_22:
	mov	x0, sp
	bl	_ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev
	mov	x0, x22
	bl	_Unwind_Resume
.Lfunc_end3:
	.size	_ZSt5asyncIZ4mainE3$_3JiEESt6futureINSt15__invoke_resultINSt5decayIT_E4typeEJDpNS3_IT0_E4typeEEE4typeEESt6launchOS4_DpOS7_, .Lfunc_end3-_ZSt5asyncIZ4mainE3$_3JiEESt6futureINSt15__invoke_resultINSt5decayIT_E4typeEJDpNS3_IT0_E4typeEEE4typeEESt6launchOS4_DpOS7_
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table3:
.Lexception1:
	.byte	255                             // @LPStart Encoding = omit
	.byte	156                             // @TType Encoding = indirect pcrel sdata8
	.uleb128 .Lttbase1-.Lttbaseref1
.Lttbaseref1:
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end1-.Lcst_begin1
.Lcst_begin1:
	.uleb128 .Ltmp575-.Lfunc_begin1         // >> Call Site 1 <<
	.uleb128 .Ltmp576-.Ltmp575              //   Call between .Ltmp575 and .Ltmp576
	.uleb128 .Ltmp577-.Lfunc_begin1         //     jumps to .Ltmp577
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp578-.Lfunc_begin1         // >> Call Site 2 <<
	.uleb128 .Ltmp579-.Ltmp578              //   Call between .Ltmp578 and .Ltmp579
	.uleb128 .Ltmp580-.Lfunc_begin1         //     jumps to .Ltmp580
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp581-.Lfunc_begin1         // >> Call Site 3 <<
	.uleb128 .Ltmp582-.Ltmp581              //   Call between .Ltmp581 and .Ltmp582
	.uleb128 .Ltmp583-.Lfunc_begin1         //     jumps to .Ltmp583
	.byte	1                               //   On action: 1
	.uleb128 .Ltmp582-.Lfunc_begin1         // >> Call Site 4 <<
	.uleb128 .Ltmp584-.Ltmp582              //   Call between .Ltmp582 and .Ltmp584
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp584-.Lfunc_begin1         // >> Call Site 5 <<
	.uleb128 .Ltmp585-.Ltmp584              //   Call between .Ltmp584 and .Ltmp585
	.uleb128 .Ltmp586-.Lfunc_begin1         //     jumps to .Ltmp586
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp585-.Lfunc_begin1         // >> Call Site 6 <<
	.uleb128 .Lfunc_end3-.Ltmp585           //   Call between .Ltmp585 and .Lfunc_end3
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end1:
	.byte	1                               // >> Action Record 1 <<
                                        //   Catch TypeInfo 1
	.byte	0                               //   No further actions
	.p2align	2, 0x0
                                        // >> Catch TypeInfos <<
	.xword	0                               // TypeInfo 1
.Lttbase1:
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
.Ltmp587:
	bl	_ZNKSt14__basic_futureIiE13_M_get_resultEv
.Ltmp588:
// %bb.1:
	ldr	x20, [x21, #8]
	ldr	w19, [x0, #16]
	stp	xzr, xzr, [x21]
	cbz	x20, .LBB4_6
// %bb.2:
	add	x8, x20, #8
	ldar	x0, [x8]
	mov	x8, #4294967297                 // =0x100000001
	cmp	x0, x8
	b.ne	.LBB4_4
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
	b	.LBB4_6
.LBB4_4:
	adrp	x8, __libc_single_threaded
	ldrb	w8, [x8, :lo12:__libc_single_threaded]
	cbz	w8, .LBB4_7
// %bb.5:
	sub	w8, w0, #1
	str	w8, [x20, #8]
	cmp	w0, #1
	b.eq	.LBB4_8
.LBB4_6:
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
.LBB4_7:
	.cfi_restore_state
	add	x1, x20, #8
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_acq_rel
                                        // kill: def $w0 killed $w0 def $x0
	cmp	w0, #1
	b.ne	.LBB4_6
.LBB4_8:
	mov	x0, x20
	bl	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE24_M_release_last_use_coldEv
	b	.LBB4_6
.LBB4_9:
.Ltmp589:
	mov	x19, x0
	add	x0, x29, #24
	bl	_ZNSt14__basic_futureIiE6_ResetD2Ev
	mov	x0, x19
	bl	_Unwind_Resume
.Lfunc_end4:
	.size	_ZNSt6futureIiE3getEv, .Lfunc_end4-_ZNSt6futureIiE3getEv
	.cfi_endproc
	.section	.gcc_except_table._ZNSt6futureIiE3getEv,"aG",@progbits,_ZNSt6futureIiE3getEv,comdat
	.p2align	2, 0x0
GCC_except_table4:
.Lexception2:
	.byte	255                             // @LPStart Encoding = omit
	.byte	255                             // @TType Encoding = omit
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end2-.Lcst_begin2
.Lcst_begin2:
	.uleb128 .Ltmp587-.Lfunc_begin2         // >> Call Site 1 <<
	.uleb128 .Ltmp588-.Ltmp587              //   Call between .Ltmp587 and .Ltmp588
	.uleb128 .Ltmp589-.Lfunc_begin2         //     jumps to .Ltmp589
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp588-.Lfunc_begin2         // >> Call Site 2 <<
	.uleb128 .Lfunc_end4-.Ltmp588           //   Call between .Ltmp588 and .Lfunc_end4
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end2:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEC2Ev,"axG",@progbits,_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEC2Ev,comdat
	.weak	_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEC2Ev // -- Begin function _ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEC2Ev
	.p2align	2
	.type	_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEC2Ev,@function
_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEC2Ev: // @_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEC2Ev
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
	mov	x19, x0
	mov	w0, #48                         // =0x30
	bl	_Znwm
	movi	v0.2s, #1
	adrp	x8, _ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE+16
	add	x8, x8, :lo12:_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE+16
	str	x8, [x0]
	adrp	x8, _ZTVNSt13__future_base13_State_baseV2E+16
	add	x8, x8, :lo12:_ZTVNSt13__future_base13_State_baseV2E+16
	str	xzr, [x0, #24]
	str	wzr, [x0, #32]
	strb	wzr, [x0, #36]
	str	d0, [x0, #8]
	str	wzr, [x0, #40]
	str	x0, [x19, #8]
	str	x8, [x0, #16]!
	str	x0, [x19]
.Ltmp590:
	mov	w0, #56                         // =0x38
	bl	_Znwm
.Ltmp591:
// %bb.1:
.Ltmp593:
	mov	x20, x0
	bl	_ZNSt13__future_base12_Result_baseC2Ev
.Ltmp594:
// %bb.2:
	adrp	x8, _ZTVNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE+16
	add	x8, x8, :lo12:_ZTVNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE+16
	strb	wzr, [x20, #48]
	str	x8, [x20]
	str	x20, [x19, #16]
	.cfi_def_cfa wsp, 32
	ldp	x20, x19, [sp, #16]             // 16-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB5_3:
	.cfi_restore_state
.Ltmp595:
	bl	__clang_call_terminate
.LBB5_4:
.Ltmp592:
	mov	x20, x0
	mov	x0, x19
	bl	_ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev
	mov	x0, x20
	bl	_Unwind_Resume
.Lfunc_end5:
	.size	_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEC2Ev, .Lfunc_end5-_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEC2Ev
	.cfi_endproc
	.section	.gcc_except_table._ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEC2Ev,"aG",@progbits,_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEC2Ev,comdat
	.p2align	2, 0x0
GCC_except_table5:
.Lexception3:
	.byte	255                             // @LPStart Encoding = omit
	.byte	156                             // @TType Encoding = indirect pcrel sdata8
	.uleb128 .Lttbase2-.Lttbaseref2
.Lttbaseref2:
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end3-.Lcst_begin3
.Lcst_begin3:
	.uleb128 .Lfunc_begin3-.Lfunc_begin3    // >> Call Site 1 <<
	.uleb128 .Ltmp590-.Lfunc_begin3         //   Call between .Lfunc_begin3 and .Ltmp590
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp590-.Lfunc_begin3         // >> Call Site 2 <<
	.uleb128 .Ltmp591-.Ltmp590              //   Call between .Ltmp590 and .Ltmp591
	.uleb128 .Ltmp592-.Lfunc_begin3         //     jumps to .Ltmp592
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp593-.Lfunc_begin3         // >> Call Site 3 <<
	.uleb128 .Ltmp594-.Ltmp593              //   Call between .Ltmp593 and .Ltmp594
	.uleb128 .Ltmp595-.Lfunc_begin3         //     jumps to .Ltmp595
	.byte	1                               //   On action: 1
	.uleb128 .Ltmp594-.Lfunc_begin3         // >> Call Site 4 <<
	.uleb128 .Lfunc_end5-.Ltmp594           //   Call between .Ltmp594 and .Lfunc_end5
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end3:
	.byte	1                               // >> Action Record 1 <<
                                        //   Catch TypeInfo 1
	.byte	0                               //   No further actions
	.p2align	2, 0x0
                                        // >> Catch TypeInfos <<
	.xword	0                               // TypeInfo 1
.Lttbase2:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE10get_futureEv,"axG",@progbits,_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE10get_futureEv,comdat
	.weak	_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE10get_futureEv // -- Begin function _ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE10get_futureEv
	.p2align	2
	.type	_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE10get_futureEv,@function
_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE10get_futureEv: // @_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE10get_futureEv
.Lfunc_begin4:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception4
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
	mov	x19, x8
	ldp	x8, x9, [x0]
	stp	x8, x9, [x19]
	cbz	x9, .LBB6_3
// %bb.1:
	adrp	x10, __libc_single_threaded
	ldrb	w10, [x10, :lo12:__libc_single_threaded]
	cbz	w10, .LBB6_6
// %bb.2:
	ldr	w10, [x9, #8]
	add	w10, w10, #1
	str	w10, [x9, #8]
.LBB6_3:
	cbz	x8, .LBB6_7
.LBB6_4:
	add	x1, x8, #20
	mov	w0, #1                          // =0x1
	mov	w20, #1                         // =0x1
	bl	__aarch64_swp1_acq_rel
	cbnz	w0, .LBB6_8
// %bb.5:
	.cfi_def_cfa wsp, 32
	ldp	x20, x19, [sp, #16]             // 16-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB6_6:
	.cfi_restore_state
	add	x1, x9, #8
	mov	w0, #1                          // =0x1
	bl	__aarch64_ldadd4_acq_rel
	ldr	x8, [x19]
	cbnz	x8, .LBB6_4
.LBB6_7:
	mov	w20, #3                         // =0x3
.LBB6_8:
.Ltmp596:
	mov	w0, w20
	bl	_ZSt20__throw_future_errori
.Ltmp597:
// %bb.9:
.LBB6_10:
.Ltmp598:
	mov	x20, x0
	mov	x0, x19
	bl	_ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev
	mov	x0, x20
	bl	_Unwind_Resume
.Lfunc_end6:
	.size	_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE10get_futureEv, .Lfunc_end6-_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE10get_futureEv
	.cfi_endproc
	.section	.gcc_except_table._ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE10get_futureEv,"aG",@progbits,_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE10get_futureEv,comdat
	.p2align	2, 0x0
GCC_except_table6:
.Lexception4:
	.byte	255                             // @LPStart Encoding = omit
	.byte	255                             // @TType Encoding = omit
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end4-.Lcst_begin4
.Lcst_begin4:
	.uleb128 .Lfunc_begin4-.Lfunc_begin4    // >> Call Site 1 <<
	.uleb128 .Ltmp596-.Lfunc_begin4         //   Call between .Lfunc_begin4 and .Ltmp596
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp596-.Lfunc_begin4         // >> Call Site 2 <<
	.uleb128 .Ltmp597-.Ltmp596              //   Call between .Ltmp596 and .Ltmp597
	.uleb128 .Ltmp598-.Lfunc_begin4         //     jumps to .Ltmp598
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp597-.Lfunc_begin4         // >> Call Site 3 <<
	.uleb128 .Lfunc_end6-.Ltmp597           //   Call between .Ltmp597 and .Lfunc_end6
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end4:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE9set_valueEOS5_,"axG",@progbits,_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE9set_valueEOS5_,comdat
	.weak	_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE9set_valueEOS5_ // -- Begin function _ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE9set_valueEOS5_
	.p2align	2
	.type	_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE9set_valueEOS5_,@function
_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE9set_valueEOS5_: // @_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE9set_valueEOS5_
.Lfunc_begin5:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception5
// %bb.0:
	sub	sp, sp, #64
	.cfi_def_cfa_offset 64
	stp	x29, x30, [sp, #32]             // 16-byte Folded Spill
	str	x19, [sp, #48]                  // 8-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 32
	.cfi_offset w19, -16
	.cfi_offset w30, -24
	.cfi_offset w29, -32
	.cfi_remember_state
	mov	x8, x0
	ldr	x0, [x0]
	cbz	x0, .LBB7_5
// %bb.1:
	stp	x8, x1, [sp]
	adrp	x8, _ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOSD_EEE9_M_invokeERKSt9_Any_data
	add	x8, x8, :lo12:_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOSD_EEE9_M_invokeERKSt9_Any_data
	adrp	x9, _ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOSD_EEE10_M_managerERSt9_Any_dataRKSH_St18_Manager_operation
	add	x9, x9, :lo12:_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOSD_EEE10_M_managerERSt9_Any_dataRKSH_St18_Manager_operation
	stp	x9, x8, [sp, #16]
.Ltmp599:
	mov	x1, sp
	mov	w2, wzr
	bl	_ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb
.Ltmp600:
// %bb.2:
	ldr	x8, [sp, #16]
	cbz	x8, .LBB7_4
// %bb.3:
.Ltmp605:
	mov	x0, sp
	mov	x1, sp
	mov	w2, #3                          // =0x3
	blr	x8
.Ltmp606:
.LBB7_4:
	.cfi_def_cfa wsp, 64
	ldp	x29, x30, [sp, #32]             // 16-byte Folded Reload
	ldr	x19, [sp, #48]                  // 8-byte Folded Reload
	add	sp, sp, #64
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB7_5:
	.cfi_restore_state
	mov	w0, #3                          // =0x3
	bl	_ZSt20__throw_future_errori
.LBB7_6:
.Ltmp607:
	bl	__clang_call_terminate
.LBB7_7:
.Ltmp601:
	ldr	x8, [sp, #16]
	mov	x19, x0
	cbz	x8, .LBB7_9
// %bb.8:
.Ltmp602:
	mov	x0, sp
	mov	x1, sp
	mov	w2, #3                          // =0x3
	blr	x8
.Ltmp603:
.LBB7_9:
	mov	x0, x19
	bl	_Unwind_Resume
.LBB7_10:
.Ltmp604:
	bl	__clang_call_terminate
.Lfunc_end7:
	.size	_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE9set_valueEOS5_, .Lfunc_end7-_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE9set_valueEOS5_
	.cfi_endproc
	.section	.gcc_except_table._ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE9set_valueEOS5_,"aG",@progbits,_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE9set_valueEOS5_,comdat
	.p2align	2, 0x0
GCC_except_table7:
.Lexception5:
	.byte	255                             // @LPStart Encoding = omit
	.byte	156                             // @TType Encoding = indirect pcrel sdata8
	.uleb128 .Lttbase3-.Lttbaseref3
.Lttbaseref3:
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end5-.Lcst_begin5
.Lcst_begin5:
	.uleb128 .Ltmp599-.Lfunc_begin5         // >> Call Site 1 <<
	.uleb128 .Ltmp600-.Ltmp599              //   Call between .Ltmp599 and .Ltmp600
	.uleb128 .Ltmp601-.Lfunc_begin5         //     jumps to .Ltmp601
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp605-.Lfunc_begin5         // >> Call Site 2 <<
	.uleb128 .Ltmp606-.Ltmp605              //   Call between .Ltmp605 and .Ltmp606
	.uleb128 .Ltmp607-.Lfunc_begin5         //     jumps to .Ltmp607
	.byte	1                               //   On action: 1
	.uleb128 .Ltmp606-.Lfunc_begin5         // >> Call Site 3 <<
	.uleb128 .Ltmp602-.Ltmp606              //   Call between .Ltmp606 and .Ltmp602
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp602-.Lfunc_begin5         // >> Call Site 4 <<
	.uleb128 .Ltmp603-.Ltmp602              //   Call between .Ltmp602 and .Ltmp603
	.uleb128 .Ltmp604-.Lfunc_begin5         //     jumps to .Ltmp604
	.byte	1                               //   On action: 1
	.uleb128 .Ltmp603-.Lfunc_begin5         // >> Call Site 5 <<
	.uleb128 .Lfunc_end7-.Ltmp603           //   Call between .Ltmp603 and .Lfunc_end7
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
	.section	.text._ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_,"axG",@progbits,_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_,comdat
	.weak	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_ // -- Begin function _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_
	.p2align	2
	.type	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_,@function
_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_: // @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_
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
	add	x22, x0, #16
	str	x22, [x0]
	cbz	x1, .LBB8_11
// %bb.1:
	mov	x19, x0
	mov	x0, x1
	mov	x20, x1
	bl	strlen
	mov	x21, x0
	cmp	x0, #16
	b.lo	.LBB8_5
// %bb.2:
	tbnz	x21, #63, .LBB8_12
// %bb.3:
	adds	x0, x21, #1
	b.mi	.LBB8_10
// %bb.4:
	bl	_Znwm
	mov	x22, x0
	str	x21, [x19, #16]
	str	x0, [x19]
.LBB8_5:
	cbz	x21, .LBB8_9
// %bb.6:
	cmp	x21, #1
	b.ne	.LBB8_8
// %bb.7:
	ldrb	w8, [x20]
	strb	w8, [x22]
	b	.LBB8_9
.LBB8_8:
	mov	x0, x22
	mov	x1, x20
	mov	x2, x21
	bl	memcpy
.LBB8_9:
	str	x21, [x19, #8]
	strb	wzr, [x22, x21]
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
.LBB8_10:
	.cfi_restore_state
	bl	_ZSt17__throw_bad_allocv
.LBB8_11:
	adrp	x0, .L.str.18
	add	x0, x0, :lo12:.L.str.18
	bl	_ZSt19__throw_logic_errorPKc
.LBB8_12:
	adrp	x0, .L.str.19
	add	x0, x0, :lo12:.L.str.19
	bl	_ZSt20__throw_length_errorPKc
.Lfunc_end8:
	.size	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_, .Lfunc_end8-_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt6futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE3getEv,"axG",@progbits,_ZNSt6futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE3getEv,comdat
	.weak	_ZNSt6futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE3getEv // -- Begin function _ZNSt6futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE3getEv
	.p2align	2
	.type	_ZNSt6futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE3getEv,@function
_ZNSt6futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE3getEv: // @_ZNSt6futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE3getEv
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
	mov	x19, x0
	mov	x20, x8
	str	x0, [x29, #24]
.Ltmp608:
	bl	_ZNKSt14__basic_futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE13_M_get_resultEv
.Ltmp609:
// %bb.1:
	ldr	x1, [x0, #16]
	add	x21, x0, #32
	add	x8, x20, #16
	str	x8, [x20]
	cmp	x1, x21
	b.eq	.LBB9_3
// %bb.2:
	ldp	x22, x8, [x0, #24]
	str	x1, [x20]
	str	x8, [x20, #16]
	b	.LBB9_4
.LBB9_3:
	ldr	x22, [x0, #24]
	mov	x23, x0
	mov	x0, x8
	add	x2, x22, #1
	bl	memcpy
	mov	x0, x23
.LBB9_4:
	strb	wzr, [x0, #32]
	str	x22, [x20, #8]
	ldr	x20, [x19, #8]
	stp	x21, xzr, [x0, #16]
	stp	xzr, xzr, [x19]
	cbz	x20, .LBB9_9
// %bb.5:
	add	x8, x20, #8
	ldar	x0, [x8]
	mov	x8, #4294967297                 // =0x100000001
	cmp	x0, x8
	b.ne	.LBB9_7
// %bb.6:
	ldr	x8, [x20]
	str	xzr, [x20, #8]
	mov	x0, x20
	ldr	x8, [x8, #16]
	blr	x8
	ldr	x8, [x20]
	ldr	x1, [x8, #24]
	mov	x0, x20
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
	br	x1
.LBB9_7:
	.cfi_restore_state
	.cfi_remember_state
	adrp	x8, __libc_single_threaded
	ldrb	w8, [x8, :lo12:__libc_single_threaded]
	cbz	w8, .LBB9_10
// %bb.8:
	sub	w8, w0, #1
	str	w8, [x20, #8]
	cmp	w0, #1
	b.eq	.LBB9_11
.LBB9_9:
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
.LBB9_10:
	.cfi_restore_state
	.cfi_remember_state
	add	x1, x20, #8
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_acq_rel
                                        // kill: def $w0 killed $w0 def $x0
	cmp	w0, #1
	b.ne	.LBB9_9
.LBB9_11:
	mov	x0, x20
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
	b	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE24_M_release_last_use_coldEv
.LBB9_12:
	.cfi_restore_state
.Ltmp610:
	mov	x19, x0
	add	x0, x29, #24
	bl	_ZNSt14__basic_futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE6_ResetD2Ev
	mov	x0, x19
	bl	_Unwind_Resume
.Lfunc_end9:
	.size	_ZNSt6futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE3getEv, .Lfunc_end9-_ZNSt6futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE3getEv
	.cfi_endproc
	.section	.gcc_except_table._ZNSt6futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE3getEv,"aG",@progbits,_ZNSt6futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE3getEv,comdat
	.p2align	2, 0x0
GCC_except_table9:
.Lexception6:
	.byte	255                             // @LPStart Encoding = omit
	.byte	255                             // @TType Encoding = omit
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end6-.Lcst_begin6
.Lcst_begin6:
	.uleb128 .Ltmp608-.Lfunc_begin6         // >> Call Site 1 <<
	.uleb128 .Ltmp609-.Ltmp608              //   Call between .Ltmp608 and .Ltmp609
	.uleb128 .Ltmp610-.Lfunc_begin6         //     jumps to .Ltmp610
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp609-.Lfunc_begin6         // >> Call Site 2 <<
	.uleb128 .Lfunc_end9-.Ltmp609           //   Call between .Ltmp609 and .Lfunc_end9
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end6:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZNSt7promiseIiEC2Ev,"axG",@progbits,_ZNSt7promiseIiEC2Ev,comdat
	.weak	_ZNSt7promiseIiEC2Ev            // -- Begin function _ZNSt7promiseIiEC2Ev
	.p2align	2
	.type	_ZNSt7promiseIiEC2Ev,@function
_ZNSt7promiseIiEC2Ev:                   // @_ZNSt7promiseIiEC2Ev
.Lfunc_begin7:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception7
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
	mov	w0, #48                         // =0x30
	bl	_Znwm
	movi	v0.2s, #1
	adrp	x8, _ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE+16
	add	x8, x8, :lo12:_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE+16
	str	x8, [x0]
	adrp	x8, _ZTVNSt13__future_base13_State_baseV2E+16
	add	x8, x8, :lo12:_ZTVNSt13__future_base13_State_baseV2E+16
	str	xzr, [x0, #24]
	str	wzr, [x0, #32]
	strb	wzr, [x0, #36]
	str	d0, [x0, #8]
	str	wzr, [x0, #40]
	str	x0, [x19, #8]
	str	x8, [x0, #16]!
	str	x0, [x19]
.Ltmp611:
	mov	w0, #24                         // =0x18
	bl	_Znwm
.Ltmp612:
// %bb.1:
.Ltmp614:
	mov	x20, x0
	bl	_ZNSt13__future_base12_Result_baseC2Ev
.Ltmp615:
// %bb.2:
	adrp	x8, _ZTVNSt13__future_base7_ResultIiEE+16
	add	x8, x8, :lo12:_ZTVNSt13__future_base7_ResultIiEE+16
	strb	wzr, [x20, #20]
	str	x8, [x20]
	str	x20, [x19, #16]
	.cfi_def_cfa wsp, 32
	ldp	x20, x19, [sp, #16]             // 16-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB10_3:
	.cfi_restore_state
.Ltmp616:
	bl	__clang_call_terminate
.LBB10_4:
.Ltmp613:
	mov	x20, x0
	mov	x0, x19
	bl	_ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev
	mov	x0, x20
	bl	_Unwind_Resume
.Lfunc_end10:
	.size	_ZNSt7promiseIiEC2Ev, .Lfunc_end10-_ZNSt7promiseIiEC2Ev
	.cfi_endproc
	.section	.gcc_except_table._ZNSt7promiseIiEC2Ev,"aG",@progbits,_ZNSt7promiseIiEC2Ev,comdat
	.p2align	2, 0x0
GCC_except_table10:
.Lexception7:
	.byte	255                             // @LPStart Encoding = omit
	.byte	156                             // @TType Encoding = indirect pcrel sdata8
	.uleb128 .Lttbase4-.Lttbaseref4
.Lttbaseref4:
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end7-.Lcst_begin7
.Lcst_begin7:
	.uleb128 .Lfunc_begin7-.Lfunc_begin7    // >> Call Site 1 <<
	.uleb128 .Ltmp611-.Lfunc_begin7         //   Call between .Lfunc_begin7 and .Ltmp611
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp611-.Lfunc_begin7         // >> Call Site 2 <<
	.uleb128 .Ltmp612-.Ltmp611              //   Call between .Ltmp611 and .Ltmp612
	.uleb128 .Ltmp613-.Lfunc_begin7         //     jumps to .Ltmp613
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp614-.Lfunc_begin7         // >> Call Site 3 <<
	.uleb128 .Ltmp615-.Ltmp614              //   Call between .Ltmp614 and .Ltmp615
	.uleb128 .Ltmp616-.Lfunc_begin7         //     jumps to .Ltmp616
	.byte	1                               //   On action: 1
	.uleb128 .Ltmp615-.Lfunc_begin7         // >> Call Site 4 <<
	.uleb128 .Lfunc_end10-.Ltmp615          //   Call between .Ltmp615 and .Lfunc_end10
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end7:
	.byte	1                               // >> Action Record 1 <<
                                        //   Catch TypeInfo 1
	.byte	0                               //   No further actions
	.p2align	2, 0x0
                                        // >> Catch TypeInfos <<
	.xword	0                               // TypeInfo 1
.Lttbase4:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZNSt7promiseIiE10get_futureEv,"axG",@progbits,_ZNSt7promiseIiE10get_futureEv,comdat
	.weak	_ZNSt7promiseIiE10get_futureEv  // -- Begin function _ZNSt7promiseIiE10get_futureEv
	.p2align	2
	.type	_ZNSt7promiseIiE10get_futureEv,@function
_ZNSt7promiseIiE10get_futureEv:         // @_ZNSt7promiseIiE10get_futureEv
.Lfunc_begin8:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception8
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
	mov	x19, x8
	ldp	x8, x9, [x0]
	stp	x8, x9, [x19]
	cbz	x9, .LBB11_3
// %bb.1:
	adrp	x10, __libc_single_threaded
	ldrb	w10, [x10, :lo12:__libc_single_threaded]
	cbz	w10, .LBB11_6
// %bb.2:
	ldr	w10, [x9, #8]
	add	w10, w10, #1
	str	w10, [x9, #8]
.LBB11_3:
	cbz	x8, .LBB11_7
.LBB11_4:
	add	x1, x8, #20
	mov	w0, #1                          // =0x1
	mov	w20, #1                         // =0x1
	bl	__aarch64_swp1_acq_rel
	cbnz	w0, .LBB11_8
// %bb.5:
	.cfi_def_cfa wsp, 32
	ldp	x20, x19, [sp, #16]             // 16-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB11_6:
	.cfi_restore_state
	add	x1, x9, #8
	mov	w0, #1                          // =0x1
	bl	__aarch64_ldadd4_acq_rel
	ldr	x8, [x19]
	cbnz	x8, .LBB11_4
.LBB11_7:
	mov	w20, #3                         // =0x3
.LBB11_8:
.Ltmp617:
	mov	w0, w20
	bl	_ZSt20__throw_future_errori
.Ltmp618:
// %bb.9:
.LBB11_10:
.Ltmp619:
	mov	x20, x0
	mov	x0, x19
	bl	_ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev
	mov	x0, x20
	bl	_Unwind_Resume
.Lfunc_end11:
	.size	_ZNSt7promiseIiE10get_futureEv, .Lfunc_end11-_ZNSt7promiseIiE10get_futureEv
	.cfi_endproc
	.section	.gcc_except_table._ZNSt7promiseIiE10get_futureEv,"aG",@progbits,_ZNSt7promiseIiE10get_futureEv,comdat
	.p2align	2, 0x0
GCC_except_table11:
.Lexception8:
	.byte	255                             // @LPStart Encoding = omit
	.byte	255                             // @TType Encoding = omit
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end8-.Lcst_begin8
.Lcst_begin8:
	.uleb128 .Lfunc_begin8-.Lfunc_begin8    // >> Call Site 1 <<
	.uleb128 .Ltmp617-.Lfunc_begin8         //   Call between .Lfunc_begin8 and .Ltmp617
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp617-.Lfunc_begin8         // >> Call Site 2 <<
	.uleb128 .Ltmp618-.Ltmp617              //   Call between .Ltmp617 and .Ltmp618
	.uleb128 .Ltmp619-.Lfunc_begin8         //     jumps to .Ltmp619
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp618-.Lfunc_begin8         // >> Call Site 3 <<
	.uleb128 .Lfunc_end11-.Ltmp618          //   Call between .Ltmp618 and .Lfunc_end11
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end8:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZNSt7promiseIiED2Ev,"axG",@progbits,_ZNSt7promiseIiED2Ev,comdat
	.weak	_ZNSt7promiseIiED2Ev            // -- Begin function _ZNSt7promiseIiED2Ev
	.p2align	2
	.type	_ZNSt7promiseIiED2Ev,@function
_ZNSt7promiseIiED2Ev:                   // @_ZNSt7promiseIiED2Ev
.Lfunc_begin9:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception9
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
.Ltmp620:
	add	x1, sp, #8
	bl	_ZNSt13__future_base13_State_baseV216_M_break_promiseESt10unique_ptrINS_12_Result_baseENS2_8_DeleterEE
.Ltmp621:
// %bb.4:
	ldr	x0, [sp, #8]
	cbz	x0, .LBB12_6
// %bb.5:
	ldr	x8, [x0]
	ldr	x8, [x8]
.Ltmp623:
	blr	x8
.Ltmp624:
.LBB12_6:
	str	xzr, [sp, #8]
.LBB12_7:
	ldr	x0, [x19, #16]
	cbz	x0, .LBB12_9
// %bb.8:
	ldr	x8, [x0]
	ldr	x8, [x8]
.Ltmp626:
	blr	x8
.Ltmp627:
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
.Ltmp625:
	bl	__clang_call_terminate
.LBB12_18:
.Ltmp622:
	bl	__clang_call_terminate
.LBB12_19:
.Ltmp628:
	bl	__clang_call_terminate
.Lfunc_end12:
	.size	_ZNSt7promiseIiED2Ev, .Lfunc_end12-_ZNSt7promiseIiED2Ev
	.cfi_endproc
	.section	.gcc_except_table._ZNSt7promiseIiED2Ev,"aG",@progbits,_ZNSt7promiseIiED2Ev,comdat
	.p2align	2, 0x0
GCC_except_table12:
.Lexception9:
	.byte	255                             // @LPStart Encoding = omit
	.byte	156                             // @TType Encoding = indirect pcrel sdata8
	.uleb128 .Lttbase5-.Lttbaseref5
.Lttbaseref5:
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end9-.Lcst_begin9
.Lcst_begin9:
	.uleb128 .Ltmp620-.Lfunc_begin9         // >> Call Site 1 <<
	.uleb128 .Ltmp621-.Ltmp620              //   Call between .Ltmp620 and .Ltmp621
	.uleb128 .Ltmp622-.Lfunc_begin9         //     jumps to .Ltmp622
	.byte	1                               //   On action: 1
	.uleb128 .Ltmp623-.Lfunc_begin9         // >> Call Site 2 <<
	.uleb128 .Ltmp624-.Ltmp623              //   Call between .Ltmp623 and .Ltmp624
	.uleb128 .Ltmp625-.Lfunc_begin9         //     jumps to .Ltmp625
	.byte	1                               //   On action: 1
	.uleb128 .Ltmp626-.Lfunc_begin9         // >> Call Site 3 <<
	.uleb128 .Ltmp627-.Ltmp626              //   Call between .Ltmp626 and .Ltmp627
	.uleb128 .Ltmp628-.Lfunc_begin9         //     jumps to .Ltmp628
	.byte	1                               //   On action: 1
	.uleb128 .Ltmp627-.Lfunc_begin9         // >> Call Site 4 <<
	.uleb128 .Lfunc_end12-.Ltmp627          //   Call between .Ltmp627 and .Lfunc_end12
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end9:
	.byte	1                               // >> Action Record 1 <<
                                        //   Catch TypeInfo 1
	.byte	0                               //   No further actions
	.p2align	2, 0x0
                                        // >> Catch TypeInfos <<
	.xword	0                               // TypeInfo 1
.Lttbase5:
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
	cbz	x19, .LBB13_5
// %bb.1:
	add	x8, x19, #8
	ldar	x0, [x8]
	mov	x8, #4294967297                 // =0x100000001
	cmp	x0, x8
	b.ne	.LBB13_3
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
.LBB13_3:
	.cfi_restore_state
	.cfi_remember_state
	adrp	x8, __libc_single_threaded
	ldrb	w8, [x8, :lo12:__libc_single_threaded]
	cbz	w8, .LBB13_6
// %bb.4:
	sub	w8, w0, #1
	str	w8, [x19, #8]
	cmp	w0, #1
	b.eq	.LBB13_7
.LBB13_5:
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB13_6:
	.cfi_restore_state
	add	x1, x19, #8
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_acq_rel
                                        // kill: def $w0 killed $w0 def $x0
	cmp	w0, #1
	b.ne	.LBB13_5
.LBB13_7:
	mov	x0, x19
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	b	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE24_M_release_last_use_coldEv
.Lfunc_end13:
	.size	_ZNSt14__basic_futureIiED2Ev, .Lfunc_end13-_ZNSt14__basic_futureIiED2Ev
	.cfi_endproc
                                        // -- End function
	.section	.text._ZStlsIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_RKSt10error_code,"axG",@progbits,_ZStlsIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_RKSt10error_code,comdat
	.weak	_ZStlsIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_RKSt10error_code // -- Begin function _ZStlsIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_RKSt10error_code
	.p2align	2
	.type	_ZStlsIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_RKSt10error_code,@function
_ZStlsIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_RKSt10error_code: // @_ZStlsIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_RKSt10error_code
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
	ldr	x8, [x1, #8]
	mov	x20, x0
	mov	x19, x1
	ldr	x9, [x8]
	mov	x0, x8
	ldr	x9, [x9, #16]
	blr	x9
	cbz	x0, .LBB14_2
// %bb.1:
	mov	x21, x0
	bl	strlen
	mov	x2, x0
	mov	x0, x20
	mov	x1, x21
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
	b	.LBB14_3
.LBB14_2:
	ldr	x8, [x20]
	ldur	x8, [x8, #-24]
	add	x0, x20, x8
	ldr	w8, [x0, #32]
	orr	w1, w8, #0x1
	bl	_ZNSt9basic_iosIcSt11char_traitsIcEE5clearESt12_Ios_Iostate
.LBB14_3:
	ldr	x8, [x20]
	mov	w9, #58                         // =0x3a
	strb	w9, [x29, #28]
	ldur	x8, [x8, #-24]
	add	x8, x20, x8
	ldr	x8, [x8, #16]
	cbz	x8, .LBB14_5
// %bb.4:
	add	x1, x29, #28
	mov	x0, x20
	mov	w2, #1                          // =0x1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
	mov	x20, x0
	b	.LBB14_6
.LBB14_5:
	mov	x0, x20
	mov	w1, #58                         // =0x3a
	bl	_ZNSo3putEc
.LBB14_6:
	ldr	w1, [x19]
	mov	x0, x20
	bl	_ZNSolsEi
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
.Lfunc_end14:
	.size	_ZStlsIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_RKSt10error_code, .Lfunc_end14-_ZStlsIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_RKSt10error_code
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
.Lfunc_end15:
	.size	__clang_call_terminate, .Lfunc_end15-__clang_call_terminate
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt13packaged_taskIFiiEE10get_futureEv,"axG",@progbits,_ZNSt13packaged_taskIFiiEE10get_futureEv,comdat
	.weak	_ZNSt13packaged_taskIFiiEE10get_futureEv // -- Begin function _ZNSt13packaged_taskIFiiEE10get_futureEv
	.p2align	2
	.type	_ZNSt13packaged_taskIFiiEE10get_futureEv,@function
_ZNSt13packaged_taskIFiiEE10get_futureEv: // @_ZNSt13packaged_taskIFiiEE10get_futureEv
.Lfunc_begin10:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception10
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
	mov	x19, x8
	ldp	x8, x9, [x0]
	stp	x8, x9, [sp]
	cbz	x9, .LBB16_3
// %bb.1:
	adrp	x20, __libc_single_threaded
	ldrb	w10, [x20, :lo12:__libc_single_threaded]
	cbz	w10, .LBB16_4
// %bb.2:
	ldr	w10, [x9, #8]
	stp	x8, x9, [x19]
	add	w10, w10, #1
	str	w10, [x9, #8]
	b	.LBB16_5
.LBB16_3:
	stp	x8, xzr, [x19]
	cbnz	x8, .LBB16_8
	b	.LBB16_16
.LBB16_4:
	add	x1, x9, #8
	mov	w0, #1                          // =0x1
	bl	__aarch64_ldadd4_acq_rel
	ldp	x8, x9, [sp]
	stp	x8, x9, [x19]
	cbz	x9, .LBB16_7
.LBB16_5:
	ldrb	w10, [x20, :lo12:__libc_single_threaded]
	cbz	w10, .LBB16_15
// %bb.6:
	ldr	w10, [x9, #8]
	add	w10, w10, #1
	str	w10, [x9, #8]
.LBB16_7:
	cbz	x8, .LBB16_16
.LBB16_8:
	add	x1, x8, #20
	mov	w0, #1                          // =0x1
	mov	w20, #1                         // =0x1
	bl	__aarch64_swp1_acq_rel
	cbnz	w0, .LBB16_17
// %bb.9:
	ldr	x19, [sp, #8]
	cbz	x19, .LBB16_14
// %bb.10:
	add	x8, x19, #8
	ldar	x0, [x8]
	mov	x8, #4294967297                 // =0x100000001
	cmp	x0, x8
	b.ne	.LBB16_12
// %bb.11:
	ldr	x8, [x19]
	str	xzr, [x19, #8]
	mov	x0, x19
	ldr	x8, [x8, #16]
	blr	x8
	ldr	x8, [x19]
	ldr	x1, [x8, #24]
	mov	x0, x19
	.cfi_def_cfa wsp, 48
	ldp	x20, x19, [sp, #32]             // 16-byte Folded Reload
	ldp	x29, x30, [sp, #16]             // 16-byte Folded Reload
	add	sp, sp, #48
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w30
	.cfi_restore w29
	br	x1
.LBB16_12:
	.cfi_restore_state
	.cfi_remember_state
	adrp	x8, __libc_single_threaded
	ldrb	w8, [x8, :lo12:__libc_single_threaded]
	cbz	w8, .LBB16_19
// %bb.13:
	sub	w8, w0, #1
	str	w8, [x19, #8]
	cmp	w0, #1
	b.eq	.LBB16_20
.LBB16_14:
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
.LBB16_15:
	.cfi_restore_state
	.cfi_remember_state
	add	x1, x9, #8
	mov	w0, #1                          // =0x1
	bl	__aarch64_ldadd4_acq_rel
	ldr	x8, [x19]
	cbnz	x8, .LBB16_8
.LBB16_16:
	mov	w20, #3                         // =0x3
.LBB16_17:
.Ltmp629:
	mov	w0, w20
	bl	_ZSt20__throw_future_errori
.Ltmp630:
// %bb.18:
.LBB16_19:
	add	x1, x19, #8
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_acq_rel
                                        // kill: def $w0 killed $w0 def $x0
	cmp	w0, #1
	b.ne	.LBB16_14
.LBB16_20:
	mov	x0, x19
	.cfi_def_cfa wsp, 48
	ldp	x20, x19, [sp, #32]             // 16-byte Folded Reload
	ldp	x29, x30, [sp, #16]             // 16-byte Folded Reload
	add	sp, sp, #48
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w30
	.cfi_restore w29
	b	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE24_M_release_last_use_coldEv
.LBB16_21:
	.cfi_restore_state
.Ltmp631:
	mov	x20, x0
	mov	x0, x19
	bl	_ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev
	mov	x0, sp
	bl	_ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev
	mov	x0, x20
	bl	_Unwind_Resume
.Lfunc_end16:
	.size	_ZNSt13packaged_taskIFiiEE10get_futureEv, .Lfunc_end16-_ZNSt13packaged_taskIFiiEE10get_futureEv
	.cfi_endproc
	.section	.gcc_except_table._ZNSt13packaged_taskIFiiEE10get_futureEv,"aG",@progbits,_ZNSt13packaged_taskIFiiEE10get_futureEv,comdat
	.p2align	2, 0x0
GCC_except_table16:
.Lexception10:
	.byte	255                             // @LPStart Encoding = omit
	.byte	255                             // @TType Encoding = omit
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end10-.Lcst_begin10
.Lcst_begin10:
	.uleb128 .Lfunc_begin10-.Lfunc_begin10  // >> Call Site 1 <<
	.uleb128 .Ltmp629-.Lfunc_begin10        //   Call between .Lfunc_begin10 and .Ltmp629
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp629-.Lfunc_begin10        // >> Call Site 2 <<
	.uleb128 .Ltmp630-.Ltmp629              //   Call between .Ltmp629 and .Ltmp630
	.uleb128 .Ltmp631-.Lfunc_begin10        //     jumps to .Ltmp631
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp630-.Lfunc_begin10        // >> Call Site 3 <<
	.uleb128 .Lfunc_end16-.Ltmp630          //   Call between .Ltmp630 and .Lfunc_end16
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end10:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZNSt13random_deviceC2Ev,"axG",@progbits,_ZNSt13random_deviceC2Ev,comdat
	.weak	_ZNSt13random_deviceC2Ev        // -- Begin function _ZNSt13random_deviceC2Ev
	.p2align	2
	.type	_ZNSt13random_deviceC2Ev,@function
_ZNSt13random_deviceC2Ev:               // @_ZNSt13random_deviceC2Ev
.Lfunc_begin11:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception11
// %bb.0:
	sub	sp, sp, #64
	.cfi_def_cfa_offset 64
	stp	x29, x30, [sp, #32]             // 16-byte Folded Spill
	str	x19, [sp, #48]                  // 8-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 32
	.cfi_offset w19, -16
	.cfi_offset w30, -24
	.cfi_offset w29, -32
	.cfi_remember_state
	mov	w8, #25956                      // =0x6564
	mov	x9, sp
	mov	w10, #30049                     // =0x7561
	movk	w8, #24934, lsl #16
	movk	w10, #29804, lsl #16
	add	x19, x9, #16
	str	w8, [sp, #16]
	mov	w8, #7                          // =0x7
	stur	w10, [sp, #19]
	stp	x19, x8, [sp]
	strb	wzr, [sp, #23]
.Ltmp632:
	mov	x1, sp
	bl	_ZNSt13random_device7_M_initERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
.Ltmp633:
// %bb.1:
	ldr	x0, [sp]
	cmp	x0, x19
	b.eq	.LBB17_3
// %bb.2:
	bl	_ZdlPv
.LBB17_3:
	.cfi_def_cfa wsp, 64
	ldp	x29, x30, [sp, #32]             // 16-byte Folded Reload
	ldr	x19, [sp, #48]                  // 8-byte Folded Reload
	add	sp, sp, #64
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB17_4:
	.cfi_restore_state
.Ltmp634:
	ldr	x8, [sp]
	cmp	x8, x19
	mov	x19, x0
	b.eq	.LBB17_6
// %bb.5:
	mov	x0, x8
	bl	_ZdlPv
.LBB17_6:
	mov	x0, x19
	bl	_Unwind_Resume
.Lfunc_end17:
	.size	_ZNSt13random_deviceC2Ev, .Lfunc_end17-_ZNSt13random_deviceC2Ev
	.cfi_endproc
	.section	.gcc_except_table._ZNSt13random_deviceC2Ev,"aG",@progbits,_ZNSt13random_deviceC2Ev,comdat
	.p2align	2, 0x0
GCC_except_table17:
.Lexception11:
	.byte	255                             // @LPStart Encoding = omit
	.byte	255                             // @TType Encoding = omit
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end11-.Lcst_begin11
.Lcst_begin11:
	.uleb128 .Ltmp632-.Lfunc_begin11        // >> Call Site 1 <<
	.uleb128 .Ltmp633-.Ltmp632              //   Call between .Ltmp632 and .Ltmp633
	.uleb128 .Ltmp634-.Lfunc_begin11        //     jumps to .Ltmp634
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp633-.Lfunc_begin11        // >> Call Site 2 <<
	.uleb128 .Lfunc_end17-.Ltmp633          //   Call between .Ltmp633 and .Lfunc_end17
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end11:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZNSt23mersenne_twister_engineImLm32ELm624ELm397ELm31ELm2567483615ELm11ELm4294967295ELm7ELm2636928640ELm15ELm4022730752ELm18ELm1812433253EEclEv,"axG",@progbits,_ZNSt23mersenne_twister_engineImLm32ELm624ELm397ELm31ELm2567483615ELm11ELm4294967295ELm7ELm2636928640ELm15ELm4022730752ELm18ELm1812433253EEclEv,comdat
	.weak	_ZNSt23mersenne_twister_engineImLm32ELm624ELm397ELm31ELm2567483615ELm11ELm4294967295ELm7ELm2636928640ELm15ELm4022730752ELm18ELm1812433253EEclEv // -- Begin function _ZNSt23mersenne_twister_engineImLm32ELm624ELm397ELm31ELm2567483615ELm11ELm4294967295ELm7ELm2636928640ELm15ELm4022730752ELm18ELm1812433253EEclEv
	.p2align	2
	.type	_ZNSt23mersenne_twister_engineImLm32ELm624ELm397ELm31ELm2567483615ELm11ELm4294967295ELm7ELm2636928640ELm15ELm4022730752ELm18ELm1812433253EEclEv,@function
_ZNSt23mersenne_twister_engineImLm32ELm624ELm397ELm31ELm2567483615ELm11ELm4294967295ELm7ELm2636928640ELm15ELm4022730752ELm18ELm1812433253EEclEv: // @_ZNSt23mersenne_twister_engineImLm32ELm624ELm397ELm31ELm2567483615ELm11ELm4294967295ELm7ELm2636928640ELm15ELm4022730752ELm18ELm1812433253EEclEv
	.cfi_startproc
// %bb.0:
	ldr	x8, [x0, #4992]
	cmp	x8, #624
	b.lo	.LBB18_6
// %bb.1:
	mov	w11, #45279                     // =0xb0df
	mov	x8, #-2147483648                // =0xffffffff80000000
	mov	w9, #2147483646                 // =0x7ffffffe
	mov	w10, #1                         // =0x1
	movk	w11, #39176, lsl #16
	ld1r	{ v0.2d }, [x0]
	dup	v1.2d, x8
	dup	v2.2d, x9
	dup	v3.2d, x10
	dup	v4.2d, x11
	mov	x8, xzr
.LBB18_2:                               // =>This Inner Loop Header: Depth=1
	add	x9, x0, x8
	mov	v6.16b, v0.16b
	add	x8, x8, #32
	ldur	q5, [x9, #8]
	ldur	q0, [x9, #24]
	add	x10, x9, #3176
	add	x11, x9, #3192
	cmp	x8, #1792
	ext	v6.16b, v6.16b, v5.16b, #8
	ext	v7.16b, v5.16b, v0.16b, #8
	and	v16.16b, v5.16b, v3.16b
	and	v17.16b, v0.16b, v3.16b
	and	v5.16b, v5.16b, v2.16b
	and	v18.16b, v0.16b, v2.16b
	cmeq	v16.2d, v16.2d, #0
	and	v6.16b, v6.16b, v1.16b
	and	v7.16b, v7.16b, v1.16b
	cmeq	v17.2d, v17.2d, #0
	bic	v16.16b, v4.16b, v16.16b
	orr	v5.16b, v5.16b, v6.16b
	orr	v6.16b, v18.16b, v7.16b
	bic	v17.16b, v4.16b, v17.16b
	ldr	q7, [x10]
	ldr	q18, [x11]
	ushr	v5.2d, v5.2d, #1
	eor	v7.16b, v7.16b, v16.16b
	ushr	v6.2d, v6.2d, #1
	eor	v16.16b, v18.16b, v17.16b
	eor	v5.16b, v5.16b, v7.16b
	eor	v6.16b, v6.16b, v16.16b
	stp	q5, q6, [x9]
	b.ne	.LBB18_2
// %bb.3:
	mov	x10, v0.d[1]
	ldr	x11, [x0, #1800]
	ldr	x12, [x0, #1808]
	ldr	x13, [x0, #4968]
	mov	w9, #45279                      // =0xb0df
	ldr	x14, [x0, #4976]
	and	x18, x11, #0x7ffffffe
	and	x16, x11, #0xffffffff80000000
	sbfx	x11, x11, #0, #1
	movk	w9, #39176, lsl #16
	and	x17, x12, #0x7ffffffe
	ldr	x15, [x0, #1816]
	and	x10, x10, #0xffffffff80000000
	orr	x16, x17, x16
	and	x11, x11, x9
	orr	x10, x18, x10
	and	x18, x12, #0xffffffff80000000
	sbfx	x12, x12, #0, #1
	eor	x10, x13, x10, lsr #1
	eor	x14, x14, x16, lsr #1
	ldr	x17, [x0, #4984]
	and	x13, x15, #0x7ffffffe
	dup	v3.2d, x15
	mov	x8, xzr
	eor	x10, x10, x11
	and	x11, x12, x9
	orr	x13, x13, x18
	str	x10, [x0, #1792]
	mov	x10, #-2147483648               // =0xffffffff80000000
	sbfx	x12, x15, #0, #1
	eor	x11, x14, x11
	dup	v0.2d, x10
	mov	w10, #2147483646                // =0x7ffffffe
	mov	w14, #1                         // =0x1
	eor	x13, x17, x13, lsr #1
	dup	v1.2d, x10
	dup	v2.2d, x14
	and	x10, x12, x9
	str	x11, [x0, #1800]
	eor	x10, x13, x10
	str	x10, [x0, #1808]
.LBB18_4:                               // =>This Inner Loop Header: Depth=1
	add	x10, x0, x8
	dup	v7.2d, x9
	add	x8, x8, #16
	ldr	q4, [x10, #1824]
	cmp	x8, #3168
	ext	v3.16b, v3.16b, v4.16b, #8
	and	v5.16b, v4.16b, v2.16b
	and	v6.16b, v4.16b, v1.16b
	cmeq	v5.2d, v5.2d, #0
	and	v3.16b, v3.16b, v0.16b
	bic	v5.16b, v7.16b, v5.16b
	orr	v3.16b, v6.16b, v3.16b
	ldr	q6, [x10]
	add	x10, x10, #1816
	eor	v5.16b, v6.16b, v5.16b
	ushr	v3.2d, v3.2d, #1
	eor	v3.16b, v3.16b, v5.16b
	str	q3, [x10]
	mov	v3.16b, v4.16b
	b.ne	.LBB18_4
// %bb.5:
	ldr	x10, [x0, #4984]
	ldr	x11, [x0]
	mov	x8, xzr
	ldr	x13, [x0, #3168]
	and	x10, x10, #0xffffffff80000000
	and	x12, x11, #0x7ffffffe
	sbfx	x11, x11, #0, #1
	orr	x10, x12, x10
	eor	x10, x13, x10, lsr #1
	and	x9, x11, x9
	eor	x9, x10, x9
	str	x9, [x0, #4984]
.LBB18_6:
	add	x9, x8, #1
	mov	w10, #22144                     // =0x5680
	str	x9, [x0, #4992]
	movk	w10, #40236, lsl #16
	ldr	x8, [x0, x8, lsl #3]
	ubfx	x9, x8, #11, #32
	eor	x8, x9, x8
	lsl	w9, w8, #7
	and	x9, x9, x10
	mov	w10, #-272236544                // =0xefc60000
	eor	x8, x9, x8
	lsl	w9, w8, #15
	and	x9, x9, x10
	eor	x8, x9, x8
	eor	x0, x8, x8, lsr #18
	ret
.Lfunc_end18:
	.size	_ZNSt23mersenne_twister_engineImLm32ELm624ELm397ELm31ELm2567483615ELm11ELm4294967295ELm7ELm2636928640ELm15ELm4022730752ELm18ELm1812433253EEclEv, .Lfunc_end18-_ZNSt23mersenne_twister_engineImLm32ELm624ELm397ELm31ELm2567483615ELm11ELm4294967295ELm7ELm2636928640ELm15ELm4022730752ELm18ELm1812433253EEclEv
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EEclEv,"axG",@progbits,_ZNSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EEclEv,comdat
	.weak	_ZNSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EEclEv // -- Begin function _ZNSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EEclEv
	.p2align	2
	.type	_ZNSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EEclEv,@function
_ZNSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EEclEv: // @_ZNSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EEclEv
	.cfi_startproc
// %bb.0:
	ldr	x9, [x0, #2496]
	cmp	x9, #312
	b.lo	.LBB19_6
// %bb.1:
	mov	x8, #6633                       // =0x19e9
	mov	x9, #-2147483648                // =0xffffffff80000000
	mov	w10, #2147483646                // =0x7ffffffe
	movk	x8, #43366, lsl #16
	mov	w11, #1                         // =0x1
	ld1r	{ v4.2d }, [x0]
	movk	x8, #28506, lsl #32
	dup	v1.2d, x9
	dup	v2.2d, x10
	movk	x8, #46338, lsl #48
	dup	v3.2d, x11
	mov	x9, xzr
	dup	v0.2d, x8
.LBB19_2:                               // =>This Inner Loop Header: Depth=1
	add	x10, x0, x9
	add	x9, x9, #32
	ldur	q5, [x10, #8]
	ldur	q6, [x10, #24]
	cmp	x9, #1248
	ext	v4.16b, v4.16b, v5.16b, #8
	ext	v7.16b, v5.16b, v6.16b, #8
	and	v16.16b, v5.16b, v3.16b
	and	v17.16b, v6.16b, v3.16b
	and	v5.16b, v5.16b, v2.16b
	and	v18.16b, v6.16b, v2.16b
	cmeq	v16.2d, v16.2d, #0
	and	v4.16b, v4.16b, v1.16b
	and	v7.16b, v7.16b, v1.16b
	cmeq	v17.2d, v17.2d, #0
	orr	v4.16b, v5.16b, v4.16b
	bic	v5.16b, v0.16b, v16.16b
	orr	v7.16b, v18.16b, v7.16b
	bic	v17.16b, v0.16b, v17.16b
	ldr	q16, [x10, #1248]
	ldr	q18, [x10, #1264]
	ushr	v4.2d, v4.2d, #1
	eor	v5.16b, v16.16b, v5.16b
	ushr	v7.2d, v7.2d, #1
	eor	v16.16b, v18.16b, v17.16b
	eor	v4.16b, v4.16b, v5.16b
	eor	v5.16b, v7.16b, v16.16b
	stp	q4, q5, [x10]
	mov	v4.16b, v6.16b
	b.ne	.LBB19_2
// %bb.3:
	add	x9, x0, #1248
	mov	x10, #-2147483648               // =0xffffffff80000000
	mov	w11, #2147483646                // =0x7ffffffe
	mov	w12, #1                         // =0x1
	ld1r	{ v1.2d }, [x9]
	dup	v2.2d, x10
	dup	v3.2d, x11
	dup	v4.2d, x12
	mov	x9, xzr
.LBB19_4:                               // =>This Inner Loop Header: Depth=1
	add	x10, x0, x9
	mov	v6.16b, v1.16b
	add	x9, x9, #32
	add	x11, x10, #1256
	add	x12, x10, #1272
	cmp	x9, #1216
	ldr	q5, [x11]
	ldr	q1, [x12]
	ext	v6.16b, v6.16b, v5.16b, #8
	ext	v7.16b, v5.16b, v1.16b, #8
	and	v16.16b, v5.16b, v4.16b
	and	v17.16b, v1.16b, v4.16b
	and	v5.16b, v5.16b, v3.16b
	and	v18.16b, v1.16b, v3.16b
	cmeq	v16.2d, v16.2d, #0
	and	v6.16b, v6.16b, v2.16b
	and	v7.16b, v7.16b, v2.16b
	cmeq	v17.2d, v17.2d, #0
	orr	v5.16b, v5.16b, v6.16b
	bic	v6.16b, v0.16b, v16.16b
	orr	v7.16b, v18.16b, v7.16b
	bic	v16.16b, v0.16b, v17.16b
	ldp	q17, q18, [x10]
	ushr	v5.2d, v5.2d, #1
	ushr	v7.2d, v7.2d, #1
	eor	v6.16b, v17.16b, v6.16b
	eor	v16.16b, v18.16b, v16.16b
	eor	v5.16b, v5.16b, v6.16b
	eor	v6.16b, v7.16b, v16.16b
	str	q5, [x10, #1248]
	str	q6, [x10, #1264]
	b.ne	.LBB19_4
// %bb.5:
	mov	x10, v1.d[1]
	ldr	x11, [x0, #2472]
	ldr	x12, [x0, #2480]
	ldr	x14, [x0, #2488]
	ldr	x13, [x0, #1216]
	mov	x9, xzr
	and	x16, x11, #0xffffffff80000000
	and	x17, x12, #0x7ffffffe
	and	x18, x12, #0xffffffff80000000
	orr	x16, x17, x16
	and	x17, x14, #0x7ffffffe
	ldr	x15, [x0, #1224]
	orr	x17, x17, x18
	and	x18, x11, #0x7ffffffe
	and	x10, x10, #0xffffffff80000000
	orr	x10, x18, x10
	sbfx	x11, x11, #0, #1
	ldr	x18, [x0, #1232]
	eor	x10, x13, x10, lsr #1
	ldr	x13, [x0]
	eor	x15, x15, x16, lsr #1
	and	x11, x11, x8
	eor	x16, x18, x17, lsr #1
	ldr	x17, [x0, #1240]
	eor	x10, x10, x11
	sbfx	x11, x14, #0, #1
	and	x14, x14, #0xffffffff80000000
	str	x10, [x0, #2464]
	and	x10, x13, #0x7ffffffe
	sbfx	x12, x12, #0, #1
	orr	x10, x10, x14
	sbfx	x13, x13, #0, #1
	and	x11, x11, x8
	eor	x10, x17, x10, lsr #1
	and	x12, x12, x8
	eor	x11, x16, x11
	and	x8, x13, x8
	eor	x12, x15, x12
	str	x11, [x0, #2480]
	eor	x8, x10, x8
	str	x12, [x0, #2472]
	str	x8, [x0, #2488]
.LBB19_6:
	add	x8, x9, #1
	str	x8, [x0, #2496]
	ldr	x8, [x0, x9, lsl #3]
	lsr	x9, x8, #29
	and	x9, x9, #0x5555555555555555
	eor	x8, x9, x8
	mov	x9, #3987079168                 // =0xeda60000
	movk	x9, #32767, lsl #32
	movk	x9, #29142, lsl #48
	and	x9, x9, x8, lsl #17
	eor	x8, x9, x8
	mov	x9, #262645840084992            // =0xeee000000000
	movk	x9, #65527, lsl #48
	and	x9, x9, x8, lsl #37
	eor	x8, x9, x8
	eor	x0, x8, x8, lsr #43
	ret
.Lfunc_end19:
	.size	_ZNSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EEclEv, .Lfunc_end19-_ZNSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EEclEv
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt6vectorIiNSt3pmr21polymorphic_allocatorIiEEED2Ev,"axG",@progbits,_ZNSt6vectorIiNSt3pmr21polymorphic_allocatorIiEEED2Ev,comdat
	.weak	_ZNSt6vectorIiNSt3pmr21polymorphic_allocatorIiEEED2Ev // -- Begin function _ZNSt6vectorIiNSt3pmr21polymorphic_allocatorIiEEED2Ev
	.p2align	2
	.type	_ZNSt6vectorIiNSt3pmr21polymorphic_allocatorIiEEED2Ev,@function
_ZNSt6vectorIiNSt3pmr21polymorphic_allocatorIiEEED2Ev: // @_ZNSt6vectorIiNSt3pmr21polymorphic_allocatorIiEEED2Ev
.Lfunc_begin12:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception12
// %bb.0:
	stp	x29, x30, [sp, #-16]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 16
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_remember_state
	ldr	x1, [x0, #8]
	cbz	x1, .LBB20_2
// %bb.1:
	ldr	x8, [x0]
	ldr	x10, [x0, #24]
	ldr	x9, [x8]
	sub	x2, x10, x1
	ldr	x9, [x9, #24]
.Ltmp635:
	mov	x0, x8
	mov	w3, #4                          // =0x4
	blr	x9
.Ltmp636:
.LBB20_2:
	.cfi_def_cfa wsp, 16
	ldp	x29, x30, [sp], #16             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB20_3:
	.cfi_restore_state
.Ltmp637:
	bl	__clang_call_terminate
.Lfunc_end20:
	.size	_ZNSt6vectorIiNSt3pmr21polymorphic_allocatorIiEEED2Ev, .Lfunc_end20-_ZNSt6vectorIiNSt3pmr21polymorphic_allocatorIiEEED2Ev
	.cfi_endproc
	.section	.gcc_except_table._ZNSt6vectorIiNSt3pmr21polymorphic_allocatorIiEEED2Ev,"aG",@progbits,_ZNSt6vectorIiNSt3pmr21polymorphic_allocatorIiEEED2Ev,comdat
	.p2align	2, 0x0
GCC_except_table20:
.Lexception12:
	.byte	255                             // @LPStart Encoding = omit
	.byte	156                             // @TType Encoding = indirect pcrel sdata8
	.uleb128 .Lttbase6-.Lttbaseref6
.Lttbaseref6:
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end12-.Lcst_begin12
.Lcst_begin12:
	.uleb128 .Ltmp635-.Lfunc_begin12        // >> Call Site 1 <<
	.uleb128 .Ltmp636-.Ltmp635              //   Call between .Ltmp635 and .Ltmp636
	.uleb128 .Ltmp637-.Lfunc_begin12        //     jumps to .Ltmp637
	.byte	1                               //   On action: 1
.Lcst_end12:
	.byte	1                               // >> Action Record 1 <<
                                        //   Catch TypeInfo 1
	.byte	0                               //   No further actions
	.p2align	2, 0x0
                                        // >> Catch TypeInfos <<
	.xword	0                               // TypeInfo 1
.Lttbase6:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEmcRKS3_,"axG",@progbits,_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEmcRKS3_,comdat
	.weak	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEmcRKS3_ // -- Begin function _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEmcRKS3_
	.p2align	2
	.type	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEmcRKS3_,@function
_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEmcRKS3_: // @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEmcRKS3_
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
	mov	w21, w2
	mov	x19, x1
	mov	x20, x0
	add	x22, x0, #16
	cmp	x1, #16
	str	x22, [x0]
	b.lo	.LBB21_4
// %bb.1:
	tbnz	x19, #63, .LBB21_10
// %bb.2:
	adds	x0, x19, #1
	b.mi	.LBB21_9
// %bb.3:
	bl	_Znwm
	mov	x22, x0
	str	x19, [x20, #16]
	str	x0, [x20]
	b	.LBB21_7
.LBB21_4:
	cbz	x19, .LBB21_8
// %bb.5:
	cmp	x19, #1
	b.ne	.LBB21_7
// %bb.6:
	strb	w21, [x22]
	b	.LBB21_8
.LBB21_7:
	mov	x0, x22
	mov	w1, w21
	mov	x2, x19
	bl	memset
.LBB21_8:
	str	x19, [x20, #8]
	strb	wzr, [x22, x19]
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
.LBB21_9:
	.cfi_restore_state
	bl	_ZSt17__throw_bad_allocv
.LBB21_10:
	adrp	x0, .L.str.19
	add	x0, x0, :lo12:.L.str.19
	bl	_ZSt20__throw_length_errorPKc
.Lfunc_end21:
	.size	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEmcRKS3_, .Lfunc_end21-_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEmcRKS3_
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt3mapIiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEESt4lessIiENS5_ISt4pairIKiS7_EEEEixEOi,"axG",@progbits,_ZNSt3mapIiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEESt4lessIiENS5_ISt4pairIKiS7_EEEEixEOi,comdat
	.weak	_ZNSt3mapIiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEESt4lessIiENS5_ISt4pairIKiS7_EEEEixEOi // -- Begin function _ZNSt3mapIiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEESt4lessIiENS5_ISt4pairIKiS7_EEEEixEOi
	.p2align	2
	.type	_ZNSt3mapIiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEESt4lessIiENS5_ISt4pairIKiS7_EEEEixEOi,@function
_ZNSt3mapIiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEESt4lessIiENS5_ISt4pairIKiS7_EEEEixEOi: // @_ZNSt3mapIiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEESt4lessIiENS5_ISt4pairIKiS7_EEEEixEOi
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #32
	.cfi_def_cfa_offset 32
	stp	x29, x30, [sp, #16]             // 16-byte Folded Spill
	add	x29, sp, #16
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	ldr	x11, [x0, #24]
	mov	x8, x1
	add	x1, x0, #16
	cbz	x11, .LBB22_5
// %bb.1:
	ldr	w10, [x8]
	mov	w12, #16                        // =0x10
	mov	w13, #24                        // =0x18
	mov	x9, x1
.LBB22_2:                               // =>This Inner Loop Header: Depth=1
	ldr	w14, [x11, #32]
	cmp	w14, w10
	csel	x14, x13, x12, lt
	csel	x9, x9, x11, lt
	ldr	x11, [x11, x14]
	cbnz	x11, .LBB22_2
// %bb.3:
	cmp	x9, x1
	b.eq	.LBB22_5
// %bb.4:
	ldr	w11, [x9, #32]
	mov	x1, x9
	cmp	w10, w11
	b.ge	.LBB22_6
.LBB22_5:
	adrp	x2, _ZSt19piecewise_construct
	add	x2, x2, :lo12:_ZSt19piecewise_construct
	add	x3, sp, #8
	add	x4, sp, #7
	str	x8, [sp, #8]
	bl	_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE22_M_emplace_hint_uniqueIJRKSt21piecewise_construct_tSt5tupleIJOiEESL_IJEEEEESt17_Rb_tree_iteratorISA_ESt23_Rb_tree_const_iteratorISA_EDpOT_
	mov	x9, x0
.LBB22_6:
	add	x0, x9, #40
	.cfi_def_cfa wsp, 32
	ldp	x29, x30, [sp, #16]             // 16-byte Folded Reload
	add	sp, sp, #32
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end22:
	.size	_ZNSt3mapIiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEESt4lessIiENS5_ISt4pairIKiS7_EEEEixEOi, .Lfunc_end22-_ZNSt3mapIiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEESt4lessIiENS5_ISt4pairIKiS7_EEEEixEOi
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt3mapIiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEESt4lessIiENS5_ISt4pairIKiS7_EEEE5eraseERSB_,"axG",@progbits,_ZNSt3mapIiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEESt4lessIiENS5_ISt4pairIKiS7_EEEE5eraseERSB_,comdat
	.weak	_ZNSt3mapIiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEESt4lessIiENS5_ISt4pairIKiS7_EEEE5eraseERSB_ // -- Begin function _ZNSt3mapIiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEESt4lessIiENS5_ISt4pairIKiS7_EEEE5eraseERSB_
	.p2align	2
	.type	_ZNSt3mapIiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEESt4lessIiENS5_ISt4pairIKiS7_EEEE5eraseERSB_,@function
_ZNSt3mapIiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEESt4lessIiENS5_ISt4pairIKiS7_EEEE5eraseERSB_: // @_ZNSt3mapIiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEESt4lessIiENS5_ISt4pairIKiS7_EEEE5eraseERSB_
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
	mov	x8, x1
	ldr	x1, [x0, #24]
	mov	x19, x0
	add	x2, x0, #16
	cbz	x1, .LBB23_6
// %bb.1:
	ldr	w8, [x8]
	b	.LBB23_3
.LBB23_2:                               //   in Loop: Header=BB23_3 Depth=1
	add	x9, x1, #24
	ldr	x1, [x9]
	cbz	x1, .LBB23_6
.LBB23_3:                               // =>This Inner Loop Header: Depth=1
	ldr	w9, [x1, #32]
	cmp	w9, w8
	b.lt	.LBB23_2
// %bb.4:                               //   in Loop: Header=BB23_3 Depth=1
	cmp	w8, w9
	b.ge	.LBB23_8
// %bb.5:                               //   in Loop: Header=BB23_3 Depth=1
	add	x9, x1, #16
	mov	x2, x1
	ldr	x1, [x9]
	cbnz	x1, .LBB23_3
.LBB23_6:
	mov	x1, x2
.LBB23_7:
	ldr	x20, [x19, #48]
	mov	x0, x19
	bl	_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE12_M_erase_auxESt23_Rb_tree_const_iteratorISA_ESI_
	ldr	x8, [x19, #48]
	sub	x0, x20, x8
	.cfi_def_cfa wsp, 32
	ldp	x20, x19, [sp, #16]             // 16-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB23_8:
	.cfi_restore_state
	ldp	x10, x9, [x1, #16]
	cbz	x10, .LBB23_11
// %bb.9:
	mov	w11, #16                        // =0x10
	mov	w12, #24                        // =0x18
.LBB23_10:                              // =>This Inner Loop Header: Depth=1
	ldr	w13, [x10, #32]
	cmp	w13, w8
	csel	x13, x12, x11, lt
	csel	x1, x1, x10, lt
	ldr	x10, [x10, x13]
	cbnz	x10, .LBB23_10
.LBB23_11:
	cbz	x9, .LBB23_7
// %bb.12:
	mov	w10, #24                        // =0x18
	mov	w11, #16                        // =0x10
.LBB23_13:                              // =>This Inner Loop Header: Depth=1
	ldr	w12, [x9, #32]
	cmp	w8, w12
	csel	x12, x11, x10, lt
	csel	x2, x9, x2, lt
	ldr	x9, [x9, x12]
	cbnz	x9, .LBB23_13
	b	.LBB23_7
.Lfunc_end23:
	.size	_ZNSt3mapIiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEESt4lessIiENS5_ISt4pairIKiS7_EEEE5eraseERSB_, .Lfunc_end23-_ZNSt3mapIiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEESt4lessIiENS5_ISt4pairIKiS7_EEEE5eraseERSB_
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt3mapIiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEESt4lessIiENS5_ISt4pairIKiS7_EEEED2Ev,"axG",@progbits,_ZNSt3mapIiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEESt4lessIiENS5_ISt4pairIKiS7_EEEED2Ev,comdat
	.weak	_ZNSt3mapIiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEESt4lessIiENS5_ISt4pairIKiS7_EEEED2Ev // -- Begin function _ZNSt3mapIiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEESt4lessIiENS5_ISt4pairIKiS7_EEEED2Ev
	.p2align	2
	.type	_ZNSt3mapIiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEESt4lessIiENS5_ISt4pairIKiS7_EEEED2Ev,@function
_ZNSt3mapIiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEESt4lessIiENS5_ISt4pairIKiS7_EEEED2Ev: // @_ZNSt3mapIiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEESt4lessIiENS5_ISt4pairIKiS7_EEEED2Ev
.Lfunc_begin13:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception13
// %bb.0:
	stp	x29, x30, [sp, #-16]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 16
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_remember_state
	ldr	x1, [x0, #24]
.Ltmp638:
	bl	_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE8_M_eraseEPSt13_Rb_tree_nodeISA_E
.Ltmp639:
// %bb.1:
	.cfi_def_cfa wsp, 16
	ldp	x29, x30, [sp], #16             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB24_2:
	.cfi_restore_state
.Ltmp640:
	bl	__clang_call_terminate
.Lfunc_end24:
	.size	_ZNSt3mapIiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEESt4lessIiENS5_ISt4pairIKiS7_EEEED2Ev, .Lfunc_end24-_ZNSt3mapIiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEESt4lessIiENS5_ISt4pairIKiS7_EEEED2Ev
	.cfi_endproc
	.section	.gcc_except_table._ZNSt3mapIiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEESt4lessIiENS5_ISt4pairIKiS7_EEEED2Ev,"aG",@progbits,_ZNSt3mapIiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEESt4lessIiENS5_ISt4pairIKiS7_EEEED2Ev,comdat
	.p2align	2, 0x0
GCC_except_table24:
.Lexception13:
	.byte	255                             // @LPStart Encoding = omit
	.byte	156                             // @TType Encoding = indirect pcrel sdata8
	.uleb128 .Lttbase7-.Lttbaseref7
.Lttbaseref7:
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end13-.Lcst_begin13
.Lcst_begin13:
	.uleb128 .Ltmp638-.Lfunc_begin13        // >> Call Site 1 <<
	.uleb128 .Ltmp639-.Ltmp638              //   Call between .Ltmp638 and .Ltmp639
	.uleb128 .Ltmp640-.Lfunc_begin13        //     jumps to .Ltmp640
	.byte	1                               //   On action: 1
.Lcst_end13:
	.byte	1                               // >> Action Record 1 <<
                                        //   Catch TypeInfo 1
	.byte	0                               //   No further actions
	.p2align	2, 0x0
                                        // >> Catch TypeInfos <<
	.xword	0                               // TypeInfo 1
.Lttbase7:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZNSt7__cxx114listIiNSt3pmr21polymorphic_allocatorIiEEE9push_backERKi,"axG",@progbits,_ZNSt7__cxx114listIiNSt3pmr21polymorphic_allocatorIiEEE9push_backERKi,comdat
	.weak	_ZNSt7__cxx114listIiNSt3pmr21polymorphic_allocatorIiEEE9push_backERKi // -- Begin function _ZNSt7__cxx114listIiNSt3pmr21polymorphic_allocatorIiEEE9push_backERKi
	.p2align	2
	.type	_ZNSt7__cxx114listIiNSt3pmr21polymorphic_allocatorIiEEE9push_backERKi,@function
_ZNSt7__cxx114listIiNSt3pmr21polymorphic_allocatorIiEEE9push_backERKi: // @_ZNSt7__cxx114listIiNSt3pmr21polymorphic_allocatorIiEEE9push_backERKi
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
	mov	x19, x0
	ldr	x0, [x0]
	mov	x20, x1
	mov	w1, #24                         // =0x18
	mov	w2, #8                          // =0x8
	ldr	x8, [x0]
	ldr	x8, [x8, #16]
	blr	x8
	ldr	w8, [x20]
	add	x1, x19, #8
	str	w8, [x0, #16]
	bl	_ZNSt8__detail15_List_node_base7_M_hookEPS0_
	ldr	x8, [x19, #24]
	add	x8, x8, #1
	str	x8, [x19, #24]
	.cfi_def_cfa wsp, 32
	ldp	x20, x19, [sp, #16]             // 16-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end25:
	.size	_ZNSt7__cxx114listIiNSt3pmr21polymorphic_allocatorIiEEE9push_backERKi, .Lfunc_end25-_ZNSt7__cxx114listIiNSt3pmr21polymorphic_allocatorIiEEE9push_backERKi
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt7__cxx114listIiNSt3pmr21polymorphic_allocatorIiEEE4sortEv,"axG",@progbits,_ZNSt7__cxx114listIiNSt3pmr21polymorphic_allocatorIiEEE4sortEv,comdat
	.weak	_ZNSt7__cxx114listIiNSt3pmr21polymorphic_allocatorIiEEE4sortEv // -- Begin function _ZNSt7__cxx114listIiNSt3pmr21polymorphic_allocatorIiEEE4sortEv
	.p2align	2
	.type	_ZNSt7__cxx114listIiNSt3pmr21polymorphic_allocatorIiEEE4sortEv,@function
_ZNSt7__cxx114listIiNSt3pmr21polymorphic_allocatorIiEEE4sortEv: // @_ZNSt7__cxx114listIiNSt3pmr21polymorphic_allocatorIiEEE4sortEv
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
	sub	sp, sp, #1056
	mov	x19, x0
	ldr	x1, [x19, #8]!
	cmp	x1, x19
	b.eq	.LBB26_24
// %bb.1:
	ldr	x8, [x1]
	cmp	x8, x19
	b.eq	.LBB26_24
// %bb.2:
	sub	x9, x29, #24
	mov	x8, xzr
	stp	x9, x9, [x29, #-24]
	add	x9, sp, #8
.LBB26_3:                               // =>This Inner Loop Header: Depth=1
	add	x10, x9, x8
	add	x8, x8, #32
	fmov	d0, x10
	add	x11, x10, #16
	cmp	x8, #1024
	mov	v0.d[1], x11
	mov	v1.16b, v0.16b
	st2	{ v0.2d, v1.2d }, [x10]
	b.ne	.LBB26_3
// %bb.4:
	mov	x24, xzr
	sub	x26, x29, #24
	b	.LBB26_8
.LBB26_5:                               //   in Loop: Header=BB26_8 Depth=1
	mov	w22, #16                        // =0x10
.LBB26_6:                               //   in Loop: Header=BB26_8 Depth=1
	sub	x0, x29, #24
	mov	x1, x21
	bl	_ZNSt8__detail15_List_node_base4swapERS0_S1_
.LBB26_7:                               //   in Loop: Header=BB26_8 Depth=1
	ldr	x1, [x19]
	add	x24, x24, x22
	cmp	x1, x19
	b.eq	.LBB26_22
.LBB26_8:                               // =>This Loop Header: Depth=1
                                        //     Child Loop BB26_11 Depth 2
                                        //       Child Loop BB26_14 Depth 3
	ldr	x2, [x1]
	add	x21, sp, #8
	sub	x0, x29, #24
	add	x20, x21, x24
	bl	_ZNSt8__detail15_List_node_base11_M_transferEPS0_S1_
	cmp	x24, #0
	cset	w25, eq
	cbz	x24, .LBB26_5
// %bb.9:                               //   in Loop: Header=BB26_8 Depth=1
	add	x8, sp, #8
	b	.LBB26_11
.LBB26_10:                              //   in Loop: Header=BB26_11 Depth=2
	sub	x0, x29, #24
	mov	x1, x21
	bl	_ZNSt8__detail15_List_node_base4swapERS0_S1_
	add	x8, x21, #16
	cmp	x8, x20
	b.eq	.LBB26_21
.LBB26_11:                              //   Parent Loop BB26_8 Depth=1
                                        // =>  This Loop Header: Depth=2
                                        //       Child Loop BB26_14 Depth 3
	ldr	x28, [x8]
	mov	x21, x8
	cmp	x28, x8
	cset	w27, ne
	b.eq	.LBB26_20
// %bb.12:                              //   in Loop: Header=BB26_11 Depth=2
	ldur	x1, [x29, #-24]
	cmp	x1, x26
	b.eq	.LBB26_10
// %bb.13:                              //   in Loop: Header=BB26_11 Depth=2
	mov	x22, x28
.LBB26_14:                              //   Parent Loop BB26_8 Depth=1
                                        //     Parent Loop BB26_11 Depth=2
                                        // =>    This Inner Loop Header: Depth=3
	ldr	w8, [x1, #16]
	ldr	w9, [x22, #16]
	cmp	w8, w9
	b.ge	.LBB26_16
// %bb.15:                              //   in Loop: Header=BB26_14 Depth=3
	ldr	x23, [x1]
	mov	x0, x22
	mov	x2, x23
	bl	_ZNSt8__detail15_List_node_base11_M_transferEPS0_S1_
	mov	x1, x23
	cmp	x1, x26
	b.ne	.LBB26_17
	b	.LBB26_18
.LBB26_16:                              //   in Loop: Header=BB26_14 Depth=3
	ldr	x22, [x22]
	cmp	x1, x26
	b.eq	.LBB26_18
.LBB26_17:                              //   in Loop: Header=BB26_14 Depth=3
	cmp	x22, x21
	b.ne	.LBB26_14
.LBB26_18:                              //   in Loop: Header=BB26_11 Depth=2
	cmp	x1, x26
	b.eq	.LBB26_10
// %bb.19:                              //   in Loop: Header=BB26_11 Depth=2
	sub	x2, x29, #24
	mov	x0, x21
	bl	_ZNSt8__detail15_List_node_base11_M_transferEPS0_S1_
	b	.LBB26_10
.LBB26_20:                              //   in Loop: Header=BB26_8 Depth=1
	mov	x22, xzr
	b	.LBB26_6
.LBB26_21:                              //   in Loop: Header=BB26_8 Depth=1
	cmp	x28, x21
	sub	x0, x29, #24
	mov	x1, x20
	cset	w21, ne
	bl	_ZNSt8__detail15_List_node_base4swapERS0_S1_
	ubfiz	x22, x21, #4, #32
	mov	w25, w27
	b	.LBB26_7
.LBB26_22:
	cmp	x24, #16
	b.ne	.LBB26_25
.LBB26_23:
	add	x8, x20, w25, uxtw #4
	mov	x1, x19
	sub	x0, x8, #16
	bl	_ZNSt8__detail15_List_node_base4swapERS0_S1_
.LBB26_24:
	add	sp, sp, #1056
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
.LBB26_25:
	.cfi_restore_state
	add	x21, sp, #8
	add	x26, x21, x24
	add	x8, x21, #16
	b	.LBB26_27
.LBB26_26:                              //   in Loop: Header=BB26_27 Depth=1
	add	x8, x22, #16
	mov	x21, x22
	cmp	x8, x26
	b.eq	.LBB26_23
.LBB26_27:                              // =>This Loop Header: Depth=1
                                        //     Child Loop BB26_29 Depth 2
	ldr	x1, [x21]
	ldr	x23, [x21, #16]
	mov	x22, x8
	cmp	x1, x21
	cset	w8, ne
	cmp	x23, x22
	b.eq	.LBB26_34
// %bb.28:                              //   in Loop: Header=BB26_27 Depth=1
	cmp	x1, x21
	b.eq	.LBB26_34
.LBB26_29:                              //   Parent Loop BB26_27 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	ldr	w8, [x1, #16]
	ldr	w9, [x23, #16]
	cmp	w8, w9
	b.ge	.LBB26_31
// %bb.30:                              //   in Loop: Header=BB26_29 Depth=2
	ldr	x24, [x1]
	mov	x0, x23
	mov	x2, x24
	bl	_ZNSt8__detail15_List_node_base11_M_transferEPS0_S1_
	mov	x1, x24
	b	.LBB26_32
.LBB26_31:                              //   in Loop: Header=BB26_29 Depth=2
	ldr	x23, [x23]
.LBB26_32:                              //   in Loop: Header=BB26_29 Depth=2
	cmp	x1, x21
	cset	w8, ne
	b.eq	.LBB26_34
// %bb.33:                              //   in Loop: Header=BB26_29 Depth=2
	cmp	x23, x22
	b.ne	.LBB26_29
.LBB26_34:                              //   in Loop: Header=BB26_27 Depth=1
	cbz	w8, .LBB26_26
// %bb.35:                              //   in Loop: Header=BB26_27 Depth=1
	mov	x0, x22
	mov	x2, x21
	bl	_ZNSt8__detail15_List_node_base11_M_transferEPS0_S1_
	b	.LBB26_26
.Lfunc_end26:
	.size	_ZNSt7__cxx114listIiNSt3pmr21polymorphic_allocatorIiEEE4sortEv, .Lfunc_end26-_ZNSt7__cxx114listIiNSt3pmr21polymorphic_allocatorIiEEE4sortEv
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt7__cxx1110_List_baseIiNSt3pmr21polymorphic_allocatorIiEEED2Ev,"axG",@progbits,_ZNSt7__cxx1110_List_baseIiNSt3pmr21polymorphic_allocatorIiEEED2Ev,comdat
	.weak	_ZNSt7__cxx1110_List_baseIiNSt3pmr21polymorphic_allocatorIiEEED2Ev // -- Begin function _ZNSt7__cxx1110_List_baseIiNSt3pmr21polymorphic_allocatorIiEEED2Ev
	.p2align	2
	.type	_ZNSt7__cxx1110_List_baseIiNSt3pmr21polymorphic_allocatorIiEEED2Ev,@function
_ZNSt7__cxx1110_List_baseIiNSt3pmr21polymorphic_allocatorIiEEED2Ev: // @_ZNSt7__cxx1110_List_baseIiNSt3pmr21polymorphic_allocatorIiEEED2Ev
.Lfunc_begin14:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception14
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
	mov	x20, x0
	mov	x19, x0
	ldr	x1, [x20, #8]!
.LBB27_1:                               // =>This Inner Loop Header: Depth=1
	cmp	x1, x20
	b.eq	.LBB27_3
// %bb.2:                               //   in Loop: Header=BB27_1 Depth=1
	ldr	x0, [x19]
	ldr	x21, [x1]
	ldr	x8, [x0]
	ldr	x8, [x8, #24]
.Ltmp641:
	mov	w2, #24                         // =0x18
	mov	w3, #8                          // =0x8
	blr	x8
.Ltmp642:
	mov	x1, x21
	b	.LBB27_1
.LBB27_3:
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
.LBB27_4:
	.cfi_restore_state
.Ltmp643:
	bl	__clang_call_terminate
.Lfunc_end27:
	.size	_ZNSt7__cxx1110_List_baseIiNSt3pmr21polymorphic_allocatorIiEEED2Ev, .Lfunc_end27-_ZNSt7__cxx1110_List_baseIiNSt3pmr21polymorphic_allocatorIiEEED2Ev
	.cfi_endproc
	.section	.gcc_except_table._ZNSt7__cxx1110_List_baseIiNSt3pmr21polymorphic_allocatorIiEEED2Ev,"aG",@progbits,_ZNSt7__cxx1110_List_baseIiNSt3pmr21polymorphic_allocatorIiEEED2Ev,comdat
	.p2align	2, 0x0
GCC_except_table27:
.Lexception14:
	.byte	255                             // @LPStart Encoding = omit
	.byte	156                             // @TType Encoding = indirect pcrel sdata8
	.uleb128 .Lttbase8-.Lttbaseref8
.Lttbaseref8:
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end14-.Lcst_begin14
.Lcst_begin14:
	.uleb128 .Ltmp641-.Lfunc_begin14        // >> Call Site 1 <<
	.uleb128 .Ltmp642-.Ltmp641              //   Call between .Ltmp641 and .Ltmp642
	.uleb128 .Ltmp643-.Lfunc_begin14        //     jumps to .Ltmp643
	.byte	1                               //   On action: 1
.Lcst_end14:
	.byte	1                               // >> Action Record 1 <<
                                        //   Catch TypeInfo 1
	.byte	0                               //   No further actions
	.p2align	2, 0x0
                                        // >> Catch TypeInfos <<
	.xword	0                               // TypeInfo 1
.Lttbase8:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZNSt6gsliceC2EmRKSt8valarrayImES3_,"axG",@progbits,_ZNSt6gsliceC2EmRKSt8valarrayImES3_,comdat
	.weak	_ZNSt6gsliceC2EmRKSt8valarrayImES3_ // -- Begin function _ZNSt6gsliceC2EmRKSt8valarrayImES3_
	.p2align	2
	.type	_ZNSt6gsliceC2EmRKSt8valarrayImES3_,@function
_ZNSt6gsliceC2EmRKSt8valarrayImES3_:    // @_ZNSt6gsliceC2EmRKSt8valarrayImES3_
.Lfunc_begin15:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception15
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
	mov	x19, x0
	mov	w0, #64                         // =0x40
	mov	x21, x3
	mov	x22, x2
	mov	x23, x1
	bl	_Znwm
	mov	x20, x0
.Ltmp644:
	mov	x1, x23
	mov	x2, x22
	mov	x3, x21
	bl	_ZNSt6gslice8_IndexerC1EmRKSt8valarrayImES4_
.Ltmp645:
// %bb.1:
	str	x20, [x19]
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
.LBB28_2:
	.cfi_restore_state
.Ltmp646:
	mov	x19, x0
	mov	x0, x20
	bl	_ZdlPv
	mov	x0, x19
	bl	_Unwind_Resume
.Lfunc_end28:
	.size	_ZNSt6gsliceC2EmRKSt8valarrayImES3_, .Lfunc_end28-_ZNSt6gsliceC2EmRKSt8valarrayImES3_
	.cfi_endproc
	.section	.gcc_except_table._ZNSt6gsliceC2EmRKSt8valarrayImES3_,"aG",@progbits,_ZNSt6gsliceC2EmRKSt8valarrayImES3_,comdat
	.p2align	2, 0x0
GCC_except_table28:
.Lexception15:
	.byte	255                             // @LPStart Encoding = omit
	.byte	255                             // @TType Encoding = omit
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end15-.Lcst_begin15
.Lcst_begin15:
	.uleb128 .Lfunc_begin15-.Lfunc_begin15  // >> Call Site 1 <<
	.uleb128 .Ltmp644-.Lfunc_begin15        //   Call between .Lfunc_begin15 and .Ltmp644
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp644-.Lfunc_begin15        // >> Call Site 2 <<
	.uleb128 .Ltmp645-.Ltmp644              //   Call between .Ltmp644 and .Ltmp645
	.uleb128 .Ltmp646-.Lfunc_begin15        //     jumps to .Ltmp646
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp645-.Lfunc_begin15        // >> Call Site 3 <<
	.uleb128 .Lfunc_end28-.Ltmp645          //   Call between .Ltmp645 and .Lfunc_end28
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end15:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZNSt8valarrayIiEC2ERKSt12gslice_arrayIiE,"axG",@progbits,_ZNSt8valarrayIiEC2ERKSt12gslice_arrayIiE,comdat
	.weak	_ZNSt8valarrayIiEC2ERKSt12gslice_arrayIiE // -- Begin function _ZNSt8valarrayIiEC2ERKSt12gslice_arrayIiE
	.p2align	2
	.type	_ZNSt8valarrayIiEC2ERKSt12gslice_arrayIiE,@function
_ZNSt8valarrayIiEC2ERKSt12gslice_arrayIiE: // @_ZNSt8valarrayIiEC2ERKSt12gslice_arrayIiE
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
	ldr	x8, [x1, #8]
	mov	x20, x0
	mov	x19, x1
	ldr	x8, [x8]
	lsl	x0, x8, #2
	str	x8, [x20]
	bl	_Znwm
	ldr	x12, [x20]
	str	x0, [x20, #8]
	cbz	x12, .LBB29_7
// %bb.1:
	ldp	x8, x9, [x19]
	cmp	x12, #1
	ldr	x14, [x9, #8]
	b.ne	.LBB29_3
// %bb.2:
	mov	x9, x12
	mov	x10, x0
	mov	x11, x14
	b	.LBB29_6
.LBB29_3:
	and	x13, x12, #0xfffffffffffffffe
	and	x9, x12, #0x1
	add	x15, x0, #4
	add	x10, x0, x13, lsl #2
	add	x11, x14, x13, lsl #3
	add	x14, x14, #8
	mov	x16, x13
.LBB29_4:                               // =>This Inner Loop Header: Depth=1
	ldp	x17, x18, [x14, #-8]
	subs	x16, x16, #2
	add	x14, x14, #16
	ldr	w17, [x8, x17, lsl #2]
	ldr	w18, [x8, x18, lsl #2]
	stp	w17, w18, [x15, #-4]
	add	x15, x15, #8
	b.ne	.LBB29_4
// %bb.5:
	cmp	x12, x13
	b.eq	.LBB29_7
.LBB29_6:                               // =>This Inner Loop Header: Depth=1
	ldr	x12, [x11], #8
	subs	x9, x9, #1
	ldr	w12, [x8, x12, lsl #2]
	str	w12, [x10], #4
	b.ne	.LBB29_6
.LBB29_7:
	.cfi_def_cfa wsp, 32
	ldp	x20, x19, [sp, #16]             // 16-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end29:
	.size	_ZNSt8valarrayIiEC2ERKSt12gslice_arrayIiE, .Lfunc_end29-_ZNSt8valarrayIiEC2ERKSt12gslice_arrayIiE
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt6gsliceD2Ev,"axG",@progbits,_ZNSt6gsliceD2Ev,comdat
	.weak	_ZNSt6gsliceD2Ev                // -- Begin function _ZNSt6gsliceD2Ev
	.p2align	2
	.type	_ZNSt6gsliceD2Ev,@function
_ZNSt6gsliceD2Ev:                       // @_ZNSt6gsliceD2Ev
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
	ldr	x19, [x0]
	cbz	x19, .LBB30_2
// %bb.1:
	ldr	x8, [x19]
	subs	x8, x8, #1
	str	x8, [x19]
	b.eq	.LBB30_3
.LBB30_2:
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB30_3:
	.cfi_restore_state
	ldr	x0, [x19, #56]
	bl	_ZdlPv
	ldr	x0, [x19, #40]
	bl	_ZdlPv
	ldr	x0, [x19, #24]
	bl	_ZdlPv
	mov	x0, x19
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	b	_ZdlPv
.Lfunc_end30:
	.size	_ZNSt6gsliceD2Ev, .Lfunc_end30-_ZNSt6gsliceD2Ev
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
	tbz	w0, #0, .LBB31_2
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
.LBB31_2:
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
.Lfunc_end31:
	.size	_ZSteqRKSt10error_codeRKSt15error_condition, .Lfunc_end31-_ZSteqRKSt10error_codeRKSt15error_condition
	.cfi_endproc
                                        // -- End function
	.text
	.p2align	2                               // -- Begin function _ZNSt6threadC2IZ4mainE3$_5JEvEEOT_DpOT0_
	.type	_ZNSt6threadC2IZ4mainE3$_5JEvEEOT_DpOT0_,@function
_ZNSt6threadC2IZ4mainE3$_5JEvEEOT_DpOT0_: // @"_ZNSt6threadC2IZ4mainE3$_5JEvEEOT_DpOT0_"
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
	str	xzr, [x0]
	mov	w0, #16                         // =0x10
	bl	_Znwm
	adrp	x8, _ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_5EEEEEE+16
	add	x8, x8, :lo12:_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_5EEEEEE+16
	str	x0, [x29, #24]
	str	x8, [x0]
.Ltmp647:
	adrp	x2, _ZNSt6thread24_M_thread_deps_never_runEv
	add	x2, x2, :lo12:_ZNSt6thread24_M_thread_deps_never_runEv
	add	x1, x29, #24
	mov	x0, x19
	bl	_ZNSt6thread15_M_start_threadESt10unique_ptrINS_6_StateESt14default_deleteIS1_EEPFvvE
.Ltmp648:
// %bb.1:
	ldr	x0, [x29, #24]
	cbz	x0, .LBB32_3
// %bb.2:
	ldr	x8, [x0]
	ldr	x8, [x8, #8]
	blr	x8
.LBB32_3:
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB32_4:
	.cfi_restore_state
.Ltmp649:
	ldr	x8, [x29, #24]
	mov	x19, x0
	cbz	x8, .LBB32_6
// %bb.5:
	ldr	x9, [x8]
	mov	x0, x8
	ldr	x9, [x9, #8]
	blr	x9
.LBB32_6:
	mov	x0, x19
	bl	_Unwind_Resume
.Lfunc_end32:
	.size	_ZNSt6threadC2IZ4mainE3$_5JEvEEOT_DpOT0_, .Lfunc_end32-_ZNSt6threadC2IZ4mainE3$_5JEvEEOT_DpOT0_
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table32:
.Lexception16:
	.byte	255                             // @LPStart Encoding = omit
	.byte	255                             // @TType Encoding = omit
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end16-.Lcst_begin16
.Lcst_begin16:
	.uleb128 .Lfunc_begin16-.Lfunc_begin16  // >> Call Site 1 <<
	.uleb128 .Ltmp647-.Lfunc_begin16        //   Call between .Lfunc_begin16 and .Ltmp647
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp647-.Lfunc_begin16        // >> Call Site 2 <<
	.uleb128 .Ltmp648-.Ltmp647              //   Call between .Ltmp647 and .Ltmp648
	.uleb128 .Ltmp649-.Lfunc_begin16        //     jumps to .Ltmp649
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp648-.Lfunc_begin16        // >> Call Site 3 <<
	.uleb128 .Lfunc_end32-.Ltmp648          //   Call between .Ltmp648 and .Lfunc_end32
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end16:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZSt12atomic_storeIiEvPSt10shared_ptrIT_ES2_,"axG",@progbits,_ZSt12atomic_storeIiEvPSt10shared_ptrIT_ES2_,comdat
	.weak	_ZSt12atomic_storeIiEvPSt10shared_ptrIT_ES2_ // -- Begin function _ZSt12atomic_storeIiEvPSt10shared_ptrIT_ES2_
	.p2align	2
	.type	_ZSt12atomic_storeIiEvPSt10shared_ptrIT_ES2_,@function
_ZSt12atomic_storeIiEvPSt10shared_ptrIT_ES2_: // @_ZSt12atomic_storeIiEvPSt10shared_ptrIT_ES2_
	.cfi_startproc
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
	mov	x20, x0
	ldr	q0, [x1]
	stp	xzr, xzr, [x1]
	sub	x0, x29, #2
	mov	x1, x20
	str	q0, [sp]                        // 16-byte Folded Spill
	bl	_ZNSt10_Sp_lockerC1EPKv
	ldr	q0, [sp]                        // 16-byte Folded Reload
	ldr	x19, [x20, #8]
	sub	x0, x29, #2
	str	q0, [x20]
	bl	_ZNSt10_Sp_lockerD1Ev
	cbz	x19, .LBB33_5
// %bb.1:
	add	x8, x19, #8
	ldar	x0, [x8]
	mov	x8, #4294967297                 // =0x100000001
	cmp	x0, x8
	b.ne	.LBB33_3
// %bb.2:
	ldr	x8, [x19]
	str	xzr, [x19, #8]
	mov	x0, x19
	ldr	x8, [x8, #16]
	blr	x8
	ldr	x8, [x19]
	mov	x0, x19
	ldr	x8, [x8, #24]
	blr	x8
	b	.LBB33_5
.LBB33_3:
	adrp	x8, __libc_single_threaded
	ldrb	w8, [x8, :lo12:__libc_single_threaded]
	cbz	w8, .LBB33_6
// %bb.4:
	sub	w8, w0, #1
	str	w8, [x19, #8]
	cmp	w0, #1
	b.eq	.LBB33_7
.LBB33_5:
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
.LBB33_6:
	.cfi_restore_state
	add	x1, x19, #8
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_acq_rel
                                        // kill: def $w0 killed $w0 def $x0
	cmp	w0, #1
	b.ne	.LBB33_5
.LBB33_7:
	mov	x0, x19
	bl	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE24_M_release_last_use_coldEv
	b	.LBB33_5
.Lfunc_end33:
	.size	_ZSt12atomic_storeIiEvPSt10shared_ptrIT_ES2_, .Lfunc_end33-_ZSt12atomic_storeIiEvPSt10shared_ptrIT_ES2_
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt12__shared_ptrIiLN9__gnu_cxx12_Lock_policyE2EED2Ev,"axG",@progbits,_ZNSt12__shared_ptrIiLN9__gnu_cxx12_Lock_policyE2EED2Ev,comdat
	.weak	_ZNSt12__shared_ptrIiLN9__gnu_cxx12_Lock_policyE2EED2Ev // -- Begin function _ZNSt12__shared_ptrIiLN9__gnu_cxx12_Lock_policyE2EED2Ev
	.p2align	2
	.type	_ZNSt12__shared_ptrIiLN9__gnu_cxx12_Lock_policyE2EED2Ev,@function
_ZNSt12__shared_ptrIiLN9__gnu_cxx12_Lock_policyE2EED2Ev: // @_ZNSt12__shared_ptrIiLN9__gnu_cxx12_Lock_policyE2EED2Ev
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
	cbz	x19, .LBB34_5
// %bb.1:
	add	x8, x19, #8
	ldar	x0, [x8]
	mov	x8, #4294967297                 // =0x100000001
	cmp	x0, x8
	b.ne	.LBB34_3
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
.LBB34_3:
	.cfi_restore_state
	.cfi_remember_state
	adrp	x8, __libc_single_threaded
	ldrb	w8, [x8, :lo12:__libc_single_threaded]
	cbz	w8, .LBB34_6
// %bb.4:
	sub	w8, w0, #1
	str	w8, [x19, #8]
	cmp	w0, #1
	b.eq	.LBB34_7
.LBB34_5:
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB34_6:
	.cfi_restore_state
	add	x1, x19, #8
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_acq_rel
                                        // kill: def $w0 killed $w0 def $x0
	cmp	w0, #1
	b.ne	.LBB34_5
.LBB34_7:
	mov	x0, x19
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	b	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE24_M_release_last_use_coldEv
.Lfunc_end34:
	.size	_ZNSt12__shared_ptrIiLN9__gnu_cxx12_Lock_policyE2EED2Ev, .Lfunc_end34-_ZNSt12__shared_ptrIiLN9__gnu_cxx12_Lock_policyE2EED2Ev
	.cfi_endproc
                                        // -- End function
	.section	.text._ZSt11atomic_loadIiESt10shared_ptrIT_EPKS2_,"axG",@progbits,_ZSt11atomic_loadIiESt10shared_ptrIT_EPKS2_,comdat
	.weak	_ZSt11atomic_loadIiESt10shared_ptrIT_EPKS2_ // -- Begin function _ZSt11atomic_loadIiESt10shared_ptrIT_EPKS2_
	.p2align	2
	.type	_ZSt11atomic_loadIiESt10shared_ptrIT_EPKS2_,@function
_ZSt11atomic_loadIiESt10shared_ptrIT_EPKS2_: // @_ZSt11atomic_loadIiESt10shared_ptrIT_EPKS2_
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
	mov	x19, x0
	sub	x0, x29, #2
	mov	x20, x8
	mov	x1, x19
	bl	_ZNSt10_Sp_lockerC1EPKv
	ldp	x9, x8, [x19]
	stp	x9, x8, [x20]
	cbz	x8, .LBB35_4
// %bb.1:
	adrp	x9, __libc_single_threaded
	ldrb	w9, [x9, :lo12:__libc_single_threaded]
	cbz	w9, .LBB35_3
// %bb.2:
	ldr	w9, [x8, #8]
	add	w9, w9, #1
	str	w9, [x8, #8]
	b	.LBB35_4
.LBB35_3:
	add	x1, x8, #8
	mov	w0, #1                          // =0x1
	bl	__aarch64_ldadd4_acq_rel
.LBB35_4:
	sub	x0, x29, #2
	bl	_ZNSt10_Sp_lockerD1Ev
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
.Lfunc_end35:
	.size	_ZSt11atomic_loadIiESt10shared_ptrIT_EPKS2_, .Lfunc_end35-_ZSt11atomic_loadIiESt10shared_ptrIT_EPKS2_
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNKSt6atomicISt10shared_ptrIiEE4loadESt12memory_order,"axG",@progbits,_ZNKSt6atomicISt10shared_ptrIiEE4loadESt12memory_order,comdat
	.weak	_ZNKSt6atomicISt10shared_ptrIiEE4loadESt12memory_order // -- Begin function _ZNKSt6atomicISt10shared_ptrIiEE4loadESt12memory_order
	.p2align	2
	.type	_ZNKSt6atomicISt10shared_ptrIiEE4loadESt12memory_order,@function
_ZNKSt6atomicISt10shared_ptrIiEE4loadESt12memory_order: // @_ZNKSt6atomicISt10shared_ptrIiEE4loadESt12memory_order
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
	stp	xzr, xzr, [x8]
	mov	x19, x0
	mov	x20, x8
	ldr	x21, [x0, #8]
	mov	w22, w1
	tbz	w21, #0, .LBB36_3
.LBB36_1:                               // =>This Inner Loop Header: Depth=1
	bl	sched_yield
	ldr	x21, [x19, #8]
	tbnz	w21, #0, .LBB36_1
	b	.LBB36_3
.LBB36_2:                               //   in Loop: Header=BB36_3 Depth=1
	bl	sched_yield
	and	x21, x23, #0xfffffffffffffffe
.LBB36_3:                               // =>This Inner Loop Header: Depth=1
	orr	x1, x21, #0x1
	add	x2, x19, #8
	mov	x0, x21
	cmp	w22, #5
	b.ne	.LBB36_5
// %bb.4:                               //   in Loop: Header=BB36_3 Depth=1
	bl	__aarch64_cas8_acq_rel
	b	.LBB36_6
.LBB36_5:                               //   in Loop: Header=BB36_3 Depth=1
	bl	__aarch64_cas8_acq
.LBB36_6:                               //   in Loop: Header=BB36_3 Depth=1
	mov	x23, x0
	cmp	x0, x21
	b.ne	.LBB36_2
// %bb.7:
	ldr	x8, [x19]
	str	x8, [x20]
	cbz	x21, .LBB36_11
// %bb.8:
	adrp	x8, __libc_single_threaded
	ldrb	w8, [x8, :lo12:__libc_single_threaded]
	cbz	w8, .LBB36_10
// %bb.9:
	ldr	w8, [x21, #8]
	add	w8, w8, #1
	str	w8, [x21, #8]
	b	.LBB36_11
.LBB36_10:
	add	x1, x21, #8
	mov	w0, #1                          // =0x1
	bl	__aarch64_ldadd4_acq_rel
.LBB36_11:
	add	x1, x19, #8
	mov	x0, #-1                         // =0xffffffffffffffff
	str	x21, [x20, #8]
	bl	__aarch64_ldadd8_relax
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
.Lfunc_end36:
	.size	_ZNKSt6atomicISt10shared_ptrIiEE4loadESt12memory_order, .Lfunc_end36-_ZNKSt6atomicISt10shared_ptrIiEE4loadESt12memory_order
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt10shared_ptrIiEC2IivEERKSt8weak_ptrIT_E,"axG",@progbits,_ZNSt10shared_ptrIiEC2IivEERKSt8weak_ptrIT_E,comdat
	.weak	_ZNSt10shared_ptrIiEC2IivEERKSt8weak_ptrIT_E // -- Begin function _ZNSt10shared_ptrIiEC2IivEERKSt8weak_ptrIT_E
	.p2align	2
	.type	_ZNSt10shared_ptrIiEC2IivEERKSt8weak_ptrIT_E,@function
_ZNSt10shared_ptrIiEC2IivEERKSt8weak_ptrIT_E: // @_ZNSt10shared_ptrIiEC2IivEERKSt8weak_ptrIT_E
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
	ldr	x22, [x1, #8]
	str	x22, [x0, #8]
	cbz	x22, .LBB37_5
// %bb.1:
	ldr	w21, [x22, #8]
	mov	x19, x1
	mov	x20, x0
.LBB37_2:                               // =>This Inner Loop Header: Depth=1
	cbz	w21, .LBB37_5
// %bb.3:                               //   in Loop: Header=BB37_2 Depth=1
	add	w1, w21, #1
	add	x2, x22, #8
	mov	w0, w21
	bl	__aarch64_cas4_acq_rel
	cmp	w0, w21
	mov	w21, w0
	b.ne	.LBB37_2
// %bb.4:
	ldr	x8, [x19]
	str	x8, [x20]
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
.LBB37_5:
	.cfi_restore_state
	mov	w0, #8                          // =0x8
	bl	__cxa_allocate_exception
	adrp	x8, _ZTVSt12bad_weak_ptr+16
	add	x8, x8, :lo12:_ZTVSt12bad_weak_ptr+16
	adrp	x1, _ZTISt12bad_weak_ptr
	add	x1, x1, :lo12:_ZTISt12bad_weak_ptr
	adrp	x2, _ZNSt12bad_weak_ptrD1Ev
	add	x2, x2, :lo12:_ZNSt12bad_weak_ptrD1Ev
	str	x8, [x0]
	bl	__cxa_throw
.Lfunc_end37:
	.size	_ZNSt10shared_ptrIiEC2IivEERKSt8weak_ptrIT_E, .Lfunc_end37-_ZNSt10shared_ptrIiEC2IivEERKSt8weak_ptrIT_E
	.cfi_endproc
                                        // -- End function
	.section	.text._ZSt8any_castINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEET_RSt3any,"axG",@progbits,_ZSt8any_castINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEET_RSt3any,comdat
	.weak	_ZSt8any_castINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEET_RSt3any // -- Begin function _ZSt8any_castINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEET_RSt3any
	.p2align	2
	.type	_ZSt8any_castINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEET_RSt3any,@function
_ZSt8any_castINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEET_RSt3any: // @_ZSt8any_castINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEET_RSt3any
.Lfunc_begin17:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception17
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
	ldr	x9, [x0]
	adrp	x10, _ZNSt3any17_Manager_externalINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE9_S_manageENS_3_OpEPKS_PNS_4_ArgE
	add	x10, x10, :lo12:_ZNSt3any17_Manager_externalINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE9_S_manageENS_3_OpEPKS_PNS_4_ArgE
	mov	x20, x0
	mov	x19, x8
	cmp	x9, x10
	b.eq	.LBB38_8
// %bb.1:
	cbz	x9, .LBB38_4
// %bb.2:
.Ltmp650:
	add	x2, sp, #8
	mov	w0, #1                          // =0x1
	mov	x1, x20
	blr	x9
.Ltmp651:
// %bb.3:
	ldr	x8, [sp, #8]
	b	.LBB38_5
.LBB38_4:
	adrp	x8, _ZTIv
	add	x8, x8, :lo12:_ZTIv
.LBB38_5:
	ldr	x0, [x8, #8]
	adrp	x8, _ZTSNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
	add	x8, x8, :lo12:_ZTSNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
	cmp	x0, x8
	b.eq	.LBB38_8
// %bb.6:
	ldrb	w8, [x0]
	cmp	w8, #42
	b.eq	.LBB38_19
// %bb.7:
	adrp	x1, _ZTSNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
	add	x1, x1, :lo12:_ZTSNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
	bl	strcmp
	cbnz	w0, .LBB38_19
.LBB38_8:
	ldr	x8, [x20, #8]
	cbz	x8, .LBB38_19
// %bb.9:
	add	x21, x19, #16
	ldr	x20, [x8, #8]
	str	x21, [x19]
	ldr	x22, [x8]
	cmp	x20, #16
	b.lo	.LBB38_13
// %bb.10:
	tbnz	x20, #63, .LBB38_20
// %bb.11:
	adds	x0, x20, #1
	b.mi	.LBB38_18
// %bb.12:
	bl	_Znwm
	mov	x21, x0
	str	x20, [x19, #16]
	str	x0, [x19]
.LBB38_13:
	cbz	x20, .LBB38_17
// %bb.14:
	cmp	x20, #1
	b.ne	.LBB38_16
// %bb.15:
	ldrb	w8, [x22]
	strb	w8, [x21]
	b	.LBB38_17
.LBB38_16:
	mov	x0, x21
	mov	x1, x22
	mov	x2, x20
	bl	memcpy
.LBB38_17:
	str	x20, [x19, #8]
	strb	wzr, [x21, x20]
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
.LBB38_18:
	.cfi_restore_state
	bl	_ZSt17__throw_bad_allocv
.LBB38_19:
	bl	_ZSt20__throw_bad_any_castv
.LBB38_20:
	adrp	x0, .L.str.19
	add	x0, x0, :lo12:.L.str.19
	bl	_ZSt20__throw_length_errorPKc
.LBB38_21:
.Ltmp652:
	bl	__clang_call_terminate
.Lfunc_end38:
	.size	_ZSt8any_castINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEET_RSt3any, .Lfunc_end38-_ZSt8any_castINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEET_RSt3any
	.cfi_endproc
	.section	.gcc_except_table._ZSt8any_castINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEET_RSt3any,"aG",@progbits,_ZSt8any_castINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEET_RSt3any,comdat
	.p2align	2, 0x0
GCC_except_table38:
.Lexception17:
	.byte	255                             // @LPStart Encoding = omit
	.byte	156                             // @TType Encoding = indirect pcrel sdata8
	.uleb128 .Lttbase9-.Lttbaseref9
.Lttbaseref9:
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end17-.Lcst_begin17
.Lcst_begin17:
	.uleb128 .Ltmp650-.Lfunc_begin17        // >> Call Site 1 <<
	.uleb128 .Ltmp651-.Ltmp650              //   Call between .Ltmp650 and .Ltmp651
	.uleb128 .Ltmp652-.Lfunc_begin17        //     jumps to .Ltmp652
	.byte	1                               //   On action: 1
	.uleb128 .Ltmp651-.Lfunc_begin17        // >> Call Site 2 <<
	.uleb128 .Lfunc_end38-.Ltmp651          //   Call between .Ltmp651 and .Lfunc_end38
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end17:
	.byte	1                               // >> Action Record 1 <<
                                        //   Catch TypeInfo 1
	.byte	0                               //   No further actions
	.p2align	2, 0x0
                                        // >> Catch TypeInfos <<
	.xword	0                               // TypeInfo 1
.Lttbase9:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZNSt7variantIJiNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEEC2IRA2_KcvvS5_vEEOT_,"axG",@progbits,_ZNSt7variantIJiNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEEC2IRA2_KcvvS5_vEEOT_,comdat
	.weak	_ZNSt7variantIJiNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEEC2IRA2_KcvvS5_vEEOT_ // -- Begin function _ZNSt7variantIJiNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEEC2IRA2_KcvvS5_vEEOT_
	.p2align	2
	.type	_ZNSt7variantIJiNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEEC2IRA2_KcvvS5_vEEOT_,@function
_ZNSt7variantIJiNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEEC2IRA2_KcvvS5_vEEOT_: // @_ZNSt7variantIJiNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEEC2IRA2_KcvvS5_vEEOT_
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
	add	x22, x0, #16
	mov	x19, x0
	mov	x21, x1
	str	x22, [x0]
	mov	x0, x1
	bl	strlen
	mov	x20, x0
	cmp	x0, #16
	b.lo	.LBB39_4
// %bb.1:
	tbnz	x20, #63, .LBB39_10
// %bb.2:
	adds	x0, x20, #1
	b.mi	.LBB39_9
// %bb.3:
	bl	_Znwm
	mov	x22, x0
	str	x20, [x19, #16]
	str	x0, [x19]
.LBB39_4:
	cbz	x20, .LBB39_8
// %bb.5:
	cmp	x20, #1
	b.ne	.LBB39_7
// %bb.6:
	ldrb	w8, [x21]
	strb	w8, [x22]
	b	.LBB39_8
.LBB39_7:
	mov	x0, x22
	mov	x1, x21
	mov	x2, x20
	bl	memcpy
.LBB39_8:
	mov	w8, #1                          // =0x1
	str	x20, [x19, #8]
	strb	wzr, [x22, x20]
	strb	w8, [x19, #32]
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
.LBB39_9:
	.cfi_restore_state
	bl	_ZSt17__throw_bad_allocv
.LBB39_10:
	adrp	x0, .L.str.19
	add	x0, x0, :lo12:.L.str.19
	bl	_ZSt20__throw_length_errorPKc
.Lfunc_end39:
	.size	_ZNSt7variantIJiNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEEC2IRA2_KcvvS5_vEEOT_, .Lfunc_end39-_ZNSt7variantIJiNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEEC2IRA2_KcvvS5_vEEOT_
	.cfi_endproc
                                        // -- End function
	.section	.text._ZSt3getIiJiNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEERT_RSt7variantIJDpT0_EE,"axG",@progbits,_ZSt3getIiJiNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEERT_RSt7variantIJDpT0_EE,comdat
	.weak	_ZSt3getIiJiNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEERT_RSt7variantIJDpT0_EE // -- Begin function _ZSt3getIiJiNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEERT_RSt7variantIJDpT0_EE
	.p2align	2
	.type	_ZSt3getIiJiNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEERT_RSt7variantIJDpT0_EE,@function
_ZSt3getIiJiNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEERT_RSt7variantIJDpT0_EE: // @_ZSt3getIiJiNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEERT_RSt7variantIJDpT0_EE
	.cfi_startproc
// %bb.0:
	ldrb	w8, [x0, #32]
	cbnz	w8, .LBB40_2
// %bb.1:
	ret
.LBB40_2:
	stp	x29, x30, [sp, #-16]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 16
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	mov	w0, #16                         // =0x10
	bl	__cxa_allocate_exception
	adrp	x8, _ZTVSt18bad_variant_access+16
	add	x8, x8, :lo12:_ZTVSt18bad_variant_access+16
	adrp	x9, .L.str.27
	add	x9, x9, :lo12:.L.str.27
	adrp	x1, _ZTISt18bad_variant_access
	add	x1, x1, :lo12:_ZTISt18bad_variant_access
	adrp	x2, _ZNSt9exceptionD2Ev
	add	x2, x2, :lo12:_ZNSt9exceptionD2Ev
	stp	x8, x9, [x0]
	bl	__cxa_throw
.Lfunc_end40:
	.size	_ZSt3getIiJiNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEERT_RSt7variantIJDpT0_EE, .Lfunc_end40-_ZSt3getIiJiNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEERT_RSt7variantIJDpT0_EE
	.cfi_endproc
                                        // -- End function
	.section	.text._ZStlsIcSt11char_traitsIcELm10EERSt13basic_ostreamIT_T0_ES6_RKSt6bitsetIXT1_EE,"axG",@progbits,_ZStlsIcSt11char_traitsIcELm10EERSt13basic_ostreamIT_T0_ES6_RKSt6bitsetIXT1_EE,comdat
	.weak	_ZStlsIcSt11char_traitsIcELm10EERSt13basic_ostreamIT_T0_ES6_RKSt6bitsetIXT1_EE // -- Begin function _ZStlsIcSt11char_traitsIcELm10EERSt13basic_ostreamIT_T0_ES6_RKSt6bitsetIXT1_EE
	.p2align	2
	.type	_ZStlsIcSt11char_traitsIcELm10EERSt13basic_ostreamIT_T0_ES6_RKSt6bitsetIXT1_EE,@function
_ZStlsIcSt11char_traitsIcELm10EERSt13basic_ostreamIT_T0_ES6_RKSt6bitsetIXT1_EE: // @_ZStlsIcSt11char_traitsIcELm10EERSt13basic_ostreamIT_T0_ES6_RKSt6bitsetIXT1_EE
.Lfunc_begin18:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception18
// %bb.0:
	sub	sp, sp, #128
	.cfi_def_cfa_offset 128
	stp	x29, x30, [sp, #48]             // 16-byte Folded Spill
	stp	x26, x25, [sp, #64]             // 16-byte Folded Spill
	stp	x24, x23, [sp, #80]             // 16-byte Folded Spill
	stp	x22, x21, [sp, #96]             // 16-byte Folded Spill
	stp	x20, x19, [sp, #112]            // 16-byte Folded Spill
	add	x29, sp, #48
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
	.cfi_remember_state
	add	x8, sp, #16
	strb	wzr, [sp, #32]
	mov	x20, x1
	add	x25, x8, #16
	ldr	x8, [x0]
	mov	x19, x0
	stp	x25, xzr, [sp, #16]
	ldur	x8, [x8, #-24]
	add	x8, x0, x8
	add	x0, sp, #8
	add	x1, x8, #208
	bl	_ZNSt6localeC1ERKS_
	adrp	x0, _ZNSt5ctypeIcE2idE
	add	x0, x0, :lo12:_ZNSt5ctypeIcE2idE
	bl	_ZNKSt6locale2id5_M_idEv
	ldr	x8, [sp, #8]
	ldr	x8, [x8, #8]
	ldr	x21, [x8, x0, lsl #3]
	cbz	x21, .LBB41_23
// %bb.1:
	add	x0, sp, #8
	bl	_ZNSt6localeD1Ev
	ldrb	w8, [x21, #56]
	cbz	w8, .LBB41_3
// %bb.2:
	ldrb	w22, [x21, #105]
	ldrb	w21, [x21, #106]
	b	.LBB41_10
.LBB41_3:
.Ltmp653:
	mov	x0, x21
	bl	_ZNKSt5ctypeIcE13_M_widen_initEv
.Ltmp654:
// %bb.4:
	ldr	x8, [x21]
	ldr	x8, [x8, #48]
.Ltmp655:
	mov	x0, x21
	mov	w1, #48                         // =0x30
	blr	x8
.Ltmp656:
// %bb.5:
	ldrb	w8, [x21, #56]
	mov	w22, w0
	cbz	w8, .LBB41_7
// %bb.6:
	ldrb	w21, [x21, #106]
	b	.LBB41_10
.LBB41_7:
.Ltmp657:
	mov	x0, x21
	bl	_ZNKSt5ctypeIcE13_M_widen_initEv
.Ltmp658:
// %bb.8:
	ldr	x8, [x21]
	ldr	x8, [x8, #48]
.Ltmp659:
	mov	x0, x21
	mov	w1, #49                         // =0x31
	blr	x8
.Ltmp660:
// %bb.9:
	mov	w21, w0
.LBB41_10:
	ldr	x23, [sp, #16]
	cmp	x23, x25
	b.eq	.LBB41_14
// %bb.11:
	ldr	x8, [sp, #32]
	cmp	x8, #9
	b.hi	.LBB41_15
// %bb.12:
	lsl	x8, x8, #1
	mov	w9, #10                         // =0xa
	cmp	x8, #10
	csel	x26, x8, x9, hi
.Ltmp661:
	orr	x0, x26, #0x1
	bl	_Znwm
.Ltmp662:
// %bb.13:
	mov	x24, x0
	mov	x0, x23
	bl	_ZdlPv
	mov	x23, x24
	str	x24, [sp, #16]
	str	x26, [sp, #32]
	b	.LBB41_15
.LBB41_14:
	mov	x23, x25
.LBB41_15:
	and	x8, x22, #0xff
	mov	x9, #72340172838076673          // =0x101010101010101
	mul	x8, x8, x9
	str	x8, [x23]
	strh	w8, [x23, #8]
	mov	w8, #10                         // =0xa
	ldr	x1, [sp, #16]
	str	x8, [sp, #24]
	strb	wzr, [x1, #10]
	ldr	x8, [x20]
	cbz	x8, .LBB41_19
// %bb.16:
	rbit	x8, x8
	clz	x8, x8
	cmp	x8, #9
	b.hi	.LBB41_19
.LBB41_17:                              // =>This Inner Loop Header: Depth=1
	ldr	x9, [sp, #16]
	sub	x9, x9, x8
	add	x8, x8, #1
	strb	w21, [x9, #9]
	ldr	x9, [x20]
	lsr	x9, x9, x8
	rbit	x10, x9
	cmp	x9, #0
	clz	x10, x10
	add	x8, x10, x8
	ccmp	x8, #10, #2, ne
	b.lo	.LBB41_17
// %bb.18:
	ldr	x1, [sp, #16]
.LBB41_19:
	ldr	x2, [sp, #24]
.Ltmp663:
	mov	x0, x19
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp664:
// %bb.20:
	ldr	x8, [sp, #16]
	cmp	x8, x25
	b.eq	.LBB41_22
// %bb.21:
	mov	x19, x0
	mov	x0, x8
	bl	_ZdlPv
	mov	x0, x19
.LBB41_22:
	.cfi_def_cfa wsp, 128
	ldp	x20, x19, [sp, #112]            // 16-byte Folded Reload
	ldp	x22, x21, [sp, #96]             // 16-byte Folded Reload
	ldp	x24, x23, [sp, #80]             // 16-byte Folded Reload
	ldp	x26, x25, [sp, #64]             // 16-byte Folded Reload
	ldp	x29, x30, [sp, #48]             // 16-byte Folded Reload
	add	sp, sp, #128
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
.LBB41_23:
	.cfi_restore_state
.Ltmp666:
	bl	_ZSt16__throw_bad_castv
.Ltmp667:
// %bb.24:
.LBB41_25:
.Ltmp668:
	mov	x19, x0
	add	x0, sp, #8
	bl	_ZNSt6localeD1Ev
	b	.LBB41_27
.LBB41_26:
.Ltmp665:
	mov	x19, x0
.LBB41_27:
	ldr	x0, [sp, #16]
	cmp	x0, x25
	b.eq	.LBB41_29
// %bb.28:
	bl	_ZdlPv
.LBB41_29:
	mov	x0, x19
	bl	_Unwind_Resume
.Lfunc_end41:
	.size	_ZStlsIcSt11char_traitsIcELm10EERSt13basic_ostreamIT_T0_ES6_RKSt6bitsetIXT1_EE, .Lfunc_end41-_ZStlsIcSt11char_traitsIcELm10EERSt13basic_ostreamIT_T0_ES6_RKSt6bitsetIXT1_EE
	.cfi_endproc
	.section	.gcc_except_table._ZStlsIcSt11char_traitsIcELm10EERSt13basic_ostreamIT_T0_ES6_RKSt6bitsetIXT1_EE,"aG",@progbits,_ZStlsIcSt11char_traitsIcELm10EERSt13basic_ostreamIT_T0_ES6_RKSt6bitsetIXT1_EE,comdat
	.p2align	2, 0x0
GCC_except_table41:
.Lexception18:
	.byte	255                             // @LPStart Encoding = omit
	.byte	255                             // @TType Encoding = omit
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end18-.Lcst_begin18
.Lcst_begin18:
	.uleb128 .Ltmp653-.Lfunc_begin18        // >> Call Site 1 <<
	.uleb128 .Ltmp664-.Ltmp653              //   Call between .Ltmp653 and .Ltmp664
	.uleb128 .Ltmp665-.Lfunc_begin18        //     jumps to .Ltmp665
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp666-.Lfunc_begin18        // >> Call Site 2 <<
	.uleb128 .Ltmp667-.Ltmp666              //   Call between .Ltmp666 and .Ltmp667
	.uleb128 .Ltmp668-.Lfunc_begin18        //     jumps to .Ltmp668
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp667-.Lfunc_begin18        // >> Call Site 3 <<
	.uleb128 .Lfunc_end41-.Ltmp667          //   Call between .Ltmp667 and .Lfunc_end41
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end18:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZNSt6bitsetILm70EEC2IcEEPKT_NSt7__cxx1112basic_stringIS2_St11char_traitsIS2_ESaIS2_EE9size_typeES2_S2_,"axG",@progbits,_ZNSt6bitsetILm70EEC2IcEEPKT_NSt7__cxx1112basic_stringIS2_St11char_traitsIS2_ESaIS2_EE9size_typeES2_S2_,comdat
	.weak	_ZNSt6bitsetILm70EEC2IcEEPKT_NSt7__cxx1112basic_stringIS2_St11char_traitsIS2_ESaIS2_EE9size_typeES2_S2_ // -- Begin function _ZNSt6bitsetILm70EEC2IcEEPKT_NSt7__cxx1112basic_stringIS2_St11char_traitsIS2_ESaIS2_EE9size_typeES2_S2_
	.p2align	2
	.type	_ZNSt6bitsetILm70EEC2IcEEPKT_NSt7__cxx1112basic_stringIS2_St11char_traitsIS2_ESaIS2_EE9size_typeES2_S2_,@function
_ZNSt6bitsetILm70EEC2IcEEPKT_NSt7__cxx1112basic_stringIS2_St11char_traitsIS2_ESaIS2_EE9size_typeES2_S2_: // @_ZNSt6bitsetILm70EEC2IcEEPKT_NSt7__cxx1112basic_stringIS2_St11char_traitsIS2_ESaIS2_EE9size_typeES2_S2_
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
	cmn	x2, #1
	stp	xzr, xzr, [x0]
	b.eq	.LBB42_2
// %bb.1:
	cbnz	x2, .LBB42_3
	b	.LBB42_8
.LBB42_2:
	mov	x19, x0
	mov	x0, x1
	mov	x20, x1
	mov	w22, w3
	mov	w21, w4
	bl	strlen
	mov	w4, w21
	mov	w3, w22
	mov	x1, x20
	mov	x2, x0
	mov	x0, x19
	cbz	x2, .LBB42_8
.LBB42_3:
	cmp	x2, #70
	mov	w9, #70                         // =0x46
	and	w8, w4, #0xff
	csel	x9, x2, x9, lo
	and	w10, w3, #0xff
	mov	w11, #1                         // =0x1
	mov	x12, x9
	b	.LBB42_5
.LBB42_4:                               //   in Loop: Header=BB42_5 Depth=1
	sub	x12, x12, #1
	cbz	x12, .LBB42_8
.LBB42_5:                               // =>This Inner Loop Header: Depth=1
	sub	x13, x9, x12
	ldrb	w13, [x1, x13]
	cmp	w13, w10
	b.eq	.LBB42_4
// %bb.6:                               //   in Loop: Header=BB42_5 Depth=1
	cmp	w13, w8
	b.ne	.LBB42_9
// %bb.7:                               //   in Loop: Header=BB42_5 Depth=1
	sub	x12, x12, #1
	lsr	x13, x12, #3
	lsl	x14, x11, x12
	and	x13, x13, #0x1ffffffffffffff8
	ldr	x15, [x0, x13]
	orr	x14, x15, x14
	str	x14, [x0, x13]
	cbnz	x12, .LBB42_5
.LBB42_8:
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
.LBB42_9:
	.cfi_restore_state
	adrp	x0, .L.str.44
	add	x0, x0, :lo12:.L.str.44
	bl	_ZSt24__throw_invalid_argumentPKc
.Lfunc_end42:
	.size	_ZNSt6bitsetILm70EEC2IcEEPKT_NSt7__cxx1112basic_stringIS2_St11char_traitsIS2_ESaIS2_EE9size_typeES2_S2_, .Lfunc_end42-_ZNSt6bitsetILm70EEC2IcEEPKT_NSt7__cxx1112basic_stringIS2_St11char_traitsIS2_ESaIS2_EE9size_typeES2_S2_
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt7__cxx114stoiERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPmi,"axG",@progbits,_ZNSt7__cxx114stoiERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPmi,comdat
	.weak	_ZNSt7__cxx114stoiERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPmi // -- Begin function _ZNSt7__cxx114stoiERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPmi
	.p2align	2
	.type	_ZNSt7__cxx114stoiERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPmi,@function
_ZNSt7__cxx114stoiERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPmi: // @_ZNSt7__cxx114stoiERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPmi
.Lfunc_begin19:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception19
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
	ldr	x22, [x0]
	mov	w21, w2
	mov	x20, x1
	bl	__errno_location
	mov	x19, x0
	ldr	w23, [x0]
	str	wzr, [x0]
	add	x1, x29, #24
	mov	x0, x22
	mov	w2, w21
	bl	__isoc23_strtol
	ldr	x8, [x29, #24]
	subs	x8, x8, x22
	b.eq	.LBB43_8
// %bb.1:
	cmp	x0, w0, sxtw
	b.ne	.LBB43_10
// %bb.2:
	ldr	w9, [x19]
	cmp	w9, #34
	b.eq	.LBB43_10
// %bb.3:
	cbz	x20, .LBB43_5
// %bb.4:
	str	x8, [x20]
.LBB43_5:
	cbnz	w9, .LBB43_7
// %bb.6:
	str	w23, [x19]
.LBB43_7:
                                        // kill: def $w0 killed $w0 killed $x0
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
.LBB43_8:
	.cfi_restore_state
.Ltmp671:
	adrp	x0, .L.str.29
	add	x0, x0, :lo12:.L.str.29
	bl	_ZSt24__throw_invalid_argumentPKc
.Ltmp672:
// %bb.9:
.LBB43_10:
.Ltmp669:
	adrp	x0, .L.str.29
	add	x0, x0, :lo12:.L.str.29
	bl	_ZSt20__throw_out_of_rangePKc
.Ltmp670:
// %bb.11:
.LBB43_12:
.Ltmp673:
	ldr	w8, [x19]
	cbnz	w8, .LBB43_14
// %bb.13:
	str	w23, [x19]
.LBB43_14:
	bl	_Unwind_Resume
.Lfunc_end43:
	.size	_ZNSt7__cxx114stoiERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPmi, .Lfunc_end43-_ZNSt7__cxx114stoiERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPmi
	.cfi_endproc
	.section	.gcc_except_table._ZNSt7__cxx114stoiERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPmi,"aG",@progbits,_ZNSt7__cxx114stoiERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPmi,comdat
	.p2align	2, 0x0
GCC_except_table43:
.Lexception19:
	.byte	255                             // @LPStart Encoding = omit
	.byte	255                             // @TType Encoding = omit
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end19-.Lcst_begin19
.Lcst_begin19:
	.uleb128 .Ltmp671-.Lfunc_begin19        // >> Call Site 1 <<
	.uleb128 .Ltmp670-.Ltmp671              //   Call between .Ltmp671 and .Ltmp670
	.uleb128 .Ltmp673-.Lfunc_begin19        //     jumps to .Ltmp673
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp670-.Lfunc_begin19        // >> Call Site 2 <<
	.uleb128 .Lfunc_end43-.Ltmp670          //   Call between .Ltmp670 and .Lfunc_end43
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end19:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZNSt7__cxx114stodERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPm,"axG",@progbits,_ZNSt7__cxx114stodERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPm,comdat
	.weak	_ZNSt7__cxx114stodERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPm // -- Begin function _ZNSt7__cxx114stodERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPm
	.p2align	2
	.type	_ZNSt7__cxx114stodERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPm,@function
_ZNSt7__cxx114stodERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPm: // @_ZNSt7__cxx114stodERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPm
.Lfunc_begin20:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception20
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
	ldr	x21, [x0]
	mov	x20, x1
	bl	__errno_location
	mov	x19, x0
	ldr	w22, [x0]
	str	wzr, [x0]
	add	x1, sp, #8
	mov	x0, x21
	bl	strtod
	ldr	x8, [sp, #8]
	subs	x8, x8, x21
	b.eq	.LBB44_7
// %bb.1:
	ldr	w9, [x19]
	cmp	w9, #34
	b.eq	.LBB44_9
// %bb.2:
	cbz	x20, .LBB44_4
// %bb.3:
	str	x8, [x20]
.LBB44_4:
	cbnz	w9, .LBB44_6
// %bb.5:
	str	w22, [x19]
.LBB44_6:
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
.LBB44_7:
	.cfi_restore_state
.Ltmp676:
	adrp	x0, .L.str.30
	add	x0, x0, :lo12:.L.str.30
	bl	_ZSt24__throw_invalid_argumentPKc
.Ltmp677:
// %bb.8:
.LBB44_9:
.Ltmp674:
	adrp	x0, .L.str.30
	add	x0, x0, :lo12:.L.str.30
	bl	_ZSt20__throw_out_of_rangePKc
.Ltmp675:
// %bb.10:
.LBB44_11:
.Ltmp678:
	ldr	w8, [x19]
	cbnz	w8, .LBB44_13
// %bb.12:
	str	w22, [x19]
.LBB44_13:
	bl	_Unwind_Resume
.Lfunc_end44:
	.size	_ZNSt7__cxx114stodERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPm, .Lfunc_end44-_ZNSt7__cxx114stodERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPm
	.cfi_endproc
	.section	.gcc_except_table._ZNSt7__cxx114stodERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPm,"aG",@progbits,_ZNSt7__cxx114stodERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPm,comdat
	.p2align	2, 0x0
GCC_except_table44:
.Lexception20:
	.byte	255                             // @LPStart Encoding = omit
	.byte	255                             // @TType Encoding = omit
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end20-.Lcst_begin20
.Lcst_begin20:
	.uleb128 .Ltmp676-.Lfunc_begin20        // >> Call Site 1 <<
	.uleb128 .Ltmp675-.Ltmp676              //   Call between .Ltmp676 and .Ltmp675
	.uleb128 .Ltmp678-.Lfunc_begin20        //     jumps to .Ltmp678
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp675-.Lfunc_begin20        // >> Call Site 2 <<
	.uleb128 .Lfunc_end44-.Ltmp675          //   Call between .Ltmp675 and .Lfunc_end44
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end20:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZNSt7__cxx115stollERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPmi,"axG",@progbits,_ZNSt7__cxx115stollERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPmi,comdat
	.weak	_ZNSt7__cxx115stollERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPmi // -- Begin function _ZNSt7__cxx115stollERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPmi
	.p2align	2
	.type	_ZNSt7__cxx115stollERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPmi,@function
_ZNSt7__cxx115stollERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPmi: // @_ZNSt7__cxx115stollERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPmi
.Lfunc_begin21:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception21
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
	ldr	x22, [x0]
	mov	w21, w2
	mov	x20, x1
	bl	__errno_location
	mov	x19, x0
	ldr	w23, [x0]
	str	wzr, [x0]
	add	x1, x29, #24
	mov	x0, x22
	mov	w2, w21
	bl	__isoc23_strtoll
	ldr	x8, [x29, #24]
	subs	x8, x8, x22
	b.eq	.LBB45_7
// %bb.1:
	ldr	w9, [x19]
	cmp	w9, #34
	b.eq	.LBB45_9
// %bb.2:
	cbz	x20, .LBB45_4
// %bb.3:
	str	x8, [x20]
.LBB45_4:
	cbnz	w9, .LBB45_6
// %bb.5:
	str	w23, [x19]
.LBB45_6:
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
.LBB45_7:
	.cfi_restore_state
.Ltmp681:
	adrp	x0, .L.str.31
	add	x0, x0, :lo12:.L.str.31
	bl	_ZSt24__throw_invalid_argumentPKc
.Ltmp682:
// %bb.8:
.LBB45_9:
.Ltmp679:
	adrp	x0, .L.str.31
	add	x0, x0, :lo12:.L.str.31
	bl	_ZSt20__throw_out_of_rangePKc
.Ltmp680:
// %bb.10:
.LBB45_11:
.Ltmp683:
	ldr	w8, [x19]
	cbnz	w8, .LBB45_13
// %bb.12:
	str	w23, [x19]
.LBB45_13:
	bl	_Unwind_Resume
.Lfunc_end45:
	.size	_ZNSt7__cxx115stollERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPmi, .Lfunc_end45-_ZNSt7__cxx115stollERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPmi
	.cfi_endproc
	.section	.gcc_except_table._ZNSt7__cxx115stollERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPmi,"aG",@progbits,_ZNSt7__cxx115stollERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPmi,comdat
	.p2align	2, 0x0
GCC_except_table45:
.Lexception21:
	.byte	255                             // @LPStart Encoding = omit
	.byte	255                             // @TType Encoding = omit
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end21-.Lcst_begin21
.Lcst_begin21:
	.uleb128 .Ltmp681-.Lfunc_begin21        // >> Call Site 1 <<
	.uleb128 .Ltmp680-.Ltmp681              //   Call between .Ltmp681 and .Ltmp680
	.uleb128 .Ltmp683-.Lfunc_begin21        //     jumps to .Ltmp683
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp680-.Lfunc_begin21        // >> Call Site 2 <<
	.uleb128 .Lfunc_end45-.Ltmp680          //   Call between .Ltmp680 and .Lfunc_end45
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end21:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZNSt7__cxx115stoulERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPmi,"axG",@progbits,_ZNSt7__cxx115stoulERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPmi,comdat
	.weak	_ZNSt7__cxx115stoulERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPmi // -- Begin function _ZNSt7__cxx115stoulERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPmi
	.p2align	2
	.type	_ZNSt7__cxx115stoulERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPmi,@function
_ZNSt7__cxx115stoulERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPmi: // @_ZNSt7__cxx115stoulERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPmi
.Lfunc_begin22:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception22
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
	ldr	x22, [x0]
	mov	w21, w2
	mov	x20, x1
	bl	__errno_location
	mov	x19, x0
	ldr	w23, [x0]
	str	wzr, [x0]
	add	x1, x29, #24
	mov	x0, x22
	mov	w2, w21
	bl	__isoc23_strtoul
	ldr	x8, [x29, #24]
	subs	x8, x8, x22
	b.eq	.LBB46_7
// %bb.1:
	ldr	w9, [x19]
	cmp	w9, #34
	b.eq	.LBB46_9
// %bb.2:
	cbz	x20, .LBB46_4
// %bb.3:
	str	x8, [x20]
.LBB46_4:
	cbnz	w9, .LBB46_6
// %bb.5:
	str	w23, [x19]
.LBB46_6:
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
.LBB46_7:
	.cfi_restore_state
.Ltmp686:
	adrp	x0, .L.str.32
	add	x0, x0, :lo12:.L.str.32
	bl	_ZSt24__throw_invalid_argumentPKc
.Ltmp687:
// %bb.8:
.LBB46_9:
.Ltmp684:
	adrp	x0, .L.str.32
	add	x0, x0, :lo12:.L.str.32
	bl	_ZSt20__throw_out_of_rangePKc
.Ltmp685:
// %bb.10:
.LBB46_11:
.Ltmp688:
	ldr	w8, [x19]
	cbnz	w8, .LBB46_13
// %bb.12:
	str	w23, [x19]
.LBB46_13:
	bl	_Unwind_Resume
.Lfunc_end46:
	.size	_ZNSt7__cxx115stoulERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPmi, .Lfunc_end46-_ZNSt7__cxx115stoulERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPmi
	.cfi_endproc
	.section	.gcc_except_table._ZNSt7__cxx115stoulERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPmi,"aG",@progbits,_ZNSt7__cxx115stoulERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPmi,comdat
	.p2align	2, 0x0
GCC_except_table46:
.Lexception22:
	.byte	255                             // @LPStart Encoding = omit
	.byte	255                             // @TType Encoding = omit
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end22-.Lcst_begin22
.Lcst_begin22:
	.uleb128 .Ltmp686-.Lfunc_begin22        // >> Call Site 1 <<
	.uleb128 .Ltmp685-.Ltmp686              //   Call between .Ltmp686 and .Ltmp685
	.uleb128 .Ltmp688-.Lfunc_begin22        //     jumps to .Ltmp688
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp685-.Lfunc_begin22        // >> Call Site 2 <<
	.uleb128 .Lfunc_end46-.Ltmp685          //   Call between .Ltmp685 and .Lfunc_end46
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end22:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZNSt7__cxx119to_stringEi,"axG",@progbits,_ZNSt7__cxx119to_stringEi,comdat
	.weak	_ZNSt7__cxx119to_stringEi       // -- Begin function _ZNSt7__cxx119to_stringEi
	.p2align	2
	.type	_ZNSt7__cxx119to_stringEi,@function
_ZNSt7__cxx119to_stringEi:              // @_ZNSt7__cxx119to_stringEi
.Lfunc_begin23:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception23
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
	cmp	w0, #0
	mov	x19, x8
	cneg	w22, w0, mi
	cmp	w22, #10
	b.hs	.LBB47_2
// %bb.1:
	mov	w23, #1                         // =0x1
	b	.LBB47_10
.LBB47_2:
	mov	w8, #5977                       // =0x1759
	mov	w23, #4                         // =0x4
	mov	w9, w22
	movk	w8, #53687, lsl #16
.LBB47_3:                               // =>This Inner Loop Header: Depth=1
	cmp	w9, #99
	b.ls	.LBB47_8
// %bb.4:                               //   in Loop: Header=BB47_3 Depth=1
	cmp	w9, #999
	b.ls	.LBB47_9
// %bb.5:                               //   in Loop: Header=BB47_3 Depth=1
	lsr	w10, w9, #4
	cmp	w10, #625
	b.lo	.LBB47_10
// %bb.6:                               //   in Loop: Header=BB47_3 Depth=1
	umull	x10, w9, w8
	lsr	w9, w9, #5
	add	w23, w23, #4
	cmp	w9, #3124
	lsr	x10, x10, #45
	mov	w9, w10
	b.hi	.LBB47_3
// %bb.7:
	sub	w23, w23, #3
	b	.LBB47_10
.LBB47_8:
	sub	w23, w23, #2
	b	.LBB47_10
.LBB47_9:
	sub	w23, w23, #1
.LBB47_10:
	lsr	w24, w0, #31
	add	x21, x19, #16
	str	x21, [x19]
	add	w20, w23, w24
	cmp	w20, #16
	b.lo	.LBB47_13
// %bb.11:
.Ltmp689:
	add	x0, x20, #1
	bl	_Znwm
.Ltmp690:
// %bb.12:
	mov	x21, x0
	str	x0, [x19]
	str	x20, [x19, #16]
	b	.LBB47_16
.LBB47_13:
	cbz	w20, .LBB47_17
// %bb.14:
	cmp	w20, #1
	b.ne	.LBB47_16
// %bb.15:
	mov	w8, #45                         // =0x2d
	strb	w8, [x21]
	b	.LBB47_17
.LBB47_16:
	mov	x0, x21
	mov	w1, #45                         // =0x2d
	mov	x2, x20
	bl	memset
.LBB47_17:
	str	x20, [x19, #8]
	cmp	w22, #100
	adrp	x9, .L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits
	add	x9, x9, :lo12:.L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits
	strb	wzr, [x21, x20]
	ldr	x8, [x19]
	add	x8, x8, w24, uxtw
	b.lo	.LBB47_22
// %bb.18:
	mov	w12, #34079                     // =0x851f
	sub	w10, w23, #2
	mov	w13, #100                       // =0x64
	movk	w12, #20971, lsl #16
.LBB47_19:                              // =>This Inner Loop Header: Depth=1
	umull	x11, w22, w12
	add	w16, w10, #1
	lsr	w17, w22, #4
	cmp	w17, #624
	lsr	x11, x11, #37
	msub	w14, w11, w13, w22
	mov	w22, w11
	ubfiz	x14, x14, #1, #32
	and	x15, x14, #0xfffffffe
	add	x15, x9, x15
	ldrb	w15, [x15, #1]
	strb	w15, [x8, w16, uxtw]
	ldrb	w14, [x9, x14]
	strb	w14, [x8, w10, uxtw]
	sub	w10, w10, #2
	b.hi	.LBB47_19
// %bb.20:
	cmp	w11, #10
	b.lo	.LBB47_23
.LBB47_21:
                                        // kill: def $w11 killed $w11 killed $x11 def $x11
	ubfiz	x10, x11, #1, #32
	and	x11, x10, #0xfffffffe
	add	x11, x9, x11
	ldrb	w11, [x11, #1]
	strb	w11, [x8, #1]
	ldrb	w9, [x9, x10]
	b	.LBB47_24
.LBB47_22:
	mov	w11, w22
	cmp	w11, #10
	b.hs	.LBB47_21
.LBB47_23:
	orr	w9, w11, #0x30
.LBB47_24:
	strb	w9, [x8]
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
.LBB47_25:
	.cfi_restore_state
.Ltmp691:
	bl	__clang_call_terminate
.Lfunc_end47:
	.size	_ZNSt7__cxx119to_stringEi, .Lfunc_end47-_ZNSt7__cxx119to_stringEi
	.cfi_endproc
	.section	.gcc_except_table._ZNSt7__cxx119to_stringEi,"aG",@progbits,_ZNSt7__cxx119to_stringEi,comdat
	.p2align	2, 0x0
GCC_except_table47:
.Lexception23:
	.byte	255                             // @LPStart Encoding = omit
	.byte	156                             // @TType Encoding = indirect pcrel sdata8
	.uleb128 .Lttbase10-.Lttbaseref10
.Lttbaseref10:
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end23-.Lcst_begin23
.Lcst_begin23:
	.uleb128 .Ltmp689-.Lfunc_begin23        // >> Call Site 1 <<
	.uleb128 .Ltmp690-.Ltmp689              //   Call between .Ltmp689 and .Ltmp690
	.uleb128 .Ltmp691-.Lfunc_begin23        //     jumps to .Ltmp691
	.byte	1                               //   On action: 1
	.uleb128 .Ltmp690-.Lfunc_begin23        // >> Call Site 2 <<
	.uleb128 .Lfunc_end47-.Ltmp690          //   Call between .Ltmp690 and .Lfunc_end47
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end23:
	.byte	1                               // >> Action Record 1 <<
                                        //   Catch TypeInfo 1
	.byte	0                               //   No further actions
	.p2align	2, 0x0
                                        // >> Catch TypeInfos <<
	.xword	0                               // TypeInfo 1
.Lttbase10:
	.p2align	2, 0x0
                                        // -- End function
	.text
	.p2align	2                               // -- Begin function _ZNSt13stop_callbackIZ4mainE3$_0EC2IS0_TnNSt9enable_ifIX18is_constructible_vIS0_T_EEiE4typeELi0EEEOSt10stop_tokenOS4_
	.type	_ZNSt13stop_callbackIZ4mainE3$_0EC2IS0_TnNSt9enable_ifIX18is_constructible_vIS0_T_EEiE4typeELi0EEEOSt10stop_tokenOS4_,@function
_ZNSt13stop_callbackIZ4mainE3$_0EC2IS0_TnNSt9enable_ifIX18is_constructible_vIS0_T_EEiE4typeELi0EEEOSt10stop_tokenOS4_: // @"_ZNSt13stop_callbackIZ4mainE3$_0EC2IS0_TnNSt9enable_ifIX18is_constructible_vIS0_T_EEiE4typeELi0EEEOSt10stop_tokenOS4_"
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
	stp	xzr, xzr, [x0, #8]
	adrp	x8, _ZNSt13stop_callbackIZ4mainE3$_0E8_Cb_impl10_S_executeEPNSt10stop_token8_Stop_cbE
	add	x8, x8, :lo12:_ZNSt13stop_callbackIZ4mainE3$_0E8_Cb_impl10_S_executeEPNSt10stop_token8_Stop_cbE
	str	xzr, [x0, #24]
	str	wzr, [x0, #32]
	str	xzr, [x0, #40]
	ldr	x22, [x1]
	str	x8, [x0]
	cbz	x22, .LBB48_12
// %bb.1:
	add	x8, x22, #4
	mov	x19, x0
	ldar	w21, [x8]
	tbnz	w21, #0, .LBB48_8
// %bb.2:
	mov	x20, x1
	b	.LBB48_4
.LBB48_3:                               //   in Loop: Header=BB48_4 Depth=1
	bl	sched_yield
	add	x8, x22, #4
	ldar	w21, [x8]
	tbnz	w21, #0, .LBB48_8
.LBB48_4:                               // =>This Inner Loop Header: Depth=1
	cmp	w21, #4
	b.lo	.LBB48_12
// %bb.5:                               //   in Loop: Header=BB48_4 Depth=1
	tbnz	w21, #1, .LBB48_3
// %bb.6:                               //   in Loop: Header=BB48_4 Depth=1
	orr	w1, w21, #0x2
	add	x2, x22, #4
	mov	w0, w21
	bl	__aarch64_cas4_acq
	cmp	w0, w21
	b.eq	.LBB48_9
// %bb.7:                               //   in Loop: Header=BB48_4 Depth=1
	mov	w21, w0
	tbz	w0, #0, .LBB48_4
.LBB48_8:
	ldr	x1, [x19]
	mov	x0, x19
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
	br	x1
.LBB48_9:
	.cfi_restore_state
	ldr	x8, [x22, #8]
	str	x8, [x19, #16]
	cbz	x8, .LBB48_11
// %bb.10:
	str	x19, [x8, #8]
.LBB48_11:
	add	x1, x22, #4
	mov	w0, #-2                         // =0xfffffffe
	str	x19, [x22, #8]
	bl	__aarch64_ldadd4_rel
	ldr	x8, [x20]
	ldr	x9, [x19, #40]
	str	x8, [x19, #40]
	str	x9, [x20]
.LBB48_12:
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
.Lfunc_end48:
	.size	_ZNSt13stop_callbackIZ4mainE3$_0EC2IS0_TnNSt9enable_ifIX18is_constructible_vIS0_T_EEiE4typeELi0EEEOSt10stop_tokenOS4_, .Lfunc_end48-_ZNSt13stop_callbackIZ4mainE3$_0EC2IS0_TnNSt9enable_ifIX18is_constructible_vIS0_T_EEiE4typeELi0EEEOSt10stop_tokenOS4_
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE6substrEmm,"axG",@progbits,_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE6substrEmm,comdat
	.weak	_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE6substrEmm // -- Begin function _ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE6substrEmm
	.p2align	2
	.type	_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE6substrEmm,@function
_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE6substrEmm: // @_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE6substrEmm
	.cfi_startproc
// %bb.0:
	ldr	x3, [x0, #8]
	mov	x9, x2
	mov	x2, x1
	cmp	x3, x1
	b.lo	.LBB49_2
// %bb.1:
	mov	x10, x0
	mov	x0, x8
	mov	x3, x9
	mov	x1, x10
	b	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2ERKS4_mm
.LBB49_2:
	stp	x29, x30, [sp, #-16]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 16
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	adrp	x0, .L.str.25
	add	x0, x0, :lo12:.L.str.25
	adrp	x1, .L.str.37
	add	x1, x1, :lo12:.L.str.37
	bl	_ZSt24__throw_out_of_range_fmtPKcz
.Lfunc_end49:
	.size	_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE6substrEmm, .Lfunc_end49-_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE6substrEmm
	.cfi_endproc
                                        // -- End function
	.text
	.p2align	2                               // -- Begin function _ZNSt13stop_callbackIZ4mainE3$_0ED2Ev
	.type	_ZNSt13stop_callbackIZ4mainE3$_0ED2Ev,@function
_ZNSt13stop_callbackIZ4mainE3$_0ED2Ev:  // @"_ZNSt13stop_callbackIZ4mainE3$_0ED2Ev"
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
	mov	x19, x0
	ldr	x0, [x0, #40]
	cbz	x0, .LBB50_4
// %bb.1:
	mov	x1, x19
	bl	_ZNSt10stop_token13_Stop_state_t18_M_remove_callbackEPNS_8_Stop_cbE
	ldr	x19, [x19, #40]
	cbz	x19, .LBB50_4
// %bb.2:
	mov	w0, #-1                         // =0xffffffff
	mov	x1, x19
	bl	__aarch64_ldadd4_acq_rel
	cmp	w0, #1
	b.ne	.LBB50_4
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
.LBB50_4:
	.cfi_restore_state
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end50:
	.size	_ZNSt13stop_callbackIZ4mainE3$_0ED2Ev, .Lfunc_end50-_ZNSt13stop_callbackIZ4mainE3$_0ED2Ev
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt3anyD2Ev,"axG",@progbits,_ZNSt3anyD2Ev,comdat
	.weak	_ZNSt3anyD2Ev                   // -- Begin function _ZNSt3anyD2Ev
	.p2align	2
	.type	_ZNSt3anyD2Ev,@function
_ZNSt3anyD2Ev:                          // @_ZNSt3anyD2Ev
.Lfunc_begin24:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception24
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
	cbz	x8, .LBB51_3
// %bb.1:
.Ltmp692:
	mov	x19, x0
	mov	w0, #3                          // =0x3
	mov	x2, xzr
	mov	x1, x19
	blr	x8
.Ltmp693:
// %bb.2:
	str	xzr, [x19]
.LBB51_3:
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB51_4:
	.cfi_restore_state
.Ltmp694:
	bl	__clang_call_terminate
.Lfunc_end51:
	.size	_ZNSt3anyD2Ev, .Lfunc_end51-_ZNSt3anyD2Ev
	.cfi_endproc
	.section	.gcc_except_table._ZNSt3anyD2Ev,"aG",@progbits,_ZNSt3anyD2Ev,comdat
	.p2align	2, 0x0
GCC_except_table51:
.Lexception24:
	.byte	255                             // @LPStart Encoding = omit
	.byte	156                             // @TType Encoding = indirect pcrel sdata8
	.uleb128 .Lttbase11-.Lttbaseref11
.Lttbaseref11:
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end24-.Lcst_begin24
.Lcst_begin24:
	.uleb128 .Ltmp692-.Lfunc_begin24        // >> Call Site 1 <<
	.uleb128 .Ltmp693-.Ltmp692              //   Call between .Ltmp692 and .Ltmp693
	.uleb128 .Ltmp694-.Lfunc_begin24        //     jumps to .Ltmp694
	.byte	1                               //   On action: 1
.Lcst_end24:
	.byte	1                               // >> Action Record 1 <<
                                        //   Catch TypeInfo 1
	.byte	0                               //   No further actions
	.p2align	2, 0x0
                                        // >> Catch TypeInfos <<
	.xword	0                               // TypeInfo 1
.Lttbase11:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZNSt6atomicISt10shared_ptrIiEED2Ev,"axG",@progbits,_ZNSt6atomicISt10shared_ptrIiEED2Ev,comdat
	.weak	_ZNSt6atomicISt10shared_ptrIiEED2Ev // -- Begin function _ZNSt6atomicISt10shared_ptrIiEED2Ev
	.p2align	2
	.type	_ZNSt6atomicISt10shared_ptrIiEED2Ev,@function
_ZNSt6atomicISt10shared_ptrIiEED2Ev:    // @_ZNSt6atomicISt10shared_ptrIiEED2Ev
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
	cbz	x19, .LBB52_5
// %bb.1:
	add	x8, x19, #8
	ldar	x0, [x8]
	mov	x8, #4294967297                 // =0x100000001
	cmp	x0, x8
	b.ne	.LBB52_3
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
.LBB52_3:
	.cfi_restore_state
	.cfi_remember_state
	adrp	x8, __libc_single_threaded
	ldrb	w8, [x8, :lo12:__libc_single_threaded]
	cbz	w8, .LBB52_6
// %bb.4:
	sub	w8, w0, #1
	str	w8, [x19, #8]
	cmp	w0, #1
	b.eq	.LBB52_7
.LBB52_5:
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB52_6:
	.cfi_restore_state
	add	x1, x19, #8
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_acq_rel
                                        // kill: def $w0 killed $w0 def $x0
	cmp	w0, #1
	b.ne	.LBB52_5
.LBB52_7:
	mov	x0, x19
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	b	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE24_M_release_last_use_coldEv
.Lfunc_end52:
	.size	_ZNSt6atomicISt10shared_ptrIiEED2Ev, .Lfunc_end52-_ZNSt6atomicISt10shared_ptrIiEED2Ev
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt13packaged_taskIFiiEED2Ev,"axG",@progbits,_ZNSt13packaged_taskIFiiEED2Ev,comdat
	.weak	_ZNSt13packaged_taskIFiiEED2Ev  // -- Begin function _ZNSt13packaged_taskIFiiEED2Ev
	.p2align	2
	.type	_ZNSt13packaged_taskIFiiEED2Ev,@function
_ZNSt13packaged_taskIFiiEED2Ev:         // @_ZNSt13packaged_taskIFiiEED2Ev
.Lfunc_begin25:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception25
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
	cbz	x0, .LBB53_7
// %bb.1:
	ldr	x8, [x19, #8]
	cbz	x8, .LBB53_3
// %bb.2:
	ldr	w8, [x8, #8]
	cmp	w8, #1
	b.eq	.LBB53_7
.LBB53_3:
	ldr	x8, [x0, #32]
	str	xzr, [x0, #32]
	str	x8, [x29, #24]
.Ltmp695:
	add	x1, x29, #24
	bl	_ZNSt13__future_base13_State_baseV216_M_break_promiseESt10unique_ptrINS_12_Result_baseENS2_8_DeleterEE
.Ltmp696:
// %bb.4:
	ldr	x0, [x29, #24]
	cbz	x0, .LBB53_6
// %bb.5:
	ldr	x8, [x0]
	ldr	x8, [x8]
.Ltmp698:
	blr	x8
.Ltmp699:
.LBB53_6:
	str	xzr, [x29, #24]
.LBB53_7:
	ldr	x19, [x19, #8]
	cbz	x19, .LBB53_12
// %bb.8:
	add	x8, x19, #8
	ldar	x0, [x8]
	mov	x8, #4294967297                 // =0x100000001
	cmp	x0, x8
	b.ne	.LBB53_10
// %bb.9:
	ldr	x8, [x19]
	str	xzr, [x19, #8]
	mov	x0, x19
	ldr	x8, [x8, #16]
	blr	x8
	ldr	x8, [x19]
	mov	x0, x19
	ldr	x8, [x8, #24]
	blr	x8
	b	.LBB53_12
.LBB53_10:
	adrp	x8, __libc_single_threaded
	ldrb	w8, [x8, :lo12:__libc_single_threaded]
	cbz	w8, .LBB53_13
// %bb.11:
	sub	w8, w0, #1
	str	w8, [x19, #8]
	cmp	w0, #1
	b.eq	.LBB53_14
.LBB53_12:
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB53_13:
	.cfi_restore_state
	add	x1, x19, #8
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_acq_rel
                                        // kill: def $w0 killed $w0 def $x0
	cmp	w0, #1
	b.ne	.LBB53_12
.LBB53_14:
	mov	x0, x19
	bl	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE24_M_release_last_use_coldEv
	b	.LBB53_12
.LBB53_15:
.Ltmp700:
	bl	__clang_call_terminate
.LBB53_16:
.Ltmp697:
	bl	__clang_call_terminate
.Lfunc_end53:
	.size	_ZNSt13packaged_taskIFiiEED2Ev, .Lfunc_end53-_ZNSt13packaged_taskIFiiEED2Ev
	.cfi_endproc
	.section	.gcc_except_table._ZNSt13packaged_taskIFiiEED2Ev,"aG",@progbits,_ZNSt13packaged_taskIFiiEED2Ev,comdat
	.p2align	2, 0x0
GCC_except_table53:
.Lexception25:
	.byte	255                             // @LPStart Encoding = omit
	.byte	156                             // @TType Encoding = indirect pcrel sdata8
	.uleb128 .Lttbase12-.Lttbaseref12
.Lttbaseref12:
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end25-.Lcst_begin25
.Lcst_begin25:
	.uleb128 .Ltmp695-.Lfunc_begin25        // >> Call Site 1 <<
	.uleb128 .Ltmp696-.Ltmp695              //   Call between .Ltmp695 and .Ltmp696
	.uleb128 .Ltmp697-.Lfunc_begin25        //     jumps to .Ltmp697
	.byte	1                               //   On action: 1
	.uleb128 .Ltmp698-.Lfunc_begin25        // >> Call Site 2 <<
	.uleb128 .Ltmp699-.Ltmp698              //   Call between .Ltmp698 and .Ltmp699
	.uleb128 .Ltmp700-.Lfunc_begin25        //     jumps to .Ltmp700
	.byte	1                               //   On action: 1
	.uleb128 .Ltmp699-.Lfunc_begin25        // >> Call Site 3 <<
	.uleb128 .Lfunc_end53-.Ltmp699          //   Call between .Ltmp699 and .Lfunc_end53
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end25:
	.byte	1                               // >> Action Record 1 <<
                                        //   Catch TypeInfo 1
	.byte	0                               //   No further actions
	.p2align	2, 0x0
                                        // >> Catch TypeInfos <<
	.xword	0                               // TypeInfo 1
.Lttbase12:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZNSt14__basic_futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev,"axG",@progbits,_ZNSt14__basic_futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev,comdat
	.weak	_ZNSt14__basic_futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev // -- Begin function _ZNSt14__basic_futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev
	.p2align	2
	.type	_ZNSt14__basic_futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev,@function
_ZNSt14__basic_futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev: // @_ZNSt14__basic_futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev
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
	cbz	x19, .LBB54_5
// %bb.1:
	add	x8, x19, #8
	ldar	x0, [x8]
	mov	x8, #4294967297                 // =0x100000001
	cmp	x0, x8
	b.ne	.LBB54_3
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
.LBB54_3:
	.cfi_restore_state
	.cfi_remember_state
	adrp	x8, __libc_single_threaded
	ldrb	w8, [x8, :lo12:__libc_single_threaded]
	cbz	w8, .LBB54_6
// %bb.4:
	sub	w8, w0, #1
	str	w8, [x19, #8]
	cmp	w0, #1
	b.eq	.LBB54_7
.LBB54_5:
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB54_6:
	.cfi_restore_state
	add	x1, x19, #8
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_acq_rel
                                        // kill: def $w0 killed $w0 def $x0
	cmp	w0, #1
	b.ne	.LBB54_5
.LBB54_7:
	mov	x0, x19
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	b	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE24_M_release_last_use_coldEv
.Lfunc_end54:
	.size	_ZNSt14__basic_futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev, .Lfunc_end54-_ZNSt14__basic_futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev,"axG",@progbits,_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev,comdat
	.weak	_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev // -- Begin function _ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev
	.p2align	2
	.type	_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev,@function
_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev: // @_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev
.Lfunc_begin26:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception26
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
	cbz	x0, .LBB55_7
// %bb.1:
	ldr	x8, [x19, #8]
	cbz	x8, .LBB55_3
// %bb.2:
	ldr	w8, [x8, #8]
	cmp	w8, #1
	b.eq	.LBB55_7
.LBB55_3:
	ldr	x8, [x19, #16]
	str	xzr, [x19, #16]
	str	x8, [sp, #8]
.Ltmp701:
	add	x1, sp, #8
	bl	_ZNSt13__future_base13_State_baseV216_M_break_promiseESt10unique_ptrINS_12_Result_baseENS2_8_DeleterEE
.Ltmp702:
// %bb.4:
	ldr	x0, [sp, #8]
	cbz	x0, .LBB55_6
// %bb.5:
	ldr	x8, [x0]
	ldr	x8, [x8]
.Ltmp704:
	blr	x8
.Ltmp705:
.LBB55_6:
	str	xzr, [sp, #8]
.LBB55_7:
	ldr	x0, [x19, #16]
	cbz	x0, .LBB55_9
// %bb.8:
	ldr	x8, [x0]
	ldr	x8, [x8]
.Ltmp707:
	blr	x8
.Ltmp708:
.LBB55_9:
	ldr	x20, [x19, #8]
	str	xzr, [x19, #16]
	cbz	x20, .LBB55_14
// %bb.10:
	add	x8, x20, #8
	ldar	x0, [x8]
	mov	x8, #4294967297                 // =0x100000001
	cmp	x0, x8
	b.ne	.LBB55_12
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
	b	.LBB55_14
.LBB55_12:
	adrp	x8, __libc_single_threaded
	ldrb	w8, [x8, :lo12:__libc_single_threaded]
	cbz	w8, .LBB55_15
// %bb.13:
	sub	w8, w0, #1
	str	w8, [x20, #8]
	cmp	w0, #1
	b.eq	.LBB55_16
.LBB55_14:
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
.LBB55_15:
	.cfi_restore_state
	add	x1, x20, #8
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_acq_rel
                                        // kill: def $w0 killed $w0 def $x0
	cmp	w0, #1
	b.ne	.LBB55_14
.LBB55_16:
	mov	x0, x20
	bl	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE24_M_release_last_use_coldEv
	b	.LBB55_14
.LBB55_17:
.Ltmp706:
	bl	__clang_call_terminate
.LBB55_18:
.Ltmp703:
	bl	__clang_call_terminate
.LBB55_19:
.Ltmp709:
	bl	__clang_call_terminate
.Lfunc_end55:
	.size	_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev, .Lfunc_end55-_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev
	.cfi_endproc
	.section	.gcc_except_table._ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev,"aG",@progbits,_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev,comdat
	.p2align	2, 0x0
GCC_except_table55:
.Lexception26:
	.byte	255                             // @LPStart Encoding = omit
	.byte	156                             // @TType Encoding = indirect pcrel sdata8
	.uleb128 .Lttbase13-.Lttbaseref13
.Lttbaseref13:
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end26-.Lcst_begin26
.Lcst_begin26:
	.uleb128 .Ltmp701-.Lfunc_begin26        // >> Call Site 1 <<
	.uleb128 .Ltmp702-.Ltmp701              //   Call between .Ltmp701 and .Ltmp702
	.uleb128 .Ltmp703-.Lfunc_begin26        //     jumps to .Ltmp703
	.byte	1                               //   On action: 1
	.uleb128 .Ltmp704-.Lfunc_begin26        // >> Call Site 2 <<
	.uleb128 .Ltmp705-.Ltmp704              //   Call between .Ltmp704 and .Ltmp705
	.uleb128 .Ltmp706-.Lfunc_begin26        //     jumps to .Ltmp706
	.byte	1                               //   On action: 1
	.uleb128 .Ltmp707-.Lfunc_begin26        // >> Call Site 3 <<
	.uleb128 .Ltmp708-.Ltmp707              //   Call between .Ltmp707 and .Ltmp708
	.uleb128 .Ltmp709-.Lfunc_begin26        //     jumps to .Ltmp709
	.byte	1                               //   On action: 1
	.uleb128 .Ltmp708-.Lfunc_begin26        // >> Call Site 4 <<
	.uleb128 .Lfunc_end55-.Ltmp708          //   Call between .Ltmp708 and .Lfunc_end55
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end26:
	.byte	1                               // >> Action Record 1 <<
                                        //   Catch TypeInfo 1
	.byte	0                               //   No further actions
	.p2align	2, 0x0
                                        // >> Catch TypeInfos <<
	.xword	0                               // TypeInfo 1
.Lttbase13:
	.p2align	2, 0x0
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
	cbz	w8, .LBB56_3
// %bb.1:
	ldr	w0, [x19, #12]
	sub	w8, w0, #1
	str	w8, [x19, #12]
	cmp	w0, #1
	b.ne	.LBB56_4
.LBB56_2:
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
.LBB56_3:
	.cfi_restore_state
	add	x1, x19, #12
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_acq_rel
	cmp	w0, #1
	b.eq	.LBB56_2
.LBB56_4:
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end56:
	.size	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE24_M_release_last_use_coldEv, .Lfunc_end56-_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE24_M_release_last_use_coldEv
	.cfi_endproc
                                        // -- End function
	.section	.text._ZSt23__atomic_notify_addressIiEvPKT_b,"axG",@progbits,_ZSt23__atomic_notify_addressIiEvPKT_b,comdat
	.weak	_ZSt23__atomic_notify_addressIiEvPKT_b // -- Begin function _ZSt23__atomic_notify_addressIiEvPKT_b
	.p2align	2
	.type	_ZSt23__atomic_notify_addressIiEvPKT_b,@function
_ZSt23__atomic_notify_addressIiEvPKT_b: // @_ZSt23__atomic_notify_addressIiEvPKT_b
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
	ubfx	x8, x0, #2, #4
	adrp	x9, _ZZNSt8__detail18__waiter_pool_base6_S_forEPKvE3__w
	add	x9, x9, :lo12:_ZZNSt8__detail18__waiter_pool_base6_S_forEPKvE3__w
	mov	x19, x0
	add	x21, x9, x8, lsl #7
	add	x8, x21, #64
	cmp	x8, x0
	b.eq	.LBB57_3
// %bb.1:
	mov	w20, w1
	ldar	w8, [x21]
	cbz	w8, .LBB57_4
.LBB57_2:
	tst	w20, #0x1
	mov	w8, #2147483647                 // =0x7fffffff
	mov	w0, #98                         // =0x62
	csinc	w3, w8, wzr, ne
	mov	x1, x19
	mov	w2, #1                          // =0x1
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
	b	syscall
.LBB57_3:
	.cfi_restore_state
	mov	w0, #1                          // =0x1
	mov	x1, x19
	mov	w20, #1                         // =0x1
	bl	__aarch64_ldadd4_acq_rel
	ldar	w8, [x21]
	cbnz	w8, .LBB57_2
.LBB57_4:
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
.Lfunc_end57:
	.size	_ZSt23__atomic_notify_addressIiEvPKT_b, .Lfunc_end57-_ZSt23__atomic_notify_addressIiEvPKT_b
	.cfi_endproc
                                        // -- End function
	.section	.text._ZSt21__atomic_wait_addressIiZNKSt5latch4waitEvEUlvE_EvPKT_T0_,"axG",@progbits,_ZSt21__atomic_wait_addressIiZNKSt5latch4waitEvEUlvE_EvPKT_T0_,comdat
	.weak	_ZSt21__atomic_wait_addressIiZNKSt5latch4waitEvEUlvE_EvPKT_T0_ // -- Begin function _ZSt21__atomic_wait_addressIiZNKSt5latch4waitEvEUlvE_EvPKT_T0_
	.p2align	2
	.type	_ZSt21__atomic_wait_addressIiZNKSt5latch4waitEvEUlvE_EvPKT_T0_,@function
_ZSt21__atomic_wait_addressIiZNKSt5latch4waitEvEUlvE_EvPKT_T0_: // @_ZSt21__atomic_wait_addressIiZNKSt5latch4waitEvEUlvE_EvPKT_T0_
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
	ubfx	x8, x0, #2, #4
	adrp	x9, _ZZNSt8__detail18__waiter_pool_base6_S_forEPKvE3__w
	add	x9, x9, :lo12:_ZZNSt8__detail18__waiter_pool_base6_S_forEPKvE3__w
	mov	x19, x1
	add	x1, x9, x8, lsl #7
	stp	x1, x0, [sp]
	mov	w0, #1                          // =0x1
	bl	__aarch64_ldadd4_acq_rel
	mov	x0, sp
	mov	x1, x19
	bl	_ZNSt8__detail8__waiterISt17integral_constantIbLb1EEE10_M_do_waitIZNKSt5latch4waitEvEUlvE_EEvT_
	ldr	x1, [sp]
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_rel
	.cfi_def_cfa wsp, 48
	ldp	x29, x30, [sp, #16]             // 16-byte Folded Reload
	ldr	x19, [sp, #32]                  // 8-byte Folded Reload
	add	sp, sp, #48
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end58:
	.size	_ZSt21__atomic_wait_addressIiZNKSt5latch4waitEvEUlvE_EvPKT_T0_, .Lfunc_end58-_ZSt21__atomic_wait_addressIiZNKSt5latch4waitEvEUlvE_EvPKT_T0_
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt8__detail8__waiterISt17integral_constantIbLb1EEE10_M_do_waitIZNKSt5latch4waitEvEUlvE_EEvT_,"axG",@progbits,_ZNSt8__detail8__waiterISt17integral_constantIbLb1EEE10_M_do_waitIZNKSt5latch4waitEvEUlvE_EEvT_,comdat
	.weak	_ZNSt8__detail8__waiterISt17integral_constantIbLb1EEE10_M_do_waitIZNKSt5latch4waitEvEUlvE_EEvT_ // -- Begin function _ZNSt8__detail8__waiterISt17integral_constantIbLb1EEE10_M_do_waitIZNKSt5latch4waitEvEUlvE_EEvT_
	.p2align	2
	.type	_ZNSt8__detail8__waiterISt17integral_constantIbLb1EEE10_M_do_waitIZNKSt5latch4waitEvEUlvE_EEvT_,@function
_ZNSt8__detail8__waiterISt17integral_constantIbLb1EEE10_M_do_waitIZNKSt5latch4waitEvEUlvE_EEvT_: // @_ZNSt8__detail8__waiterISt17integral_constantIbLb1EEE10_M_do_waitIZNKSt5latch4waitEvEUlvE_EEvT_
.Lfunc_begin27:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception27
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
	b	.LBB59_2
.LBB59_1:                               //   in Loop: Header=BB59_2 Depth=1
	ldar	w8, [x19]
	cbz	w8, .LBB59_8
.LBB59_2:                               // =>This Inner Loop Header: Depth=1
	ldr	x0, [x20, #8]
	sub	x2, x29, #4
	mov	x1, x19
	bl	_ZNSt8__detail13__waiter_baseINS_13__waiter_poolEE10_S_do_spinIZNKSt5latch4waitEvEUlvE_NS_21__default_spin_policyEEEbPKiT_RiT0_
	tbnz	w0, #0, .LBB59_8
// %bb.3:                               //   in Loop: Header=BB59_2 Depth=1
	ldr	x1, [x20, #8]
	ldur	w3, [x29, #-4]
	mov	w0, #98                         // =0x62
	mov	w2, wzr
	mov	x4, xzr
	bl	syscall
	cbz	x0, .LBB59_1
// %bb.4:                               //   in Loop: Header=BB59_2 Depth=1
	bl	__errno_location
	ldr	w0, [x0]
	cmp	w0, #4
	b.eq	.LBB59_1
// %bb.5:                               //   in Loop: Header=BB59_2 Depth=1
	cmp	w0, #11
	b.eq	.LBB59_1
// %bb.6:
.Ltmp710:
	bl	_ZSt20__throw_system_errori
.Ltmp711:
// %bb.7:
.LBB59_8:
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
.LBB59_9:
	.cfi_restore_state
.Ltmp712:
	bl	__clang_call_terminate
.Lfunc_end59:
	.size	_ZNSt8__detail8__waiterISt17integral_constantIbLb1EEE10_M_do_waitIZNKSt5latch4waitEvEUlvE_EEvT_, .Lfunc_end59-_ZNSt8__detail8__waiterISt17integral_constantIbLb1EEE10_M_do_waitIZNKSt5latch4waitEvEUlvE_EEvT_
	.cfi_endproc
	.section	.gcc_except_table._ZNSt8__detail8__waiterISt17integral_constantIbLb1EEE10_M_do_waitIZNKSt5latch4waitEvEUlvE_EEvT_,"aG",@progbits,_ZNSt8__detail8__waiterISt17integral_constantIbLb1EEE10_M_do_waitIZNKSt5latch4waitEvEUlvE_EEvT_,comdat
	.p2align	2, 0x0
GCC_except_table59:
.Lexception27:
	.byte	255                             // @LPStart Encoding = omit
	.byte	156                             // @TType Encoding = indirect pcrel sdata8
	.uleb128 .Lttbase14-.Lttbaseref14
.Lttbaseref14:
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end27-.Lcst_begin27
.Lcst_begin27:
	.uleb128 .Ltmp710-.Lfunc_begin27        // >> Call Site 1 <<
	.uleb128 .Ltmp711-.Ltmp710              //   Call between .Ltmp710 and .Ltmp711
	.uleb128 .Ltmp712-.Lfunc_begin27        //     jumps to .Ltmp712
	.byte	1                               //   On action: 1
.Lcst_end27:
	.byte	1                               // >> Action Record 1 <<
                                        //   Catch TypeInfo 1
	.byte	0                               //   No further actions
	.p2align	2, 0x0
                                        // >> Catch TypeInfos <<
	.xword	0                               // TypeInfo 1
.Lttbase14:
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
	cbz	w8, .LBB60_17
// %bb.1:
	mov	x19, x1
	bl	sched_yield
	ldar	w8, [x19]
	cbz	w8, .LBB60_17
// %bb.2:
	bl	sched_yield
	ldar	w8, [x19]
	cbz	w8, .LBB60_17
// %bb.3:
	bl	sched_yield
	ldar	w8, [x19]
	cbz	w8, .LBB60_17
// %bb.4:
	bl	sched_yield
	ldar	w8, [x19]
	cbz	w8, .LBB60_17
// %bb.5:
	bl	sched_yield
	ldar	w8, [x19]
	cbz	w8, .LBB60_17
// %bb.6:
	bl	sched_yield
	ldar	w8, [x19]
	cbz	w8, .LBB60_17
// %bb.7:
	bl	sched_yield
	ldar	w8, [x19]
	cbz	w8, .LBB60_17
// %bb.8:
	bl	sched_yield
	ldar	w8, [x19]
	cbz	w8, .LBB60_17
// %bb.9:
	bl	sched_yield
	ldar	w8, [x19]
	cbz	w8, .LBB60_17
// %bb.10:
	bl	sched_yield
	ldar	w8, [x19]
	cbz	w8, .LBB60_17
// %bb.11:
	bl	sched_yield
	ldar	w8, [x19]
	cbz	w8, .LBB60_17
// %bb.12:
	bl	sched_yield
	ldar	w8, [x19]
	cbz	w8, .LBB60_17
// %bb.13:
	bl	sched_yield
	ldar	w8, [x19]
	cbz	w8, .LBB60_17
// %bb.14:
	bl	sched_yield
	ldar	w8, [x19]
	cbz	w8, .LBB60_17
// %bb.15:
	bl	sched_yield
	ldar	w8, [x19]
	cbz	w8, .LBB60_17
// %bb.16:
	bl	sched_yield
	mov	w0, wzr
	b	.LBB60_18
.LBB60_17:
	mov	w0, #1                          // =0x1
.LBB60_18:
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end60:
	.size	_ZNSt8__detail13__waiter_baseINS_13__waiter_poolEE10_S_do_spinIZNKSt5latch4waitEvEUlvE_NS_21__default_spin_policyEEEbPKiT_RiT0_, .Lfunc_end60-_ZNSt8__detail13__waiter_baseINS_13__waiter_poolEE10_S_do_spinIZNKSt5latch4waitEvEUlvE_NS_21__default_spin_policyEEEbPKiT_RiT0_
	.cfi_endproc
                                        // -- End function
	.section	.text._ZN8countingD0Ev,"axG",@progbits,_ZN8countingD0Ev,comdat
	.weak	_ZN8countingD0Ev                // -- Begin function _ZN8countingD0Ev
	.p2align	2
	.type	_ZN8countingD0Ev,@function
_ZN8countingD0Ev:                       // @_ZN8countingD0Ev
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
	bl	_ZNSt3pmr15memory_resourceD2Ev
	mov	x0, x19
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	b	_ZdlPv
.Lfunc_end61:
	.size	_ZN8countingD0Ev, .Lfunc_end61-_ZN8countingD0Ev
	.cfi_endproc
                                        // -- End function
	.section	.text._ZN8counting11do_allocateEmm,"axG",@progbits,_ZN8counting11do_allocateEmm,comdat
	.weak	_ZN8counting11do_allocateEmm    // -- Begin function _ZN8counting11do_allocateEmm
	.p2align	2
	.type	_ZN8counting11do_allocateEmm,@function
_ZN8counting11do_allocateEmm:           // @_ZN8counting11do_allocateEmm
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
	ldr	w8, [x0, #8]
	ldr	x9, [x0, #16]
	mov	x19, x2
	mov	x20, x1
	add	w8, w8, #1
	add	x9, x9, x1
	str	w8, [x0, #8]
	str	x9, [x0, #16]
	bl	_ZNSt3pmr19new_delete_resourceEv
	ldr	x8, [x0]
	mov	x1, x20
	ldr	x3, [x8, #16]
	mov	x2, x19
	.cfi_def_cfa wsp, 32
	ldp	x20, x19, [sp, #16]             // 16-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w30
	.cfi_restore w29
	br	x3
.Lfunc_end62:
	.size	_ZN8counting11do_allocateEmm, .Lfunc_end62-_ZN8counting11do_allocateEmm
	.cfi_endproc
                                        // -- End function
	.section	.text._ZN8counting13do_deallocateEPvmm,"axG",@progbits,_ZN8counting13do_deallocateEPvmm,comdat
	.weak	_ZN8counting13do_deallocateEPvmm // -- Begin function _ZN8counting13do_deallocateEPvmm
	.p2align	2
	.type	_ZN8counting13do_deallocateEPvmm,@function
_ZN8counting13do_deallocateEPvmm:       // @_ZN8counting13do_deallocateEPvmm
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
	ldr	w8, [x0, #12]
	ldr	x9, [x0, #16]
	mov	x19, x3
	mov	x20, x2
	mov	x21, x1
	add	w8, w8, #1
	sub	x9, x9, x2
	str	w8, [x0, #12]
	str	x9, [x0, #16]
	bl	_ZNSt3pmr19new_delete_resourceEv
	ldr	x8, [x0]
	mov	x1, x21
	mov	x2, x20
	ldr	x4, [x8, #24]
	mov	x3, x19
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
	br	x4
.Lfunc_end63:
	.size	_ZN8counting13do_deallocateEPvmm, .Lfunc_end63-_ZN8counting13do_deallocateEPvmm
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNK8counting11do_is_equalERKNSt3pmr15memory_resourceE,"axG",@progbits,_ZNK8counting11do_is_equalERKNSt3pmr15memory_resourceE,comdat
	.weak	_ZNK8counting11do_is_equalERKNSt3pmr15memory_resourceE // -- Begin function _ZNK8counting11do_is_equalERKNSt3pmr15memory_resourceE
	.p2align	2
	.type	_ZNK8counting11do_is_equalERKNSt3pmr15memory_resourceE,@function
_ZNK8counting11do_is_equalERKNSt3pmr15memory_resourceE: // @_ZNK8counting11do_is_equalERKNSt3pmr15memory_resourceE
	.cfi_startproc
// %bb.0:
	cmp	x0, x1
	cset	w0, eq
	ret
.Lfunc_end64:
	.size	_ZNK8counting11do_is_equalERKNSt3pmr15memory_resourceE, .Lfunc_end64-_ZNK8counting11do_is_equalERKNSt3pmr15memory_resourceE
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt6vectorIiNSt3pmr21polymorphic_allocatorIiEEE17_M_realloc_insertIJRKiEEEvN9__gnu_cxx17__normal_iteratorIPiS3_EEDpOT_,"axG",@progbits,_ZNSt6vectorIiNSt3pmr21polymorphic_allocatorIiEEE17_M_realloc_insertIJRKiEEEvN9__gnu_cxx17__normal_iteratorIPiS3_EEDpOT_,comdat
	.weak	_ZNSt6vectorIiNSt3pmr21polymorphic_allocatorIiEEE17_M_realloc_insertIJRKiEEEvN9__gnu_cxx17__normal_iteratorIPiS3_EEDpOT_ // -- Begin function _ZNSt6vectorIiNSt3pmr21polymorphic_allocatorIiEEE17_M_realloc_insertIJRKiEEEvN9__gnu_cxx17__normal_iteratorIPiS3_EEDpOT_
	.p2align	2
	.type	_ZNSt6vectorIiNSt3pmr21polymorphic_allocatorIiEEE17_M_realloc_insertIJRKiEEEvN9__gnu_cxx17__normal_iteratorIPiS3_EEDpOT_,@function
_ZNSt6vectorIiNSt3pmr21polymorphic_allocatorIiEEE17_M_realloc_insertIJRKiEEEvN9__gnu_cxx17__normal_iteratorIPiS3_EEDpOT_: // @_ZNSt6vectorIiNSt3pmr21polymorphic_allocatorIiEEE17_M_realloc_insertIJRKiEEEvN9__gnu_cxx17__normal_iteratorIPiS3_EEDpOT_
.Lfunc_begin28:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception28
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
	ldp	x20, x25, [x0, #8]
	mov	x9, #9223372036854775804        // =0x7ffffffffffffffc
	sub	x8, x25, x20
	cmp	x8, x9
	b.eq	.LBB65_22
// %bb.1:
	asr	x8, x8, #2
	mov	x11, #2305843009213693951       // =0x1fffffffffffffff
	sub	x26, x1, x20
	asr	x27, x26, #2
	mov	x23, x2
	mov	x19, x0
	cmp	x8, #1
	mov	x22, x1
	csinc	x9, x8, xzr, hi
	adds	x10, x9, x8
	cmp	x10, x11
	csel	x10, x10, x11, lo
	cmn	x9, x8
	csel	x24, x11, x10, hs
	cbz	x24, .LBB65_3
// %bb.2:
	ldr	x0, [x19]
	lsl	x1, x24, #2
	mov	w2, #4                          // =0x4
	ldr	x8, [x0]
	ldr	x8, [x8, #16]
	blr	x8
	mov	x21, x0
	b	.LBB65_4
.LBB65_3:
	mov	x21, xzr
.LBB65_4:
	ldr	w8, [x23]
	cmp	x20, x22
	str	w8, [x21, x27, lsl #2]
	mov	x8, x21
	b.eq	.LBB65_11
// %bb.5:
	sub	x10, x26, #4
	mov	x8, x21
	mov	x9, x20
	cmp	x10, #28
	b.lo	.LBB65_10
// %bb.6:
	sub	x8, x21, x20
	mov	x9, x20
	cmp	x8, #32
	mov	x8, x21
	b.lo	.LBB65_10
// %bb.7:
	lsr	x8, x10, #2
	add	x12, x20, #16
	add	x13, x21, #16
	add	x10, x8, #1
	and	x11, x10, #0x7ffffffffffffff8
	lsl	x9, x11, #2
	mov	x14, x11
	add	x8, x21, x9
	add	x9, x20, x9
.LBB65_8:                               // =>This Inner Loop Header: Depth=1
	ldp	q0, q1, [x12, #-16]
	subs	x14, x14, #8
	add	x12, x12, #32
	stp	q0, q1, [x13, #-16]
	add	x13, x13, #32
	b.ne	.LBB65_8
// %bb.9:
	cmp	x10, x11
	b.eq	.LBB65_11
.LBB65_10:                              // =>This Inner Loop Header: Depth=1
	ldr	w10, [x9], #4
	cmp	x9, x22
	str	w10, [x8], #4
	b.ne	.LBB65_10
.LBB65_11:
	subs	x9, x25, x22
	add	x23, x8, #4
	b.eq	.LBB65_19
// %bb.12:
	sub	x10, x9, #4
	cmp	x10, #28
	b.hs	.LBB65_14
// %bb.13:
	mov	x9, x22
	b	.LBB65_18
.LBB65_14:
	sub	x9, x8, x22
	add	x9, x9, #4
	cmp	x9, #32
	mov	x9, x22
	b.lo	.LBB65_18
// %bb.15:
	lsr	x9, x10, #2
	add	x12, x22, #16
	add	x8, x8, #20
	add	x10, x9, #1
	and	x11, x10, #0x7ffffffffffffff8
	lsl	x9, x11, #2
	mov	x13, x11
	add	x23, x23, x9
	add	x9, x22, x9
.LBB65_16:                              // =>This Inner Loop Header: Depth=1
	ldp	q0, q1, [x12, #-16]
	subs	x13, x13, #8
	add	x12, x12, #32
	stp	q0, q1, [x8, #-16]
	add	x8, x8, #32
	b.ne	.LBB65_16
// %bb.17:
	cmp	x10, x11
	b.eq	.LBB65_19
.LBB65_18:                              // =>This Inner Loop Header: Depth=1
	ldr	w8, [x9], #4
	cmp	x9, x25
	str	w8, [x23], #4
	b.ne	.LBB65_18
.LBB65_19:
	cbz	x20, .LBB65_21
// %bb.20:
	ldr	x0, [x19]
	ldr	x9, [x19, #24]
	ldr	x8, [x0]
	sub	x2, x9, x20
	ldr	x8, [x8, #24]
.Ltmp713:
	mov	x1, x20
	mov	w3, #4                          // =0x4
	blr	x8
.Ltmp714:
.LBB65_21:
	add	x8, x21, x24, lsl #2
	stp	x21, x23, [x19, #8]
	str	x8, [x19, #24]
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
.LBB65_22:
	.cfi_restore_state
	adrp	x0, .L.str.21
	add	x0, x0, :lo12:.L.str.21
	bl	_ZSt20__throw_length_errorPKc
.LBB65_23:
.Ltmp715:
	bl	__clang_call_terminate
.Lfunc_end65:
	.size	_ZNSt6vectorIiNSt3pmr21polymorphic_allocatorIiEEE17_M_realloc_insertIJRKiEEEvN9__gnu_cxx17__normal_iteratorIPiS3_EEDpOT_, .Lfunc_end65-_ZNSt6vectorIiNSt3pmr21polymorphic_allocatorIiEEE17_M_realloc_insertIJRKiEEEvN9__gnu_cxx17__normal_iteratorIPiS3_EEDpOT_
	.cfi_endproc
	.section	.gcc_except_table._ZNSt6vectorIiNSt3pmr21polymorphic_allocatorIiEEE17_M_realloc_insertIJRKiEEEvN9__gnu_cxx17__normal_iteratorIPiS3_EEDpOT_,"aG",@progbits,_ZNSt6vectorIiNSt3pmr21polymorphic_allocatorIiEEE17_M_realloc_insertIJRKiEEEvN9__gnu_cxx17__normal_iteratorIPiS3_EEDpOT_,comdat
	.p2align	2, 0x0
GCC_except_table65:
.Lexception28:
	.byte	255                             // @LPStart Encoding = omit
	.byte	156                             // @TType Encoding = indirect pcrel sdata8
	.uleb128 .Lttbase15-.Lttbaseref15
.Lttbaseref15:
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end28-.Lcst_begin28
.Lcst_begin28:
	.uleb128 .Lfunc_begin28-.Lfunc_begin28  // >> Call Site 1 <<
	.uleb128 .Ltmp713-.Lfunc_begin28        //   Call between .Lfunc_begin28 and .Ltmp713
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp713-.Lfunc_begin28        // >> Call Site 2 <<
	.uleb128 .Ltmp714-.Ltmp713              //   Call between .Ltmp713 and .Ltmp714
	.uleb128 .Ltmp715-.Lfunc_begin28        //     jumps to .Ltmp715
	.byte	1                               //   On action: 1
	.uleb128 .Ltmp714-.Lfunc_begin28        // >> Call Site 3 <<
	.uleb128 .Lfunc_end65-.Ltmp714          //   Call between .Ltmp714 and .Lfunc_end65
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end28:
	.byte	1                               // >> Action Record 1 <<
                                        //   Catch TypeInfo 1
	.byte	0                               //   No further actions
	.p2align	2, 0x0
                                        // >> Catch TypeInfos <<
	.xword	0                               // TypeInfo 1
.Lttbase15:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEE10_M_replaceEmmPKcm,"axG",@progbits,_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEE10_M_replaceEmmPKcm,comdat
	.weak	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEE10_M_replaceEmmPKcm // -- Begin function _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEE10_M_replaceEmmPKcm
	.p2align	2
	.type	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEE10_M_replaceEmmPKcm,@function
_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEE10_M_replaceEmmPKcm: // @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEE10_M_replaceEmmPKcm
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
	ldr	x8, [x0, #16]
	mov	x9, #9223372036854775807        // =0x7fffffffffffffff
	sub	x10, x2, x8
	add	x9, x10, x9
	cmp	x9, x4
	b.lo	.LBB66_17
// %bb.1:
	mov	x10, x0
	sub	x12, x4, x2
	mov	x19, x0
	ldr	x11, [x10, #24]!
	ldur	x9, [x10, #-16]
	add	x21, x12, x8
	cmp	x9, x10
	mov	w10, #15                        // =0xf
	csel	x10, x10, x11, eq
	cmp	x21, x10
	b.ls	.LBB66_3
// %bb.2:
	mov	x0, x19
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEE9_M_mutateEmmPKcm
	b	.LBB66_14
.LBB66_3:
	add	x10, x2, x1
	cmp	x9, x3
	add	x20, x9, x1
	sub	x5, x8, x10
	b.hi	.LBB66_5
// %bb.4:
	add	x9, x9, x8
	cmp	x9, x3
	b.hs	.LBB66_16
.LBB66_5:
	cmp	x4, x2
	b.eq	.LBB66_10
// %bb.6:
	cmp	x8, x10
	b.eq	.LBB66_10
// %bb.7:
	cbz	x5, .LBB66_10
// %bb.8:
	cmp	x5, #1
	b.ne	.LBB66_15
// %bb.9:
	ldrb	w8, [x20, x2]
	strb	w8, [x20, x4]
.LBB66_10:
	cbz	x4, .LBB66_14
.LBB66_11:
	cmp	x4, #1
	b.ne	.LBB66_13
// %bb.12:
	ldrb	w8, [x3]
	strb	w8, [x20]
	b	.LBB66_14
.LBB66_13:
	mov	x0, x20
	mov	x1, x3
	mov	x2, x4
	bl	memcpy
.LBB66_14:
	ldr	x8, [x19, #8]
	str	x21, [x19, #16]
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
.LBB66_15:
	.cfi_restore_state
	add	x0, x20, x4
	add	x1, x20, x2
	mov	x2, x5
	mov	x22, x4
	mov	x23, x3
	bl	memmove
	mov	x3, x23
	mov	x4, x22
	cbnz	x4, .LBB66_11
	b	.LBB66_14
.LBB66_16:
	mov	x0, x19
	mov	x1, x20
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEE15_M_replace_coldEPcmPKcmm
	b	.LBB66_14
.LBB66_17:
	adrp	x0, .L.str.22
	add	x0, x0, :lo12:.L.str.22
	bl	_ZSt20__throw_length_errorPKc
.Lfunc_end66:
	.size	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEE10_M_replaceEmmPKcm, .Lfunc_end66-_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEE10_M_replaceEmmPKcm
	.cfi_endproc
                                        // -- End function
	.section	.text.unlikely._ZNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEE15_M_replace_coldEPcmPKcmm,"axG",@progbits,_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEE15_M_replace_coldEPcmPKcmm,comdat
	.weak	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEE15_M_replace_coldEPcmPKcmm // -- Begin function _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEE15_M_replace_coldEPcmPKcmm
	.p2align	2
	.type	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEE15_M_replace_coldEPcmPKcmm,@function
_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEE15_M_replace_coldEPcmPKcmm: // @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEE15_M_replace_coldEPcmPKcmm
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
	sub	x8, x4, #1
	mov	x23, x5
	mov	x19, x4
	mov	x21, x3
	mov	x22, x2
	cmp	x8, x2
	mov	x20, x1
	b.hs	.LBB67_4
// %bb.1:
	cmp	x19, #1
	b.ne	.LBB67_3
// %bb.2:
	ldrb	w8, [x21]
	strb	w8, [x20]
	b	.LBB67_4
.LBB67_3:
	mov	x0, x20
	mov	x1, x21
	mov	x2, x19
	bl	memmove
.LBB67_4:
	cmp	x19, x22
	b.eq	.LBB67_9
// %bb.5:
	cbz	x23, .LBB67_9
// %bb.6:
	cmp	x23, #1
	b.ne	.LBB67_8
// %bb.7:
	ldrb	w8, [x20, x22]
	strb	w8, [x20, x19]
	b	.LBB67_9
.LBB67_8:
	add	x0, x20, x19
	add	x1, x20, x22
	mov	x2, x23
	bl	memmove
.LBB67_9:
	subs	x8, x19, x22
	b.ls	.LBB67_20
// %bb.10:
	add	x10, x21, x19
	add	x9, x20, x22
	cmp	x10, x9
	b.ls	.LBB67_15
// %bb.11:
	subs	x22, x9, x21
	b.ls	.LBB67_17
// %bb.12:
	b.eq	.LBB67_24
// %bb.13:
	cmp	x22, #1
	b.ne	.LBB67_23
// %bb.14:
	ldrb	w8, [x21]
	strb	w8, [x20]
	b	.LBB67_24
.LBB67_15:
	cmp	x19, #1
	b.ne	.LBB67_21
// %bb.16:
	ldrb	w8, [x21]
	b	.LBB67_19
.LBB67_17:
	cmp	x19, #1
	b.ne	.LBB67_22
// %bb.18:
	ldrb	w8, [x21, x8]
.LBB67_19:
	strb	w8, [x20]
.LBB67_20:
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
.LBB67_21:
	.cfi_restore_state
	.cfi_remember_state
	mov	x0, x20
	mov	x1, x21
	mov	x2, x19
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
	b	memmove
.LBB67_22:
	.cfi_restore_state
	.cfi_remember_state
	add	x1, x21, x8
	mov	x0, x20
	mov	x2, x19
	.cfi_def_cfa wsp, 64
	b	.LBB67_28
.LBB67_23:
	.cfi_restore_state
	mov	x0, x20
	mov	x1, x21
	mov	x2, x22
	bl	memmove
.LBB67_24:
	subs	x2, x19, x22
	b.eq	.LBB67_20
// %bb.25:
	cmp	x2, #1
	b.ne	.LBB67_27
// %bb.26:
	ldrb	w8, [x20, x19]
	strb	w8, [x20, x22]
	b	.LBB67_20
.LBB67_27:
	add	x0, x20, x22
	add	x1, x20, x19
	.cfi_def_cfa wsp, 64
.LBB67_28:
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
	b	memcpy
.Lfunc_end67:
	.size	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEE15_M_replace_coldEPcmPKcmm, .Lfunc_end67-_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEE15_M_replace_coldEPcmPKcmm
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEE9_M_mutateEmmPKcm,"axG",@progbits,_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEE9_M_mutateEmmPKcm,comdat
	.weak	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEE9_M_mutateEmmPKcm // -- Begin function _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEE9_M_mutateEmmPKcm
	.p2align	2
	.type	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEE9_M_mutateEmmPKcm,@function
_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEE9_M_mutateEmmPKcm: // @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEE9_M_mutateEmmPKcm
.Lfunc_begin29:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception29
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
	mov	x26, x0
	sub	x8, x4, x2
	ldr	x9, [x26, #24]!
	ldp	x10, x27, [x26, #-16]
	add	x25, x8, x27
	cmp	x10, x26
	mov	w8, #15                         // =0xf
	csel	x8, x8, x9, eq
	tbnz	x25, #63, .LBB68_20
// %bb.1:
	mov	x20, x4
	mov	x24, x3
	mov	x21, x2
	mov	x19, x0
	mov	x22, x1
	cmp	x25, x8
	b.ls	.LBB68_3
// %bb.2:
	lsl	x8, x8, #1
	mov	x9, #9223372036854775807        // =0x7fffffffffffffff
	cmp	x8, x9
	csel	x9, x8, x9, lo
	cmp	x25, x8
	csel	x25, x9, x25, lo
.LBB68_3:
	ldr	x0, [x19]
	add	x1, x25, #1
	mov	w2, #1                          // =0x1
	ldr	x8, [x0]
	ldr	x8, [x8, #16]
	blr	x8
	mov	x23, x0
	cbz	x22, .LBB68_6
// %bb.4:
	ldr	x1, [x19, #8]
	cmp	x22, #1
	b.ne	.LBB68_7
// %bb.5:
	ldrb	w8, [x1]
	strb	w8, [x23]
.LBB68_6:
	add	x28, x21, x22
	cbnz	x24, .LBB68_8
	b	.LBB68_11
.LBB68_7:
	mov	x0, x23
	mov	x2, x22
	bl	memcpy
	add	x28, x21, x22
	cbz	x24, .LBB68_11
.LBB68_8:
	cbz	x20, .LBB68_11
// %bb.9:
	cmp	x20, #1
	b.ne	.LBB68_15
// %bb.10:
	ldrb	w8, [x24]
	strb	w8, [x23, x22]
.LBB68_11:
	cmp	x27, x28
	b.eq	.LBB68_17
.LBB68_12:
	sub	x2, x27, x28
	cbz	x2, .LBB68_17
// %bb.13:
	ldr	x8, [x19, #8]
	cmp	x2, #1
	add	x9, x23, x22
	add	x10, x22, x21
	b.ne	.LBB68_16
// %bb.14:
	ldrb	w8, [x8, x10]
	strb	w8, [x9, x20]
	b	.LBB68_17
.LBB68_15:
	add	x0, x23, x22
	mov	x1, x24
	mov	x2, x20
	bl	memcpy
	cmp	x27, x28
	b.ne	.LBB68_12
	b	.LBB68_17
.LBB68_16:
	add	x0, x9, x20
	add	x1, x8, x10
	bl	memcpy
.LBB68_17:
	ldr	x1, [x19, #8]
	cmp	x1, x26
	b.eq	.LBB68_19
// %bb.18:
	ldr	x0, [x19]
	ldr	x9, [x19, #24]
	ldr	x8, [x0]
	ldr	x8, [x8, #24]
.Ltmp716:
	add	x2, x9, #1
	mov	w3, #1                          // =0x1
	blr	x8
.Ltmp717:
.LBB68_19:
	str	x23, [x19, #8]
	str	x25, [x19, #24]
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
.LBB68_20:
	.cfi_restore_state
	adrp	x0, .L.str.19
	add	x0, x0, :lo12:.L.str.19
	bl	_ZSt20__throw_length_errorPKc
.LBB68_21:
.Ltmp718:
	bl	__clang_call_terminate
.Lfunc_end68:
	.size	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEE9_M_mutateEmmPKcm, .Lfunc_end68-_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEE9_M_mutateEmmPKcm
	.cfi_endproc
	.section	.gcc_except_table._ZNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEE9_M_mutateEmmPKcm,"aG",@progbits,_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEE9_M_mutateEmmPKcm,comdat
	.p2align	2, 0x0
GCC_except_table68:
.Lexception29:
	.byte	255                             // @LPStart Encoding = omit
	.byte	156                             // @TType Encoding = indirect pcrel sdata8
	.uleb128 .Lttbase16-.Lttbaseref16
.Lttbaseref16:
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end29-.Lcst_begin29
.Lcst_begin29:
	.uleb128 .Lfunc_begin29-.Lfunc_begin29  // >> Call Site 1 <<
	.uleb128 .Ltmp716-.Lfunc_begin29        //   Call between .Lfunc_begin29 and .Ltmp716
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp716-.Lfunc_begin29        // >> Call Site 2 <<
	.uleb128 .Ltmp717-.Ltmp716              //   Call between .Ltmp716 and .Ltmp717
	.uleb128 .Ltmp718-.Lfunc_begin29        //     jumps to .Ltmp718
	.byte	1                               //   On action: 1
	.uleb128 .Ltmp717-.Lfunc_begin29        // >> Call Site 3 <<
	.uleb128 .Lfunc_end68-.Ltmp717          //   Call between .Ltmp717 and .Lfunc_end68
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end29:
	.byte	1                               // >> Action Record 1 <<
                                        //   Catch TypeInfo 1
	.byte	0                               //   No further actions
	.p2align	2, 0x0
                                        // >> Catch TypeInfos <<
	.xword	0                               // TypeInfo 1
.Lttbase16:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE8_M_eraseEPSt13_Rb_tree_nodeISA_E,"axG",@progbits,_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE8_M_eraseEPSt13_Rb_tree_nodeISA_E,comdat
	.weak	_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE8_M_eraseEPSt13_Rb_tree_nodeISA_E // -- Begin function _ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE8_M_eraseEPSt13_Rb_tree_nodeISA_E
	.p2align	2
	.type	_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE8_M_eraseEPSt13_Rb_tree_nodeISA_E,@function
_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE8_M_eraseEPSt13_Rb_tree_nodeISA_E: // @_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE8_M_eraseEPSt13_Rb_tree_nodeISA_E
.Lfunc_begin30:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception30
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
	mov	x20, x1
	mov	x19, x0
	b	.LBB69_2
.LBB69_1:                               //   in Loop: Header=BB69_2 Depth=1
	ldr	x0, [x19]
	ldr	x8, [x0]
	ldr	x8, [x8, #24]
.Ltmp722:
	mov	x1, x20
	mov	w2, #80                         // =0x50
	mov	w3, #8                          // =0x8
	blr	x8
.Ltmp723:
	mov	x20, x21
.LBB69_2:                               // =>This Inner Loop Header: Depth=1
	cbz	x20, .LBB69_5
// %bb.3:                               //   in Loop: Header=BB69_2 Depth=1
	ldr	x1, [x20, #24]
	mov	x0, x19
	bl	_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE8_M_eraseEPSt13_Rb_tree_nodeISA_E
	ldr	x1, [x20, #48]
	add	x8, x20, #64
	ldr	x21, [x20, #16]
	cmp	x1, x8
	b.eq	.LBB69_1
// %bb.4:                               //   in Loop: Header=BB69_2 Depth=1
	ldr	x0, [x20, #40]
	ldr	x9, [x20, #64]
	ldr	x8, [x0]
	ldr	x8, [x8, #24]
.Ltmp719:
	add	x2, x9, #1
	mov	w3, #1                          // =0x1
	blr	x8
.Ltmp720:
	b	.LBB69_1
.LBB69_5:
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
.LBB69_6:
	.cfi_restore_state
.Ltmp721:
	bl	__clang_call_terminate
.LBB69_7:
.Ltmp724:
	bl	__clang_call_terminate
.Lfunc_end69:
	.size	_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE8_M_eraseEPSt13_Rb_tree_nodeISA_E, .Lfunc_end69-_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE8_M_eraseEPSt13_Rb_tree_nodeISA_E
	.cfi_endproc
	.section	.gcc_except_table._ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE8_M_eraseEPSt13_Rb_tree_nodeISA_E,"aG",@progbits,_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE8_M_eraseEPSt13_Rb_tree_nodeISA_E,comdat
	.p2align	2, 0x0
GCC_except_table69:
.Lexception30:
	.byte	255                             // @LPStart Encoding = omit
	.byte	156                             // @TType Encoding = indirect pcrel sdata8
	.uleb128 .Lttbase17-.Lttbaseref17
.Lttbaseref17:
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end30-.Lcst_begin30
.Lcst_begin30:
	.uleb128 .Ltmp722-.Lfunc_begin30        // >> Call Site 1 <<
	.uleb128 .Ltmp723-.Ltmp722              //   Call between .Ltmp722 and .Ltmp723
	.uleb128 .Ltmp724-.Lfunc_begin30        //     jumps to .Ltmp724
	.byte	1                               //   On action: 1
	.uleb128 .Ltmp723-.Lfunc_begin30        // >> Call Site 2 <<
	.uleb128 .Ltmp719-.Ltmp723              //   Call between .Ltmp723 and .Ltmp719
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp719-.Lfunc_begin30        // >> Call Site 3 <<
	.uleb128 .Ltmp720-.Ltmp719              //   Call between .Ltmp719 and .Ltmp720
	.uleb128 .Ltmp721-.Lfunc_begin30        //     jumps to .Ltmp721
	.byte	1                               //   On action: 1
.Lcst_end30:
	.byte	1                               // >> Action Record 1 <<
                                        //   Catch TypeInfo 1
	.byte	0                               //   No further actions
	.p2align	2, 0x0
                                        // >> Catch TypeInfos <<
	.xword	0                               // TypeInfo 1
.Lttbase17:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZNSt12system_errorC2ESt10error_codePKc,"axG",@progbits,_ZNSt12system_errorC2ESt10error_codePKc,comdat
	.weak	_ZNSt12system_errorC2ESt10error_codePKc // -- Begin function _ZNSt12system_errorC2ESt10error_codePKc
	.p2align	2
	.type	_ZNSt12system_errorC2ESt10error_codePKc,@function
_ZNSt12system_errorC2ESt10error_codePKc: // @_ZNSt12system_errorC2ESt10error_codePKc
.Lfunc_begin31:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception31
// %bb.0:
	sub	sp, sp, #176
	.cfi_def_cfa_offset 176
	stp	x29, x30, [sp, #96]             // 16-byte Folded Spill
	stp	x26, x25, [sp, #112]            // 16-byte Folded Spill
	stp	x24, x23, [sp, #128]            // 16-byte Folded Spill
	stp	x22, x21, [sp, #144]            // 16-byte Folded Spill
	stp	x20, x19, [sp, #160]            // 16-byte Folded Spill
	add	x29, sp, #96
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
	.cfi_remember_state
	ldr	x8, [x2]
	mov	x21, x0
	mov	x0, x2
	mov	x23, x3
	mov	x19, x2
	mov	x20, x1
	ldr	x9, [x8, #32]
	mov	x8, sp
	blr	x9
.Ltmp725:
	adrp	x3, .L.str.23
	add	x3, x3, :lo12:.L.str.23
	mov	x0, sp
	mov	x1, xzr
	mov	x2, xzr
	mov	w4, #2                          // =0x2
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEmmPKcm
.Ltmp726:
// %bb.1:
	add	x8, sp, #32
	mov	x24, x0
	add	x22, x8, #16
	str	x22, [sp, #32]
	ldr	x1, [x24], #16
	cmp	x1, x24
	b.eq	.LBB70_3
// %bb.2:
	ldr	x8, [x0, #16]
	str	x1, [sp, #32]
	str	x8, [sp, #48]
	ldr	x25, [x0, #8]
	b	.LBB70_4
.LBB70_3:
	ldr	x25, [x0, #8]
	mov	x26, x0
	mov	x0, x22
	add	x2, x25, #1
	bl	memcpy
	mov	x0, x26
.LBB70_4:
	str	x25, [sp, #40]
	stp	x24, xzr, [x0]
	strb	wzr, [x0, #16]
	mov	x0, x23
	bl	strlen
	mov	x4, x0
.Ltmp728:
	add	x0, sp, #32
	mov	x1, xzr
	mov	x2, xzr
	mov	x3, x23
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEmmPKcm
.Ltmp729:
// %bb.5:
	sub	x8, x29, #32
	mov	x24, x0
	add	x23, x8, #16
	stur	x23, [x29, #-32]
	ldr	x1, [x24], #16
	cmp	x1, x24
	b.eq	.LBB70_7
// %bb.6:
	ldr	x8, [x0, #16]
	stur	x1, [x29, #-32]
	stur	x8, [x29, #-16]
	ldr	x25, [x0, #8]
	b	.LBB70_8
.LBB70_7:
	ldr	x25, [x0, #8]
	mov	x26, x0
	mov	x0, x23
	add	x2, x25, #1
	bl	memcpy
	mov	x0, x26
.LBB70_8:
	stur	x25, [x29, #-24]
	stp	x24, xzr, [x0]
	strb	wzr, [x0, #16]
.Ltmp731:
	sub	x1, x29, #32
	mov	x0, x21
	bl	_ZNSt13runtime_errorC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
.Ltmp732:
// %bb.9:
	ldur	x0, [x29, #-32]
	cmp	x0, x23
	b.eq	.LBB70_11
// %bb.10:
	bl	_ZdlPv
.LBB70_11:
	ldr	x0, [sp, #32]
	cmp	x0, x22
	b.eq	.LBB70_13
// %bb.12:
	bl	_ZdlPv
.LBB70_13:
	ldr	x0, [sp]
	mov	x8, sp
	add	x8, x8, #16
	cmp	x0, x8
	b.eq	.LBB70_15
// %bb.14:
	bl	_ZdlPv
.LBB70_15:
	adrp	x8, _ZTVSt12system_error+16
	add	x8, x8, :lo12:_ZTVSt12system_error+16
	str	x8, [x21]
	stp	x20, x19, [x21, #16]
	.cfi_def_cfa wsp, 176
	ldp	x20, x19, [sp, #160]            // 16-byte Folded Reload
	ldp	x22, x21, [sp, #144]            // 16-byte Folded Reload
	ldp	x24, x23, [sp, #128]            // 16-byte Folded Reload
	ldp	x26, x25, [sp, #112]            // 16-byte Folded Reload
	ldp	x29, x30, [sp, #96]             // 16-byte Folded Reload
	add	sp, sp, #176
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
.LBB70_16:
	.cfi_restore_state
.Ltmp733:
	ldur	x8, [x29, #-32]
	mov	x19, x0
	cmp	x8, x23
	b.eq	.LBB70_19
// %bb.17:
	mov	x0, x8
	bl	_ZdlPv
	b	.LBB70_19
.LBB70_18:
.Ltmp730:
	mov	x19, x0
.LBB70_19:
	ldr	x0, [sp, #32]
	cmp	x0, x22
	b.eq	.LBB70_22
// %bb.20:
	bl	_ZdlPv
	b	.LBB70_22
.LBB70_21:
.Ltmp727:
	mov	x19, x0
.LBB70_22:
	ldr	x0, [sp]
	mov	x8, sp
	add	x8, x8, #16
	cmp	x0, x8
	b.eq	.LBB70_24
// %bb.23:
	bl	_ZdlPv
.LBB70_24:
	mov	x0, x19
	bl	_Unwind_Resume
.Lfunc_end70:
	.size	_ZNSt12system_errorC2ESt10error_codePKc, .Lfunc_end70-_ZNSt12system_errorC2ESt10error_codePKc
	.cfi_endproc
	.section	.gcc_except_table._ZNSt12system_errorC2ESt10error_codePKc,"aG",@progbits,_ZNSt12system_errorC2ESt10error_codePKc,comdat
	.p2align	2, 0x0
GCC_except_table70:
.Lexception31:
	.byte	255                             // @LPStart Encoding = omit
	.byte	255                             // @TType Encoding = omit
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end31-.Lcst_begin31
.Lcst_begin31:
	.uleb128 .Lfunc_begin31-.Lfunc_begin31  // >> Call Site 1 <<
	.uleb128 .Ltmp725-.Lfunc_begin31        //   Call between .Lfunc_begin31 and .Ltmp725
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp725-.Lfunc_begin31        // >> Call Site 2 <<
	.uleb128 .Ltmp726-.Ltmp725              //   Call between .Ltmp725 and .Ltmp726
	.uleb128 .Ltmp727-.Lfunc_begin31        //     jumps to .Ltmp727
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp726-.Lfunc_begin31        // >> Call Site 3 <<
	.uleb128 .Ltmp728-.Ltmp726              //   Call between .Ltmp726 and .Ltmp728
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp728-.Lfunc_begin31        // >> Call Site 4 <<
	.uleb128 .Ltmp729-.Ltmp728              //   Call between .Ltmp728 and .Ltmp729
	.uleb128 .Ltmp730-.Lfunc_begin31        //     jumps to .Ltmp730
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp729-.Lfunc_begin31        // >> Call Site 5 <<
	.uleb128 .Ltmp731-.Ltmp729              //   Call between .Ltmp729 and .Ltmp731
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp731-.Lfunc_begin31        // >> Call Site 6 <<
	.uleb128 .Ltmp732-.Ltmp731              //   Call between .Ltmp731 and .Ltmp732
	.uleb128 .Ltmp733-.Lfunc_begin31        //     jumps to .Ltmp733
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp732-.Lfunc_begin31        // >> Call Site 7 <<
	.uleb128 .Lfunc_end70-.Ltmp732          //   Call between .Ltmp732 and .Lfunc_end70
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end31:
	.p2align	2, 0x0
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
	b.lo	.LBB71_17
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
	b.ls	.LBB71_3
// %bb.2:
	mov	x0, x19
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEmmPKcm
	b	.LBB71_14
.LBB71_3:
	add	x10, x2, x1
	cmp	x9, x3
	add	x20, x9, x1
	sub	x5, x8, x10
	b.hi	.LBB71_5
// %bb.4:
	add	x9, x9, x8
	cmp	x9, x3
	b.hs	.LBB71_16
.LBB71_5:
	cmp	x4, x2
	b.eq	.LBB71_10
// %bb.6:
	cmp	x8, x10
	b.eq	.LBB71_10
// %bb.7:
	cbz	x5, .LBB71_10
// %bb.8:
	cmp	x5, #1
	b.ne	.LBB71_15
// %bb.9:
	ldrb	w8, [x20, x2]
	strb	w8, [x20, x4]
.LBB71_10:
	cbz	x4, .LBB71_14
.LBB71_11:
	cmp	x4, #1
	b.ne	.LBB71_13
// %bb.12:
	ldrb	w8, [x3]
	strb	w8, [x20]
	b	.LBB71_14
.LBB71_13:
	mov	x0, x20
	mov	x1, x3
	mov	x2, x4
	bl	memcpy
.LBB71_14:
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
.LBB71_15:
	.cfi_restore_state
	add	x0, x20, x4
	add	x1, x20, x2
	mov	x2, x5
	mov	x22, x4
	mov	x23, x3
	bl	memmove
	mov	x3, x23
	mov	x4, x22
	cbnz	x4, .LBB71_11
	b	.LBB71_14
.LBB71_16:
	mov	x0, x19
	mov	x1, x20
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE15_M_replace_coldEPcmPKcmm
	b	.LBB71_14
.LBB71_17:
	adrp	x0, .L.str.22
	add	x0, x0, :lo12:.L.str.22
	bl	_ZSt20__throw_length_errorPKc
.Lfunc_end71:
	.size	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEmmPKcm, .Lfunc_end71-_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEmmPKcm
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
	tbnz	x26, #63, .LBB72_22
// %bb.1:
	mov	x21, x4
	mov	x22, x2
	mov	x19, x0
	mov	x23, x1
	cmp	x26, x8
	b.ls	.LBB72_3
// %bb.2:
	lsl	x8, x8, #1
	mov	x9, #9223372036854775807        // =0x7fffffffffffffff
	cmp	x8, x9
	csel	x9, x8, x9, lo
	cmp	x26, x8
	csel	x26, x9, x26, lo
.LBB72_3:
	adds	x0, x26, #1
	b.mi	.LBB72_21
// %bb.4:
	bl	_Znwm
	mov	x25, x0
	cbz	x23, .LBB72_8
// %bb.5:
	cmp	x23, #1
	b.ne	.LBB72_7
// %bb.6:
	ldrb	w8, [x20]
	strb	w8, [x25]
	b	.LBB72_8
.LBB72_7:
	mov	x0, x25
	mov	x1, x20
	mov	x2, x23
	bl	memcpy
.LBB72_8:
	ldr	x1, [sp, #8]                    // 8-byte Folded Reload
	add	x24, x22, x23
	cbz	x1, .LBB72_12
// %bb.9:
	cbz	x21, .LBB72_12
// %bb.10:
	cmp	x21, #1
	b.ne	.LBB72_16
// %bb.11:
	ldrb	w8, [x1]
	strb	w8, [x25, x23]
.LBB72_12:
	cmp	x28, x24
	b.eq	.LBB72_17
.LBB72_13:
	sub	x2, x28, x24
	cbz	x2, .LBB72_17
// %bb.14:
	cmp	x2, #1
	add	x8, x25, x23
	add	x9, x20, x23
	b.ne	.LBB72_20
// %bb.15:
	ldrb	w9, [x9, x22]
	strb	w9, [x8, x21]
	cmp	x20, x27
	b.ne	.LBB72_18
	b	.LBB72_19
.LBB72_16:
	add	x0, x25, x23
	mov	x2, x21
	bl	memcpy
	cmp	x28, x24
	b.ne	.LBB72_13
.LBB72_17:
	cmp	x20, x27
	b.eq	.LBB72_19
.LBB72_18:
	mov	x0, x20
	bl	_ZdlPv
.LBB72_19:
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
.LBB72_20:
	.cfi_restore_state
	add	x0, x8, x21
	add	x1, x9, x22
	bl	memcpy
	cmp	x20, x27
	b.ne	.LBB72_18
	b	.LBB72_19
.LBB72_21:
	bl	_ZSt17__throw_bad_allocv
.LBB72_22:
	adrp	x0, .L.str.19
	add	x0, x0, :lo12:.L.str.19
	bl	_ZSt20__throw_length_errorPKc
.Lfunc_end72:
	.size	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEmmPKcm, .Lfunc_end72-_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEmmPKcm
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt18bad_variant_accessD0Ev,"axG",@progbits,_ZNSt18bad_variant_accessD0Ev,comdat
	.weak	_ZNSt18bad_variant_accessD0Ev   // -- Begin function _ZNSt18bad_variant_accessD0Ev
	.p2align	2
	.type	_ZNSt18bad_variant_accessD0Ev,@function
_ZNSt18bad_variant_accessD0Ev:          // @_ZNSt18bad_variant_accessD0Ev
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
	bl	_ZNSt9exceptionD2Ev
	mov	x0, x19
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	b	_ZdlPv
.Lfunc_end73:
	.size	_ZNSt18bad_variant_accessD0Ev, .Lfunc_end73-_ZNSt18bad_variant_accessD0Ev
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNKSt18bad_variant_access4whatEv,"axG",@progbits,_ZNKSt18bad_variant_access4whatEv,comdat
	.weak	_ZNKSt18bad_variant_access4whatEv // -- Begin function _ZNKSt18bad_variant_access4whatEv
	.p2align	2
	.type	_ZNKSt18bad_variant_access4whatEv,@function
_ZNKSt18bad_variant_access4whatEv:      // @_ZNKSt18bad_variant_access4whatEv
	.cfi_startproc
// %bb.0:
	ldr	x0, [x0, #8]
	ret
.Lfunc_end74:
	.size	_ZNKSt18bad_variant_access4whatEv, .Lfunc_end74-_ZNKSt18bad_variant_access4whatEv
	.cfi_endproc
                                        // -- End function
	.section	.text._ZSt27__throw_bad_optional_accessv,"axG",@progbits,_ZSt27__throw_bad_optional_accessv,comdat
	.weak	_ZSt27__throw_bad_optional_accessv // -- Begin function _ZSt27__throw_bad_optional_accessv
	.p2align	2
	.type	_ZSt27__throw_bad_optional_accessv,@function
_ZSt27__throw_bad_optional_accessv:     // @_ZSt27__throw_bad_optional_accessv
	.cfi_startproc
// %bb.0:
	stp	x29, x30, [sp, #-16]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 16
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	mov	w0, #8                          // =0x8
	bl	__cxa_allocate_exception
	adrp	x8, _ZTVSt19bad_optional_access+16
	add	x8, x8, :lo12:_ZTVSt19bad_optional_access+16
	adrp	x1, _ZTISt19bad_optional_access
	add	x1, x1, :lo12:_ZTISt19bad_optional_access
	adrp	x2, _ZNSt9exceptionD2Ev
	add	x2, x2, :lo12:_ZNSt9exceptionD2Ev
	str	x8, [x0]
	bl	__cxa_throw
.Lfunc_end75:
	.size	_ZSt27__throw_bad_optional_accessv, .Lfunc_end75-_ZSt27__throw_bad_optional_accessv
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt19bad_optional_accessD0Ev,"axG",@progbits,_ZNSt19bad_optional_accessD0Ev,comdat
	.weak	_ZNSt19bad_optional_accessD0Ev  // -- Begin function _ZNSt19bad_optional_accessD0Ev
	.p2align	2
	.type	_ZNSt19bad_optional_accessD0Ev,@function
_ZNSt19bad_optional_accessD0Ev:         // @_ZNSt19bad_optional_accessD0Ev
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
	bl	_ZNSt9exceptionD2Ev
	mov	x0, x19
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	b	_ZdlPv
.Lfunc_end76:
	.size	_ZNSt19bad_optional_accessD0Ev, .Lfunc_end76-_ZNSt19bad_optional_accessD0Ev
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNKSt19bad_optional_access4whatEv,"axG",@progbits,_ZNKSt19bad_optional_access4whatEv,comdat
	.weak	_ZNKSt19bad_optional_access4whatEv // -- Begin function _ZNKSt19bad_optional_access4whatEv
	.p2align	2
	.type	_ZNKSt19bad_optional_access4whatEv,@function
_ZNKSt19bad_optional_access4whatEv:     // @_ZNKSt19bad_optional_access4whatEv
	.cfi_startproc
// %bb.0:
	adrp	x0, .L.str.28
	add	x0, x0, :lo12:.L.str.28
	ret
.Lfunc_end77:
	.size	_ZNKSt19bad_optional_access4whatEv, .Lfunc_end77-_ZNKSt19bad_optional_access4whatEv
	.cfi_endproc
                                        // -- End function
	.section	.text._ZN9__gnu_cxx12__to_xstringINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEcEET_PFiPT0_mPKS8_St9__va_listEmSB_z,"axG",@progbits,_ZN9__gnu_cxx12__to_xstringINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEcEET_PFiPT0_mPKS8_St9__va_listEmSB_z,comdat
	.weak	_ZN9__gnu_cxx12__to_xstringINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEcEET_PFiPT0_mPKS8_St9__va_listEmSB_z // -- Begin function _ZN9__gnu_cxx12__to_xstringINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEcEET_PFiPT0_mPKS8_St9__va_listEmSB_z
	.p2align	2
	.type	_ZN9__gnu_cxx12__to_xstringINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEcEET_PFiPT0_mPKS8_St9__va_listEmSB_z,@function
_ZN9__gnu_cxx12__to_xstringINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEcEET_PFiPT0_mPKS8_St9__va_listEmSB_z: // @_ZN9__gnu_cxx12__to_xstringINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEcEET_PFiPT0_mPKS8_St9__va_listEmSB_z
	.cfi_startproc
// %bb.0:
	stp	x29, x30, [sp, #-64]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 64
	str	x28, [sp, #16]                  // 8-byte Folded Spill
	stp	x22, x21, [sp, #32]             // 16-byte Folded Spill
	stp	x20, x19, [sp, #48]             // 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 64
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -24
	.cfi_offset w22, -32
	.cfi_offset w28, -48
	.cfi_offset w30, -56
	.cfi_offset w29, -64
	.cfi_remember_state
	sub	sp, sp, #240
	add	x10, x1, #15
	mov	x19, x8
	mov	x8, sp
	and	x10, x10, #0xfffffffffffffff0
	mov	x9, x0
	stp	x3, x4, [x29, #-104]
	sub	x20, x8, x10
	stp	x5, x6, [x29, #-88]
	stur	x7, [x29, #-72]
	stp	q0, q1, [x29, #-240]
	stp	q2, q3, [x29, #-208]
	stp	q4, q5, [x29, #-176]
	stp	q6, q7, [x29, #-144]
	mov	sp, x20
	mov	x8, #-40                        // =0xffffffffffffffd8
	sub	x10, x29, #240
	sub	x11, x29, #104
	movk	x8, #65408, lsl #32
	add	x10, x10, #128
	sub	x3, x29, #64
	stp	x10, x8, [x29, #-16]
	add	x8, x11, #40
	add	x10, x29, #64
	stp	x10, x8, [x29, #-32]
	mov	x0, x20
	ldp	q1, q0, [x29, #-32]
	stp	q1, q0, [x29, #-64]
	blr	x9
                                        // kill: def $w0 killed $w0 def $x0
	sxtw	x21, w0
	add	x22, x19, #16
	cmp	w0, #16
	stp	x22, xzr, [x19]
	b.lo	.LBB78_3
// %bb.1:
	tbnz	w21, #31, .LBB78_8
// %bb.2:
	add	x0, x21, #1
	bl	_Znwm
	mov	x22, x0
	str	x21, [x19, #16]
	str	x0, [x19]
.LBB78_3:
	cbz	w21, .LBB78_7
// %bb.4:
	cmp	w21, #1
	b.ne	.LBB78_6
// %bb.5:
	ldrb	w8, [x20]
	strb	w8, [x22]
	b	.LBB78_7
.LBB78_6:
	mov	x0, x22
	mov	x1, x20
	mov	x2, x21
	bl	memcpy
.LBB78_7:
	str	x21, [x19, #8]
	strb	wzr, [x22, x21]
	mov	sp, x29
	.cfi_def_cfa wsp, 64
	ldp	x20, x19, [sp, #48]             // 16-byte Folded Reload
	ldr	x28, [sp, #16]                  // 8-byte Folded Reload
	ldp	x22, x21, [sp, #32]             // 16-byte Folded Reload
	ldp	x29, x30, [sp], #64             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w22
	.cfi_restore w28
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB78_8:
	.cfi_restore_state
	adrp	x0, .L.str.19
	add	x0, x0, :lo12:.L.str.19
	bl	_ZSt20__throw_length_errorPKc
.Lfunc_end78:
	.size	_ZN9__gnu_cxx12__to_xstringINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEcEET_PFiPT0_mPKS8_St9__va_listEmSB_z, .Lfunc_end78-_ZN9__gnu_cxx12__to_xstringINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEcEET_PFiPT0_mPKS8_St9__va_listEmSB_z
	.cfi_endproc
                                        // -- End function
	.section	.text._ZN9__gnu_cxx12__to_xstringINSt7__cxx1112basic_stringIwSt11char_traitsIwESaIwEEEwEET_PFiPT0_mPKS8_St9__va_listEmSB_z,"axG",@progbits,_ZN9__gnu_cxx12__to_xstringINSt7__cxx1112basic_stringIwSt11char_traitsIwESaIwEEEwEET_PFiPT0_mPKS8_St9__va_listEmSB_z,comdat
	.weak	_ZN9__gnu_cxx12__to_xstringINSt7__cxx1112basic_stringIwSt11char_traitsIwESaIwEEEwEET_PFiPT0_mPKS8_St9__va_listEmSB_z // -- Begin function _ZN9__gnu_cxx12__to_xstringINSt7__cxx1112basic_stringIwSt11char_traitsIwESaIwEEEwEET_PFiPT0_mPKS8_St9__va_listEmSB_z
	.p2align	2
	.type	_ZN9__gnu_cxx12__to_xstringINSt7__cxx1112basic_stringIwSt11char_traitsIwESaIwEEEwEET_PFiPT0_mPKS8_St9__va_listEmSB_z,@function
_ZN9__gnu_cxx12__to_xstringINSt7__cxx1112basic_stringIwSt11char_traitsIwESaIwEEEwEET_PFiPT0_mPKS8_St9__va_listEmSB_z: // @_ZN9__gnu_cxx12__to_xstringINSt7__cxx1112basic_stringIwSt11char_traitsIwESaIwEEEwEET_PFiPT0_mPKS8_St9__va_listEmSB_z
	.cfi_startproc
// %bb.0:
	stp	x29, x30, [sp, #-48]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 48
	stp	x28, x21, [sp, #16]             // 16-byte Folded Spill
	stp	x20, x19, [sp, #32]             // 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 48
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -24
	.cfi_offset w28, -32
	.cfi_offset w30, -40
	.cfi_offset w29, -48
	.cfi_remember_state
	sub	sp, sp, #240
	mov	x19, x8
	lsl	x8, x1, #2
	mov	x10, sp
	mov	x9, x0
	stp	x3, x4, [x29, #-104]
	add	x8, x8, #15
	stp	x5, x6, [x29, #-88]
	and	x8, x8, #0xfffffffffffffff0
	stur	x7, [x29, #-72]
	sub	x20, x10, x8
	stp	q0, q1, [x29, #-240]
	stp	q2, q3, [x29, #-208]
	stp	q4, q5, [x29, #-176]
	stp	q6, q7, [x29, #-144]
	mov	sp, x20
	mov	x8, #-40                        // =0xffffffffffffffd8
	sub	x10, x29, #240
	sub	x11, x29, #104
	movk	x8, #65408, lsl #32
	add	x10, x10, #128
	sub	x3, x29, #64
	stp	x10, x8, [x29, #-16]
	add	x8, x11, #40
	add	x10, x29, #48
	stp	x10, x8, [x29, #-32]
	mov	x0, x20
	ldp	q1, q0, [x29, #-32]
	stp	q1, q0, [x29, #-64]
	blr	x9
	mov	w8, w0
	add	x0, x19, #16
	sxtw	x21, w8
	cmp	w8, #4
	stp	x0, xzr, [x19]
	b.lo	.LBB79_3
// %bb.1:
	tbnz	w21, #31, .LBB79_8
// %bb.2:
	sbfiz	x8, x8, #2, #32
	add	x0, x8, #4
	bl	_Znwm
	str	x21, [x19, #16]
	str	x0, [x19]
.LBB79_3:
	cbz	w21, .LBB79_7
// %bb.4:
	cmp	w21, #1
	b.ne	.LBB79_6
// %bb.5:
	ldr	w8, [x20]
	str	w8, [x0]
	b	.LBB79_7
.LBB79_6:
	mov	x1, x20
	mov	x2, x21
	bl	wmemcpy
	ldr	x0, [x19]
.LBB79_7:
	str	x21, [x19, #8]
	str	wzr, [x0, x21, lsl #2]
	mov	sp, x29
	.cfi_def_cfa wsp, 48
	ldp	x20, x19, [sp, #32]             // 16-byte Folded Reload
	ldp	x28, x21, [sp, #16]             // 16-byte Folded Reload
	ldp	x29, x30, [sp], #48             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w28
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB79_8:
	.cfi_restore_state
	adrp	x0, .L.str.19
	add	x0, x0, :lo12:.L.str.19
	bl	_ZSt20__throw_length_errorPKc
.Lfunc_end79:
	.size	_ZN9__gnu_cxx12__to_xstringINSt7__cxx1112basic_stringIwSt11char_traitsIwESaIwEEEwEET_PFiPT0_mPKS8_St9__va_listEmSB_z, .Lfunc_end79-_ZN9__gnu_cxx12__to_xstringINSt7__cxx1112basic_stringIwSt11char_traitsIwESaIwEEEwEET_PFiPT0_mPKS8_St9__va_listEmSB_z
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
	tbnz	w20, #0, .LBB80_6
// %bb.1:
	mov	x19, x0
	b	.LBB80_3
.LBB80_2:                               //   in Loop: Header=BB80_3 Depth=1
	bl	sched_yield
	add	x8, x19, #4
	ldar	w20, [x8]
	tbnz	w20, #0, .LBB80_6
.LBB80_3:                               // =>This Inner Loop Header: Depth=1
	tbnz	w20, #1, .LBB80_2
// %bb.4:                               //   in Loop: Header=BB80_3 Depth=1
	orr	w1, w20, #0x3
	add	x2, x19, #4
	mov	w0, w20
	bl	__aarch64_cas4_acq_rel
	cmp	w0, w20
	b.eq	.LBB80_8
// %bb.5:                               //   in Loop: Header=BB80_3 Depth=1
	mov	w20, w0
	tbz	w20, #0, .LBB80_3
.LBB80_6:
	mov	w0, wzr
.LBB80_7:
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
.LBB80_8:
	.cfi_restore_state
	bl	pthread_self
	ldr	x20, [x19, #8]
	str	x0, [x19, #16]
	cbz	x20, .LBB80_22
// %bb.9:
	add	x21, x29, #28
	adrp	x22, __libc_single_threaded
	b	.LBB80_11
.LBB80_10:                              //   in Loop: Header=BB80_11 Depth=1
	ldr	x20, [x19, #8]
	cbz	x20, .LBB80_22
.LBB80_11:                              // =>This Loop Header: Depth=1
                                        //     Child Loop BB80_19 Depth 2
                                        //       Child Loop BB80_20 Depth 3
	ldr	x23, [x20, #16]
	str	x23, [x19, #8]
	cbz	x23, .LBB80_13
// %bb.12:                              //   in Loop: Header=BB80_11 Depth=1
	str	xzr, [x23, #8]
.LBB80_13:                              //   in Loop: Header=BB80_11 Depth=1
	add	x1, x19, #4
	mov	w0, #-2                         // =0xfffffffe
	bl	__aarch64_ldadd4_rel
	ldr	x8, [x20]
	mov	x0, x20
	strb	wzr, [x29, #28]
	str	x21, [x20, #24]
	blr	x8
	ldrb	w8, [x29, #28]
	cbnz	w8, .LBB80_16
// %bb.14:                              //   in Loop: Header=BB80_11 Depth=1
	ldrb	w8, [x22, :lo12:__libc_single_threaded]
	str	xzr, [x20, #24]
	cbnz	w8, .LBB80_16
// %bb.15:                              //   in Loop: Header=BB80_11 Depth=1
	add	x1, x20, #32
	mov	w0, #1                          // =0x1
	bl	__aarch64_ldadd4_rel
	cmp	w0, #0
	b.le	.LBB80_17
.LBB80_16:                              //   in Loop: Header=BB80_11 Depth=1
	cbnz	x23, .LBB80_19
	b	.LBB80_23
.LBB80_17:                              //   in Loop: Header=BB80_11 Depth=1
	add	x1, x20, #32
	mov	w0, #98                         // =0x62
	mov	w2, #1                          // =0x1
	mov	w3, #2147483647                 // =0x7fffffff
	bl	syscall
	cbnz	x23, .LBB80_19
	b	.LBB80_23
.LBB80_18:                              //   in Loop: Header=BB80_19 Depth=2
	bl	sched_yield
.LBB80_19:                              //   Parent Loop BB80_11 Depth=1
                                        // =>  This Loop Header: Depth=2
                                        //       Child Loop BB80_20 Depth 3
	ldr	w20, [x19, #4]
	tbnz	w20, #1, .LBB80_18
.LBB80_20:                              //   Parent Loop BB80_11 Depth=1
                                        //     Parent Loop BB80_19 Depth=2
                                        // =>    This Inner Loop Header: Depth=3
	orr	w1, w20, #0x2
	add	x2, x19, #4
	mov	w0, w20
	bl	__aarch64_cas4_acq
	cmp	w0, w20
	b.eq	.LBB80_10
// %bb.21:                              //   in Loop: Header=BB80_20 Depth=3
	mov	w20, w0
	tbz	w20, #1, .LBB80_20
	b	.LBB80_18
.LBB80_22:
	add	x1, x19, #4
	mov	w0, #-2                         // =0xfffffffe
	bl	__aarch64_ldadd4_rel
.LBB80_23:
	mov	w0, #1                          // =0x1
	b	.LBB80_7
.Lfunc_end80:
	.size	_ZNSt10stop_token13_Stop_state_t15_M_request_stopEv, .Lfunc_end80-_ZNSt10stop_token13_Stop_state_t15_M_request_stopEv
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2ERKS4_mm,"axG",@progbits,_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2ERKS4_mm,comdat
	.weak	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2ERKS4_mm // -- Begin function _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2ERKS4_mm
	.p2align	2
	.type	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2ERKS4_mm,@function
_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2ERKS4_mm: // @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2ERKS4_mm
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
	mov	x8, x3
	ldr	x3, [x1, #8]
	mov	x19, x2
	add	x22, x0, #16
	subs	x9, x3, x2
	str	x22, [x0]
	b.lo	.LBB81_11
// %bb.1:
	cmp	x9, x8
	ldr	x23, [x1]
	mov	x20, x0
	csel	x21, x9, x8, lo
	cmp	x21, #16
	b.lo	.LBB81_5
// %bb.2:
	tbnz	x21, #63, .LBB81_12
// %bb.3:
	adds	x0, x21, #1
	b.mi	.LBB81_10
// %bb.4:
	bl	_Znwm
	mov	x22, x0
	str	x21, [x20, #16]
	str	x0, [x20]
.LBB81_5:
	cbz	x21, .LBB81_9
// %bb.6:
	cmp	x21, #1
	b.ne	.LBB81_8
// %bb.7:
	ldrb	w8, [x23, x19]
	strb	w8, [x22]
	b	.LBB81_9
.LBB81_8:
	add	x1, x23, x19
	mov	x0, x22
	mov	x2, x21
	bl	memcpy
.LBB81_9:
	str	x21, [x20, #8]
	strb	wzr, [x22, x21]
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
.LBB81_10:
	.cfi_restore_state
	bl	_ZSt17__throw_bad_allocv
.LBB81_11:
	adrp	x0, .L.str.25
	add	x0, x0, :lo12:.L.str.25
	adrp	x1, .L.str.38
	add	x1, x1, :lo12:.L.str.38
	mov	x2, x19
	bl	_ZSt24__throw_out_of_range_fmtPKcz
.LBB81_12:
	adrp	x0, .L.str.19
	add	x0, x0, :lo12:.L.str.19
	bl	_ZSt20__throw_length_errorPKc
.Lfunc_end81:
	.size	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2ERKS4_mm, .Lfunc_end81-_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2ERKS4_mm
	.cfi_endproc
                                        // -- End function
	.text
	.p2align	2                               // -- Begin function _ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIZ4mainE3$_1JEEvRS_OT_DpOT0_EUlvE_EERS5_ENUlvE_8__invokeEv
	.type	_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIZ4mainE3$_1JEEvRS_OT_DpOT0_EUlvE_EERS5_ENUlvE_8__invokeEv,@function
_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIZ4mainE3$_1JEEvRS_OT_DpOT0_EUlvE_EERS5_ENUlvE_8__invokeEv: // @"_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIZ4mainE3$_1JEEvRS_OT_DpOT0_EUlvE_EERS5_ENUlvE_8__invokeEv"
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
	adrp	x8, :gottprel:_ZSt15__once_callable
	adrp	x19, _ZSt4cout
	add	x19, x19, :lo12:_ZSt4cout
	ldr	x8, [x8, :gottprel_lo12:_ZSt15__once_callable]
	mrs	x9, TPIDR_EL0
	adrp	x1, .L.str.39
	add	x1, x1, :lo12:.L.str.39
	mov	x0, x19
	mov	w2, #4                          // =0x4
	ldr	x8, [x9, x8]
	ldr	x20, [x8]
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
	ldr	x8, [x20]
	mov	x0, x19
	ldr	w1, [x8]
	bl	_ZNSolsEi
	adrp	x1, .L.str.3
	add	x1, x1, :lo12:.L.str.3
	mov	w2, #1                          // =0x1
	.cfi_def_cfa wsp, 32
	ldp	x20, x19, [sp, #16]             // 16-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w30
	.cfi_restore w29
	b	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Lfunc_end82:
	.size	_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIZ4mainE3$_1JEEvRS_OT_DpOT0_EUlvE_EERS5_ENUlvE_8__invokeEv, .Lfunc_end82-_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIZ4mainE3$_1JEEvRS_OT_DpOT0_EUlvE_EERS5_ENUlvE_8__invokeEv
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIZ4mainE3$_2JEEvRS_OT_DpOT0_EUlvE_EERS5_ENUlvE_8__invokeEv
	.type	_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIZ4mainE3$_2JEEvRS_OT_DpOT0_EUlvE_EERS5_ENUlvE_8__invokeEv,@function
_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIZ4mainE3$_2JEEvRS_OT_DpOT0_EUlvE_EERS5_ENUlvE_8__invokeEv: // @"_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIZ4mainE3$_2JEEvRS_OT_DpOT0_EUlvE_EERS5_ENUlvE_8__invokeEv"
	.cfi_startproc
// %bb.0:
	stp	x29, x30, [sp, #-16]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 16
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	mov	w0, #4                          // =0x4
	bl	__cxa_allocate_exception
	mov	w8, #5                          // =0x5
	adrp	x1, _ZTIi
	add	x1, x1, :lo12:_ZTIi
	mov	x2, xzr
	str	w8, [x0]
	bl	__cxa_throw
.Lfunc_end83:
	.size	_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIZ4mainE3$_2JEEvRS_OT_DpOT0_EUlvE_EERS5_ENUlvE_8__invokeEv, .Lfunc_end83-_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIZ4mainE3$_2JEEvRS_OT_DpOT0_EUlvE_EERS5_ENUlvE_8__invokeEv
	.cfi_endproc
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
.Lfunc_end84:
	.size	_ZNKSt13__future_base13_State_baseV221_M_is_deferred_futureEv, .Lfunc_end84-_ZNKSt13__future_base13_State_baseV221_M_is_deferred_futureEv
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt13__future_base13_State_baseV2D2Ev,"axG",@progbits,_ZNSt13__future_base13_State_baseV2D2Ev,comdat
	.weak	_ZNSt13__future_base13_State_baseV2D2Ev // -- Begin function _ZNSt13__future_base13_State_baseV2D2Ev
	.p2align	2
	.type	_ZNSt13__future_base13_State_baseV2D2Ev,@function
_ZNSt13__future_base13_State_baseV2D2Ev: // @_ZNSt13__future_base13_State_baseV2D2Ev
.Lfunc_begin32:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception32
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
	cbz	x0, .LBB85_2
// %bb.1:
	ldr	x8, [x0]
	ldr	x8, [x8]
.Ltmp734:
	blr	x8
.Ltmp735:
.LBB85_2:
	str	xzr, [x19, #8]
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB85_3:
	.cfi_restore_state
.Ltmp736:
	bl	__clang_call_terminate
.Lfunc_end85:
	.size	_ZNSt13__future_base13_State_baseV2D2Ev, .Lfunc_end85-_ZNSt13__future_base13_State_baseV2D2Ev
	.cfi_endproc
	.section	.gcc_except_table._ZNSt13__future_base13_State_baseV2D2Ev,"aG",@progbits,_ZNSt13__future_base13_State_baseV2D2Ev,comdat
	.p2align	2, 0x0
GCC_except_table85:
.Lexception32:
	.byte	255                             // @LPStart Encoding = omit
	.byte	156                             // @TType Encoding = indirect pcrel sdata8
	.uleb128 .Lttbase18-.Lttbaseref18
.Lttbaseref18:
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end32-.Lcst_begin32
.Lcst_begin32:
	.uleb128 .Ltmp734-.Lfunc_begin32        // >> Call Site 1 <<
	.uleb128 .Ltmp735-.Ltmp734              //   Call between .Ltmp734 and .Ltmp735
	.uleb128 .Ltmp736-.Lfunc_begin32        //     jumps to .Ltmp736
	.byte	1                               //   On action: 1
.Lcst_end32:
	.byte	1                               // >> Action Record 1 <<
                                        //   Catch TypeInfo 1
	.byte	0                               //   No further actions
	.p2align	2, 0x0
                                        // >> Catch TypeInfos <<
	.xword	0                               // TypeInfo 1
.Lttbase18:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZNSt13__future_base13_State_baseV2D0Ev,"axG",@progbits,_ZNSt13__future_base13_State_baseV2D0Ev,comdat
	.weak	_ZNSt13__future_base13_State_baseV2D0Ev // -- Begin function _ZNSt13__future_base13_State_baseV2D0Ev
	.p2align	2
	.type	_ZNSt13__future_base13_State_baseV2D0Ev,@function
_ZNSt13__future_base13_State_baseV2D0Ev: // @_ZNSt13__future_base13_State_baseV2D0Ev
.Lfunc_begin33:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception33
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
	cbz	x8, .LBB86_2
// %bb.1:
	ldr	x9, [x8]
	ldr	x9, [x9]
.Ltmp737:
	mov	x19, x0
	mov	x0, x8
	blr	x9
	mov	x0, x19
.Ltmp738:
.LBB86_2:
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	b	_ZdlPv
.LBB86_3:
	.cfi_restore_state
.Ltmp739:
	bl	__clang_call_terminate
.Lfunc_end86:
	.size	_ZNSt13__future_base13_State_baseV2D0Ev, .Lfunc_end86-_ZNSt13__future_base13_State_baseV2D0Ev
	.cfi_endproc
	.section	.gcc_except_table._ZNSt13__future_base13_State_baseV2D0Ev,"aG",@progbits,_ZNSt13__future_base13_State_baseV2D0Ev,comdat
	.p2align	2, 0x0
GCC_except_table86:
.Lexception33:
	.byte	255                             // @LPStart Encoding = omit
	.byte	156                             // @TType Encoding = indirect pcrel sdata8
	.uleb128 .Lttbase19-.Lttbaseref19
.Lttbaseref19:
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end33-.Lcst_begin33
.Lcst_begin33:
	.uleb128 .Ltmp737-.Lfunc_begin33        // >> Call Site 1 <<
	.uleb128 .Ltmp738-.Ltmp737              //   Call between .Ltmp737 and .Ltmp738
	.uleb128 .Ltmp739-.Lfunc_begin33        //     jumps to .Ltmp739
	.byte	1                               //   On action: 1
.Lcst_end33:
	.byte	1                               // >> Action Record 1 <<
                                        //   Catch TypeInfo 1
	.byte	0                               //   No further actions
	.p2align	2, 0x0
                                        // >> Catch TypeInfos <<
	.xword	0                               // TypeInfo 1
.Lttbase19:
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
.Lfunc_end87:
	.size	_ZNSt13__future_base13_State_baseV217_M_complete_asyncEv, .Lfunc_end87-_ZNSt13__future_base13_State_baseV217_M_complete_asyncEv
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
.Lfunc_end88:
	.size	_ZNSt13__future_base7_ResultIiE10_M_destroyEv, .Lfunc_end88-_ZNSt13__future_base7_ResultIiE10_M_destroyEv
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
.Lfunc_end89:
	.size	_ZNSt13__future_base7_ResultIiED2Ev, .Lfunc_end89-_ZNSt13__future_base7_ResultIiED2Ev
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
.Lfunc_end90:
	.size	_ZNSt13__future_base7_ResultIiED0Ev, .Lfunc_end90-_ZNSt13__future_base7_ResultIiED0Ev
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb,"axG",@progbits,_ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb,comdat
	.weak	_ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb // -- Begin function _ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb
	.p2align	2
	.type	_ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb,@function
_ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb: // @_ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb
.Lfunc_begin34:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception34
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
.Ltmp740:
	adrp	x1, __once_proxy
	add	x1, x1, :lo12:__once_proxy
	add	x0, x0, #24
	bl	pthread_once
.Ltmp741:
// %bb.1:
	cbnz	w0, .LBB91_7
// %bb.2:
	ldrb	w8, [x29, #28]
	str	xzr, [x21, x22]
	str	xzr, [x21, x23]
	cbz	w8, .LBB91_5
// %bb.3:
	add	x1, x19, #16
	mov	w0, #1                          // =0x1
	bl	__aarch64_swp4_rel
	tbz	w0, #31, .LBB91_6
// %bb.4:
	add	x0, x19, #16
	bl	_ZNSt28__atomic_futex_unsigned_base19_M_futex_notify_allEPj
	b	.LBB91_6
.LBB91_5:
	tbz	w20, #0, .LBB91_9
.LBB91_6:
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
.LBB91_7:
	.cfi_restore_state
.Ltmp742:
	bl	_ZSt20__throw_system_errori
.Ltmp743:
// %bb.8:
.LBB91_9:
	mov	w0, #2                          // =0x2
	bl	_ZSt20__throw_future_errori
.LBB91_10:
.Ltmp744:
	str	xzr, [x21, x22]
	str	xzr, [x21, x23]
	bl	_Unwind_Resume
.Lfunc_end91:
	.size	_ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb, .Lfunc_end91-_ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb
	.cfi_endproc
	.section	.gcc_except_table._ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb,"aG",@progbits,_ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb,comdat
	.p2align	2, 0x0
GCC_except_table91:
.Lexception34:
	.byte	255                             // @LPStart Encoding = omit
	.byte	255                             // @TType Encoding = omit
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end34-.Lcst_begin34
.Lcst_begin34:
	.uleb128 .Ltmp740-.Lfunc_begin34        // >> Call Site 1 <<
	.uleb128 .Ltmp741-.Ltmp740              //   Call between .Ltmp740 and .Ltmp741
	.uleb128 .Ltmp744-.Lfunc_begin34        //     jumps to .Ltmp744
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp741-.Lfunc_begin34        // >> Call Site 2 <<
	.uleb128 .Ltmp742-.Ltmp741              //   Call between .Ltmp741 and .Ltmp742
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp742-.Lfunc_begin34        // >> Call Site 3 <<
	.uleb128 .Ltmp743-.Ltmp742              //   Call between .Ltmp742 and .Ltmp743
	.uleb128 .Ltmp744-.Lfunc_begin34        //     jumps to .Ltmp744
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp743-.Lfunc_begin34        // >> Call Site 4 <<
	.uleb128 .Lfunc_end91-.Ltmp743          //   Call between .Ltmp743 and .Lfunc_end91
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end34:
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
	cbz	x8, .LBB92_7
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
	cbz	x9, .LBB92_4
// %bb.2:
	add	x0, x29, #24
	bl	_ZNSt15__exception_ptr13exception_ptr10_M_releaseEv
	ldur	x8, [x29, #-8]
	cbz	x8, .LBB92_4
// %bb.3:
	sub	x0, x29, #8
	bl	_ZNSt15__exception_ptr13exception_ptr10_M_releaseEv
.LBB92_4:
	add	x0, sp, #8
	bl	_ZNSt12future_errorD1Ev
	ldr	x8, [x20]
	ldr	x9, [x19, #8]
	add	x1, x19, #16
	mov	w0, #1                          // =0x1
	str	x8, [x19, #8]
	str	x9, [x20]
	bl	__aarch64_swp4_rel
	tbz	w0, #31, .LBB92_6
// %bb.5:
	add	x0, x19, #16
	bl	_ZNSt28__atomic_futex_unsigned_base19_M_futex_notify_allEPj
.LBB92_6:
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
.LBB92_7:
	ret
.Lfunc_end92:
	.size	_ZNSt13__future_base13_State_baseV216_M_break_promiseESt10unique_ptrINS_12_Result_baseENS2_8_DeleterEE, .Lfunc_end92-_ZNSt13__future_base13_State_baseV216_M_break_promiseESt10unique_ptrINS_12_Result_baseENS2_8_DeleterEE
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb,"axG",@progbits,_ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb,comdat
	.weak	_ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb // -- Begin function _ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb
	.p2align	2
	.type	_ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb,@function
_ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb: // @_ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb
.Lfunc_begin35:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception35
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
	cbz	x8, .LBB93_4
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
	cbz	x0, .LBB93_3
// %bb.2:
	ldr	x8, [x0]
	ldr	x8, [x8]
.Ltmp745:
	blr	x8
.Ltmp746:
.LBB93_3:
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
.LBB93_4:
	.cfi_restore_state
	bl	_ZSt25__throw_bad_function_callv
.LBB93_5:
.Ltmp747:
	bl	__clang_call_terminate
.Lfunc_end93:
	.size	_ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb, .Lfunc_end93-_ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb
	.cfi_endproc
	.section	.gcc_except_table._ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb,"aG",@progbits,_ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb,comdat
	.p2align	2, 0x0
GCC_except_table93:
.Lexception35:
	.byte	255                             // @LPStart Encoding = omit
	.byte	156                             // @TType Encoding = indirect pcrel sdata8
	.uleb128 .Lttbase20-.Lttbaseref20
.Lttbaseref20:
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end35-.Lcst_begin35
.Lcst_begin35:
	.uleb128 .Lfunc_begin35-.Lfunc_begin35  // >> Call Site 1 <<
	.uleb128 .Ltmp745-.Lfunc_begin35        //   Call between .Lfunc_begin35 and .Ltmp745
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp745-.Lfunc_begin35        // >> Call Site 2 <<
	.uleb128 .Ltmp746-.Ltmp745              //   Call between .Ltmp745 and .Ltmp746
	.uleb128 .Ltmp747-.Lfunc_begin35        //     jumps to .Ltmp747
	.byte	1                               //   On action: 1
	.uleb128 .Ltmp746-.Lfunc_begin35        // >> Call Site 3 <<
	.uleb128 .Lfunc_end93-.Ltmp746          //   Call between .Ltmp746 and .Lfunc_end93
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end35:
	.byte	1                               // >> Action Record 1 <<
                                        //   Catch TypeInfo 1
	.byte	0                               //   No further actions
	.p2align	2, 0x0
                                        // >> Catch TypeInfos <<
	.xword	0                               // TypeInfo 1
.Lttbase20:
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
	tbz	w11, #0, .LBB94_2
// %bb.1:
	ldr	x10, [x0]
	ldr	x3, [x10, x3]
.LBB94_2:
	ldr	x1, [x8]
	ldr	x2, [x9]
	br	x3
.Lfunc_end94:
	.size	_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMNSt13__future_base13_State_baseV2EFvPSt8functionIFSt10unique_ptrINS3_12_Result_baseENS7_8_DeleterEEvEEPbEJPS4_SC_SD_EEvRS_OT_DpOT0_EUlvE_EERSI_ENUlvE_8__invokeEv, .Lfunc_end94-_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMNSt13__future_base13_State_baseV2EFvPSt8functionIFSt10unique_ptrINS3_12_Result_baseENS7_8_DeleterEEvEEPbEJPS4_SC_SD_EEvRS_OT_DpOT0_EUlvE_EERSI_ENUlvE_8__invokeEv
	.cfi_endproc
                                        // -- End function
	.text
	.p2align	2                               // -- Begin function _ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEEE9_M_invokeERKSt9_Any_data
	.type	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEEE9_M_invokeERKSt9_Any_data,@function
_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEEE9_M_invokeERKSt9_Any_data: // @"_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEEE9_M_invokeERKSt9_Any_data"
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
.Lfunc_end95:
	.size	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEEE9_M_invokeERKSt9_Any_data, .Lfunc_end95-_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEEE9_M_invokeERKSt9_Any_data
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEEE10_M_managerERSt9_Any_dataRKSI_St18_Manager_operation
	.type	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEEE10_M_managerERSt9_Any_dataRKSI_St18_Manager_operation,@function
_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEEE10_M_managerERSt9_Any_dataRKSI_St18_Manager_operation: // @"_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEEE10_M_managerERSt9_Any_dataRKSI_St18_Manager_operation"
	.cfi_startproc
// %bb.0:
	cmp	w2, #2
	b.eq	.LBB96_5
// %bb.1:
	cmp	w2, #1
	b.eq	.LBB96_4
// %bb.2:
	cbnz	w2, .LBB96_6
// %bb.3:
	adrp	x8, _ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEE
	add	x8, x8, :lo12:_ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEE
	str	x8, [x0]
	mov	w0, wzr
	ret
.LBB96_4:
	str	x1, [x0]
	mov	w0, wzr
	ret
.LBB96_5:
	ldr	q0, [x1]
	str	q0, [x0]
.LBB96_6:
	mov	w0, wzr
	ret
.Lfunc_end96:
	.size	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEEE10_M_managerERSt9_Any_dataRKSI_St18_Manager_operation, .Lfunc_end96-_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEEE10_M_managerERSt9_Any_dataRKSI_St18_Manager_operation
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
.Lfunc_end97:
	.size	_ZNSt15__exception_ptr12__dest_thunkISt12future_errorEEvPv, .Lfunc_end97-_ZNSt15__exception_ptr12__dest_thunkISt12future_errorEEvPv
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt12future_errorC2ESt10error_code,"axG",@progbits,_ZNSt12future_errorC2ESt10error_code,comdat
	.weak	_ZNSt12future_errorC2ESt10error_code // -- Begin function _ZNSt12future_errorC2ESt10error_code
	.p2align	2
	.type	_ZNSt12future_errorC2ESt10error_code,@function
_ZNSt12future_errorC2ESt10error_code:   // @_ZNSt12future_errorC2ESt10error_code
.Lfunc_begin36:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception36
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
.Ltmp748:
	adrp	x3, .L.str.40
	add	x3, x3, :lo12:.L.str.40
	mov	x0, sp
	mov	x1, xzr
	mov	x2, xzr
	mov	w4, #19                         // =0x13
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEmmPKcm
.Ltmp749:
// %bb.1:
	add	x8, sp, #32
	mov	x23, x0
	add	x22, x8, #16
	str	x22, [sp, #32]
	ldr	x1, [x23], #16
	cmp	x1, x23
	b.eq	.LBB98_3
// %bb.2:
	ldr	x8, [x0, #16]
	str	x1, [sp, #32]
	str	x8, [sp, #48]
	ldr	x24, [x0, #8]
	b	.LBB98_4
.LBB98_3:
	ldr	x24, [x0, #8]
	mov	x25, x0
	mov	x0, x22
	add	x2, x24, #1
	bl	memcpy
	mov	x0, x25
.LBB98_4:
	str	x24, [sp, #40]
	stp	x23, xzr, [x0]
	strb	wzr, [x0, #16]
.Ltmp751:
	add	x1, sp, #32
	mov	x0, x21
	bl	_ZNSt11logic_errorC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
.Ltmp752:
// %bb.5:
	ldr	x0, [sp, #32]
	cmp	x0, x22
	b.eq	.LBB98_7
// %bb.6:
	bl	_ZdlPv
.LBB98_7:
	ldr	x0, [sp]
	mov	x8, sp
	add	x8, x8, #16
	cmp	x0, x8
	b.eq	.LBB98_9
// %bb.8:
	bl	_ZdlPv
.LBB98_9:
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
.LBB98_10:
	.cfi_restore_state
.Ltmp753:
	ldr	x8, [sp, #32]
	mov	x19, x0
	cmp	x8, x22
	b.eq	.LBB98_13
// %bb.11:
	mov	x0, x8
	bl	_ZdlPv
	b	.LBB98_13
.LBB98_12:
.Ltmp750:
	mov	x19, x0
.LBB98_13:
	ldr	x0, [sp]
	mov	x8, sp
	add	x8, x8, #16
	cmp	x0, x8
	b.eq	.LBB98_15
// %bb.14:
	bl	_ZdlPv
.LBB98_15:
	mov	x0, x19
	bl	_Unwind_Resume
.Lfunc_end98:
	.size	_ZNSt12future_errorC2ESt10error_code, .Lfunc_end98-_ZNSt12future_errorC2ESt10error_code
	.cfi_endproc
	.section	.gcc_except_table._ZNSt12future_errorC2ESt10error_code,"aG",@progbits,_ZNSt12future_errorC2ESt10error_code,comdat
	.p2align	2, 0x0
GCC_except_table98:
.Lexception36:
	.byte	255                             // @LPStart Encoding = omit
	.byte	255                             // @TType Encoding = omit
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end36-.Lcst_begin36
.Lcst_begin36:
	.uleb128 .Lfunc_begin36-.Lfunc_begin36  // >> Call Site 1 <<
	.uleb128 .Ltmp748-.Lfunc_begin36        //   Call between .Lfunc_begin36 and .Ltmp748
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp748-.Lfunc_begin36        // >> Call Site 2 <<
	.uleb128 .Ltmp749-.Ltmp748              //   Call between .Ltmp748 and .Ltmp749
	.uleb128 .Ltmp750-.Lfunc_begin36        //     jumps to .Ltmp750
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp749-.Lfunc_begin36        // >> Call Site 3 <<
	.uleb128 .Ltmp751-.Ltmp749              //   Call between .Ltmp749 and .Ltmp751
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp751-.Lfunc_begin36        // >> Call Site 4 <<
	.uleb128 .Ltmp752-.Ltmp751              //   Call between .Ltmp751 and .Ltmp752
	.uleb128 .Ltmp753-.Lfunc_begin36        //     jumps to .Ltmp753
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp752-.Lfunc_begin36        // >> Call Site 5 <<
	.uleb128 .Lfunc_end98-.Ltmp752          //   Call between .Ltmp752 and .Lfunc_end98
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end36:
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
.Lfunc_end99:
	.size	_ZNSt6thread24_M_thread_deps_never_runEv, .Lfunc_end99-_ZNSt6thread24_M_thread_deps_never_runEv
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
	cbz	x19, .LBB100_5
// %bb.1:
	add	x8, x19, #8
	ldar	x0, [x8]
	mov	x8, #4294967297                 // =0x100000001
	cmp	x0, x8
	b.ne	.LBB100_3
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
.LBB100_3:
	.cfi_restore_state
	.cfi_remember_state
	adrp	x8, __libc_single_threaded
	ldrb	w8, [x8, :lo12:__libc_single_threaded]
	cbz	w8, .LBB100_6
// %bb.4:
	sub	w8, w0, #1
	str	w8, [x19, #8]
	cmp	w0, #1
	b.eq	.LBB100_7
.LBB100_5:
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB100_6:
	.cfi_restore_state
	add	x1, x19, #8
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_acq_rel
                                        // kill: def $w0 killed $w0 def $x0
	cmp	w0, #1
	b.ne	.LBB100_5
.LBB100_7:
	mov	x0, x19
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	b	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE24_M_release_last_use_coldEv
.Lfunc_end100:
	.size	_ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev, .Lfunc_end100-_ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev
	.cfi_endproc
                                        // -- End function
	.text
	.p2align	2                               // -- Begin function _ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev
	.type	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev,@function
_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev: // @"_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev"
	.cfi_startproc
// %bb.0:
	b	_ZdlPv
.Lfunc_end101:
	.size	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev, .Lfunc_end101-_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv
	.type	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv,@function
_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv: // @"_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv"
.Lfunc_begin37:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception37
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
	ldr	x0, [x0, #48]
	cbz	x0, .LBB102_2
// %bb.1:
	ldr	x8, [x0]
	ldr	x8, [x8]
.Ltmp754:
	blr	x8
.Ltmp755:
.LBB102_2:
	ldr	x0, [x19, #24]
	adrp	x8, _ZTVNSt13__future_base13_State_baseV2E+16
	add	x8, x8, :lo12:_ZTVNSt13__future_base13_State_baseV2E+16
	str	xzr, [x19, #48]
	str	x8, [x19, #16]
	cbz	x0, .LBB102_4
// %bb.3:
	ldr	x8, [x0]
	ldr	x8, [x8]
.Ltmp757:
	blr	x8
.Ltmp758:
.LBB102_4:
	str	xzr, [x19, #24]
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB102_5:
	.cfi_restore_state
.Ltmp759:
	bl	__clang_call_terminate
.LBB102_6:
.Ltmp756:
	bl	__clang_call_terminate
.Lfunc_end102:
	.size	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv, .Lfunc_end102-_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table102:
.Lexception37:
	.byte	255                             // @LPStart Encoding = omit
	.byte	156                             // @TType Encoding = indirect pcrel sdata8
	.uleb128 .Lttbase21-.Lttbaseref21
.Lttbaseref21:
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end37-.Lcst_begin37
.Lcst_begin37:
	.uleb128 .Ltmp754-.Lfunc_begin37        // >> Call Site 1 <<
	.uleb128 .Ltmp755-.Ltmp754              //   Call between .Ltmp754 and .Ltmp755
	.uleb128 .Ltmp756-.Lfunc_begin37        //     jumps to .Ltmp756
	.byte	1                               //   On action: 1
	.uleb128 .Ltmp757-.Lfunc_begin37        // >> Call Site 2 <<
	.uleb128 .Ltmp758-.Ltmp757              //   Call between .Ltmp757 and .Ltmp758
	.uleb128 .Ltmp759-.Lfunc_begin37        //     jumps to .Ltmp759
	.byte	1                               //   On action: 1
.Lcst_end37:
	.byte	1                               // >> Action Record 1 <<
                                        //   Catch TypeInfo 1
	.byte	0                               //   No further actions
	.p2align	2, 0x0
                                        // >> Catch TypeInfos <<
	.xword	0                               // TypeInfo 1
.Lttbase21:
	.p2align	2, 0x0
                                        // -- End function
	.text
	.p2align	2                               // -- Begin function _ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv
	.type	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv,@function
_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv: // @"_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv"
	.cfi_startproc
// %bb.0:
	b	_ZdlPv
.Lfunc_end103:
	.size	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv, .Lfunc_end103-_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info
	.type	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info,@function
_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info: // @"_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info"
	.cfi_startproc
// %bb.0:
	adrp	x8, _ZZNSt19_Sp_make_shared_tag5_S_tiEvE5__tag
	add	x8, x8, :lo12:_ZZNSt19_Sp_make_shared_tag5_S_tiEvE5__tag
	add	x0, x0, #16
	cmp	x1, x8
	b.eq	.LBB104_5
// %bb.1:
	ldr	x8, [x1, #8]
	adrp	x9, _ZTSSt19_Sp_make_shared_tag
	add	x9, x9, :lo12:_ZTSSt19_Sp_make_shared_tag
	cmp	x8, x9
	b.eq	.LBB104_5
// %bb.2:
	ldrb	w9, [x8]
	cmp	w9, #42
	b.eq	.LBB104_4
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
	cbz	w8, .LBB104_5
.LBB104_4:
	mov	x0, xzr
.LBB104_5:
	ret
.Lfunc_end104:
	.size	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info, .Lfunc_end104-_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiED2Ev
	.type	_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiED2Ev,@function
_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiED2Ev: // @"_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiED2Ev"
.Lfunc_begin38:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception38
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
	ldr	x0, [x0, #32]
	cbz	x0, .LBB105_2
// %bb.1:
	ldr	x8, [x0]
	ldr	x8, [x8]
.Ltmp760:
	blr	x8
.Ltmp761:
.LBB105_2:
	ldr	x0, [x19, #8]
	adrp	x8, _ZTVNSt13__future_base13_State_baseV2E+16
	add	x8, x8, :lo12:_ZTVNSt13__future_base13_State_baseV2E+16
	str	xzr, [x19, #32]
	str	x8, [x19]
	cbz	x0, .LBB105_4
// %bb.3:
	ldr	x8, [x0]
	ldr	x8, [x8]
.Ltmp763:
	blr	x8
.Ltmp764:
.LBB105_4:
	str	xzr, [x19, #8]
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB105_5:
	.cfi_restore_state
.Ltmp765:
	bl	__clang_call_terminate
.LBB105_6:
.Ltmp762:
	bl	__clang_call_terminate
.Lfunc_end105:
	.size	_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiED2Ev, .Lfunc_end105-_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiED2Ev
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table105:
.Lexception38:
	.byte	255                             // @LPStart Encoding = omit
	.byte	156                             // @TType Encoding = indirect pcrel sdata8
	.uleb128 .Lttbase22-.Lttbaseref22
.Lttbaseref22:
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end38-.Lcst_begin38
.Lcst_begin38:
	.uleb128 .Ltmp760-.Lfunc_begin38        // >> Call Site 1 <<
	.uleb128 .Ltmp761-.Ltmp760              //   Call between .Ltmp760 and .Ltmp761
	.uleb128 .Ltmp762-.Lfunc_begin38        //     jumps to .Ltmp762
	.byte	1                               //   On action: 1
	.uleb128 .Ltmp763-.Lfunc_begin38        // >> Call Site 2 <<
	.uleb128 .Ltmp764-.Ltmp763              //   Call between .Ltmp763 and .Ltmp764
	.uleb128 .Ltmp765-.Lfunc_begin38        //     jumps to .Ltmp765
	.byte	1                               //   On action: 1
.Lcst_end38:
	.byte	1                               // >> Action Record 1 <<
                                        //   Catch TypeInfo 1
	.byte	0                               //   No further actions
	.p2align	2, 0x0
                                        // >> Catch TypeInfos <<
	.xword	0                               // TypeInfo 1
.Lttbase22:
	.p2align	2, 0x0
                                        // -- End function
	.text
	.p2align	2                               // -- Begin function _ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiED0Ev
	.type	_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiED0Ev,@function
_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiED0Ev: // @"_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiED0Ev"
.Lfunc_begin39:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception39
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
	ldr	x0, [x0, #32]
	cbz	x0, .LBB106_2
// %bb.1:
	ldr	x8, [x0]
	ldr	x8, [x8]
.Ltmp766:
	blr	x8
.Ltmp767:
.LBB106_2:
	ldr	x0, [x19, #8]
	adrp	x8, _ZTVNSt13__future_base13_State_baseV2E+16
	add	x8, x8, :lo12:_ZTVNSt13__future_base13_State_baseV2E+16
	str	xzr, [x19, #32]
	str	x8, [x19]
	cbz	x0, .LBB106_4
// %bb.3:
	ldr	x8, [x0]
	ldr	x8, [x8]
.Ltmp769:
	blr	x8
.Ltmp770:
.LBB106_4:
	mov	x0, x19
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	b	_ZdlPv
.LBB106_5:
	.cfi_restore_state
.Ltmp771:
	bl	__clang_call_terminate
.LBB106_6:
.Ltmp768:
	bl	__clang_call_terminate
.Lfunc_end106:
	.size	_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiED0Ev, .Lfunc_end106-_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiED0Ev
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table106:
.Lexception39:
	.byte	255                             // @LPStart Encoding = omit
	.byte	156                             // @TType Encoding = indirect pcrel sdata8
	.uleb128 .Lttbase23-.Lttbaseref23
.Lttbaseref23:
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end39-.Lcst_begin39
.Lcst_begin39:
	.uleb128 .Ltmp766-.Lfunc_begin39        // >> Call Site 1 <<
	.uleb128 .Ltmp767-.Ltmp766              //   Call between .Ltmp766 and .Ltmp767
	.uleb128 .Ltmp768-.Lfunc_begin39        //     jumps to .Ltmp768
	.byte	1                               //   On action: 1
	.uleb128 .Ltmp769-.Lfunc_begin39        // >> Call Site 2 <<
	.uleb128 .Ltmp770-.Ltmp769              //   Call between .Ltmp769 and .Ltmp770
	.uleb128 .Ltmp771-.Lfunc_begin39        //     jumps to .Ltmp771
	.byte	1                               //   On action: 1
.Lcst_end39:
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
	.p2align	2                               // -- Begin function _ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiE17_M_complete_asyncEv
	.type	_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiE17_M_complete_asyncEv,@function
_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiE17_M_complete_asyncEv: // @"_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiE17_M_complete_asyncEv"
.Lfunc_begin40:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception40
// %bb.0:
	sub	sp, sp, #64
	.cfi_def_cfa_offset 64
	stp	x29, x30, [sp, #32]             // 16-byte Folded Spill
	str	x19, [sp, #48]                  // 8-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 32
	.cfi_offset w19, -16
	.cfi_offset w30, -24
	.cfi_offset w29, -32
	.cfi_remember_state
	add	x9, x0, #32
	add	x10, x0, #40
	adrp	x8, _ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEEE9_M_invokeERKSt9_Any_data
	add	x8, x8, :lo12:_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEEE9_M_invokeERKSt9_Any_data
	stp	x9, x10, [sp]
	adrp	x9, _ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEEE10_M_managerERSt9_Any_dataRKSI_St18_Manager_operation
	add	x9, x9, :lo12:_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEEE10_M_managerERSt9_Any_dataRKSI_St18_Manager_operation
	stp	x9, x8, [sp, #16]
.Ltmp772:
	mov	x1, sp
	mov	w2, #1                          // =0x1
	bl	_ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb
.Ltmp773:
// %bb.1:
	ldr	x8, [sp, #16]
	cbz	x8, .LBB107_3
// %bb.2:
.Ltmp778:
	mov	x0, sp
	mov	x1, sp
	mov	w2, #3                          // =0x3
	blr	x8
.Ltmp779:
.LBB107_3:
	.cfi_def_cfa wsp, 64
	ldp	x29, x30, [sp, #32]             // 16-byte Folded Reload
	ldr	x19, [sp, #48]                  // 8-byte Folded Reload
	add	sp, sp, #64
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB107_4:
	.cfi_restore_state
.Ltmp780:
	bl	__clang_call_terminate
.LBB107_5:
.Ltmp774:
	ldr	x8, [sp, #16]
	mov	x19, x0
	cbz	x8, .LBB107_7
// %bb.6:
.Ltmp775:
	mov	x0, sp
	mov	x1, sp
	mov	w2, #3                          // =0x3
	blr	x8
.Ltmp776:
.LBB107_7:
	mov	x0, x19
	bl	_Unwind_Resume
.LBB107_8:
.Ltmp777:
	bl	__clang_call_terminate
.Lfunc_end107:
	.size	_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiE17_M_complete_asyncEv, .Lfunc_end107-_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiE17_M_complete_asyncEv
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table107:
.Lexception40:
	.byte	255                             // @LPStart Encoding = omit
	.byte	156                             // @TType Encoding = indirect pcrel sdata8
	.uleb128 .Lttbase24-.Lttbaseref24
.Lttbaseref24:
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end40-.Lcst_begin40
.Lcst_begin40:
	.uleb128 .Ltmp772-.Lfunc_begin40        // >> Call Site 1 <<
	.uleb128 .Ltmp773-.Ltmp772              //   Call between .Ltmp772 and .Ltmp773
	.uleb128 .Ltmp774-.Lfunc_begin40        //     jumps to .Ltmp774
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp778-.Lfunc_begin40        // >> Call Site 2 <<
	.uleb128 .Ltmp779-.Ltmp778              //   Call between .Ltmp778 and .Ltmp779
	.uleb128 .Ltmp780-.Lfunc_begin40        //     jumps to .Ltmp780
	.byte	1                               //   On action: 1
	.uleb128 .Ltmp775-.Lfunc_begin40        // >> Call Site 3 <<
	.uleb128 .Ltmp776-.Ltmp775              //   Call between .Ltmp775 and .Ltmp776
	.uleb128 .Ltmp777-.Lfunc_begin40        //     jumps to .Ltmp777
	.byte	1                               //   On action: 1
	.uleb128 .Ltmp776-.Lfunc_begin40        // >> Call Site 4 <<
	.uleb128 .Lfunc_end107-.Ltmp776         //   Call between .Ltmp776 and .Lfunc_end107
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end40:
	.byte	1                               // >> Action Record 1 <<
                                        //   Catch TypeInfo 1
	.byte	0                               //   No further actions
	.p2align	2, 0x0
                                        // >> Catch TypeInfos <<
	.xword	0                               // TypeInfo 1
.Lttbase24:
	.p2align	2, 0x0
                                        // -- End function
	.text
	.p2align	2                               // -- Begin function _ZNKSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiE21_M_is_deferred_futureEv
	.type	_ZNKSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiE21_M_is_deferred_futureEv,@function
_ZNKSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiE21_M_is_deferred_futureEv: // @"_ZNKSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiE21_M_is_deferred_futureEv"
	.cfi_startproc
// %bb.0:
	mov	w0, #1                          // =0x1
	ret
.Lfunc_end108:
	.size	_ZNKSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiE21_M_is_deferred_futureEv, .Lfunc_end108-_ZNKSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiE21_M_is_deferred_futureEv
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNKSt14__basic_futureIiE13_M_get_resultEv,"axG",@progbits,_ZNKSt14__basic_futureIiE13_M_get_resultEv,comdat
	.weak	_ZNKSt14__basic_futureIiE13_M_get_resultEv // -- Begin function _ZNKSt14__basic_futureIiE13_M_get_resultEv
	.p2align	2
	.type	_ZNKSt14__basic_futureIiE13_M_get_resultEv,@function
_ZNKSt14__basic_futureIiE13_M_get_resultEv: // @_ZNKSt14__basic_futureIiE13_M_get_resultEv
.Lfunc_begin41:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception41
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
	cbz	x19, .LBB109_6
// %bb.1:
	mov	x20, x19
	mov	x0, x19
	ldr	x8, [x20], #16
	ldr	x8, [x8, #16]
	blr	x8
	ldar	w8, [x20]
.LBB109_2:                              // =>This Inner Loop Header: Depth=1
	and	w21, w8, #0x7fffffff
	cmp	w21, #1
	b.eq	.LBB109_4
// %bb.3:                               //   in Loop: Header=BB109_2 Depth=1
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
	tbnz	w0, #0, .LBB109_2
.LBB109_4:
	ldr	x0, [x19, #8]
	ldr	x8, [x0, #8]
	cbnz	x8, .LBB109_7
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
.LBB109_6:
	.cfi_restore_state
	mov	w0, #3                          // =0x3
	bl	_ZSt20__throw_future_errori
.LBB109_7:
	add	x0, x29, #24
	str	x8, [x29, #24]
	bl	_ZNSt15__exception_ptr13exception_ptr9_M_addrefEv
.Ltmp781:
	add	x0, x29, #24
	bl	_ZSt17rethrow_exceptionNSt15__exception_ptr13exception_ptrE
.Ltmp782:
// %bb.8:
.LBB109_9:
.Ltmp783:
	ldr	x8, [x29, #24]
	mov	x19, x0
	cbz	x8, .LBB109_11
// %bb.10:
	add	x0, x29, #24
	bl	_ZNSt15__exception_ptr13exception_ptr10_M_releaseEv
.LBB109_11:
	mov	x0, x19
	bl	_Unwind_Resume
.Lfunc_end109:
	.size	_ZNKSt14__basic_futureIiE13_M_get_resultEv, .Lfunc_end109-_ZNKSt14__basic_futureIiE13_M_get_resultEv
	.cfi_endproc
	.section	.gcc_except_table._ZNKSt14__basic_futureIiE13_M_get_resultEv,"aG",@progbits,_ZNKSt14__basic_futureIiE13_M_get_resultEv,comdat
	.p2align	2, 0x0
GCC_except_table109:
.Lexception41:
	.byte	255                             // @LPStart Encoding = omit
	.byte	255                             // @TType Encoding = omit
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end41-.Lcst_begin41
.Lcst_begin41:
	.uleb128 .Lfunc_begin41-.Lfunc_begin41  // >> Call Site 1 <<
	.uleb128 .Ltmp781-.Lfunc_begin41        //   Call between .Lfunc_begin41 and .Ltmp781
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp781-.Lfunc_begin41        // >> Call Site 2 <<
	.uleb128 .Ltmp782-.Ltmp781              //   Call between .Ltmp781 and .Ltmp782
	.uleb128 .Ltmp783-.Lfunc_begin41        //     jumps to .Ltmp783
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp782-.Lfunc_begin41        // >> Call Site 3 <<
	.uleb128 .Lfunc_end109-.Ltmp782         //   Call between .Ltmp782 and .Lfunc_end109
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end41:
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
	cbz	x19, .LBB110_5
// %bb.1:
	add	x8, x19, #8
	ldar	x0, [x8]
	mov	x8, #4294967297                 // =0x100000001
	cmp	x0, x8
	b.ne	.LBB110_3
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
.LBB110_3:
	.cfi_restore_state
	.cfi_remember_state
	adrp	x8, __libc_single_threaded
	ldrb	w8, [x8, :lo12:__libc_single_threaded]
	cbz	w8, .LBB110_6
// %bb.4:
	sub	w8, w0, #1
	str	w8, [x19, #8]
	cmp	w0, #1
	b.eq	.LBB110_7
.LBB110_5:
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB110_6:
	.cfi_restore_state
	add	x1, x19, #8
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_acq_rel
                                        // kill: def $w0 killed $w0 def $x0
	cmp	w0, #1
	b.ne	.LBB110_5
.LBB110_7:
	mov	x0, x19
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	b	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE24_M_release_last_use_coldEv
.Lfunc_end110:
	.size	_ZNSt14__basic_futureIiE6_ResetD2Ev, .Lfunc_end110-_ZNSt14__basic_futureIiE6_ResetD2Ev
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
.Lfunc_end111:
	.size	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev, .Lfunc_end111-_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev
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
.Lfunc_end112:
	.size	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv, .Lfunc_end112-_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv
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
.Lfunc_end113:
	.size	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv, .Lfunc_end113-_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv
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
	b.eq	.LBB114_5
// %bb.1:
	ldr	x8, [x1, #8]
	adrp	x9, _ZTSSt19_Sp_make_shared_tag
	add	x9, x9, :lo12:_ZTSSt19_Sp_make_shared_tag
	cmp	x8, x9
	b.eq	.LBB114_5
// %bb.2:
	ldrb	w9, [x8]
	cmp	w9, #42
	b.eq	.LBB114_4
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
	cbz	w8, .LBB114_5
.LBB114_4:
	mov	x0, xzr
.LBB114_5:
	ret
.Lfunc_end114:
	.size	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info, .Lfunc_end114-_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE10_M_destroyEv,"axG",@progbits,_ZNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE10_M_destroyEv,comdat
	.weak	_ZNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE10_M_destroyEv // -- Begin function _ZNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE10_M_destroyEv
	.p2align	2
	.type	_ZNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE10_M_destroyEv,@function
_ZNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE10_M_destroyEv: // @_ZNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE10_M_destroyEv
	.cfi_startproc
// %bb.0:
	ldr	x8, [x0]
	ldr	x1, [x8, #16]
	br	x1
.Lfunc_end115:
	.size	_ZNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE10_M_destroyEv, .Lfunc_end115-_ZNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE10_M_destroyEv
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev,"axG",@progbits,_ZNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev,comdat
	.weak	_ZNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev // -- Begin function _ZNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev
	.p2align	2
	.type	_ZNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev,@function
_ZNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev: // @_ZNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev
	.cfi_startproc
// %bb.0:
	ldrb	w8, [x0, #48]
	adrp	x9, _ZTVNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE+16
	add	x9, x9, :lo12:_ZTVNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE+16
	str	x9, [x0]
	cbz	w8, .LBB116_3
// %bb.1:
	ldr	x8, [x0, #16]
	add	x9, x0, #32
	cmp	x8, x9
	b.eq	.LBB116_3
// %bb.2:
	stp	x29, x30, [sp, #-32]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 32
	str	x19, [sp, #16]                  // 8-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 32
	.cfi_offset w19, -16
	.cfi_offset w30, -24
	.cfi_offset w29, -32
	mov	x19, x0
	mov	x0, x8
	bl	_ZdlPv
	mov	x0, x19
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
.LBB116_3:
	b	_ZNSt13__future_base12_Result_baseD2Ev
.Lfunc_end116:
	.size	_ZNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev, .Lfunc_end116-_ZNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED0Ev,"axG",@progbits,_ZNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED0Ev,comdat
	.weak	_ZNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED0Ev // -- Begin function _ZNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED0Ev
	.p2align	2
	.type	_ZNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED0Ev,@function
_ZNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED0Ev: // @_ZNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED0Ev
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
	ldrb	w8, [x0, #48]
	mov	x19, x0
	adrp	x9, _ZTVNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE+16
	add	x9, x9, :lo12:_ZTVNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE+16
	str	x9, [x0]
	cbz	w8, .LBB117_3
// %bb.1:
	ldr	x0, [x19, #16]
	add	x8, x19, #32
	cmp	x0, x8
	b.eq	.LBB117_3
// %bb.2:
	bl	_ZdlPv
.LBB117_3:
	mov	x0, x19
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
.Lfunc_end117:
	.size	_ZNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED0Ev, .Lfunc_end117-_ZNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED0Ev
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOSD_EEE9_M_invokeERKSt9_Any_data,"axG",@progbits,_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOSD_EEE9_M_invokeERKSt9_Any_data,comdat
	.weak	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOSD_EEE9_M_invokeERKSt9_Any_data // -- Begin function _ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOSD_EEE9_M_invokeERKSt9_Any_data
	.p2align	2
	.type	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOSD_EEE9_M_invokeERKSt9_Any_data,@function
_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOSD_EEE9_M_invokeERKSt9_Any_data: // @_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOSD_EEE9_M_invokeERKSt9_Any_data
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
	ldp	x9, x22, [x0]
	mov	x19, x0
	mov	x20, x8
	ldr	x21, [x9, #16]
	mov	x23, x22
	add	x0, x21, #32
	str	x0, [x21, #16]
	ldr	x1, [x23], #16
	cmp	x1, x23
	b.eq	.LBB118_2
// %bb.1:
	str	x1, [x21, #16]
	ldr	x8, [x23]
	str	x8, [x21, #32]
	b	.LBB118_3
.LBB118_2:
	ldr	x8, [x22, #8]
	add	x2, x8, #1
	bl	memcpy
.LBB118_3:
	ldr	x8, [x22, #8]
	mov	w9, #1                          // =0x1
	str	x8, [x21, #24]
	strb	wzr, [x22, #16]
	ldr	x8, [x19]
	stp	x23, xzr, [x22]
	strb	w9, [x21, #48]
	ldr	x9, [x8, #16]
	str	xzr, [x8, #16]
	str	x9, [x20]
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
.Lfunc_end118:
	.size	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOSD_EEE9_M_invokeERKSt9_Any_data, .Lfunc_end118-_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOSD_EEE9_M_invokeERKSt9_Any_data
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOSD_EEE10_M_managerERSt9_Any_dataRKSH_St18_Manager_operation,"axG",@progbits,_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOSD_EEE10_M_managerERSt9_Any_dataRKSH_St18_Manager_operation,comdat
	.weak	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOSD_EEE10_M_managerERSt9_Any_dataRKSH_St18_Manager_operation // -- Begin function _ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOSD_EEE10_M_managerERSt9_Any_dataRKSH_St18_Manager_operation
	.p2align	2
	.type	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOSD_EEE10_M_managerERSt9_Any_dataRKSH_St18_Manager_operation,@function
_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOSD_EEE10_M_managerERSt9_Any_dataRKSH_St18_Manager_operation: // @_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOSD_EEE10_M_managerERSt9_Any_dataRKSH_St18_Manager_operation
	.cfi_startproc
// %bb.0:
	cmp	w2, #2
	b.eq	.LBB119_5
// %bb.1:
	cmp	w2, #1
	b.eq	.LBB119_4
// %bb.2:
	cbnz	w2, .LBB119_6
// %bb.3:
	adrp	x8, _ZTINSt13__future_base13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOS7_EE
	add	x8, x8, :lo12:_ZTINSt13__future_base13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOS7_EE
	str	x8, [x0]
	mov	w0, wzr
	ret
.LBB119_4:
	str	x1, [x0]
	mov	w0, wzr
	ret
.LBB119_5:
	ldr	q0, [x1]
	str	q0, [x0]
.LBB119_6:
	mov	w0, wzr
	ret
.Lfunc_end119:
	.size	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOSD_EEE10_M_managerERSt9_Any_dataRKSH_St18_Manager_operation, .Lfunc_end119-_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOSD_EEE10_M_managerERSt9_Any_dataRKSH_St18_Manager_operation
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNKSt14__basic_futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE13_M_get_resultEv,"axG",@progbits,_ZNKSt14__basic_futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE13_M_get_resultEv,comdat
	.weak	_ZNKSt14__basic_futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE13_M_get_resultEv // -- Begin function _ZNKSt14__basic_futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE13_M_get_resultEv
	.p2align	2
	.type	_ZNKSt14__basic_futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE13_M_get_resultEv,@function
_ZNKSt14__basic_futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE13_M_get_resultEv: // @_ZNKSt14__basic_futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE13_M_get_resultEv
.Lfunc_begin42:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception42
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
	cbz	x19, .LBB120_6
// %bb.1:
	mov	x20, x19
	mov	x0, x19
	ldr	x8, [x20], #16
	ldr	x8, [x8, #16]
	blr	x8
	ldar	w8, [x20]
.LBB120_2:                              // =>This Inner Loop Header: Depth=1
	and	w21, w8, #0x7fffffff
	cmp	w21, #1
	b.eq	.LBB120_4
// %bb.3:                               //   in Loop: Header=BB120_2 Depth=1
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
	tbnz	w0, #0, .LBB120_2
.LBB120_4:
	ldr	x0, [x19, #8]
	ldr	x8, [x0, #8]
	cbnz	x8, .LBB120_7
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
.LBB120_6:
	.cfi_restore_state
	mov	w0, #3                          // =0x3
	bl	_ZSt20__throw_future_errori
.LBB120_7:
	add	x0, x29, #24
	str	x8, [x29, #24]
	bl	_ZNSt15__exception_ptr13exception_ptr9_M_addrefEv
.Ltmp784:
	add	x0, x29, #24
	bl	_ZSt17rethrow_exceptionNSt15__exception_ptr13exception_ptrE
.Ltmp785:
// %bb.8:
.LBB120_9:
.Ltmp786:
	ldr	x8, [x29, #24]
	mov	x19, x0
	cbz	x8, .LBB120_11
// %bb.10:
	add	x0, x29, #24
	bl	_ZNSt15__exception_ptr13exception_ptr10_M_releaseEv
.LBB120_11:
	mov	x0, x19
	bl	_Unwind_Resume
.Lfunc_end120:
	.size	_ZNKSt14__basic_futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE13_M_get_resultEv, .Lfunc_end120-_ZNKSt14__basic_futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE13_M_get_resultEv
	.cfi_endproc
	.section	.gcc_except_table._ZNKSt14__basic_futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE13_M_get_resultEv,"aG",@progbits,_ZNKSt14__basic_futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE13_M_get_resultEv,comdat
	.p2align	2, 0x0
GCC_except_table120:
.Lexception42:
	.byte	255                             // @LPStart Encoding = omit
	.byte	255                             // @TType Encoding = omit
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end42-.Lcst_begin42
.Lcst_begin42:
	.uleb128 .Lfunc_begin42-.Lfunc_begin42  // >> Call Site 1 <<
	.uleb128 .Ltmp784-.Lfunc_begin42        //   Call between .Lfunc_begin42 and .Ltmp784
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp784-.Lfunc_begin42        // >> Call Site 2 <<
	.uleb128 .Ltmp785-.Ltmp784              //   Call between .Ltmp784 and .Ltmp785
	.uleb128 .Ltmp786-.Lfunc_begin42        //     jumps to .Ltmp786
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp785-.Lfunc_begin42        // >> Call Site 3 <<
	.uleb128 .Lfunc_end120-.Ltmp785         //   Call between .Ltmp785 and .Lfunc_end120
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end42:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZNSt14__basic_futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE6_ResetD2Ev,"axG",@progbits,_ZNSt14__basic_futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE6_ResetD2Ev,comdat
	.weak	_ZNSt14__basic_futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE6_ResetD2Ev // -- Begin function _ZNSt14__basic_futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE6_ResetD2Ev
	.p2align	2
	.type	_ZNSt14__basic_futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE6_ResetD2Ev,@function
_ZNSt14__basic_futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE6_ResetD2Ev: // @_ZNSt14__basic_futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE6_ResetD2Ev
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
	cbz	x19, .LBB121_5
// %bb.1:
	add	x8, x19, #8
	ldar	x0, [x8]
	mov	x8, #4294967297                 // =0x100000001
	cmp	x0, x8
	b.ne	.LBB121_3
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
.LBB121_3:
	.cfi_restore_state
	.cfi_remember_state
	adrp	x8, __libc_single_threaded
	ldrb	w8, [x8, :lo12:__libc_single_threaded]
	cbz	w8, .LBB121_6
// %bb.4:
	sub	w8, w0, #1
	str	w8, [x19, #8]
	cmp	w0, #1
	b.eq	.LBB121_7
.LBB121_5:
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB121_6:
	.cfi_restore_state
	add	x1, x19, #8
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_acq_rel
                                        // kill: def $w0 killed $w0 def $x0
	cmp	w0, #1
	b.ne	.LBB121_5
.LBB121_7:
	mov	x0, x19
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	b	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE24_M_release_last_use_coldEv
.Lfunc_end121:
	.size	_ZNSt14__basic_futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE6_ResetD2Ev, .Lfunc_end121-_ZNSt14__basic_futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE6_ResetD2Ev
	.cfi_endproc
                                        // -- End function
	.text
	.p2align	2                               // -- Begin function _ZStL19__create_task_stateIFiiEZ4mainE3$_4SaIiEESt10shared_ptrINSt13__future_base16_Task_state_baseIT_EEEOT0_RKT1_
	.type	_ZStL19__create_task_stateIFiiEZ4mainE3$_4SaIiEESt10shared_ptrINSt13__future_base16_Task_state_baseIT_EEEOT0_RKT1_,@function
_ZStL19__create_task_stateIFiiEZ4mainE3$_4SaIiEESt10shared_ptrINSt13__future_base16_Task_state_baseIT_EEEOT0_RKT1_: // @"_ZStL19__create_task_stateIFiiEZ4mainE3$_4SaIiEESt10shared_ptrINSt13__future_base16_Task_state_baseIT_EEEOT0_RKT1_"
.Lfunc_begin43:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception43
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
	mov	w0, #64                         // =0x40
	mov	x20, x8
	bl	_Znwm
	movi	v0.2s, #1
	adrp	x8, _ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE+16
	add	x8, x8, :lo12:_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE+16
	mov	x19, x0
	str	x8, [x0]
	adrp	x8, _ZTVNSt13__future_base16_Task_state_baseIFiiEEE+16
	add	x8, x8, :lo12:_ZTVNSt13__future_base16_Task_state_baseIFiiEEE+16
	mov	x21, x0
	str	xzr, [x0, #24]
	str	wzr, [x0, #32]
	str	x8, [x21, #16]!
	str	d0, [x0, #8]
	strb	wzr, [x0, #36]
	str	wzr, [x0, #40]
.Ltmp787:
	mov	w0, #24                         // =0x18
	bl	_Znwm
.Ltmp788:
// %bb.1:
.Ltmp790:
	mov	x22, x0
	bl	_ZNSt13__future_base12_Result_baseC2Ev
.Ltmp791:
// %bb.2:
	adrp	x8, _ZTVNSt13__future_base7_ResultIiEE+16
	add	x8, x8, :lo12:_ZTVNSt13__future_base7_ResultIiEE+16
	strb	wzr, [x22, #20]
	str	x8, [x22]
	adrp	x8, _ZTVNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEE+16
	add	x8, x8, :lo12:_ZTVNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEE+16
	str	x22, [x19, #48]
	str	x8, [x19, #16]
	stp	x21, x19, [x20]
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
.LBB122_3:
	.cfi_restore_state
.Ltmp792:
	bl	__clang_call_terminate
.LBB122_4:
.Ltmp789:
	mov	x20, x0
	mov	x0, x21
	bl	_ZNSt13__future_base13_State_baseV2D2Ev
	mov	x0, x19
	bl	_ZdlPv
	mov	x0, x20
	bl	_Unwind_Resume
.Lfunc_end122:
	.size	_ZStL19__create_task_stateIFiiEZ4mainE3$_4SaIiEESt10shared_ptrINSt13__future_base16_Task_state_baseIT_EEEOT0_RKT1_, .Lfunc_end122-_ZStL19__create_task_stateIFiiEZ4mainE3$_4SaIiEESt10shared_ptrINSt13__future_base16_Task_state_baseIT_EEEOT0_RKT1_
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table122:
.Lexception43:
	.byte	255                             // @LPStart Encoding = omit
	.byte	156                             // @TType Encoding = indirect pcrel sdata8
	.uleb128 .Lttbase25-.Lttbaseref25
.Lttbaseref25:
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end43-.Lcst_begin43
.Lcst_begin43:
	.uleb128 .Lfunc_begin43-.Lfunc_begin43  // >> Call Site 1 <<
	.uleb128 .Ltmp787-.Lfunc_begin43        //   Call between .Lfunc_begin43 and .Ltmp787
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp787-.Lfunc_begin43        // >> Call Site 2 <<
	.uleb128 .Ltmp788-.Ltmp787              //   Call between .Ltmp787 and .Ltmp788
	.uleb128 .Ltmp789-.Lfunc_begin43        //     jumps to .Ltmp789
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp790-.Lfunc_begin43        // >> Call Site 3 <<
	.uleb128 .Ltmp791-.Ltmp790              //   Call between .Ltmp790 and .Ltmp791
	.uleb128 .Ltmp792-.Lfunc_begin43        //     jumps to .Ltmp792
	.byte	1                               //   On action: 1
	.uleb128 .Ltmp791-.Lfunc_begin43        // >> Call Site 4 <<
	.uleb128 .Lfunc_end122-.Ltmp791         //   Call between .Ltmp791 and .Lfunc_end122
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end43:
	.byte	1                               // >> Action Record 1 <<
                                        //   Catch TypeInfo 1
	.byte	0                               //   No further actions
	.p2align	2, 0x0
                                        // >> Catch TypeInfos <<
	.xword	0                               // TypeInfo 1
.Lttbase25:
	.p2align	2, 0x0
                                        // -- End function
	.text
	.p2align	2                               // -- Begin function _ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EED2Ev
	.type	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EED2Ev,@function
_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EED2Ev: // @"_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EED2Ev"
	.cfi_startproc
// %bb.0:
	ret
.Lfunc_end123:
	.size	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EED2Ev, .Lfunc_end123-_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EED2Ev
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EED0Ev
	.type	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EED0Ev,@function
_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EED0Ev: // @"_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EED0Ev"
	.cfi_startproc
// %bb.0:
	b	_ZdlPv
.Lfunc_end124:
	.size	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EED0Ev, .Lfunc_end124-_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EED0Ev
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv
	.type	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv,@function
_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv: // @"_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv"
.Lfunc_begin44:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception44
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
	ldr	x0, [x0, #48]
	adrp	x8, _ZTVNSt13__future_base16_Task_state_baseIFiiEEE+16
	add	x8, x8, :lo12:_ZTVNSt13__future_base16_Task_state_baseIFiiEEE+16
	str	x8, [x19, #16]
	cbz	x0, .LBB125_2
// %bb.1:
	ldr	x8, [x0]
	ldr	x8, [x8]
.Ltmp793:
	blr	x8
.Ltmp794:
.LBB125_2:
	ldr	x0, [x19, #24]
	adrp	x8, _ZTVNSt13__future_base13_State_baseV2E+16
	add	x8, x8, :lo12:_ZTVNSt13__future_base13_State_baseV2E+16
	str	xzr, [x19, #48]
	str	x8, [x19, #16]
	cbz	x0, .LBB125_4
// %bb.3:
	ldr	x8, [x0]
	ldr	x8, [x8]
.Ltmp796:
	blr	x8
.Ltmp797:
.LBB125_4:
	str	xzr, [x19, #24]
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB125_5:
	.cfi_restore_state
.Ltmp798:
	bl	__clang_call_terminate
.LBB125_6:
.Ltmp795:
	bl	__clang_call_terminate
.Lfunc_end125:
	.size	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv, .Lfunc_end125-_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table125:
.Lexception44:
	.byte	255                             // @LPStart Encoding = omit
	.byte	156                             // @TType Encoding = indirect pcrel sdata8
	.uleb128 .Lttbase26-.Lttbaseref26
.Lttbaseref26:
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end44-.Lcst_begin44
.Lcst_begin44:
	.uleb128 .Ltmp793-.Lfunc_begin44        // >> Call Site 1 <<
	.uleb128 .Ltmp794-.Ltmp793              //   Call between .Ltmp793 and .Ltmp794
	.uleb128 .Ltmp795-.Lfunc_begin44        //     jumps to .Ltmp795
	.byte	1                               //   On action: 1
	.uleb128 .Ltmp796-.Lfunc_begin44        // >> Call Site 2 <<
	.uleb128 .Ltmp797-.Ltmp796              //   Call between .Ltmp796 and .Ltmp797
	.uleb128 .Ltmp798-.Lfunc_begin44        //     jumps to .Ltmp798
	.byte	1                               //   On action: 1
.Lcst_end44:
	.byte	1                               // >> Action Record 1 <<
                                        //   Catch TypeInfo 1
	.byte	0                               //   No further actions
	.p2align	2, 0x0
                                        // >> Catch TypeInfos <<
	.xword	0                               // TypeInfo 1
.Lttbase26:
	.p2align	2, 0x0
                                        // -- End function
	.text
	.p2align	2                               // -- Begin function _ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv
	.type	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv,@function
_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv: // @"_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv"
	.cfi_startproc
// %bb.0:
	b	_ZdlPv
.Lfunc_end126:
	.size	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv, .Lfunc_end126-_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info
	.type	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info,@function
_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info: // @"_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info"
	.cfi_startproc
// %bb.0:
	adrp	x8, _ZZNSt19_Sp_make_shared_tag5_S_tiEvE5__tag
	add	x8, x8, :lo12:_ZZNSt19_Sp_make_shared_tag5_S_tiEvE5__tag
	add	x0, x0, #16
	cmp	x1, x8
	b.eq	.LBB127_5
// %bb.1:
	ldr	x8, [x1, #8]
	adrp	x9, _ZTSSt19_Sp_make_shared_tag
	add	x9, x9, :lo12:_ZTSSt19_Sp_make_shared_tag
	cmp	x8, x9
	b.eq	.LBB127_5
// %bb.2:
	ldrb	w9, [x8]
	cmp	w9, #42
	b.eq	.LBB127_4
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
	cbz	w8, .LBB127_5
.LBB127_4:
	mov	x0, xzr
.LBB127_5:
	ret
.Lfunc_end127:
	.size	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info, .Lfunc_end127-_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEED2Ev
	.type	_ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEED2Ev,@function
_ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEED2Ev: // @"_ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEED2Ev"
.Lfunc_begin45:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception45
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
	ldr	x0, [x0, #32]
	adrp	x8, _ZTVNSt13__future_base16_Task_state_baseIFiiEEE+16
	add	x8, x8, :lo12:_ZTVNSt13__future_base16_Task_state_baseIFiiEEE+16
	str	x8, [x19]
	cbz	x0, .LBB128_2
// %bb.1:
	ldr	x8, [x0]
	ldr	x8, [x8]
.Ltmp799:
	blr	x8
.Ltmp800:
.LBB128_2:
	ldr	x0, [x19, #8]
	adrp	x8, _ZTVNSt13__future_base13_State_baseV2E+16
	add	x8, x8, :lo12:_ZTVNSt13__future_base13_State_baseV2E+16
	str	xzr, [x19, #32]
	str	x8, [x19]
	cbz	x0, .LBB128_4
// %bb.3:
	ldr	x8, [x0]
	ldr	x8, [x8]
.Ltmp802:
	blr	x8
.Ltmp803:
.LBB128_4:
	str	xzr, [x19, #8]
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB128_5:
	.cfi_restore_state
.Ltmp804:
	bl	__clang_call_terminate
.LBB128_6:
.Ltmp801:
	bl	__clang_call_terminate
.Lfunc_end128:
	.size	_ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEED2Ev, .Lfunc_end128-_ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEED2Ev
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table128:
.Lexception45:
	.byte	255                             // @LPStart Encoding = omit
	.byte	156                             // @TType Encoding = indirect pcrel sdata8
	.uleb128 .Lttbase27-.Lttbaseref27
.Lttbaseref27:
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end45-.Lcst_begin45
.Lcst_begin45:
	.uleb128 .Ltmp799-.Lfunc_begin45        // >> Call Site 1 <<
	.uleb128 .Ltmp800-.Ltmp799              //   Call between .Ltmp799 and .Ltmp800
	.uleb128 .Ltmp801-.Lfunc_begin45        //     jumps to .Ltmp801
	.byte	1                               //   On action: 1
	.uleb128 .Ltmp802-.Lfunc_begin45        // >> Call Site 2 <<
	.uleb128 .Ltmp803-.Ltmp802              //   Call between .Ltmp802 and .Ltmp803
	.uleb128 .Ltmp804-.Lfunc_begin45        //     jumps to .Ltmp804
	.byte	1                               //   On action: 1
.Lcst_end45:
	.byte	1                               // >> Action Record 1 <<
                                        //   Catch TypeInfo 1
	.byte	0                               //   No further actions
	.p2align	2, 0x0
                                        // >> Catch TypeInfos <<
	.xword	0                               // TypeInfo 1
.Lttbase27:
	.p2align	2, 0x0
                                        // -- End function
	.text
	.p2align	2                               // -- Begin function _ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEED0Ev
	.type	_ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEED0Ev,@function
_ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEED0Ev: // @"_ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEED0Ev"
.Lfunc_begin46:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception46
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
	ldr	x0, [x0, #32]
	adrp	x8, _ZTVNSt13__future_base16_Task_state_baseIFiiEEE+16
	add	x8, x8, :lo12:_ZTVNSt13__future_base16_Task_state_baseIFiiEEE+16
	str	x8, [x19]
	cbz	x0, .LBB129_2
// %bb.1:
	ldr	x8, [x0]
	ldr	x8, [x8]
.Ltmp805:
	blr	x8
.Ltmp806:
.LBB129_2:
	ldr	x0, [x19, #8]
	adrp	x8, _ZTVNSt13__future_base13_State_baseV2E+16
	add	x8, x8, :lo12:_ZTVNSt13__future_base13_State_baseV2E+16
	str	xzr, [x19, #32]
	str	x8, [x19]
	cbz	x0, .LBB129_4
// %bb.3:
	ldr	x8, [x0]
	ldr	x8, [x8]
.Ltmp808:
	blr	x8
.Ltmp809:
.LBB129_4:
	mov	x0, x19
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	b	_ZdlPv
.LBB129_5:
	.cfi_restore_state
.Ltmp810:
	bl	__clang_call_terminate
.LBB129_6:
.Ltmp807:
	bl	__clang_call_terminate
.Lfunc_end129:
	.size	_ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEED0Ev, .Lfunc_end129-_ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEED0Ev
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table129:
.Lexception46:
	.byte	255                             // @LPStart Encoding = omit
	.byte	156                             // @TType Encoding = indirect pcrel sdata8
	.uleb128 .Lttbase28-.Lttbaseref28
.Lttbaseref28:
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end46-.Lcst_begin46
.Lcst_begin46:
	.uleb128 .Ltmp805-.Lfunc_begin46        // >> Call Site 1 <<
	.uleb128 .Ltmp806-.Ltmp805              //   Call between .Ltmp805 and .Ltmp806
	.uleb128 .Ltmp807-.Lfunc_begin46        //     jumps to .Ltmp807
	.byte	1                               //   On action: 1
	.uleb128 .Ltmp808-.Lfunc_begin46        // >> Call Site 2 <<
	.uleb128 .Ltmp809-.Ltmp808              //   Call between .Ltmp808 and .Ltmp809
	.uleb128 .Ltmp810-.Lfunc_begin46        //     jumps to .Ltmp810
	.byte	1                               //   On action: 1
.Lcst_end46:
	.byte	1                               // >> Action Record 1 <<
                                        //   Catch TypeInfo 1
	.byte	0                               //   No further actions
	.p2align	2, 0x0
                                        // >> Catch TypeInfos <<
	.xword	0                               // TypeInfo 1
.Lttbase28:
	.p2align	2, 0x0
                                        // -- End function
	.text
	.p2align	2                               // -- Begin function _ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOi
	.type	_ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOi,@function
_ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOi: // @"_ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOi"
.Lfunc_begin47:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception47
// %bb.0:
	sub	sp, sp, #80
	.cfi_def_cfa_offset 80
	stp	x29, x30, [sp, #48]             // 16-byte Folded Spill
	str	x19, [sp, #64]                  // 8-byte Folded Spill
	add	x29, sp, #48
	.cfi_def_cfa w29, 32
	.cfi_offset w19, -16
	.cfi_offset w30, -24
	.cfi_offset w29, -32
	.cfi_remember_state
	sub	x8, x29, #16
	add	x9, x0, #32
	stp	x0, x1, [x29, #-16]
	stp	x9, x8, [sp]
	adrp	x8, _ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_EZNS1_11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOiEUlvE_iEEE9_M_invokeERKSt9_Any_data
	add	x8, x8, :lo12:_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_EZNS1_11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOiEUlvE_iEEE9_M_invokeERKSt9_Any_data
	adrp	x9, _ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_EZNS1_11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOiEUlvE_iEEE10_M_managerERSt9_Any_dataRKSJ_St18_Manager_operation
	add	x9, x9, :lo12:_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_EZNS1_11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOiEUlvE_iEEE10_M_managerERSt9_Any_dataRKSJ_St18_Manager_operation
	stp	x9, x8, [sp, #16]
.Ltmp811:
	mov	x1, sp
	mov	w2, wzr
	bl	_ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb
.Ltmp812:
// %bb.1:
	ldr	x8, [sp, #16]
	cbz	x8, .LBB130_3
// %bb.2:
.Ltmp817:
	mov	x0, sp
	mov	x1, sp
	mov	w2, #3                          // =0x3
	blr	x8
.Ltmp818:
.LBB130_3:
	.cfi_def_cfa wsp, 80
	ldp	x29, x30, [sp, #48]             // 16-byte Folded Reload
	ldr	x19, [sp, #64]                  // 8-byte Folded Reload
	add	sp, sp, #80
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB130_4:
	.cfi_restore_state
.Ltmp819:
	bl	__clang_call_terminate
.LBB130_5:
.Ltmp813:
	ldr	x8, [sp, #16]
	mov	x19, x0
	cbz	x8, .LBB130_7
// %bb.6:
.Ltmp814:
	mov	x0, sp
	mov	x1, sp
	mov	w2, #3                          // =0x3
	blr	x8
.Ltmp815:
.LBB130_7:
	mov	x0, x19
	bl	_Unwind_Resume
.LBB130_8:
.Ltmp816:
	bl	__clang_call_terminate
.Lfunc_end130:
	.size	_ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOi, .Lfunc_end130-_ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOi
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table130:
.Lexception47:
	.byte	255                             // @LPStart Encoding = omit
	.byte	156                             // @TType Encoding = indirect pcrel sdata8
	.uleb128 .Lttbase29-.Lttbaseref29
.Lttbaseref29:
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end47-.Lcst_begin47
.Lcst_begin47:
	.uleb128 .Ltmp811-.Lfunc_begin47        // >> Call Site 1 <<
	.uleb128 .Ltmp812-.Ltmp811              //   Call between .Ltmp811 and .Ltmp812
	.uleb128 .Ltmp813-.Lfunc_begin47        //     jumps to .Ltmp813
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp817-.Lfunc_begin47        // >> Call Site 2 <<
	.uleb128 .Ltmp818-.Ltmp817              //   Call between .Ltmp817 and .Ltmp818
	.uleb128 .Ltmp819-.Lfunc_begin47        //     jumps to .Ltmp819
	.byte	1                               //   On action: 1
	.uleb128 .Ltmp814-.Lfunc_begin47        // >> Call Site 3 <<
	.uleb128 .Ltmp815-.Ltmp814              //   Call between .Ltmp814 and .Ltmp815
	.uleb128 .Ltmp816-.Lfunc_begin47        //     jumps to .Ltmp816
	.byte	1                               //   On action: 1
	.uleb128 .Ltmp815-.Lfunc_begin47        // >> Call Site 4 <<
	.uleb128 .Lfunc_end130-.Ltmp815         //   Call between .Ltmp815 and .Lfunc_end130
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end47:
	.byte	1                               // >> Action Record 1 <<
                                        //   Catch TypeInfo 1
	.byte	0                               //   No further actions
	.p2align	2, 0x0
                                        // >> Catch TypeInfos <<
	.xword	0                               // TypeInfo 1
.Lttbase29:
	.p2align	2, 0x0
                                        // -- End function
	.text
	.p2align	2                               // -- Begin function _ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS_13_State_baseV2EE
	.type	_ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS_13_State_baseV2EE,@function
_ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS_13_State_baseV2EE: // @"_ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS_13_State_baseV2EE"
.Lfunc_begin48:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception48
// %bb.0:
	sub	sp, sp, #96
	.cfi_def_cfa_offset 96
	stp	x29, x30, [sp, #64]             // 16-byte Folded Spill
	stp	x20, x19, [sp, #80]             // 16-byte Folded Spill
	add	x29, sp, #64
	.cfi_def_cfa w29, 32
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w30, -24
	.cfi_offset w29, -32
	.cfi_remember_state
	add	x8, x0, #32
	sub	x9, x29, #16
	ldr	q0, [x2]
	adrp	x10, _ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_EZNS1_11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS1_13_State_baseV2EEEUlvE_iEEE9_M_invokeERKSt9_Any_data
	add	x10, x10, :lo12:_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_EZNS1_11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS1_13_State_baseV2EEEUlvE_iEEE9_M_invokeERKSt9_Any_data
	stp	x8, x9, [sp, #16]
	adrp	x8, _ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_EZNS1_11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS1_13_State_baseV2EEEUlvE_iEEE10_M_managerERSt9_Any_dataRKSM_St18_Manager_operation
	add	x8, x8, :lo12:_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_EZNS1_11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS1_13_State_baseV2EEEUlvE_iEEE10_M_managerERSt9_Any_dataRKSM_St18_Manager_operation
	stp	x0, x1, [x29, #-16]
	stp	x8, x10, [sp, #32]
	str	q0, [sp]
	stp	xzr, xzr, [x2]
.Ltmp820:
	add	x1, sp, #16
	mov	x2, sp
	bl	_ZNSt13__future_base13_State_baseV221_M_set_delayed_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEESt8weak_ptrIS0_E
.Ltmp821:
// %bb.1:
	ldr	x19, [sp, #8]
	cbz	x19, .LBB131_5
// %bb.2:
	adrp	x8, __libc_single_threaded
	ldrb	w8, [x8, :lo12:__libc_single_threaded]
	cbz	w8, .LBB131_8
// %bb.3:
	ldr	w0, [x19, #12]
	sub	w8, w0, #1
	str	w8, [x19, #12]
	cmp	w0, #1
	b.ne	.LBB131_5
.LBB131_4:
	ldr	x8, [x19]
	mov	x0, x19
	ldr	x8, [x8, #24]
	blr	x8
.LBB131_5:
	ldr	x8, [sp, #32]
	cbz	x8, .LBB131_7
// %bb.6:
.Ltmp826:
	add	x0, sp, #16
	add	x1, sp, #16
	mov	w2, #3                          // =0x3
	blr	x8
.Ltmp827:
.LBB131_7:
	.cfi_def_cfa wsp, 96
	ldp	x20, x19, [sp, #80]             // 16-byte Folded Reload
	ldp	x29, x30, [sp, #64]             // 16-byte Folded Reload
	add	sp, sp, #96
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB131_8:
	.cfi_restore_state
	add	x1, x19, #12
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_acq_rel
	cmp	w0, #1
	b.eq	.LBB131_4
	b	.LBB131_5
.LBB131_9:
.Ltmp828:
	bl	__clang_call_terminate
.LBB131_10:
.Ltmp822:
	ldr	x20, [sp, #8]
	mov	x19, x0
	cbz	x20, .LBB131_16
// %bb.11:
	adrp	x8, __libc_single_threaded
	ldrb	w8, [x8, :lo12:__libc_single_threaded]
	cbnz	w8, .LBB131_13
// %bb.12:
	add	x1, x20, #12
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_acq_rel
	b	.LBB131_14
.LBB131_13:
	ldr	w0, [x20, #12]
	sub	w8, w0, #1
	str	w8, [x20, #12]
.LBB131_14:
	cmp	w0, #1
	b.ne	.LBB131_16
// %bb.15:
	ldr	x8, [x20]
	mov	x0, x20
	ldr	x8, [x8, #24]
	blr	x8
.LBB131_16:
	ldr	x8, [sp, #32]
	cbz	x8, .LBB131_18
// %bb.17:
.Ltmp823:
	add	x0, sp, #16
	add	x1, sp, #16
	mov	w2, #3                          // =0x3
	blr	x8
.Ltmp824:
.LBB131_18:
	mov	x0, x19
	bl	_Unwind_Resume
.LBB131_19:
.Ltmp825:
	bl	__clang_call_terminate
.Lfunc_end131:
	.size	_ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS_13_State_baseV2EE, .Lfunc_end131-_ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS_13_State_baseV2EE
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table131:
.Lexception48:
	.byte	255                             // @LPStart Encoding = omit
	.byte	156                             // @TType Encoding = indirect pcrel sdata8
	.uleb128 .Lttbase30-.Lttbaseref30
.Lttbaseref30:
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end48-.Lcst_begin48
.Lcst_begin48:
	.uleb128 .Ltmp820-.Lfunc_begin48        // >> Call Site 1 <<
	.uleb128 .Ltmp821-.Ltmp820              //   Call between .Ltmp820 and .Ltmp821
	.uleb128 .Ltmp822-.Lfunc_begin48        //     jumps to .Ltmp822
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp821-.Lfunc_begin48        // >> Call Site 2 <<
	.uleb128 .Ltmp826-.Ltmp821              //   Call between .Ltmp821 and .Ltmp826
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp826-.Lfunc_begin48        // >> Call Site 3 <<
	.uleb128 .Ltmp827-.Ltmp826              //   Call between .Ltmp826 and .Ltmp827
	.uleb128 .Ltmp828-.Lfunc_begin48        //     jumps to .Ltmp828
	.byte	1                               //   On action: 1
	.uleb128 .Ltmp827-.Lfunc_begin48        // >> Call Site 4 <<
	.uleb128 .Ltmp823-.Ltmp827              //   Call between .Ltmp827 and .Ltmp823
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp823-.Lfunc_begin48        // >> Call Site 5 <<
	.uleb128 .Ltmp824-.Ltmp823              //   Call between .Ltmp823 and .Ltmp824
	.uleb128 .Ltmp825-.Lfunc_begin48        //     jumps to .Ltmp825
	.byte	1                               //   On action: 1
	.uleb128 .Ltmp824-.Lfunc_begin48        // >> Call Site 6 <<
	.uleb128 .Lfunc_end131-.Ltmp824         //   Call between .Ltmp824 and .Lfunc_end131
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end48:
	.byte	1                               // >> Action Record 1 <<
                                        //   Catch TypeInfo 1
	.byte	0                               //   No further actions
	.p2align	2, 0x0
                                        // >> Catch TypeInfos <<
	.xword	0                               // TypeInfo 1
.Lttbase30:
	.p2align	2, 0x0
                                        // -- End function
	.text
	.p2align	2                               // -- Begin function _ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEE8_M_resetEv
	.type	_ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEE8_M_resetEv,@function
_ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEE8_M_resetEv: // @"_ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEE8_M_resetEv"
	.cfi_startproc
// %bb.0:
	b	_ZStL19__create_task_stateIFiiEZ4mainE3$_4SaIiEESt10shared_ptrINSt13__future_base16_Task_state_baseIT_EEEOT0_RKT1_
.Lfunc_end132:
	.size	_ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEE8_M_resetEv, .Lfunc_end132-_ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEE8_M_resetEv
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt13__future_base16_Task_state_baseIFiiEED2Ev,"axG",@progbits,_ZNSt13__future_base16_Task_state_baseIFiiEED2Ev,comdat
	.weak	_ZNSt13__future_base16_Task_state_baseIFiiEED2Ev // -- Begin function _ZNSt13__future_base16_Task_state_baseIFiiEED2Ev
	.p2align	2
	.type	_ZNSt13__future_base16_Task_state_baseIFiiEED2Ev,@function
_ZNSt13__future_base16_Task_state_baseIFiiEED2Ev: // @_ZNSt13__future_base16_Task_state_baseIFiiEED2Ev
.Lfunc_begin49:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception49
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
	ldr	x0, [x0, #32]
	adrp	x8, _ZTVNSt13__future_base16_Task_state_baseIFiiEEE+16
	add	x8, x8, :lo12:_ZTVNSt13__future_base16_Task_state_baseIFiiEEE+16
	str	x8, [x19]
	cbz	x0, .LBB133_2
// %bb.1:
	ldr	x8, [x0]
	ldr	x8, [x8]
.Ltmp829:
	blr	x8
.Ltmp830:
.LBB133_2:
	ldr	x0, [x19, #8]
	adrp	x8, _ZTVNSt13__future_base13_State_baseV2E+16
	add	x8, x8, :lo12:_ZTVNSt13__future_base13_State_baseV2E+16
	str	xzr, [x19, #32]
	str	x8, [x19]
	cbz	x0, .LBB133_4
// %bb.3:
	ldr	x8, [x0]
	ldr	x8, [x8]
.Ltmp832:
	blr	x8
.Ltmp833:
.LBB133_4:
	str	xzr, [x19, #8]
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB133_5:
	.cfi_restore_state
.Ltmp834:
	bl	__clang_call_terminate
.LBB133_6:
.Ltmp831:
	bl	__clang_call_terminate
.Lfunc_end133:
	.size	_ZNSt13__future_base16_Task_state_baseIFiiEED2Ev, .Lfunc_end133-_ZNSt13__future_base16_Task_state_baseIFiiEED2Ev
	.cfi_endproc
	.section	.gcc_except_table._ZNSt13__future_base16_Task_state_baseIFiiEED2Ev,"aG",@progbits,_ZNSt13__future_base16_Task_state_baseIFiiEED2Ev,comdat
	.p2align	2, 0x0
GCC_except_table133:
.Lexception49:
	.byte	255                             // @LPStart Encoding = omit
	.byte	156                             // @TType Encoding = indirect pcrel sdata8
	.uleb128 .Lttbase31-.Lttbaseref31
.Lttbaseref31:
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end49-.Lcst_begin49
.Lcst_begin49:
	.uleb128 .Ltmp829-.Lfunc_begin49        // >> Call Site 1 <<
	.uleb128 .Ltmp830-.Ltmp829              //   Call between .Ltmp829 and .Ltmp830
	.uleb128 .Ltmp831-.Lfunc_begin49        //     jumps to .Ltmp831
	.byte	1                               //   On action: 1
	.uleb128 .Ltmp832-.Lfunc_begin49        // >> Call Site 2 <<
	.uleb128 .Ltmp833-.Ltmp832              //   Call between .Ltmp832 and .Ltmp833
	.uleb128 .Ltmp834-.Lfunc_begin49        //     jumps to .Ltmp834
	.byte	1                               //   On action: 1
.Lcst_end49:
	.byte	1                               // >> Action Record 1 <<
                                        //   Catch TypeInfo 1
	.byte	0                               //   No further actions
	.p2align	2, 0x0
                                        // >> Catch TypeInfos <<
	.xword	0                               // TypeInfo 1
.Lttbase31:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZNSt13__future_base16_Task_state_baseIFiiEED0Ev,"axG",@progbits,_ZNSt13__future_base16_Task_state_baseIFiiEED0Ev,comdat
	.weak	_ZNSt13__future_base16_Task_state_baseIFiiEED0Ev // -- Begin function _ZNSt13__future_base16_Task_state_baseIFiiEED0Ev
	.p2align	2
	.type	_ZNSt13__future_base16_Task_state_baseIFiiEED0Ev,@function
_ZNSt13__future_base16_Task_state_baseIFiiEED0Ev: // @_ZNSt13__future_base16_Task_state_baseIFiiEED0Ev
	.cfi_startproc
// %bb.0:
	brk	#0x1
.Lfunc_end134:
	.size	_ZNSt13__future_base16_Task_state_baseIFiiEED0Ev, .Lfunc_end134-_ZNSt13__future_base16_Task_state_baseIFiiEED0Ev
	.cfi_endproc
                                        // -- End function
	.text
	.p2align	2                               // -- Begin function _ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_EZNS1_11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOiEUlvE_iEEE9_M_invokeERKSt9_Any_data
	.type	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_EZNS1_11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOiEUlvE_iEEE9_M_invokeERKSt9_Any_data,@function
_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_EZNS1_11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOiEUlvE_iEEE9_M_invokeERKSt9_Any_data: // @"_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_EZNS1_11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOiEUlvE_iEEE9_M_invokeERKSt9_Any_data"
	.cfi_startproc
// %bb.0:
	ldp	x11, x10, [x0]
	mov	w9, #1                          // =0x1
	ldr	x10, [x10, #8]
	ldr	x12, [x11]
	str	xzr, [x11]
	ldr	w10, [x10]
	strb	w9, [x12, #20]
	str	x12, [x8]
	add	w9, w10, #1
	str	w9, [x12, #16]
	ret
.Lfunc_end135:
	.size	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_EZNS1_11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOiEUlvE_iEEE9_M_invokeERKSt9_Any_data, .Lfunc_end135-_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_EZNS1_11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOiEUlvE_iEEE9_M_invokeERKSt9_Any_data
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_EZNS1_11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOiEUlvE_iEEE10_M_managerERSt9_Any_dataRKSJ_St18_Manager_operation
	.type	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_EZNS1_11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOiEUlvE_iEEE10_M_managerERSt9_Any_dataRKSJ_St18_Manager_operation,@function
_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_EZNS1_11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOiEUlvE_iEEE10_M_managerERSt9_Any_dataRKSJ_St18_Manager_operation: // @"_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_EZNS1_11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOiEUlvE_iEEE10_M_managerERSt9_Any_dataRKSJ_St18_Manager_operation"
	.cfi_startproc
// %bb.0:
	cmp	w2, #2
	b.eq	.LBB136_5
// %bb.1:
	cmp	w2, #1
	b.eq	.LBB136_4
// %bb.2:
	cbnz	w2, .LBB136_6
// %bb.3:
	adrp	x8, _ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEEZNS_11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOiEUlvE_iEE
	add	x8, x8, :lo12:_ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEEZNS_11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOiEUlvE_iEE
	str	x8, [x0]
	mov	w0, wzr
	ret
.LBB136_4:
	str	x1, [x0]
	mov	w0, wzr
	ret
.LBB136_5:
	ldr	q0, [x1]
	str	q0, [x0]
.LBB136_6:
	mov	w0, wzr
	ret
.Lfunc_end136:
	.size	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_EZNS1_11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOiEUlvE_iEEE10_M_managerERSt9_Any_dataRKSJ_St18_Manager_operation, .Lfunc_end136-_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_EZNS1_11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOiEUlvE_iEEE10_M_managerERSt9_Any_dataRKSJ_St18_Manager_operation
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt13__future_base13_State_baseV221_M_set_delayed_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEESt8weak_ptrIS0_E,"axG",@progbits,_ZNSt13__future_base13_State_baseV221_M_set_delayed_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEESt8weak_ptrIS0_E,comdat
	.weak	_ZNSt13__future_base13_State_baseV221_M_set_delayed_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEESt8weak_ptrIS0_E // -- Begin function _ZNSt13__future_base13_State_baseV221_M_set_delayed_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEESt8weak_ptrIS0_E
	.p2align	2
	.type	_ZNSt13__future_base13_State_baseV221_M_set_delayed_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEESt8weak_ptrIS0_E,@function
_ZNSt13__future_base13_State_baseV221_M_set_delayed_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEESt8weak_ptrIS0_E: // @_ZNSt13__future_base13_State_baseV221_M_set_delayed_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEESt8weak_ptrIS0_E
.Lfunc_begin50:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception50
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
.Ltmp835:
	adrp	x1, __once_proxy
	add	x1, x1, :lo12:__once_proxy
	add	x0, x22, #24
	bl	pthread_once
.Ltmp836:
// %bb.1:
	cbnz	w0, .LBB137_10
// %bb.2:
	ldurb	w8, [x29, #-36]
	str	xzr, [x21, x23]
	str	xzr, [x21, x24]
	cbz	w8, .LBB137_12
// %bb.3:
	ldr	q0, [x19]
	ldr	x21, [x20, #24]
	stp	xzr, xzr, [x19]
	str	q0, [x20, #16]
	cbz	x21, .LBB137_7
// %bb.4:
	adrp	x8, __libc_single_threaded
	ldrb	w8, [x8, :lo12:__libc_single_threaded]
	cbz	w8, .LBB137_9
// %bb.5:
	ldr	w0, [x21, #12]
	sub	w8, w0, #1
	str	w8, [x21, #12]
	cmp	w0, #1
	b.ne	.LBB137_7
.LBB137_6:
	ldr	x8, [x21]
	mov	x0, x21
	ldr	x8, [x8, #24]
	blr	x8
.LBB137_7:
	ldr	x0, [sp, #48]
.Ltmp840:
	bl	_ZNSt13__future_base13_State_baseV211_Make_ready6_M_setEv
.Ltmp841:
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
.LBB137_9:
	.cfi_restore_state
	add	x1, x21, #12
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_acq_rel
	cmp	w0, #1
	b.eq	.LBB137_6
	b	.LBB137_7
.LBB137_10:
.Ltmp837:
	bl	_ZSt20__throw_system_errori
.Ltmp838:
// %bb.11:
.LBB137_12:
.Ltmp842:
	mov	w0, #2                          // =0x2
	bl	_ZSt20__throw_future_errori
.Ltmp843:
// %bb.13:
.LBB137_14:
.Ltmp844:
	mov	x19, x0
	b	.LBB137_16
.LBB137_15:
.Ltmp839:
	mov	x19, x0
	str	xzr, [x21, x23]
	str	xzr, [x21, x24]
.LBB137_16:
	add	x0, sp, #48
	bl	_ZNSt10unique_ptrINSt13__future_base13_State_baseV211_Make_readyESt14default_deleteIS2_EED2Ev
	mov	x0, x19
	bl	_Unwind_Resume
.Lfunc_end137:
	.size	_ZNSt13__future_base13_State_baseV221_M_set_delayed_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEESt8weak_ptrIS0_E, .Lfunc_end137-_ZNSt13__future_base13_State_baseV221_M_set_delayed_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEESt8weak_ptrIS0_E
	.cfi_endproc
	.section	.gcc_except_table._ZNSt13__future_base13_State_baseV221_M_set_delayed_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEESt8weak_ptrIS0_E,"aG",@progbits,_ZNSt13__future_base13_State_baseV221_M_set_delayed_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEESt8weak_ptrIS0_E,comdat
	.p2align	2, 0x0
GCC_except_table137:
.Lexception50:
	.byte	255                             // @LPStart Encoding = omit
	.byte	255                             // @TType Encoding = omit
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end50-.Lcst_begin50
.Lcst_begin50:
	.uleb128 .Lfunc_begin50-.Lfunc_begin50  // >> Call Site 1 <<
	.uleb128 .Ltmp835-.Lfunc_begin50        //   Call between .Lfunc_begin50 and .Ltmp835
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp835-.Lfunc_begin50        // >> Call Site 2 <<
	.uleb128 .Ltmp836-.Ltmp835              //   Call between .Ltmp835 and .Ltmp836
	.uleb128 .Ltmp839-.Lfunc_begin50        //     jumps to .Ltmp839
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp836-.Lfunc_begin50        // >> Call Site 3 <<
	.uleb128 .Ltmp840-.Ltmp836              //   Call between .Ltmp836 and .Ltmp840
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp840-.Lfunc_begin50        // >> Call Site 4 <<
	.uleb128 .Ltmp841-.Ltmp840              //   Call between .Ltmp840 and .Ltmp841
	.uleb128 .Ltmp844-.Lfunc_begin50        //     jumps to .Ltmp844
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp841-.Lfunc_begin50        // >> Call Site 5 <<
	.uleb128 .Ltmp837-.Ltmp841              //   Call between .Ltmp841 and .Ltmp837
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp837-.Lfunc_begin50        // >> Call Site 6 <<
	.uleb128 .Ltmp838-.Ltmp837              //   Call between .Ltmp837 and .Ltmp838
	.uleb128 .Ltmp839-.Lfunc_begin50        //     jumps to .Ltmp839
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp842-.Lfunc_begin50        // >> Call Site 7 <<
	.uleb128 .Ltmp843-.Ltmp842              //   Call between .Ltmp842 and .Ltmp843
	.uleb128 .Ltmp844-.Lfunc_begin50        //     jumps to .Ltmp844
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp843-.Lfunc_begin50        // >> Call Site 8 <<
	.uleb128 .Lfunc_end137-.Ltmp843         //   Call between .Ltmp843 and .Lfunc_end137
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end50:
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
	cbz	x20, .LBB138_6
// %bb.1:
	ldr	x21, [x20, #24]
	cbz	x21, .LBB138_5
// %bb.2:
	adrp	x8, __libc_single_threaded
	ldrb	w8, [x8, :lo12:__libc_single_threaded]
	cbz	w8, .LBB138_7
// %bb.3:
	ldr	w0, [x21, #12]
	sub	w8, w0, #1
	str	w8, [x21, #12]
	cmp	w0, #1
	b.ne	.LBB138_5
.LBB138_4:
	ldr	x8, [x21]
	mov	x0, x21
	ldr	x8, [x8, #24]
	blr	x8
.LBB138_5:
	mov	x0, x20
	bl	_ZdlPv
.LBB138_6:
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
.LBB138_7:
	.cfi_restore_state
	add	x1, x21, #12
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_acq_rel
	cmp	w0, #1
	b.eq	.LBB138_4
	b	.LBB138_5
.Lfunc_end138:
	.size	_ZNSt10unique_ptrINSt13__future_base13_State_baseV211_Make_readyESt14default_deleteIS2_EED2Ev, .Lfunc_end138-_ZNSt10unique_ptrINSt13__future_base13_State_baseV211_Make_readyESt14default_deleteIS2_EED2Ev
	.cfi_endproc
                                        // -- End function
	.text
	.p2align	2                               // -- Begin function _ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_EZNS1_11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS1_13_State_baseV2EEEUlvE_iEEE9_M_invokeERKSt9_Any_data
	.type	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_EZNS1_11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS1_13_State_baseV2EEEUlvE_iEEE9_M_invokeERKSt9_Any_data,@function
_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_EZNS1_11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS1_13_State_baseV2EEEUlvE_iEEE9_M_invokeERKSt9_Any_data: // @"_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_EZNS1_11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS1_13_State_baseV2EEEUlvE_iEEE9_M_invokeERKSt9_Any_data"
	.cfi_startproc
// %bb.0:
	ldp	x11, x10, [x0]
	mov	w9, #1                          // =0x1
	ldr	x10, [x10, #8]
	ldr	x12, [x11]
	str	xzr, [x11]
	ldr	w10, [x10]
	strb	w9, [x12, #20]
	str	x12, [x8]
	add	w9, w10, #1
	str	w9, [x12, #16]
	ret
.Lfunc_end139:
	.size	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_EZNS1_11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS1_13_State_baseV2EEEUlvE_iEEE9_M_invokeERKSt9_Any_data, .Lfunc_end139-_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_EZNS1_11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS1_13_State_baseV2EEEUlvE_iEEE9_M_invokeERKSt9_Any_data
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_EZNS1_11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS1_13_State_baseV2EEEUlvE_iEEE10_M_managerERSt9_Any_dataRKSM_St18_Manager_operation
	.type	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_EZNS1_11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS1_13_State_baseV2EEEUlvE_iEEE10_M_managerERSt9_Any_dataRKSM_St18_Manager_operation,@function
_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_EZNS1_11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS1_13_State_baseV2EEEUlvE_iEEE10_M_managerERSt9_Any_dataRKSM_St18_Manager_operation: // @"_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_EZNS1_11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS1_13_State_baseV2EEEUlvE_iEEE10_M_managerERSt9_Any_dataRKSM_St18_Manager_operation"
	.cfi_startproc
// %bb.0:
	cmp	w2, #2
	b.eq	.LBB140_5
// %bb.1:
	cmp	w2, #1
	b.eq	.LBB140_4
// %bb.2:
	cbnz	w2, .LBB140_6
// %bb.3:
	adrp	x8, _ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEEZNS_11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS_13_State_baseV2EEEUlvE_iEE
	add	x8, x8, :lo12:_ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEEZNS_11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS_13_State_baseV2EEEUlvE_iEE
	str	x8, [x0]
	mov	w0, wzr
	ret
.LBB140_4:
	str	x1, [x0]
	mov	w0, wzr
	ret
.LBB140_5:
	ldr	q0, [x1]
	str	q0, [x0]
.LBB140_6:
	mov	w0, wzr
	ret
.Lfunc_end140:
	.size	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_EZNS1_11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS1_13_State_baseV2EEEUlvE_iEEE10_M_managerERSt9_Any_dataRKSM_St18_Manager_operation, .Lfunc_end140-_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_EZNS1_11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS1_13_State_baseV2EEEUlvE_iEEE10_M_managerERSt9_Any_dataRKSM_St18_Manager_operation
	.cfi_endproc
                                        // -- End function
	.section	.text._ZSt26__atomic_wait_address_bareIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_EvPKiT_,"axG",@progbits,_ZSt26__atomic_wait_address_bareIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_EvPKiT_,comdat
	.weak	_ZSt26__atomic_wait_address_bareIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_EvPKiT_ // -- Begin function _ZSt26__atomic_wait_address_bareIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_EvPKiT_
	.p2align	2
	.type	_ZSt26__atomic_wait_address_bareIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_EvPKiT_,@function
_ZSt26__atomic_wait_address_bareIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_EvPKiT_: // @_ZSt26__atomic_wait_address_bareIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_EvPKiT_
.Lfunc_begin51:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception51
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
	b	.LBB141_2
.LBB141_1:                              //   in Loop: Header=BB141_2 Depth=1
	add	x2, x29, #28
	mov	x0, x20
	mov	x1, x19
.LBB141_2:                              // =>This Inner Loop Header: Depth=1
	bl	_ZNSt8__detail13__waiter_baseINS_13__waiter_poolEE10_S_do_spinIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_NS_21__default_spin_policyEEEbPKiT_RiT0_
	tbnz	w0, #0, .LBB141_8
// %bb.3:                               //   in Loop: Header=BB141_2 Depth=1
	ldr	w3, [x29, #28]
	mov	w0, #98                         // =0x62
	mov	x1, x20
	mov	w2, wzr
	mov	x4, xzr
	bl	syscall
	cbz	x0, .LBB141_6
// %bb.4:                               //   in Loop: Header=BB141_2 Depth=1
	bl	__errno_location
	ldr	w0, [x0]
	cmp	w0, #4
	b.eq	.LBB141_6
// %bb.5:                               //   in Loop: Header=BB141_2 Depth=1
	cmp	w0, #11
	b.ne	.LBB141_9
.LBB141_6:                              //   in Loop: Header=BB141_2 Depth=1
	ldar	w21, [x19]
	cbz	w21, .LBB141_1
// %bb.7:                               //   in Loop: Header=BB141_2 Depth=1
	sub	w1, w21, #1
	mov	w0, w21
	mov	x2, x19
	bl	__aarch64_cas4_acq
	cmp	w0, w21
	b.ne	.LBB141_1
.LBB141_8:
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
.LBB141_9:
	.cfi_restore_state
.Ltmp845:
	bl	_ZSt20__throw_system_errori
.Ltmp846:
// %bb.10:
.LBB141_11:
.Ltmp847:
	bl	__clang_call_terminate
.Lfunc_end141:
	.size	_ZSt26__atomic_wait_address_bareIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_EvPKiT_, .Lfunc_end141-_ZSt26__atomic_wait_address_bareIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_EvPKiT_
	.cfi_endproc
	.section	.gcc_except_table._ZSt26__atomic_wait_address_bareIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_EvPKiT_,"aG",@progbits,_ZSt26__atomic_wait_address_bareIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_EvPKiT_,comdat
	.p2align	2, 0x0
GCC_except_table141:
.Lexception51:
	.byte	255                             // @LPStart Encoding = omit
	.byte	156                             // @TType Encoding = indirect pcrel sdata8
	.uleb128 .Lttbase32-.Lttbaseref32
.Lttbaseref32:
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end51-.Lcst_begin51
.Lcst_begin51:
	.uleb128 .Lfunc_begin51-.Lfunc_begin51  // >> Call Site 1 <<
	.uleb128 .Ltmp845-.Lfunc_begin51        //   Call between .Lfunc_begin51 and .Ltmp845
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp845-.Lfunc_begin51        // >> Call Site 2 <<
	.uleb128 .Ltmp846-.Ltmp845              //   Call between .Ltmp845 and .Ltmp846
	.uleb128 .Ltmp847-.Lfunc_begin51        //     jumps to .Ltmp847
	.byte	1                               //   On action: 1
.Lcst_end51:
	.byte	1                               // >> Action Record 1 <<
                                        //   Catch TypeInfo 1
	.byte	0                               //   No further actions
	.p2align	2, 0x0
                                        // >> Catch TypeInfos <<
	.xword	0                               // TypeInfo 1
.Lttbase32:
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
	cbz	w20, .LBB142_2
// %bb.1:
	sub	w1, w20, #1
	mov	w0, w20
	mov	x2, x19
	bl	__aarch64_cas4_acq
	cmp	w0, w20
	b.eq	.LBB142_32
.LBB142_2:
	bl	sched_yield
	ldar	w20, [x19]
	cbz	w20, .LBB142_4
// %bb.3:
	sub	w1, w20, #1
	mov	w0, w20
	mov	x2, x19
	bl	__aarch64_cas4_acq
	cmp	w0, w20
	b.eq	.LBB142_32
.LBB142_4:
	bl	sched_yield
	ldar	w20, [x19]
	cbz	w20, .LBB142_6
// %bb.5:
	sub	w1, w20, #1
	mov	w0, w20
	mov	x2, x19
	bl	__aarch64_cas4_acq
	cmp	w0, w20
	b.eq	.LBB142_32
.LBB142_6:
	bl	sched_yield
	ldar	w20, [x19]
	cbz	w20, .LBB142_8
// %bb.7:
	sub	w1, w20, #1
	mov	w0, w20
	mov	x2, x19
	bl	__aarch64_cas4_acq
	cmp	w0, w20
	b.eq	.LBB142_32
.LBB142_8:
	bl	sched_yield
	ldar	w20, [x19]
	cbz	w20, .LBB142_10
// %bb.9:
	sub	w1, w20, #1
	mov	w0, w20
	mov	x2, x19
	bl	__aarch64_cas4_acq
	cmp	w0, w20
	b.eq	.LBB142_32
.LBB142_10:
	bl	sched_yield
	ldar	w20, [x19]
	cbz	w20, .LBB142_12
// %bb.11:
	sub	w1, w20, #1
	mov	w0, w20
	mov	x2, x19
	bl	__aarch64_cas4_acq
	cmp	w0, w20
	b.eq	.LBB142_32
.LBB142_12:
	bl	sched_yield
	ldar	w20, [x19]
	cbz	w20, .LBB142_14
// %bb.13:
	sub	w1, w20, #1
	mov	w0, w20
	mov	x2, x19
	bl	__aarch64_cas4_acq
	cmp	w0, w20
	b.eq	.LBB142_32
.LBB142_14:
	bl	sched_yield
	ldar	w20, [x19]
	cbz	w20, .LBB142_16
// %bb.15:
	sub	w1, w20, #1
	mov	w0, w20
	mov	x2, x19
	bl	__aarch64_cas4_acq
	cmp	w0, w20
	b.eq	.LBB142_32
.LBB142_16:
	bl	sched_yield
	ldar	w20, [x19]
	cbz	w20, .LBB142_18
// %bb.17:
	sub	w1, w20, #1
	mov	w0, w20
	mov	x2, x19
	bl	__aarch64_cas4_acq
	cmp	w0, w20
	b.eq	.LBB142_32
.LBB142_18:
	bl	sched_yield
	ldar	w20, [x19]
	cbz	w20, .LBB142_20
// %bb.19:
	sub	w1, w20, #1
	mov	w0, w20
	mov	x2, x19
	bl	__aarch64_cas4_acq
	cmp	w0, w20
	b.eq	.LBB142_32
.LBB142_20:
	bl	sched_yield
	ldar	w20, [x19]
	cbz	w20, .LBB142_22
// %bb.21:
	sub	w1, w20, #1
	mov	w0, w20
	mov	x2, x19
	bl	__aarch64_cas4_acq
	cmp	w0, w20
	b.eq	.LBB142_32
.LBB142_22:
	bl	sched_yield
	ldar	w20, [x19]
	cbz	w20, .LBB142_24
// %bb.23:
	sub	w1, w20, #1
	mov	w0, w20
	mov	x2, x19
	bl	__aarch64_cas4_acq
	cmp	w0, w20
	b.eq	.LBB142_32
.LBB142_24:
	bl	sched_yield
	ldar	w20, [x19]
	cbz	w20, .LBB142_26
// %bb.25:
	sub	w1, w20, #1
	mov	w0, w20
	mov	x2, x19
	bl	__aarch64_cas4_acq
	cmp	w0, w20
	b.eq	.LBB142_32
.LBB142_26:
	bl	sched_yield
	ldar	w20, [x19]
	cbz	w20, .LBB142_28
// %bb.27:
	sub	w1, w20, #1
	mov	w0, w20
	mov	x2, x19
	bl	__aarch64_cas4_acq
	cmp	w0, w20
	b.eq	.LBB142_32
.LBB142_28:
	bl	sched_yield
	ldar	w20, [x19]
	cbz	w20, .LBB142_30
// %bb.29:
	sub	w1, w20, #1
	mov	w0, w20
	mov	x2, x19
	bl	__aarch64_cas4_acq
	cmp	w0, w20
	b.eq	.LBB142_32
.LBB142_30:
	bl	sched_yield
	ldar	w20, [x19]
	cbz	w20, .LBB142_34
// %bb.31:
	sub	w1, w20, #1
	mov	w0, w20
	mov	x2, x19
	bl	__aarch64_cas4_acq
	cmp	w0, w20
	b.ne	.LBB142_34
.LBB142_32:
	mov	w0, #1                          // =0x1
.LBB142_33:
	.cfi_def_cfa wsp, 32
	ldp	x20, x19, [sp, #16]             // 16-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB142_34:
	.cfi_restore_state
	bl	sched_yield
	mov	w0, wzr
	b	.LBB142_33
.Lfunc_end142:
	.size	_ZNSt8__detail13__waiter_baseINS_13__waiter_poolEE10_S_do_spinIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_NS_21__default_spin_policyEEEbPKiT_RiT0_, .Lfunc_end142-_ZNSt8__detail13__waiter_baseINS_13__waiter_poolEE10_S_do_spinIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_NS_21__default_spin_policyEEEbPKiT_RiT0_
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt18__atomic_semaphore14_M_try_acquireEv,"axG",@progbits,_ZNSt18__atomic_semaphore14_M_try_acquireEv,comdat
	.weak	_ZNSt18__atomic_semaphore14_M_try_acquireEv // -- Begin function _ZNSt18__atomic_semaphore14_M_try_acquireEv
	.p2align	2
	.type	_ZNSt18__atomic_semaphore14_M_try_acquireEv,@function
_ZNSt18__atomic_semaphore14_M_try_acquireEv: // @_ZNSt18__atomic_semaphore14_M_try_acquireEv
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
	ldar	w20, [x0]
	mov	x19, x0
	cbz	w20, .LBB143_2
// %bb.1:
	sub	w1, w20, #1
	mov	w0, w20
	mov	x2, x19
	bl	__aarch64_cas4_acq
	cmp	w0, w20
	b.eq	.LBB143_32
.LBB143_2:
	bl	sched_yield
	ldar	w20, [x19]
	cbz	w20, .LBB143_4
// %bb.3:
	sub	w1, w20, #1
	mov	w0, w20
	mov	x2, x19
	bl	__aarch64_cas4_acq
	cmp	w0, w20
	b.eq	.LBB143_32
.LBB143_4:
	bl	sched_yield
	ldar	w20, [x19]
	cbz	w20, .LBB143_6
// %bb.5:
	sub	w1, w20, #1
	mov	w0, w20
	mov	x2, x19
	bl	__aarch64_cas4_acq
	cmp	w0, w20
	b.eq	.LBB143_32
.LBB143_6:
	bl	sched_yield
	ldar	w20, [x19]
	cbz	w20, .LBB143_8
// %bb.7:
	sub	w1, w20, #1
	mov	w0, w20
	mov	x2, x19
	bl	__aarch64_cas4_acq
	cmp	w0, w20
	b.eq	.LBB143_32
.LBB143_8:
	bl	sched_yield
	ldar	w20, [x19]
	cbz	w20, .LBB143_10
// %bb.9:
	sub	w1, w20, #1
	mov	w0, w20
	mov	x2, x19
	bl	__aarch64_cas4_acq
	cmp	w0, w20
	b.eq	.LBB143_32
.LBB143_10:
	bl	sched_yield
	ldar	w20, [x19]
	cbz	w20, .LBB143_12
// %bb.11:
	sub	w1, w20, #1
	mov	w0, w20
	mov	x2, x19
	bl	__aarch64_cas4_acq
	cmp	w0, w20
	b.eq	.LBB143_32
.LBB143_12:
	bl	sched_yield
	ldar	w20, [x19]
	cbz	w20, .LBB143_14
// %bb.13:
	sub	w1, w20, #1
	mov	w0, w20
	mov	x2, x19
	bl	__aarch64_cas4_acq
	cmp	w0, w20
	b.eq	.LBB143_32
.LBB143_14:
	bl	sched_yield
	ldar	w20, [x19]
	cbz	w20, .LBB143_16
// %bb.15:
	sub	w1, w20, #1
	mov	w0, w20
	mov	x2, x19
	bl	__aarch64_cas4_acq
	cmp	w0, w20
	b.eq	.LBB143_32
.LBB143_16:
	bl	sched_yield
	ldar	w20, [x19]
	cbz	w20, .LBB143_18
// %bb.17:
	sub	w1, w20, #1
	mov	w0, w20
	mov	x2, x19
	bl	__aarch64_cas4_acq
	cmp	w0, w20
	b.eq	.LBB143_32
.LBB143_18:
	bl	sched_yield
	ldar	w20, [x19]
	cbz	w20, .LBB143_20
// %bb.19:
	sub	w1, w20, #1
	mov	w0, w20
	mov	x2, x19
	bl	__aarch64_cas4_acq
	cmp	w0, w20
	b.eq	.LBB143_32
.LBB143_20:
	bl	sched_yield
	ldar	w20, [x19]
	cbz	w20, .LBB143_22
// %bb.21:
	sub	w1, w20, #1
	mov	w0, w20
	mov	x2, x19
	bl	__aarch64_cas4_acq
	cmp	w0, w20
	b.eq	.LBB143_32
.LBB143_22:
	bl	sched_yield
	ldar	w20, [x19]
	cbz	w20, .LBB143_24
// %bb.23:
	sub	w1, w20, #1
	mov	w0, w20
	mov	x2, x19
	bl	__aarch64_cas4_acq
	cmp	w0, w20
	b.eq	.LBB143_32
.LBB143_24:
	bl	sched_yield
	ldar	w20, [x19]
	cbz	w20, .LBB143_26
// %bb.25:
	sub	w1, w20, #1
	mov	w0, w20
	mov	x2, x19
	bl	__aarch64_cas4_acq
	cmp	w0, w20
	b.eq	.LBB143_32
.LBB143_26:
	bl	sched_yield
	ldar	w20, [x19]
	cbz	w20, .LBB143_28
// %bb.27:
	sub	w1, w20, #1
	mov	w0, w20
	mov	x2, x19
	bl	__aarch64_cas4_acq
	cmp	w0, w20
	b.eq	.LBB143_32
.LBB143_28:
	bl	sched_yield
	ldar	w20, [x19]
	cbz	w20, .LBB143_30
// %bb.29:
	sub	w1, w20, #1
	mov	w0, w20
	mov	x2, x19
	bl	__aarch64_cas4_acq
	cmp	w0, w20
	b.eq	.LBB143_32
.LBB143_30:
	bl	sched_yield
	ldar	w20, [x19]
	cbz	w20, .LBB143_34
// %bb.31:
	sub	w1, w20, #1
	mov	w0, w20
	mov	x2, x19
	bl	__aarch64_cas4_acq
	cmp	w0, w20
	b.ne	.LBB143_34
.LBB143_32:
	mov	w0, #1                          // =0x1
.LBB143_33:
	.cfi_def_cfa wsp, 32
	ldp	x20, x19, [sp, #16]             // 16-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB143_34:
	.cfi_restore_state
	bl	sched_yield
	mov	w0, wzr
	b	.LBB143_33
.Lfunc_end143:
	.size	_ZNSt18__atomic_semaphore14_M_try_acquireEv, .Lfunc_end143-_ZNSt18__atomic_semaphore14_M_try_acquireEv
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt24uniform_int_distributionIiEclISt23mersenne_twister_engineImLm32ELm624ELm397ELm31ELm2567483615ELm11ELm4294967295ELm7ELm2636928640ELm15ELm4022730752ELm18ELm1812433253EEEEiRT_RKNS0_10param_typeE,"axG",@progbits,_ZNSt24uniform_int_distributionIiEclISt23mersenne_twister_engineImLm32ELm624ELm397ELm31ELm2567483615ELm11ELm4294967295ELm7ELm2636928640ELm15ELm4022730752ELm18ELm1812433253EEEEiRT_RKNS0_10param_typeE,comdat
	.weak	_ZNSt24uniform_int_distributionIiEclISt23mersenne_twister_engineImLm32ELm624ELm397ELm31ELm2567483615ELm11ELm4294967295ELm7ELm2636928640ELm15ELm4022730752ELm18ELm1812433253EEEEiRT_RKNS0_10param_typeE // -- Begin function _ZNSt24uniform_int_distributionIiEclISt23mersenne_twister_engineImLm32ELm624ELm397ELm31ELm2567483615ELm11ELm4294967295ELm7ELm2636928640ELm15ELm4022730752ELm18ELm1812433253EEEEiRT_RKNS0_10param_typeE
	.p2align	2
	.type	_ZNSt24uniform_int_distributionIiEclISt23mersenne_twister_engineImLm32ELm624ELm397ELm31ELm2567483615ELm11ELm4294967295ELm7ELm2636928640ELm15ELm4022730752ELm18ELm1812433253EEEEiRT_RKNS0_10param_typeE,@function
_ZNSt24uniform_int_distributionIiEclISt23mersenne_twister_engineImLm32ELm624ELm397ELm31ELm2567483615ELm11ELm4294967295ELm7ELm2636928640ELm15ELm4022730752ELm18ELm1812433253EEEEiRT_RKNS0_10param_typeE: // @_ZNSt24uniform_int_distributionIiEclISt23mersenne_twister_engineImLm32ELm624ELm397ELm31ELm2567483615ELm11ELm4294967295ELm7ELm2636928640ELm15ELm4022730752ELm18ELm1812433253EEEEiRT_RKNS0_10param_typeE
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #80
	.cfi_def_cfa_offset 80
	str	d8, [sp, #16]                   // 8-byte Folded Spill
	stp	x29, x30, [sp, #24]             // 16-byte Folded Spill
	str	x23, [sp, #40]                  // 8-byte Folded Spill
	stp	x22, x21, [sp, #48]             // 16-byte Folded Spill
	stp	x20, x19, [sp, #64]             // 16-byte Folded Spill
	add	x29, sp, #24
	.cfi_def_cfa w29, 56
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -24
	.cfi_offset w22, -32
	.cfi_offset w23, -40
	.cfi_offset w30, -48
	.cfi_offset w29, -56
	.cfi_offset b8, -64
	ldpsw	x10, x9, [x2]
	mov	w8, #-2                         // =0xfffffffe
	mov	x19, x2
	mov	x20, x1
	sub	x23, x9, x10
	cmp	x23, x8
	b.hi	.LBB144_3
// %bb.1:
	mov	x0, x20
	add	w21, w23, #1
	bl	_ZNSt23mersenne_twister_engineImLm32ELm624ELm397ELm31ELm2567483615ELm11ELm4294967295ELm7ELm2636928640ELm15ELm4022730752ELm18ELm1812433253EEclEv
	mul	x8, x0, x21
	cmp	w23, w8
	b.hs	.LBB144_5
.LBB144_2:
	lsr	x0, x8, #32
	b	.LBB144_10
.LBB144_3:
	mov	w8, #-1                         // =0xffffffff
	cmp	x23, x8
	b.ne	.LBB144_7
// %bb.4:
	mov	x0, x20
	bl	_ZNSt23mersenne_twister_engineImLm32ELm624ELm397ELm31ELm2567483615ELm11ELm4294967295ELm7ELm2636928640ELm15ELm4022730752ELm18ELm1812433253EEclEv
	b	.LBB144_10
.LBB144_5:
	mvn	w9, w23
	udiv	w10, w9, w21
	msub	w22, w10, w21, w9
	cmp	w22, w8
	b.ls	.LBB144_2
.LBB144_6:                              // =>This Inner Loop Header: Depth=1
	mov	x0, x20
	bl	_ZNSt23mersenne_twister_engineImLm32ELm624ELm397ELm31ELm2567483615ELm11ELm4294967295ELm7ELm2636928640ELm15ELm4022730752ELm18ELm1812433253EEclEv
	mul	x8, x0, x21
	cmp	w22, w8
	b.hi	.LBB144_6
	b	.LBB144_2
.LBB144_7:
	movi	d8, #0xffffffff00000000
	mov	x21, x0
.LBB144_8:                              // =>This Inner Loop Header: Depth=1
	add	x2, sp, #8
	mov	x0, x21
	mov	x1, x20
	str	d8, [sp, #8]
	bl	_ZNSt24uniform_int_distributionIiEclISt23mersenne_twister_engineImLm32ELm624ELm397ELm31ELm2567483615ELm11ELm4294967295ELm7ELm2636928640ELm15ELm4022730752ELm18ELm1812433253EEEEiRT_RKNS0_10param_typeE
	mov	w22, w0
	mov	x0, x20
	bl	_ZNSt23mersenne_twister_engineImLm32ELm624ELm397ELm31ELm2567483615ELm11ELm4294967295ELm7ELm2636928640ELm15ELm4022730752ELm18ELm1812433253EEclEv
	adds	x0, x0, x22, lsl #32
	cset	w8, hs
	cmp	x0, x23
	b.hi	.LBB144_8
// %bb.9:                               //   in Loop: Header=BB144_8 Depth=1
	tbnz	w8, #0, .LBB144_8
.LBB144_10:
	ldr	w8, [x19]
	add	w0, w8, w0
	.cfi_def_cfa wsp, 80
	ldp	x20, x19, [sp, #64]             // 16-byte Folded Reload
	ldr	x23, [sp, #40]                  // 8-byte Folded Reload
	ldp	x22, x21, [sp, #48]             // 16-byte Folded Reload
	ldr	d8, [sp, #16]                   // 8-byte Folded Reload
	ldp	x29, x30, [sp, #24]             // 16-byte Folded Reload
	add	sp, sp, #80
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w22
	.cfi_restore w23
	.cfi_restore w30
	.cfi_restore w29
	.cfi_restore b8
	ret
.Lfunc_end144:
	.size	_ZNSt24uniform_int_distributionIiEclISt23mersenne_twister_engineImLm32ELm624ELm397ELm31ELm2567483615ELm11ELm4294967295ELm7ELm2636928640ELm15ELm4022730752ELm18ELm1812433253EEEEiRT_RKNS0_10param_typeE, .Lfunc_end144-_ZNSt24uniform_int_distributionIiEclISt23mersenne_twister_engineImLm32ELm624ELm397ELm31ELm2567483615ELm11ELm4294967295ELm7ELm2636928640ELm15ELm4022730752ELm18ELm1812433253EEEEiRT_RKNS0_10param_typeE
	.cfi_endproc
                                        // -- End function
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0                          // -- Begin function _ZNSt19normal_distributionIdEclISt23mersenne_twister_engineImLm32ELm624ELm397ELm31ELm2567483615ELm11ELm4294967295ELm7ELm2636928640ELm15ELm4022730752ELm18ELm1812433253EEEEdRT_RKNS0_10param_typeE
.LCPI145_0:
	.xword	0x0000000000000000              // fp128 4294967296
	.xword	0x401f000000000000
.LCPI145_1:
	.xword	0x0000000000000000              // fp128 2
	.xword	0x4000000000000000
	.section	.text._ZNSt19normal_distributionIdEclISt23mersenne_twister_engineImLm32ELm624ELm397ELm31ELm2567483615ELm11ELm4294967295ELm7ELm2636928640ELm15ELm4022730752ELm18ELm1812433253EEEEdRT_RKNS0_10param_typeE,"axG",@progbits,_ZNSt19normal_distributionIdEclISt23mersenne_twister_engineImLm32ELm624ELm397ELm31ELm2567483615ELm11ELm4294967295ELm7ELm2636928640ELm15ELm4022730752ELm18ELm1812433253EEEEdRT_RKNS0_10param_typeE,comdat
	.weak	_ZNSt19normal_distributionIdEclISt23mersenne_twister_engineImLm32ELm624ELm397ELm31ELm2567483615ELm11ELm4294967295ELm7ELm2636928640ELm15ELm4022730752ELm18ELm1812433253EEEEdRT_RKNS0_10param_typeE
	.p2align	2
	.type	_ZNSt19normal_distributionIdEclISt23mersenne_twister_engineImLm32ELm624ELm397ELm31ELm2567483615ELm11ELm4294967295ELm7ELm2636928640ELm15ELm4022730752ELm18ELm1812433253EEEEdRT_RKNS0_10param_typeE,@function
_ZNSt19normal_distributionIdEclISt23mersenne_twister_engineImLm32ELm624ELm397ELm31ELm2567483615ELm11ELm4294967295ELm7ELm2636928640ELm15ELm4022730752ELm18ELm1812433253EEEEdRT_RKNS0_10param_typeE: // @_ZNSt19normal_distributionIdEclISt23mersenne_twister_engineImLm32ELm624ELm397ELm31ELm2567483615ELm11ELm4294967295ELm7ELm2636928640ELm15ELm4022730752ELm18ELm1812433253EEEEdRT_RKNS0_10param_typeE
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #144
	.cfi_def_cfa_offset 144
	stp	d13, d12, [sp, #48]             // 16-byte Folded Spill
	stp	d11, d10, [sp, #64]             // 16-byte Folded Spill
	stp	d9, d8, [sp, #80]               // 16-byte Folded Spill
	stp	x29, x30, [sp, #96]             // 16-byte Folded Spill
	stp	x22, x21, [sp, #112]            // 16-byte Folded Spill
	stp	x20, x19, [sp, #128]            // 16-byte Folded Spill
	add	x29, sp, #96
	.cfi_def_cfa w29, 48
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -24
	.cfi_offset w22, -32
	.cfi_offset w30, -40
	.cfi_offset w29, -48
	.cfi_offset b8, -56
	.cfi_offset b9, -64
	.cfi_offset b10, -72
	.cfi_offset b11, -80
	.cfi_offset b12, -88
	.cfi_offset b13, -96
	.cfi_remember_state
	ldrb	w8, [x0, #24]
	mov	x19, x2
	mov	x20, x0
	cbz	w8, .LBB145_2
// %bb.1:
	ldr	d0, [x20, #16]
	strb	wzr, [x20, #24]
	b	.LBB145_15
.LBB145_2:
	adrp	x8, .LCPI145_0
	adrp	x9, .LCPI145_1
	fmov	d9, #1.00000000
	ldr	q0, [x8, :lo12:.LCPI145_0]
	mov	x8, #4751297606875873280        // =0x41f0000000000000
	fmov	d10, #-1.00000000
	fmov	d11, x8
	mov	x21, x1
	str	q0, [sp, #32]                   // 16-byte Folded Spill
	ldr	q0, [x9, :lo12:.LCPI145_1]
	str	q0, [sp, #16]                   // 16-byte Folded Spill
.LBB145_3:                              // =>This Loop Header: Depth=1
                                        //     Child Loop BB145_4 Depth 2
                                        //     Child Loop BB145_7 Depth 2
	ldr	q0, [sp, #32]                   // 16-byte Folded Reload
	bl	logl
	str	q0, [sp]                        // 16-byte Folded Spill
	ldr	q0, [sp, #16]                   // 16-byte Folded Reload
	bl	logl
	mov	v1.16b, v0.16b
	ldr	q0, [sp]                        // 16-byte Folded Reload
	bl	__divtf3
	bl	__fixunstfdi
	add	x8, x0, #52
	movi	d8, #0000000000000000
	fmov	d12, #1.00000000
	udiv	x8, x8, x0
	cmp	x8, #1
	csinc	x22, x8, xzr, hi
.LBB145_4:                              //   Parent Loop BB145_3 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	x0, x21
	bl	_ZNSt23mersenne_twister_engineImLm32ELm624ELm397ELm31ELm2567483615ELm11ELm4294967295ELm7ELm2636928640ELm15ELm4022730752ELm18ELm1812433253EEclEv
	ucvtf	d0, x0
	subs	x22, x22, #1
	fmul	d0, d12, d0
	fmul	d12, d12, d11
	fadd	d8, d8, d0
	b.ne	.LBB145_4
// %bb.5:                               //   in Loop: Header=BB145_3 Depth=1
	fdiv	d0, d8, d12
	fcmp	d0, d9
	b.ge	.LBB145_11
.LBB145_6:                              //   in Loop: Header=BB145_3 Depth=1
	fadd	d8, d0, d0
	ldr	q0, [sp, #32]                   // 16-byte Folded Reload
	bl	logl
	str	q0, [sp]                        // 16-byte Folded Spill
	ldr	q0, [sp, #16]                   // 16-byte Folded Reload
	bl	logl
	mov	v1.16b, v0.16b
	ldr	q0, [sp]                        // 16-byte Folded Reload
	bl	__divtf3
	bl	__fixunstfdi
	add	x8, x0, #52
	movi	d12, #0000000000000000
	fmov	d13, #1.00000000
	udiv	x8, x8, x0
	cmp	x8, #1
	csinc	x22, x8, xzr, hi
.LBB145_7:                              //   Parent Loop BB145_3 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	x0, x21
	bl	_ZNSt23mersenne_twister_engineImLm32ELm624ELm397ELm31ELm2567483615ELm11ELm4294967295ELm7ELm2636928640ELm15ELm4022730752ELm18ELm1812433253EEclEv
	ucvtf	d0, x0
	subs	x22, x22, #1
	fmul	d0, d13, d0
	fmul	d13, d13, d11
	fadd	d12, d12, d0
	b.ne	.LBB145_7
// %bb.8:                               //   in Loop: Header=BB145_3 Depth=1
	fdiv	d0, d12, d13
	fcmp	d0, d9
	b.ge	.LBB145_12
.LBB145_9:                              //   in Loop: Header=BB145_3 Depth=1
	fadd	d0, d0, d0
	fadd	d13, d8, d10
	fadd	d12, d0, d10
	fmul	d0, d13, d13
	fmul	d1, d12, d12
	fadd	d8, d0, d1
	fcmp	d8, d9
	b.gt	.LBB145_3
// %bb.10:                              //   in Loop: Header=BB145_3 Depth=1
	fcmp	d8, #0.0
	b.eq	.LBB145_3
	b	.LBB145_13
.LBB145_11:                             //   in Loop: Header=BB145_3 Depth=1
	movi	d1, #0000000000000000
	fmov	d0, #1.00000000
	bl	nextafter
	b	.LBB145_6
.LBB145_12:                             //   in Loop: Header=BB145_3 Depth=1
	movi	d1, #0000000000000000
	fmov	d0, #1.00000000
	bl	nextafter
	b	.LBB145_9
.LBB145_13:
	fmov	d0, d8
	bl	log
	fmov	d1, #-2.00000000
	fmul	d0, d0, d1
	fdiv	d1, d0, d8
	fsqrt	d0, d1
	fcmp	d0, d0
	b.vs	.LBB145_16
.LBB145_14:
	fmul	d1, d13, d0
	fmul	d0, d12, d0
	mov	w8, #1                          // =0x1
	strb	w8, [x20, #24]
	str	d1, [x20, #16]
.LBB145_15:
	ldp	d2, d1, [x19]
	fmul	d0, d0, d1
	fadd	d0, d0, d2
	.cfi_def_cfa wsp, 144
	ldp	x20, x19, [sp, #128]            // 16-byte Folded Reload
	ldp	x22, x21, [sp, #112]            // 16-byte Folded Reload
	ldp	x29, x30, [sp, #96]             // 16-byte Folded Reload
	ldp	d9, d8, [sp, #80]               // 16-byte Folded Reload
	ldp	d11, d10, [sp, #64]             // 16-byte Folded Reload
	ldp	d13, d12, [sp, #48]             // 16-byte Folded Reload
	add	sp, sp, #144
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w22
	.cfi_restore w30
	.cfi_restore w29
	.cfi_restore b8
	.cfi_restore b9
	.cfi_restore b10
	.cfi_restore b11
	.cfi_restore b12
	.cfi_restore b13
	ret
.LBB145_16:
	.cfi_restore_state
	fmov	d0, d1
	bl	sqrt
	b	.LBB145_14
.Lfunc_end145:
	.size	_ZNSt19normal_distributionIdEclISt23mersenne_twister_engineImLm32ELm624ELm397ELm31ELm2567483615ELm11ELm4294967295ELm7ELm2636928640ELm15ELm4022730752ELm18ELm1812433253EEEEdRT_RKNS0_10param_typeE, .Lfunc_end145-_ZNSt19normal_distributionIdEclISt23mersenne_twister_engineImLm32ELm624ELm397ELm31ELm2567483615ELm11ELm4294967295ELm7ELm2636928640ELm15ELm4022730752ELm18ELm1812433253EEEEdRT_RKNS0_10param_typeE
	.cfi_endproc
                                        // -- End function
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0                          // -- Begin function _ZNSt25uniform_real_distributionIdEclISt23mersenne_twister_engineImLm32ELm624ELm397ELm31ELm2567483615ELm11ELm4294967295ELm7ELm2636928640ELm15ELm4022730752ELm18ELm1812433253EEEEdRT_RKNS0_10param_typeE
.LCPI146_0:
	.xword	0x0000000000000000              // fp128 4294967296
	.xword	0x401f000000000000
.LCPI146_1:
	.xword	0x0000000000000000              // fp128 2
	.xword	0x4000000000000000
	.section	.text._ZNSt25uniform_real_distributionIdEclISt23mersenne_twister_engineImLm32ELm624ELm397ELm31ELm2567483615ELm11ELm4294967295ELm7ELm2636928640ELm15ELm4022730752ELm18ELm1812433253EEEEdRT_RKNS0_10param_typeE,"axG",@progbits,_ZNSt25uniform_real_distributionIdEclISt23mersenne_twister_engineImLm32ELm624ELm397ELm31ELm2567483615ELm11ELm4294967295ELm7ELm2636928640ELm15ELm4022730752ELm18ELm1812433253EEEEdRT_RKNS0_10param_typeE,comdat
	.weak	_ZNSt25uniform_real_distributionIdEclISt23mersenne_twister_engineImLm32ELm624ELm397ELm31ELm2567483615ELm11ELm4294967295ELm7ELm2636928640ELm15ELm4022730752ELm18ELm1812433253EEEEdRT_RKNS0_10param_typeE
	.p2align	2
	.type	_ZNSt25uniform_real_distributionIdEclISt23mersenne_twister_engineImLm32ELm624ELm397ELm31ELm2567483615ELm11ELm4294967295ELm7ELm2636928640ELm15ELm4022730752ELm18ELm1812433253EEEEdRT_RKNS0_10param_typeE,@function
_ZNSt25uniform_real_distributionIdEclISt23mersenne_twister_engineImLm32ELm624ELm397ELm31ELm2567483615ELm11ELm4294967295ELm7ELm2636928640ELm15ELm4022730752ELm18ELm1812433253EEEEdRT_RKNS0_10param_typeE: // @_ZNSt25uniform_real_distributionIdEclISt23mersenne_twister_engineImLm32ELm624ELm397ELm31ELm2567483615ELm11ELm4294967295ELm7ELm2636928640ELm15ELm4022730752ELm18ELm1812433253EEEEdRT_RKNS0_10param_typeE
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #80
	.cfi_def_cfa_offset 80
	str	d10, [sp, #16]                  // 8-byte Folded Spill
	stp	d9, d8, [sp, #24]               // 16-byte Folded Spill
	stp	x29, x30, [sp, #40]             // 16-byte Folded Spill
	str	x21, [sp, #56]                  // 8-byte Folded Spill
	stp	x20, x19, [sp, #64]             // 16-byte Folded Spill
	add	x29, sp, #40
	.cfi_def_cfa w29, 40
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -24
	.cfi_offset w30, -32
	.cfi_offset w29, -40
	.cfi_offset b8, -48
	.cfi_offset b9, -56
	.cfi_offset b10, -64
	.cfi_remember_state
	adrp	x8, .LCPI146_0
	mov	x19, x2
	mov	x20, x1
	ldr	q0, [x8, :lo12:.LCPI146_0]
	bl	logl
	adrp	x8, .LCPI146_1
	str	q0, [sp]                        // 16-byte Folded Spill
	ldr	q0, [x8, :lo12:.LCPI146_1]
	bl	logl
	mov	v1.16b, v0.16b
	ldr	q0, [sp]                        // 16-byte Folded Reload
	bl	__divtf3
	bl	__fixunstfdi
	add	x8, x0, #52
	movi	d8, #0000000000000000
	mov	x9, #4751297606875873280        // =0x41f0000000000000
	udiv	x8, x8, x0
	fmov	d9, #1.00000000
	fmov	d10, x9
	cmp	x8, #1
	csinc	x21, x8, xzr, hi
.LBB146_1:                              // =>This Inner Loop Header: Depth=1
	mov	x0, x20
	bl	_ZNSt23mersenne_twister_engineImLm32ELm624ELm397ELm31ELm2567483615ELm11ELm4294967295ELm7ELm2636928640ELm15ELm4022730752ELm18ELm1812433253EEclEv
	ucvtf	d0, x0
	subs	x21, x21, #1
	fmul	d0, d9, d0
	fmul	d9, d9, d10
	fadd	d8, d8, d0
	b.ne	.LBB146_1
// %bb.2:
	fdiv	d0, d8, d9
	fmov	d1, #1.00000000
	fcmp	d0, d1
	b.ge	.LBB146_4
.LBB146_3:
	ldp	d2, d1, [x19]
	fsub	d1, d1, d2
	fmul	d0, d0, d1
	fadd	d0, d2, d0
	.cfi_def_cfa wsp, 80
	ldp	x20, x19, [sp, #64]             // 16-byte Folded Reload
	ldr	x21, [sp, #56]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp, #40]             // 16-byte Folded Reload
	ldr	d10, [sp, #16]                  // 8-byte Folded Reload
	ldp	d9, d8, [sp, #24]               // 16-byte Folded Reload
	add	sp, sp, #80
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w30
	.cfi_restore w29
	.cfi_restore b8
	.cfi_restore b9
	.cfi_restore b10
	ret
.LBB146_4:
	.cfi_restore_state
	movi	d1, #0000000000000000
	fmov	d0, #1.00000000
	bl	nextafter
	b	.LBB146_3
.Lfunc_end146:
	.size	_ZNSt25uniform_real_distributionIdEclISt23mersenne_twister_engineImLm32ELm624ELm397ELm31ELm2567483615ELm11ELm4294967295ELm7ELm2636928640ELm15ELm4022730752ELm18ELm1812433253EEEEdRT_RKNS0_10param_typeE, .Lfunc_end146-_ZNSt25uniform_real_distributionIdEclISt23mersenne_twister_engineImLm32ELm624ELm397ELm31ELm2567483615ELm11ELm4294967295ELm7ELm2636928640ELm15ELm4022730752ELm18ELm1812433253EEEEdRT_RKNS0_10param_typeE
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE22_M_emplace_hint_uniqueIJRKSt21piecewise_construct_tSt5tupleIJOiEESL_IJEEEEESt17_Rb_tree_iteratorISA_ESt23_Rb_tree_const_iteratorISA_EDpOT_,"axG",@progbits,_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE22_M_emplace_hint_uniqueIJRKSt21piecewise_construct_tSt5tupleIJOiEESL_IJEEEEESt17_Rb_tree_iteratorISA_ESt23_Rb_tree_const_iteratorISA_EDpOT_,comdat
	.weak	_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE22_M_emplace_hint_uniqueIJRKSt21piecewise_construct_tSt5tupleIJOiEESL_IJEEEEESt17_Rb_tree_iteratorISA_ESt23_Rb_tree_const_iteratorISA_EDpOT_ // -- Begin function _ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE22_M_emplace_hint_uniqueIJRKSt21piecewise_construct_tSt5tupleIJOiEESL_IJEEEEESt17_Rb_tree_iteratorISA_ESt23_Rb_tree_const_iteratorISA_EDpOT_
	.p2align	2
	.type	_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE22_M_emplace_hint_uniqueIJRKSt21piecewise_construct_tSt5tupleIJOiEESL_IJEEEEESt17_Rb_tree_iteratorISA_ESt23_Rb_tree_const_iteratorISA_EDpOT_,@function
_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE22_M_emplace_hint_uniqueIJRKSt21piecewise_construct_tSt5tupleIJOiEESL_IJEEEEESt17_Rb_tree_iteratorISA_ESt23_Rb_tree_const_iteratorISA_EDpOT_: // @_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE22_M_emplace_hint_uniqueIJRKSt21piecewise_construct_tSt5tupleIJOiEESL_IJEEEEESt17_Rb_tree_iteratorISA_ESt23_Rb_tree_const_iteratorISA_EDpOT_
.Lfunc_begin52:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception52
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
	mov	x19, x0
	ldr	x0, [x0]
	mov	x22, x1
	mov	w1, #80                         // =0x50
	mov	w2, #8                          // =0x8
	mov	x21, x3
	ldr	x8, [x0]
	str	x19, [sp]
	ldr	x8, [x8, #16]
	blr	x8
	ldr	x8, [x21]
	ldr	x9, [x19]
	mov	x20, x0
	mov	x23, x0
	mov	x21, x0
	str	xzr, [x0, #56]
	ldr	w8, [x8]
	strb	wzr, [x23, #64]!
	stp	x9, x23, [x0, #40]
	str	w8, [x21, #32]!
	str	x0, [sp, #8]
.Ltmp848:
	mov	x0, x19
	mov	x1, x22
	mov	x2, x21
	bl	_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE29_M_get_insert_hint_unique_posESt23_Rb_tree_const_iteratorISA_ERS1_
.Ltmp849:
// %bb.1:
	mov	x2, x1
	cbz	x1, .LBB147_6
// %bb.2:
	add	x3, x19, #16
	mov	w8, #1                          // =0x1
	cbnz	x0, .LBB147_5
// %bb.3:
	cmp	x3, x2
	b.eq	.LBB147_5
// %bb.4:
	ldr	w8, [x21]
	ldr	w9, [x2, #32]
	cmp	w8, w9
	cset	w8, lt
.LBB147_5:
	mov	w0, w8
	mov	x1, x20
	bl	_ZSt29_Rb_tree_insert_and_rebalancebPSt18_Rb_tree_node_baseS0_RS_
	ldr	x8, [x19, #48]
	mov	x0, x20
	add	x8, x8, #1
	str	x8, [x19, #48]
	b	.LBB147_9
.LBB147_6:
	ldr	x1, [x20, #48]
	mov	x21, x0
	cmp	x1, x23
	b.eq	.LBB147_8
// %bb.7:
	ldr	x0, [x20, #40]
	ldr	x9, [x20, #64]
	ldr	x8, [x0]
	ldr	x8, [x8, #24]
.Ltmp851:
	add	x2, x9, #1
	mov	w3, #1                          // =0x1
	blr	x8
.Ltmp852:
.LBB147_8:
	ldr	x0, [x19]
	ldr	x8, [x0]
	ldr	x8, [x8, #24]
.Ltmp854:
	mov	x1, x20
	mov	w2, #80                         // =0x50
	mov	w3, #8                          // =0x8
	blr	x8
.Ltmp855:
	mov	x0, x21
.LBB147_9:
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
.LBB147_10:
	.cfi_restore_state
.Ltmp853:
	bl	__clang_call_terminate
.LBB147_11:
.Ltmp856:
	bl	__clang_call_terminate
.LBB147_12:
.Ltmp850:
	mov	x19, x0
	mov	x0, sp
	bl	_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE10_Auto_nodeD2Ev
	mov	x0, x19
	bl	_Unwind_Resume
.Lfunc_end147:
	.size	_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE22_M_emplace_hint_uniqueIJRKSt21piecewise_construct_tSt5tupleIJOiEESL_IJEEEEESt17_Rb_tree_iteratorISA_ESt23_Rb_tree_const_iteratorISA_EDpOT_, .Lfunc_end147-_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE22_M_emplace_hint_uniqueIJRKSt21piecewise_construct_tSt5tupleIJOiEESL_IJEEEEESt17_Rb_tree_iteratorISA_ESt23_Rb_tree_const_iteratorISA_EDpOT_
	.cfi_endproc
	.section	.gcc_except_table._ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE22_M_emplace_hint_uniqueIJRKSt21piecewise_construct_tSt5tupleIJOiEESL_IJEEEEESt17_Rb_tree_iteratorISA_ESt23_Rb_tree_const_iteratorISA_EDpOT_,"aG",@progbits,_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE22_M_emplace_hint_uniqueIJRKSt21piecewise_construct_tSt5tupleIJOiEESL_IJEEEEESt17_Rb_tree_iteratorISA_ESt23_Rb_tree_const_iteratorISA_EDpOT_,comdat
	.p2align	2, 0x0
GCC_except_table147:
.Lexception52:
	.byte	255                             // @LPStart Encoding = omit
	.byte	156                             // @TType Encoding = indirect pcrel sdata8
	.uleb128 .Lttbase33-.Lttbaseref33
.Lttbaseref33:
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end52-.Lcst_begin52
.Lcst_begin52:
	.uleb128 .Lfunc_begin52-.Lfunc_begin52  // >> Call Site 1 <<
	.uleb128 .Ltmp848-.Lfunc_begin52        //   Call between .Lfunc_begin52 and .Ltmp848
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp848-.Lfunc_begin52        // >> Call Site 2 <<
	.uleb128 .Ltmp849-.Ltmp848              //   Call between .Ltmp848 and .Ltmp849
	.uleb128 .Ltmp850-.Lfunc_begin52        //     jumps to .Ltmp850
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp851-.Lfunc_begin52        // >> Call Site 3 <<
	.uleb128 .Ltmp852-.Ltmp851              //   Call between .Ltmp851 and .Ltmp852
	.uleb128 .Ltmp853-.Lfunc_begin52        //     jumps to .Ltmp853
	.byte	1                               //   On action: 1
	.uleb128 .Ltmp854-.Lfunc_begin52        // >> Call Site 4 <<
	.uleb128 .Ltmp855-.Ltmp854              //   Call between .Ltmp854 and .Ltmp855
	.uleb128 .Ltmp856-.Lfunc_begin52        //     jumps to .Ltmp856
	.byte	1                               //   On action: 1
	.uleb128 .Ltmp855-.Lfunc_begin52        // >> Call Site 5 <<
	.uleb128 .Lfunc_end147-.Ltmp855         //   Call between .Ltmp855 and .Lfunc_end147
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end52:
	.byte	1                               // >> Action Record 1 <<
                                        //   Catch TypeInfo 1
	.byte	0                               //   No further actions
	.p2align	2, 0x0
                                        // >> Catch TypeInfos <<
	.xword	0                               // TypeInfo 1
.Lttbase33:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE29_M_get_insert_hint_unique_posESt23_Rb_tree_const_iteratorISA_ERS1_,"axG",@progbits,_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE29_M_get_insert_hint_unique_posESt23_Rb_tree_const_iteratorISA_ERS1_,comdat
	.weak	_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE29_M_get_insert_hint_unique_posESt23_Rb_tree_const_iteratorISA_ERS1_ // -- Begin function _ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE29_M_get_insert_hint_unique_posESt23_Rb_tree_const_iteratorISA_ERS1_
	.p2align	2
	.type	_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE29_M_get_insert_hint_unique_posESt23_Rb_tree_const_iteratorISA_ERS1_,@function
_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE29_M_get_insert_hint_unique_posESt23_Rb_tree_const_iteratorISA_ERS1_: // @_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE29_M_get_insert_hint_unique_posESt23_Rb_tree_const_iteratorISA_ERS1_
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
	add	x19, x0, #16
	mov	x20, x1
	cmp	x19, x1
	b.eq	.LBB148_5
// %bb.1:
	ldr	w21, [x2]
	ldr	w8, [x20, #32]
	cmp	w21, w8
	b.ge	.LBB148_11
// %bb.2:
	ldr	x22, [x0, #32]
	cmp	x22, x20
	b.eq	.LBB148_16
// %bb.3:
	mov	x23, x0
	mov	x0, x20
	bl	_ZSt18_Rb_tree_decrementPSt18_Rb_tree_node_base
	ldr	w8, [x0, #32]
	cmp	w8, w21
	b.ge	.LBB148_17
// %bb.4:
	ldr	x8, [x0, #24]
	cmp	x8, #0
	csel	x8, xzr, x20, eq
	csel	x19, x0, x20, eq
	mov	x20, x8
	b	.LBB148_38
.LBB148_5:
	ldr	x8, [x0, #48]
	cbz	x8, .LBB148_7
// %bb.6:
	ldr	x19, [x0, #40]
	ldr	w9, [x2]
	ldr	w8, [x19, #32]
	cmp	w8, w9
	b.lt	.LBB148_37
.LBB148_7:
	ldr	x8, [x0, #24]
	cbz	x8, .LBB148_24
// %bb.8:
	ldr	w9, [x2]
	mov	w11, #24                        // =0x18
	mov	w12, #16                        // =0x10
.LBB148_9:                              // =>This Inner Loop Header: Depth=1
	ldr	w10, [x8, #32]
	mov	x19, x8
	cmp	w9, w10
	csel	x8, x12, x11, lt
	ldr	x8, [x19, x8]
	cbnz	x8, .LBB148_9
// %bb.10:
	cmp	w9, w10
	mov	x8, x19
	b.lt	.LBB148_25
	b	.LBB148_27
.LBB148_11:
	cmp	w8, w21
	b.ge	.LBB148_15
// %bb.12:
	ldr	x8, [x0, #40]
	cmp	x8, x20
	b.eq	.LBB148_28
// %bb.13:
	mov	x22, x0
	mov	x0, x20
	bl	_ZSt18_Rb_tree_incrementPSt18_Rb_tree_node_base
	ldr	w8, [x0, #32]
	cmp	w21, w8
	b.ge	.LBB148_29
// %bb.14:
	ldr	x8, [x20, #24]
	cmp	x8, #0
	csel	x8, xzr, x0, eq
	csel	x19, x20, x0, eq
	mov	x20, x8
	b	.LBB148_38
.LBB148_15:
	mov	x19, xzr
	b	.LBB148_38
.LBB148_16:
	mov	x19, x20
	b	.LBB148_38
.LBB148_17:
	ldr	x9, [x23, #24]
	cbz	x9, .LBB148_21
// %bb.18:
	mov	w10, #24                        // =0x18
	mov	w11, #16                        // =0x10
.LBB148_19:                             // =>This Inner Loop Header: Depth=1
	ldr	w8, [x9, #32]
	mov	x19, x9
	cmp	w21, w8
	csel	x9, x11, x10, lt
	ldr	x9, [x19, x9]
	cbnz	x9, .LBB148_19
// %bb.20:
	cmp	w21, w8
	mov	x0, x19
	b.ge	.LBB148_23
.LBB148_21:
	cmp	x19, x22
	b.eq	.LBB148_39
// %bb.22:
	mov	x0, x19
	bl	_ZSt18_Rb_tree_decrementPSt18_Rb_tree_node_base
	ldr	w8, [x0, #32]
.LBB148_23:
	cmp	w8, w21
	b	.LBB148_36
.LBB148_24:
	mov	x19, x20
.LBB148_25:
	ldr	x8, [x0, #32]
	cmp	x19, x8
	b.eq	.LBB148_37
// %bb.26:
	mov	x0, x19
	mov	x20, x2
	bl	_ZSt18_Rb_tree_decrementPSt18_Rb_tree_node_base
	ldr	w9, [x20]
	ldr	w10, [x0, #32]
	mov	x8, x0
.LBB148_27:
	cmp	w10, w9
	csel	x19, x19, xzr, lt
	csel	x20, xzr, x8, lt
	b	.LBB148_38
.LBB148_28:
	mov	x19, x20
	mov	x20, xzr
	b	.LBB148_38
.LBB148_29:
	ldr	x10, [x22, #24]
	mov	x8, x22
	cbz	x10, .LBB148_33
// %bb.30:
	mov	w11, #24                        // =0x18
	mov	w12, #16                        // =0x10
.LBB148_31:                             // =>This Inner Loop Header: Depth=1
	ldr	w9, [x10, #32]
	mov	x19, x10
	cmp	w21, w9
	csel	x10, x12, x11, lt
	ldr	x10, [x19, x10]
	cbnz	x10, .LBB148_31
// %bb.32:
	cmp	w21, w9
	mov	x0, x19
	b.ge	.LBB148_35
.LBB148_33:
	ldr	x8, [x8, #32]
	cmp	x19, x8
	b.eq	.LBB148_37
// %bb.34:
	mov	x0, x19
	bl	_ZSt18_Rb_tree_decrementPSt18_Rb_tree_node_base
	ldr	w9, [x0, #32]
.LBB148_35:
	cmp	w9, w21
.LBB148_36:
	csel	x19, x19, xzr, lt
	csel	x20, xzr, x0, lt
	b	.LBB148_38
.LBB148_37:
	mov	x20, xzr
.LBB148_38:
	mov	x0, x20
	mov	x1, x19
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
.LBB148_39:
	.cfi_restore_state
	mov	x20, xzr
	mov	x19, x22
	b	.LBB148_38
.Lfunc_end148:
	.size	_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE29_M_get_insert_hint_unique_posESt23_Rb_tree_const_iteratorISA_ERS1_, .Lfunc_end148-_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE29_M_get_insert_hint_unique_posESt23_Rb_tree_const_iteratorISA_ERS1_
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE10_Auto_nodeD2Ev,"axG",@progbits,_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE10_Auto_nodeD2Ev,comdat
	.weak	_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE10_Auto_nodeD2Ev // -- Begin function _ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE10_Auto_nodeD2Ev
	.p2align	2
	.type	_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE10_Auto_nodeD2Ev,@function
_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE10_Auto_nodeD2Ev: // @_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE10_Auto_nodeD2Ev
.Lfunc_begin53:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception53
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
	ldr	x19, [x0, #8]
	cbz	x19, .LBB149_4
// %bb.1:
	ldr	x1, [x19, #48]
	add	x8, x19, #64
	ldr	x20, [x0]
	cmp	x1, x8
	b.eq	.LBB149_3
// %bb.2:
	ldr	x0, [x19, #40]
	ldr	x9, [x19, #64]
	ldr	x8, [x0]
	ldr	x8, [x8, #24]
.Ltmp857:
	add	x2, x9, #1
	mov	w3, #1                          // =0x1
	blr	x8
.Ltmp858:
.LBB149_3:
	ldr	x0, [x20]
	ldr	x8, [x0]
	ldr	x8, [x8, #24]
.Ltmp860:
	mov	x1, x19
	mov	w2, #80                         // =0x50
	mov	w3, #8                          // =0x8
	blr	x8
.Ltmp861:
.LBB149_4:
	.cfi_def_cfa wsp, 32
	ldp	x20, x19, [sp, #16]             // 16-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB149_5:
	.cfi_restore_state
.Ltmp859:
	bl	__clang_call_terminate
.LBB149_6:
.Ltmp862:
	bl	__clang_call_terminate
.Lfunc_end149:
	.size	_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE10_Auto_nodeD2Ev, .Lfunc_end149-_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE10_Auto_nodeD2Ev
	.cfi_endproc
	.section	.gcc_except_table._ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE10_Auto_nodeD2Ev,"aG",@progbits,_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE10_Auto_nodeD2Ev,comdat
	.p2align	2, 0x0
GCC_except_table149:
.Lexception53:
	.byte	255                             // @LPStart Encoding = omit
	.byte	156                             // @TType Encoding = indirect pcrel sdata8
	.uleb128 .Lttbase34-.Lttbaseref34
.Lttbaseref34:
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end53-.Lcst_begin53
.Lcst_begin53:
	.uleb128 .Ltmp857-.Lfunc_begin53        // >> Call Site 1 <<
	.uleb128 .Ltmp858-.Ltmp857              //   Call between .Ltmp857 and .Ltmp858
	.uleb128 .Ltmp859-.Lfunc_begin53        //     jumps to .Ltmp859
	.byte	1                               //   On action: 1
	.uleb128 .Ltmp860-.Lfunc_begin53        // >> Call Site 2 <<
	.uleb128 .Ltmp861-.Ltmp860              //   Call between .Ltmp860 and .Ltmp861
	.uleb128 .Ltmp862-.Lfunc_begin53        //     jumps to .Ltmp862
	.byte	1                               //   On action: 1
.Lcst_end53:
	.byte	1                               // >> Action Record 1 <<
                                        //   Catch TypeInfo 1
	.byte	0                               //   No further actions
	.p2align	2, 0x0
                                        // >> Catch TypeInfos <<
	.xword	0                               // TypeInfo 1
.Lttbase34:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE12_M_erase_auxESt23_Rb_tree_const_iteratorISA_ESI_,"axG",@progbits,_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE12_M_erase_auxESt23_Rb_tree_const_iteratorISA_ESI_,comdat
	.weak	_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE12_M_erase_auxESt23_Rb_tree_const_iteratorISA_ESI_ // -- Begin function _ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE12_M_erase_auxESt23_Rb_tree_const_iteratorISA_ESI_
	.p2align	2
	.type	_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE12_M_erase_auxESt23_Rb_tree_const_iteratorISA_ESI_,@function
_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE12_M_erase_auxESt23_Rb_tree_const_iteratorISA_ESI_: // @_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE12_M_erase_auxESt23_Rb_tree_const_iteratorISA_ESI_
.Lfunc_begin54:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception54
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
	ldr	x8, [x0, #32]
	mov	x19, x0
	mov	x22, x1
	mov	x20, x2
	cmp	x8, x1
	b.ne	.LBB150_4
// %bb.1:
	add	x8, x19, #16
	cmp	x8, x20
	b.ne	.LBB150_4
// %bb.2:
	ldr	x1, [x19, #24]
.Ltmp869:
	mov	x0, x19
	bl	_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE8_M_eraseEPSt13_Rb_tree_nodeISA_E
.Ltmp870:
// %bb.3:
	stp	xzr, x20, [x19, #24]
	stp	x20, xzr, [x19, #40]
	b	.LBB150_9
.LBB150_4:
	cmp	x22, x20
	b.eq	.LBB150_9
.LBB150_5:                              // =>This Inner Loop Header: Depth=1
	mov	x0, x22
	bl	_ZSt18_Rb_tree_incrementPKSt18_Rb_tree_node_base
	mov	x21, x0
	add	x1, x19, #16
	mov	x0, x22
	bl	_ZSt28_Rb_tree_rebalance_for_erasePSt18_Rb_tree_node_baseRS_
	ldr	x1, [x0, #48]
	add	x8, x0, #64
	mov	x22, x0
	cmp	x1, x8
	b.eq	.LBB150_7
// %bb.6:                               //   in Loop: Header=BB150_5 Depth=1
	ldr	x0, [x22, #40]
	ldr	x9, [x22, #64]
	ldr	x8, [x0]
	ldr	x8, [x8, #24]
.Ltmp863:
	add	x2, x9, #1
	mov	w3, #1                          // =0x1
	blr	x8
.Ltmp864:
.LBB150_7:                              //   in Loop: Header=BB150_5 Depth=1
	ldr	x0, [x19]
	ldr	x8, [x0]
	ldr	x8, [x8, #24]
.Ltmp866:
	mov	x1, x22
	mov	w2, #80                         // =0x50
	mov	w3, #8                          // =0x8
	blr	x8
.Ltmp867:
// %bb.8:                               //   in Loop: Header=BB150_5 Depth=1
	ldr	x8, [x19, #48]
	cmp	x21, x20
	mov	x22, x21
	sub	x8, x8, #1
	str	x8, [x19, #48]
	b.ne	.LBB150_5
.LBB150_9:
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
.LBB150_10:
	.cfi_restore_state
.Ltmp871:
	bl	__clang_call_terminate
.LBB150_11:
.Ltmp865:
	bl	__clang_call_terminate
.LBB150_12:
.Ltmp868:
	bl	__clang_call_terminate
.Lfunc_end150:
	.size	_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE12_M_erase_auxESt23_Rb_tree_const_iteratorISA_ESI_, .Lfunc_end150-_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE12_M_erase_auxESt23_Rb_tree_const_iteratorISA_ESI_
	.cfi_endproc
	.section	.gcc_except_table._ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE12_M_erase_auxESt23_Rb_tree_const_iteratorISA_ESI_,"aG",@progbits,_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE12_M_erase_auxESt23_Rb_tree_const_iteratorISA_ESI_,comdat
	.p2align	2, 0x0
GCC_except_table150:
.Lexception54:
	.byte	255                             // @LPStart Encoding = omit
	.byte	156                             // @TType Encoding = indirect pcrel sdata8
	.uleb128 .Lttbase35-.Lttbaseref35
.Lttbaseref35:
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end54-.Lcst_begin54
.Lcst_begin54:
	.uleb128 .Ltmp869-.Lfunc_begin54        // >> Call Site 1 <<
	.uleb128 .Ltmp870-.Ltmp869              //   Call between .Ltmp869 and .Ltmp870
	.uleb128 .Ltmp871-.Lfunc_begin54        //     jumps to .Ltmp871
	.byte	1                               //   On action: 1
	.uleb128 .Ltmp863-.Lfunc_begin54        // >> Call Site 2 <<
	.uleb128 .Ltmp864-.Ltmp863              //   Call between .Ltmp863 and .Ltmp864
	.uleb128 .Ltmp865-.Lfunc_begin54        //     jumps to .Ltmp865
	.byte	1                               //   On action: 1
	.uleb128 .Ltmp866-.Lfunc_begin54        // >> Call Site 3 <<
	.uleb128 .Ltmp867-.Ltmp866              //   Call between .Ltmp866 and .Ltmp867
	.uleb128 .Ltmp868-.Lfunc_begin54        //     jumps to .Ltmp868
	.byte	1                               //   On action: 1
.Lcst_end54:
	.byte	1                               // >> Action Record 1 <<
                                        //   Catch TypeInfo 1
	.byte	0                               //   No further actions
	.p2align	2, 0x0
                                        // >> Catch TypeInfos <<
	.xword	0                               // TypeInfo 1
.Lttbase35:
	.p2align	2, 0x0
                                        // -- End function
	.text
	.p2align	2                               // -- Begin function _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_5EEEEED0Ev
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_5EEEEED0Ev,@function
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_5EEEEED0Ev: // @"_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_5EEEEED0Ev"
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
.Lfunc_end151:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_5EEEEED0Ev, .Lfunc_end151-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_5EEEEED0Ev
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_5EEEEE6_M_runEv
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_5EEEEE6_M_runEv,@function
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_5EEEEE6_M_runEv: // @"_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_5EEEEE6_M_runEv"
	.cfi_startproc
// %bb.0:
	ret
.Lfunc_end152:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_5EEEEE6_M_runEv, .Lfunc_end152-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_5EEEEE6_M_runEv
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
.Lfunc_end153:
	.size	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EED2Ev, .Lfunc_end153-_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EED2Ev
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev,"axG",@progbits,_ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev,comdat
	.weak	_ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev // -- Begin function _ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev
	.p2align	2
	.type	_ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev,@function
_ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev: // @_ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev
	.cfi_startproc
// %bb.0:
	b	_ZdlPv
.Lfunc_end154:
	.size	_ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev, .Lfunc_end154-_ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv,"axG",@progbits,_ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv,comdat
	.weak	_ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv // -- Begin function _ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv
	.p2align	2
	.type	_ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv,@function
_ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv: // @_ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv
	.cfi_startproc
// %bb.0:
	ret
.Lfunc_end155:
	.size	_ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv, .Lfunc_end155-_ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv,"axG",@progbits,_ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv,comdat
	.weak	_ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv // -- Begin function _ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv
	.p2align	2
	.type	_ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv,@function
_ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv: // @_ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv
	.cfi_startproc
// %bb.0:
	b	_ZdlPv
.Lfunc_end156:
	.size	_ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv, .Lfunc_end156-_ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info,"axG",@progbits,_ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info,comdat
	.weak	_ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info // -- Begin function _ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info
	.p2align	2
	.type	_ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info,@function
_ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info: // @_ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info
	.cfi_startproc
// %bb.0:
	adrp	x8, _ZZNSt19_Sp_make_shared_tag5_S_tiEvE5__tag
	add	x8, x8, :lo12:_ZZNSt19_Sp_make_shared_tag5_S_tiEvE5__tag
	add	x0, x0, #16
	cmp	x1, x8
	b.eq	.LBB157_5
// %bb.1:
	ldr	x8, [x1, #8]
	adrp	x9, _ZTSSt19_Sp_make_shared_tag
	add	x9, x9, :lo12:_ZTSSt19_Sp_make_shared_tag
	cmp	x8, x9
	b.eq	.LBB157_5
// %bb.2:
	ldrb	w9, [x8]
	cmp	w9, #42
	b.eq	.LBB157_4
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
	cbz	w8, .LBB157_5
.LBB157_4:
	mov	x0, xzr
.LBB157_5:
	ret
.Lfunc_end157:
	.size	_ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info, .Lfunc_end157-_ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt3any17_Manager_internalIiE9_S_manageENS_3_OpEPKS_PNS_4_ArgE,"axG",@progbits,_ZNSt3any17_Manager_internalIiE9_S_manageENS_3_OpEPKS_PNS_4_ArgE,comdat
	.weak	_ZNSt3any17_Manager_internalIiE9_S_manageENS_3_OpEPKS_PNS_4_ArgE // -- Begin function _ZNSt3any17_Manager_internalIiE9_S_manageENS_3_OpEPKS_PNS_4_ArgE
	.p2align	2
	.type	_ZNSt3any17_Manager_internalIiE9_S_manageENS_3_OpEPKS_PNS_4_ArgE,@function
_ZNSt3any17_Manager_internalIiE9_S_manageENS_3_OpEPKS_PNS_4_ArgE: // @_ZNSt3any17_Manager_internalIiE9_S_manageENS_3_OpEPKS_PNS_4_ArgE
	.cfi_startproc
// %bb.0:
	cmp	w0, #1
	b.gt	.LBB158_4
// %bb.1:
	cbz	w0, .LBB158_7
// %bb.2:
	cmp	w0, #1
	b.ne	.LBB158_9
// %bb.3:
	adrp	x8, _ZTIi
	add	x8, x8, :lo12:_ZTIi
	str	x8, [x2]
	ret
.LBB158_4:
	cmp	w0, #2
	b.eq	.LBB158_8
// %bb.5:
	cmp	w0, #4
	b.ne	.LBB158_9
// %bb.6:
	ldr	x8, [x2]
	ldr	w9, [x1, #8]
	str	w9, [x8, #8]
	ldr	x8, [x1]
	ldr	x9, [x2]
	str	x8, [x9]
	str	xzr, [x1]
	ret
.LBB158_7:
	add	x8, x1, #8
	str	x8, [x2]
	ret
.LBB158_8:
	ldr	x8, [x2]
	ldr	w9, [x1, #8]
	str	w9, [x8, #8]
	ldr	x8, [x1]
	ldr	x9, [x2]
	str	x8, [x9]
.LBB158_9:
	ret
.Lfunc_end158:
	.size	_ZNSt3any17_Manager_internalIiE9_S_manageENS_3_OpEPKS_PNS_4_ArgE, .Lfunc_end158-_ZNSt3any17_Manager_internalIiE9_S_manageENS_3_OpEPKS_PNS_4_ArgE
	.cfi_endproc
                                        // -- End function
	.section	.text._ZSt20__throw_bad_any_castv,"axG",@progbits,_ZSt20__throw_bad_any_castv,comdat
	.weak	_ZSt20__throw_bad_any_castv     // -- Begin function _ZSt20__throw_bad_any_castv
	.p2align	2
	.type	_ZSt20__throw_bad_any_castv,@function
_ZSt20__throw_bad_any_castv:            // @_ZSt20__throw_bad_any_castv
	.cfi_startproc
// %bb.0:
	stp	x29, x30, [sp, #-16]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 16
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	mov	w0, #8                          // =0x8
	bl	__cxa_allocate_exception
	adrp	x8, _ZTVSt12bad_any_cast+16
	add	x8, x8, :lo12:_ZTVSt12bad_any_cast+16
	adrp	x1, _ZTISt12bad_any_cast
	add	x1, x1, :lo12:_ZTISt12bad_any_cast
	adrp	x2, _ZNSt8bad_castD2Ev
	add	x2, x2, :lo12:_ZNSt8bad_castD2Ev
	str	x8, [x0]
	bl	__cxa_throw
.Lfunc_end159:
	.size	_ZSt20__throw_bad_any_castv, .Lfunc_end159-_ZSt20__throw_bad_any_castv
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt3any17_Manager_externalINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE9_S_manageENS_3_OpEPKS_PNS_4_ArgE,"axG",@progbits,_ZNSt3any17_Manager_externalINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE9_S_manageENS_3_OpEPKS_PNS_4_ArgE,comdat
	.weak	_ZNSt3any17_Manager_externalINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE9_S_manageENS_3_OpEPKS_PNS_4_ArgE // -- Begin function _ZNSt3any17_Manager_externalINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE9_S_manageENS_3_OpEPKS_PNS_4_ArgE
	.p2align	2
	.type	_ZNSt3any17_Manager_externalINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE9_S_manageENS_3_OpEPKS_PNS_4_ArgE,@function
_ZNSt3any17_Manager_externalINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE9_S_manageENS_3_OpEPKS_PNS_4_ArgE: // @_ZNSt3any17_Manager_externalINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE9_S_manageENS_3_OpEPKS_PNS_4_ArgE
.Lfunc_begin55:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception55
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
	ldr	x23, [x1, #8]
	cmp	w0, #1
	mov	x19, x2
	b.le	.LBB160_5
// %bb.1:
	mov	x20, x1
	cmp	w0, #2
	b.eq	.LBB160_8
// %bb.2:
	cmp	w0, #3
	b.eq	.LBB160_16
// %bb.3:
	cmp	w0, #4
	b.ne	.LBB160_23
// %bb.4:
	ldr	x8, [x19]
	str	x23, [x8, #8]
	ldr	x8, [x20]
	ldr	x9, [x19]
	str	x8, [x9]
	str	xzr, [x20]
	b	.LBB160_23
.LBB160_5:
	cbz	w0, .LBB160_20
// %bb.6:
	cmp	w0, #1
	b.ne	.LBB160_23
// %bb.7:
	adrp	x8, _ZTINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
	add	x8, x8, :lo12:_ZTINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
	str	x8, [x19]
	b	.LBB160_23
.LBB160_8:
	mov	w0, #32                         // =0x20
	bl	_Znwm
	add	x24, x0, #16
	ldr	x22, [x23, #8]
	mov	x21, x0
	str	x24, [x0]
	ldr	x23, [x23]
	cmp	x22, #16
	b.lo	.LBB160_13
// %bb.9:
	tbnz	x22, #63, .LBB160_26
// %bb.10:
	adds	x0, x22, #1
	b.mi	.LBB160_24
// %bb.11:
.Ltmp872:
	bl	_Znwm
.Ltmp873:
// %bb.12:
	mov	x24, x0
	str	x0, [x21]
	str	x22, [x21, #16]
.LBB160_13:
	cbz	x22, .LBB160_22
// %bb.14:
	cmp	x22, #1
	b.ne	.LBB160_21
// %bb.15:
	ldrb	w8, [x23]
	strb	w8, [x24]
	b	.LBB160_22
.LBB160_16:
	cbz	x23, .LBB160_23
// %bb.17:
	mov	x8, x23
	ldr	x0, [x8], #16
	cmp	x0, x8
	b.eq	.LBB160_19
// %bb.18:
	bl	_ZdlPv
.LBB160_19:
	mov	x0, x23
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
	b	_ZdlPv
.LBB160_20:
	.cfi_restore_state
	.cfi_remember_state
	str	x23, [x19]
	b	.LBB160_23
.LBB160_21:
	mov	x0, x24
	mov	x1, x23
	mov	x2, x22
	bl	memcpy
.LBB160_22:
	ldr	x8, [x19]
	str	x22, [x21, #8]
	strb	wzr, [x24, x22]
	str	x21, [x8, #8]
	ldr	x8, [x20]
	ldr	x9, [x19]
	str	x8, [x9]
.LBB160_23:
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
.LBB160_24:
	.cfi_restore_state
.Ltmp874:
	bl	_ZSt17__throw_bad_allocv
.Ltmp875:
// %bb.25:
.LBB160_26:
.Ltmp876:
	adrp	x0, .L.str.19
	add	x0, x0, :lo12:.L.str.19
	bl	_ZSt20__throw_length_errorPKc
.Ltmp877:
// %bb.27:
.LBB160_28:
.Ltmp878:
	mov	x19, x0
	mov	x0, x21
	bl	_ZdlPv
	mov	x0, x19
	bl	_Unwind_Resume
.Lfunc_end160:
	.size	_ZNSt3any17_Manager_externalINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE9_S_manageENS_3_OpEPKS_PNS_4_ArgE, .Lfunc_end160-_ZNSt3any17_Manager_externalINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE9_S_manageENS_3_OpEPKS_PNS_4_ArgE
	.cfi_endproc
	.section	.gcc_except_table._ZNSt3any17_Manager_externalINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE9_S_manageENS_3_OpEPKS_PNS_4_ArgE,"aG",@progbits,_ZNSt3any17_Manager_externalINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE9_S_manageENS_3_OpEPKS_PNS_4_ArgE,comdat
	.p2align	2, 0x0
GCC_except_table160:
.Lexception55:
	.byte	255                             // @LPStart Encoding = omit
	.byte	255                             // @TType Encoding = omit
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end55-.Lcst_begin55
.Lcst_begin55:
	.uleb128 .Lfunc_begin55-.Lfunc_begin55  // >> Call Site 1 <<
	.uleb128 .Ltmp872-.Lfunc_begin55        //   Call between .Lfunc_begin55 and .Ltmp872
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp872-.Lfunc_begin55        // >> Call Site 2 <<
	.uleb128 .Ltmp873-.Ltmp872              //   Call between .Ltmp872 and .Ltmp873
	.uleb128 .Ltmp878-.Lfunc_begin55        //     jumps to .Ltmp878
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp873-.Lfunc_begin55        // >> Call Site 3 <<
	.uleb128 .Ltmp874-.Ltmp873              //   Call between .Ltmp873 and .Ltmp874
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp874-.Lfunc_begin55        // >> Call Site 4 <<
	.uleb128 .Ltmp877-.Ltmp874              //   Call between .Ltmp874 and .Ltmp877
	.uleb128 .Ltmp878-.Lfunc_begin55        //     jumps to .Ltmp878
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp877-.Lfunc_begin55        // >> Call Site 5 <<
	.uleb128 .Lfunc_end160-.Ltmp877         //   Call between .Ltmp877 and .Lfunc_end160
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end55:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZNSt12bad_any_castD0Ev,"axG",@progbits,_ZNSt12bad_any_castD0Ev,comdat
	.weak	_ZNSt12bad_any_castD0Ev         // -- Begin function _ZNSt12bad_any_castD0Ev
	.p2align	2
	.type	_ZNSt12bad_any_castD0Ev,@function
_ZNSt12bad_any_castD0Ev:                // @_ZNSt12bad_any_castD0Ev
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
	bl	_ZNSt8bad_castD2Ev
	mov	x0, x19
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	b	_ZdlPv
.Lfunc_end161:
	.size	_ZNSt12bad_any_castD0Ev, .Lfunc_end161-_ZNSt12bad_any_castD0Ev
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNKSt12bad_any_cast4whatEv,"axG",@progbits,_ZNKSt12bad_any_cast4whatEv,comdat
	.weak	_ZNKSt12bad_any_cast4whatEv     // -- Begin function _ZNKSt12bad_any_cast4whatEv
	.p2align	2
	.type	_ZNKSt12bad_any_cast4whatEv,@function
_ZNKSt12bad_any_cast4whatEv:            // @_ZNKSt12bad_any_cast4whatEv
	.cfi_startproc
// %bb.0:
	adrp	x0, .L.str.41
	add	x0, x0, :lo12:.L.str.41
	ret
.Lfunc_end162:
	.size	_ZNKSt12bad_any_cast4whatEv, .Lfunc_end162-_ZNKSt12bad_any_cast4whatEv
	.cfi_endproc
                                        // -- End function
	.text
	.p2align	2                               // -- Begin function _ZNSt13stop_callbackIZ4mainE3$_0E8_Cb_impl10_S_executeEPNSt10stop_token8_Stop_cbE
	.type	_ZNSt13stop_callbackIZ4mainE3$_0E8_Cb_impl10_S_executeEPNSt10stop_token8_Stop_cbE,@function
_ZNSt13stop_callbackIZ4mainE3$_0E8_Cb_impl10_S_executeEPNSt10stop_token8_Stop_cbE: // @"_ZNSt13stop_callbackIZ4mainE3$_0E8_Cb_impl10_S_executeEPNSt10stop_token8_Stop_cbE"
.Lfunc_begin56:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception56
// %bb.0:
	stp	x29, x30, [sp, #-16]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 16
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_remember_state
.Ltmp879:
	adrp	x0, _ZSt4cout
	add	x0, x0, :lo12:_ZSt4cout
	adrp	x1, .L.str.45
	add	x1, x1, :lo12:.L.str.45
	mov	w2, #8                          // =0x8
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp880:
// %bb.1:
	.cfi_def_cfa wsp, 16
	ldp	x29, x30, [sp], #16             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB163_2:
	.cfi_restore_state
.Ltmp881:
	bl	__clang_call_terminate
.Lfunc_end163:
	.size	_ZNSt13stop_callbackIZ4mainE3$_0E8_Cb_impl10_S_executeEPNSt10stop_token8_Stop_cbE, .Lfunc_end163-_ZNSt13stop_callbackIZ4mainE3$_0E8_Cb_impl10_S_executeEPNSt10stop_token8_Stop_cbE
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table163:
.Lexception56:
	.byte	255                             // @LPStart Encoding = omit
	.byte	156                             // @TType Encoding = indirect pcrel sdata8
	.uleb128 .Lttbase36-.Lttbaseref36
.Lttbaseref36:
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end56-.Lcst_begin56
.Lcst_begin56:
	.uleb128 .Ltmp879-.Lfunc_begin56        // >> Call Site 1 <<
	.uleb128 .Ltmp880-.Ltmp879              //   Call between .Ltmp879 and .Ltmp880
	.uleb128 .Ltmp881-.Lfunc_begin56        //     jumps to .Ltmp881
	.byte	1                               //   On action: 1
.Lcst_end56:
	.byte	1                               // >> Action Record 1 <<
                                        //   Catch TypeInfo 1
	.byte	0                               //   No further actions
	.p2align	2, 0x0
                                        // >> Catch TypeInfos <<
	.xword	0                               // TypeInfo 1
.Lttbase36:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZNSt10stop_token13_Stop_state_t18_M_remove_callbackEPNS_8_Stop_cbE,"axG",@progbits,_ZNSt10stop_token13_Stop_state_t18_M_remove_callbackEPNS_8_Stop_cbE,comdat
	.weak	_ZNSt10stop_token13_Stop_state_t18_M_remove_callbackEPNS_8_Stop_cbE // -- Begin function _ZNSt10stop_token13_Stop_state_t18_M_remove_callbackEPNS_8_Stop_cbE
	.p2align	2
	.type	_ZNSt10stop_token13_Stop_state_t18_M_remove_callbackEPNS_8_Stop_cbE,@function
_ZNSt10stop_token13_Stop_state_t18_M_remove_callbackEPNS_8_Stop_cbE: // @_ZNSt10stop_token13_Stop_state_t18_M_remove_callbackEPNS_8_Stop_cbE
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
	ldr	w21, [x0, #4]
	mov	x19, x0
	mov	x20, x1
	tbz	w21, #1, .LBB164_2
.LBB164_1:                              // =>This Inner Loop Header: Depth=1
	bl	sched_yield
	ldr	w21, [x19, #4]
	tbnz	w21, #1, .LBB164_1
.LBB164_2:                              // =>This Inner Loop Header: Depth=1
	orr	w1, w21, #0x2
	add	x2, x19, #4
	mov	w0, w21
	bl	__aarch64_cas4_acq
	cmp	w0, w21
	b.eq	.LBB164_4
// %bb.3:                               //   in Loop: Header=BB164_2 Depth=1
	mov	w21, w0
	tbnz	w21, #1, .LBB164_1
	b	.LBB164_2
.LBB164_4:
	ldr	x8, [x19, #8]
	cmp	x8, x20
	b.eq	.LBB164_8
// %bb.5:
	ldr	x8, [x20, #8]
	cbz	x8, .LBB164_12
// %bb.6:
	ldr	x9, [x20, #16]
	str	x9, [x8, #16]
	cbz	x9, .LBB164_10
// %bb.7:
	str	x8, [x9, #8]
	b	.LBB164_10
.LBB164_8:
	ldr	x8, [x20, #16]
	str	x8, [x19, #8]
	cbz	x8, .LBB164_10
// %bb.9:
	str	xzr, [x8, #8]
.LBB164_10:
	add	x1, x19, #4
	mov	w0, #-2                         // =0xfffffffe
	bl	__aarch64_ldadd4_rel
.LBB164_11:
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
.LBB164_12:
	.cfi_restore_state
	add	x1, x19, #4
	mov	w0, #-2                         // =0xfffffffe
	bl	__aarch64_ldadd4_rel
	ldr	x19, [x19, #16]
	bl	pthread_self
	cmp	x19, x0
	b.ne	.LBB164_15
// %bb.13:
	ldr	x8, [x20, #24]
	cbz	x8, .LBB164_11
// %bb.14:
	mov	w9, #1                          // =0x1
	strb	w9, [x8]
	b	.LBB164_11
.LBB164_15:
	add	x0, x20, #32
	add	x1, x20, #32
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
	b	_ZSt26__atomic_wait_address_bareIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_EvPKiT_
.Lfunc_end164:
	.size	_ZNSt10stop_token13_Stop_state_t18_M_remove_callbackEPNS_8_Stop_cbE, .Lfunc_end164-_ZNSt10stop_token13_Stop_state_t18_M_remove_callbackEPNS_8_Stop_cbE
	.cfi_endproc
                                        // -- End function
	.section	.text.startup,"ax",@progbits
	.p2align	2                               // -- Begin function _GLOBAL__sub_I_library.cpp
	.type	_GLOBAL__sub_I_library.cpp,@function
_GLOBAL__sub_I_library.cpp:             // @_GLOBAL__sub_I_library.cpp
	.cfi_startproc
// %bb.0:
	adrp	x0, _ZN1DD2Ev
	add	x0, x0, :lo12:_ZN1DD2Ev
	adrp	x1, _ZL2st
	add	x1, x1, :lo12:_ZL2st
	adrp	x2, __dso_handle
	add	x2, x2, :lo12:__dso_handle
	b	__cxa_atexit
.Lfunc_end165:
	.size	_GLOBAL__sub_I_library.cpp, .Lfunc_end165-_GLOBAL__sub_I_library.cpp
	.cfi_endproc
                                        // -- End function
	.text
	.globl	_ZTH2tl                         // -- Begin function _ZTH2tl
	.p2align	2
	.type	_ZTH2tl,@function
_ZTH2tl:                                // @_ZTH2tl
	.cfi_startproc
// %bb.0:
	mrs	x9, TPIDR_EL0
	add	x8, x9, :tprel_hi12:__tls_guard
	add	x8, x8, :tprel_lo12_nc:__tls_guard
	ldrb	w10, [x8]
	cbz	w10, .LBB166_2
// %bb.1:
	ret
.LBB166_2:
	add	x9, x9, :tprel_hi12:tl
	mov	w10, #1                         // =0x1
	adrp	x0, _ZN1DD2Ev
	add	x0, x0, :lo12:_ZN1DD2Ev
	add	x1, x9, :tprel_lo12_nc:tl
	adrp	x2, __dso_handle
	add	x2, x2, :lo12:__dso_handle
	strb	w10, [x8]
	b	__cxa_thread_atexit
.Lfunc_end166:
	.size	_ZTH2tl, .Lfunc_end166-_ZTH2tl
	.cfi_endproc
                                        // -- End function
	.type	.L.str,@object                  // @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"tls"
	.size	.L.str, 4

	.type	tl,@object                      // @tl
	.section	.tdata,"awT",@progbits
	.globl	tl
	.p2align	3, 0x0
tl:
	.xword	.L.str
	.size	tl, 8

	.hidden	__dso_handle
	.type	.L.str.1,@object                // @.str.1
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.1:
	.asciz	"static"
	.size	.L.str.1, 7

	.type	_ZL2st,@object                  // @_ZL2st
	.data
	.p2align	3, 0x0
_ZL2st:
	.xword	.L.str.1
	.size	_ZL2st, 8

	.type	.L.str.3,@object                // @.str.3
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.3:
	.asciz	"\n"
	.size	.L.str.3, 2

	.type	.L.str.4,@object                // @.str.4
.L.str.4:
	.asciz	"kept"
	.size	.L.str.4, 5

	.type	.L.str.5,@object                // @.str.5
.L.str.5:
	.asciz	" "
	.size	.L.str.5, 2

	.type	.L.str.6,@object                // @.str.6
.L.str.6:
	.asciz	"ctx"
	.size	.L.str.6, 4

	.type	.L.str.7,@object                // @.str.7
.L.str.7:
	.asciz	"ran\n"
	.size	.L.str.7, 5

	.type	_ZTSSt12bad_any_cast,@object    // @_ZTSSt12bad_any_cast
	.section	.rodata._ZTSSt12bad_any_cast,"aG",@progbits,_ZTSSt12bad_any_cast,comdat
	.weak	_ZTSSt12bad_any_cast
_ZTSSt12bad_any_cast:
	.asciz	"St12bad_any_cast"
	.size	_ZTSSt12bad_any_cast, 17

	.type	_ZTISt12bad_any_cast,@object    // @_ZTISt12bad_any_cast
	.section	.rodata._ZTISt12bad_any_cast,"aG",@progbits,_ZTISt12bad_any_cast,comdat
	.weak	_ZTISt12bad_any_cast
	.p2align	3, 0x0
_ZTISt12bad_any_cast:
	.xword	_ZTVN10__cxxabiv120__si_class_type_infoE+16
	.xword	_ZTSSt12bad_any_cast
	.xword	_ZTISt8bad_cast
	.size	_ZTISt12bad_any_cast, 24

	.type	.L.str.8,@object                // @.str.8
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.8:
	.asciz	"s"
	.size	.L.str.8, 2

	.type	_ZTSSt18bad_variant_access,@object // @_ZTSSt18bad_variant_access
	.section	.rodata._ZTSSt18bad_variant_access,"aG",@progbits,_ZTSSt18bad_variant_access,comdat
	.weak	_ZTSSt18bad_variant_access
_ZTSSt18bad_variant_access:
	.asciz	"St18bad_variant_access"
	.size	_ZTSSt18bad_variant_access, 23

	.type	_ZTISt18bad_variant_access,@object // @_ZTISt18bad_variant_access
	.section	.rodata._ZTISt18bad_variant_access,"aG",@progbits,_ZTISt18bad_variant_access,comdat
	.weak	_ZTISt18bad_variant_access
	.p2align	3, 0x0
_ZTISt18bad_variant_access:
	.xword	_ZTVN10__cxxabiv120__si_class_type_infoE+16
	.xword	_ZTSSt18bad_variant_access
	.xword	_ZTISt9exception
	.size	_ZTISt18bad_variant_access, 24

	.type	_ZTSSt19bad_optional_access,@object // @_ZTSSt19bad_optional_access
	.section	.rodata._ZTSSt19bad_optional_access,"aG",@progbits,_ZTSSt19bad_optional_access,comdat
	.weak	_ZTSSt19bad_optional_access
_ZTSSt19bad_optional_access:
	.asciz	"St19bad_optional_access"
	.size	_ZTSSt19bad_optional_access, 24

	.type	_ZTISt19bad_optional_access,@object // @_ZTISt19bad_optional_access
	.section	.rodata._ZTISt19bad_optional_access,"aG",@progbits,_ZTISt19bad_optional_access,comdat
	.weak	_ZTISt19bad_optional_access
	.p2align	3, 0x0
_ZTISt19bad_optional_access:
	.xword	_ZTVN10__cxxabiv120__si_class_type_infoE+16
	.xword	_ZTSSt19bad_optional_access
	.xword	_ZTISt9exception
	.size	_ZTISt19bad_optional_access, 24

	.type	.L.str.9,@object                // @.str.9
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.9:
	.asciz	"1101"
	.size	.L.str.9, 5

	.type	.L.str.10,@object               // @.str.10
.L.str.10:
	.asciz	"12x"
	.size	.L.str.10, 4

	.type	.L.str.11,@object               // @.str.11
.L.str.11:
	.asciz	"2.5e3"
	.size	.L.str.11, 6

	.type	.L.str.12,@object               // @.str.12
.L.str.12:
	.asciz	"-99999999999"
	.size	.L.str.12, 13

	.type	.L.str.13,@object               // @.str.13
.L.str.13:
	.asciz	"ff"
	.size	.L.str.13, 3

	.type	.L.str.14,@object               // @.str.14
.L.str.14:
	.asciz	"zz"
	.size	.L.str.14, 3

	.type	.L.str.15,@object               // @.str.15
.L.str.15:
	.asciz	"99999999999"
	.size	.L.str.15, 12

	.type	.L.str.16,@object               // @.str.16
.L.str.16:
	.asciz	"ab"
	.size	.L.str.16, 3

	.type	.L.str.17,@object               // @.str.17
.L.str.17:
	.asciz	"~%s\n"
	.size	.L.str.17, 5

	.type	.L.str.18,@object               // @.str.18
.L.str.18:
	.asciz	"basic_string: construction from null is not valid"
	.size	.L.str.18, 50

	.type	.L.str.19,@object               // @.str.19
.L.str.19:
	.asciz	"basic_string::_M_create"
	.size	.L.str.19, 24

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

	.type	.L.str.20,@object               // @.str.20
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.20:
	.asciz	"default"
	.size	.L.str.20, 8

	.type	_ZTV8counting,@object           // @_ZTV8counting
	.section	.rodata._ZTV8counting,"aG",@progbits,_ZTV8counting,comdat
	.weak	_ZTV8counting
	.p2align	3, 0x0
_ZTV8counting:
	.xword	0
	.xword	_ZTI8counting
	.xword	_ZNSt3pmr15memory_resourceD2Ev
	.xword	_ZN8countingD0Ev
	.xword	_ZN8counting11do_allocateEmm
	.xword	_ZN8counting13do_deallocateEPvmm
	.xword	_ZNK8counting11do_is_equalERKNSt3pmr15memory_resourceE
	.size	_ZTV8counting, 56

	.type	_ZTS8counting,@object           // @_ZTS8counting
	.section	.rodata._ZTS8counting,"aG",@progbits,_ZTS8counting,comdat
	.weak	_ZTS8counting
_ZTS8counting:
	.asciz	"8counting"
	.size	_ZTS8counting, 10

	.type	_ZTI8counting,@object           // @_ZTI8counting
	.section	.rodata._ZTI8counting,"aG",@progbits,_ZTI8counting,comdat
	.weak	_ZTI8counting
	.p2align	3, 0x0
_ZTI8counting:
	.xword	_ZTVN10__cxxabiv120__si_class_type_infoE+16
	.xword	_ZTS8counting
	.xword	_ZTINSt3pmr15memory_resourceE
	.size	_ZTI8counting, 24

	.type	.L.str.21,@object               // @.str.21
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.21:
	.asciz	"vector::_M_realloc_insert"
	.size	.L.str.21, 26

	.type	.L.str.22,@object               // @.str.22
.L.str.22:
	.asciz	"basic_string::_M_replace"
	.size	.L.str.22, 25

	.type	.L.str.23,@object               // @.str.23
.L.str.23:
	.asciz	": "
	.size	.L.str.23, 3

	.type	.L.str.25,@object               // @.str.25
.L.str.25:
	.asciz	"%s: __pos (which is %zu) > this->size() (which is %zu)"
	.size	.L.str.25, 55

	.type	.L.str.27,@object               // @.str.27
.L.str.27:
	.asciz	"std::get: wrong index for variant"
	.size	.L.str.27, 34

	.type	_ZTVSt18bad_variant_access,@object // @_ZTVSt18bad_variant_access
	.section	.rodata._ZTVSt18bad_variant_access,"aG",@progbits,_ZTVSt18bad_variant_access,comdat
	.weak	_ZTVSt18bad_variant_access
	.p2align	3, 0x0
_ZTVSt18bad_variant_access:
	.xword	0
	.xword	_ZTISt18bad_variant_access
	.xword	_ZNSt9exceptionD2Ev
	.xword	_ZNSt18bad_variant_accessD0Ev
	.xword	_ZNKSt18bad_variant_access4whatEv
	.size	_ZTVSt18bad_variant_access, 40

	.type	_ZTVSt19bad_optional_access,@object // @_ZTVSt19bad_optional_access
	.section	.rodata._ZTVSt19bad_optional_access,"aG",@progbits,_ZTVSt19bad_optional_access,comdat
	.weak	_ZTVSt19bad_optional_access
	.p2align	3, 0x0
_ZTVSt19bad_optional_access:
	.xword	0
	.xword	_ZTISt19bad_optional_access
	.xword	_ZNSt9exceptionD2Ev
	.xword	_ZNSt19bad_optional_accessD0Ev
	.xword	_ZNKSt19bad_optional_access4whatEv
	.size	_ZTVSt19bad_optional_access, 40

	.type	.L.str.28,@object               // @.str.28
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.28:
	.asciz	"bad optional access"
	.size	.L.str.28, 20

	.type	.L.str.29,@object               // @.str.29
.L.str.29:
	.asciz	"stoi"
	.size	.L.str.29, 5

	.type	.L.str.30,@object               // @.str.30
.L.str.30:
	.asciz	"stod"
	.size	.L.str.30, 5

	.type	.L.str.31,@object               // @.str.31
.L.str.31:
	.asciz	"stoll"
	.size	.L.str.31, 6

	.type	.L.str.32,@object               // @.str.32
.L.str.32:
	.asciz	"stoul"
	.size	.L.str.32, 6

	.type	.L.str.33,@object               // @.str.33
.L.str.33:
	.asciz	"%f"
	.size	.L.str.33, 3

	.type	.L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits,@object // @__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits
.L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits:
	.asciz	"00010203040506070809101112131415161718192021222324252627282930313233343536373839404142434445464748495051525354555657585960616263646566676869707172737475767778798081828384858687888990919293949596979899"
	.size	.L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits, 201

	.type	.L.str.34,@object               // @.str.34
	.section	.rodata.str4.4,"aMS",@progbits,4
	.p2align	2, 0x0
.L.str.34:
	.word	37                              // 0x25
	.word	100                             // 0x64
	.word	0                               // 0x0
	.size	.L.str.34, 12

	.type	.L.str.35,@object               // @.str.35
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.35:
	.asciz	"vector::_M_range_check: __n (which is %zu) >= this->size() (which is %zu)"
	.size	.L.str.35, 74

	.type	.L.str.36,@object               // @.str.36
.L.str.36:
	.asciz	"vector::reserve"
	.size	.L.str.36, 16

	.type	.L.str.37,@object               // @.str.37
.L.str.37:
	.asciz	"basic_string::substr"
	.size	.L.str.37, 21

	.type	.L.str.38,@object               // @.str.38
.L.str.38:
	.asciz	"basic_string::basic_string"
	.size	.L.str.38, 27

	.type	.L.str.39,@object               // @.str.39
.L.str.39:
	.asciz	"once"
	.size	.L.str.39, 5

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

	.type	_ZTSNSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEE,@object // @"_ZTSNSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEE"
	.section	.rodata,"a",@progbits
_ZTSNSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEE:
	.asciz	"NSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEE"
	.size	_ZTSNSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEE, 141

	.type	_ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEE,@object // @"_ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEE"
	.p2align	3, 0x0
_ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEE:
	.xword	_ZTVN10__cxxabiv117__class_type_infoE+16
	.xword	_ZTSNSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEE
	.size	_ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEE, 16

	.type	.L.str.40,@object               // @.str.40
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.40:
	.asciz	"std::future_error: "
	.size	.L.str.40, 20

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

	.type	_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE,@object // @"_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE"
	.section	.rodata,"a",@progbits
	.p2align	3, 0x0
_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE:
	.xword	0
	.xword	_ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE
	.xword	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EED2Ev
	.xword	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev
	.xword	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv
	.xword	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv
	.xword	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info
	.size	_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE, 56

	.type	_ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE,@object // @"_ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE"
_ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE:
	.asciz	"St23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE"
	.size	_ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE, 149

	.type	_ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE,@object // @"_ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE"
	.p2align	3, 0x0
_ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE:
	.xword	_ZTVN10__cxxabiv120__si_class_type_infoE+16
	.xword	_ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE
	.xword	_ZTISt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE
	.size	_ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE, 24

	.type	_ZTVNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEE,@object // @"_ZTVNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEE"
	.p2align	3, 0x0
_ZTVNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEE:
	.xword	0
	.xword	_ZTINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEE
	.xword	_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiED2Ev
	.xword	_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiED0Ev
	.xword	_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiE17_M_complete_asyncEv
	.xword	_ZNKSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiE21_M_is_deferred_futureEv
	.size	_ZTVNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEE, 48

	.type	_ZTSNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEE,@object // @"_ZTSNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEE"
_ZTSNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEE:
	.asciz	"NSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEE"
	.size	_ZTSNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEE, 86

	.type	_ZTINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEE,@object // @"_ZTINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEE"
	.p2align	3, 0x0
_ZTINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEE:
	.xword	_ZTVN10__cxxabiv120__si_class_type_infoE+16
	.xword	_ZTSNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEE
	.xword	_ZTINSt13__future_base13_State_baseV2E
	.size	_ZTINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEE, 24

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

	.type	_ZTVNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE,@object // @_ZTVNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE
	.section	.rodata._ZTVNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE,"aG",@progbits,_ZTVNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE,comdat
	.weak	_ZTVNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE
	.p2align	3, 0x0
_ZTVNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE:
	.xword	0
	.xword	_ZTINSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE
	.xword	_ZNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE10_M_destroyEv
	.xword	_ZNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev
	.xword	_ZNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED0Ev
	.size	_ZTVNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE, 40

	.type	_ZTSNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE,@object // @_ZTSNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE
	.section	.rodata._ZTSNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE,"aG",@progbits,_ZTSNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE,comdat
	.weak	_ZTSNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE
_ZTSNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE:
	.asciz	"NSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE"
	.size	_ZTSNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE, 82

	.type	_ZTINSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE,@object // @_ZTINSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE
	.section	.rodata._ZTINSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE,"aG",@progbits,_ZTINSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE,comdat
	.weak	_ZTINSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE
	.p2align	3, 0x0
_ZTINSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE:
	.xword	_ZTVN10__cxxabiv120__si_class_type_infoE+16
	.xword	_ZTSNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE
	.xword	_ZTINSt13__future_base12_Result_baseE
	.size	_ZTINSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE, 24

	.type	_ZTSNSt13__future_base13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOS7_EE,@object // @_ZTSNSt13__future_base13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOS7_EE
	.section	.rodata._ZTSNSt13__future_base13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOS7_EE,"aG",@progbits,_ZTSNSt13__future_base13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOS7_EE,comdat
	.weak	_ZTSNSt13__future_base13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOS7_EE
_ZTSNSt13__future_base13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOS7_EE:
	.asciz	"NSt13__future_base13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOS7_EE"
	.size	_ZTSNSt13__future_base13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOS7_EE, 101

	.type	_ZTINSt13__future_base13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOS7_EE,@object // @_ZTINSt13__future_base13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOS7_EE
	.section	.rodata._ZTINSt13__future_base13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOS7_EE,"aG",@progbits,_ZTINSt13__future_base13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOS7_EE,comdat
	.weak	_ZTINSt13__future_base13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOS7_EE
	.p2align	3, 0x0
_ZTINSt13__future_base13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOS7_EE:
	.xword	_ZTVN10__cxxabiv117__class_type_infoE+16
	.xword	_ZTSNSt13__future_base13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOS7_EE
	.size	_ZTINSt13__future_base13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOS7_EE, 16

	.type	_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE,@object // @"_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE"
	.section	.rodata,"a",@progbits
	.p2align	3, 0x0
_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE:
	.xword	0
	.xword	_ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE
	.xword	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EED2Ev
	.xword	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EED0Ev
	.xword	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv
	.xword	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv
	.xword	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info
	.size	_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE, 56

	.type	_ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE,@object // @"_ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE"
_ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE:
	.asciz	"St23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE"
	.size	_ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE, 116

	.type	_ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE,@object // @"_ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE"
	.p2align	3, 0x0
_ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE:
	.xword	_ZTVN10__cxxabiv120__si_class_type_infoE+16
	.xword	_ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE
	.xword	_ZTISt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE
	.size	_ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE, 24

	.type	_ZTVNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEE,@object // @"_ZTVNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEE"
	.p2align	3, 0x0
_ZTVNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEE:
	.xword	0
	.xword	_ZTINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEE
	.xword	_ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEED2Ev
	.xword	_ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEED0Ev
	.xword	_ZNSt13__future_base13_State_baseV217_M_complete_asyncEv
	.xword	_ZNKSt13__future_base13_State_baseV221_M_is_deferred_futureEv
	.xword	_ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOi
	.xword	_ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS_13_State_baseV2EE
	.xword	_ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEE8_M_resetEv
	.size	_ZTVNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEE, 72

	.type	_ZTSNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEE,@object // @"_ZTSNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEE"
_ZTSNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEE:
	.asciz	"NSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEE"
	.size	_ZTSNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEE, 55

	.type	_ZTSNSt13__future_base16_Task_state_baseIFiiEEE,@object // @_ZTSNSt13__future_base16_Task_state_baseIFiiEEE
	.section	.rodata._ZTSNSt13__future_base16_Task_state_baseIFiiEEE,"aG",@progbits,_ZTSNSt13__future_base16_Task_state_baseIFiiEEE,comdat
	.weak	_ZTSNSt13__future_base16_Task_state_baseIFiiEEE
_ZTSNSt13__future_base16_Task_state_baseIFiiEEE:
	.asciz	"NSt13__future_base16_Task_state_baseIFiiEEE"
	.size	_ZTSNSt13__future_base16_Task_state_baseIFiiEEE, 44

	.type	_ZTINSt13__future_base16_Task_state_baseIFiiEEE,@object // @_ZTINSt13__future_base16_Task_state_baseIFiiEEE
	.section	.rodata._ZTINSt13__future_base16_Task_state_baseIFiiEEE,"aG",@progbits,_ZTINSt13__future_base16_Task_state_baseIFiiEEE,comdat
	.weak	_ZTINSt13__future_base16_Task_state_baseIFiiEEE
	.p2align	3, 0x0
_ZTINSt13__future_base16_Task_state_baseIFiiEEE:
	.xword	_ZTVN10__cxxabiv120__si_class_type_infoE+16
	.xword	_ZTSNSt13__future_base16_Task_state_baseIFiiEEE
	.xword	_ZTINSt13__future_base13_State_baseV2E
	.size	_ZTINSt13__future_base16_Task_state_baseIFiiEEE, 24

	.type	_ZTINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEE,@object // @"_ZTINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEE"
	.section	.rodata,"a",@progbits
	.p2align	3, 0x0
_ZTINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEE:
	.xword	_ZTVN10__cxxabiv120__si_class_type_infoE+16
	.xword	_ZTSNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEE
	.xword	_ZTINSt13__future_base16_Task_state_baseIFiiEEE
	.size	_ZTINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEE, 24

	.type	_ZTVNSt13__future_base16_Task_state_baseIFiiEEE,@object // @_ZTVNSt13__future_base16_Task_state_baseIFiiEEE
	.section	.rodata._ZTVNSt13__future_base16_Task_state_baseIFiiEEE,"aG",@progbits,_ZTVNSt13__future_base16_Task_state_baseIFiiEEE,comdat
	.weak	_ZTVNSt13__future_base16_Task_state_baseIFiiEEE
	.p2align	3, 0x0
_ZTVNSt13__future_base16_Task_state_baseIFiiEEE:
	.xword	0
	.xword	_ZTINSt13__future_base16_Task_state_baseIFiiEEE
	.xword	_ZNSt13__future_base16_Task_state_baseIFiiEED2Ev
	.xword	_ZNSt13__future_base16_Task_state_baseIFiiEED0Ev
	.xword	_ZNSt13__future_base13_State_baseV217_M_complete_asyncEv
	.xword	_ZNKSt13__future_base13_State_baseV221_M_is_deferred_futureEv
	.xword	__cxa_pure_virtual
	.xword	__cxa_pure_virtual
	.xword	__cxa_pure_virtual
	.size	_ZTVNSt13__future_base16_Task_state_baseIFiiEEE, 72

	.type	_ZTSNSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEEZNS_11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOiEUlvE_iEE,@object // @"_ZTSNSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEEZNS_11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOiEUlvE_iEE"
	.section	.rodata,"a",@progbits
_ZTSNSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEEZNS_11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOiEUlvE_iEE:
	.asciz	"NSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEEZNS_11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOiEUlvE_iEE"
	.size	_ZTSNSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEEZNS_11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOiEUlvE_iEE, 150

	.type	_ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEEZNS_11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOiEUlvE_iEE,@object // @"_ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEEZNS_11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOiEUlvE_iEE"
	.p2align	3, 0x0
_ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEEZNS_11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOiEUlvE_iEE:
	.xword	_ZTVN10__cxxabiv117__class_type_infoE+16
	.xword	_ZTSNSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEEZNS_11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOiEUlvE_iEE
	.size	_ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEEZNS_11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOiEUlvE_iEE, 16

	.type	_ZTSNSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEEZNS_11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS_13_State_baseV2EEEUlvE_iEE,@object // @"_ZTSNSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEEZNS_11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS_13_State_baseV2EEEUlvE_iEE"
_ZTSNSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEEZNS_11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS_13_State_baseV2EEEUlvE_iEE:
	.asciz	"NSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEEZNS_11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS_13_State_baseV2EEEUlvE_iEE"
	.size	_ZTSNSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEEZNS_11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS_13_State_baseV2EEEUlvE_iEE, 191

	.type	_ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEEZNS_11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS_13_State_baseV2EEEUlvE_iEE,@object // @"_ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEEZNS_11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS_13_State_baseV2EEEUlvE_iEE"
	.p2align	3, 0x0
_ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEEZNS_11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS_13_State_baseV2EEEUlvE_iEE:
	.xword	_ZTVN10__cxxabiv117__class_type_infoE+16
	.xword	_ZTSNSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEEZNS_11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS_13_State_baseV2EEEUlvE_iEE
	.size	_ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEEZNS_11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS_13_State_baseV2EEEUlvE_iEE, 16

	.type	_ZSt19piecewise_construct,@object // @_ZSt19piecewise_construct
	.section	.rodata._ZSt19piecewise_construct,"aG",@progbits,_ZSt19piecewise_construct,comdat
	.weak	_ZSt19piecewise_construct
_ZSt19piecewise_construct:
	.zero	1
	.size	_ZSt19piecewise_construct, 1

	.type	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_5EEEEEE,@object // @"_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_5EEEEEE"
	.section	.rodata,"a",@progbits
	.p2align	3, 0x0
_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_5EEEEEE:
	.xword	0
	.xword	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_5EEEEEE
	.xword	_ZNSt6thread6_StateD2Ev
	.xword	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_5EEEEED0Ev
	.xword	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_5EEEEE6_M_runEv
	.size	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_5EEEEEE, 40

	.type	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_5EEEEEE,@object // @"_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_5EEEEEE"
_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_5EEEEEE:
	.asciz	"NSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_5EEEEEE"
	.size	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_5EEEEEE, 65

	.type	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_5EEEEEE,@object // @"_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_5EEEEEE"
	.p2align	3, 0x0
_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_5EEEEEE:
	.xword	_ZTVN10__cxxabiv120__si_class_type_infoE+16
	.xword	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_5EEEEEE
	.xword	_ZTINSt6thread6_StateE
	.size	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_5EEEEEE, 24

	.type	_ZTVSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE,@object // @_ZTVSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE
	.section	.rodata._ZTVSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE,"aG",@progbits,_ZTVSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE,comdat
	.weak	_ZTVSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE
	.p2align	3, 0x0
_ZTVSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE:
	.xword	0
	.xword	_ZTISt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE
	.xword	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EED2Ev
	.xword	_ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev
	.xword	_ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv
	.xword	_ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv
	.xword	_ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info
	.size	_ZTVSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE, 56

	.type	_ZTSSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE,@object // @_ZTSSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE
	.section	.rodata._ZTSSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE,"aG",@progbits,_ZTSSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE,comdat
	.weak	_ZTSSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE
_ZTSSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE:
	.asciz	"St23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE"
	.size	_ZTSSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE, 65

	.type	_ZTISt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE,@object // @_ZTISt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE
	.section	.rodata._ZTISt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE,"aG",@progbits,_ZTISt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE,comdat
	.weak	_ZTISt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE
	.p2align	3, 0x0
_ZTISt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE:
	.xword	_ZTVN10__cxxabiv120__si_class_type_infoE+16
	.xword	_ZTSSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE
	.xword	_ZTISt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE
	.size	_ZTISt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE, 24

	.type	_ZTSNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE,@object // @_ZTSNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
	.section	.rodata._ZTSNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE,"aG",@progbits,_ZTSNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE,comdat
	.weak	_ZTSNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
_ZTSNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE:
	.asciz	"NSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE"
	.size	_ZTSNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE, 53

	.type	_ZTINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE,@object // @_ZTINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
	.section	.rodata._ZTINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE,"aG",@progbits,_ZTINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE,comdat
	.weak	_ZTINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
	.p2align	3, 0x0
_ZTINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE:
	.xword	_ZTVN10__cxxabiv117__class_type_infoE+16
	.xword	_ZTSNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
	.size	_ZTINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE, 16

	.type	_ZTVSt12bad_any_cast,@object    // @_ZTVSt12bad_any_cast
	.section	.rodata._ZTVSt12bad_any_cast,"aG",@progbits,_ZTVSt12bad_any_cast,comdat
	.weak	_ZTVSt12bad_any_cast
	.p2align	3, 0x0
_ZTVSt12bad_any_cast:
	.xword	0
	.xword	_ZTISt12bad_any_cast
	.xword	_ZNSt8bad_castD2Ev
	.xword	_ZNSt12bad_any_castD0Ev
	.xword	_ZNKSt12bad_any_cast4whatEv
	.size	_ZTVSt12bad_any_cast, 40

	.type	.L.str.41,@object               // @.str.41
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.41:
	.asciz	"bad any_cast"
	.size	.L.str.41, 13

	.type	.L.str.44,@object               // @.str.44
.L.str.44:
	.asciz	"bitset::_M_copy_from_ptr"
	.size	.L.str.44, 25

	.type	.L.str.45,@object               // @.str.45
.L.str.45:
	.asciz	"stopped\n"
	.size	.L.str.45, 9

	.type	__tls_guard,@object             // @__tls_guard
	.section	.tbss,"awT",@nobits
	.p2align	2, 0x0
__tls_guard:
	.byte	0                               // 0x0
	.size	__tls_guard, 1

	.section	.init_array,"aw",@init_array
	.p2align	3, 0x0
	.xword	_GLOBAL__sub_I_library.cpp
	.section	".linker-options","e",@llvm_linker_options
	.data
	.p2align	3, 0x0
.L_ZTISt12bad_any_cast.DW.stub:
	.xword	_ZTISt12bad_any_cast
.L_ZTISt12bad_weak_ptr.DW.stub:
	.xword	_ZTISt12bad_weak_ptr
.L_ZTISt12future_error.DW.stub:
	.xword	_ZTISt12future_error
.L_ZTISt12length_error.DW.stub:
	.xword	_ZTISt12length_error
.L_ZTISt12out_of_range.DW.stub:
	.xword	_ZTISt12out_of_range
.L_ZTISt12system_error.DW.stub:
	.xword	_ZTISt12system_error
.L_ZTISt16invalid_argument.DW.stub:
	.xword	_ZTISt16invalid_argument
.L_ZTISt17bad_function_call.DW.stub:
	.xword	_ZTISt17bad_function_call
.L_ZTISt18bad_variant_access.DW.stub:
	.xword	_ZTISt18bad_variant_access
.L_ZTISt19bad_optional_access.DW.stub:
	.xword	_ZTISt19bad_optional_access
.L_ZTISt9bad_alloc.DW.stub:
	.xword	_ZTISt9bad_alloc
.L_ZTISt9exception.DW.stub:
	.xword	_ZTISt9exception
.L_ZTIi.DW.stub:
	.xword	_ZTIi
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
