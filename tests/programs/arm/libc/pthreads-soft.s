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
	.file	"pthreads.cpp"
	.globl	main                            @ -- Begin function main
	.p2align	2
	.type	main,%function
	.code	32                              @ @main
main:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r11, lr}
	push	{r4, r5, r6, r7, r11, lr}
	.pad	#120
	sub	sp, sp, #120
	ldr	r0, .LCPI0_1
	mov	r1, #0
	mov	r2, #2
	mov	r3, #0
.LPC0_0:
	ldr	r0, [pc, r0]
	ldr	r0, [r0]
	bl	setvbuf
	ldr	r0, .LCPI0_2
	ldr	r1, .LCPI0_3
.LPC0_1:
	add	r0, pc, r0
.LPC0_2:
	add	r1, pc, r1
	bl	pthread_key_create
	ldr	r0, .LCPI0_4
	mov	r1, #0
	mov	r2, #3
.LPC0_3:
	add	r0, pc, r0
	bl	pthread_barrier_init
	ldr	r4, .LCPI0_5
	add	r0, sp, #116
	mov	r1, #0
	mov	r3, #0
.LPC0_4:
	add	r4, pc, r4
	mov	r2, r4
	bl	pthread_create
	add	r0, sp, #112
	mov	r1, #0
	mov	r2, r4
	mov	r3, #1
	bl	pthread_create
	ldr	r4, .LCPI0_6
.LPC0_5:
	add	r4, pc, r4
	mov	r0, r4
	bl	pthread_mutex_lock
	add	r1, sp, #104
	mov	r0, #0
	bl	clock_gettime
	mov	r0, r4
	bl	pthread_mutex_unlock
	movw	r0, #3000
	bl	usleep
	ldr	r4, .LCPI0_7
.LPC0_6:
	add	r4, pc, r4
.LBB0_1:                                @ =>This Inner Loop Header: Depth=1
	ldr	r0, [r4]
	dmb	ish
	cmp	r0, #6
	beq	.LBB0_3
@ %bb.2:                                @   in Loop: Header=BB0_1 Depth=1
	mov	r0, #300
	bl	usleep
	b	.LBB0_1
.LBB0_3:
	dmb	ish
	mov	r1, #5
	ldr	r0, .LCPI0_8
.LPC0_7:
	add	r0, pc, r0
	str	r1, [r0]
	dmb	ish
	ldr	r0, .LCPI0_9
.LPC0_8:
	add	r0, pc, r0
	bl	pthread_barrier_wait
	ldr	r5, .LCPI0_10
	cmn	r0, #1
.LPC0_9:
	add	r5, pc, r5
	bne	.LBB0_7
@ %bb.4:
	dmb	ish
.LBB0_5:                                @ =>This Inner Loop Header: Depth=1
	ldrex	r0, [r5]
	add	r0, r0, #100
	strex	r1, r0, [r5]
	cmp	r1, #0
	bne	.LBB0_5
@ %bb.6:
	dmb	ish
.LBB0_7:
	add	r4, sp, #100
	ldr	r0, [sp, #116]
	mov	r1, r4
	bl	pthread_join
	ldr	r0, [sp, #112]
	add	r1, sp, #96
	bl	pthread_join
	ldr	r1, .LCPI0_0
	bl	__aeabi_read_tp
	ldr	r0, [r0, r1]
	ldr	r1, [sp, #100]
	ldr	r2, [sp, #96]
	ldr	r3, .LCPI0_11
.LPC0_10:
	ldr	r3, [pc, r3]
	ldr	r7, .LCPI0_12
.LPC0_11:
	ldr	r7, [pc, r7]
	stm	sp, {r0, r7}
	ldr	r0, .LCPI0_13
.LPC0_12:
	add	r0, pc, r0
	bl	printf
	mov	r0, #0
	mov	r1, #0
	str	r0, [r5]
	ldr	r0, .LCPI0_14
.LPC0_13:
	add	r0, pc, r0
	bl	pthread_spin_init
	ldr	r6, .LCPI0_15
	add	r5, sp, #80
	mov	r1, #0
	mov	r3, #0
.LPC0_14:
	add	r6, pc, r6
	mov	r0, r5
	mov	r2, r6
	bl	pthread_create
	add	r0, r5, #4
	mov	r1, #0
	mov	r2, r6
	mov	r3, #0
	bl	pthread_create
	add	r0, r5, #8
	mov	r1, #0
	mov	r2, r6
	mov	r3, #0
	bl	pthread_create
	add	r0, r5, #12
	mov	r1, #0
	mov	r2, r6
	mov	r3, #0
	bl	pthread_create
	ldr	r0, [sp, #80]
	mov	r1, #0
	bl	pthread_join
	ldr	r0, [sp, #84]
	mov	r1, #0
	bl	pthread_join
	ldr	r0, [sp, #88]
	mov	r1, #0
	bl	pthread_join
	ldr	r0, [sp, #92]
	mov	r1, #0
	bl	pthread_join
	ldr	r1, .LCPI0_16
.LPC0_15:
	ldr	r1, [pc, r1]
	ldr	r5, .LCPI0_17
.LPC0_16:
	add	r5, pc, r5
	mov	r0, r5
	bl	printf
	ldr	r6, .LCPI0_18
	mov	r1, #0
	mov	r2, #0
.LPC0_17:
	add	r6, pc, r6
	mov	r0, r6
	bl	sem_init
	ldr	r2, .LCPI0_19
	add	r0, sp, #76
	mov	r1, #0
	mov	r3, #0
.LPC0_18:
	add	r2, pc, r2
	bl	pthread_create
	mov	r0, r6
	bl	sem_post
	mov	r0, #500
	bl	usleep
	ldr	r0, [sp, #76]
	bl	pthread_cancel
	mov	r1, r0
	ldr	r0, .LCPI0_20
.LPC0_19:
	add	r0, pc, r0
	bl	printf
	ldr	r0, [sp, #76]
	mov	r1, r4
	bl	pthread_join
	ldr	r0, [sp, #100]
	add	r0, r0, #1
	clz	r0, r0
	lsr	r1, r0, #5
	mov	r0, r5
	bl	printf
	add	r6, sp, #72
	mov	r0, r6
	bl	pthread_mutexattr_init
	mov	r0, r6
	mov	r1, #2
	bl	pthread_mutexattr_settype
	add	r7, sp, #48
	mov	r1, r6
	mov	r0, r7
	bl	pthread_mutex_init
	mov	r0, r7
	bl	pthread_mutex_lock
	mov	r0, r7
	bl	pthread_mutex_lock
	sub	r0, r0, #35
	clz	r0, r0
	lsr	r1, r0, #5
	mov	r0, r5
	bl	printf
	ldr	r2, .LCPI0_21
	add	r0, sp, #44
	mov	r1, #0
	mov	r3, r7
.LPC0_20:
	add	r2, pc, r2
	bl	pthread_create
	ldr	r0, [sp, #44]
	mov	r1, r4
	bl	pthread_join
	ldr	r1, [sp, #100]
	ldr	r0, .LCPI0_22
.LPC0_21:
	add	r0, pc, r0
	bl	printf
	add	r1, sp, #104
	mov	r0, #0
	bl	clock_gettime
	ldr	r0, [sp, #108]
	add	r1, r0, #1152
	add	r1, r1, #1998848
	str	r1, [sp, #108]
	movw	r1, #17792
	movt	r1, #15228
	cmp	r0, r1
	blt	.LBB0_9
@ %bb.8:
	movw	r1, #47744
	movt	r1, #50307
	add	r0, r0, r1
	str	r0, [sp, #108]
	ldr	r0, [sp, #104]
	add	r0, r0, #1
	str	r0, [sp, #104]
.LBB0_9:
	ldr	r4, .LCPI0_23
.LPC0_22:
	add	r4, pc, r4
	mov	r0, r4
	bl	pthread_mutex_lock
	ldr	r0, .LCPI0_24
	add	r2, sp, #104
	mov	r1, r4
.LPC0_23:
	add	r0, pc, r0
	bl	pthread_cond_timedwait
	sub	r0, r0, #110
	clz	r0, r0
	lsr	r1, r0, #5
	ldr	r0, .LCPI0_25
.LPC0_24:
	add	r0, pc, r0
	bl	printf
	mov	r0, r4
	bl	pthread_mutex_unlock
	add	r4, sp, #20
	mov	r1, #0
	mov	r0, r4
	bl	mtx_init
	ldr	r1, .LCPI0_26
	add	r0, sp, #16
	mov	r2, r4
.LPC0_25:
	add	r1, pc, r1
	bl	thrd_create
	ldr	r0, [sp, #16]
	add	r1, sp, #12
	bl	thrd_join
	ldr	r1, [sp, #12]
	ldr	r2, .LCPI0_27
.LPC0_26:
	ldr	r2, [pc, r2]
	ldr	r0, .LCPI0_28
.LPC0_27:
	add	r0, pc, r0
	bl	printf
	ldr	r2, .LCPI0_29
	add	r0, sp, #44
	mov	r1, #0
	mov	r3, #0
.LPC0_28:
	add	r2, pc, r2
	bl	pthread_create
	ldr	r0, [sp, #44]
	bl	pthread_detach
	mov	r0, #0
	bl	pthread_exit
	.p2align	2
@ %bb.10:
.LCPI0_0:
	.long	_ZL3own(TPOFF)
.LCPI0_1:
.Ltmp6:
	.long	stdout(GOT_PREL)-((.LPC0_0+8)-.Ltmp6)
.LCPI0_2:
	.long	_ZL3key-(.LPC0_1+8)
.LCPI0_3:
	.long	_ZL4gonePv-(.LPC0_2+8)
.LCPI0_4:
	.long	_ZL3bar-(.LPC0_3+8)
.LCPI0_5:
	.long	_ZL6playerPv-(.LPC0_4+8)
.LCPI0_6:
	.long	_ZL1m-(.LPC0_5+8)
.LCPI0_7:
	.long	_ZL5games-(.LPC0_6+8)
.LCPI0_8:
	.long	_ZL4turn-(.LPC0_7+8)
.LCPI0_9:
	.long	_ZL3bar-(.LPC0_8+8)
.LCPI0_10:
	.long	_ZL5count-(.LPC0_9+8)
.LCPI0_11:
	.long	_ZL5count-(.LPC0_10+8)
.LCPI0_12:
	.long	_ZL5freed-(.LPC0_11+8)
.LCPI0_13:
	.long	.L.str-(.LPC0_12+8)
.LCPI0_14:
	.long	_ZL4spin-(.LPC0_13+8)
.LCPI0_15:
	.long	_ZL5adderPv-(.LPC0_14+8)
.LCPI0_16:
	.long	_ZL5count-(.LPC0_15+8)
.LCPI0_17:
	.long	.L.str.1-(.LPC0_16+8)
.LCPI0_18:
	.long	_ZL3sem-(.LPC0_17+8)
.LCPI0_19:
	.long	_ZL5waitsPv-(.LPC0_18+8)
.LCPI0_20:
	.long	.L.str.2-(.LPC0_19+8)
.LCPI0_21:
	.long	_ZZ4mainEN3$_08__invokeEPv-(.LPC0_20+8)
.LCPI0_22:
	.long	.L.str.3-(.LPC0_21+8)
.LCPI0_23:
	.long	_ZL1m-(.LPC0_22+8)
.LCPI0_24:
	.long	_ZL1c-(.LPC0_23+8)
.LCPI0_25:
	.long	.L.str.1-(.LPC0_24+8)
.LCPI0_26:
	.long	_ZL3c11Pv-(.LPC0_25+8)
.LCPI0_27:
	.long	_ZL5count-(.LPC0_26+8)
.LCPI0_28:
	.long	.L.str.4-(.LPC0_27+8)
.LCPI0_29:
	.long	_ZZ4mainEN3$_18__invokeEPv-(.LPC0_28+8)
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZL4gonePv
	.type	_ZL4gonePv,%function
	.code	32                              @ @_ZL4gonePv
_ZL4gonePv:
	.fnstart
@ %bb.0:
	.save	{r4, lr}
	push	{r4, lr}
	mov	r4, r0
	bl	strlen
	dmb	ish
	ldr	r1, .LCPI1_0
.LPC1_0:
	add	r1, pc, r1
.LBB1_1:                                @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r1]
	add	r2, r2, r0
	strex	r3, r2, [r1]
	cmp	r3, #0
	bne	.LBB1_1
@ %bb.2:
	dmb	ish
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.p2align	2
@ %bb.3:
.LCPI1_0:
	.long	_ZL5freed-(.LPC1_0+8)
.Lfunc_end1:
	.size	_ZL4gonePv, .Lfunc_end1-_ZL4gonePv
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZL6playerPv
	.type	_ZL6playerPv,%function
	.code	32                              @ @_ZL6playerPv
_ZL6playerPv:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	ldr	r1, .LCPI2_2
	mov	r4, r0
	ldr	r0, .LCPI2_3
	cmp	r4, #0
	ldr	r5, .LCPI2_4
.LPC2_0:
	add	r1, pc, r1
.LPC2_1:
	add	r0, pc, r0
	moveq	r0, r1
.LPC2_2:
	ldr	r5, [pc, r5]
	bl	strdup
	mov	r1, r0
	mov	r0, r5
	bl	pthread_setspecific
	ldr	r0, .LCPI2_5
.LPC2_3:
	add	r0, pc, r0
	bl	pthread_mutex_lock
	ldr	r1, .LCPI2_0
	bl	__aeabi_read_tp
	add	r8, r0, r1
	clz	r0, r4
	lsr	r9, r0, #5
	ldr	r0, .LCPI2_6
.LPC2_4:
	ldr	r0, [pc, r0]
	cmp	r0, r4
	beq	.LBB2_3
@ %bb.1:
	ldr	r5, .LCPI2_7
	ldr	r6, .LCPI2_8
.LPC2_5:
	add	r5, pc, r5
.LPC2_6:
	add	r6, pc, r6
.LBB2_2:                                @ =>This Inner Loop Header: Depth=1
	mov	r0, r5
	mov	r1, r6
	bl	pthread_cond_wait
	ldr	r0, .LCPI2_9
.LPC2_7:
	ldr	r0, [pc, r0]
	cmp	r0, r4
	bne	.LBB2_2
.LBB2_3:
	ldr	r2, [r8]
	mov	r1, r4
	add	r0, r2, #1
	str	r0, [r8]
	ldr	r0, .LCPI2_10
.LPC2_8:
	add	r0, pc, r0
	bl	printf
	ldr	r7, .LCPI2_11
.LPC2_9:
	add	r7, pc, r7
	str	r9, [r7]
	ldr	r0, .LCPI2_12
.LPC2_10:
	ldr	r0, [pc, r0]
	ldr	r10, .LCPI2_13
	add	r0, r0, #1
.LPC2_11:
	add	r10, pc, r10
	str	r0, [r10]
	ldr	r0, .LCPI2_14
.LPC2_12:
	add	r0, pc, r0
	bl	pthread_cond_signal
	ldr	r5, .LCPI2_15
.LPC2_13:
	add	r5, pc, r5
	mov	r0, r5
	bl	pthread_mutex_unlock
	mov	r0, r5
	bl	pthread_mutex_lock
	ldr	r0, .LCPI2_16
.LPC2_14:
	ldr	r0, [pc, r0]
	cmp	r0, r4
	beq	.LBB2_6
@ %bb.4:
	ldr	r5, .LCPI2_17
	ldr	r6, .LCPI2_18
.LPC2_15:
	add	r5, pc, r5
.LPC2_16:
	add	r6, pc, r6
.LBB2_5:                                @ =>This Inner Loop Header: Depth=1
	mov	r0, r5
	mov	r1, r6
	bl	pthread_cond_wait
	ldr	r0, .LCPI2_19
.LPC2_17:
	ldr	r0, [pc, r0]
	cmp	r0, r4
	bne	.LBB2_5
.LBB2_6:
	ldr	r2, [r8]
	mov	r1, r4
	add	r0, r2, #1
	str	r0, [r8]
	ldr	r0, .LCPI2_20
.LPC2_18:
	add	r0, pc, r0
	bl	printf
	str	r9, [r7]
	ldr	r0, .LCPI2_21
.LPC2_19:
	ldr	r0, [pc, r0]
	add	r0, r0, #1
	str	r0, [r10]
	ldr	r0, .LCPI2_22
.LPC2_20:
	add	r0, pc, r0
	bl	pthread_cond_signal
	ldr	r5, .LCPI2_23
.LPC2_21:
	add	r5, pc, r5
	mov	r0, r5
	bl	pthread_mutex_unlock
	mov	r0, r5
	bl	pthread_mutex_lock
	ldr	r0, .LCPI2_24
.LPC2_22:
	ldr	r0, [pc, r0]
	cmp	r0, r4
	beq	.LBB2_9
@ %bb.7:
	ldr	r5, .LCPI2_25
	ldr	r6, .LCPI2_26
.LPC2_23:
	add	r5, pc, r5
.LPC2_24:
	add	r6, pc, r6
.LBB2_8:                                @ =>This Inner Loop Header: Depth=1
	mov	r0, r5
	mov	r1, r6
	bl	pthread_cond_wait
	ldr	r0, .LCPI2_27
.LPC2_25:
	ldr	r0, [pc, r0]
	cmp	r0, r4
	bne	.LBB2_8
.LBB2_9:
	ldr	r2, [r8]
	mov	r1, r4
	add	r0, r2, #1
	str	r0, [r8]
	ldr	r0, .LCPI2_28
.LPC2_26:
	add	r0, pc, r0
	bl	printf
	str	r9, [r7]
	ldr	r0, .LCPI2_29
.LPC2_27:
	ldr	r0, [pc, r0]
	add	r0, r0, #1
	str	r0, [r10]
	ldr	r0, .LCPI2_30
.LPC2_28:
	add	r0, pc, r0
	bl	pthread_cond_signal
	ldr	r0, .LCPI2_31
.LPC2_29:
	add	r0, pc, r0
	bl	pthread_mutex_unlock
	cmp	r4, #0
	beq	.LBB2_12
.LBB2_10:                               @ =>This Inner Loop Header: Depth=1
	ldr	r0, [r7]
	dmb	ish
	cmp	r0, #5
	beq	.LBB2_13
@ %bb.11:                               @   in Loop: Header=BB2_10 Depth=1
	mov	r0, #100
	bl	usleep
	b	.LBB2_10
.LBB2_12:
	ldr	r1, .LCPI2_1
	bl	__aeabi_read_tp
	add	r0, r0, r1
	ldr	r2, [r8]
	ldr	r1, .LCPI2_32
.LPC2_30:
	add	r1, pc, r1
	bl	sprintf
.LBB2_13:
	ldr	r0, .LCPI2_33
.LPC2_31:
	add	r0, pc, r0
	bl	pthread_barrier_wait
	cmn	r0, #1
	bne	.LBB2_17
@ %bb.14:
	dmb	ish
	ldr	r0, .LCPI2_34
.LPC2_32:
	add	r0, pc, r0
.LBB2_15:                               @ =>This Inner Loop Header: Depth=1
	ldrex	r1, [r0]
	add	r1, r1, #100
	strex	r2, r1, [r0]
	cmp	r2, #0
	bne	.LBB2_15
@ %bb.16:
	dmb	ish
.LBB2_17:
	ldr	r0, [r8]
	cmp	r4, #0
	addne	r0, r0, #40
	popne	{r4, r5, r6, r7, r8, r9, r10, pc}
.LBB2_18:
	bl	pthread_exit
	.p2align	2
@ %bb.19:
.LCPI2_0:
	.long	_ZL3own(TPOFF)
.LCPI2_1:
	.long	_ZL3buf(TPOFF)
.LCPI2_2:
	.long	.L.str.6-(.LPC2_0+8)
.LCPI2_3:
	.long	.L.str.5-(.LPC2_1+8)
.LCPI2_4:
	.long	_ZL3key-(.LPC2_2+8)
.LCPI2_5:
	.long	_ZL1m-(.LPC2_3+8)
.LCPI2_6:
	.long	_ZL4turn-(.LPC2_4+8)
.LCPI2_7:
	.long	_ZL1c-(.LPC2_5+8)
.LCPI2_8:
	.long	_ZL1m-(.LPC2_6+8)
.LCPI2_9:
	.long	_ZL4turn-(.LPC2_7+8)
.LCPI2_10:
	.long	.L.str.7-(.LPC2_8+8)
.LCPI2_11:
	.long	_ZL4turn-(.LPC2_9+8)
.LCPI2_12:
	.long	_ZL5games-(.LPC2_10+8)
.LCPI2_13:
	.long	_ZL5games-(.LPC2_11+8)
.LCPI2_14:
	.long	_ZL1c-(.LPC2_12+8)
.LCPI2_15:
	.long	_ZL1m-(.LPC2_13+8)
.LCPI2_16:
	.long	_ZL4turn-(.LPC2_14+8)
.LCPI2_17:
	.long	_ZL1c-(.LPC2_15+8)
.LCPI2_18:
	.long	_ZL1m-(.LPC2_16+8)
.LCPI2_19:
	.long	_ZL4turn-(.LPC2_17+8)
.LCPI2_20:
	.long	.L.str.7-(.LPC2_18+8)
.LCPI2_21:
	.long	_ZL5games-(.LPC2_19+8)
.LCPI2_22:
	.long	_ZL1c-(.LPC2_20+8)
.LCPI2_23:
	.long	_ZL1m-(.LPC2_21+8)
.LCPI2_24:
	.long	_ZL4turn-(.LPC2_22+8)
.LCPI2_25:
	.long	_ZL1c-(.LPC2_23+8)
.LCPI2_26:
	.long	_ZL1m-(.LPC2_24+8)
.LCPI2_27:
	.long	_ZL4turn-(.LPC2_25+8)
.LCPI2_28:
	.long	.L.str.7-(.LPC2_26+8)
.LCPI2_29:
	.long	_ZL5games-(.LPC2_27+8)
.LCPI2_30:
	.long	_ZL1c-(.LPC2_28+8)
.LCPI2_31:
	.long	_ZL1m-(.LPC2_29+8)
.LCPI2_32:
	.long	.L.str.8-(.LPC2_30+8)
.LCPI2_33:
	.long	_ZL3bar-(.LPC2_31+8)
.LCPI2_34:
	.long	_ZL5count-(.LPC2_32+8)
.Lfunc_end2:
	.size	_ZL6playerPv, .Lfunc_end2-_ZL6playerPv
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZL5adderPv
	.type	_ZL5adderPv,%function
	.code	32                              @ @_ZL5adderPv
_ZL5adderPv:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	ldr	r6, .LCPI3_0
	mov	r5, #0
	ldr	r4, .LCPI3_1
	movw	r8, #6711
	ldr	r10, .LCPI3_2
.LPC3_0:
	add	r6, pc, r6
.LPC3_1:
	add	r4, pc, r4
	movw	r9, #5000
.LPC3_2:
	add	r10, pc, r10
	movw	r7, #20000
.LBB3_1:                                @ =>This Inner Loop Header: Depth=1
	uxth	r0, r5
	lsr	r0, r0, #3
	smulbb	r0, r0, r8
	lsr	r0, r0, #22
	mls	r0, r0, r9, r5
	uxth	r0, r0
	ldr	r1, [r6, r0, lsl #2]
	add	r1, r1, #1
	str	r1, [r6, r0, lsl #2]
	mov	r0, r4
	bl	pthread_spin_lock
	ldr	r0, .LCPI3_3
.LPC3_3:
	ldr	r0, [pc, r0]
	add	r0, r0, #1
	str	r0, [r10]
	mov	r0, r4
	bl	pthread_spin_unlock
	add	r5, r5, #1
	cmp	r5, r7
	bne	.LBB3_1
@ %bb.2:
	mov	r0, #0
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
	.p2align	2
@ %bb.3:
.LCPI3_0:
	.long	_ZL3big-(.LPC3_0+8)
.LCPI3_1:
	.long	_ZL4spin-(.LPC3_1+8)
.LCPI3_2:
	.long	_ZL5count-(.LPC3_2+8)
.LCPI3_3:
	.long	_ZL5count-(.LPC3_3+8)
.Lfunc_end3:
	.size	_ZL5adderPv, .Lfunc_end3-_ZL5adderPv
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZL5waitsPv
	.type	_ZL5waitsPv,%function
	.code	32                              @ @_ZL5waitsPv
_ZL5waitsPv:
.Lfunc_begin0:
	.fnstart
@ %bb.0:
	.save	{r11, lr}
	push	{r11, lr}
.Ltmp0:
	ldr	r0, .LCPI4_0
.LPC4_0:
	add	r0, pc, r0
	bl	sem_wait
.Ltmp1:
@ %bb.1:
	ldr	r0, .LCPI4_1
.LPC4_1:
	add	r0, pc, r0
	bl	sem_post
.LBB4_2:                                @ =>This Inner Loop Header: Depth=1
.Ltmp3:
	mov	r0, #1
	bl	sleep
.Ltmp4:
	b	.LBB4_2
.LBB4_3:
.Ltmp5:
	b	.LBB4_5
.LBB4_4:
.Ltmp2:
.LBB4_5:
	ldr	r0, .LCPI4_2
	ldr	r1, .LCPI4_3
.LPC4_2:
	add	r0, pc, r0
.LPC4_3:
	add	r1, pc, r1
	bl	printf
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.6:
.LCPI4_0:
	.long	_ZL3sem-(.LPC4_0+8)
.LCPI4_1:
	.long	_ZL3sem-(.LPC4_1+8)
.LCPI4_2:
	.long	.L.str.10-(.LPC4_2+8)
.LCPI4_3:
	.long	.L.str.9-(.LPC4_3+8)
.Lfunc_end4:
	.size	_ZL5waitsPv, .Lfunc_end4-_ZL5waitsPv
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table4:
.Lexception0:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	255                             @ @TType Encoding = omit
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end0-.Lcst_begin0
.Lcst_begin0:
	.uleb128 .Ltmp0-.Lfunc_begin0           @ >> Call Site 1 <<
	.uleb128 .Ltmp1-.Ltmp0                  @   Call between .Ltmp0 and .Ltmp1
	.uleb128 .Ltmp2-.Lfunc_begin0           @     jumps to .Ltmp2
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp3-.Lfunc_begin0           @ >> Call Site 2 <<
	.uleb128 .Ltmp4-.Ltmp3                  @   Call between .Ltmp3 and .Ltmp4
	.uleb128 .Ltmp5-.Lfunc_begin0           @     jumps to .Ltmp5
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp4-.Lfunc_begin0           @ >> Call Site 3 <<
	.uleb128 .Lfunc_end4-.Ltmp4             @   Call between .Ltmp4 and .Lfunc_end4
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end0:
	.p2align	2
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZL3c11Pv
	.type	_ZL3c11Pv,%function
	.code	32                              @ @_ZL3c11Pv
_ZL3c11Pv:
	.fnstart
@ %bb.0:
	.save	{r4, lr}
	push	{r4, lr}
	mov	r4, r0
	bl	mtx_lock
	ldr	r0, .LCPI5_0
	mvn	r1, #0
.LPC5_0:
	add	r0, pc, r0
	str	r1, [r0]
	mov	r0, r4
	bl	mtx_unlock
	mov	r0, #12
	pop	{r4, pc}
	.p2align	2
@ %bb.1:
.LCPI5_0:
	.long	_ZL5count-(.LPC5_0+8)
.Lfunc_end5:
	.size	_ZL3c11Pv, .Lfunc_end5-_ZL3c11Pv
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZZ4mainEN3$_08__invokeEPv
	.type	_ZZ4mainEN3$_08__invokeEPv,%function
	.code	32                              @ @"_ZZ4mainEN3$_08__invokeEPv"
_ZZ4mainEN3$_08__invokeEPv:
	.fnstart
@ %bb.0:
	.save	{r4, lr}
	push	{r4, lr}
	mov	r4, r0
	bl	pthread_mutex_unlock
	mov	r1, r0
	mov	r0, #0
	cmp	r1, #1
	popne	{r4, pc}
.LBB6_1:
	mov	r0, r4
	bl	pthread_mutex_trylock
	sub	r0, r0, #16
	clz	r0, r0
	lsr	r0, r0, #5
	pop	{r4, pc}
.Lfunc_end6:
	.size	_ZZ4mainEN3$_08__invokeEPv, .Lfunc_end6-_ZZ4mainEN3$_08__invokeEPv
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZZ4mainEN3$_18__invokeEPv
	.type	_ZZ4mainEN3$_18__invokeEPv,%function
	.code	32                              @ @"_ZZ4mainEN3$_18__invokeEPv"
_ZZ4mainEN3$_18__invokeEPv:
	.fnstart
@ %bb.0:
	.save	{r11, lr}
	push	{r11, lr}
	mov	r0, #1000
	bl	usleep
	ldr	r0, .LCPI7_0
.LPC7_0:
	add	r0, pc, r0
	bl	puts
	mov	r0, #0
	pop	{r11, pc}
	.p2align	2
@ %bb.1:
.LCPI7_0:
	.long	.Lstr-(.LPC7_0+8)
.Lfunc_end7:
	.size	_ZZ4mainEN3$_18__invokeEPv, .Lfunc_end7-_ZZ4mainEN3$_18__invokeEPv
	.fnend
                                        @ -- End function
	.type	_ZL3key,%object                 @ @_ZL3key
	.local	_ZL3key
	.comm	_ZL3key,4,4
	.type	_ZL3bar,%object                 @ @_ZL3bar
	.local	_ZL3bar
	.comm	_ZL3bar,20,4
	.type	_ZL1m,%object                   @ @_ZL1m
	.local	_ZL1m
	.comm	_ZL1m,24,4
	.type	_ZL5games,%object               @ @_ZL5games
	.local	_ZL5games
	.comm	_ZL5games,4,4
	.type	_ZL4turn,%object                @ @_ZL4turn
	.local	_ZL4turn
	.comm	_ZL4turn,4,4
	.type	_ZL5count,%object               @ @_ZL5count
	.local	_ZL5count
	.comm	_ZL5count,4,4
	.type	.L.str,%object                  @ @.str
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str:
	.asciz	"%ld %ld %d own %d freed %d\n"
	.size	.L.str, 28

	.type	_ZL3own,%object                 @ @_ZL3own
	.section	.tdata,"awT",%progbits
	.p2align	2, 0x0
_ZL3own:
	.long	3                               @ 0x3
	.size	_ZL3own, 4

	.type	_ZL5freed,%object               @ @_ZL5freed
	.local	_ZL5freed
	.comm	_ZL5freed,4,4
	.type	_ZL4spin,%object                @ @_ZL4spin
	.local	_ZL4spin
	.comm	_ZL4spin,4,4
	.type	.L.str.1,%object                @ @.str.1
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.1:
	.asciz	"%d\n"
	.size	.L.str.1, 4

	.type	_ZL3sem,%object                 @ @_ZL3sem
	.local	_ZL3sem
	.comm	_ZL3sem,16,4
	.type	.L.str.2,%object                @ @.str.2
.L.str.2:
	.asciz	"cancel %d\n"
	.size	.L.str.2, 11

	.type	.L.str.3,%object                @ @.str.3
.L.str.3:
	.asciz	"%ld\n"
	.size	.L.str.3, 5

	.type	_ZL1c,%object                   @ @_ZL1c
	.local	_ZL1c
	.comm	_ZL1c,48,8
	.type	.L.str.4,%object                @ @.str.4
.L.str.4:
	.asciz	"%d %d\n"
	.size	.L.str.4, 7

	.type	.L.str.5,%object                @ @.str.5
.L.str.5:
	.asciz	"one"
	.size	.L.str.5, 4

	.type	.L.str.6,%object                @ @.str.6
.L.str.6:
	.asciz	"zero"
	.size	.L.str.6, 5

	.type	.L.str.7,%object                @ @.str.7
.L.str.7:
	.asciz	"turn %ld own %d\n"
	.size	.L.str.7, 17

	.type	_ZL3buf,%object                 @ @_ZL3buf
	.section	.tbss,"awT",%nobits
_ZL3buf:
	.zero	100
	.size	_ZL3buf, 100

	.type	.L.str.8,%object                @ @.str.8
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.8:
	.asciz	"x%d"
	.size	.L.str.8, 4

	.type	_ZL3big,%object                 @ @_ZL3big
	.local	_ZL3big
	.comm	_ZL3big,20000,4
	.type	.L.str.9,%object                @ @.str.9
.L.str.9:
	.asciz	"up"
	.size	.L.str.9, 3

	.type	.L.str.10,%object               @ @.str.10
.L.str.10:
	.asciz	"clean %s\n"
	.size	.L.str.10, 10

	.type	.Lstr,%object                   @ @str
.Lstr:
	.asciz	"last"
	.size	.Lstr, 5

	.section	".linker-options","e",%llvm_linker_options
	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",%progbits
	.addrsig
	.addrsig_sym _ZL4gonePv
	.addrsig_sym _ZL6playerPv
	.addrsig_sym _ZL5adderPv
	.addrsig_sym _ZL5waitsPv
	.addrsig_sym _ZL3c11Pv
	.addrsig_sym __gxx_personality_v0
	.addrsig_sym _ZZ4mainEN3$_08__invokeEPv
	.addrsig_sym _ZZ4mainEN3$_18__invokeEPv
	.addrsig_sym __cxa_end_cleanup
	.addrsig_sym _ZL3key
	.addrsig_sym _ZL3bar
	.addrsig_sym _ZL1m
	.addrsig_sym _ZL5count
	.addrsig_sym _ZL5freed
	.addrsig_sym _ZL4spin
	.addrsig_sym _ZL3sem
	.addrsig_sym _ZL1c
	.eabi_attribute	30, 1	@ Tag_ABI_optimization_goals
