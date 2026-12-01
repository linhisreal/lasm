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
	.file	"parallel.cpp"
	.globl	main                            @ -- Begin function main
	.p2align	2
	.type	main,%function
	.code	32                              @ @main
main:
.Lfunc_begin0:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r11, lr}
	push	{r4, r5, r6, r7, r11, lr}
	.pad	#48
	sub	sp, sp, #48
	mov	r0, #0
	add	r4, sp, #32
	str	r0, [sp, #40]
	add	r7, sp, #8
	str	r0, [sp, #36]
	str	r0, [sp, #32]
	str	r0, [sp, #8]
	ldr	r5, .LCPI0_0
.LPC0_0:
	add	r5, pc, r5
.LBB0_1:                                @ =>This Inner Loop Header: Depth=1
.Ltmp0:
	mov	r0, r4
	mov	r1, r5
	mov	r2, r7
	bl	_ZNSt6vectorISt6threadSaIS0_EE12emplace_backIJRFviERiEEERS0_DpOT_
.Ltmp1:
@ %bb.2:                                @   in Loop: Header=BB0_1 Depth=1
	ldr	r0, [sp, #8]
	cmp	r0, #3
	add	r1, r0, #1
	str	r1, [sp, #8]
	blt	.LBB0_1
@ %bb.3:
	ldr	r4, [sp, #32]
	ldr	r5, [sp, #36]
	cmp	r4, r5
	beq	.LBB0_6
.LBB0_4:                                @ =>This Inner Loop Header: Depth=1
.Ltmp3:
	mov	r0, r4
	bl	_ZNSt6thread4joinEv
.Ltmp4:
@ %bb.5:                                @   in Loop: Header=BB0_4 Depth=1
	add	r4, r4, #4
	cmp	r4, r5
	bne	.LBB0_4
.LBB0_6:
	ldr	r0, .LCPI0_1
.LPC0_1:
	add	r0, pc, r0
	ldr	r1, [r0]
	dmb	ish
	ldr	r0, .LCPI0_2
.LPC0_2:
	add	r0, pc, r0
	bl	printf
	ldr	r5, .LCPI0_3
.LPC0_3:
	add	r5, pc, r5
	ldr	r3, [r5, #4]
	ldr	r2, .LCPI0_4
.LPC0_4:
	ldr	r2, [pc, r2]
	ldr	r4, .LCPI0_5
.LPC0_5:
	add	r4, pc, r4
	mov	r0, r4
	bl	printf
	ldrd	r2, r3, [r5, #8]
	mov	r0, r4
	bl	printf
	ldrd	r2, r3, [r5, #16]
	mov	r0, r4
	bl	printf
	ldrd	r2, r3, [r5, #24]
	mov	r0, r4
	bl	printf
	add	r4, r7, #8
	mov	r0, #0
	strb	r0, [sp, #16]
	str	r0, [sp, #12]
	stmib	sp, {r0, r4}
.Ltmp6:
	mov	r0, #8
	bl	_Znwj
.Ltmp7:
@ %bb.7:
	ldr	r1, .LCPI0_6
	str	r0, [sp, #44]
.LPC0_6:
	add	r1, pc, r1
	add	r6, r1, #8
	strd	r6, r7, [r0]
.Ltmp9:
	ldr	r2, .LCPI0_7
	add	r0, sp, #4
	add	r1, sp, #44
.LPC0_7:
	add	r2, pc, r2
	bl	_ZNSt6thread15_M_start_threadESt10unique_ptrINS_6_StateESt14default_deleteIS1_EEPFvvE
.Ltmp10:
@ %bb.8:
	ldr	r0, [sp, #44]
	cmp	r0, #0
	beq	.LBB0_10
@ %bb.9:
	ldr	r1, [r0]
	ldr	r1, [r1, #4]
	blx	r1
.LBB0_10:
.Ltmp12:
	add	r0, sp, #4
	bl	_ZNSt6thread4joinEv
.Ltmp13:
@ %bb.11:
	ldr	r0, [sp, #4]
	cmp	r0, #0
	bne	.LBB0_22
@ %bb.12:
	ldr	r0, [sp, #8]
	ldr	r1, [sp, #12]
	ldrb	r2, [r0, #1999]
	ldr	r0, .LCPI0_8
.LPC0_8:
	add	r0, pc, r0
	bl	printf
	ldr	r0, [sp, #8]
	cmp	r0, r4
	beq	.LBB0_14
@ %bb.13:
	bl	_ZdlPv
.LBB0_14:
	ldr	r0, [sp, #32]
	ldr	r1, [sp, #36]
	cmp	r0, r1
	beq	.LBB0_18
@ %bb.15:
	mov	r2, r0
.LBB0_16:                               @ =>This Inner Loop Header: Depth=1
	ldr	r3, [r2]
	cmp	r3, #0
	bne	.LBB0_22
@ %bb.17:                               @   in Loop: Header=BB0_16 Depth=1
	add	r2, r2, #4
	cmp	r2, r1
	bne	.LBB0_16
.LBB0_18:
	cmp	r0, #0
	beq	.LBB0_20
@ %bb.19:
	bl	_ZdlPv
.LBB0_20:
	mov	r0, #0
	add	sp, sp, #48
	pop	{r4, r5, r6, r7, r11, pc}
.LBB0_21:
.Ltmp14:
	ldr	r0, [sp, #4]
	cmp	r0, #0
	beq	.LBB0_26
.LBB0_22:
	bl	_ZSt9terminatev
.LBB0_23:
.Ltmp11:
	ldr	r0, [sp, #44]
	cmp	r0, #0
	beq	.LBB0_26
@ %bb.24:
	ldr	r1, [r0]
	ldr	r1, [r1, #4]
	blx	r1
	b	.LBB0_26
.LBB0_25:
.Ltmp8:
.LBB0_26:
	ldr	r0, [sp, #8]
	cmp	r0, r4
	beq	.LBB0_30
@ %bb.27:
	bl	_ZdlPv
	b	.LBB0_30
.LBB0_28:
.Ltmp5:
	b	.LBB0_30
.LBB0_29:
.Ltmp2:
.LBB0_30:
	add	r0, sp, #32
	bl	_ZNSt6vectorISt6threadSaIS0_EED2Ev
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.31:
.LCPI0_0:
	.long	_ZL4worki-(.LPC0_0+8)
.LCPI0_1:
	.long	_ZL6primes-(.LPC0_1+8)
.LCPI0_2:
	.long	.L.str-(.LPC0_2+8)
.LCPI0_3:
	.long	_ZL4sums-(.LPC0_3+8)
.LCPI0_4:
	.long	_ZL4sums-(.LPC0_4+8)
.LCPI0_5:
	.long	.L.str.1-(.LPC0_5+8)
.LCPI0_6:
	.long	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEEE-(.LPC0_6+8)
.LCPI0_7:
	.long	_ZNSt6thread24_M_thread_deps_never_runEv-(.LPC0_7+8)
.LCPI0_8:
	.long	.L.str.2-(.LPC0_8+8)
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table0:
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
	.uleb128 .Ltmp6-.Lfunc_begin0           @ >> Call Site 3 <<
	.uleb128 .Ltmp7-.Ltmp6                  @   Call between .Ltmp6 and .Ltmp7
	.uleb128 .Ltmp8-.Lfunc_begin0           @     jumps to .Ltmp8
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp9-.Lfunc_begin0           @ >> Call Site 4 <<
	.uleb128 .Ltmp10-.Ltmp9                 @   Call between .Ltmp9 and .Ltmp10
	.uleb128 .Ltmp11-.Lfunc_begin0          @     jumps to .Ltmp11
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp10-.Lfunc_begin0          @ >> Call Site 5 <<
	.uleb128 .Ltmp12-.Ltmp10                @   Call between .Ltmp10 and .Ltmp12
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp12-.Lfunc_begin0          @ >> Call Site 6 <<
	.uleb128 .Ltmp13-.Ltmp12                @   Call between .Ltmp12 and .Ltmp13
	.uleb128 .Ltmp14-.Lfunc_begin0          @     jumps to .Ltmp14
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp13-.Lfunc_begin0          @ >> Call Site 7 <<
	.uleb128 .Lfunc_end0-.Ltmp13            @   Call between .Ltmp13 and .Lfunc_end0
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end0:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZNSt6vectorISt6threadSaIS0_EE12emplace_backIJRFviERiEEERS0_DpOT_,"axG",%progbits,_ZNSt6vectorISt6threadSaIS0_EE12emplace_backIJRFviERiEEERS0_DpOT_,comdat
	.weak	_ZNSt6vectorISt6threadSaIS0_EE12emplace_backIJRFviERiEEERS0_DpOT_ @ -- Begin function _ZNSt6vectorISt6threadSaIS0_EE12emplace_backIJRFviERiEEERS0_DpOT_
	.p2align	2
	.type	_ZNSt6vectorISt6threadSaIS0_EE12emplace_backIJRFviERiEEERS0_DpOT_,%function
	.code	32                              @ @_ZNSt6vectorISt6threadSaIS0_EE12emplace_backIJRFviERiEEERS0_DpOT_
_ZNSt6vectorISt6threadSaIS0_EE12emplace_backIJRFviERiEEERS0_DpOT_:
.Lfunc_begin1:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r8, r9, lr}
	push	{r4, r5, r6, r8, r9, lr}
	.pad	#8
	sub	sp, sp, #8
	ldrd	r8, r9, [r0, #4]
	mov	r6, r2
	mov	r5, r1
	mov	r4, r0
	cmp	r8, r9
	beq	.LBB1_5
@ %bb.1:
	mov	r0, #0
	str	r0, [r8]
	mov	r0, #12
	bl	_Znwj
	ldr	r1, .LCPI1_0
	ldr	r2, [r6]
.LPC1_0:
	add	r1, pc, r1
	str	r0, [sp, #4]
	add	r1, r1, #8
	stm	r0, {r1, r2, r5}
.Ltmp15:
	ldr	r2, .LCPI1_1
	add	r1, sp, #4
	mov	r0, r8
.LPC1_1:
	add	r2, pc, r2
	bl	_ZNSt6thread15_M_start_threadESt10unique_ptrINS_6_StateESt14default_deleteIS1_EEPFvvE
.Ltmp16:
@ %bb.2:
	ldr	r0, [sp, #4]
	cmp	r0, #0
	beq	.LBB1_4
@ %bb.3:
	ldr	r1, [r0]
	ldr	r1, [r1, #4]
	blx	r1
.LBB1_4:
	ldr	r0, [r4, #4]
	add	r0, r0, #4
	str	r0, [r4, #4]
	b	.LBB1_6
.LBB1_5:
	mov	r0, r4
	mov	r1, r8
	mov	r2, r5
	mov	r3, r6
	bl	_ZNSt6vectorISt6threadSaIS0_EE17_M_realloc_insertIJRFviERiEEEvN9__gnu_cxx17__normal_iteratorIPS0_S2_EEDpOT_
	ldr	r0, [r4, #4]
.LBB1_6:
	sub	r0, r0, #4
	add	sp, sp, #8
	pop	{r4, r5, r6, r8, r9, pc}
.LBB1_7:
.Ltmp17:
	ldr	r0, [sp, #4]
	cmp	r0, #0
	beq	.LBB1_9
@ %bb.8:
	ldr	r1, [r0]
	ldr	r1, [r1, #4]
	blx	r1
.LBB1_9:
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.10:
.LCPI1_0:
	.long	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE-(.LPC1_0+8)
.LCPI1_1:
	.long	_ZNSt6thread24_M_thread_deps_never_runEv-(.LPC1_1+8)
.Lfunc_end1:
	.size	_ZNSt6vectorISt6threadSaIS0_EE12emplace_backIJRFviERiEEERS0_DpOT_, .Lfunc_end1-_ZNSt6vectorISt6threadSaIS0_EE12emplace_backIJRFviERiEEERS0_DpOT_
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table1:
.Lexception1:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	255                             @ @TType Encoding = omit
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end1-.Lcst_begin1
.Lcst_begin1:
	.uleb128 .Lfunc_begin1-.Lfunc_begin1    @ >> Call Site 1 <<
	.uleb128 .Ltmp15-.Lfunc_begin1          @   Call between .Lfunc_begin1 and .Ltmp15
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp15-.Lfunc_begin1          @ >> Call Site 2 <<
	.uleb128 .Ltmp16-.Ltmp15                @   Call between .Ltmp15 and .Ltmp16
	.uleb128 .Ltmp17-.Lfunc_begin1          @     jumps to .Ltmp17
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp16-.Lfunc_begin1          @ >> Call Site 3 <<
	.uleb128 .Lfunc_end1-.Ltmp16            @   Call between .Ltmp16 and .Lfunc_end1
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end1:
	.p2align	2
	.fnend
                                        @ -- End function
	.text
	.p2align	2                               @ -- Begin function _ZL4worki
	.type	_ZL4worki,%function
	.code	32                              @ @_ZL4worki
_ZL4worki:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#20
	sub	sp, sp, #20
	mov	r1, r0
	add	r2, r0, #1
	ldr	r3, .LCPI2_0
	bl	__aeabi_read_tp
	mov	r5, r0
	str	r2, [r5, r3]!
	ldr	r0, .LCPI2_1
.LPC2_0:
	add	r0, pc, r0
	add	r0, r0, r1, lsl #3
	str	r0, [sp, #4]                    @ 4-byte Spill
	mov	r0, #1000
	mul	r10, r1, r0
	ldr	r0, .LCPI2_2
.LPC2_1:
	add	r0, pc, r0
	add	r9, r0, r1, lsl #13
	mov	r0, r1
	bl	__aeabi_i2d
	mov	r11, r0
	mov	r7, #0
	str	r10, [sp]                       @ 4-byte Spill
	str	r9, [sp, #8]                    @ 4-byte Spill
	str	r1, [sp, #16]                   @ 4-byte Spill
.LBB2_1:                                @ =>This Loop Header: Depth=1
                                        @     Child Loop BB2_4 Depth 2
                                        @       Child Loop BB2_6 Depth 3
                                        @     Child Loop BB2_9 Depth 2
                                        @     Child Loop BB2_11 Depth 2
                                        @     Child Loop BB2_13 Depth 2
	mov	r0, r9
	mov	r1, #1
	mov	r2, #8192
	str	r7, [sp, #12]                   @ 4-byte Spill
	mov	r8, r5
	bl	memset
	mov	r4, #2
	b	.LBB2_4
.LBB2_2:                                @   in Loop: Header=BB2_4 Depth=2
	mov	r5, #0
.LBB2_3:                                @   in Loop: Header=BB2_4 Depth=2
	strb	r5, [r9, r4]
	add	r4, r4, #1
	cmp	r4, #8192
	beq	.LBB2_8
.LBB2_4:                                @   Parent Loop BB2_1 Depth=1
                                        @ =>  This Loop Header: Depth=2
                                        @       Child Loop BB2_6 Depth 3
	add	r6, r4, r10
	mov	r5, #0
	cmp	r6, #1
	movwgt	r5, #1
	cmp	r6, #4
	blt	.LBB2_3
@ %bb.5:                                @   in Loop: Header=BB2_4 Depth=2
	mov	r7, #2
.LBB2_6:                                @   Parent Loop BB2_1 Depth=1
                                        @     Parent Loop BB2_4 Depth=2
                                        @ =>    This Inner Loop Header: Depth=3
	mov	r0, r6
	mov	r1, r7
	bl	__aeabi_uidivmod
	cmp	r1, #0
	beq	.LBB2_2
@ %bb.7:                                @   in Loop: Header=BB2_6 Depth=3
	add	r7, r7, #1
	mul	r0, r7, r7
	cmp	r0, r6
	ble	.LBB2_6
	b	.LBB2_3
.LBB2_8:                                @   in Loop: Header=BB2_1 Depth=1
	ldr	r4, [r8]
	mov	r5, r8
	mov	r8, #0
	mov	r6, #0
	mov	r10, #0
.LBB2_9:                                @   Parent Loop BB2_1 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	movw	r0, #62303
	movw	r1, #26125
	movt	r0, #15470
	movt	r1, #25
	mla	r0, r4, r1, r0
	add	r8, r8, #1
	str	r0, [r5]
	mov	r0, r8
	bl	__aeabi_i2d
	movw	r2, #43516
	movw	r3, #25165
	movt	r2, #54001
	movt	r3, #16208
	bl	__aeabi_dmul
	ldr	r3, [sp, #16]                   @ 4-byte Reload
	mov	r2, r11
	bl	__aeabi_dmul
	bl	sin
	ldr	r4, [r5]
	mov	r7, r0
	mov	r9, r11
	mov	r11, r1
	lsr	r0, r4, #20
	bl	__aeabi_ui2d
	mov	r2, r0
	mov	r3, r1
	mov	r1, r11
	mov	r0, r7
	mov	r11, r9
	bl	__aeabi_dadd
	mov	r2, r0
	mov	r3, r1
	mov	r0, r6
	mov	r1, r10
	bl	__aeabi_dadd
	mov	r6, r0
	movw	r0, #19999
	mov	r10, r1
	cmp	r8, r0
	bne	.LBB2_9
@ %bb.10:                               @   in Loop: Header=BB2_1 Depth=1
	ldr	r9, [sp, #8]                    @ 4-byte Reload
	mov	r0, #0
	mov	r1, #2
.LBB2_11:                               @   Parent Loop BB2_1 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	ldrb	r2, [r9, r1]
	add	r1, r1, #1
	cmp	r1, #8192
	add	r0, r0, r2
	bne	.LBB2_11
@ %bb.12:                               @   in Loop: Header=BB2_1 Depth=1
	dmb	ish
	ldr	r3, .LCPI2_3
	ldr	r8, .LCPI2_4
.LPC2_2:
	add	r3, pc, r3
.LPC2_3:
	add	r8, pc, r8
.LBB2_13:                               @   Parent Loop BB2_1 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	ldrex	r1, [r3]
	add	r1, r1, r0
	strex	r2, r1, [r3]
	cmp	r2, #0
	bne	.LBB2_13
@ %bb.14:                               @   in Loop: Header=BB2_1 Depth=1
	mov	r0, r8
	dmb	ish
	bl	pthread_mutex_lock
	ldr	r7, [sp, #12]                   @ 4-byte Reload
	cmp	r0, #0
	bne	.LBB2_17
@ %bb.15:                               @   in Loop: Header=BB2_1 Depth=1
	ldr	r4, [sp, #4]                    @ 4-byte Reload
	mov	r0, r6
	mov	r1, r10
	ldrd	r2, r3, [r4]
	bl	__aeabi_dadd
	strd	r0, r1, [r4]
	mov	r0, r8
	bl	pthread_mutex_unlock
	ldr	r10, [sp]                       @ 4-byte Reload
	add	r7, r7, #1
	cmp	r7, #4
	bne	.LBB2_1
@ %bb.16:
	add	sp, sp, #20
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB2_17:
	bl	_ZSt20__throw_system_errori
	.p2align	2
@ %bb.18:
.LCPI2_0:
	.long	state(TPOFF)
.LCPI2_1:
	.long	_ZL4sums-(.LPC2_0+8)
.LCPI2_2:
	.long	_ZL5sieve-(.LPC2_1+8)
.LCPI2_3:
	.long	_ZL6primes-(.LPC2_2+8)
.LCPI2_4:
	.long	_ZL4lock-(.LPC2_3+8)
.Lfunc_end2:
	.size	_ZL4worki, .Lfunc_end2-_ZL4worki
	.fnend
                                        @ -- End function
	.section	.text._ZNSt6vectorISt6threadSaIS0_EED2Ev,"axG",%progbits,_ZNSt6vectorISt6threadSaIS0_EED2Ev,comdat
	.weak	_ZNSt6vectorISt6threadSaIS0_EED2Ev @ -- Begin function _ZNSt6vectorISt6threadSaIS0_EED2Ev
	.p2align	2
	.type	_ZNSt6vectorISt6threadSaIS0_EED2Ev,%function
	.code	32                              @ @_ZNSt6vectorISt6threadSaIS0_EED2Ev
_ZNSt6vectorISt6threadSaIS0_EED2Ev:
	.fnstart
@ %bb.0:
	.save	{r4, lr}
	push	{r4, lr}
	ldrd	r2, r3, [r0]
	cmp	r2, r3
	beq	.LBB3_4
@ %bb.1:
	mov	r1, r2
.LBB3_2:                                @ =>This Inner Loop Header: Depth=1
	ldr	r4, [r1]
	cmp	r4, #0
	bne	.LBB3_6
@ %bb.3:                                @   in Loop: Header=BB3_2 Depth=1
	add	r1, r1, #4
	cmp	r1, r3
	bne	.LBB3_2
.LBB3_4:
	cmp	r2, #0
	popeq	{r4, pc}
.LBB3_5:
	mov	r4, r0
	mov	r0, r2
	bl	_ZdlPv
	mov	r0, r4
	pop	{r4, pc}
.LBB3_6:
	bl	_ZSt9terminatev
.Lfunc_end3:
	.size	_ZNSt6vectorISt6threadSaIS0_EED2Ev, .Lfunc_end3-_ZNSt6vectorISt6threadSaIS0_EED2Ev
	.fnend
                                        @ -- End function
	.section	.text._ZNSt6vectorISt6threadSaIS0_EE17_M_realloc_insertIJRFviERiEEEvN9__gnu_cxx17__normal_iteratorIPS0_S2_EEDpOT_,"axG",%progbits,_ZNSt6vectorISt6threadSaIS0_EE17_M_realloc_insertIJRFviERiEEEvN9__gnu_cxx17__normal_iteratorIPS0_S2_EEDpOT_,comdat
	.weak	_ZNSt6vectorISt6threadSaIS0_EE17_M_realloc_insertIJRFviERiEEEvN9__gnu_cxx17__normal_iteratorIPS0_S2_EEDpOT_ @ -- Begin function _ZNSt6vectorISt6threadSaIS0_EE17_M_realloc_insertIJRFviERiEEEvN9__gnu_cxx17__normal_iteratorIPS0_S2_EEDpOT_
	.p2align	2
	.type	_ZNSt6vectorISt6threadSaIS0_EE17_M_realloc_insertIJRFviERiEEEvN9__gnu_cxx17__normal_iteratorIPS0_S2_EEDpOT_,%function
	.code	32                              @ @_ZNSt6vectorISt6threadSaIS0_EE17_M_realloc_insertIJRFviERiEEEvN9__gnu_cxx17__normal_iteratorIPS0_S2_EEDpOT_
_ZNSt6vectorISt6threadSaIS0_EE17_M_realloc_insertIJRFviERiEEEvN9__gnu_cxx17__normal_iteratorIPS0_S2_EEDpOT_:
.Lfunc_begin2:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#12
	sub	sp, sp, #12
	ldrd	r10, r11, [r0]
	mov	r8, r0
	sub	r0, r11, r10
	cmn	r0, #-2147483644
	beq	.LBB4_16
@ %bb.1:
	mov	r6, r1
	str	r2, [sp, #4]                    @ 4-byte Spill
	asr	r1, r0, #2
	cmp	r1, #1
	mov	r2, #1
	mvn	r5, #-536870912
	asrhi	r2, r0, #2
	add	r0, r2, r0, asr #2
	cmn	r0, #-536870911
	mvn	r1, #-536870912
	movlo	r5, r0
	cmp	r0, r2
	sub	r0, r6, r10
	movlo	r5, r1
	cmp	r5, #0
	mov	r7, #0
	asr	r9, r0, #2
	mov	r0, #0
	str	r3, [sp]                        @ 4-byte Spill
	beq	.LBB4_3
@ %bb.2:
	lsl	r0, r5, #2
	bl	_Znwj
	mov	r7, r0
	mov	r0, #0
.LBB4_3:
	mov	r4, r7
	str	r0, [r4, r9, lsl #2]!
.Ltmp18:
	mov	r0, #12
	bl	_Znwj
.Ltmp19:
@ %bb.4:
	ldr	r1, .LCPI4_0
	ldr	r2, [sp]                        @ 4-byte Reload
.LPC4_0:
	add	r1, pc, r1
	str	r0, [sp, #8]
	add	r1, r1, #8
	ldr	r2, [r2]
	stm	r0, {r1, r2}
	ldr	r1, [sp, #4]                    @ 4-byte Reload
	str	r1, [r0, #8]
.Ltmp21:
	ldr	r2, .LCPI4_1
	add	r1, sp, #8
	mov	r0, r4
.LPC4_1:
	add	r2, pc, r2
	bl	_ZNSt6thread15_M_start_threadESt10unique_ptrINS_6_StateESt14default_deleteIS1_EEPFvvE
.Ltmp22:
@ %bb.5:
	ldr	r0, [sp, #8]
	cmp	r0, #0
	beq	.LBB4_7
@ %bb.6:
	ldr	r1, [r0]
	ldr	r1, [r1, #4]
	blx	r1
.LBB4_7:
	cmp	r10, r6
	mov	r0, r7
	beq	.LBB4_10
@ %bb.8:
	mov	r1, #0
	mov	r0, r7
	mov	r2, r10
.LBB4_9:                                @ =>This Inner Loop Header: Depth=1
	ldr	r3, [r2]
	str	r1, [r2], #4
	str	r3, [r0], #4
	cmp	r2, r6
	bne	.LBB4_9
.LBB4_10:
	add	r4, r0, #4
	cmp	r11, r6
	beq	.LBB4_13
@ %bb.11:
	mov	r0, #0
.LBB4_12:                               @ =>This Inner Loop Header: Depth=1
	ldr	r1, [r6]
	str	r0, [r6], #4
	str	r1, [r4], #4
	cmp	r6, r11
	bne	.LBB4_12
.LBB4_13:
	cmp	r10, #0
	beq	.LBB4_15
@ %bb.14:
	mov	r0, r10
	bl	_ZdlPv
.LBB4_15:
	add	r0, r7, r5, lsl #2
	str	r7, [r8]
	str	r4, [r8, #4]
	str	r0, [r8, #8]
	add	sp, sp, #12
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB4_16:
	ldr	r0, .LCPI4_2
.LPC4_2:
	add	r0, pc, r0
	bl	_ZSt20__throw_length_errorPKc
.LBB4_17:
.Ltmp23:
	mov	r4, r0
	ldr	r0, [sp, #8]
	cmp	r0, #0
	beq	.LBB4_20
@ %bb.18:
	ldr	r1, [r0]
	ldr	r1, [r1, #4]
	blx	r1
	b	.LBB4_20
.LBB4_19:
.Ltmp20:
	mov	r4, r0
.LBB4_20:
	mov	r0, r4
	bl	__cxa_begin_catch
	mov	r0, r7
	bl	_ZdlPv
.Ltmp24:
	bl	__cxa_rethrow
.Ltmp25:
@ %bb.21:
.LBB4_22:
.Ltmp26:
.Ltmp27:
	bl	__cxa_end_catch
.Ltmp28:
@ %bb.23:
	bl	__cxa_end_cleanup
.LBB4_24:
.Ltmp29:
	bl	__clang_call_terminate
	.p2align	2
@ %bb.25:
.LCPI4_0:
	.long	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE-(.LPC4_0+8)
.LCPI4_1:
	.long	_ZNSt6thread24_M_thread_deps_never_runEv-(.LPC4_1+8)
.LCPI4_2:
	.long	.L.str.3-(.LPC4_2+8)
.Lfunc_end4:
	.size	_ZNSt6vectorISt6threadSaIS0_EE17_M_realloc_insertIJRFviERiEEEvN9__gnu_cxx17__normal_iteratorIPS0_S2_EEDpOT_, .Lfunc_end4-_ZNSt6vectorISt6threadSaIS0_EE17_M_realloc_insertIJRFviERiEEEvN9__gnu_cxx17__normal_iteratorIPS0_S2_EEDpOT_
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table4:
.Lexception2:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	0                               @ @TType Encoding = absptr
	.uleb128 .Lttbase0-.Lttbaseref0
.Lttbaseref0:
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end2-.Lcst_begin2
.Lcst_begin2:
	.uleb128 .Lfunc_begin2-.Lfunc_begin2    @ >> Call Site 1 <<
	.uleb128 .Ltmp18-.Lfunc_begin2          @   Call between .Lfunc_begin2 and .Ltmp18
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp18-.Lfunc_begin2          @ >> Call Site 2 <<
	.uleb128 .Ltmp19-.Ltmp18                @   Call between .Ltmp18 and .Ltmp19
	.uleb128 .Ltmp20-.Lfunc_begin2          @     jumps to .Ltmp20
	.byte	1                               @   On action: 1
	.uleb128 .Ltmp21-.Lfunc_begin2          @ >> Call Site 3 <<
	.uleb128 .Ltmp22-.Ltmp21                @   Call between .Ltmp21 and .Ltmp22
	.uleb128 .Ltmp23-.Lfunc_begin2          @     jumps to .Ltmp23
	.byte	1                               @   On action: 1
	.uleb128 .Ltmp22-.Lfunc_begin2          @ >> Call Site 4 <<
	.uleb128 .Ltmp24-.Ltmp22                @   Call between .Ltmp22 and .Ltmp24
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp24-.Lfunc_begin2          @ >> Call Site 5 <<
	.uleb128 .Ltmp25-.Ltmp24                @   Call between .Ltmp24 and .Ltmp25
	.uleb128 .Ltmp26-.Lfunc_begin2          @     jumps to .Ltmp26
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp27-.Lfunc_begin2          @ >> Call Site 6 <<
	.uleb128 .Ltmp28-.Ltmp27                @   Call between .Ltmp27 and .Ltmp28
	.uleb128 .Ltmp29-.Lfunc_begin2          @     jumps to .Ltmp29
	.byte	1                               @   On action: 1
	.uleb128 .Ltmp28-.Lfunc_begin2          @ >> Call Site 7 <<
	.uleb128 .Lfunc_end4-.Ltmp28            @   Call between .Ltmp28 and .Lfunc_end4
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end2:
	.byte	1                               @ >> Action Record 1 <<
                                        @   Catch TypeInfo 1
	.byte	0                               @   No further actions
	.p2align	2
                                        @ >> Catch TypeInfos <<
	.long	0                               @ TypeInfo 1
.Lttbase0:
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
.Lfunc_end5:
	.size	_ZNSt6thread24_M_thread_deps_never_runEv, .Lfunc_end5-_ZNSt6thread24_M_thread_deps_never_runEv
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text._ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEED0Ev,"axG",%progbits,_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEED0Ev,comdat
	.weak	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEED0Ev @ -- Begin function _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEED0Ev
	.p2align	2
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEED0Ev,%function
	.code	32                              @ @_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEED0Ev
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEED0Ev:
	.fnstart
@ %bb.0:
	.save	{r11, lr}
	push	{r11, lr}
	bl	_ZNSt6thread6_StateD2Ev
	pop	{r11, lr}
	b	_ZdlPv
.Lfunc_end6:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEED0Ev, .Lfunc_end6-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEED0Ev
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text._ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEE6_M_runEv,"axG",%progbits,_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEE6_M_runEv,comdat
	.weak	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEE6_M_runEv @ -- Begin function _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEE6_M_runEv
	.p2align	2
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEE6_M_runEv,%function
	.code	32                              @ @_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEE6_M_runEv
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEE6_M_runEv:
	.fnstart
@ %bb.0:
	ldrd	r0, r1, [r0, #4]
	bx	r1
.Lfunc_end7:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEE6_M_runEv, .Lfunc_end7-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEE6_M_runEv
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
.Lfunc_end8:
	.size	__clang_call_terminate, .Lfunc_end8-__clang_call_terminate
	.cantunwind
	.fnend
                                        @ -- End function
	.text
	.p2align	2                               @ -- Begin function _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEED0Ev
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEED0Ev,%function
	.code	32                              @ @"_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEED0Ev"
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEED0Ev:
	.fnstart
@ %bb.0:
	.save	{r11, lr}
	push	{r11, lr}
	bl	_ZNSt6thread6_StateD2Ev
	pop	{r11, lr}
	b	_ZdlPv
.Lfunc_end9:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEED0Ev, .Lfunc_end9-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEED0Ev
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEE6_M_runEv
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEE6_M_runEv,%function
	.code	32                              @ @"_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEE6_M_runEv"
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEE6_M_runEv:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#4
	sub	sp, sp, #4
	ldr	r10, .LCPI10_0
	mov	r4, r0
	mov	r9, #0
	mov	r6, #0
.LPC10_0:
	add	r10, pc, r10
	b	.LBB10_2
.LBB10_1:                               @   in Loop: Header=BB10_2 Depth=1
	strb	r7, [r0, r11]
	add	r6, r6, #1
	cmp	r6, #2000
	ldr	r0, [r5]
	str	r8, [r5, #4]
	strb	r9, [r0, r8]
	beq	.LBB10_4
.LBB10_2:                               @ =>This Inner Loop Header: Depth=1
	ldr	r5, [r4, #4]
	and	r0, r6, #1
	ldrb	r7, [r10, r0]
	mov	r1, r5
	ldm	r5, {r0, r11}
	add	r8, r11, #1
	ldr	r2, [r1, #8]!
	cmp	r0, r1
	movweq	r2, #15
	cmp	r8, r2
	bls	.LBB10_1
@ %bb.3:                                @   in Loop: Header=BB10_2 Depth=1
	mov	r0, #1
	mov	r1, r11
	str	r0, [sp]
	mov	r0, r5
	mov	r2, #0
	mov	r3, #0
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEjjPKcj
	ldr	r0, [r5]
	b	.LBB10_1
.LBB10_4:
	add	sp, sp, #4
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
	.p2align	2
@ %bb.5:
.LCPI10_0:
	.long	.L.str.6-(.LPC10_0+8)
.Lfunc_end10:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEE6_M_runEv, .Lfunc_end10-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEE6_M_runEv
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
	ble	.LBB11_21
@ %bb.1:
	mov	r11, r2
	cmp	r1, r0
	bls	.LBB11_3
@ %bb.2:
	lsl	r2, r0, #1
	mvn	r8, #-2147483648
	cmn	r2, #-2147483647
	lsllo	r8, r0, #1
	cmp	r1, r0, lsl #1
	movhs	r8, r1
	b	.LBB11_4
.LBB11_3:
	mov	r8, r1
.LBB11_4:
	add	r0, r8, #1
	cmn	r0, #1
	ble	.LBB11_20
@ %bb.5:
	str	r3, [sp, #4]                    @ 4-byte Spill
	bl	_Znwj
	ldr	r3, [sp, #48]
	mov	r7, r0
	cmp	r5, #0
	beq	.LBB11_9
@ %bb.6:
	cmp	r5, #1
	bne	.LBB11_8
@ %bb.7:
	ldrb	r0, [r10]
	strb	r0, [r7]
	b	.LBB11_9
.LBB11_8:
	mov	r0, r7
	mov	r1, r10
	mov	r2, r5
	bl	memcpy
	ldr	r3, [sp, #48]
.LBB11_9:
	ldr	r0, [sp, #8]                    @ 4-byte Reload
	add	r9, r11, r5
	cmp	r0, #0
	cmpne	r3, #0
	bne	.LBB11_14
.LBB11_10:
	ldr	r0, [sp, #4]                    @ 4-byte Reload
	subs	r2, r0, r9
	cmpne	r2, #0
	bne	.LBB11_16
.LBB11_11:
	cmp	r10, r4
	beq	.LBB11_13
@ %bb.12:
	mov	r0, r10
	bl	_ZdlPv
.LBB11_13:
	str	r8, [r6, #8]
	str	r7, [r6]
	add	sp, sp, #12
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB11_14:
	add	r0, r7, r5
	cmp	r3, #1
	bne	.LBB11_18
@ %bb.15:
	ldr	r1, [sp, #8]                    @ 4-byte Reload
	ldrb	r1, [r1]
	strb	r1, [r0]
	b	.LBB11_10
.LBB11_16:
	add	r0, r10, r5
	cmp	r2, #1
	add	r1, r0, r11
	add	r0, r7, r5
	add	r0, r0, r3
	bne	.LBB11_19
@ %bb.17:
	ldrb	r1, [r1]
	strb	r1, [r0]
	b	.LBB11_11
.LBB11_18:
	ldr	r1, [sp, #8]                    @ 4-byte Reload
	mov	r2, r3
	bl	memcpy
	ldr	r3, [sp, #48]
	b	.LBB11_10
.LBB11_19:
	bl	memcpy
	b	.LBB11_11
.LBB11_20:
	bl	_ZSt17__throw_bad_allocv
.LBB11_21:
	ldr	r0, .LCPI11_0
.LPC11_0:
	add	r0, pc, r0
	bl	_ZSt20__throw_length_errorPKc
	.p2align	2
@ %bb.22:
.LCPI11_0:
	.long	.L.str.7-(.LPC11_0+8)
.Lfunc_end11:
	.size	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEjjPKcj, .Lfunc_end11-_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEjjPKcj
	.fnend
                                        @ -- End function
	.section	.text._ZTW5state,"axG",%progbits,_ZTW5state,comdat
	.hidden	_ZTW5state                      @ -- Begin function _ZTW5state
	.weak	_ZTW5state
	.p2align	2
	.type	_ZTW5state,%function
	.code	32                              @ @_ZTW5state
_ZTW5state:
	.fnstart
@ %bb.0:
	.save	{r11, lr}
	push	{r11, lr}
	ldr	r1, .LCPI12_0
	bl	__aeabi_read_tp
	add	r0, r0, r1
	pop	{r11, pc}
	.p2align	2
@ %bb.1:
.LCPI12_0:
	.long	state(TPOFF)
.Lfunc_end12:
	.size	_ZTW5state, .Lfunc_end12-_ZTW5state
	.fnend
                                        @ -- End function
	.type	state,%object                   @ @state
	.section	.tbss,"awT",%nobits
	.globl	state
	.p2align	2, 0x0
state:
	.long	0                               @ 0x0
	.size	state, 4

	.type	.L.str,%object                  @ @.str
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str:
	.asciz	"%d\n"
	.size	.L.str, 4

	.type	_ZL4sums,%object                @ @_ZL4sums
	.local	_ZL4sums
	.comm	_ZL4sums,32,8
	.type	.L.str.1,%object                @ @.str.1
.L.str.1:
	.asciz	"%.6f\n"
	.size	.L.str.1, 6

	.type	.L.str.2,%object                @ @.str.2
.L.str.2:
	.asciz	"%zu %c\n"
	.size	.L.str.2, 8

	.type	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE,%object @ @_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE
	.section	.data.rel.ro._ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE,"awG",%progbits,_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE,comdat
	.weak	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE
	.p2align	2, 0x0
_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE:
	.long	0
	.long	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE
	.long	_ZNSt6thread6_StateD2Ev
	.long	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEED0Ev
	.long	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEE6_M_runEv
	.size	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE, 20

	.type	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE,%object @ @_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE
	.section	.rodata._ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE,"aG",%progbits,_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE,comdat
	.weak	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE
_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE:
	.asciz	"NSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE"
	.size	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE, 60

	.type	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE,%object @ @_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE
	.section	.data.rel.ro._ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE,"awG",%progbits,_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE,comdat
	.weak	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE
	.p2align	2, 0x0
_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE:
	.long	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.long	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE
	.long	_ZTINSt6thread6_StateE
	.size	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE, 12

	.type	.L.str.3,%object                @ @.str.3
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.3:
	.asciz	"vector::_M_realloc_insert"
	.size	.L.str.3, 26

	.type	_ZL5sieve,%object               @ @_ZL5sieve
	.local	_ZL5sieve
	.comm	_ZL5sieve,32768,1
	.type	_ZL4lock,%object                @ @_ZL4lock
	.local	_ZL4lock
	.comm	_ZL4lock,24,4
	.type	_ZL6primes,%object              @ @_ZL6primes
	.local	_ZL6primes
	.comm	_ZL6primes,4,4
	.type	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEEE,%object @ @"_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEEE"
	.section	.data.rel.ro,"aw",%progbits
	.p2align	2, 0x0
_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEEE:
	.long	0
	.long	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEEE
	.long	_ZNSt6thread6_StateD2Ev
	.long	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEED0Ev
	.long	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEE6_M_runEv
	.size	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEEE, 20

	.type	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEEE,%object @ @"_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEEE"
	.section	.rodata,"a",%progbits
_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEEE:
	.asciz	"NSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEEE"
	.size	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEEE, 65

	.type	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEEE,%object @ @"_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEEE"
	.section	.data.rel.ro,"aw",%progbits
	.p2align	2, 0x0
_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEEE:
	.long	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.long	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEEE
	.long	_ZTINSt6thread6_StateE
	.size	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEEE, 12

	.type	.L.str.6,%object                @ @.str.6
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.6:
	.asciz	"ab"
	.size	.L.str.6, 3

	.type	.L.str.7,%object                @ @.str.7
.L.str.7:
	.asciz	"basic_string::_M_create"
	.size	.L.str.7, 24

	.section	".linker-options","e",%llvm_linker_options
	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",%progbits
	.addrsig
	.addrsig_sym _ZL4worki
	.addrsig_sym __gxx_personality_v0
	.addrsig_sym _ZNSt6thread24_M_thread_deps_never_runEv
	.addrsig_sym __cxa_end_cleanup
	.addrsig_sym _ZTVN10__cxxabiv120__si_class_type_infoE
	.addrsig_sym _ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE
	.addrsig_sym _ZTINSt6thread6_StateE
	.addrsig_sym _ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE
	.addrsig_sym _ZL4lock
	.addrsig_sym _ZL6primes
	.addrsig_sym _ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEEE
	.addrsig_sym _ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEEE
	.eabi_attribute	30, 1	@ Tag_ABI_optimization_goals
