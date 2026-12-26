	.text
	.syntax unified
	.eabi_attribute	67, "2.09"	@ Tag_conformance
	.eabi_attribute	6, 10	@ Tag_CPU_arch
	.eabi_attribute	7, 65	@ Tag_CPU_arch_profile
	.eabi_attribute	8, 1	@ Tag_ARM_ISA_use
	.eabi_attribute	9, 2	@ Tag_THUMB_ISA_use
	.eabi_attribute	34, 1	@ Tag_CPU_unaligned_access
	.eabi_attribute	15, 1	@ Tag_ABI_PCS_RW_data
	.eabi_attribute	16, 1	@ Tag_ABI_PCS_RO_data
	.eabi_attribute	17, 2	@ Tag_ABI_PCS_GOT_use
	.eabi_attribute	20, 1	@ Tag_ABI_FP_denormal
	.eabi_attribute	21, 0	@ Tag_ABI_FP_exceptions
	.eabi_attribute	23, 3	@ Tag_ABI_FP_number_model
	.eabi_attribute	24, 1	@ Tag_ABI_align_needed
	.eabi_attribute	25, 1	@ Tag_ABI_align_preserved
	.eabi_attribute	38, 1	@ Tag_ABI_FP_16bit_format
	.eabi_attribute	18, 4	@ Tag_ABI_PCS_wchar_t
	.eabi_attribute	26, 2	@ Tag_ABI_enum_size
	.eabi_attribute	14, 0	@ Tag_ABI_PCS_R9_use
	.file	"library.cpp"
                                        @ Start of file scope inline assembly
	.globl	_ZSt21ios_base_library_initv

                                        @ End of file scope inline assembly
	.section	.text._ZN1DD2Ev,"axG",%progbits,_ZN1DD2Ev,comdat
	.weak	_ZN1DD2Ev                       @ -- Begin function _ZN1DD2Ev
	.p2align	2
	.type	_ZN1DD2Ev,%function
	.code	32                              @ @_ZN1DD2Ev
_ZN1DD2Ev:
	.fnstart
@ %bb.0:
	.save	{r4, lr}
	push	{r4, lr}
	mov	r4, r0
	ldr	r1, [r0]
	ldr	r0, .LCPI0_0
.LPC0_0:
	add	r0, pc, r0
	bl	printf
	mov	r0, r4
	pop	{r4, pc}
	.p2align	2
@ %bb.1:
.LCPI0_0:
	.long	.L.str.17-(.LPC0_0+8)
.Lfunc_end0:
	.size	_ZN1DD2Ev, .Lfunc_end0-_ZN1DD2Ev
	.fnend
                                        @ -- End function
	.text
	.globl	main                            @ -- Begin function main
	.p2align	2
	.type	main,%function
	.code	32                              @ @main
main:
.Lfunc_begin0:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#820
	sub	sp, sp, #820
	.pad	#7168
	sub	sp, sp, #7168
	ldr	r1, .LCPI1_133
	bl	__aeabi_read_tp
	ldrb	r0, [r0, r1]
	cmp	r0, #0
	beq	.LBB1_31
.LBB1_1:
	ldr	r1, .LCPI1_134
	bl	__aeabi_read_tp
	ldr	r4, [r0, r1]
	cmp	r4, #0
	bne	.LBB1_3
@ %bb.2:
	ldr	r0, .LCPI1_135
.LPC1_4:
	ldr	r0, [pc, r0]
	ldr	r1, [r0]
	ldr	r1, [r1, #-12]
	add	r0, r0, r1
	ldr	r1, [r0, #20]
	orr	r1, r1, #1
	bl	_ZNSt9basic_iosIcSt11char_traitsIcEE5clearESt12_Ios_Iostate
	b	.LBB1_4
.LBB1_3:
	mov	r0, r4
	bl	strlen
	mov	r2, r0
	ldr	r0, .LCPI1_136
	mov	r1, r4
.LPC1_5:
	ldr	r0, [pc, r0]
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.LBB1_4:
	ldr	r0, .LCPI1_137
	mov	r2, #1
.LPC1_6:
	ldr	r0, [pc, r0]
	ldr	r1, .LCPI1_138
.LPC1_7:
	add	r1, pc, r1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
	add	lr, sp, #4096
	mov	r0, #0
	add	r1, lr, #1248
	add	lr, sp, #7168
	str	r0, [r1, #2616]
	str	r0, [r1, #2620]
	str	r0, [r1, #2624]
	str	r0, [r1, #2628]
	str	r0, [r1, #2632]
	str	r0, [r1, #2636]
	add	r0, lr, #792
	bl	pthread_mutex_lock
	cmp	r0, #0
	bne	.LBB1_15
@ %bb.5:
	add	lr, sp, #7168
	add	r0, lr, #792
	bl	pthread_mutex_trylock
.Ltmp0:
	clz	r0, r0
	lsr	r1, r0, #5
	ldr	r0, .LCPI1_139
.LPC1_8:
	ldr	r0, [pc, r0]
	bl	_ZNSo9_M_insertIbEERSoT_
.Ltmp1:
@ %bb.6:
	add	lr, sp, #7168
	add	r4, lr, #792
	mov	r0, r4
	bl	pthread_mutex_unlock
	mov	r0, r4
	bl	pthread_mutex_trylock
	mov	r4, r0
.Ltmp3:
	clz	r0, r0
	lsr	r1, r0, #5
	ldr	r0, .LCPI1_140
.LPC1_9:
	ldr	r0, [pc, r0]
	bl	_ZNSo9_M_insertIbEERSoT_
.Ltmp4:
@ %bb.7:
	cmp	r4, #0
	bne	.LBB1_9
@ %bb.8:
	add	lr, sp, #7168
	add	r0, lr, #792
	bl	pthread_mutex_unlock
.LBB1_9:
	add	lr, sp, #4096
	mov	r0, #0
	add	r2, lr, #1248
	mov	r1, #1
	str	r1, [r2, #2604]
	str	r0, [r2, #2592]
	str	r0, [r2, #2596]
	str	r0, [r2, #2600]
	str	r0, [r2, #2608]
	str	r0, [r2, #2612]
	add	r0, sp, #7936
	bl	pthread_mutex_lock
	cmp	r0, #0
	bne	.LBB1_15
@ %bb.10:
	add	r0, sp, #7936
	bl	pthread_mutex_lock
	cmp	r0, #0
	bne	.LBB1_15
@ %bb.11:
	add	r4, sp, #7936
	add	r7, sp, #344
	add	r6, r7, #8
	add	r5, r7, #16
	mov	r0, r4
	bl	pthread_mutex_unlock
	mov	r0, r4
	bl	pthread_mutex_unlock
	add	lr, sp, #4096
	mov	r0, #0
	add	r1, lr, #1248
	add	r4, lr, #3808
	str	r0, [r1, #2560]
	str	r0, [r1, #2564]
	str	r0, [r1, #2568]
	str	r0, [r1, #2572]
	str	r0, [r1, #2576]
	str	r0, [r1, #2580]
	str	r0, [r1, #2584]
	str	r0, [r1, #2588]
.LBB1_12:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	bl	pthread_rwlock_rdlock
	cmp	r0, #11
	beq	.LBB1_12
@ %bb.13:
	cmp	r0, #35
	bne	.LBB1_16
@ %bb.14:
	mov	r0, #35
.LBB1_15:
	bl	_ZSt20__throw_system_errori
.LBB1_16:
	add	lr, sp, #4096
	add	r4, lr, #3808
.LBB1_17:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	bl	pthread_rwlock_rdlock
	cmp	r0, #11
	beq	.LBB1_17
@ %bb.18:
	cmp	r0, #35
	bne	.LBB1_21
@ %bb.19:
.Ltmp6:
	mov	r0, #35
	bl	_ZSt20__throw_system_errori
.Ltmp7:
@ %bb.20:
.LBB1_21:
	add	lr, sp, #4096
	add	r0, lr, #3808
	bl	pthread_rwlock_trywrlock
	subs	r1, r0, #16
	movwne	r1, #1
.Ltmp9:
	ldr	r0, .LCPI1_141
.LPC1_10:
	ldr	r0, [pc, r0]
	bl	_ZNSo9_M_insertIbEERSoT_
.Ltmp10:
@ %bb.22:
	add	lr, sp, #4096
	str	r6, [sp, #12]                   @ 4-byte Spill
	add	r4, lr, #3808
	str	r5, [sp, #16]                   @ 4-byte Spill
	mov	r0, r4
	bl	pthread_rwlock_unlock
	mov	r0, r4
	bl	pthread_rwlock_unlock
	ldr	r0, .LCPI1_142
	mov	r2, #1
.LPC1_11:
	ldr	r0, [pc, r0]
	ldr	r1, .LCPI1_143
.LPC1_12:
	add	r1, pc, r1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
	add	lr, sp, #4096
	mov	r9, #0
	add	r0, lr, #1248
	str	r9, [r0, #2556]
	str	r9, [r0, #4]
	ldr	r0, .LCPI1_144
.LPC1_0:
	ldr	r1, [pc, r0]
	bl	__aeabi_read_tp
	add	r6, r0, r1
	ldr	r1, .LCPI1_145
	ldr	r11, .LCPI1_146
	add	lr, sp, #5120
	ldr	r5, .LCPI1_147
	add	r10, lr, #228
.LPC1_1:
	ldr	r1, [pc, r1]
	add	lr, sp, #7168
.LPC1_13:
	add	r11, pc, r11
	add	r4, lr, #732
.LPC1_14:
	ldr	r5, [pc, r5]
	add	r8, r0, r1
.LBB1_23:                               @ =>This Inner Loop Header: Depth=1
	add	r0, sp, #2848
	str	r10, [sp, #2848]
	str	r0, [sp, #344]
	str	r7, [r8]
	str	r11, [r6]
.Ltmp12:
	mov	r0, r4
	mov	r1, r5
	bl	pthread_once
.Ltmp13:
@ %bb.24:                               @   in Loop: Header=BB1_23 Depth=1
	cmp	r0, #0
	bne	.LBB1_29
@ %bb.25:                               @   in Loop: Header=BB1_23 Depth=1
	add	lr, sp, #4096
	str	r9, [r8]
	add	r2, lr, #1248
	str	r9, [r6]
	ldr	r0, [r2, #4]
	cmp	r0, #2
	add	r1, r0, #1
	str	r1, [r2, #4]
	blt	.LBB1_23
@ %bb.26:
	add	r0, lr, #1248
	mov	r4, #0
	str	r4, [r0, #4]
	add	r0, sp, #2848
	str	r0, [sp, #344]
	str	r7, [r8]
	ldr	r0, .LCPI1_148
.LPC1_15:
	add	r0, pc, r0
	str	r0, [r6]
.Ltmp18:
	ldr	r1, .LCPI1_149
	add	lr, sp, #5120
	add	r0, lr, #228
.LPC1_16:
	ldr	r1, [pc, r1]
	bl	pthread_once
.Ltmp19:
@ %bb.27:
	cmp	r0, #0
	bne	.LBB1_32
@ %bb.28:
	mov	r0, #0
	str	r0, [r8]
	str	r0, [r6]
	b	.LBB1_38
.LBB1_29:
.Ltmp15:
	bl	_ZSt20__throw_system_errori
.Ltmp16:
@ %bb.30:
.LBB1_31:
	mov	r2, #1
	bl	__aeabi_read_tp
	strb	r2, [r0, r1]
	ldr	r1, .LCPI1_134
	add	r1, r0, r1
	ldr	r0, .LCPI1_150
	ldr	r2, .LCPI1_151
.LPC1_2:
	add	r0, pc, r0
.LPC1_3:
	add	r2, pc, r2
	bl	__cxa_thread_atexit
	b	.LBB1_1
.LBB1_32:
.Ltmp20:
	bl	_ZSt20__throw_system_errori
.Ltmp21:
@ %bb.33:
.LBB1_34:
.Ltmp22:
	cmp	r1, #1
	str	r4, [r8]
	str	r4, [r6]
	bne	.LBB1_613
@ %bb.35:
	bl	__cxa_begin_catch
	ldr	r1, [r0]
.Ltmp23:
	ldr	r0, .LCPI1_152
.LPC1_17:
	ldr	r0, [pc, r0]
	bl	_ZNSolsEi
.Ltmp24:
@ %bb.36:
.Ltmp25:
	ldr	r1, .LCPI1_153
	mov	r2, #1
.LPC1_18:
	add	r1, pc, r1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp26:
@ %bb.37:
	bl	__cxa_end_catch
.LBB1_38:
	add	lr, sp, #7168
	mov	r0, #21
	add	r4, lr, #724
	add	r1, sp, #344
	str	r0, [sp, #344]
	mov	r0, r4
	bl	_ZSt5asyncIZ4mainE3$_3JiEESt6futureINSt15__invoke_resultINSt5decayIT_E4typeEJDpNS3_IT0_E4typeEEE4typeEESt6launchOS4_DpOS7_
.Ltmp28:
	mov	r0, r4
	bl	_ZNSt6futureIiE3getEv
	mov	r1, r0
.Ltmp29:
@ %bb.39:
.Ltmp30:
	ldr	r0, .LCPI1_154
.LPC1_19:
	ldr	r0, [pc, r0]
	bl	_ZNSolsEi
.Ltmp31:
@ %bb.40:
.Ltmp32:
	ldr	r1, .LCPI1_155
	mov	r2, #1
.LPC1_20:
	add	r1, pc, r1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp33:
@ %bb.41:
.Ltmp35:
	add	lr, sp, #7168
	add	r0, lr, #712
	bl	_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEC2Ev
.Ltmp36:
@ %bb.42:
.Ltmp38:
	add	lr, sp, #7168
	add	r0, sp, #7872
	add	r1, lr, #712
	bl	_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE10get_futureEv
.Ltmp39:
@ %bb.43:
.Ltmp41:
	ldr	r1, .LCPI1_156
	add	lr, sp, #5120
	add	r0, sp, #344
	add	r2, lr, #228
.LPC1_21:
	add	r1, pc, r1
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_
.Ltmp42:
@ %bb.44:
.Ltmp44:
	add	lr, sp, #7168
	add	r4, sp, #344
	add	r0, lr, #712
	mov	r1, r4
	bl	_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE9set_valueEOS5_
.Ltmp45:
@ %bb.45:
	ldr	r0, [sp, #344]
	add	r1, r4, #8
	cmp	r0, r1
	beq	.LBB1_47
@ %bb.46:
	bl	_ZdlPv
.LBB1_47:
.Ltmp47:
	add	r4, sp, #344
	add	r1, sp, #7872
	mov	r0, r4
	bl	_ZNSt6futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE3getEv
.Ltmp48:
@ %bb.48:
	ldr	r1, [sp, #344]
	ldr	r2, [sp, #348]
.Ltmp50:
	ldr	r0, .LCPI1_157
.LPC1_22:
	ldr	r0, [pc, r0]
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp51:
@ %bb.49:
.Ltmp52:
	ldr	r1, .LCPI1_158
	mov	r2, #1
.LPC1_23:
	add	r1, pc, r1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp53:
@ %bb.50:
	ldr	r0, [sp, #344]
	add	r1, r4, #8
	cmp	r0, r1
	beq	.LBB1_52
@ %bb.51:
	bl	_ZdlPv
.LBB1_52:
.Ltmp55:
	add	r0, sp, #344
	bl	_ZNSt7promiseIiEC2Ev
.Ltmp56:
@ %bb.53:
.Ltmp58:
	add	r0, sp, #2848
	add	r1, sp, #344
	bl	_ZNSt7promiseIiE10get_futureEv
.Ltmp59:
@ %bb.54:
	add	r2, sp, #344
	mov	r3, #0
	add	lr, sp, #4096
	ldm	r2, {r0, r1, r2}
	str	r3, [sp, #344]
	str	r3, [sp, #348]
	str	r3, [sp, #352]
	add	r3, lr, #1248
	add	lr, sp, #5120
	stmib	r3, {r0, r1, r2}
	add	r0, lr, #228
	bl	_ZNSt7promiseIiED2Ev
.Ltmp61:
	add	r0, sp, #2848
	bl	_ZNSt6futureIiE3getEv
.Ltmp62:
@ %bb.55:
	add	r0, sp, #2848
	bl	_ZNSt14__basic_futureIiED2Ev
	add	r0, sp, #344
	bl	_ZNSt7promiseIiED2Ev
.LBB1_56:
.Ltmp78:
	add	lr, sp, #7168
	add	r0, lr, #696
	bl	_ZStL19__create_task_stateIFiiEZ4mainE3$_4SaIiEESt10shared_ptrINSt13__future_base16_Task_state_baseIT_EEEOT0_RKT1_
.Ltmp79:
@ %bb.57:
.Ltmp81:
	add	lr, sp, #4096
	add	r0, lr, #3760
	add	lr, sp, #7168
	add	r1, lr, #696
	bl	_ZNSt13packaged_taskIFiiEE10get_futureEv
.Ltmp82:
@ %bb.58:
	mov	r0, #4
	add	lr, sp, #4096
	str	r0, [sp, #344]
	add	r0, lr, #1248
	ldr	r0, [r0, #2520]
	cmp	r0, #0
	bne	.LBB1_67
@ %bb.59:
.Ltmp572:
	mov	r0, #3
	bl	_ZSt20__throw_future_errori
.Ltmp573:
@ %bb.60:
	.p2align	2
@ %bb.61:
.LCPI1_133:
	.long	__tls_guard(TPOFF)
	.p2align	2
@ %bb.62:
.LCPI1_134:
	.long	tl(TPOFF)
	.p2align	2
@ %bb.63:
.LCPI1_135:
.Ltmp886:
	.long	_ZSt4cout(GOT_PREL)-((.LPC1_4+8)-.Ltmp886)
	.p2align	2
@ %bb.64:
.LCPI1_136:
.Ltmp887:
	.long	_ZSt4cout(GOT_PREL)-((.LPC1_5+8)-.Ltmp887)
	.p2align	2
@ %bb.65:
.LCPI1_137:
.Ltmp888:
	.long	_ZSt4cout(GOT_PREL)-((.LPC1_6+8)-.Ltmp888)
	.p2align	2
@ %bb.66:
.LCPI1_138:
	.long	.L.str.3-(.LPC1_7+8)
	.p2align	2
.LBB1_67:
	ldr	r1, [r0]
	ldr	r2, [r1, #16]
.Ltmp84:
	add	r1, sp, #344
	blx	r2
.Ltmp85:
@ %bb.68:
.Ltmp86:
	add	lr, sp, #4096
	add	r0, lr, #3760
	bl	_ZNSt6futureIiE3getEv
	mov	r1, r0
.Ltmp87:
@ %bb.69:
.Ltmp88:
	ldr	r0, .LCPI1_159
.LPC1_27:
	ldr	r0, [pc, r0]
	bl	_ZNSolsEi
.Ltmp89:
@ %bb.70:
.Ltmp90:
	ldr	r1, .LCPI1_160
	mov	r2, #1
	mov	r4, #1
.LPC1_28:
	add	r1, pc, r1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp91:
@ %bb.71:
	add	lr, sp, #4096
	add	r0, lr, #1248
	add	lr, sp, #7168
	str	r4, [r0, #2508]
	add	r4, lr, #684
	mov	r0, r4
	mov	r1, r4
	bl	_ZSt26__atomic_wait_address_bareIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_EvPKiT_
	mov	r0, r4
	bl	_ZNSt18__atomic_semaphore14_M_try_acquireEv
	mov	r1, r0
.Ltmp92:
	ldr	r0, .LCPI1_161
.LPC1_29:
	ldr	r0, [pc, r0]
	bl	_ZNSo9_M_insertIbEERSoT_
.Ltmp93:
@ %bb.72:
.Ltmp94:
	ldr	r1, .LCPI1_162
	mov	r2, #1
	mov	r4, #1
.LPC1_30:
	add	r1, pc, r1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp95:
@ %bb.73:
	add	lr, sp, #4096
	add	r0, lr, #1248
	add	lr, sp, #7168
	str	r4, [r0, #2504]
	add	r0, lr, #680
	dmb	ish
.LBB1_74:                               @ =>This Inner Loop Header: Depth=1
	ldrex	r1, [r0]
	sub	r2, r1, #1
	strex	r3, r2, [r0]
	cmp	r3, #0
	bne	.LBB1_74
@ %bb.75:
	cmp	r1, #1
	bne	.LBB1_77
@ %bb.76:
	add	lr, sp, #7168
	mov	r1, #1
	add	r0, lr, #680
	bl	_ZSt23__atomic_notify_addressIiEvPKT_b
.LBB1_77:
	add	lr, sp, #7168
	add	r0, lr, #680
	mov	r1, r0
	bl	_ZSt21__atomic_wait_addressIiZNKSt5latch4waitEvEUlvE_EvPKT_T0_
.Ltmp97:
	add	lr, sp, #5120
	add	r0, lr, #228
	bl	_ZNSt13random_deviceC2Ev
.Ltmp98:
@ %bb.78:
.Ltmp100:
	add	lr, sp, #5120
	add	r0, lr, #228
	bl	_ZNSt13random_device9_M_getvalEv
.Ltmp101:
@ %bb.79:
.Ltmp102:
	add	lr, sp, #5120
	mov	r4, r0
	add	r0, lr, #228
	bl	_ZNSt13random_device9_M_getvalEv
.Ltmp103:
@ %bb.80:
	mov	r1, #1
	cmp	r4, r0
	bne	.LBB1_84
@ %bb.81:
.Ltmp104:
	add	lr, sp, #5120
	add	r0, lr, #228
	bl	_ZNSt13random_device9_M_getvalEv
.Ltmp105:
@ %bb.82:
.Ltmp106:
	add	lr, sp, #5120
	mov	r4, r0
	add	r0, lr, #228
	bl	_ZNSt13random_device9_M_getvalEv
.Ltmp107:
@ %bb.83:
	subs	r1, r4, r0
	movwne	r1, #1
.LBB1_84:
.Ltmp108:
	ldr	r0, .LCPI1_163
.LPC1_31:
	ldr	r0, [pc, r0]
	bl	_ZNSo9_M_insertIbEERSoT_
.Ltmp109:
@ %bb.85:
	add	lr, sp, #5120
	mov	r4, r0
	add	r0, lr, #228
	bl	_ZNKSt13random_device13_M_getentropyEv
	mov	r2, r0
.Ltmp110:
	mov	r0, r4
	mov	r3, r1
	bl	_ZNSo9_M_insertIdEERSoT_
.Ltmp111:
@ %bb.86:
.Ltmp112:
	ldr	r1, .LCPI1_164
	mov	r2, #1
	mov	r4, #1
.LPC1_32:
	add	r1, pc, r1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp113:
@ %bb.87:
	movw	r1, #35173
	mov	r0, #42
	movt	r1, #27655
	str	r0, [sp, #2848]
.LBB1_88:                               @ =>This Inner Loop Header: Depth=1
	eor	r0, r0, r0, lsr #30
	add	r2, sp, #2848
	mla	r0, r0, r1, r4
	str	r0, [r2, r4, lsl #2]
	add	r4, r4, #1
	cmp	r4, #624
	bne	.LBB1_88
@ %bb.89:
	add	lr, sp, #4096
	mov	r0, #624
	add	r1, lr, #1248
	str	r0, [r1]
.Ltmp115:
	add	r0, sp, #2848
	bl	_ZNSt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EEclEv
	mov	r1, r0
.Ltmp116:
@ %bb.90:
.Ltmp117:
	ldr	r0, .LCPI1_165
.LPC1_33:
	ldr	r0, [pc, r0]
	bl	_ZNSo9_M_insertImEERSoT_
.Ltmp118:
@ %bb.91:
.Ltmp119:
	ldr	r1, .LCPI1_166
	mov	r2, #1
	mov	r5, r0
	mov	r4, #1
.LPC1_34:
	add	r1, pc, r1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp120:
@ %bb.92:
	mov	r0, #6
	str	r4, [sp, #200]
	str	r0, [sp, #204]
.Ltmp122:
	add	r8, sp, #200
	add	r1, sp, #2848
	mov	r0, r8
	bl	_ZNSt24uniform_int_distributionIiEclISt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EEEEiRT_
	mov	r1, r0
.Ltmp123:
@ %bb.93:
.Ltmp124:
	mov	r0, r5
	bl	_ZNSolsEi
.Ltmp125:
@ %bb.94:
.Ltmp126:
	ldr	r1, .LCPI1_167
	mov	r2, #1
	mov	r6, r0
.LPC1_35:
	add	r1, pc, r1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp127:
@ %bb.95:
	ldr	r2, [sp, #12]                   @ 4-byte Reload
	movw	r1, #0
	mov	r0, #0
	movt	r1, #16368
	str	r0, [sp, #348]
	strd	r0, r1, [r2]
	ldr	r1, [sp, #16]                   @ 4-byte Reload
	str	r0, [sp, #344]
	strb	r0, [sp, #368]
	str	r0, [r1]
	str	r0, [r1, #4]
.Ltmp129:
	add	r5, sp, #344
	add	r1, sp, #2848
	mov	r0, r5
	mov	r2, r5
	bl	_ZNSt19normal_distributionIdEclISt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EEEEdRT_RKNS0_10param_typeE
.Ltmp130:
@ %bb.96:
.Ltmp131:
	mov	r2, r0
	mov	r0, r6
	mov	r3, r1
	bl	_ZNSo9_M_insertIdEERSoT_
.Ltmp132:
@ %bb.97:
.Ltmp133:
	ldr	r1, .LCPI1_168
	mov	r2, #1
	mov	r6, r0
.LPC1_36:
	add	r1, pc, r1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp134:
@ %bb.98:
.Ltmp136:
	add	r0, sp, #2848
	bl	_ZSt18generate_canonicalIdLj53ESt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EEET_RT1_
.Ltmp137:
@ %bb.99:
	mov	r2, #0
	mov	r3, #0
	bl	__aeabi_dadd
	mov	r2, r0
.Ltmp138:
	mov	r0, r6
	mov	r3, r1
	bl	_ZNSo9_M_insertIdEERSoT_
.Ltmp139:
@ %bb.100:
.Ltmp140:
	ldr	r1, .LCPI1_169
	mov	r2, #1
	mov	r6, #1
.LPC1_37:
	add	r1, pc, r1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp141:
@ %bb.101:
	movw	r1, #32557
	movw	r2, #62509
	add	r0, r5, #8
	mov	r7, #0
	movt	r1, #19605
	movt	r2, #22609
	mov	r3, #1
	str	r7, [sp, #348]
	str	r6, [sp, #344]
.LBB1_102:                              @ =>This Inner Loop Header: Depth=1
	eor	r5, r6, r7, lsr #30
	mul	r7, r7, r1
	umull	r6, r4, r5, r1
	mla	r5, r5, r2, r4
	adds	r6, r6, r3
	add	r3, r3, #1
	adc	r7, r5, r7
	cmp	r3, #312
	strd	r6, r7, [r0]
	add	r0, r0, #8
	bne	.LBB1_102
@ %bb.103:
	mov	r0, #312
	str	r0, [sp, #2840]
.Ltmp143:
	add	r0, sp, #344
	bl	_ZNSt23mersenne_twister_engineIyLj64ELj312ELj156ELj31ELy13043109905998158313ELj29ELy6148914691236517205ELj17ELy8202884508482404352ELj37ELy18444473444759240704ELj43ELy6364136223846793005EEclEv
.Ltmp144:
@ %bb.104:
.Ltmp145:
	mov	r2, r0
	ldr	r0, .LCPI1_170
	mov	r3, r1
.LPC1_38:
	ldr	r0, [pc, r0]
	bl	_ZNSo9_M_insertIyEERSoT_
.Ltmp146:
@ %bb.105:
.Ltmp147:
	ldr	r1, .LCPI1_171
	mov	r2, #1
.LPC1_39:
	add	r1, pc, r1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp148:
@ %bb.106:
	mov	r0, #0
	add	r3, sp, #208
	str	r0, [sp, #340]
	add	r2, sp, #328
	str	r0, [sp, #336]
	add	r5, sp, #296
	str	r0, [sp, #332]
	add	r4, sp, #272
	ldr	r1, .LCPI1_172
	movw	r6, #999
	str	r0, [sp, #228]
.LPC1_40:
	add	r1, pc, r1
	str	r0, [sp, #220]
	add	r1, r1, #8
	str	r1, [sp, #328]
	mov	r1, #64
	stm	r3, {r0, r1, r2}
	str	r1, [sp, #224]
	str	r0, [sp, #204]
	ldr	r1, .LCPI1_173
.LPC1_41:
	ldr	r1, [pc, r1]
	str	r0, [sp, #308]
	add	r1, r1, #8
	str	r1, [sp, #200]
	str	r0, [sp, #304]
	str	r0, [sp, #300]
	str	r8, [sp, #296]
	str	r0, [sp, #272]
.LBB1_107:                              @ =>This Inner Loop Header: Depth=1
.Ltmp150:
	mov	r0, r5
	mov	r1, r4
	bl	_ZNSt6vectorIiNSt3pmr21polymorphic_allocatorIiEEE9push_backERKi
.Ltmp151:
@ %bb.108:                              @   in Loop: Header=BB1_107 Depth=1
	ldr	r0, [sp, #272]
	cmp	r0, r6
	add	r1, r0, #1
	str	r1, [sp, #272]
	blt	.LBB1_107
@ %bb.109:
	mov	r1, #0
	ldr	r0, [sp, #300]
	ldr	r2, [sp, #304]
	cmp	r0, r2
	beq	.LBB1_111
.LBB1_110:                              @ =>This Inner Loop Header: Depth=1
	ldr	r3, [r0], #4
	add	r1, r3, r1
	cmp	r0, r2
	bne	.LBB1_110
.LBB1_111:
.Ltmp153:
	ldr	r0, .LCPI1_174
.LPC1_42:
	ldr	r0, [pc, r0]
	bl	_ZNSolsEi
.Ltmp154:
@ %bb.112:
.Ltmp155:
	ldr	r1, .LCPI1_175
	mov	r2, #1
.LPC1_43:
	add	r1, pc, r1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp156:
@ %bb.113:
	add	r0, sp, #296
	bl	_ZNSt6vectorIiNSt3pmr21polymorphic_allocatorIiEEED2Ev
	add	r0, sp, #200
	bl	_ZNSt3pmr25monotonic_buffer_resourceD1Ev
	ldr	r0, [sp, #332]
	ldr	r1, [sp, #336]
.Ltmp158:
	sub	r1, r0, r1
	ldr	r0, .LCPI1_176
.LPC1_44:
	ldr	r0, [pc, r0]
	bl	_ZNSolsEi
.Ltmp159:
@ %bb.114:
.Ltmp160:
	ldr	r1, .LCPI1_177
	mov	r2, #1
	mov	r5, r0
.LPC1_45:
	add	r1, pc, r1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp161:
@ %bb.115:
	ldr	r1, [sp, #340]
.Ltmp162:
	mov	r0, r5
	bl	_ZNSo9_M_insertImEERSoT_
.Ltmp163:
@ %bb.116:
.Ltmp164:
	ldr	r1, .LCPI1_178
	mov	r2, #1
.LPC1_46:
	add	r1, pc, r1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp165:
@ %bb.117:
	mov	r6, #0
	str	r6, [sp, #300]
	str	r6, [sp, #296]
.Ltmp166:
	add	r5, sp, #296
	add	r0, sp, #200
	add	r2, sp, #328
	mov	r1, r5
	bl	_ZNSt3pmr28unsynchronized_pool_resourceC2ERKNS_12pool_optionsEPNS_15memory_resourceE
.Ltmp167:
@ %bb.118:
	add	r7, r4, #8
	add	r8, sp, #48
	add	r9, sp, #76
	movw	r11, #1439
	movw	r10, #501
	add	r1, r5, #8
	str	r6, [sp, #320]
	str	r1, [sp, #316]
	str	r1, [sp, #312]
	str	r6, [sp, #308]
	str	r6, [sp, #304]
	str	r0, [sp, #296]
.LBB1_119:                              @ =>This Inner Loop Header: Depth=1
	uxth	r0, r6
	movw	r1, #34953
	mul	r0, r0, r1
	lsr	r1, r0, #21
	lsl	r1, r1, #4
	sub	r0, r1, r0, lsr #21
	sub	r0, r6, r0, lsl #2
	uxth	r1, r0
.Ltmp169:
	mov	r0, r4
	mov	r2, #120
	mov	r3, r8
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEjcRKS3_
.Ltmp170:
@ %bb.120:                              @   in Loop: Header=BB1_119 Depth=1
	rsb	r0, r6, r6, lsl #3
	uxth	r1, r0
	mul	r1, r1, r11
	sub	r2, r0, r1, lsr #16
	uxth	r2, r2
	lsr	r2, r2, #1
	add	r1, r2, r1, lsr #16
	lsr	r1, r1, #8
	mls	r0, r1, r10, r0
	uxth	r0, r0
	str	r0, [sp, #76]
.Ltmp172:
	mov	r0, r5
	mov	r1, r9
	bl	_ZNSt3mapIiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEESt4lessIiENS5_ISt4pairIKiS7_EEEEixEOi
.Ltmp173:
@ %bb.121:                              @   in Loop: Header=BB1_119 Depth=1
	ldr	r1, [sp, #276]
	ldr	r2, [r0, #8]
	ldr	r3, [sp, #272]
.Ltmp174:
	str	r1, [sp]
	mov	r1, #0
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEE10_M_replaceEjjPKcj
.Ltmp175:
@ %bb.122:                              @   in Loop: Header=BB1_119 Depth=1
	ldr	r0, [sp, #272]
	cmp	r0, r7
	beq	.LBB1_124
@ %bb.123:                              @   in Loop: Header=BB1_119 Depth=1
	bl	_ZdlPv
.LBB1_124:                              @   in Loop: Header=BB1_119 Depth=1
	add	r6, r6, #1
	cmp	r6, #500
	bne	.LBB1_119
@ %bb.125:
	add	r4, sp, #296
	add	r5, sp, #272
	mov	r0, #0
	str	r0, [sp, #272]
.LBB1_126:                              @ =>This Inner Loop Header: Depth=1
.Ltmp177:
	mov	r0, r4
	mov	r1, r5
	bl	_ZNSt3mapIiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEESt4lessIiENS5_ISt4pairIKiS7_EEEE5eraseERSB_
.Ltmp178:
@ %bb.127:                              @   in Loop: Header=BB1_126 Depth=1
	ldr	r0, [sp, #272]
	cmp	r0, #249
	add	r1, r0, #1
	str	r1, [sp, #272]
	blt	.LBB1_126
@ %bb.128:
	ldr	r1, [sp, #320]
.Ltmp180:
	ldr	r0, .LCPI1_179
.LPC1_47:
	ldr	r0, [pc, r0]
	bl	_ZNSo9_M_insertImEERSoT_
.Ltmp181:
@ %bb.129:
	mov	r4, r0
	mov	r0, #300
	str	r0, [sp, #272]
.Ltmp183:
	add	r0, sp, #296
	add	r1, sp, #272
	bl	_ZNSt3mapIiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEESt4lessIiENS5_ISt4pairIKiS7_EEEEixEOi
.Ltmp184:
@ %bb.130:
	ldr	r1, [r0, #8]
.Ltmp185:
	mov	r0, r4
	bl	_ZNSo9_M_insertImEERSoT_
.Ltmp186:
@ %bb.131:
.Ltmp187:
	ldr	r1, .LCPI1_180
	mov	r2, #1
.LPC1_48:
	add	r1, pc, r1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp188:
@ %bb.132:
	ldr	r0, [sp, #200]
	ldr	r3, [r0, #8]
.Ltmp190:
	add	r0, sp, #200
	mov	r1, #131072
	mov	r2, #8
	blx	r3
	mov	r1, r0
.Ltmp191:
@ %bb.133:
	ldr	r0, [sp, #200]
	ldr	r7, [r0, #12]
.Ltmp192:
	add	r0, sp, #200
	mov	r2, #131072
	mov	r3, #8
	blx	r7
.Ltmp193:
@ %bb.134:
	ldr	r0, [sp, #200]
	ldr	r3, [r0, #8]
.Ltmp195:
	add	r0, sp, #200
	mov	r1, #96
	mov	r2, #32
	blx	r3
.Ltmp196:
@ %bb.135:
.Ltmp197:
	ldr	r0, .LCPI1_181
	mov	r1, #0
.LPC1_49:
	ldr	r0, [pc, r0]
	bl	_ZNSo9_M_insertImEERSoT_
.Ltmp198:
@ %bb.136:
.Ltmp199:
	ldr	r1, .LCPI1_182
	mov	r2, #1
.LPC1_50:
	add	r1, pc, r1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp200:
@ %bb.137:
	add	r0, sp, #296
	bl	_ZNSt3mapIiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEESt4lessIiENS5_ISt4pairIKiS7_EEEED2Ev
	add	r0, sp, #200
	bl	_ZNSt3pmr28unsynchronized_pool_resourceD1Ev
	ldr	r1, [sp, #340]
.Ltmp202:
	ldr	r0, .LCPI1_183
.LPC1_51:
	ldr	r0, [pc, r0]
	bl	_ZNSo9_M_insertImEERSoT_
.Ltmp203:
@ %bb.138:
.Ltmp204:
	ldr	r1, .LCPI1_184
	mov	r2, #1
.LPC1_52:
	add	r1, pc, r1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp205:
@ %bb.139:
	mov	r0, #600
	str	r0, [sp, #300]
	mov	r0, #10
	str	r0, [sp, #296]
.Ltmp206:
	add	r5, sp, #200
	add	r4, sp, #296
	add	r2, sp, #328
	mov	r0, r5
	mov	r1, r4
	bl	_ZNSt3pmr26synchronized_pool_resourceC1ERKNS_12pool_optionsEPNS_15memory_resourceE
.Ltmp207:
@ %bb.140:
	ldr	r1, [sp, #208]
.Ltmp209:
	ldr	r0, .LCPI1_185
.LPC1_53:
	ldr	r0, [pc, r0]
	bl	_ZNSo9_M_insertImEERSoT_
.Ltmp210:
@ %bb.141:
.Ltmp211:
	ldr	r1, .LCPI1_186
	mov	r2, #1
	mov	r6, r0
.LPC1_54:
	add	r1, pc, r1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp212:
@ %bb.142:
	add	r0, r5, #4
	ldr	r1, [r0]
.Ltmp214:
	mov	r0, r6
	bl	_ZNSo9_M_insertImEERSoT_
.Ltmp215:
@ %bb.143:
.Ltmp216:
	ldr	r1, .LCPI1_187
	mov	r2, #1
.LPC1_55:
	add	r1, pc, r1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp217:
@ %bb.144:
	str	r5, [sp, #296]
	add	r5, r4, #4
	add	r6, sp, #272
	mov	r0, #0
	str	r0, [sp, #308]
	str	r5, [sp, #304]
	str	r5, [sp, #300]
	str	r0, [sp, #272]
.LBB1_145:                              @ =>This Inner Loop Header: Depth=1
.Ltmp219:
	mov	r0, r4
	mov	r1, r6
	bl	_ZNSt7__cxx114listIiNSt3pmr21polymorphic_allocatorIiEEE9push_backERKi
.Ltmp220:
@ %bb.146:                              @   in Loop: Header=BB1_145 Depth=1
	ldr	r0, [sp, #272]
	cmp	r0, #99
	add	r1, r0, #1
	str	r1, [sp, #272]
	blt	.LBB1_145
@ %bb.147:
	mov	r0, r5
	bl	_ZNSt8__detail15_List_node_base10_M_reverseEv
.Ltmp222:
	add	r0, sp, #296
	bl	_ZNSt7__cxx114listIiNSt3pmr21polymorphic_allocatorIiEEE4sortEv
.Ltmp223:
@ %bb.148:
	ldr	r0, [sp, #300]
	ldr	r1, [r0, #8]
.Ltmp224:
	ldr	r0, .LCPI1_188
.LPC1_56:
	ldr	r0, [pc, r0]
	bl	_ZNSolsEi
.Ltmp225:
@ %bb.149:
	ldr	r1, [sp, #304]
	ldr	r1, [r1, #8]
.Ltmp226:
	bl	_ZNSolsEi
.Ltmp227:
@ %bb.150:
.Ltmp228:
	ldr	r1, .LCPI1_189
	mov	r2, #1
.LPC1_57:
	add	r1, pc, r1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp229:
@ %bb.151:
	add	r0, sp, #296
	bl	_ZNSt7__cxx1110_List_baseIiNSt3pmr21polymorphic_allocatorIiEEED2Ev
	add	r0, sp, #200
	bl	_ZNSt3pmr26synchronized_pool_resourceD1Ev
	ldr	r1, [sp, #340]
.Ltmp231:
	ldr	r0, .LCPI1_190
.LPC1_58:
	ldr	r0, [pc, r0]
	bl	_ZNSo9_M_insertImEERSoT_
.Ltmp232:
@ %bb.152:
	mov	r4, r0
	bl	_ZNSt3pmr20get_default_resourceEv
	mov	r5, r0
	bl	_ZNSt3pmr19new_delete_resourceEv
	sub	r0, r5, r0
	clz	r0, r0
	lsr	r1, r0, #5
.Ltmp233:
	mov	r0, r4
	bl	_ZNSo9_M_insertIbEERSoT_
.Ltmp234:
@ %bb.153:
.Ltmp235:
	ldr	r1, .LCPI1_191
	mov	r2, #1
.LPC1_59:
	add	r1, pc, r1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp236:
@ %bb.154:
	bl	_ZNSt3pmr20null_memory_resourceEv
	ldr	r1, [r0]
	ldr	r3, [r1, #8]
.Ltmp238:
	mov	r1, #1
	mov	r2, #8
	blx	r3
.Ltmp239:
	b	.LBB1_159
.LBB1_155:
.Ltmp240:
	cmp	r1, #3
	bne	.LBB1_557
@ %bb.156:
	bl	__cxa_begin_catch
	ldr	r1, [r0]
	ldr	r1, [r1, #8]
	blx	r1
	mov	r1, r0
.Ltmp241:
	ldr	r0, .LCPI1_192
.LPC1_60:
	ldr	r0, [pc, r0]
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
.Ltmp242:
@ %bb.157:
.Ltmp243:
	ldr	r1, .LCPI1_193
	mov	r2, #1
.LPC1_61:
	add	r1, pc, r1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp244:
@ %bb.158:
.Ltmp248:
	bl	__cxa_end_catch
.Ltmp249:
.LBB1_159:
.Ltmp251:
	mov	r0, #96
	bl	_Znwj
.Ltmp252:
@ %bb.160:
	mov	r9, r0
	mov	r0, #23
	mov	r1, #22
	mov	r2, #21
	mov	r3, #20
	mov	r6, #18
	mov	r5, #17
	mov	r4, #16
	add	r12, r9, #64
	mov	r7, #19
	stm	r12, {r4, r5, r6, r7}
	mov	r6, #10
	mov	r5, #9
	str	r3, [r9, #80]
	mov	r3, #12
	str	r2, [r9, #84]
	mov	r2, #13
	str	r1, [r9, #88]
	mov	r1, #14
	str	r0, [r9, #92]
	mov	r0, #15
	mov	r4, #8
	add	r12, r9, #32
	mov	r7, #11
	stm	r12, {r4, r5, r6, r7}
	mov	r4, #2
	str	r3, [r9, #48]
	mov	r3, #4
	str	r2, [r9, #52]
	mov	r2, #5
	str	r1, [r9, #56]
	mov	r1, #6
	str	r0, [r9, #60]
	mov	r0, #7
	mov	r5, #3
	mov	r6, #0
	mov	r7, #1
	stm	r9, {r6, r7}
	str	r4, [r9, #8]
	str	r5, [r9, #12]
	str	r3, [r9, #16]
	str	r2, [r9, #20]
	str	r1, [r9, #24]
	str	r0, [r9, #28]
	str	r4, [sp, #296]
.Ltmp254:
	mov	r0, #8
	bl	_Znwj
.Ltmp255:
@ %bb.161:
	strd	r4, r5, [r0]
	str	r0, [sp, #300]
	str	r4, [sp, #272]
.Ltmp257:
	mov	r0, #8
	bl	_Znwj
.Ltmp258:
@ %bb.162:
	mov	r1, #2
	mov	r2, #7
	str	r2, [r0]
	str	r1, [r0, #4]
	str	r0, [sp, #276]
.Ltmp260:
	add	r0, sp, #76
	add	r2, sp, #296
	add	r3, sp, #272
	mov	r1, #3
	bl	_ZNSt6gsliceC2EjRKSt8valarrayIjES3_
.Ltmp261:
@ %bb.163:
	ldr	r0, [sp, #76]
	str	r9, [sp, #200]
	add	r0, r0, #24
	str	r0, [sp, #204]
.Ltmp263:
	add	r0, sp, #192
	add	r1, sp, #200
	bl	_ZNSt8valarrayIiEC2ERKSt12gslice_arrayIiE
.Ltmp264:
@ %bb.164:
	add	r0, sp, #76
	bl	_ZNSt6gsliceD2Ev
	ldr	r0, [sp, #276]
	bl	_ZdlPv
	ldr	r0, [sp, #300]
	bl	_ZdlPv
	ldr	r4, [sp, #192]
	ldr	r0, [sp, #196]
	cmp	r4, #0
	mov	r7, r4
	addne	r7, r0, r7, lsl #2
	movne	r4, r0
	cmp	r4, r7
	beq	.LBB1_169
@ %bb.165:
	ldr	r5, .LCPI1_194
.LPC1_62:
	ldr	r5, [pc, r5]
	ldr	r6, .LCPI1_195
.LPC1_63:
	add	r6, pc, r6
.LBB1_166:                              @ =>This Inner Loop Header: Depth=1
	ldr	r1, [r4]
.Ltmp266:
	mov	r0, r5
	bl	_ZNSolsEi
.Ltmp267:
@ %bb.167:                              @   in Loop: Header=BB1_166 Depth=1
.Ltmp268:
	mov	r1, r6
	mov	r2, #1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp269:
@ %bb.168:                              @   in Loop: Header=BB1_166 Depth=1
	add	r4, r4, #4
	cmp	r4, r7
	bne	.LBB1_166
.LBB1_169:
	ldm	r9, {r0, r1, r2, r3, r7}
	add	r0, r1, r0
	ldr	r6, [r9, #20]
	add	r0, r2, r0
	ldr	r5, [r9, #24]
	add	r0, r3, r0
	ldr	r4, [r9, #28]
	add	r0, r7, r0
	add	r7, r9, #32
	add	r0, r6, r0
	ldr	r6, [r9, #48]
	add	r0, r5, r0
	ldm	r7, {r1, r2, r3, r7}
	add	r12, r4, r0
	add	r1, r1, r12
	ldr	r5, [r9, #52]
	add	r1, r2, r1
	ldr	r4, [r9, #56]
	add	r1, r3, r1
	ldr	r0, [r9, #60]
	add	r1, r7, r1
	add	r7, r9, #64
	add	r1, r6, r1
	ldr	r6, [r9, #80]
	add	r1, r5, r1
	ldr	r5, [r9, #84]
	add	r1, r4, r1
	ldr	r4, [r9, #88]
	add	r12, r0, r1
	ldm	r7, {r1, r2, r3, r7}
	add	r1, r1, r12
	ldr	r0, [r9, #92]
	add	r1, r2, r1
	add	r1, r3, r1
	add	r1, r7, r1
	add	r1, r6, r1
	add	r1, r5, r1
	add	r1, r4, r1
	add	r1, r0, r1
.Ltmp271:
	ldr	r0, .LCPI1_196
.LPC1_64:
	ldr	r0, [pc, r0]
	bl	_ZNSolsEi
.Ltmp272:
@ %bb.170:
.Ltmp273:
	ldr	r1, .LCPI1_197
	mov	r2, #1
.LPC1_65:
	add	r1, pc, r1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp274:
@ %bb.171:
	bl	_ZNSt3_V216generic_categoryEv
	mov	r5, r0
	str	r0, [sp, #300]
	mov	r0, #22
	str	r0, [sp, #296]
.Ltmp276:
	ldr	r0, .LCPI1_198
	add	r1, sp, #296
.LPC1_66:
	ldr	r0, [pc, r0]
	bl	_ZStlsIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_RKSt10error_code
.Ltmp277:
@ %bb.172:
.Ltmp278:
	ldr	r1, .LCPI1_199
	mov	r2, #1
	mov	r6, r0
.LPC1_67:
	add	r1, pc, r1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp279:
@ %bb.173:
	bl	_ZNSt3_V215system_categoryEv
	mov	r7, r0
	ldr	r0, [r0]
	ldr	r3, [r0, #16]
.Ltmp281:
	add	r8, sp, #200
	mov	r1, r7
	mov	r2, #2
	mov	r0, r8
	blx	r3
.Ltmp282:
@ %bb.174:
	ldr	r1, [sp, #200]
	ldr	r2, [sp, #204]
.Ltmp284:
	mov	r0, r6
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp285:
@ %bb.175:
.Ltmp286:
	ldr	r1, .LCPI1_200
	mov	r2, #1
	mov	r4, r0
.LPC1_68:
	add	r1, pc, r1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp287:
@ %bb.176:
	ldr	r0, [r5]
	ldr	r1, [r0, #8]
	mov	r0, r5
	blx	r1
	mov	r1, r0
.Ltmp288:
	mov	r0, r4
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
.Ltmp289:
@ %bb.177:
	mov	r4, r0
	mov	r0, #2
	str	r0, [sp, #272]
	add	r1, sp, #76
	str	r0, [sp, #76]
	add	r0, sp, #272
	str	r7, [sp, #276]
	str	r5, [sp, #80]
	bl	_ZSteqRKSt10error_codeRKSt15error_condition
	mov	r1, r0
.Ltmp291:
	mov	r0, r4
	bl	_ZNSo9_M_insertIbEERSoT_
.Ltmp292:
@ %bb.178:
.Ltmp293:
	ldr	r1, .LCPI1_201
	mov	r2, #1
.LPC1_69:
	add	r1, pc, r1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp294:
@ %bb.179:
	ldr	r0, [sp, #200]
	add	r1, r8, #8
	cmp	r0, r1
	beq	.LBB1_181
@ %bb.180:
	bl	_ZdlPv
.LBB1_181:
	mov	r0, #16
	bl	__cxa_allocate_exception
	mov	r4, r0
.Ltmp296:
	ldr	r3, .LCPI1_202
	mov	r1, #13
	mov	r2, r5
.LPC1_70:
	add	r3, pc, r3
	bl	_ZNSt12system_errorC2ESt10error_codePKc
.Ltmp297:
@ %bb.182:
.Ltmp299:
	ldr	r1, .LCPI1_203
	mov	r0, r4
.LPC1_71:
	ldr	r1, [pc, r1]
	ldr	r2, .LCPI1_204
.LPC1_72:
	ldr	r2, [pc, r2]
	bl	__cxa_throw
.Ltmp300:
@ %bb.183:
.LBB1_184:
.Ltmp301:
	mov	r6, r1
	mov	r5, r0
	b	.LBB1_188
	.p2align	2
@ %bb.185:
.LCPI1_139:
.Ltmp889:
	.long	_ZSt4cout(GOT_PREL)-((.LPC1_8+8)-.Ltmp889)
	.p2align	2
@ %bb.186:
.LCPI1_140:
.Ltmp890:
	.long	_ZSt4cout(GOT_PREL)-((.LPC1_9+8)-.Ltmp890)
	.p2align	2
.LBB1_187:
.Ltmp298:
	mov	r5, r0
	mov	r0, r4
	mov	r6, r1
	bl	__cxa_free_exception
.LBB1_188:
	cmp	r6, #4
	bne	.LBB1_517
@ %bb.189:
	mov	r0, r5
	bl	__cxa_begin_catch
	ldr	r1, [r0]
	ldr	r1, [r1, #8]
	blx	r1
	mov	r1, r0
.Ltmp302:
	ldr	r0, .LCPI1_205
.LPC1_73:
	ldr	r0, [pc, r0]
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
.Ltmp303:
@ %bb.190:
.Ltmp304:
	ldr	r1, .LCPI1_206
	mov	r2, #1
.LPC1_74:
	add	r1, pc, r1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp305:
@ %bb.191:
.Ltmp309:
	bl	__cxa_end_catch
.Ltmp310:
@ %bb.192:
.Ltmp312:
	add	r0, sp, #200
	bl	_ZNSt6threadC2IZ4mainE3$_5JEvEEOT_DpOT0_
.Ltmp313:
@ %bb.193:
.Ltmp315:
	add	r0, sp, #200
	bl	_ZNSt6thread4joinEv
.Ltmp316:
@ %bb.194:
.Ltmp317:
	ldr	r0, .LCPI1_207
	mov	r2, #4
.LPC1_75:
	ldr	r0, [pc, r0]
	ldr	r1, .LCPI1_208
.LPC1_76:
	add	r1, pc, r1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp318:
@ %bb.195:
	ldr	r0, [sp, #200]
	cmp	r0, #0
	bne	.LBB1_197
	b	.LBB1_205
.LBB1_196:
.Ltmp319:
	ldr	r2, [sp, #200]
	cmp	r2, #0
	beq	.LBB1_202
.LBB1_197:
	bl	_ZSt9terminatev
	.p2align	2
@ %bb.198:
.LCPI1_141:
.Ltmp891:
	.long	_ZSt4cout(GOT_PREL)-((.LPC1_10+8)-.Ltmp891)
	.p2align	2
@ %bb.199:
.LCPI1_142:
.Ltmp892:
	.long	_ZSt4cout(GOT_PREL)-((.LPC1_11+8)-.Ltmp892)
	.p2align	2
@ %bb.200:
.LCPI1_143:
	.long	.L.str.3-(.LPC1_12+8)
	.p2align	2
.LBB1_201:
.Ltmp314:
.LBB1_202:
	cmp	r1, #5
	bne	.LBB1_517
@ %bb.203:
	bl	__cxa_begin_catch
.Ltmp320:
	ldr	r0, .LCPI1_209
	mov	r2, #4
.LPC1_77:
	ldr	r0, [pc, r0]
	ldr	r1, .LCPI1_210
.LPC1_78:
	add	r1, pc, r1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp321:
@ %bb.204:
.Ltmp325:
	bl	__cxa_end_catch
.Ltmp326:
.LBB1_205:
.Ltmp328:
	mov	r0, #16
	bl	_Znwj
.Ltmp329:
@ %bb.206:
	ldr	r1, .LCPI1_211
	mov	r4, #1
	str	r4, [r0, #4]
.LPC1_79:
	add	r1, pc, r1
	str	r4, [r0, #8]
	add	r5, r1, #8
	mov	r1, #3
	str	r5, [r0]
	str	r0, [sp, #188]
	str	r1, [r0, #12]!
	str	r0, [sp, #184]
.Ltmp331:
	mov	r0, #16
	bl	_Znwj
.Ltmp332:
@ %bb.207:
	mov	r1, #4
	str	r5, [r0]
	str	r4, [r0, #4]
	str	r4, [r0, #8]
	str	r0, [sp, #180]
	str	r1, [r0, #12]!
	str	r0, [sp, #176]
.Ltmp334:
	add	r0, sp, #184
	add	r1, sp, #176
	bl	_ZSt12atomic_storeIiEvPSt10shared_ptrIT_ES2_
.Ltmp335:
@ %bb.208:
	add	r0, sp, #176
	bl	_ZNSt12__shared_ptrIiLN9__gnu_cxx12_Lock_policyE2EED2Ev
.Ltmp337:
	add	r0, sp, #200
	add	r1, sp, #184
	bl	_ZSt11atomic_loadIiESt10shared_ptrIT_EPKS2_
.Ltmp338:
@ %bb.209:
	ldr	r0, [sp, #200]
	ldr	r1, [r0]
.Ltmp340:
	ldr	r0, .LCPI1_212
.LPC1_80:
	ldr	r0, [pc, r0]
	bl	_ZNSolsEi
.Ltmp341:
@ %bb.210:
.Ltmp342:
	ldr	r1, .LCPI1_213
	mov	r2, #1
.LPC1_81:
	add	r1, pc, r1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp343:
@ %bb.211:
	add	r0, sp, #200
	bl	_ZNSt12__shared_ptrIiLN9__gnu_cxx12_Lock_policyE2EED2Ev
	ldr	r2, [sp, #188]
	mov	r0, #0
	ldr	r1, [sp, #184]
	cmp	r2, #0
	str	r1, [sp, #160]
	str	r2, [sp, #164]
	bne	.LBB1_217
@ %bb.212:
	mov	r2, #0
	b	.LBB1_224
	.p2align	2
@ %bb.213:
.LCPI1_144:
.Ltmp893:
	.long	_ZSt11__once_call(GOTTPOFF)-((.LPC1_0+8)-.Ltmp893)
	.p2align	2
@ %bb.214:
.LCPI1_145:
.Ltmp894:
	.long	_ZSt15__once_callable(GOTTPOFF)-((.LPC1_1+8)-.Ltmp894)
	.p2align	2
@ %bb.215:
.LCPI1_146:
	.long	_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIZ4mainE3$_1JEEvRS_OT_DpOT0_EUlvE_EERS5_ENUlvE_8__invokeEv-(.LPC1_13+8)
	.p2align	2
@ %bb.216:
.LCPI1_147:
.Ltmp895:
	.long	__once_proxy(GOT_PREL)-((.LPC1_14+8)-.Ltmp895)
	.p2align	2
.LBB1_217:
	ldr	r7, .LCPI1_214
	add	r3, r2, #4
.LPC1_82:
	ldr	r7, [pc, r7]
	ldrb	r7, [r7]
	cmp	r7, #0
	bne	.LBB1_223
@ %bb.218:
	dmb	ish
.LBB1_219:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r1, [r3]
	add	r1, r1, #1
	strex	r2, r1, [r3]
	cmp	r2, #0
	bne	.LBB1_219
@ %bb.220:
	dmb	ish
	ldr	r1, [sp, #160]
	ldr	r2, [sp, #164]
	b	.LBB1_224
	.p2align	2
@ %bb.221:
.LCPI1_148:
	.long	_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIZ4mainE3$_2JEEvRS_OT_DpOT0_EUlvE_EERS5_ENUlvE_8__invokeEv-(.LPC1_15+8)
	.p2align	2
@ %bb.222:
.LCPI1_149:
.Ltmp896:
	.long	__once_proxy(GOT_PREL)-((.LPC1_16+8)-.Ltmp896)
	.p2align	2
.LBB1_223:
	ldr	r7, [r3]
	add	r7, r7, #1
	str	r7, [r3]
.LBB1_224:
	add	r3, sp, #164
	str	r0, [sp, #160]
	stm	r3, {r0, r1, r2}
	add	r0, sp, #160
	bl	_ZNSt12__shared_ptrIiLN9__gnu_cxx12_Lock_policyE2EED2Ev
	add	r0, sp, #200
	add	r1, sp, #168
	mov	r2, #5
	bl	_ZNKSt6atomicISt10shared_ptrIiEE4loadESt12memory_order
	ldr	r0, [sp, #200]
	ldr	r1, [r0]
.Ltmp345:
	ldr	r0, .LCPI1_215
.LPC1_83:
	ldr	r0, [pc, r0]
	bl	_ZNSolsEi
.Ltmp346:
@ %bb.225:
.Ltmp347:
	ldr	r1, .LCPI1_216
	mov	r2, #1
.LPC1_84:
	add	r1, pc, r1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp348:
@ %bb.226:
	add	r0, sp, #200
	bl	_ZNSt12__shared_ptrIiLN9__gnu_cxx12_Lock_policyE2EED2Ev
	mov	r0, #0
	str	r0, [sp, #156]
	str	r0, [sp, #152]
.Ltmp350:
	add	r0, sp, #200
	add	r1, sp, #152
	bl	_ZNSt10shared_ptrIiEC2IivEERKSt8weak_ptrIT_E
.Ltmp351:
@ %bb.227:
	add	r0, sp, #200
	bl	_ZNSt12__shared_ptrIiLN9__gnu_cxx12_Lock_policyE2EED2Ev
	b	.LBB1_236
	.p2align	2
@ %bb.228:
.LCPI1_150:
	.long	_ZN1DD2Ev-(.LPC1_2+8)
	.p2align	2
@ %bb.229:
.LCPI1_151:
	.long	__dso_handle-(.LPC1_3+8)
	.p2align	2
@ %bb.230:
.LCPI1_152:
.Ltmp897:
	.long	_ZSt4cout(GOT_PREL)-((.LPC1_17+8)-.Ltmp897)
	.p2align	2
@ %bb.231:
.LCPI1_153:
	.long	.L.str.3-(.LPC1_18+8)
	.p2align	2
.LBB1_232:
.Ltmp352:
	cmp	r1, #6
	bne	.LBB1_486
@ %bb.233:
	bl	__cxa_begin_catch
	ldr	r1, [r0]
	ldr	r1, [r1, #8]
	blx	r1
	mov	r1, r0
.Ltmp353:
	ldr	r0, .LCPI1_87
.LPC1_85:
	ldr	r0, [pc, r0]
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
.Ltmp354:
@ %bb.234:
.Ltmp355:
	ldr	r1, .LCPI1_88
	mov	r2, #1
.LPC1_86:
	add	r1, pc, r1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp356:
@ %bb.235:
.Ltmp360:
	bl	__cxa_end_catch
.Ltmp361:
.LBB1_236:
	mov	r0, #5
	str	r0, [sp, #148]
	ldr	r0, .LCPI1_89
.LPC1_87:
	add	r0, pc, r0
	str	r0, [sp, #144]
.Ltmp363:
	add	r4, sp, #120
	add	r1, sp, #144
	mov	r0, r4
	bl	_ZSt8any_castINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEET_RSt3any
.Ltmp364:
@ %bb.237:
	ldr	r0, [sp, #120]
	add	r1, r4, #8
	cmp	r0, r1
	beq	.LBB1_246
@ %bb.238:
	bl	_ZdlPv
	b	.LBB1_246
	.p2align	2
@ %bb.239:
.LCPI1_154:
.Ltmp898:
	.long	_ZSt4cout(GOT_PREL)-((.LPC1_19+8)-.Ltmp898)
	.p2align	2
@ %bb.240:
.LCPI1_155:
	.long	.L.str.3-(.LPC1_20+8)
	.p2align	2
@ %bb.241:
.LCPI1_156:
	.long	.L.str.4-(.LPC1_21+8)
	.p2align	2
.LBB1_242:
.Ltmp365:
	cmp	r1, #7
	bne	.LBB1_481
@ %bb.243:
	bl	__cxa_begin_catch
	ldr	r1, [r0]
	ldr	r1, [r1, #8]
	blx	r1
	mov	r1, r0
.Ltmp366:
	ldr	r0, .LCPI1_90
.LPC1_88:
	ldr	r0, [pc, r0]
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
.Ltmp367:
@ %bb.244:
.Ltmp368:
	ldr	r1, .LCPI1_91
	mov	r2, #1
.LPC1_89:
	add	r1, pc, r1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp369:
@ %bb.245:
.Ltmp373:
	bl	__cxa_end_catch
.Ltmp374:
.LBB1_246:
.Ltmp376:
	ldr	r1, .LCPI1_92
	add	r0, sp, #200
.LPC1_90:
	add	r1, pc, r1
	bl	_ZNSt7variantIJiNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEEC2IRA2_KcvvS5_vEEOT_
.Ltmp377:
@ %bb.247:
.Ltmp379:
	add	r8, sp, #200
	mov	r0, r8
	bl	_ZSt3getIiJiNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEERT_RSt7variantIJDpT0_EE
.Ltmp380:
	b	.LBB1_252
.LBB1_248:
.Ltmp381:
	cmp	r1, #8
	bne	.LBB1_475
@ %bb.249:
	bl	__cxa_begin_catch
	ldr	r1, [r0]
	ldr	r1, [r1, #8]
	blx	r1
	mov	r1, r0
.Ltmp382:
	ldr	r0, .LCPI1_93
.LPC1_91:
	ldr	r0, [pc, r0]
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
.Ltmp383:
@ %bb.250:
.Ltmp384:
	ldr	r1, .LCPI1_94
	mov	r2, #1
.LPC1_92:
	add	r1, pc, r1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp385:
@ %bb.251:
.Ltmp389:
	bl	__cxa_end_catch
.Ltmp390:
.LBB1_252:
.Ltmp392:
	bl	_ZSt27__throw_bad_optional_accessv
.Ltmp393:
@ %bb.253:
	.p2align	2
@ %bb.254:
.LCPI1_157:
.Ltmp899:
	.long	_ZSt4cout(GOT_PREL)-((.LPC1_22+8)-.Ltmp899)
	.p2align	2
@ %bb.255:
.LCPI1_158:
	.long	.L.str.3-(.LPC1_23+8)
	.p2align	2
.LBB1_256:
.Ltmp394:
	cmp	r1, #9
	bne	.LBB1_475
@ %bb.257:
	bl	__cxa_begin_catch
	ldr	r1, [r0]
	ldr	r1, [r1, #8]
	blx	r1
	mov	r1, r0
.Ltmp395:
	ldr	r0, .LCPI1_95
.LPC1_93:
	ldr	r0, [pc, r0]
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
.Ltmp396:
@ %bb.258:
.Ltmp397:
	ldr	r1, .LCPI1_96
	mov	r2, #1
.LPC1_94:
	add	r1, pc, r1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp398:
@ %bb.259:
.Ltmp402:
	bl	__cxa_end_catch
.Ltmp403:
@ %bb.260:
	mov	r0, #0
	str	r0, [sp, #116]
	str	r0, [sp, #112]
	str	r0, [sp, #108]
	str	r0, [sp, #104]
.Ltmp405:
	bl	_ZSt25__throw_bad_function_callv
.Ltmp406:
@ %bb.261:
	.p2align	2
@ %bb.262:
.LCPI1_159:
.Ltmp900:
	.long	_ZSt4cout(GOT_PREL)-((.LPC1_27+8)-.Ltmp900)
	.p2align	2
@ %bb.263:
.LCPI1_160:
	.long	.L.str.3-(.LPC1_28+8)
	.p2align	2
@ %bb.264:
.LCPI1_161:
.Ltmp901:
	.long	_ZSt4cout(GOT_PREL)-((.LPC1_29+8)-.Ltmp901)
	.p2align	2
@ %bb.265:
.LCPI1_162:
	.long	.L.str.3-(.LPC1_30+8)
	.p2align	2
@ %bb.266:
.LCPI1_163:
.Ltmp902:
	.long	_ZSt4cout(GOT_PREL)-((.LPC1_31+8)-.Ltmp902)
	.p2align	2
@ %bb.267:
.LCPI1_164:
	.long	.L.str.3-(.LPC1_32+8)
	.p2align	2
@ %bb.268:
.LCPI1_165:
.Ltmp903:
	.long	_ZSt4cout(GOT_PREL)-((.LPC1_33+8)-.Ltmp903)
	.p2align	2
@ %bb.269:
.LCPI1_166:
	.long	.L.str.5-(.LPC1_34+8)
	.p2align	2
@ %bb.270:
.LCPI1_167:
	.long	.L.str.5-(.LPC1_35+8)
	.p2align	2
.LBB1_271:
.Ltmp407:
	cmp	r1, #10
	bne	.LBB1_468
@ %bb.272:
	bl	__cxa_begin_catch
	ldr	r1, [r0]
	ldr	r1, [r1, #8]
	blx	r1
	mov	r1, r0
.Ltmp408:
	ldr	r0, .LCPI1_97
.LPC1_95:
	ldr	r0, [pc, r0]
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
.Ltmp409:
@ %bb.273:
.Ltmp410:
	ldr	r1, .LCPI1_98
	mov	r2, #1
.LPC1_96:
	add	r1, pc, r1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp411:
@ %bb.274:
.Ltmp415:
	bl	__cxa_end_catch
.Ltmp416:
@ %bb.275:
	mov	r0, #37
	str	r0, [sp, #272]
.Ltmp418:
	ldr	r0, .LCPI1_99
	add	r1, sp, #272
.LPC1_97:
	ldr	r0, [pc, r0]
	bl	_ZStlsIcSt11char_traitsIcELj10EERSt13basic_ostreamIT_T0_ES6_RKSt6bitsetIXT1_EE
.Ltmp419:
@ %bb.276:
.Ltmp420:
	ldr	r1, .LCPI1_100
	mov	r2, #1
	mov	r10, r0
.LPC1_98:
	add	r1, pc, r1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp421:
@ %bb.277:
.Ltmp423:
	mov	r0, #49
	mvn	r2, #0
	str	r0, [sp]
	add	r0, sp, #296
	ldr	r1, .LCPI1_101
	mov	r3, #48
.LPC1_99:
	add	r1, pc, r1
	bl	_ZNSt6bitsetILj70EEC2IcEEPKT_NSt7__cxx1112basic_stringIS2_St11char_traitsIS2_ESaIS2_EE9size_typeES2_S2_
.Ltmp424:
@ %bb.278:
	add	r2, sp, #296
	movw	r3, #21845
	movt	r3, #21845
	movw	r4, #257
	ldm	r2, {r0, r1, r2}
	and	r5, r3, r1, lsr #1
	sub	r1, r1, r5
	movt	r4, #257
	and	r7, r3, r0, lsr #1
	sub	r0, r0, r7
	movw	r7, #13107
	movt	r7, #13107
	and	r5, r7, r1, lsr #2
	and	r1, r1, r7
	and	r6, r7, r0, lsr #2
	and	r0, r0, r7
	add	r1, r1, r5
	add	r0, r0, r6
	movw	r6, #3855
	add	r1, r1, r1, lsr #4
	movt	r6, #3855
	add	r0, r0, r0, lsr #4
	and	r1, r1, r6
	and	r0, r0, r6
	mul	r1, r1, r4
	mul	r0, r0, r4
	lsr	r1, r1, #24
	add	r0, r1, r0, lsr #24
	and	r1, r3, r2, lsr #1
	sub	r1, r2, r1
	and	r2, r7, r1, lsr #2
	and	r1, r1, r7
	add	r1, r1, r2
	add	r1, r1, r1, lsr #4
	and	r1, r1, r6
	mul	r1, r1, r4
	add	r1, r0, r1, lsr #24
.Ltmp425:
	mov	r0, r10
	bl	_ZNSo9_M_insertImEERSoT_
.Ltmp426:
@ %bb.279:
.Ltmp427:
	ldr	r1, .LCPI1_102
	mov	r2, #1
.LPC1_100:
	add	r1, pc, r1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp428:
@ %bb.280:
.Ltmp430:
	ldr	r1, .LCPI1_103
	add	r0, sp, #296
	add	r2, sp, #103
.LPC1_101:
	add	r1, pc, r1
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_
.Ltmp431:
@ %bb.281:
.Ltmp433:
	add	r4, sp, #296
	mov	r1, #0
	mov	r2, #10
	mov	r0, r4
	bl	_ZNSt7__cxx114stoiERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPji
	mov	r1, r0
.Ltmp434:
@ %bb.282:
.Ltmp435:
	ldr	r0, .LCPI1_104
.LPC1_102:
	ldr	r0, [pc, r0]
	bl	_ZNSolsEi
.Ltmp436:
@ %bb.283:
.Ltmp438:
	ldr	r1, .LCPI1_105
	mov	r5, r0
	add	r0, sp, #272
	add	r2, sp, #102
.LPC1_103:
	add	r1, pc, r1
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_
.Ltmp439:
@ %bb.284:
.Ltmp441:
	add	r10, sp, #272
	mov	r1, #0
	mov	r0, r10
	bl	_ZNSt7__cxx114stodERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPj
.Ltmp442:
@ %bb.285:
.Ltmp443:
	mov	r2, r0
	mov	r0, r5
	mov	r3, r1
	bl	_ZNSo9_M_insertIdEERSoT_
.Ltmp444:
@ %bb.286:
.Ltmp446:
	ldr	r1, .LCPI1_106
	mov	r5, r0
	add	r0, sp, #76
	add	r2, sp, #75
.LPC1_104:
	add	r1, pc, r1
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_
.Ltmp447:
@ %bb.287:
.Ltmp449:
	add	r11, sp, #76
	mov	r1, #0
	mov	r2, #10
	mov	r0, r11
	bl	_ZNSt7__cxx115stollERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPji
.Ltmp450:
@ %bb.288:
.Ltmp451:
	mov	r2, r0
	mov	r0, r5
	mov	r3, r1
	bl	_ZNSo9_M_insertIxEERSoT_
.Ltmp452:
@ %bb.289:
.Ltmp454:
	ldr	r1, .LCPI1_107
	mov	r5, r0
	add	r0, sp, #48
	add	r2, sp, #47
.LPC1_105:
	add	r1, pc, r1
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_
.Ltmp455:
@ %bb.290:
.Ltmp457:
	add	r7, sp, #48
	mov	r1, #0
	mov	r2, #16
	mov	r0, r7
	bl	_ZNSt7__cxx115stoulERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPji
	mov	r1, r0
.Ltmp458:
@ %bb.291:
.Ltmp459:
	mov	r0, r5
	bl	_ZNSo9_M_insertImEERSoT_
.Ltmp460:
@ %bb.292:
	ldr	r0, [sp, #48]
	add	r1, r7, #8
	cmp	r0, r1
	beq	.LBB1_294
@ %bb.293:
	bl	_ZdlPv
.LBB1_294:
	ldr	r0, [sp, #76]
	add	r1, r11, #8
	cmp	r0, r1
	beq	.LBB1_296
@ %bb.295:
	bl	_ZdlPv
.LBB1_296:
	ldr	r0, [sp, #272]
	add	r1, r10, #8
	cmp	r0, r1
	beq	.LBB1_298
@ %bb.297:
	bl	_ZdlPv
.LBB1_298:
	ldr	r0, [sp, #296]
	add	r1, r4, #8
	cmp	r0, r1
	beq	.LBB1_300
@ %bb.299:
	bl	_ZdlPv
.LBB1_300:
.Ltmp462:
	ldr	r1, .LCPI1_108
	add	r0, sp, #296
	add	r2, sp, #272
.LPC1_106:
	add	r1, pc, r1
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_
.Ltmp463:
@ %bb.301:
.Ltmp465:
	add	r4, sp, #296
	mov	r1, #0
	mov	r2, #10
	mov	r0, r4
	bl	_ZNSt7__cxx114stoiERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPji
.Ltmp466:
@ %bb.302:
	ldr	r0, [sp, #296]
	add	r1, r4, #8
	cmp	r0, r1
	beq	.LBB1_334
@ %bb.303:
	bl	_ZdlPv
	b	.LBB1_334
.LBB1_304:
.Ltmp467:
	b	.LBB1_322
.LBB1_305:
.Ltmp464:
	b	.LBB1_329
.LBB1_306:
.Ltmp461:
	mov	r6, r0
	ldr	r0, [sp, #48]
	mov	r5, r1
	add	r1, r7, #8
	cmp	r0, r1
	beq	.LBB1_312
@ %bb.307:
	bl	_ZdlPv
	b	.LBB1_312
.LBB1_308:
.Ltmp456:
	b	.LBB1_311
	.p2align	2
@ %bb.309:
.LCPI1_168:
	.long	.L.str.5-(.LPC1_36+8)
	.p2align	2
.LBB1_310:
.Ltmp453:
.LBB1_311:
	mov	r5, r1
	mov	r6, r0
.LBB1_312:
	ldr	r0, [sp, #76]
	add	r1, r11, #8
	cmp	r0, r1
	beq	.LBB1_318
@ %bb.313:
	bl	_ZdlPv
	b	.LBB1_318
.LBB1_314:
.Ltmp448:
	b	.LBB1_317
	.p2align	2
@ %bb.315:
.LCPI1_169:
	.long	.L.str.3-(.LPC1_37+8)
	.p2align	2
.LBB1_316:
.Ltmp445:
.LBB1_317:
	mov	r5, r1
	mov	r6, r0
.LBB1_318:
	ldr	r0, [sp, #272]
	add	r1, r10, #8
	cmp	r0, r1
	beq	.LBB1_323
@ %bb.319:
	bl	_ZdlPv
	b	.LBB1_323
.LBB1_320:
.Ltmp440:
	b	.LBB1_322
.LBB1_321:
.Ltmp437:
.LBB1_322:
	mov	r5, r1
	mov	r6, r0
.LBB1_323:
	ldr	r0, [sp, #296]
	add	r1, r4, #8
	cmp	r0, r1
	beq	.LBB1_330
@ %bb.324:
	bl	_ZdlPv
	b	.LBB1_330
	.p2align	2
@ %bb.325:
.LCPI1_170:
.Ltmp904:
	.long	_ZSt4cout(GOT_PREL)-((.LPC1_38+8)-.Ltmp904)
	.p2align	2
@ %bb.326:
.LCPI1_171:
	.long	.L.str.3-(.LPC1_39+8)
	.p2align	2
@ %bb.327:
.LCPI1_172:
	.long	_ZTV8counting-(.LPC1_40+8)
	.p2align	2
.LBB1_328:
.Ltmp432:
.LBB1_329:
	mov	r5, r1
	mov	r6, r0
.LBB1_330:
	cmp	r5, #11
	bne	.LBB1_468
@ %bb.331:
	mov	r0, r6
	bl	__cxa_begin_catch
	ldr	r1, [r0]
	ldr	r1, [r1, #8]
	blx	r1
	mov	r1, r0
.Ltmp468:
	ldr	r0, .LCPI1_109
.LPC1_107:
	ldr	r0, [pc, r0]
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
.Ltmp469:
@ %bb.332:
.Ltmp470:
	ldr	r1, .LCPI1_110
	mov	r2, #1
.LPC1_108:
	add	r1, pc, r1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp471:
@ %bb.333:
.Ltmp475:
	bl	__cxa_end_catch
.Ltmp476:
.LBB1_334:
.Ltmp478:
	ldr	r1, .LCPI1_111
	add	r0, sp, #296
	add	r2, sp, #272
.LPC1_109:
	add	r1, pc, r1
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_
.Ltmp479:
@ %bb.335:
.Ltmp481:
	add	r4, sp, #296
	mov	r1, #0
	mov	r2, #10
	mov	r0, r4
	bl	_ZNSt7__cxx114stoiERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPji
.Ltmp482:
@ %bb.336:
	ldr	r0, [sp, #296]
	add	r1, r4, #8
	cmp	r0, r1
	beq	.LBB1_352
@ %bb.337:
	bl	_ZdlPv
	b	.LBB1_352
.LBB1_338:
.Ltmp483:
	mov	r5, r0
	ldr	r0, [sp, #296]
	mov	r6, r1
	add	r1, r4, #8
	cmp	r0, r1
	beq	.LBB1_348
@ %bb.339:
	bl	_ZdlPv
	b	.LBB1_348
	.p2align	2
@ %bb.340:
.LCPI1_173:
.Ltmp905:
	.long	_ZTVNSt3pmr25monotonic_buffer_resourceE(GOT_PREL)-((.LPC1_41+8)-.Ltmp905)
	.p2align	2
@ %bb.341:
.LCPI1_174:
.Ltmp906:
	.long	_ZSt4cout(GOT_PREL)-((.LPC1_42+8)-.Ltmp906)
	.p2align	2
@ %bb.342:
.LCPI1_175:
	.long	.L.str.3-(.LPC1_43+8)
	.p2align	2
@ %bb.343:
.LCPI1_176:
.Ltmp907:
	.long	_ZSt4cout(GOT_PREL)-((.LPC1_44+8)-.Ltmp907)
	.p2align	2
@ %bb.344:
.LCPI1_177:
	.long	.L.str.5-(.LPC1_45+8)
	.p2align	2
@ %bb.345:
.LCPI1_178:
	.long	.L.str.3-(.LPC1_46+8)
	.p2align	2
@ %bb.346:
.LCPI1_179:
.Ltmp908:
	.long	_ZSt4cout(GOT_PREL)-((.LPC1_47+8)-.Ltmp908)
	.p2align	2
.LBB1_347:
.Ltmp480:
	mov	r6, r1
	mov	r5, r0
.LBB1_348:
	cmp	r6, #12
	bne	.LBB1_468
@ %bb.349:
	mov	r0, r5
	bl	__cxa_begin_catch
	ldr	r1, [r0]
	ldr	r1, [r1, #8]
	blx	r1
	mov	r1, r0
.Ltmp484:
	ldr	r0, .LCPI1_112
.LPC1_110:
	ldr	r0, [pc, r0]
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
.Ltmp485:
@ %bb.350:
.Ltmp486:
	ldr	r1, .LCPI1_113
	mov	r2, #1
.LPC1_111:
	add	r1, pc, r1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp487:
@ %bb.351:
.Ltmp491:
	bl	__cxa_end_catch
.Ltmp492:
.LBB1_352:
.Ltmp494:
	ldr	r0, .LCPI1_114
	mov	r2, #1
.LPC1_112:
	ldr	r0, [pc, r0]
	ldr	r1, .LCPI1_115
.LPC1_113:
	add	r1, pc, r1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp495:
@ %bb.353:
.Ltmp497:
	movw	r1, #0
	mov	r0, #0
	movt	r1, #16376
	add	r5, sp, #296
	strd	r0, r1, [sp]
	mov	r2, #328
	ldr	r1, .LCPI1_116
	mov	r0, r5
.LPC1_114:
	ldr	r1, [pc, r1]
	ldr	r3, .LCPI1_117
.LPC1_115:
	add	r3, pc, r3
	bl	_ZN9__gnu_cxx12__to_xstringINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEcEET_PFiPT0_jPKS8_St9__va_listEjSB_z
.Ltmp498:
@ %bb.354:
	ldr	r1, [sp, #296]
	ldr	r2, [sp, #300]
.Ltmp500:
	ldr	r0, .LCPI1_118
.LPC1_116:
	ldr	r0, [pc, r0]
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp501:
@ %bb.355:
	add	r6, sp, #272
	mov	r4, r0
	mvn	r1, #6
	mov	r0, r6
	bl	_ZNSt7__cxx119to_stringEi
	ldr	r1, [sp, #272]
	ldr	r2, [sp, #276]
.Ltmp503:
	mov	r0, r4
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp504:
@ %bb.356:
.Ltmp506:
	mov	r4, r0
	mov	r0, #12
	str	r0, [sp]
	add	r7, sp, #76
	ldr	r1, .LCPI1_119
	mov	r2, #16
	mov	r0, r7
.LPC1_117:
	ldr	r1, [pc, r1]
	ldr	r3, .LCPI1_120
.LPC1_118:
	add	r3, pc, r3
	bl	_ZN9__gnu_cxx12__to_xstringINSt7__cxx1112basic_stringIwSt11char_traitsIwESaIwEEEwEET_PFiPT0_jPKS8_St9__va_listEjSB_z
.Ltmp507:
@ %bb.357:
	ldr	r1, [sp, #80]
.Ltmp509:
	mov	r0, r4
	bl	_ZNSo9_M_insertImEERSoT_
.Ltmp510:
@ %bb.358:
.Ltmp511:
	ldr	r1, .LCPI1_121
	mov	r2, #1
.LPC1_119:
	add	r1, pc, r1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp512:
@ %bb.359:
	ldr	r0, [sp, #76]
	add	r1, r7, #8
	cmp	r0, r1
	beq	.LBB1_361
@ %bb.360:
	bl	_ZdlPv
.LBB1_361:
	ldr	r0, [sp, #272]
	add	r1, r6, #8
	cmp	r0, r1
	beq	.LBB1_363
@ %bb.362:
	bl	_ZdlPv
.LBB1_363:
	ldr	r0, [sp, #296]
	add	r1, r5, #8
	cmp	r0, r1
	beq	.LBB1_365
@ %bb.364:
	bl	_ZdlPv
.LBB1_365:
.Ltmp514:
	mov	r0, #16
	bl	_Znwj
.Ltmp515:
@ %bb.366:
	mov	r6, r0
	mov	r0, #0
	str	r0, [r6, #8]
	mov	r10, r6
	str	r0, [r6, #12]
	mov	r0, #1
	str	r0, [r6]
	mov	r0, #4
	str	r0, [r10, #4]!
	str	r6, [sp, #272]
.LBB1_367:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r0, [r6]
	add	r0, r0, #1
	strex	r1, r0, [r6]
	cmp	r1, #0
	bne	.LBB1_367
@ %bb.368:
	add	r0, sp, #296
	add	r1, sp, #272
	bl	_ZNSt13stop_callbackIZ4mainE3$_0EC2IS0_TnNSt9enable_ifIX18is_constructible_vIS0_T_EEiE4typeELi0EEEOSt10stop_tokenOS4_
	ldr	r0, [sp, #272]
	cmp	r0, #0
	beq	.LBB1_373
@ %bb.369:
	dmb	ish
.LBB1_370:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r1, [r0]
	sub	r2, r1, #1
	strex	r3, r2, [r0]
	cmp	r3, #0
	bne	.LBB1_370
@ %bb.371:
	cmp	r1, #1
	dmb	ish
	bne	.LBB1_373
@ %bb.372:
	bl	_ZdlPv
.LBB1_373:
	mov	r0, r6
	bl	_ZNSt10stop_token13_Stop_state_t15_M_request_stopEv
.Ltmp517:
	ldr	r0, .LCPI1_122
	mov	r1, #3
	mov	r2, #0
.LPC1_120:
	add	r0, pc, r0
	bl	_ZSt24__throw_out_of_range_fmtPKcz
.Ltmp518:
@ %bb.374:
	.p2align	2
@ %bb.375:
.LCPI1_180:
	.long	.L.str.3-(.LPC1_48+8)
	.p2align	2
.LBB1_376:
.Ltmp519:
	cmp	r1, #12
	bne	.LBB1_440
@ %bb.377:
	bl	__cxa_begin_catch
	ldr	r1, [r0]
	ldr	r1, [r1, #8]
	blx	r1
	mov	r1, r0
.Ltmp520:
	ldr	r0, .LCPI1_123
.LPC1_121:
	ldr	r0, [pc, r0]
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
.Ltmp521:
@ %bb.378:
.Ltmp522:
	ldr	r1, .LCPI1_124
	mov	r2, #1
.LPC1_122:
	add	r1, pc, r1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp523:
@ %bb.379:
.Ltmp527:
	bl	__cxa_end_catch
.Ltmp528:
@ %bb.380:
.Ltmp530:
	ldr	r0, .LCPI1_125
	mov	r11, #12
.LPC1_123:
	add	r0, pc, r0
	bl	_ZSt20__throw_length_errorPKc
.Ltmp531:
@ %bb.381:
	.p2align	2
@ %bb.382:
.LCPI1_181:
.Ltmp909:
	.long	_ZSt4cout(GOT_PREL)-((.LPC1_49+8)-.Ltmp909)
	.p2align	2
@ %bb.383:
.LCPI1_182:
	.long	.L.str.3-(.LPC1_50+8)
	.p2align	2
@ %bb.384:
.LCPI1_183:
.Ltmp910:
	.long	_ZSt4cout(GOT_PREL)-((.LPC1_51+8)-.Ltmp910)
	.p2align	2
@ %bb.385:
.LCPI1_184:
	.long	.L.str.3-(.LPC1_52+8)
	.p2align	2
.LBB1_386:
.Ltmp532:
	cmp	r1, #13
	bne	.LBB1_440
@ %bb.387:
	bl	__cxa_begin_catch
	ldr	r1, [r0]
	ldr	r1, [r1, #8]
	blx	r1
	mov	r1, r0
.Ltmp533:
	ldr	r0, .LCPI1_126
.LPC1_124:
	ldr	r0, [pc, r0]
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
.Ltmp534:
@ %bb.388:
.Ltmp535:
	ldr	r1, .LCPI1_127
	mov	r2, #1
.LPC1_125:
	add	r1, pc, r1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp536:
@ %bb.389:
.Ltmp540:
	bl	__cxa_end_catch
.Ltmp541:
@ %bb.390:
.Ltmp543:
	ldr	r1, .LCPI1_128
	add	r0, sp, #272
	add	r2, sp, #76
.LPC1_126:
	add	r1, pc, r1
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_
.Ltmp544:
@ %bb.391:
.Ltmp546:
	add	r5, sp, #20
	add	r4, sp, #272
	mov	r2, #5
	mvn	r3, #0
	mov	r0, r5
	mov	r1, r4
	bl	_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE6substrEjj
.Ltmp547:
@ %bb.392:
	ldr	r0, [sp, #20]
	add	r1, r5, #8
	cmp	r0, r1
	beq	.LBB1_394
@ %bb.393:
	bl	_ZdlPv
.LBB1_394:
	ldr	r0, [sp, #272]
	add	r1, r4, #8
	cmp	r0, r1
	beq	.LBB1_410
@ %bb.395:
	bl	_ZdlPv
	b	.LBB1_410
	.p2align	2
@ %bb.396:
.LCPI1_185:
.Ltmp911:
	.long	_ZSt4cout(GOT_PREL)-((.LPC1_53+8)-.Ltmp911)
	.p2align	2
@ %bb.397:
.LCPI1_186:
	.long	.L.str.5-(.LPC1_54+8)
	.p2align	2
.LBB1_398:
.Ltmp548:
	mov	r5, r0
	ldr	r0, [sp, #272]
	mov	r7, r1
	add	r1, r4, #8
	cmp	r0, r1
	beq	.LBB1_406
@ %bb.399:
	bl	_ZdlPv
	b	.LBB1_406
	.p2align	2
@ %bb.400:
.LCPI1_187:
	.long	.L.str.3-(.LPC1_55+8)
	.p2align	2
@ %bb.401:
.LCPI1_188:
.Ltmp912:
	.long	_ZSt4cout(GOT_PREL)-((.LPC1_56+8)-.Ltmp912)
	.p2align	2
@ %bb.402:
.LCPI1_189:
	.long	.L.str.3-(.LPC1_57+8)
	.p2align	2
@ %bb.403:
.LCPI1_190:
.Ltmp913:
	.long	_ZSt4cout(GOT_PREL)-((.LPC1_58+8)-.Ltmp913)
	.p2align	2
@ %bb.404:
.LCPI1_191:
	.long	.L.str.3-(.LPC1_59+8)
	.p2align	2
.LBB1_405:
.Ltmp545:
	mov	r7, r1
	mov	r5, r0
.LBB1_406:
	cmp	r7, r11
	bne	.LBB1_440
@ %bb.407:
	mov	r0, r5
	bl	__cxa_begin_catch
	ldr	r1, [r0]
	ldr	r1, [r1, #8]
	blx	r1
	mov	r1, r0
.Ltmp549:
	ldr	r0, .LCPI1_129
.LPC1_127:
	ldr	r0, [pc, r0]
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
.Ltmp550:
@ %bb.408:
.Ltmp551:
	ldr	r1, .LCPI1_130
	mov	r2, #1
.LPC1_128:
	add	r1, pc, r1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp552:
@ %bb.409:
.Ltmp557:
	bl	__cxa_end_catch
.Ltmp558:
.LBB1_410:
	add	r0, sp, #296
	bl	_ZNSt13stop_callbackIZ4mainE3$_0ED2Ev
	dmb	ish
.LBB1_411:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r0, [r10]
	sub	r0, r0, #4
	strex	r1, r0, [r10]
	cmp	r1, #0
	bne	.LBB1_411
@ %bb.412:
	dmb	ish
.LBB1_413:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r0, [r6]
	sub	r1, r0, #1
	strex	r2, r1, [r6]
	cmp	r2, #0
	bne	.LBB1_413
@ %bb.414:
	cmp	r0, #1
	dmb	ish
	bne	.LBB1_416
@ %bb.415:
	mov	r0, r6
	bl	_ZdlPv
.LBB1_416:
	ldr	r3, [sp, #112]
	cmp	r3, #0
	beq	.LBB1_418
@ %bb.417:
.Ltmp566:
	add	r0, sp, #104
	mov	r2, #3
	mov	r1, r0
	blx	r3
.Ltmp567:
.LBB1_418:
	ldrb	r0, [sp, #224]
	cmp	r0, #0
	ldrne	r0, [sp, #200]
	addne	r1, r8, #8
	cmpne	r0, r1
	beq	.LBB1_420
@ %bb.419:
	bl	_ZdlPv
.LBB1_420:
	add	r0, sp, #144
	bl	_ZNSt3anyD2Ev
	ldr	r0, [sp, #156]
	cmp	r0, #0
	beq	.LBB1_430
@ %bb.421:
	ldr	r2, .LCPI1_131
	add	r1, r0, #8
.LPC1_129:
	ldr	r2, [pc, r2]
	ldrb	r2, [r2]
	cmp	r2, #0
	beq	.LBB1_425
@ %bb.422:
	ldr	r2, [r1]
	sub	r3, r2, #1
	str	r3, [r1]
	b	.LBB1_428
	.p2align	2
@ %bb.423:
.LCPI1_192:
.Ltmp914:
	.long	_ZSt4cout(GOT_PREL)-((.LPC1_60+8)-.Ltmp914)
	.p2align	2
@ %bb.424:
.LCPI1_193:
	.long	.L.str.3-(.LPC1_61+8)
	.p2align	2
.LBB1_425:
	dmb	ish
.LBB1_426:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r1]
	sub	r3, r2, #1
	strex	r7, r3, [r1]
	cmp	r7, #0
	bne	.LBB1_426
@ %bb.427:
	dmb	ish
.LBB1_428:
	cmp	r2, #1
	bne	.LBB1_430
@ %bb.429:
	ldr	r1, [r0]
	ldr	r1, [r1, #12]
	blx	r1
.LBB1_430:
	add	r0, sp, #168
	bl	_ZNSt6atomicISt10shared_ptrIiEED2Ev
	add	r0, sp, #184
	bl	_ZNSt12__shared_ptrIiLN9__gnu_cxx12_Lock_policyE2EED2Ev
	ldr	r0, [sp, #196]
	bl	_ZdlPv
	mov	r0, r9
	bl	_ZdlPv
	add	r0, sp, #328
	bl	_ZNSt3pmr15memory_resourceD2Ev
.Ltmp569:
	add	lr, sp, #5120
	add	r0, lr, #228
	bl	_ZNSt13random_device7_M_finiEv
.Ltmp570:
@ %bb.431:
	add	lr, sp, #4096
	add	r0, lr, #3760
	bl	_ZNSt14__basic_futureIiED2Ev
	add	lr, sp, #7168
	add	r0, lr, #696
	bl	_ZNSt13packaged_taskIFiiEED2Ev
	add	r0, sp, #7872
	bl	_ZNSt14__basic_futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev
	add	lr, sp, #7168
	add	r0, lr, #712
	bl	_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev
	add	lr, sp, #7168
	add	r0, lr, #724
	bl	_ZNSt14__basic_futureIiED2Ev
	mov	r0, #0
	add	sp, sp, #820
	add	sp, sp, #7168
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB1_432:
.Ltmp571:
	bl	__clang_call_terminate
.LBB1_433:
.Ltmp568:
	bl	__clang_call_terminate
.LBB1_434:
.Ltmp559:
	b	.LBB1_440
.LBB1_435:
.Ltmp553:
.Ltmp554:
	bl	__cxa_end_catch
.Ltmp555:
	b	.LBB1_440
.LBB1_436:
.Ltmp542:
	b	.LBB1_440
.LBB1_437:
.Ltmp537:
.Ltmp538:
	bl	__cxa_end_catch
.Ltmp539:
	b	.LBB1_440
.LBB1_438:
.Ltmp529:
	b	.LBB1_440
.LBB1_439:
.Ltmp524:
.Ltmp525:
	bl	__cxa_end_catch
.Ltmp526:
.LBB1_440:
	add	r0, sp, #296
	bl	_ZNSt13stop_callbackIZ4mainE3$_0ED2Ev
	dmb	ish
.LBB1_441:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r0, [r10]
	sub	r0, r0, #4
	strex	r1, r0, [r10]
	cmp	r1, #0
	bne	.LBB1_441
@ %bb.442:
	dmb	ish
.LBB1_443:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r0, [r6]
	sub	r1, r0, #1
	strex	r2, r1, [r6]
	cmp	r2, #0
	bne	.LBB1_443
@ %bb.444:
	cmp	r0, #1
	dmb	ish
	bne	.LBB1_468
@ %bb.445:
	mov	r0, r6
	b	.LBB1_455
.LBB1_446:
.Ltmp516:
	b	.LBB1_468
.LBB1_447:
.Ltmp513:
	ldr	r0, [sp, #76]
	add	r1, r7, #8
	cmp	r0, r1
	beq	.LBB1_451
@ %bb.448:
	bl	_ZdlPv
	b	.LBB1_451
.LBB1_449:
.Ltmp508:
	b	.LBB1_451
.LBB1_450:
.Ltmp505:
.LBB1_451:
	ldr	r0, [sp, #272]
	add	r1, r6, #8
	cmp	r0, r1
	beq	.LBB1_454
@ %bb.452:
	bl	_ZdlPv
	b	.LBB1_454
.LBB1_453:
.Ltmp502:
.LBB1_454:
	ldr	r0, [sp, #296]
	add	r1, r5, #8
	cmp	r0, r1
	beq	.LBB1_468
.LBB1_455:
	bl	_ZdlPv
	b	.LBB1_468
.LBB1_456:
.Ltmp499:
	b	.LBB1_468
.LBB1_457:
.Ltmp496:
	b	.LBB1_468
.LBB1_458:
.Ltmp493:
	b	.LBB1_468
	.p2align	2
@ %bb.459:
.LCPI1_194:
.Ltmp915:
	.long	_ZSt4cout(GOT_PREL)-((.LPC1_62+8)-.Ltmp915)
	.p2align	2
@ %bb.460:
.LCPI1_195:
	.long	.L.str.5-(.LPC1_63+8)
	.p2align	2
.LBB1_461:
.Ltmp488:
.Ltmp489:
	bl	__cxa_end_catch
.Ltmp490:
	b	.LBB1_468
.LBB1_462:
.Ltmp477:
	b	.LBB1_468
.LBB1_463:
.Ltmp472:
.Ltmp473:
	bl	__cxa_end_catch
.Ltmp474:
	b	.LBB1_468
.LBB1_464:
.Ltmp429:
	b	.LBB1_468
.LBB1_465:
.Ltmp422:
	b	.LBB1_468
.LBB1_466:
.Ltmp417:
	b	.LBB1_468
.LBB1_467:
.Ltmp412:
.Ltmp413:
	bl	__cxa_end_catch
.Ltmp414:
.LBB1_468:
	ldr	r3, [sp, #112]
	cmp	r3, #0
	beq	.LBB1_475
@ %bb.469:
.Ltmp560:
	add	r0, sp, #104
	mov	r2, #3
	mov	r1, r0
	blx	r3
.Ltmp561:
	b	.LBB1_475
.LBB1_470:
.Ltmp562:
	bl	__clang_call_terminate
.LBB1_471:
.Ltmp404:
	b	.LBB1_475
.LBB1_472:
.Ltmp399:
.Ltmp400:
	bl	__cxa_end_catch
.Ltmp401:
	b	.LBB1_475
.LBB1_473:
.Ltmp391:
	b	.LBB1_475
.LBB1_474:
.Ltmp386:
.Ltmp387:
	bl	__cxa_end_catch
.Ltmp388:
.LBB1_475:
	ldrb	r0, [sp, #224]
	cmp	r0, #0
	beq	.LBB1_481
@ %bb.476:
	ldr	r0, [sp, #200]
	add	r1, r8, #8
	cmp	r0, r1
	beq	.LBB1_481
@ %bb.477:
	bl	_ZdlPv
	b	.LBB1_481
.LBB1_478:
.Ltmp378:
	b	.LBB1_481
.LBB1_479:
.Ltmp375:
	b	.LBB1_481
.LBB1_480:
.Ltmp370:
.Ltmp371:
	bl	__cxa_end_catch
.Ltmp372:
.LBB1_481:
	add	r0, sp, #144
	bl	_ZNSt3anyD2Ev
	b	.LBB1_486
.LBB1_482:
.Ltmp362:
	b	.LBB1_486
	.p2align	2
@ %bb.483:
.LCPI1_196:
.Ltmp916:
	.long	_ZSt4cout(GOT_PREL)-((.LPC1_64+8)-.Ltmp916)
	.p2align	2
@ %bb.484:
.LCPI1_197:
	.long	.L.str.3-(.LPC1_65+8)
	.p2align	2
.LBB1_485:
.Ltmp357:
.Ltmp358:
	bl	__cxa_end_catch
.Ltmp359:
.LBB1_486:
	ldr	r0, [sp, #156]
	cmp	r0, #0
	beq	.LBB1_497
@ %bb.487:
	ldr	r2, .LCPI1_132
	add	r1, r0, #8
.LPC1_130:
	ldr	r2, [pc, r2]
	ldrb	r2, [r2]
	cmp	r2, #0
	bne	.LBB1_493
@ %bb.488:
	dmb	ish
.LBB1_489:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r1]
	sub	r3, r2, #1
	strex	r7, r3, [r1]
	cmp	r7, #0
	bne	.LBB1_489
@ %bb.490:
	dmb	ish
	b	.LBB1_494
	.p2align	2
@ %bb.491:
.LCPI1_198:
.Ltmp917:
	.long	_ZSt4cout(GOT_PREL)-((.LPC1_66+8)-.Ltmp917)
	.p2align	2
@ %bb.492:
.LCPI1_199:
	.long	.L.str.5-(.LPC1_67+8)
	.p2align	2
.LBB1_493:
	ldr	r2, [r1]
	sub	r3, r2, #1
	str	r3, [r1]
.LBB1_494:
	cmp	r2, #1
	bne	.LBB1_497
@ %bb.495:
	ldr	r1, [r0]
	ldr	r1, [r1, #12]
	blx	r1
	b	.LBB1_497
.LBB1_496:
.Ltmp349:
	add	r0, sp, #200
	bl	_ZNSt12__shared_ptrIiLN9__gnu_cxx12_Lock_policyE2EED2Ev
.LBB1_497:
	add	r0, sp, #168
	bl	_ZNSt6atomicISt10shared_ptrIiEED2Ev
	b	.LBB1_503
.LBB1_498:
.Ltmp344:
	add	r0, sp, #200
	bl	_ZNSt12__shared_ptrIiLN9__gnu_cxx12_Lock_policyE2EED2Ev
	b	.LBB1_503
.LBB1_499:
.Ltmp339:
	b	.LBB1_503
.LBB1_500:
.Ltmp336:
	add	r0, sp, #176
	bl	_ZNSt12__shared_ptrIiLN9__gnu_cxx12_Lock_policyE2EED2Ev
	b	.LBB1_503
	.p2align	2
@ %bb.501:
.LCPI1_200:
	.long	.L.str.5-(.LPC1_68+8)
	.p2align	2
.LBB1_502:
.Ltmp333:
.LBB1_503:
	add	r0, sp, #184
	bl	_ZNSt12__shared_ptrIiLN9__gnu_cxx12_Lock_policyE2EED2Ev
	b	.LBB1_517
.LBB1_504:
.Ltmp330:
	b	.LBB1_517
.LBB1_505:
.Ltmp327:
	b	.LBB1_517
.LBB1_506:
.Ltmp322:
.Ltmp323:
	bl	__cxa_end_catch
.Ltmp324:
	b	.LBB1_517
.LBB1_507:
.Ltmp311:
	b	.LBB1_517
.LBB1_508:
.Ltmp306:
.Ltmp307:
	bl	__cxa_end_catch
.Ltmp308:
	b	.LBB1_517
.LBB1_509:
.Ltmp295:
	b	.LBB1_511
.LBB1_510:
.Ltmp290:
.LBB1_511:
	ldr	r0, [sp, #200]
	add	r1, r8, #8
	cmp	r0, r1
	beq	.LBB1_517
@ %bb.512:
	bl	_ZdlPv
	b	.LBB1_517
.LBB1_513:
.Ltmp283:
	b	.LBB1_517
.LBB1_514:
.Ltmp280:
	b	.LBB1_517
.LBB1_515:
.Ltmp275:
	b	.LBB1_517
.LBB1_516:
.Ltmp270:
.LBB1_517:
	ldr	r0, [sp, #196]
	b	.LBB1_524
.LBB1_518:
.Ltmp265:
	add	r0, sp, #76
	bl	_ZNSt6gsliceD2Ev
	b	.LBB1_521
	.p2align	2
@ %bb.519:
.LCPI1_201:
	.long	.L.str.3-(.LPC1_69+8)
	.p2align	2
.LBB1_520:
.Ltmp262:
.LBB1_521:
	ldr	r0, [sp, #276]
	bl	_ZdlPv
	b	.LBB1_523
.LBB1_522:
.Ltmp259:
.LBB1_523:
	ldr	r0, [sp, #300]
.LBB1_524:
	bl	_ZdlPv
	b	.LBB1_526
.LBB1_525:
.Ltmp256:
.LBB1_526:
	mov	r0, r9
	bl	_ZdlPv
	b	.LBB1_557
.LBB1_527:
.Ltmp253:
	b	.LBB1_557
.LBB1_528:
.Ltmp250:
	b	.LBB1_557
	.p2align	2
@ %bb.529:
.LCPI1_202:
	.long	.L.str.6-(.LPC1_70+8)
	.p2align	2
.LBB1_530:
.Ltmp245:
.Ltmp246:
	bl	__cxa_end_catch
.Ltmp247:
	b	.LBB1_557
.LBB1_531:
.Ltmp237:
	b	.LBB1_557
.LBB1_532:
.Ltmp230:
	b	.LBB1_536
	.p2align	2
@ %bb.533:
.LCPI1_203:
.Ltmp918:
	.long	_ZTISt12system_error(GOT_PREL)-((.LPC1_71+8)-.Ltmp918)
	.p2align	2
@ %bb.534:
.LCPI1_204:
.Ltmp919:
	.long	_ZNSt12system_errorD1Ev(GOT_PREL)-((.LPC1_72+8)-.Ltmp919)
	.p2align	2
.LBB1_535:
.Ltmp221:
.LBB1_536:
	add	r0, sp, #296
	bl	_ZNSt7__cxx1110_List_baseIiNSt3pmr21polymorphic_allocatorIiEEED2Ev
	b	.LBB1_539
.LBB1_537:
.Ltmp218:
	b	.LBB1_539
.LBB1_538:
.Ltmp213:
.LBB1_539:
	add	r0, sp, #200
	bl	_ZNSt3pmr26synchronized_pool_resourceD1Ev
	b	.LBB1_557
.LBB1_540:
.Ltmp208:
	b	.LBB1_557
.LBB1_541:
.Ltmp201:
	b	.LBB1_550
.LBB1_542:
.Ltmp194:
	b	.LBB1_550
.LBB1_543:
.Ltmp189:
	b	.LBB1_550
.LBB1_544:
.Ltmp182:
	b	.LBB1_550
.LBB1_545:
.Ltmp179:
	b	.LBB1_550
.LBB1_546:
.Ltmp176:
	ldr	r0, [sp, #272]
	cmp	r0, r7
	beq	.LBB1_550
@ %bb.547:
	bl	_ZdlPv
	b	.LBB1_550
	.p2align	2
@ %bb.548:
.LCPI1_205:
.Ltmp920:
	.long	_ZSt4cout(GOT_PREL)-((.LPC1_73+8)-.Ltmp920)
	.p2align	2
.LBB1_549:
.Ltmp171:
.LBB1_550:
	add	r0, sp, #296
	bl	_ZNSt3mapIiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEESt4lessIiENS5_ISt4pairIKiS7_EEEED2Ev
	add	r0, sp, #200
	bl	_ZNSt3pmr28unsynchronized_pool_resourceD1Ev
	b	.LBB1_557
	.p2align	2
@ %bb.551:
.LCPI1_206:
	.long	.L.str.3-(.LPC1_74+8)
	.p2align	2
.LBB1_552:
.Ltmp168:
	b	.LBB1_557
.LBB1_553:
.Ltmp157:
	b	.LBB1_556
	.p2align	2
@ %bb.554:
.LCPI1_207:
.Ltmp921:
	.long	_ZSt4cout(GOT_PREL)-((.LPC1_75+8)-.Ltmp921)
	.p2align	2
.LBB1_555:
.Ltmp152:
.LBB1_556:
	add	r0, sp, #296
	bl	_ZNSt6vectorIiNSt3pmr21polymorphic_allocatorIiEEED2Ev
	add	r0, sp, #200
	bl	_ZNSt3pmr25monotonic_buffer_resourceD1Ev
.LBB1_557:
	add	r0, sp, #328
	bl	_ZNSt3pmr15memory_resourceD2Ev
	b	.LBB1_565
.LBB1_558:
.Ltmp149:
	b	.LBB1_565
	.p2align	2
@ %bb.559:
.LCPI1_208:
	.long	.L.str.7-(.LPC1_76+8)
	.p2align	2
.LBB1_560:
.Ltmp142:
	b	.LBB1_565
.LBB1_561:
.Ltmp135:
	b	.LBB1_565
.LBB1_562:
.Ltmp128:
	b	.LBB1_565
.LBB1_563:
.Ltmp121:
	b	.LBB1_565
.LBB1_564:
.Ltmp114:
.LBB1_565:
.Ltmp563:
	add	lr, sp, #5120
	add	r0, lr, #228
	bl	_ZNSt13random_device7_M_finiEv
.Ltmp564:
	b	.LBB1_570
.LBB1_566:
.Ltmp565:
	bl	__clang_call_terminate
.LBB1_567:
.Ltmp99:
	b	.LBB1_570
.LBB1_568:
.Ltmp96:
	b	.LBB1_570
.LBB1_569:
.Ltmp574:
.LBB1_570:
	add	lr, sp, #4096
	add	r0, lr, #3760
	bl	_ZNSt14__basic_futureIiED2Ev
	b	.LBB1_574
	.p2align	2
@ %bb.571:
.LCPI1_209:
.Ltmp922:
	.long	_ZSt4cout(GOT_PREL)-((.LPC1_77+8)-.Ltmp922)
	.p2align	2
@ %bb.572:
.LCPI1_210:
	.long	.L.str.7-(.LPC1_78+8)
	.p2align	2
.LBB1_573:
.Ltmp83:
.LBB1_574:
	add	lr, sp, #7168
	add	r0, lr, #696
	bl	_ZNSt13packaged_taskIFiiEED2Ev
	b	.LBB1_599
.LBB1_575:
.Ltmp80:
	b	.LBB1_599
	.p2align	2
@ %bb.576:
.LCPI1_211:
	.long	_ZTVSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE-(.LPC1_79+8)
	.p2align	2
.LBB1_577:
.Ltmp63:
	mov	r4, r0
	add	r0, sp, #2848
	mov	r5, r1
	bl	_ZNSt14__basic_futureIiED2Ev
	b	.LBB1_579
.LBB1_578:
.Ltmp60:
	mov	r5, r1
	mov	r4, r0
.LBB1_579:
	add	r0, sp, #344
	bl	_ZNSt7promiseIiED2Ev
	b	.LBB1_583
	.p2align	2
@ %bb.580:
.LCPI1_212:
.Ltmp923:
	.long	_ZSt4cout(GOT_PREL)-((.LPC1_80+8)-.Ltmp923)
	.p2align	2
@ %bb.581:
.LCPI1_213:
	.long	.L.str.3-(.LPC1_81+8)
	.p2align	2
.LBB1_582:
.Ltmp57:
	mov	r5, r1
	mov	r4, r0
.LBB1_583:
	cmp	r5, #2
	bne	.LBB1_599
@ %bb.584:
	mov	r0, r4
	bl	__cxa_begin_catch
	mov	r4, r0
	ldr	r0, [r0]
	ldr	r1, [r0, #8]
	mov	r0, r4
	blx	r1
	mov	r1, r0
.Ltmp64:
	ldr	r0, .LCPI1_26
.LPC1_24:
	ldr	r0, [pc, r0]
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
.Ltmp65:
@ %bb.585:
.Ltmp66:
	ldr	r1, .LCPI1_27
	mov	r2, #1
	mov	r5, r0
.LPC1_25:
	add	r1, pc, r1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp67:
@ %bb.586:
.Ltmp68:
	add	r1, r4, #8
	mov	r0, r5
	bl	_ZStlsIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_RKSt10error_code
.Ltmp69:
@ %bb.587:
.Ltmp70:
	ldr	r1, .LCPI1_28
	mov	r2, #1
.LPC1_26:
	add	r1, pc, r1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp71:
@ %bb.588:
.Ltmp75:
	bl	__cxa_end_catch
.Ltmp76:
	b	.LBB1_56
.LBB1_589:
.Ltmp77:
	b	.LBB1_599
.LBB1_590:
.Ltmp72:
.Ltmp73:
	bl	__cxa_end_catch
.Ltmp74:
	b	.LBB1_599
.LBB1_591:
.Ltmp556:
	bl	__clang_call_terminate
.LBB1_592:
.Ltmp54:
	b	.LBB1_595
.LBB1_593:
.Ltmp49:
	b	.LBB1_599
.LBB1_594:
.Ltmp46:
.LBB1_595:
	ldr	r0, [sp, #344]
	add	r1, r4, #8
	cmp	r0, r1
	beq	.LBB1_599
@ %bb.596:
	bl	_ZdlPv
	b	.LBB1_599
	.p2align	2
@ %bb.597:
.LCPI1_214:
.Ltmp924:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC1_82+8)-.Ltmp924)
	.p2align	2
.LBB1_598:
.Ltmp43:
.LBB1_599:
	add	r0, sp, #7872
	bl	_ZNSt14__basic_futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev
	b	.LBB1_601
.LBB1_600:
.Ltmp40:
.LBB1_601:
	add	lr, sp, #7168
	add	r0, lr, #712
	bl	_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev
	b	.LBB1_605
.LBB1_602:
.Ltmp37:
	b	.LBB1_605
.LBB1_603:
.Ltmp27:
	bl	__cxa_end_catch
	bl	__cxa_end_cleanup
.LBB1_604:
.Ltmp34:
.LBB1_605:
	add	lr, sp, #7168
	add	r0, lr, #724
	bl	_ZNSt14__basic_futureIiED2Ev
	bl	__cxa_end_cleanup
.LBB1_606:
.Ltmp17:
	b	.LBB1_608
.LBB1_607:
.Ltmp14:
.LBB1_608:
	mov	r0, #0
	str	r0, [r8]
	str	r0, [r6]
	bl	__cxa_end_cleanup
.LBB1_609:
.Ltmp11:
	add	lr, sp, #4096
	add	r0, lr, #3808
	bl	pthread_rwlock_unlock
	b	.LBB1_611
.LBB1_610:
.Ltmp8:
.LBB1_611:
	add	lr, sp, #4096
	add	r0, lr, #3808
	bl	pthread_rwlock_unlock
	bl	__cxa_end_cleanup
.LBB1_612:
.Ltmp5:
	cmp	r4, #0
	beq	.LBB1_616
.LBB1_613:
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.614:
.LCPI1_215:
.Ltmp925:
	.long	_ZSt4cout(GOT_PREL)-((.LPC1_83+8)-.Ltmp925)
	.p2align	2
.LBB1_615:
.Ltmp2:
.LBB1_616:
	add	lr, sp, #7168
	add	r0, lr, #792
	bl	pthread_mutex_unlock
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.617:
.LCPI1_216:
	.long	.L.str.3-(.LPC1_84+8)
	.p2align	2
@ %bb.618:
.LCPI1_26:
.Ltmp926:
	.long	_ZSt4cout(GOT_PREL)-((.LPC1_24+8)-.Ltmp926)
.LCPI1_27:
	.long	.L.str.5-(.LPC1_25+8)
.LCPI1_28:
	.long	.L.str.3-(.LPC1_26+8)
.LCPI1_87:
.Ltmp927:
	.long	_ZSt4cout(GOT_PREL)-((.LPC1_85+8)-.Ltmp927)
.LCPI1_88:
	.long	.L.str.3-(.LPC1_86+8)
.LCPI1_89:
	.long	_ZNSt3any17_Manager_internalIiE9_S_manageENS_3_OpEPKS_PNS_4_ArgE-(.LPC1_87+8)
.LCPI1_90:
.Ltmp928:
	.long	_ZSt4cout(GOT_PREL)-((.LPC1_88+8)-.Ltmp928)
.LCPI1_91:
	.long	.L.str.3-(.LPC1_89+8)
.LCPI1_92:
	.long	.L.str.8-(.LPC1_90+8)
.LCPI1_93:
.Ltmp929:
	.long	_ZSt4cout(GOT_PREL)-((.LPC1_91+8)-.Ltmp929)
.LCPI1_94:
	.long	.L.str.3-(.LPC1_92+8)
.LCPI1_95:
.Ltmp930:
	.long	_ZSt4cout(GOT_PREL)-((.LPC1_93+8)-.Ltmp930)
.LCPI1_96:
	.long	.L.str.3-(.LPC1_94+8)
.LCPI1_97:
.Ltmp931:
	.long	_ZSt4cout(GOT_PREL)-((.LPC1_95+8)-.Ltmp931)
.LCPI1_98:
	.long	.L.str.3-(.LPC1_96+8)
.LCPI1_99:
.Ltmp932:
	.long	_ZSt4cout(GOT_PREL)-((.LPC1_97+8)-.Ltmp932)
.LCPI1_100:
	.long	.L.str.5-(.LPC1_98+8)
.LCPI1_101:
	.long	.L.str.9-(.LPC1_99+8)
.LCPI1_102:
	.long	.L.str.3-(.LPC1_100+8)
.LCPI1_103:
	.long	.L.str.10-(.LPC1_101+8)
.LCPI1_104:
.Ltmp933:
	.long	_ZSt4cout(GOT_PREL)-((.LPC1_102+8)-.Ltmp933)
.LCPI1_105:
	.long	.L.str.11-(.LPC1_103+8)
.LCPI1_106:
	.long	.L.str.12-(.LPC1_104+8)
.LCPI1_107:
	.long	.L.str.13-(.LPC1_105+8)
.LCPI1_108:
	.long	.L.str.14-(.LPC1_106+8)
.LCPI1_109:
.Ltmp934:
	.long	_ZSt4cout(GOT_PREL)-((.LPC1_107+8)-.Ltmp934)
.LCPI1_110:
	.long	.L.str.3-(.LPC1_108+8)
.LCPI1_111:
	.long	.L.str.15-(.LPC1_109+8)
.LCPI1_112:
.Ltmp935:
	.long	_ZSt4cout(GOT_PREL)-((.LPC1_110+8)-.Ltmp935)
.LCPI1_113:
	.long	.L.str.3-(.LPC1_111+8)
.LCPI1_114:
.Ltmp936:
	.long	_ZSt4cout(GOT_PREL)-((.LPC1_112+8)-.Ltmp936)
.LCPI1_115:
	.long	.L.str.3-(.LPC1_113+8)
.LCPI1_116:
.Ltmp937:
	.long	vsnprintf(GOT_PREL)-((.LPC1_114+8)-.Ltmp937)
.LCPI1_117:
	.long	.L.str.33-(.LPC1_115+8)
.LCPI1_118:
.Ltmp938:
	.long	_ZSt4cout(GOT_PREL)-((.LPC1_116+8)-.Ltmp938)
.LCPI1_119:
.Ltmp939:
	.long	vswprintf(GOT_PREL)-((.LPC1_117+8)-.Ltmp939)
.LCPI1_120:
	.long	.L.str.34-(.LPC1_118+8)
.LCPI1_121:
	.long	.L.str.3-(.LPC1_119+8)
.LCPI1_122:
	.long	.L.str.35-(.LPC1_120+8)
.LCPI1_123:
.Ltmp940:
	.long	_ZSt4cout(GOT_PREL)-((.LPC1_121+8)-.Ltmp940)
.LCPI1_124:
	.long	.L.str.3-(.LPC1_122+8)
.LCPI1_125:
	.long	.L.str.36-(.LPC1_123+8)
.LCPI1_126:
.Ltmp941:
	.long	_ZSt4cout(GOT_PREL)-((.LPC1_124+8)-.Ltmp941)
.LCPI1_127:
	.long	.L.str.3-(.LPC1_125+8)
.LCPI1_128:
	.long	.L.str.16-(.LPC1_126+8)
.LCPI1_129:
.Ltmp942:
	.long	_ZSt4cout(GOT_PREL)-((.LPC1_127+8)-.Ltmp942)
.LCPI1_130:
	.long	.L.str.3-(.LPC1_128+8)
.LCPI1_131:
.Ltmp943:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC1_129+8)-.Ltmp943)
.LCPI1_132:
.Ltmp944:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC1_130+8)-.Ltmp944)
.Lfunc_end1:
	.size	main, .Lfunc_end1-main
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table1:
.Lexception0:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	0                               @ @TType Encoding = absptr
	.uleb128 .Lttbase0-.Lttbaseref0
.Lttbaseref0:
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end0-.Lcst_begin0
.Lcst_begin0:
	.uleb128 .Lfunc_begin0-.Lfunc_begin0    @ >> Call Site 1 <<
	.uleb128 .Ltmp0-.Lfunc_begin0           @   Call between .Lfunc_begin0 and .Ltmp0
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp0-.Lfunc_begin0           @ >> Call Site 2 <<
	.uleb128 .Ltmp1-.Ltmp0                  @   Call between .Ltmp0 and .Ltmp1
	.uleb128 .Ltmp2-.Lfunc_begin0           @     jumps to .Ltmp2
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp3-.Lfunc_begin0           @ >> Call Site 3 <<
	.uleb128 .Ltmp4-.Ltmp3                  @   Call between .Ltmp3 and .Ltmp4
	.uleb128 .Ltmp5-.Lfunc_begin0           @     jumps to .Ltmp5
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp4-.Lfunc_begin0           @ >> Call Site 4 <<
	.uleb128 .Ltmp6-.Ltmp4                  @   Call between .Ltmp4 and .Ltmp6
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp6-.Lfunc_begin0           @ >> Call Site 5 <<
	.uleb128 .Ltmp7-.Ltmp6                  @   Call between .Ltmp6 and .Ltmp7
	.uleb128 .Ltmp8-.Lfunc_begin0           @     jumps to .Ltmp8
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp9-.Lfunc_begin0           @ >> Call Site 6 <<
	.uleb128 .Ltmp10-.Ltmp9                 @   Call between .Ltmp9 and .Ltmp10
	.uleb128 .Ltmp11-.Lfunc_begin0          @     jumps to .Ltmp11
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp10-.Lfunc_begin0          @ >> Call Site 7 <<
	.uleb128 .Ltmp12-.Ltmp10                @   Call between .Ltmp10 and .Ltmp12
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp12-.Lfunc_begin0          @ >> Call Site 8 <<
	.uleb128 .Ltmp13-.Ltmp12                @   Call between .Ltmp12 and .Ltmp13
	.uleb128 .Ltmp14-.Lfunc_begin0          @     jumps to .Ltmp14
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp18-.Lfunc_begin0          @ >> Call Site 9 <<
	.uleb128 .Ltmp19-.Ltmp18                @   Call between .Ltmp18 and .Ltmp19
	.uleb128 .Ltmp22-.Lfunc_begin0          @     jumps to .Ltmp22
	.byte	3                               @   On action: 2
	.uleb128 .Ltmp15-.Lfunc_begin0          @ >> Call Site 10 <<
	.uleb128 .Ltmp16-.Ltmp15                @   Call between .Ltmp15 and .Ltmp16
	.uleb128 .Ltmp17-.Lfunc_begin0          @     jumps to .Ltmp17
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp16-.Lfunc_begin0          @ >> Call Site 11 <<
	.uleb128 .Ltmp20-.Ltmp16                @   Call between .Ltmp16 and .Ltmp20
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp20-.Lfunc_begin0          @ >> Call Site 12 <<
	.uleb128 .Ltmp21-.Ltmp20                @   Call between .Ltmp20 and .Ltmp21
	.uleb128 .Ltmp22-.Lfunc_begin0          @     jumps to .Ltmp22
	.byte	3                               @   On action: 2
	.uleb128 .Ltmp21-.Lfunc_begin0          @ >> Call Site 13 <<
	.uleb128 .Ltmp23-.Ltmp21                @   Call between .Ltmp21 and .Ltmp23
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp23-.Lfunc_begin0          @ >> Call Site 14 <<
	.uleb128 .Ltmp26-.Ltmp23                @   Call between .Ltmp23 and .Ltmp26
	.uleb128 .Ltmp27-.Lfunc_begin0          @     jumps to .Ltmp27
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp26-.Lfunc_begin0          @ >> Call Site 15 <<
	.uleb128 .Ltmp28-.Ltmp26                @   Call between .Ltmp26 and .Ltmp28
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp28-.Lfunc_begin0          @ >> Call Site 16 <<
	.uleb128 .Ltmp33-.Ltmp28                @   Call between .Ltmp28 and .Ltmp33
	.uleb128 .Ltmp34-.Lfunc_begin0          @     jumps to .Ltmp34
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp35-.Lfunc_begin0          @ >> Call Site 17 <<
	.uleb128 .Ltmp36-.Ltmp35                @   Call between .Ltmp35 and .Ltmp36
	.uleb128 .Ltmp37-.Lfunc_begin0          @     jumps to .Ltmp37
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp38-.Lfunc_begin0          @ >> Call Site 18 <<
	.uleb128 .Ltmp39-.Ltmp38                @   Call between .Ltmp38 and .Ltmp39
	.uleb128 .Ltmp40-.Lfunc_begin0          @     jumps to .Ltmp40
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp41-.Lfunc_begin0          @ >> Call Site 19 <<
	.uleb128 .Ltmp42-.Ltmp41                @   Call between .Ltmp41 and .Ltmp42
	.uleb128 .Ltmp43-.Lfunc_begin0          @     jumps to .Ltmp43
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp44-.Lfunc_begin0          @ >> Call Site 20 <<
	.uleb128 .Ltmp45-.Ltmp44                @   Call between .Ltmp44 and .Ltmp45
	.uleb128 .Ltmp46-.Lfunc_begin0          @     jumps to .Ltmp46
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp47-.Lfunc_begin0          @ >> Call Site 21 <<
	.uleb128 .Ltmp48-.Ltmp47                @   Call between .Ltmp47 and .Ltmp48
	.uleb128 .Ltmp49-.Lfunc_begin0          @     jumps to .Ltmp49
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp50-.Lfunc_begin0          @ >> Call Site 22 <<
	.uleb128 .Ltmp53-.Ltmp50                @   Call between .Ltmp50 and .Ltmp53
	.uleb128 .Ltmp54-.Lfunc_begin0          @     jumps to .Ltmp54
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp55-.Lfunc_begin0          @ >> Call Site 23 <<
	.uleb128 .Ltmp56-.Ltmp55                @   Call between .Ltmp55 and .Ltmp56
	.uleb128 .Ltmp57-.Lfunc_begin0          @     jumps to .Ltmp57
	.byte	5                               @   On action: 3
	.uleb128 .Ltmp58-.Lfunc_begin0          @ >> Call Site 24 <<
	.uleb128 .Ltmp59-.Ltmp58                @   Call between .Ltmp58 and .Ltmp59
	.uleb128 .Ltmp60-.Lfunc_begin0          @     jumps to .Ltmp60
	.byte	5                               @   On action: 3
	.uleb128 .Ltmp61-.Lfunc_begin0          @ >> Call Site 25 <<
	.uleb128 .Ltmp62-.Ltmp61                @   Call between .Ltmp61 and .Ltmp62
	.uleb128 .Ltmp63-.Lfunc_begin0          @     jumps to .Ltmp63
	.byte	5                               @   On action: 3
	.uleb128 .Ltmp78-.Lfunc_begin0          @ >> Call Site 26 <<
	.uleb128 .Ltmp79-.Ltmp78                @   Call between .Ltmp78 and .Ltmp79
	.uleb128 .Ltmp80-.Lfunc_begin0          @     jumps to .Ltmp80
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp81-.Lfunc_begin0          @ >> Call Site 27 <<
	.uleb128 .Ltmp82-.Ltmp81                @   Call between .Ltmp81 and .Ltmp82
	.uleb128 .Ltmp83-.Lfunc_begin0          @     jumps to .Ltmp83
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp572-.Lfunc_begin0         @ >> Call Site 28 <<
	.uleb128 .Ltmp91-.Ltmp572               @   Call between .Ltmp572 and .Ltmp91
	.uleb128 .Ltmp574-.Lfunc_begin0         @     jumps to .Ltmp574
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp92-.Lfunc_begin0          @ >> Call Site 29 <<
	.uleb128 .Ltmp95-.Ltmp92                @   Call between .Ltmp92 and .Ltmp95
	.uleb128 .Ltmp96-.Lfunc_begin0          @     jumps to .Ltmp96
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp97-.Lfunc_begin0          @ >> Call Site 30 <<
	.uleb128 .Ltmp98-.Ltmp97                @   Call between .Ltmp97 and .Ltmp98
	.uleb128 .Ltmp99-.Lfunc_begin0          @     jumps to .Ltmp99
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp100-.Lfunc_begin0         @ >> Call Site 31 <<
	.uleb128 .Ltmp113-.Ltmp100              @   Call between .Ltmp100 and .Ltmp113
	.uleb128 .Ltmp114-.Lfunc_begin0         @     jumps to .Ltmp114
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp115-.Lfunc_begin0         @ >> Call Site 32 <<
	.uleb128 .Ltmp120-.Ltmp115              @   Call between .Ltmp115 and .Ltmp120
	.uleb128 .Ltmp121-.Lfunc_begin0         @     jumps to .Ltmp121
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp122-.Lfunc_begin0         @ >> Call Site 33 <<
	.uleb128 .Ltmp127-.Ltmp122              @   Call between .Ltmp122 and .Ltmp127
	.uleb128 .Ltmp128-.Lfunc_begin0         @     jumps to .Ltmp128
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp129-.Lfunc_begin0         @ >> Call Site 34 <<
	.uleb128 .Ltmp134-.Ltmp129              @   Call between .Ltmp129 and .Ltmp134
	.uleb128 .Ltmp135-.Lfunc_begin0         @     jumps to .Ltmp135
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp136-.Lfunc_begin0         @ >> Call Site 35 <<
	.uleb128 .Ltmp137-.Ltmp136              @   Call between .Ltmp136 and .Ltmp137
	.uleb128 .Ltmp142-.Lfunc_begin0         @     jumps to .Ltmp142
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp137-.Lfunc_begin0         @ >> Call Site 36 <<
	.uleb128 .Ltmp138-.Ltmp137              @   Call between .Ltmp137 and .Ltmp138
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp138-.Lfunc_begin0         @ >> Call Site 37 <<
	.uleb128 .Ltmp141-.Ltmp138              @   Call between .Ltmp138 and .Ltmp141
	.uleb128 .Ltmp142-.Lfunc_begin0         @     jumps to .Ltmp142
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp143-.Lfunc_begin0         @ >> Call Site 38 <<
	.uleb128 .Ltmp148-.Ltmp143              @   Call between .Ltmp143 and .Ltmp148
	.uleb128 .Ltmp149-.Lfunc_begin0         @     jumps to .Ltmp149
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp150-.Lfunc_begin0         @ >> Call Site 39 <<
	.uleb128 .Ltmp151-.Ltmp150              @   Call between .Ltmp150 and .Ltmp151
	.uleb128 .Ltmp152-.Lfunc_begin0         @     jumps to .Ltmp152
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp153-.Lfunc_begin0         @ >> Call Site 40 <<
	.uleb128 .Ltmp156-.Ltmp153              @   Call between .Ltmp153 and .Ltmp156
	.uleb128 .Ltmp157-.Lfunc_begin0         @     jumps to .Ltmp157
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp158-.Lfunc_begin0         @ >> Call Site 41 <<
	.uleb128 .Ltmp165-.Ltmp158              @   Call between .Ltmp158 and .Ltmp165
	.uleb128 .Ltmp237-.Lfunc_begin0         @     jumps to .Ltmp237
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp166-.Lfunc_begin0         @ >> Call Site 42 <<
	.uleb128 .Ltmp167-.Ltmp166              @   Call between .Ltmp166 and .Ltmp167
	.uleb128 .Ltmp168-.Lfunc_begin0         @     jumps to .Ltmp168
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp169-.Lfunc_begin0         @ >> Call Site 43 <<
	.uleb128 .Ltmp170-.Ltmp169              @   Call between .Ltmp169 and .Ltmp170
	.uleb128 .Ltmp171-.Lfunc_begin0         @     jumps to .Ltmp171
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp172-.Lfunc_begin0         @ >> Call Site 44 <<
	.uleb128 .Ltmp175-.Ltmp172              @   Call between .Ltmp172 and .Ltmp175
	.uleb128 .Ltmp176-.Lfunc_begin0         @     jumps to .Ltmp176
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp177-.Lfunc_begin0         @ >> Call Site 45 <<
	.uleb128 .Ltmp178-.Ltmp177              @   Call between .Ltmp177 and .Ltmp178
	.uleb128 .Ltmp179-.Lfunc_begin0         @     jumps to .Ltmp179
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp180-.Lfunc_begin0         @ >> Call Site 46 <<
	.uleb128 .Ltmp181-.Ltmp180              @   Call between .Ltmp180 and .Ltmp181
	.uleb128 .Ltmp182-.Lfunc_begin0         @     jumps to .Ltmp182
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp183-.Lfunc_begin0         @ >> Call Site 47 <<
	.uleb128 .Ltmp188-.Ltmp183              @   Call between .Ltmp183 and .Ltmp188
	.uleb128 .Ltmp189-.Lfunc_begin0         @     jumps to .Ltmp189
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp190-.Lfunc_begin0         @ >> Call Site 48 <<
	.uleb128 .Ltmp193-.Ltmp190              @   Call between .Ltmp190 and .Ltmp193
	.uleb128 .Ltmp194-.Lfunc_begin0         @     jumps to .Ltmp194
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp195-.Lfunc_begin0         @ >> Call Site 49 <<
	.uleb128 .Ltmp200-.Ltmp195              @   Call between .Ltmp195 and .Ltmp200
	.uleb128 .Ltmp201-.Lfunc_begin0         @     jumps to .Ltmp201
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp202-.Lfunc_begin0         @ >> Call Site 50 <<
	.uleb128 .Ltmp205-.Ltmp202              @   Call between .Ltmp202 and .Ltmp205
	.uleb128 .Ltmp237-.Lfunc_begin0         @     jumps to .Ltmp237
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp206-.Lfunc_begin0         @ >> Call Site 51 <<
	.uleb128 .Ltmp207-.Ltmp206              @   Call between .Ltmp206 and .Ltmp207
	.uleb128 .Ltmp208-.Lfunc_begin0         @     jumps to .Ltmp208
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp209-.Lfunc_begin0         @ >> Call Site 52 <<
	.uleb128 .Ltmp212-.Ltmp209              @   Call between .Ltmp209 and .Ltmp212
	.uleb128 .Ltmp213-.Lfunc_begin0         @     jumps to .Ltmp213
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp214-.Lfunc_begin0         @ >> Call Site 53 <<
	.uleb128 .Ltmp217-.Ltmp214              @   Call between .Ltmp214 and .Ltmp217
	.uleb128 .Ltmp218-.Lfunc_begin0         @     jumps to .Ltmp218
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp219-.Lfunc_begin0         @ >> Call Site 54 <<
	.uleb128 .Ltmp220-.Ltmp219              @   Call between .Ltmp219 and .Ltmp220
	.uleb128 .Ltmp221-.Lfunc_begin0         @     jumps to .Ltmp221
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp222-.Lfunc_begin0         @ >> Call Site 55 <<
	.uleb128 .Ltmp229-.Ltmp222              @   Call between .Ltmp222 and .Ltmp229
	.uleb128 .Ltmp230-.Lfunc_begin0         @     jumps to .Ltmp230
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp231-.Lfunc_begin0         @ >> Call Site 56 <<
	.uleb128 .Ltmp236-.Ltmp231              @   Call between .Ltmp231 and .Ltmp236
	.uleb128 .Ltmp237-.Lfunc_begin0         @     jumps to .Ltmp237
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp238-.Lfunc_begin0         @ >> Call Site 57 <<
	.uleb128 .Ltmp239-.Ltmp238              @   Call between .Ltmp238 and .Ltmp239
	.uleb128 .Ltmp240-.Lfunc_begin0         @     jumps to .Ltmp240
	.byte	7                               @   On action: 4
	.uleb128 .Ltmp239-.Lfunc_begin0         @ >> Call Site 58 <<
	.uleb128 .Ltmp241-.Ltmp239              @   Call between .Ltmp239 and .Ltmp241
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp241-.Lfunc_begin0         @ >> Call Site 59 <<
	.uleb128 .Ltmp244-.Ltmp241              @   Call between .Ltmp241 and .Ltmp244
	.uleb128 .Ltmp245-.Lfunc_begin0         @     jumps to .Ltmp245
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp248-.Lfunc_begin0         @ >> Call Site 60 <<
	.uleb128 .Ltmp249-.Ltmp248              @   Call between .Ltmp248 and .Ltmp249
	.uleb128 .Ltmp250-.Lfunc_begin0         @     jumps to .Ltmp250
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp251-.Lfunc_begin0         @ >> Call Site 61 <<
	.uleb128 .Ltmp252-.Ltmp251              @   Call between .Ltmp251 and .Ltmp252
	.uleb128 .Ltmp253-.Lfunc_begin0         @     jumps to .Ltmp253
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp254-.Lfunc_begin0         @ >> Call Site 62 <<
	.uleb128 .Ltmp255-.Ltmp254              @   Call between .Ltmp254 and .Ltmp255
	.uleb128 .Ltmp256-.Lfunc_begin0         @     jumps to .Ltmp256
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp257-.Lfunc_begin0         @ >> Call Site 63 <<
	.uleb128 .Ltmp258-.Ltmp257              @   Call between .Ltmp257 and .Ltmp258
	.uleb128 .Ltmp259-.Lfunc_begin0         @     jumps to .Ltmp259
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp260-.Lfunc_begin0         @ >> Call Site 64 <<
	.uleb128 .Ltmp261-.Ltmp260              @   Call between .Ltmp260 and .Ltmp261
	.uleb128 .Ltmp262-.Lfunc_begin0         @     jumps to .Ltmp262
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp263-.Lfunc_begin0         @ >> Call Site 65 <<
	.uleb128 .Ltmp264-.Ltmp263              @   Call between .Ltmp263 and .Ltmp264
	.uleb128 .Ltmp265-.Lfunc_begin0         @     jumps to .Ltmp265
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp266-.Lfunc_begin0         @ >> Call Site 66 <<
	.uleb128 .Ltmp269-.Ltmp266              @   Call between .Ltmp266 and .Ltmp269
	.uleb128 .Ltmp270-.Lfunc_begin0         @     jumps to .Ltmp270
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp271-.Lfunc_begin0         @ >> Call Site 67 <<
	.uleb128 .Ltmp274-.Ltmp271              @   Call between .Ltmp271 and .Ltmp274
	.uleb128 .Ltmp275-.Lfunc_begin0         @     jumps to .Ltmp275
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp276-.Lfunc_begin0         @ >> Call Site 68 <<
	.uleb128 .Ltmp279-.Ltmp276              @   Call between .Ltmp276 and .Ltmp279
	.uleb128 .Ltmp280-.Lfunc_begin0         @     jumps to .Ltmp280
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp281-.Lfunc_begin0         @ >> Call Site 69 <<
	.uleb128 .Ltmp282-.Ltmp281              @   Call between .Ltmp281 and .Ltmp282
	.uleb128 .Ltmp283-.Lfunc_begin0         @     jumps to .Ltmp283
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp284-.Lfunc_begin0         @ >> Call Site 70 <<
	.uleb128 .Ltmp287-.Ltmp284              @   Call between .Ltmp284 and .Ltmp287
	.uleb128 .Ltmp290-.Lfunc_begin0         @     jumps to .Ltmp290
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp287-.Lfunc_begin0         @ >> Call Site 71 <<
	.uleb128 .Ltmp288-.Ltmp287              @   Call between .Ltmp287 and .Ltmp288
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp288-.Lfunc_begin0         @ >> Call Site 72 <<
	.uleb128 .Ltmp289-.Ltmp288              @   Call between .Ltmp288 and .Ltmp289
	.uleb128 .Ltmp290-.Lfunc_begin0         @     jumps to .Ltmp290
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp291-.Lfunc_begin0         @ >> Call Site 73 <<
	.uleb128 .Ltmp294-.Ltmp291              @   Call between .Ltmp291 and .Ltmp294
	.uleb128 .Ltmp295-.Lfunc_begin0         @     jumps to .Ltmp295
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp294-.Lfunc_begin0         @ >> Call Site 74 <<
	.uleb128 .Ltmp296-.Ltmp294              @   Call between .Ltmp294 and .Ltmp296
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp296-.Lfunc_begin0         @ >> Call Site 75 <<
	.uleb128 .Ltmp297-.Ltmp296              @   Call between .Ltmp296 and .Ltmp297
	.uleb128 .Ltmp298-.Lfunc_begin0         @     jumps to .Ltmp298
	.byte	9                               @   On action: 5
	.uleb128 .Ltmp299-.Lfunc_begin0         @ >> Call Site 76 <<
	.uleb128 .Ltmp300-.Ltmp299              @   Call between .Ltmp299 and .Ltmp300
	.uleb128 .Ltmp301-.Lfunc_begin0         @     jumps to .Ltmp301
	.byte	9                               @   On action: 5
	.uleb128 .Ltmp300-.Lfunc_begin0         @ >> Call Site 77 <<
	.uleb128 .Ltmp302-.Ltmp300              @   Call between .Ltmp300 and .Ltmp302
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp302-.Lfunc_begin0         @ >> Call Site 78 <<
	.uleb128 .Ltmp305-.Ltmp302              @   Call between .Ltmp302 and .Ltmp305
	.uleb128 .Ltmp306-.Lfunc_begin0         @     jumps to .Ltmp306
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp309-.Lfunc_begin0         @ >> Call Site 79 <<
	.uleb128 .Ltmp310-.Ltmp309              @   Call between .Ltmp309 and .Ltmp310
	.uleb128 .Ltmp311-.Lfunc_begin0         @     jumps to .Ltmp311
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp312-.Lfunc_begin0         @ >> Call Site 80 <<
	.uleb128 .Ltmp313-.Ltmp312              @   Call between .Ltmp312 and .Ltmp313
	.uleb128 .Ltmp314-.Lfunc_begin0         @     jumps to .Ltmp314
	.byte	11                              @   On action: 6
	.uleb128 .Ltmp315-.Lfunc_begin0         @ >> Call Site 81 <<
	.uleb128 .Ltmp318-.Ltmp315              @   Call between .Ltmp315 and .Ltmp318
	.uleb128 .Ltmp319-.Lfunc_begin0         @     jumps to .Ltmp319
	.byte	11                              @   On action: 6
	.uleb128 .Ltmp318-.Lfunc_begin0         @ >> Call Site 82 <<
	.uleb128 .Ltmp320-.Ltmp318              @   Call between .Ltmp318 and .Ltmp320
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp320-.Lfunc_begin0         @ >> Call Site 83 <<
	.uleb128 .Ltmp321-.Ltmp320              @   Call between .Ltmp320 and .Ltmp321
	.uleb128 .Ltmp322-.Lfunc_begin0         @     jumps to .Ltmp322
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp325-.Lfunc_begin0         @ >> Call Site 84 <<
	.uleb128 .Ltmp326-.Ltmp325              @   Call between .Ltmp325 and .Ltmp326
	.uleb128 .Ltmp327-.Lfunc_begin0         @     jumps to .Ltmp327
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp328-.Lfunc_begin0         @ >> Call Site 85 <<
	.uleb128 .Ltmp329-.Ltmp328              @   Call between .Ltmp328 and .Ltmp329
	.uleb128 .Ltmp330-.Lfunc_begin0         @     jumps to .Ltmp330
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp331-.Lfunc_begin0         @ >> Call Site 86 <<
	.uleb128 .Ltmp332-.Ltmp331              @   Call between .Ltmp331 and .Ltmp332
	.uleb128 .Ltmp333-.Lfunc_begin0         @     jumps to .Ltmp333
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp334-.Lfunc_begin0         @ >> Call Site 87 <<
	.uleb128 .Ltmp335-.Ltmp334              @   Call between .Ltmp334 and .Ltmp335
	.uleb128 .Ltmp336-.Lfunc_begin0         @     jumps to .Ltmp336
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp337-.Lfunc_begin0         @ >> Call Site 88 <<
	.uleb128 .Ltmp338-.Ltmp337              @   Call between .Ltmp337 and .Ltmp338
	.uleb128 .Ltmp339-.Lfunc_begin0         @     jumps to .Ltmp339
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp340-.Lfunc_begin0         @ >> Call Site 89 <<
	.uleb128 .Ltmp343-.Ltmp340              @   Call between .Ltmp340 and .Ltmp343
	.uleb128 .Ltmp344-.Lfunc_begin0         @     jumps to .Ltmp344
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp345-.Lfunc_begin0         @ >> Call Site 90 <<
	.uleb128 .Ltmp348-.Ltmp345              @   Call between .Ltmp345 and .Ltmp348
	.uleb128 .Ltmp349-.Lfunc_begin0         @     jumps to .Ltmp349
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp350-.Lfunc_begin0         @ >> Call Site 91 <<
	.uleb128 .Ltmp351-.Ltmp350              @   Call between .Ltmp350 and .Ltmp351
	.uleb128 .Ltmp352-.Lfunc_begin0         @     jumps to .Ltmp352
	.byte	13                              @   On action: 7
	.uleb128 .Ltmp351-.Lfunc_begin0         @ >> Call Site 92 <<
	.uleb128 .Ltmp353-.Ltmp351              @   Call between .Ltmp351 and .Ltmp353
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp353-.Lfunc_begin0         @ >> Call Site 93 <<
	.uleb128 .Ltmp356-.Ltmp353              @   Call between .Ltmp353 and .Ltmp356
	.uleb128 .Ltmp357-.Lfunc_begin0         @     jumps to .Ltmp357
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp360-.Lfunc_begin0         @ >> Call Site 94 <<
	.uleb128 .Ltmp361-.Ltmp360              @   Call between .Ltmp360 and .Ltmp361
	.uleb128 .Ltmp362-.Lfunc_begin0         @     jumps to .Ltmp362
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp363-.Lfunc_begin0         @ >> Call Site 95 <<
	.uleb128 .Ltmp364-.Ltmp363              @   Call between .Ltmp363 and .Ltmp364
	.uleb128 .Ltmp365-.Lfunc_begin0         @     jumps to .Ltmp365
	.byte	15                              @   On action: 8
	.uleb128 .Ltmp364-.Lfunc_begin0         @ >> Call Site 96 <<
	.uleb128 .Ltmp366-.Ltmp364              @   Call between .Ltmp364 and .Ltmp366
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp366-.Lfunc_begin0         @ >> Call Site 97 <<
	.uleb128 .Ltmp369-.Ltmp366              @   Call between .Ltmp366 and .Ltmp369
	.uleb128 .Ltmp370-.Lfunc_begin0         @     jumps to .Ltmp370
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp373-.Lfunc_begin0         @ >> Call Site 98 <<
	.uleb128 .Ltmp374-.Ltmp373              @   Call between .Ltmp373 and .Ltmp374
	.uleb128 .Ltmp375-.Lfunc_begin0         @     jumps to .Ltmp375
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp376-.Lfunc_begin0         @ >> Call Site 99 <<
	.uleb128 .Ltmp377-.Ltmp376              @   Call between .Ltmp376 and .Ltmp377
	.uleb128 .Ltmp378-.Lfunc_begin0         @     jumps to .Ltmp378
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp379-.Lfunc_begin0         @ >> Call Site 100 <<
	.uleb128 .Ltmp380-.Ltmp379              @   Call between .Ltmp379 and .Ltmp380
	.uleb128 .Ltmp381-.Lfunc_begin0         @     jumps to .Ltmp381
	.byte	17                              @   On action: 9
	.uleb128 .Ltmp380-.Lfunc_begin0         @ >> Call Site 101 <<
	.uleb128 .Ltmp382-.Ltmp380              @   Call between .Ltmp380 and .Ltmp382
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp382-.Lfunc_begin0         @ >> Call Site 102 <<
	.uleb128 .Ltmp385-.Ltmp382              @   Call between .Ltmp382 and .Ltmp385
	.uleb128 .Ltmp386-.Lfunc_begin0         @     jumps to .Ltmp386
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp389-.Lfunc_begin0         @ >> Call Site 103 <<
	.uleb128 .Ltmp390-.Ltmp389              @   Call between .Ltmp389 and .Ltmp390
	.uleb128 .Ltmp391-.Lfunc_begin0         @     jumps to .Ltmp391
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp392-.Lfunc_begin0         @ >> Call Site 104 <<
	.uleb128 .Ltmp393-.Ltmp392              @   Call between .Ltmp392 and .Ltmp393
	.uleb128 .Ltmp394-.Lfunc_begin0         @     jumps to .Ltmp394
	.byte	19                              @   On action: 10
	.uleb128 .Ltmp393-.Lfunc_begin0         @ >> Call Site 105 <<
	.uleb128 .Ltmp395-.Ltmp393              @   Call between .Ltmp393 and .Ltmp395
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp395-.Lfunc_begin0         @ >> Call Site 106 <<
	.uleb128 .Ltmp398-.Ltmp395              @   Call between .Ltmp395 and .Ltmp398
	.uleb128 .Ltmp399-.Lfunc_begin0         @     jumps to .Ltmp399
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp402-.Lfunc_begin0         @ >> Call Site 107 <<
	.uleb128 .Ltmp403-.Ltmp402              @   Call between .Ltmp402 and .Ltmp403
	.uleb128 .Ltmp404-.Lfunc_begin0         @     jumps to .Ltmp404
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp405-.Lfunc_begin0         @ >> Call Site 108 <<
	.uleb128 .Ltmp406-.Ltmp405              @   Call between .Ltmp405 and .Ltmp406
	.uleb128 .Ltmp407-.Lfunc_begin0         @     jumps to .Ltmp407
	.byte	21                              @   On action: 11
	.uleb128 .Ltmp406-.Lfunc_begin0         @ >> Call Site 109 <<
	.uleb128 .Ltmp408-.Ltmp406              @   Call between .Ltmp406 and .Ltmp408
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp408-.Lfunc_begin0         @ >> Call Site 110 <<
	.uleb128 .Ltmp411-.Ltmp408              @   Call between .Ltmp408 and .Ltmp411
	.uleb128 .Ltmp412-.Lfunc_begin0         @     jumps to .Ltmp412
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp415-.Lfunc_begin0         @ >> Call Site 111 <<
	.uleb128 .Ltmp416-.Ltmp415              @   Call between .Ltmp415 and .Ltmp416
	.uleb128 .Ltmp417-.Lfunc_begin0         @     jumps to .Ltmp417
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp418-.Lfunc_begin0         @ >> Call Site 112 <<
	.uleb128 .Ltmp421-.Ltmp418              @   Call between .Ltmp418 and .Ltmp421
	.uleb128 .Ltmp422-.Lfunc_begin0         @     jumps to .Ltmp422
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp423-.Lfunc_begin0         @ >> Call Site 113 <<
	.uleb128 .Ltmp428-.Ltmp423              @   Call between .Ltmp423 and .Ltmp428
	.uleb128 .Ltmp429-.Lfunc_begin0         @     jumps to .Ltmp429
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp430-.Lfunc_begin0         @ >> Call Site 114 <<
	.uleb128 .Ltmp431-.Ltmp430              @   Call between .Ltmp430 and .Ltmp431
	.uleb128 .Ltmp432-.Lfunc_begin0         @     jumps to .Ltmp432
	.byte	23                              @   On action: 12
	.uleb128 .Ltmp433-.Lfunc_begin0         @ >> Call Site 115 <<
	.uleb128 .Ltmp436-.Ltmp433              @   Call between .Ltmp433 and .Ltmp436
	.uleb128 .Ltmp437-.Lfunc_begin0         @     jumps to .Ltmp437
	.byte	23                              @   On action: 12
	.uleb128 .Ltmp438-.Lfunc_begin0         @ >> Call Site 116 <<
	.uleb128 .Ltmp439-.Ltmp438              @   Call between .Ltmp438 and .Ltmp439
	.uleb128 .Ltmp440-.Lfunc_begin0         @     jumps to .Ltmp440
	.byte	23                              @   On action: 12
	.uleb128 .Ltmp441-.Lfunc_begin0         @ >> Call Site 117 <<
	.uleb128 .Ltmp444-.Ltmp441              @   Call between .Ltmp441 and .Ltmp444
	.uleb128 .Ltmp445-.Lfunc_begin0         @     jumps to .Ltmp445
	.byte	23                              @   On action: 12
	.uleb128 .Ltmp446-.Lfunc_begin0         @ >> Call Site 118 <<
	.uleb128 .Ltmp447-.Ltmp446              @   Call between .Ltmp446 and .Ltmp447
	.uleb128 .Ltmp448-.Lfunc_begin0         @     jumps to .Ltmp448
	.byte	23                              @   On action: 12
	.uleb128 .Ltmp449-.Lfunc_begin0         @ >> Call Site 119 <<
	.uleb128 .Ltmp452-.Ltmp449              @   Call between .Ltmp449 and .Ltmp452
	.uleb128 .Ltmp453-.Lfunc_begin0         @     jumps to .Ltmp453
	.byte	23                              @   On action: 12
	.uleb128 .Ltmp454-.Lfunc_begin0         @ >> Call Site 120 <<
	.uleb128 .Ltmp455-.Ltmp454              @   Call between .Ltmp454 and .Ltmp455
	.uleb128 .Ltmp456-.Lfunc_begin0         @     jumps to .Ltmp456
	.byte	23                              @   On action: 12
	.uleb128 .Ltmp457-.Lfunc_begin0         @ >> Call Site 121 <<
	.uleb128 .Ltmp460-.Ltmp457              @   Call between .Ltmp457 and .Ltmp460
	.uleb128 .Ltmp461-.Lfunc_begin0         @     jumps to .Ltmp461
	.byte	23                              @   On action: 12
	.uleb128 .Ltmp462-.Lfunc_begin0         @ >> Call Site 122 <<
	.uleb128 .Ltmp463-.Ltmp462              @   Call between .Ltmp462 and .Ltmp463
	.uleb128 .Ltmp464-.Lfunc_begin0         @     jumps to .Ltmp464
	.byte	23                              @   On action: 12
	.uleb128 .Ltmp465-.Lfunc_begin0         @ >> Call Site 123 <<
	.uleb128 .Ltmp466-.Ltmp465              @   Call between .Ltmp465 and .Ltmp466
	.uleb128 .Ltmp467-.Lfunc_begin0         @     jumps to .Ltmp467
	.byte	23                              @   On action: 12
	.uleb128 .Ltmp466-.Lfunc_begin0         @ >> Call Site 124 <<
	.uleb128 .Ltmp468-.Ltmp466              @   Call between .Ltmp466 and .Ltmp468
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp468-.Lfunc_begin0         @ >> Call Site 125 <<
	.uleb128 .Ltmp471-.Ltmp468              @   Call between .Ltmp468 and .Ltmp471
	.uleb128 .Ltmp472-.Lfunc_begin0         @     jumps to .Ltmp472
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp475-.Lfunc_begin0         @ >> Call Site 126 <<
	.uleb128 .Ltmp476-.Ltmp475              @   Call between .Ltmp475 and .Ltmp476
	.uleb128 .Ltmp477-.Lfunc_begin0         @     jumps to .Ltmp477
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp478-.Lfunc_begin0         @ >> Call Site 127 <<
	.uleb128 .Ltmp479-.Ltmp478              @   Call between .Ltmp478 and .Ltmp479
	.uleb128 .Ltmp480-.Lfunc_begin0         @     jumps to .Ltmp480
	.byte	25                              @   On action: 13
	.uleb128 .Ltmp481-.Lfunc_begin0         @ >> Call Site 128 <<
	.uleb128 .Ltmp482-.Ltmp481              @   Call between .Ltmp481 and .Ltmp482
	.uleb128 .Ltmp483-.Lfunc_begin0         @     jumps to .Ltmp483
	.byte	25                              @   On action: 13
	.uleb128 .Ltmp482-.Lfunc_begin0         @ >> Call Site 129 <<
	.uleb128 .Ltmp484-.Ltmp482              @   Call between .Ltmp482 and .Ltmp484
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp484-.Lfunc_begin0         @ >> Call Site 130 <<
	.uleb128 .Ltmp487-.Ltmp484              @   Call between .Ltmp484 and .Ltmp487
	.uleb128 .Ltmp488-.Lfunc_begin0         @     jumps to .Ltmp488
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp491-.Lfunc_begin0         @ >> Call Site 131 <<
	.uleb128 .Ltmp492-.Ltmp491              @   Call between .Ltmp491 and .Ltmp492
	.uleb128 .Ltmp493-.Lfunc_begin0         @     jumps to .Ltmp493
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp494-.Lfunc_begin0         @ >> Call Site 132 <<
	.uleb128 .Ltmp495-.Ltmp494              @   Call between .Ltmp494 and .Ltmp495
	.uleb128 .Ltmp496-.Lfunc_begin0         @     jumps to .Ltmp496
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp497-.Lfunc_begin0         @ >> Call Site 133 <<
	.uleb128 .Ltmp498-.Ltmp497              @   Call between .Ltmp497 and .Ltmp498
	.uleb128 .Ltmp499-.Lfunc_begin0         @     jumps to .Ltmp499
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp500-.Lfunc_begin0         @ >> Call Site 134 <<
	.uleb128 .Ltmp501-.Ltmp500              @   Call between .Ltmp500 and .Ltmp501
	.uleb128 .Ltmp502-.Lfunc_begin0         @     jumps to .Ltmp502
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp503-.Lfunc_begin0         @ >> Call Site 135 <<
	.uleb128 .Ltmp504-.Ltmp503              @   Call between .Ltmp503 and .Ltmp504
	.uleb128 .Ltmp505-.Lfunc_begin0         @     jumps to .Ltmp505
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp506-.Lfunc_begin0         @ >> Call Site 136 <<
	.uleb128 .Ltmp507-.Ltmp506              @   Call between .Ltmp506 and .Ltmp507
	.uleb128 .Ltmp508-.Lfunc_begin0         @     jumps to .Ltmp508
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp509-.Lfunc_begin0         @ >> Call Site 137 <<
	.uleb128 .Ltmp512-.Ltmp509              @   Call between .Ltmp509 and .Ltmp512
	.uleb128 .Ltmp513-.Lfunc_begin0         @     jumps to .Ltmp513
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp514-.Lfunc_begin0         @ >> Call Site 138 <<
	.uleb128 .Ltmp515-.Ltmp514              @   Call between .Ltmp514 and .Ltmp515
	.uleb128 .Ltmp516-.Lfunc_begin0         @     jumps to .Ltmp516
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp517-.Lfunc_begin0         @ >> Call Site 139 <<
	.uleb128 .Ltmp518-.Ltmp517              @   Call between .Ltmp517 and .Ltmp518
	.uleb128 .Ltmp519-.Lfunc_begin0         @     jumps to .Ltmp519
	.byte	25                              @   On action: 13
	.uleb128 .Ltmp518-.Lfunc_begin0         @ >> Call Site 140 <<
	.uleb128 .Ltmp520-.Ltmp518              @   Call between .Ltmp518 and .Ltmp520
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp520-.Lfunc_begin0         @ >> Call Site 141 <<
	.uleb128 .Ltmp523-.Ltmp520              @   Call between .Ltmp520 and .Ltmp523
	.uleb128 .Ltmp524-.Lfunc_begin0         @     jumps to .Ltmp524
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp527-.Lfunc_begin0         @ >> Call Site 142 <<
	.uleb128 .Ltmp528-.Ltmp527              @   Call between .Ltmp527 and .Ltmp528
	.uleb128 .Ltmp529-.Lfunc_begin0         @     jumps to .Ltmp529
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp530-.Lfunc_begin0         @ >> Call Site 143 <<
	.uleb128 .Ltmp531-.Ltmp530              @   Call between .Ltmp530 and .Ltmp531
	.uleb128 .Ltmp532-.Lfunc_begin0         @     jumps to .Ltmp532
	.byte	27                              @   On action: 14
	.uleb128 .Ltmp531-.Lfunc_begin0         @ >> Call Site 144 <<
	.uleb128 .Ltmp533-.Ltmp531              @   Call between .Ltmp531 and .Ltmp533
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp533-.Lfunc_begin0         @ >> Call Site 145 <<
	.uleb128 .Ltmp536-.Ltmp533              @   Call between .Ltmp533 and .Ltmp536
	.uleb128 .Ltmp537-.Lfunc_begin0         @     jumps to .Ltmp537
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp540-.Lfunc_begin0         @ >> Call Site 146 <<
	.uleb128 .Ltmp541-.Ltmp540              @   Call between .Ltmp540 and .Ltmp541
	.uleb128 .Ltmp542-.Lfunc_begin0         @     jumps to .Ltmp542
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp543-.Lfunc_begin0         @ >> Call Site 147 <<
	.uleb128 .Ltmp544-.Ltmp543              @   Call between .Ltmp543 and .Ltmp544
	.uleb128 .Ltmp545-.Lfunc_begin0         @     jumps to .Ltmp545
	.byte	25                              @   On action: 13
	.uleb128 .Ltmp546-.Lfunc_begin0         @ >> Call Site 148 <<
	.uleb128 .Ltmp547-.Ltmp546              @   Call between .Ltmp546 and .Ltmp547
	.uleb128 .Ltmp548-.Lfunc_begin0         @     jumps to .Ltmp548
	.byte	25                              @   On action: 13
	.uleb128 .Ltmp547-.Lfunc_begin0         @ >> Call Site 149 <<
	.uleb128 .Ltmp549-.Ltmp547              @   Call between .Ltmp547 and .Ltmp549
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp549-.Lfunc_begin0         @ >> Call Site 150 <<
	.uleb128 .Ltmp552-.Ltmp549              @   Call between .Ltmp549 and .Ltmp552
	.uleb128 .Ltmp553-.Lfunc_begin0         @     jumps to .Ltmp553
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp557-.Lfunc_begin0         @ >> Call Site 151 <<
	.uleb128 .Ltmp558-.Ltmp557              @   Call between .Ltmp557 and .Ltmp558
	.uleb128 .Ltmp559-.Lfunc_begin0         @     jumps to .Ltmp559
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp566-.Lfunc_begin0         @ >> Call Site 152 <<
	.uleb128 .Ltmp567-.Ltmp566              @   Call between .Ltmp566 and .Ltmp567
	.uleb128 .Ltmp568-.Lfunc_begin0         @     jumps to .Ltmp568
	.byte	29                              @   On action: 15
	.uleb128 .Ltmp567-.Lfunc_begin0         @ >> Call Site 153 <<
	.uleb128 .Ltmp569-.Ltmp567              @   Call between .Ltmp567 and .Ltmp569
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp569-.Lfunc_begin0         @ >> Call Site 154 <<
	.uleb128 .Ltmp570-.Ltmp569              @   Call between .Ltmp569 and .Ltmp570
	.uleb128 .Ltmp571-.Lfunc_begin0         @     jumps to .Ltmp571
	.byte	29                              @   On action: 15
	.uleb128 .Ltmp554-.Lfunc_begin0         @ >> Call Site 155 <<
	.uleb128 .Ltmp414-.Ltmp554              @   Call between .Ltmp554 and .Ltmp414
	.uleb128 .Ltmp556-.Lfunc_begin0         @     jumps to .Ltmp556
	.byte	29                              @   On action: 15
	.uleb128 .Ltmp560-.Lfunc_begin0         @ >> Call Site 156 <<
	.uleb128 .Ltmp561-.Ltmp560              @   Call between .Ltmp560 and .Ltmp561
	.uleb128 .Ltmp562-.Lfunc_begin0         @     jumps to .Ltmp562
	.byte	29                              @   On action: 15
	.uleb128 .Ltmp400-.Lfunc_begin0         @ >> Call Site 157 <<
	.uleb128 .Ltmp359-.Ltmp400              @   Call between .Ltmp400 and .Ltmp359
	.uleb128 .Ltmp556-.Lfunc_begin0         @     jumps to .Ltmp556
	.byte	29                              @   On action: 15
	.uleb128 .Ltmp359-.Lfunc_begin0         @ >> Call Site 158 <<
	.uleb128 .Ltmp323-.Ltmp359              @   Call between .Ltmp359 and .Ltmp323
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp323-.Lfunc_begin0         @ >> Call Site 159 <<
	.uleb128 .Ltmp247-.Ltmp323              @   Call between .Ltmp323 and .Ltmp247
	.uleb128 .Ltmp556-.Lfunc_begin0         @     jumps to .Ltmp556
	.byte	29                              @   On action: 15
	.uleb128 .Ltmp563-.Lfunc_begin0         @ >> Call Site 160 <<
	.uleb128 .Ltmp564-.Ltmp563              @   Call between .Ltmp563 and .Ltmp564
	.uleb128 .Ltmp565-.Lfunc_begin0         @     jumps to .Ltmp565
	.byte	29                              @   On action: 15
	.uleb128 .Ltmp564-.Lfunc_begin0         @ >> Call Site 161 <<
	.uleb128 .Ltmp64-.Ltmp564               @   Call between .Ltmp564 and .Ltmp64
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp64-.Lfunc_begin0          @ >> Call Site 162 <<
	.uleb128 .Ltmp71-.Ltmp64                @   Call between .Ltmp64 and .Ltmp71
	.uleb128 .Ltmp72-.Lfunc_begin0          @     jumps to .Ltmp72
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp75-.Lfunc_begin0          @ >> Call Site 163 <<
	.uleb128 .Ltmp76-.Ltmp75                @   Call between .Ltmp75 and .Ltmp76
	.uleb128 .Ltmp77-.Lfunc_begin0          @     jumps to .Ltmp77
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp73-.Lfunc_begin0          @ >> Call Site 164 <<
	.uleb128 .Ltmp74-.Ltmp73                @   Call between .Ltmp73 and .Ltmp74
	.uleb128 .Ltmp556-.Lfunc_begin0         @     jumps to .Ltmp556
	.byte	29                              @   On action: 15
	.uleb128 .Ltmp74-.Lfunc_begin0          @ >> Call Site 165 <<
	.uleb128 .Lfunc_end1-.Ltmp74            @   Call between .Ltmp74 and .Lfunc_end1
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end0:
	.byte	0                               @ >> Action Record 1 <<
                                        @   Cleanup
	.byte	0                               @   No further actions
	.byte	1                               @ >> Action Record 2 <<
                                        @   Catch TypeInfo 1
	.byte	125                             @   Continue to action 1
	.byte	2                               @ >> Action Record 3 <<
                                        @   Catch TypeInfo 2
	.byte	123                             @   Continue to action 1
	.byte	3                               @ >> Action Record 4 <<
                                        @   Catch TypeInfo 3
	.byte	121                             @   Continue to action 1
	.byte	4                               @ >> Action Record 5 <<
                                        @   Catch TypeInfo 4
	.byte	119                             @   Continue to action 1
	.byte	5                               @ >> Action Record 6 <<
                                        @   Catch TypeInfo 5
	.byte	117                             @   Continue to action 1
	.byte	6                               @ >> Action Record 7 <<
                                        @   Catch TypeInfo 6
	.byte	115                             @   Continue to action 1
	.byte	7                               @ >> Action Record 8 <<
                                        @   Catch TypeInfo 7
	.byte	113                             @   Continue to action 1
	.byte	8                               @ >> Action Record 9 <<
                                        @   Catch TypeInfo 8
	.byte	111                             @   Continue to action 1
	.byte	9                               @ >> Action Record 10 <<
                                        @   Catch TypeInfo 9
	.byte	109                             @   Continue to action 1
	.byte	10                              @ >> Action Record 11 <<
                                        @   Catch TypeInfo 10
	.byte	107                             @   Continue to action 1
	.byte	11                              @ >> Action Record 12 <<
                                        @   Catch TypeInfo 11
	.byte	105                             @   Continue to action 1
	.byte	12                              @ >> Action Record 13 <<
                                        @   Catch TypeInfo 12
	.byte	103                             @   Continue to action 1
	.byte	13                              @ >> Action Record 14 <<
                                        @   Catch TypeInfo 13
	.byte	101                             @   Continue to action 1
	.byte	14                              @ >> Action Record 15 <<
                                        @   Catch TypeInfo 14
	.byte	0                               @   No further actions
	.p2align	2
                                        @ >> Catch TypeInfos <<
	.long	0                               @ TypeInfo 14
	.long	_ZTISt12length_error(target2)   @ TypeInfo 13
	.long	_ZTISt12out_of_range(target2)   @ TypeInfo 12
	.long	_ZTISt16invalid_argument(target2) @ TypeInfo 11
	.long	_ZTISt17bad_function_call(target2) @ TypeInfo 10
	.long	_ZTISt19bad_optional_access(target2) @ TypeInfo 9
	.long	_ZTISt18bad_variant_access(target2) @ TypeInfo 8
	.long	_ZTISt12bad_any_cast(target2)   @ TypeInfo 7
	.long	_ZTISt12bad_weak_ptr(target2)   @ TypeInfo 6
	.long	_ZTISt12system_error(target2)   @ TypeInfo 5
	.long	_ZTISt9exception(target2)       @ TypeInfo 4
	.long	_ZTISt9bad_alloc(target2)       @ TypeInfo 3
	.long	_ZTISt12future_error(target2)   @ TypeInfo 2
	.long	_ZTIi(target2)                  @ TypeInfo 1
.Lttbase0:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZTW2tl,"axG",%progbits,_ZTW2tl,comdat
	.hidden	_ZTW2tl                         @ -- Begin function _ZTW2tl
	.weak	_ZTW2tl
	.p2align	2
	.type	_ZTW2tl,%function
	.code	32                              @ @_ZTW2tl
_ZTW2tl:
	.fnstart
@ %bb.0:
	.save	{r11, lr}
	push	{r11, lr}
	ldr	r1, .LCPI2_0
	bl	__aeabi_read_tp
	ldrb	r0, [r0, r1]
	cmp	r0, #0
	beq	.LBB2_2
.LBB2_1:
	ldr	r1, .LCPI2_1
	bl	__aeabi_read_tp
	add	r0, r0, r1
	pop	{r11, pc}
.LBB2_2:
	mov	r2, #1
	bl	__aeabi_read_tp
	strb	r2, [r0, r1]
	ldr	r1, .LCPI2_1
	add	r1, r0, r1
	ldr	r0, .LCPI2_2
	ldr	r2, .LCPI2_3
.LPC2_0:
	add	r0, pc, r0
.LPC2_1:
	add	r2, pc, r2
	bl	__cxa_thread_atexit
	b	.LBB2_1
	.p2align	2
@ %bb.3:
.LCPI2_0:
	.long	__tls_guard(TPOFF)
.LCPI2_1:
	.long	tl(TPOFF)
.LCPI2_2:
	.long	_ZN1DD2Ev-(.LPC2_0+8)
.LCPI2_3:
	.long	__dso_handle-(.LPC2_1+8)
.Lfunc_end2:
	.size	_ZTW2tl, .Lfunc_end2-_ZTW2tl
	.fnend
                                        @ -- End function
	.text
	.p2align	2                               @ -- Begin function _ZSt5asyncIZ4mainE3$_3JiEESt6futureINSt15__invoke_resultINSt5decayIT_E4typeEJDpNS3_IT0_E4typeEEE4typeEESt6launchOS4_DpOS7_
	.type	_ZSt5asyncIZ4mainE3$_3JiEESt6futureINSt15__invoke_resultINSt5decayIT_E4typeEJDpNS3_IT0_E4typeEEE4typeEESt6launchOS4_DpOS7_,%function
	.code	32                              @ @"_ZSt5asyncIZ4mainE3$_3JiEESt6futureINSt15__invoke_resultINSt5decayIT_E4typeEJDpNS3_IT0_E4typeEEE4typeEESt6launchOS4_DpOS7_"
_ZSt5asyncIZ4mainE3$_3JiEESt6futureINSt15__invoke_resultINSt5decayIT_E4typeEJDpNS3_IT0_E4typeEEE4typeEESt6launchOS4_DpOS7_:
.Lfunc_begin1:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, lr}
	push	{r4, r5, r6, r7, r8, lr}
	.pad	#8
	sub	sp, sp, #8
	mov	r6, #0
	mov	r5, r1
	mov	r4, r0
	str	r6, [sp, #4]
	str	r6, [sp]
.Ltmp575:
	mov	r0, #40
	bl	_Znwj
.Ltmp576:
@ %bb.1:
	mov	r7, r0
	mov	r0, #1
	str	r0, [r7, #8]
	mov	r8, r7
	str	r6, [r7, #28]
	strb	r6, [r7, #24]
	str	r6, [r7, #16]
	str	r6, [r7, #20]
	mov	r6, r7
	ldr	r1, .LCPI3_0
	str	r0, [r6, #4]!
.LPC3_0:
	add	r1, pc, r1
	add	r1, r1, #8
	str	r1, [r7]
	ldr	r0, .LCPI3_1
.LPC3_1:
	add	r0, pc, r0
	add	r0, r0, #8
	str	r0, [r8, #12]!
.Ltmp578:
	mov	r0, #16
	bl	_Znwj
.Ltmp579:
@ %bb.2:
.Ltmp581:
	bl	_ZNSt13__future_base12_Result_baseC2Ev
.Ltmp582:
@ %bb.3:
	mov	r1, #0
	str	r8, [r4]
	strb	r1, [r0, #12]
	str	r7, [r4, #4]
	ldr	r1, .LCPI3_2
	str	r7, [sp, #4]
.LPC3_2:
	add	r1, pc, r1
	str	r8, [sp]
	add	r1, r1, #8
	str	r1, [r0]
	ldr	r1, [r5]
	strd	r0, r1, [r7, #32]
	ldr	r5, .LCPI3_3
.LPC3_3:
	ldr	r5, [pc, r5]
	ldrb	r0, [r5]
	cmp	r0, #0
	beq	.LBB3_5
@ %bb.4:
	ldr	r0, [r6]
	add	r0, r0, #1
	str	r0, [r6]
	b	.LBB3_8
.LBB3_5:
	dmb	ish
.LBB3_6:                                @ =>This Inner Loop Header: Depth=1
	ldrex	r0, [r6]
	add	r0, r0, #1
	strex	r1, r0, [r6]
	cmp	r1, #0
	bne	.LBB3_6
@ %bb.7:
	dmb	ish
	ldr	r8, [r4]
	cmp	r8, #0
	beq	.LBB3_25
.LBB3_8:
	add	r0, r8, #12
	mov	r2, #1
	dmb	ish
.LBB3_9:                                @ =>This Inner Loop Header: Depth=1
	ldrexb	r1, [r0]
	strexb	r3, r2, [r0]
	cmp	r3, #0
	bne	.LBB3_9
@ %bb.10:
	cmp	r1, #0
	dmb	ish
	bne	.LBB3_24
@ %bb.11:
	ldr	r4, [sp, #4]
	cmp	r4, #0
	beq	.LBB3_14
@ %bb.12:
	ldrb	r1, [r5]
	add	r0, r4, #4
	cmp	r1, #0
	beq	.LBB3_15
@ %bb.13:
	ldr	r1, [r0]
	sub	r2, r1, #1
	str	r2, [r0]
	cmp	r1, #1
	beq	.LBB3_18
.LBB3_14:
	add	sp, sp, #8
	pop	{r4, r5, r6, r7, r8, pc}
.LBB3_15:
	dmb	ish
.LBB3_16:                               @ =>This Inner Loop Header: Depth=1
	ldrex	r1, [r0]
	sub	r2, r1, #1
	strex	r3, r2, [r0]
	cmp	r3, #0
	bne	.LBB3_16
@ %bb.17:
	dmb	ish
	cmp	r1, #1
	bne	.LBB3_14
.LBB3_18:
	mov	r6, r4
	ldr	r0, [r6], #8
	ldr	r1, [r0, #8]
	mov	r0, r4
	blx	r1
	ldrb	r0, [r5]
	cmp	r0, #0
	beq	.LBB3_20
@ %bb.19:
	ldr	r0, [r6]
	sub	r1, r0, #1
	str	r1, [r6]
	cmp	r0, #1
	bne	.LBB3_14
	b	.LBB3_23
.LBB3_20:
	dmb	ish
.LBB3_21:                               @ =>This Inner Loop Header: Depth=1
	ldrex	r0, [r6]
	sub	r1, r0, #1
	strex	r2, r1, [r6]
	cmp	r2, #0
	bne	.LBB3_21
@ %bb.22:
	dmb	ish
	cmp	r0, #1
	bne	.LBB3_14
.LBB3_23:
	ldr	r0, [r4]
	ldr	r1, [r0, #12]
	mov	r0, r4
	blx	r1
	add	sp, sp, #8
	pop	{r4, r5, r6, r7, r8, pc}
.LBB3_24:
	mov	r0, #1
	b	.LBB3_26
.LBB3_25:
	mov	r0, #3
.LBB3_26:
.Ltmp584:
	bl	_ZSt20__throw_future_errori
.Ltmp585:
@ %bb.27:
.LBB3_28:
.Ltmp583:
	bl	__clang_call_terminate
.LBB3_29:
.Ltmp580:
	mov	r0, r8
	bl	_ZNSt13__future_base13_State_baseV2D2Ev
	mov	r0, r7
	bl	_ZdlPv
	b	.LBB3_32
.LBB3_30:
.Ltmp577:
	b	.LBB3_32
.LBB3_31:
.Ltmp586:
	mov	r0, r4
	bl	_ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev
.LBB3_32:
	mov	r0, sp
	bl	_ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.33:
.LCPI3_0:
	.long	_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE-(.LPC3_0+8)
.LCPI3_1:
	.long	_ZTVNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEE-(.LPC3_1+8)
.LCPI3_2:
	.long	_ZTVNSt13__future_base7_ResultIiEE-(.LPC3_2+8)
.LCPI3_3:
.Ltmp945:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC3_3+8)-.Ltmp945)
.Lfunc_end3:
	.size	_ZSt5asyncIZ4mainE3$_3JiEESt6futureINSt15__invoke_resultINSt5decayIT_E4typeEJDpNS3_IT0_E4typeEEE4typeEESt6launchOS4_DpOS7_, .Lfunc_end3-_ZSt5asyncIZ4mainE3$_3JiEESt6futureINSt15__invoke_resultINSt5decayIT_E4typeEJDpNS3_IT0_E4typeEEE4typeEESt6launchOS4_DpOS7_
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table3:
.Lexception1:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	0                               @ @TType Encoding = absptr
	.uleb128 .Lttbase1-.Lttbaseref1
.Lttbaseref1:
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end1-.Lcst_begin1
.Lcst_begin1:
	.uleb128 .Ltmp575-.Lfunc_begin1         @ >> Call Site 1 <<
	.uleb128 .Ltmp576-.Ltmp575              @   Call between .Ltmp575 and .Ltmp576
	.uleb128 .Ltmp577-.Lfunc_begin1         @     jumps to .Ltmp577
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp578-.Lfunc_begin1         @ >> Call Site 2 <<
	.uleb128 .Ltmp579-.Ltmp578              @   Call between .Ltmp578 and .Ltmp579
	.uleb128 .Ltmp580-.Lfunc_begin1         @     jumps to .Ltmp580
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp581-.Lfunc_begin1         @ >> Call Site 3 <<
	.uleb128 .Ltmp582-.Ltmp581              @   Call between .Ltmp581 and .Ltmp582
	.uleb128 .Ltmp583-.Lfunc_begin1         @     jumps to .Ltmp583
	.byte	1                               @   On action: 1
	.uleb128 .Ltmp582-.Lfunc_begin1         @ >> Call Site 4 <<
	.uleb128 .Ltmp584-.Ltmp582              @   Call between .Ltmp582 and .Ltmp584
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp584-.Lfunc_begin1         @ >> Call Site 5 <<
	.uleb128 .Ltmp585-.Ltmp584              @   Call between .Ltmp584 and .Ltmp585
	.uleb128 .Ltmp586-.Lfunc_begin1         @     jumps to .Ltmp586
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp585-.Lfunc_begin1         @ >> Call Site 6 <<
	.uleb128 .Lfunc_end3-.Ltmp585           @   Call between .Ltmp585 and .Lfunc_end3
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end1:
	.byte	1                               @ >> Action Record 1 <<
                                        @   Catch TypeInfo 1
	.byte	0                               @   No further actions
	.p2align	2
                                        @ >> Catch TypeInfos <<
	.long	0                               @ TypeInfo 1
.Lttbase1:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZNSt6futureIiE3getEv,"axG",%progbits,_ZNSt6futureIiE3getEv,comdat
	.weak	_ZNSt6futureIiE3getEv           @ -- Begin function _ZNSt6futureIiE3getEv
	.p2align	2
	.type	_ZNSt6futureIiE3getEv,%function
	.code	32                              @ @_ZNSt6futureIiE3getEv
_ZNSt6futureIiE3getEv:
.Lfunc_begin2:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r11, lr}
	push	{r4, r5, r6, r7, r11, lr}
	.pad	#8
	sub	sp, sp, #8
	mov	r4, r0
	str	r0, [sp, #4]
.Ltmp587:
	bl	_ZNKSt14__basic_futureIiE13_M_get_resultEv
.Ltmp588:
@ %bb.1:
	mov	r1, #0
	ldr	r5, [r4, #4]
	str	r1, [r4]
	str	r1, [r4, #4]
	cmp	r5, #0
	ldr	r4, [r0, #8]
	beq	.LBB4_10
@ %bb.2:
	ldr	r6, .LCPI4_0
	add	r0, r5, #4
.LPC4_0:
	ldr	r6, [pc, r6]
	ldrb	r1, [r6]
	cmp	r1, #0
	beq	.LBB4_4
@ %bb.3:
	ldr	r1, [r0]
	sub	r2, r1, #1
	str	r2, [r0]
	cmp	r1, #1
	beq	.LBB4_7
	b	.LBB4_10
.LBB4_4:
	dmb	ish
.LBB4_5:                                @ =>This Inner Loop Header: Depth=1
	ldrex	r1, [r0]
	sub	r2, r1, #1
	strex	r3, r2, [r0]
	cmp	r3, #0
	bne	.LBB4_5
@ %bb.6:
	dmb	ish
	cmp	r1, #1
	bne	.LBB4_10
.LBB4_7:
	mov	r7, r5
	ldr	r0, [r7], #8
	ldr	r1, [r0, #8]
	mov	r0, r5
	blx	r1
	ldrb	r0, [r6]
	cmp	r0, #0
	beq	.LBB4_11
@ %bb.8:
	ldr	r0, [r7]
	sub	r1, r0, #1
	str	r1, [r7]
	cmp	r0, #1
	bne	.LBB4_10
.LBB4_9:
	ldr	r0, [r5]
	ldr	r1, [r0, #12]
	mov	r0, r5
	blx	r1
.LBB4_10:
	mov	r0, r4
	add	sp, sp, #8
	pop	{r4, r5, r6, r7, r11, pc}
.LBB4_11:
	dmb	ish
.LBB4_12:                               @ =>This Inner Loop Header: Depth=1
	ldrex	r0, [r7]
	sub	r1, r0, #1
	strex	r2, r1, [r7]
	cmp	r2, #0
	bne	.LBB4_12
@ %bb.13:
	dmb	ish
	cmp	r0, #1
	beq	.LBB4_9
	b	.LBB4_10
.LBB4_14:
.Ltmp589:
	add	r0, sp, #4
	bl	_ZNSt14__basic_futureIiE6_ResetD2Ev
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.15:
.LCPI4_0:
.Ltmp946:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC4_0+8)-.Ltmp946)
.Lfunc_end4:
	.size	_ZNSt6futureIiE3getEv, .Lfunc_end4-_ZNSt6futureIiE3getEv
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table4:
.Lexception2:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	255                             @ @TType Encoding = omit
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end2-.Lcst_begin2
.Lcst_begin2:
	.uleb128 .Ltmp587-.Lfunc_begin2         @ >> Call Site 1 <<
	.uleb128 .Ltmp588-.Ltmp587              @   Call between .Ltmp587 and .Ltmp588
	.uleb128 .Ltmp589-.Lfunc_begin2         @     jumps to .Ltmp589
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp588-.Lfunc_begin2         @ >> Call Site 2 <<
	.uleb128 .Lfunc_end4-.Ltmp588           @   Call between .Ltmp588 and .Lfunc_end4
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end2:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEC2Ev,"axG",%progbits,_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEC2Ev,comdat
	.weak	_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEC2Ev @ -- Begin function _ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEC2Ev
	.p2align	2
	.type	_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEC2Ev,%function
	.code	32                              @ @_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEC2Ev
_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEC2Ev:
.Lfunc_begin3:
	.fnstart
@ %bb.0:
	.save	{r4, lr}
	push	{r4, lr}
	mov	r4, r0
	mov	r0, #32
	bl	_Znwj
	mov	r1, r0
	mov	r2, #0
	str	r2, [r1, #28]
	mov	r0, #1
	strb	r2, [r1, #24]
	str	r2, [r1, #16]
	str	r2, [r1, #20]
	ldr	r2, .LCPI5_0
	str	r0, [r1, #4]
.LPC5_0:
	add	r2, pc, r2
	str	r0, [r1, #8]
	add	r2, r2, #8
	str	r2, [r1]
	ldr	r0, .LCPI5_1
	mov	r2, r1
.LPC5_1:
	add	r0, pc, r0
	add	r0, r0, #8
	str	r0, [r2, #12]!
	str	r2, [r4]
	str	r1, [r4, #4]
.Ltmp590:
	mov	r0, #36
	bl	_Znwj
.Ltmp591:
@ %bb.1:
.Ltmp593:
	bl	_ZNSt13__future_base12_Result_baseC2Ev
.Ltmp594:
@ %bb.2:
	mov	r1, #0
	str	r0, [r4, #8]
	strb	r1, [r0, #32]
	ldr	r1, .LCPI5_2
.LPC5_2:
	add	r1, pc, r1
	add	r1, r1, #8
	str	r1, [r0]
	mov	r0, r4
	pop	{r4, pc}
.LBB5_3:
.Ltmp595:
	bl	__clang_call_terminate
.LBB5_4:
.Ltmp592:
	mov	r0, r4
	bl	_ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.5:
.LCPI5_0:
	.long	_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE-(.LPC5_0+8)
.LCPI5_1:
	.long	_ZTVNSt13__future_base13_State_baseV2E-(.LPC5_1+8)
.LCPI5_2:
	.long	_ZTVNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE-(.LPC5_2+8)
.Lfunc_end5:
	.size	_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEC2Ev, .Lfunc_end5-_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEC2Ev
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table5:
.Lexception3:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	0                               @ @TType Encoding = absptr
	.uleb128 .Lttbase2-.Lttbaseref2
.Lttbaseref2:
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end3-.Lcst_begin3
.Lcst_begin3:
	.uleb128 .Lfunc_begin3-.Lfunc_begin3    @ >> Call Site 1 <<
	.uleb128 .Ltmp590-.Lfunc_begin3         @   Call between .Lfunc_begin3 and .Ltmp590
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp590-.Lfunc_begin3         @ >> Call Site 2 <<
	.uleb128 .Ltmp591-.Ltmp590              @   Call between .Ltmp590 and .Ltmp591
	.uleb128 .Ltmp592-.Lfunc_begin3         @     jumps to .Ltmp592
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp593-.Lfunc_begin3         @ >> Call Site 3 <<
	.uleb128 .Ltmp594-.Ltmp593              @   Call between .Ltmp593 and .Ltmp594
	.uleb128 .Ltmp595-.Lfunc_begin3         @     jumps to .Ltmp595
	.byte	1                               @   On action: 1
	.uleb128 .Ltmp594-.Lfunc_begin3         @ >> Call Site 4 <<
	.uleb128 .Lfunc_end5-.Ltmp594           @   Call between .Ltmp594 and .Lfunc_end5
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end3:
	.byte	1                               @ >> Action Record 1 <<
                                        @   Catch TypeInfo 1
	.byte	0                               @   No further actions
	.p2align	2
                                        @ >> Catch TypeInfos <<
	.long	0                               @ TypeInfo 1
.Lttbase2:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE10get_futureEv,"axG",%progbits,_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE10get_futureEv,comdat
	.weak	_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE10get_futureEv @ -- Begin function _ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE10get_futureEv
	.p2align	2
	.type	_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE10get_futureEv,%function
	.code	32                              @ @_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE10get_futureEv
_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE10get_futureEv:
.Lfunc_begin4:
	.fnstart
@ %bb.0:
	.save	{r4, lr}
	push	{r4, lr}
	ldrd	r2, r3, [r1]
	cmp	r3, #0
	strd	r2, r3, [r0]
	beq	.LBB6_3
@ %bb.1:
	add	r1, r3, #4
	ldr	r3, .LCPI6_0
.LPC6_0:
	ldr	r3, [pc, r3]
	ldrb	r3, [r3]
	cmp	r3, #0
	beq	.LBB6_10
@ %bb.2:
	ldr	r3, [r1]
	add	r3, r3, #1
	str	r3, [r1]
.LBB6_3:
	cmp	r2, #0
	beq	.LBB6_13
.LBB6_4:
	add	r1, r2, #12
	mov	r3, #1
	dmb	ish
.LBB6_5:                                @ =>This Inner Loop Header: Depth=1
	ldrexb	r2, [r1]
	strexb	r4, r3, [r1]
	cmp	r4, #0
	bne	.LBB6_5
@ %bb.6:
	cmp	r2, #0
	dmb	ish
	popeq	{r4, pc}
.LBB6_7:
	mov	r4, r0
	mov	r0, #1
.LBB6_8:
.Ltmp596:
	bl	_ZSt20__throw_future_errori
.Ltmp597:
@ %bb.9:
.LBB6_10:
	dmb	ish
.LBB6_11:                               @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r1]
	add	r2, r2, #1
	strex	r3, r2, [r1]
	cmp	r3, #0
	bne	.LBB6_11
@ %bb.12:
	dmb	ish
	ldr	r2, [r0]
	cmp	r2, #0
	bne	.LBB6_4
.LBB6_13:
	mov	r4, r0
	mov	r0, #3
	b	.LBB6_8
.LBB6_14:
.Ltmp598:
	mov	r0, r4
	bl	_ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.15:
.LCPI6_0:
.Ltmp947:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC6_0+8)-.Ltmp947)
.Lfunc_end6:
	.size	_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE10get_futureEv, .Lfunc_end6-_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE10get_futureEv
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table6:
.Lexception4:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	255                             @ @TType Encoding = omit
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end4-.Lcst_begin4
.Lcst_begin4:
	.uleb128 .Ltmp596-.Lfunc_begin4         @ >> Call Site 1 <<
	.uleb128 .Ltmp597-.Ltmp596              @   Call between .Ltmp596 and .Ltmp597
	.uleb128 .Ltmp598-.Lfunc_begin4         @     jumps to .Ltmp598
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp597-.Lfunc_begin4         @ >> Call Site 2 <<
	.uleb128 .Lfunc_end6-.Ltmp597           @   Call between .Ltmp597 and .Lfunc_end6
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end4:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE9set_valueEOS5_,"axG",%progbits,_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE9set_valueEOS5_,comdat
	.weak	_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE9set_valueEOS5_ @ -- Begin function _ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE9set_valueEOS5_
	.p2align	2
	.type	_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE9set_valueEOS5_,%function
	.code	32                              @ @_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE9set_valueEOS5_
_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE9set_valueEOS5_:
.Lfunc_begin5:
	.fnstart
@ %bb.0:
	.save	{r11, lr}
	push	{r11, lr}
	.pad	#16
	sub	sp, sp, #16
	mov	r2, r0
	ldr	r0, [r0]
	cmp	r0, #0
	beq	.LBB7_5
@ %bb.1:
	ldr	r3, .LCPI7_0
	str	r1, [sp, #4]
.LPC7_0:
	add	r3, pc, r3
	str	r3, [sp, #12]
	str	r2, [sp]
	ldr	r1, .LCPI7_1
.LPC7_1:
	add	r1, pc, r1
	str	r1, [sp, #8]
.Ltmp599:
	mov	r1, sp
	mov	r2, #0
	bl	_ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb
.Ltmp600:
@ %bb.2:
	ldr	r3, [sp, #8]
	cmp	r3, #0
	beq	.LBB7_4
@ %bb.3:
.Ltmp605:
	mov	r0, sp
	mov	r2, #3
	mov	r1, r0
	blx	r3
.Ltmp606:
.LBB7_4:
	add	sp, sp, #16
	pop	{r11, pc}
.LBB7_5:
	mov	r0, #3
	bl	_ZSt20__throw_future_errori
.LBB7_6:
.Ltmp607:
	bl	__clang_call_terminate
.LBB7_7:
.Ltmp601:
	ldr	r3, [sp, #8]
	cmp	r3, #0
	beq	.LBB7_9
@ %bb.8:
.Ltmp602:
	mov	r0, sp
	mov	r2, #3
	mov	r1, r0
	blx	r3
.Ltmp603:
.LBB7_9:
	bl	__cxa_end_cleanup
.LBB7_10:
.Ltmp604:
	bl	__clang_call_terminate
	.p2align	2
@ %bb.11:
.LCPI7_0:
	.long	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOSD_EEE9_M_invokeERKSt9_Any_data-(.LPC7_0+8)
.LCPI7_1:
	.long	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOSD_EEE10_M_managerERSt9_Any_dataRKSH_St18_Manager_operation-(.LPC7_1+8)
.Lfunc_end7:
	.size	_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE9set_valueEOS5_, .Lfunc_end7-_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE9set_valueEOS5_
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table7:
.Lexception5:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	0                               @ @TType Encoding = absptr
	.uleb128 .Lttbase3-.Lttbaseref3
.Lttbaseref3:
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end5-.Lcst_begin5
.Lcst_begin5:
	.uleb128 .Ltmp599-.Lfunc_begin5         @ >> Call Site 1 <<
	.uleb128 .Ltmp600-.Ltmp599              @   Call between .Ltmp599 and .Ltmp600
	.uleb128 .Ltmp601-.Lfunc_begin5         @     jumps to .Ltmp601
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp605-.Lfunc_begin5         @ >> Call Site 2 <<
	.uleb128 .Ltmp606-.Ltmp605              @   Call between .Ltmp605 and .Ltmp606
	.uleb128 .Ltmp607-.Lfunc_begin5         @     jumps to .Ltmp607
	.byte	1                               @   On action: 1
	.uleb128 .Ltmp606-.Lfunc_begin5         @ >> Call Site 3 <<
	.uleb128 .Ltmp602-.Ltmp606              @   Call between .Ltmp606 and .Ltmp602
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp602-.Lfunc_begin5         @ >> Call Site 4 <<
	.uleb128 .Ltmp603-.Ltmp602              @   Call between .Ltmp602 and .Ltmp603
	.uleb128 .Ltmp604-.Lfunc_begin5         @     jumps to .Ltmp604
	.byte	1                               @   On action: 1
	.uleb128 .Ltmp603-.Lfunc_begin5         @ >> Call Site 5 <<
	.uleb128 .Lfunc_end7-.Ltmp603           @   Call between .Ltmp603 and .Lfunc_end7
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end5:
	.byte	1                               @ >> Action Record 1 <<
                                        @   Catch TypeInfo 1
	.byte	0                               @   No further actions
	.p2align	2
                                        @ >> Catch TypeInfos <<
	.long	0                               @ TypeInfo 1
.Lttbase3:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_,"axG",%progbits,_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_,comdat
	.weak	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_ @ -- Begin function _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_
	.p2align	2
	.type	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_,%function
	.code	32                              @ @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_
_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r11, lr}
	push	{r4, r5, r6, r7, r11, lr}
	add	r7, r0, #8
	cmp	r1, #0
	str	r7, [r0]
	beq	.LBB8_11
@ %bb.1:
	mov	r4, r0
	mov	r0, r1
	mov	r5, r1
	bl	strlen
	mov	r6, r0
	cmp	r0, #16
	blo	.LBB8_5
@ %bb.2:
	cmn	r6, #1
	ble	.LBB8_12
@ %bb.3:
	add	r0, r6, #1
	cmn	r0, #1
	ble	.LBB8_10
@ %bb.4:
	bl	_Znwj
	mov	r7, r0
	str	r6, [r4, #8]
	str	r0, [r4]
.LBB8_5:
	cmp	r6, #0
	beq	.LBB8_9
@ %bb.6:
	cmp	r6, #1
	bne	.LBB8_8
@ %bb.7:
	ldrb	r0, [r5]
	strb	r0, [r7]
	b	.LBB8_9
.LBB8_8:
	mov	r0, r7
	mov	r1, r5
	mov	r2, r6
	bl	memcpy
.LBB8_9:
	mov	r0, #0
	str	r6, [r4, #4]
	strb	r0, [r7, r6]
	mov	r0, r4
	pop	{r4, r5, r6, r7, r11, pc}
.LBB8_10:
	bl	_ZSt17__throw_bad_allocv
.LBB8_11:
	ldr	r0, .LCPI8_0
.LPC8_0:
	add	r0, pc, r0
	bl	_ZSt19__throw_logic_errorPKc
.LBB8_12:
	ldr	r0, .LCPI8_1
.LPC8_1:
	add	r0, pc, r0
	bl	_ZSt20__throw_length_errorPKc
	.p2align	2
@ %bb.13:
.LCPI8_0:
	.long	.L.str.18-(.LPC8_0+8)
.LCPI8_1:
	.long	.L.str.19-(.LPC8_1+8)
.Lfunc_end8:
	.size	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_, .Lfunc_end8-_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_
	.fnend
                                        @ -- End function
	.section	.text._ZNSt6futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE3getEv,"axG",%progbits,_ZNSt6futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE3getEv,comdat
	.weak	_ZNSt6futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE3getEv @ -- Begin function _ZNSt6futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE3getEv
	.p2align	2
	.type	_ZNSt6futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE3getEv,%function
	.code	32                              @ @_ZNSt6futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE3getEv
_ZNSt6futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE3getEv:
.Lfunc_begin6:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r11, lr}
	.pad	#8
	sub	sp, sp, #8
	mov	r5, r1
	mov	r4, r0
	str	r1, [sp, #4]
.Ltmp608:
	mov	r0, r1
	bl	_ZNKSt14__basic_futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE13_M_get_resultEv
.Ltmp609:
@ %bb.1:
	ldr	r1, [r0, #8]
	add	r3, r4, #8
	add	r6, r0, #16
	str	r3, [r4]
	cmp	r1, r6
	beq	.LBB9_3
@ %bb.2:
	ldrd	r8, r9, [r0, #12]
	str	r1, [r4]
	str	r9, [r4, #8]
	b	.LBB9_4
.LBB9_3:
	ldr	r8, [r0, #12]
	mov	r7, r0
	mov	r0, r3
	add	r2, r8, #1
	bl	memcpy
	mov	r0, r7
.LBB9_4:
	mov	r7, #0
	str	r8, [r4, #4]
	strb	r7, [r0, #16]
	ldr	r4, [r5, #4]
	strd	r6, r7, [r0, #8]
	cmp	r4, #0
	str	r7, [r5]
	str	r7, [r5, #4]
	beq	.LBB9_7
@ %bb.5:
	ldr	r5, .LCPI9_0
	add	r0, r4, #4
.LPC9_0:
	ldr	r5, [pc, r5]
	ldrb	r1, [r5]
	cmp	r1, #0
	beq	.LBB9_8
@ %bb.6:
	ldr	r1, [r0]
	sub	r2, r1, #1
	str	r2, [r0]
	cmp	r1, #1
	beq	.LBB9_11
.LBB9_7:
	add	sp, sp, #8
	pop	{r4, r5, r6, r7, r8, r9, r11, pc}
.LBB9_8:
	dmb	ish
.LBB9_9:                                @ =>This Inner Loop Header: Depth=1
	ldrex	r1, [r0]
	sub	r2, r1, #1
	strex	r3, r2, [r0]
	cmp	r3, #0
	bne	.LBB9_9
@ %bb.10:
	dmb	ish
	cmp	r1, #1
	bne	.LBB9_7
.LBB9_11:
	mov	r6, r4
	ldr	r0, [r6], #8
	ldr	r1, [r0, #8]
	mov	r0, r4
	blx	r1
	ldrb	r0, [r5]
	cmp	r0, #0
	beq	.LBB9_13
@ %bb.12:
	ldr	r0, [r6]
	sub	r1, r0, #1
	str	r1, [r6]
	cmp	r0, #1
	bne	.LBB9_7
	b	.LBB9_16
.LBB9_13:
	dmb	ish
.LBB9_14:                               @ =>This Inner Loop Header: Depth=1
	ldrex	r0, [r6]
	sub	r1, r0, #1
	strex	r2, r1, [r6]
	cmp	r2, #0
	bne	.LBB9_14
@ %bb.15:
	dmb	ish
	cmp	r0, #1
	bne	.LBB9_7
.LBB9_16:
	ldr	r0, [r4]
	ldr	r1, [r0, #12]
	mov	r0, r4
	blx	r1
	add	sp, sp, #8
	pop	{r4, r5, r6, r7, r8, r9, r11, pc}
.LBB9_17:
.Ltmp610:
	add	r0, sp, #4
	bl	_ZNSt14__basic_futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE6_ResetD2Ev
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.18:
.LCPI9_0:
.Ltmp948:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC9_0+8)-.Ltmp948)
.Lfunc_end9:
	.size	_ZNSt6futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE3getEv, .Lfunc_end9-_ZNSt6futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE3getEv
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table9:
.Lexception6:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	255                             @ @TType Encoding = omit
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end6-.Lcst_begin6
.Lcst_begin6:
	.uleb128 .Ltmp608-.Lfunc_begin6         @ >> Call Site 1 <<
	.uleb128 .Ltmp609-.Ltmp608              @   Call between .Ltmp608 and .Ltmp609
	.uleb128 .Ltmp610-.Lfunc_begin6         @     jumps to .Ltmp610
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp609-.Lfunc_begin6         @ >> Call Site 2 <<
	.uleb128 .Lfunc_end9-.Ltmp609           @   Call between .Ltmp609 and .Lfunc_end9
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end6:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZNSt7promiseIiEC2Ev,"axG",%progbits,_ZNSt7promiseIiEC2Ev,comdat
	.weak	_ZNSt7promiseIiEC2Ev            @ -- Begin function _ZNSt7promiseIiEC2Ev
	.p2align	2
	.type	_ZNSt7promiseIiEC2Ev,%function
	.code	32                              @ @_ZNSt7promiseIiEC2Ev
_ZNSt7promiseIiEC2Ev:
.Lfunc_begin7:
	.fnstart
@ %bb.0:
	.save	{r4, lr}
	push	{r4, lr}
	mov	r4, r0
	mov	r0, #32
	bl	_Znwj
	mov	r1, r0
	mov	r2, #0
	str	r2, [r1, #28]
	mov	r0, #1
	strb	r2, [r1, #24]
	str	r2, [r1, #16]
	str	r2, [r1, #20]
	ldr	r2, .LCPI10_0
	str	r0, [r1, #4]
.LPC10_0:
	add	r2, pc, r2
	str	r0, [r1, #8]
	add	r2, r2, #8
	str	r2, [r1]
	ldr	r0, .LCPI10_1
	mov	r2, r1
.LPC10_1:
	add	r0, pc, r0
	add	r0, r0, #8
	str	r0, [r2, #12]!
	str	r2, [r4]
	str	r1, [r4, #4]
.Ltmp611:
	mov	r0, #16
	bl	_Znwj
.Ltmp612:
@ %bb.1:
.Ltmp614:
	bl	_ZNSt13__future_base12_Result_baseC2Ev
.Ltmp615:
@ %bb.2:
	mov	r1, #0
	str	r0, [r4, #8]
	strb	r1, [r0, #12]
	ldr	r1, .LCPI10_2
.LPC10_2:
	add	r1, pc, r1
	add	r1, r1, #8
	str	r1, [r0]
	mov	r0, r4
	pop	{r4, pc}
.LBB10_3:
.Ltmp616:
	bl	__clang_call_terminate
.LBB10_4:
.Ltmp613:
	mov	r0, r4
	bl	_ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.5:
.LCPI10_0:
	.long	_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE-(.LPC10_0+8)
.LCPI10_1:
	.long	_ZTVNSt13__future_base13_State_baseV2E-(.LPC10_1+8)
.LCPI10_2:
	.long	_ZTVNSt13__future_base7_ResultIiEE-(.LPC10_2+8)
.Lfunc_end10:
	.size	_ZNSt7promiseIiEC2Ev, .Lfunc_end10-_ZNSt7promiseIiEC2Ev
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table10:
.Lexception7:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	0                               @ @TType Encoding = absptr
	.uleb128 .Lttbase4-.Lttbaseref4
.Lttbaseref4:
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end7-.Lcst_begin7
.Lcst_begin7:
	.uleb128 .Lfunc_begin7-.Lfunc_begin7    @ >> Call Site 1 <<
	.uleb128 .Ltmp611-.Lfunc_begin7         @   Call between .Lfunc_begin7 and .Ltmp611
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp611-.Lfunc_begin7         @ >> Call Site 2 <<
	.uleb128 .Ltmp612-.Ltmp611              @   Call between .Ltmp611 and .Ltmp612
	.uleb128 .Ltmp613-.Lfunc_begin7         @     jumps to .Ltmp613
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp614-.Lfunc_begin7         @ >> Call Site 3 <<
	.uleb128 .Ltmp615-.Ltmp614              @   Call between .Ltmp614 and .Ltmp615
	.uleb128 .Ltmp616-.Lfunc_begin7         @     jumps to .Ltmp616
	.byte	1                               @   On action: 1
	.uleb128 .Ltmp615-.Lfunc_begin7         @ >> Call Site 4 <<
	.uleb128 .Lfunc_end10-.Ltmp615          @   Call between .Ltmp615 and .Lfunc_end10
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end7:
	.byte	1                               @ >> Action Record 1 <<
                                        @   Catch TypeInfo 1
	.byte	0                               @   No further actions
	.p2align	2
                                        @ >> Catch TypeInfos <<
	.long	0                               @ TypeInfo 1
.Lttbase4:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZNSt7promiseIiE10get_futureEv,"axG",%progbits,_ZNSt7promiseIiE10get_futureEv,comdat
	.weak	_ZNSt7promiseIiE10get_futureEv  @ -- Begin function _ZNSt7promiseIiE10get_futureEv
	.p2align	2
	.type	_ZNSt7promiseIiE10get_futureEv,%function
	.code	32                              @ @_ZNSt7promiseIiE10get_futureEv
_ZNSt7promiseIiE10get_futureEv:
.Lfunc_begin8:
	.fnstart
@ %bb.0:
	.save	{r4, lr}
	push	{r4, lr}
	ldrd	r2, r3, [r1]
	cmp	r3, #0
	strd	r2, r3, [r0]
	beq	.LBB11_3
@ %bb.1:
	add	r1, r3, #4
	ldr	r3, .LCPI11_0
.LPC11_0:
	ldr	r3, [pc, r3]
	ldrb	r3, [r3]
	cmp	r3, #0
	beq	.LBB11_10
@ %bb.2:
	ldr	r3, [r1]
	add	r3, r3, #1
	str	r3, [r1]
.LBB11_3:
	cmp	r2, #0
	beq	.LBB11_13
.LBB11_4:
	add	r1, r2, #12
	mov	r3, #1
	dmb	ish
.LBB11_5:                               @ =>This Inner Loop Header: Depth=1
	ldrexb	r2, [r1]
	strexb	r4, r3, [r1]
	cmp	r4, #0
	bne	.LBB11_5
@ %bb.6:
	cmp	r2, #0
	dmb	ish
	popeq	{r4, pc}
.LBB11_7:
	mov	r4, r0
	mov	r0, #1
.LBB11_8:
.Ltmp617:
	bl	_ZSt20__throw_future_errori
.Ltmp618:
@ %bb.9:
.LBB11_10:
	dmb	ish
.LBB11_11:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r1]
	add	r2, r2, #1
	strex	r3, r2, [r1]
	cmp	r3, #0
	bne	.LBB11_11
@ %bb.12:
	dmb	ish
	ldr	r2, [r0]
	cmp	r2, #0
	bne	.LBB11_4
.LBB11_13:
	mov	r4, r0
	mov	r0, #3
	b	.LBB11_8
.LBB11_14:
.Ltmp619:
	mov	r0, r4
	bl	_ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.15:
.LCPI11_0:
.Ltmp949:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC11_0+8)-.Ltmp949)
.Lfunc_end11:
	.size	_ZNSt7promiseIiE10get_futureEv, .Lfunc_end11-_ZNSt7promiseIiE10get_futureEv
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table11:
.Lexception8:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	255                             @ @TType Encoding = omit
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end8-.Lcst_begin8
.Lcst_begin8:
	.uleb128 .Ltmp617-.Lfunc_begin8         @ >> Call Site 1 <<
	.uleb128 .Ltmp618-.Ltmp617              @   Call between .Ltmp617 and .Ltmp618
	.uleb128 .Ltmp619-.Lfunc_begin8         @     jumps to .Ltmp619
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp618-.Lfunc_begin8         @ >> Call Site 2 <<
	.uleb128 .Lfunc_end11-.Ltmp618          @   Call between .Ltmp618 and .Lfunc_end11
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end8:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZNSt7promiseIiED2Ev,"axG",%progbits,_ZNSt7promiseIiED2Ev,comdat
	.weak	_ZNSt7promiseIiED2Ev            @ -- Begin function _ZNSt7promiseIiED2Ev
	.p2align	2
	.type	_ZNSt7promiseIiED2Ev,%function
	.code	32                              @ @_ZNSt7promiseIiED2Ev
_ZNSt7promiseIiED2Ev:
.Lfunc_begin9:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r11, lr}
	push	{r4, r5, r6, r7, r11, lr}
	.pad	#8
	sub	sp, sp, #8
	mov	r4, r0
	ldr	r0, [r0]
	cmp	r0, #0
	beq	.LBB12_7
@ %bb.1:
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.LBB12_3
@ %bb.2:
	ldr	r1, [r1, #4]
	cmp	r1, #1
	beq	.LBB12_7
.LBB12_3:
	ldr	r1, [r4, #8]
	mov	r2, #0
	str	r2, [r4, #8]
	str	r1, [sp, #4]
.Ltmp620:
	add	r1, sp, #4
	bl	_ZNSt13__future_base13_State_baseV216_M_break_promiseESt10unique_ptrINS_12_Result_baseENS2_8_DeleterEE
.Ltmp621:
@ %bb.4:
	ldr	r0, [sp, #4]
	cmp	r0, #0
	beq	.LBB12_6
@ %bb.5:
	ldr	r1, [r0]
	ldr	r1, [r1]
.Ltmp623:
	blx	r1
.Ltmp624:
.LBB12_6:
	mov	r0, #0
	str	r0, [sp, #4]
.LBB12_7:
	ldr	r0, [r4, #8]
	cmp	r0, #0
	beq	.LBB12_9
@ %bb.8:
	ldr	r1, [r0]
	ldr	r1, [r1]
.Ltmp626:
	blx	r1
.Ltmp627:
.LBB12_9:
	ldr	r5, [r4, #4]
	mov	r0, #0
	str	r0, [r4, #8]
	cmp	r5, #0
	beq	.LBB12_18
@ %bb.10:
	ldr	r6, .LCPI12_0
	add	r0, r5, #4
.LPC12_0:
	ldr	r6, [pc, r6]
	ldrb	r1, [r6]
	cmp	r1, #0
	beq	.LBB12_12
@ %bb.11:
	ldr	r1, [r0]
	sub	r2, r1, #1
	str	r2, [r0]
	cmp	r1, #1
	beq	.LBB12_15
	b	.LBB12_18
.LBB12_12:
	dmb	ish
.LBB12_13:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r1, [r0]
	sub	r2, r1, #1
	strex	r3, r2, [r0]
	cmp	r3, #0
	bne	.LBB12_13
@ %bb.14:
	dmb	ish
	cmp	r1, #1
	bne	.LBB12_18
.LBB12_15:
	mov	r7, r5
	ldr	r0, [r7], #8
	ldr	r1, [r0, #8]
	mov	r0, r5
	blx	r1
	ldrb	r0, [r6]
	cmp	r0, #0
	beq	.LBB12_19
@ %bb.16:
	ldr	r0, [r7]
	sub	r1, r0, #1
	str	r1, [r7]
	cmp	r0, #1
	bne	.LBB12_18
.LBB12_17:
	ldr	r0, [r5]
	ldr	r1, [r0, #12]
	mov	r0, r5
	blx	r1
.LBB12_18:
	mov	r0, r4
	add	sp, sp, #8
	pop	{r4, r5, r6, r7, r11, pc}
.LBB12_19:
	dmb	ish
.LBB12_20:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r0, [r7]
	sub	r1, r0, #1
	strex	r2, r1, [r7]
	cmp	r2, #0
	bne	.LBB12_20
@ %bb.21:
	dmb	ish
	cmp	r0, #1
	beq	.LBB12_17
	b	.LBB12_18
.LBB12_22:
.Ltmp625:
	bl	__clang_call_terminate
.LBB12_23:
.Ltmp622:
	bl	__clang_call_terminate
.LBB12_24:
.Ltmp628:
	bl	__clang_call_terminate
	.p2align	2
@ %bb.25:
.LCPI12_0:
.Ltmp950:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC12_0+8)-.Ltmp950)
.Lfunc_end12:
	.size	_ZNSt7promiseIiED2Ev, .Lfunc_end12-_ZNSt7promiseIiED2Ev
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table12:
.Lexception9:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	0                               @ @TType Encoding = absptr
	.uleb128 .Lttbase5-.Lttbaseref5
.Lttbaseref5:
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end9-.Lcst_begin9
.Lcst_begin9:
	.uleb128 .Ltmp620-.Lfunc_begin9         @ >> Call Site 1 <<
	.uleb128 .Ltmp621-.Ltmp620              @   Call between .Ltmp620 and .Ltmp621
	.uleb128 .Ltmp622-.Lfunc_begin9         @     jumps to .Ltmp622
	.byte	1                               @   On action: 1
	.uleb128 .Ltmp623-.Lfunc_begin9         @ >> Call Site 2 <<
	.uleb128 .Ltmp624-.Ltmp623              @   Call between .Ltmp623 and .Ltmp624
	.uleb128 .Ltmp625-.Lfunc_begin9         @     jumps to .Ltmp625
	.byte	1                               @   On action: 1
	.uleb128 .Ltmp626-.Lfunc_begin9         @ >> Call Site 3 <<
	.uleb128 .Ltmp627-.Ltmp626              @   Call between .Ltmp626 and .Ltmp627
	.uleb128 .Ltmp628-.Lfunc_begin9         @     jumps to .Ltmp628
	.byte	1                               @   On action: 1
	.uleb128 .Ltmp627-.Lfunc_begin9         @ >> Call Site 4 <<
	.uleb128 .Lfunc_end12-.Ltmp627          @   Call between .Ltmp627 and .Lfunc_end12
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end9:
	.byte	1                               @ >> Action Record 1 <<
                                        @   Catch TypeInfo 1
	.byte	0                               @   No further actions
	.p2align	2
                                        @ >> Catch TypeInfos <<
	.long	0                               @ TypeInfo 1
.Lttbase5:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZNSt14__basic_futureIiED2Ev,"axG",%progbits,_ZNSt14__basic_futureIiED2Ev,comdat
	.weak	_ZNSt14__basic_futureIiED2Ev    @ -- Begin function _ZNSt14__basic_futureIiED2Ev
	.p2align	2
	.type	_ZNSt14__basic_futureIiED2Ev,%function
	.code	32                              @ @_ZNSt14__basic_futureIiED2Ev
_ZNSt14__basic_futureIiED2Ev:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r11, lr}
	push	{r4, r5, r6, r7, r11, lr}
	ldr	r4, [r0, #4]
	cmp	r4, #0
	beq	.LBB13_3
@ %bb.1:
	ldr	r6, .LCPI13_0
	add	r1, r4, #4
.LPC13_0:
	ldr	r6, [pc, r6]
	ldrb	r2, [r6]
	cmp	r2, #0
	beq	.LBB13_4
@ %bb.2:
	ldr	r2, [r1]
	sub	r3, r2, #1
	str	r3, [r1]
	cmp	r2, #1
	beq	.LBB13_7
.LBB13_3:
	pop	{r4, r5, r6, r7, r11, pc}
.LBB13_4:
	dmb	ish
.LBB13_5:                               @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r1]
	sub	r3, r2, #1
	strex	r7, r3, [r1]
	cmp	r7, #0
	bne	.LBB13_5
@ %bb.6:
	dmb	ish
	cmp	r2, #1
	bne	.LBB13_3
.LBB13_7:
	mov	r7, r4
	mov	r5, r0
	ldr	r0, [r7], #8
	ldr	r1, [r0, #8]
	mov	r0, r4
	blx	r1
	ldrb	r0, [r6]
	cmp	r0, #0
	beq	.LBB13_9
@ %bb.8:
	ldr	r1, [r7]
	sub	r0, r1, #1
	str	r0, [r7]
	b	.LBB13_12
.LBB13_9:
	dmb	ish
.LBB13_10:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r1, [r7]
	sub	r0, r1, #1
	strex	r2, r0, [r7]
	cmp	r2, #0
	bne	.LBB13_10
@ %bb.11:
	dmb	ish
.LBB13_12:
	mov	r0, r5
	cmp	r1, #1
	bne	.LBB13_3
@ %bb.13:
	ldr	r0, [r4]
	ldr	r1, [r0, #12]
	mov	r0, r4
	blx	r1
	mov	r0, r5
	pop	{r4, r5, r6, r7, r11, pc}
	.p2align	2
@ %bb.14:
.LCPI13_0:
.Ltmp951:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC13_0+8)-.Ltmp951)
.Lfunc_end13:
	.size	_ZNSt14__basic_futureIiED2Ev, .Lfunc_end13-_ZNSt14__basic_futureIiED2Ev
	.fnend
                                        @ -- End function
	.section	.text._ZStlsIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_RKSt10error_code,"axG",%progbits,_ZStlsIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_RKSt10error_code,comdat
	.weak	_ZStlsIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_RKSt10error_code @ -- Begin function _ZStlsIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_RKSt10error_code
	.p2align	2
	.type	_ZStlsIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_RKSt10error_code,%function
	.code	32                              @ @_ZStlsIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_RKSt10error_code
_ZStlsIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_RKSt10error_code:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, lr}
	push	{r4, r5, r6, lr}
	.pad	#8
	sub	sp, sp, #8
	mov	r5, r0
	ldr	r0, [r1, #4]
	mov	r4, r1
	ldr	r1, [r0]
	ldr	r1, [r1, #8]
	blx	r1
	cmp	r0, #0
	beq	.LBB14_2
@ %bb.1:
	mov	r6, r0
	bl	strlen
	mov	r2, r0
	mov	r0, r5
	mov	r1, r6
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
	b	.LBB14_3
.LBB14_2:
	ldr	r0, [r5]
	ldr	r0, [r0, #-12]
	add	r0, r5, r0
	ldr	r1, [r0, #20]
	orr	r1, r1, #1
	bl	_ZNSt9basic_iosIcSt11char_traitsIcEE5clearESt12_Ios_Iostate
.LBB14_3:
	mov	r0, #58
	strb	r0, [sp, #7]
	ldr	r0, [r5]
	ldr	r0, [r0, #-12]
	add	r0, r5, r0
	ldr	r0, [r0, #8]
	cmp	r0, #0
	beq	.LBB14_5
@ %bb.4:
	add	r1, sp, #7
	mov	r0, r5
	mov	r2, #1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
	mov	r5, r0
	b	.LBB14_6
.LBB14_5:
	mov	r0, r5
	mov	r1, #58
	bl	_ZNSo3putEc
.LBB14_6:
	ldr	r1, [r4]
	mov	r0, r5
	bl	_ZNSolsEi
	add	sp, sp, #8
	pop	{r4, r5, r6, pc}
.Lfunc_end14:
	.size	_ZStlsIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_RKSt10error_code, .Lfunc_end14-_ZStlsIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_RKSt10error_code
	.fnend
                                        @ -- End function
	.section	.text.__clang_call_terminate,"axG",%progbits,__clang_call_terminate,comdat
	.hidden	__clang_call_terminate          @ -- Begin function __clang_call_terminate
	.weak	__clang_call_terminate
	.p2align	2
	.type	__clang_call_terminate,%function
	.code	32                              @ @__clang_call_terminate
__clang_call_terminate:
	.fnstart
@ %bb.0:
	bl	__cxa_begin_catch
	bl	_ZSt9terminatev
.Lfunc_end15:
	.size	__clang_call_terminate, .Lfunc_end15-__clang_call_terminate
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text._ZNSt13packaged_taskIFiiEE10get_futureEv,"axG",%progbits,_ZNSt13packaged_taskIFiiEE10get_futureEv,comdat
	.weak	_ZNSt13packaged_taskIFiiEE10get_futureEv @ -- Begin function _ZNSt13packaged_taskIFiiEE10get_futureEv
	.p2align	2
	.type	_ZNSt13packaged_taskIFiiEE10get_futureEv,%function
	.code	32                              @ @_ZNSt13packaged_taskIFiiEE10get_futureEv
_ZNSt13packaged_taskIFiiEE10get_futureEv:
.Lfunc_begin10:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, lr}
	push	{r4, r5, r6, lr}
	.pad	#8
	sub	sp, sp, #8
	ldrd	r2, r3, [r1]
	cmp	r3, #0
	stm	sp, {r2, r3}
	beq	.LBB16_3
@ %bb.1:
	ldr	r1, .LCPI16_0
.LPC16_0:
	ldr	r1, [pc, r1]
	ldrb	r6, [r1]
	cmp	r6, #0
	beq	.LBB16_4
@ %bb.2:
	ldr	r6, [r3, #4]
	strd	r2, r3, [r0]
	add	r6, r6, #1
	str	r6, [r3, #4]
	b	.LBB16_7
.LBB16_3:
	mov	r1, #0
	str	r2, [r0]
	str	r1, [r0, #4]
	cmp	r2, #0
	bne	.LBB16_10
	b	.LBB16_25
.LBB16_4:
	add	r2, r3, #4
	dmb	ish
.LBB16_5:                               @ =>This Inner Loop Header: Depth=1
	ldrex	r3, [r2]
	add	r3, r3, #1
	strex	r6, r3, [r2]
	cmp	r6, #0
	bne	.LBB16_5
@ %bb.6:
	dmb	ish
	ldm	sp, {r2, r3}
	cmp	r3, #0
	strd	r2, r3, [r0]
	beq	.LBB16_9
.LBB16_7:
	ldrb	r1, [r1]
	add	r3, r3, #4
	cmp	r1, #0
	beq	.LBB16_22
@ %bb.8:
	ldr	r1, [r3]
	add	r1, r1, #1
	str	r1, [r3]
.LBB16_9:
	cmp	r2, #0
	beq	.LBB16_25
.LBB16_10:
	add	r1, r2, #12
	mov	r3, #1
	dmb	ish
.LBB16_11:                              @ =>This Inner Loop Header: Depth=1
	ldrexb	r2, [r1]
	strexb	r6, r3, [r1]
	cmp	r6, #0
	bne	.LBB16_11
@ %bb.12:
	cmp	r2, #0
	dmb	ish
	bne	.LBB16_30
@ %bb.13:
	ldr	r4, [sp, #4]
	cmp	r4, #0
	beq	.LBB16_16
@ %bb.14:
	ldr	r5, .LCPI16_1
	add	r0, r4, #4
.LPC16_1:
	ldr	r5, [pc, r5]
	ldrb	r1, [r5]
	cmp	r1, #0
	beq	.LBB16_17
@ %bb.15:
	ldr	r1, [r0]
	sub	r2, r1, #1
	str	r2, [r0]
	cmp	r1, #1
	beq	.LBB16_20
.LBB16_16:
	add	sp, sp, #8
	pop	{r4, r5, r6, pc}
.LBB16_17:
	dmb	ish
.LBB16_18:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r1, [r0]
	sub	r2, r1, #1
	strex	r3, r2, [r0]
	cmp	r3, #0
	bne	.LBB16_18
@ %bb.19:
	dmb	ish
	cmp	r1, #1
	bne	.LBB16_16
.LBB16_20:
	mov	r6, r4
	ldr	r0, [r6], #8
	ldr	r1, [r0, #8]
	mov	r0, r4
	blx	r1
	ldrb	r0, [r5]
	cmp	r0, #0
	beq	.LBB16_26
@ %bb.21:
	ldr	r0, [r6]
	sub	r1, r0, #1
	str	r1, [r6]
	cmp	r0, #1
	bne	.LBB16_16
	b	.LBB16_29
.LBB16_22:
	dmb	ish
.LBB16_23:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r1, [r3]
	add	r1, r1, #1
	strex	r2, r1, [r3]
	cmp	r2, #0
	bne	.LBB16_23
@ %bb.24:
	dmb	ish
	ldr	r2, [r0]
	cmp	r2, #0
	bne	.LBB16_10
.LBB16_25:
	mov	r4, r0
	mov	r0, #3
	b	.LBB16_31
.LBB16_26:
	dmb	ish
.LBB16_27:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r0, [r6]
	sub	r1, r0, #1
	strex	r2, r1, [r6]
	cmp	r2, #0
	bne	.LBB16_27
@ %bb.28:
	dmb	ish
	cmp	r0, #1
	bne	.LBB16_16
.LBB16_29:
	ldr	r0, [r4]
	ldr	r1, [r0, #12]
	mov	r0, r4
	blx	r1
	add	sp, sp, #8
	pop	{r4, r5, r6, pc}
.LBB16_30:
	mov	r4, r0
	mov	r0, #1
.LBB16_31:
.Ltmp629:
	bl	_ZSt20__throw_future_errori
.Ltmp630:
@ %bb.32:
.LBB16_33:
.Ltmp631:
	mov	r0, r4
	bl	_ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev
	mov	r0, sp
	bl	_ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.34:
.LCPI16_0:
.Ltmp952:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC16_0+8)-.Ltmp952)
.LCPI16_1:
.Ltmp953:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC16_1+8)-.Ltmp953)
.Lfunc_end16:
	.size	_ZNSt13packaged_taskIFiiEE10get_futureEv, .Lfunc_end16-_ZNSt13packaged_taskIFiiEE10get_futureEv
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table16:
.Lexception10:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	255                             @ @TType Encoding = omit
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end10-.Lcst_begin10
.Lcst_begin10:
	.uleb128 .Lfunc_begin10-.Lfunc_begin10  @ >> Call Site 1 <<
	.uleb128 .Ltmp629-.Lfunc_begin10        @   Call between .Lfunc_begin10 and .Ltmp629
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp629-.Lfunc_begin10        @ >> Call Site 2 <<
	.uleb128 .Ltmp630-.Ltmp629              @   Call between .Ltmp629 and .Ltmp630
	.uleb128 .Ltmp631-.Lfunc_begin10        @     jumps to .Ltmp631
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp630-.Lfunc_begin10        @ >> Call Site 3 <<
	.uleb128 .Lfunc_end16-.Ltmp630          @   Call between .Ltmp630 and .Lfunc_end16
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end10:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZNSt13random_deviceC2Ev,"axG",%progbits,_ZNSt13random_deviceC2Ev,comdat
	.weak	_ZNSt13random_deviceC2Ev        @ -- Begin function _ZNSt13random_deviceC2Ev
	.p2align	2
	.type	_ZNSt13random_deviceC2Ev,%function
	.code	32                              @ @_ZNSt13random_deviceC2Ev
_ZNSt13random_deviceC2Ev:
.Lfunc_begin11:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r11, lr}
	push	{r4, r5, r11, lr}
	.pad	#24
	sub	sp, sp, #24
	mov	r4, r0
	movw	r0, #25956
	movt	r0, #24934
	mov	r1, sp
	str	r0, [sp, #8]
	movw	r0, #30049
	movt	r0, #29804
	add	r5, r1, #8
	str	r0, [sp, #11]
	mov	r0, #0
	strb	r0, [sp, #15]
	mov	r0, #7
	str	r0, [sp, #4]
	str	r5, [sp]
.Ltmp632:
	mov	r0, r4
	bl	_ZNSt13random_device7_M_initERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
.Ltmp633:
@ %bb.1:
	ldr	r0, [sp]
	cmp	r0, r5
	beq	.LBB17_3
@ %bb.2:
	bl	_ZdlPv
.LBB17_3:
	mov	r0, r4
	add	sp, sp, #24
	pop	{r4, r5, r11, pc}
.LBB17_4:
.Ltmp634:
	ldr	r0, [sp]
	cmp	r0, r5
	beq	.LBB17_6
@ %bb.5:
	bl	_ZdlPv
.LBB17_6:
	bl	__cxa_end_cleanup
.Lfunc_end17:
	.size	_ZNSt13random_deviceC2Ev, .Lfunc_end17-_ZNSt13random_deviceC2Ev
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table17:
.Lexception11:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	255                             @ @TType Encoding = omit
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end11-.Lcst_begin11
.Lcst_begin11:
	.uleb128 .Ltmp632-.Lfunc_begin11        @ >> Call Site 1 <<
	.uleb128 .Ltmp633-.Ltmp632              @   Call between .Ltmp632 and .Ltmp633
	.uleb128 .Ltmp634-.Lfunc_begin11        @     jumps to .Ltmp634
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp633-.Lfunc_begin11        @ >> Call Site 2 <<
	.uleb128 .Lfunc_end17-.Ltmp633          @   Call between .Ltmp633 and .Lfunc_end17
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end11:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZNSt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EEclEv,"axG",%progbits,_ZNSt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EEclEv,comdat
	.weak	_ZNSt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EEclEv @ -- Begin function _ZNSt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EEclEv
	.p2align	2
	.type	_ZNSt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EEclEv,%function
	.code	32                              @ @_ZNSt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EEclEv
_ZNSt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EEclEv:
	.fnstart
@ %bb.0:
	ldr	r1, [r0, #2496]
	cmp	r1, #624
	blo	.LBB18_6
@ %bb.1:
	.save	{r4, r5, r11, lr}
	push	{r4, r5, r11, lr}
	ldr	r1, [r0]
	movw	r12, #45279
	mov	r2, #0
	movt	r12, #39176
.LBB18_2:                               @ =>This Inner Loop Header: Depth=1
	add	lr, r0, r2
	and	r1, r1, #-2147483648
	ldr	r3, [lr, #4]
	bic	r4, r3, #-2147483647
	tst	r3, #1
	orr	r1, r4, r1
	ldr	r4, [lr, #1588]
	eor	r1, r4, r1, lsr #1
	eorne	r1, r1, r12
	str	r1, [r0, r2]
	add	r2, r2, #4
	cmp	r2, #908
	mov	r1, r3
	bne	.LBB18_2
@ %bb.3:
	ldr	r4, [r0, #908]
	mov	r2, #0
.LBB18_4:                               @ =>This Inner Loop Header: Depth=1
	mov	r1, r0
	and	r4, r4, #-2147483648
	ldr	lr, [r1, r2, lsl #2]!
	add	r2, r2, #1
	ldr	r3, [r1, #912]
	bic	r5, r3, #-2147483647
	tst	r3, #1
	orr	r4, r5, r4
	eor	r5, lr, r4, lsr #1
	mov	r4, r3
	eorne	r5, r5, r12
	cmp	r2, #396
	str	r5, [r1, #908]
	bne	.LBB18_4
@ %bb.5:
	ldr	r1, [r0, #2492]
	ldr	r2, [r0]
	and	r1, r1, #-2147483648
	bic	r3, r2, #-2147483647
	tst	r2, #1
	orr	r1, r3, r1
	ldr	r3, [r0, #1584]
	eor	r1, r3, r1, lsr #1
	eorne	r1, r1, r12
	str	r1, [r0, #2492]
	mov	r1, #0
	pop	{r4, r5, r11, lr}
.LBB18_6:
	add	r2, r1, #1
	str	r2, [r0, #2496]
	ldr	r0, [r0, r1, lsl #2]
	movw	r1, #22144
	movt	r1, #40236
	eor	r0, r0, r0, lsr #11
	and	r1, r1, r0, lsl #7
	eor	r0, r1, r0
	movw	r1, #0
	movt	r1, #61382
	and	r1, r1, r0, lsl #15
	eor	r0, r1, r0
	eor	r0, r0, r0, lsr #18
	bx	lr
.Lfunc_end18:
	.size	_ZNSt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EEclEv, .Lfunc_end18-_ZNSt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EEclEv
	.fnend
                                        @ -- End function
	.section	.text._ZNSt24uniform_int_distributionIiEclISt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EEEEiRT_,"axG",%progbits,_ZNSt24uniform_int_distributionIiEclISt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EEEEiRT_,comdat
	.weak	_ZNSt24uniform_int_distributionIiEclISt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EEEEiRT_ @ -- Begin function _ZNSt24uniform_int_distributionIiEclISt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EEEEiRT_
	.p2align	2
	.type	_ZNSt24uniform_int_distributionIiEclISt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EEEEiRT_,%function
	.code	32                              @ @_ZNSt24uniform_int_distributionIiEclISt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EEEEiRT_
_ZNSt24uniform_int_distributionIiEclISt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EEEEiRT_:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r11, lr}
	mov	r5, r1
	mov	r8, r0
	ldrd	r0, r1, [r0]
	sub	r4, r1, r0
	adds	r6, r4, #1
	blo	.LBB19_2
@ %bb.1:
	mov	r0, r5
	bl	_ZNSt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EEclEv
	mov	r7, r0
	b	.LBB19_6
.LBB19_2:
	mov	r0, r5
	bl	_ZNSt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EEclEv
	umull	r9, r7, r0, r6
	cmp	r4, r9
	blo	.LBB19_6
@ %bb.3:
	mvn	r0, r4
	mov	r1, r6
	bl	__aeabi_uidivmod
	cmp	r1, r9
	bls	.LBB19_6
@ %bb.4:
	mov	r4, r1
.LBB19_5:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r5
	bl	_ZNSt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EEclEv
	umull	r0, r7, r0, r6
	cmp	r4, r0
	bhi	.LBB19_5
.LBB19_6:
	ldr	r0, [r8]
	add	r0, r0, r7
	pop	{r4, r5, r6, r7, r8, r9, r11, pc}
.Lfunc_end19:
	.size	_ZNSt24uniform_int_distributionIiEclISt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EEEEiRT_, .Lfunc_end19-_ZNSt24uniform_int_distributionIiEclISt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EEEEiRT_
	.fnend
                                        @ -- End function
	.section	.text._ZNSt23mersenne_twister_engineIyLj64ELj312ELj156ELj31ELy13043109905998158313ELj29ELy6148914691236517205ELj17ELy8202884508482404352ELj37ELy18444473444759240704ELj43ELy6364136223846793005EEclEv,"axG",%progbits,_ZNSt23mersenne_twister_engineIyLj64ELj312ELj156ELj31ELy13043109905998158313ELj29ELy6148914691236517205ELj17ELy8202884508482404352ELj37ELy18444473444759240704ELj43ELy6364136223846793005EEclEv,comdat
	.weak	_ZNSt23mersenne_twister_engineIyLj64ELj312ELj156ELj31ELy13043109905998158313ELj29ELy6148914691236517205ELj17ELy8202884508482404352ELj37ELy18444473444759240704ELj43ELy6364136223846793005EEclEv @ -- Begin function _ZNSt23mersenne_twister_engineIyLj64ELj312ELj156ELj31ELy13043109905998158313ELj29ELy6148914691236517205ELj17ELy8202884508482404352ELj37ELy18444473444759240704ELj43ELy6364136223846793005EEclEv
	.p2align	2
	.type	_ZNSt23mersenne_twister_engineIyLj64ELj312ELj156ELj31ELy13043109905998158313ELj29ELy6148914691236517205ELj17ELy8202884508482404352ELj37ELy18444473444759240704ELj43ELy6364136223846793005EEclEv,%function
	.code	32                              @ @_ZNSt23mersenne_twister_engineIyLj64ELj312ELj156ELj31ELy13043109905998158313ELj29ELy6148914691236517205ELj17ELy8202884508482404352ELj37ELy18444473444759240704ELj43ELy6364136223846793005EEclEv
_ZNSt23mersenne_twister_engineIyLj64ELj312ELj156ELj31ELy13043109905998158313ELj29ELy6148914691236517205ELj17ELy8202884508482404352ELj37ELy18444473444759240704ELj43ELy6364136223846793005EEclEv:
	.fnstart
@ %bb.0:
	.save	{r4, lr}
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #2496]
	cmp	r0, #312
	blo	.LBB20_2
@ %bb.1:
	mov	r0, r4
	bl	_ZNSt23mersenne_twister_engineIyLj64ELj312ELj156ELj31ELy13043109905998158313ELj29ELy6148914691236517205ELj17ELy8202884508482404352ELj37ELy18444473444759240704ELj43ELy6364136223846793005EE11_M_gen_randEv
	ldr	r0, [r4, #2496]
.LBB20_2:
	add	r1, r0, #1
	str	r1, [r4, #2496]
	ldr	r0, [r4, r0, lsl #3]!
	movw	r3, #21845
	movt	r3, #21845
	ldr	r1, [r4, #4]
	lsr	r2, r0, #29
	orr	r2, r2, r1, lsl #3
	and	r2, r2, r3
	movw	r3, #32767
	eor	r0, r2, r0
	mov	r2, #5
	and	r2, r2, r1, lsr #29
	movt	r3, #29142
	eor	r1, r2, r1
	lsl	r2, r1, #17
	orr	r2, r2, r0, lsr #15
	and	r2, r2, r3
	eor	r1, r2, r1
	movw	r2, #0
	movt	r2, #60838
	and	r2, r2, r0, lsl #17
	eor	r0, r2, r0
	movw	r2, #61152
	movt	r2, #65527
	and	r2, r2, r0, lsl #5
	eor	r1, r2, r1
	eor	r0, r0, r1, lsr #11
	pop	{r4, pc}
.Lfunc_end20:
	.size	_ZNSt23mersenne_twister_engineIyLj64ELj312ELj156ELj31ELy13043109905998158313ELj29ELy6148914691236517205ELj17ELy8202884508482404352ELj37ELy18444473444759240704ELj43ELy6364136223846793005EEclEv, .Lfunc_end20-_ZNSt23mersenne_twister_engineIyLj64ELj312ELj156ELj31ELy13043109905998158313ELj29ELy6148914691236517205ELj17ELy8202884508482404352ELj37ELy18444473444759240704ELj43ELy6364136223846793005EEclEv
	.fnend
                                        @ -- End function
	.section	.text._ZNSt6vectorIiNSt3pmr21polymorphic_allocatorIiEEE9push_backERKi,"axG",%progbits,_ZNSt6vectorIiNSt3pmr21polymorphic_allocatorIiEEE9push_backERKi,comdat
	.weak	_ZNSt6vectorIiNSt3pmr21polymorphic_allocatorIiEEE9push_backERKi @ -- Begin function _ZNSt6vectorIiNSt3pmr21polymorphic_allocatorIiEEE9push_backERKi
	.p2align	2
	.type	_ZNSt6vectorIiNSt3pmr21polymorphic_allocatorIiEEE9push_backERKi,%function
	.code	32                              @ @_ZNSt6vectorIiNSt3pmr21polymorphic_allocatorIiEEE9push_backERKi
_ZNSt6vectorIiNSt3pmr21polymorphic_allocatorIiEEE9push_backERKi:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r11, lr}
	push	{r4, r5, r11, lr}
	ldrd	r4, r5, [r0, #8]
	mov	r2, r1
	cmp	r4, r5
	beq	.LBB21_2
@ %bb.1:
	ldr	r1, [r2]
	str	r1, [r4], #4
	str	r4, [r0, #8]
	pop	{r4, r5, r11, pc}
.LBB21_2:
	mov	r1, r4
	pop	{r4, r5, r11, lr}
	b	_ZNSt6vectorIiNSt3pmr21polymorphic_allocatorIiEEE17_M_realloc_insertIJRKiEEEvN9__gnu_cxx17__normal_iteratorIPiS3_EEDpOT_
.Lfunc_end21:
	.size	_ZNSt6vectorIiNSt3pmr21polymorphic_allocatorIiEEE9push_backERKi, .Lfunc_end21-_ZNSt6vectorIiNSt3pmr21polymorphic_allocatorIiEEE9push_backERKi
	.fnend
                                        @ -- End function
	.section	.text._ZNSt6vectorIiNSt3pmr21polymorphic_allocatorIiEEED2Ev,"axG",%progbits,_ZNSt6vectorIiNSt3pmr21polymorphic_allocatorIiEEED2Ev,comdat
	.weak	_ZNSt6vectorIiNSt3pmr21polymorphic_allocatorIiEEED2Ev @ -- Begin function _ZNSt6vectorIiNSt3pmr21polymorphic_allocatorIiEEED2Ev
	.p2align	2
	.type	_ZNSt6vectorIiNSt3pmr21polymorphic_allocatorIiEEED2Ev,%function
	.code	32                              @ @_ZNSt6vectorIiNSt3pmr21polymorphic_allocatorIiEEED2Ev
_ZNSt6vectorIiNSt3pmr21polymorphic_allocatorIiEEED2Ev:
.Lfunc_begin12:
	.fnstart
@ %bb.0:
	.save	{r4, lr}
	push	{r4, lr}
	ldr	r1, [r0, #4]
	cmp	r1, #0
	popeq	{r4, pc}
.LBB22_1:
	ldr	r3, [r0]
	ldr	r2, [r0, #12]
	ldr	r4, [r3]
	sub	r2, r2, r1
	ldr	r12, [r4, #12]
.Ltmp635:
	mov	r4, r0
	mov	r0, r3
	mov	r3, #4
	blx	r12
	mov	r0, r4
.Ltmp636:
@ %bb.2:
	pop	{r4, pc}
.LBB22_3:
.Ltmp637:
	bl	__clang_call_terminate
.Lfunc_end22:
	.size	_ZNSt6vectorIiNSt3pmr21polymorphic_allocatorIiEEED2Ev, .Lfunc_end22-_ZNSt6vectorIiNSt3pmr21polymorphic_allocatorIiEEED2Ev
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table22:
.Lexception12:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	0                               @ @TType Encoding = absptr
	.uleb128 .Lttbase6-.Lttbaseref6
.Lttbaseref6:
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end12-.Lcst_begin12
.Lcst_begin12:
	.uleb128 .Ltmp635-.Lfunc_begin12        @ >> Call Site 1 <<
	.uleb128 .Ltmp636-.Ltmp635              @   Call between .Ltmp635 and .Ltmp636
	.uleb128 .Ltmp637-.Lfunc_begin12        @     jumps to .Ltmp637
	.byte	1                               @   On action: 1
.Lcst_end12:
	.byte	1                               @ >> Action Record 1 <<
                                        @   Catch TypeInfo 1
	.byte	0                               @   No further actions
	.p2align	2
                                        @ >> Catch TypeInfos <<
	.long	0                               @ TypeInfo 1
.Lttbase6:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEjcRKS3_,"axG",%progbits,_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEjcRKS3_,comdat
	.weak	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEjcRKS3_ @ -- Begin function _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEjcRKS3_
	.p2align	2
	.type	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEjcRKS3_,%function
	.code	32                              @ @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEjcRKS3_
_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEjcRKS3_:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r11, lr}
	push	{r4, r5, r6, r7, r11, lr}
	add	r7, r0, #8
	mov	r6, r2
	mov	r5, r1
	mov	r4, r0
	cmp	r1, #16
	str	r7, [r0]
	blo	.LBB23_4
@ %bb.1:
	cmn	r5, #1
	ble	.LBB23_10
@ %bb.2:
	add	r0, r5, #1
	cmn	r0, #1
	ble	.LBB23_9
@ %bb.3:
	bl	_Znwj
	mov	r7, r0
	str	r5, [r4, #8]
	str	r0, [r4]
	b	.LBB23_7
.LBB23_4:
	cmp	r5, #0
	beq	.LBB23_8
@ %bb.5:
	cmp	r5, #1
	bne	.LBB23_7
@ %bb.6:
	strb	r6, [r7]
	b	.LBB23_8
.LBB23_7:
	mov	r0, r7
	mov	r1, r6
	mov	r2, r5
	bl	memset
.LBB23_8:
	mov	r0, #0
	str	r5, [r4, #4]
	strb	r0, [r7, r5]
	mov	r0, r4
	pop	{r4, r5, r6, r7, r11, pc}
.LBB23_9:
	bl	_ZSt17__throw_bad_allocv
.LBB23_10:
	ldr	r0, .LCPI23_0
.LPC23_0:
	add	r0, pc, r0
	bl	_ZSt20__throw_length_errorPKc
	.p2align	2
@ %bb.11:
.LCPI23_0:
	.long	.L.str.19-(.LPC23_0+8)
.Lfunc_end23:
	.size	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEjcRKS3_, .Lfunc_end23-_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEjcRKS3_
	.fnend
                                        @ -- End function
	.section	.text._ZNSt3mapIiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEESt4lessIiENS5_ISt4pairIKiS7_EEEEixEOi,"axG",%progbits,_ZNSt3mapIiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEESt4lessIiENS5_ISt4pairIKiS7_EEEEixEOi,comdat
	.weak	_ZNSt3mapIiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEESt4lessIiENS5_ISt4pairIKiS7_EEEEixEOi @ -- Begin function _ZNSt3mapIiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEESt4lessIiENS5_ISt4pairIKiS7_EEEEixEOi
	.p2align	2
	.type	_ZNSt3mapIiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEESt4lessIiENS5_ISt4pairIKiS7_EEEEixEOi,%function
	.code	32                              @ @_ZNSt3mapIiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEESt4lessIiENS5_ISt4pairIKiS7_EEEEixEOi
_ZNSt3mapIiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEESt4lessIiENS5_ISt4pairIKiS7_EEEEixEOi:
	.fnstart
@ %bb.0:
	.save	{r4, lr}
	push	{r4, lr}
	.pad	#16
	sub	sp, sp, #16
	ldr	r2, [r0, #12]
	mov	r12, r1
	add	r1, r0, #8
	cmp	r2, #0
	beq	.LBB24_5
@ %bb.1:
	ldr	lr, [r12]
	mov	r3, r1
.LBB24_2:                               @ =>This Inner Loop Header: Depth=1
	ldr	r4, [r2, #16]
	cmp	r4, lr
	mov	r4, #8
	movwlt	r4, #12
	movge	r3, r2
	ldr	r2, [r2, r4]
	cmp	r2, #0
	bne	.LBB24_2
@ %bb.3:
	cmp	r3, r1
	beq	.LBB24_5
@ %bb.4:
	ldr	r1, [r3, #16]
	cmp	lr, r1
	mov	r1, r3
	bge	.LBB24_6
.LBB24_5:
	add	r2, sp, #11
	str	r12, [sp, #12]
	str	r2, [sp]
	add	r3, sp, #12
	ldr	r2, .LCPI24_0
.LPC24_0:
	add	r2, pc, r2
	bl	_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE22_M_emplace_hint_uniqueIJRKSt21piecewise_construct_tSt5tupleIJOiEESL_IJEEEEESt17_Rb_tree_iteratorISA_ESt23_Rb_tree_const_iteratorISA_EDpOT_
	mov	r3, r0
.LBB24_6:
	add	r0, r3, #20
	add	sp, sp, #16
	pop	{r4, pc}
	.p2align	2
@ %bb.7:
.LCPI24_0:
	.long	_ZSt19piecewise_construct-(.LPC24_0+8)
.Lfunc_end24:
	.size	_ZNSt3mapIiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEESt4lessIiENS5_ISt4pairIKiS7_EEEEixEOi, .Lfunc_end24-_ZNSt3mapIiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEESt4lessIiENS5_ISt4pairIKiS7_EEEEixEOi
	.fnend
                                        @ -- End function
	.section	.text._ZNSt3mapIiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEESt4lessIiENS5_ISt4pairIKiS7_EEEE5eraseERSB_,"axG",%progbits,_ZNSt3mapIiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEESt4lessIiENS5_ISt4pairIKiS7_EEEE5eraseERSB_,comdat
	.weak	_ZNSt3mapIiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEESt4lessIiENS5_ISt4pairIKiS7_EEEE5eraseERSB_ @ -- Begin function _ZNSt3mapIiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEESt4lessIiENS5_ISt4pairIKiS7_EEEE5eraseERSB_
	.p2align	2
	.type	_ZNSt3mapIiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEESt4lessIiENS5_ISt4pairIKiS7_EEEE5eraseERSB_,%function
	.code	32                              @ @_ZNSt3mapIiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEESt4lessIiENS5_ISt4pairIKiS7_EEEE5eraseERSB_
_ZNSt3mapIiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEESt4lessIiENS5_ISt4pairIKiS7_EEEE5eraseERSB_:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, lr}
	push	{r4, r5, r6, lr}
	mov	r3, r1
	ldr	r1, [r0, #12]
	add	r2, r0, #8
	mov	r5, r0
	cmp	r1, #0
	beq	.LBB25_7
@ %bb.1:
	ldr	r0, [r3]
	b	.LBB25_4
.LBB25_2:                               @   in Loop: Header=BB25_4 Depth=1
	add	r3, r1, #12
.LBB25_3:                               @   in Loop: Header=BB25_4 Depth=1
	ldr	r1, [r3]
	cmp	r1, #0
	beq	.LBB25_7
.LBB25_4:                               @ =>This Inner Loop Header: Depth=1
	ldr	r3, [r1, #16]
	cmp	r3, r0
	blt	.LBB25_2
@ %bb.5:                                @   in Loop: Header=BB25_4 Depth=1
	cmp	r0, r3
	bge	.LBB25_8
@ %bb.6:                                @   in Loop: Header=BB25_4 Depth=1
	add	r3, r1, #8
	mov	r2, r1
	b	.LBB25_3
.LBB25_7:
	mov	r1, r2
	b	.LBB25_13
.LBB25_8:
	ldr	r6, [r1, #8]
	ldr	r3, [r1, #12]
.LBB25_9:                               @ =>This Inner Loop Header: Depth=1
	cmp	r6, #0
	beq	.LBB25_12
@ %bb.10:                               @   in Loop: Header=BB25_9 Depth=1
	ldr	r4, [r6, #16]
	cmp	r4, r0
	mov	r4, #8
	movwlt	r4, #12
	movge	r1, r6
	ldr	r6, [r6, r4]
	b	.LBB25_9
.LBB25_11:                              @   in Loop: Header=BB25_12 Depth=1
	ldr	r6, [r3, #16]
	cmp	r0, r6
	mov	r6, #12
	movwlt	r6, #8
	movlt	r2, r3
	ldr	r3, [r3, r6]
.LBB25_12:                              @ =>This Inner Loop Header: Depth=1
	cmp	r3, #0
	bne	.LBB25_11
.LBB25_13:
	mov	r0, r5
	ldr	r4, [r5, #24]
	bl	_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE12_M_erase_auxESt23_Rb_tree_const_iteratorISA_ESI_
	ldr	r0, [r5, #24]
	sub	r0, r4, r0
	pop	{r4, r5, r6, pc}
.Lfunc_end25:
	.size	_ZNSt3mapIiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEESt4lessIiENS5_ISt4pairIKiS7_EEEE5eraseERSB_, .Lfunc_end25-_ZNSt3mapIiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEESt4lessIiENS5_ISt4pairIKiS7_EEEE5eraseERSB_
	.fnend
                                        @ -- End function
	.section	.text._ZNSt3mapIiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEESt4lessIiENS5_ISt4pairIKiS7_EEEED2Ev,"axG",%progbits,_ZNSt3mapIiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEESt4lessIiENS5_ISt4pairIKiS7_EEEED2Ev,comdat
	.weak	_ZNSt3mapIiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEESt4lessIiENS5_ISt4pairIKiS7_EEEED2Ev @ -- Begin function _ZNSt3mapIiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEESt4lessIiENS5_ISt4pairIKiS7_EEEED2Ev
	.p2align	2
	.type	_ZNSt3mapIiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEESt4lessIiENS5_ISt4pairIKiS7_EEEED2Ev,%function
	.code	32                              @ @_ZNSt3mapIiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEESt4lessIiENS5_ISt4pairIKiS7_EEEED2Ev
_ZNSt3mapIiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEESt4lessIiENS5_ISt4pairIKiS7_EEEED2Ev:
.Lfunc_begin13:
	.fnstart
@ %bb.0:
	.save	{r4, lr}
	push	{r4, lr}
	ldr	r1, [r0, #12]
	mov	r4, r0
.Ltmp638:
	bl	_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE8_M_eraseEPSt13_Rb_tree_nodeISA_E
.Ltmp639:
@ %bb.1:
	mov	r0, r4
	pop	{r4, pc}
.LBB26_2:
.Ltmp640:
	bl	__clang_call_terminate
.Lfunc_end26:
	.size	_ZNSt3mapIiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEESt4lessIiENS5_ISt4pairIKiS7_EEEED2Ev, .Lfunc_end26-_ZNSt3mapIiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEESt4lessIiENS5_ISt4pairIKiS7_EEEED2Ev
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table26:
.Lexception13:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	0                               @ @TType Encoding = absptr
	.uleb128 .Lttbase7-.Lttbaseref7
.Lttbaseref7:
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end13-.Lcst_begin13
.Lcst_begin13:
	.uleb128 .Ltmp638-.Lfunc_begin13        @ >> Call Site 1 <<
	.uleb128 .Ltmp639-.Ltmp638              @   Call between .Ltmp638 and .Ltmp639
	.uleb128 .Ltmp640-.Lfunc_begin13        @     jumps to .Ltmp640
	.byte	1                               @   On action: 1
.Lcst_end13:
	.byte	1                               @ >> Action Record 1 <<
                                        @   Catch TypeInfo 1
	.byte	0                               @   No further actions
	.p2align	2
                                        @ >> Catch TypeInfos <<
	.long	0                               @ TypeInfo 1
.Lttbase7:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZNSt7__cxx114listIiNSt3pmr21polymorphic_allocatorIiEEE9push_backERKi,"axG",%progbits,_ZNSt7__cxx114listIiNSt3pmr21polymorphic_allocatorIiEEE9push_backERKi,comdat
	.weak	_ZNSt7__cxx114listIiNSt3pmr21polymorphic_allocatorIiEEE9push_backERKi @ -- Begin function _ZNSt7__cxx114listIiNSt3pmr21polymorphic_allocatorIiEEE9push_backERKi
	.p2align	2
	.type	_ZNSt7__cxx114listIiNSt3pmr21polymorphic_allocatorIiEEE9push_backERKi,%function
	.code	32                              @ @_ZNSt7__cxx114listIiNSt3pmr21polymorphic_allocatorIiEEE9push_backERKi
_ZNSt7__cxx114listIiNSt3pmr21polymorphic_allocatorIiEEE9push_backERKi:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r11, lr}
	push	{r4, r5, r11, lr}
	mov	r5, r0
	ldr	r0, [r0]
	mov	r4, r1
	mov	r2, #4
	ldr	r1, [r0]
	ldr	r3, [r1, #8]
	mov	r1, #12
	blx	r3
	ldr	r1, [r4]
	str	r1, [r0, #8]
	add	r1, r5, #4
	bl	_ZNSt8__detail15_List_node_base7_M_hookEPS0_
	ldr	r0, [r5, #12]
	add	r0, r0, #1
	str	r0, [r5, #12]
	pop	{r4, r5, r11, pc}
.Lfunc_end27:
	.size	_ZNSt7__cxx114listIiNSt3pmr21polymorphic_allocatorIiEEE9push_backERKi, .Lfunc_end27-_ZNSt7__cxx114listIiNSt3pmr21polymorphic_allocatorIiEEE9push_backERKi
	.fnend
                                        @ -- End function
	.section	.text._ZNSt7__cxx114listIiNSt3pmr21polymorphic_allocatorIiEEE4sortEv,"axG",%progbits,_ZNSt7__cxx114listIiNSt3pmr21polymorphic_allocatorIiEEE4sortEv,comdat
	.weak	_ZNSt7__cxx114listIiNSt3pmr21polymorphic_allocatorIiEEE4sortEv @ -- Begin function _ZNSt7__cxx114listIiNSt3pmr21polymorphic_allocatorIiEEE4sortEv
	.p2align	2
	.type	_ZNSt7__cxx114listIiNSt3pmr21polymorphic_allocatorIiEEE4sortEv,%function
	.code	32                              @ @_ZNSt7__cxx114listIiNSt3pmr21polymorphic_allocatorIiEEE4sortEv
_ZNSt7__cxx114listIiNSt3pmr21polymorphic_allocatorIiEEE4sortEv:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#532
	sub	sp, sp, #532
	mov	r11, r0
	ldr	r1, [r11, #4]!
	cmp	r1, r11
	ldrne	r0, [r1]
	cmpne	r0, r11
	bne	.LBB28_2
@ %bb.1:
	add	sp, sp, #532
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB28_2:
	add	r6, sp, #524
	add	r7, sp, #12
	mov	r0, #0
	str	r6, [sp, #524]
	str	r6, [sp, #528]
.LBB28_3:                               @ =>This Inner Loop Header: Depth=1
	add	r2, r7, r0
	str	r2, [r7, r0]
	add	r0, r0, #8
	cmp	r0, #512
	str	r2, [r2, #4]
	bne	.LBB28_3
@ %bb.4:
	mov	r8, #0
	str	r11, [sp, #8]                   @ 4-byte Spill
	b	.LBB28_8
.LBB28_5:                               @   in Loop: Header=BB28_8 Depth=1
	mov	r4, #8
.LBB28_6:                               @   in Loop: Header=BB28_8 Depth=1
	clz	r0, r8
	mov	r1, r7
	lsr	r10, r0, #5
	mov	r0, r6
	bl	_ZNSt8__detail15_List_node_base4swapERS0_S1_
.LBB28_7:                               @   in Loop: Header=BB28_8 Depth=1
	ldr	r1, [r11]
	add	r8, r8, r4
	add	r7, sp, #12
	cmp	r1, r11
	beq	.LBB28_22
.LBB28_8:                               @ =>This Loop Header: Depth=1
                                        @     Child Loop BB28_11 Depth 2
                                        @       Child Loop BB28_16 Depth 3
	ldr	r2, [r1]
	mov	r0, r6
	bl	_ZNSt8__detail15_List_node_base11_M_transferEPS0_S1_
	add	r9, r7, r8
	cmp	r8, #0
	beq	.LBB28_5
@ %bb.9:                                @   in Loop: Header=BB28_8 Depth=1
	add	r0, sp, #12
	b	.LBB28_11
.LBB28_10:                              @   in Loop: Header=BB28_11 Depth=2
	mov	r0, r6
	mov	r1, r7
	bl	_ZNSt8__detail15_List_node_base4swapERS0_S1_
	add	r0, r7, #8
	cmp	r0, r9
	beq	.LBB28_21
.LBB28_11:                              @   Parent Loop BB28_8 Depth=1
                                        @ =>  This Loop Header: Depth=2
                                        @       Child Loop BB28_16 Depth 3
	ldr	r11, [r0]
	mov	r7, r0
	subs	r10, r11, r0
	movwne	r10, #1
	cmp	r11, r0
	beq	.LBB28_20
@ %bb.12:                               @   in Loop: Header=BB28_11 Depth=2
	ldr	r1, [sp, #524]
	cmp	r1, r6
	beq	.LBB28_10
@ %bb.13:                               @   in Loop: Header=BB28_11 Depth=2
	mov	r4, r11
	b	.LBB28_16
.LBB28_14:                              @   in Loop: Header=BB28_16 Depth=3
	ldr	r5, [r1]
	mov	r0, r4
	mov	r2, r5
	bl	_ZNSt8__detail15_List_node_base11_M_transferEPS0_S1_
	mov	r1, r5
.LBB28_15:                              @   in Loop: Header=BB28_16 Depth=3
	cmp	r1, r6
	cmpne	r4, r7
	beq	.LBB28_18
.LBB28_16:                              @   Parent Loop BB28_8 Depth=1
                                        @     Parent Loop BB28_11 Depth=2
                                        @ =>    This Inner Loop Header: Depth=3
	ldr	r0, [r4, #8]
	ldr	r2, [r1, #8]
	cmp	r2, r0
	blt	.LBB28_14
@ %bb.17:                               @   in Loop: Header=BB28_16 Depth=3
	ldr	r4, [r4]
	b	.LBB28_15
.LBB28_18:                              @   in Loop: Header=BB28_11 Depth=2
	cmp	r1, r6
	beq	.LBB28_10
@ %bb.19:                               @   in Loop: Header=BB28_11 Depth=2
	mov	r0, r7
	mov	r2, r6
	bl	_ZNSt8__detail15_List_node_base11_M_transferEPS0_S1_
	b	.LBB28_10
.LBB28_20:                              @   in Loop: Header=BB28_8 Depth=1
	mov	r4, #0
	ldr	r11, [sp, #8]                   @ 4-byte Reload
	b	.LBB28_6
.LBB28_21:                              @   in Loop: Header=BB28_8 Depth=1
	mov	r0, r6
	mov	r1, r9
	bl	_ZNSt8__detail15_List_node_base4swapERS0_S1_
	subs	r0, r11, r7
	ldr	r11, [sp, #8]                   @ 4-byte Reload
	movwne	r0, #1
	lsl	r4, r0, #3
	b	.LBB28_7
.LBB28_22:
	cmp	r8, #8
	bne	.LBB28_24
.LBB28_23:
	add	r0, r9, r10, lsl #3
	mov	r1, r11
	sub	r0, r0, #8
	bl	_ZNSt8__detail15_List_node_base4swapERS0_S1_
	add	sp, sp, #532
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB28_24:
	add	r6, sp, #12
	add	r8, r6, r8
	add	r0, r6, #8
	b	.LBB28_26
.LBB28_25:                              @   in Loop: Header=BB28_26 Depth=1
	add	r0, r7, #8
	mov	r6, r7
	cmp	r0, r8
	beq	.LBB28_23
.LBB28_26:                              @ =>This Loop Header: Depth=1
                                        @     Child Loop BB28_31 Depth 2
	ldr	r1, [r6]
	mov	r7, r0
	ldr	r4, [r6, #8]
	subs	r0, r1, r6
	movwne	r0, #1
	cmp	r4, r7
	cmpne	r1, r6
	bne	.LBB28_31
.LBB28_27:                              @   in Loop: Header=BB28_26 Depth=1
	cmp	r0, #0
	beq	.LBB28_25
@ %bb.28:                               @   in Loop: Header=BB28_26 Depth=1
	mov	r0, r7
	mov	r2, r6
	bl	_ZNSt8__detail15_List_node_base11_M_transferEPS0_S1_
	b	.LBB28_25
.LBB28_29:                              @   in Loop: Header=BB28_31 Depth=2
	ldr	r4, [r4]
.LBB28_30:                              @   in Loop: Header=BB28_31 Depth=2
	subs	r0, r1, r6
	movwne	r0, #1
	cmp	r1, r6
	cmpne	r4, r7
	beq	.LBB28_27
.LBB28_31:                              @   Parent Loop BB28_26 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	ldr	r0, [r4, #8]
	ldr	r2, [r1, #8]
	cmp	r2, r0
	bge	.LBB28_29
@ %bb.32:                               @   in Loop: Header=BB28_31 Depth=2
	ldr	r5, [r1]
	mov	r0, r4
	mov	r2, r5
	bl	_ZNSt8__detail15_List_node_base11_M_transferEPS0_S1_
	mov	r1, r5
	b	.LBB28_30
.Lfunc_end28:
	.size	_ZNSt7__cxx114listIiNSt3pmr21polymorphic_allocatorIiEEE4sortEv, .Lfunc_end28-_ZNSt7__cxx114listIiNSt3pmr21polymorphic_allocatorIiEEE4sortEv
	.fnend
                                        @ -- End function
	.section	.text._ZNSt7__cxx1110_List_baseIiNSt3pmr21polymorphic_allocatorIiEEED2Ev,"axG",%progbits,_ZNSt7__cxx1110_List_baseIiNSt3pmr21polymorphic_allocatorIiEEED2Ev,comdat
	.weak	_ZNSt7__cxx1110_List_baseIiNSt3pmr21polymorphic_allocatorIiEEED2Ev @ -- Begin function _ZNSt7__cxx1110_List_baseIiNSt3pmr21polymorphic_allocatorIiEEED2Ev
	.p2align	2
	.type	_ZNSt7__cxx1110_List_baseIiNSt3pmr21polymorphic_allocatorIiEEED2Ev,%function
	.code	32                              @ @_ZNSt7__cxx1110_List_baseIiNSt3pmr21polymorphic_allocatorIiEEED2Ev
_ZNSt7__cxx1110_List_baseIiNSt3pmr21polymorphic_allocatorIiEEED2Ev:
.Lfunc_begin14:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r11, lr}
	push	{r4, r5, r6, r7, r11, lr}
	mov	r5, r0
	mov	r7, r0
	ldr	r1, [r5, #4]!
.LBB29_1:                               @ =>This Inner Loop Header: Depth=1
	cmp	r1, r5
	beq	.LBB29_3
@ %bb.2:                                @   in Loop: Header=BB29_1 Depth=1
	ldr	r0, [r7]
	ldr	r6, [r1]
	ldr	r2, [r0]
	ldr	r4, [r2, #12]
.Ltmp641:
	mov	r2, #12
	mov	r3, #4
	blx	r4
.Ltmp642:
	mov	r1, r6
	b	.LBB29_1
.LBB29_3:
	mov	r0, r7
	pop	{r4, r5, r6, r7, r11, pc}
.LBB29_4:
.Ltmp643:
	bl	__clang_call_terminate
.Lfunc_end29:
	.size	_ZNSt7__cxx1110_List_baseIiNSt3pmr21polymorphic_allocatorIiEEED2Ev, .Lfunc_end29-_ZNSt7__cxx1110_List_baseIiNSt3pmr21polymorphic_allocatorIiEEED2Ev
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table29:
.Lexception14:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	0                               @ @TType Encoding = absptr
	.uleb128 .Lttbase8-.Lttbaseref8
.Lttbaseref8:
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end14-.Lcst_begin14
.Lcst_begin14:
	.uleb128 .Ltmp641-.Lfunc_begin14        @ >> Call Site 1 <<
	.uleb128 .Ltmp642-.Ltmp641              @   Call between .Ltmp641 and .Ltmp642
	.uleb128 .Ltmp643-.Lfunc_begin14        @     jumps to .Ltmp643
	.byte	1                               @   On action: 1
.Lcst_end14:
	.byte	1                               @ >> Action Record 1 <<
                                        @   Catch TypeInfo 1
	.byte	0                               @   No further actions
	.p2align	2
                                        @ >> Catch TypeInfos <<
	.long	0                               @ TypeInfo 1
.Lttbase8:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZNSt6gsliceC2EjRKSt8valarrayIjES3_,"axG",%progbits,_ZNSt6gsliceC2EjRKSt8valarrayIjES3_,comdat
	.weak	_ZNSt6gsliceC2EjRKSt8valarrayIjES3_ @ -- Begin function _ZNSt6gsliceC2EjRKSt8valarrayIjES3_
	.p2align	2
	.type	_ZNSt6gsliceC2EjRKSt8valarrayIjES3_,%function
	.code	32                              @ @_ZNSt6gsliceC2EjRKSt8valarrayIjES3_
_ZNSt6gsliceC2EjRKSt8valarrayIjES3_:
.Lfunc_begin15:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, lr}
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	mov	r0, #32
	mov	r8, r3
	mov	r7, r2
	mov	r6, r1
	bl	_Znwj
	mov	r5, r0
.Ltmp644:
	mov	r1, r6
	mov	r2, r7
	mov	r3, r8
	bl	_ZNSt6gslice8_IndexerC1EjRKSt8valarrayIjES4_
.Ltmp645:
@ %bb.1:
	mov	r0, r4
	str	r5, [r4]
	pop	{r4, r5, r6, r7, r8, pc}
.LBB30_2:
.Ltmp646:
	mov	r0, r5
	bl	_ZdlPv
	bl	__cxa_end_cleanup
.Lfunc_end30:
	.size	_ZNSt6gsliceC2EjRKSt8valarrayIjES3_, .Lfunc_end30-_ZNSt6gsliceC2EjRKSt8valarrayIjES3_
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table30:
.Lexception15:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	255                             @ @TType Encoding = omit
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end15-.Lcst_begin15
.Lcst_begin15:
	.uleb128 .Lfunc_begin15-.Lfunc_begin15  @ >> Call Site 1 <<
	.uleb128 .Ltmp644-.Lfunc_begin15        @   Call between .Lfunc_begin15 and .Ltmp644
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp644-.Lfunc_begin15        @ >> Call Site 2 <<
	.uleb128 .Ltmp645-.Ltmp644              @   Call between .Ltmp644 and .Ltmp645
	.uleb128 .Ltmp646-.Lfunc_begin15        @     jumps to .Ltmp646
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp645-.Lfunc_begin15        @ >> Call Site 3 <<
	.uleb128 .Lfunc_end30-.Ltmp645          @   Call between .Ltmp645 and .Lfunc_end30
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end15:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZNSt8valarrayIiEC2ERKSt12gslice_arrayIiE,"axG",%progbits,_ZNSt8valarrayIiEC2ERKSt12gslice_arrayIiE,comdat
	.weak	_ZNSt8valarrayIiEC2ERKSt12gslice_arrayIiE @ -- Begin function _ZNSt8valarrayIiEC2ERKSt12gslice_arrayIiE
	.p2align	2
	.type	_ZNSt8valarrayIiEC2ERKSt12gslice_arrayIiE,%function
	.code	32                              @ @_ZNSt8valarrayIiEC2ERKSt12gslice_arrayIiE
_ZNSt8valarrayIiEC2ERKSt12gslice_arrayIiE:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r11, lr}
	push	{r4, r5, r11, lr}
	mov	r5, r0
	ldr	r0, [r1, #4]
	mov	r4, r1
	ldr	r0, [r0]
	str	r0, [r5]
	lsl	r0, r0, #2
	bl	_Znwj
	ldr	r2, [r5]
	mov	r1, r0
	mov	r0, r5
	str	r1, [r5, #4]
	cmp	r2, #0
	beq	.LBB31_3
@ %bb.1:
	ldrd	r4, r5, [r4]
	ldr	r3, [r5, #4]
.LBB31_2:                               @ =>This Inner Loop Header: Depth=1
	ldr	r5, [r3], #4
	subs	r2, r2, #1
	ldr	r5, [r4, r5, lsl #2]
	str	r5, [r1], #4
	bne	.LBB31_2
.LBB31_3:
	pop	{r4, r5, r11, pc}
.Lfunc_end31:
	.size	_ZNSt8valarrayIiEC2ERKSt12gslice_arrayIiE, .Lfunc_end31-_ZNSt8valarrayIiEC2ERKSt12gslice_arrayIiE
	.fnend
                                        @ -- End function
	.section	.text._ZNSt6gsliceD2Ev,"axG",%progbits,_ZNSt6gsliceD2Ev,comdat
	.weak	_ZNSt6gsliceD2Ev                @ -- Begin function _ZNSt6gsliceD2Ev
	.p2align	2
	.type	_ZNSt6gsliceD2Ev,%function
	.code	32                              @ @_ZNSt6gsliceD2Ev
_ZNSt6gsliceD2Ev:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r11, lr}
	push	{r4, r5, r11, lr}
	ldr	r4, [r0]
	cmp	r4, #0
	beq	.LBB32_3
@ %bb.1:
	ldr	r1, [r4]
	subs	r1, r1, #1
	str	r1, [r4]
	popne	{r4, r5, r11, pc}
.LBB32_2:
	ldr	r1, [r4, #28]
	mov	r5, r0
	mov	r0, r1
	bl	_ZdlPv
	ldr	r0, [r4, #20]
	bl	_ZdlPv
	ldr	r0, [r4, #12]
	bl	_ZdlPv
	mov	r0, r4
	bl	_ZdlPv
	mov	r0, r5
.LBB32_3:
	pop	{r4, r5, r11, pc}
.Lfunc_end32:
	.size	_ZNSt6gsliceD2Ev, .Lfunc_end32-_ZNSt6gsliceD2Ev
	.fnend
                                        @ -- End function
	.section	.text._ZSteqRKSt10error_codeRKSt15error_condition,"axG",%progbits,_ZSteqRKSt10error_codeRKSt15error_condition,comdat
	.weak	_ZSteqRKSt10error_codeRKSt15error_condition @ -- Begin function _ZSteqRKSt10error_codeRKSt15error_condition
	.p2align	2
	.type	_ZSteqRKSt10error_codeRKSt15error_condition,%function
	.code	32                              @ @_ZSteqRKSt10error_codeRKSt15error_condition
_ZSteqRKSt10error_codeRKSt15error_condition:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, lr}
	push	{r4, r5, r6, lr}
	ldrd	r2, r3, [r0]
	mov	r6, r0
	ldr	r0, [r3]
	mov	r5, r1
	mov	r1, r2
	mov	r2, r5
	ldr	r4, [r0, #24]
	mov	r0, r3
	blx	r4
	cmp	r0, #0
	beq	.LBB33_2
@ %bb.1:
	mov	r0, #1
	pop	{r4, r5, r6, pc}
.LBB33_2:
	ldrd	r2, r3, [r5]
	mov	r1, r6
	ldr	r0, [r3]
	ldr	r12, [r0, #28]
	mov	r0, r3
	pop	{r4, r5, r6, lr}
	bx	r12
.Lfunc_end33:
	.size	_ZSteqRKSt10error_codeRKSt15error_condition, .Lfunc_end33-_ZSteqRKSt10error_codeRKSt15error_condition
	.cantunwind
	.fnend
                                        @ -- End function
	.text
	.p2align	2                               @ -- Begin function _ZNSt6threadC2IZ4mainE3$_5JEvEEOT_DpOT0_
	.type	_ZNSt6threadC2IZ4mainE3$_5JEvEEOT_DpOT0_,%function
	.code	32                              @ @"_ZNSt6threadC2IZ4mainE3$_5JEvEEOT_DpOT0_"
_ZNSt6threadC2IZ4mainE3$_5JEvEEOT_DpOT0_:
.Lfunc_begin16:
	.fnstart
@ %bb.0:
	.save	{r4, lr}
	push	{r4, lr}
	.pad	#8
	sub	sp, sp, #8
	mov	r4, r0
	mov	r0, #0
	str	r0, [r4]
	mov	r0, #8
	bl	_Znwj
	ldr	r1, .LCPI34_0
	str	r0, [sp, #4]
.LPC34_0:
	add	r1, pc, r1
	add	r1, r1, #8
	str	r1, [r0]
.Ltmp647:
	ldr	r2, .LCPI34_1
	add	r1, sp, #4
	mov	r0, r4
.LPC34_1:
	add	r2, pc, r2
	bl	_ZNSt6thread15_M_start_threadESt10unique_ptrINS_6_StateESt14default_deleteIS1_EEPFvvE
.Ltmp648:
@ %bb.1:
	ldr	r0, [sp, #4]
	cmp	r0, #0
	beq	.LBB34_3
@ %bb.2:
	ldr	r1, [r0]
	ldr	r1, [r1, #4]
	blx	r1
.LBB34_3:
	mov	r0, r4
	add	sp, sp, #8
	pop	{r4, pc}
.LBB34_4:
.Ltmp649:
	ldr	r0, [sp, #4]
	cmp	r0, #0
	beq	.LBB34_6
@ %bb.5:
	ldr	r1, [r0]
	ldr	r1, [r1, #4]
	blx	r1
.LBB34_6:
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.7:
.LCPI34_0:
	.long	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_5EEEEEE-(.LPC34_0+8)
.LCPI34_1:
	.long	_ZNSt6thread24_M_thread_deps_never_runEv-(.LPC34_1+8)
.Lfunc_end34:
	.size	_ZNSt6threadC2IZ4mainE3$_5JEvEEOT_DpOT0_, .Lfunc_end34-_ZNSt6threadC2IZ4mainE3$_5JEvEEOT_DpOT0_
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table34:
.Lexception16:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	255                             @ @TType Encoding = omit
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end16-.Lcst_begin16
.Lcst_begin16:
	.uleb128 .Lfunc_begin16-.Lfunc_begin16  @ >> Call Site 1 <<
	.uleb128 .Ltmp647-.Lfunc_begin16        @   Call between .Lfunc_begin16 and .Ltmp647
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp647-.Lfunc_begin16        @ >> Call Site 2 <<
	.uleb128 .Ltmp648-.Ltmp647              @   Call between .Ltmp647 and .Ltmp648
	.uleb128 .Ltmp649-.Lfunc_begin16        @     jumps to .Ltmp649
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp648-.Lfunc_begin16        @ >> Call Site 3 <<
	.uleb128 .Lfunc_end34-.Ltmp648          @   Call between .Ltmp648 and .Lfunc_end34
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end16:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZSt12atomic_storeIiEvPSt10shared_ptrIT_ES2_,"axG",%progbits,_ZSt12atomic_storeIiEvPSt10shared_ptrIT_ES2_,comdat
	.weak	_ZSt12atomic_storeIiEvPSt10shared_ptrIT_ES2_ @ -- Begin function _ZSt12atomic_storeIiEvPSt10shared_ptrIT_ES2_
	.p2align	2
	.type	_ZSt12atomic_storeIiEvPSt10shared_ptrIT_ES2_,%function
	.code	32                              @ @_ZSt12atomic_storeIiEvPSt10shared_ptrIT_ES2_
_ZSt12atomic_storeIiEvPSt10shared_ptrIT_ES2_:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r11, lr}
	push	{r4, r5, r6, r7, r11, lr}
	.pad	#8
	sub	sp, sp, #8
	mov	r5, r0
	mov	r0, #0
	ldm	r1, {r4, r7}
	str	r0, [r1]
	str	r0, [r1, #4]
	add	r0, sp, #6
	mov	r1, r5
	bl	_ZNSt10_Sp_lockerC1EPKv
	str	r4, [r5]
	ldr	r4, [r5, #4]
	str	r7, [r5, #4]
	bl	_ZNSt10_Sp_lockerD1Ev
	cmp	r4, #0
	beq	.LBB35_3
@ %bb.1:
	ldr	r5, .LCPI35_0
	add	r0, r4, #4
.LPC35_0:
	ldr	r5, [pc, r5]
	ldrb	r1, [r5]
	cmp	r1, #0
	beq	.LBB35_4
@ %bb.2:
	ldr	r1, [r0]
	sub	r2, r1, #1
	str	r2, [r0]
	cmp	r1, #1
	beq	.LBB35_7
.LBB35_3:
	add	sp, sp, #8
	pop	{r4, r5, r6, r7, r11, pc}
.LBB35_4:
	dmb	ish
.LBB35_5:                               @ =>This Inner Loop Header: Depth=1
	ldrex	r1, [r0]
	sub	r2, r1, #1
	strex	r3, r2, [r0]
	cmp	r3, #0
	bne	.LBB35_5
@ %bb.6:
	dmb	ish
	cmp	r1, #1
	bne	.LBB35_3
.LBB35_7:
	mov	r6, r4
	ldr	r0, [r6], #8
	ldr	r1, [r0, #8]
	mov	r0, r4
	blx	r1
	ldrb	r0, [r5]
	cmp	r0, #0
	beq	.LBB35_9
@ %bb.8:
	ldr	r0, [r6]
	sub	r1, r0, #1
	str	r1, [r6]
	cmp	r0, #1
	bne	.LBB35_3
	b	.LBB35_12
.LBB35_9:
	dmb	ish
.LBB35_10:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r0, [r6]
	sub	r1, r0, #1
	strex	r2, r1, [r6]
	cmp	r2, #0
	bne	.LBB35_10
@ %bb.11:
	dmb	ish
	cmp	r0, #1
	bne	.LBB35_3
.LBB35_12:
	ldr	r0, [r4]
	ldr	r1, [r0, #12]
	mov	r0, r4
	blx	r1
	add	sp, sp, #8
	pop	{r4, r5, r6, r7, r11, pc}
	.p2align	2
@ %bb.13:
.LCPI35_0:
.Ltmp954:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC35_0+8)-.Ltmp954)
.Lfunc_end35:
	.size	_ZSt12atomic_storeIiEvPSt10shared_ptrIT_ES2_, .Lfunc_end35-_ZSt12atomic_storeIiEvPSt10shared_ptrIT_ES2_
	.fnend
                                        @ -- End function
	.section	.text._ZNSt12__shared_ptrIiLN9__gnu_cxx12_Lock_policyE2EED2Ev,"axG",%progbits,_ZNSt12__shared_ptrIiLN9__gnu_cxx12_Lock_policyE2EED2Ev,comdat
	.weak	_ZNSt12__shared_ptrIiLN9__gnu_cxx12_Lock_policyE2EED2Ev @ -- Begin function _ZNSt12__shared_ptrIiLN9__gnu_cxx12_Lock_policyE2EED2Ev
	.p2align	2
	.type	_ZNSt12__shared_ptrIiLN9__gnu_cxx12_Lock_policyE2EED2Ev,%function
	.code	32                              @ @_ZNSt12__shared_ptrIiLN9__gnu_cxx12_Lock_policyE2EED2Ev
_ZNSt12__shared_ptrIiLN9__gnu_cxx12_Lock_policyE2EED2Ev:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r11, lr}
	push	{r4, r5, r6, r7, r11, lr}
	ldr	r4, [r0, #4]
	cmp	r4, #0
	beq	.LBB36_3
@ %bb.1:
	ldr	r6, .LCPI36_0
	add	r1, r4, #4
.LPC36_0:
	ldr	r6, [pc, r6]
	ldrb	r2, [r6]
	cmp	r2, #0
	beq	.LBB36_4
@ %bb.2:
	ldr	r2, [r1]
	sub	r3, r2, #1
	str	r3, [r1]
	cmp	r2, #1
	beq	.LBB36_7
.LBB36_3:
	pop	{r4, r5, r6, r7, r11, pc}
.LBB36_4:
	dmb	ish
.LBB36_5:                               @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r1]
	sub	r3, r2, #1
	strex	r7, r3, [r1]
	cmp	r7, #0
	bne	.LBB36_5
@ %bb.6:
	dmb	ish
	cmp	r2, #1
	bne	.LBB36_3
.LBB36_7:
	mov	r7, r4
	mov	r5, r0
	ldr	r0, [r7], #8
	ldr	r1, [r0, #8]
	mov	r0, r4
	blx	r1
	ldrb	r0, [r6]
	cmp	r0, #0
	beq	.LBB36_9
@ %bb.8:
	ldr	r1, [r7]
	sub	r0, r1, #1
	str	r0, [r7]
	b	.LBB36_12
.LBB36_9:
	dmb	ish
.LBB36_10:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r1, [r7]
	sub	r0, r1, #1
	strex	r2, r0, [r7]
	cmp	r2, #0
	bne	.LBB36_10
@ %bb.11:
	dmb	ish
.LBB36_12:
	mov	r0, r5
	cmp	r1, #1
	bne	.LBB36_3
@ %bb.13:
	ldr	r0, [r4]
	ldr	r1, [r0, #12]
	mov	r0, r4
	blx	r1
	mov	r0, r5
	pop	{r4, r5, r6, r7, r11, pc}
	.p2align	2
@ %bb.14:
.LCPI36_0:
.Ltmp955:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC36_0+8)-.Ltmp955)
.Lfunc_end36:
	.size	_ZNSt12__shared_ptrIiLN9__gnu_cxx12_Lock_policyE2EED2Ev, .Lfunc_end36-_ZNSt12__shared_ptrIiLN9__gnu_cxx12_Lock_policyE2EED2Ev
	.fnend
                                        @ -- End function
	.section	.text._ZSt11atomic_loadIiESt10shared_ptrIT_EPKS2_,"axG",%progbits,_ZSt11atomic_loadIiESt10shared_ptrIT_EPKS2_,comdat
	.weak	_ZSt11atomic_loadIiESt10shared_ptrIT_EPKS2_ @ -- Begin function _ZSt11atomic_loadIiESt10shared_ptrIT_EPKS2_
	.p2align	2
	.type	_ZSt11atomic_loadIiESt10shared_ptrIT_EPKS2_,%function
	.code	32                              @ @_ZSt11atomic_loadIiESt10shared_ptrIT_EPKS2_
_ZSt11atomic_loadIiESt10shared_ptrIT_EPKS2_:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r11, lr}
	push	{r4, r5, r11, lr}
	.pad	#8
	sub	sp, sp, #8
	mov	r5, r0
	add	r0, sp, #6
	mov	r4, r1
	bl	_ZNSt10_Sp_lockerC1EPKv
	ldrd	r0, r1, [r4]
	cmp	r1, #0
	strd	r0, r1, [r5]
	beq	.LBB37_6
@ %bb.1:
	add	r0, r1, #4
	ldr	r1, .LCPI37_0
.LPC37_0:
	ldr	r1, [pc, r1]
	ldrb	r1, [r1]
	cmp	r1, #0
	beq	.LBB37_3
@ %bb.2:
	ldr	r1, [r0]
	add	r1, r1, #1
	str	r1, [r0]
	b	.LBB37_6
.LBB37_3:
	dmb	ish
.LBB37_4:                               @ =>This Inner Loop Header: Depth=1
	ldrex	r1, [r0]
	add	r1, r1, #1
	strex	r2, r1, [r0]
	cmp	r2, #0
	bne	.LBB37_4
@ %bb.5:
	dmb	ish
.LBB37_6:
	add	r0, sp, #6
	bl	_ZNSt10_Sp_lockerD1Ev
	add	sp, sp, #8
	pop	{r4, r5, r11, pc}
	.p2align	2
@ %bb.7:
.LCPI37_0:
.Ltmp956:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC37_0+8)-.Ltmp956)
.Lfunc_end37:
	.size	_ZSt11atomic_loadIiESt10shared_ptrIT_EPKS2_, .Lfunc_end37-_ZSt11atomic_loadIiESt10shared_ptrIT_EPKS2_
	.fnend
                                        @ -- End function
	.section	.text._ZNKSt6atomicISt10shared_ptrIiEE4loadESt12memory_order,"axG",%progbits,_ZNKSt6atomicISt10shared_ptrIiEE4loadESt12memory_order,comdat
	.weak	_ZNKSt6atomicISt10shared_ptrIiEE4loadESt12memory_order @ -- Begin function _ZNKSt6atomicISt10shared_ptrIiEE4loadESt12memory_order
	.p2align	2
	.type	_ZNKSt6atomicISt10shared_ptrIiEE4loadESt12memory_order,%function
	.code	32                              @ @_ZNKSt6atomicISt10shared_ptrIiEE4loadESt12memory_order
_ZNKSt6atomicISt10shared_ptrIiEE4loadESt12memory_order:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, lr}
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	mov	r0, #0
	str	r0, [r4]
	mov	r6, r2
	str	r0, [r4, #4]
	mov	r8, r1
	add	r7, r1, #4
	ldr	r0, [r1, #4]
	tst	r0, #1
	beq	.LBB38_2
.LBB38_1:                               @ =>This Inner Loop Header: Depth=1
	bl	sched_yield
	ldr	r0, [r7]
	tst	r0, #1
	bne	.LBB38_1
.LBB38_2:                               @ =>This Loop Header: Depth=1
                                        @     Child Loop BB38_8 Depth 2
                                        @     Child Loop BB38_5 Depth 2
	orr	r1, r0, #1
	cmp	r6, #5
	bne	.LBB38_8
@ %bb.3:                                @   in Loop: Header=BB38_2 Depth=1
	ldrex	r5, [r7]
	cmp	r5, r0
	bne	.LBB38_7
@ %bb.4:                                @   in Loop: Header=BB38_2 Depth=1
	dmb	ish
.LBB38_5:                               @   Parent Loop BB38_2 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	strex	r2, r1, [r7]
	cmp	r2, #0
	beq	.LBB38_10
@ %bb.6:                                @   in Loop: Header=BB38_5 Depth=2
	ldrex	r5, [r7]
	cmp	r5, r0
	beq	.LBB38_5
.LBB38_7:                               @   in Loop: Header=BB38_2 Depth=1
	mov	r1, #0
	clrex
	cmp	r1, #0
	beq	.LBB38_11
	b	.LBB38_12
.LBB38_8:                               @   Parent Loop BB38_2 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	ldrex	r5, [r7]
	cmp	r5, r0
	bne	.LBB38_7
@ %bb.9:                                @   in Loop: Header=BB38_8 Depth=2
	strex	r2, r1, [r7]
	cmp	r2, #0
	bne	.LBB38_8
.LBB38_10:                              @   in Loop: Header=BB38_2 Depth=1
	dmb	ish
	mov	r1, #1
	cmp	r1, #0
	bne	.LBB38_12
.LBB38_11:                              @   in Loop: Header=BB38_2 Depth=1
	bl	sched_yield
	bic	r0, r5, #1
	b	.LBB38_2
.LBB38_12:
	ldr	r1, [r8]
	cmp	r0, #0
	str	r1, [r4]
	beq	.LBB38_18
@ %bb.13:
	ldr	r2, .LCPI38_0
	add	r1, r0, #4
.LPC38_0:
	ldr	r2, [pc, r2]
	ldrb	r2, [r2]
	cmp	r2, #0
	beq	.LBB38_15
@ %bb.14:
	ldr	r2, [r1]
	add	r2, r2, #1
	str	r2, [r1]
	b	.LBB38_18
.LBB38_15:
	dmb	ish
.LBB38_16:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r1]
	add	r2, r2, #1
	strex	r3, r2, [r1]
	cmp	r3, #0
	bne	.LBB38_16
@ %bb.17:
	dmb	ish
.LBB38_18:
	str	r0, [r4, #4]
.LBB38_19:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r0, [r7]
	sub	r0, r0, #1
	strex	r1, r0, [r7]
	cmp	r1, #0
	bne	.LBB38_19
@ %bb.20:
	pop	{r4, r5, r6, r7, r8, pc}
	.p2align	2
@ %bb.21:
.LCPI38_0:
.Ltmp957:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC38_0+8)-.Ltmp957)
.Lfunc_end38:
	.size	_ZNKSt6atomicISt10shared_ptrIiEE4loadESt12memory_order, .Lfunc_end38-_ZNKSt6atomicISt10shared_ptrIiEE4loadESt12memory_order
	.fnend
                                        @ -- End function
	.section	.text._ZNSt10shared_ptrIiEC2IivEERKSt8weak_ptrIT_E,"axG",%progbits,_ZNSt10shared_ptrIiEC2IivEERKSt8weak_ptrIT_E,comdat
	.weak	_ZNSt10shared_ptrIiEC2IivEERKSt8weak_ptrIT_E @ -- Begin function _ZNSt10shared_ptrIiEC2IivEERKSt8weak_ptrIT_E
	.p2align	2
	.type	_ZNSt10shared_ptrIiEC2IivEERKSt8weak_ptrIT_E,%function
	.code	32                              @ @_ZNSt10shared_ptrIiEC2IivEERKSt8weak_ptrIT_E
_ZNSt10shared_ptrIiEC2IivEERKSt8weak_ptrIT_E:
	.fnstart
@ %bb.0:
	.save	{r11, lr}
	push	{r11, lr}
	ldr	r2, [r1, #4]
	str	r2, [r0, #4]
	cmp	r2, #0
	beq	.LBB39_9
@ %bb.1:
	ldr	r3, [r2, #4]
	add	r12, r2, #4
	b	.LBB39_4
.LBB39_2:                               @   in Loop: Header=BB39_4 Depth=1
	mov	r2, #0
	clrex
.LBB39_3:                               @   in Loop: Header=BB39_4 Depth=1
	cmp	r2, #0
	bne	.LBB39_8
.LBB39_4:                               @ =>This Inner Loop Header: Depth=1
	cmp	r3, #0
	beq	.LBB39_9
@ %bb.5:                                @   in Loop: Header=BB39_4 Depth=1
	mov	r2, r3
	ldrex	r3, [r12]
	cmp	r3, r2
	bne	.LBB39_2
@ %bb.6:                                @   in Loop: Header=BB39_4 Depth=1
	add	r2, r2, #1
	dmb	ish
	strex	lr, r2, [r12]
	mov	r2, #0
	cmp	lr, #0
	bne	.LBB39_3
@ %bb.7:                                @   in Loop: Header=BB39_4 Depth=1
	dmb	ish
	mov	r2, #1
	b	.LBB39_3
.LBB39_8:
	ldr	r1, [r1]
	str	r1, [r0]
	pop	{r11, pc}
.LBB39_9:
	mov	r0, #4
	bl	__cxa_allocate_exception
	ldr	r1, .LCPI39_0
.LPC39_0:
	ldr	r1, [pc, r1]
	add	r1, r1, #8
	str	r1, [r0]
	ldr	r1, .LCPI39_1
.LPC39_1:
	ldr	r1, [pc, r1]
	ldr	r2, .LCPI39_2
.LPC39_2:
	ldr	r2, [pc, r2]
	bl	__cxa_throw
	.p2align	2
@ %bb.10:
.LCPI39_0:
.Ltmp958:
	.long	_ZTVSt12bad_weak_ptr(GOT_PREL)-((.LPC39_0+8)-.Ltmp958)
.LCPI39_1:
.Ltmp959:
	.long	_ZTISt12bad_weak_ptr(GOT_PREL)-((.LPC39_1+8)-.Ltmp959)
.LCPI39_2:
.Ltmp960:
	.long	_ZNSt12bad_weak_ptrD1Ev(GOT_PREL)-((.LPC39_2+8)-.Ltmp960)
.Lfunc_end39:
	.size	_ZNSt10shared_ptrIiEC2IivEERKSt8weak_ptrIT_E, .Lfunc_end39-_ZNSt10shared_ptrIiEC2IivEERKSt8weak_ptrIT_E
	.fnend
                                        @ -- End function
	.section	.text._ZSt8any_castINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEET_RSt3any,"axG",%progbits,_ZSt8any_castINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEET_RSt3any,comdat
	.weak	_ZSt8any_castINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEET_RSt3any @ -- Begin function _ZSt8any_castINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEET_RSt3any
	.p2align	2
	.type	_ZSt8any_castINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEET_RSt3any,%function
	.code	32                              @ @_ZSt8any_castINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEET_RSt3any
_ZSt8any_castINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEET_RSt3any:
.Lfunc_begin17:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r11, lr}
	push	{r4, r5, r6, r7, r11, lr}
	.pad	#8
	sub	sp, sp, #8
	mov	r4, r0
	ldr	r3, [r1]
	ldr	r0, .LCPI40_0
	mov	r5, r1
.LPC40_0:
	add	r0, pc, r0
	cmp	r3, r0
	beq	.LBB40_8
@ %bb.1:
	cmp	r3, #0
	beq	.LBB40_4
@ %bb.2:
.Ltmp650:
	add	r2, sp, #4
	mov	r0, #1
	mov	r1, r5
	blx	r3
.Ltmp651:
@ %bb.3:
	ldr	r0, [sp, #4]
	b	.LBB40_5
.LBB40_4:
	ldr	r0, .LCPI40_1
.LPC40_1:
	ldr	r0, [pc, r0]
.LBB40_5:
	ldr	r0, [r0, #4]
	ldr	r1, .LCPI40_2
.LPC40_2:
	add	r1, pc, r1
	cmp	r0, r1
	beq	.LBB40_8
@ %bb.6:
	ldrb	r1, [r0]
	cmp	r1, #42
	beq	.LBB40_19
@ %bb.7:
	ldr	r1, .LCPI40_3
.LPC40_3:
	add	r1, pc, r1
	bl	strcmp
	cmp	r0, #0
	bne	.LBB40_19
.LBB40_8:
	ldr	r0, [r5, #4]
	cmp	r0, #0
	beq	.LBB40_19
@ %bb.9:
	add	r5, r4, #8
	str	r5, [r4]
	ldrd	r6, r7, [r0]
	cmp	r7, #16
	blo	.LBB40_13
@ %bb.10:
	cmn	r7, #1
	ble	.LBB40_20
@ %bb.11:
	add	r0, r7, #1
	cmn	r0, #1
	ble	.LBB40_18
@ %bb.12:
	bl	_Znwj
	mov	r5, r0
	str	r7, [r4, #8]
	str	r0, [r4]
.LBB40_13:
	cmp	r7, #0
	beq	.LBB40_17
@ %bb.14:
	cmp	r7, #1
	bne	.LBB40_16
@ %bb.15:
	ldrb	r0, [r6]
	strb	r0, [r5]
	b	.LBB40_17
.LBB40_16:
	mov	r0, r5
	mov	r1, r6
	mov	r2, r7
	bl	memcpy
.LBB40_17:
	mov	r0, #0
	str	r7, [r4, #4]
	strb	r0, [r5, r7]
	add	sp, sp, #8
	pop	{r4, r5, r6, r7, r11, pc}
.LBB40_18:
	bl	_ZSt17__throw_bad_allocv
.LBB40_19:
	bl	_ZSt20__throw_bad_any_castv
.LBB40_20:
	ldr	r0, .LCPI40_4
.LPC40_4:
	add	r0, pc, r0
	bl	_ZSt20__throw_length_errorPKc
.LBB40_21:
.Ltmp652:
	bl	__clang_call_terminate
	.p2align	2
@ %bb.22:
.LCPI40_0:
	.long	_ZNSt3any17_Manager_externalINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE9_S_manageENS_3_OpEPKS_PNS_4_ArgE-(.LPC40_0+8)
.LCPI40_1:
.Ltmp961:
	.long	_ZTIv(GOT_PREL)-((.LPC40_1+8)-.Ltmp961)
.LCPI40_2:
	.long	_ZTSNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE-(.LPC40_2+8)
.LCPI40_3:
	.long	_ZTSNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE-(.LPC40_3+8)
.LCPI40_4:
	.long	.L.str.19-(.LPC40_4+8)
.Lfunc_end40:
	.size	_ZSt8any_castINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEET_RSt3any, .Lfunc_end40-_ZSt8any_castINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEET_RSt3any
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table40:
.Lexception17:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	0                               @ @TType Encoding = absptr
	.uleb128 .Lttbase9-.Lttbaseref9
.Lttbaseref9:
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end17-.Lcst_begin17
.Lcst_begin17:
	.uleb128 .Ltmp650-.Lfunc_begin17        @ >> Call Site 1 <<
	.uleb128 .Ltmp651-.Ltmp650              @   Call between .Ltmp650 and .Ltmp651
	.uleb128 .Ltmp652-.Lfunc_begin17        @     jumps to .Ltmp652
	.byte	1                               @   On action: 1
	.uleb128 .Ltmp651-.Lfunc_begin17        @ >> Call Site 2 <<
	.uleb128 .Lfunc_end40-.Ltmp651          @   Call between .Ltmp651 and .Lfunc_end40
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end17:
	.byte	1                               @ >> Action Record 1 <<
                                        @   Catch TypeInfo 1
	.byte	0                               @   No further actions
	.p2align	2
                                        @ >> Catch TypeInfos <<
	.long	0                               @ TypeInfo 1
.Lttbase9:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZNSt7variantIJiNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEEC2IRA2_KcvvS5_vEEOT_,"axG",%progbits,_ZNSt7variantIJiNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEEC2IRA2_KcvvS5_vEEOT_,comdat
	.weak	_ZNSt7variantIJiNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEEC2IRA2_KcvvS5_vEEOT_ @ -- Begin function _ZNSt7variantIJiNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEEC2IRA2_KcvvS5_vEEOT_
	.p2align	2
	.type	_ZNSt7variantIJiNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEEC2IRA2_KcvvS5_vEEOT_,%function
	.code	32                              @ @_ZNSt7variantIJiNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEEC2IRA2_KcvvS5_vEEOT_
_ZNSt7variantIJiNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEEC2IRA2_KcvvS5_vEEOT_:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r11, lr}
	push	{r4, r5, r6, r7, r11, lr}
	add	r7, r0, #8
	mov	r4, r0
	str	r7, [r0]
	mov	r0, r1
	mov	r6, r1
	bl	strlen
	mov	r5, r0
	cmp	r0, #16
	blo	.LBB41_4
@ %bb.1:
	cmn	r5, #1
	ble	.LBB41_10
@ %bb.2:
	add	r0, r5, #1
	cmn	r0, #1
	ble	.LBB41_9
@ %bb.3:
	bl	_Znwj
	mov	r7, r0
	str	r5, [r4, #8]
	str	r0, [r4]
.LBB41_4:
	cmp	r5, #0
	beq	.LBB41_8
@ %bb.5:
	cmp	r5, #1
	bne	.LBB41_7
@ %bb.6:
	ldrb	r0, [r6]
	strb	r0, [r7]
	b	.LBB41_8
.LBB41_7:
	mov	r0, r7
	mov	r1, r6
	mov	r2, r5
	bl	memcpy
.LBB41_8:
	mov	r0, #0
	str	r5, [r4, #4]
	strb	r0, [r7, r5]
	mov	r0, #1
	strb	r0, [r4, #24]
	mov	r0, r4
	pop	{r4, r5, r6, r7, r11, pc}
.LBB41_9:
	bl	_ZSt17__throw_bad_allocv
.LBB41_10:
	ldr	r0, .LCPI41_0
.LPC41_0:
	add	r0, pc, r0
	bl	_ZSt20__throw_length_errorPKc
	.p2align	2
@ %bb.11:
.LCPI41_0:
	.long	.L.str.19-(.LPC41_0+8)
.Lfunc_end41:
	.size	_ZNSt7variantIJiNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEEC2IRA2_KcvvS5_vEEOT_, .Lfunc_end41-_ZNSt7variantIJiNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEEC2IRA2_KcvvS5_vEEOT_
	.fnend
                                        @ -- End function
	.section	.text._ZSt3getIiJiNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEERT_RSt7variantIJDpT0_EE,"axG",%progbits,_ZSt3getIiJiNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEERT_RSt7variantIJDpT0_EE,comdat
	.weak	_ZSt3getIiJiNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEERT_RSt7variantIJDpT0_EE @ -- Begin function _ZSt3getIiJiNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEERT_RSt7variantIJDpT0_EE
	.p2align	2
	.type	_ZSt3getIiJiNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEERT_RSt7variantIJDpT0_EE,%function
	.code	32                              @ @_ZSt3getIiJiNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEERT_RSt7variantIJDpT0_EE
_ZSt3getIiJiNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEERT_RSt7variantIJDpT0_EE:
	.fnstart
@ %bb.0:
	ldrb	r1, [r0, #24]
	cmp	r1, #0
	bxeq	lr
.LBB42_1:
	.save	{r11, lr}
	push	{r11, lr}
	mov	r0, #8
	bl	__cxa_allocate_exception
	ldr	r1, .LCPI42_0
	ldr	r2, .LCPI42_1
.LPC42_0:
	add	r1, pc, r1
.LPC42_1:
	add	r2, pc, r2
	add	r2, r2, #8
	str	r2, [r0]
	str	r1, [r0, #4]
	ldr	r1, .LCPI42_2
	ldr	r2, .LCPI42_3
.LPC42_2:
	add	r1, pc, r1
.LPC42_3:
	ldr	r2, [pc, r2]
	bl	__cxa_throw
	.p2align	2
@ %bb.2:
.LCPI42_0:
	.long	.L.str.27-(.LPC42_0+8)
.LCPI42_1:
	.long	_ZTVSt18bad_variant_access-(.LPC42_1+8)
.LCPI42_2:
	.long	_ZTISt18bad_variant_access-(.LPC42_2+8)
.LCPI42_3:
.Ltmp962:
	.long	_ZNSt9exceptionD2Ev(GOT_PREL)-((.LPC42_3+8)-.Ltmp962)
.Lfunc_end42:
	.size	_ZSt3getIiJiNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEERT_RSt7variantIJDpT0_EE, .Lfunc_end42-_ZSt3getIiJiNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEERT_RSt7variantIJDpT0_EE
	.fnend
                                        @ -- End function
	.section	.text._ZStlsIcSt11char_traitsIcELj10EERSt13basic_ostreamIT_T0_ES6_RKSt6bitsetIXT1_EE,"axG",%progbits,_ZStlsIcSt11char_traitsIcELj10EERSt13basic_ostreamIT_T0_ES6_RKSt6bitsetIXT1_EE,comdat
	.weak	_ZStlsIcSt11char_traitsIcELj10EERSt13basic_ostreamIT_T0_ES6_RKSt6bitsetIXT1_EE @ -- Begin function _ZStlsIcSt11char_traitsIcELj10EERSt13basic_ostreamIT_T0_ES6_RKSt6bitsetIXT1_EE
	.p2align	2
	.type	_ZStlsIcSt11char_traitsIcELj10EERSt13basic_ostreamIT_T0_ES6_RKSt6bitsetIXT1_EE,%function
	.code	32                              @ @_ZStlsIcSt11char_traitsIcELj10EERSt13basic_ostreamIT_T0_ES6_RKSt6bitsetIXT1_EE
_ZStlsIcSt11char_traitsIcELj10EERSt13basic_ostreamIT_T0_ES6_RKSt6bitsetIXT1_EE:
.Lfunc_begin18:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#28
	sub	sp, sp, #28
	mov	r8, r0
	mov	r0, #0
	strb	r0, [sp, #12]
	mov	r5, r1
	str	r0, [sp, #8]
	add	r0, sp, #4
	add	r10, r0, #8
	ldr	r0, [r8]
	str	r10, [sp, #4]
	ldr	r0, [r0, #-12]
	add	r0, r8, r0
	add	r1, r0, #108
	mov	r0, sp
	bl	_ZNSt6localeC1ERKS_
	ldr	r0, .LCPI43_0
.LPC43_0:
	ldr	r0, [pc, r0]
	bl	_ZNKSt6locale2id5_M_idEv
	ldr	r1, [sp]
	ldr	r1, [r1, #4]
	ldr	r6, [r1, r0, lsl #2]
	cmp	r6, #0
	beq	.LBB43_24
@ %bb.1:
	mov	r0, sp
	bl	_ZNSt6localeD1Ev
	ldrb	r0, [r6, #28]
	cmp	r0, #0
	beq	.LBB43_3
@ %bb.2:
	ldrb	r9, [r6, #77]
	ldrb	r6, [r6, #78]
	b	.LBB43_10
.LBB43_3:
.Ltmp653:
	mov	r0, r6
	bl	_ZNKSt5ctypeIcE13_M_widen_initEv
.Ltmp654:
@ %bb.4:
	ldr	r0, [r6]
	ldr	r2, [r0, #24]
.Ltmp655:
	mov	r0, r6
	mov	r1, #48
	blx	r2
.Ltmp656:
@ %bb.5:
	mov	r9, r0
	ldrb	r0, [r6, #28]
	cmp	r0, #0
	beq	.LBB43_7
@ %bb.6:
	ldrb	r6, [r6, #78]
	b	.LBB43_10
.LBB43_7:
.Ltmp657:
	mov	r0, r6
	bl	_ZNKSt5ctypeIcE13_M_widen_initEv
.Ltmp658:
@ %bb.8:
	ldr	r0, [r6]
	ldr	r2, [r0, #24]
.Ltmp659:
	mov	r0, r6
	mov	r1, #49
	blx	r2
.Ltmp660:
@ %bb.9:
	mov	r6, r0
.LBB43_10:
	ldr	r7, [sp, #4]
	mov	r4, r10
	cmp	r7, r10
	beq	.LBB43_15
@ %bb.11:
	ldr	r0, [sp, #12]
	cmp	r0, #9
	bhi	.LBB43_14
@ %bb.12:
	lsl	r1, r0, #1
	mov	r11, #10
	cmp	r1, #10
	lslhi	r11, r0, #1
	orr	r0, r11, #1
.Ltmp661:
	bl	_Znwj
.Ltmp662:
@ %bb.13:
	mov	r4, r0
	mov	r0, r7
	bl	_ZdlPv
	str	r11, [sp, #12]
	str	r4, [sp, #4]
	b	.LBB43_15
.LBB43_14:
	mov	r4, r7
.LBB43_15:
	orr	r0, r9, r9, lsl #8
	strh	r0, [r4, #8]
	movw	r0, #257
	mov	r2, #10
	movt	r0, #257
	mul	r0, r9, r0
	str	r0, [r4, #4]
	str	r0, [r4]
	mov	r0, #0
	ldr	r1, [sp, #4]
	str	r2, [sp, #8]
	strb	r0, [r1, #10]
	ldr	r0, [r5]
	cmp	r0, #0
	beq	.LBB43_20
@ %bb.16:
	rbit	r0, r0
	clz	r0, r0
	cmp	r0, #9
	bhi	.LBB43_20
.LBB43_17:                              @ =>This Inner Loop Header: Depth=1
	ldr	r1, [sp, #4]
	sub	r1, r1, r0
	add	r0, r0, #1
	strb	r6, [r1, #9]
	ldr	r1, [r5]
	lsrs	r1, r1, r0
	beq	.LBB43_19
@ %bb.18:                               @   in Loop: Header=BB43_17 Depth=1
	rbit	r1, r1
	clz	r1, r1
	add	r0, r1, r0
	cmp	r0, #10
	blo	.LBB43_17
.LBB43_19:
	ldmib	sp, {r1, r2}
.LBB43_20:
.Ltmp663:
	mov	r0, r8
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp664:
@ %bb.21:
	ldr	r1, [sp, #4]
	cmp	r1, r10
	beq	.LBB43_23
@ %bb.22:
	mov	r4, r0
	mov	r0, r1
	bl	_ZdlPv
	mov	r0, r4
.LBB43_23:
	add	sp, sp, #28
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB43_24:
.Ltmp666:
	bl	_ZSt16__throw_bad_castv
.Ltmp667:
@ %bb.25:
.LBB43_26:
.Ltmp668:
	mov	r0, sp
	bl	_ZNSt6localeD1Ev
	b	.LBB43_28
.LBB43_27:
.Ltmp665:
.LBB43_28:
	ldr	r0, [sp, #4]
	cmp	r0, r10
	beq	.LBB43_30
@ %bb.29:
	bl	_ZdlPv
.LBB43_30:
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.31:
.LCPI43_0:
.Ltmp963:
	.long	_ZNSt5ctypeIcE2idE(GOT_PREL)-((.LPC43_0+8)-.Ltmp963)
.Lfunc_end43:
	.size	_ZStlsIcSt11char_traitsIcELj10EERSt13basic_ostreamIT_T0_ES6_RKSt6bitsetIXT1_EE, .Lfunc_end43-_ZStlsIcSt11char_traitsIcELj10EERSt13basic_ostreamIT_T0_ES6_RKSt6bitsetIXT1_EE
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table43:
.Lexception18:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	255                             @ @TType Encoding = omit
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end18-.Lcst_begin18
.Lcst_begin18:
	.uleb128 .Ltmp653-.Lfunc_begin18        @ >> Call Site 1 <<
	.uleb128 .Ltmp664-.Ltmp653              @   Call between .Ltmp653 and .Ltmp664
	.uleb128 .Ltmp665-.Lfunc_begin18        @     jumps to .Ltmp665
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp666-.Lfunc_begin18        @ >> Call Site 2 <<
	.uleb128 .Ltmp667-.Ltmp666              @   Call between .Ltmp666 and .Ltmp667
	.uleb128 .Ltmp668-.Lfunc_begin18        @     jumps to .Ltmp668
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp667-.Lfunc_begin18        @ >> Call Site 3 <<
	.uleb128 .Lfunc_end43-.Ltmp667          @   Call between .Ltmp667 and .Lfunc_end43
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end18:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZNSt6bitsetILj70EEC2IcEEPKT_NSt7__cxx1112basic_stringIS2_St11char_traitsIS2_ESaIS2_EE9size_typeES2_S2_,"axG",%progbits,_ZNSt6bitsetILj70EEC2IcEEPKT_NSt7__cxx1112basic_stringIS2_St11char_traitsIS2_ESaIS2_EE9size_typeES2_S2_,comdat
	.weak	_ZNSt6bitsetILj70EEC2IcEEPKT_NSt7__cxx1112basic_stringIS2_St11char_traitsIS2_ESaIS2_EE9size_typeES2_S2_ @ -- Begin function _ZNSt6bitsetILj70EEC2IcEEPKT_NSt7__cxx1112basic_stringIS2_St11char_traitsIS2_ESaIS2_EE9size_typeES2_S2_
	.p2align	2
	.type	_ZNSt6bitsetILj70EEC2IcEEPKT_NSt7__cxx1112basic_stringIS2_St11char_traitsIS2_ESaIS2_EE9size_typeES2_S2_,%function
	.code	32                              @ @_ZNSt6bitsetILj70EEC2IcEEPKT_NSt7__cxx1112basic_stringIS2_St11char_traitsIS2_ESaIS2_EE9size_typeES2_S2_
_ZNSt6bitsetILj70EEC2IcEEPKT_NSt7__cxx1112basic_stringIS2_St11char_traitsIS2_ESaIS2_EE9size_typeES2_S2_:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r11, lr}
	push	{r4, r5, r6, r7, r11, lr}
	mov	r6, #0
	cmn	r2, #1
	str	r6, [r0]
	str	r6, [r0, #4]
	str	r6, [r0, #8]
	beq	.LBB44_2
@ %bb.1:
	cmp	r2, #0
	bne	.LBB44_3
	b	.LBB44_8
.LBB44_2:
	mov	r4, r0
	mov	r0, r1
	mov	r5, r3
	mov	r6, r1
	bl	strlen
	mov	r2, r0
	mov	r1, r6
	mov	r3, r5
	mov	r0, r4
	cmp	r2, #0
	beq	.LBB44_8
.LBB44_3:
	cmp	r2, #70
	ldr	r12, [sp, #24]
	movhs	r2, #70
	mov	lr, #1
	mov	r4, r2
	b	.LBB44_5
.LBB44_4:                               @   in Loop: Header=BB44_5 Depth=1
	sub	r4, r4, #1
	cmp	r4, #0
	beq	.LBB44_8
.LBB44_5:                               @ =>This Inner Loop Header: Depth=1
	sub	r5, r2, r4
	ldrb	r5, [r1, r5]
	cmp	r5, r3
	beq	.LBB44_4
@ %bb.6:                                @   in Loop: Header=BB44_5 Depth=1
	cmp	r5, r12
	bne	.LBB44_9
@ %bb.7:                                @   in Loop: Header=BB44_5 Depth=1
	sub	r4, r4, #1
	and	r7, r4, #31
	lsr	r5, r4, #5
	ldr	r6, [r0, r5, lsl #2]
	orr	r6, r6, lr, lsl r7
	str	r6, [r0, r5, lsl #2]
	cmp	r4, #0
	bne	.LBB44_5
.LBB44_8:
	pop	{r4, r5, r6, r7, r11, pc}
.LBB44_9:
	ldr	r0, .LCPI44_0
.LPC44_0:
	add	r0, pc, r0
	bl	_ZSt24__throw_invalid_argumentPKc
	.p2align	2
@ %bb.10:
.LCPI44_0:
	.long	.L.str.44-(.LPC44_0+8)
.Lfunc_end44:
	.size	_ZNSt6bitsetILj70EEC2IcEEPKT_NSt7__cxx1112basic_stringIS2_St11char_traitsIS2_ESaIS2_EE9size_typeES2_S2_, .Lfunc_end44-_ZNSt6bitsetILj70EEC2IcEEPKT_NSt7__cxx1112basic_stringIS2_St11char_traitsIS2_ESaIS2_EE9size_typeES2_S2_
	.fnend
                                        @ -- End function
	.section	.text._ZNSt7__cxx114stoiERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPji,"axG",%progbits,_ZNSt7__cxx114stoiERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPji,comdat
	.weak	_ZNSt7__cxx114stoiERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPji @ -- Begin function _ZNSt7__cxx114stoiERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPji
	.p2align	2
	.type	_ZNSt7__cxx114stoiERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPji,%function
	.code	32                              @ @_ZNSt7__cxx114stoiERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPji
_ZNSt7__cxx114stoiERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPji:
.Lfunc_begin19:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, lr}
	push	{r4, r5, r6, r7, r8, lr}
	.pad	#8
	sub	sp, sp, #8
	mov	r7, r2
	mov	r5, r1
	ldr	r6, [r0]
	bl	__errno_location
	mov	r4, r0
	ldr	r8, [r0]
	mov	r0, #0
	add	r1, sp, #4
	str	r0, [r4]
	mov	r0, r6
	mov	r2, r7
	bl	__isoc23_strtol
	ldr	r1, [sp, #4]
	cmp	r1, r6
	beq	.LBB45_3
@ %bb.1:
	ldr	r2, [r4]
	cmp	r2, #34
	beq	.LBB45_5
@ %bb.2:
	cmp	r5, #0
	subne	r1, r1, r6
	strne	r1, [r5]
	ldrne	r2, [r4]
	cmp	r2, #0
	streq	r8, [r4]
	add	sp, sp, #8
	pop	{r4, r5, r6, r7, r8, pc}
.LBB45_3:
.Ltmp671:
	ldr	r0, .LCPI45_0
.LPC45_0:
	add	r0, pc, r0
	bl	_ZSt24__throw_invalid_argumentPKc
.Ltmp672:
@ %bb.4:
.LBB45_5:
.Ltmp669:
	ldr	r0, .LCPI45_1
.LPC45_1:
	add	r0, pc, r0
	bl	_ZSt20__throw_out_of_rangePKc
.Ltmp670:
@ %bb.6:
.LBB45_7:
.Ltmp673:
	ldr	r0, [r4]
	cmp	r0, #0
	streq	r8, [r4]
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.8:
.LCPI45_0:
	.long	.L.str.29-(.LPC45_0+8)
.LCPI45_1:
	.long	.L.str.29-(.LPC45_1+8)
.Lfunc_end45:
	.size	_ZNSt7__cxx114stoiERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPji, .Lfunc_end45-_ZNSt7__cxx114stoiERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPji
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table45:
.Lexception19:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	255                             @ @TType Encoding = omit
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end19-.Lcst_begin19
.Lcst_begin19:
	.uleb128 .Ltmp671-.Lfunc_begin19        @ >> Call Site 1 <<
	.uleb128 .Ltmp670-.Ltmp671              @   Call between .Ltmp671 and .Ltmp670
	.uleb128 .Ltmp673-.Lfunc_begin19        @     jumps to .Ltmp673
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp670-.Lfunc_begin19        @ >> Call Site 2 <<
	.uleb128 .Lfunc_end45-.Ltmp670          @   Call between .Ltmp670 and .Lfunc_end45
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end19:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZNSt7__cxx114stodERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPj,"axG",%progbits,_ZNSt7__cxx114stodERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPj,comdat
	.weak	_ZNSt7__cxx114stodERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPj @ -- Begin function _ZNSt7__cxx114stodERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPj
	.p2align	2
	.type	_ZNSt7__cxx114stodERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPj,%function
	.code	32                              @ @_ZNSt7__cxx114stodERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPj
_ZNSt7__cxx114stodERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPj:
.Lfunc_begin20:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r11, lr}
	push	{r4, r5, r6, r7, r11, lr}
	.pad	#8
	sub	sp, sp, #8
	mov	r5, r1
	ldr	r6, [r0]
	bl	__errno_location
	mov	r4, r0
	ldr	r7, [r0]
	mov	r0, #0
	add	r1, sp, #4
	str	r0, [r4]
	mov	r0, r6
	bl	strtod
	ldr	r2, [sp, #4]
	cmp	r2, r6
	beq	.LBB46_3
@ %bb.1:
	ldr	r3, [r4]
	cmp	r3, #34
	beq	.LBB46_5
@ %bb.2:
	cmp	r5, #0
	subne	r2, r2, r6
	strne	r2, [r5]
	ldrne	r3, [r4]
	cmp	r3, #0
	streq	r7, [r4]
	add	sp, sp, #8
	pop	{r4, r5, r6, r7, r11, pc}
.LBB46_3:
.Ltmp676:
	ldr	r0, .LCPI46_0
.LPC46_0:
	add	r0, pc, r0
	bl	_ZSt24__throw_invalid_argumentPKc
.Ltmp677:
@ %bb.4:
.LBB46_5:
.Ltmp674:
	ldr	r0, .LCPI46_1
.LPC46_1:
	add	r0, pc, r0
	bl	_ZSt20__throw_out_of_rangePKc
.Ltmp675:
@ %bb.6:
.LBB46_7:
.Ltmp678:
	ldr	r0, [r4]
	cmp	r0, #0
	streq	r7, [r4]
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.8:
.LCPI46_0:
	.long	.L.str.30-(.LPC46_0+8)
.LCPI46_1:
	.long	.L.str.30-(.LPC46_1+8)
.Lfunc_end46:
	.size	_ZNSt7__cxx114stodERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPj, .Lfunc_end46-_ZNSt7__cxx114stodERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPj
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table46:
.Lexception20:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	255                             @ @TType Encoding = omit
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end20-.Lcst_begin20
.Lcst_begin20:
	.uleb128 .Ltmp676-.Lfunc_begin20        @ >> Call Site 1 <<
	.uleb128 .Ltmp675-.Ltmp676              @   Call between .Ltmp676 and .Ltmp675
	.uleb128 .Ltmp678-.Lfunc_begin20        @     jumps to .Ltmp678
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp675-.Lfunc_begin20        @ >> Call Site 2 <<
	.uleb128 .Lfunc_end46-.Ltmp675          @   Call between .Ltmp675 and .Lfunc_end46
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end20:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZNSt7__cxx115stollERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPji,"axG",%progbits,_ZNSt7__cxx115stollERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPji,comdat
	.weak	_ZNSt7__cxx115stollERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPji @ -- Begin function _ZNSt7__cxx115stollERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPji
	.p2align	2
	.type	_ZNSt7__cxx115stollERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPji,%function
	.code	32                              @ @_ZNSt7__cxx115stollERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPji
_ZNSt7__cxx115stollERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPji:
.Lfunc_begin21:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, lr}
	push	{r4, r5, r6, r7, r8, lr}
	.pad	#8
	sub	sp, sp, #8
	mov	r7, r2
	mov	r5, r1
	ldr	r6, [r0]
	bl	__errno_location
	mov	r4, r0
	ldr	r8, [r0]
	mov	r0, #0
	add	r1, sp, #4
	str	r0, [r4]
	mov	r0, r6
	mov	r2, r7
	bl	__isoc23_strtoll
	ldr	r2, [sp, #4]
	cmp	r2, r6
	beq	.LBB47_3
@ %bb.1:
	ldr	r3, [r4]
	cmp	r3, #34
	beq	.LBB47_5
@ %bb.2:
	cmp	r5, #0
	subne	r2, r2, r6
	strne	r2, [r5]
	ldrne	r3, [r4]
	cmp	r3, #0
	streq	r8, [r4]
	add	sp, sp, #8
	pop	{r4, r5, r6, r7, r8, pc}
.LBB47_3:
.Ltmp681:
	ldr	r0, .LCPI47_0
.LPC47_0:
	add	r0, pc, r0
	bl	_ZSt24__throw_invalid_argumentPKc
.Ltmp682:
@ %bb.4:
.LBB47_5:
.Ltmp679:
	ldr	r0, .LCPI47_1
.LPC47_1:
	add	r0, pc, r0
	bl	_ZSt20__throw_out_of_rangePKc
.Ltmp680:
@ %bb.6:
.LBB47_7:
.Ltmp683:
	ldr	r0, [r4]
	cmp	r0, #0
	streq	r8, [r4]
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.8:
.LCPI47_0:
	.long	.L.str.31-(.LPC47_0+8)
.LCPI47_1:
	.long	.L.str.31-(.LPC47_1+8)
.Lfunc_end47:
	.size	_ZNSt7__cxx115stollERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPji, .Lfunc_end47-_ZNSt7__cxx115stollERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPji
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table47:
.Lexception21:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	255                             @ @TType Encoding = omit
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end21-.Lcst_begin21
.Lcst_begin21:
	.uleb128 .Ltmp681-.Lfunc_begin21        @ >> Call Site 1 <<
	.uleb128 .Ltmp680-.Ltmp681              @   Call between .Ltmp681 and .Ltmp680
	.uleb128 .Ltmp683-.Lfunc_begin21        @     jumps to .Ltmp683
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp680-.Lfunc_begin21        @ >> Call Site 2 <<
	.uleb128 .Lfunc_end47-.Ltmp680          @   Call between .Ltmp680 and .Lfunc_end47
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end21:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZNSt7__cxx115stoulERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPji,"axG",%progbits,_ZNSt7__cxx115stoulERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPji,comdat
	.weak	_ZNSt7__cxx115stoulERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPji @ -- Begin function _ZNSt7__cxx115stoulERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPji
	.p2align	2
	.type	_ZNSt7__cxx115stoulERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPji,%function
	.code	32                              @ @_ZNSt7__cxx115stoulERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPji
_ZNSt7__cxx115stoulERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPji:
.Lfunc_begin22:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, lr}
	push	{r4, r5, r6, r7, r8, lr}
	.pad	#8
	sub	sp, sp, #8
	mov	r7, r2
	mov	r5, r1
	ldr	r6, [r0]
	bl	__errno_location
	mov	r4, r0
	ldr	r8, [r0]
	mov	r0, #0
	add	r1, sp, #4
	str	r0, [r4]
	mov	r0, r6
	mov	r2, r7
	bl	__isoc23_strtoul
	ldr	r1, [sp, #4]
	cmp	r1, r6
	beq	.LBB48_3
@ %bb.1:
	ldr	r2, [r4]
	cmp	r2, #34
	beq	.LBB48_5
@ %bb.2:
	cmp	r5, #0
	subne	r1, r1, r6
	strne	r1, [r5]
	ldrne	r2, [r4]
	cmp	r2, #0
	streq	r8, [r4]
	add	sp, sp, #8
	pop	{r4, r5, r6, r7, r8, pc}
.LBB48_3:
.Ltmp686:
	ldr	r0, .LCPI48_0
.LPC48_0:
	add	r0, pc, r0
	bl	_ZSt24__throw_invalid_argumentPKc
.Ltmp687:
@ %bb.4:
.LBB48_5:
.Ltmp684:
	ldr	r0, .LCPI48_1
.LPC48_1:
	add	r0, pc, r0
	bl	_ZSt20__throw_out_of_rangePKc
.Ltmp685:
@ %bb.6:
.LBB48_7:
.Ltmp688:
	ldr	r0, [r4]
	cmp	r0, #0
	streq	r8, [r4]
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.8:
.LCPI48_0:
	.long	.L.str.32-(.LPC48_0+8)
.LCPI48_1:
	.long	.L.str.32-(.LPC48_1+8)
.Lfunc_end48:
	.size	_ZNSt7__cxx115stoulERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPji, .Lfunc_end48-_ZNSt7__cxx115stoulERKNS_12basic_stringIcSt11char_traitsIcESaIcEEEPji
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table48:
.Lexception22:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	255                             @ @TType Encoding = omit
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end22-.Lcst_begin22
.Lcst_begin22:
	.uleb128 .Ltmp686-.Lfunc_begin22        @ >> Call Site 1 <<
	.uleb128 .Ltmp685-.Ltmp686              @   Call between .Ltmp686 and .Ltmp685
	.uleb128 .Ltmp688-.Lfunc_begin22        @     jumps to .Ltmp688
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp685-.Lfunc_begin22        @ >> Call Site 2 <<
	.uleb128 .Lfunc_end48-.Ltmp685          @   Call between .Ltmp685 and .Lfunc_end48
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end22:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZNSt7__cxx119to_stringEi,"axG",%progbits,_ZNSt7__cxx119to_stringEi,comdat
	.weak	_ZNSt7__cxx119to_stringEi       @ -- Begin function _ZNSt7__cxx119to_stringEi
	.p2align	2
	.type	_ZNSt7__cxx119to_stringEi,%function
	.code	32                              @ @_ZNSt7__cxx119to_stringEi
_ZNSt7__cxx119to_stringEi:
.Lfunc_begin23:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r11, lr}
	cmp	r1, #0
	mov	r5, r1
	mov	r8, r1
	rsbmi	r5, r8, #0
	mov	r9, r0
	mov	r4, #1
	cmp	r5, #10
	blo	.LBB49_9
@ %bb.1:
	movw	r1, #5977
	movw	r2, #34463
	mov	r4, #4
	movw	r0, #10000
	movt	r1, #53687
	movt	r2, #1
	mov	r3, r5
.LBB49_2:                               @ =>This Inner Loop Header: Depth=1
	cmp	r3, #99
	bls	.LBB49_7
@ %bb.3:                                @   in Loop: Header=BB49_2 Depth=1
	lsr	r7, r3, #3
	cmp	r7, #124
	bls	.LBB49_8
@ %bb.4:                                @   in Loop: Header=BB49_2 Depth=1
	cmp	r3, r0
	blo	.LBB49_9
@ %bb.5:                                @   in Loop: Header=BB49_2 Depth=1
	umull	r7, r6, r3, r1
	add	r4, r4, #4
	cmp	r3, r2
	lsr	r7, r6, #13
	mov	r3, r7
	bhi	.LBB49_2
@ %bb.6:
	sub	r4, r4, #3
	b	.LBB49_9
.LBB49_7:
	sub	r4, r4, #2
	b	.LBB49_9
.LBB49_8:
	sub	r4, r4, #1
.LBB49_9:
	add	r7, r9, #8
	add	r6, r4, r8, lsr #31
	cmp	r6, #16
	str	r7, [r9]
	blo	.LBB49_14
@ %bb.10:
	cmn	r6, #1
	ble	.LBB49_25
@ %bb.11:
	add	r0, r6, #1
	cmn	r0, #1
	ble	.LBB49_23
@ %bb.12:
.Ltmp689:
	bl	_Znwj
.Ltmp690:
@ %bb.13:
	mov	r7, r0
	str	r6, [r9, #8]
	str	r0, [r9]
	b	.LBB49_17
.LBB49_14:
	cmp	r6, #0
	beq	.LBB49_18
@ %bb.15:
	cmp	r6, #1
	bne	.LBB49_17
@ %bb.16:
	mov	r0, #45
	strb	r0, [r7]
	b	.LBB49_18
.LBB49_17:
	mov	r0, r7
	mov	r1, #45
	mov	r2, r6
	bl	memset
.LBB49_18:
	mov	r0, #0
	str	r6, [r9, #4]
	strb	r0, [r7, r6]
	lsr	r12, r8, #31
	cmp	r5, #100
	ldr	lr, [r9]
	ldr	r0, .LCPI49_1
.LPC49_1:
	add	r0, pc, r0
	blo	.LBB49_21
@ %bb.19:
	add	r1, r4, r12
	movw	r6, #34079
	add	r1, r1, lr
	movt	r6, #20971
	sub	r7, r1, #1
	mov	r4, #100
	movw	r1, #9999
.LBB49_20:                              @ =>This Inner Loop Header: Depth=1
	umull	r3, r2, r5, r6
	cmp	r5, r1
	lsr	r3, r2, #5
	mls	r2, r3, r4, r5
	mov	r5, r3
	add	r2, r0, r2, lsl #1
	ldrh	r2, [r2]
	strh	r2, [r7, #-1]
	sub	r7, r7, #2
	bhi	.LBB49_20
	b	.LBB49_22
.LBB49_21:
	mov	r3, r5
.LBB49_22:
	cmp	r3, #10
	add	r1, lr, r12
	orrlo	r2, r3, #48
	ldrbhs	r2, [r0, r3, lsl #1]!
	ldrbhs	r0, [r0, #1]
	strbhs	r0, [r1, #1]
	strb	r2, [r1]
	pop	{r4, r5, r6, r7, r8, r9, r11, pc}
.LBB49_23:
.Ltmp691:
	bl	_ZSt17__throw_bad_allocv
.Ltmp692:
@ %bb.24:
.LBB49_25:
.Ltmp693:
	ldr	r0, .LCPI49_0
.LPC49_0:
	add	r0, pc, r0
	bl	_ZSt20__throw_length_errorPKc
.Ltmp694:
@ %bb.26:
.LBB49_27:
.Ltmp695:
	bl	__clang_call_terminate
	.p2align	2
@ %bb.28:
.LCPI49_0:
	.long	.L.str.19-(.LPC49_0+8)
.LCPI49_1:
	.long	.L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits-(.LPC49_1+8)
.Lfunc_end49:
	.size	_ZNSt7__cxx119to_stringEi, .Lfunc_end49-_ZNSt7__cxx119to_stringEi
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table49:
.Lexception23:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	0                               @ @TType Encoding = absptr
	.uleb128 .Lttbase10-.Lttbaseref10
.Lttbaseref10:
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end23-.Lcst_begin23
.Lcst_begin23:
	.uleb128 .Ltmp689-.Lfunc_begin23        @ >> Call Site 1 <<
	.uleb128 .Ltmp690-.Ltmp689              @   Call between .Ltmp689 and .Ltmp690
	.uleb128 .Ltmp695-.Lfunc_begin23        @     jumps to .Ltmp695
	.byte	1                               @   On action: 1
	.uleb128 .Ltmp690-.Lfunc_begin23        @ >> Call Site 2 <<
	.uleb128 .Ltmp691-.Ltmp690              @   Call between .Ltmp690 and .Ltmp691
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp691-.Lfunc_begin23        @ >> Call Site 3 <<
	.uleb128 .Ltmp694-.Ltmp691              @   Call between .Ltmp691 and .Ltmp694
	.uleb128 .Ltmp695-.Lfunc_begin23        @     jumps to .Ltmp695
	.byte	1                               @   On action: 1
.Lcst_end23:
	.byte	1                               @ >> Action Record 1 <<
                                        @   Catch TypeInfo 1
	.byte	0                               @   No further actions
	.p2align	2
                                        @ >> Catch TypeInfos <<
	.long	0                               @ TypeInfo 1
.Lttbase10:
	.p2align	2
	.fnend
                                        @ -- End function
	.text
	.p2align	2                               @ -- Begin function _ZNSt13stop_callbackIZ4mainE3$_0EC2IS0_TnNSt9enable_ifIX18is_constructible_vIS0_T_EEiE4typeELi0EEEOSt10stop_tokenOS4_
	.type	_ZNSt13stop_callbackIZ4mainE3$_0EC2IS0_TnNSt9enable_ifIX18is_constructible_vIS0_T_EEiE4typeELi0EEEOSt10stop_tokenOS4_,%function
	.code	32                              @ @"_ZNSt13stop_callbackIZ4mainE3$_0EC2IS0_TnNSt9enable_ifIX18is_constructible_vIS0_T_EEiE4typeELi0EEEOSt10stop_tokenOS4_"
_ZNSt13stop_callbackIZ4mainE3$_0EC2IS0_TnNSt9enable_ifIX18is_constructible_vIS0_T_EEiE4typeELi0EEEOSt10stop_tokenOS4_:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r11, lr}
	push	{r4, r5, r6, r7, r11, lr}
	mov	r4, r0
	mov	r0, #0
	str	r0, [r4, #24]
	mov	r5, r1
	ldr	r1, .LCPI50_0
	str	r0, [r4, #4]
	str	r0, [r4, #8]
.LPC50_0:
	add	r1, pc, r1
	str	r0, [r4, #12]
	str	r0, [r4, #16]
	ldr	r6, [r5]
	str	r1, [r4]
	cmp	r6, #0
	beq	.LBB50_14
@ %bb.1:
	ldr	r1, [r6, #4]
	dmb	ish
	tst	r1, #1
	bne	.LBB50_15
@ %bb.2:
	add	r7, r6, #4
	b	.LBB50_5
.LBB50_3:                               @   in Loop: Header=BB50_5 Depth=1
	bl	sched_yield
	ldr	r0, [r7]
	dmb	ish
.LBB50_4:                               @   in Loop: Header=BB50_5 Depth=1
	tst	r0, #1
	mov	r1, r0
	bne	.LBB50_15
.LBB50_5:                               @ =>This Inner Loop Header: Depth=1
	cmp	r1, #4
	blo	.LBB50_14
@ %bb.6:                                @   in Loop: Header=BB50_5 Depth=1
	tst	r1, #2
	bne	.LBB50_3
@ %bb.7:                                @   in Loop: Header=BB50_5 Depth=1
	ldrex	r0, [r7]
	cmp	r0, r1
	bne	.LBB50_9
@ %bb.8:                                @   in Loop: Header=BB50_5 Depth=1
	orr	r1, r1, #2
	strex	r2, r1, [r7]
	mov	r1, #0
	cmp	r2, #0
	mvneq	r1, #0
	b	.LBB50_10
.LBB50_9:                               @   in Loop: Header=BB50_5 Depth=1
	mov	r1, #0
	clrex
.LBB50_10:                              @   in Loop: Header=BB50_5 Depth=1
	tst	r1, #1
	dmb	ish
	beq	.LBB50_4
@ %bb.11:
	ldr	r0, [r6, #8]
	str	r0, [r4, #8]
	cmp	r0, #0
	str	r4, [r6, #8]
	strne	r4, [r0, #4]
	dmb	ish
.LBB50_12:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r0, [r7]
	sub	r0, r0, #2
	strex	r1, r0, [r7]
	cmp	r1, #0
	bne	.LBB50_12
@ %bb.13:
	ldr	r0, [r4, #24]
	ldr	r1, [r5]
	str	r1, [r4, #24]
	str	r0, [r5]
.LBB50_14:
	mov	r0, r4
	pop	{r4, r5, r6, r7, r11, pc}
.LBB50_15:
	ldr	r1, [r4]
	mov	r0, r4
	blx	r1
	mov	r0, r4
	pop	{r4, r5, r6, r7, r11, pc}
	.p2align	2
@ %bb.16:
.LCPI50_0:
	.long	_ZNSt13stop_callbackIZ4mainE3$_0E8_Cb_impl10_S_executeEPNSt10stop_token8_Stop_cbE-(.LPC50_0+8)
.Lfunc_end50:
	.size	_ZNSt13stop_callbackIZ4mainE3$_0EC2IS0_TnNSt9enable_ifIX18is_constructible_vIS0_T_EEiE4typeELi0EEEOSt10stop_tokenOS4_, .Lfunc_end50-_ZNSt13stop_callbackIZ4mainE3$_0EC2IS0_TnNSt9enable_ifIX18is_constructible_vIS0_T_EEiE4typeELi0EEEOSt10stop_tokenOS4_
	.fnend
                                        @ -- End function
	.section	.text._ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE6substrEjj,"axG",%progbits,_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE6substrEjj,comdat
	.weak	_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE6substrEjj @ -- Begin function _ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE6substrEjj
	.p2align	2
	.type	_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE6substrEjj,%function
	.code	32                              @ @_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE6substrEjj
_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE6substrEjj:
	.fnstart
@ %bb.0:
	.save	{r11, lr}
	push	{r11, lr}
	ldr	r12, [r1, #4]
	cmp	r12, r2
	blo	.LBB51_2
@ %bb.1:
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2ERKS4_jj
	pop	{r11, pc}
.LBB51_2:
	ldr	r0, .LCPI51_0
	mov	r3, r12
	ldr	r1, .LCPI51_1
.LPC51_0:
	add	r0, pc, r0
.LPC51_1:
	add	r1, pc, r1
	bl	_ZSt24__throw_out_of_range_fmtPKcz
	.p2align	2
@ %bb.3:
.LCPI51_0:
	.long	.L.str.25-(.LPC51_0+8)
.LCPI51_1:
	.long	.L.str.37-(.LPC51_1+8)
.Lfunc_end51:
	.size	_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE6substrEjj, .Lfunc_end51-_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE6substrEjj
	.fnend
                                        @ -- End function
	.text
	.p2align	2                               @ -- Begin function _ZNSt13stop_callbackIZ4mainE3$_0ED2Ev
	.type	_ZNSt13stop_callbackIZ4mainE3$_0ED2Ev,%function
	.code	32                              @ @"_ZNSt13stop_callbackIZ4mainE3$_0ED2Ev"
_ZNSt13stop_callbackIZ4mainE3$_0ED2Ev:
	.fnstart
@ %bb.0:
	.save	{r4, lr}
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #24]
	cmp	r0, #0
	beq	.LBB52_6
@ %bb.1:
	mov	r1, r4
	bl	_ZNSt10stop_token13_Stop_state_t18_M_remove_callbackEPNS_8_Stop_cbE
	ldr	r0, [r4, #24]
	cmp	r0, #0
	beq	.LBB52_6
@ %bb.2:
	dmb	ish
.LBB52_3:                               @ =>This Inner Loop Header: Depth=1
	ldrex	r1, [r0]
	sub	r2, r1, #1
	strex	r3, r2, [r0]
	cmp	r3, #0
	bne	.LBB52_3
@ %bb.4:
	cmp	r1, #1
	dmb	ish
	bne	.LBB52_6
@ %bb.5:
	bl	_ZdlPv
.LBB52_6:
	mov	r0, r4
	pop	{r4, pc}
.Lfunc_end52:
	.size	_ZNSt13stop_callbackIZ4mainE3$_0ED2Ev, .Lfunc_end52-_ZNSt13stop_callbackIZ4mainE3$_0ED2Ev
	.fnend
                                        @ -- End function
	.section	.text._ZNSt3anyD2Ev,"axG",%progbits,_ZNSt3anyD2Ev,comdat
	.weak	_ZNSt3anyD2Ev                   @ -- Begin function _ZNSt3anyD2Ev
	.p2align	2
	.type	_ZNSt3anyD2Ev,%function
	.code	32                              @ @_ZNSt3anyD2Ev
_ZNSt3anyD2Ev:
.Lfunc_begin24:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r11, lr}
	push	{r4, r5, r11, lr}
	ldr	r3, [r0]
	mov	r4, r0
	cmp	r3, #0
	beq	.LBB53_3
@ %bb.1:
.Ltmp696:
	mov	r0, #3
	mov	r1, r4
	mov	r2, #0
	mov	r5, #0
	blx	r3
.Ltmp697:
@ %bb.2:
	str	r5, [r4]
.LBB53_3:
	mov	r0, r4
	pop	{r4, r5, r11, pc}
.LBB53_4:
.Ltmp698:
	bl	__clang_call_terminate
.Lfunc_end53:
	.size	_ZNSt3anyD2Ev, .Lfunc_end53-_ZNSt3anyD2Ev
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table53:
.Lexception24:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	0                               @ @TType Encoding = absptr
	.uleb128 .Lttbase11-.Lttbaseref11
.Lttbaseref11:
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end24-.Lcst_begin24
.Lcst_begin24:
	.uleb128 .Ltmp696-.Lfunc_begin24        @ >> Call Site 1 <<
	.uleb128 .Ltmp697-.Ltmp696              @   Call between .Ltmp696 and .Ltmp697
	.uleb128 .Ltmp698-.Lfunc_begin24        @     jumps to .Ltmp698
	.byte	1                               @   On action: 1
.Lcst_end24:
	.byte	1                               @ >> Action Record 1 <<
                                        @   Catch TypeInfo 1
	.byte	0                               @   No further actions
	.p2align	2
                                        @ >> Catch TypeInfos <<
	.long	0                               @ TypeInfo 1
.Lttbase11:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZNSt6atomicISt10shared_ptrIiEED2Ev,"axG",%progbits,_ZNSt6atomicISt10shared_ptrIiEED2Ev,comdat
	.weak	_ZNSt6atomicISt10shared_ptrIiEED2Ev @ -- Begin function _ZNSt6atomicISt10shared_ptrIiEED2Ev
	.p2align	2
	.type	_ZNSt6atomicISt10shared_ptrIiEED2Ev,%function
	.code	32                              @ @_ZNSt6atomicISt10shared_ptrIiEED2Ev
_ZNSt6atomicISt10shared_ptrIiEED2Ev:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r11, lr}
	push	{r4, r5, r6, r7, r11, lr}
	ldr	r4, [r0, #4]
	cmp	r4, #0
	beq	.LBB54_3
@ %bb.1:
	ldr	r6, .LCPI54_0
	add	r1, r4, #4
.LPC54_0:
	ldr	r6, [pc, r6]
	ldrb	r2, [r6]
	cmp	r2, #0
	beq	.LBB54_4
@ %bb.2:
	ldr	r2, [r1]
	sub	r3, r2, #1
	str	r3, [r1]
	cmp	r2, #1
	beq	.LBB54_7
.LBB54_3:
	pop	{r4, r5, r6, r7, r11, pc}
.LBB54_4:
	dmb	ish
.LBB54_5:                               @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r1]
	sub	r3, r2, #1
	strex	r7, r3, [r1]
	cmp	r7, #0
	bne	.LBB54_5
@ %bb.6:
	dmb	ish
	cmp	r2, #1
	bne	.LBB54_3
.LBB54_7:
	mov	r7, r4
	mov	r5, r0
	ldr	r0, [r7], #8
	ldr	r1, [r0, #8]
	mov	r0, r4
	blx	r1
	ldrb	r0, [r6]
	cmp	r0, #0
	beq	.LBB54_9
@ %bb.8:
	ldr	r1, [r7]
	sub	r0, r1, #1
	str	r0, [r7]
	b	.LBB54_12
.LBB54_9:
	dmb	ish
.LBB54_10:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r1, [r7]
	sub	r0, r1, #1
	strex	r2, r0, [r7]
	cmp	r2, #0
	bne	.LBB54_10
@ %bb.11:
	dmb	ish
.LBB54_12:
	mov	r0, r5
	cmp	r1, #1
	bne	.LBB54_3
@ %bb.13:
	ldr	r0, [r4]
	ldr	r1, [r0, #12]
	mov	r0, r4
	blx	r1
	mov	r0, r5
	pop	{r4, r5, r6, r7, r11, pc}
	.p2align	2
@ %bb.14:
.LCPI54_0:
.Ltmp964:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC54_0+8)-.Ltmp964)
.Lfunc_end54:
	.size	_ZNSt6atomicISt10shared_ptrIiEED2Ev, .Lfunc_end54-_ZNSt6atomicISt10shared_ptrIiEED2Ev
	.fnend
                                        @ -- End function
	.section	.text._ZNSt13packaged_taskIFiiEED2Ev,"axG",%progbits,_ZNSt13packaged_taskIFiiEED2Ev,comdat
	.weak	_ZNSt13packaged_taskIFiiEED2Ev  @ -- Begin function _ZNSt13packaged_taskIFiiEED2Ev
	.p2align	2
	.type	_ZNSt13packaged_taskIFiiEED2Ev,%function
	.code	32                              @ @_ZNSt13packaged_taskIFiiEED2Ev
_ZNSt13packaged_taskIFiiEED2Ev:
.Lfunc_begin25:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r11, lr}
	push	{r4, r5, r6, r7, r11, lr}
	.pad	#8
	sub	sp, sp, #8
	mov	r4, r0
	ldr	r0, [r0]
	cmp	r0, #0
	beq	.LBB55_7
@ %bb.1:
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.LBB55_3
@ %bb.2:
	ldr	r1, [r1, #4]
	cmp	r1, #1
	beq	.LBB55_7
.LBB55_3:
	ldr	r1, [r0, #20]
	mov	r2, #0
	str	r2, [r0, #20]
	str	r1, [sp, #4]
.Ltmp699:
	add	r1, sp, #4
	bl	_ZNSt13__future_base13_State_baseV216_M_break_promiseESt10unique_ptrINS_12_Result_baseENS2_8_DeleterEE
.Ltmp700:
@ %bb.4:
	ldr	r0, [sp, #4]
	cmp	r0, #0
	beq	.LBB55_6
@ %bb.5:
	ldr	r1, [r0]
	ldr	r1, [r1]
.Ltmp702:
	blx	r1
.Ltmp703:
.LBB55_6:
	mov	r0, #0
	str	r0, [sp, #4]
.LBB55_7:
	ldr	r5, [r4, #4]
	cmp	r5, #0
	beq	.LBB55_16
@ %bb.8:
	ldr	r6, .LCPI55_0
	add	r0, r5, #4
.LPC55_0:
	ldr	r6, [pc, r6]
	ldrb	r1, [r6]
	cmp	r1, #0
	beq	.LBB55_10
@ %bb.9:
	ldr	r1, [r0]
	sub	r2, r1, #1
	str	r2, [r0]
	cmp	r1, #1
	beq	.LBB55_13
	b	.LBB55_16
.LBB55_10:
	dmb	ish
.LBB55_11:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r1, [r0]
	sub	r2, r1, #1
	strex	r3, r2, [r0]
	cmp	r3, #0
	bne	.LBB55_11
@ %bb.12:
	dmb	ish
	cmp	r1, #1
	bne	.LBB55_16
.LBB55_13:
	mov	r7, r5
	ldr	r0, [r7], #8
	ldr	r1, [r0, #8]
	mov	r0, r5
	blx	r1
	ldrb	r0, [r6]
	cmp	r0, #0
	beq	.LBB55_17
@ %bb.14:
	ldr	r0, [r7]
	sub	r1, r0, #1
	str	r1, [r7]
	cmp	r0, #1
	bne	.LBB55_16
.LBB55_15:
	ldr	r0, [r5]
	ldr	r1, [r0, #12]
	mov	r0, r5
	blx	r1
.LBB55_16:
	mov	r0, r4
	add	sp, sp, #8
	pop	{r4, r5, r6, r7, r11, pc}
.LBB55_17:
	dmb	ish
.LBB55_18:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r0, [r7]
	sub	r1, r0, #1
	strex	r2, r1, [r7]
	cmp	r2, #0
	bne	.LBB55_18
@ %bb.19:
	dmb	ish
	cmp	r0, #1
	beq	.LBB55_15
	b	.LBB55_16
.LBB55_20:
.Ltmp704:
	bl	__clang_call_terminate
.LBB55_21:
.Ltmp701:
	bl	__clang_call_terminate
	.p2align	2
@ %bb.22:
.LCPI55_0:
.Ltmp965:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC55_0+8)-.Ltmp965)
.Lfunc_end55:
	.size	_ZNSt13packaged_taskIFiiEED2Ev, .Lfunc_end55-_ZNSt13packaged_taskIFiiEED2Ev
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table55:
.Lexception25:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	0                               @ @TType Encoding = absptr
	.uleb128 .Lttbase12-.Lttbaseref12
.Lttbaseref12:
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end25-.Lcst_begin25
.Lcst_begin25:
	.uleb128 .Ltmp699-.Lfunc_begin25        @ >> Call Site 1 <<
	.uleb128 .Ltmp700-.Ltmp699              @   Call between .Ltmp699 and .Ltmp700
	.uleb128 .Ltmp701-.Lfunc_begin25        @     jumps to .Ltmp701
	.byte	1                               @   On action: 1
	.uleb128 .Ltmp702-.Lfunc_begin25        @ >> Call Site 2 <<
	.uleb128 .Ltmp703-.Ltmp702              @   Call between .Ltmp702 and .Ltmp703
	.uleb128 .Ltmp704-.Lfunc_begin25        @     jumps to .Ltmp704
	.byte	1                               @   On action: 1
	.uleb128 .Ltmp703-.Lfunc_begin25        @ >> Call Site 3 <<
	.uleb128 .Lfunc_end55-.Ltmp703          @   Call between .Ltmp703 and .Lfunc_end55
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end25:
	.byte	1                               @ >> Action Record 1 <<
                                        @   Catch TypeInfo 1
	.byte	0                               @   No further actions
	.p2align	2
                                        @ >> Catch TypeInfos <<
	.long	0                               @ TypeInfo 1
.Lttbase12:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZNSt14__basic_futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev,"axG",%progbits,_ZNSt14__basic_futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev,comdat
	.weak	_ZNSt14__basic_futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev @ -- Begin function _ZNSt14__basic_futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev
	.p2align	2
	.type	_ZNSt14__basic_futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev,%function
	.code	32                              @ @_ZNSt14__basic_futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev
_ZNSt14__basic_futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r11, lr}
	push	{r4, r5, r6, r7, r11, lr}
	ldr	r4, [r0, #4]
	cmp	r4, #0
	beq	.LBB56_3
@ %bb.1:
	ldr	r6, .LCPI56_0
	add	r1, r4, #4
.LPC56_0:
	ldr	r6, [pc, r6]
	ldrb	r2, [r6]
	cmp	r2, #0
	beq	.LBB56_4
@ %bb.2:
	ldr	r2, [r1]
	sub	r3, r2, #1
	str	r3, [r1]
	cmp	r2, #1
	beq	.LBB56_7
.LBB56_3:
	pop	{r4, r5, r6, r7, r11, pc}
.LBB56_4:
	dmb	ish
.LBB56_5:                               @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r1]
	sub	r3, r2, #1
	strex	r7, r3, [r1]
	cmp	r7, #0
	bne	.LBB56_5
@ %bb.6:
	dmb	ish
	cmp	r2, #1
	bne	.LBB56_3
.LBB56_7:
	mov	r7, r4
	mov	r5, r0
	ldr	r0, [r7], #8
	ldr	r1, [r0, #8]
	mov	r0, r4
	blx	r1
	ldrb	r0, [r6]
	cmp	r0, #0
	beq	.LBB56_9
@ %bb.8:
	ldr	r1, [r7]
	sub	r0, r1, #1
	str	r0, [r7]
	b	.LBB56_12
.LBB56_9:
	dmb	ish
.LBB56_10:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r1, [r7]
	sub	r0, r1, #1
	strex	r2, r0, [r7]
	cmp	r2, #0
	bne	.LBB56_10
@ %bb.11:
	dmb	ish
.LBB56_12:
	mov	r0, r5
	cmp	r1, #1
	bne	.LBB56_3
@ %bb.13:
	ldr	r0, [r4]
	ldr	r1, [r0, #12]
	mov	r0, r4
	blx	r1
	mov	r0, r5
	pop	{r4, r5, r6, r7, r11, pc}
	.p2align	2
@ %bb.14:
.LCPI56_0:
.Ltmp966:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC56_0+8)-.Ltmp966)
.Lfunc_end56:
	.size	_ZNSt14__basic_futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev, .Lfunc_end56-_ZNSt14__basic_futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev
	.fnend
                                        @ -- End function
	.section	.text._ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev,"axG",%progbits,_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev,comdat
	.weak	_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev @ -- Begin function _ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev
	.p2align	2
	.type	_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev,%function
	.code	32                              @ @_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev
_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev:
.Lfunc_begin26:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r11, lr}
	push	{r4, r5, r6, r7, r11, lr}
	.pad	#8
	sub	sp, sp, #8
	mov	r4, r0
	ldr	r0, [r0]
	cmp	r0, #0
	beq	.LBB57_7
@ %bb.1:
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.LBB57_3
@ %bb.2:
	ldr	r1, [r1, #4]
	cmp	r1, #1
	beq	.LBB57_7
.LBB57_3:
	ldr	r1, [r4, #8]
	mov	r2, #0
	str	r2, [r4, #8]
	str	r1, [sp, #4]
.Ltmp705:
	add	r1, sp, #4
	bl	_ZNSt13__future_base13_State_baseV216_M_break_promiseESt10unique_ptrINS_12_Result_baseENS2_8_DeleterEE
.Ltmp706:
@ %bb.4:
	ldr	r0, [sp, #4]
	cmp	r0, #0
	beq	.LBB57_6
@ %bb.5:
	ldr	r1, [r0]
	ldr	r1, [r1]
.Ltmp708:
	blx	r1
.Ltmp709:
.LBB57_6:
	mov	r0, #0
	str	r0, [sp, #4]
.LBB57_7:
	ldr	r0, [r4, #8]
	cmp	r0, #0
	beq	.LBB57_9
@ %bb.8:
	ldr	r1, [r0]
	ldr	r1, [r1]
.Ltmp711:
	blx	r1
.Ltmp712:
.LBB57_9:
	ldr	r5, [r4, #4]
	mov	r0, #0
	str	r0, [r4, #8]
	cmp	r5, #0
	beq	.LBB57_18
@ %bb.10:
	ldr	r6, .LCPI57_0
	add	r0, r5, #4
.LPC57_0:
	ldr	r6, [pc, r6]
	ldrb	r1, [r6]
	cmp	r1, #0
	beq	.LBB57_12
@ %bb.11:
	ldr	r1, [r0]
	sub	r2, r1, #1
	str	r2, [r0]
	cmp	r1, #1
	beq	.LBB57_15
	b	.LBB57_18
.LBB57_12:
	dmb	ish
.LBB57_13:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r1, [r0]
	sub	r2, r1, #1
	strex	r3, r2, [r0]
	cmp	r3, #0
	bne	.LBB57_13
@ %bb.14:
	dmb	ish
	cmp	r1, #1
	bne	.LBB57_18
.LBB57_15:
	mov	r7, r5
	ldr	r0, [r7], #8
	ldr	r1, [r0, #8]
	mov	r0, r5
	blx	r1
	ldrb	r0, [r6]
	cmp	r0, #0
	beq	.LBB57_19
@ %bb.16:
	ldr	r0, [r7]
	sub	r1, r0, #1
	str	r1, [r7]
	cmp	r0, #1
	bne	.LBB57_18
.LBB57_17:
	ldr	r0, [r5]
	ldr	r1, [r0, #12]
	mov	r0, r5
	blx	r1
.LBB57_18:
	mov	r0, r4
	add	sp, sp, #8
	pop	{r4, r5, r6, r7, r11, pc}
.LBB57_19:
	dmb	ish
.LBB57_20:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r0, [r7]
	sub	r1, r0, #1
	strex	r2, r1, [r7]
	cmp	r2, #0
	bne	.LBB57_20
@ %bb.21:
	dmb	ish
	cmp	r0, #1
	beq	.LBB57_17
	b	.LBB57_18
.LBB57_22:
.Ltmp710:
	bl	__clang_call_terminate
.LBB57_23:
.Ltmp707:
	bl	__clang_call_terminate
.LBB57_24:
.Ltmp713:
	bl	__clang_call_terminate
	.p2align	2
@ %bb.25:
.LCPI57_0:
.Ltmp967:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC57_0+8)-.Ltmp967)
.Lfunc_end57:
	.size	_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev, .Lfunc_end57-_ZNSt7promiseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table57:
.Lexception26:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	0                               @ @TType Encoding = absptr
	.uleb128 .Lttbase13-.Lttbaseref13
.Lttbaseref13:
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end26-.Lcst_begin26
.Lcst_begin26:
	.uleb128 .Ltmp705-.Lfunc_begin26        @ >> Call Site 1 <<
	.uleb128 .Ltmp706-.Ltmp705              @   Call between .Ltmp705 and .Ltmp706
	.uleb128 .Ltmp707-.Lfunc_begin26        @     jumps to .Ltmp707
	.byte	1                               @   On action: 1
	.uleb128 .Ltmp708-.Lfunc_begin26        @ >> Call Site 2 <<
	.uleb128 .Ltmp709-.Ltmp708              @   Call between .Ltmp708 and .Ltmp709
	.uleb128 .Ltmp710-.Lfunc_begin26        @     jumps to .Ltmp710
	.byte	1                               @   On action: 1
	.uleb128 .Ltmp711-.Lfunc_begin26        @ >> Call Site 3 <<
	.uleb128 .Ltmp712-.Ltmp711              @   Call between .Ltmp711 and .Ltmp712
	.uleb128 .Ltmp713-.Lfunc_begin26        @     jumps to .Ltmp713
	.byte	1                               @   On action: 1
	.uleb128 .Ltmp712-.Lfunc_begin26        @ >> Call Site 4 <<
	.uleb128 .Lfunc_end57-.Ltmp712          @   Call between .Ltmp712 and .Lfunc_end57
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end26:
	.byte	1                               @ >> Action Record 1 <<
                                        @   Catch TypeInfo 1
	.byte	0                               @   No further actions
	.p2align	2
                                        @ >> Catch TypeInfos <<
	.long	0                               @ TypeInfo 1
.Lttbase13:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZSt23__atomic_notify_addressIiEvPKT_b,"axG",%progbits,_ZSt23__atomic_notify_addressIiEvPKT_b,comdat
	.weak	_ZSt23__atomic_notify_addressIiEvPKT_b @ -- Begin function _ZSt23__atomic_notify_addressIiEvPKT_b
	.p2align	2
	.type	_ZSt23__atomic_notify_addressIiEvPKT_b,%function
	.code	32                              @ @_ZSt23__atomic_notify_addressIiEvPKT_b
_ZSt23__atomic_notify_addressIiEvPKT_b:
	.fnstart
@ %bb.0:
	mov	r2, r0
	ubfx	r0, r0, #2, #4
	ldr	r12, .LCPI58_0
.LPC58_0:
	add	r12, pc, r12
	add	r3, r12, r0, lsl #7
	add	r3, r3, #64
	cmp	r3, r2
	bne	.LBB58_4
@ %bb.1:
	dmb	ish
.LBB58_2:                               @ =>This Inner Loop Header: Depth=1
	ldrex	r1, [r2]
	add	r1, r1, #1
	strex	r3, r1, [r2]
	cmp	r3, #0
	bne	.LBB58_2
@ %bb.3:
	mov	r1, #1
	dmb	ish
.LBB58_4:
	ldr	r0, [r12, r0, lsl #7]
	dmb	ish
	cmp	r0, #0
	bxeq	lr
.LBB58_5:
	cmp	r1, #0
	mov	r3, #1
	mov	r1, r2
	mvnne	r3, #-2147483648
	mov	r0, #240
	mov	r2, #1
	b	syscall
	.p2align	2
@ %bb.6:
.LCPI58_0:
	.long	_ZZNSt8__detail18__waiter_pool_base6_S_forEPKvE3__w-(.LPC58_0+8)
.Lfunc_end58:
	.size	_ZSt23__atomic_notify_addressIiEvPKT_b, .Lfunc_end58-_ZSt23__atomic_notify_addressIiEvPKT_b
	.fnend
                                        @ -- End function
	.section	.text._ZSt21__atomic_wait_addressIiZNKSt5latch4waitEvEUlvE_EvPKT_T0_,"axG",%progbits,_ZSt21__atomic_wait_addressIiZNKSt5latch4waitEvEUlvE_EvPKT_T0_,comdat
	.weak	_ZSt21__atomic_wait_addressIiZNKSt5latch4waitEvEUlvE_EvPKT_T0_ @ -- Begin function _ZSt21__atomic_wait_addressIiZNKSt5latch4waitEvEUlvE_EvPKT_T0_
	.p2align	2
	.type	_ZSt21__atomic_wait_addressIiZNKSt5latch4waitEvEUlvE_EvPKT_T0_,%function
	.code	32                              @ @_ZSt21__atomic_wait_addressIiZNKSt5latch4waitEvEUlvE_EvPKT_T0_
_ZSt21__atomic_wait_addressIiZNKSt5latch4waitEvEUlvE_EvPKT_T0_:
	.fnstart
@ %bb.0:
	.save	{r11, lr}
	push	{r11, lr}
	.pad	#8
	sub	sp, sp, #8
	str	r0, [sp, #4]
	and	r0, r0, #60
	ldr	r2, .LCPI59_0
.LPC59_0:
	add	r2, pc, r2
	add	r0, r2, r0, lsl #5
	str	r0, [sp]
	dmb	ish
.LBB59_1:                               @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r0]
	add	r2, r2, #1
	strex	r3, r2, [r0]
	cmp	r3, #0
	bne	.LBB59_1
@ %bb.2:
	mov	r0, sp
	dmb	ish
	bl	_ZNSt8__detail8__waiterISt17integral_constantIbLb1EEE10_M_do_waitIZNKSt5latch4waitEvEUlvE_EEvT_
	ldr	r0, [sp]
	dmb	ish
.LBB59_3:                               @ =>This Inner Loop Header: Depth=1
	ldrex	r1, [r0]
	sub	r1, r1, #1
	strex	r2, r1, [r0]
	cmp	r2, #0
	bne	.LBB59_3
@ %bb.4:
	add	sp, sp, #8
	pop	{r11, pc}
	.p2align	2
@ %bb.5:
.LCPI59_0:
	.long	_ZZNSt8__detail18__waiter_pool_base6_S_forEPKvE3__w-(.LPC59_0+8)
.Lfunc_end59:
	.size	_ZSt21__atomic_wait_addressIiZNKSt5latch4waitEvEUlvE_EvPKT_T0_, .Lfunc_end59-_ZSt21__atomic_wait_addressIiZNKSt5latch4waitEvEUlvE_EvPKT_T0_
	.fnend
                                        @ -- End function
	.section	.text._ZNSt8__detail8__waiterISt17integral_constantIbLb1EEE10_M_do_waitIZNKSt5latch4waitEvEUlvE_EEvT_,"axG",%progbits,_ZNSt8__detail8__waiterISt17integral_constantIbLb1EEE10_M_do_waitIZNKSt5latch4waitEvEUlvE_EEvT_,comdat
	.weak	_ZNSt8__detail8__waiterISt17integral_constantIbLb1EEE10_M_do_waitIZNKSt5latch4waitEvEUlvE_EEvT_ @ -- Begin function _ZNSt8__detail8__waiterISt17integral_constantIbLb1EEE10_M_do_waitIZNKSt5latch4waitEvEUlvE_EEvT_
	.p2align	2
	.type	_ZNSt8__detail8__waiterISt17integral_constantIbLb1EEE10_M_do_waitIZNKSt5latch4waitEvEUlvE_EEvT_,%function
	.code	32                              @ @_ZNSt8__detail8__waiterISt17integral_constantIbLb1EEE10_M_do_waitIZNKSt5latch4waitEvEUlvE_EEvT_
_ZNSt8__detail8__waiterISt17integral_constantIbLb1EEE10_M_do_waitIZNKSt5latch4waitEvEUlvE_EEvT_:
.Lfunc_begin27:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r11, lr}
	push	{r4, r5, r6, r7, r11, lr}
	.pad	#8
	sub	sp, sp, #8
	add	r6, sp, #4
	mov	r4, r1
	mov	r5, r0
	mov	r7, #0
	b	.LBB60_2
.LBB60_1:                               @   in Loop: Header=BB60_2 Depth=1
	ldr	r0, [r4]
	dmb	ish
	cmp	r0, #0
	beq	.LBB60_7
.LBB60_2:                               @ =>This Inner Loop Header: Depth=1
	ldr	r0, [r5, #4]
	mov	r1, r4
	mov	r2, r6
	bl	_ZNSt8__detail13__waiter_baseINS_13__waiter_poolEE10_S_do_spinIZNKSt5latch4waitEvEUlvE_NS_21__default_spin_policyEEEbPKiT_RiT0_
	cmp	r0, #0
	bne	.LBB60_7
@ %bb.3:                                @   in Loop: Header=BB60_2 Depth=1
	ldr	r1, [r5, #4]
	mov	r0, #240
	ldr	r3, [sp, #4]
	mov	r2, #0
	str	r7, [sp]
	bl	syscall
	cmp	r0, #0
	beq	.LBB60_1
@ %bb.4:                                @   in Loop: Header=BB60_2 Depth=1
	bl	__errno_location
	ldr	r0, [r0]
	cmp	r0, #4
	cmpne	r0, #11
	beq	.LBB60_1
@ %bb.5:
.Ltmp714:
	bl	_ZSt20__throw_system_errori
.Ltmp715:
@ %bb.6:
.LBB60_7:
	add	sp, sp, #8
	pop	{r4, r5, r6, r7, r11, pc}
.LBB60_8:
.Ltmp716:
	bl	__clang_call_terminate
.Lfunc_end60:
	.size	_ZNSt8__detail8__waiterISt17integral_constantIbLb1EEE10_M_do_waitIZNKSt5latch4waitEvEUlvE_EEvT_, .Lfunc_end60-_ZNSt8__detail8__waiterISt17integral_constantIbLb1EEE10_M_do_waitIZNKSt5latch4waitEvEUlvE_EEvT_
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table60:
.Lexception27:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	0                               @ @TType Encoding = absptr
	.uleb128 .Lttbase14-.Lttbaseref14
.Lttbaseref14:
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end27-.Lcst_begin27
.Lcst_begin27:
	.uleb128 .Ltmp714-.Lfunc_begin27        @ >> Call Site 1 <<
	.uleb128 .Ltmp715-.Ltmp714              @   Call between .Ltmp714 and .Ltmp715
	.uleb128 .Ltmp716-.Lfunc_begin27        @     jumps to .Ltmp716
	.byte	1                               @   On action: 1
.Lcst_end27:
	.byte	1                               @ >> Action Record 1 <<
                                        @   Catch TypeInfo 1
	.byte	0                               @   No further actions
	.p2align	2
                                        @ >> Catch TypeInfos <<
	.long	0                               @ TypeInfo 1
.Lttbase14:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZNSt8__detail13__waiter_baseINS_13__waiter_poolEE10_S_do_spinIZNKSt5latch4waitEvEUlvE_NS_21__default_spin_policyEEEbPKiT_RiT0_,"axG",%progbits,_ZNSt8__detail13__waiter_baseINS_13__waiter_poolEE10_S_do_spinIZNKSt5latch4waitEvEUlvE_NS_21__default_spin_policyEEEbPKiT_RiT0_,comdat
	.weak	_ZNSt8__detail13__waiter_baseINS_13__waiter_poolEE10_S_do_spinIZNKSt5latch4waitEvEUlvE_NS_21__default_spin_policyEEEbPKiT_RiT0_ @ -- Begin function _ZNSt8__detail13__waiter_baseINS_13__waiter_poolEE10_S_do_spinIZNKSt5latch4waitEvEUlvE_NS_21__default_spin_policyEEEbPKiT_RiT0_
	.p2align	2
	.type	_ZNSt8__detail13__waiter_baseINS_13__waiter_poolEE10_S_do_spinIZNKSt5latch4waitEvEUlvE_NS_21__default_spin_policyEEEbPKiT_RiT0_,%function
	.code	32                              @ @_ZNSt8__detail13__waiter_baseINS_13__waiter_poolEE10_S_do_spinIZNKSt5latch4waitEvEUlvE_NS_21__default_spin_policyEEEbPKiT_RiT0_
_ZNSt8__detail13__waiter_baseINS_13__waiter_poolEE10_S_do_spinIZNKSt5latch4waitEvEUlvE_NS_21__default_spin_policyEEEbPKiT_RiT0_:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r11, lr}
	push	{r4, r5, r11, lr}
	ldr	r0, [r0]
	dmb	ish
	str	r0, [r2]
	mov	r4, #1
	ldr	r0, [r1]
	dmb	ish
	cmp	r0, #0
	beq	.LBB61_17
@ %bb.1:
	mov	r5, r1
	bl	sched_yield
	ldr	r0, [r5]
	dmb	ish
	cmp	r0, #0
	beq	.LBB61_17
@ %bb.2:
	bl	sched_yield
	ldr	r0, [r5]
	dmb	ish
	cmp	r0, #0
	beq	.LBB61_17
@ %bb.3:
	bl	sched_yield
	ldr	r0, [r5]
	dmb	ish
	cmp	r0, #0
	beq	.LBB61_17
@ %bb.4:
	bl	sched_yield
	ldr	r0, [r5]
	dmb	ish
	cmp	r0, #0
	beq	.LBB61_17
@ %bb.5:
	bl	sched_yield
	ldr	r0, [r5]
	dmb	ish
	cmp	r0, #0
	beq	.LBB61_17
@ %bb.6:
	bl	sched_yield
	ldr	r0, [r5]
	dmb	ish
	cmp	r0, #0
	beq	.LBB61_17
@ %bb.7:
	bl	sched_yield
	ldr	r0, [r5]
	dmb	ish
	cmp	r0, #0
	beq	.LBB61_17
@ %bb.8:
	bl	sched_yield
	ldr	r0, [r5]
	dmb	ish
	cmp	r0, #0
	beq	.LBB61_17
@ %bb.9:
	bl	sched_yield
	ldr	r0, [r5]
	dmb	ish
	cmp	r0, #0
	beq	.LBB61_17
@ %bb.10:
	bl	sched_yield
	ldr	r0, [r5]
	dmb	ish
	cmp	r0, #0
	beq	.LBB61_17
@ %bb.11:
	bl	sched_yield
	ldr	r0, [r5]
	dmb	ish
	cmp	r0, #0
	beq	.LBB61_17
@ %bb.12:
	bl	sched_yield
	ldr	r0, [r5]
	dmb	ish
	cmp	r0, #0
	beq	.LBB61_17
@ %bb.13:
	bl	sched_yield
	ldr	r0, [r5]
	dmb	ish
	cmp	r0, #0
	beq	.LBB61_17
@ %bb.14:
	bl	sched_yield
	ldr	r0, [r5]
	dmb	ish
	cmp	r0, #0
	beq	.LBB61_17
@ %bb.15:
	bl	sched_yield
	ldr	r0, [r5]
	dmb	ish
	cmp	r0, #0
	beq	.LBB61_17
@ %bb.16:
	bl	sched_yield
	mov	r4, #0
.LBB61_17:
	mov	r0, r4
	pop	{r4, r5, r11, pc}
.Lfunc_end61:
	.size	_ZNSt8__detail13__waiter_baseINS_13__waiter_poolEE10_S_do_spinIZNKSt5latch4waitEvEUlvE_NS_21__default_spin_policyEEEbPKiT_RiT0_, .Lfunc_end61-_ZNSt8__detail13__waiter_baseINS_13__waiter_poolEE10_S_do_spinIZNKSt5latch4waitEvEUlvE_NS_21__default_spin_policyEEEbPKiT_RiT0_
	.fnend
                                        @ -- End function
	.section	.text._ZN8countingD0Ev,"axG",%progbits,_ZN8countingD0Ev,comdat
	.weak	_ZN8countingD0Ev                @ -- Begin function _ZN8countingD0Ev
	.p2align	2
	.type	_ZN8countingD0Ev,%function
	.code	32                              @ @_ZN8countingD0Ev
_ZN8countingD0Ev:
	.fnstart
@ %bb.0:
	.save	{r11, lr}
	push	{r11, lr}
	bl	_ZNSt3pmr15memory_resourceD2Ev
	pop	{r11, lr}
	b	_ZdlPv
.Lfunc_end62:
	.size	_ZN8countingD0Ev, .Lfunc_end62-_ZN8countingD0Ev
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text._ZN8counting11do_allocateEjj,"axG",%progbits,_ZN8counting11do_allocateEjj,comdat
	.weak	_ZN8counting11do_allocateEjj    @ -- Begin function _ZN8counting11do_allocateEjj
	.p2align	2
	.type	_ZN8counting11do_allocateEjj,%function
	.code	32                              @ @_ZN8counting11do_allocateEjj
_ZN8counting11do_allocateEjj:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r11, lr}
	push	{r4, r5, r11, lr}
	mov	r5, r1
	ldr	r1, [r0, #4]
	mov	r4, r2
	ldr	r2, [r0, #12]
	add	r1, r1, #1
	str	r1, [r0, #4]
	add	r1, r2, r5
	str	r1, [r0, #12]
	bl	_ZNSt3pmr19new_delete_resourceEv
	ldr	r1, [r0]
	mov	r2, r4
	ldr	r3, [r1, #8]
	mov	r1, r5
	pop	{r4, r5, r11, lr}
	bx	r3
.Lfunc_end63:
	.size	_ZN8counting11do_allocateEjj, .Lfunc_end63-_ZN8counting11do_allocateEjj
	.fnend
                                        @ -- End function
	.section	.text._ZN8counting13do_deallocateEPvjj,"axG",%progbits,_ZN8counting13do_deallocateEPvjj,comdat
	.weak	_ZN8counting13do_deallocateEPvjj @ -- Begin function _ZN8counting13do_deallocateEPvjj
	.p2align	2
	.type	_ZN8counting13do_deallocateEPvjj,%function
	.code	32                              @ @_ZN8counting13do_deallocateEPvjj
_ZN8counting13do_deallocateEPvjj:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, lr}
	push	{r4, r5, r6, lr}
	mov	r4, r3
	mov	r5, r2
	ldrd	r2, r3, [r0, #8]
	mov	r6, r1
	sub	r3, r3, r5
	add	r2, r2, #1
	strd	r2, r3, [r0, #8]
	bl	_ZNSt3pmr19new_delete_resourceEv
	ldr	r1, [r0]
	mov	r2, r5
	mov	r3, r4
	ldr	r12, [r1, #12]
	mov	r1, r6
	pop	{r4, r5, r6, lr}
	bx	r12
.Lfunc_end64:
	.size	_ZN8counting13do_deallocateEPvjj, .Lfunc_end64-_ZN8counting13do_deallocateEPvjj
	.fnend
                                        @ -- End function
	.section	.text._ZNK8counting11do_is_equalERKNSt3pmr15memory_resourceE,"axG",%progbits,_ZNK8counting11do_is_equalERKNSt3pmr15memory_resourceE,comdat
	.weak	_ZNK8counting11do_is_equalERKNSt3pmr15memory_resourceE @ -- Begin function _ZNK8counting11do_is_equalERKNSt3pmr15memory_resourceE
	.p2align	2
	.type	_ZNK8counting11do_is_equalERKNSt3pmr15memory_resourceE,%function
	.code	32                              @ @_ZNK8counting11do_is_equalERKNSt3pmr15memory_resourceE
_ZNK8counting11do_is_equalERKNSt3pmr15memory_resourceE:
	.fnstart
@ %bb.0:
	sub	r0, r0, r1
	clz	r0, r0
	lsr	r0, r0, #5
	bx	lr
.Lfunc_end65:
	.size	_ZNK8counting11do_is_equalERKNSt3pmr15memory_resourceE, .Lfunc_end65-_ZNK8counting11do_is_equalERKNSt3pmr15memory_resourceE
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text._ZNSt6vectorIiNSt3pmr21polymorphic_allocatorIiEEE17_M_realloc_insertIJRKiEEEvN9__gnu_cxx17__normal_iteratorIPiS3_EEDpOT_,"axG",%progbits,_ZNSt6vectorIiNSt3pmr21polymorphic_allocatorIiEEE17_M_realloc_insertIJRKiEEEvN9__gnu_cxx17__normal_iteratorIPiS3_EEDpOT_,comdat
	.weak	_ZNSt6vectorIiNSt3pmr21polymorphic_allocatorIiEEE17_M_realloc_insertIJRKiEEEvN9__gnu_cxx17__normal_iteratorIPiS3_EEDpOT_ @ -- Begin function _ZNSt6vectorIiNSt3pmr21polymorphic_allocatorIiEEE17_M_realloc_insertIJRKiEEEvN9__gnu_cxx17__normal_iteratorIPiS3_EEDpOT_
	.p2align	2
	.type	_ZNSt6vectorIiNSt3pmr21polymorphic_allocatorIiEEE17_M_realloc_insertIJRKiEEEvN9__gnu_cxx17__normal_iteratorIPiS3_EEDpOT_,%function
	.code	32                              @ @_ZNSt6vectorIiNSt3pmr21polymorphic_allocatorIiEEE17_M_realloc_insertIJRKiEEEvN9__gnu_cxx17__normal_iteratorIPiS3_EEDpOT_
_ZNSt6vectorIiNSt3pmr21polymorphic_allocatorIiEEE17_M_realloc_insertIJRKiEEEvN9__gnu_cxx17__normal_iteratorIPiS3_EEDpOT_:
.Lfunc_begin28:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#4
	sub	sp, sp, #4
	ldr	r8, [r0, #4]
	mov	r10, r0
	ldr	r11, [r0, #8]
	sub	r0, r11, r8
	cmn	r0, #-2147483644
	beq	.LBB66_12
@ %bb.1:
	mov	r9, r2
	mov	r5, r1
	asr	r1, r0, #2
	cmp	r1, #1
	mov	r2, #1
	mvn	r7, #-536870912
	asrhi	r2, r0, #2
	add	r0, r2, r0, asr #2
	cmn	r0, #-536870911
	mvn	r1, #-536870912
	movlo	r7, r0
	cmp	r0, r2
	sub	r0, r5, r8
	movlo	r7, r1
	cmp	r7, #0
	asr	r4, r0, #2
	beq	.LBB66_3
@ %bb.2:
	ldr	r0, [r10]
	mov	r2, #4
	ldr	r1, [r0]
	ldr	r3, [r1, #8]
	lsl	r1, r7, #2
	blx	r3
	mov	r6, r0
	b	.LBB66_4
.LBB66_3:
	mov	r6, #0
.LBB66_4:
	ldr	r0, [r9]
	cmp	r8, r5
	str	r0, [r6, r4, lsl #2]
	mov	r0, r6
	beq	.LBB66_7
@ %bb.5:
	mov	r0, r6
	mov	r1, r8
.LBB66_6:                               @ =>This Inner Loop Header: Depth=1
	ldr	r2, [r1], #4
	str	r2, [r0], #4
	cmp	r1, r5
	bne	.LBB66_6
.LBB66_7:
	add	r4, r0, #4
	cmp	r11, r5
	beq	.LBB66_9
.LBB66_8:                               @ =>This Inner Loop Header: Depth=1
	ldr	r0, [r5], #4
	str	r0, [r4], #4
	cmp	r5, r11
	bne	.LBB66_8
.LBB66_9:
	cmp	r8, #0
	beq	.LBB66_11
@ %bb.10:
	ldr	r0, [r10]
	ldr	r1, [r10, #12]
	sub	r2, r1, r8
	ldr	r1, [r0]
	ldr	r5, [r1, #12]
.Ltmp717:
	mov	r1, r8
	mov	r3, #4
	blx	r5
.Ltmp718:
.LBB66_11:
	add	r0, r6, r7, lsl #2
	str	r6, [r10, #4]
	str	r4, [r10, #8]
	str	r0, [r10, #12]
	add	sp, sp, #4
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB66_12:
	ldr	r0, .LCPI66_0
.LPC66_0:
	add	r0, pc, r0
	bl	_ZSt20__throw_length_errorPKc
.LBB66_13:
.Ltmp719:
	bl	__clang_call_terminate
	.p2align	2
@ %bb.14:
.LCPI66_0:
	.long	.L.str.21-(.LPC66_0+8)
.Lfunc_end66:
	.size	_ZNSt6vectorIiNSt3pmr21polymorphic_allocatorIiEEE17_M_realloc_insertIJRKiEEEvN9__gnu_cxx17__normal_iteratorIPiS3_EEDpOT_, .Lfunc_end66-_ZNSt6vectorIiNSt3pmr21polymorphic_allocatorIiEEE17_M_realloc_insertIJRKiEEEvN9__gnu_cxx17__normal_iteratorIPiS3_EEDpOT_
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table66:
.Lexception28:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	0                               @ @TType Encoding = absptr
	.uleb128 .Lttbase15-.Lttbaseref15
.Lttbaseref15:
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end28-.Lcst_begin28
.Lcst_begin28:
	.uleb128 .Lfunc_begin28-.Lfunc_begin28  @ >> Call Site 1 <<
	.uleb128 .Ltmp717-.Lfunc_begin28        @   Call between .Lfunc_begin28 and .Ltmp717
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp717-.Lfunc_begin28        @ >> Call Site 2 <<
	.uleb128 .Ltmp718-.Ltmp717              @   Call between .Ltmp717 and .Ltmp718
	.uleb128 .Ltmp719-.Lfunc_begin28        @     jumps to .Ltmp719
	.byte	1                               @   On action: 1
	.uleb128 .Ltmp718-.Lfunc_begin28        @ >> Call Site 3 <<
	.uleb128 .Lfunc_end66-.Ltmp718          @   Call between .Ltmp718 and .Lfunc_end66
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end28:
	.byte	1                               @ >> Action Record 1 <<
                                        @   Catch TypeInfo 1
	.byte	0                               @   No further actions
	.p2align	2
                                        @ >> Catch TypeInfos <<
	.long	0                               @ TypeInfo 1
.Lttbase15:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEE10_M_replaceEjjPKcj,"axG",%progbits,_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEE10_M_replaceEjjPKcj,comdat
	.weak	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEE10_M_replaceEjjPKcj @ -- Begin function _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEE10_M_replaceEjjPKcj
	.p2align	2
	.type	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEE10_M_replaceEjjPKcj,%function
	.code	32                              @ @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEE10_M_replaceEjjPKcj
_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEE10_M_replaceEjjPKcj:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	.pad	#8
	sub	sp, sp, #8
	mov	r6, r0
	ldr	r0, [r0, #8]
	ldr	r8, [sp, #40]
	sub	r7, r2, r0
	sub	r7, r7, #-2147483647
	cmp	r7, r8
	blo	.LBB67_16
@ %bb.1:
	sub	r7, r8, r2
	mov	r4, r6
	add	r10, r7, r0
	ldr	r7, [r4, #12]!
	ldr	r5, [r4, #-8]
	cmp	r5, r4
	movweq	r7, #15
	cmp	r10, r7
	bls	.LBB67_3
@ %bb.2:
	mov	r0, r6
	str	r8, [sp]
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEE9_M_mutateEjjPKcj
	b	.LBB67_11
.LBB67_3:
	add	r4, r5, r1
	add	r1, r2, r1
	sub	r9, r0, r1
	cmp	r5, r3
	bhi	.LBB67_5
@ %bb.4:
	add	r7, r5, r0
	cmp	r7, r3
	bhs	.LBB67_15
.LBB67_5:
	cmp	r8, r2
	beq	.LBB67_7
@ %bb.6:
	cmp	r0, r1
	cmpne	r9, #0
	bne	.LBB67_12
.LBB67_7:
	cmp	r8, #0
	beq	.LBB67_11
@ %bb.8:
	cmp	r8, #1
	bne	.LBB67_10
@ %bb.9:
	ldrb	r0, [r3]
	strb	r0, [r4]
	b	.LBB67_11
.LBB67_10:
	mov	r0, r4
	mov	r1, r3
	mov	r2, r8
	bl	memcpy
.LBB67_11:
	ldr	r0, [r6, #4]
	mov	r1, #0
	str	r10, [r6, #8]
	strb	r1, [r0, r10]
	mov	r0, r6
	add	sp, sp, #8
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.LBB67_12:
	add	r1, r4, r2
	add	r0, r4, r8
	cmp	r9, #1
	bne	.LBB67_14
@ %bb.13:
	ldrb	r1, [r1]
	strb	r1, [r0]
	b	.LBB67_7
.LBB67_14:
	mov	r2, r9
	mov	r5, r3
	bl	memmove
	mov	r3, r5
	b	.LBB67_7
.LBB67_15:
	mov	r0, r6
	mov	r1, r4
	strd	r8, r9, [sp]
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEE15_M_replace_coldEPcjPKcjj
	b	.LBB67_11
.LBB67_16:
	ldr	r0, .LCPI67_0
.LPC67_0:
	add	r0, pc, r0
	bl	_ZSt20__throw_length_errorPKc
	.p2align	2
@ %bb.17:
.LCPI67_0:
	.long	.L.str.22-(.LPC67_0+8)
.Lfunc_end67:
	.size	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEE10_M_replaceEjjPKcj, .Lfunc_end67-_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEE10_M_replaceEjjPKcj
	.fnend
                                        @ -- End function
	.section	.text.unlikely._ZNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEE15_M_replace_coldEPcjPKcjj,"axG",%progbits,_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEE15_M_replace_coldEPcjPKcjj,comdat
	.weak	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEE15_M_replace_coldEPcjPKcjj @ -- Begin function _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEE15_M_replace_coldEPcjPKcjj
	.p2align	2
	.type	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEE15_M_replace_coldEPcjPKcjj,%function
	.code	32                              @ @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEE15_M_replace_coldEPcjPKcjj
_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEE15_M_replace_coldEPcjPKcjj:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, lr}
	push	{r4, r5, r6, r7, r8, lr}
	ldr	r5, [sp, #24]
	mov	r8, r3
	ldr	r6, [sp, #28]
	mov	r7, r2
	sub	r0, r5, #1
	mov	r4, r1
	cmp	r0, r2
	bhs	.LBB68_4
@ %bb.1:
	cmp	r5, #1
	bne	.LBB68_3
@ %bb.2:
	ldrb	r0, [r8]
	strb	r0, [r4]
	b	.LBB68_4
.LBB68_3:
	mov	r0, r4
	mov	r1, r8
	mov	r2, r5
	bl	memmove
.LBB68_4:
	cmp	r5, r7
	cmpne	r6, #0
	bne	.LBB68_11
.LBB68_5:
	cmp	r5, r7
	bls	.LBB68_19
@ %bb.6:
	add	r0, r4, r7
	add	r1, r8, r5
	cmp	r1, r0
	bls	.LBB68_13
@ %bb.7:
	cmp	r0, r8
	bls	.LBB68_16
@ %bb.8:
	subs	r6, r0, r8
	beq	.LBB68_23
@ %bb.9:
	cmp	r6, #1
	bne	.LBB68_22
@ %bb.10:
	ldrb	r0, [r8]
	strb	r0, [r4]
	b	.LBB68_23
.LBB68_11:
	add	r1, r4, r7
	add	r0, r4, r5
	cmp	r6, #1
	bne	.LBB68_15
@ %bb.12:
	ldrb	r1, [r1]
	strb	r1, [r0]
	b	.LBB68_5
.LBB68_13:
	cmp	r5, #1
	bne	.LBB68_20
@ %bb.14:
	ldrb	r0, [r8]
	b	.LBB68_18
.LBB68_15:
	mov	r2, r6
	bl	memmove
	b	.LBB68_5
.LBB68_16:
	sub	r0, r5, r7
	cmp	r5, #1
	add	r1, r8, r0
	bne	.LBB68_21
@ %bb.17:
	ldrb	r0, [r1]
.LBB68_18:
	strb	r0, [r4]
.LBB68_19:
	pop	{r4, r5, r6, r7, r8, pc}
.LBB68_20:
	mov	r0, r4
	mov	r1, r8
	mov	r2, r5
	pop	{r4, r5, r6, r7, r8, lr}
	b	memmove
.LBB68_21:
	mov	r0, r4
	mov	r2, r5
	b	.LBB68_26
.LBB68_22:
	mov	r0, r4
	mov	r1, r8
	mov	r2, r6
	bl	memmove
.LBB68_23:
	subs	r2, r5, r6
	beq	.LBB68_19
@ %bb.24:
	add	r1, r4, r5
	add	r0, r4, r6
	cmp	r2, #1
	bne	.LBB68_26
@ %bb.25:
	ldrb	r1, [r1]
	strb	r1, [r0]
	pop	{r4, r5, r6, r7, r8, pc}
.LBB68_26:
	pop	{r4, r5, r6, r7, r8, lr}
	b	memcpy
.Lfunc_end68:
	.size	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEE15_M_replace_coldEPcjPKcjj, .Lfunc_end68-_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEE15_M_replace_coldEPcjPKcjj
	.fnend
                                        @ -- End function
	.section	.text._ZNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEE9_M_mutateEjjPKcj,"axG",%progbits,_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEE9_M_mutateEjjPKcj,comdat
	.weak	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEE9_M_mutateEjjPKcj @ -- Begin function _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEE9_M_mutateEjjPKcj
	.p2align	2
	.type	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEE9_M_mutateEjjPKcj,%function
	.code	32                              @ @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEE9_M_mutateEjjPKcj
_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEE9_M_mutateEjjPKcj:
.Lfunc_begin29:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#4
	sub	sp, sp, #4
	mov	r7, r0
	mov	r4, r0
	ldr	r0, [r7, #12]!
	mov	r6, r1
	ldr	r1, [sp, #40]
	ldrd	r8, r9, [r7, #-8]
	sub	r1, r1, r2
	str	r3, [sp]                        @ 4-byte Spill
	cmp	r8, r7
	add	r1, r1, r9
	movweq	r0, #15
	cmn	r1, #1
	ble	.LBB69_19
@ %bb.1:
	mov	r10, r2
	cmp	r1, r0
	bls	.LBB69_3
@ %bb.2:
	lsl	r2, r0, #1
	mvn	r5, #-2147483648
	cmn	r2, #-2147483647
	lsllo	r5, r0, #1
	cmp	r1, r0, lsl #1
	movhs	r5, r1
	b	.LBB69_4
.LBB69_3:
	mov	r5, r1
.LBB69_4:
	ldr	r0, [r4]
	mov	r2, #1
	ldr	r1, [r0]
	ldr	r3, [r1, #8]
	add	r1, r5, #1
	blx	r3
	ldr	r3, [sp, #40]
	mov	r11, r0
	cmp	r6, #0
	beq	.LBB69_8
@ %bb.5:
	ldr	r1, [r4, #4]
	cmp	r6, #1
	bne	.LBB69_7
@ %bb.6:
	ldrb	r0, [r1]
	strb	r0, [r11]
	b	.LBB69_8
.LBB69_7:
	mov	r0, r11
	mov	r2, r6
	bl	memcpy
	ldr	r3, [sp, #40]
.LBB69_8:
	ldr	r1, [sp]                        @ 4-byte Reload
	add	r8, r10, r6
	cmp	r1, #0
	cmpne	r3, #0
	bne	.LBB69_13
.LBB69_9:
	subs	r2, r9, r8
	cmpne	r2, #0
	bne	.LBB69_15
.LBB69_10:
	ldr	r1, [r4, #4]
	cmp	r1, r7
	beq	.LBB69_12
@ %bb.11:
	ldr	r0, [r4]
	ldr	r2, [r4, #12]
	ldr	r3, [r0]
	ldr	r7, [r3, #12]
.Ltmp720:
	add	r2, r2, #1
	mov	r3, #1
	blx	r7
.Ltmp721:
.LBB69_12:
	str	r5, [r4, #12]
	str	r11, [r4, #4]
	add	sp, sp, #4
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB69_13:
	add	r0, r11, r6
	cmp	r3, #1
	bne	.LBB69_17
@ %bb.14:
	ldrb	r1, [r1]
	strb	r1, [r0]
	b	.LBB69_9
.LBB69_15:
	ldr	r1, [r4, #4]
	add	r0, r11, r6
	add	r0, r0, r3
	cmp	r2, #1
	add	r1, r1, r6
	add	r1, r1, r10
	bne	.LBB69_18
@ %bb.16:
	ldrb	r1, [r1]
	strb	r1, [r0]
	b	.LBB69_10
.LBB69_17:
	mov	r2, r3
	bl	memcpy
	ldr	r3, [sp, #40]
	b	.LBB69_9
.LBB69_18:
	bl	memcpy
	b	.LBB69_10
.LBB69_19:
	ldr	r0, .LCPI69_0
.LPC69_0:
	add	r0, pc, r0
	bl	_ZSt20__throw_length_errorPKc
.LBB69_20:
.Ltmp722:
	bl	__clang_call_terminate
	.p2align	2
@ %bb.21:
.LCPI69_0:
	.long	.L.str.19-(.LPC69_0+8)
.Lfunc_end69:
	.size	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEE9_M_mutateEjjPKcj, .Lfunc_end69-_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEE9_M_mutateEjjPKcj
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table69:
.Lexception29:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	0                               @ @TType Encoding = absptr
	.uleb128 .Lttbase16-.Lttbaseref16
.Lttbaseref16:
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end29-.Lcst_begin29
.Lcst_begin29:
	.uleb128 .Lfunc_begin29-.Lfunc_begin29  @ >> Call Site 1 <<
	.uleb128 .Ltmp720-.Lfunc_begin29        @   Call between .Lfunc_begin29 and .Ltmp720
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp720-.Lfunc_begin29        @ >> Call Site 2 <<
	.uleb128 .Ltmp721-.Ltmp720              @   Call between .Ltmp720 and .Ltmp721
	.uleb128 .Ltmp722-.Lfunc_begin29        @     jumps to .Ltmp722
	.byte	1                               @   On action: 1
	.uleb128 .Ltmp721-.Lfunc_begin29        @ >> Call Site 3 <<
	.uleb128 .Lfunc_end69-.Ltmp721          @   Call between .Ltmp721 and .Lfunc_end69
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end29:
	.byte	1                               @ >> Action Record 1 <<
                                        @   Catch TypeInfo 1
	.byte	0                               @   No further actions
	.p2align	2
                                        @ >> Catch TypeInfos <<
	.long	0                               @ TypeInfo 1
.Lttbase16:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE8_M_eraseEPSt13_Rb_tree_nodeISA_E,"axG",%progbits,_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE8_M_eraseEPSt13_Rb_tree_nodeISA_E,comdat
	.weak	_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE8_M_eraseEPSt13_Rb_tree_nodeISA_E @ -- Begin function _ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE8_M_eraseEPSt13_Rb_tree_nodeISA_E
	.p2align	2
	.type	_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE8_M_eraseEPSt13_Rb_tree_nodeISA_E,%function
	.code	32                              @ @_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE8_M_eraseEPSt13_Rb_tree_nodeISA_E
_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE8_M_eraseEPSt13_Rb_tree_nodeISA_E:
.Lfunc_begin30:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r11, lr}
	push	{r4, r5, r6, r7, r11, lr}
	mov	r5, r1
	mov	r7, r0
	b	.LBB70_2
.LBB70_1:                               @   in Loop: Header=BB70_2 Depth=1
	ldr	r0, [r7]
	ldr	r1, [r0]
	ldr	r4, [r1, #12]
.Ltmp726:
	mov	r1, r5
	mov	r2, #48
	mov	r3, #4
	blx	r4
.Ltmp727:
	mov	r5, r6
.LBB70_2:                               @ =>This Inner Loop Header: Depth=1
	cmp	r5, #0
	beq	.LBB70_5
@ %bb.3:                                @   in Loop: Header=BB70_2 Depth=1
	ldr	r1, [r5, #12]
	mov	r0, r7
	bl	_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE8_M_eraseEPSt13_Rb_tree_nodeISA_E
	ldr	r6, [r5, #8]
	add	r0, r5, #32
	ldr	r1, [r5, #24]
	cmp	r1, r0
	beq	.LBB70_1
@ %bb.4:                                @   in Loop: Header=BB70_2 Depth=1
	ldr	r0, [r5, #20]
	ldr	r2, [r5, #32]
	ldr	r3, [r0]
	ldr	r4, [r3, #12]
.Ltmp723:
	add	r2, r2, #1
	mov	r3, #1
	blx	r4
.Ltmp724:
	b	.LBB70_1
.LBB70_5:
	pop	{r4, r5, r6, r7, r11, pc}
.LBB70_6:
.Ltmp725:
	bl	__clang_call_terminate
.LBB70_7:
.Ltmp728:
	bl	__clang_call_terminate
.Lfunc_end70:
	.size	_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE8_M_eraseEPSt13_Rb_tree_nodeISA_E, .Lfunc_end70-_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE8_M_eraseEPSt13_Rb_tree_nodeISA_E
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table70:
.Lexception30:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	0                               @ @TType Encoding = absptr
	.uleb128 .Lttbase17-.Lttbaseref17
.Lttbaseref17:
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end30-.Lcst_begin30
.Lcst_begin30:
	.uleb128 .Ltmp726-.Lfunc_begin30        @ >> Call Site 1 <<
	.uleb128 .Ltmp727-.Ltmp726              @   Call between .Ltmp726 and .Ltmp727
	.uleb128 .Ltmp728-.Lfunc_begin30        @     jumps to .Ltmp728
	.byte	1                               @   On action: 1
	.uleb128 .Ltmp727-.Lfunc_begin30        @ >> Call Site 2 <<
	.uleb128 .Ltmp723-.Ltmp727              @   Call between .Ltmp727 and .Ltmp723
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp723-.Lfunc_begin30        @ >> Call Site 3 <<
	.uleb128 .Ltmp724-.Ltmp723              @   Call between .Ltmp723 and .Ltmp724
	.uleb128 .Ltmp725-.Lfunc_begin30        @     jumps to .Ltmp725
	.byte	1                               @   On action: 1
.Lcst_end30:
	.byte	1                               @ >> Action Record 1 <<
                                        @   Catch TypeInfo 1
	.byte	0                               @   No further actions
	.p2align	2
                                        @ >> Catch TypeInfos <<
	.long	0                               @ TypeInfo 1
.Lttbase17:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZNSt12system_errorC2ESt10error_codePKc,"axG",%progbits,_ZNSt12system_errorC2ESt10error_codePKc,comdat
	.weak	_ZNSt12system_errorC2ESt10error_codePKc @ -- Begin function _ZNSt12system_errorC2ESt10error_codePKc
	.p2align	2
	.type	_ZNSt12system_errorC2ESt10error_codePKc,%function
	.code	32                              @ @_ZNSt12system_errorC2ESt10error_codePKc
_ZNSt12system_errorC2ESt10error_codePKc:
.Lfunc_begin31:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#84
	sub	sp, sp, #84
	mov	r8, r0
	ldr	r0, [r2]
	mov	r7, r3
	add	r5, sp, #8
	mov	r10, r1
	mov	r11, r2
	ldr	r3, [r0, #16]
	mov	r1, r2
	mov	r0, r5
	mov	r2, r10
	blx	r3
.Ltmp729:
	mov	r0, #2
	mov	r1, #0
	str	r0, [sp]
	mov	r0, r5
	ldr	r3, .LCPI71_0
	mov	r2, #0
.LPC71_0:
	add	r3, pc, r3
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEjjPKcj
.Ltmp730:
@ %bb.1:
	add	r1, sp, #32
	mov	r4, r0
	add	r3, r1, #8
	str	r3, [sp, #32]
	ldr	r1, [r4], #8
	str	r3, [sp, #4]                    @ 4-byte Spill
	cmp	r1, r4
	beq	.LBB71_3
@ %bb.2:
	ldr	r2, [r0, #8]
	str	r2, [sp, #40]
	ldr	r6, [r0, #4]
	str	r1, [sp, #32]
	b	.LBB71_4
.LBB71_3:
	ldr	r6, [r0, #4]
	mov	r9, r10
	mov	r10, r0
	mov	r0, r3
	add	r2, r6, #1
	bl	memcpy
	mov	r0, r10
	mov	r10, r9
.LBB71_4:
	mov	r1, #0
	str	r6, [sp, #36]
	strb	r1, [r0, #8]
	str	r4, [r0]
	str	r1, [r0, #4]
	mov	r0, r7
	bl	strlen
.Ltmp732:
	str	r0, [sp]
	add	r0, sp, #32
	mov	r1, #0
	mov	r2, #0
	mov	r3, r7
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEjjPKcj
.Ltmp733:
@ %bb.5:
	add	r1, sp, #56
	mov	r4, r0
	add	r7, r1, #8
	str	r7, [sp, #56]
	ldr	r1, [r4], #8
	cmp	r1, r4
	beq	.LBB71_7
@ %bb.6:
	ldr	r2, [r0, #8]
	str	r2, [sp, #64]
	ldr	r6, [r0, #4]
	str	r1, [sp, #56]
	b	.LBB71_8
.LBB71_7:
	ldr	r6, [r0, #4]
	mov	r9, r10
	mov	r10, r0
	mov	r0, r7
	add	r2, r6, #1
	bl	memcpy
	mov	r0, r10
	mov	r10, r9
.LBB71_8:
	mov	r1, #0
	str	r6, [sp, #60]
	strb	r1, [r0, #8]
	str	r4, [r0]
	str	r1, [r0, #4]
.Ltmp735:
	add	r1, sp, #56
	mov	r0, r8
	bl	_ZNSt13runtime_errorC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
.Ltmp736:
@ %bb.9:
	ldr	r0, [sp, #56]
	cmp	r0, r7
	beq	.LBB71_11
@ %bb.10:
	bl	_ZdlPv
.LBB71_11:
	ldr	r0, [sp, #32]
	ldr	r1, [sp, #4]                    @ 4-byte Reload
	cmp	r0, r1
	beq	.LBB71_13
@ %bb.12:
	bl	_ZdlPv
.LBB71_13:
	ldr	r0, [sp, #8]
	add	r1, r5, #8
	cmp	r0, r1
	beq	.LBB71_15
@ %bb.14:
	bl	_ZdlPv
.LBB71_15:
	strd	r10, r11, [r8, #8]
	ldr	r0, .LCPI71_1
.LPC71_1:
	ldr	r0, [pc, r0]
	add	r0, r0, #8
	str	r0, [r8]
	mov	r0, r8
	add	sp, sp, #84
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB71_16:
.Ltmp737:
	ldr	r0, [sp, #56]
	cmp	r0, r7
	beq	.LBB71_19
@ %bb.17:
	bl	_ZdlPv
	b	.LBB71_19
.LBB71_18:
.Ltmp734:
.LBB71_19:
	ldr	r0, [sp, #32]
	ldr	r1, [sp, #4]                    @ 4-byte Reload
	cmp	r0, r1
	beq	.LBB71_22
@ %bb.20:
	bl	_ZdlPv
	b	.LBB71_22
.LBB71_21:
.Ltmp731:
.LBB71_22:
	ldr	r0, [sp, #8]
	add	r1, r5, #8
	cmp	r0, r1
	beq	.LBB71_24
@ %bb.23:
	bl	_ZdlPv
.LBB71_24:
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.25:
.LCPI71_0:
	.long	.L.str.23-(.LPC71_0+8)
.LCPI71_1:
.Ltmp968:
	.long	_ZTVSt12system_error(GOT_PREL)-((.LPC71_1+8)-.Ltmp968)
.Lfunc_end71:
	.size	_ZNSt12system_errorC2ESt10error_codePKc, .Lfunc_end71-_ZNSt12system_errorC2ESt10error_codePKc
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table71:
.Lexception31:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	255                             @ @TType Encoding = omit
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end31-.Lcst_begin31
.Lcst_begin31:
	.uleb128 .Lfunc_begin31-.Lfunc_begin31  @ >> Call Site 1 <<
	.uleb128 .Ltmp729-.Lfunc_begin31        @   Call between .Lfunc_begin31 and .Ltmp729
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp729-.Lfunc_begin31        @ >> Call Site 2 <<
	.uleb128 .Ltmp730-.Ltmp729              @   Call between .Ltmp729 and .Ltmp730
	.uleb128 .Ltmp731-.Lfunc_begin31        @     jumps to .Ltmp731
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp730-.Lfunc_begin31        @ >> Call Site 3 <<
	.uleb128 .Ltmp732-.Ltmp730              @   Call between .Ltmp730 and .Ltmp732
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp732-.Lfunc_begin31        @ >> Call Site 4 <<
	.uleb128 .Ltmp733-.Ltmp732              @   Call between .Ltmp732 and .Ltmp733
	.uleb128 .Ltmp734-.Lfunc_begin31        @     jumps to .Ltmp734
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp733-.Lfunc_begin31        @ >> Call Site 5 <<
	.uleb128 .Ltmp735-.Ltmp733              @   Call between .Ltmp733 and .Ltmp735
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp735-.Lfunc_begin31        @ >> Call Site 6 <<
	.uleb128 .Ltmp736-.Ltmp735              @   Call between .Ltmp735 and .Ltmp736
	.uleb128 .Ltmp737-.Lfunc_begin31        @     jumps to .Ltmp737
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp736-.Lfunc_begin31        @ >> Call Site 7 <<
	.uleb128 .Lfunc_end71-.Ltmp736          @   Call between .Ltmp736 and .Lfunc_end71
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end31:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEjjPKcj,"axG",%progbits,_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEjjPKcj,comdat
	.weak	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEjjPKcj @ -- Begin function _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEjjPKcj
	.p2align	2
	.type	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEjjPKcj,%function
	.code	32                              @ @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEjjPKcj
_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEjjPKcj:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	.pad	#8
	sub	sp, sp, #8
	mov	r6, r0
	ldr	r0, [r0, #4]
	ldr	r8, [sp, #40]
	sub	r7, r2, r0
	sub	r7, r7, #-2147483647
	cmp	r7, r8
	blo	.LBB72_16
@ %bb.1:
	sub	r7, r8, r2
	ldr	r5, [r6]
	mov	r4, r6
	add	r10, r7, r0
	ldr	r7, [r4, #8]!
	cmp	r5, r4
	movweq	r7, #15
	cmp	r10, r7
	bls	.LBB72_3
@ %bb.2:
	mov	r0, r6
	str	r8, [sp]
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEjjPKcj
	b	.LBB72_11
.LBB72_3:
	add	r4, r5, r1
	add	r1, r2, r1
	sub	r9, r0, r1
	cmp	r5, r3
	bhi	.LBB72_5
@ %bb.4:
	add	r7, r5, r0
	cmp	r7, r3
	bhs	.LBB72_15
.LBB72_5:
	cmp	r8, r2
	beq	.LBB72_7
@ %bb.6:
	cmp	r0, r1
	cmpne	r9, #0
	bne	.LBB72_12
.LBB72_7:
	cmp	r8, #0
	beq	.LBB72_11
@ %bb.8:
	cmp	r8, #1
	bne	.LBB72_10
@ %bb.9:
	ldrb	r0, [r3]
	strb	r0, [r4]
	b	.LBB72_11
.LBB72_10:
	mov	r0, r4
	mov	r1, r3
	mov	r2, r8
	bl	memcpy
.LBB72_11:
	ldr	r0, [r6]
	mov	r1, #0
	str	r10, [r6, #4]
	strb	r1, [r0, r10]
	mov	r0, r6
	add	sp, sp, #8
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.LBB72_12:
	add	r1, r4, r2
	add	r0, r4, r8
	cmp	r9, #1
	bne	.LBB72_14
@ %bb.13:
	ldrb	r1, [r1]
	strb	r1, [r0]
	b	.LBB72_7
.LBB72_14:
	mov	r2, r9
	mov	r5, r3
	bl	memmove
	mov	r3, r5
	b	.LBB72_7
.LBB72_15:
	mov	r0, r6
	mov	r1, r4
	strd	r8, r9, [sp]
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE15_M_replace_coldEPcjPKcjj
	b	.LBB72_11
.LBB72_16:
	ldr	r0, .LCPI72_0
.LPC72_0:
	add	r0, pc, r0
	bl	_ZSt20__throw_length_errorPKc
	.p2align	2
@ %bb.17:
.LCPI72_0:
	.long	.L.str.22-(.LPC72_0+8)
.Lfunc_end72:
	.size	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEjjPKcj, .Lfunc_end72-_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEjjPKcj
	.fnend
                                        @ -- End function
	.section	.text._ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEjjPKcj,"axG",%progbits,_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEjjPKcj,comdat
	.weak	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEjjPKcj @ -- Begin function _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEjjPKcj
	.p2align	2
	.type	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEjjPKcj,%function
	.code	32                              @ @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEjjPKcj
_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEjjPKcj:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#12
	sub	sp, sp, #12
	mov	r5, r1
	ldr	r1, [sp, #48]
	str	r3, [sp, #8]                    @ 4-byte Spill
	mov	r4, r0
	ldr	r10, [r0]
	mov	r6, r0
	ldr	r3, [r0, #4]
	sub	r1, r1, r2
	ldr	r0, [r4, #8]!
	cmp	r10, r4
	add	r1, r1, r3
	movweq	r0, #15
	cmn	r1, #1
	ble	.LBB73_21
@ %bb.1:
	mov	r11, r2
	cmp	r1, r0
	bls	.LBB73_3
@ %bb.2:
	lsl	r2, r0, #1
	mvn	r8, #-2147483648
	cmn	r2, #-2147483647
	lsllo	r8, r0, #1
	cmp	r1, r0, lsl #1
	movhs	r8, r1
	b	.LBB73_4
.LBB73_3:
	mov	r8, r1
.LBB73_4:
	add	r0, r8, #1
	cmn	r0, #1
	ble	.LBB73_20
@ %bb.5:
	str	r3, [sp, #4]                    @ 4-byte Spill
	bl	_Znwj
	ldr	r3, [sp, #48]
	mov	r7, r0
	cmp	r5, #0
	beq	.LBB73_9
@ %bb.6:
	cmp	r5, #1
	bne	.LBB73_8
@ %bb.7:
	ldrb	r0, [r10]
	strb	r0, [r7]
	b	.LBB73_9
.LBB73_8:
	mov	r0, r7
	mov	r1, r10
	mov	r2, r5
	bl	memcpy
	ldr	r3, [sp, #48]
.LBB73_9:
	ldr	r0, [sp, #8]                    @ 4-byte Reload
	add	r9, r11, r5
	cmp	r0, #0
	cmpne	r3, #0
	bne	.LBB73_14
.LBB73_10:
	ldr	r0, [sp, #4]                    @ 4-byte Reload
	subs	r2, r0, r9
	cmpne	r2, #0
	bne	.LBB73_16
.LBB73_11:
	cmp	r10, r4
	beq	.LBB73_13
@ %bb.12:
	mov	r0, r10
	bl	_ZdlPv
.LBB73_13:
	str	r8, [r6, #8]
	str	r7, [r6]
	add	sp, sp, #12
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB73_14:
	add	r0, r7, r5
	cmp	r3, #1
	bne	.LBB73_18
@ %bb.15:
	ldr	r1, [sp, #8]                    @ 4-byte Reload
	ldrb	r1, [r1]
	strb	r1, [r0]
	b	.LBB73_10
.LBB73_16:
	add	r0, r10, r5
	cmp	r2, #1
	add	r1, r0, r11
	add	r0, r7, r5
	add	r0, r0, r3
	bne	.LBB73_19
@ %bb.17:
	ldrb	r1, [r1]
	strb	r1, [r0]
	b	.LBB73_11
.LBB73_18:
	ldr	r1, [sp, #8]                    @ 4-byte Reload
	mov	r2, r3
	bl	memcpy
	ldr	r3, [sp, #48]
	b	.LBB73_10
.LBB73_19:
	bl	memcpy
	b	.LBB73_11
.LBB73_20:
	bl	_ZSt17__throw_bad_allocv
.LBB73_21:
	ldr	r0, .LCPI73_0
.LPC73_0:
	add	r0, pc, r0
	bl	_ZSt20__throw_length_errorPKc
	.p2align	2
@ %bb.22:
.LCPI73_0:
	.long	.L.str.19-(.LPC73_0+8)
.Lfunc_end73:
	.size	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEjjPKcj, .Lfunc_end73-_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEjjPKcj
	.fnend
                                        @ -- End function
	.section	.text._ZNSt18bad_variant_accessD0Ev,"axG",%progbits,_ZNSt18bad_variant_accessD0Ev,comdat
	.weak	_ZNSt18bad_variant_accessD0Ev   @ -- Begin function _ZNSt18bad_variant_accessD0Ev
	.p2align	2
	.type	_ZNSt18bad_variant_accessD0Ev,%function
	.code	32                              @ @_ZNSt18bad_variant_accessD0Ev
_ZNSt18bad_variant_accessD0Ev:
	.fnstart
@ %bb.0:
	.save	{r11, lr}
	push	{r11, lr}
	bl	_ZNSt9exceptionD2Ev
	pop	{r11, lr}
	b	_ZdlPv
.Lfunc_end74:
	.size	_ZNSt18bad_variant_accessD0Ev, .Lfunc_end74-_ZNSt18bad_variant_accessD0Ev
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text._ZNKSt18bad_variant_access4whatEv,"axG",%progbits,_ZNKSt18bad_variant_access4whatEv,comdat
	.weak	_ZNKSt18bad_variant_access4whatEv @ -- Begin function _ZNKSt18bad_variant_access4whatEv
	.p2align	2
	.type	_ZNKSt18bad_variant_access4whatEv,%function
	.code	32                              @ @_ZNKSt18bad_variant_access4whatEv
_ZNKSt18bad_variant_access4whatEv:
	.fnstart
@ %bb.0:
	ldr	r0, [r0, #4]
	bx	lr
.Lfunc_end75:
	.size	_ZNKSt18bad_variant_access4whatEv, .Lfunc_end75-_ZNKSt18bad_variant_access4whatEv
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text._ZSt27__throw_bad_optional_accessv,"axG",%progbits,_ZSt27__throw_bad_optional_accessv,comdat
	.weak	_ZSt27__throw_bad_optional_accessv @ -- Begin function _ZSt27__throw_bad_optional_accessv
	.p2align	2
	.type	_ZSt27__throw_bad_optional_accessv,%function
	.code	32                              @ @_ZSt27__throw_bad_optional_accessv
_ZSt27__throw_bad_optional_accessv:
	.fnstart
@ %bb.0:
	.save	{r11, lr}
	push	{r11, lr}
	mov	r0, #4
	bl	__cxa_allocate_exception
	ldr	r1, .LCPI76_0
.LPC76_0:
	add	r1, pc, r1
	add	r1, r1, #8
	str	r1, [r0]
	ldr	r1, .LCPI76_1
	ldr	r2, .LCPI76_2
.LPC76_1:
	add	r1, pc, r1
.LPC76_2:
	ldr	r2, [pc, r2]
	bl	__cxa_throw
	.p2align	2
@ %bb.1:
.LCPI76_0:
	.long	_ZTVSt19bad_optional_access-(.LPC76_0+8)
.LCPI76_1:
	.long	_ZTISt19bad_optional_access-(.LPC76_1+8)
.LCPI76_2:
.Ltmp969:
	.long	_ZNSt9exceptionD2Ev(GOT_PREL)-((.LPC76_2+8)-.Ltmp969)
.Lfunc_end76:
	.size	_ZSt27__throw_bad_optional_accessv, .Lfunc_end76-_ZSt27__throw_bad_optional_accessv
	.fnend
                                        @ -- End function
	.section	.text._ZNSt19bad_optional_accessD0Ev,"axG",%progbits,_ZNSt19bad_optional_accessD0Ev,comdat
	.weak	_ZNSt19bad_optional_accessD0Ev  @ -- Begin function _ZNSt19bad_optional_accessD0Ev
	.p2align	2
	.type	_ZNSt19bad_optional_accessD0Ev,%function
	.code	32                              @ @_ZNSt19bad_optional_accessD0Ev
_ZNSt19bad_optional_accessD0Ev:
	.fnstart
@ %bb.0:
	.save	{r11, lr}
	push	{r11, lr}
	bl	_ZNSt9exceptionD2Ev
	pop	{r11, lr}
	b	_ZdlPv
.Lfunc_end77:
	.size	_ZNSt19bad_optional_accessD0Ev, .Lfunc_end77-_ZNSt19bad_optional_accessD0Ev
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text._ZNKSt19bad_optional_access4whatEv,"axG",%progbits,_ZNKSt19bad_optional_access4whatEv,comdat
	.weak	_ZNKSt19bad_optional_access4whatEv @ -- Begin function _ZNKSt19bad_optional_access4whatEv
	.p2align	2
	.type	_ZNKSt19bad_optional_access4whatEv,%function
	.code	32                              @ @_ZNKSt19bad_optional_access4whatEv
_ZNKSt19bad_optional_access4whatEv:
	.fnstart
@ %bb.0:
	ldr	r0, .LCPI78_0
.LPC78_0:
	add	r0, pc, r0
	bx	lr
	.p2align	2
@ %bb.1:
.LCPI78_0:
	.long	.L.str.28-(.LPC78_0+8)
.Lfunc_end78:
	.size	_ZNKSt19bad_optional_access4whatEv, .Lfunc_end78-_ZNKSt19bad_optional_access4whatEv
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text._ZN9__gnu_cxx12__to_xstringINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEcEET_PFiPT0_jPKS8_St9__va_listEjSB_z,"axG",%progbits,_ZN9__gnu_cxx12__to_xstringINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEcEET_PFiPT0_jPKS8_St9__va_listEjSB_z,comdat
	.weak	_ZN9__gnu_cxx12__to_xstringINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEcEET_PFiPT0_jPKS8_St9__va_listEjSB_z @ -- Begin function _ZN9__gnu_cxx12__to_xstringINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEcEET_PFiPT0_jPKS8_St9__va_listEjSB_z
	.p2align	2
	.type	_ZN9__gnu_cxx12__to_xstringINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEcEET_PFiPT0_jPKS8_St9__va_listEjSB_z,%function
	.code	32                              @ @_ZN9__gnu_cxx12__to_xstringINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEcEET_PFiPT0_jPKS8_St9__va_listEjSB_z
_ZN9__gnu_cxx12__to_xstringINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEcEET_PFiPT0_jPKS8_St9__va_listEjSB_z:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r11, lr}
	.setfp	r11, sp, #24
	add	r11, sp, #24
	.pad	#8
	sub	sp, sp, #8
	mov	r4, r0
	add	r0, r2, #7
	bic	r0, r0, #7
	mov	r6, r1
	sub	r7, sp, r0
	mov	r5, r3
	mov	sp, r7
	add	r3, r11, #8
	mov	r1, r2
	mov	r0, r7
	mov	r2, r5
	str	r3, [r11, #-32]
	blx	r6
	add	r8, r4, #8
	mov	r9, #0
	mov	r6, r0
	cmp	r0, #16
	strd	r8, r9, [r4]
	blo	.LBB79_4
@ %bb.1:
	cmn	r6, #1
	ble	.LBB79_10
@ %bb.2:
	add	r0, r6, #1
	cmn	r0, #1
	ble	.LBB79_9
@ %bb.3:
	bl	_Znwj
	mov	r8, r0
	str	r6, [r4, #8]
	str	r0, [r4]
.LBB79_4:
	cmp	r6, #0
	beq	.LBB79_8
@ %bb.5:
	cmp	r6, #1
	bne	.LBB79_7
@ %bb.6:
	ldrb	r0, [r7]
	strb	r0, [r8]
	b	.LBB79_8
.LBB79_7:
	mov	r0, r8
	mov	r1, r7
	mov	r2, r6
	bl	memcpy
.LBB79_8:
	mov	r0, #0
	str	r6, [r4, #4]
	strb	r0, [r8, r6]
	sub	sp, r11, #24
	pop	{r4, r5, r6, r7, r8, r9, r11, pc}
.LBB79_9:
	bl	_ZSt17__throw_bad_allocv
.LBB79_10:
	ldr	r0, .LCPI79_0
.LPC79_0:
	add	r0, pc, r0
	bl	_ZSt20__throw_length_errorPKc
	.p2align	2
@ %bb.11:
.LCPI79_0:
	.long	.L.str.19-(.LPC79_0+8)
.Lfunc_end79:
	.size	_ZN9__gnu_cxx12__to_xstringINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEcEET_PFiPT0_jPKS8_St9__va_listEjSB_z, .Lfunc_end79-_ZN9__gnu_cxx12__to_xstringINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEcEET_PFiPT0_jPKS8_St9__va_listEjSB_z
	.fnend
                                        @ -- End function
	.section	.text._ZN9__gnu_cxx12__to_xstringINSt7__cxx1112basic_stringIwSt11char_traitsIwESaIwEEEwEET_PFiPT0_jPKS8_St9__va_listEjSB_z,"axG",%progbits,_ZN9__gnu_cxx12__to_xstringINSt7__cxx1112basic_stringIwSt11char_traitsIwESaIwEEEwEET_PFiPT0_jPKS8_St9__va_listEjSB_z,comdat
	.weak	_ZN9__gnu_cxx12__to_xstringINSt7__cxx1112basic_stringIwSt11char_traitsIwESaIwEEEwEET_PFiPT0_jPKS8_St9__va_listEjSB_z @ -- Begin function _ZN9__gnu_cxx12__to_xstringINSt7__cxx1112basic_stringIwSt11char_traitsIwESaIwEEEwEET_PFiPT0_jPKS8_St9__va_listEjSB_z
	.p2align	2
	.type	_ZN9__gnu_cxx12__to_xstringINSt7__cxx1112basic_stringIwSt11char_traitsIwESaIwEEEwEET_PFiPT0_jPKS8_St9__va_listEjSB_z,%function
	.code	32                              @ @_ZN9__gnu_cxx12__to_xstringINSt7__cxx1112basic_stringIwSt11char_traitsIwESaIwEEEwEET_PFiPT0_jPKS8_St9__va_listEjSB_z
_ZN9__gnu_cxx12__to_xstringINSt7__cxx1112basic_stringIwSt11char_traitsIwESaIwEEEwEET_PFiPT0_jPKS8_St9__va_listEjSB_z:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r11, lr}
	.setfp	r11, sp, #24
	add	r11, sp, #24
	.pad	#8
	sub	sp, sp, #8
	mov	r4, r0
	mov	r0, #7
	add	r0, r0, r2, lsl #2
	mov	r5, r1
	bic	r0, r0, #7
	mov	r6, r3
	sub	r7, sp, r0
	mov	sp, r7
	add	r3, r11, #8
	mov	r1, r2
	mov	r0, r7
	mov	r2, r6
	str	r3, [r11, #-28]
	blx	r5
	mov	r5, r0
	add	r0, r4, #8
	mov	r1, #0
	cmp	r5, #4
	strd	r0, r1, [r4]
	blo	.LBB80_4
@ %bb.1:
	cmp	r5, #536870912
	bhs	.LBB80_10
@ %bb.2:
	cmn	r5, #-536870911
	beq	.LBB80_9
@ %bb.3:
	lsl	r0, r5, #2
	add	r0, r0, #4
	bl	_Znwj
	str	r5, [r4, #8]
	str	r0, [r4]
.LBB80_4:
	cmp	r5, #0
	beq	.LBB80_8
@ %bb.5:
	cmp	r5, #1
	bne	.LBB80_7
@ %bb.6:
	ldr	r1, [r7]
	str	r1, [r0]
	b	.LBB80_8
.LBB80_7:
	mov	r1, r7
	mov	r2, r5
	bl	wmemcpy
	ldr	r0, [r4]
.LBB80_8:
	mov	r1, #0
	str	r5, [r4, #4]
	str	r1, [r0, r5, lsl #2]
	sub	sp, r11, #24
	pop	{r4, r5, r6, r7, r8, r9, r11, pc}
.LBB80_9:
	bl	_ZSt17__throw_bad_allocv
.LBB80_10:
	ldr	r0, .LCPI80_0
.LPC80_0:
	add	r0, pc, r0
	bl	_ZSt20__throw_length_errorPKc
	.p2align	2
@ %bb.11:
.LCPI80_0:
	.long	.L.str.19-(.LPC80_0+8)
.Lfunc_end80:
	.size	_ZN9__gnu_cxx12__to_xstringINSt7__cxx1112basic_stringIwSt11char_traitsIwESaIwEEEwEET_PFiPT0_jPKS8_St9__va_listEjSB_z, .Lfunc_end80-_ZN9__gnu_cxx12__to_xstringINSt7__cxx1112basic_stringIwSt11char_traitsIwESaIwEEEwEET_PFiPT0_jPKS8_St9__va_listEjSB_z
	.fnend
                                        @ -- End function
	.section	.text._ZNSt10stop_token13_Stop_state_t15_M_request_stopEv,"axG",%progbits,_ZNSt10stop_token13_Stop_state_t15_M_request_stopEv,comdat
	.weak	_ZNSt10stop_token13_Stop_state_t15_M_request_stopEv @ -- Begin function _ZNSt10stop_token13_Stop_state_t15_M_request_stopEv
	.p2align	2
	.type	_ZNSt10stop_token13_Stop_state_t15_M_request_stopEv,%function
	.code	32                              @ @_ZNSt10stop_token13_Stop_state_t15_M_request_stopEv
_ZNSt10stop_token13_Stop_state_t15_M_request_stopEv:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	.pad	#8
	sub	sp, sp, #8
	ldr	r1, [r0, #4]
	mov	r4, r0
	mov	r0, #0
	dmb	ish
	tst	r1, #1
	bne	.LBB81_32
@ %bb.1:
	add	r6, r4, #4
	b	.LBB81_4
.LBB81_2:                               @   in Loop: Header=BB81_4 Depth=1
	bl	sched_yield
	ldr	r0, [r6]
	dmb	ish
.LBB81_3:                               @   in Loop: Header=BB81_4 Depth=1
	tst	r0, #1
	mov	r1, r0
	bne	.LBB81_33
.LBB81_4:                               @ =>This Inner Loop Header: Depth=1
	tst	r1, #2
	bne	.LBB81_2
@ %bb.5:                                @   in Loop: Header=BB81_4 Depth=1
	ldrex	r0, [r6]
	cmp	r0, r1
	bne	.LBB81_7
@ %bb.6:                                @   in Loop: Header=BB81_4 Depth=1
	orr	r1, r1, #3
	dmb	ish
	strex	r2, r1, [r6]
	mov	r1, #0
	cmp	r2, #0
	mvneq	r1, #0
	b	.LBB81_8
.LBB81_7:                               @   in Loop: Header=BB81_4 Depth=1
	mov	r1, #0
	clrex
.LBB81_8:                               @   in Loop: Header=BB81_4 Depth=1
	tst	r1, #1
	dmb	ish
	beq	.LBB81_3
@ %bb.9:
	bl	pthread_self
	ldr	r5, [r4, #8]
	str	r0, [r4, #12]
	cmp	r5, #0
	beq	.LBB81_29
@ %bb.10:
	ldr	r9, .LCPI81_0
	add	r8, sp, #7
	mov	r10, #0
.LPC81_0:
	ldr	r9, [pc, r9]
.LBB81_11:                              @ =>This Loop Header: Depth=1
                                        @     Child Loop BB81_12 Depth 2
                                        @     Child Loop BB81_16 Depth 2
                                        @     Child Loop BB81_21 Depth 2
                                        @       Child Loop BB81_22 Depth 3
	ldr	r7, [r5, #8]
	str	r7, [r4, #8]
	cmp	r7, #0
	strne	r10, [r7, #4]
	dmb	ish
.LBB81_12:                              @   Parent Loop BB81_11 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	ldrex	r0, [r6]
	sub	r0, r0, #2
	strex	r1, r0, [r6]
	cmp	r1, #0
	bne	.LBB81_12
@ %bb.13:                               @   in Loop: Header=BB81_11 Depth=1
	ldr	r1, [r5]
	mov	r0, r5
	str	r8, [r5, #12]
	strb	r10, [sp, #7]
	blx	r1
	ldrb	r0, [sp, #7]
	cmp	r0, #0
	bne	.LBB81_18
@ %bb.14:                               @   in Loop: Header=BB81_11 Depth=1
	ldrb	r0, [r9]
	str	r10, [r5, #12]
	cmp	r0, #0
	bne	.LBB81_18
@ %bb.15:                               @   in Loop: Header=BB81_11 Depth=1
	add	r1, r5, #16
	dmb	ish
.LBB81_16:                              @   Parent Loop BB81_11 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	ldrex	r0, [r1]
	add	r2, r0, #1
	strex	r3, r2, [r1]
	cmp	r3, #0
	bne	.LBB81_16
@ %bb.17:                               @   in Loop: Header=BB81_11 Depth=1
	cmp	r0, #0
	ble	.LBB81_19
.LBB81_18:                              @   in Loop: Header=BB81_11 Depth=1
	cmp	r7, #0
	bne	.LBB81_21
	b	.LBB81_31
.LBB81_19:                              @   in Loop: Header=BB81_11 Depth=1
	mov	r0, #240
	mov	r2, #1
	mvn	r3, #-2147483648
	bl	syscall
	cmp	r7, #0
	bne	.LBB81_21
	b	.LBB81_31
.LBB81_20:                              @   in Loop: Header=BB81_21 Depth=2
	bl	sched_yield
.LBB81_21:                              @   Parent Loop BB81_11 Depth=1
                                        @ =>  This Loop Header: Depth=2
                                        @       Child Loop BB81_22 Depth 3
	ldr	r1, [r6]
.LBB81_22:                              @   Parent Loop BB81_11 Depth=1
                                        @     Parent Loop BB81_21 Depth=2
                                        @ =>    This Inner Loop Header: Depth=3
	tst	r1, #2
	bne	.LBB81_20
@ %bb.23:                               @   in Loop: Header=BB81_22 Depth=3
	ldrex	r0, [r6]
	cmp	r0, r1
	bne	.LBB81_26
@ %bb.24:                               @   in Loop: Header=BB81_22 Depth=3
	orr	r1, r1, #2
	strex	r2, r1, [r6]
	mov	r1, #0
	cmp	r2, #0
	bne	.LBB81_27
@ %bb.25:                               @   in Loop: Header=BB81_22 Depth=3
	dmb	ish
	mov	r1, #1
	b	.LBB81_27
.LBB81_26:                              @   in Loop: Header=BB81_22 Depth=3
	mov	r1, #0
	clrex
.LBB81_27:                              @   in Loop: Header=BB81_22 Depth=3
	cmp	r1, #0
	mov	r1, r0
	beq	.LBB81_22
@ %bb.28:                               @   in Loop: Header=BB81_11 Depth=1
	ldr	r5, [r4, #8]
	cmp	r5, #0
	bne	.LBB81_11
.LBB81_29:
	dmb	ish
.LBB81_30:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r0, [r6]
	sub	r0, r0, #2
	strex	r1, r0, [r6]
	cmp	r1, #0
	bne	.LBB81_30
.LBB81_31:
	mov	r0, #1
.LBB81_32:
	add	sp, sp, #8
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.LBB81_33:
	mov	r0, #0
	add	sp, sp, #8
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
	.p2align	2
@ %bb.34:
.LCPI81_0:
.Ltmp970:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC81_0+8)-.Ltmp970)
.Lfunc_end81:
	.size	_ZNSt10stop_token13_Stop_state_t15_M_request_stopEv, .Lfunc_end81-_ZNSt10stop_token13_Stop_state_t15_M_request_stopEv
	.fnend
                                        @ -- End function
	.section	.text._ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2ERKS4_jj,"axG",%progbits,_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2ERKS4_jj,comdat
	.weak	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2ERKS4_jj @ -- Begin function _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2ERKS4_jj
	.p2align	2
	.type	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2ERKS4_jj,%function
	.code	32                              @ @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2ERKS4_jj
_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2ERKS4_jj:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, lr}
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r3
	ldr	r3, [r1, #4]
	add	r7, r0, #8
	mov	r6, r2
	cmp	r3, r2
	str	r7, [r0]
	blo	.LBB82_11
@ %bb.1:
	mov	r5, r0
	sub	r0, r3, r6
	ldr	r8, [r1]
	cmp	r0, r4
	movlo	r4, r0
	cmp	r4, #16
	blo	.LBB82_5
@ %bb.2:
	cmn	r4, #1
	ble	.LBB82_12
@ %bb.3:
	add	r0, r4, #1
	cmn	r0, #1
	ble	.LBB82_10
@ %bb.4:
	bl	_Znwj
	mov	r7, r0
	str	r4, [r5, #8]
	str	r0, [r5]
.LBB82_5:
	cmp	r4, #0
	beq	.LBB82_9
@ %bb.6:
	add	r1, r8, r6
	cmp	r4, #1
	bne	.LBB82_8
@ %bb.7:
	ldrb	r0, [r1]
	strb	r0, [r7]
	b	.LBB82_9
.LBB82_8:
	mov	r0, r7
	mov	r2, r4
	bl	memcpy
.LBB82_9:
	mov	r0, #0
	str	r4, [r5, #4]
	strb	r0, [r7, r4]
	mov	r0, r5
	pop	{r4, r5, r6, r7, r8, pc}
.LBB82_10:
	bl	_ZSt17__throw_bad_allocv
.LBB82_11:
	ldr	r0, .LCPI82_0
	mov	r2, r6
	ldr	r1, .LCPI82_1
.LPC82_0:
	add	r0, pc, r0
.LPC82_1:
	add	r1, pc, r1
	bl	_ZSt24__throw_out_of_range_fmtPKcz
.LBB82_12:
	ldr	r0, .LCPI82_2
.LPC82_2:
	add	r0, pc, r0
	bl	_ZSt20__throw_length_errorPKc
	.p2align	2
@ %bb.13:
.LCPI82_0:
	.long	.L.str.25-(.LPC82_0+8)
.LCPI82_1:
	.long	.L.str.38-(.LPC82_1+8)
.LCPI82_2:
	.long	.L.str.19-(.LPC82_2+8)
.Lfunc_end82:
	.size	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2ERKS4_jj, .Lfunc_end82-_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2ERKS4_jj
	.fnend
                                        @ -- End function
	.text
	.p2align	2                               @ -- Begin function _ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIZ4mainE3$_1JEEvRS_OT_DpOT0_EUlvE_EERS5_ENUlvE_8__invokeEv
	.type	_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIZ4mainE3$_1JEEvRS_OT_DpOT0_EUlvE_EERS5_ENUlvE_8__invokeEv,%function
	.code	32                              @ @"_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIZ4mainE3$_1JEEvRS_OT_DpOT0_EUlvE_EERS5_ENUlvE_8__invokeEv"
_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIZ4mainE3$_1JEEvRS_OT_DpOT0_EUlvE_EERS5_ENUlvE_8__invokeEv:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r11, lr}
	push	{r4, r5, r11, lr}
	ldr	r0, .LCPI83_0
.LPC83_0:
	ldr	r1, [pc, r0]
	bl	__aeabi_read_tp
	ldr	r0, [r0, r1]
	mov	r2, #4
	ldr	r5, [r0]
	ldr	r4, .LCPI83_1
.LPC83_1:
	ldr	r4, [pc, r4]
	ldr	r1, .LCPI83_2
.LPC83_2:
	add	r1, pc, r1
	mov	r0, r4
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
	ldr	r0, [r5]
	ldr	r1, [r0]
	mov	r0, r4
	bl	_ZNSolsEi
	ldr	r1, .LCPI83_3
	mov	r2, #1
.LPC83_3:
	add	r1, pc, r1
	pop	{r4, r5, r11, lr}
	b	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
	.p2align	2
@ %bb.1:
.LCPI83_0:
.Ltmp971:
	.long	_ZSt15__once_callable(GOTTPOFF)-((.LPC83_0+8)-.Ltmp971)
.LCPI83_1:
.Ltmp972:
	.long	_ZSt4cout(GOT_PREL)-((.LPC83_1+8)-.Ltmp972)
.LCPI83_2:
	.long	.L.str.39-(.LPC83_2+8)
.LCPI83_3:
	.long	.L.str.3-(.LPC83_3+8)
.Lfunc_end83:
	.size	_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIZ4mainE3$_1JEEvRS_OT_DpOT0_EUlvE_EERS5_ENUlvE_8__invokeEv, .Lfunc_end83-_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIZ4mainE3$_1JEEvRS_OT_DpOT0_EUlvE_EERS5_ENUlvE_8__invokeEv
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIZ4mainE3$_2JEEvRS_OT_DpOT0_EUlvE_EERS5_ENUlvE_8__invokeEv
	.type	_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIZ4mainE3$_2JEEvRS_OT_DpOT0_EUlvE_EERS5_ENUlvE_8__invokeEv,%function
	.code	32                              @ @"_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIZ4mainE3$_2JEEvRS_OT_DpOT0_EUlvE_EERS5_ENUlvE_8__invokeEv"
_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIZ4mainE3$_2JEEvRS_OT_DpOT0_EUlvE_EERS5_ENUlvE_8__invokeEv:
	.fnstart
@ %bb.0:
	.save	{r11, lr}
	push	{r11, lr}
	mov	r0, #4
	bl	__cxa_allocate_exception
	mov	r1, #5
	mov	r2, #0
	str	r1, [r0]
	ldr	r1, .LCPI84_0
.LPC84_0:
	ldr	r1, [pc, r1]
	bl	__cxa_throw
	.p2align	2
@ %bb.1:
.LCPI84_0:
.Ltmp973:
	.long	_ZTIi(GOT_PREL)-((.LPC84_0+8)-.Ltmp973)
.Lfunc_end84:
	.size	_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIZ4mainE3$_2JEEvRS_OT_DpOT0_EUlvE_EERS5_ENUlvE_8__invokeEv, .Lfunc_end84-_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIZ4mainE3$_2JEEvRS_OT_DpOT0_EUlvE_EERS5_ENUlvE_8__invokeEv
	.fnend
                                        @ -- End function
	.section	.text._ZNKSt13__future_base13_State_baseV221_M_is_deferred_futureEv,"axG",%progbits,_ZNKSt13__future_base13_State_baseV221_M_is_deferred_futureEv,comdat
	.weak	_ZNKSt13__future_base13_State_baseV221_M_is_deferred_futureEv @ -- Begin function _ZNKSt13__future_base13_State_baseV221_M_is_deferred_futureEv
	.p2align	2
	.type	_ZNKSt13__future_base13_State_baseV221_M_is_deferred_futureEv,%function
	.code	32                              @ @_ZNKSt13__future_base13_State_baseV221_M_is_deferred_futureEv
_ZNKSt13__future_base13_State_baseV221_M_is_deferred_futureEv:
	.fnstart
@ %bb.0:
	mov	r0, #0
	bx	lr
.Lfunc_end85:
	.size	_ZNKSt13__future_base13_State_baseV221_M_is_deferred_futureEv, .Lfunc_end85-_ZNKSt13__future_base13_State_baseV221_M_is_deferred_futureEv
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text._ZNSt13__future_base13_State_baseV2D2Ev,"axG",%progbits,_ZNSt13__future_base13_State_baseV2D2Ev,comdat
	.weak	_ZNSt13__future_base13_State_baseV2D2Ev @ -- Begin function _ZNSt13__future_base13_State_baseV2D2Ev
	.p2align	2
	.type	_ZNSt13__future_base13_State_baseV2D2Ev,%function
	.code	32                              @ @_ZNSt13__future_base13_State_baseV2D2Ev
_ZNSt13__future_base13_State_baseV2D2Ev:
.Lfunc_begin32:
	.fnstart
@ %bb.0:
	.save	{r4, lr}
	push	{r4, lr}
	ldr	r1, .LCPI86_0
.LPC86_0:
	add	r1, pc, r1
	add	r1, r1, #8
	str	r1, [r0]
	ldr	r1, [r0, #4]
	cmp	r1, #0
	beq	.LBB86_2
@ %bb.1:
	ldr	r2, [r1]
	ldr	r2, [r2]
.Ltmp738:
	mov	r4, r0
	mov	r0, r1
	blx	r2
	mov	r0, r4
.Ltmp739:
.LBB86_2:
	mov	r1, #0
	str	r1, [r0, #4]
	pop	{r4, pc}
.LBB86_3:
.Ltmp740:
	bl	__clang_call_terminate
	.p2align	2
@ %bb.4:
.LCPI86_0:
	.long	_ZTVNSt13__future_base13_State_baseV2E-(.LPC86_0+8)
.Lfunc_end86:
	.size	_ZNSt13__future_base13_State_baseV2D2Ev, .Lfunc_end86-_ZNSt13__future_base13_State_baseV2D2Ev
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table86:
.Lexception32:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	0                               @ @TType Encoding = absptr
	.uleb128 .Lttbase18-.Lttbaseref18
.Lttbaseref18:
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end32-.Lcst_begin32
.Lcst_begin32:
	.uleb128 .Ltmp738-.Lfunc_begin32        @ >> Call Site 1 <<
	.uleb128 .Ltmp739-.Ltmp738              @   Call between .Ltmp738 and .Ltmp739
	.uleb128 .Ltmp740-.Lfunc_begin32        @     jumps to .Ltmp740
	.byte	1                               @   On action: 1
.Lcst_end32:
	.byte	1                               @ >> Action Record 1 <<
                                        @   Catch TypeInfo 1
	.byte	0                               @   No further actions
	.p2align	2
                                        @ >> Catch TypeInfos <<
	.long	0                               @ TypeInfo 1
.Lttbase18:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZNSt13__future_base13_State_baseV2D0Ev,"axG",%progbits,_ZNSt13__future_base13_State_baseV2D0Ev,comdat
	.weak	_ZNSt13__future_base13_State_baseV2D0Ev @ -- Begin function _ZNSt13__future_base13_State_baseV2D0Ev
	.p2align	2
	.type	_ZNSt13__future_base13_State_baseV2D0Ev,%function
	.code	32                              @ @_ZNSt13__future_base13_State_baseV2D0Ev
_ZNSt13__future_base13_State_baseV2D0Ev:
.Lfunc_begin33:
	.fnstart
@ %bb.0:
	.save	{r4, lr}
	push	{r4, lr}
	ldr	r1, .LCPI87_0
.LPC87_0:
	add	r1, pc, r1
	add	r1, r1, #8
	str	r1, [r0]
	ldr	r1, [r0, #4]
	cmp	r1, #0
	beq	.LBB87_2
@ %bb.1:
	ldr	r2, [r1]
	ldr	r2, [r2]
.Ltmp741:
	mov	r4, r0
	mov	r0, r1
	blx	r2
	mov	r0, r4
.Ltmp742:
.LBB87_2:
	pop	{r4, lr}
	b	_ZdlPv
.LBB87_3:
.Ltmp743:
	bl	__clang_call_terminate
	.p2align	2
@ %bb.4:
.LCPI87_0:
	.long	_ZTVNSt13__future_base13_State_baseV2E-(.LPC87_0+8)
.Lfunc_end87:
	.size	_ZNSt13__future_base13_State_baseV2D0Ev, .Lfunc_end87-_ZNSt13__future_base13_State_baseV2D0Ev
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table87:
.Lexception33:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	0                               @ @TType Encoding = absptr
	.uleb128 .Lttbase19-.Lttbaseref19
.Lttbaseref19:
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end33-.Lcst_begin33
.Lcst_begin33:
	.uleb128 .Ltmp741-.Lfunc_begin33        @ >> Call Site 1 <<
	.uleb128 .Ltmp742-.Ltmp741              @   Call between .Ltmp741 and .Ltmp742
	.uleb128 .Ltmp743-.Lfunc_begin33        @     jumps to .Ltmp743
	.byte	1                               @   On action: 1
.Lcst_end33:
	.byte	1                               @ >> Action Record 1 <<
                                        @   Catch TypeInfo 1
	.byte	0                               @   No further actions
	.p2align	2
                                        @ >> Catch TypeInfos <<
	.long	0                               @ TypeInfo 1
.Lttbase19:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZNSt13__future_base13_State_baseV217_M_complete_asyncEv,"axG",%progbits,_ZNSt13__future_base13_State_baseV217_M_complete_asyncEv,comdat
	.weak	_ZNSt13__future_base13_State_baseV217_M_complete_asyncEv @ -- Begin function _ZNSt13__future_base13_State_baseV217_M_complete_asyncEv
	.p2align	2
	.type	_ZNSt13__future_base13_State_baseV217_M_complete_asyncEv,%function
	.code	32                              @ @_ZNSt13__future_base13_State_baseV217_M_complete_asyncEv
_ZNSt13__future_base13_State_baseV217_M_complete_asyncEv:
	.fnstart
@ %bb.0:
	bx	lr
.Lfunc_end88:
	.size	_ZNSt13__future_base13_State_baseV217_M_complete_asyncEv, .Lfunc_end88-_ZNSt13__future_base13_State_baseV217_M_complete_asyncEv
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text._ZNSt13__future_base7_ResultIiE10_M_destroyEv,"axG",%progbits,_ZNSt13__future_base7_ResultIiE10_M_destroyEv,comdat
	.weak	_ZNSt13__future_base7_ResultIiE10_M_destroyEv @ -- Begin function _ZNSt13__future_base7_ResultIiE10_M_destroyEv
	.p2align	2
	.type	_ZNSt13__future_base7_ResultIiE10_M_destroyEv,%function
	.code	32                              @ @_ZNSt13__future_base7_ResultIiE10_M_destroyEv
_ZNSt13__future_base7_ResultIiE10_M_destroyEv:
	.fnstart
@ %bb.0:
	ldr	r1, [r0]
	ldr	r1, [r1, #8]
	bx	r1
.Lfunc_end89:
	.size	_ZNSt13__future_base7_ResultIiE10_M_destroyEv, .Lfunc_end89-_ZNSt13__future_base7_ResultIiE10_M_destroyEv
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text._ZNSt13__future_base7_ResultIiED2Ev,"axG",%progbits,_ZNSt13__future_base7_ResultIiED2Ev,comdat
	.weak	_ZNSt13__future_base7_ResultIiED2Ev @ -- Begin function _ZNSt13__future_base7_ResultIiED2Ev
	.p2align	2
	.type	_ZNSt13__future_base7_ResultIiED2Ev,%function
	.code	32                              @ @_ZNSt13__future_base7_ResultIiED2Ev
_ZNSt13__future_base7_ResultIiED2Ev:
	.fnstart
@ %bb.0:
	ldr	r1, .LCPI90_0
.LPC90_0:
	add	r1, pc, r1
	add	r1, r1, #8
	str	r1, [r0]
	b	_ZNSt13__future_base12_Result_baseD2Ev
	.p2align	2
@ %bb.1:
.LCPI90_0:
	.long	_ZTVNSt13__future_base7_ResultIiEE-(.LPC90_0+8)
.Lfunc_end90:
	.size	_ZNSt13__future_base7_ResultIiED2Ev, .Lfunc_end90-_ZNSt13__future_base7_ResultIiED2Ev
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text._ZNSt13__future_base7_ResultIiED0Ev,"axG",%progbits,_ZNSt13__future_base7_ResultIiED0Ev,comdat
	.weak	_ZNSt13__future_base7_ResultIiED0Ev @ -- Begin function _ZNSt13__future_base7_ResultIiED0Ev
	.p2align	2
	.type	_ZNSt13__future_base7_ResultIiED0Ev,%function
	.code	32                              @ @_ZNSt13__future_base7_ResultIiED0Ev
_ZNSt13__future_base7_ResultIiED0Ev:
	.fnstart
@ %bb.0:
	.save	{r11, lr}
	push	{r11, lr}
	ldr	r1, .LCPI91_0
.LPC91_0:
	add	r1, pc, r1
	add	r1, r1, #8
	str	r1, [r0]
	bl	_ZNSt13__future_base12_Result_baseD2Ev
	pop	{r11, lr}
	b	_ZdlPv
	.p2align	2
@ %bb.1:
.LCPI91_0:
	.long	_ZTVNSt13__future_base7_ResultIiEE-(.LPC91_0+8)
.Lfunc_end91:
	.size	_ZNSt13__future_base7_ResultIiED0Ev, .Lfunc_end91-_ZNSt13__future_base7_ResultIiED0Ev
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text._ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb,"axG",%progbits,_ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb,comdat
	.weak	_ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb @ -- Begin function _ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb
	.p2align	2
	.type	_ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb,%function
	.code	32                              @ @_ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb
_ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb:
.Lfunc_begin34:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, lr}
	push	{r4, r5, r6, r7, r8, lr}
	.pad	#40
	sub	sp, sp, #40
	mov	r7, #0
	mov	r5, r0
	strb	r7, [sp, #23]
	mov	r8, r2
	str	r7, [sp, #16]
	ldr	r0, .LCPI92_2
	stmib	sp, {r1, r5}
.LPC92_2:
	add	r0, pc, r0
	str	r0, [sp, #12]
	add	r0, sp, #23
	str	r0, [sp]
	mov	r0, sp
	str	r0, [sp, #36]
	add	r0, sp, #4
	str	r0, [sp, #32]
	add	r0, sp, #8
	str	r0, [sp, #28]
	add	r0, sp, #12
	str	r0, [sp, #24]
	ldr	r0, .LCPI92_0
	ldr	r2, .LCPI92_3
.LPC92_0:
	ldr	r1, [pc, r0]
.LPC92_3:
	add	r2, pc, r2
	bl	__aeabi_read_tp
	mov	r4, r0
	mov	r6, r0
	ldr	r0, .LCPI92_1
	str	r2, [r4, r1]!
	add	r1, sp, #24
.LPC92_1:
	ldr	r0, [pc, r0]
	str	r1, [r6, r0]!
.Ltmp744:
	ldr	r1, .LCPI92_4
	add	r0, r5, #16
.LPC92_4:
	ldr	r1, [pc, r1]
	bl	pthread_once
.Ltmp745:
@ %bb.1:
	cmp	r0, #0
	bne	.LBB92_9
@ %bb.2:
	mov	r0, #0
	str	r0, [r6]
	str	r0, [r4]
	ldrb	r0, [sp, #23]
	cmp	r0, #0
	beq	.LBB92_7
@ %bb.3:
	add	r0, r5, #8
	mov	r1, #1
	dmb	ish
.LBB92_4:                               @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r0]
	strex	r3, r1, [r0]
	cmp	r3, #0
	bne	.LBB92_4
@ %bb.5:
	cmn	r2, #1
	bgt	.LBB92_8
@ %bb.6:
	bl	_ZNSt28__atomic_futex_unsigned_base19_M_futex_notify_allEPj
	add	sp, sp, #40
	pop	{r4, r5, r6, r7, r8, pc}
.LBB92_7:
	cmp	r8, #0
	beq	.LBB92_11
.LBB92_8:
	add	sp, sp, #40
	pop	{r4, r5, r6, r7, r8, pc}
.LBB92_9:
.Ltmp746:
	bl	_ZSt20__throw_system_errori
.Ltmp747:
@ %bb.10:
.LBB92_11:
	mov	r0, #2
	bl	_ZSt20__throw_future_errori
.LBB92_12:
.Ltmp748:
	str	r7, [r6]
	str	r7, [r4]
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.13:
.LCPI92_0:
.Ltmp974:
	.long	_ZSt11__once_call(GOTTPOFF)-((.LPC92_0+8)-.Ltmp974)
.LCPI92_1:
.Ltmp975:
	.long	_ZSt15__once_callable(GOTTPOFF)-((.LPC92_1+8)-.Ltmp975)
.LCPI92_2:
	.long	_ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb-(.LPC92_2+8)
.LCPI92_3:
	.long	_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMNSt13__future_base13_State_baseV2EFvPSt8functionIFSt10unique_ptrINS3_12_Result_baseENS7_8_DeleterEEvEEPbEJPS4_SC_SD_EEvRS_OT_DpOT0_EUlvE_EERSI_ENUlvE_8__invokeEv-(.LPC92_3+8)
.LCPI92_4:
.Ltmp976:
	.long	__once_proxy(GOT_PREL)-((.LPC92_4+8)-.Ltmp976)
.Lfunc_end92:
	.size	_ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb, .Lfunc_end92-_ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table92:
.Lexception34:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	255                             @ @TType Encoding = omit
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end34-.Lcst_begin34
.Lcst_begin34:
	.uleb128 .Lfunc_begin34-.Lfunc_begin34  @ >> Call Site 1 <<
	.uleb128 .Ltmp744-.Lfunc_begin34        @   Call between .Lfunc_begin34 and .Ltmp744
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp744-.Lfunc_begin34        @ >> Call Site 2 <<
	.uleb128 .Ltmp745-.Ltmp744              @   Call between .Ltmp744 and .Ltmp745
	.uleb128 .Ltmp748-.Lfunc_begin34        @     jumps to .Ltmp748
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp745-.Lfunc_begin34        @ >> Call Site 3 <<
	.uleb128 .Ltmp746-.Ltmp745              @   Call between .Ltmp745 and .Ltmp746
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp746-.Lfunc_begin34        @ >> Call Site 4 <<
	.uleb128 .Ltmp747-.Ltmp746              @   Call between .Ltmp746 and .Ltmp747
	.uleb128 .Ltmp748-.Lfunc_begin34        @     jumps to .Ltmp748
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp747-.Lfunc_begin34        @ >> Call Site 5 <<
	.uleb128 .Lfunc_end92-.Ltmp747          @   Call between .Ltmp747 and .Lfunc_end92
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end34:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZNSt13__future_base13_State_baseV216_M_break_promiseESt10unique_ptrINS_12_Result_baseENS2_8_DeleterEE,"axG",%progbits,_ZNSt13__future_base13_State_baseV216_M_break_promiseESt10unique_ptrINS_12_Result_baseENS2_8_DeleterEE,comdat
	.weak	_ZNSt13__future_base13_State_baseV216_M_break_promiseESt10unique_ptrINS_12_Result_baseENS2_8_DeleterEE @ -- Begin function _ZNSt13__future_base13_State_baseV216_M_break_promiseESt10unique_ptrINS_12_Result_baseENS2_8_DeleterEE
	.p2align	2
	.type	_ZNSt13__future_base13_State_baseV216_M_break_promiseESt10unique_ptrINS_12_Result_baseENS2_8_DeleterEE,%function
	.code	32                              @ @_ZNSt13__future_base13_State_baseV216_M_break_promiseESt10unique_ptrINS_12_Result_baseENS2_8_DeleterEE
_ZNSt13__future_base13_State_baseV216_M_break_promiseESt10unique_ptrINS_12_Result_baseENS2_8_DeleterEE:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r11, lr}
	push	{r4, r5, r6, r7, r11, lr}
	.pad	#24
	sub	sp, sp, #24
	mov	r4, r0
	ldr	r0, [r1]
	cmp	r0, #0
	beq	.LBB93_7
@ %bb.1:
	mov	r5, r1
	bl	_ZSt15future_categoryv
	mov	r6, sp
	mov	r2, r0
	mov	r0, r6
	mov	r1, #4
	bl	_ZNSt12future_errorC2ESt10error_code
	mov	r0, #16
	bl	__cxa_allocate_exception
	ldr	r1, .LCPI93_0
	mov	r7, r0
.LPC93_0:
	ldr	r1, [pc, r1]
	ldr	r2, .LCPI93_1
.LPC93_1:
	add	r2, pc, r2
	bl	__cxa_init_primary_exception
	mov	r0, r7
	mov	r1, r6
	bl	_ZNSt11logic_errorC2ERKS_
	ldr	r0, .LCPI93_2
.LPC93_2:
	ldr	r0, [pc, r0]
	add	r0, r0, #8
	str	r0, [r7]
	ldr	r1, [sp, #12]
	ldr	r0, [sp, #8]
	strd	r0, r1, [r7, #8]
	add	r0, sp, #16
	mov	r1, r7
	bl	_ZNSt15__exception_ptr13exception_ptrC1EPv
	ldr	r0, [r5]
	ldr	r2, [sp, #16]
	ldr	r1, [r0, #4]
	str	r2, [r0, #4]
	mov	r0, #0
	cmp	r1, #0
	str	r0, [sp, #16]
	str	r1, [sp, #20]
	beq	.LBB93_4
@ %bb.2:
	add	r0, sp, #20
	bl	_ZNSt15__exception_ptr13exception_ptr10_M_releaseEv
	ldr	r0, [sp, #16]
	cmp	r0, #0
	beq	.LBB93_4
@ %bb.3:
	add	r0, sp, #16
	bl	_ZNSt15__exception_ptr13exception_ptr10_M_releaseEv
.LBB93_4:
	mov	r0, sp
	bl	_ZNSt12future_errorD1Ev
	ldr	r0, [r4, #4]
	ldr	r1, [r5]
	str	r1, [r4, #4]
	mov	r1, #1
	str	r0, [r5]
	add	r0, r4, #8
	dmb	ish
.LBB93_5:                               @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r0]
	strex	r3, r1, [r0]
	cmp	r3, #0
	bne	.LBB93_5
@ %bb.6:
	cmn	r2, #1
	ble	.LBB93_8
.LBB93_7:
	add	sp, sp, #24
	pop	{r4, r5, r6, r7, r11, pc}
.LBB93_8:
	bl	_ZNSt28__atomic_futex_unsigned_base19_M_futex_notify_allEPj
	add	sp, sp, #24
	pop	{r4, r5, r6, r7, r11, pc}
	.p2align	2
@ %bb.9:
.LCPI93_0:
.Ltmp977:
	.long	_ZTISt12future_error(GOT_PREL)-((.LPC93_0+8)-.Ltmp977)
.LCPI93_1:
	.long	_ZNSt15__exception_ptr12__dest_thunkISt12future_errorEEvPv-(.LPC93_1+8)
.LCPI93_2:
.Ltmp978:
	.long	_ZTVSt12future_error(GOT_PREL)-((.LPC93_2+8)-.Ltmp978)
.Lfunc_end93:
	.size	_ZNSt13__future_base13_State_baseV216_M_break_promiseESt10unique_ptrINS_12_Result_baseENS2_8_DeleterEE, .Lfunc_end93-_ZNSt13__future_base13_State_baseV216_M_break_promiseESt10unique_ptrINS_12_Result_baseENS2_8_DeleterEE
	.fnend
                                        @ -- End function
	.section	.text._ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb,"axG",%progbits,_ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb,comdat
	.weak	_ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb @ -- Begin function _ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb
	.p2align	2
	.type	_ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb,%function
	.code	32                              @ @_ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb
_ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb:
.Lfunc_begin35:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r11, lr}
	push	{r4, r5, r11, lr}
	.pad	#8
	sub	sp, sp, #8
	mov	r4, r0
	ldr	r0, [r1, #8]
	cmp	r0, #0
	beq	.LBB94_4
@ %bb.1:
	mov	r5, r2
	ldr	r2, [r1, #12]
	add	r0, sp, #4
	blx	r2
	mov	r0, #1
	ldr	r1, [sp, #4]
	strb	r0, [r5]
	ldr	r0, [r4, #4]
	str	r1, [r4, #4]
	cmp	r0, #0
	str	r0, [sp, #4]
	beq	.LBB94_3
@ %bb.2:
	ldr	r1, [r0]
	ldr	r1, [r1]
.Ltmp749:
	blx	r1
.Ltmp750:
.LBB94_3:
	add	sp, sp, #8
	pop	{r4, r5, r11, pc}
.LBB94_4:
	bl	_ZSt25__throw_bad_function_callv
.LBB94_5:
.Ltmp751:
	bl	__clang_call_terminate
.Lfunc_end94:
	.size	_ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb, .Lfunc_end94-_ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table94:
.Lexception35:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	0                               @ @TType Encoding = absptr
	.uleb128 .Lttbase20-.Lttbaseref20
.Lttbaseref20:
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end35-.Lcst_begin35
.Lcst_begin35:
	.uleb128 .Lfunc_begin35-.Lfunc_begin35  @ >> Call Site 1 <<
	.uleb128 .Ltmp749-.Lfunc_begin35        @   Call between .Lfunc_begin35 and .Ltmp749
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp749-.Lfunc_begin35        @ >> Call Site 2 <<
	.uleb128 .Ltmp750-.Ltmp749              @   Call between .Ltmp749 and .Ltmp750
	.uleb128 .Ltmp751-.Lfunc_begin35        @     jumps to .Ltmp751
	.byte	1                               @   On action: 1
	.uleb128 .Ltmp750-.Lfunc_begin35        @ >> Call Site 3 <<
	.uleb128 .Lfunc_end94-.Ltmp750          @   Call between .Ltmp750 and .Lfunc_end94
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end35:
	.byte	1                               @ >> Action Record 1 <<
                                        @   Catch TypeInfo 1
	.byte	0                               @   No further actions
	.p2align	2
                                        @ >> Catch TypeInfos <<
	.long	0                               @ TypeInfo 1
.Lttbase20:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMNSt13__future_base13_State_baseV2EFvPSt8functionIFSt10unique_ptrINS3_12_Result_baseENS7_8_DeleterEEvEEPbEJPS4_SC_SD_EEvRS_OT_DpOT0_EUlvE_EERSI_ENUlvE_8__invokeEv,"axG",%progbits,_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMNSt13__future_base13_State_baseV2EFvPSt8functionIFSt10unique_ptrINS3_12_Result_baseENS7_8_DeleterEEvEEPbEJPS4_SC_SD_EEvRS_OT_DpOT0_EUlvE_EERSI_ENUlvE_8__invokeEv,comdat
	.weak	_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMNSt13__future_base13_State_baseV2EFvPSt8functionIFSt10unique_ptrINS3_12_Result_baseENS7_8_DeleterEEvEEPbEJPS4_SC_SD_EEvRS_OT_DpOT0_EUlvE_EERSI_ENUlvE_8__invokeEv @ -- Begin function _ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMNSt13__future_base13_State_baseV2EFvPSt8functionIFSt10unique_ptrINS3_12_Result_baseENS7_8_DeleterEEvEEPbEJPS4_SC_SD_EEvRS_OT_DpOT0_EUlvE_EERSI_ENUlvE_8__invokeEv
	.p2align	2
	.type	_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMNSt13__future_base13_State_baseV2EFvPSt8functionIFSt10unique_ptrINS3_12_Result_baseENS7_8_DeleterEEvEEPbEJPS4_SC_SD_EEvRS_OT_DpOT0_EUlvE_EERSI_ENUlvE_8__invokeEv,%function
	.code	32                              @ @_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMNSt13__future_base13_State_baseV2EFvPSt8functionIFSt10unique_ptrINS3_12_Result_baseENS7_8_DeleterEEvEEPbEJPS4_SC_SD_EEvRS_OT_DpOT0_EUlvE_EERSI_ENUlvE_8__invokeEv
_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMNSt13__future_base13_State_baseV2EFvPSt8functionIFSt10unique_ptrINS3_12_Result_baseENS7_8_DeleterEEvEEPbEJPS4_SC_SD_EEvRS_OT_DpOT0_EUlvE_EERSI_ENUlvE_8__invokeEv:
	.fnstart
@ %bb.0:
	.save	{r5, lr}
	push	{r5, lr}
	ldr	r0, .LCPI95_0
.LPC95_0:
	ldr	r1, [pc, r0]
	bl	__aeabi_read_tp
	ldr	r0, [r0, r1]
	ldmib	r0, {r1, r12}
	ldr	r3, [r0]
	ldr	r2, [r0, #12]
	ldr	r0, [r1]
	ldm	r3, {r3, r5}
	tst	r5, #1
	add	r0, r0, r5, asr #1
	ldr	r2, [r2]
	ldrne	r1, [r0]
	ldrne	r3, [r1, r3]
	ldr	r1, [r12]
	pop	{r5, lr}
	bx	r3
	.p2align	2
@ %bb.1:
.LCPI95_0:
.Ltmp979:
	.long	_ZSt15__once_callable(GOTTPOFF)-((.LPC95_0+8)-.Ltmp979)
.Lfunc_end95:
	.size	_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMNSt13__future_base13_State_baseV2EFvPSt8functionIFSt10unique_ptrINS3_12_Result_baseENS7_8_DeleterEEvEEPbEJPS4_SC_SD_EEvRS_OT_DpOT0_EUlvE_EERSI_ENUlvE_8__invokeEv, .Lfunc_end95-_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMNSt13__future_base13_State_baseV2EFvPSt8functionIFSt10unique_ptrINS3_12_Result_baseENS7_8_DeleterEEvEEPbEJPS4_SC_SD_EEvRS_OT_DpOT0_EUlvE_EERSI_ENUlvE_8__invokeEv
	.fnend
                                        @ -- End function
	.text
	.p2align	2                               @ -- Begin function _ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEEE9_M_invokeERKSt9_Any_data
	.type	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEEE9_M_invokeERKSt9_Any_data,%function
	.code	32                              @ @"_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEEE9_M_invokeERKSt9_Any_data"
_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEEE9_M_invokeERKSt9_Any_data:
	.fnstart
@ %bb.0:
	.save	{r5, lr}
	push	{r5, lr}
	ldm	r1, {r2, r5}
	mov	r3, #1
	ldr	r1, [r2]
	str	r1, [r0]
	ldr	r0, [r5]
	strb	r3, [r1, #12]
	mov	r3, #0
	str	r3, [r2]
	lsl	r0, r0, #1
	str	r0, [r1, #8]
	pop	{r5, pc}
.Lfunc_end96:
	.size	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEEE9_M_invokeERKSt9_Any_data, .Lfunc_end96-_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEEE9_M_invokeERKSt9_Any_data
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEEE10_M_managerERSt9_Any_dataRKSI_St18_Manager_operation
	.type	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEEE10_M_managerERSt9_Any_dataRKSI_St18_Manager_operation,%function
	.code	32                              @ @"_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEEE10_M_managerERSt9_Any_dataRKSI_St18_Manager_operation"
_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEEE10_M_managerERSt9_Any_dataRKSI_St18_Manager_operation:
	.fnstart
@ %bb.0:
	cmp	r2, #2
	beq	.LBB97_5
@ %bb.1:
	cmp	r2, #1
	beq	.LBB97_4
@ %bb.2:
	cmp	r2, #0
	bne	.LBB97_6
@ %bb.3:
	ldr	r1, .LCPI97_0
.LPC97_0:
	add	r1, pc, r1
.LBB97_4:
	str	r1, [r0]
	mov	r0, #0
	bx	lr
.LBB97_5:
	ldrd	r2, r3, [r1]
	strd	r2, r3, [r0]
.LBB97_6:
	mov	r0, #0
	bx	lr
	.p2align	2
@ %bb.7:
.LCPI97_0:
	.long	_ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEE-(.LPC97_0+8)
.Lfunc_end97:
	.size	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEEE10_M_managerERSt9_Any_dataRKSI_St18_Manager_operation, .Lfunc_end97-_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEEE10_M_managerERSt9_Any_dataRKSI_St18_Manager_operation
	.fnend
                                        @ -- End function
	.section	.text._ZNSt15__exception_ptr12__dest_thunkISt12future_errorEEvPv,"axG",%progbits,_ZNSt15__exception_ptr12__dest_thunkISt12future_errorEEvPv,comdat
	.weak	_ZNSt15__exception_ptr12__dest_thunkISt12future_errorEEvPv @ -- Begin function _ZNSt15__exception_ptr12__dest_thunkISt12future_errorEEvPv
	.p2align	2
	.type	_ZNSt15__exception_ptr12__dest_thunkISt12future_errorEEvPv,%function
	.code	32                              @ @_ZNSt15__exception_ptr12__dest_thunkISt12future_errorEEvPv
_ZNSt15__exception_ptr12__dest_thunkISt12future_errorEEvPv:
	.fnstart
@ %bb.0:
	ldr	r1, [r0]
	ldr	r1, [r1]
	bx	r1
.Lfunc_end98:
	.size	_ZNSt15__exception_ptr12__dest_thunkISt12future_errorEEvPv, .Lfunc_end98-_ZNSt15__exception_ptr12__dest_thunkISt12future_errorEEvPv
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text._ZNSt12future_errorC2ESt10error_code,"axG",%progbits,_ZNSt12future_errorC2ESt10error_code,comdat
	.weak	_ZNSt12future_errorC2ESt10error_code @ -- Begin function _ZNSt12future_errorC2ESt10error_code
	.p2align	2
	.type	_ZNSt12future_errorC2ESt10error_code,%function
	.code	32                              @ @_ZNSt12future_errorC2ESt10error_code
_ZNSt12future_errorC2ESt10error_code:
.Lfunc_begin36:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#60
	sub	sp, sp, #60
	mov	r4, r0
	ldr	r0, [r2]
	add	r9, sp, #8
	mov	r8, r1
	mov	r11, r2
	mov	r1, r2
	ldr	r3, [r0, #16]
	mov	r0, r9
	mov	r2, r8
	blx	r3
.Ltmp752:
	mov	r0, #19
	mov	r1, #0
	str	r0, [sp]
	mov	r0, r9
	ldr	r3, .LCPI99_0
	mov	r2, #0
.LPC99_0:
	add	r3, pc, r3
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEjjPKcj
.Ltmp753:
@ %bb.1:
	add	r1, sp, #32
	mov	r5, r0
	add	r6, r1, #8
	str	r6, [sp, #32]
	ldr	r1, [r5], #8
	cmp	r1, r5
	beq	.LBB99_3
@ %bb.2:
	ldr	r2, [r0, #8]
	str	r2, [sp, #40]
	ldr	r7, [r0, #4]
	str	r1, [sp, #32]
	b	.LBB99_4
.LBB99_3:
	ldr	r7, [r0, #4]
	mov	r10, r0
	mov	r0, r6
	add	r2, r7, #1
	bl	memcpy
	mov	r0, r10
.LBB99_4:
	mov	r1, #0
	str	r7, [sp, #36]
	strb	r1, [r0, #8]
	str	r5, [r0]
	str	r1, [r0, #4]
.Ltmp755:
	add	r1, sp, #32
	mov	r0, r4
	bl	_ZNSt11logic_errorC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
.Ltmp756:
@ %bb.5:
	ldr	r0, [sp, #32]
	cmp	r0, r6
	beq	.LBB99_7
@ %bb.6:
	bl	_ZdlPv
.LBB99_7:
	ldr	r0, [sp, #8]
	add	r1, r9, #8
	cmp	r0, r1
	beq	.LBB99_9
@ %bb.8:
	bl	_ZdlPv
.LBB99_9:
	str	r8, [r4, #8]
	str	r11, [r4, #12]
	ldr	r0, .LCPI99_1
.LPC99_1:
	ldr	r0, [pc, r0]
	add	r0, r0, #8
	str	r0, [r4]
	mov	r0, r4
	add	sp, sp, #60
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB99_10:
.Ltmp757:
	ldr	r0, [sp, #32]
	cmp	r0, r6
	beq	.LBB99_13
@ %bb.11:
	bl	_ZdlPv
	b	.LBB99_13
.LBB99_12:
.Ltmp754:
.LBB99_13:
	ldr	r0, [sp, #8]
	add	r1, r9, #8
	cmp	r0, r1
	beq	.LBB99_15
@ %bb.14:
	bl	_ZdlPv
.LBB99_15:
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.16:
.LCPI99_0:
	.long	.L.str.40-(.LPC99_0+8)
.LCPI99_1:
.Ltmp980:
	.long	_ZTVSt12future_error(GOT_PREL)-((.LPC99_1+8)-.Ltmp980)
.Lfunc_end99:
	.size	_ZNSt12future_errorC2ESt10error_code, .Lfunc_end99-_ZNSt12future_errorC2ESt10error_code
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table99:
.Lexception36:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	255                             @ @TType Encoding = omit
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end36-.Lcst_begin36
.Lcst_begin36:
	.uleb128 .Lfunc_begin36-.Lfunc_begin36  @ >> Call Site 1 <<
	.uleb128 .Ltmp752-.Lfunc_begin36        @   Call between .Lfunc_begin36 and .Ltmp752
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp752-.Lfunc_begin36        @ >> Call Site 2 <<
	.uleb128 .Ltmp753-.Ltmp752              @   Call between .Ltmp752 and .Ltmp753
	.uleb128 .Ltmp754-.Lfunc_begin36        @     jumps to .Ltmp754
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp753-.Lfunc_begin36        @ >> Call Site 3 <<
	.uleb128 .Ltmp755-.Ltmp753              @   Call between .Ltmp753 and .Ltmp755
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp755-.Lfunc_begin36        @ >> Call Site 4 <<
	.uleb128 .Ltmp756-.Ltmp755              @   Call between .Ltmp755 and .Ltmp756
	.uleb128 .Ltmp757-.Lfunc_begin36        @     jumps to .Ltmp757
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp756-.Lfunc_begin36        @ >> Call Site 5 <<
	.uleb128 .Lfunc_end99-.Ltmp756          @   Call between .Ltmp756 and .Lfunc_end99
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end36:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZNSt6thread24_M_thread_deps_never_runEv,"axG",%progbits,_ZNSt6thread24_M_thread_deps_never_runEv,comdat
	.weak	_ZNSt6thread24_M_thread_deps_never_runEv @ -- Begin function _ZNSt6thread24_M_thread_deps_never_runEv
	.p2align	2
	.type	_ZNSt6thread24_M_thread_deps_never_runEv,%function
	.code	32                              @ @_ZNSt6thread24_M_thread_deps_never_runEv
_ZNSt6thread24_M_thread_deps_never_runEv:
	.fnstart
@ %bb.0:
	bx	lr
.Lfunc_end100:
	.size	_ZNSt6thread24_M_thread_deps_never_runEv, .Lfunc_end100-_ZNSt6thread24_M_thread_deps_never_runEv
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text._ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev,"axG",%progbits,_ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev,comdat
	.weak	_ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev @ -- Begin function _ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev
	.p2align	2
	.type	_ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev,%function
	.code	32                              @ @_ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev
_ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r11, lr}
	push	{r4, r5, r6, r7, r11, lr}
	ldr	r4, [r0, #4]
	cmp	r4, #0
	beq	.LBB101_3
@ %bb.1:
	ldr	r6, .LCPI101_0
	add	r1, r4, #4
.LPC101_0:
	ldr	r6, [pc, r6]
	ldrb	r2, [r6]
	cmp	r2, #0
	beq	.LBB101_4
@ %bb.2:
	ldr	r2, [r1]
	sub	r3, r2, #1
	str	r3, [r1]
	cmp	r2, #1
	beq	.LBB101_7
.LBB101_3:
	pop	{r4, r5, r6, r7, r11, pc}
.LBB101_4:
	dmb	ish
.LBB101_5:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r1]
	sub	r3, r2, #1
	strex	r7, r3, [r1]
	cmp	r7, #0
	bne	.LBB101_5
@ %bb.6:
	dmb	ish
	cmp	r2, #1
	bne	.LBB101_3
.LBB101_7:
	mov	r7, r4
	mov	r5, r0
	ldr	r0, [r7], #8
	ldr	r1, [r0, #8]
	mov	r0, r4
	blx	r1
	ldrb	r0, [r6]
	cmp	r0, #0
	beq	.LBB101_9
@ %bb.8:
	ldr	r1, [r7]
	sub	r0, r1, #1
	str	r0, [r7]
	b	.LBB101_12
.LBB101_9:
	dmb	ish
.LBB101_10:                             @ =>This Inner Loop Header: Depth=1
	ldrex	r1, [r7]
	sub	r0, r1, #1
	strex	r2, r0, [r7]
	cmp	r2, #0
	bne	.LBB101_10
@ %bb.11:
	dmb	ish
.LBB101_12:
	mov	r0, r5
	cmp	r1, #1
	bne	.LBB101_3
@ %bb.13:
	ldr	r0, [r4]
	ldr	r1, [r0, #12]
	mov	r0, r4
	blx	r1
	mov	r0, r5
	pop	{r4, r5, r6, r7, r11, pc}
	.p2align	2
@ %bb.14:
.LCPI101_0:
.Ltmp981:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC101_0+8)-.Ltmp981)
.Lfunc_end101:
	.size	_ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev, .Lfunc_end101-_ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev
	.fnend
                                        @ -- End function
	.text
	.p2align	2                               @ -- Begin function _ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev
	.type	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev,%function
	.code	32                              @ @"_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev"
_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev:
	.fnstart
@ %bb.0:
	b	_ZdlPv
.Lfunc_end102:
	.size	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev, .Lfunc_end102-_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv
	.type	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv,%function
	.code	32                              @ @"_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv"
_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv:
.Lfunc_begin37:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r11, lr}
	push	{r4, r5, r11, lr}
	mov	r4, r0
	ldr	r0, [r0, #32]
	cmp	r0, #0
	beq	.LBB103_2
@ %bb.1:
	ldr	r1, [r0]
	ldr	r1, [r1]
.Ltmp758:
	blx	r1
.Ltmp759:
.LBB103_2:
	mov	r5, #0
	str	r5, [r4, #32]
	ldr	r0, .LCPI103_0
.LPC103_0:
	add	r0, pc, r0
	add	r0, r0, #8
	str	r0, [r4, #12]
	ldr	r0, [r4, #16]
	cmp	r0, #0
	beq	.LBB103_4
@ %bb.3:
	ldr	r1, [r0]
	ldr	r1, [r1]
.Ltmp761:
	blx	r1
.Ltmp762:
.LBB103_4:
	str	r5, [r4, #16]
	pop	{r4, r5, r11, pc}
.LBB103_5:
.Ltmp763:
	bl	__clang_call_terminate
.LBB103_6:
.Ltmp760:
	bl	__clang_call_terminate
	.p2align	2
@ %bb.7:
.LCPI103_0:
	.long	_ZTVNSt13__future_base13_State_baseV2E-(.LPC103_0+8)
.Lfunc_end103:
	.size	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv, .Lfunc_end103-_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table103:
.Lexception37:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	0                               @ @TType Encoding = absptr
	.uleb128 .Lttbase21-.Lttbaseref21
.Lttbaseref21:
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end37-.Lcst_begin37
.Lcst_begin37:
	.uleb128 .Ltmp758-.Lfunc_begin37        @ >> Call Site 1 <<
	.uleb128 .Ltmp759-.Ltmp758              @   Call between .Ltmp758 and .Ltmp759
	.uleb128 .Ltmp760-.Lfunc_begin37        @     jumps to .Ltmp760
	.byte	1                               @   On action: 1
	.uleb128 .Ltmp761-.Lfunc_begin37        @ >> Call Site 2 <<
	.uleb128 .Ltmp762-.Ltmp761              @   Call between .Ltmp761 and .Ltmp762
	.uleb128 .Ltmp763-.Lfunc_begin37        @     jumps to .Ltmp763
	.byte	1                               @   On action: 1
.Lcst_end37:
	.byte	1                               @ >> Action Record 1 <<
                                        @   Catch TypeInfo 1
	.byte	0                               @   No further actions
	.p2align	2
                                        @ >> Catch TypeInfos <<
	.long	0                               @ TypeInfo 1
.Lttbase21:
	.p2align	2
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv
	.type	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv,%function
	.code	32                              @ @"_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv"
_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv:
	.fnstart
@ %bb.0:
	b	_ZdlPv
.Lfunc_end104:
	.size	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv, .Lfunc_end104-_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info
	.type	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info,%function
	.code	32                              @ @"_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info"
_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info:
	.fnstart
@ %bb.0:
	.save	{r4, lr}
	push	{r4, lr}
	add	r4, r0, #12
	ldr	r0, .LCPI105_0
.LPC105_0:
	add	r0, pc, r0
	cmp	r1, r0
	beq	.LBB105_4
@ %bb.1:
	ldr	r2, [r1, #4]
	ldr	r0, .LCPI105_1
.LPC105_1:
	add	r0, pc, r0
	cmp	r2, r0
	beq	.LBB105_4
@ %bb.2:
	ldrb	r1, [r2]
	mov	r0, #0
	cmp	r1, #42
	popeq	{r4, pc}
.LBB105_3:
	ldr	r1, .LCPI105_2
	mov	r0, r2
.LPC105_2:
	add	r1, pc, r1
	bl	strcmp
	mov	r1, r0
	mov	r0, #0
	cmp	r1, #0
	moveq	r0, r4
	pop	{r4, pc}
.LBB105_4:
	mov	r0, r4
	pop	{r4, pc}
	.p2align	2
@ %bb.5:
.LCPI105_0:
	.long	_ZZNSt19_Sp_make_shared_tag5_S_tiEvE5__tag-(.LPC105_0+8)
.LCPI105_1:
	.long	_ZTSSt19_Sp_make_shared_tag-(.LPC105_1+8)
.LCPI105_2:
	.long	_ZTSSt19_Sp_make_shared_tag-(.LPC105_2+8)
.Lfunc_end105:
	.size	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info, .Lfunc_end105-_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiED2Ev
	.type	_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiED2Ev,%function
	.code	32                              @ @"_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiED2Ev"
_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiED2Ev:
.Lfunc_begin38:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r11, lr}
	push	{r4, r5, r11, lr}
	mov	r4, r0
	ldr	r0, [r0, #20]
	cmp	r0, #0
	beq	.LBB106_2
@ %bb.1:
	ldr	r1, [r0]
	ldr	r1, [r1]
.Ltmp764:
	blx	r1
.Ltmp765:
.LBB106_2:
	mov	r5, #0
	str	r5, [r4, #20]
	ldr	r0, .LCPI106_0
.LPC106_0:
	add	r0, pc, r0
	add	r0, r0, #8
	str	r0, [r4]
	ldr	r0, [r4, #4]
	cmp	r0, #0
	beq	.LBB106_4
@ %bb.3:
	ldr	r1, [r0]
	ldr	r1, [r1]
.Ltmp767:
	blx	r1
.Ltmp768:
.LBB106_4:
	mov	r0, r4
	str	r5, [r4, #4]
	pop	{r4, r5, r11, pc}
.LBB106_5:
.Ltmp769:
	bl	__clang_call_terminate
.LBB106_6:
.Ltmp766:
	bl	__clang_call_terminate
	.p2align	2
@ %bb.7:
.LCPI106_0:
	.long	_ZTVNSt13__future_base13_State_baseV2E-(.LPC106_0+8)
.Lfunc_end106:
	.size	_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiED2Ev, .Lfunc_end106-_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiED2Ev
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table106:
.Lexception38:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	0                               @ @TType Encoding = absptr
	.uleb128 .Lttbase22-.Lttbaseref22
.Lttbaseref22:
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end38-.Lcst_begin38
.Lcst_begin38:
	.uleb128 .Ltmp764-.Lfunc_begin38        @ >> Call Site 1 <<
	.uleb128 .Ltmp765-.Ltmp764              @   Call between .Ltmp764 and .Ltmp765
	.uleb128 .Ltmp766-.Lfunc_begin38        @     jumps to .Ltmp766
	.byte	1                               @   On action: 1
	.uleb128 .Ltmp767-.Lfunc_begin38        @ >> Call Site 2 <<
	.uleb128 .Ltmp768-.Ltmp767              @   Call between .Ltmp767 and .Ltmp768
	.uleb128 .Ltmp769-.Lfunc_begin38        @     jumps to .Ltmp769
	.byte	1                               @   On action: 1
.Lcst_end38:
	.byte	1                               @ >> Action Record 1 <<
                                        @   Catch TypeInfo 1
	.byte	0                               @   No further actions
	.p2align	2
                                        @ >> Catch TypeInfos <<
	.long	0                               @ TypeInfo 1
.Lttbase22:
	.p2align	2
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiED0Ev
	.type	_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiED0Ev,%function
	.code	32                              @ @"_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiED0Ev"
_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiED0Ev:
.Lfunc_begin39:
	.fnstart
@ %bb.0:
	.save	{r4, lr}
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #20]
	cmp	r0, #0
	beq	.LBB107_2
@ %bb.1:
	ldr	r1, [r0]
	ldr	r1, [r1]
.Ltmp770:
	blx	r1
.Ltmp771:
.LBB107_2:
	mov	r0, #0
	str	r0, [r4, #20]
	ldr	r0, .LCPI107_0
.LPC107_0:
	add	r0, pc, r0
	add	r0, r0, #8
	str	r0, [r4]
	ldr	r0, [r4, #4]
	cmp	r0, #0
	beq	.LBB107_4
@ %bb.3:
	ldr	r1, [r0]
	ldr	r1, [r1]
.Ltmp773:
	blx	r1
.Ltmp774:
.LBB107_4:
	mov	r0, r4
	pop	{r4, lr}
	b	_ZdlPv
.LBB107_5:
.Ltmp775:
	bl	__clang_call_terminate
.LBB107_6:
.Ltmp772:
	bl	__clang_call_terminate
	.p2align	2
@ %bb.7:
.LCPI107_0:
	.long	_ZTVNSt13__future_base13_State_baseV2E-(.LPC107_0+8)
.Lfunc_end107:
	.size	_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiED0Ev, .Lfunc_end107-_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiED0Ev
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table107:
.Lexception39:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	0                               @ @TType Encoding = absptr
	.uleb128 .Lttbase23-.Lttbaseref23
.Lttbaseref23:
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end39-.Lcst_begin39
.Lcst_begin39:
	.uleb128 .Ltmp770-.Lfunc_begin39        @ >> Call Site 1 <<
	.uleb128 .Ltmp771-.Ltmp770              @   Call between .Ltmp770 and .Ltmp771
	.uleb128 .Ltmp772-.Lfunc_begin39        @     jumps to .Ltmp772
	.byte	1                               @   On action: 1
	.uleb128 .Ltmp773-.Lfunc_begin39        @ >> Call Site 2 <<
	.uleb128 .Ltmp774-.Ltmp773              @   Call between .Ltmp773 and .Ltmp774
	.uleb128 .Ltmp775-.Lfunc_begin39        @     jumps to .Ltmp775
	.byte	1                               @   On action: 1
.Lcst_end39:
	.byte	1                               @ >> Action Record 1 <<
                                        @   Catch TypeInfo 1
	.byte	0                               @   No further actions
	.p2align	2
                                        @ >> Catch TypeInfos <<
	.long	0                               @ TypeInfo 1
.Lttbase23:
	.p2align	2
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiE17_M_complete_asyncEv
	.type	_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiE17_M_complete_asyncEv,%function
	.code	32                              @ @"_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiE17_M_complete_asyncEv"
_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiE17_M_complete_asyncEv:
.Lfunc_begin40:
	.fnstart
@ %bb.0:
	.save	{r11, lr}
	push	{r11, lr}
	.pad	#16
	sub	sp, sp, #16
	ldr	r1, .LCPI108_0
.LPC108_0:
	add	r1, pc, r1
	str	r1, [sp, #12]
	ldr	r1, .LCPI108_1
.LPC108_1:
	add	r1, pc, r1
	str	r1, [sp, #8]
	add	r1, r0, #24
	str	r1, [sp, #4]
	add	r1, r0, #20
	str	r1, [sp]
.Ltmp776:
	mov	r1, sp
	mov	r2, #1
	bl	_ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb
.Ltmp777:
@ %bb.1:
	ldr	r3, [sp, #8]
	cmp	r3, #0
	beq	.LBB108_3
@ %bb.2:
.Ltmp782:
	mov	r0, sp
	mov	r2, #3
	mov	r1, r0
	blx	r3
.Ltmp783:
.LBB108_3:
	add	sp, sp, #16
	pop	{r11, pc}
.LBB108_4:
.Ltmp784:
	bl	__clang_call_terminate
.LBB108_5:
.Ltmp778:
	ldr	r3, [sp, #8]
	cmp	r3, #0
	beq	.LBB108_7
@ %bb.6:
.Ltmp779:
	mov	r0, sp
	mov	r2, #3
	mov	r1, r0
	blx	r3
.Ltmp780:
.LBB108_7:
	bl	__cxa_end_cleanup
.LBB108_8:
.Ltmp781:
	bl	__clang_call_terminate
	.p2align	2
@ %bb.9:
.LCPI108_0:
	.long	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEEE9_M_invokeERKSt9_Any_data-(.LPC108_0+8)
.LCPI108_1:
	.long	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEEE10_M_managerERSt9_Any_dataRKSI_St18_Manager_operation-(.LPC108_1+8)
.Lfunc_end108:
	.size	_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiE17_M_complete_asyncEv, .Lfunc_end108-_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiE17_M_complete_asyncEv
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table108:
.Lexception40:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	0                               @ @TType Encoding = absptr
	.uleb128 .Lttbase24-.Lttbaseref24
.Lttbaseref24:
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end40-.Lcst_begin40
.Lcst_begin40:
	.uleb128 .Ltmp776-.Lfunc_begin40        @ >> Call Site 1 <<
	.uleb128 .Ltmp777-.Ltmp776              @   Call between .Ltmp776 and .Ltmp777
	.uleb128 .Ltmp778-.Lfunc_begin40        @     jumps to .Ltmp778
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp782-.Lfunc_begin40        @ >> Call Site 2 <<
	.uleb128 .Ltmp783-.Ltmp782              @   Call between .Ltmp782 and .Ltmp783
	.uleb128 .Ltmp784-.Lfunc_begin40        @     jumps to .Ltmp784
	.byte	1                               @   On action: 1
	.uleb128 .Ltmp779-.Lfunc_begin40        @ >> Call Site 3 <<
	.uleb128 .Ltmp780-.Ltmp779              @   Call between .Ltmp779 and .Ltmp780
	.uleb128 .Ltmp781-.Lfunc_begin40        @     jumps to .Ltmp781
	.byte	1                               @   On action: 1
	.uleb128 .Ltmp780-.Lfunc_begin40        @ >> Call Site 4 <<
	.uleb128 .Lfunc_end108-.Ltmp780         @   Call between .Ltmp780 and .Lfunc_end108
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end40:
	.byte	1                               @ >> Action Record 1 <<
                                        @   Catch TypeInfo 1
	.byte	0                               @   No further actions
	.p2align	2
                                        @ >> Catch TypeInfos <<
	.long	0                               @ TypeInfo 1
.Lttbase24:
	.p2align	2
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZNKSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiE21_M_is_deferred_futureEv
	.type	_ZNKSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiE21_M_is_deferred_futureEv,%function
	.code	32                              @ @"_ZNKSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiE21_M_is_deferred_futureEv"
_ZNKSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiE21_M_is_deferred_futureEv:
	.fnstart
@ %bb.0:
	mov	r0, #1
	bx	lr
.Lfunc_end109:
	.size	_ZNKSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiE21_M_is_deferred_futureEv, .Lfunc_end109-_ZNKSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiE21_M_is_deferred_futureEv
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text._ZNKSt14__basic_futureIiE13_M_get_resultEv,"axG",%progbits,_ZNKSt14__basic_futureIiE13_M_get_resultEv,comdat
	.weak	_ZNKSt14__basic_futureIiE13_M_get_resultEv @ -- Begin function _ZNKSt14__basic_futureIiE13_M_get_resultEv
	.p2align	2
	.type	_ZNKSt14__basic_futureIiE13_M_get_resultEv,%function
	.code	32                              @ @_ZNKSt14__basic_futureIiE13_M_get_resultEv
_ZNKSt14__basic_futureIiE13_M_get_resultEv:
.Lfunc_begin41:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, lr}
	push	{r4, r5, r6, lr}
	.pad	#24
	sub	sp, sp, #24
	ldr	r4, [r0]
	cmp	r4, #0
	beq	.LBB110_8
@ %bb.1:
	mov	r5, r4
	ldr	r0, [r5], #8
	ldr	r1, [r0, #8]
	mov	r0, r4
	blx	r1
	ldr	r0, [r5]
	dmb	ish
	bic	r0, r0, #-2147483648
	cmp	r0, #1
	beq	.LBB110_5
@ %bb.2:
	mov	r6, #0
.LBB110_3:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r1, [r5]
	orr	r1, r1, #-2147483648
	strex	r2, r1, [r5]
	cmp	r2, #0
	bne	.LBB110_3
@ %bb.4:                                @   in Loop: Header=BB110_3 Depth=1
	orr	r2, r0, #-2147483648
	mov	r0, r5
	mov	r1, r5
	mov	r3, #0
	str	r6, [sp]
	str	r6, [sp, #4]
	str	r6, [sp, #8]
	str	r6, [sp, #12]
	bl	_ZNSt28__atomic_futex_unsigned_base19_M_futex_wait_untilEPjjbNSt6chrono8durationIxSt5ratioILx1ELx1EEEENS2_IxS3_ILx1ELx1000000000EEEE
	ldr	r1, [r5]
	cmp	r0, #0
	dmb	ish
	bicne	r0, r1, #-2147483648
	cmpne	r0, #1
	bne	.LBB110_3
.LBB110_5:
	ldr	r0, [r4, #4]
	ldr	r1, [r0, #4]
	cmp	r1, #0
	addeq	sp, sp, #24
	popeq	{r4, r5, r6, pc}
.LBB110_6:
	add	r4, sp, #20
	str	r1, [sp, #20]
	mov	r0, r4
	bl	_ZNSt15__exception_ptr13exception_ptr9_M_addrefEv
.Ltmp785:
	mov	r0, r4
	bl	_ZSt17rethrow_exceptionNSt15__exception_ptr13exception_ptrE
.Ltmp786:
@ %bb.7:
.LBB110_8:
	mov	r0, #3
	bl	_ZSt20__throw_future_errori
.LBB110_9:
.Ltmp787:
	ldr	r0, [sp, #20]
	cmp	r0, #0
	beq	.LBB110_11
@ %bb.10:
	add	r0, sp, #20
	bl	_ZNSt15__exception_ptr13exception_ptr10_M_releaseEv
.LBB110_11:
	bl	__cxa_end_cleanup
.Lfunc_end110:
	.size	_ZNKSt14__basic_futureIiE13_M_get_resultEv, .Lfunc_end110-_ZNKSt14__basic_futureIiE13_M_get_resultEv
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table110:
.Lexception41:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	255                             @ @TType Encoding = omit
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end41-.Lcst_begin41
.Lcst_begin41:
	.uleb128 .Lfunc_begin41-.Lfunc_begin41  @ >> Call Site 1 <<
	.uleb128 .Ltmp785-.Lfunc_begin41        @   Call between .Lfunc_begin41 and .Ltmp785
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp785-.Lfunc_begin41        @ >> Call Site 2 <<
	.uleb128 .Ltmp786-.Ltmp785              @   Call between .Ltmp785 and .Ltmp786
	.uleb128 .Ltmp787-.Lfunc_begin41        @     jumps to .Ltmp787
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp786-.Lfunc_begin41        @ >> Call Site 3 <<
	.uleb128 .Lfunc_end110-.Ltmp786         @   Call between .Ltmp786 and .Lfunc_end110
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end41:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZNSt14__basic_futureIiE6_ResetD2Ev,"axG",%progbits,_ZNSt14__basic_futureIiE6_ResetD2Ev,comdat
	.weak	_ZNSt14__basic_futureIiE6_ResetD2Ev @ -- Begin function _ZNSt14__basic_futureIiE6_ResetD2Ev
	.p2align	2
	.type	_ZNSt14__basic_futureIiE6_ResetD2Ev,%function
	.code	32                              @ @_ZNSt14__basic_futureIiE6_ResetD2Ev
_ZNSt14__basic_futureIiE6_ResetD2Ev:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r11, lr}
	push	{r4, r5, r6, r7, r11, lr}
	ldr	r1, [r0]
	mov	r2, #0
	ldr	r4, [r1, #4]
	str	r2, [r1]
	cmp	r4, #0
	str	r2, [r1, #4]
	beq	.LBB111_3
@ %bb.1:
	ldr	r6, .LCPI111_0
	add	r1, r4, #4
.LPC111_0:
	ldr	r6, [pc, r6]
	ldrb	r2, [r6]
	cmp	r2, #0
	beq	.LBB111_4
@ %bb.2:
	ldr	r2, [r1]
	sub	r3, r2, #1
	str	r3, [r1]
	cmp	r2, #1
	beq	.LBB111_7
.LBB111_3:
	pop	{r4, r5, r6, r7, r11, pc}
.LBB111_4:
	dmb	ish
.LBB111_5:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r1]
	sub	r3, r2, #1
	strex	r7, r3, [r1]
	cmp	r7, #0
	bne	.LBB111_5
@ %bb.6:
	dmb	ish
	cmp	r2, #1
	bne	.LBB111_3
.LBB111_7:
	mov	r7, r4
	mov	r5, r0
	ldr	r0, [r7], #8
	ldr	r1, [r0, #8]
	mov	r0, r4
	blx	r1
	ldrb	r0, [r6]
	cmp	r0, #0
	beq	.LBB111_9
@ %bb.8:
	ldr	r1, [r7]
	sub	r0, r1, #1
	str	r0, [r7]
	b	.LBB111_12
.LBB111_9:
	dmb	ish
.LBB111_10:                             @ =>This Inner Loop Header: Depth=1
	ldrex	r1, [r7]
	sub	r0, r1, #1
	strex	r2, r0, [r7]
	cmp	r2, #0
	bne	.LBB111_10
@ %bb.11:
	dmb	ish
.LBB111_12:
	mov	r0, r5
	cmp	r1, #1
	bne	.LBB111_3
@ %bb.13:
	ldr	r0, [r4]
	ldr	r1, [r0, #12]
	mov	r0, r4
	blx	r1
	mov	r0, r5
	pop	{r4, r5, r6, r7, r11, pc}
	.p2align	2
@ %bb.14:
.LCPI111_0:
.Ltmp982:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC111_0+8)-.Ltmp982)
.Lfunc_end111:
	.size	_ZNSt14__basic_futureIiE6_ResetD2Ev, .Lfunc_end111-_ZNSt14__basic_futureIiE6_ResetD2Ev
	.fnend
                                        @ -- End function
	.section	.text._ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev,"axG",%progbits,_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev,comdat
	.weak	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev @ -- Begin function _ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev
	.p2align	2
	.type	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev,%function
	.code	32                              @ @_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev
_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev:
	.fnstart
@ %bb.0:
	b	_ZdlPv
.Lfunc_end112:
	.size	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev, .Lfunc_end112-_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text._ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv,"axG",%progbits,_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv,comdat
	.weak	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv @ -- Begin function _ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv
	.p2align	2
	.type	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv,%function
	.code	32                              @ @_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv
_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv:
	.fnstart
@ %bb.0:
	ldr	r1, [r0, #12]!
	ldr	r1, [r1]
	bx	r1
.Lfunc_end113:
	.size	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv, .Lfunc_end113-_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv
	.fnend
                                        @ -- End function
	.section	.text._ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv,"axG",%progbits,_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv,comdat
	.weak	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv @ -- Begin function _ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv
	.p2align	2
	.type	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv,%function
	.code	32                              @ @_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv
_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv:
	.fnstart
@ %bb.0:
	b	_ZdlPv
.Lfunc_end114:
	.size	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv, .Lfunc_end114-_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv
	.fnend
                                        @ -- End function
	.section	.text._ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info,"axG",%progbits,_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info,comdat
	.weak	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info @ -- Begin function _ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info
	.p2align	2
	.type	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info,%function
	.code	32                              @ @_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info
_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info:
	.fnstart
@ %bb.0:
	.save	{r4, lr}
	push	{r4, lr}
	add	r4, r0, #12
	ldr	r0, .LCPI115_0
.LPC115_0:
	add	r0, pc, r0
	cmp	r1, r0
	beq	.LBB115_4
@ %bb.1:
	ldr	r2, [r1, #4]
	ldr	r0, .LCPI115_1
.LPC115_1:
	add	r0, pc, r0
	cmp	r2, r0
	beq	.LBB115_4
@ %bb.2:
	ldrb	r1, [r2]
	mov	r0, #0
	cmp	r1, #42
	popeq	{r4, pc}
.LBB115_3:
	ldr	r1, .LCPI115_2
	mov	r0, r2
.LPC115_2:
	add	r1, pc, r1
	bl	strcmp
	mov	r1, r0
	mov	r0, #0
	cmp	r1, #0
	moveq	r0, r4
	pop	{r4, pc}
.LBB115_4:
	mov	r0, r4
	pop	{r4, pc}
	.p2align	2
@ %bb.5:
.LCPI115_0:
	.long	_ZZNSt19_Sp_make_shared_tag5_S_tiEvE5__tag-(.LPC115_0+8)
.LCPI115_1:
	.long	_ZTSSt19_Sp_make_shared_tag-(.LPC115_1+8)
.LCPI115_2:
	.long	_ZTSSt19_Sp_make_shared_tag-(.LPC115_2+8)
.Lfunc_end115:
	.size	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info, .Lfunc_end115-_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text._ZNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE10_M_destroyEv,"axG",%progbits,_ZNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE10_M_destroyEv,comdat
	.weak	_ZNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE10_M_destroyEv @ -- Begin function _ZNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE10_M_destroyEv
	.p2align	2
	.type	_ZNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE10_M_destroyEv,%function
	.code	32                              @ @_ZNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE10_M_destroyEv
_ZNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE10_M_destroyEv:
	.fnstart
@ %bb.0:
	ldr	r1, [r0]
	ldr	r1, [r1, #8]
	bx	r1
.Lfunc_end116:
	.size	_ZNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE10_M_destroyEv, .Lfunc_end116-_ZNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE10_M_destroyEv
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text._ZNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev,"axG",%progbits,_ZNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev,comdat
	.weak	_ZNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev @ -- Begin function _ZNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev
	.p2align	2
	.type	_ZNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev,%function
	.code	32                              @ @_ZNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev
_ZNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev:
	.fnstart
@ %bb.0:
	ldr	r1, .LCPI117_0
.LPC117_0:
	add	r1, pc, r1
	add	r1, r1, #8
	str	r1, [r0]
	ldrb	r1, [r0, #32]
	cmp	r1, #0
	ldrne	r1, [r0, #8]
	addne	r2, r0, #16
	cmpne	r1, r2
	bne	.LBB117_2
@ %bb.1:
	b	_ZNSt13__future_base12_Result_baseD2Ev
.LBB117_2:
	.save	{r4, lr}
	push	{r4, lr}
	mov	r4, r0
	mov	r0, r1
	bl	_ZdlPv
	mov	r0, r4
	pop	{r4, lr}
	b	_ZNSt13__future_base12_Result_baseD2Ev
	.p2align	2
@ %bb.3:
.LCPI117_0:
	.long	_ZTVNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE-(.LPC117_0+8)
.Lfunc_end117:
	.size	_ZNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev, .Lfunc_end117-_ZNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev
	.fnend
                                        @ -- End function
	.section	.text._ZNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED0Ev,"axG",%progbits,_ZNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED0Ev,comdat
	.weak	_ZNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED0Ev @ -- Begin function _ZNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED0Ev
	.p2align	2
	.type	_ZNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED0Ev,%function
	.code	32                              @ @_ZNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED0Ev
_ZNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED0Ev:
	.fnstart
@ %bb.0:
	.save	{r4, lr}
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, .LCPI118_0
.LPC118_0:
	add	r0, pc, r0
	add	r0, r0, #8
	str	r0, [r4]
	ldrb	r0, [r4, #32]
	cmp	r0, #0
	ldrne	r0, [r4, #8]
	addne	r1, r4, #16
	cmpne	r0, r1
	beq	.LBB118_2
@ %bb.1:
	bl	_ZdlPv
.LBB118_2:
	mov	r0, r4
	bl	_ZNSt13__future_base12_Result_baseD2Ev
	pop	{r4, lr}
	b	_ZdlPv
	.p2align	2
@ %bb.3:
.LCPI118_0:
	.long	_ZTVNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE-(.LPC118_0+8)
.Lfunc_end118:
	.size	_ZNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED0Ev, .Lfunc_end118-_ZNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED0Ev
	.fnend
                                        @ -- End function
	.section	.text._ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOSD_EEE9_M_invokeERKSt9_Any_data,"axG",%progbits,_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOSD_EEE9_M_invokeERKSt9_Any_data,comdat
	.weak	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOSD_EEE9_M_invokeERKSt9_Any_data @ -- Begin function _ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOSD_EEE9_M_invokeERKSt9_Any_data
	.p2align	2
	.type	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOSD_EEE9_M_invokeERKSt9_Any_data,%function
	.code	32                              @ @_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOSD_EEE9_M_invokeERKSt9_Any_data
_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOSD_EEE9_M_invokeERKSt9_Any_data:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r11, lr}
	ldrd	r6, r7, [r1]
	mov	r4, r0
	mov	r8, r7
	mov	r5, r1
	ldr	r6, [r6, #8]
	add	r0, r6, #16
	str	r0, [r6, #8]
	ldr	r1, [r8], #8
	cmp	r1, r8
	beq	.LBB119_2
@ %bb.1:
	str	r1, [r6, #8]
	ldr	r0, [r8]
	str	r0, [r6, #16]
	b	.LBB119_3
.LBB119_2:
	ldr	r2, [r7, #4]
	add	r2, r2, #1
	bl	memcpy
.LBB119_3:
	ldr	r0, [r7, #4]
	mov	r9, #0
	str	r0, [r6, #12]
	mov	r0, #1
	strb	r9, [r7, #8]
	strb	r0, [r6, #32]
	ldr	r0, [r5]
	strd	r8, r9, [r7]
	ldr	r1, [r0, #8]
	str	r9, [r0, #8]
	str	r1, [r4]
	pop	{r4, r5, r6, r7, r8, r9, r11, pc}
.Lfunc_end119:
	.size	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOSD_EEE9_M_invokeERKSt9_Any_data, .Lfunc_end119-_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOSD_EEE9_M_invokeERKSt9_Any_data
	.fnend
                                        @ -- End function
	.section	.text._ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOSD_EEE10_M_managerERSt9_Any_dataRKSH_St18_Manager_operation,"axG",%progbits,_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOSD_EEE10_M_managerERSt9_Any_dataRKSH_St18_Manager_operation,comdat
	.weak	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOSD_EEE10_M_managerERSt9_Any_dataRKSH_St18_Manager_operation @ -- Begin function _ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOSD_EEE10_M_managerERSt9_Any_dataRKSH_St18_Manager_operation
	.p2align	2
	.type	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOSD_EEE10_M_managerERSt9_Any_dataRKSH_St18_Manager_operation,%function
	.code	32                              @ @_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOSD_EEE10_M_managerERSt9_Any_dataRKSH_St18_Manager_operation
_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOSD_EEE10_M_managerERSt9_Any_dataRKSH_St18_Manager_operation:
	.fnstart
@ %bb.0:
	cmp	r2, #2
	beq	.LBB120_5
@ %bb.1:
	cmp	r2, #1
	beq	.LBB120_4
@ %bb.2:
	cmp	r2, #0
	bne	.LBB120_6
@ %bb.3:
	ldr	r1, .LCPI120_0
.LPC120_0:
	add	r1, pc, r1
.LBB120_4:
	str	r1, [r0]
	mov	r0, #0
	bx	lr
.LBB120_5:
	ldrd	r2, r3, [r1]
	strd	r2, r3, [r0]
.LBB120_6:
	mov	r0, #0
	bx	lr
	.p2align	2
@ %bb.7:
.LCPI120_0:
	.long	_ZTINSt13__future_base13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOS7_EE-(.LPC120_0+8)
.Lfunc_end120:
	.size	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOSD_EEE10_M_managerERSt9_Any_dataRKSH_St18_Manager_operation, .Lfunc_end120-_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOSD_EEE10_M_managerERSt9_Any_dataRKSH_St18_Manager_operation
	.fnend
                                        @ -- End function
	.section	.text._ZNKSt14__basic_futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE13_M_get_resultEv,"axG",%progbits,_ZNKSt14__basic_futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE13_M_get_resultEv,comdat
	.weak	_ZNKSt14__basic_futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE13_M_get_resultEv @ -- Begin function _ZNKSt14__basic_futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE13_M_get_resultEv
	.p2align	2
	.type	_ZNKSt14__basic_futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE13_M_get_resultEv,%function
	.code	32                              @ @_ZNKSt14__basic_futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE13_M_get_resultEv
_ZNKSt14__basic_futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE13_M_get_resultEv:
.Lfunc_begin42:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, lr}
	push	{r4, r5, r6, lr}
	.pad	#24
	sub	sp, sp, #24
	ldr	r4, [r0]
	cmp	r4, #0
	beq	.LBB121_8
@ %bb.1:
	mov	r5, r4
	ldr	r0, [r5], #8
	ldr	r1, [r0, #8]
	mov	r0, r4
	blx	r1
	ldr	r0, [r5]
	dmb	ish
	bic	r0, r0, #-2147483648
	cmp	r0, #1
	beq	.LBB121_5
@ %bb.2:
	mov	r6, #0
.LBB121_3:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r1, [r5]
	orr	r1, r1, #-2147483648
	strex	r2, r1, [r5]
	cmp	r2, #0
	bne	.LBB121_3
@ %bb.4:                                @   in Loop: Header=BB121_3 Depth=1
	orr	r2, r0, #-2147483648
	mov	r0, r5
	mov	r1, r5
	mov	r3, #0
	str	r6, [sp]
	str	r6, [sp, #4]
	str	r6, [sp, #8]
	str	r6, [sp, #12]
	bl	_ZNSt28__atomic_futex_unsigned_base19_M_futex_wait_untilEPjjbNSt6chrono8durationIxSt5ratioILx1ELx1EEEENS2_IxS3_ILx1ELx1000000000EEEE
	ldr	r1, [r5]
	cmp	r0, #0
	dmb	ish
	bicne	r0, r1, #-2147483648
	cmpne	r0, #1
	bne	.LBB121_3
.LBB121_5:
	ldr	r0, [r4, #4]
	ldr	r1, [r0, #4]
	cmp	r1, #0
	addeq	sp, sp, #24
	popeq	{r4, r5, r6, pc}
.LBB121_6:
	add	r4, sp, #20
	str	r1, [sp, #20]
	mov	r0, r4
	bl	_ZNSt15__exception_ptr13exception_ptr9_M_addrefEv
.Ltmp788:
	mov	r0, r4
	bl	_ZSt17rethrow_exceptionNSt15__exception_ptr13exception_ptrE
.Ltmp789:
@ %bb.7:
.LBB121_8:
	mov	r0, #3
	bl	_ZSt20__throw_future_errori
.LBB121_9:
.Ltmp790:
	ldr	r0, [sp, #20]
	cmp	r0, #0
	beq	.LBB121_11
@ %bb.10:
	add	r0, sp, #20
	bl	_ZNSt15__exception_ptr13exception_ptr10_M_releaseEv
.LBB121_11:
	bl	__cxa_end_cleanup
.Lfunc_end121:
	.size	_ZNKSt14__basic_futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE13_M_get_resultEv, .Lfunc_end121-_ZNKSt14__basic_futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE13_M_get_resultEv
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table121:
.Lexception42:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	255                             @ @TType Encoding = omit
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end42-.Lcst_begin42
.Lcst_begin42:
	.uleb128 .Lfunc_begin42-.Lfunc_begin42  @ >> Call Site 1 <<
	.uleb128 .Ltmp788-.Lfunc_begin42        @   Call between .Lfunc_begin42 and .Ltmp788
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp788-.Lfunc_begin42        @ >> Call Site 2 <<
	.uleb128 .Ltmp789-.Ltmp788              @   Call between .Ltmp788 and .Ltmp789
	.uleb128 .Ltmp790-.Lfunc_begin42        @     jumps to .Ltmp790
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp789-.Lfunc_begin42        @ >> Call Site 3 <<
	.uleb128 .Lfunc_end121-.Ltmp789         @   Call between .Ltmp789 and .Lfunc_end121
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end42:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZNSt14__basic_futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE6_ResetD2Ev,"axG",%progbits,_ZNSt14__basic_futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE6_ResetD2Ev,comdat
	.weak	_ZNSt14__basic_futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE6_ResetD2Ev @ -- Begin function _ZNSt14__basic_futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE6_ResetD2Ev
	.p2align	2
	.type	_ZNSt14__basic_futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE6_ResetD2Ev,%function
	.code	32                              @ @_ZNSt14__basic_futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE6_ResetD2Ev
_ZNSt14__basic_futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE6_ResetD2Ev:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r11, lr}
	push	{r4, r5, r6, r7, r11, lr}
	ldr	r1, [r0]
	mov	r2, #0
	ldr	r4, [r1, #4]
	str	r2, [r1]
	cmp	r4, #0
	str	r2, [r1, #4]
	beq	.LBB122_3
@ %bb.1:
	ldr	r6, .LCPI122_0
	add	r1, r4, #4
.LPC122_0:
	ldr	r6, [pc, r6]
	ldrb	r2, [r6]
	cmp	r2, #0
	beq	.LBB122_4
@ %bb.2:
	ldr	r2, [r1]
	sub	r3, r2, #1
	str	r3, [r1]
	cmp	r2, #1
	beq	.LBB122_7
.LBB122_3:
	pop	{r4, r5, r6, r7, r11, pc}
.LBB122_4:
	dmb	ish
.LBB122_5:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r1]
	sub	r3, r2, #1
	strex	r7, r3, [r1]
	cmp	r7, #0
	bne	.LBB122_5
@ %bb.6:
	dmb	ish
	cmp	r2, #1
	bne	.LBB122_3
.LBB122_7:
	mov	r7, r4
	mov	r5, r0
	ldr	r0, [r7], #8
	ldr	r1, [r0, #8]
	mov	r0, r4
	blx	r1
	ldrb	r0, [r6]
	cmp	r0, #0
	beq	.LBB122_9
@ %bb.8:
	ldr	r1, [r7]
	sub	r0, r1, #1
	str	r0, [r7]
	b	.LBB122_12
.LBB122_9:
	dmb	ish
.LBB122_10:                             @ =>This Inner Loop Header: Depth=1
	ldrex	r1, [r7]
	sub	r0, r1, #1
	strex	r2, r0, [r7]
	cmp	r2, #0
	bne	.LBB122_10
@ %bb.11:
	dmb	ish
.LBB122_12:
	mov	r0, r5
	cmp	r1, #1
	bne	.LBB122_3
@ %bb.13:
	ldr	r0, [r4]
	ldr	r1, [r0, #12]
	mov	r0, r4
	blx	r1
	mov	r0, r5
	pop	{r4, r5, r6, r7, r11, pc}
	.p2align	2
@ %bb.14:
.LCPI122_0:
.Ltmp983:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC122_0+8)-.Ltmp983)
.Lfunc_end122:
	.size	_ZNSt14__basic_futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE6_ResetD2Ev, .Lfunc_end122-_ZNSt14__basic_futureINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE6_ResetD2Ev
	.fnend
                                        @ -- End function
	.text
	.p2align	2                               @ -- Begin function _ZStL19__create_task_stateIFiiEZ4mainE3$_4SaIiEESt10shared_ptrINSt13__future_base16_Task_state_baseIT_EEEOT0_RKT1_
	.type	_ZStL19__create_task_stateIFiiEZ4mainE3$_4SaIiEESt10shared_ptrINSt13__future_base16_Task_state_baseIT_EEEOT0_RKT1_,%function
	.code	32                              @ @"_ZStL19__create_task_stateIFiiEZ4mainE3$_4SaIiEESt10shared_ptrINSt13__future_base16_Task_state_baseIT_EEEOT0_RKT1_"
_ZStL19__create_task_stateIFiiEZ4mainE3$_4SaIiEESt10shared_ptrINSt13__future_base16_Task_state_baseIT_EEEOT0_RKT1_:
.Lfunc_begin43:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, lr}
	push	{r4, r5, r6, lr}
	mov	r4, r0
	mov	r0, #40
	bl	_Znwj
	mov	r5, r0
	mov	r1, #0
	str	r1, [r5, #28]
	mov	r0, #1
	strb	r1, [r5, #24]
	mov	r6, r5
	str	r1, [r5, #16]
	str	r1, [r5, #20]
	ldr	r1, .LCPI123_0
	str	r0, [r5, #4]
.LPC123_0:
	add	r1, pc, r1
	str	r0, [r5, #8]
	add	r1, r1, #8
	str	r1, [r5]
	ldr	r0, .LCPI123_1
.LPC123_1:
	add	r0, pc, r0
	add	r0, r0, #8
	str	r0, [r6, #12]!
.Ltmp791:
	mov	r0, #16
	bl	_Znwj
.Ltmp792:
@ %bb.1:
.Ltmp794:
	bl	_ZNSt13__future_base12_Result_baseC2Ev
.Ltmp795:
@ %bb.2:
	mov	r1, #0
	str	r6, [r4]
	strb	r1, [r0, #12]
	str	r0, [r5, #32]
	str	r5, [r4, #4]
	ldr	r1, .LCPI123_2
.LPC123_2:
	add	r1, pc, r1
	add	r1, r1, #8
	str	r1, [r0]
	ldr	r0, .LCPI123_3
.LPC123_3:
	add	r0, pc, r0
	add	r0, r0, #8
	str	r0, [r5, #12]
	pop	{r4, r5, r6, pc}
.LBB123_3:
.Ltmp796:
	bl	__clang_call_terminate
.LBB123_4:
.Ltmp793:
	mov	r0, r6
	bl	_ZNSt13__future_base13_State_baseV2D2Ev
	mov	r0, r5
	bl	_ZdlPv
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.5:
.LCPI123_0:
	.long	_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE-(.LPC123_0+8)
.LCPI123_1:
	.long	_ZTVNSt13__future_base16_Task_state_baseIFiiEEE-(.LPC123_1+8)
.LCPI123_2:
	.long	_ZTVNSt13__future_base7_ResultIiEE-(.LPC123_2+8)
.LCPI123_3:
	.long	_ZTVNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEE-(.LPC123_3+8)
.Lfunc_end123:
	.size	_ZStL19__create_task_stateIFiiEZ4mainE3$_4SaIiEESt10shared_ptrINSt13__future_base16_Task_state_baseIT_EEEOT0_RKT1_, .Lfunc_end123-_ZStL19__create_task_stateIFiiEZ4mainE3$_4SaIiEESt10shared_ptrINSt13__future_base16_Task_state_baseIT_EEEOT0_RKT1_
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table123:
.Lexception43:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	0                               @ @TType Encoding = absptr
	.uleb128 .Lttbase25-.Lttbaseref25
.Lttbaseref25:
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end43-.Lcst_begin43
.Lcst_begin43:
	.uleb128 .Lfunc_begin43-.Lfunc_begin43  @ >> Call Site 1 <<
	.uleb128 .Ltmp791-.Lfunc_begin43        @   Call between .Lfunc_begin43 and .Ltmp791
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp791-.Lfunc_begin43        @ >> Call Site 2 <<
	.uleb128 .Ltmp792-.Ltmp791              @   Call between .Ltmp791 and .Ltmp792
	.uleb128 .Ltmp793-.Lfunc_begin43        @     jumps to .Ltmp793
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp794-.Lfunc_begin43        @ >> Call Site 3 <<
	.uleb128 .Ltmp795-.Ltmp794              @   Call between .Ltmp794 and .Ltmp795
	.uleb128 .Ltmp796-.Lfunc_begin43        @     jumps to .Ltmp796
	.byte	1                               @   On action: 1
	.uleb128 .Ltmp795-.Lfunc_begin43        @ >> Call Site 4 <<
	.uleb128 .Lfunc_end123-.Ltmp795         @   Call between .Ltmp795 and .Lfunc_end123
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end43:
	.byte	1                               @ >> Action Record 1 <<
                                        @   Catch TypeInfo 1
	.byte	0                               @   No further actions
	.p2align	2
                                        @ >> Catch TypeInfos <<
	.long	0                               @ TypeInfo 1
.Lttbase25:
	.p2align	2
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EED2Ev
	.type	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EED2Ev,%function
	.code	32                              @ @"_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EED2Ev"
_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EED2Ev:
	.fnstart
@ %bb.0:
	bx	lr
.Lfunc_end124:
	.size	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EED2Ev, .Lfunc_end124-_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EED2Ev
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EED0Ev
	.type	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EED0Ev,%function
	.code	32                              @ @"_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EED0Ev"
_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EED0Ev:
	.fnstart
@ %bb.0:
	b	_ZdlPv
.Lfunc_end125:
	.size	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EED0Ev, .Lfunc_end125-_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EED0Ev
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv
	.type	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv,%function
	.code	32                              @ @"_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv"
_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv:
.Lfunc_begin44:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r11, lr}
	push	{r4, r5, r11, lr}
	mov	r4, r0
	ldr	r0, .LCPI126_0
.LPC126_0:
	add	r0, pc, r0
	add	r0, r0, #8
	str	r0, [r4, #12]
	ldr	r0, [r4, #32]
	cmp	r0, #0
	beq	.LBB126_2
@ %bb.1:
	ldr	r1, [r0]
	ldr	r1, [r1]
.Ltmp797:
	blx	r1
.Ltmp798:
.LBB126_2:
	mov	r5, #0
	str	r5, [r4, #32]
	ldr	r0, .LCPI126_1
.LPC126_1:
	add	r0, pc, r0
	add	r0, r0, #8
	str	r0, [r4, #12]
	ldr	r0, [r4, #16]
	cmp	r0, #0
	beq	.LBB126_4
@ %bb.3:
	ldr	r1, [r0]
	ldr	r1, [r1]
.Ltmp800:
	blx	r1
.Ltmp801:
.LBB126_4:
	str	r5, [r4, #16]
	pop	{r4, r5, r11, pc}
.LBB126_5:
.Ltmp802:
	bl	__clang_call_terminate
.LBB126_6:
.Ltmp799:
	bl	__clang_call_terminate
	.p2align	2
@ %bb.7:
.LCPI126_0:
	.long	_ZTVNSt13__future_base16_Task_state_baseIFiiEEE-(.LPC126_0+8)
.LCPI126_1:
	.long	_ZTVNSt13__future_base13_State_baseV2E-(.LPC126_1+8)
.Lfunc_end126:
	.size	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv, .Lfunc_end126-_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table126:
.Lexception44:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	0                               @ @TType Encoding = absptr
	.uleb128 .Lttbase26-.Lttbaseref26
.Lttbaseref26:
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end44-.Lcst_begin44
.Lcst_begin44:
	.uleb128 .Ltmp797-.Lfunc_begin44        @ >> Call Site 1 <<
	.uleb128 .Ltmp798-.Ltmp797              @   Call between .Ltmp797 and .Ltmp798
	.uleb128 .Ltmp799-.Lfunc_begin44        @     jumps to .Ltmp799
	.byte	1                               @   On action: 1
	.uleb128 .Ltmp800-.Lfunc_begin44        @ >> Call Site 2 <<
	.uleb128 .Ltmp801-.Ltmp800              @   Call between .Ltmp800 and .Ltmp801
	.uleb128 .Ltmp802-.Lfunc_begin44        @     jumps to .Ltmp802
	.byte	1                               @   On action: 1
.Lcst_end44:
	.byte	1                               @ >> Action Record 1 <<
                                        @   Catch TypeInfo 1
	.byte	0                               @   No further actions
	.p2align	2
                                        @ >> Catch TypeInfos <<
	.long	0                               @ TypeInfo 1
.Lttbase26:
	.p2align	2
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv
	.type	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv,%function
	.code	32                              @ @"_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv"
_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv:
	.fnstart
@ %bb.0:
	b	_ZdlPv
.Lfunc_end127:
	.size	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv, .Lfunc_end127-_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info
	.type	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info,%function
	.code	32                              @ @"_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info"
_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info:
	.fnstart
@ %bb.0:
	.save	{r4, lr}
	push	{r4, lr}
	add	r4, r0, #12
	ldr	r0, .LCPI128_0
.LPC128_0:
	add	r0, pc, r0
	cmp	r1, r0
	beq	.LBB128_4
@ %bb.1:
	ldr	r2, [r1, #4]
	ldr	r0, .LCPI128_1
.LPC128_1:
	add	r0, pc, r0
	cmp	r2, r0
	beq	.LBB128_4
@ %bb.2:
	ldrb	r1, [r2]
	mov	r0, #0
	cmp	r1, #42
	popeq	{r4, pc}
.LBB128_3:
	ldr	r1, .LCPI128_2
	mov	r0, r2
.LPC128_2:
	add	r1, pc, r1
	bl	strcmp
	mov	r1, r0
	mov	r0, #0
	cmp	r1, #0
	moveq	r0, r4
	pop	{r4, pc}
.LBB128_4:
	mov	r0, r4
	pop	{r4, pc}
	.p2align	2
@ %bb.5:
.LCPI128_0:
	.long	_ZZNSt19_Sp_make_shared_tag5_S_tiEvE5__tag-(.LPC128_0+8)
.LCPI128_1:
	.long	_ZTSSt19_Sp_make_shared_tag-(.LPC128_1+8)
.LCPI128_2:
	.long	_ZTSSt19_Sp_make_shared_tag-(.LPC128_2+8)
.Lfunc_end128:
	.size	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info, .Lfunc_end128-_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEED2Ev
	.type	_ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEED2Ev,%function
	.code	32                              @ @"_ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEED2Ev"
_ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEED2Ev:
.Lfunc_begin45:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r11, lr}
	push	{r4, r5, r11, lr}
	mov	r4, r0
	ldr	r0, .LCPI129_0
.LPC129_0:
	add	r0, pc, r0
	add	r0, r0, #8
	str	r0, [r4]
	ldr	r0, [r4, #20]
	cmp	r0, #0
	beq	.LBB129_2
@ %bb.1:
	ldr	r1, [r0]
	ldr	r1, [r1]
.Ltmp803:
	blx	r1
.Ltmp804:
.LBB129_2:
	mov	r5, #0
	str	r5, [r4, #20]
	ldr	r0, .LCPI129_1
.LPC129_1:
	add	r0, pc, r0
	add	r0, r0, #8
	str	r0, [r4]
	ldr	r0, [r4, #4]
	cmp	r0, #0
	beq	.LBB129_4
@ %bb.3:
	ldr	r1, [r0]
	ldr	r1, [r1]
.Ltmp806:
	blx	r1
.Ltmp807:
.LBB129_4:
	mov	r0, r4
	str	r5, [r4, #4]
	pop	{r4, r5, r11, pc}
.LBB129_5:
.Ltmp808:
	bl	__clang_call_terminate
.LBB129_6:
.Ltmp805:
	bl	__clang_call_terminate
	.p2align	2
@ %bb.7:
.LCPI129_0:
	.long	_ZTVNSt13__future_base16_Task_state_baseIFiiEEE-(.LPC129_0+8)
.LCPI129_1:
	.long	_ZTVNSt13__future_base13_State_baseV2E-(.LPC129_1+8)
.Lfunc_end129:
	.size	_ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEED2Ev, .Lfunc_end129-_ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEED2Ev
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table129:
.Lexception45:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	0                               @ @TType Encoding = absptr
	.uleb128 .Lttbase27-.Lttbaseref27
.Lttbaseref27:
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end45-.Lcst_begin45
.Lcst_begin45:
	.uleb128 .Ltmp803-.Lfunc_begin45        @ >> Call Site 1 <<
	.uleb128 .Ltmp804-.Ltmp803              @   Call between .Ltmp803 and .Ltmp804
	.uleb128 .Ltmp805-.Lfunc_begin45        @     jumps to .Ltmp805
	.byte	1                               @   On action: 1
	.uleb128 .Ltmp806-.Lfunc_begin45        @ >> Call Site 2 <<
	.uleb128 .Ltmp807-.Ltmp806              @   Call between .Ltmp806 and .Ltmp807
	.uleb128 .Ltmp808-.Lfunc_begin45        @     jumps to .Ltmp808
	.byte	1                               @   On action: 1
.Lcst_end45:
	.byte	1                               @ >> Action Record 1 <<
                                        @   Catch TypeInfo 1
	.byte	0                               @   No further actions
	.p2align	2
                                        @ >> Catch TypeInfos <<
	.long	0                               @ TypeInfo 1
.Lttbase27:
	.p2align	2
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEED0Ev
	.type	_ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEED0Ev,%function
	.code	32                              @ @"_ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEED0Ev"
_ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEED0Ev:
.Lfunc_begin46:
	.fnstart
@ %bb.0:
	.save	{r4, lr}
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, .LCPI130_0
.LPC130_0:
	add	r0, pc, r0
	add	r0, r0, #8
	str	r0, [r4]
	ldr	r0, [r4, #20]
	cmp	r0, #0
	beq	.LBB130_2
@ %bb.1:
	ldr	r1, [r0]
	ldr	r1, [r1]
.Ltmp809:
	blx	r1
.Ltmp810:
.LBB130_2:
	mov	r0, #0
	str	r0, [r4, #20]
	ldr	r0, .LCPI130_1
.LPC130_1:
	add	r0, pc, r0
	add	r0, r0, #8
	str	r0, [r4]
	ldr	r0, [r4, #4]
	cmp	r0, #0
	beq	.LBB130_4
@ %bb.3:
	ldr	r1, [r0]
	ldr	r1, [r1]
.Ltmp812:
	blx	r1
.Ltmp813:
.LBB130_4:
	mov	r0, r4
	pop	{r4, lr}
	b	_ZdlPv
.LBB130_5:
.Ltmp814:
	bl	__clang_call_terminate
.LBB130_6:
.Ltmp811:
	bl	__clang_call_terminate
	.p2align	2
@ %bb.7:
.LCPI130_0:
	.long	_ZTVNSt13__future_base16_Task_state_baseIFiiEEE-(.LPC130_0+8)
.LCPI130_1:
	.long	_ZTVNSt13__future_base13_State_baseV2E-(.LPC130_1+8)
.Lfunc_end130:
	.size	_ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEED0Ev, .Lfunc_end130-_ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEED0Ev
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table130:
.Lexception46:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	0                               @ @TType Encoding = absptr
	.uleb128 .Lttbase28-.Lttbaseref28
.Lttbaseref28:
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end46-.Lcst_begin46
.Lcst_begin46:
	.uleb128 .Ltmp809-.Lfunc_begin46        @ >> Call Site 1 <<
	.uleb128 .Ltmp810-.Ltmp809              @   Call between .Ltmp809 and .Ltmp810
	.uleb128 .Ltmp811-.Lfunc_begin46        @     jumps to .Ltmp811
	.byte	1                               @   On action: 1
	.uleb128 .Ltmp812-.Lfunc_begin46        @ >> Call Site 2 <<
	.uleb128 .Ltmp813-.Ltmp812              @   Call between .Ltmp812 and .Ltmp813
	.uleb128 .Ltmp814-.Lfunc_begin46        @     jumps to .Ltmp814
	.byte	1                               @   On action: 1
.Lcst_end46:
	.byte	1                               @ >> Action Record 1 <<
                                        @   Catch TypeInfo 1
	.byte	0                               @   No further actions
	.p2align	2
                                        @ >> Catch TypeInfos <<
	.long	0                               @ TypeInfo 1
.Lttbase28:
	.p2align	2
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOi
	.type	_ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOi,%function
	.code	32                              @ @"_ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOi"
_ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOi:
.Lfunc_begin47:
	.fnstart
@ %bb.0:
	.save	{r11, lr}
	push	{r11, lr}
	.pad	#24
	sub	sp, sp, #24
	str	r1, [sp, #20]
	str	r0, [sp, #16]
	ldr	r1, .LCPI131_0
.LPC131_0:
	add	r1, pc, r1
	str	r1, [sp, #12]
	add	r1, sp, #16
	str	r1, [sp, #4]
	ldr	r1, .LCPI131_1
.LPC131_1:
	add	r1, pc, r1
	str	r1, [sp, #8]
	add	r1, r0, #20
	str	r1, [sp]
.Ltmp815:
	mov	r1, sp
	mov	r2, #0
	bl	_ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb
.Ltmp816:
@ %bb.1:
	ldr	r3, [sp, #8]
	cmp	r3, #0
	beq	.LBB131_3
@ %bb.2:
.Ltmp821:
	mov	r0, sp
	mov	r2, #3
	mov	r1, r0
	blx	r3
.Ltmp822:
.LBB131_3:
	add	sp, sp, #24
	pop	{r11, pc}
.LBB131_4:
.Ltmp823:
	bl	__clang_call_terminate
.LBB131_5:
.Ltmp817:
	ldr	r3, [sp, #8]
	cmp	r3, #0
	beq	.LBB131_7
@ %bb.6:
.Ltmp818:
	mov	r0, sp
	mov	r2, #3
	mov	r1, r0
	blx	r3
.Ltmp819:
.LBB131_7:
	bl	__cxa_end_cleanup
.LBB131_8:
.Ltmp820:
	bl	__clang_call_terminate
	.p2align	2
@ %bb.9:
.LCPI131_0:
	.long	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_EZNS1_11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOiEUlvE_iEEE9_M_invokeERKSt9_Any_data-(.LPC131_0+8)
.LCPI131_1:
	.long	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_EZNS1_11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOiEUlvE_iEEE10_M_managerERSt9_Any_dataRKSJ_St18_Manager_operation-(.LPC131_1+8)
.Lfunc_end131:
	.size	_ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOi, .Lfunc_end131-_ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOi
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table131:
.Lexception47:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	0                               @ @TType Encoding = absptr
	.uleb128 .Lttbase29-.Lttbaseref29
.Lttbaseref29:
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end47-.Lcst_begin47
.Lcst_begin47:
	.uleb128 .Ltmp815-.Lfunc_begin47        @ >> Call Site 1 <<
	.uleb128 .Ltmp816-.Ltmp815              @   Call between .Ltmp815 and .Ltmp816
	.uleb128 .Ltmp817-.Lfunc_begin47        @     jumps to .Ltmp817
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp821-.Lfunc_begin47        @ >> Call Site 2 <<
	.uleb128 .Ltmp822-.Ltmp821              @   Call between .Ltmp821 and .Ltmp822
	.uleb128 .Ltmp823-.Lfunc_begin47        @     jumps to .Ltmp823
	.byte	1                               @   On action: 1
	.uleb128 .Ltmp818-.Lfunc_begin47        @ >> Call Site 3 <<
	.uleb128 .Ltmp819-.Ltmp818              @   Call between .Ltmp818 and .Ltmp819
	.uleb128 .Ltmp820-.Lfunc_begin47        @     jumps to .Ltmp820
	.byte	1                               @   On action: 1
	.uleb128 .Ltmp819-.Lfunc_begin47        @ >> Call Site 4 <<
	.uleb128 .Lfunc_end131-.Ltmp819         @   Call between .Ltmp819 and .Lfunc_end131
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end47:
	.byte	1                               @ >> Action Record 1 <<
                                        @   Catch TypeInfo 1
	.byte	0                               @   No further actions
	.p2align	2
                                        @ >> Catch TypeInfos <<
	.long	0                               @ TypeInfo 1
.Lttbase29:
	.p2align	2
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS_13_State_baseV2EE
	.type	_ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS_13_State_baseV2EE,%function
	.code	32                              @ @"_ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS_13_State_baseV2EE"
_ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS_13_State_baseV2EE:
.Lfunc_begin48:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r11, lr}
	push	{r4, r5, r11, lr}
	.pad	#32
	sub	sp, sp, #32
	mov	r3, #0
	ldrd	r4, r5, [r2]
	str	r3, [r2]
	str	r3, [r2, #4]
	str	r1, [sp, #28]
	str	r0, [sp, #24]
	ldr	r1, .LCPI132_0
.LPC132_0:
	add	r1, pc, r1
	str	r1, [sp, #20]
	add	r1, sp, #24
	str	r1, [sp, #12]
	ldr	r1, .LCPI132_1
	stm	sp, {r4, r5}
.LPC132_1:
	add	r1, pc, r1
	str	r1, [sp, #16]
	add	r1, r0, #20
	str	r1, [sp, #8]
.Ltmp824:
	add	r1, sp, #8
	mov	r2, sp
	bl	_ZNSt13__future_base13_State_baseV221_M_set_delayed_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEESt8weak_ptrIS0_E
.Ltmp825:
@ %bb.1:
	ldr	r0, [sp, #4]
	cmp	r0, #0
	beq	.LBB132_5
@ %bb.2:
	ldr	r2, .LCPI132_2
	add	r1, r0, #8
.LPC132_2:
	ldr	r2, [pc, r2]
	ldrb	r2, [r2]
	cmp	r2, #0
	beq	.LBB132_8
@ %bb.3:
	ldr	r2, [r1]
	sub	r3, r2, #1
	str	r3, [r1]
	cmp	r2, #1
	bne	.LBB132_5
.LBB132_4:
	ldr	r1, [r0]
	ldr	r1, [r1, #12]
	blx	r1
.LBB132_5:
	ldr	r3, [sp, #16]
	cmp	r3, #0
	beq	.LBB132_7
@ %bb.6:
.Ltmp830:
	add	r0, sp, #8
	mov	r2, #3
	mov	r1, r0
	blx	r3
.Ltmp831:
.LBB132_7:
	add	sp, sp, #32
	pop	{r4, r5, r11, pc}
.LBB132_8:
	dmb	ish
.LBB132_9:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r1]
	sub	r3, r2, #1
	strex	r5, r3, [r1]
	cmp	r5, #0
	bne	.LBB132_9
@ %bb.10:
	dmb	ish
	cmp	r2, #1
	beq	.LBB132_4
	b	.LBB132_5
.LBB132_11:
.Ltmp832:
	bl	__clang_call_terminate
.LBB132_12:
.Ltmp826:
	ldr	r0, [sp, #4]
	cmp	r0, #0
	beq	.LBB132_20
@ %bb.13:
	ldr	r2, .LCPI132_3
	add	r1, r0, #8
.LPC132_3:
	ldr	r2, [pc, r2]
	ldrb	r2, [r2]
	cmp	r2, #0
	bne	.LBB132_17
@ %bb.14:
	dmb	ish
.LBB132_15:                             @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r1]
	sub	r3, r2, #1
	strex	r5, r3, [r1]
	cmp	r5, #0
	bne	.LBB132_15
@ %bb.16:
	dmb	ish
	b	.LBB132_18
.LBB132_17:
	ldr	r2, [r1]
	sub	r3, r2, #1
	str	r3, [r1]
.LBB132_18:
	cmp	r2, #1
	bne	.LBB132_20
@ %bb.19:
	ldr	r1, [r0]
	ldr	r1, [r1, #12]
	blx	r1
.LBB132_20:
	ldr	r3, [sp, #16]
	cmp	r3, #0
	beq	.LBB132_22
@ %bb.21:
.Ltmp827:
	add	r0, sp, #8
	mov	r2, #3
	mov	r1, r0
	blx	r3
.Ltmp828:
.LBB132_22:
	bl	__cxa_end_cleanup
.LBB132_23:
.Ltmp829:
	bl	__clang_call_terminate
	.p2align	2
@ %bb.24:
.LCPI132_0:
	.long	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_EZNS1_11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS1_13_State_baseV2EEEUlvE_iEEE9_M_invokeERKSt9_Any_data-(.LPC132_0+8)
.LCPI132_1:
	.long	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_EZNS1_11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS1_13_State_baseV2EEEUlvE_iEEE10_M_managerERSt9_Any_dataRKSM_St18_Manager_operation-(.LPC132_1+8)
.LCPI132_2:
.Ltmp984:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC132_2+8)-.Ltmp984)
.LCPI132_3:
.Ltmp985:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC132_3+8)-.Ltmp985)
.Lfunc_end132:
	.size	_ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS_13_State_baseV2EE, .Lfunc_end132-_ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS_13_State_baseV2EE
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table132:
.Lexception48:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	0                               @ @TType Encoding = absptr
	.uleb128 .Lttbase30-.Lttbaseref30
.Lttbaseref30:
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end48-.Lcst_begin48
.Lcst_begin48:
	.uleb128 .Ltmp824-.Lfunc_begin48        @ >> Call Site 1 <<
	.uleb128 .Ltmp825-.Ltmp824              @   Call between .Ltmp824 and .Ltmp825
	.uleb128 .Ltmp826-.Lfunc_begin48        @     jumps to .Ltmp826
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp825-.Lfunc_begin48        @ >> Call Site 2 <<
	.uleb128 .Ltmp830-.Ltmp825              @   Call between .Ltmp825 and .Ltmp830
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp830-.Lfunc_begin48        @ >> Call Site 3 <<
	.uleb128 .Ltmp831-.Ltmp830              @   Call between .Ltmp830 and .Ltmp831
	.uleb128 .Ltmp832-.Lfunc_begin48        @     jumps to .Ltmp832
	.byte	1                               @   On action: 1
	.uleb128 .Ltmp831-.Lfunc_begin48        @ >> Call Site 4 <<
	.uleb128 .Ltmp827-.Ltmp831              @   Call between .Ltmp831 and .Ltmp827
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp827-.Lfunc_begin48        @ >> Call Site 5 <<
	.uleb128 .Ltmp828-.Ltmp827              @   Call between .Ltmp827 and .Ltmp828
	.uleb128 .Ltmp829-.Lfunc_begin48        @     jumps to .Ltmp829
	.byte	1                               @   On action: 1
	.uleb128 .Ltmp828-.Lfunc_begin48        @ >> Call Site 6 <<
	.uleb128 .Lfunc_end132-.Ltmp828         @   Call between .Ltmp828 and .Lfunc_end132
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end48:
	.byte	1                               @ >> Action Record 1 <<
                                        @   Catch TypeInfo 1
	.byte	0                               @   No further actions
	.p2align	2
                                        @ >> Catch TypeInfos <<
	.long	0                               @ TypeInfo 1
.Lttbase30:
	.p2align	2
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEE8_M_resetEv
	.type	_ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEE8_M_resetEv,%function
	.code	32                              @ @"_ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEE8_M_resetEv"
_ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEE8_M_resetEv:
	.fnstart
@ %bb.0:
	.save	{r11, lr}
	push	{r11, lr}
	bl	_ZStL19__create_task_stateIFiiEZ4mainE3$_4SaIiEESt10shared_ptrINSt13__future_base16_Task_state_baseIT_EEEOT0_RKT1_
	pop	{r11, pc}
.Lfunc_end133:
	.size	_ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEE8_M_resetEv, .Lfunc_end133-_ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEE8_M_resetEv
	.fnend
                                        @ -- End function
	.section	.text._ZNSt13__future_base16_Task_state_baseIFiiEED2Ev,"axG",%progbits,_ZNSt13__future_base16_Task_state_baseIFiiEED2Ev,comdat
	.weak	_ZNSt13__future_base16_Task_state_baseIFiiEED2Ev @ -- Begin function _ZNSt13__future_base16_Task_state_baseIFiiEED2Ev
	.p2align	2
	.type	_ZNSt13__future_base16_Task_state_baseIFiiEED2Ev,%function
	.code	32                              @ @_ZNSt13__future_base16_Task_state_baseIFiiEED2Ev
_ZNSt13__future_base16_Task_state_baseIFiiEED2Ev:
.Lfunc_begin49:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r11, lr}
	push	{r4, r5, r11, lr}
	mov	r4, r0
	ldr	r0, .LCPI134_0
.LPC134_0:
	add	r0, pc, r0
	add	r0, r0, #8
	str	r0, [r4]
	ldr	r0, [r4, #20]
	cmp	r0, #0
	beq	.LBB134_2
@ %bb.1:
	ldr	r1, [r0]
	ldr	r1, [r1]
.Ltmp833:
	blx	r1
.Ltmp834:
.LBB134_2:
	mov	r5, #0
	str	r5, [r4, #20]
	ldr	r0, .LCPI134_1
.LPC134_1:
	add	r0, pc, r0
	add	r0, r0, #8
	str	r0, [r4]
	ldr	r0, [r4, #4]
	cmp	r0, #0
	beq	.LBB134_4
@ %bb.3:
	ldr	r1, [r0]
	ldr	r1, [r1]
.Ltmp836:
	blx	r1
.Ltmp837:
.LBB134_4:
	mov	r0, r4
	str	r5, [r4, #4]
	pop	{r4, r5, r11, pc}
.LBB134_5:
.Ltmp838:
	bl	__clang_call_terminate
.LBB134_6:
.Ltmp835:
	bl	__clang_call_terminate
	.p2align	2
@ %bb.7:
.LCPI134_0:
	.long	_ZTVNSt13__future_base16_Task_state_baseIFiiEEE-(.LPC134_0+8)
.LCPI134_1:
	.long	_ZTVNSt13__future_base13_State_baseV2E-(.LPC134_1+8)
.Lfunc_end134:
	.size	_ZNSt13__future_base16_Task_state_baseIFiiEED2Ev, .Lfunc_end134-_ZNSt13__future_base16_Task_state_baseIFiiEED2Ev
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table134:
.Lexception49:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	0                               @ @TType Encoding = absptr
	.uleb128 .Lttbase31-.Lttbaseref31
.Lttbaseref31:
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end49-.Lcst_begin49
.Lcst_begin49:
	.uleb128 .Ltmp833-.Lfunc_begin49        @ >> Call Site 1 <<
	.uleb128 .Ltmp834-.Ltmp833              @   Call between .Ltmp833 and .Ltmp834
	.uleb128 .Ltmp835-.Lfunc_begin49        @     jumps to .Ltmp835
	.byte	1                               @   On action: 1
	.uleb128 .Ltmp836-.Lfunc_begin49        @ >> Call Site 2 <<
	.uleb128 .Ltmp837-.Ltmp836              @   Call between .Ltmp836 and .Ltmp837
	.uleb128 .Ltmp838-.Lfunc_begin49        @     jumps to .Ltmp838
	.byte	1                               @   On action: 1
.Lcst_end49:
	.byte	1                               @ >> Action Record 1 <<
                                        @   Catch TypeInfo 1
	.byte	0                               @   No further actions
	.p2align	2
                                        @ >> Catch TypeInfos <<
	.long	0                               @ TypeInfo 1
.Lttbase31:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZNSt13__future_base16_Task_state_baseIFiiEED0Ev,"axG",%progbits,_ZNSt13__future_base16_Task_state_baseIFiiEED0Ev,comdat
	.weak	_ZNSt13__future_base16_Task_state_baseIFiiEED0Ev @ -- Begin function _ZNSt13__future_base16_Task_state_baseIFiiEED0Ev
	.p2align	2
	.type	_ZNSt13__future_base16_Task_state_baseIFiiEED0Ev,%function
	.code	32                              @ @_ZNSt13__future_base16_Task_state_baseIFiiEED0Ev
_ZNSt13__future_base16_Task_state_baseIFiiEED0Ev:
	.fnstart
@ %bb.0:
	.inst	0xe7ffdefe
.Lfunc_end135:                          @ trap
	.size	_ZNSt13__future_base16_Task_state_baseIFiiEED0Ev, .Lfunc_end135-_ZNSt13__future_base16_Task_state_baseIFiiEED0Ev
	.cantunwind
	.fnend
                                        @ -- End function
	.text
	.p2align	2                               @ -- Begin function _ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_EZNS1_11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOiEUlvE_iEEE9_M_invokeERKSt9_Any_data
	.type	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_EZNS1_11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOiEUlvE_iEEE9_M_invokeERKSt9_Any_data,%function
	.code	32                              @ @"_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_EZNS1_11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOiEUlvE_iEEE9_M_invokeERKSt9_Any_data"
_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_EZNS1_11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOiEUlvE_iEEE9_M_invokeERKSt9_Any_data:
	.fnstart
@ %bb.0:
	.save	{r5, lr}
	push	{r5, lr}
	ldm	r1, {r2, r5}
	mov	r3, #1
	ldr	r1, [r2]
	str	r1, [r0]
	strb	r3, [r1, #12]
	ldr	r3, [r5, #4]
	mov	r5, #0
	str	r5, [r2]
	ldr	r0, [r3]
	add	r0, r0, #1
	str	r0, [r1, #8]
	pop	{r5, pc}
.Lfunc_end136:
	.size	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_EZNS1_11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOiEUlvE_iEEE9_M_invokeERKSt9_Any_data, .Lfunc_end136-_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_EZNS1_11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOiEUlvE_iEEE9_M_invokeERKSt9_Any_data
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_EZNS1_11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOiEUlvE_iEEE10_M_managerERSt9_Any_dataRKSJ_St18_Manager_operation
	.type	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_EZNS1_11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOiEUlvE_iEEE10_M_managerERSt9_Any_dataRKSJ_St18_Manager_operation,%function
	.code	32                              @ @"_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_EZNS1_11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOiEUlvE_iEEE10_M_managerERSt9_Any_dataRKSJ_St18_Manager_operation"
_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_EZNS1_11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOiEUlvE_iEEE10_M_managerERSt9_Any_dataRKSJ_St18_Manager_operation:
	.fnstart
@ %bb.0:
	cmp	r2, #2
	beq	.LBB137_5
@ %bb.1:
	cmp	r2, #1
	beq	.LBB137_4
@ %bb.2:
	cmp	r2, #0
	bne	.LBB137_6
@ %bb.3:
	ldr	r1, .LCPI137_0
.LPC137_0:
	add	r1, pc, r1
.LBB137_4:
	str	r1, [r0]
	mov	r0, #0
	bx	lr
.LBB137_5:
	ldrd	r2, r3, [r1]
	strd	r2, r3, [r0]
.LBB137_6:
	mov	r0, #0
	bx	lr
	.p2align	2
@ %bb.7:
.LCPI137_0:
	.long	_ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEEZNS_11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOiEUlvE_iEE-(.LPC137_0+8)
.Lfunc_end137:
	.size	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_EZNS1_11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOiEUlvE_iEEE10_M_managerERSt9_Any_dataRKSJ_St18_Manager_operation, .Lfunc_end137-_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_EZNS1_11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOiEUlvE_iEEE10_M_managerERSt9_Any_dataRKSJ_St18_Manager_operation
	.fnend
                                        @ -- End function
	.section	.text._ZNSt13__future_base13_State_baseV221_M_set_delayed_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEESt8weak_ptrIS0_E,"axG",%progbits,_ZNSt13__future_base13_State_baseV221_M_set_delayed_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEESt8weak_ptrIS0_E,comdat
	.weak	_ZNSt13__future_base13_State_baseV221_M_set_delayed_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEESt8weak_ptrIS0_E @ -- Begin function _ZNSt13__future_base13_State_baseV221_M_set_delayed_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEESt8weak_ptrIS0_E
	.p2align	2
	.type	_ZNSt13__future_base13_State_baseV221_M_set_delayed_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEESt8weak_ptrIS0_E,%function
	.code	32                              @ @_ZNSt13__future_base13_State_baseV221_M_set_delayed_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEESt8weak_ptrIS0_E
_ZNSt13__future_base13_State_baseV221_M_set_delayed_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEESt8weak_ptrIS0_E:
.Lfunc_begin50:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r11, lr}
	.pad	#48
	sub	sp, sp, #48
	mov	r6, r0
	mov	r8, #0
	mov	r0, #16
	mov	r9, r2
	mov	r7, r1
	strb	r8, [sp, #31]
	bl	_Znwj
	str	r8, [r0, #8]
	mov	r5, r0
	str	r8, [r0, #12]
	str	r0, [sp, #24]
	str	r8, [sp, #20]
	ldr	r0, .LCPI138_2
	str	r6, [sp, #12]
.LPC138_2:
	add	r0, pc, r0
	str	r0, [sp, #16]
	add	r0, sp, #31
	str	r0, [sp, #4]
	add	r0, sp, #4
	str	r0, [sp, #44]
	add	r0, sp, #8
	str	r0, [sp, #40]
	add	r0, sp, #12
	str	r0, [sp, #36]
	add	r0, sp, #16
	str	r0, [sp, #32]
	str	r7, [sp, #8]
	ldr	r0, .LCPI138_0
	ldr	r2, .LCPI138_3
.LPC138_0:
	ldr	r1, [pc, r0]
.LPC138_3:
	add	r2, pc, r2
	bl	__aeabi_read_tp
	mov	r4, r0
	mov	r7, r0
	ldr	r0, .LCPI138_1
	str	r2, [r4, r1]!
	add	r1, sp, #32
.LPC138_1:
	ldr	r0, [pc, r0]
	str	r1, [r7, r0]!
.Ltmp839:
	ldr	r1, .LCPI138_4
	add	r0, r6, #16
.LPC138_4:
	ldr	r1, [pc, r1]
	bl	pthread_once
.Ltmp840:
@ %bb.1:
	cmp	r0, #0
	bne	.LBB138_12
@ %bb.2:
	ldrb	r1, [sp, #31]
	mov	r0, #0
	str	r0, [r7]
	cmp	r1, #0
	str	r0, [r4]
	beq	.LBB138_14
@ %bb.3:
	ldrd	r2, r3, [r9]
	str	r0, [r9]
	str	r0, [r9, #4]
	ldr	r0, [r5, #12]
	str	r2, [r5, #8]
	cmp	r0, #0
	str	r3, [r5, #12]
	beq	.LBB138_7
@ %bb.4:
	ldr	r2, .LCPI138_5
	add	r1, r0, #8
.LPC138_5:
	ldr	r2, [pc, r2]
	ldrb	r2, [r2]
	cmp	r2, #0
	beq	.LBB138_9
@ %bb.5:
	ldr	r2, [r1]
	sub	r3, r2, #1
	str	r3, [r1]
	cmp	r2, #1
	bne	.LBB138_7
.LBB138_6:
	ldr	r1, [r0]
	ldr	r1, [r1, #12]
	blx	r1
.LBB138_7:
	ldr	r0, [sp, #24]
.Ltmp844:
	bl	_ZNSt13__future_base13_State_baseV211_Make_ready6_M_setEv
.Ltmp845:
@ %bb.8:
	add	sp, sp, #48
	pop	{r4, r5, r6, r7, r8, r9, r11, pc}
.LBB138_9:
	dmb	ish
.LBB138_10:                             @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r1]
	sub	r3, r2, #1
	strex	r7, r3, [r1]
	cmp	r7, #0
	bne	.LBB138_10
@ %bb.11:
	dmb	ish
	cmp	r2, #1
	beq	.LBB138_6
	b	.LBB138_7
.LBB138_12:
.Ltmp841:
	bl	_ZSt20__throw_system_errori
.Ltmp842:
@ %bb.13:
.LBB138_14:
.Ltmp846:
	mov	r0, #2
	bl	_ZSt20__throw_future_errori
.Ltmp847:
@ %bb.15:
.LBB138_16:
.Ltmp848:
	b	.LBB138_18
.LBB138_17:
.Ltmp843:
	str	r8, [r7]
	str	r8, [r4]
.LBB138_18:
	add	r0, sp, #24
	bl	_ZNSt10unique_ptrINSt13__future_base13_State_baseV211_Make_readyESt14default_deleteIS2_EED2Ev
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.19:
.LCPI138_0:
.Ltmp986:
	.long	_ZSt11__once_call(GOTTPOFF)-((.LPC138_0+8)-.Ltmp986)
.LCPI138_1:
.Ltmp987:
	.long	_ZSt15__once_callable(GOTTPOFF)-((.LPC138_1+8)-.Ltmp987)
.LCPI138_2:
	.long	_ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb-(.LPC138_2+8)
.LCPI138_3:
	.long	_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMNSt13__future_base13_State_baseV2EFvPSt8functionIFSt10unique_ptrINS3_12_Result_baseENS7_8_DeleterEEvEEPbEJPS4_SC_SD_EEvRS_OT_DpOT0_EUlvE_EERSI_ENUlvE_8__invokeEv-(.LPC138_3+8)
.LCPI138_4:
.Ltmp988:
	.long	__once_proxy(GOT_PREL)-((.LPC138_4+8)-.Ltmp988)
.LCPI138_5:
.Ltmp989:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC138_5+8)-.Ltmp989)
.Lfunc_end138:
	.size	_ZNSt13__future_base13_State_baseV221_M_set_delayed_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEESt8weak_ptrIS0_E, .Lfunc_end138-_ZNSt13__future_base13_State_baseV221_M_set_delayed_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEESt8weak_ptrIS0_E
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table138:
.Lexception50:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	255                             @ @TType Encoding = omit
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end50-.Lcst_begin50
.Lcst_begin50:
	.uleb128 .Lfunc_begin50-.Lfunc_begin50  @ >> Call Site 1 <<
	.uleb128 .Ltmp839-.Lfunc_begin50        @   Call between .Lfunc_begin50 and .Ltmp839
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp839-.Lfunc_begin50        @ >> Call Site 2 <<
	.uleb128 .Ltmp840-.Ltmp839              @   Call between .Ltmp839 and .Ltmp840
	.uleb128 .Ltmp843-.Lfunc_begin50        @     jumps to .Ltmp843
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp840-.Lfunc_begin50        @ >> Call Site 3 <<
	.uleb128 .Ltmp844-.Ltmp840              @   Call between .Ltmp840 and .Ltmp844
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp844-.Lfunc_begin50        @ >> Call Site 4 <<
	.uleb128 .Ltmp845-.Ltmp844              @   Call between .Ltmp844 and .Ltmp845
	.uleb128 .Ltmp848-.Lfunc_begin50        @     jumps to .Ltmp848
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp841-.Lfunc_begin50        @ >> Call Site 5 <<
	.uleb128 .Ltmp842-.Ltmp841              @   Call between .Ltmp841 and .Ltmp842
	.uleb128 .Ltmp843-.Lfunc_begin50        @     jumps to .Ltmp843
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp846-.Lfunc_begin50        @ >> Call Site 6 <<
	.uleb128 .Ltmp847-.Ltmp846              @   Call between .Ltmp846 and .Ltmp847
	.uleb128 .Ltmp848-.Lfunc_begin50        @     jumps to .Ltmp848
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp847-.Lfunc_begin50        @ >> Call Site 7 <<
	.uleb128 .Lfunc_end138-.Ltmp847         @   Call between .Ltmp847 and .Lfunc_end138
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end50:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZNSt10unique_ptrINSt13__future_base13_State_baseV211_Make_readyESt14default_deleteIS2_EED2Ev,"axG",%progbits,_ZNSt10unique_ptrINSt13__future_base13_State_baseV211_Make_readyESt14default_deleteIS2_EED2Ev,comdat
	.weak	_ZNSt10unique_ptrINSt13__future_base13_State_baseV211_Make_readyESt14default_deleteIS2_EED2Ev @ -- Begin function _ZNSt10unique_ptrINSt13__future_base13_State_baseV211_Make_readyESt14default_deleteIS2_EED2Ev
	.p2align	2
	.type	_ZNSt10unique_ptrINSt13__future_base13_State_baseV211_Make_readyESt14default_deleteIS2_EED2Ev,%function
	.code	32                              @ @_ZNSt10unique_ptrINSt13__future_base13_State_baseV211_Make_readyESt14default_deleteIS2_EED2Ev
_ZNSt10unique_ptrINSt13__future_base13_State_baseV211_Make_readyESt14default_deleteIS2_EED2Ev:
	.fnstart
@ %bb.0:
	mov	r1, r0
	ldr	r0, [r0]
	cmp	r0, #0
	beq	.LBB139_6
@ %bb.1:
	.save	{r4, r5, r6, lr}
	push	{r4, r5, r6, lr}
	mov	r6, r1
	ldr	r1, [r0, #12]
	cmp	r1, #0
	beq	.LBB139_5
@ %bb.2:
	ldr	r3, .LCPI139_0
	add	r2, r1, #8
.LPC139_0:
	ldr	r3, [pc, r3]
	ldrb	r3, [r3]
	cmp	r3, #0
	beq	.LBB139_7
@ %bb.3:
	ldr	r3, [r2]
	sub	r5, r3, #1
	str	r5, [r2]
	cmp	r3, #1
	bne	.LBB139_5
.LBB139_4:
	ldr	r2, [r1]
	mov	r5, r0
	mov	r0, r1
	ldr	r2, [r2, #12]
	blx	r2
	mov	r0, r5
.LBB139_5:
	bl	_ZdlPv
	mov	r1, r6
	pop	{r4, r5, r6, lr}
.LBB139_6:
	mov	r0, #0
	str	r0, [r1]
	mov	r0, r1
	bx	lr
.LBB139_7:
	dmb	ish
.LBB139_8:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r3, [r2]
	sub	r5, r3, #1
	strex	r4, r5, [r2]
	cmp	r4, #0
	bne	.LBB139_8
@ %bb.9:
	dmb	ish
	cmp	r3, #1
	beq	.LBB139_4
	b	.LBB139_5
	.p2align	2
@ %bb.10:
.LCPI139_0:
.Ltmp990:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC139_0+8)-.Ltmp990)
.Lfunc_end139:
	.size	_ZNSt10unique_ptrINSt13__future_base13_State_baseV211_Make_readyESt14default_deleteIS2_EED2Ev, .Lfunc_end139-_ZNSt10unique_ptrINSt13__future_base13_State_baseV211_Make_readyESt14default_deleteIS2_EED2Ev
	.fnend
                                        @ -- End function
	.text
	.p2align	2                               @ -- Begin function _ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_EZNS1_11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS1_13_State_baseV2EEEUlvE_iEEE9_M_invokeERKSt9_Any_data
	.type	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_EZNS1_11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS1_13_State_baseV2EEEUlvE_iEEE9_M_invokeERKSt9_Any_data,%function
	.code	32                              @ @"_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_EZNS1_11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS1_13_State_baseV2EEEUlvE_iEEE9_M_invokeERKSt9_Any_data"
_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_EZNS1_11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS1_13_State_baseV2EEEUlvE_iEEE9_M_invokeERKSt9_Any_data:
	.fnstart
@ %bb.0:
	.save	{r5, lr}
	push	{r5, lr}
	ldm	r1, {r2, r5}
	mov	r3, #1
	ldr	r1, [r2]
	str	r1, [r0]
	strb	r3, [r1, #12]
	ldr	r3, [r5, #4]
	mov	r5, #0
	str	r5, [r2]
	ldr	r0, [r3]
	add	r0, r0, #1
	str	r0, [r1, #8]
	pop	{r5, pc}
.Lfunc_end140:
	.size	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_EZNS1_11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS1_13_State_baseV2EEEUlvE_iEEE9_M_invokeERKSt9_Any_data, .Lfunc_end140-_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_EZNS1_11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS1_13_State_baseV2EEEUlvE_iEEE9_M_invokeERKSt9_Any_data
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_EZNS1_11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS1_13_State_baseV2EEEUlvE_iEEE10_M_managerERSt9_Any_dataRKSM_St18_Manager_operation
	.type	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_EZNS1_11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS1_13_State_baseV2EEEUlvE_iEEE10_M_managerERSt9_Any_dataRKSM_St18_Manager_operation,%function
	.code	32                              @ @"_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_EZNS1_11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS1_13_State_baseV2EEEUlvE_iEEE10_M_managerERSt9_Any_dataRKSM_St18_Manager_operation"
_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_EZNS1_11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS1_13_State_baseV2EEEUlvE_iEEE10_M_managerERSt9_Any_dataRKSM_St18_Manager_operation:
	.fnstart
@ %bb.0:
	cmp	r2, #2
	beq	.LBB141_5
@ %bb.1:
	cmp	r2, #1
	beq	.LBB141_4
@ %bb.2:
	cmp	r2, #0
	bne	.LBB141_6
@ %bb.3:
	ldr	r1, .LCPI141_0
.LPC141_0:
	add	r1, pc, r1
.LBB141_4:
	str	r1, [r0]
	mov	r0, #0
	bx	lr
.LBB141_5:
	ldrd	r2, r3, [r1]
	strd	r2, r3, [r0]
.LBB141_6:
	mov	r0, #0
	bx	lr
	.p2align	2
@ %bb.7:
.LCPI141_0:
	.long	_ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEEZNS_11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS_13_State_baseV2EEEUlvE_iEE-(.LPC141_0+8)
.Lfunc_end141:
	.size	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_EZNS1_11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS1_13_State_baseV2EEEUlvE_iEEE10_M_managerERSt9_Any_dataRKSM_St18_Manager_operation, .Lfunc_end141-_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_EZNS1_11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS1_13_State_baseV2EEEUlvE_iEEE10_M_managerERSt9_Any_dataRKSM_St18_Manager_operation
	.fnend
                                        @ -- End function
	.section	.text._ZSt26__atomic_wait_address_bareIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_EvPKiT_,"axG",%progbits,_ZSt26__atomic_wait_address_bareIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_EvPKiT_,comdat
	.weak	_ZSt26__atomic_wait_address_bareIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_EvPKiT_ @ -- Begin function _ZSt26__atomic_wait_address_bareIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_EvPKiT_
	.p2align	2
	.type	_ZSt26__atomic_wait_address_bareIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_EvPKiT_,%function
	.code	32                              @ @_ZSt26__atomic_wait_address_bareIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_EvPKiT_
_ZSt26__atomic_wait_address_bareIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_EvPKiT_:
.Lfunc_begin51:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r11, lr}
	push	{r4, r5, r6, r7, r11, lr}
	.pad	#8
	sub	sp, sp, #8
	add	r2, sp, #4
	mov	r4, r1
	mov	r5, r0
	bl	_ZNSt8__detail13__waiter_baseINS_13__waiter_poolEE10_S_do_spinIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_NS_21__default_spin_policyEEEbPKiT_RiT0_
	cmp	r0, #0
	beq	.LBB142_2
.LBB142_1:
	add	sp, sp, #8
	pop	{r4, r5, r6, r7, r11, pc}
.LBB142_2:
	add	r6, sp, #4
	mov	r7, #0
	b	.LBB142_5
.LBB142_3:                              @   in Loop: Header=BB142_5 Depth=1
	clrex
.LBB142_4:                              @   in Loop: Header=BB142_5 Depth=1
	mov	r0, r5
	mov	r1, r4
	mov	r2, r6
	bl	_ZNSt8__detail13__waiter_baseINS_13__waiter_poolEE10_S_do_spinIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_NS_21__default_spin_policyEEEbPKiT_RiT0_
	cmp	r0, #0
	bne	.LBB142_1
.LBB142_5:                              @ =>This Loop Header: Depth=1
                                        @     Child Loop BB142_9 Depth 2
	ldr	r3, [sp, #4]
	mov	r0, #240
	mov	r1, r5
	mov	r2, #0
	str	r7, [sp]
	bl	syscall
	cmp	r0, #0
	beq	.LBB142_7
@ %bb.6:                                @   in Loop: Header=BB142_5 Depth=1
	bl	__errno_location
	ldr	r0, [r0]
	cmp	r0, #4
	cmpne	r0, #11
	bne	.LBB142_12
.LBB142_7:                              @   in Loop: Header=BB142_5 Depth=1
	ldr	r0, [r4]
	dmb	ish
	cmp	r0, #0
	beq	.LBB142_4
@ %bb.8:                                @   in Loop: Header=BB142_5 Depth=1
	sub	r1, r0, #1
.LBB142_9:                              @   Parent Loop BB142_5 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	ldrex	r2, [r4]
	cmp	r2, r0
	bne	.LBB142_3
@ %bb.10:                               @   in Loop: Header=BB142_9 Depth=2
	strex	r2, r1, [r4]
	cmp	r2, #0
	bne	.LBB142_9
@ %bb.11:
	dmb	ish
	add	sp, sp, #8
	pop	{r4, r5, r6, r7, r11, pc}
.LBB142_12:
.Ltmp849:
	bl	_ZSt20__throw_system_errori
.Ltmp850:
@ %bb.13:
.LBB142_14:
.Ltmp851:
	bl	__clang_call_terminate
.Lfunc_end142:
	.size	_ZSt26__atomic_wait_address_bareIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_EvPKiT_, .Lfunc_end142-_ZSt26__atomic_wait_address_bareIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_EvPKiT_
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table142:
.Lexception51:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	0                               @ @TType Encoding = absptr
	.uleb128 .Lttbase32-.Lttbaseref32
.Lttbaseref32:
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end51-.Lcst_begin51
.Lcst_begin51:
	.uleb128 .Ltmp849-.Lfunc_begin51        @ >> Call Site 1 <<
	.uleb128 .Ltmp850-.Ltmp849              @   Call between .Ltmp849 and .Ltmp850
	.uleb128 .Ltmp851-.Lfunc_begin51        @     jumps to .Ltmp851
	.byte	1                               @   On action: 1
.Lcst_end51:
	.byte	1                               @ >> Action Record 1 <<
                                        @   Catch TypeInfo 1
	.byte	0                               @   No further actions
	.p2align	2
                                        @ >> Catch TypeInfos <<
	.long	0                               @ TypeInfo 1
.Lttbase32:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZNSt8__detail13__waiter_baseINS_13__waiter_poolEE10_S_do_spinIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_NS_21__default_spin_policyEEEbPKiT_RiT0_,"axG",%progbits,_ZNSt8__detail13__waiter_baseINS_13__waiter_poolEE10_S_do_spinIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_NS_21__default_spin_policyEEEbPKiT_RiT0_,comdat
	.weak	_ZNSt8__detail13__waiter_baseINS_13__waiter_poolEE10_S_do_spinIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_NS_21__default_spin_policyEEEbPKiT_RiT0_ @ -- Begin function _ZNSt8__detail13__waiter_baseINS_13__waiter_poolEE10_S_do_spinIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_NS_21__default_spin_policyEEEbPKiT_RiT0_
	.p2align	2
	.type	_ZNSt8__detail13__waiter_baseINS_13__waiter_poolEE10_S_do_spinIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_NS_21__default_spin_policyEEEbPKiT_RiT0_,%function
	.code	32                              @ @_ZNSt8__detail13__waiter_baseINS_13__waiter_poolEE10_S_do_spinIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_NS_21__default_spin_policyEEEbPKiT_RiT0_
_ZNSt8__detail13__waiter_baseINS_13__waiter_poolEE10_S_do_spinIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_NS_21__default_spin_policyEEEbPKiT_RiT0_:
	.fnstart
@ %bb.0:
	.save	{r4, lr}
	push	{r4, lr}
	ldr	r0, [r0]
	dmb	ish
	str	r0, [r2]
	mov	r4, r1
	ldr	r0, [r1]
	dmb	ish
	cmp	r0, #0
	beq	.LBB143_5
@ %bb.1:
	sub	r1, r0, #1
.LBB143_2:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r4]
	cmp	r2, r0
	bne	.LBB143_4
@ %bb.3:                                @   in Loop: Header=BB143_2 Depth=1
	strex	r2, r1, [r4]
	cmp	r2, #0
	bne	.LBB143_2
	b	.LBB143_79
.LBB143_4:
	clrex
.LBB143_5:
	bl	sched_yield
	ldr	r0, [r4]
	dmb	ish
	cmp	r0, #0
	beq	.LBB143_10
@ %bb.6:
	sub	r1, r0, #1
.LBB143_7:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r4]
	cmp	r2, r0
	bne	.LBB143_9
@ %bb.8:                                @   in Loop: Header=BB143_7 Depth=1
	strex	r2, r1, [r4]
	cmp	r2, #0
	bne	.LBB143_7
	b	.LBB143_79
.LBB143_9:
	clrex
.LBB143_10:
	bl	sched_yield
	ldr	r0, [r4]
	dmb	ish
	cmp	r0, #0
	beq	.LBB143_15
@ %bb.11:
	sub	r1, r0, #1
.LBB143_12:                             @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r4]
	cmp	r2, r0
	bne	.LBB143_14
@ %bb.13:                               @   in Loop: Header=BB143_12 Depth=1
	strex	r2, r1, [r4]
	cmp	r2, #0
	bne	.LBB143_12
	b	.LBB143_79
.LBB143_14:
	clrex
.LBB143_15:
	bl	sched_yield
	ldr	r0, [r4]
	dmb	ish
	cmp	r0, #0
	beq	.LBB143_20
@ %bb.16:
	sub	r1, r0, #1
.LBB143_17:                             @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r4]
	cmp	r2, r0
	bne	.LBB143_19
@ %bb.18:                               @   in Loop: Header=BB143_17 Depth=1
	strex	r2, r1, [r4]
	cmp	r2, #0
	bne	.LBB143_17
	b	.LBB143_79
.LBB143_19:
	clrex
.LBB143_20:
	bl	sched_yield
	ldr	r0, [r4]
	dmb	ish
	cmp	r0, #0
	beq	.LBB143_25
@ %bb.21:
	sub	r1, r0, #1
.LBB143_22:                             @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r4]
	cmp	r2, r0
	bne	.LBB143_24
@ %bb.23:                               @   in Loop: Header=BB143_22 Depth=1
	strex	r2, r1, [r4]
	cmp	r2, #0
	bne	.LBB143_22
	b	.LBB143_79
.LBB143_24:
	clrex
.LBB143_25:
	bl	sched_yield
	ldr	r0, [r4]
	dmb	ish
	cmp	r0, #0
	beq	.LBB143_30
@ %bb.26:
	sub	r1, r0, #1
.LBB143_27:                             @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r4]
	cmp	r2, r0
	bne	.LBB143_29
@ %bb.28:                               @   in Loop: Header=BB143_27 Depth=1
	strex	r2, r1, [r4]
	cmp	r2, #0
	bne	.LBB143_27
	b	.LBB143_79
.LBB143_29:
	clrex
.LBB143_30:
	bl	sched_yield
	ldr	r0, [r4]
	dmb	ish
	cmp	r0, #0
	beq	.LBB143_35
@ %bb.31:
	sub	r1, r0, #1
.LBB143_32:                             @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r4]
	cmp	r2, r0
	bne	.LBB143_34
@ %bb.33:                               @   in Loop: Header=BB143_32 Depth=1
	strex	r2, r1, [r4]
	cmp	r2, #0
	bne	.LBB143_32
	b	.LBB143_79
.LBB143_34:
	clrex
.LBB143_35:
	bl	sched_yield
	ldr	r0, [r4]
	dmb	ish
	cmp	r0, #0
	beq	.LBB143_40
@ %bb.36:
	sub	r1, r0, #1
.LBB143_37:                             @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r4]
	cmp	r2, r0
	bne	.LBB143_39
@ %bb.38:                               @   in Loop: Header=BB143_37 Depth=1
	strex	r2, r1, [r4]
	cmp	r2, #0
	bne	.LBB143_37
	b	.LBB143_79
.LBB143_39:
	clrex
.LBB143_40:
	bl	sched_yield
	ldr	r0, [r4]
	dmb	ish
	cmp	r0, #0
	beq	.LBB143_45
@ %bb.41:
	sub	r1, r0, #1
.LBB143_42:                             @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r4]
	cmp	r2, r0
	bne	.LBB143_44
@ %bb.43:                               @   in Loop: Header=BB143_42 Depth=1
	strex	r2, r1, [r4]
	cmp	r2, #0
	bne	.LBB143_42
	b	.LBB143_79
.LBB143_44:
	clrex
.LBB143_45:
	bl	sched_yield
	ldr	r0, [r4]
	dmb	ish
	cmp	r0, #0
	beq	.LBB143_50
@ %bb.46:
	sub	r1, r0, #1
.LBB143_47:                             @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r4]
	cmp	r2, r0
	bne	.LBB143_49
@ %bb.48:                               @   in Loop: Header=BB143_47 Depth=1
	strex	r2, r1, [r4]
	cmp	r2, #0
	bne	.LBB143_47
	b	.LBB143_79
.LBB143_49:
	clrex
.LBB143_50:
	bl	sched_yield
	ldr	r0, [r4]
	dmb	ish
	cmp	r0, #0
	beq	.LBB143_55
@ %bb.51:
	sub	r1, r0, #1
.LBB143_52:                             @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r4]
	cmp	r2, r0
	bne	.LBB143_54
@ %bb.53:                               @   in Loop: Header=BB143_52 Depth=1
	strex	r2, r1, [r4]
	cmp	r2, #0
	bne	.LBB143_52
	b	.LBB143_79
.LBB143_54:
	clrex
.LBB143_55:
	bl	sched_yield
	ldr	r0, [r4]
	dmb	ish
	cmp	r0, #0
	beq	.LBB143_60
@ %bb.56:
	sub	r1, r0, #1
.LBB143_57:                             @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r4]
	cmp	r2, r0
	bne	.LBB143_59
@ %bb.58:                               @   in Loop: Header=BB143_57 Depth=1
	strex	r2, r1, [r4]
	cmp	r2, #0
	bne	.LBB143_57
	b	.LBB143_79
.LBB143_59:
	clrex
.LBB143_60:
	bl	sched_yield
	ldr	r0, [r4]
	dmb	ish
	cmp	r0, #0
	beq	.LBB143_65
@ %bb.61:
	sub	r1, r0, #1
.LBB143_62:                             @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r4]
	cmp	r2, r0
	bne	.LBB143_64
@ %bb.63:                               @   in Loop: Header=BB143_62 Depth=1
	strex	r2, r1, [r4]
	cmp	r2, #0
	bne	.LBB143_62
	b	.LBB143_79
.LBB143_64:
	clrex
.LBB143_65:
	bl	sched_yield
	ldr	r0, [r4]
	dmb	ish
	cmp	r0, #0
	beq	.LBB143_70
@ %bb.66:
	sub	r1, r0, #1
.LBB143_67:                             @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r4]
	cmp	r2, r0
	bne	.LBB143_69
@ %bb.68:                               @   in Loop: Header=BB143_67 Depth=1
	strex	r2, r1, [r4]
	cmp	r2, #0
	bne	.LBB143_67
	b	.LBB143_79
.LBB143_69:
	clrex
.LBB143_70:
	bl	sched_yield
	ldr	r0, [r4]
	dmb	ish
	cmp	r0, #0
	beq	.LBB143_75
@ %bb.71:
	sub	r1, r0, #1
.LBB143_72:                             @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r4]
	cmp	r2, r0
	bne	.LBB143_74
@ %bb.73:                               @   in Loop: Header=BB143_72 Depth=1
	strex	r2, r1, [r4]
	cmp	r2, #0
	bne	.LBB143_72
	b	.LBB143_79
.LBB143_74:
	clrex
.LBB143_75:
	bl	sched_yield
	ldr	r0, [r4]
	dmb	ish
	cmp	r0, #0
	beq	.LBB143_81
@ %bb.76:
	sub	r1, r0, #1
.LBB143_77:                             @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r4]
	cmp	r2, r0
	bne	.LBB143_80
@ %bb.78:                               @   in Loop: Header=BB143_77 Depth=1
	strex	r2, r1, [r4]
	cmp	r2, #0
	bne	.LBB143_77
.LBB143_79:
	mov	r0, #1
	dmb	ish
	pop	{r4, pc}
.LBB143_80:
	clrex
.LBB143_81:
	bl	sched_yield
	mov	r0, #0
	pop	{r4, pc}
.Lfunc_end143:
	.size	_ZNSt8__detail13__waiter_baseINS_13__waiter_poolEE10_S_do_spinIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_NS_21__default_spin_policyEEEbPKiT_RiT0_, .Lfunc_end143-_ZNSt8__detail13__waiter_baseINS_13__waiter_poolEE10_S_do_spinIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_NS_21__default_spin_policyEEEbPKiT_RiT0_
	.fnend
                                        @ -- End function
	.section	.text._ZNSt18__atomic_semaphore14_M_try_acquireEv,"axG",%progbits,_ZNSt18__atomic_semaphore14_M_try_acquireEv,comdat
	.weak	_ZNSt18__atomic_semaphore14_M_try_acquireEv @ -- Begin function _ZNSt18__atomic_semaphore14_M_try_acquireEv
	.p2align	2
	.type	_ZNSt18__atomic_semaphore14_M_try_acquireEv,%function
	.code	32                              @ @_ZNSt18__atomic_semaphore14_M_try_acquireEv
_ZNSt18__atomic_semaphore14_M_try_acquireEv:
	.fnstart
@ %bb.0:
	.save	{r4, lr}
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0]
	dmb	ish
	cmp	r0, #0
	beq	.LBB144_5
@ %bb.1:
	sub	r1, r0, #1
.LBB144_2:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r4]
	cmp	r2, r0
	bne	.LBB144_4
@ %bb.3:                                @   in Loop: Header=BB144_2 Depth=1
	strex	r2, r1, [r4]
	cmp	r2, #0
	bne	.LBB144_2
	b	.LBB144_79
.LBB144_4:
	clrex
.LBB144_5:
	bl	sched_yield
	ldr	r0, [r4]
	dmb	ish
	cmp	r0, #0
	beq	.LBB144_10
@ %bb.6:
	sub	r1, r0, #1
.LBB144_7:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r4]
	cmp	r2, r0
	bne	.LBB144_9
@ %bb.8:                                @   in Loop: Header=BB144_7 Depth=1
	strex	r2, r1, [r4]
	cmp	r2, #0
	bne	.LBB144_7
	b	.LBB144_79
.LBB144_9:
	clrex
.LBB144_10:
	bl	sched_yield
	ldr	r0, [r4]
	dmb	ish
	cmp	r0, #0
	beq	.LBB144_15
@ %bb.11:
	sub	r1, r0, #1
.LBB144_12:                             @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r4]
	cmp	r2, r0
	bne	.LBB144_14
@ %bb.13:                               @   in Loop: Header=BB144_12 Depth=1
	strex	r2, r1, [r4]
	cmp	r2, #0
	bne	.LBB144_12
	b	.LBB144_79
.LBB144_14:
	clrex
.LBB144_15:
	bl	sched_yield
	ldr	r0, [r4]
	dmb	ish
	cmp	r0, #0
	beq	.LBB144_20
@ %bb.16:
	sub	r1, r0, #1
.LBB144_17:                             @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r4]
	cmp	r2, r0
	bne	.LBB144_19
@ %bb.18:                               @   in Loop: Header=BB144_17 Depth=1
	strex	r2, r1, [r4]
	cmp	r2, #0
	bne	.LBB144_17
	b	.LBB144_79
.LBB144_19:
	clrex
.LBB144_20:
	bl	sched_yield
	ldr	r0, [r4]
	dmb	ish
	cmp	r0, #0
	beq	.LBB144_25
@ %bb.21:
	sub	r1, r0, #1
.LBB144_22:                             @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r4]
	cmp	r2, r0
	bne	.LBB144_24
@ %bb.23:                               @   in Loop: Header=BB144_22 Depth=1
	strex	r2, r1, [r4]
	cmp	r2, #0
	bne	.LBB144_22
	b	.LBB144_79
.LBB144_24:
	clrex
.LBB144_25:
	bl	sched_yield
	ldr	r0, [r4]
	dmb	ish
	cmp	r0, #0
	beq	.LBB144_30
@ %bb.26:
	sub	r1, r0, #1
.LBB144_27:                             @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r4]
	cmp	r2, r0
	bne	.LBB144_29
@ %bb.28:                               @   in Loop: Header=BB144_27 Depth=1
	strex	r2, r1, [r4]
	cmp	r2, #0
	bne	.LBB144_27
	b	.LBB144_79
.LBB144_29:
	clrex
.LBB144_30:
	bl	sched_yield
	ldr	r0, [r4]
	dmb	ish
	cmp	r0, #0
	beq	.LBB144_35
@ %bb.31:
	sub	r1, r0, #1
.LBB144_32:                             @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r4]
	cmp	r2, r0
	bne	.LBB144_34
@ %bb.33:                               @   in Loop: Header=BB144_32 Depth=1
	strex	r2, r1, [r4]
	cmp	r2, #0
	bne	.LBB144_32
	b	.LBB144_79
.LBB144_34:
	clrex
.LBB144_35:
	bl	sched_yield
	ldr	r0, [r4]
	dmb	ish
	cmp	r0, #0
	beq	.LBB144_40
@ %bb.36:
	sub	r1, r0, #1
.LBB144_37:                             @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r4]
	cmp	r2, r0
	bne	.LBB144_39
@ %bb.38:                               @   in Loop: Header=BB144_37 Depth=1
	strex	r2, r1, [r4]
	cmp	r2, #0
	bne	.LBB144_37
	b	.LBB144_79
.LBB144_39:
	clrex
.LBB144_40:
	bl	sched_yield
	ldr	r0, [r4]
	dmb	ish
	cmp	r0, #0
	beq	.LBB144_45
@ %bb.41:
	sub	r1, r0, #1
.LBB144_42:                             @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r4]
	cmp	r2, r0
	bne	.LBB144_44
@ %bb.43:                               @   in Loop: Header=BB144_42 Depth=1
	strex	r2, r1, [r4]
	cmp	r2, #0
	bne	.LBB144_42
	b	.LBB144_79
.LBB144_44:
	clrex
.LBB144_45:
	bl	sched_yield
	ldr	r0, [r4]
	dmb	ish
	cmp	r0, #0
	beq	.LBB144_50
@ %bb.46:
	sub	r1, r0, #1
.LBB144_47:                             @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r4]
	cmp	r2, r0
	bne	.LBB144_49
@ %bb.48:                               @   in Loop: Header=BB144_47 Depth=1
	strex	r2, r1, [r4]
	cmp	r2, #0
	bne	.LBB144_47
	b	.LBB144_79
.LBB144_49:
	clrex
.LBB144_50:
	bl	sched_yield
	ldr	r0, [r4]
	dmb	ish
	cmp	r0, #0
	beq	.LBB144_55
@ %bb.51:
	sub	r1, r0, #1
.LBB144_52:                             @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r4]
	cmp	r2, r0
	bne	.LBB144_54
@ %bb.53:                               @   in Loop: Header=BB144_52 Depth=1
	strex	r2, r1, [r4]
	cmp	r2, #0
	bne	.LBB144_52
	b	.LBB144_79
.LBB144_54:
	clrex
.LBB144_55:
	bl	sched_yield
	ldr	r0, [r4]
	dmb	ish
	cmp	r0, #0
	beq	.LBB144_60
@ %bb.56:
	sub	r1, r0, #1
.LBB144_57:                             @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r4]
	cmp	r2, r0
	bne	.LBB144_59
@ %bb.58:                               @   in Loop: Header=BB144_57 Depth=1
	strex	r2, r1, [r4]
	cmp	r2, #0
	bne	.LBB144_57
	b	.LBB144_79
.LBB144_59:
	clrex
.LBB144_60:
	bl	sched_yield
	ldr	r0, [r4]
	dmb	ish
	cmp	r0, #0
	beq	.LBB144_65
@ %bb.61:
	sub	r1, r0, #1
.LBB144_62:                             @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r4]
	cmp	r2, r0
	bne	.LBB144_64
@ %bb.63:                               @   in Loop: Header=BB144_62 Depth=1
	strex	r2, r1, [r4]
	cmp	r2, #0
	bne	.LBB144_62
	b	.LBB144_79
.LBB144_64:
	clrex
.LBB144_65:
	bl	sched_yield
	ldr	r0, [r4]
	dmb	ish
	cmp	r0, #0
	beq	.LBB144_70
@ %bb.66:
	sub	r1, r0, #1
.LBB144_67:                             @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r4]
	cmp	r2, r0
	bne	.LBB144_69
@ %bb.68:                               @   in Loop: Header=BB144_67 Depth=1
	strex	r2, r1, [r4]
	cmp	r2, #0
	bne	.LBB144_67
	b	.LBB144_79
.LBB144_69:
	clrex
.LBB144_70:
	bl	sched_yield
	ldr	r0, [r4]
	dmb	ish
	cmp	r0, #0
	beq	.LBB144_75
@ %bb.71:
	sub	r1, r0, #1
.LBB144_72:                             @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r4]
	cmp	r2, r0
	bne	.LBB144_74
@ %bb.73:                               @   in Loop: Header=BB144_72 Depth=1
	strex	r2, r1, [r4]
	cmp	r2, #0
	bne	.LBB144_72
	b	.LBB144_79
.LBB144_74:
	clrex
.LBB144_75:
	bl	sched_yield
	ldr	r0, [r4]
	dmb	ish
	cmp	r0, #0
	beq	.LBB144_81
@ %bb.76:
	sub	r1, r0, #1
.LBB144_77:                             @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r4]
	cmp	r2, r0
	bne	.LBB144_80
@ %bb.78:                               @   in Loop: Header=BB144_77 Depth=1
	strex	r2, r1, [r4]
	cmp	r2, #0
	bne	.LBB144_77
.LBB144_79:
	mov	r0, #1
	dmb	ish
	pop	{r4, pc}
.LBB144_80:
	clrex
.LBB144_81:
	bl	sched_yield
	mov	r0, #0
	pop	{r4, pc}
.Lfunc_end144:
	.size	_ZNSt18__atomic_semaphore14_M_try_acquireEv, .Lfunc_end144-_ZNSt18__atomic_semaphore14_M_try_acquireEv
	.fnend
                                        @ -- End function
	.section	.text._ZNSt19normal_distributionIdEclISt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EEEEdRT_RKNS0_10param_typeE,"axG",%progbits,_ZNSt19normal_distributionIdEclISt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EEEEdRT_RKNS0_10param_typeE,comdat
	.weak	_ZNSt19normal_distributionIdEclISt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EEEEdRT_RKNS0_10param_typeE @ -- Begin function _ZNSt19normal_distributionIdEclISt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EEEEdRT_RKNS0_10param_typeE
	.p2align	2
	.type	_ZNSt19normal_distributionIdEclISt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EEEEdRT_RKNS0_10param_typeE,%function
	.code	32                              @ @_ZNSt19normal_distributionIdEclISt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EEEEdRT_RKNS0_10param_typeE
_ZNSt19normal_distributionIdEclISt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EEEEdRT_RKNS0_10param_typeE:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#20
	sub	sp, sp, #20
	mov	r6, r1
	ldrb	r1, [r0, #24]
	mov	r3, r2
	cmp	r1, #0
	beq	.LBB145_2
@ %bb.1:
	mov	r1, #0
	strb	r1, [r0, #24]
	ldrd	r0, r1, [r0, #16]
	b	.LBB145_6
.LBB145_2:
	stmib	sp, {r0, r3}                    @ 8-byte Folded Spill
.LBB145_3:                              @ =>This Inner Loop Header: Depth=1
	mov	r0, r6
	bl	_ZSt18generate_canonicalIdLj53ESt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EEET_RT1_
	mov	r2, r0
	mov	r3, r1
	bl	__aeabi_dadd
	movw	r7, #0
	mov	r2, #0
	movt	r7, #49136
	mov	r3, r7
	bl	__aeabi_dadd
	mov	r4, r0
	mov	r0, r6
	mov	r5, r1
	bl	_ZSt18generate_canonicalIdLj53ESt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EEET_RT1_
	mov	r2, r0
	mov	r3, r1
	bl	__aeabi_dadd
	mov	r2, #0
	mov	r3, r7
	bl	__aeabi_dadd
	mov	r2, r0
	mov	r3, r1
	mov	r10, r0
	mov	r11, r1
	bl	__aeabi_dmul
	mov	r8, r6
	mov	r6, r0
	mov	r7, r1
	mov	r0, r4
	mov	r1, r5
	mov	r2, r4
	mov	r3, r5
	str	r4, [sp, #12]                   @ 4-byte Spill
	str	r5, [sp, #16]                   @ 4-byte Spill
	bl	__aeabi_dmul
	mov	r2, r6
	mov	r3, r7
	mov	r6, r8
	bl	__aeabi_dadd
	movw	r3, #0
	mov	r2, #0
	movt	r3, #16368
	mov	r9, r0
	mov	r8, r1
	bl	__aeabi_dcmpgt
	cmp	r0, #0
	bne	.LBB145_3
@ %bb.4:                                @   in Loop: Header=BB145_3 Depth=1
	mov	r0, r9
	mov	r1, r8
	mov	r2, #0
	mov	r3, #0
	bl	__aeabi_dcmpeq
	cmp	r0, #0
	bne	.LBB145_3
@ %bb.5:
	mov	r0, r9
	mov	r1, r8
	bl	log
	mov	r2, #0
	mov	r3, #-1073741824
	bl	__aeabi_dmul
	mov	r2, r9
	mov	r3, r8
	bl	__aeabi_ddiv
	bl	sqrt
	ldr	r6, [sp, #4]                    @ 4-byte Reload
	mov	r8, r0
	mov	r0, #1
	mov	r7, r1
	ldr	r1, [sp, #16]                   @ 4-byte Reload
	mov	r2, r8
	strb	r0, [r6, #24]
	mov	r3, r7
	ldr	r0, [sp, #12]                   @ 4-byte Reload
	bl	__aeabi_dmul
	strd	r0, r1, [r6, #16]
	mov	r0, r10
	mov	r1, r11
	mov	r2, r8
	mov	r3, r7
	bl	__aeabi_dmul
	ldr	r3, [sp, #8]                    @ 4-byte Reload
.LBB145_6:
	ldm	r3, {r4, r5}
	ldr	r2, [r3, #8]
	ldr	r3, [r3, #12]
	bl	__aeabi_dmul
	mov	r2, r4
	mov	r3, r5
	bl	__aeabi_dadd
	add	sp, sp, #20
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.Lfunc_end145:
	.size	_ZNSt19normal_distributionIdEclISt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EEEEdRT_RKNS0_10param_typeE, .Lfunc_end145-_ZNSt19normal_distributionIdEclISt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EEEEdRT_RKNS0_10param_typeE
	.fnend
                                        @ -- End function
	.section	.text._ZSt18generate_canonicalIdLj53ESt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EEET_RT1_,"axG",%progbits,_ZSt18generate_canonicalIdLj53ESt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EEET_RT1_,comdat
	.weak	_ZSt18generate_canonicalIdLj53ESt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EEET_RT1_ @ -- Begin function _ZSt18generate_canonicalIdLj53ESt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EEET_RT1_
	.p2align	2
	.type	_ZSt18generate_canonicalIdLj53ESt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EEET_RT1_,%function
	.code	32                              @ @_ZSt18generate_canonicalIdLj53ESt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EEET_RT1_
_ZSt18generate_canonicalIdLj53ESt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EEET_RT1_:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#4
	sub	sp, sp, #4
	movw	r1, #0
	mov	r9, r0
	movt	r1, #16880
	mov	r0, #0
	mov	r10, #0
	bl	logl
	mov	r4, r0
	mov	r5, r1
	mov	r0, #0
	mov	r1, #1073741824
	bl	logl
	mov	r2, r0
	mov	r3, r1
	mov	r0, r4
	mov	r1, r5
	bl	__aeabi_ddiv
	bl	__aeabi_d2uiz
	mov	r1, r0
	add	r0, r0, #52
	bl	__aeabi_uidiv
	movw	r4, #0
	mov	r7, r0
	cmp	r0, #1
	movt	r4, #16368
	movls	r7, #1
	mov	r5, #0
	mov	r11, #0
.LBB146_1:                              @ =>This Inner Loop Header: Depth=1
	movw	r3, #0
	mov	r0, r10
	mov	r1, r4
	mov	r2, #0
	movt	r3, #16880
	bl	__aeabi_dmul
	mov	r6, r0
	mov	r0, r9
	mov	r8, r1
	bl	_ZNSt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EEclEv
	bl	__aeabi_ui2d
	mov	r2, r10
	mov	r3, r4
	bl	__aeabi_dmul
	mov	r2, r5
	mov	r3, r11
	bl	__aeabi_dadd
	subs	r7, r7, #1
	mov	r5, r0
	mov	r11, r1
	mov	r10, r6
	mov	r4, r8
	bne	.LBB146_1
@ %bb.2:
	mov	r0, r5
	mov	r1, r11
	mov	r2, r6
	mov	r3, r8
	bl	__aeabi_ddiv
	movw	r3, #0
	mov	r2, #0
	movt	r3, #16368
	mov	r4, r0
	mov	r5, r1
	bl	__aeabi_dcmpge
	cmp	r0, #0
	moveq	r0, r4
	moveq	r1, r5
	addeq	sp, sp, #4
	popeq	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB146_3:
	movw	r1, #0
	mov	r0, #0
	movt	r1, #16368
	mov	r2, #0
	mov	r3, #0
	add	sp, sp, #4
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	b	nextafter
.Lfunc_end146:
	.size	_ZSt18generate_canonicalIdLj53ESt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EEET_RT1_, .Lfunc_end146-_ZSt18generate_canonicalIdLj53ESt23mersenne_twister_engineIjLj32ELj624ELj397ELj31ELj2567483615ELj11ELj4294967295ELj7ELj2636928640ELj15ELj4022730752ELj18ELj1812433253EEET_RT1_
	.fnend
                                        @ -- End function
	.section	.text._ZNSt23mersenne_twister_engineIyLj64ELj312ELj156ELj31ELy13043109905998158313ELj29ELy6148914691236517205ELj17ELy8202884508482404352ELj37ELy18444473444759240704ELj43ELy6364136223846793005EE11_M_gen_randEv,"axG",%progbits,_ZNSt23mersenne_twister_engineIyLj64ELj312ELj156ELj31ELy13043109905998158313ELj29ELy6148914691236517205ELj17ELy8202884508482404352ELj37ELy18444473444759240704ELj43ELy6364136223846793005EE11_M_gen_randEv,comdat
	.weak	_ZNSt23mersenne_twister_engineIyLj64ELj312ELj156ELj31ELy13043109905998158313ELj29ELy6148914691236517205ELj17ELy8202884508482404352ELj37ELy18444473444759240704ELj43ELy6364136223846793005EE11_M_gen_randEv @ -- Begin function _ZNSt23mersenne_twister_engineIyLj64ELj312ELj156ELj31ELy13043109905998158313ELj29ELy6148914691236517205ELj17ELy8202884508482404352ELj37ELy18444473444759240704ELj43ELy6364136223846793005EE11_M_gen_randEv
	.p2align	2
	.type	_ZNSt23mersenne_twister_engineIyLj64ELj312ELj156ELj31ELy13043109905998158313ELj29ELy6148914691236517205ELj17ELy8202884508482404352ELj37ELy18444473444759240704ELj43ELy6364136223846793005EE11_M_gen_randEv,%function
	.code	32                              @ @_ZNSt23mersenne_twister_engineIyLj64ELj312ELj156ELj31ELy13043109905998158313ELj29ELy6148914691236517205ELj17ELy8202884508482404352ELj37ELy18444473444759240704ELj43ELy6364136223846793005EE11_M_gen_randEv
_ZNSt23mersenne_twister_engineIyLj64ELj312ELj156ELj31ELy13043109905998158313ELj29ELy6148914691236517205ELj17ELy8202884508482404352ELj37ELy18444473444759240704ELj43ELy6364136223846793005EE11_M_gen_randEv:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#8
	sub	sp, sp, #8
	movw	r1, #1240
	ldr	r6, [r0]
	ldr	r5, [r0, #4]
	movw	r11, #28506
	movw	lr, #6633
	add	r1, r0, r1
	add	r10, r0, #1248
	str	r1, [sp]                        @ 4-byte Spill
	movw	r1, #2488
	movt	r11, #46338
	movt	lr, #43366
	mov	r4, #0
	add	r1, r0, r1
	str	r1, [sp, #4]                    @ 4-byte Spill
.LBB147_1:                              @ =>This Inner Loop Header: Depth=1
	add	r7, r0, r4
	and	r6, r6, #-2147483648
	lsrs	r5, r5, #1
	ldrd	r8, r9, [r7, #8]
	ldr	r3, [r7, #1252]
	bic	r1, r8, #-2147483647
	orr	r1, r1, r6
	ldr	r6, [r7, #1248]
	rrx	r1, r1
	eor	r1, r1, r6
	and	r6, r8, #1
	rsb	r6, r6, #0
	and	r12, r6, lr
	eor	r1, r1, r12
	str	r1, [r0, r4]
	add	r4, r4, #8
	eor	r1, r5, r3
	and	r3, r6, r11
	cmp	r4, #1248
	mov	r6, r8
	mov	r5, r9
	eor	r1, r1, r3
	str	r1, [r7, #4]
	bne	.LBB147_1
@ %bb.2:
	movw	r4, #64280
	ldm	r10, {r6, r9}
	mov	r1, #0
	movt	r4, #65535
.LBB147_3:                              @ =>This Inner Loop Header: Depth=1
	mov	r2, r0
	and	r6, r6, #-2147483648
	ldr	r7, [r2, -r4]!
	mov	r3, r0
	ldr	r12, [r3, r1]!
	lsrs	r8, r9, #1
	bic	r5, r7, #-2147483647
	sub	r4, r4, #8
	orr	r5, r5, r6
	and	r6, r7, #1
	rsb	r6, r6, #0
	add	r1, r1, #8
	rrx	r5, r5
	eor	r12, r5, r12
	and	r5, r6, lr
	and	r6, r6, r11
	eor	r5, r12, r5
	str	r5, [r3, #1248]
	ldr	r5, [r3, #4]
	cmn	r4, #2496
	ldr	r9, [r2, #4]
	eor	r5, r8, r5
	eor	r6, r5, r6
	str	r6, [r3, #1252]
	mov	r6, r7
	bne	.LBB147_3
@ %bb.4:
	ldr	r7, [sp, #4]                    @ 4-byte Reload
	mov	r1, #0
	str	r1, [r0, #2496]
	ldr	r0, [r0]
	ldrd	r4, r5, [r7]
	ldr	r6, [sp]                        @ 4-byte Reload
	and	r1, r0, #1
	and	r3, r4, #-2147483648
	bic	r0, r0, #-2147483647
	orr	r0, r0, r3
	lsrs	r3, r5, #1
	ldrd	r4, r5, [r6]
	rsb	r1, r1, #0
	rrx	r0, r0
	and	r2, r1, lr
	eor	r0, r0, r4
	and	r1, r1, r11
	eor	r0, r0, r2
	eor	r2, r3, r5
	eor	r1, r2, r1
	strd	r0, r1, [r7]
	add	sp, sp, #8
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.Lfunc_end147:
	.size	_ZNSt23mersenne_twister_engineIyLj64ELj312ELj156ELj31ELy13043109905998158313ELj29ELy6148914691236517205ELj17ELy8202884508482404352ELj37ELy18444473444759240704ELj43ELy6364136223846793005EE11_M_gen_randEv, .Lfunc_end147-_ZNSt23mersenne_twister_engineIyLj64ELj312ELj156ELj31ELy13043109905998158313ELj29ELy6148914691236517205ELj17ELy8202884508482404352ELj37ELy18444473444759240704ELj43ELy6364136223846793005EE11_M_gen_randEv
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text._ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE22_M_emplace_hint_uniqueIJRKSt21piecewise_construct_tSt5tupleIJOiEESL_IJEEEEESt17_Rb_tree_iteratorISA_ESt23_Rb_tree_const_iteratorISA_EDpOT_,"axG",%progbits,_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE22_M_emplace_hint_uniqueIJRKSt21piecewise_construct_tSt5tupleIJOiEESL_IJEEEEESt17_Rb_tree_iteratorISA_ESt23_Rb_tree_const_iteratorISA_EDpOT_,comdat
	.weak	_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE22_M_emplace_hint_uniqueIJRKSt21piecewise_construct_tSt5tupleIJOiEESL_IJEEEEESt17_Rb_tree_iteratorISA_ESt23_Rb_tree_const_iteratorISA_EDpOT_ @ -- Begin function _ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE22_M_emplace_hint_uniqueIJRKSt21piecewise_construct_tSt5tupleIJOiEESL_IJEEEEESt17_Rb_tree_iteratorISA_ESt23_Rb_tree_const_iteratorISA_EDpOT_
	.p2align	2
	.type	_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE22_M_emplace_hint_uniqueIJRKSt21piecewise_construct_tSt5tupleIJOiEESL_IJEEEEESt17_Rb_tree_iteratorISA_ESt23_Rb_tree_const_iteratorISA_EDpOT_,%function
	.code	32                              @ @_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE22_M_emplace_hint_uniqueIJRKSt21piecewise_construct_tSt5tupleIJOiEESL_IJEEEEESt17_Rb_tree_iteratorISA_ESt23_Rb_tree_const_iteratorISA_EDpOT_
_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE22_M_emplace_hint_uniqueIJRKSt21piecewise_construct_tSt5tupleIJOiEESL_IJEEEEESt17_Rb_tree_iteratorISA_ESt23_Rb_tree_const_iteratorISA_EDpOT_:
.Lfunc_begin52:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, lr}
	push	{r4, r5, r6, r7, r8, lr}
	.pad	#16
	sub	sp, sp, #16
	mov	r5, r0
	str	r0, [sp, #8]
	ldr	r0, [r0]
	mov	r8, r1
	mov	r4, r3
	mov	r2, #4
	ldr	r1, [r0]
	ldr	r3, [r1, #8]
	mov	r1, #48
	blx	r3
	mov	r6, r0
	ldr	r0, [r4]
	ldr	r1, [r5]
	mov	r4, r6
	str	r1, [r6, #20]
	mov	r1, #0
	ldr	r0, [r0]
	mov	r7, r6
	strb	r1, [r4, #32]!
	str	r0, [r7, #16]!
	str	r1, [r6, #28]
	str	r4, [r6, #24]
	str	r6, [sp, #12]
.Ltmp852:
	mov	r0, sp
	mov	r1, r5
	mov	r2, r8
	mov	r3, r7
	bl	_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE29_M_get_insert_hint_unique_posESt23_Rb_tree_const_iteratorISA_ERS1_
.Ltmp853:
@ %bb.1:
	ldr	r2, [sp, #4]
	cmp	r2, #0
	beq	.LBB148_6
@ %bb.2:
	ldr	r1, [sp]
	add	r3, r5, #8
	mov	r0, #1
	cmp	r1, #0
	bne	.LBB148_5
@ %bb.3:
	cmp	r3, r2
	beq	.LBB148_5
@ %bb.4:
	ldr	r1, [r2, #16]
	mov	r0, #0
	ldr	r7, [r7]
	cmp	r7, r1
	movwlt	r0, #1
.LBB148_5:
	mov	r1, r6
	bl	_ZSt29_Rb_tree_insert_and_rebalancebPSt18_Rb_tree_node_baseS0_RS_
	ldr	r0, [r5, #24]
	add	r0, r0, #1
	str	r0, [r5, #24]
	b	.LBB148_9
.LBB148_6:
	ldr	r1, [r6, #24]
	ldr	r7, [sp]
	cmp	r1, r4
	beq	.LBB148_8
@ %bb.7:
	ldr	r0, [r6, #20]
	ldr	r2, [r6, #32]
	ldr	r3, [r0]
	ldr	r4, [r3, #12]
.Ltmp855:
	add	r2, r2, #1
	mov	r3, #1
	blx	r4
.Ltmp856:
.LBB148_8:
	ldr	r0, [r5]
	ldr	r1, [r0]
	ldr	r5, [r1, #12]
.Ltmp858:
	mov	r1, r6
	mov	r2, #48
	mov	r3, #4
	blx	r5
.Ltmp859:
	mov	r6, r7
.LBB148_9:
	mov	r0, r6
	add	sp, sp, #16
	pop	{r4, r5, r6, r7, r8, pc}
.LBB148_10:
.Ltmp857:
	bl	__clang_call_terminate
.LBB148_11:
.Ltmp860:
	bl	__clang_call_terminate
.LBB148_12:
.Ltmp854:
	add	r0, sp, #8
	bl	_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE10_Auto_nodeD2Ev
	bl	__cxa_end_cleanup
.Lfunc_end148:
	.size	_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE22_M_emplace_hint_uniqueIJRKSt21piecewise_construct_tSt5tupleIJOiEESL_IJEEEEESt17_Rb_tree_iteratorISA_ESt23_Rb_tree_const_iteratorISA_EDpOT_, .Lfunc_end148-_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE22_M_emplace_hint_uniqueIJRKSt21piecewise_construct_tSt5tupleIJOiEESL_IJEEEEESt17_Rb_tree_iteratorISA_ESt23_Rb_tree_const_iteratorISA_EDpOT_
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table148:
.Lexception52:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	0                               @ @TType Encoding = absptr
	.uleb128 .Lttbase33-.Lttbaseref33
.Lttbaseref33:
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end52-.Lcst_begin52
.Lcst_begin52:
	.uleb128 .Lfunc_begin52-.Lfunc_begin52  @ >> Call Site 1 <<
	.uleb128 .Ltmp852-.Lfunc_begin52        @   Call between .Lfunc_begin52 and .Ltmp852
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp852-.Lfunc_begin52        @ >> Call Site 2 <<
	.uleb128 .Ltmp853-.Ltmp852              @   Call between .Ltmp852 and .Ltmp853
	.uleb128 .Ltmp854-.Lfunc_begin52        @     jumps to .Ltmp854
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp855-.Lfunc_begin52        @ >> Call Site 3 <<
	.uleb128 .Ltmp856-.Ltmp855              @   Call between .Ltmp855 and .Ltmp856
	.uleb128 .Ltmp857-.Lfunc_begin52        @     jumps to .Ltmp857
	.byte	1                               @   On action: 1
	.uleb128 .Ltmp858-.Lfunc_begin52        @ >> Call Site 4 <<
	.uleb128 .Ltmp859-.Ltmp858              @   Call between .Ltmp858 and .Ltmp859
	.uleb128 .Ltmp860-.Lfunc_begin52        @     jumps to .Ltmp860
	.byte	1                               @   On action: 1
	.uleb128 .Ltmp859-.Lfunc_begin52        @ >> Call Site 5 <<
	.uleb128 .Lfunc_end148-.Ltmp859         @   Call between .Ltmp859 and .Lfunc_end148
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end52:
	.byte	1                               @ >> Action Record 1 <<
                                        @   Catch TypeInfo 1
	.byte	0                               @   No further actions
	.p2align	2
                                        @ >> Catch TypeInfos <<
	.long	0                               @ TypeInfo 1
.Lttbase33:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE29_M_get_insert_hint_unique_posESt23_Rb_tree_const_iteratorISA_ERS1_,"axG",%progbits,_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE29_M_get_insert_hint_unique_posESt23_Rb_tree_const_iteratorISA_ERS1_,comdat
	.weak	_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE29_M_get_insert_hint_unique_posESt23_Rb_tree_const_iteratorISA_ERS1_ @ -- Begin function _ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE29_M_get_insert_hint_unique_posESt23_Rb_tree_const_iteratorISA_ERS1_
	.p2align	2
	.type	_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE29_M_get_insert_hint_unique_posESt23_Rb_tree_const_iteratorISA_ERS1_,%function
	.code	32                              @ @_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE29_M_get_insert_hint_unique_posESt23_Rb_tree_const_iteratorISA_ERS1_
_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE29_M_get_insert_hint_unique_posESt23_Rb_tree_const_iteratorISA_ERS1_:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#4
	sub	sp, sp, #4
	add	r5, r1, #8
	mov	r11, r2
	mov	r4, r0
	cmp	r5, r2
	beq	.LBB149_6
@ %bb.1:
	ldr	r0, [r11, #16]
	ldr	r6, [r3]
	cmp	r6, r0
	bge	.LBB149_16
@ %bb.2:
	ldr	r9, [r1, #16]
	cmp	r9, r11
	beq	.LBB149_5
@ %bb.3:
	mov	r0, r11
	mov	r7, r1
	bl	_ZSt18_Rb_tree_decrementPSt18_Rb_tree_node_base
	mov	r1, r0
	ldr	r0, [r0, #16]
	cmp	r0, r6
	bge	.LBB149_23
@ %bb.4:
	ldr	r0, [r1, #12]
	cmp	r0, #0
	beq	.LBB149_38
.LBB149_5:
	str	r11, [r4]
	str	r11, [r4, #4]
	add	sp, sp, #4
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB149_6:
	ldr	r0, [r1, #24]
	cmp	r0, #0
	beq	.LBB149_8
@ %bb.7:
	ldr	r5, [r1, #20]
	ldr	r0, [r3]
	ldr	r2, [r5, #16]
	cmp	r2, r0
	blt	.LBB149_36
.LBB149_8:
	ldr	r7, [r1, #12]
	cmp	r7, #0
	beq	.LBB149_12
@ %bb.9:
	ldr	r0, [r3]
.LBB149_10:                             @ =>This Inner Loop Header: Depth=1
	ldr	r2, [r7, #16]
	mov	r11, r7
	mov	r7, #12
	cmp	r0, r2
	movwlt	r7, #8
	ldr	r7, [r11, r7]
	cmp	r7, #0
	bne	.LBB149_10
@ %bb.11:
	cmp	r0, r2
	mov	r6, r11
	bge	.LBB149_14
.LBB149_12:
	ldr	r0, [r1, #16]
	cmp	r11, r0
	beq	.LBB149_29
@ %bb.13:
	mov	r0, r11
	mov	r5, r3
	bl	_ZSt18_Rb_tree_decrementPSt18_Rb_tree_node_base
	mov	r6, r0
	ldr	r0, [r5]
	ldr	r2, [r6, #16]
.LBB149_14:
	cmp	r2, r0
	blt	.LBB149_21
@ %bb.15:
	mov	r7, #0
	strd	r6, r7, [r4]
	add	sp, sp, #4
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB149_16:
	cmp	r0, r6
	bge	.LBB149_22
@ %bb.17:
	ldr	r0, [r1, #20]
	cmp	r0, r11
	beq	.LBB149_21
@ %bb.18:
	mov	r0, r11
	mov	r7, r1
	bl	_ZSt18_Rb_tree_incrementPSt18_Rb_tree_node_base
	ldr	r1, [r0, #16]
	cmp	r6, r1
	bge	.LBB149_30
@ %bb.19:
	ldr	r1, [r11, #12]
	cmp	r1, #0
	beq	.LBB149_21
@ %bb.20:
	str	r0, [r4]
	str	r0, [r4, #4]
	add	sp, sp, #4
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB149_21:
	mov	r10, #0
	strd	r10, r11, [r4]
	add	sp, sp, #4
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB149_22:
	mov	r1, #0
	str	r11, [r4]
	str	r1, [r4, #4]
	add	sp, sp, #4
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB149_23:
	ldr	r1, [r7, #12]
	cmp	r1, #0
	beq	.LBB149_26
.LBB149_24:                             @ =>This Inner Loop Header: Depth=1
	ldr	r0, [r1, #16]
	mov	r5, r1
	mov	r1, #12
	cmp	r6, r0
	movwlt	r1, #8
	ldr	r1, [r5, r1]
	cmp	r1, #0
	bne	.LBB149_24
@ %bb.25:
	cmp	r6, r0
	mov	r2, r5
	bge	.LBB149_28
.LBB149_26:
	cmp	r5, r9
	beq	.LBB149_39
@ %bb.27:
	mov	r0, r5
	bl	_ZSt18_Rb_tree_decrementPSt18_Rb_tree_node_base
	mov	r2, r0
	ldr	r0, [r0, #16]
.LBB149_28:
	cmp	r0, r6
	blt	.LBB149_36
	b	.LBB149_37
.LBB149_29:
	mov	r0, #0
	stm	r4, {r0, r11}
	add	sp, sp, #4
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB149_30:
	ldr	r2, [r7, #12]
	mov	r0, r7
	cmp	r2, #0
	beq	.LBB149_33
.LBB149_31:                             @ =>This Inner Loop Header: Depth=1
	ldr	r1, [r2, #16]
	mov	r5, r2
	mov	r2, #12
	cmp	r6, r1
	movwlt	r2, #8
	ldr	r2, [r5, r2]
	cmp	r2, #0
	bne	.LBB149_31
@ %bb.32:
	cmp	r6, r1
	mov	r2, r5
	bge	.LBB149_35
.LBB149_33:
	ldr	r0, [r0, #16]
	cmp	r5, r0
	beq	.LBB149_36
@ %bb.34:
	mov	r0, r5
	bl	_ZSt18_Rb_tree_decrementPSt18_Rb_tree_node_base
	ldr	r1, [r0, #16]
	mov	r2, r0
.LBB149_35:
	cmp	r1, r6
	bge	.LBB149_37
.LBB149_36:
	mov	r0, #0
	stm	r4, {r0, r5}
	add	sp, sp, #4
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB149_37:
	mov	r3, #0
	strd	r2, r3, [r4]
	add	sp, sp, #4
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB149_38:
	mov	r0, #0
	strd	r0, r1, [r4]
	add	sp, sp, #4
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB149_39:
	mov	r8, #0
	strd	r8, r9, [r4]
	add	sp, sp, #4
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.Lfunc_end149:
	.size	_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE29_M_get_insert_hint_unique_posESt23_Rb_tree_const_iteratorISA_ERS1_, .Lfunc_end149-_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE29_M_get_insert_hint_unique_posESt23_Rb_tree_const_iteratorISA_ERS1_
	.fnend
                                        @ -- End function
	.section	.text._ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE10_Auto_nodeD2Ev,"axG",%progbits,_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE10_Auto_nodeD2Ev,comdat
	.weak	_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE10_Auto_nodeD2Ev @ -- Begin function _ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE10_Auto_nodeD2Ev
	.p2align	2
	.type	_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE10_Auto_nodeD2Ev,%function
	.code	32                              @ @_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE10_Auto_nodeD2Ev
_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE10_Auto_nodeD2Ev:
.Lfunc_begin53:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r11, lr}
	push	{r4, r5, r6, r7, r11, lr}
	ldr	r4, [r0, #4]
	cmp	r4, #0
	beq	.LBB150_4
@ %bb.1:
	ldr	r1, [r4, #24]
	mov	r7, r0
	ldr	r6, [r0]
	add	r0, r4, #32
	cmp	r1, r0
	beq	.LBB150_3
@ %bb.2:
	ldr	r0, [r4, #20]
	ldr	r2, [r4, #32]
	ldr	r3, [r0]
	ldr	r5, [r3, #12]
.Ltmp861:
	add	r2, r2, #1
	mov	r3, #1
	blx	r5
.Ltmp862:
.LBB150_3:
	ldr	r0, [r6]
	ldr	r1, [r0]
	ldr	r6, [r1, #12]
.Ltmp864:
	mov	r1, r4
	mov	r2, #48
	mov	r3, #4
	blx	r6
.Ltmp865:
	mov	r0, r7
.LBB150_4:
	pop	{r4, r5, r6, r7, r11, pc}
.LBB150_5:
.Ltmp863:
	bl	__clang_call_terminate
.LBB150_6:
.Ltmp866:
	bl	__clang_call_terminate
.Lfunc_end150:
	.size	_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE10_Auto_nodeD2Ev, .Lfunc_end150-_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE10_Auto_nodeD2Ev
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table150:
.Lexception53:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	0                               @ @TType Encoding = absptr
	.uleb128 .Lttbase34-.Lttbaseref34
.Lttbaseref34:
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end53-.Lcst_begin53
.Lcst_begin53:
	.uleb128 .Ltmp861-.Lfunc_begin53        @ >> Call Site 1 <<
	.uleb128 .Ltmp862-.Ltmp861              @   Call between .Ltmp861 and .Ltmp862
	.uleb128 .Ltmp863-.Lfunc_begin53        @     jumps to .Ltmp863
	.byte	1                               @   On action: 1
	.uleb128 .Ltmp864-.Lfunc_begin53        @ >> Call Site 2 <<
	.uleb128 .Ltmp865-.Ltmp864              @   Call between .Ltmp864 and .Ltmp865
	.uleb128 .Ltmp866-.Lfunc_begin53        @     jumps to .Ltmp866
	.byte	1                               @   On action: 1
.Lcst_end53:
	.byte	1                               @ >> Action Record 1 <<
                                        @   Catch TypeInfo 1
	.byte	0                               @   No further actions
	.p2align	2
                                        @ >> Catch TypeInfos <<
	.long	0                               @ TypeInfo 1
.Lttbase34:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE12_M_erase_auxESt23_Rb_tree_const_iteratorISA_ESI_,"axG",%progbits,_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE12_M_erase_auxESt23_Rb_tree_const_iteratorISA_ESI_,comdat
	.weak	_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE12_M_erase_auxESt23_Rb_tree_const_iteratorISA_ESI_ @ -- Begin function _ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE12_M_erase_auxESt23_Rb_tree_const_iteratorISA_ESI_
	.p2align	2
	.type	_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE12_M_erase_auxESt23_Rb_tree_const_iteratorISA_ESI_,%function
	.code	32                              @ @_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE12_M_erase_auxESt23_Rb_tree_const_iteratorISA_ESI_
_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE12_M_erase_auxESt23_Rb_tree_const_iteratorISA_ESI_:
.Lfunc_begin54:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r11, lr}
	mov	r5, r0
	add	r9, r0, #8
	ldr	r0, [r0, #16]
	mov	r8, r2
	mov	r7, r1
	cmp	r0, r1
	cmpeq	r9, r8
	beq	.LBB151_7
@ %bb.1:
	cmp	r7, r8
	beq	.LBB151_6
.LBB151_2:                              @ =>This Inner Loop Header: Depth=1
	mov	r0, r7
	bl	_ZSt18_Rb_tree_incrementPKSt18_Rb_tree_node_base
	mov	r4, r0
	mov	r0, r7
	mov	r1, r9
	bl	_ZSt28_Rb_tree_rebalance_for_erasePSt18_Rb_tree_node_baseRS_
	ldr	r1, [r0, #24]
	mov	r7, r0
	add	r0, r0, #32
	cmp	r1, r0
	beq	.LBB151_4
@ %bb.3:                                @   in Loop: Header=BB151_2 Depth=1
	ldr	r0, [r7, #20]
	ldr	r2, [r7, #32]
	ldr	r3, [r0]
	ldr	r6, [r3, #12]
.Ltmp867:
	add	r2, r2, #1
	mov	r3, #1
	blx	r6
.Ltmp868:
.LBB151_4:                              @   in Loop: Header=BB151_2 Depth=1
	ldr	r0, [r5]
	ldr	r1, [r0]
	ldr	r6, [r1, #12]
.Ltmp870:
	mov	r1, r7
	mov	r2, #48
	mov	r3, #4
	blx	r6
.Ltmp871:
@ %bb.5:                                @   in Loop: Header=BB151_2 Depth=1
	ldr	r0, [r5, #24]
	cmp	r4, r8
	mov	r7, r4
	sub	r0, r0, #1
	str	r0, [r5, #24]
	bne	.LBB151_2
.LBB151_6:
	pop	{r4, r5, r6, r7, r8, r9, r11, pc}
.LBB151_7:
	ldr	r1, [r5, #12]
.Ltmp873:
	mov	r0, r5
	bl	_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE8_M_eraseEPSt13_Rb_tree_nodeISA_E
.Ltmp874:
@ %bb.8:
	mov	r0, #0
	str	r8, [r5, #16]
	str	r0, [r5, #12]
	str	r8, [r5, #20]
	str	r0, [r5, #24]
	pop	{r4, r5, r6, r7, r8, r9, r11, pc}
.LBB151_9:
.Ltmp875:
	bl	__clang_call_terminate
.LBB151_10:
.Ltmp869:
	bl	__clang_call_terminate
.LBB151_11:
.Ltmp872:
	bl	__clang_call_terminate
.Lfunc_end151:
	.size	_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE12_M_erase_auxESt23_Rb_tree_const_iteratorISA_ESI_, .Lfunc_end151-_ZNSt8_Rb_treeIiSt4pairIKiNSt7__cxx1112basic_stringIcSt11char_traitsIcENSt3pmr21polymorphic_allocatorIcEEEEESt10_Select1stISA_ESt4lessIiENS7_ISA_EEE12_M_erase_auxESt23_Rb_tree_const_iteratorISA_ESI_
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table151:
.Lexception54:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	0                               @ @TType Encoding = absptr
	.uleb128 .Lttbase35-.Lttbaseref35
.Lttbaseref35:
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end54-.Lcst_begin54
.Lcst_begin54:
	.uleb128 .Ltmp867-.Lfunc_begin54        @ >> Call Site 1 <<
	.uleb128 .Ltmp868-.Ltmp867              @   Call between .Ltmp867 and .Ltmp868
	.uleb128 .Ltmp869-.Lfunc_begin54        @     jumps to .Ltmp869
	.byte	1                               @   On action: 1
	.uleb128 .Ltmp870-.Lfunc_begin54        @ >> Call Site 2 <<
	.uleb128 .Ltmp871-.Ltmp870              @   Call between .Ltmp870 and .Ltmp871
	.uleb128 .Ltmp872-.Lfunc_begin54        @     jumps to .Ltmp872
	.byte	1                               @   On action: 1
	.uleb128 .Ltmp873-.Lfunc_begin54        @ >> Call Site 3 <<
	.uleb128 .Ltmp874-.Ltmp873              @   Call between .Ltmp873 and .Ltmp874
	.uleb128 .Ltmp875-.Lfunc_begin54        @     jumps to .Ltmp875
	.byte	1                               @   On action: 1
.Lcst_end54:
	.byte	1                               @ >> Action Record 1 <<
                                        @   Catch TypeInfo 1
	.byte	0                               @   No further actions
	.p2align	2
                                        @ >> Catch TypeInfos <<
	.long	0                               @ TypeInfo 1
.Lttbase35:
	.p2align	2
	.fnend
                                        @ -- End function
	.text
	.p2align	2                               @ -- Begin function _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_5EEEEED0Ev
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_5EEEEED0Ev,%function
	.code	32                              @ @"_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_5EEEEED0Ev"
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_5EEEEED0Ev:
	.fnstart
@ %bb.0:
	.save	{r11, lr}
	push	{r11, lr}
	bl	_ZNSt6thread6_StateD2Ev
	pop	{r11, lr}
	b	_ZdlPv
.Lfunc_end152:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_5EEEEED0Ev, .Lfunc_end152-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_5EEEEED0Ev
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_5EEEEE6_M_runEv
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_5EEEEE6_M_runEv,%function
	.code	32                              @ @"_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_5EEEEE6_M_runEv"
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_5EEEEE6_M_runEv:
	.fnstart
@ %bb.0:
	bx	lr
.Lfunc_end153:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_5EEEEE6_M_runEv, .Lfunc_end153-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_5EEEEE6_M_runEv
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text._ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EED2Ev,"axG",%progbits,_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EED2Ev,comdat
	.weak	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EED2Ev @ -- Begin function _ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EED2Ev
	.p2align	2
	.type	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EED2Ev,%function
	.code	32                              @ @_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EED2Ev
_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EED2Ev:
	.fnstart
@ %bb.0:
	bx	lr
.Lfunc_end154:
	.size	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EED2Ev, .Lfunc_end154-_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EED2Ev
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text._ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev,"axG",%progbits,_ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev,comdat
	.weak	_ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev @ -- Begin function _ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev
	.p2align	2
	.type	_ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev,%function
	.code	32                              @ @_ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev
_ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev:
	.fnstart
@ %bb.0:
	b	_ZdlPv
.Lfunc_end155:
	.size	_ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev, .Lfunc_end155-_ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text._ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv,"axG",%progbits,_ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv,comdat
	.weak	_ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv @ -- Begin function _ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv
	.p2align	2
	.type	_ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv,%function
	.code	32                              @ @_ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv
_ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv:
	.fnstart
@ %bb.0:
	bx	lr
.Lfunc_end156:
	.size	_ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv, .Lfunc_end156-_ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv
	.fnend
                                        @ -- End function
	.section	.text._ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv,"axG",%progbits,_ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv,comdat
	.weak	_ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv @ -- Begin function _ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv
	.p2align	2
	.type	_ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv,%function
	.code	32                              @ @_ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv
_ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv:
	.fnstart
@ %bb.0:
	b	_ZdlPv
.Lfunc_end157:
	.size	_ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv, .Lfunc_end157-_ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv
	.fnend
                                        @ -- End function
	.section	.text._ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info,"axG",%progbits,_ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info,comdat
	.weak	_ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info @ -- Begin function _ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info
	.p2align	2
	.type	_ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info,%function
	.code	32                              @ @_ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info
_ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info:
	.fnstart
@ %bb.0:
	.save	{r4, lr}
	push	{r4, lr}
	add	r4, r0, #12
	ldr	r0, .LCPI158_0
.LPC158_0:
	add	r0, pc, r0
	cmp	r1, r0
	beq	.LBB158_4
@ %bb.1:
	ldr	r2, [r1, #4]
	ldr	r0, .LCPI158_1
.LPC158_1:
	add	r0, pc, r0
	cmp	r2, r0
	beq	.LBB158_4
@ %bb.2:
	ldrb	r1, [r2]
	mov	r0, #0
	cmp	r1, #42
	popeq	{r4, pc}
.LBB158_3:
	ldr	r1, .LCPI158_2
	mov	r0, r2
.LPC158_2:
	add	r1, pc, r1
	bl	strcmp
	mov	r1, r0
	mov	r0, #0
	cmp	r1, #0
	moveq	r0, r4
	pop	{r4, pc}
.LBB158_4:
	mov	r0, r4
	pop	{r4, pc}
	.p2align	2
@ %bb.5:
.LCPI158_0:
	.long	_ZZNSt19_Sp_make_shared_tag5_S_tiEvE5__tag-(.LPC158_0+8)
.LCPI158_1:
	.long	_ZTSSt19_Sp_make_shared_tag-(.LPC158_1+8)
.LCPI158_2:
	.long	_ZTSSt19_Sp_make_shared_tag-(.LPC158_2+8)
.Lfunc_end158:
	.size	_ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info, .Lfunc_end158-_ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text._ZNSt3any17_Manager_internalIiE9_S_manageENS_3_OpEPKS_PNS_4_ArgE,"axG",%progbits,_ZNSt3any17_Manager_internalIiE9_S_manageENS_3_OpEPKS_PNS_4_ArgE,comdat
	.weak	_ZNSt3any17_Manager_internalIiE9_S_manageENS_3_OpEPKS_PNS_4_ArgE @ -- Begin function _ZNSt3any17_Manager_internalIiE9_S_manageENS_3_OpEPKS_PNS_4_ArgE
	.p2align	2
	.type	_ZNSt3any17_Manager_internalIiE9_S_manageENS_3_OpEPKS_PNS_4_ArgE,%function
	.code	32                              @ @_ZNSt3any17_Manager_internalIiE9_S_manageENS_3_OpEPKS_PNS_4_ArgE
_ZNSt3any17_Manager_internalIiE9_S_manageENS_3_OpEPKS_PNS_4_ArgE:
	.fnstart
@ %bb.0:
	cmp	r0, #4
	bxhi	lr
.LBB159_1:
	adr	r3, .LJTI159_0
	ldr	r0, [r3, r0, lsl #2]
	add	pc, r3, r0
@ %bb.2:
	.p2align	2
.LJTI159_0:
	.long	.LBB159_3-.LJTI159_0
	.long	.LBB159_5-.LJTI159_0
	.long	.LBB159_4-.LJTI159_0
	.long	.LBB159_7-.LJTI159_0
	.long	.LBB159_6-.LJTI159_0
.LBB159_3:
	add	r0, r1, #4
	str	r0, [r2]
	bx	lr
.LBB159_4:
	ldr	r3, [r2]
	ldrd	r0, r1, [r1]
	str	r1, [r3, #4]
	ldr	r1, [r2]
	str	r0, [r1]
	bx	lr
.LBB159_5:
	ldr	r0, .LCPI159_0
.LPC159_0:
	ldr	r0, [pc, r0]
	str	r0, [r2]
	bx	lr
.LBB159_6:
	.save	{r4, lr}
	push	{r4, lr}
	ldr	r0, [r2]
	ldr	r3, [r1, #4]
	ldr	r4, [r1]
	str	r3, [r0, #4]
	ldr	r0, [r2]
	str	r4, [r0]
	mov	r0, #0
	str	r0, [r1]
	pop	{r4, lr}
.LBB159_7:
	bx	lr
	.p2align	2
@ %bb.8:
.LCPI159_0:
.Ltmp991:
	.long	_ZTIi(GOT_PREL)-((.LPC159_0+8)-.Ltmp991)
.Lfunc_end159:
	.size	_ZNSt3any17_Manager_internalIiE9_S_manageENS_3_OpEPKS_PNS_4_ArgE, .Lfunc_end159-_ZNSt3any17_Manager_internalIiE9_S_manageENS_3_OpEPKS_PNS_4_ArgE
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text._ZSt20__throw_bad_any_castv,"axG",%progbits,_ZSt20__throw_bad_any_castv,comdat
	.weak	_ZSt20__throw_bad_any_castv     @ -- Begin function _ZSt20__throw_bad_any_castv
	.p2align	2
	.type	_ZSt20__throw_bad_any_castv,%function
	.code	32                              @ @_ZSt20__throw_bad_any_castv
_ZSt20__throw_bad_any_castv:
	.fnstart
@ %bb.0:
	.save	{r11, lr}
	push	{r11, lr}
	mov	r0, #4
	bl	__cxa_allocate_exception
	ldr	r1, .LCPI160_0
.LPC160_0:
	add	r1, pc, r1
	add	r1, r1, #8
	str	r1, [r0]
	ldr	r1, .LCPI160_1
	ldr	r2, .LCPI160_2
.LPC160_1:
	add	r1, pc, r1
.LPC160_2:
	ldr	r2, [pc, r2]
	bl	__cxa_throw
	.p2align	2
@ %bb.1:
.LCPI160_0:
	.long	_ZTVSt12bad_any_cast-(.LPC160_0+8)
.LCPI160_1:
	.long	_ZTISt12bad_any_cast-(.LPC160_1+8)
.LCPI160_2:
.Ltmp992:
	.long	_ZNSt8bad_castD2Ev(GOT_PREL)-((.LPC160_2+8)-.Ltmp992)
.Lfunc_end160:
	.size	_ZSt20__throw_bad_any_castv, .Lfunc_end160-_ZSt20__throw_bad_any_castv
	.fnend
                                        @ -- End function
	.section	.text._ZNSt3any17_Manager_externalINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE9_S_manageENS_3_OpEPKS_PNS_4_ArgE,"axG",%progbits,_ZNSt3any17_Manager_externalINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE9_S_manageENS_3_OpEPKS_PNS_4_ArgE,comdat
	.weak	_ZNSt3any17_Manager_externalINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE9_S_manageENS_3_OpEPKS_PNS_4_ArgE @ -- Begin function _ZNSt3any17_Manager_externalINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE9_S_manageENS_3_OpEPKS_PNS_4_ArgE
	.p2align	2
	.type	_ZNSt3any17_Manager_externalINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE9_S_manageENS_3_OpEPKS_PNS_4_ArgE,%function
	.code	32                              @ @_ZNSt3any17_Manager_externalINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE9_S_manageENS_3_OpEPKS_PNS_4_ArgE
_ZNSt3any17_Manager_externalINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE9_S_manageENS_3_OpEPKS_PNS_4_ArgE:
.Lfunc_begin55:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r11, lr}
	cmp	r0, #4
	bhi	.LBB161_21
@ %bb.1:
	ldr	r6, [r1, #4]
	adr	r3, .LJTI161_0
	ldr	r0, [r3, r0, lsl #2]
	add	pc, r3, r0
@ %bb.2:
	.p2align	2
.LJTI161_0:
	.long	.LBB161_3-.LJTI161_0
	.long	.LBB161_17-.LJTI161_0
	.long	.LBB161_5-.LJTI161_0
	.long	.LBB161_13-.LJTI161_0
	.long	.LBB161_4-.LJTI161_0
.LBB161_3:
	str	r6, [r2]
	pop	{r4, r5, r6, r7, r8, r9, r11, pc}
.LBB161_4:
	ldr	r0, [r2]
	str	r6, [r0, #4]
	ldr	r0, [r2]
	ldr	r2, [r1]
	str	r2, [r0]
	mov	r0, #0
	b	.LBB161_20
.LBB161_5:
	mov	r0, #24
	mov	r9, r2
	mov	r8, r1
	bl	_Znwj
	add	r5, r0, #8
	str	r5, [r0]
	ldrd	r6, r7, [r6]
	mov	r4, r0
	cmp	r7, #16
	blo	.LBB161_10
@ %bb.6:
	cmn	r7, #1
	ble	.LBB161_24
@ %bb.7:
	add	r0, r7, #1
	cmn	r0, #1
	ble	.LBB161_22
@ %bb.8:
.Ltmp876:
	bl	_Znwj
.Ltmp877:
@ %bb.9:
	mov	r5, r0
	str	r7, [r4, #8]
	str	r0, [r4]
.LBB161_10:
	cmp	r7, #0
	mov	r0, r8
	mov	r1, r9
	beq	.LBB161_19
@ %bb.11:
	cmp	r7, #1
	bne	.LBB161_18
@ %bb.12:
	ldrb	r2, [r6]
	strb	r2, [r5]
	b	.LBB161_19
.LBB161_13:
	cmp	r6, #0
	beq	.LBB161_21
@ %bb.14:
	mov	r1, r6
	ldr	r0, [r1], #8
	cmp	r0, r1
	beq	.LBB161_16
@ %bb.15:
	bl	_ZdlPv
.LBB161_16:
	mov	r0, r6
	pop	{r4, r5, r6, r7, r8, r9, r11, lr}
	b	_ZdlPv
.LBB161_17:
	ldr	r0, .LCPI161_0
.LPC161_0:
	add	r0, pc, r0
	str	r0, [r2]
	pop	{r4, r5, r6, r7, r8, r9, r11, pc}
.LBB161_18:
	mov	r0, r5
	mov	r1, r6
	mov	r2, r7
	bl	memcpy
	mov	r1, r9
	mov	r0, r8
.LBB161_19:
	mov	r2, #0
	str	r7, [r4, #4]
	strb	r2, [r5, r7]
	ldr	r2, [r1]
	str	r4, [r2, #4]
	ldr	r1, [r1]
	ldr	r0, [r0]
.LBB161_20:
	str	r0, [r1]
.LBB161_21:
	pop	{r4, r5, r6, r7, r8, r9, r11, pc}
.LBB161_22:
.Ltmp878:
	bl	_ZSt17__throw_bad_allocv
.Ltmp879:
@ %bb.23:
.LBB161_24:
.Ltmp880:
	ldr	r0, .LCPI161_1
.LPC161_1:
	add	r0, pc, r0
	bl	_ZSt20__throw_length_errorPKc
.Ltmp881:
@ %bb.25:
.LBB161_26:
.Ltmp882:
	mov	r0, r4
	bl	_ZdlPv
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.27:
.LCPI161_0:
	.long	_ZTINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE-(.LPC161_0+8)
.LCPI161_1:
	.long	.L.str.19-(.LPC161_1+8)
.Lfunc_end161:
	.size	_ZNSt3any17_Manager_externalINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE9_S_manageENS_3_OpEPKS_PNS_4_ArgE, .Lfunc_end161-_ZNSt3any17_Manager_externalINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE9_S_manageENS_3_OpEPKS_PNS_4_ArgE
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table161:
.Lexception55:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	255                             @ @TType Encoding = omit
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end55-.Lcst_begin55
.Lcst_begin55:
	.uleb128 .Lfunc_begin55-.Lfunc_begin55  @ >> Call Site 1 <<
	.uleb128 .Ltmp876-.Lfunc_begin55        @   Call between .Lfunc_begin55 and .Ltmp876
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp876-.Lfunc_begin55        @ >> Call Site 2 <<
	.uleb128 .Ltmp877-.Ltmp876              @   Call between .Ltmp876 and .Ltmp877
	.uleb128 .Ltmp882-.Lfunc_begin55        @     jumps to .Ltmp882
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp877-.Lfunc_begin55        @ >> Call Site 3 <<
	.uleb128 .Ltmp878-.Ltmp877              @   Call between .Ltmp877 and .Ltmp878
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp878-.Lfunc_begin55        @ >> Call Site 4 <<
	.uleb128 .Ltmp881-.Ltmp878              @   Call between .Ltmp878 and .Ltmp881
	.uleb128 .Ltmp882-.Lfunc_begin55        @     jumps to .Ltmp882
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp881-.Lfunc_begin55        @ >> Call Site 5 <<
	.uleb128 .Lfunc_end161-.Ltmp881         @   Call between .Ltmp881 and .Lfunc_end161
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end55:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZNSt12bad_any_castD0Ev,"axG",%progbits,_ZNSt12bad_any_castD0Ev,comdat
	.weak	_ZNSt12bad_any_castD0Ev         @ -- Begin function _ZNSt12bad_any_castD0Ev
	.p2align	2
	.type	_ZNSt12bad_any_castD0Ev,%function
	.code	32                              @ @_ZNSt12bad_any_castD0Ev
_ZNSt12bad_any_castD0Ev:
	.fnstart
@ %bb.0:
	.save	{r11, lr}
	push	{r11, lr}
	bl	_ZNSt8bad_castD2Ev
	pop	{r11, lr}
	b	_ZdlPv
.Lfunc_end162:
	.size	_ZNSt12bad_any_castD0Ev, .Lfunc_end162-_ZNSt12bad_any_castD0Ev
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text._ZNKSt12bad_any_cast4whatEv,"axG",%progbits,_ZNKSt12bad_any_cast4whatEv,comdat
	.weak	_ZNKSt12bad_any_cast4whatEv     @ -- Begin function _ZNKSt12bad_any_cast4whatEv
	.p2align	2
	.type	_ZNKSt12bad_any_cast4whatEv,%function
	.code	32                              @ @_ZNKSt12bad_any_cast4whatEv
_ZNKSt12bad_any_cast4whatEv:
	.fnstart
@ %bb.0:
	ldr	r0, .LCPI163_0
.LPC163_0:
	add	r0, pc, r0
	bx	lr
	.p2align	2
@ %bb.1:
.LCPI163_0:
	.long	.L.str.41-(.LPC163_0+8)
.Lfunc_end163:
	.size	_ZNKSt12bad_any_cast4whatEv, .Lfunc_end163-_ZNKSt12bad_any_cast4whatEv
	.cantunwind
	.fnend
                                        @ -- End function
	.text
	.p2align	2                               @ -- Begin function _ZNSt13stop_callbackIZ4mainE3$_0E8_Cb_impl10_S_executeEPNSt10stop_token8_Stop_cbE
	.type	_ZNSt13stop_callbackIZ4mainE3$_0E8_Cb_impl10_S_executeEPNSt10stop_token8_Stop_cbE,%function
	.code	32                              @ @"_ZNSt13stop_callbackIZ4mainE3$_0E8_Cb_impl10_S_executeEPNSt10stop_token8_Stop_cbE"
_ZNSt13stop_callbackIZ4mainE3$_0E8_Cb_impl10_S_executeEPNSt10stop_token8_Stop_cbE:
.Lfunc_begin56:
	.fnstart
@ %bb.0:
	.save	{r11, lr}
	push	{r11, lr}
.Ltmp883:
	ldr	r0, .LCPI164_0
	mov	r2, #8
.LPC164_0:
	ldr	r0, [pc, r0]
	ldr	r1, .LCPI164_1
.LPC164_1:
	add	r1, pc, r1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp884:
@ %bb.1:
	pop	{r11, pc}
.LBB164_2:
.Ltmp885:
	bl	__clang_call_terminate
	.p2align	2
@ %bb.3:
.LCPI164_0:
.Ltmp993:
	.long	_ZSt4cout(GOT_PREL)-((.LPC164_0+8)-.Ltmp993)
.LCPI164_1:
	.long	.L.str.45-(.LPC164_1+8)
.Lfunc_end164:
	.size	_ZNSt13stop_callbackIZ4mainE3$_0E8_Cb_impl10_S_executeEPNSt10stop_token8_Stop_cbE, .Lfunc_end164-_ZNSt13stop_callbackIZ4mainE3$_0E8_Cb_impl10_S_executeEPNSt10stop_token8_Stop_cbE
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table164:
.Lexception56:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	0                               @ @TType Encoding = absptr
	.uleb128 .Lttbase36-.Lttbaseref36
.Lttbaseref36:
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end56-.Lcst_begin56
.Lcst_begin56:
	.uleb128 .Ltmp883-.Lfunc_begin56        @ >> Call Site 1 <<
	.uleb128 .Ltmp884-.Ltmp883              @   Call between .Ltmp883 and .Ltmp884
	.uleb128 .Ltmp885-.Lfunc_begin56        @     jumps to .Ltmp885
	.byte	1                               @   On action: 1
.Lcst_end56:
	.byte	1                               @ >> Action Record 1 <<
                                        @   Catch TypeInfo 1
	.byte	0                               @   No further actions
	.p2align	2
                                        @ >> Catch TypeInfos <<
	.long	0                               @ TypeInfo 1
.Lttbase36:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZNSt10stop_token13_Stop_state_t18_M_remove_callbackEPNS_8_Stop_cbE,"axG",%progbits,_ZNSt10stop_token13_Stop_state_t18_M_remove_callbackEPNS_8_Stop_cbE,comdat
	.weak	_ZNSt10stop_token13_Stop_state_t18_M_remove_callbackEPNS_8_Stop_cbE @ -- Begin function _ZNSt10stop_token13_Stop_state_t18_M_remove_callbackEPNS_8_Stop_cbE
	.p2align	2
	.type	_ZNSt10stop_token13_Stop_state_t18_M_remove_callbackEPNS_8_Stop_cbE,%function
	.code	32                              @ @_ZNSt10stop_token13_Stop_state_t18_M_remove_callbackEPNS_8_Stop_cbE
_ZNSt10stop_token13_Stop_state_t18_M_remove_callbackEPNS_8_Stop_cbE:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, lr}
	push	{r4, r5, r6, lr}
	mov	r4, r1
	ldr	r1, [r0, #4]
	add	r6, r0, #4
	mov	r5, r0
	b	.LBB165_2
.LBB165_1:                              @   in Loop: Header=BB165_2 Depth=1
	bl	sched_yield
	ldr	r1, [r6]
.LBB165_2:                              @ =>This Inner Loop Header: Depth=1
	tst	r1, #2
	bne	.LBB165_1
@ %bb.3:                                @   in Loop: Header=BB165_2 Depth=1
	ldrex	r0, [r6]
	cmp	r0, r1
	bne	.LBB165_6
@ %bb.4:                                @   in Loop: Header=BB165_2 Depth=1
	orr	r1, r1, #2
	strex	r2, r1, [r6]
	mov	r1, #0
	cmp	r2, #0
	bne	.LBB165_7
@ %bb.5:                                @   in Loop: Header=BB165_2 Depth=1
	dmb	ish
	mov	r1, #1
	b	.LBB165_7
.LBB165_6:                              @   in Loop: Header=BB165_2 Depth=1
	mov	r1, #0
	clrex
.LBB165_7:                              @   in Loop: Header=BB165_2 Depth=1
	cmp	r1, #0
	mov	r1, r0
	beq	.LBB165_2
@ %bb.8:
	ldr	r0, [r5, #8]
	cmp	r0, r4
	beq	.LBB165_13
@ %bb.9:
	ldr	r0, [r4, #4]
	cmp	r0, #0
	beq	.LBB165_15
@ %bb.10:
	ldr	r1, [r4, #8]
	str	r1, [r0, #8]
	cmp	r1, #0
	strne	r0, [r1, #4]
	dmb	ish
.LBB165_11:                             @ =>This Inner Loop Header: Depth=1
	ldrex	r0, [r6]
	sub	r0, r0, #2
	strex	r1, r0, [r6]
	cmp	r1, #0
	bne	.LBB165_11
.LBB165_12:
	pop	{r4, r5, r6, pc}
.LBB165_13:
	ldr	r0, [r4, #8]
	str	r0, [r5, #8]
	cmp	r0, #0
	movne	r1, #0
	strne	r1, [r0, #4]
	dmb	ish
.LBB165_14:                             @ =>This Inner Loop Header: Depth=1
	ldrex	r0, [r6]
	sub	r0, r0, #2
	strex	r1, r0, [r6]
	cmp	r1, #0
	bne	.LBB165_14
	b	.LBB165_12
.LBB165_15:
	dmb	ish
.LBB165_16:                             @ =>This Inner Loop Header: Depth=1
	ldrex	r0, [r6]
	sub	r0, r0, #2
	strex	r1, r0, [r6]
	cmp	r1, #0
	bne	.LBB165_16
@ %bb.17:
	ldr	r5, [r5, #12]
	bl	pthread_self
	cmp	r5, r0
	bne	.LBB165_19
@ %bb.18:
	ldr	r0, [r4, #12]
	cmp	r0, #0
	movne	r1, #1
	strbne	r1, [r0]
	pop	{r4, r5, r6, pc}
.LBB165_19:
	add	r0, r4, #16
	mov	r1, r0
	pop	{r4, r5, r6, lr}
	b	_ZSt26__atomic_wait_address_bareIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_EvPKiT_
.Lfunc_end165:
	.size	_ZNSt10stop_token13_Stop_state_t18_M_remove_callbackEPNS_8_Stop_cbE, .Lfunc_end165-_ZNSt10stop_token13_Stop_state_t18_M_remove_callbackEPNS_8_Stop_cbE
	.fnend
                                        @ -- End function
	.section	.text.startup,"ax",%progbits
	.p2align	2                               @ -- Begin function _GLOBAL__sub_I_library.cpp
	.type	_GLOBAL__sub_I_library.cpp,%function
	.code	32                              @ @_GLOBAL__sub_I_library.cpp
_GLOBAL__sub_I_library.cpp:
	.fnstart
@ %bb.0:
	ldr	r0, .LCPI166_0
	ldr	r1, .LCPI166_1
	ldr	r2, .LCPI166_2
.LPC166_0:
	add	r0, pc, r0
.LPC166_1:
	add	r1, pc, r1
.LPC166_2:
	add	r2, pc, r2
	b	__cxa_atexit
	.p2align	2
@ %bb.1:
.LCPI166_0:
	.long	_ZN1DD2Ev-(.LPC166_0+8)
.LCPI166_1:
	.long	_ZL2st-(.LPC166_1+8)
.LCPI166_2:
	.long	__dso_handle-(.LPC166_2+8)
.Lfunc_end166:
	.size	_GLOBAL__sub_I_library.cpp, .Lfunc_end166-_GLOBAL__sub_I_library.cpp
	.cantunwind
	.fnend
                                        @ -- End function
	.text
	.globl	_ZTH2tl                         @ -- Begin function _ZTH2tl
	.p2align	2
	.type	_ZTH2tl,%function
	.code	32                              @ @_ZTH2tl
_ZTH2tl:
	.fnstart
@ %bb.0:
	.save	{r11, lr}
	push	{r11, lr}
	ldr	r1, .LCPI167_0
	bl	__aeabi_read_tp
	ldrb	r0, [r0, r1]
	cmp	r0, #0
	popne	{r11, pc}
.LBB167_1:
	mov	r2, #1
	bl	__aeabi_read_tp
	strb	r2, [r0, r1]
	ldr	r1, .LCPI167_1
	add	r1, r0, r1
	ldr	r0, .LCPI167_2
	ldr	r2, .LCPI167_3
.LPC167_0:
	add	r0, pc, r0
.LPC167_1:
	add	r2, pc, r2
	pop	{r11, lr}
	b	__cxa_thread_atexit
	.p2align	2
@ %bb.2:
.LCPI167_0:
	.long	__tls_guard(TPOFF)
.LCPI167_1:
	.long	tl(TPOFF)
.LCPI167_2:
	.long	_ZN1DD2Ev-(.LPC167_0+8)
.LCPI167_3:
	.long	__dso_handle-(.LPC167_1+8)
.Lfunc_end167:
	.size	_ZTH2tl, .Lfunc_end167-_ZTH2tl
	.cantunwind
	.fnend
                                        @ -- End function
	.type	.L.str,%object                  @ @.str
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str:
	.asciz	"tls"
	.size	.L.str, 4

	.type	tl,%object                      @ @tl
	.section	.tdata,"awT",%progbits
	.globl	tl
	.p2align	2, 0x0
tl:
	.long	.L.str
	.size	tl, 4

	.hidden	__dso_handle
	.type	.L.str.1,%object                @ @.str.1
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.1:
	.asciz	"static"
	.size	.L.str.1, 7

	.type	_ZL2st,%object                  @ @_ZL2st
	.data
	.p2align	2, 0x0
_ZL2st:
	.long	.L.str.1
	.size	_ZL2st, 4

	.type	.L.str.3,%object                @ @.str.3
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.3:
	.asciz	"\n"
	.size	.L.str.3, 2

	.type	.L.str.4,%object                @ @.str.4
.L.str.4:
	.asciz	"kept"
	.size	.L.str.4, 5

	.type	.L.str.5,%object                @ @.str.5
.L.str.5:
	.asciz	" "
	.size	.L.str.5, 2

	.type	.L.str.6,%object                @ @.str.6
.L.str.6:
	.asciz	"ctx"
	.size	.L.str.6, 4

	.type	.L.str.7,%object                @ @.str.7
.L.str.7:
	.asciz	"ran\n"
	.size	.L.str.7, 5

	.type	_ZTSSt12bad_any_cast,%object    @ @_ZTSSt12bad_any_cast
	.section	.rodata._ZTSSt12bad_any_cast,"aG",%progbits,_ZTSSt12bad_any_cast,comdat
	.weak	_ZTSSt12bad_any_cast
_ZTSSt12bad_any_cast:
	.asciz	"St12bad_any_cast"
	.size	_ZTSSt12bad_any_cast, 17

	.type	_ZTISt12bad_any_cast,%object    @ @_ZTISt12bad_any_cast
	.section	.data.rel.ro._ZTISt12bad_any_cast,"awG",%progbits,_ZTISt12bad_any_cast,comdat
	.weak	_ZTISt12bad_any_cast
	.p2align	2, 0x0
_ZTISt12bad_any_cast:
	.long	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.long	_ZTSSt12bad_any_cast
	.long	_ZTISt8bad_cast
	.size	_ZTISt12bad_any_cast, 12

	.type	.L.str.8,%object                @ @.str.8
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.8:
	.asciz	"s"
	.size	.L.str.8, 2

	.type	_ZTSSt18bad_variant_access,%object @ @_ZTSSt18bad_variant_access
	.section	.rodata._ZTSSt18bad_variant_access,"aG",%progbits,_ZTSSt18bad_variant_access,comdat
	.weak	_ZTSSt18bad_variant_access
_ZTSSt18bad_variant_access:
	.asciz	"St18bad_variant_access"
	.size	_ZTSSt18bad_variant_access, 23

	.type	_ZTISt18bad_variant_access,%object @ @_ZTISt18bad_variant_access
	.section	.data.rel.ro._ZTISt18bad_variant_access,"awG",%progbits,_ZTISt18bad_variant_access,comdat
	.weak	_ZTISt18bad_variant_access
	.p2align	2, 0x0
_ZTISt18bad_variant_access:
	.long	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.long	_ZTSSt18bad_variant_access
	.long	_ZTISt9exception
	.size	_ZTISt18bad_variant_access, 12

	.type	_ZTSSt19bad_optional_access,%object @ @_ZTSSt19bad_optional_access
	.section	.rodata._ZTSSt19bad_optional_access,"aG",%progbits,_ZTSSt19bad_optional_access,comdat
	.weak	_ZTSSt19bad_optional_access
_ZTSSt19bad_optional_access:
	.asciz	"St19bad_optional_access"
	.size	_ZTSSt19bad_optional_access, 24

	.type	_ZTISt19bad_optional_access,%object @ @_ZTISt19bad_optional_access
	.section	.data.rel.ro._ZTISt19bad_optional_access,"awG",%progbits,_ZTISt19bad_optional_access,comdat
	.weak	_ZTISt19bad_optional_access
	.p2align	2, 0x0
_ZTISt19bad_optional_access:
	.long	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.long	_ZTSSt19bad_optional_access
	.long	_ZTISt9exception
	.size	_ZTISt19bad_optional_access, 12

	.type	.L.str.9,%object                @ @.str.9
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.9:
	.asciz	"1101"
	.size	.L.str.9, 5

	.type	.L.str.10,%object               @ @.str.10
.L.str.10:
	.asciz	"12x"
	.size	.L.str.10, 4

	.type	.L.str.11,%object               @ @.str.11
.L.str.11:
	.asciz	"2.5e3"
	.size	.L.str.11, 6

	.type	.L.str.12,%object               @ @.str.12
.L.str.12:
	.asciz	"-99999999999"
	.size	.L.str.12, 13

	.type	.L.str.13,%object               @ @.str.13
.L.str.13:
	.asciz	"ff"
	.size	.L.str.13, 3

	.type	.L.str.14,%object               @ @.str.14
.L.str.14:
	.asciz	"zz"
	.size	.L.str.14, 3

	.type	.L.str.15,%object               @ @.str.15
.L.str.15:
	.asciz	"99999999999"
	.size	.L.str.15, 12

	.type	.L.str.16,%object               @ @.str.16
.L.str.16:
	.asciz	"ab"
	.size	.L.str.16, 3

	.type	.L.str.17,%object               @ @.str.17
.L.str.17:
	.asciz	"~%s\n"
	.size	.L.str.17, 5

	.type	.L.str.18,%object               @ @.str.18
.L.str.18:
	.asciz	"basic_string: construction from null is not valid"
	.size	.L.str.18, 50

	.type	.L.str.19,%object               @ @.str.19
.L.str.19:
	.asciz	"basic_string::_M_create"
	.size	.L.str.19, 24

	.type	_ZZNSt8__detail18__waiter_pool_base6_S_forEPKvE3__w,%object @ @_ZZNSt8__detail18__waiter_pool_base6_S_forEPKvE3__w
	.section	.bss._ZZNSt8__detail18__waiter_pool_base6_S_forEPKvE3__w,"awG",%nobits,_ZZNSt8__detail18__waiter_pool_base6_S_forEPKvE3__w,comdat
	.weak	_ZZNSt8__detail18__waiter_pool_base6_S_forEPKvE3__w
	.p2align	6, 0x0
_ZZNSt8__detail18__waiter_pool_base6_S_forEPKvE3__w:
	.long	0                               @ 0x0
	.zero	60
	.long	0                               @ 0x0
	.zero	60
	.long	0                               @ 0x0
	.zero	60
	.long	0                               @ 0x0
	.zero	60
	.long	0                               @ 0x0
	.zero	60
	.long	0                               @ 0x0
	.zero	60
	.long	0                               @ 0x0
	.zero	60
	.long	0                               @ 0x0
	.zero	60
	.long	0                               @ 0x0
	.zero	60
	.long	0                               @ 0x0
	.zero	60
	.long	0                               @ 0x0
	.zero	60
	.long	0                               @ 0x0
	.zero	60
	.long	0                               @ 0x0
	.zero	60
	.long	0                               @ 0x0
	.zero	60
	.long	0                               @ 0x0
	.zero	60
	.long	0                               @ 0x0
	.zero	60
	.long	0                               @ 0x0
	.zero	60
	.long	0                               @ 0x0
	.zero	60
	.long	0                               @ 0x0
	.zero	60
	.long	0                               @ 0x0
	.zero	60
	.long	0                               @ 0x0
	.zero	60
	.long	0                               @ 0x0
	.zero	60
	.long	0                               @ 0x0
	.zero	60
	.long	0                               @ 0x0
	.zero	60
	.long	0                               @ 0x0
	.zero	60
	.long	0                               @ 0x0
	.zero	60
	.long	0                               @ 0x0
	.zero	60
	.long	0                               @ 0x0
	.zero	60
	.long	0                               @ 0x0
	.zero	60
	.long	0                               @ 0x0
	.zero	60
	.long	0                               @ 0x0
	.zero	60
	.long	0                               @ 0x0
	.zero	60
	.size	_ZZNSt8__detail18__waiter_pool_base6_S_forEPKvE3__w, 2048

	.type	.L.str.20,%object               @ @.str.20
	.section	.rodata.str1.8,"aMS",%progbits,1
	.p2align	3, 0x0
.L.str.20:
	.asciz	"default"
	.size	.L.str.20, 8

	.type	_ZTV8counting,%object           @ @_ZTV8counting
	.section	.data.rel.ro._ZTV8counting,"awG",%progbits,_ZTV8counting,comdat
	.weak	_ZTV8counting
	.p2align	2, 0x0
_ZTV8counting:
	.long	0
	.long	_ZTI8counting
	.long	_ZNSt3pmr15memory_resourceD2Ev
	.long	_ZN8countingD0Ev
	.long	_ZN8counting11do_allocateEjj
	.long	_ZN8counting13do_deallocateEPvjj
	.long	_ZNK8counting11do_is_equalERKNSt3pmr15memory_resourceE
	.size	_ZTV8counting, 28

	.type	_ZTS8counting,%object           @ @_ZTS8counting
	.section	.rodata._ZTS8counting,"aG",%progbits,_ZTS8counting,comdat
	.weak	_ZTS8counting
_ZTS8counting:
	.asciz	"8counting"
	.size	_ZTS8counting, 10

	.type	_ZTI8counting,%object           @ @_ZTI8counting
	.section	.data.rel.ro._ZTI8counting,"awG",%progbits,_ZTI8counting,comdat
	.weak	_ZTI8counting
	.p2align	2, 0x0
_ZTI8counting:
	.long	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.long	_ZTS8counting
	.long	_ZTINSt3pmr15memory_resourceE
	.size	_ZTI8counting, 12

	.type	.L.str.21,%object               @ @.str.21
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.21:
	.asciz	"vector::_M_realloc_insert"
	.size	.L.str.21, 26

	.type	.L.str.22,%object               @ @.str.22
.L.str.22:
	.asciz	"basic_string::_M_replace"
	.size	.L.str.22, 25

	.type	.L.str.23,%object               @ @.str.23
.L.str.23:
	.asciz	": "
	.size	.L.str.23, 3

	.type	.L.str.25,%object               @ @.str.25
.L.str.25:
	.asciz	"%s: __pos (which is %zu) > this->size() (which is %zu)"
	.size	.L.str.25, 55

	.type	.L.str.27,%object               @ @.str.27
.L.str.27:
	.asciz	"std::get: wrong index for variant"
	.size	.L.str.27, 34

	.type	_ZTVSt18bad_variant_access,%object @ @_ZTVSt18bad_variant_access
	.section	.data.rel.ro._ZTVSt18bad_variant_access,"awG",%progbits,_ZTVSt18bad_variant_access,comdat
	.weak	_ZTVSt18bad_variant_access
	.p2align	2, 0x0
_ZTVSt18bad_variant_access:
	.long	0
	.long	_ZTISt18bad_variant_access
	.long	_ZNSt9exceptionD2Ev
	.long	_ZNSt18bad_variant_accessD0Ev
	.long	_ZNKSt18bad_variant_access4whatEv
	.size	_ZTVSt18bad_variant_access, 20

	.type	_ZTVSt19bad_optional_access,%object @ @_ZTVSt19bad_optional_access
	.section	.data.rel.ro._ZTVSt19bad_optional_access,"awG",%progbits,_ZTVSt19bad_optional_access,comdat
	.weak	_ZTVSt19bad_optional_access
	.p2align	2, 0x0
_ZTVSt19bad_optional_access:
	.long	0
	.long	_ZTISt19bad_optional_access
	.long	_ZNSt9exceptionD2Ev
	.long	_ZNSt19bad_optional_accessD0Ev
	.long	_ZNKSt19bad_optional_access4whatEv
	.size	_ZTVSt19bad_optional_access, 20

	.type	.L.str.28,%object               @ @.str.28
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.28:
	.asciz	"bad optional access"
	.size	.L.str.28, 20

	.type	.L.str.29,%object               @ @.str.29
.L.str.29:
	.asciz	"stoi"
	.size	.L.str.29, 5

	.type	.L.str.30,%object               @ @.str.30
.L.str.30:
	.asciz	"stod"
	.size	.L.str.30, 5

	.type	.L.str.31,%object               @ @.str.31
.L.str.31:
	.asciz	"stoll"
	.size	.L.str.31, 6

	.type	.L.str.32,%object               @ @.str.32
.L.str.32:
	.asciz	"stoul"
	.size	.L.str.32, 6

	.type	.L.str.33,%object               @ @.str.33
.L.str.33:
	.asciz	"%f"
	.size	.L.str.33, 3

	.type	.L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits,%object @ @__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits
.L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits:
	.asciz	"00010203040506070809101112131415161718192021222324252627282930313233343536373839404142434445464748495051525354555657585960616263646566676869707172737475767778798081828384858687888990919293949596979899"
	.size	.L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits, 201

	.type	.L.str.34,%object               @ @.str.34
	.section	.rodata.str4.4,"aMS",%progbits,4
	.p2align	2, 0x0
.L.str.34:
	.long	37                              @ 0x25
	.long	100                             @ 0x64
	.long	0                               @ 0x0
	.size	.L.str.34, 12

	.type	.L.str.35,%object               @ @.str.35
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.35:
	.asciz	"vector::_M_range_check: __n (which is %zu) >= this->size() (which is %zu)"
	.size	.L.str.35, 74

	.type	.L.str.36,%object               @ @.str.36
.L.str.36:
	.asciz	"vector::reserve"
	.size	.L.str.36, 16

	.type	.L.str.37,%object               @ @.str.37
.L.str.37:
	.asciz	"basic_string::substr"
	.size	.L.str.37, 21

	.type	.L.str.38,%object               @ @.str.38
.L.str.38:
	.asciz	"basic_string::basic_string"
	.size	.L.str.38, 27

	.type	.L.str.39,%object               @ @.str.39
.L.str.39:
	.asciz	"once"
	.size	.L.str.39, 5

	.type	_ZTSSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE,%object @ @_ZTSSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE
	.section	.rodata._ZTSSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE,"aG",%progbits,_ZTSSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE,comdat
	.weak	_ZTSSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE
_ZTSSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE:
	.asciz	"St16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE"
	.size	_ZTSSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE, 52

	.type	_ZTSSt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE,%object @ @_ZTSSt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE
	.section	.rodata._ZTSSt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE,"aG",%progbits,_ZTSSt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE,comdat
	.weak	_ZTSSt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE
_ZTSSt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE:
	.asciz	"St11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE"
	.size	_ZTSSt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE, 47

	.type	_ZTISt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE,%object @ @_ZTISt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE
	.section	.data.rel.ro._ZTISt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE,"awG",%progbits,_ZTISt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE,comdat
	.weak	_ZTISt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE
	.p2align	2, 0x0
_ZTISt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE:
	.long	_ZTVN10__cxxabiv117__class_type_infoE+8
	.long	_ZTSSt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE
	.size	_ZTISt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE, 8

	.type	_ZTISt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE,%object @ @_ZTISt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE
	.section	.data.rel.ro._ZTISt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE,"awG",%progbits,_ZTISt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE,comdat
	.weak	_ZTISt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE
	.p2align	2, 0x0
_ZTISt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE:
	.long	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.long	_ZTSSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE
	.long	_ZTISt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE
	.size	_ZTISt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE, 12

	.type	_ZTSNSt13__future_base13_State_baseV2E,%object @ @_ZTSNSt13__future_base13_State_baseV2E
	.section	.rodata._ZTSNSt13__future_base13_State_baseV2E,"aG",%progbits,_ZTSNSt13__future_base13_State_baseV2E,comdat
	.weak	_ZTSNSt13__future_base13_State_baseV2E
_ZTSNSt13__future_base13_State_baseV2E:
	.asciz	"NSt13__future_base13_State_baseV2E"
	.size	_ZTSNSt13__future_base13_State_baseV2E, 35

	.type	_ZTINSt13__future_base13_State_baseV2E,%object @ @_ZTINSt13__future_base13_State_baseV2E
	.section	.data.rel.ro._ZTINSt13__future_base13_State_baseV2E,"awG",%progbits,_ZTINSt13__future_base13_State_baseV2E,comdat
	.weak	_ZTINSt13__future_base13_State_baseV2E
	.p2align	2, 0x0
_ZTINSt13__future_base13_State_baseV2E:
	.long	_ZTVN10__cxxabiv117__class_type_infoE+8
	.long	_ZTSNSt13__future_base13_State_baseV2E
	.size	_ZTINSt13__future_base13_State_baseV2E, 8

	.type	_ZTVNSt13__future_base13_State_baseV2E,%object @ @_ZTVNSt13__future_base13_State_baseV2E
	.section	.data.rel.ro._ZTVNSt13__future_base13_State_baseV2E,"awG",%progbits,_ZTVNSt13__future_base13_State_baseV2E,comdat
	.weak	_ZTVNSt13__future_base13_State_baseV2E
	.p2align	2, 0x0
_ZTVNSt13__future_base13_State_baseV2E:
	.long	0
	.long	_ZTINSt13__future_base13_State_baseV2E
	.long	_ZNSt13__future_base13_State_baseV2D2Ev
	.long	_ZNSt13__future_base13_State_baseV2D0Ev
	.long	_ZNSt13__future_base13_State_baseV217_M_complete_asyncEv
	.long	_ZNKSt13__future_base13_State_baseV221_M_is_deferred_futureEv
	.size	_ZTVNSt13__future_base13_State_baseV2E, 24

	.type	_ZTVNSt13__future_base7_ResultIiEE,%object @ @_ZTVNSt13__future_base7_ResultIiEE
	.section	.data.rel.ro._ZTVNSt13__future_base7_ResultIiEE,"awG",%progbits,_ZTVNSt13__future_base7_ResultIiEE,comdat
	.weak	_ZTVNSt13__future_base7_ResultIiEE
	.p2align	2, 0x0
_ZTVNSt13__future_base7_ResultIiEE:
	.long	0
	.long	_ZTINSt13__future_base7_ResultIiEE
	.long	_ZNSt13__future_base7_ResultIiE10_M_destroyEv
	.long	_ZNSt13__future_base7_ResultIiED2Ev
	.long	_ZNSt13__future_base7_ResultIiED0Ev
	.size	_ZTVNSt13__future_base7_ResultIiEE, 20

	.type	_ZTSNSt13__future_base7_ResultIiEE,%object @ @_ZTSNSt13__future_base7_ResultIiEE
	.section	.rodata._ZTSNSt13__future_base7_ResultIiEE,"aG",%progbits,_ZTSNSt13__future_base7_ResultIiEE,comdat
	.weak	_ZTSNSt13__future_base7_ResultIiEE
_ZTSNSt13__future_base7_ResultIiEE:
	.asciz	"NSt13__future_base7_ResultIiEE"
	.size	_ZTSNSt13__future_base7_ResultIiEE, 31

	.type	_ZTINSt13__future_base7_ResultIiEE,%object @ @_ZTINSt13__future_base7_ResultIiEE
	.section	.data.rel.ro._ZTINSt13__future_base7_ResultIiEE,"awG",%progbits,_ZTINSt13__future_base7_ResultIiEE,comdat
	.weak	_ZTINSt13__future_base7_ResultIiEE
	.p2align	2, 0x0
_ZTINSt13__future_base7_ResultIiEE:
	.long	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.long	_ZTSNSt13__future_base7_ResultIiEE
	.long	_ZTINSt13__future_base12_Result_baseE
	.size	_ZTINSt13__future_base7_ResultIiEE, 12

	.type	_ZTSNSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEE,%object @ @"_ZTSNSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEE"
	.section	.rodata,"a",%progbits
_ZTSNSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEE:
	.asciz	"NSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEE"
	.size	_ZTSNSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEE, 141

	.type	_ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEE,%object @ @"_ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEE"
	.section	.data.rel.ro,"aw",%progbits
	.p2align	2, 0x0
_ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEE:
	.long	_ZTVN10__cxxabiv117__class_type_infoE+8
	.long	_ZTSNSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEE
	.size	_ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEE, 8

	.type	.L.str.40,%object               @ @.str.40
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.40:
	.asciz	"std::future_error: "
	.size	.L.str.40, 20

	.type	_ZTSSt19_Sp_make_shared_tag,%object @ @_ZTSSt19_Sp_make_shared_tag
	.section	.rodata._ZTSSt19_Sp_make_shared_tag,"aG",%progbits,_ZTSSt19_Sp_make_shared_tag,comdat
	.weak	_ZTSSt19_Sp_make_shared_tag
_ZTSSt19_Sp_make_shared_tag:
	.asciz	"St19_Sp_make_shared_tag"
	.size	_ZTSSt19_Sp_make_shared_tag, 24

	.type	_ZZNSt19_Sp_make_shared_tag5_S_tiEvE5__tag,%object @ @_ZZNSt19_Sp_make_shared_tag5_S_tiEvE5__tag
	.section	.rodata._ZZNSt19_Sp_make_shared_tag5_S_tiEvE5__tag,"aG",%progbits,_ZZNSt19_Sp_make_shared_tag5_S_tiEvE5__tag,comdat
	.weak	_ZZNSt19_Sp_make_shared_tag5_S_tiEvE5__tag
	.p2align	2, 0x0
_ZZNSt19_Sp_make_shared_tag5_S_tiEvE5__tag:
	.zero	8
	.size	_ZZNSt19_Sp_make_shared_tag5_S_tiEvE5__tag, 8

	.type	_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE,%object @ @"_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE"
	.section	.data.rel.ro,"aw",%progbits
	.p2align	2, 0x0
_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE:
	.long	0
	.long	_ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE
	.long	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EED2Ev
	.long	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev
	.long	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv
	.long	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv
	.long	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info
	.size	_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE, 28

	.type	_ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE,%object @ @"_ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE"
	.section	.rodata,"a",%progbits
_ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE:
	.asciz	"St23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE"
	.size	_ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE, 149

	.type	_ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE,%object @ @"_ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE"
	.section	.data.rel.ro,"aw",%progbits
	.p2align	2, 0x0
_ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE:
	.long	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.long	_ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE
	.long	_ZTISt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE
	.size	_ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE, 12

	.type	_ZTVNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEE,%object @ @"_ZTVNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEE"
	.p2align	2, 0x0
_ZTVNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEE:
	.long	0
	.long	_ZTINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEE
	.long	_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiED2Ev
	.long	_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiED0Ev
	.long	_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiE17_M_complete_asyncEv
	.long	_ZNKSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiE21_M_is_deferred_futureEv
	.size	_ZTVNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEE, 24

	.type	_ZTSNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEE,%object @ @"_ZTSNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEE"
	.section	.rodata,"a",%progbits
_ZTSNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEE:
	.asciz	"NSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEE"
	.size	_ZTSNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEE, 86

	.type	_ZTINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEE,%object @ @"_ZTINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEE"
	.section	.data.rel.ro,"aw",%progbits
	.p2align	2, 0x0
_ZTINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEE:
	.long	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.long	_ZTSNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEE
	.long	_ZTINSt13__future_base13_State_baseV2E
	.size	_ZTINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_3iEEEEiEE, 12

	.type	_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE,%object @ @_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE
	.section	.data.rel.ro._ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE,"awG",%progbits,_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE,comdat
	.weak	_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE
	.p2align	2, 0x0
_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE:
	.long	0
	.long	_ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE
	.long	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EED2Ev
	.long	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev
	.long	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv
	.long	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv
	.long	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info
	.size	_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE, 28

	.type	_ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE,%object @ @_ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE
	.section	.rodata._ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE,"aG",%progbits,_ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE,comdat
	.weak	_ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE
_ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE:
	.asciz	"St23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE"
	.size	_ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE, 98

	.type	_ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE,%object @ @_ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE
	.section	.data.rel.ro._ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE,"awG",%progbits,_ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE,comdat
	.weak	_ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE
	.p2align	2, 0x0
_ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE:
	.long	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.long	_ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE
	.long	_ZTISt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE
	.size	_ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE, 12

	.type	_ZTVNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE,%object @ @_ZTVNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE
	.section	.data.rel.ro._ZTVNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE,"awG",%progbits,_ZTVNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE,comdat
	.weak	_ZTVNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE
	.p2align	2, 0x0
_ZTVNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE:
	.long	0
	.long	_ZTINSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE
	.long	_ZNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE10_M_destroyEv
	.long	_ZNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev
	.long	_ZNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED0Ev
	.size	_ZTVNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE, 20

	.type	_ZTSNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE,%object @ @_ZTSNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE
	.section	.rodata._ZTSNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE,"aG",%progbits,_ZTSNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE,comdat
	.weak	_ZTSNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE
_ZTSNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE:
	.asciz	"NSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE"
	.size	_ZTSNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE, 82

	.type	_ZTINSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE,%object @ @_ZTINSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE
	.section	.data.rel.ro._ZTINSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE,"awG",%progbits,_ZTINSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE,comdat
	.weak	_ZTINSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE
	.p2align	2, 0x0
_ZTINSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE:
	.long	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.long	_ZTSNSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE
	.long	_ZTINSt13__future_base12_Result_baseE
	.size	_ZTINSt13__future_base7_ResultINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE, 12

	.type	_ZTSNSt13__future_base13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOS7_EE,%object @ @_ZTSNSt13__future_base13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOS7_EE
	.section	.rodata._ZTSNSt13__future_base13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOS7_EE,"aG",%progbits,_ZTSNSt13__future_base13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOS7_EE,comdat
	.weak	_ZTSNSt13__future_base13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOS7_EE
_ZTSNSt13__future_base13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOS7_EE:
	.asciz	"NSt13__future_base13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOS7_EE"
	.size	_ZTSNSt13__future_base13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOS7_EE, 101

	.type	_ZTINSt13__future_base13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOS7_EE,%object @ @_ZTINSt13__future_base13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOS7_EE
	.section	.data.rel.ro._ZTINSt13__future_base13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOS7_EE,"awG",%progbits,_ZTINSt13__future_base13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOS7_EE,comdat
	.weak	_ZTINSt13__future_base13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOS7_EE
	.p2align	2, 0x0
_ZTINSt13__future_base13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOS7_EE:
	.long	_ZTVN10__cxxabiv117__class_type_infoE+8
	.long	_ZTSNSt13__future_base13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOS7_EE
	.size	_ZTINSt13__future_base13_State_baseV27_SetterINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEOS7_EE, 8

	.type	_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE,%object @ @"_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE"
	.section	.data.rel.ro,"aw",%progbits
	.p2align	2, 0x0
_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE:
	.long	0
	.long	_ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE
	.long	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EED2Ev
	.long	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EED0Ev
	.long	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv
	.long	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv
	.long	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info
	.size	_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE, 28

	.type	_ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE,%object @ @"_ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE"
	.section	.rodata,"a",%progbits
_ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE:
	.asciz	"St23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE"
	.size	_ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE, 116

	.type	_ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE,%object @ @"_ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE"
	.section	.data.rel.ro,"aw",%progbits
	.p2align	2, 0x0
_ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE:
	.long	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.long	_ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE
	.long	_ZTISt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE
	.size	_ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEES3_LN9__gnu_cxx12_Lock_policyE2EE, 12

	.type	_ZTVNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEE,%object @ @"_ZTVNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEE"
	.p2align	2, 0x0
_ZTVNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEE:
	.long	0
	.long	_ZTINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEE
	.long	_ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEED2Ev
	.long	_ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEED0Ev
	.long	_ZNSt13__future_base13_State_baseV217_M_complete_asyncEv
	.long	_ZNKSt13__future_base13_State_baseV221_M_is_deferred_futureEv
	.long	_ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOi
	.long	_ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS_13_State_baseV2EE
	.long	_ZNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEE8_M_resetEv
	.size	_ZTVNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEE, 36

	.type	_ZTSNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEE,%object @ @"_ZTSNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEE"
	.section	.rodata,"a",%progbits
_ZTSNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEE:
	.asciz	"NSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEE"
	.size	_ZTSNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEE, 55

	.type	_ZTSNSt13__future_base16_Task_state_baseIFiiEEE,%object @ @_ZTSNSt13__future_base16_Task_state_baseIFiiEEE
	.section	.rodata._ZTSNSt13__future_base16_Task_state_baseIFiiEEE,"aG",%progbits,_ZTSNSt13__future_base16_Task_state_baseIFiiEEE,comdat
	.weak	_ZTSNSt13__future_base16_Task_state_baseIFiiEEE
_ZTSNSt13__future_base16_Task_state_baseIFiiEEE:
	.asciz	"NSt13__future_base16_Task_state_baseIFiiEEE"
	.size	_ZTSNSt13__future_base16_Task_state_baseIFiiEEE, 44

	.type	_ZTINSt13__future_base16_Task_state_baseIFiiEEE,%object @ @_ZTINSt13__future_base16_Task_state_baseIFiiEEE
	.section	.data.rel.ro._ZTINSt13__future_base16_Task_state_baseIFiiEEE,"awG",%progbits,_ZTINSt13__future_base16_Task_state_baseIFiiEEE,comdat
	.weak	_ZTINSt13__future_base16_Task_state_baseIFiiEEE
	.p2align	2, 0x0
_ZTINSt13__future_base16_Task_state_baseIFiiEEE:
	.long	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.long	_ZTSNSt13__future_base16_Task_state_baseIFiiEEE
	.long	_ZTINSt13__future_base13_State_baseV2E
	.size	_ZTINSt13__future_base16_Task_state_baseIFiiEEE, 12

	.type	_ZTINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEE,%object @ @"_ZTINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEE"
	.section	.data.rel.ro,"aw",%progbits
	.p2align	2, 0x0
_ZTINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEE:
	.long	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.long	_ZTSNSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEE
	.long	_ZTINSt13__future_base16_Task_state_baseIFiiEEE
	.size	_ZTINSt13__future_base11_Task_stateIZ4mainE3$_4SaIiEFiiEEE, 12

	.type	_ZTVNSt13__future_base16_Task_state_baseIFiiEEE,%object @ @_ZTVNSt13__future_base16_Task_state_baseIFiiEEE
	.section	.data.rel.ro._ZTVNSt13__future_base16_Task_state_baseIFiiEEE,"awG",%progbits,_ZTVNSt13__future_base16_Task_state_baseIFiiEEE,comdat
	.weak	_ZTVNSt13__future_base16_Task_state_baseIFiiEEE
	.p2align	2, 0x0
_ZTVNSt13__future_base16_Task_state_baseIFiiEEE:
	.long	0
	.long	_ZTINSt13__future_base16_Task_state_baseIFiiEEE
	.long	_ZNSt13__future_base16_Task_state_baseIFiiEED2Ev
	.long	_ZNSt13__future_base16_Task_state_baseIFiiEED0Ev
	.long	_ZNSt13__future_base13_State_baseV217_M_complete_asyncEv
	.long	_ZNKSt13__future_base13_State_baseV221_M_is_deferred_futureEv
	.long	__cxa_pure_virtual
	.long	__cxa_pure_virtual
	.long	__cxa_pure_virtual
	.size	_ZTVNSt13__future_base16_Task_state_baseIFiiEEE, 36

	.type	_ZTSNSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEEZNS_11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOiEUlvE_iEE,%object @ @"_ZTSNSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEEZNS_11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOiEUlvE_iEE"
	.section	.rodata,"a",%progbits
_ZTSNSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEEZNS_11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOiEUlvE_iEE:
	.asciz	"NSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEEZNS_11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOiEUlvE_iEE"
	.size	_ZTSNSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEEZNS_11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOiEUlvE_iEE, 150

	.type	_ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEEZNS_11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOiEUlvE_iEE,%object @ @"_ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEEZNS_11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOiEUlvE_iEE"
	.section	.data.rel.ro,"aw",%progbits
	.p2align	2, 0x0
_ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEEZNS_11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOiEUlvE_iEE:
	.long	_ZTVN10__cxxabiv117__class_type_infoE+8
	.long	_ZTSNSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEEZNS_11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOiEUlvE_iEE
	.size	_ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEEZNS_11_Task_stateIZ4mainE3$_4SaIiEFiiEE6_M_runEOiEUlvE_iEE, 8

	.type	_ZTSNSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEEZNS_11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS_13_State_baseV2EEEUlvE_iEE,%object @ @"_ZTSNSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEEZNS_11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS_13_State_baseV2EEEUlvE_iEE"
	.section	.rodata,"a",%progbits
_ZTSNSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEEZNS_11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS_13_State_baseV2EEEUlvE_iEE:
	.asciz	"NSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEEZNS_11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS_13_State_baseV2EEEUlvE_iEE"
	.size	_ZTSNSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEEZNS_11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS_13_State_baseV2EEEUlvE_iEE, 191

	.type	_ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEEZNS_11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS_13_State_baseV2EEEUlvE_iEE,%object @ @"_ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEEZNS_11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS_13_State_baseV2EEEUlvE_iEE"
	.section	.data.rel.ro,"aw",%progbits
	.p2align	2, 0x0
_ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEEZNS_11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS_13_State_baseV2EEEUlvE_iEE:
	.long	_ZTVN10__cxxabiv117__class_type_infoE+8
	.long	_ZTSNSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEEZNS_11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS_13_State_baseV2EEEUlvE_iEE
	.size	_ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEEZNS_11_Task_stateIZ4mainE3$_4SaIiEFiiEE14_M_run_delayedEOiSt8weak_ptrINS_13_State_baseV2EEEUlvE_iEE, 8

	.type	_ZSt19piecewise_construct,%object @ @_ZSt19piecewise_construct
	.section	.rodata._ZSt19piecewise_construct,"aG",%progbits,_ZSt19piecewise_construct,comdat
	.weak	_ZSt19piecewise_construct
_ZSt19piecewise_construct:
	.zero	1
	.size	_ZSt19piecewise_construct, 1

	.type	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_5EEEEEE,%object @ @"_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_5EEEEEE"
	.section	.data.rel.ro,"aw",%progbits
	.p2align	2, 0x0
_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_5EEEEEE:
	.long	0
	.long	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_5EEEEEE
	.long	_ZNSt6thread6_StateD2Ev
	.long	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_5EEEEED0Ev
	.long	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_5EEEEE6_M_runEv
	.size	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_5EEEEEE, 20

	.type	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_5EEEEEE,%object @ @"_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_5EEEEEE"
	.section	.rodata,"a",%progbits
_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_5EEEEEE:
	.asciz	"NSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_5EEEEEE"
	.size	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_5EEEEEE, 65

	.type	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_5EEEEEE,%object @ @"_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_5EEEEEE"
	.section	.data.rel.ro,"aw",%progbits
	.p2align	2, 0x0
_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_5EEEEEE:
	.long	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.long	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_5EEEEEE
	.long	_ZTINSt6thread6_StateE
	.size	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_5EEEEEE, 12

	.type	_ZTVSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE,%object @ @_ZTVSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE
	.section	.data.rel.ro._ZTVSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE,"awG",%progbits,_ZTVSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE,comdat
	.weak	_ZTVSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE
	.p2align	2, 0x0
_ZTVSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE:
	.long	0
	.long	_ZTISt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE
	.long	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EED2Ev
	.long	_ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev
	.long	_ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv
	.long	_ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv
	.long	_ZNSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info
	.size	_ZTVSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE, 28

	.type	_ZTSSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE,%object @ @_ZTSSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE
	.section	.rodata._ZTSSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE,"aG",%progbits,_ZTSSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE,comdat
	.weak	_ZTSSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE
_ZTSSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE:
	.asciz	"St23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE"
	.size	_ZTSSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE, 65

	.type	_ZTISt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE,%object @ @_ZTISt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE
	.section	.data.rel.ro._ZTISt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE,"awG",%progbits,_ZTISt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE,comdat
	.weak	_ZTISt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE
	.p2align	2, 0x0
_ZTISt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE:
	.long	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.long	_ZTSSt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE
	.long	_ZTISt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE
	.size	_ZTISt23_Sp_counted_ptr_inplaceIiSaIvELN9__gnu_cxx12_Lock_policyE2EE, 12

	.type	_ZTSNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE,%object @ @_ZTSNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
	.section	.rodata._ZTSNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE,"aG",%progbits,_ZTSNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE,comdat
	.weak	_ZTSNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
_ZTSNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE:
	.asciz	"NSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE"
	.size	_ZTSNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE, 53

	.type	_ZTINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE,%object @ @_ZTINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
	.section	.data.rel.ro._ZTINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE,"awG",%progbits,_ZTINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE,comdat
	.weak	_ZTINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
	.p2align	2, 0x0
_ZTINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE:
	.long	_ZTVN10__cxxabiv117__class_type_infoE+8
	.long	_ZTSNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
	.size	_ZTINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE, 8

	.type	_ZTVSt12bad_any_cast,%object    @ @_ZTVSt12bad_any_cast
	.section	.data.rel.ro._ZTVSt12bad_any_cast,"awG",%progbits,_ZTVSt12bad_any_cast,comdat
	.weak	_ZTVSt12bad_any_cast
	.p2align	2, 0x0
_ZTVSt12bad_any_cast:
	.long	0
	.long	_ZTISt12bad_any_cast
	.long	_ZNSt8bad_castD2Ev
	.long	_ZNSt12bad_any_castD0Ev
	.long	_ZNKSt12bad_any_cast4whatEv
	.size	_ZTVSt12bad_any_cast, 20

	.type	.L.str.41,%object               @ @.str.41
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.41:
	.asciz	"bad any_cast"
	.size	.L.str.41, 13

	.type	.L.str.44,%object               @ @.str.44
.L.str.44:
	.asciz	"bitset::_M_copy_from_ptr"
	.size	.L.str.44, 25

	.type	.L.str.45,%object               @ @.str.45
.L.str.45:
	.asciz	"stopped\n"
	.size	.L.str.45, 9

	.type	__tls_guard,%object             @ @__tls_guard
	.section	.tbss,"awT",%nobits
__tls_guard:
	.byte	0                               @ 0x0
	.size	__tls_guard, 1

	.section	.init_array,"aw",%init_array
	.p2align	2, 0x0
	.long	_GLOBAL__sub_I_library.cpp(target1)
	.section	".linker-options","e",%llvm_linker_options
	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",%progbits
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
	.addrsig_sym __cxa_end_cleanup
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
